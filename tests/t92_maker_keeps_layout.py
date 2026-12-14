#!/usr/bin/env python3
"""LIB_SCREENS s1-04 (13 Dec 2026): the Menu Screen Maker keeps layout changes the owner saves.
    python3 -I tests/t92_maker_keeps_layout.py
On a copy: move and size controls and the window, save, put a new script in (put_script.py), open it again in both engines:
everything is where it was put. And a script edited inside the stack is never replaced without a word."""
import os, re, shutil, subprocess
L = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(L, 'tests', '_out_t92'); M = os.path.join(W, 'menu_maker'); S = M + '/Menu_Screen_Maker.livecode'
RUN = os.path.join(os.path.dirname(L), 'OXT-BEYOND', 'tests', 'oxt_headless.py')
shutil.rmtree(W, ignore_errors=True); shutil.copytree(L + '/menu_maker', M); shutil.copytree(L + '/default', W + '/default')
bad = 0


def ck(name, ok, saw=''):
    global bad
    bad += not ok
    print(('PASS ' if ok else 'FAIL ') + name + ('' if ok else '  got: %s' % saw))


def x(engine, body):
    f = os.path.join(W, 'b.txt'); open(f, 'w').write(body + '\nreturn tLog\n')
    return subprocess.run(['python3', '-I', RUN, '--engine', engine, f], capture_output=True, text=True).stdout.split(']\n', 1)[-1].strip()


def put(*a):
    return subprocess.run(['python3', '-I', M + '/put_script.py', *a], capture_output=True, text=True).stdout.strip()


LOOK = f'''go invisible stack "{S}"
put the rect of field "List" of card 1 of this stack & "/" & the scrollbarWidth of field "List" of card 1 of this stack & "/" & the rect of button "Anchor" of card 1 of this stack & \\
 "/" & the width of this stack & "/" & the topLeft of this stack & "/" & (there is a button "LineUp" of card 1 of this stack) & "/" & the number of buttons of group "ScreensMenu" of card 1 of this stack into tLog'''
WANT = '250,40,400,300/18/90,260,234,290/1330/200,32/true/6'
for e in ('lc963', 'beyond'):
    x(e, f'''go invisible stack "{S}"
set the rect of field "List" of card 1 of this stack to 250,40,400,300
set the scrollbarWidth of field "List" of card 1 of this stack to 18
set the rect of button "Anchor" of card 1 of this stack to 90,260,234,290
set the width of this stack to 1330
save this stack''')
    for r in ('lc963', 'beyond'):
        got = x(r, LOOK); ck(f'saved in {e}, opened in {r}: kept', got == WANT, got)
    t = M + '/maker_script.livecodescript'
    open(t, 'a').write('-- a later script\n')
    out = put(); ck('a new script goes in', 'untouched' in out, out)
    got = x(e, LOOK); ck('the layout is still as saved', got == WANT, got)
    got = x(e, f'put the last line of the script of stack "{S}" into tLog'); ck('the new script is there', got == '-- a later script', got)
    if e == 'lc963':
        shutil.rmtree(M); shutil.copytree(L + '/menu_maker', M)
x('beyond', f'''put the script of stack "{S}" into tLog
set the script of stack "{S}" to tLog & return & "-- edited in the IDE"
save stack "{S}"
put empty into tLog''')
out = put(); ck('a script edited in the stack stops it', out.startswith('STOPPED'), out)
f = M + '/maker_script_FROM_STACK.livecodescript'
ck('and is handed over', os.path.exists(f) and open(f).read().rstrip().endswith('-- edited in the IDE'))
ck('--over puts ours in', 'untouched' in put('--over'))
# s1-05: the owner's stack from before the colours gets them, its own controls stay; one that is deleted stays away
ALL = f'''go invisible stack "{S}"
repeat with i = 1 to the number of controls of card 1 of this stack
if the long id of control i of card 1 of this stack contains "of group" or the short name of control i of card 1 of this stack is "ScreensMenu" then next repeat
put the short name of control i of card 1 of this stack && the rect of control i of card 1 of this stack & return after tLog
end repeat'''
open(S, 'wb').write(subprocess.run(['git', '-C', L, 'show', 'df63d3a:menu_maker/Menu_Screen_Maker.livecode'], capture_output=True).stdout)
RECTS = ALL.split('\n', 1)[1]
was = set(x('beyond', f'local i\nput empty into tLog\nlock messages\ngo invisible stack "{S}"\n' + RECTS).split('\n'))
out = put(); ck('the older stack gets the new controls', '14 new ones' in out, out)
now = set(x('beyond', 'local i\n' + ALL).split('\n'))
ck('every older control is where it was', len(was) > 25 and was <= now and len(now - was) == 14, f'{len(was)} {was - now} {now - was}')
out = put(); ck('a second time adds nothing', out.endswith('untouched'), out)
x('beyond', f'''go invisible stack "{S}"
delete button "Color_Glow" of card 1 of this stack
save this stack''')
put()
got = x('lc963', f'''go invisible stack "{S}"
put there is a button "Color_Glow" of card 1 of this stack into tLog''')
ck('a control the owner deletes stays away, and it still opens', got == 'false', got)
print('FAILED %d' % bad if bad else 'ALL PASS')
