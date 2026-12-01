/* nxgl.c - the 3D test of the guest of NinuxOS (v3.2.61; the GPU path, step 5b).
 *
 * Draws a turning cube on the GPU NinuxOS lent the guest (nouveau, Mesa: EGL on GBM, OpenGL ES 2, no window: a
 * framebuffer object), reads every frame back and hands it to NinuxOS: the frame is written into the guest's memory
 * at NXFR_AT (a place Linux was not given as RAM), and a 32-bit OUT to port 0xEC says "a frame is there" - NinuxOS
 * copies it onto its own screen. At the end: the renderer (what Mesa says drew it), the frames, the time.
 * Built with tools/guest/nxgl/build.sh against the Mesa of tools/guest (no LLVM: nouveau only).
 */
#include <EGL/egl.h>
#include <EGL/eglext.h>
#include <GLES2/gl2.h>
#include <gbm.h>
#include <fcntl.h>
#include <math.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/io.h>
#include <sys/mman.h>
#include <time.h>
#include <unistd.h>

#define NXFR_AT   0x1F000000UL          /* guest-physical: 496 MB, 16 MB that are not RAM to Linux */
#define NXFR_ROOM 0x1000000UL
#define W 640
#define H 480
#define SECONDS 12

struct nxfr {                           /* what NinuxOS reads at NXFR_AT */
    uint32_t magic, width, height, frame;   /* 'NXFR' */
    uint32_t ms, fps10, done, pad;
    char renderer[96];
};

static double now(void) { struct timespec t; clock_gettime(CLOCK_MONOTONIC, &t); return t.tv_sec + t.tv_nsec / 1e9; }

