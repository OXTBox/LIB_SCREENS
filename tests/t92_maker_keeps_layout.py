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
# s1-05, s1-22: the owner's stack from before the colours gets the new controls and the layout of the owner's sketch of 13 Dec
# (evening), from which the places in Mk.SketchPlaces were taken; a control the sketch does not name stays where it was
ALL = f'''local i, tL, tOwn
put empty into tLog
lock messages
go invisible stack "{S}"
repeat with i = 1 to the number of controls of card 1 of this stack
put the long id of control i of card 1 of this stack into tL
if tL contains "ScreensMenu" or the short name of control i of card 1 of this stack begins with "ScreensMenu" then next repeat
put "-" into tOwn
if word 1 of the owner of control i of card 1 of this stack is "group" then put the short name of the owner of control i of card 1 of this stack into tOwn
put the short name of control i of card 1 of this stack & "|" & the rect of control i of card 1 of this stack & "|" & tOwn & return after tLog
end repeat'''
open(S, 'wb').write(subprocess.run(['git', '-C', L, 'show', 'df63d3a:menu_maker/Menu_Screen_Maker.livecode'], capture_output=True).stdout)


def rows():
    return {a[0]: (a[1], a[2]) for a in (l.split('|') for l in x('beyond', ALL).split('\n')) if len(a) == 3}


was = rows()
places = dict(re.findall(r'(\w+),(\d+,\d+,\d+,\d+)', open(M + '/maker_script.livecodescript').read().split('function Mk.SketchPlaces')[1].split('end Mk.SketchPlaces')[0]))
out = put(); ck('the older stack gets the new controls', 'new ones' in out, out)
now = rows()
ck('nothing is lost', len(was) > 25 and set(was) <= set(now), set(was) - set(now))
ck('41 controls where the sketch has them', len(places) == 41 and all(now.get(n, ('',))[0] == r for n, r in places.items()), [(n, r, now.get(n)) for n, r in places.items() if now.get(n, ('',))[0] != r])
ck('the rest where it was', [n for n in was if n not in places and n != 'FontList' and now[n][0] != was[n][0]] == [], [n for n in was if n not in places and now[n][0] != was[n][0]])
ck('tabs where the sketch has them', (now['Layers Tab Menu'][0], now['Font Renderer Tab Menu'][0]) == ('2,36,407,638', '6,70,404,638'))
ck('groups as in the sketch', [now[n][1] for n in ('Size', 'List', 'Font', 'FontMore', 'VectorFont', 'VectorFontMore', 'Font_List_Group', 'Vector_Font_List_Group', 'FileMenu')] == ['Menu_Properties_Group'] * 2 + ['Font_List_Group'] * 2 + ['Vector_Font_List_Group'] * 2 + ['Menu_Properties_Group'] * 2 + ['-'], [now[n] for n in ('Size', 'List', 'Font', 'VectorFont')])
ck('Fade is on the Game tab, under the list, which is half as high', now['GameList'] == ('14,72,397,350', 'Game_Properties_Group') and now['Fade'] == ('62,364,353,384', 'Game_Properties_Group') and now['L_Fade'][1] == now['FadeNow'][1] == 'Game_Properties_Group', [now.get(n) for n in ('GameList', 'Fade', 'L_Fade', 'FadeNow')])
DOES = {'L_Does': '255,320,397,342', 'Does': '255,344,397,368', 'L_Needs': '255,376,397,398', 'Needs': '255,400,397,424', 'L_There': '255,432,397,454', 'There_no': '255,456,326,480', 'There_yes': '326,456,397,480'}
ck('what an item does and needs: under the list, in the Menu tab', all(now.get(n) == (r, 'Menu_Properties_Group') for n, r in DOES.items()), [now.get(n) for n in DOES])
def apart(a, b):
    (l, t, r, u), (m, v, s, w) = ([int(x) for x in q.split(',')] for q in (a, b)); return r <= m or s <= l or u <= v or w <= t
ck('and on nothing else there', all(apart(r, now[o][0]) for r in DOES.values() for o in now if o not in DOES and now[o][1].endswith(('_Group',)) and now[o][1] not in ('Game_Properties_Group', 'Overlay_Properties_Group', 'Script_Properties_Group') and not o.endswith('_Group')), '')
out = put(); ck('a second time adds nothing', out.endswith('untouched'), out)
x('beyond', f'''go invisible stack "{S}"
delete button "Color_Glow" of card 1 of this stack
save this stack''')
put()
got = x('lc963', f'''go invisible stack "{S}"
put there is a button "Color_Glow" of card 1 of this stack into tLog''')
ck('a control the owner deletes stays away, and it still opens', got == 'false', got)
print('FAILED %d' % bad if bad else 'ALL PASS')
