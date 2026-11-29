script "LIB_SCREENS"
######################################################################################
## LIBRARY: lib_screens  (LIB_SCREENS, 29 Nov 2026, tube s1-01 step 3)
## Screens every game gets for free from its host (the Game Player; later the xt3d bench):
## first the pause screen. Built by script on the host's card, flat style (the owner, 27 Nov:
## glow review after shaders), its look lifted from his old Vibecode3D player's TemplatePause
## (OLD_VIBECODE3D_GUI_v1 keepsake): green 128,255,128 words on a dimmed backdrop, MAIN /
## OPTIONS / RESUME / EXIT stacked in the middle.
##
##   Screens.Host pCard, pTarget, pMessage   where the screens go (the long id of a card) and who
##                                           hears a pick: dispatch pMessage to pTarget with the item
##   Screens.ShowPause pItems                the pause screen; pItems: comma list, top to bottom
##                                           (default "RESUME,EXIT"); kept above everything on the card
##   Screens.HidePause                       gone (deleted, nothing left on the card)
##   Screens.PauseShown()                    true while it is up
##   Screens.Key(pKey)                       a rawKeyDown code while it is up: Up / Down move, Return or
##                                           Enter picks; true when the key was used
##   Screens.Picked()                        the item picked last (for tests)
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

local sCard, sTarget, sMsg, sItems, sOn, sPicked

command Screens.Host pCard, pTarget, pMessage
   put pCard into sCard
   put pTarget into sTarget
   put pMessage into sMsg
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
   put the rect of sCard into tRect
   put the width of sCard into tW
   put the height of sCard into tH
   put the number of items of pItems into tN
   put 70 + tN * (kItemH + kGap) + 34 into tPanelH
   put (tW - kItemW - 60) div 2 into tL
   put max(4, (tH - tPanelH) div 2) into tT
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
   set the rect of graphic "ScreensPauseVeil" of tB to 0, 0, tW, tH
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
