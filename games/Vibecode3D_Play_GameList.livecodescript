######################################################################################
## CARD SCRIPT: "Play.GameList"   GAMES  (Monday, December 14, 2026, Claude Opus; LIB_SCREENS tube s1-11)
## Our games in one scrolling list, a picture beside each: the owner's own recordings as small copies
## (LIB_GIF small_gifs.py, "thin", his pick), the lit line's GIF plays. Pick one and it plays in this same
## program; when its window closes, the list is back on the same game. Like an arcade cabinet.
## Not the Library (the owner, 13 Dec): "a type of player but not always the best type of player for the job".
## A menu screen like any other: GAMES_menu.txt beside this script (open it in the Menu Screen Maker to change
## its look). Its one line "each: game" is filled here (GameList.MenuList): every game of LIB_GAMES with a style
## in LIB_GIF/tags/game_styles.txt, not the tests. Pictures: the newest LIB_GIF/GIF_LOGS/GIF_SMALL_* (this PC
## only; a game without one gets an empty picture: no problem).
## CONTROLS  Up / Down, Page Up / Down, Home / End, the wheel: move   Return, Enter or a click: play
##           Left / Right: one style (road, ball, maze...) or all of them   Escape: pause
## ENGINE  Vibecode3D (Engine 1) in the Game Player; opens games with GameLaunch's GL.Open, as the
##         Sequential Runner does. One game at a time: the list stops itself while a game plays.
## Not in LIB_GAMES on purpose: everything that walks LIB_GAMES (tests, recordings, the catalog) would meet it.
## xRay (tube s1-12, 15 Dec): in the xt3d bench (Engine.Info("edition") is "xRay") the same list is drawn by raylib: the
## menu's controls stay hidden and the bench paints Screens.MenuScene() into its picture, the pictures as textures. A pick
## asks the bench to play the game in its own view (xbListPlay); when the game ends, the bench plays this list again.
######################################################################################

global bPaused, gGameListLast, gGameListStyle, gGameListDry, gGameListSaid

local sGames, sKeyOf, sStyles, sGrid, sWait, sStarted

constant kStylesRel = "LIB_GIF/tags/game_styles.txt"
constant kGamesRel = "LIB_GAMES/Vibecode3D_Games"
constant kLogsRel = "LIB_GIF/GIF_LOGS"
constant kLaunchRel = "LIB_DEV/livecode/game_launch.livecodescript"
constant kMenuFile = "GAMES_menu.txt"
constant kTop = 40           -- the title's band above the list (3 lines of 160 high pictures fit below it in 600)

on Game.OnStart
   Camera.Reset
   Scene.ClearAll
   Particles.Clear
   HUD.Clear
   Collision.ClearRules
   -- behind the list: a floor grid turning slowly, far off (+Y is down)
   Mesh.Define "GameList.Floor", Mesh.Grid(16, 16, 90)
   put Entity.Spawn("GameList.Floor", 0, 260, 1100, "#1E5A44") into sGrid
   Entity.SetRotationSpeed sGrid, 0, 0.004, 0
   GameList.Show
end Game.OnStart

on Game.OnUpdate
   GameList.KeepOnTop
end Game.OnUpdate

on Game.OnClick pX, pY, pButton
end Game.OnClick

on Game.OnKill pKey, pX, pY, pZ
end Game.OnKill

on Game.OnPause
end Game.OnPause

on Game.OnResume
end Game.OnResume

on Game.OnStop
   HUD.Remove "GameList.Title"
   HUD.Remove "GameList.Style"
end Game.OnStop

on Collision.Hit pA, pB
end Collision.Hit

-------------------------------------------------------------------- the list

-- the projects folder: the nearest one above this script that holds LIB_GAMES
function GameList.Projects
   local tPath
   put the uScriptFile of the owner of me into tPath
   replace "\" with "/" in tPath
   set the itemDelimiter to "/"
   repeat while the number of items of tPath > 1
      delete item -1 of tPath
      if there is a folder (tPath & "/LIB_GAMES") then return tPath
   end repeat
   return empty
