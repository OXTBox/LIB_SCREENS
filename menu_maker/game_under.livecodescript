######################################################################################
## GAME UNDER THE MENU  (LIB_SCREENS, Sunday, December 13, 2026, Claude Opus; the owner's idea: see the menus over
## our real games, steered by the recordings made for the GIFs)
## The script of a hidden stack "MkGame" the Menu Screen Maker makes. It plays one Vibecode3D game of LIB_GAMES: the
## game's own card script on this stack's card, on the Vibecode3D engine library, as the Game Player does
## (LIB_DEV/livecode/game_player.livecodescript). Nothing is seen here: the lines are drawn into a group "MkGame" on the
## Maker's card, under the menu's own group.
##   Under.Play pFile, pCard, pRect, pKeys, pTell    the game's script file; the card and the place to draw in; what to
##                          press (Under.ReadKeys, empty: the usual play); the stack that hears "Mk.GameSays" once a
##                          second. The result: empty, or why not
##   Under.Pause pOn        stands still, stays in the picture
##   Under.Stop             ends it and takes its group away; the Maker then deletes this stack
##   Under.Click pX, pY, pButton   a real click on the picture that is the game's (Mk.MouseGoesTo: no menu or overlay item there)
##   Under.DoHere(pGlobals, pCode, pIsValue)   a console line runs in the game (s1-21: F4, an overlay item)
##   Under.ReadKeys(pFile)  a Sequential Runner recording (LIB_GIF/RUNNER_LOGS/<when>/NN_<Game>_NN.txt) as lines
##                          "from,to,key" and "at,click,x,y,button" (ms from its first press; the last line "end,ms")
## THE KEYS  a script can't press keys, so in this copy of the game's script `the keysDown` is the function Under.Keys().
##           The real keyboard stays with the Maker.
## THE MOUSE (s1-29) is live while it is on the picture: the Maker says where (Mk.GameMouse), before every step. The copy reads
##           Under.Mouse(), Under.MouseLoc(), MouseH(), MouseV(), Button(n) (Mk.GameScript) and can't hold, hide or move the pointer.
##           Elsewhere, and in a game that looks round by holding the pointer (Hunter, uDead), there is no mouse: gNoMouse is true.
## THE SHIP (s1-30)  a game with the handlers Game.OnMenuAim and Game.OnMenuShot (LIB_ig3d/ENGINE_CONTRACT.md) aims at the mouse while
##           the Maker's menu or overlay has "shots on"; Under.MenuShot asks it to shoot a word, its Menu.ShotLands tells the Maker.
##           Meanwhile the usual play's own clicks are left out: the person has the ship.
## LEFT OUT  sound, the loading screen, LIB_INPUT, and controls a game makes on its own card (they are on this hidden one)
## ENGINE 1 (Vibecode3D, plain xTalk)
######################################################################################

global gSceneObjects, bPaused, bPlaying, bStill, gV3DTickMS

constant kTickMS = 33
constant kClickGap = 26        -- the Game Player's ... menu lies in the top right corner: those clicks were not the game's

local sCard, sRect, sTell, sGroup       -- where it is drawn, who hears of it
local sTickMsg, sRunning, sHold, sEnded, sUsed
local sKeys, sClicks, sEndMS            -- the recording
local sPlayMS, sLastMS, sDone           -- how far the play is, and the last click given
local sFrames, sSince, sBusyMS
local sAims                             -- true: the game's ship aims at the mouse now (s1-30)
local sMouse                            -- "x,y,left,right" in the game's place; empty: no mouse

-------------------------------------------------------------------- start and stop

command Under.Play pFile, pCard, pRect, pKeys, pTell
   local tLine
   Under.Halt
   put pCard into sCard
   put pRect into sRect
   put pTell into sTell
   put empty into sMouse
   put false into sAims
   put empty into sKeys
   put empty into sClicks
   put 0 into sEndMS
   repeat for each line tLine in pKeys
      if item 1 of tLine is "end" then
         put item 2 of tLine into sEndMS
      else if item 2 of tLine is "click" then
         put tLine & return after sClicks
      else
         put tLine & return after sKeys
      end if
   end repeat
   set the uScriptFile of me to pFile
   Under.Group
   Under.Begin
   return the result
end Under.Play

