#!/usr/bin/env python3
"""THIS GAME ONLY in xRay (tube f1-07, 10 Dec 2026): the real xt3d bench and two games, hidden, in Python.
    ~/projects/xtalk_py/.venv/bin/python -I ~/projects/LIB_SCREENS/tests/t89_glow_per_game_xray.py
Settings go to _out_t89/config_xray, never the user's. Pictures: _out_t89/xray_*.png
"""
import os, shutil, sys
P = os.path.expanduser('~/projects/')
sys.path.insert(0, P + 'xtalk_py')
from xtalk.session import Session                        # noqa: E402
OUT = P + 'LIB_SCREENS/tests/_out_t89'
CFG = OUT + '/config_xray'
shutil.rmtree(CFG, ignore_errors=True)
os.makedirs(CFG)
bad = []


def ck(what, got, want):
    print('PASS' if str(got) == str(want) else 'FAIL', what, '' if str(got) == str(want) else 'got [%s] want [%s]' % (got, want))
    if str(got) != str(want):
        bad.append(what)


s = Session('VectorToss')
do = lambda x: s.step(x)[1]                              # noqa: E731


def vals():
    do('run global gT89V;;put Screens.GlowSettings() into tA;;put tA["on"] & comma & tA["amount"] & comma & Screens.GlowOwn() into gT89V')
    return do('eval gT89V')


row = lambda r: do('eval field "ScreensGlowValue_%s" of group "ScreensGlow"' % r)      # noqa: E731
do('frames 5')
print('the settings folder here, before the test points it elsewhere:', do('eval Config.Folder()'))
do('run Config.UseFolder "%s"' % CFG)
for k, v in (('on', 'true'), ('amount', '150'), ('size', '6'), ('lines', 'true'), ('wipe', 'game')):
    do('run Config.Set "neon", "%s", "%s"' % (k, v))
print('where the settings really go here:', do('eval there is a file Config.File("neon")'))
do('run xbPlayGame "VectorToss"')
do('frames 200')
ck('VectorToss: as every game', vals(), 'true,150,false')
do('run Screens.GlowOpen')
do('frames 3')
ck('the panel has the row, OFF', row('game'), 'OFF')
ck('the label fits its field', do('eval (the formattedWidth of field "ScreensGlowLabel_game" of group "ScreensGlow" <= the width of field "ScreensGlowLabel_game" of group "ScreensGlow")'), 'true')
do('snap %s/xray_panel_off.png' % OUT)
do('run Screens.GlowDo "game,1"')
do('run Screens.GlowDo "amount,1"')
do('frames 3')
ck('ON, 200% for VectorToss', row('game') + '/' + row('amount') + '/' + vals(), 'ON/200%/true,200,true')
do('snap %s/xray_panel_on.png' % OUT)
do('run Screens.GlowDo "on,1"')
do('frames 3')
ck("VectorToss: the glow pass is off", do('eval item 2 of Neon.State()'), 'false')
do('run xbPlayGame "DotMazeLean"')
do('frames 60')
ck('DotMazeLean: every game still 150', vals(), 'true,150,false')
ck('DotMazeLean: the panel of VectorToss is gone', do('eval Screens.GlowShown()'), 'false')
do('run Config.UseFolder "%s"' % CFG)
do('run xbPlayGame "VectorToss"')
do('frames 60')
ck('VectorToss again, from the file: its own', vals() + '/' + do('eval item 2 of Neon.State()'), 'false,200,true/false')
do('run Screens.GlowOpen')
print('step:', do('run Screens.GlowDo "game,1"'))
do('frames 3')
ck('OFF again: as every game', row('game') + '/' + vals(), 'OFF/true,150,false')
do('run Screens.GlowDo "CLOSE"')
do('run xbStopGame')
do('run Screens.GlowOpen')
ck('no game on: no row', do('eval there is a field "ScreensGlowValue_game" of group "ScreensGlow"'), 'false')
ck('no script errors', do('errors'), 'none')
s.close()
print('ALL PASS' if not bad else '%d FAILED' % len(bad))