end GameList.Projects

function GameList.Here
   local tPath
   put the uScriptFile of the owner of me into tPath
   replace "\" with "/" in tPath
   set the itemDelimiter to "/"
   delete item -1 of tPath
   return tPath
end GameList.Here

-- "DeadDays" -> "Dead Days", "Amazing_Couple" -> "Amazing Couple", "ConeProbe3D" -> "Cone Probe 3D"
function GameList.Title pKey
   local tOut, tC, tPrev, i
   -- by character codes: "is among the chars" would not tell A from a
   replace "_" with space in pKey
   put 32 into tPrev
   repeat with i = 1 to the number of chars of pKey
      put charToNum(char i of pKey) into tC
      if (tC >= 65 and tC <= 90 and tPrev >= 97 and tPrev <= 122) or (tC >= 48 and tC <= 57 and (tPrev < 48 or tPrev > 57) and tPrev is not 32) then put space after tOut
      put char i of pKey after tOut
      put tC into tPrev
   end repeat
   return tOut
end GameList.Title

-- the games for the style chosen (all: empty), title TAB name lines, by title; and every style there is
command GameList.ReadGames pP
   local tLine, tKey, tStyles, tStyle, tAll, tOut
   put empty into sKeyOf
   put empty into tAll
   set the itemDelimiter to tab
   repeat for each line tLine in textDecode(url ("binfile:" & pP & "/" & kStylesRel), "UTF-8")
      if char 1 of tLine is "#" or the number of items of tLine < 2 then next repeat
      put word 1 to -1 of item 1 of tLine into tKey
      put item 2 of tLine into tStyles
      replace space with empty in tStyles
      replace "?" with empty in tStyles
      set the itemDelimiter to comma
      if "tests" is among the items of tStyles then
         set the itemDelimiter to tab
         next repeat
      end if
      if there is not a file (pP & "/" & kGamesRel & "/Vibecode3D_Play_" & tKey & ".livecodescript") then
         set the itemDelimiter to tab
         next repeat
      end if
      repeat for each item tStyle in tStyles
         if tStyle is not empty and not (tStyle is among the lines of tAll) then put tStyle & return after tAll
      end repeat
      if gGameListStyle is empty or gGameListStyle is among the items of tStyles then
         put GameList.Title(tKey) & tab & tKey & return after tOut
         put tKey into sKeyOf[GameList.Title(tKey)]
      end if
      set the itemDelimiter to tab
   end repeat
   sort lines of tOut by item 1 of each
   put char 1 to -2 of tOut into sGames
   sort lines of tAll
   put char 1 to -2 of tAll into sStyles
end GameList.ReadGames