-- the game from its start, with the same keys. The result: empty, or why not
command Under.Begin
   local tErr, tWas
   global gV3DEdition, gV3DHas, gLoadingBusy, gNoMouse
   if sCard is empty or not exists(sCard) then return "the window is gone"
   put the defaultStack into tWas
   set the defaultStack to the short name of me
   -- no game may hold or move the real pointer
   put true into gNoMouse
   put "XT" into gV3DEdition
   put empty into gV3DHas
   put false into gLoadingBusy
   put empty into gV3DTickMS
   put false into bStill
   put false into sHold
   put false into sEnded
   put 0 into sPlayMS
   put 0 into sDone
   put false into sAims
   try
      -- the game's window is as big as the picture, its corner at 0,0 as in the Game Player
      Vibe.Begin (0, 0, the width of me, the height of me)
      dispatch "Game.OnStart" to card 1 of me
      Vibe.Go
   catch tErr
      put Under.Why(tErr) into tErr
      if tWas is not empty and there is a stack tWas then set the defaultStack to tWas
      return tErr
   end try
   if tWas is not empty and there is a stack tWas then set the defaultStack to tWas
   put true into sRunning
   put 0 into sFrames
   put 0 into sBusyMS
   put the milliseconds into sSince
   put the milliseconds into sLastMS
   Under.Tick
   return empty
end Under.Begin

command Under.Halt
   local tErr, tWas
   if sTickMsg is not empty then cancel sTickMsg
   put empty into sTickMsg
   if sRunning is not true then exit Under.Halt
   put false into sRunning
   put the defaultStack into tWas
   set the defaultStack to the short name of me
   try
      if Vibe.Playing() then Game.Exit
   catch tErr
   end try
   if tWas is not empty and there is a stack tWas then set the defaultStack to tWas
end Under.Halt

command Under.Stop
   Under.Halt
   Under.NoGroup
end Under.Stop

command Under.Pause pOn
   put pOn is true into sHold
end Under.Pause

function Under.Paused
   return sHold is true
end Under.Paused

-- an engine error in a few words
function Under.Why pErr
   return "line" && item 2 of line 1 of pErr & ":" && item 4 to -1 of line 1 of pErr
end Under.Why

-------------------------------------------------------------------- the loop

on Under.Tick
   local tErr, tWas, tStart, tWait, tNow
   global gNoMouse
   put empty into sTickMsg
   if sRunning is not true then exit Under.Tick
   if sCard is empty or not exists(sCard) then
      Under.Halt
      exit Under.Tick
   end if
   put the milliseconds into tStart
   put kTickMS into tWait
   if gV3DTickMS is a number and gV3DTickMS >= 8 and gV3DTickMS <= 200 then put gV3DTickMS into tWait
   if sHold is true or not Under.Seen() then
      put 100 into tWait
      put tStart into sLastMS
      -- the seconds it stood still are not caught up
      put true into bPaused
   else
      if bPaused is true then Vibe.Go
      -- a slow frame is not skipped in the keys either (the engine plays at most 250 ms at once)
      add min(250, tStart - sLastMS) to sPlayMS
      put tStart into sLastMS
      if sEndMS > 0 and sPlayMS > sEndMS then
         put 0 into sPlayMS
         put 0 into sDone
      end if
      Under.AskMouse
      put the defaultStack into tWas
      set the defaultStack to the short name of me
      -- only for this step: the global is everyone's
      put (sMouse is empty) into gNoMouse
      try
         Under.Aim
         Under.Clicks
         Vibe.Step
         if Vibe.Playing() then
            Under.Draw
         else
            put true into sEnded
         end if
      catch tErr
         put Under.Why(tErr) into sEnded
      end try
      put true into gNoMouse
      if tWas is not empty and there is a stack tWas then set the defaultStack to tWas
      if sEnded is not false then
         put false into sRunning
         -- over: from the start again. An error: it stays stopped, and says why
         if sEnded is true then
            Under.Say "over"
            send "Under.Begin" to me in 1500 milliseconds
            put the result into sTickMsg
         else
            Under.Say "error", sEnded
         end if
         exit Under.Tick
      end if
      put the milliseconds into tNow
      add 1 to sFrames
      add tNow - tStart to sBusyMS
      put max(1, tWait - (tNow - tStart)) into tWait
   end if
   if the milliseconds - sSince >= 1000 then
      if sHold is true then
         Under.Say "still"
      else if sFrames > 0 then
         Under.Say "plays", round(sFrames * 1000 / (the milliseconds - sSince)), round(sBusyMS / sFrames)
      end if
      put 0 into sFrames
      put 0 into sBusyMS
      put the milliseconds into sSince
   end if
   send "Under.Tick" to me in tWait milliseconds
   put the result into sTickMsg
