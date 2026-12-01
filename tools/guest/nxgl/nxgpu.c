/* nxgpu.c - the GPU's servant in NinuxOS's guest (v3.2.65; the GPU path: the `gpu` library of PyTon).
 *
 * Runs while the guest has a core of its own (`guest start`: the command line says "nxserve", tools/guest/init).
 * NinuxOS's programs write a list of drawing commands into the guest's memory; this draws it on the GPU NinuxOS lent
 * the guest (nouveau, Mesa: EGL on GBM, OpenGL ES 2 into a framebuffer object), reads the picture back and leaves it
 * beside the commands. The kernel copies it into the program's own picture (kernel/GuestCore.kasm, gpu_service).
 *
 * The place (guest-physical, the 16 MB at 0x1F000000 that Linux was not given as RAM):
 *   NXGP_AT          the head (struct nxgp)
 *   NXGP_AT + 4 KB   the commands: 32-bit words, at most NXGP_CMDS bytes
 *   NXFRAME_AT       the picture: width x height dots, 4 bytes each (R G B A), the bottom row first
 * A request: the host writes the commands, `len`, `width`, `height`, then raises `ask`. This draws, writes the
 * picture, then sets `done` = `ask`. `magic` = 'NXGP' while this runs; `alive` grows ten times a second.
 *
 * The commands (16.16: a number times 65536):
 *   1 CLEAR colour                      the picture filled (0xRRGGBB), and the depth
 *   2 CAMERA fov dist                   a view angle in degrees (16.16), the eye that far back (16.16)
 *   3 TURN ax ay az                     the next shapes turned so many degrees about x, y, z (16.16)
 *   4 MOVE x y z                        and moved so far (16.16)
 *   5 TRIS n  then n x 3 corners: x y z colour      (x y z 16.16)
 *   6 CUBE size                         a cube, a colour a face, of that half-size (16.16)
 *   v3.2.66 - kept on the card from one request to the next:
 *   7 MODEL id n  then n x 3 corners    a model (id 0 .. 63) kept on the GPU (a vertex buffer); its old one is gone
 *   8 DRAW id                           a kept model drawn, turned and moved as TURN and MOVE say
 *   9 FREE id                           a kept model given up
 *  10 VIEW x y z yaw pitch              the eye: where it stands, where it looks (degrees; yaw 0 looks along -z)
 *  11 FOG colour near far               things fade into the colour from near to far (far 0: no fog)
 *   0 END
 */
#include <EGL/egl.h>
#include <EGL/eglext.h>
#include <GLES2/gl2.h>
#include <gbm.h>
#include <fcntl.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <time.h>
#include <unistd.h>

#define NXGP_AT     0x1F000000UL
#define NXGP_ROOM   0x1000000UL
#define NXGP_CMDS   0x3FF000UL          /* 4 MB less the head */
#define NXFRAME_OFF 0x400000UL          /* the picture: 4 MB on, up to 12 MB */
#define MAXW 1600
#define MAXH 1200
#define MAXV 200000                     /* corners in one request */
#define MODELS 64

struct nxgp {
    uint32_t magic, ask, done, len;     /* 'NXGP' */
    uint32_t width, height, fwidth, fheight;
    uint32_t alive, frames, ms_last, err;
    char renderer[96];
    uint32_t models, start;             /* v3.2.66: models kept so far; a number new at every start of nxgpu */
};

static float V[MAXV * 3], C[MAXV * 3];
static int nv;

static double now(void) { struct timespec t; clock_gettime(CLOCK_MONOTONIC, &t); return t.tv_sec + t.tv_nsec / 1e9; }

static GLuint shader(GLenum kind, const char *src)
{
    GLuint s = glCreateShader(kind);
    glShaderSource(s, 1, &src, NULL);
    glCompileShader(s);
    GLint ok = 0;
    glGetShaderiv(s, GL_COMPILE_STATUS, &ok);
    if (!ok) { char log[512]; glGetShaderInfoLog(s, 512, NULL, log); printf("nxgpu: shader: %s\n", log); }
    return s;
}

static void mul(float *r, const float *a, const float *b)
{
    float t[16];
    for (int i = 0; i < 4; i++)
        for (int j = 0; j < 4; j++) {
            t[j * 4 + i] = 0;
            for (int k = 0; k < 4; k++) t[j * 4 + i] += a[k * 4 + i] * b[j * 4 + k];
        }
    memcpy(r, t, sizeof t);
}

