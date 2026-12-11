script "LIB_SCREENS"
######################################################################################
## LIBRARY: lib_screens  (LIB_SCREENS, 29 Nov 2026, tube s1-01 step 3)
## Screens every game gets for free from its host (the Game Player; later the xt3d bench):
## first the pause screen. Built by script on the host's card, flat style (the owner, 27 Nov:
## glow review after shaders), its look lifted from his old Vibecode3D player's TemplatePause
## (OLD_VIBECODE3D_GUI_v1 keepsake): green 128,255,128 words on a dimmed backdrop, MAIN /
## OPTIONS / RESUME / EXIT stacked in the middle. The owner, 29 Nov: no OPTIONS on the pause screen; the
## options live in the host's ... menu instead (an Options line, below).
##
##   Screens.Host pCard, pTarget, pMessage [, pRect]   where the screens go (the long id of a card), who
##                                           hears a pick (dispatch pMessage to pTarget with the item), and
##                                           the part of the card they cover (empty: all of it; the xt3d
##                                           bench gives its 3D view)
##   Screens.ShowPause pItems                the pause screen; pItems: comma list, top to bottom
##                                           (default "RESUME,EXIT"); kept above everything on the card
##   Screens.HidePause                       gone (deleted, nothing left on the card)
##   Screens.PauseShown()                    true while it is up
##   Screens.Key(pKey)                       a rawKeyDown code while it is up: Up / Down move, Return or
##                                           Enter picks; true when the key was used
##   Screens.Picked()                        the item picked last (for tests)
##
## The options (29 Nov 2026): lines for the host's ... menu, and what a pick does to the window
##   Screens.OptionsMenu(pStack [, "audio"])  "Options" and its lines, tab-indented for a menu button's text;
##                                           "audio": the volumes only (the xt3d bench: its window is a tool)
##   Screens.OptionPick pStack, pPick        a menuPick from those lines ("Options|Full screen"...)
##   Screens.Sizes(pStack)                   the window sizes offered: "label<tab>scale" lines, largest first
## Full screen keeps the game's 3:2 picture (fullScreenMode letterbox: scaled, bars on the long side).
## A window size is the window's scaleFactor; the game keeps drawing its own units (nothing cropped).
## A pick is remembered for every game when LIB_CONFIG is in use (section "screens": fullscreen, scale);
## the host calls Screens.ApplySaved once a window. No LIB_CONFIG: nothing is kept, as before.
##   Screens.ApplySaved pStack               the saved size (if this screen offers it), full screen, volumes
## Glow... (9 Dec 2026, the owner: "a setting in the three dot menu that shows a UI group for the glow"): a
## panel on the card, flat like the pause screen, a row a setting with < and > to step it. Kept in section
## "neon" (on, amount, size, lines, wipe); after every step the window hears
## dispatch "Screens.Glow" with on, amount (percent), size (blur, view pixels), lines (true/false), wipe.
##   Screens.ShowGlow pCard, pTarget, pRect, pKind   pKind "all" (xRay: every row, and TRY A REVEAL) or
##                                           "xt" (the Game Player's LiveCode glow: GLOW, AMOUNT, SIZE)
##   Screens.HideGlow / Screens.GlowShown()  gone / up
##   Screens.GlowSettings()                  the saved ones (defaults filled in) as an array
##   Screens.ApplyGlow pTarget [, true]      tells the window the saved ones (once a game, the host calls it;
##                                           true: only when the user has set any)
## THIS GAME ONLY (10 Dec 2026, the owner): the saved glow is for every game; a game can have its own, kept in
## section "neon_<game>". The host says which game, just before ShowGlow and ApplyGlow:
##   Screens.GlowGame pKey                   the game's name (empty: no game, so no THIS GAME ONLY row)
## ON copies the settings for every game into the game's section, and the panel then changes those; OFF (and
## DEFAULTS) removes the section, so the game follows the settings for every game again.
## TRY A REVEAL dispatches "Screens.GlowTry" to the window. The user's Off beats a game's own glow.
## Music / effects volume (100, 75, 50, 25, Off): kept in section "audio" (music, effects); the window hears
## dispatch "Screens.Volumes" with music, effects (0..100) and sets its own sound (the Game Player: LIB_AUDIO
## when it hosts the sounds, else the engine).
##
## The host keeps its own meaning for each item (the Game Player: RESUME goes on, EXIT closes).
## Every control's name begins with "Screens"; none takes the keyboard (traversalOn false), so
## Escape still reaches the host. Sizes come from the card, never a fixed 900 x 600.
######################################################################################

