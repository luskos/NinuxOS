# Runs the trials of lab.py and keeps the numbers in out/results.json.
#   python run.py            all of them (a few minutes: plain Python)
#   python run.py light holes ...   only those named
import json, os, sys, time
import engine as E
import lab
import lab2

TRIALS = ['light', 'per_point', 'static', 'flycatcher', 'holes', 'upscale', 'upscale_crisp', 'framegen',
          'fp16', 'supern3', 'live_texture', 'collision', 'complexity', 'soft', 'upscale2', 'upscale2_noclamp', 'framegen2', 'point_companies', 'meter', 'fisheye']


def main():
    os.makedirs('out', exist_ok=True)
    want = sys.argv[1:] or TRIALS
    path = 'out/results.json'
    results = json.load(open(path)) if os.path.exists(path) else {}
    scene = E.make_scene()
    for name in want:
        fn = getattr(lab2, 't_' + name, None) or getattr(lab, 't_' + name)
        t0 = time.perf_counter()
        if name in ('flycatcher', 'holes', 'collision', 'complexity', 'soft'):
            r = fn()
        else:
            r = fn(scene)
        secs = round(time.perf_counter() - t0, 1)
        results[name] = r
        print(f'== {name} ({secs} s)')
        print(json.dumps(r, indent=1, ensure_ascii=False))
        json.dump(results, open(path, 'w'), indent=1, ensure_ascii=False)


if __name__ == '__main__':
    main()
