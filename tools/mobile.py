#!/usr/bin/env python3
# mobile.py - NinuxOS Mobile onto the Xperia PLAY in ONE command (T125; NinuxOS Mobile M0.9.44).
#
#   python tools/mobile.py                    the constructor (build/carry/loader.img), then NinuxOS Mobile (phone.elf)
#   python tools/mobile.py CONSTRUCT.elf      the constructor, then that construct instead
#   python tools/mobile.py --image IMG        one boot image only (e.g. build/carry/ninux_phone.img), nothing sent after
#
# Run it FIRST, then (when it says so) hold Search on the switched-off phone and put the cable in. Sony's bootloader
# keeps the blue light only while the PC talks to it - with nobody answering it blinks once and goes. This script is
# already listening, so it answers at once: it boots the constructor, waits for it to come up on the cable, and sends
# NinuxOS Mobile to it, then its look (build/carry/mobile.res - the pictures and the fonts, made from the mockup). Nothing is written to the phone (fastboot boot runs from RAM; a restart brings Android back).

import os
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import fastboot as fb          # noqa: E402  (our WinUSB fastboot)
import pipe_send as ps         # noqa: E402  (the constructor's pipe)

HERE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def main():
    a = sys.argv[1:]
    image = os.path.join(HERE, 'build', 'carry', 'loader.img')
    construct = os.path.join(HERE, 'build', 'carry', 'phone.elf')
    pack = os.path.join(HERE, 'build', 'carry', 'mobile.res')       # NinuxOS Mobile's look (tools/mobile/build_res.py)
    only = False
    if a and a[0] == '--image':
        image = a[1]
        only = True
    elif a:
        construct = a[0]
    mv = open(os.path.join(HERE, 'VERSION_MOBILE')).read().strip() if os.path.exists(os.path.join(HERE, 'VERSION_MOBILE')) else '?'
    print('mobile: NinuxOS Mobile M%s - %s%s' % (mv, os.path.basename(image), '' if only else ' + ' + os.path.basename(construct)))
    print('mobile: 1. the phone OFF (battery out and in, do not press Power)')
    print('mobile: 2. hold Search (the magnifier) and put the cable in - keep holding until "found the phone" here')

    t = fb.phone(120)
    print('mobile: found the phone - you may let go of Search')
    try:
        fb.boot(t, image)
    finally:
        try:
            t.close()
        except OSError:
            pass
    if only:
        if 'phone' in os.path.basename(image) and os.path.exists(pack):
            print('mobile: NinuxOS Mobile (inside the image) asks for its look - sending the pack ...')
            time.sleep(4)
            ps.send(open(pack, 'rb').read(), 100)
        print('mobile: done - the image runs on the phone')
        return 0

    print('mobile: the constructor starts on the phone; waiting for it on the cable (up to 60 s) ...')
    time.sleep(4)
    data = open(construct, 'rb').read()
    if len(data) > 1048000:
        sys.exit('mobile: %s is %d bytes - the constructor takes at most 1048000 (M0.9.54; before it 524000)' % (construct, len(data)))
    ps.send(data, 100)          # 100 x 0.5 s looking for the pipe each round
    if os.path.basename(construct) == 'phone.elf' and os.path.exists(pack):
        res = open(pack, 'rb').read()
        print('mobile: NinuxOS Mobile asks for its look - sending the pack (%d KB: the pictures, the fonts) ...' % (len(res) // 1024))
        t0 = time.time()
        ps.send(res, 100)
        print('mobile: the pack sent in %.1f s (the phone keeps it while the constructor runs)' % (time.time() - t0))
    print('mobile: sent - NinuxOS Mobile starts on the phone. First start: tap the red cross twice (top left), then twice')
    print('        (bottom right). Back on its lock screen returns to the constructor: python tools/pipe_send.py FILE again.')
    return 0


if __name__ == '__main__':
    sys.exit(main())