static void ident(float *m) { memset(m, 0, 64); m[0] = m[5] = m[10] = m[15] = 1; }

static float fx(int32_t v) { return v / 65536.0f; }

static void corner(float x, float y, float z, uint32_t col, float shade)
{
    if (nv >= MAXV) return;
    V[nv * 3] = x; V[nv * 3 + 1] = y; V[nv * 3 + 2] = z;
    C[nv * 3] = ((col >> 16) & 255) / 255.0f * shade;
    C[nv * 3 + 1] = ((col >> 8) & 255) / 255.0f * shade;
    C[nv * 3 + 2] = (col & 255) / 255.0f * shade;
    nv++;
}

static GLuint fb, rb[2];
static int fw, fh;

static void frame_size(int w, int h)
{
    if (w == fw && h == fh) return;
    if (fw) { glDeleteRenderbuffers(2, rb); glDeleteFramebuffers(1, &fb); }
    glGenFramebuffers(1, &fb);
    glBindFramebuffer(GL_FRAMEBUFFER, fb);
    glGenRenderbuffers(2, rb);
    glBindRenderbuffer(GL_RENDERBUFFER, rb[0]);
    glRenderbufferStorage(GL_RENDERBUFFER, 0x8058 /* GL_RGBA8_OES */, w, h);
    glFramebufferRenderbuffer(GL_FRAMEBUFFER, GL_COLOR_ATTACHMENT0, GL_RENDERBUFFER, rb[0]);
    glBindRenderbuffer(GL_RENDERBUFFER, rb[1]);
    glRenderbufferStorage(GL_RENDERBUFFER, GL_DEPTH_COMPONENT16, w, h);
    glFramebufferRenderbuffer(GL_FRAMEBUFFER, GL_DEPTH_ATTACHMENT, GL_RENDERBUFFER, rb[1]);
    if (glCheckFramebufferStatus(GL_FRAMEBUFFER) != GL_FRAMEBUFFER_COMPLETE) printf("nxgpu: framebuffer %dx%d not complete\n", w, h);
    glViewport(0, 0, w, h);
    fw = w; fh = h;
}