end Under.Tick

-- is the card it draws on the one its window shows? (not while the About card is)
function Under.Seen
   local tStack
   put the long owner of sCard into tStack
   return the long id of this card of tStack is the long id of sCard
end Under.Seen

command Under.Say pWhat, pValue, pMore
   if sTell is not empty and exists(sTell) then send "Mk.GameSays pWhat, pValue, pMore" to sTell in 0 milliseconds
end Under.Say

-------------------------------------------------------------------- what is pressed

function Under.Keys
   local tOut, tLine, tAt
   if sEndMS is 0 then
      -- the usual play (as for the GIFs): W held, left, then right, a tap of Space and Return now and then
      put 119 into tOut
      put sPlayMS mod 6000 into tAt
      if tAt > 1500 and tAt < 2700 then put comma & 65361 after tOut
      if tAt > 4000 and tAt < 5200 then put comma & 65363 after tOut
      if sPlayMS mod 900 < 120 then put comma & 32 after tOut
      if sPlayMS mod 3000 < 120 then put comma & 65293 after tOut
      return tOut
   end if
   repeat for each line tLine in sKeys
      if item 1 of tLine > sPlayMS then exit repeat
      if item 2 of tLine > sPlayMS then put comma & item 3 of tLine after tOut
   end repeat
   delete char 1 of tOut
   return tOut
end Under.Keys

command Under.Clicks
   local tLine
   if sEndMS is 0 then
      if sPlayMS div 2000 > sDone then
         put sPlayMS div 2000 into sDone
         if sAims is not true then dispatch "Game.OnClick" to card 1 of me with the width of me div 2, the height of me div 2, 1
      end if
      exit Under.Clicks
   end if
   repeat while line (sDone + 1) of sClicks is not empty and item 1 of line (sDone + 1) of sClicks <= sPlayMS
      add 1 to sDone
      put line sDone of sClicks into tLine
      if sAims is not true then dispatch "Game.OnClick" to card 1 of me with item 3 of tLine, item 4 of tLine, item 5 of tLine
   end repeat
end Under.Clicks

-------------------------------------------------------------------- the mouse (s1-29)

command Under.AskMouse
   local tErr
   put empty into sMouse
   if the uGrabs of me is true or sTell is empty or not exists(sTell) then exit Under.AskMouse
   try
      dispatch function "Mk.GameMouse" to sTell
      if the number of items of the result is 4 then put the result into sMouse
   catch tErr
      put empty into sMouse
   end try
end Under.AskMouse

-- s1-30: the game's ship aims at the mouse, or (empty) is the game's own again: that is said once
command Under.Aim
   local tOn
   put false into tOn
   if the uShoots of me is true and sMouse is not empty then
      dispatch function "Mk.ShotsOn" to sTell
      put the result is true into tOn
   end if
   if tOn then
      dispatch "Game.OnMenuAim" to card 1 of me with item 1 of sMouse, item 2 of sMouse
   else if sAims is true then
      dispatch "Game.OnMenuAim" to card 1 of me
   end if
   put tOn into sAims
end Under.Aim

