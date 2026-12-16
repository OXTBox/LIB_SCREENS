-- the fixture's script (t104)
on Item.sound pWhat, pName, pHost
   global gT104Ran
   put "sound:" & pWhat & ":" & the short name of pHost after gT104Ran
end Item.sound

on Item.levels pWhat, pName, pHost
   global gT104Ran
   put "level:" & pName after gT104Ran
end Item.levels