static GLuint shader(GLenum kind, const char *src)
{
    GLuint s = glCreateShader(kind);
    glShaderSource(s, 1, &src, NULL);
    glCompileShader(s);
    GLint ok = 0;
    glGetShaderiv(s, GL_COMPILE_STATUS, &ok);
    if (!ok) { char log[512]; glGetShaderInfoLog(s, 512, NULL, log); printf("nxgl: shader: %s\n", log); }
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

int main(void)
{
    setvbuf(stdout, NULL, _IOLBF, 0);    /* each line at once (stdout is /dev/kmsg) */
    printf("nxgl: the 3D test of NinuxOS's guest\n");
    int fd = open("/dev/dri/renderD128", O_RDWR);
    if (fd < 0) fd = open("/dev/dri/card0", O_RDWR);
    if (fd < 0) { printf("nxgl: no DRM device\n"); return 1; }
    struct gbm_device *gbm = gbm_create_device(fd);
    if (!gbm) { printf("nxgl: gbm_create_device failed\n"); return 1; }
    PFNEGLGETPLATFORMDISPLAYEXTPROC gpd = (void *)eglGetProcAddress("eglGetPlatformDisplayEXT");
    EGLDisplay dpy = gpd ? gpd(EGL_PLATFORM_GBM_KHR, gbm, NULL) : eglGetDisplay((EGLNativeDisplayType)gbm);
    EGLint maj, min;
    if (!eglInitialize(dpy, &maj, &min)) { printf("nxgl: eglInitialize failed (0x%x)\n", eglGetError()); return 1; }
    eglBindAPI(EGL_OPENGL_ES_API);
    EGLint ca[] = { EGL_CONTEXT_CLIENT_VERSION, 2, EGL_NONE };
    EGLContext ctx = eglCreateContext(dpy, EGL_NO_CONFIG_KHR, EGL_NO_CONTEXT, ca);
    if (ctx == EGL_NO_CONTEXT) { printf("nxgl: no context (0x%x)\n", eglGetError()); return 1; }
    if (!eglMakeCurrent(dpy, EGL_NO_SURFACE, EGL_NO_SURFACE, ctx)) { printf("nxgl: eglMakeCurrent failed\n"); return 1; }
    const char *ren = (const char *)glGetString(GL_RENDERER);
    printf("nxgl: EGL %d.%d, GL_RENDERER: %s\nnxgl: GL_VERSION: %s\n", maj, min, ren, glGetString(GL_VERSION));

    GLuint fb, rb[2];                   /* the picture: a framebuffer object, colour and depth */
    glGenFramebuffers(1, &fb);
    glBindFramebuffer(GL_FRAMEBUFFER, fb);
    glGenRenderbuffers(2, rb);
    glBindRenderbuffer(GL_RENDERBUFFER, rb[0]);
    glRenderbufferStorage(GL_RENDERBUFFER, 0x8058 /* GL_RGBA8_OES */, W, H);
    glFramebufferRenderbuffer(GL_FRAMEBUFFER, GL_COLOR_ATTACHMENT0, GL_RENDERBUFFER, rb[0]);
    glBindRenderbuffer(GL_RENDERBUFFER, rb[1]);
    glRenderbufferStorage(GL_RENDERBUFFER, GL_DEPTH_COMPONENT16, W, H);
    glFramebufferRenderbuffer(GL_FRAMEBUFFER, GL_DEPTH_ATTACHMENT, GL_RENDERBUFFER, rb[1]);
    if (glCheckFramebufferStatus(GL_FRAMEBUFFER) != GL_FRAMEBUFFER_COMPLETE) printf("nxgl: framebuffer not complete\n");

    GLuint p = glCreateProgram();
    glAttachShader(p, shader(GL_VERTEX_SHADER,
        "attribute vec3 pos; attribute vec3 col; uniform mat4 mvp; varying vec3 c;"
        "void main() { c = col; gl_Position = mvp * vec4(pos, 1.0); }"));
    glAttachShader(p, shader(GL_FRAGMENT_SHADER,
        "precision mediump float; varying vec3 c; void main() { gl_FragColor = vec4(c, 1.0); }"));
    glBindAttribLocation(p, 0, "pos");
    glBindAttribLocation(p, 1, "col");
    glLinkProgram(p);
    glUseProgram(p);
    static const float v[] = {          /* a cube: 6 faces, 2 triangles each, a colour a face */
        -1,-1, 1, 1,-1, 1, 1, 1, 1, -1,-1, 1, 1, 1, 1, -1, 1, 1,   -1,-1,-1, -1, 1,-1, 1, 1,-1, -1,-1,-1, 1, 1,-1, 1,-1,-1,
        -1, 1,-1, -1, 1, 1, 1, 1, 1, -1, 1,-1, 1, 1, 1, 1, 1,-1,   -1,-1,-1, 1,-1,-1, 1,-1, 1, -1,-1,-1, 1,-1, 1, -1,-1, 1,
         1,-1,-1, 1, 1,-1, 1, 1, 1, 1,-1,-1, 1, 1, 1, 1,-1, 1,   -1,-1,-1, -1,-1, 1, -1, 1, 1, -1,-1,-1, -1, 1, 1, -1, 1,-1 };
    static const float fc[6][3] = { {1,.3,.3}, {.3,1,.3}, {.3,.3,1}, {1,1,.3}, {1,.3,1}, {.3,1,1} };
    float c[36 * 3];
    for (int i = 0; i < 36; i++) for (int k = 0; k < 3; k++) c[i * 3 + k] = fc[i / 6][k] * (0.6f + 0.4f * ((i % 3) == 1));
    glVertexAttribPointer(0, 3, GL_FLOAT, GL_FALSE, 0, v);
    glVertexAttribPointer(1, 3, GL_FLOAT, GL_FALSE, 0, c);
    glEnableVertexAttribArray(0);
    glEnableVertexAttribArray(1);
    glEnable(GL_DEPTH_TEST);
    glViewport(0, 0, W, H);
    GLint mvp = glGetUniformLocation(p, "mvp");

    int mem = open("/dev/mem", O_RDWR | O_SYNC);
    volatile struct nxfr *fr = NULL;
    unsigned char *px = NULL;
    if (mem >= 0) {
        void *m = mmap(NULL, NXFR_ROOM, PROT_READ | PROT_WRITE, MAP_SHARED, mem, NXFR_AT);
        if (m != MAP_FAILED) { fr = m; px = (unsigned char *)m + 4096; }
    }
    if (!fr) printf("nxgl: /dev/mem at 0x%lx not open: the frames stay in the guest\n", NXFR_AT);
    int port = iopl(3) == 0;            /* (the guest's kernel needs CONFIG_X86_IOPL_IOPERM for it - v3.2.62) */
    if (!port) printf("nxgl: iopl(3) refused: NinuxOS is not told of the frames (they are drawn all the same)\n");
    else printf("nxgl: every frame goes to NinuxOS's screen (port 0xEC, 0x%lx)\n", NXFR_AT);
    if (fr) { memset((void *)fr, 0, sizeof *fr); fr->magic = 0x5246584E; fr->width = W; fr->height = H;
              strncpy((char *)fr->renderer, ren ? ren : "?", sizeof fr->renderer - 1); }

    double t0 = now(), t;
    int n = 0;
    while ((t = now() - t0) < SECONDS) {
        float a = t * 1.3f, b = t * 0.7f;
        float rx[16] = { 1,0,0,0, 0,cosf(a),sinf(a),0, 0,-sinf(a),cosf(a),0, 0,0,0,1 };
        float ry[16] = { cosf(b),0,-sinf(b),0, 0,1,0,0, sinf(b),0,cosf(b),0, 0,0,0,1 };
        float f = 1.0f / tanf(0.6f), asp = (float)W / H, zn = 1, zf = 20;
        float pr[16] = { f / asp,0,0,0, 0,f,0,0, 0,0,(zf + zn) / (zn - zf),-1, 0,0,2 * zf * zn / (zn - zf),0 };
        float tr[16] = { 1,0,0,0, 0,1,0,0, 0,0,1,0, 0,0,-5,1 };
        float m[16];
        mul(m, ry, rx); mul(m, tr, m); mul(m, pr, m);
        glUniformMatrix4fv(mvp, 1, GL_FALSE, m);
        glClearColor(0.05f, 0.05f, 0.12f + 0.05f * sinf(t), 1);
        glClear(GL_COLOR_BUFFER_BIT | GL_DEPTH_BUFFER_BIT);
        glDrawArrays(GL_TRIANGLES, 0, 36);
        if (fr) {
            glReadPixels(0, 0, W, H, GL_RGBA, GL_UNSIGNED_BYTE, px);
            fr->frame = n + 1;
            if (port) outl((uint32_t)NXFR_AT, 0xEC);
        } else glFinish();
        n++;
    }
    glFinish();
    t = now() - t0;
    printf("nxgl: %d frames in %.2f s = %.1f frames a second (each read back and shown by NinuxOS)\n", n, t, n / t);
    printf("nxgl: drawn by: %s\n", ren);
    if (fr) { fr->ms = t * 1000; fr->fps10 = n * 10 / t; fr->done = 1; if (port) outl((uint32_t)NXFR_AT, 0xEC); }
    return 0;
}