-- the ship shoots the word at pX, pY (the game's place). True: a shot is on its way, Menu.ShotLands comes
function Under.MenuShot pX, pY, pId
   local tWas, tErr, tDone
   if sRunning is not true or sHold is true or the uShoots of me is not true or not Under.Seen() then return false
   put the defaultStack into tWas
   set the defaultStack to the short name of me
   put false into tDone
   try
      dispatch "Game.OnMenuShot" to card 1 of me with pX, pY, pId
      put it is "handled" into tDone
      -- the game took the mouse for it, also when it had none (the console is open): the next step gives it back
      if tDone then put true into sAims
   catch tErr
      Under.Say "error", Under.Why(tErr)
   end try
   if tWas is not empty and there is a stack tWas then set the defaultStack to tWas
   return tDone
end Under.MenuShot

-- from the game: the shot is there. A moment later, outside the game's step
on Menu.ShotLands pId
   if sTell is not empty and exists(sTell) then send "Mk.ShotLands pId" to sTell in 0 milliseconds
end Menu.ShotLands

-- as Engine.Mouse(): "x,y,true / false", or empty
function Under.Mouse
   return item 1 to 3 of sMouse
end Under.Mouse

-- games that ask the mouse itself: with no mouse it rests in the middle, no button down
function Under.MouseLoc
   if sMouse is empty then return (the width of me div 2) & comma & (the height of me div 2)
   return item 1 to 2 of sMouse
end Under.MouseLoc

function Under.MouseH
   return item 1 of Under.MouseLoc()
end Under.MouseH

function Under.MouseV
   return item 2 of Under.MouseLoc()
end Under.MouseV

function Under.Button pN
   if pN is 1 and item 3 of sMouse is true then return "down"
   if pN is 3 and item 4 of sMouse is true then return "down"
   return "up"
end Under.Button

-- instead of moving the pointer or changing its shape: nothing
command Under.NoPointer
end Under.NoPointer

-- A real click on the Maker's picture, in the game's own place (0,0 its corner)
command Under.Click pX, pY, pButton
   local tWas, tErr
   if sRunning is not true or sHold is true then exit Under.Click
   put the defaultStack into tWas
   set the defaultStack to the short name of me
   try
      dispatch "Game.OnClick" to card 1 of me with pX, pY, pButton
   catch tErr
      Under.Say "error", Under.Why(tErr)
   end try
   if tWas is not empty and there is a stack tWas then set the defaultStack to tWas
end Under.Click

-- s1-21: a console line (the Maker's F4, or an overlay item's) runs here: "this card" is the game's, the engine's calls work.
-- No try: an error goes up to lib_console, which says it (as in the Game Player)
function Under.DoHere pGlobals, pCode, pIsValue
   local tAnswer, tWas
   put the defaultStack into tWas
   set the defaultStack to the short name of me
   if pIsValue then
      do pGlobals & cr & "put (" & pCode & ") into tAnswer"
   else
      do pGlobals & cr & pCode
      put the result into tAnswer
   end if
   -- standing still: drawn once, so what the line changed shows
   if sRunning is true and sHold is true then Under.Draw
   if tWas is not empty and there is a stack tWas then set the defaultStack to tWas
   return tAnswer
end Under.DoHere

-- A held key repeats in the log: an arrow says "down, up" a few ms apart each time (that up is not real), a letter only
-- downs. So a key is held from its first down to its first real up; one whose up was lost, while its repeats last
-- (the same reading as LIB_GIF/python/gif_log.py).
function Under.ReadKeys pFile
   local tText, tLine, tFirst, tLast, tAt, tCode, tDowns, tOut, tClicks, tSince, tEvents, tNext, tAfter, i, tN
   if there is not a file pFile then return empty
   put textDecode(url ("binfile:" & pFile), "UTF-8") into tText
   replace numToChar(13) with empty in tText
   replace tab with space in tText
   repeat for each line tLine in tText
      put word 1 of tLine into tAt
      if tAt is not an integer or word 2 of tLine is not among the items of "key,click" then next repeat
      if tFirst is empty then put tAt into tFirst
      put tAt - tFirst into tAt
      put tAt into tLast
      if word 2 of tLine is "click" then
         put word 4 of tLine into tCode
         if item 1 of tCode > 840 and item 2 of tCode < kClickGap then next repeat
         put tAt & ",click," & tCode & comma & word 3 of tLine & return after tClicks
      else if word 4 of tLine is not 65307 and word 4 of tLine is an integer then
         -- Escape paused the player, not the game
         put tAt & comma & word 3 of tLine & return after tEvents[word 4 of tLine]
      end if
   end repeat
   if tFirst is empty then return empty
   add 1000 to tLast
   repeat for each key tCode in tEvents
      put the number of lines of tEvents[tCode] into tN
      put empty into tSince
      if item 2 of line 1 of tEvents[tCode] is "up" then put 0 into tSince
      put tSince into tDowns
      repeat with i = 1 to tN
         put line i of tEvents[tCode] into tLine
         put item 1 of tLine into tAt
         if item 2 of tLine is "down" then
            if tSince is not empty and tAt - tDowns > 700 then
               put tSince & comma & (tDowns + 100) & comma & tCode & return after tOut
               put empty into tSince
            end if
            if tSince is empty then put tAt into tSince
            put tAt into tDowns
         else if tSince is not empty then
            put line i + 1 of tEvents[tCode] into tNext
            put item 1 of tNext into tAfter
            if tAt - tDowns <= 6 and tNext is not empty and tAfter - tAt < 700 then next repeat
            put tSince & comma & max(tAt, tSince + 34) & comma & tCode & return after tOut
            put empty into tSince
         end if
      end repeat
      if tSince is not empty then put tSince & comma & min(tLast, tDowns + 600) & comma & tCode & return after tOut
   end repeat
   sort lines of tOut numeric by item 1 of each
   return tOut & tClicks & "end," & tLast
end Under.ReadKeys

-------------------------------------------------------------------- drawing, as the Game Player does

-- the group in the picture: its place from the start, so what a game draws past the edge is cut off there
command Under.Group
   local tWas, tB
   Under.NoGroup
   put the lockMessages into tWas
   set the lockMessages to true
   lock screen
   reset the templateGroup
   create invisible group "MkGame" in sCard
   put it into sGroup
   set the margins of sGroup to 0
   set the rect of sGroup to sRect
   set the lockLoc of sGroup to true
   -- right over the black picture: under the menu and the lists
   set the layer of sGroup to the layer of graphic "Picture" of sCard + 1
   reset the templateGraphic
   set the style of the templateGraphic to "rectangle"
   set the filled of the templateGraphic to true
   set the lineSize of the templateGraphic to 0
   set the backgroundColor of the templateGraphic to "0,0,0"
   create graphic "UG_Back" in sGroup
   set the rect of graphic "UG_Back" of sGroup to sRect
   reset the templateGraphic
   set the visible of sGroup to true
   put 0 into sUsed
   unlock screen
   set the lockMessages to tWas
end Under.Group

command Under.NoGroup
   local tWas
   if sCard is empty or not exists(sCard) then exit Under.NoGroup
   if there is not a group "MkGame" of sCard then exit Under.NoGroup
   put the lockMessages into tWas
   set the lockMessages to true
   delete group "MkGame" of sCard
   set the lockMessages to tWas
end Under.NoGroup

command Under.Draw
   local tBuf, tLine, tKey, tG, tCol, tOut, tName, tN, tL, tT, tFrame, i
   Render.BeginFrame
   set the itemDelimiter to comma
   repeat for each line tLine in gSceneObjects
      put word 2 of tLine into tKey
      put word 3 of tLine into tG
      if tG is empty then put tKey into tG
      put item 1 to 3 of Vibe.Color(tG) into tCol
      RenderMeshInto word 1 of tLine, tKey, tCol, tBuf, true
   end repeat
   Particles.Render tOut
   Weapon.Render tOut
   HUD.Render tOut
   repeat for each key tName in tOut
      if tOut[tName] is empty then next repeat
      put item 1 to 3 of Vibe.Color(tName) into tCol
      put tOut[tName] after tBuf[tCol]
   end repeat
   put item 1 of sRect into tL
   put item 2 of sRect into tT
   lock screen
   if sFrames mod 30 is 0 then
      put Vibe.Frame() into tFrame
      if the backgroundColor of graphic "UG_Back" of sGroup is not tFrame["background"] then
         set the backgroundColor of graphic "UG_Back" of sGroup to tFrame["background"]
      end if
   end if
   put 0 into tN
   repeat for each key tCol in tBuf
      add 1 to tN
      put Under.Graphic(tN) into tG
      if the foregroundColor of tG is not tCol then set the foregroundColor of tG to tCol
      set the points of tG to tBuf[tCol]
      -- from the game's window (its corner is 0,0) to the picture's place
      set the topLeft of tG to the left of tG + tL, the top of tG + tT
   end repeat
   repeat with i = tN + 1 to sUsed
      if the points of graphic ("UG_" & i) of sGroup is not empty then set the points of graphic ("UG_" & i) of sGroup to empty
   end repeat
   put max(sUsed, tN) into sUsed
   -- s1-28: the snow and sparkles over the game move in this same repaint
   if sTell is not empty and exists(sTell) then dispatch "Mk.FxStep" to sTell
   unlock screen
end Under.Draw

function Under.Graphic pN
   local tName, tWas
   put "UG_" & pN into tName
   if there is not a graphic tName of sGroup then
      put the lockMessages into tWas
      set the lockMessages to true
      reset the templateGraphic
      set the style of the templateGraphic to "line"
      set the lineSize of the templateGraphic to 1
      set the opaque of the templateGraphic to false
      set the traversalOn of the templateGraphic to false
      create graphic tName in sGroup
      reset the templateGraphic
      set the lockMessages to tWas
   end if
   return the long id of graphic tName of sGroup
end Under.Graphic
