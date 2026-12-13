#!/usr/bin/env python3
"""put_script: maker_script.livecodescript -> the script of Menu_Screen_Maker.livecode (no window needed).

    python3 -I put_script.py

The stack holds the window's layout, which the owner may change and save: only its script is replaced here, never a control.
A later step's new controls are added once (Mk.AddNew in the script), in free places.
No stack there: it is made, and the script builds the window once (Mk.Build).
When the script IN the stack was changed since the last put (someone edited it in the IDE), nothing is replaced: that script is
written to maker_script_FROM_STACK.livecodescript; bring its changes into maker_script.livecodescript, then run with --over.
Close the stack in the IDE first: saving it there afterwards would bring the old script back.
"""
import os, subprocess, sys, tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
LC = os.environ.get('LC_SERVER', os.path.expanduser('~/projects/LIB_BIN/livecode-server/9.6.3-linux-x64/livecode-community-server'))
BODY = """<?lc
global gWhat
put "%(here)s/maker_script.livecodescript" into tText
put "%(stack)s" into tFile
put textDecode(url ("binfile:" & tText), "UTF-8") into tScript
lock messages
put there is a file tFile into tOld
if tOld then
   put the short name of stack tFile into tS
   put the uPutScript of stack tS into tWas
   if tWas is not base64Encode(sha1Digest(the script of stack tS)) and "%(over)s" is not "yes" then
      put textEncode(the script of stack tS, "UTF-8") into url ("binfile:%(here)s/maker_script_FROM_STACK.livecodescript")
      put "STOPPED: the script in the stack was changed there; it is now in maker_script_FROM_STACK.livecodescript" & return
      quit 1
   end if
else
   put "Menu_Screen_Maker" into tS
   create invisible stack tS
end if
set the script of stack tS to tScript
if the result is not empty then
   put "DOES NOT COMPILE, nothing saved: " & the result & return
   quit 1
end if
if not tOld then
   -- the script finds the library from the stack's file name
   save stack tS as tFile
   set the defaultStack to tS
   dispatch function "Mk.UseScreens" to stack tS
   dispatch "Mk.Build" to stack tS
   set the defaultStack to tS
   go card "Maker"
   set the visible of stack tS to true
end if
put the number of controls of card "Maker" of stack tS into tCount
if tOld then
   set the defaultStack to tS
   dispatch "Mk.AddNew" to stack tS
end if
put the number of controls of card "Maker" of stack tS - tCount into tCount
set the uPutScript of stack tS to base64Encode(sha1Digest(the script of stack tS))
save stack tS as tFile
if the result is not empty then put "NOT SAVED: " & the result & return
if tOld then
   put "script put into the stack, its controls untouched" into tSaid
   if tCount > 0 then put ", " & tCount & " new ones added" after tSaid
   put tSaid & return
else
   put "new stack built, " & the number of controls of card "Maker" of stack tS & " controls" & return
end if
?>
"""


def main():
    stack = os.path.join(HERE, 'Menu_Screen_Maker.livecode')
    with tempfile.TemporaryDirectory() as tmp:
        f = os.path.join(tmp, 'put.lc')
        with open(f, 'w', encoding='utf-8') as o:
            o.write(BODY % {'here': HERE, 'stack': stack, 'over': 'yes' if '--over' in sys.argv[1:] else 'no'})
        p = subprocess.run([LC, f], capture_output=True, text=True, timeout=120)
    out = (p.stdout + p.stderr).strip()
    print(out)
    return 0 if 'put into the stack' in out or 'new stack built' in out else 1


if __name__ == '__main__':
    sys.exit(main())
