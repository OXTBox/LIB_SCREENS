-- the fixture's script (t104)
on menuPick.sound pName, pHost
   global gT104Ran
   put "sound:" & the short name of pHost after gT104Ran
end menuPick.sound

on menuPick.levels pName, pHost
   global gT104Ran
   put "level:" & pName after gT104Ran
end menuPick.levels

on mouseEnter.levels pName, pHost
   global gT104Lit
   put "+" & pName after gT104Lit
end mouseEnter.levels

on mouseLeave.levels pName, pHost
   global gT104Lit
   put "-" & pName after gT104Lit
end mouseLeave.levels

on arrowKey.levels pKey, pName, pHost
   global gT104Lit
   put pKey after gT104Lit
end arrowKey.levels