-- the library asks for the names of "each: game": title TAB picture (the game's name)
function GameList.MenuList pKind
   if pKind is not "game" then return empty
   return sGames
end GameList.MenuList

function GameList.Games
   return sGames
end GameList.Games

function GameList.Styles
   return sStyles
end GameList.Styles

-- our small GIFs: the games folder of the newest GIF_SMALL_ log (GIF_SMALL_12_14_2026-0001 counts as 202612140001)
function GameList.PictureFolder pP
   local tLogs, tF, tBest, tStamp, tBestStamp
   put pP & "/" & kLogsRel into tLogs
   if there is not a folder tLogs then return empty
   put 0 into tBestStamp
   repeat for each line tF in folders(tLogs)
      if not (tF begins with "GIF_SMALL_") or there is not a folder (tLogs & "/" & tF & "/games") then next repeat
      set the itemDelimiter to "_"
      put item 3 to -1 of tF into tStamp
      replace "-" with "_" in tStamp
      put item 3 of tStamp & item 1 of tStamp & item 2 of tStamp & item 4 of tStamp into tStamp
      if tStamp is a number and tStamp > tBestStamp then
         put tStamp into tBestStamp
         put tF into tBest
      end if
   end repeat
   if tBest is empty then return empty
   return tLogs & "/" & tBest & "/games"
end GameList.PictureFolder

-- the menu from its file (no file: the same, written here), filled, drawn under the title; lit on the last game played
command GameList.Show
   local tP, tMenu, tRect, tLit, tErr, i
   put GameList.Projects() into tP
   GameList.ReadGames tP
   put Screens.LoadMenu(GameList.Here() & "/" & kMenuFile) into tMenu
   if tMenu["error"] is not empty then
      put Screens.ReadMenu("screen 1" & cr & "anchor Center Left" & cr & "size 26" & cr & "align left" & cr & "fade 40" & cr & "picture left" & cr & \
            "item  games  *  each: game  do: play game  empty: No games") into tMenu
   end if
   Screens.MenuPictures GameList.PictureFolder(tP)
   Screens.MenuHost the long id of me, "GameList.Pick", empty, "GameList.MenuList"
   -- (an older lib_screens, still in use from before, has no painted menus: the list shows as in XT)
   try
      Screens.MenuPainted GameList.InXRay()
   catch tErr
   end try
   put 0, kTop, the width of the owner of me, the height of the owner of me into tRect
   if GameList.InXRay() and there is an image "view" of me then
      put the rect of image "view" of me into tRect
      add kTop to item 2 of tRect
   end if
   Screens.BuildMenu tMenu, the long id of me, tRect, "0,0,0"
   repeat with i = 1 to 999
      if Screens.MenuSource(i) is 0 then exit repeat
      if sKeyOf[Screens.MenuName(i)] is gGameListLast and gGameListLast is not empty then
         put i into tLit
         exit repeat
      end if
   end repeat
   if tLit is not empty then Screens.LightMenu tLit
   GameList.Heading
end GameList.Show

command GameList.Heading
   local tStyle
   -- the vector letters have no < or >: the keys are said in words
   put "ALL STYLES" into tStyle
   if gGameListStyle is not empty then put toUpper(gGameListStyle) into tStyle
   HUD.Set "GameList.Title", "GAMES", 24, 26, 18
   HUD.Set "GameList.Style", tStyle & "   " & the number of lines of sGames && "GAMES   LEFT / RIGHT: STYLE", 150, 26, 11
end GameList.Heading

-- Left / Right: the style before or after (all of them is one more, first)
command GameList.StyleStep pBy
   local tAll, tAt, i
   put "" & return & sStyles into tAll
   put 1 into tAt
   repeat with i = 1 to the number of lines of tAll
      if line i of tAll is gGameListStyle then put i into tAt
   end repeat
   put tAt + pBy into tAt
   if tAt < 1 then put the number of lines of tAll into tAt
   if tAt > the number of lines of tAll then put 1 into tAt
   put line tAt of tAll into gGameListStyle
   Screens.ClearMenu the long id of me
   GameList.Show
end GameList.StyleStep

-- in the xt3d bench: raylib draws the list (the bench paints Screens.MenuScene)
function GameList.InXRay
   local tErr
   try
      return Engine.Info("edition") is "xRay"
   catch tErr
      return false
   end try
end GameList.InXRay

-- the bench paints the menu (an older lib_screens can't: no)
function GameList.Painted
   local tErr
   try
      return Screens.MenuIsPainted()
   catch tErr
      return false
   end try
end GameList.Painted

-- the menu's control under the mouse: the engine finds it, or the library when the menu is painted by the bench
function GameList.Under
   if GameList.Painted() then return Screens.MenuControlAt(the mouseH, the mouseV)
   if the mouseControl is empty then return empty
   return the long id of the mouseControl
end GameList.Under

-- the menu above the game's lines (the player may make a new graphic for a new colour)
command GameList.KeepOnTop
   local tG
   if there is not a group "ScreensMenu" of me then exit GameList.KeepOnTop
   put the long id of group "ScreensMenu" of me into tG
   if the layer of tG + the number of controls of tG < the number of controls of me then
      if there is a group "ScreensPause" of me then exit GameList.KeepOnTop
      set the layer of tG to top
   end if
end GameList.KeepOnTop

-------------------------------------------------------------------- keys and the mouse

on rawKeyDown pKey
   if bPaused is true or Player.ConsoleTyping() or not Screens.MenuShown() then pass rawKeyDown
   if pKey is 65361 then
      GameList.StyleStep -1
      exit rawKeyDown
   end if
   if pKey is 65363 then
      GameList.StyleStep 1
      exit rawKeyDown
   end if
   if Screens.MenuKey(pKey) then exit rawKeyDown
   pass rawKeyDown
end rawKeyDown

-- the mouse lights a line only when it moves: a list that appears under a resting pointer keeps the game played last lit
-- (with mouseEnter, live 14 Dec: Deep Dive was lit instead of Dot Maze, likely the line under a resting pointer)
on mouseMove pX, pY
   local tLine, tC
   if bPaused is true or not Screens.MenuShown() then pass mouseMove
   put GameList.Under() into tC
   if tC is empty then pass mouseMove
   Screens.MenuHover tC
   pass mouseMove
end mouseMove

on mouseUp pButton
   local tLine, tC
   if bPaused is true or not Screens.MenuShown() then pass mouseUp
   put the long id of the target into tC
   if GameList.Painted() then put GameList.Under() into tC
   if tC is empty then pass mouseUp
   if the short name of tC begins with "ScreensBar" then
      Screens.MenuBarAt the mouseV
      exit mouseUp
   end if
   put Screens.MenuMouseLine(tC) into tLine
   if tLine > 0 then
      Screens.PickMenu tLine
      exit mouseUp
   end if
   pass mouseUp
end mouseUp

-------------------------------------------------------------------- playing one

on GameList.Pick pLine, pId, pDo, pName
   if sKeyOf[pName] is empty then exit GameList.Pick
   GameList.Play sKeyOf[pName]
end GameList.Pick

-- the list stops, its window hides, the game opens in its own (the engine holds one game at a time); when that window is
-- gone the list starts again. With no window to show (tests) or gGameListDry: it only says what it would play
command GameList.Play pKey
   local tWhy, tErr, tP
   put pKey into gGameListLast
   put pKey into gGameListSaid
   if gGameListDry is true or not the visible of the owner of me then
      Player.Message "Would play" && GameList.Title(pKey), 2000
      exit GameList.Play
   end if
   -- xRay: the bench plays it in its own view, then this list again (a moment later: this script is replaced)
   if GameList.InXRay() then
      send ("xbListPlay" && quote & pKey & quote) to me in 10 milliseconds
      exit GameList.Play
   end if
   put GameList.Projects() into tP
   try
      if not ("GameLaunch" is among the lines of the stacksInUse) then start using stack (tP & "/" & kLaunchRel)
   catch tErr
      Player.Message "The game launcher did not load", 4000
      exit GameList.Play
   end try
   Player.Halt empty
   Screens.ClearMenu the long id of me
   hide the owner of me
   put GL.Open(tP, pKey, false) into tWhy
   if tWhy is not empty then
      GameList.Back
      Player.Message tWhy, 6000
      exit GameList.Play
   end if
   put "Play" && pKey into sWait
   send "GameList.Wait" to me in 500 milliseconds
end GameList.Play

-- 3 times a second: is the game's window still there?
on GameList.Wait
   if sWait is not empty and there is a stack sWait then
      if the mode of stack sWait > 0 then
         send "GameList.Wait" to me in 300 milliseconds
         exit GameList.Wait
      end if
   end if
   put empty into sWait
   GameList.Back
end GameList.Wait

command GameList.Back
   show the owner of me
   go the owner of me
   Player.Start
end GameList.Back