constant kGreen = "128,255,128"
constant kDark = "0,40,0"
constant kItemW = 220
constant kItemH = 52
constant kGap = 6

local sCard, sTarget, sMsg, sItems, sOn, sPicked, sRect

command Screens.Host pCard, pTarget, pMessage, pRect
   put pCard into sCard
   put pTarget into sTarget
   put pMessage into sMsg
   put pRect into sRect
end Screens.Host

function Screens.PauseShown
   if sCard is empty or not exists(sCard) then return false
   return there is a group "ScreensPause" of sCard
end Screens.PauseShown

function Screens.Picked
   return sPicked
end Screens.Picked

command Screens.ShowPause pItems
   local tRect, tW, tH, tN, tPanelH, tL, tT, tItem, i, tB
   if sCard is empty or not exists(sCard) then exit Screens.ShowPause
   if pItems is empty then put "RESUME,EXIT" into pItems
   Screens.HidePause
   put pItems into sItems
   put 1 into sOn
   put empty into sPicked
   if the number of items of sRect is 4 then
      put sRect into tRect
   else
      put 0, 0, the width of sCard, the height of sCard into tRect
   end if
   put item 3 of tRect - item 1 of tRect into tW
   put item 4 of tRect - item 2 of tRect into tH
   put the number of items of pItems into tN
   put 70 + tN * (kItemH + kGap) + 34 into tPanelH
   put item 1 of tRect + (tW - kItemW - 60) div 2 into tL
   put item 2 of tRect + max(4, (tH - tPanelH) div 2) into tT
   lock screen
   lock messages
   -- the group first, then everything made inside it
   reset the templateGroup
   create group "ScreensPause" in sCard
   put the long id of group "ScreensPause" of sCard into tB
   -- the veil over the game: black, the game still seen through it
   Screens.Template "graphic", "0,0,0", "0,0,0"
   set the blendLevel of the templateGraphic to 45
   create graphic "ScreensPauseVeil" in tB
   set the rect of graphic "ScreensPauseVeil" of tB to tRect
   -- the panel (the old PauseBackDrop: a dark box, here with a green edge)
   Screens.Template "graphic", kGreen, "0,16,0"
   set the blendLevel of the templateGraphic to 10
   set the lineSize of the templateGraphic to 2
   create graphic "ScreensPausePanel" in tB
   set the rect of graphic "ScreensPausePanel" of tB to tL, tT, tL + kItemW + 60, tT + tPanelH
   -- the title
   Screens.Template "field", kGreen, "0,0,0"
   create field "ScreensPauseTitle" in tB
   set the textAlign of field "ScreensPauseTitle" of tB to "center"
   set the textSize of field "ScreensPauseTitle" of tB to 26
   set the rect of field "ScreensPauseTitle" of tB to tL, tT + 14, tL + kItemW + 60, tT + 54
   put "PAUSED" into field "ScreensPauseTitle" of tB
   -- the items: flat buttons (the old ones were Ebrima 36 bold with a green glow)
   repeat with i = 1 to tN
      put word 1 to -1 of item i of pItems into tItem
      Screens.Template "button", kGreen, kDark
      create button ("ScreensPause_" & tItem) in tB
      set the label of button ("ScreensPause_" & tItem) of tB to tItem
      set the uScreensItem of button ("ScreensPause_" & tItem) of tB to tItem
      set the rect of button ("ScreensPause_" & tItem) of tB to tL + 30, tT + 64 + (i - 1) * (kItemH + kGap), \
            tL + 30 + kItemW, tT + 64 + (i - 1) * (kItemH + kGap) + kItemH
      set the script of button ("ScreensPause_" & tItem) of tB to \
            "on mouseUp" & cr & "   Screens.Click the uScreensItem of me" & cr & "end mouseUp" & cr & \
            "on mouseEnter" & cr & "   Screens.Hover the uScreensItem of me" & cr & "end mouseEnter"
   end repeat
   -- the hint line
   Screens.Template "field", kGreen, "0,0,0"
   create field "ScreensPauseHint" in tB
   set the textAlign of field "ScreensPauseHint" of tB to "center"
   set the textSize of field "ScreensPauseHint" of tB to 12
   set the rect of field "ScreensPauseHint" of tB to tL, tT + tPanelH - 30, tL + kItemW + 60, tT + tPanelH - 8
   put "Escape goes on   Up / Down, Return picks" into field "ScreensPauseHint" of tB
   Screens.ResetTemplates
   set the layer of tB to top
   unlock messages
   Screens.Light
   unlock screen
end Screens.ShowPause