int main(void)
{
    setvbuf(stdout, NULL, _IOLBF, 0);
    printf("nxgpu: the GPU's servant of NinuxOS's guest\n");
    PFNEGLGETPLATFORMDISPLAYEXTPROC gpd = (void *)eglGetProcAddress("eglGetPlatformDisplayEXT");
#ifdef NXTEST                           /* a try on a machine without the card: Mesa's surfaceless, a file for the memory */
    EGLDisplay dpy = gpd(0x31DD /* EGL_PLATFORM_SURFACELESS_MESA */, EGL_DEFAULT_DISPLAY, NULL);
#else
    int fd = open("/dev/dri/renderD128", O_RDWR);
    if (fd < 0) fd = open("/dev/dri/card0", O_RDWR);
    if (fd < 0) { printf("nxgpu: no DRM device\n"); return 1; }
    struct gbm_device *gbm = gbm_create_device(fd);
    if (!gbm) { printf("nxgpu: gbm_create_device failed\n"); return 1; }
    EGLDisplay dpy = gpd ? gpd(EGL_PLATFORM_GBM_KHR, gbm, NULL) : eglGetDisplay((EGLNativeDisplayType)gbm);
#endif
    EGLint maj, min;
    if (!eglInitialize(dpy, &maj, &min)) { printf("nxgpu: eglInitialize failed (0x%x)\n", eglGetError()); return 1; }
    eglBindAPI(EGL_OPENGL_ES_API);
    EGLint ca[] = { EGL_CONTEXT_CLIENT_VERSION, 2, EGL_NONE };
    EGLContext ctx = eglCreateContext(dpy, EGL_NO_CONFIG_KHR, EGL_NO_CONTEXT, ca);
    if (ctx == EGL_NO_CONTEXT || !eglMakeCurrent(dpy, EGL_NO_SURFACE, EGL_NO_SURFACE, ctx)) {
        printf("nxgpu: no context (0x%x)\n", eglGetError()); return 1;
    }
    const char *ren = (const char *)glGetString(GL_RENDERER);
    printf("nxgpu: GL_RENDERER: %s\n", ren);

    GLuint p = glCreateProgram();
    glAttachShader(p, shader(GL_VERTEX_SHADER,
        "attribute vec3 pos; attribute vec3 col; uniform mat4 mvp; varying vec3 c; varying float d;"
        "void main() { c = col; gl_Position = mvp * vec4(pos, 1.0); d = gl_Position.w; }"));
    glAttachShader(p, shader(GL_FRAGMENT_SHADER,
        "precision mediump float; varying vec3 c; varying float d; uniform vec3 fogc; uniform vec2 fogr;"
        "void main() { float f = fogr.y > fogr.x ? clamp((d - fogr.x) / (fogr.y - fogr.x), 0.0, 1.0) : 0.0;"
        " gl_FragColor = vec4(mix(c, fogc, f), 1.0); }"));
    glBindAttribLocation(p, 0, "pos");
    glBindAttribLocation(p, 1, "col");
    glLinkProgram(p);
    glUseProgram(p);
    GLint mvp_at = glGetUniformLocation(p, "mvp");
    GLint fogc_at = glGetUniformLocation(p, "fogc"), fogr_at = glGetUniformLocation(p, "fogr");
    static GLuint vbo[MODELS][2];
    static int vcount[MODELS];
    glVertexAttribPointer(0, 3, GL_FLOAT, GL_FALSE, 0, V);
    glVertexAttribPointer(1, 3, GL_FLOAT, GL_FALSE, 0, C);
    glEnableVertexAttribArray(0);
    glEnableVertexAttribArray(1);
    glEnable(GL_DEPTH_TEST);
    frame_size(320, 240);

#ifdef NXTEST
    int mem = open(getenv("NXMEM"), O_RDWR);
    unsigned long at = 0;
#else
    int mem = open("/dev/mem", O_RDWR | O_SYNC);
    unsigned long at = NXGP_AT;
#endif
    if (mem < 0) { printf("nxgpu: /dev/mem not open\n"); return 1; }
    void *m = mmap(NULL, NXGP_ROOM, PROT_READ | PROT_WRITE, MAP_SHARED, mem, at);
    if (m == MAP_FAILED) { printf("nxgpu: 0x%lx not mapped\n", NXGP_AT); return 1; }
    volatile struct nxgp *g = m;
    const int32_t *cmd = (const int32_t *)((char *)m + 4096);
    unsigned char *px = (unsigned char *)m + NXFRAME_OFF;
    memset((void *)g, 0, sizeof *g);
    strncpy((char *)g->renderer, ren ? ren : "?", sizeof g->renderer - 1);
    g->start = (uint32_t)(now() * 1000);
    __sync_synchronize();
    g->magic = 0x5047584E;              /* 'NXGP': ready */
    printf("nxgpu: ready - NinuxOS's programs draw on the GPU (gpu library)\n");

    static const float cv[] = {
        -1,-1, 1, 1,-1, 1, 1, 1, 1, -1,-1, 1, 1, 1, 1, -1, 1, 1,   -1,-1,-1, -1, 1,-1, 1, 1,-1, -1,-1,-1, 1, 1,-1, 1,-1,-1,
        -1, 1,-1, -1, 1, 1, 1, 1, 1, -1, 1,-1, 1, 1, 1, 1, 1,-1,   -1,-1,-1, 1,-1,-1, 1,-1, 1, -1,-1,-1, 1,-1, 1, -1,-1, 1,
         1,-1,-1, 1, 1,-1, 1, 1, 1, 1,-1,-1, 1, 1, 1, 1,-1, 1,   -1,-1,-1, -1,-1, 1, -1, 1, 1, -1,-1,-1, -1, 1, 1, -1, 1,-1 };
    static const uint32_t cc[6] = { 0xFF4C4C, 0x4CFF4C, 0x4C4CFF, 0xFFFF4C, 0xFF4CFF, 0x4CFFFF };

    double beat = now();
    for (;;) {
        if (g->ask == g->done) {
            usleep(500);
            if (now() - beat > 0.1) { g->alive++; beat = now(); }
            continue;
        }
        __sync_synchronize();
        uint32_t ask = g->ask, len = g->len;
        int w = g->width, h = g->height;
        if (w < 16) w = 16;
        if (h < 16) h = 16;
        if (w > MAXW) w = MAXW;
        if (h > MAXH) h = MAXH;
        if (len > NXGP_CMDS) len = NXGP_CMDS;
        double t0 = now();
        frame_size(w, h);
        float pr[16], mv[16], rot[16], mvp[16], view[16], vt[16];
        ident(pr); ident(mv); ident(rot); ident(view);
        view[14] = -5;
        glUniform3f(fogc_at, 0, 0, 0);
        glUniform2f(fogr_at, 0, 0);
        float camz = 5, mx = 0, my = 0, mz = 0;
        {
            float f = 1.0f / tanf(30 * 3.14159265f / 180), asp = (float)w / h, zn = 0.1f, zf = 100;
            float q[16] = { f / asp,0,0,0, 0,f,0,0, 0,0,(zf + zn) / (zn - zf),-1, 0,0,2 * zf * zn / (zn - zf),0 };
            memcpy(pr, q, 64);
        }
        glClearColor(0, 0, 0, 1);
        glClear(GL_COLOR_BUFFER_BIT | GL_DEPTH_BUFFER_BIT);
        uint32_t i = 0, n = len / 4, err = 0;
        while (i < n && !err) {
            int32_t op = cmd[i++];
            if (op == 0) break;
            if (op == 1 && i + 1 <= n) {
                uint32_t c = cmd[i++];
                glClearColor(((c >> 16) & 255) / 255.0f, ((c >> 8) & 255) / 255.0f, (c & 255) / 255.0f, 1);
                glClear(GL_COLOR_BUFFER_BIT | GL_DEPTH_BUFFER_BIT);
            } else if (op == 2 && i + 2 <= n) {
                float fov = fx(cmd[i]); camz = fx(cmd[i + 1]); i += 2;
                ident(view); view[14] = -camz;
                if (fov < 5) fov = 5;
                if (fov > 170) fov = 170;
                float f = 1.0f / tanf(fov * 3.14159265f / 360), asp = (float)w / h, zn = 0.1f, zf = 100 + camz * 2;
                float q[16] = { f / asp,0,0,0, 0,f,0,0, 0,0,(zf + zn) / (zn - zf),-1, 0,0,2 * zf * zn / (zn - zf),0 };
                memcpy(pr, q, 64);
            } else if (op == 3 && i + 3 <= n) {
                float a = fx(cmd[i]) * 3.14159265f / 180, b = fx(cmd[i + 1]) * 3.14159265f / 180,
                      c = fx(cmd[i + 2]) * 3.14159265f / 180;
                i += 3;
                float rx[16] = { 1,0,0,0, 0,cosf(a),sinf(a),0, 0,-sinf(a),cosf(a),0, 0,0,0,1 };
                float ry[16] = { cosf(b),0,-sinf(b),0, 0,1,0,0, sinf(b),0,cosf(b),0, 0,0,0,1 };
                float rz[16] = { cosf(c),sinf(c),0,0, -sinf(c),cosf(c),0,0, 0,0,1,0, 0,0,0,1 };
                mul(rot, ry, rx); mul(rot, rot, rz);
            } else if (op == 4 && i + 3 <= n) {
                mx = fx(cmd[i]); my = fx(cmd[i + 1]); mz = fx(cmd[i + 2]); i += 3;
            } else if (op == 7 && i + 2 <= n) {
                uint32_t id = cmd[i], k = cmd[i + 1];
                i += 2;
                if (id >= MODELS || k > MAXV / 3 || i + k * 12 > n) { err = 3; break; }
                nv = 0;
                for (uint32_t j = 0; j < k * 3; j++, i += 4) corner(fx(cmd[i]), fx(cmd[i + 1]), fx(cmd[i + 2]), cmd[i + 3], 1);
                if (!vbo[id][0]) glGenBuffers(2, vbo[id]);
                glBindBuffer(GL_ARRAY_BUFFER, vbo[id][0]);
                glBufferData(GL_ARRAY_BUFFER, nv * 12, V, GL_STATIC_DRAW);
                glBindBuffer(GL_ARRAY_BUFFER, vbo[id][1]);
                glBufferData(GL_ARRAY_BUFFER, nv * 12, C, GL_STATIC_DRAW);
                glBindBuffer(GL_ARRAY_BUFFER, 0);
                vcount[id] = nv;
                g->models++;
            } else if (op == 8 && i + 1 <= n) {
                uint32_t id = cmd[i++];
                if (id >= MODELS || !vcount[id]) continue;
                float tr[16];
                ident(tr); tr[12] = mx; tr[13] = my; tr[14] = mz;
                mul(mv, tr, rot); mul(vt, view, mv); mul(mvp, pr, vt);
                glUniformMatrix4fv(mvp_at, 1, GL_FALSE, mvp);
                glBindBuffer(GL_ARRAY_BUFFER, vbo[id][0]);
                glVertexAttribPointer(0, 3, GL_FLOAT, GL_FALSE, 0, 0);
                glBindBuffer(GL_ARRAY_BUFFER, vbo[id][1]);
                glVertexAttribPointer(1, 3, GL_FLOAT, GL_FALSE, 0, 0);
                glDrawArrays(GL_TRIANGLES, 0, vcount[id]);
                glBindBuffer(GL_ARRAY_BUFFER, 0);
                glVertexAttribPointer(0, 3, GL_FLOAT, GL_FALSE, 0, V);
                glVertexAttribPointer(1, 3, GL_FLOAT, GL_FALSE, 0, C);
            } else if (op == 9 && i + 1 <= n) {
                uint32_t id = cmd[i++];
                if (id < MODELS && vbo[id][0]) { glDeleteBuffers(2, vbo[id]); vbo[id][0] = vbo[id][1] = 0; vcount[id] = 0; }
            } else if (op == 10 && i + 5 <= n) {
                float ex = fx(cmd[i]), ey = fx(cmd[i + 1]), ez = fx(cmd[i + 2]);
                float yw = fx(cmd[i + 3]) * 3.14159265f / 180, pt = -fx(cmd[i + 4]) * 3.14159265f / 180;
                i += 5;
                float rx[16] = { 1,0,0,0, 0,cosf(pt),sinf(pt),0, 0,-sinf(pt),cosf(pt),0, 0,0,0,1 };
                float ry[16] = { cosf(yw),0,-sinf(yw),0, 0,1,0,0, sinf(yw),0,cosf(yw),0, 0,0,0,1 };
                float tp[16];
                ident(tp); tp[12] = -ex; tp[13] = -ey; tp[14] = -ez;
                mul(view, rx, ry); mul(view, view, tp);
            } else if (op == 11 && i + 3 <= n) {
                uint32_t c = cmd[i];
                glUniform3f(fogc_at, ((c >> 16) & 255) / 255.0f, ((c >> 8) & 255) / 255.0f, (c & 255) / 255.0f);
                glUniform2f(fogr_at, fx(cmd[i + 1]), fx(cmd[i + 2]));
                i += 3;
            } else if ((op == 5 && i + 1 <= n) || (op == 6 && i + 1 <= n)) {
                float tr[16];
                ident(tr); tr[12] = mx; tr[13] = my; tr[14] = mz;
                mul(mv, tr, rot); mul(vt, view, mv); mul(mvp, pr, vt);
                glUniformMatrix4fv(mvp_at, 1, GL_FALSE, mvp);
                nv = 0;
                if (op == 5) {
                    uint32_t k = cmd[i++];
                    if (k > MAXV / 3 || i + k * 12 > n) { err = 1; break; }
                    for (uint32_t j = 0; j < k * 3; j++, i += 4) corner(fx(cmd[i]), fx(cmd[i + 1]), fx(cmd[i + 2]), cmd[i + 3], 1);
                } else {
                    float s = fx(cmd[i++]);
                    for (int j = 0; j < 36; j++)
                        corner(cv[j * 3] * s, cv[j * 3 + 1] * s, cv[j * 3 + 2] * s, cc[j / 6], 0.6f + 0.4f * ((j % 3) == 1));
                }
                glDrawArrays(GL_TRIANGLES, 0, nv);
            } else err = 2;
        }
        glReadPixels(0, 0, w, h, GL_RGBA, GL_UNSIGNED_BYTE, px);
        g->fwidth = w; g->fheight = h; g->err = err;
        g->frames++;
        g->ms_last = (now() - t0) * 1000;
        __sync_synchronize();
        g->done = ask;
    }
}
