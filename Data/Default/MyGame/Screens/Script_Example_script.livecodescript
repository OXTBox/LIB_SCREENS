-- the script of Script_Example.txt (s1-14): handlers named message.item, as a popup menu's items would hear them

on menuPick.hello pName, pHost
   -- Say hello: picked (a click, Return or Enter). To reach the game: dispatch "MyHandler" to pHost
   beep
end menuPick.hello

on mouseEnter.hello pName, pHost
   -- Say hello: lit (the mouse or the arrow keys came onto it)
   
end mouseEnter.hello

on menuPick.sound pName, pHost
   -- Sound: picked (a click, Return or Enter). To reach the game: dispatch "MyHandler" to pHost
   
end menuPick.sound

on arrowKey.sound pKey, pName, pHost
   -- Sound: Left or Right while it is lit (pKey: left / right)
   
end arrowKey.sound