command Screens.HidePause
   if sCard is empty or not exists(sCard) then exit Screens.HidePause
   if there is a group "ScreensPause" of sCard then
      lock messages
      delete group "ScreensPause" of sCard
      unlock messages
   end if
end Screens.HidePause

function Screens.Key pKey
   if not Screens.PauseShown() then return false
   switch pKey
      case 65362    -- Up
         put max(1, sOn - 1) into sOn
         Screens.Light
         return true
      case 65364    -- Down
         put min(the number of items of sItems, sOn + 1) into sOn
         Screens.Light
         return true
      case 65293    -- Return
      case 65421    -- Enter
         Screens.Pick item sOn of sItems
         return true
   end switch
   return false
end Screens.Key

-- a click: the host hears it a moment later, when the button's own script has ended (the host may take
-- the screen down, and a group cannot be deleted while a script of its own controls runs)
command Screens.Click pItem
   send "Screens.Pick pItem" to me in 0 milliseconds
end Screens.Click

-- Return (or a click, through Screens.Click): the host hears it
command Screens.Pick pItem
   put pItem into sPicked
   if sTarget is not empty and exists(sTarget) then dispatch sMsg to sTarget with pItem
end Screens.Pick

command Screens.Hover pItem
   local tN
   set the itemDelimiter to comma
   put itemOffset(pItem, sItems) into tN
   if tN > 0 then
      put tN into sOn
      Screens.Light
   end if
end Screens.Hover

-- the chosen item drawn bright (dark words on green), the others dark (green words)
command Screens.Light
   local tB, i, tName
   if not Screens.PauseShown() then exit Screens.Light
   put the long id of group "ScreensPause" of sCard into tB
   repeat with i = 1 to the number of items of sItems
      put "ScreensPause_" & word 1 to -1 of item i of sItems into tName
      if there is not a button tName of tB then next repeat
      if i is sOn then
         set the backgroundColor of button tName of tB to kGreen
         set the foregroundColor of button tName of tB to kDark
      else
         set the backgroundColor of button tName of tB to kDark
         set the foregroundColor of button tName of tB to kGreen
      end if
   end repeat
end Screens.Light

-------------------------------------------------------------------- templates (coloured before every create)

command Screens.Template pKind, pFore, pBack
   switch pKind
      case "graphic"
         reset the templateGraphic
         set the style of the templateGraphic to "rectangle"
         set the filled of the templateGraphic to true
         set the opaque of the templateGraphic to true
         set the foregroundColor of the templateGraphic to pFore
         set the backgroundColor of the templateGraphic to pBack
         set the lineSize of the templateGraphic to 0
         set the traversalOn of the templateGraphic to false
         break
      case "field"
         reset the templateField
         set the opaque of the templateField to false
         set the showBorder of the templateField to false
         set the lockText of the templateField to true
         set the traversalOn of the templateField to false
         set the dontWrap of the templateField to true
         set the textAlign of the templateField to "center"
         set the textStyle of the templateField to "bold"
         set the foregroundColor of the templateField to pFore
         set the backgroundColor of the templateField to pBack
         break
      case "button"
         reset the templateButton
         set the style of the templateButton to "rectangle"
         set the opaque of the templateButton to true
         set the showBorder of the templateButton to true
         set the borderColor of the templateButton to pFore
         set the threeD of the templateButton to false
         set the autoHilite of the templateButton to false
         set the traversalOn of the templateButton to false
         set the showFocusBorder of the templateButton to false
         set the textSize of the templateButton to 26
         set the textStyle of the templateButton to "bold"
         set the foregroundColor of the templateButton to pFore
         set the backgroundColor of the templateButton to pBack
         set the hiliteColor of the templateButton to pFore
         break
   end switch
end Screens.Template

command Screens.ResetTemplates
   reset the templateGraphic
   reset the templateField
   reset the templateButton
   reset the templateGroup
end Screens.ResetTemplates

-------------------------------------------------------------------- options (the ... menu's Options line)

constant kSizeSteps = "1,1.2,1.4,1.6,1.8,2,2.5,3"
constant kVolumeSteps = "100,75,50,25,0"

local sVolumes     -- ["music"] / ["effects"] when LIB_CONFIG is not there (this run only)

-- "Options" with its lines under it (one tab = a submenu line), ready to go into a menu button's text
function Screens.OptionsMenu pStack, pOnly
   local tOut, tLine, tScale, tNow
   put "Options" into tOut
   if pOnly is "audio" then
      put Screens.VolumeLines("Music volume", Screens.Volume("music")) after tOut
      put Screens.VolumeLines("Effects volume", Screens.Volume("effects")) after tOut
      put return & tab & "Glow..." after tOut
      return tOut
   end if
   if the fullScreen of pStack is true then
      put return & tab & "!cFull screen" after tOut
   else
      put return & tab & "!nFull screen" after tOut
   end if
   put return & tab & "Window size" after tOut
   put Screens.Scale(pStack) into tNow
   set the itemDelimiter to tab
   repeat for each line tLine in Screens.Sizes(pStack)
      put item 2 of tLine into tScale
      if abs(tScale - tNow) < 0.001 then
         put return & tab & tab & "!c" & item 1 of tLine after tOut
      else
         put return & tab & tab & "!n" & item 1 of tLine after tOut
      end if
   end repeat
   put Screens.VolumeLines("Music volume", Screens.Volume("music")) after tOut
   put Screens.VolumeLines("Effects volume", Screens.Volume("effects")) after tOut
   put return & tab & "Glow..." after tOut
   return tOut
end Screens.OptionsMenu

function Screens.VolumeLines pTitle, pNow
   local tOut, tV, tLabel
   put return & tab & pTitle into tOut
   repeat for each item tV in kVolumeSteps
      if tV is 0 then
         put "Off" into tLabel
      else
         put tV into tLabel
      end if
      if tV = pNow then
         put return & tab & tab & "!c" & tLabel after tOut
      else
         put return & tab & tab & "!n" & tLabel after tOut
      end if
   end repeat
   return tOut
end Screens.VolumeLines

-- "music" or "effects": 0..100 (saved, else 100)
function Screens.Volume pKind
   local tV
   if "LIB_CONFIG" is among the lines of the stacksInUse then
      put Config.Get("audio", pKind, 100) into tV
   else
      put sVolumes[pKind] into tV
   end if
   if tV is not a number then return 100
   return max(0, min(100, tV))
end Screens.Volume

command Screens.SetVolume pStack, pKind, pValue
   if pValue is "Off" then put 0 into pValue
   if pValue is not a number then exit Screens.SetVolume
   put pValue into sVolumes[pKind]
   if "LIB_CONFIG" is among the lines of the stacksInUse then Config.Set "audio", pKind, pValue
   dispatch "Screens.Volumes" to pStack with Screens.Volume("music"), Screens.Volume("effects")
end Screens.SetVolume

-- the sizes that fit the screen the window is on: the screen divided by 1, 1.2 ... 3 (the owner's old list),
-- each as the scale of the window's own size; "Normal" (scale 1) always offered. "label<tab>scale" lines.
function Screens.Sizes pStack
   local tWH
   put Screens.BaseSize(pStack) into tWH
   return Screens.SizesFor(item 1 of tWH, item 2 of tWH, Screens.ScreenOf(pStack))
end Screens.Sizes

-- the same for a window of pW x pH on a screen of rect pScreen
function Screens.SizesFor pW, pH, pScreen
   local tSW, tSH, tD, tScale, tOut, tSeen
   put item 3 of pScreen - item 1 of pScreen into tSW
   put item 4 of pScreen - item 2 of pScreen - 40 into tSH      -- room for the title bar
   put "Normal (" & pW & " x " & pH & ")" & tab & 1 into tOut
   put "1" into tSeen
   if tSW <= 0 or tSH <= 0 or pW <= 0 or pH <= 0 then return tOut
   repeat for each item tD in kSizeSteps
      put min(tSW / tD / pW, tSH / tD / pH) into tScale
      if tD > 1 then put round(tScale * 20) / 20 into tScale    -- steps of 0.05; the largest fills the screen
      if tScale < 0.4 or tScale is among the items of tSeen then next repeat
      if pW * tScale > tSW or pH * tScale > tSH then next repeat
      put comma & tScale after tSeen
      put return & round(pW * tScale) & " x " & round(pH * tScale) & tab & tScale after tOut
   end repeat
   set the itemDelimiter to tab
   sort lines of tOut descending numeric by item 2 of each
   return tOut
end Screens.SizesFor

command Screens.OptionPick pStack, pPick
   local tWhat, tLine
   set the itemDelimiter to "|"
   if item 1 of pPick is not "Options" then exit Screens.OptionPick
   put Screens.Plain(item 2 of pPick) into tWhat
   switch tWhat
      case "Full screen"
         Screens.FullScreen pStack, not (the fullScreen of pStack is true)
         break
      case "Music volume"
         Screens.SetVolume pStack, "music", Screens.Plain(item 3 of pPick)
         exit Screens.OptionPick
      case "Effects volume"
         Screens.SetVolume pStack, "effects", Screens.Plain(item 3 of pPick)
         exit Screens.OptionPick
      case "Glow..."
         -- the window shows the glow panel where it wants it (Screens.GlowOpen); else over its whole card
         dispatch "Screens.GlowOpen" to pStack
         if it is not "handled" then
            Screens.GlowGame empty          -- no game said so here (another window may have)
            Screens.ShowGlow the long id of this card of pStack, pStack, empty, "all"
         end if
         exit Screens.OptionPick
      case "Window size"
         put Screens.Plain(item 3 of pPick) into tWhat
         set the itemDelimiter to tab
         repeat for each line tLine in Screens.Sizes(pStack)
            if item 1 of tLine is tWhat then
               Screens.WindowScale pStack, item 2 of tLine
               exit repeat
            end if
         end repeat
         break
   end switch
   Screens.Remember pStack
end Screens.OptionPick

-- the user's pick, kept for every game (LIB_CONFIG); only a pick is saved, never what a script sets
command Screens.Remember pStack
   if not ("LIB_CONFIG" is among the lines of the stacksInUse) then exit Screens.Remember
   Config.Set "screens", "fullscreen", (the fullScreen of pStack is true)
   Config.Set "screens", "scale", Screens.Scale(pStack)
end Screens.Remember

-- once a window: the saved size when this screen offers it (else Normal stays), then full screen
command Screens.ApplySaved pStack, pOnly
   local tScale, tLine
   if not ("LIB_CONFIG" is among the lines of the stacksInUse) then exit Screens.ApplySaved
   if pOnly is "audio" then
      if Config.Keys("audio") is not empty then dispatch "Screens.Volumes" to pStack with Screens.Volume("music"), Screens.Volume("effects")
      exit Screens.ApplySaved
   end if
   put Config.Get("screens", "scale", 1) into tScale
   if tScale is a number and abs(tScale - 1) > 0.001 then
      set the itemDelimiter to tab
      repeat for each line tLine in Screens.Sizes(pStack)
         if abs(item 2 of tLine - tScale) < 0.001 then
            Screens.WindowScale pStack, item 2 of tLine
            exit repeat
         end if
      end repeat
   end if
   if Config.Get("screens", "fullscreen") is true then Screens.FullScreen pStack, true
   if Config.Keys("audio") is not empty then dispatch "Screens.Volumes" to pStack with Screens.Volume("music"), Screens.Volume("effects")
end Screens.ApplySaved

command Screens.FullScreen pStack, pOn
   set the fullScreenMode of pStack to "letterbox"
   set the fullScreen of pStack to (pOn is true)
end Screens.FullScreen

command Screens.WindowScale pStack, pScale
   local tScreen
   if the fullScreen of pStack is true then Screens.FullScreen pStack, false
   put Screens.ScreenOf(pStack) into tScreen
   set the scaleFactor of pStack to pScale
   -- the middle of its screen, a little low for the title bar: every offered size fits there
   if item 3 of tScreen > item 1 of tScreen then
      set the loc of pStack to (item 1 of tScreen + item 3 of tScreen) div 2, (item 2 of tScreen + item 4 of tScreen) div 2 + 15
   end if
end Screens.WindowScale

function Screens.Scale pStack
   local tS
   put the scaleFactor of pStack into tS
   if tS is not a number or tS <= 0 then return 1
   return tS
end Screens.Scale

-- the window's own size, before any scale (the game's units)
function Screens.BaseSize pStack
   return the width of pStack & comma & the height of pStack
end Screens.BaseSize

-- the screen the window is on (its middle), else the main screen
function Screens.ScreenOf pStack
   local tLoc, tR
   put the loc of pStack into tLoc
   repeat for each line tR in the screenRects
      if item 1 of tLoc >= item 1 of tR and item 1 of tLoc < item 3 of tR and item 2 of tLoc >= item 2 of tR and item 2 of tLoc < item 4 of tR then return tR
   end repeat
   return the screenRect
end Screens.ScreenOf

-- a menu line without its check mark (!c / !n) and spaces
function Screens.Plain pText
   put word 1 to -1 of pText into pText
   if char 1 of pText is "!" then delete char 1 to 2 of pText
   return pText
end Screens.Plain

-------------------------------------------------------------------- the glow panel (... > Options > Glow...)

constant kGlowRows = "on,amount,size,lines,wipe"
constant kGlowAmounts = "25,50,75,100,150,200,300,400"
constant kGlowSizes = "1,1.5,2,3,4,6"
constant kGlowWipes = "game,radial,clock,diamonds,noise,bars"
constant kGlowRowH = 34

-- sGlow: the settings when LIB_CONFIG is not there, [section][key]. sGlowGame: the game in question (hosts set
-- it); sGlowPanelGame: the game the panel on screen is for (another window may have set sGlowGame since)
local sGlowCard, sGlowTarget, sGlowKind, sGlow, sGlowGame, sGlowPanelGame

command Screens.GlowGame pKey
   put pKey into sGlowGame
end Screens.GlowGame

-- true when the game in question has a glow of its own
function Screens.GlowOwn
   if sGlowGame is empty then return false
   return Screens.GlowSaved("neon_" & sGlowGame)
end Screens.GlowOwn

-- the section in use: the game's own when it has one, else every game's
function Screens.GlowSection
   if Screens.GlowOwn() then return "neon_" & sGlowGame
   return "neon"
end Screens.GlowSection

-- true when a section has anything saved
function Screens.GlowSaved pSection
   if "LIB_CONFIG" is among the lines of the stacksInUse then return (Config.Keys(pSection) is not empty)
   return (the keys of sGlow[pSection] is not empty)
end Screens.GlowSaved

command Screens.GlowClear pSection
   delete variable sGlow[pSection]
   if "LIB_CONFIG" is among the lines of the stacksInUse then Config.Clear pSection
end Screens.GlowClear

-- THIS GAME ONLY on (a copy of the settings for every game, all of them) or off (the game's own forgotten)
command Screens.GlowThisGame pOn
   local tA, tK
   if sGlowGame is empty or pOn is Screens.GlowOwn() then exit Screens.GlowThisGame
   if pOn then
      put Screens.GlowSettings() into tA     -- read first: the first write makes the game's section the one in use
      repeat for each item tK in kGlowRows
         Screens.GlowPut "neon_" & sGlowGame, tK, tA[tK]
      end repeat
   else
      Screens.GlowClear "neon_" & sGlowGame
   end if
end Screens.GlowThisGame

command Screens.GlowPut pSection, pKey, pValue
   put pValue into sGlow[pSection][pKey]
   if "LIB_CONFIG" is among the lines of the stacksInUse then Config.Set pSection, pKey, pValue
end Screens.GlowPut

-- the saved settings (the section in use), each filled with its standard when missing or wrong
function Screens.GlowSettings
   local tA, tK, tV, tSection
   put Screens.GlowSection() into tSection
   repeat for each item tK in kGlowRows
      if "LIB_CONFIG" is among the lines of the stacksInUse then
         put Config.Get(tSection, tK) into tV
      else
         put sGlow[tSection][tK] into tV
      end if
      put Screens.GlowCheck(tK, tV) into tA[tK]
   end repeat
   return tA
end Screens.GlowSettings

function Screens.GlowCheck pKey, pValue
   switch pKey
      case "on"
         return (pValue is not false)
      case "lines"
         return (pValue is true)
      case "amount"
         if pValue is a number and pValue > 0 then return pValue
         return 100
      case "size"
         if pValue is a number and pValue > 0 then return pValue
         return 2
      case "wipe"
         if pValue is among the items of kGlowWipes then return pValue
         return "game"
   end switch
   return pValue
end Screens.GlowCheck

command Screens.SetGlow pKey, pValue
   Screens.GlowPut Screens.GlowSection(), pKey, Screens.GlowCheck(pKey, pValue)
end Screens.SetGlow

-- pIfSaved true: only when the user has set the glow before, for every game or this one (a game's own look is
-- left alone otherwise)
command Screens.ApplyGlow pTarget, pIfSaved
   local tA
   if pTarget is empty or not exists(pTarget) then exit Screens.ApplyGlow
   if pIfSaved is true then
      if not Screens.GlowOwn() and not Screens.GlowSaved("neon") then exit Screens.ApplyGlow
   end if
   put Screens.GlowSettings() into tA
   dispatch "Screens.Glow" to pTarget with tA["on"], tA["amount"], tA["size"], tA["lines"], tA["wipe"]
end Screens.ApplyGlow

function Screens.GlowShown
   if sGlowCard is empty or not exists(sGlowCard) then return false
   return there is a group "ScreensGlow" of sGlowCard
end Screens.GlowShown

command Screens.HideGlow
   if sGlowCard is empty or not exists(sGlowCard) then exit Screens.HideGlow
   if there is a group "ScreensGlow" of sGlowCard then
      lock messages
      delete group "ScreensGlow" of sGlowCard
      unlock messages
   end if
end Screens.HideGlow

function Screens.GlowRowList
   local tRows
   put kGlowRows into tRows
   if sGlowKind is "xt" then put "on,amount,size" into tRows
   if sGlowPanelGame is not empty then put "game," before tRows
   return tRows
end Screens.GlowRowList

command Screens.ShowGlow pCard, pTarget, pRect, pKind
   local tRect, tW, tH, tPanelW, tPanelH, tL, tT, tB, tRow, i, tY, tButtons, tBW, tName, tX
   if pCard is empty or not exists(pCard) then exit Screens.ShowGlow
   Screens.HideGlow
   put pCard into sGlowCard
   put pTarget into sGlowTarget
   put sGlowGame into sGlowPanelGame
   if pKind is "xt" then
      put "xt" into sGlowKind
   else
      put "all" into sGlowKind
   end if
   if the number of items of pRect is 4 then
      put pRect into tRect
   else
      put 0, 0, the width of pCard, the height of pCard into tRect
   end if
   put item 3 of tRect - item 1 of tRect into tW
   put item 4 of tRect - item 2 of tRect into tH
   put 430 into tPanelW
   put 60 + the number of items of Screens.GlowRowList() * kGlowRowH + 64 into tPanelH
   -- in the bottom left corner, so the middle of the game (where the player usually is) stays in view
   put item 1 of tRect + 8 into tL
   put max(item 2 of tRect + 4, item 4 of tRect - tPanelH - 8) into tT
   lock screen
   lock messages
   reset the templateGroup
   create group "ScreensGlow" in pCard
   put the long id of group "ScreensGlow" of pCard into tB
   -- no veil: the game stays in full view, so a change is seen at once
   Screens.Template "graphic", kGreen, "0,16,0"
   set the blendLevel of the templateGraphic to 35
   set the lineSize of the templateGraphic to 2
   create graphic "ScreensGlowPanel" in tB
   set the rect of graphic "ScreensGlowPanel" of tB to tL, tT, tL + tPanelW, tT + tPanelH
   Screens.Template "field", kGreen, "0,0,0"
   create field "ScreensGlowTitle" in tB
   set the textSize of field "ScreensGlowTitle" of tB to 22
   set the rect of field "ScreensGlowTitle" of tB to tL, tT + 10, tL + tPanelW, tT + 44
   put "GLOW" into field "ScreensGlowTitle" of tB
   put tT + 52 into tY
   repeat for each item tRow in Screens.GlowRowList()
      Screens.Template "field", kGreen, "0,0,0"
      set the textAlign of the templateField to "left"
      set the textSize of the templateField to 16
      create field ("ScreensGlowLabel_" & tRow) in tB
      set the rect of field ("ScreensGlowLabel_" & tRow) of tB to tL + 16, tY, tL + 200, tY + kGlowRowH - 6
      put Screens.GlowLabel(tRow) into field ("ScreensGlowLabel_" & tRow) of tB
      Screens.GlowButton tB, "ScreensGlowLess_" & tRow, "<", tRow & ",-1", tL + 206, tY, 34
      Screens.Template "field", kGreen, "0,0,0"
      set the textSize of the templateField to 16
      create field ("ScreensGlowValue_" & tRow) in tB
      set the rect of field ("ScreensGlowValue_" & tRow) of tB to tL + 244, tY, tL + 372, tY + kGlowRowH - 6
      Screens.GlowButton tB, "ScreensGlowMore_" & tRow, ">", tRow & ",1", tL + 376, tY, 34
      add kGlowRowH to tY
   end repeat
   if sGlowKind is "all" then
      put "TRY,DEFAULTS,CLOSE" into tButtons
   else
      put "DEFAULTS,CLOSE" into tButtons
   end if
   put (tPanelW - 32 - (the number of items of tButtons - 1) * 8) div the number of items of tButtons into tBW
   put tL + 16 into tX
   repeat for each item tName in tButtons
      Screens.GlowButton tB, "ScreensGlow_" & tName, tName, tName, tX, tY + 10, tBW
      add tBW + 8 to tX
   end repeat
   Screens.ResetTemplates
   set the layer of tB to top
   unlock messages
   Screens.GlowShowValues
   unlock screen
end Screens.ShowGlow

command Screens.GlowButton pGroup, pName, pLabel, pWhat, pX, pY, pW
   Screens.Template "button", kGreen, kDark
   set the textSize of the templateButton to 16
   create button pName in pGroup
   set the label of button pName of pGroup to pLabel
   set the uScreensGlow of button pName of pGroup to pWhat
   set the rect of button pName of pGroup to pX, pY, pX + pW, pY + kGlowRowH - 6
   set the script of button pName of pGroup to "on mouseUp" & cr & "   Screens.GlowClick the uScreensGlow of me" & cr & "end mouseUp"
end Screens.GlowButton

function Screens.GlowLabel pRow
   switch pRow
      case "on"
         return "GLOW"
      case "game"
         return "THIS GAME ONLY"
      case "amount"
         return "AMOUNT"
      case "size"
         return "SIZE"
      case "lines"
         return "THIN LINES"
      case "wipe"
         return "WIPE"
   end switch
   return toUpper(pRow)
end Screens.GlowLabel

function Screens.GlowText pRow, pValue
   switch pRow
      case "game"
      case "on"
         if pValue then return "ON"
         return "OFF"
      case "lines"
         if pValue then return "BRIGHTER"
         return "AS DRAWN"
      case "amount"
         return pValue & "%"
      case "size"
         return pValue
      case "wipe"
         if pValue is "game" then return "GAME'S"
         return toUpper(pValue)
   end switch
   return pValue
end Screens.GlowText

command Screens.GlowShowValues
   local tB, tA, tRow
   if not Screens.GlowShown() then exit Screens.GlowShowValues
   put the long id of group "ScreensGlow" of sGlowCard into tB
   put sGlowPanelGame into sGlowGame
   put Screens.GlowSettings() into tA
   put Screens.GlowOwn() into tA["game"]
   repeat for each item tRow in Screens.GlowRowList()
      if there is a field ("ScreensGlowValue_" & tRow) of tB then put Screens.GlowText(tRow, tA[tRow]) into field ("ScreensGlowValue_" & tRow) of tB
   end repeat
end Screens.GlowShowValues

-- a click: done a moment later, when the button's own script has ended (CLOSE deletes the group)
command Screens.GlowClick pWhat
   send "Screens.GlowDo pWhat" to me in 0 milliseconds
end Screens.GlowClick

-- "row,step" (step -1 / 1) or TRY / DEFAULTS / CLOSE; also for tests
command Screens.GlowDo pWhat
   local tA, tRow
   set the itemDelimiter to comma
   -- the game the panel is for: another window may have asked about its own since
   put sGlowPanelGame into sGlowGame
   switch item 1 of pWhat
      case "CLOSE"
         Screens.HideGlow
         exit Screens.GlowDo
      case "TRY"
         if sGlowTarget is not empty and exists(sGlowTarget) then dispatch "Screens.GlowTry" to sGlowTarget
         exit Screens.GlowDo
      case "DEFAULTS"
         -- in a game with its own glow: the game follows the settings for every game again. Else: standard
         Screens.GlowClear Screens.GlowSection()
         break
      default
         put item 1 of pWhat into tRow
         put Screens.GlowSettings() into tA
         switch tRow
            case "game"
               Screens.GlowThisGame not Screens.GlowOwn()
               break
            case "on"
            case "lines"
               Screens.SetGlow tRow, not tA[tRow]
               break
            case "amount"
               Screens.SetGlow tRow, Screens.GlowStep(kGlowAmounts, tA[tRow], item 2 of pWhat)
               break
            case "size"
               Screens.SetGlow tRow, Screens.GlowStep(kGlowSizes, tA[tRow], item 2 of pWhat)
               break
            case "wipe"
               Screens.SetGlow tRow, Screens.GlowStep(kGlowWipes, tA[tRow], item 2 of pWhat, true)
               break
            default
               exit Screens.GlowDo
         end switch
   end switch
   Screens.GlowShowValues
   Screens.ApplyGlow sGlowTarget
end Screens.GlowDo

-- the next item of a list after (pDir 1) or before (-1) pNow; numbers stop at the ends, names go round
function Screens.GlowStep pList, pNow, pDir, pRound
   local tN, tCount
   put the number of items of pList into tCount
   put itemOffset(pNow, pList) into tN
   if tN is 0 then
      -- a number not on the list: the nearest step that way
      repeat with tN = 1 to tCount
         if item tN of pList >= pNow then exit repeat
      end repeat
      if pDir < 0 then return item max(1, tN - 1) of pList
      if tN > tCount then return item tCount of pList
      if item tN of pList = pNow then return item min(tCount, tN + 1) of pList
      return item tN of pList
   end if
   add pDir to tN
   if pRound is true then
      if tN < 1 then put tCount into tN
      if tN > tCount then
         put 1 into tN
      end if
   else
      put max(1, min(tCount, tN)) into tN
   end if
   return item tN of pList
end Screens.GlowStep
