######################################################################################
## MENU SCREEN MAKER  (LIB_SCREENS, Sunday, December 13, 2026, Claude Opus, from the owner's sketch
## Example_Menu_Screen_Maker; the plan is ../MENU_SCREEN_MAKER_PLAN.md, this is its step 1)
## Type a game's on-screen menu as a list, pick the look, see it as the game will show it, save it.
##
## LIST   a line is an item, an empty line a gap. ^ v move the line the cursor is in. A click picks a line; a right click makes the
##        list a field to type in, the next right click a list to pick from again (the owner, 23 Dec: Mk.ListMode)
##        Tab indents a line (a page of the item above: those pages come in step 3), Shift-Tab takes it back
## LOOK   font, size, B I U 3D, align, line height, anchor. Up / Down in a box steps its value
##        Normal / Lit: which look Color, Shadow and Glow change. Lit = the item the arrows or the mouse are on (s1-05)
## PICTURE  the mouse or the arrow keys move the lit item, a click or Enter picks it (it only says what was picked)
##        A list longer than the picture scrolls (s1-07): wheel over the picture, Home / End, Page Up / Down, the thin bar
##        (click or drag). LINES SHOWN, under Spacing: how many show (Fixed off: as many as fit). SCROLL BAR On / off under it
## TABS   Game | Menu | Overlay, and inside Menu: Font | Vector (the owner's sketch of 13 Dec, evening). The open inner tab is the
##        kind of lettering the menu has: Vector = lines we draw (a new menu), Font = a font of this computer. Each keeps its own
##        settings when the other is open; size, B I U 3D, align, heights and colours are shared
## GAME   File > Load... > Game: one of our games plays in the picture under the menu, steered by the keys of the recordings
##        made for the GIFs (no recording: a usual play). It runs in a hidden stack "MkGame", script game_under.livecodescript.
##        Escape stops and starts it. The status line says its frames a second: the test of effects over a moving game
##        Fade (s1-24), under the list: how strongly a veil in the background's colour lies over the game, under the menu. It is
##        kept with the menu; the library draws it
## EACH   under Preview (s1-08): an item can be a line for each level, saved game, character... ("each: level"). The kinds
##        are the "list" lines of menu_actions.txt; the Maker answers for the game with their made-up names (Init: what a
##        new player has). In the list field it stays one line
## PICTURES  right of Scroll bar (s1-10): a picture Left / Right / Above every line, or Off; "This line's picture..." picks the
##        line's own. "Find by name": a line without one takes the picture named after its words, in a Data folder:
##        GUI/Menus/<menu>/<line>.png or Images/GUI/<menu>_<line>.png (.gif too; <menu> = the saved file's name).
##        "Mouse over pictures" (15 Dec): the pictures take the mouse too, and the lit one wears the lit shadow and glow. The made-up games show our small GIFs when this PC has them (LIB_GIF/GIF_LOGS, the newest GIF_SMALL_
##        log; never in git): stills on the lines, the lit line's GIF plays. A line with none: an empty picture (no problem)
##        File > Start from (s1-18): a ready-made screen (game over, levels, credits...) as a new menu without a file yet
## ITEM   under the list (s1-06): what the item in the cursor's line does when it is picked, and what it needs. The choices are the
##        lines of menu_actions.txt beside this file. Nothing chosen: the game is told the item's name. Preview Init / Active: how the
##        picture shows the items that need something (the Maker answers for the game here). Nothing ever happens in the picture
## OVERLAY (s1-21, decided with the owner 20 Dec) a menu file over the game, under the menu (Mk.LoadOverlay). Does > Console line
##        runs a line in the console; F4 shows the console (lines run in the game under it). The mouse: the menu item under it,
##        else the overlay's, else the game (Mk.MouseGoesTo)
## EFFECTS under Frame (s1-28): snow, sparkles, over the game and under the words; saved with the menu, so an overlay made here
##        brings its own. In a console line (F4, an overlay's item): Screens.Effect "snow" (on / off), also "on", "off", 120 (how many)
##        "The ship shoots the words" (s1-30, "shots on" in the file): the game's ship aims at the mouse, a clicked word is shot, bursts and
##        is then picked (Mk.Shoot). A game must be able to (Game.OnMenuShot, LIB_ig3d/ENGINE_CONTRACT.md): Rock Field, City Shield, Bat Duel, Squad Buggy
## SCRIPT the fourth tab (s1-14): the menu's script, written over the picture. Handlers are message.id, as a giant popup's items
##        would hear: menuPick.sound (picked; Does > My script), mouseEnter / mouseLeave.sound (lit / no longer), arrowKey.sound
##        (Left / Right while lit). The items on the left go to their handlers; Add a handler makes any of the four. Checked as it is typed (Check selects the mistake); saved beside
##        the menu file (Pause_script.livecodescript). Nothing runs here: a pick says which handler a game would run
## FILE   New, Load, Save, Save As, List > Import / Paste / Put back, About, Exit (Ctrl N, O, S too)
## THIS FILE is the script of Menu_Screen_Maker.livecode, which holds the window: the owner moves and sizes its
##        controls there and saves. `python3 -I put_script.py` puts this text into it and touches nothing else.
##        So: only Mk.Build may place or style a control, and it runs once, when there is no window yet. Controls of a
##        later step are added by Mk.AddNew, once (the window's uMakerParts remembers it): one the owner deletes stays away.
## NEEDS  ../default/lib_screens.livecodescript: it draws the picture (Screens.BuildMenu), and a game will
##        call the same handler, so what you see here is what the game shows
## ENGINE plain xTalk controls on a card: NOT Vibecode3D (Engine 1), NOT xRay (Engine 2)
##
## Every control's work is one Mk. command that takes its values (Mk.Set, Mk.ListTyped, Mk.MoveLine, Mk.LoadFile,
## Mk.SaveFile...); the dialogs are only in Mk.FilePick, Mk.MayLeave and Mk.AskRuns, so tests call the rest without a window.
######################################################################################

constant kW = 1320
constant kH = 650
constant kPictL = 410
constant kPictT = 40
constant kPictW = 900
constant kPictH = 600
constant kBg = "24,24,30"
constant kPanel = "44,44,54"
constant kPaper = "14,14,18"
constant kText = "225,225,230"
constant kDim = "150,150,162"
constant kBorder = "84,84,100"
constant kOn = "60,110,170"
constant kPick = "130,190,245"    -- behind chosen text, which the engine draws dark
constant kWarn = "255,200,90"
constant kMkSizeMin = 6       -- as in lib_screens
constant kMkSizeMax = 200
constant kMkHeightMax = 400
constant kMkEffectMax = 40
constant kBoxes = "Size,Height,Font,Size_Shadow,Size_Glow,VectorFont,LineWidth,Spacing,Lines"
constant kMkLinesMax = 99      -- as in lib_screens
constant kMkLineMax = 12       -- as in lib_screens
constant kMkSpaceMax = 60

local sC            -- the long id of the card everything is on
local sMenu         -- the menu screen (the array lib_screens describes)
local sFile         -- where it is saved, empty: nowhere yet
local sSaved        -- its text when it was last saved or loaded: differs = something to save
local sLine         -- the list line the cursor was in last
local sListTyping   -- true: the list is typed in; else a click picks a line (Mk.ListMode)
local sBefore       -- the list as it was before Import or Paste
local sStart        -- the ready-made screen it began as ("credits"): the name Save proposes
local sSay          -- the last thing done, shown above the picture
local sPopupFor
local sGame, sGameFrom, sGameSays      -- the game under the menu, what steers it, how it goes
local sLag                              -- the mouse lag test (s1-33)
local sLagDir                           -- Mk.LagUseFolder (tests); empty: Documents/My Games/Vibecode3D/LagTest
local sRuns         -- [game] the recording of the owner's play that steers it (LIB_GIF/RUNNER_LOGS)
local sPicDir       -- our small GIFs (s1-10): their folder, "none": this PC has none
local sLibsBefore   -- the libraries in use before the first game
local sActions      -- the lines of menu_actions.txt, tab between the columns
local sThere        -- true: the picture shows items as if what they need is there; else grey
local sLook         -- which look the colours change: empty = Normal, "lit " = Lit (the start of the file's names)

-------------------------------------------------------------------- open and close

on preOpenStack
   local tWhy
   set the title of me to "FOR OWNER | Menu Screen Maker: type the list, pick the look"
   set the topLeft of me to 200, 32
   Mk.NoGame true
   put Mk.UseScreens() into tWhy
   if tWhy is not empty then
      answer tWhy
      exit preOpenStack
   end if
   set the defaultStack to the short name of me
   if there is not a card "Maker" of me then Mk.Build
   Mk.AddNew
   put the long id of card "Maker" of me into sC
   go card "Maker"
   -- s1-21: the console waits for F4, whatever the window was saved with
   if there is a field "MkConIn" of sC then
      hide field "MkConOut" of sC
      hide field "MkConIn" of sC
      hide button "MkConClose" of sC
   end if
   Mk.Tab "Menu"
   Mk.ListMode false
   Mk.New
end preOpenStack

on closeStack
   if sLag["on"] is true then Mk.LagStop
   Mk.DropOverlay
   Mk.NoGame
   -- the library as a game wants it: scripts run, no hidden script stack left (s1-14)
   try
      Screens.MenuScriptsRun true
      Screens.SettingsLive true
      get Screens.MenuScript(empty)
   end try
   pass closeStack
end closeStack

on closeStackRequest
   if not Mk.MayLeave() then exit closeStackRequest
   set the destroyStack of me to true
   close stack (the mainStack of me)
end closeStackRequest

function Mk.Folder
   local tF
   put the effective filename of me into tF
   set the itemDelimiter to "/"
   delete the last item of tF
   return tF
end Mk.Folder

-- the library, fresh enough to have the builder (the engine keeps the first copy it loaded, however old). Empty, or why not
function Mk.UseScreens
   local tLib, tTry, tMenu, tErr
   put Mk.Folder() into tLib
   set the itemDelimiter to "/"
   put item 1 to -2 of tLib & "/default/lib_screens.livecodescript" into tLib
   if there is not a file tLib then return "Not found:" && tLib
   repeat with tTry = 1 to 2
      start using stack tLib
      try
         put Screens.NewMenu() into tMenu
         -- the newest thing in it: an older copy has no such handler
         if Screens.PageNames("a", "b", empty) is ("a/default_b_page.txt" & return & "a/default_b_card.livecode" & return & "a/default_b_group.livecodescript") and Screens.PageDepth() is an integer and Screens.BindRow() is an integer and Screens.PageKind("credits") is "GUI/Menus|credits" and Screens.MenuGrey(0) is false and tMenu["fade"] is not empty and tMenu["scrollbar"] is not empty and Screens.MenuName(0) is empty and tMenu["picture"] is "off" and Screens.MenuIsPainted() is among the words of "true false" and Screens.MenuPageOf() is an integer and Screens.ScriptHandler("a/b", "arrowKey") is "arrowKey.a.b" and Screens.MenuTyping() is an integer and Screens.MenuFile("x", empty, "/nowhere") is empty and Screens.FrameWords("A  size 9") is "A" and Screens.FxText("snow", "on") is not empty and Screens.FxShape("snow", 4) is not empty and Screens.FrameGlow("ScreensHint", tMenu) is tMenu["glow"] and Screens.MenuDimmed() is among the words of "true false" and Screens.EffectMost() is an integer then
            Screens.MenuScriptsRun false       -- nothing an item does happens here (s1-14: its script never runs)
            Screens.SettingsLive false         -- s1-17: a page's settings step only in the picture (the Maker's window stays)
            return empty
         end if
      catch tErr
      end try
      stop using stack "LIB_SCREENS"
      delete stack "LIB_SCREENS"
   end repeat
   return "This copy of lib_screens has no menu builder:" && tLib
end Mk.UseScreens

-------------------------------------------------------------------- building the window

command Mk.Template pType
   switch pType
      case "button"
         reset the templateButton
         set the style of the templateButton to "rectangle"
         set the opaque of the templateButton to true
         set the threeD of the templateButton to false
         set the showBorder of the templateButton to true
         set the borderColor of the templateButton to kBorder
         set the backgroundColor of the templateButton to kPanel
         set the foregroundColor of the templateButton to kText
         set the textColor of the templateButton to kText
         set the hiliteColor of the templateButton to kOn
         set the autoHilite of the templateButton to false
         set the traversalOn of the templateButton to false
         set the showFocusBorder of the templateButton to false
         set the textSize of the templateButton to 13
         set the textStyle of the templateButton to "plain"
         break
      case "field"
         reset the templateField
         set the opaque of the templateField to true
         set the threeD of the templateField to false
         set the showBorder of the templateField to true
         set the showFocusBorder of the templateField to false
         set the borderColor of the templateField to kBorder
         set the backgroundColor of the templateField to kPaper
         set the foregroundColor of the templateField to kText
         set the textColor of the templateField to kText
         set the hiliteColor of the templateField to kPick
         set the textSize of the templateField to 13
         set the textStyle of the templateField to "plain"
         set the margins of the templateField to "5,7,4,2"
         set the dontWrap of the templateField to true
         break
      case "graphic"
         reset the templateGraphic
         set the style of the templateGraphic to "rectangle"
         set the filled of the templateGraphic to true
         set the lineSize of the templateGraphic to 1
         set the foregroundColor of the templateGraphic to kBorder
         set the backgroundColor of the templateGraphic to "0,0,0"
         break
   end switch
end Mk.Template

function Mk.Button pName, pLabel, pRect, pTip
   Mk.Template "button"
   create button pName
   set the label of it to pLabel
   set the rect of it to pRect
   set the toolTip of it to pTip
   return it
end Mk.Button

function Mk.Field pName, pRect, pTip
   Mk.Template "field"
   create field pName
   set the rect of it to pRect
   set the toolTip of it to pTip
   return it
end Mk.Field

function Mk.Label pName, pText, pRect, pAlign
   Mk.Template "field"
   create field pName
   set the rect of it to pRect
   set the opaque of it to false
   set the showBorder of it to false
   set the lockText of it to true
   set the traversalOn of it to false
   set the textColor of it to kDim
   set the textAlign of it to pAlign
   set the text of it to pText
   return it
end Mk.Label

command Mk.Build
   local tB, tX, tItem
   set the defaultStack to the short name of me
   lock screen
   lock messages
   set the rect of me to 200, 32, 200 + kW, 32 + kH
   set the resizable of me to false
   set the backgroundColor of me to kBg
   set the name of card 1 of me to "Maker"
   go card "Maker"
   -- the bar
   get Mk.Button("FileMenu", "File", "8,8,64,32", empty)
   get Mk.Label("Status", empty, kPictL & ",8," & (kPictL + kPictW) & ",36", "left")
   -- the look
   get Mk.Label("L_Font", "Font", "4,44,84,68", "right")
   get Mk.Field("Font", "90,44,212,68", "Type a font, or Up / Down to go through them; a second one after a comma is used where the first is missing")
   get Mk.Button("FontMore", "v", "212,44,234,68", "Every font on this computer")
   get Mk.Label("L_Size", "Size", "4,74,84,98", "right")
   get Mk.Field("Size", "90,74,142,98", "Up / Down steps it")
   get Mk.Button("SizeLess", "-", "146,74,168,98", "Smaller (Shift: 10)")
   get Mk.Button("SizeMore", "+", "168,74,190,98", "Bigger (Shift: 10)")
   get Mk.Label("L_Style", "Style", "4,104,84,128", "right")
   put 90 into tX
   repeat for each item tItem in "bold,italic,underline,3d"
      put Mk.Button("Style_" & tItem, toUpper(char 1 of tItem), tX & ",104," & (tX + 26) & ",128", tItem) into tB
      if tItem is "3d" then
         set the label of tB to "3D"
      else
         set the textStyle of tB to tItem
      end if
      add 26 to tX
   end repeat
   get Mk.Label("L_Align", "Align", "4,134,84,158", "right")
   put 90 into tX
   -- the owner's trick: three tiny lines of text, aligned the way the button means
   repeat for each item tItem in "left,center,right"
      put Mk.Button("Align_" & tItem, tItem && "justified" & return & "text looks" & return & "best" && tItem && "justified", \
            tX & ",134," & (tX + 30) & ",158", tItem) into tB
      set the textAlign of tB to tItem
      set the textSize of tB to 2
      set the textStyle of tB to "bold"
      add 32 to tX
   end repeat
   get Mk.Label("L_Height", "Line height", "4,164,84,188", "right")
   get Mk.Field("Height", "90,164,142,188", "Pixels from one line to the next; Up / Down steps it")
   get Mk.Button("HeightLess", "-", "146,164,168,188", "Closer (Shift: 10)")
   get Mk.Button("HeightMore", "+", "168,164,190,188", "Further apart (Shift: 10)")
   get Mk.Button("HeightFixed", "Fixed", "194,164,234,188", "On: always this height. Off: it follows the font size")
   set the textSize of button "HeightFixed" to 11
   get Mk.Label("L_Anchor", "Anchor", "4,194,84,218", "right")
   get Mk.Button("Anchor", "Center", "90,194,234,218", "Where on the screen the menu sits")
   -- the list
   get Mk.Button("LineUp", "^", "250,8,274,32", "Move this line up")
   get Mk.Button("LineDown", "v", "274,8,298,32", "Move this line down")
   get Mk.Label("LineNow", empty, "352,8,406,32", "right")
   set the textSize of field "LineNow" to 11
   get Mk.Field("List", "250,40,400,220", empty)
   set the textSize of field "List" to 15
   set the tabStops of field "List" to 20
   set the vScrollbar of field "List" to true        -- the owner's numbers, 13 Dec
   set the scrollbarWidth of field "List" to 12
   -- the picture: the game's window, at its real size
   Mk.Template "graphic"
   create graphic "Picture"
   set the rect of graphic "Picture" to kPictL, kPictT, kPictL + kPictW, kPictT + kPictH
   -- every font, opened from the v beside the font's name (over the look and the list)
   get Mk.Field("FontList", "90,70,390,500", empty)
   set the lockText of field "FontList" to true
   set the listBehavior of field "FontList" to true
   set the vScrollbar of field "FontList" to true
   set the traversalOn of field "FontList" to true
   set the visible of field "FontList" to false
   -- one popup for every menu (filled and coloured just before it opens)
   reset the templateButton
   set the style of the templateButton to "menu"
   set the menuMode of the templateButton to "popup"
   set the visible of the templateButton to false
   set the foregroundColor of the templateButton to Mk.MenuInk()
   create button "MkPopup"
   Mk.AddNew
   Mk.BuildAbout
   go card "Maker"
   reset the templateButton
   reset the templateField
   reset the templateGraphic
   unlock messages
   unlock screen
end Mk.Build

-- the controls of later steps, each step's once, in places that were free; never touches a control that is there
command Mk.AddNew
   if "look" is not among the items of the uMakerParts of me then Mk.AddLook
   if "game" is not among the items of the uMakerParts of me then Mk.AddGame
   if "tabs" is not among the items of the uMakerParts of me then Mk.AddTabs
   if "fade" is not among the items of the uMakerParts of me then Mk.AddFade
   if "does" is not among the items of the uMakerParts of me then Mk.AddDoes
   if "preview" is not among the items of the uMakerParts of me then Mk.AddPreview
   if "lines" is not among the items of the uMakerParts of me then Mk.AddLines
   if "scrollbar" is not among the items of the uMakerParts of me then Mk.AddScrollBar
   if "each" is not among the items of the uMakerParts of me then Mk.AddEach
   if "pictures" is not among the items of the uMakerParts of me then Mk.AddPictures
   if "script" is not among the items of the uMakerParts of me then Mk.AddScript
   if "scriptadd" is not among the items of the uMakerParts of me then Mk.AddScriptAdd
   if "frame" is not among the items of the uMakerParts of me then Mk.AddFrame
   if "effects" is not among the items of the uMakerParts of me then Mk.AddEffects
   if "overlay" is not among the items of the uMakerParts of me then Mk.AddOverlay
   if "console" is not among the items of the uMakerParts of me then Mk.AddConsole
   -- the About words are the script's, not the layout: always this script's own
   if there is a field "AboutText" of card "About" of me then
      if the text of field "AboutText" of card "About" of me is not Mk.AboutWords() then set the text of field "AboutText" of card "About" of me to Mk.AboutWords()
   end if
end Mk.AddNew

command Mk.PartDone pPart
   local tDone
   put the uMakerParts of me into tDone
   if tDone is not empty then put comma after tDone
   set the uMakerParts of me to tDone & pPart
end Mk.PartDone

-- the list of our games, opened from File > Load... > Game, over the look as the font list is (hidden until then)
command Mk.AddGame
   local tWas
   set the defaultStack to the short name of me
   lock screen
   put the lockMessages into tWas
   set the lockMessages to true
   go card "Maker"
   get Mk.Field("GameList", "8,40,240,640", empty)
   set the visible of field "GameList" to false
   set the lockText of field "GameList" to true
   set the listBehavior of field "GameList" to true
   set the vScrollbar of field "GameList" to true
   set the tabStops of field "GameList" to 150
   Mk.PartDone "game"
   if there is a card "About" of me then set the text of field "AboutText" of card "About" of me to Mk.AboutWords()
   reset the templateField
   set the lockMessages to tWas
   unlock screen
end Mk.AddGame

-- the owner's layout of 13 Dec, evening (the sketch Menu_Maker_Sketch12132026843Pm): tabs for Game, Menu and Overlay, in Menu
-- tabs for Font and Vector, every look control in Menu_Properties_Group. This is the one step that moves controls: the places are
-- the owner's. The line width and spacing boxes (Vector_Line_Group) and what is on Game and Overlay are ours, in free places
command Mk.AddTabs
   local tWas, tCard, tLine, tName, tIds
   put the long id of card "Maker" of me into tCard
   set the defaultStack to the short name of me
   lock screen
   put the lockMessages into tWas
   set the lockMessages to true
   go card "Maker"
   repeat for each line tLine in Mk.SketchPlaces()
      put item 1 of tLine into tName
      if there is a button tName of tCard then
         set the rect of button tName of tCard to item 2 to 5 of tLine
         if tName is not among the items of "FileMenu,FontMore" then
            put tName & comma & "button" & return after tIds
         end if
      else if there is a field tName of tCard then
         set the rect of field tName of tCard to item 2 to 5 of tLine
         if tName is not "Font" then
            put tName & comma & "field" & return after tIds
         end if
      end if
   end repeat
   if there is a field "List" of tCard then set the textSize of field "List" of tCard to 14
   -- the two font boxes lie in the same place: one shows at a time
   get Mk.Field("VectorFont", "100,100,222,124", "The way the letters are drawn, with lines; Up / Down goes through them")
   get Mk.Button("VectorFontMore", "v", "222,100,244,124", "Every way to draw them")
   Mk.Group "Font_List_Group", "Font,field" & return & "FontMore,button"
   Mk.Group "Vector_Font_List_Group", "VectorFont,field" & return & "VectorFontMore,button"
   get Mk.Label("L_LineWidth", "Line", "14,410,94,434", "right")
   get Mk.Field("LineWidth", "100,410,152,434", "How thick the lines of the letters are, 1 to 12; Up / Down steps it")
   get Mk.Button("LineWidthLess", "-", "156,410,178,434", "Thinner")
   get Mk.Button("LineWidthMore", "+", "178,410,200,434", "Thicker")
   get Mk.Label("L_Spacing", "Spacing", "14,440,94,464", "right")
   get Mk.Field("Spacing", "100,440,152,464", "Pixels more between the letters, 0 to 60; Up / Down steps it")
   get Mk.Button("SpacingLess", "-", "156,440,178,464", "Closer (Shift: 10)")
   get Mk.Button("SpacingMore", "+", "178,440,200,464", "Further apart (Shift: 10)")
   Mk.Group "Vector_Line_Group", "L_LineWidth,field" & return & "LineWidth,field" & return & "LineWidthLess,button" & return & "LineWidthMore,button" & return & \
         "L_Spacing,field" & return & "Spacing,field" & return & "SpacingLess,button" & return & "SpacingMore,button"
   Mk.Group "Menu_Properties_Group", tIds & "Font_List_Group,group" & return & "Vector_Font_List_Group,group" & return & "Vector_Line_Group,group"
   if there is a field "GameList" of tCard then
      set the rect of field "GameList" of tCard to 14, 72, 397, 628
      set the visible of field "GameList" of tCard to true
      set the tabStops of field "GameList" of tCard to 220
      Mk.Group "Game_Properties_Group", "GameList,field"
   end if
   get Mk.Label("OverlayNote", "Overlays come in a later step: a layer of its own that works together with the menu.", "14,80,397,140", "left")
   set the dontWrap of field "OverlayNote" of tCard to false
   Mk.Group "Overlay_Properties_Group", "OverlayNote,field"
   -- the tabs lie under everything
   reset the templateButton
   set the style of the templateButton to "menu"
   set the menuMode of the templateButton to "tabbed"
   set the showName of the templateButton to false
   create button "Font Renderer Tab Menu"
   set the text of it to "Font" & return & "Vector"
   set the rect of it to 6, 70, 404, 638
   set the menuHistory of it to 2
   set the layer of it to 1
   create button "Layers Tab Menu"
   set the text of it to "Game" & return & "Menu" & return & "Overlay"
   set the rect of it to 2, 36, 407, 638
   set the menuHistory of it to 2
   set the layer of it to 1
   -- and what opens over the rest lies on top
   if there is a field "FontList" of tCard then
      set the rect of field "FontList" of tCard to 100, 124, 397, 628
      set the layer of field "FontList" of tCard to top
   end if
   if there is a button "MkPopup" of tCard then set the layer of button "MkPopup" of tCard to top
   put tCard into sC
   Mk.Tab "Menu"
   if there is a card "About" of me then set the text of field "AboutText" of card "About" of me to Mk.AboutWords()
   Mk.PartDone "tabs"
   reset the templateButton
   reset the templateField
   set the lockMessages to tWas
   unlock screen
end Mk.AddTabs

-- the Fade slider (the owner, 13 Dec): the list of games half as high as it is now, the slider under it
command Mk.AddFade
   local tWas, tCard, tG, tAt, tTop
   put the long id of card "Maker" of me into tCard
   if there is a group "Game_Properties_Group" of tCard then
      set the defaultStack to the short name of me
      lock screen
      put the lockMessages into tWas
      set the lockMessages to true
      put the long id of group "Game_Properties_Group" of tCard into tG
      put "14,72,397,628" into tAt
      if there is a field "GameList" of tCard then
         put the rect of field "GameList" of tCard into tAt
         put item 2 of tAt + (item 4 of tAt - item 2 of tAt) div 2 into item 4 of tAt
         set the rect of field "GameList" of tCard to tAt
         put item 4 of tAt + 12 into tTop
      else
         put item 2 of tAt + 12 into tTop
      end if
      Mk.Template "field"
      set the opaque of the templateField to false
      set the showBorder of the templateField to false
      set the lockText of the templateField to true
      set the traversalOn of the templateField to false
      set the textColor of the templateField to kDim
      set the rect of the templateField to item 1 of tAt, tTop, item 1 of tAt + 44, tTop + 24
      create field "L_Fade" in tG
      set the text of field "L_Fade" of tG to "Fade"
      set the textAlign of the templateField to "right"
      set the rect of the templateField to item 3 of tAt - 40, tTop, item 3 of tAt, tTop + 24
      create field "FadeNow" in tG
      set the text of field "FadeNow" of tG to 0
      reset the templateField
      reset the templateScrollbar
      set the style of the templateScrollbar to "scale"
      set the showValue of the templateScrollbar to false
      set the backgroundColor of the templateScrollbar to kPanel
      set the foregroundColor of the templateScrollbar to kText
      set the traversalOn of the templateScrollbar to false
      set the rect of the templateScrollbar to item 1 of tAt + 48, tTop + 2, item 3 of tAt - 44, tTop + 22
      create scrollbar "Fade" in tG
      set the startValue of scrollbar "Fade" of tG to 0
      set the endValue of scrollbar "Fade" of tG to 100
      set the lineInc of scrollbar "Fade" of tG to 1
      set the pageInc of scrollbar "Fade" of tG to 10
      set the thumbPosition of scrollbar "Fade" of tG to 0
      set the toolTip of scrollbar "Fade" of tG to "A veil over the game, under the menu: 0 = none, 100 = the game is gone"
      reset the templateScrollbar
      if there is a card "About" of me then set the text of field "AboutText" of card "About" of me to Mk.AboutWords()
      set the lockMessages to tWas
      unlock screen
   end if
   Mk.PartDone "fade"
end Mk.AddFade

-- what the item in the cursor's line does and needs (s1-06): under the list, in the Menu tab's group
command Mk.AddDoes
   local tWas, tCard, tG, tLine, tB
   put the long id of card "Maker" of me into tCard
   if there is a group "Menu_Properties_Group" of tCard then
      set the defaultStack to the short name of me
      lock screen
      put the lockMessages into tWas
      set the lockMessages to true
      put the long id of group "Menu_Properties_Group" of tCard into tG
      repeat for each line tLine in "L_Does,255,320,397,342" & return & "L_Needs,255,376,397,398" & return & "L_There,255,432,397,454"
         Mk.Template "field"
         set the opaque of the templateField to false
         set the showBorder of the templateField to false
         set the lockText of the templateField to true
         set the traversalOn of the templateField to false
         set the textColor of the templateField to kDim
         create field (item 1 of tLine) in tG
         set the rect of field (item 1 of tLine) of tG to item 2 to 5 of tLine
      end repeat
      set the text of field "L_Needs" of tG to "and needs"
      set the text of field "L_There" of tG to "Preview:"
      repeat for each line tLine in "Does,255,344,397,368" & return & "Needs,255,400,397,424" & return & \
            "There_no,255,456,326,480" & return & "There_yes,326,456,397,480"
         Mk.Template "button"
         create button (item 1 of tLine) in tG
         put the long id of button (item 1 of tLine) of tG into tB
         set the rect of tB to item 2 to 5 of tLine
      end repeat
      set the label of button "Does" of tG to "Tell the game  v"
      set the label of button "Needs" of tG to "Nothing  v"
      set the label of button "There_no" of tG to "Init"
      set the label of button "There_yes" of tG to "Active"
      set the toolTip of button "Does" of tG to "What picking this item does in a game. Here it only says so"
      set the toolTip of button "Needs" of tG to "Without it the item is grey and the arrows skip it"
      Mk.PreviewTips tG
      reset the templateField
      reset the templateButton
      if there is a card "About" of me then set the text of field "AboutText" of card "About" of me to Mk.AboutWords()
      set the lockMessages to tWas
      unlock screen
   end if
   Mk.PartDone "does"
end Mk.AddDoes

-- how many lines show (s1-07): a row under the line width and spacing, which was free; made as Line height is: the number,
-- - and +, Fixed (off: as many as fit, the rest scroll)
command Mk.AddLines
   local tWas, tG, tLine
   put the long id of card "Maker" of me into tG
   if there is a group "Menu_Properties_Group" of tG then
      set the defaultStack to the short name of me
      lock screen
      put the lockMessages into tWas
      set the lockMessages to true
      put the long id of group "Menu_Properties_Group" of tG into tG
      Mk.Template "field"
      set the opaque of the templateField to false
      set the showBorder of the templateField to false
      set the lockText of the templateField to true
      set the traversalOn of the templateField to false
      set the textColor of the templateField to kDim
      set the textAlign of the templateField to "right"
      create field "L_Lines" in tG
      set the rect of field "L_Lines" of tG to 14, 472, 94, 496
      set the text of field "L_Lines" of tG to "Lines shown"
      Mk.Template "field"
      create field "Lines" in tG
      set the rect of field "Lines" of tG to 100, 472, 152, 496
      set the toolTip of field "Lines" of tG to "How many lines show at once; a longer list scrolls. Up / Down steps it"
      repeat for each line tLine in "LinesLess,-,156,Fewer (Shift: 10)" & return & "LinesMore,+,178,More (Shift: 10)"
         Mk.Template "button"
         create button (item 1 of tLine) in tG
         set the rect of button (item 1 of tLine) of tG to item 3 of tLine, 472, item 3 of tLine + 22, 496
         set the label of button (item 1 of tLine) of tG to item 2 of tLine
         set the toolTip of button (item 1 of tLine) of tG to item 4 of tLine
      end repeat
      Mk.Template "button"
      set the textSize of the templateButton to 11
      create button "LinesFixed" in tG
      set the rect of button "LinesFixed" of tG to 204, 472, 244, 496
      set the label of button "LinesFixed" of tG to "Fixed"
      set the toolTip of button "LinesFixed" of tG to "On: always this many. Off: as many as fit, the rest scroll"
      reset the templateField
      reset the templateButton
      if there is a card "About" of me then set the text of field "AboutText" of card "About" of me to Mk.AboutWords()
      set the lockMessages to tWas
      unlock screen
   end if
   Mk.PartDone "lines"
end Mk.AddLines

-- the owner, 14 Dec: a toggle for the scroll bar, on the free row under Lines shown; made as the On of Shadow and Glow
command Mk.AddScrollBar
   local tWas, tG
   put the long id of card "Maker" of me into tG
   if there is a group "Menu_Properties_Group" of tG then
      set the defaultStack to the short name of me
      lock screen
      put the lockMessages into tWas
      set the lockMessages to true
      put the long id of group "Menu_Properties_Group" of tG into tG
      Mk.Template "field"
      set the opaque of the templateField to false
      set the showBorder of the templateField to false
      set the lockText of the templateField to true
      set the traversalOn of the templateField to false
      set the textColor of the templateField to kDim
      set the textAlign of the templateField to "right"
      create field "L_ScrollBar" in tG
      set the rect of field "L_ScrollBar" of tG to 14, 502, 94, 526
      set the text of field "L_ScrollBar" of tG to "Scroll bar"
      Mk.Template "button"
      create button "ScrollBarOn" in tG
      set the rect of button "ScrollBarOn" of tG to 100, 502, 134, 526
      set the label of button "ScrollBarOn" of tG to "On"
      set the toolTip of button "ScrollBarOn" of tG to "The thin bar beside a list that scrolls. Off: the keys and the wheel still scroll it"
      reset the templateField
      reset the templateButton
      set the lockMessages to tWas
      unlock screen
   end if
   Mk.PartDone "scrollbar"
end Mk.AddScrollBar

-- s1-16: the frame (title, hint, boxes), on the free row under Scroll bar
-- s1-21: the Overlay tab's buttons (under the note) and how it works, below them
command Mk.AddOverlay
   local tWas, tG
   put the long id of card "Maker" of me into tG
   if there is a group "Overlay_Properties_Group" of tG then
      set the defaultStack to the short name of me
      lock screen
      put the lockMessages into tWas
      set the lockMessages to true
      put the long id of group "Overlay_Properties_Group" of tG into tG
      Mk.Template "button"
      create button "OverlayLoad" in tG
      set the rect of button "OverlayLoad" of tG to 14, 150, 200, 176
      set the label of button "OverlayLoad" of tG to "Load overlay..."
      set the toolTip of button "OverlayLoad" of tG to "A menu file, shown over the game and under the menu (File > Load... > Overlay)"
      Mk.Template "button"
      create button "OverlayNone" in tG
      set the rect of button "OverlayNone" of tG to 210, 150, 397, 176
      set the label of button "OverlayNone" of tG to "No overlay"
      set the toolTip of button "OverlayNone" of tG to "Takes the overlay away"
      Mk.Template "button"
      create button "OverlayConsole" in tG
      set the rect of button "OverlayConsole" of tG to 14, 186, 200, 212
      set the label of button "OverlayConsole" of tG to "Console  (F4)"
      set the toolTip of button "OverlayConsole" of tG to "The developer console over the picture: its lines run in the game under the menu"
      reset the templateButton
      set the lockMessages to tWas
      unlock screen
   end if
   Mk.PartDone "overlay"
end Mk.AddOverlay

-- s1-21: the console, over the picture's lower left, hidden until F4 (the Game Player's colours, on the templates first)
command Mk.AddConsole
   local tWas, tC, tR
   put the long id of card "Maker" of me into tC
   set the defaultStack to the short name of me
   lock screen
   put the lockMessages into tWas
   set the lockMessages to true
   put kPictL + 8 into tR
   reset the templateField
   set the opaque of the templateField to true
   set the backgroundColor of the templateField to "8,20,12"
   set the foregroundColor of the templateField to "124,255,124"
   set the textColor of the templateField to "124,255,124"
   set the borderColor of the templateField to "40,90,55"
   set the showBorder of the templateField to true
   set the threeD of the templateField to false
   set the showFocusBorder of the templateField to false
   set the textFont of the templateField to "Courier New"
   set the textSize of the templateField to 11
   set the visible of the templateField to false
   create field "MkConOut" in tC
   set the rect of field "MkConOut" of tC to tR, kPictT + kPictH - 162, tR + 520, kPictT + kPictH - 32
   set the lockText of field "MkConOut" of tC to true
   set the traversalOn of field "MkConOut" of tC to false
   set the vScrollbar of field "MkConOut" of tC to true
   set the backgroundColor of the templateField to "10,26,14"
   set the textSize of the templateField to 12
   create field "MkConIn" in tC
   set the rect of field "MkConIn" of tC to tR, kPictT + kPictH - 30, tR + 520, kPictT + kPictH - 8
   set the dontWrap of field "MkConIn" of tC to true
   reset the templateField
   reset the templateButton
   set the style of the templateButton to "rectangle"
   set the opaque of the templateButton to true
   set the showBorder of the templateButton to false
   set the backgroundColor of the templateButton to "40,90,55"
   set the foregroundColor of the templateButton to "200,255,200"
   set the textColor of the templateButton to "200,255,200"
   set the traversalOn of the templateButton to false
   set the visible of the templateButton to false
   create button "MkConClose" in tC
   set the rect of button "MkConClose" of tC to tR + 500, kPictT + kPictH - 181, tR + 520, kPictT + kPictH - 163
   set the label of button "MkConClose" of tC to "X"
   set the textStyle of button "MkConClose" of tC to "bold"
   set the textSize of button "MkConClose" of tC to 11
   set the toolTip of button "MkConClose" of tC to "Close the console (F4)"
   reset the templateButton
   set the lockMessages to tWas
   unlock screen
   Mk.PartDone "console"
end Mk.AddConsole

command Mk.AddFrame
   local tWas, tG
   put the long id of card "Maker" of me into tG
   if there is a group "Menu_Properties_Group" of tG then
      set the defaultStack to the short name of me
      lock screen
      put the lockMessages into tWas
      set the lockMessages to true
      put the long id of group "Menu_Properties_Group" of tG into tG
      Mk.Template "field"
      set the opaque of the templateField to false
      set the showBorder of the templateField to false
      set the lockText of the templateField to true
      set the traversalOn of the templateField to false
      set the textColor of the templateField to kDim
      set the textAlign of the templateField to "right"
      create field "L_Frame" in tG
      set the rect of field "L_Frame" of tG to 14, 540, 94, 564
      set the text of field "L_Frame" of tG to "Frame"
      Mk.Template "button"
      create button "Frame" in tG
      set the rect of button "Frame" of tG to 100, 540, 250, 564
      set the label of button "Frame" of tG to "None  v"
      set the toolTip of button "Frame" of tG to "A title above the lines, a hint under them, a box round it all, a box behind each line (the pause screen's look)"
      reset the templateField
      reset the templateButton
      set the lockMessages to tWas
      unlock screen
   end if
   Mk.PartDone "frame"
end Mk.AddFrame

-- the game under the menu is about to repaint (Under.Draw): the menu's and the overlay's snow move with it
command Mk.FxStep
   Screens.FxStep
   if there is a stack "MkOverlay" then dispatch "Screens.FxStep" to stack "MkOverlay"
end Mk.FxStep

-- s1-28: snow and sparkles, on the free row under Frame
command Mk.AddEffects
   local tWas, tG
   put the long id of card "Maker" of me into tG
   if there is a group "Menu_Properties_Group" of tG then
      set the defaultStack to the short name of me
      lock screen
      put the lockMessages into tWas
      set the lockMessages to true
      put the long id of group "Menu_Properties_Group" of tG into tG
      Mk.Template "field"
      set the opaque of the templateField to false
      set the showBorder of the templateField to false
      set the lockText of the templateField to true
      set the traversalOn of the templateField to false
      set the textColor of the templateField to kDim
      set the textAlign of the templateField to "right"
      create field "L_Effects" in tG
      set the rect of field "L_Effects" of tG to 14, 570, 94, 594
      set the text of field "L_Effects" of tG to "Effects"
      Mk.Template "button"
      create button "Effects" in tG
      set the rect of button "Effects" of tG to 100, 570, 250, 594
      set the label of button "Effects" of tG to "None  v"
      set the toolTip of button "Effects" of tG to "Snow or sparkles over the game, under the words; the game's ship shoots the clicked words. Saved with the menu; a menu shown as an overlay brings its own"
      reset the templateField
      reset the templateButton
      set the lockMessages to tWas
      unlock screen
   end if
   Mk.PartDone "effects"
end Mk.AddEffects

-- pictures beside the lines (s1-10): right of Scroll bar's On, which was free
command Mk.AddPictures
   local tWas, tG
   put the long id of card "Maker" of me into tG
   if there is a group "Menu_Properties_Group" of tG then
      set the defaultStack to the short name of me
      lock screen
      put the lockMessages into tWas
      set the lockMessages to true
      put the long id of group "Menu_Properties_Group" of tG into tG
      Mk.Template "button"
      create button "Pictures" in tG
      set the rect of button "Pictures" of tG to 140, 502, 250, 526
      set the label of button "Pictures" of tG to "Pictures  Off  v"
      set the toolTip of button "Pictures" of tG to "A picture beside every line: left, right or above. The lit line's GIF plays"
      reset the templateButton
      set the lockMessages to tWas
      unlock screen
   end if
   Mk.PartDone "pictures"
end Mk.AddPictures

-- a line for each level, saved game... (s1-08): under Preview, which was free; made as Does and Needs are
command Mk.AddEach
   local tWas, tG
   put the long id of card "Maker" of me into tG
   if there is a group "Menu_Properties_Group" of tG then
      set the defaultStack to the short name of me
      lock screen
      put the lockMessages into tWas
      set the lockMessages to true
      put the long id of group "Menu_Properties_Group" of tG into tG
      Mk.Template "field"
      set the opaque of the templateField to false
      set the showBorder of the templateField to false
      set the lockText of the templateField to true
      set the traversalOn of the templateField to false
      set the textColor of the templateField to kDim
      create field "L_Each" in tG
      set the rect of field "L_Each" of tG to 255, 486, 397, 508
      set the text of field "L_Each" of tG to "and is a line for each"
      Mk.Template "button"
      create button "Each" in tG
      set the rect of button "Each" of tG to 255, 510, 397, 534
      set the label of button "Each" of tG to "One line  v"
      set the toolTip of button "Each" of tG to "One line, or a line for each level, saved game, character... that the game has (made-up ones here)"
      reset the templateField
      reset the templateButton
      set the lockMessages to tWas
      unlock screen
   end if
   Mk.PartDone "each"
end Mk.AddEach

-- the owner, 14 Dec: "Missing / There" was not clear: a look of the picture, not a setting. The words only, nothing moves
command Mk.AddPreview
   local tG, tWas
   put the long id of card "Maker" of me into tG
   if there is a group "Menu_Properties_Group" of tG then
      put the long id of group "Menu_Properties_Group" of tG into tG
      put the lockMessages into tWas
      set the lockMessages to true
      if there is a field "L_There" of tG then set the text of field "L_There" of tG to "Preview:"
      if there is a button "There_no" of tG then set the label of button "There_no" of tG to "Init"
      if there is a button "There_yes" of tG then set the label of button "There_yes" of tG to "Active"
      Mk.PreviewTips tG
      set the lockMessages to tWas
   end if
   Mk.PartDone "preview"
end Mk.AddPreview

command Mk.PreviewTips pG
   if there is a button "There_no" of pG then set the toolTip of button "There_no" of pG to "Preview only: the screen as a new player first sees it (no saved game yet...): items that need something are grey"
   if there is a button "There_yes" of pG then set the toolTip of button "There_yes" of pG to "Preview only: the screen once what the items need is there: none is grey"
end Mk.PreviewTips

-- where the owner put each control
function Mk.SketchPlaces
   local tOut
   put "FileMenu,8,4,64,28;L_Font,14,100,94,124;Font,100,100,222,124;FontMore,222,100,244,124;L_Size,14,130,94,154;" & \
         "Size,100,130,152,154;SizeLess,156,130,178,154;SizeMore,178,130,200,154;L_Style,14,160,94,184;Style_bold,100,160,126,184;" & \
         "Style_italic,126,160,152,184;Style_underline,152,160,178,184;Style_3d,178,160,204,184;L_Align,14,190,94,214;" & \
         "Align_left,100,190,130,214;Align_center,132,190,162,214;Align_right,164,190,194,214;L_Height,14,220,94,244;" & \
         "Height,100,220,152,244;HeightLess,156,220,178,244;HeightMore,178,220,200,244;HeightFixed,204,220,244,244;" & \
         "L_Anchor,14,250,94,274;Anchor,100,250,244,274;LineUp,257,100,281,124;LineDown,281,100,305,124;LineNow,343,100,397,124;" & \
         "List,255,132,397,312;L_Look,14,290,94,314;Look_normal,100,290,172,314;Look_lit,172,290,244,314;L_Color,14,320,94,344;" & \
         "Color_color,100,320,172,344;L_Shadow,14,350,94,374;On_Shadow,100,350,134,374;Color_Shadow,138,350,186,374;" & \
         "Size_Shadow,192,350,244,374;L_Glow,14,380,94,404;On_Glow,100,380,134,404;Color_Glow,138,380,186,404;" & \
         "Size_Glow,192,380,244,404" into tOut
   replace ";" with return in tOut
   return tOut
end Mk.SketchPlaces

-- controls of this card into a group: "name,kind" lines; those the owner deleted are left out
command Mk.Group pName, pLines
   local tLine, tDo, tOwner, tFirst
   repeat for each line tLine in pLines
      if item 2 of tLine is "button" and there is not a button (item 1 of tLine) then next repeat
      if item 2 of tLine is "field" and there is not a field (item 1 of tLine) then next repeat
      if item 2 of tLine is "group" and there is not a group (item 1 of tLine) then next repeat
      if tDo is empty then
         put item 2 of tLine && quote & item 1 of tLine & quote into tOwner
      else
         put " and " after tDo
      end if
      put item 2 of tLine && quote & item 1 of tLine & quote after tDo
   end repeat
   if tDo is empty then exit Mk.Group
   do "put the short id of" && tOwner && "into tFirst"
   do "group" && tDo
   -- a new group is not always the last one: ask its first control
   put the owner of control id tFirst of this card into tOwner
   set the name of tOwner to pName
end Mk.Group

command Mk.AddLook
   local tWas, tTop, tKind, tB, tCard, tNew, tName
   put the long id of card "Maker" of me into tCard
   set the defaultStack to the short name of me
   lock screen
   put the lockMessages into tWas
   set the lockMessages to true
   go card "Maker"
   get Mk.Label("L_Look", "Look of", "4,234,84,258", "right")
   get Mk.Button("Look_normal", "Normal", "90,234,162,258", "Color, Shadow and Glow change every item")
   get Mk.Button("Look_lit", "Lit", "162,234,234,258", "Color, Shadow and Glow change the lit item: the one the arrows or the mouse are on")
   get Mk.Label("L_Color", "Color", "4,264,84,288", "right")
   get Mk.Button("Color_color", empty, "90,264,162,288", "Choose the color of the words")
   put "L_Look,Look_normal,Look_lit,L_Color,Color_color" into tNew
   put 294 into tTop
   repeat for each item tKind in "Shadow,Glow"
      get Mk.Label("L_" & tKind, tKind, 4 & comma & tTop & ",84," & (tTop + 24), "right")
      get Mk.Button("On_" & tKind, "On", 90 & comma & tTop & ",124," & (tTop + 24), tKind && "on or off")
      get Mk.Button("Color_" & tKind, empty, 128 & comma & tTop & ",176," & (tTop + 24), "Choose its color")
      get Mk.Field("Size_" & tKind, 182 & comma & tTop & ",234," & (tTop + 24), "Its size, 1 to 40; Up / Down steps it")
      put ",L_" & tKind & ",On_" & tKind & ",Color_" & tKind & ",Size_" & tKind after tNew
      add 30 to tTop
   end repeat
   -- an empty label shows the button's name instead
   repeat for each item tName in "Color_color,Color_Shadow,Color_Glow"
      set the showName of button tName of tCard to false
   end repeat
   -- under the font list, which opens over this place
   repeat for each item tName in tNew
      if there is a button tName of tCard then
         put the long id of button tName of tCard into tB
      else
         put the long id of field tName of tCard into tB
      end if
      if the layer of tB > the layer of field "FontList" of tCard then set the layer of tB to the layer of field "FontList" of tCard
   end repeat
   -- the About card's words tell of them too
   if there is a card "About" of me then set the text of field "AboutText" of card "About" of me to Mk.AboutWords()
   Mk.PartDone "look"
   reset the templateButton
   reset the templateField
   set the lockMessages to tWas
   unlock screen
end Mk.AddLook

function Mk.AboutWords
   local tText
   put "Monday, December 14, 2026" & return & "Menu_Screen_Maker" & return & "Menu Screen Maker (the list, its look, and the lit item)" & return & return & \
         "Makes the menus a game shows on its screen: type the list, pick the look, see it at the size the game shows it, save it." & return & return & \
         "-  Type in the list: a line is an item, an empty line is a gap" & return & \
         "-  ^ v above it move the line the cursor is in. Tab indents it: a page of the item above, with Back" & return & \
         "-  Up and Down in the Font, Size, Line height and Lines shown boxes step through them" & return & \
         "-  The open tab is what the menu uses: Vector (letters made of lines, the same everywhere) or Font (this computer's)" & return & \
         "-  Normal / Lit says which look Color, Shadow and Glow change; Lit is the item you are on" & return & \
         "-  Under the list: what the cursor's item does (My script: its own, in the Script tab), needs, if it is a line for each level..." & return & \
         "-  In the picture: mouse or arrows move the lit item, a click or Enter picks it; a long list scrolls (wheel, Page keys, bar)" & return & \
         "-  The Game tab (or File > Load... > Game) plays one of our games under the menu; Escape stops and starts it, (no game) takes it away" & return & \
         "-  Fade, under the list of games, lays a veil between the game and the menu; it is saved with the menu" & return & \
         "-  File > Start from: a ready-made screen (credits...). File > Save keeps it as a text file (Ctrl S; Ctrl O loads, Ctrl N new)" & return & return & \
         "Did it work? Tell Claude, or leave a note; nothing else is watching. Not here yet: games that load these files." into tText
   return tText
end Mk.AboutWords

command Mk.BuildAbout
   create card "About"
   go card "About"
   get Mk.Label("AboutText", Mk.AboutWords(), "60,40,1260,520", "left")
   set the dontWrap of field "AboutText" to false
   set the textSize of field "AboutText" to 18
   set the textColor of field "AboutText" to kText
   get Mk.Button("AboutBack", "Back to the maker", "60,560,260,596", empty)
end Mk.BuildAbout

-------------------------------------------------------------------- the SCRIPT tab (s1-14)
-- An item whose Does is "My script" runs its own menuPick.<id> in the menu's script, written here; any item can also have
-- mouseEnter / mouseLeave / arrowKey handlers (Add a handler). The script is one text for all the
-- items of the menu, saved beside the menu file (Pause.txt: Pause_script.livecodescript). Left: the items, a click goes to the
-- item's handler (an item that tells the game gets one, and Does: My script); right, over the picture: the script. It is checked
-- as it is typed: a mistake is said under the items, and Check selects it. Nothing runs here: a pick in
-- the picture says which handler a game would run (the owner, 13 Dec: nothing an item does happens while a menu is made).

local sScriptText, sScriptWhy       -- the script last checked, and what the check said (empty: no mistake)

command Mk.AddScript
   local tWas, tCard, tTabs, tF
   put the long id of card "Maker" of me into tCard
   set the defaultStack to the short name of me
   lock screen
   put the lockMessages into tWas
   set the lockMessages to true
   go card "Maker"
   -- a fourth tab, after the owner's three
   if there is a button "Layers Tab Menu" of tCard then
      put the text of button "Layers Tab Menu" of tCard into tTabs
      if "Script" is not among the lines of tTabs then set the text of button "Layers Tab Menu" of tCard to tTabs & return & "Script"
   end if
   get Mk.Label("L_ScriptItems", "The items: a click goes to its handler (an item that tells the game gets one)", "14,72,397,110", "left")
   set the dontWrap of field "L_ScriptItems" to false
   get Mk.Field("ScriptItems", "14,112,397,470", "Click an item to go to its handler in the script")
   set the lockText of field "ScriptItems" to true
   set the listBehavior of field "ScriptItems" to true
   set the dontWrap of field "ScriptItems" to true
   set the vScrollbar of field "ScriptItems" to true
   set the tabStops of field "ScriptItems" to 130
   get Mk.Button("ScriptCheck", "Check", "14,480,110,504", "Find the first mistake and select it in the script")
   get Mk.Label("ScriptSays", empty, "14,510,397,628", "left")
   set the dontWrap of field "ScriptSays" to false
   set the textColor of field "ScriptSays" to kText
   -- the script, over the picture while this tab is open
   get Mk.Field("ScriptText", "410,40,1310,640", "The menu's script: a handler for each item whose Does is My script")
   put it into tF
   set the dontWrap of tF to true
   set the vScrollbar of tF to true
   set the hScrollbar of tF to true
   set the backgroundColor of tF to kPaper
   set the textColor of tF to kText
   set the textFont of tF to "Courier New"
   set the textSize of tF to 14
   set the tabStops of tF to 24
   Mk.Group "Script_Properties_Group", "L_ScriptItems,field" & return & "ScriptItems,field" & return & "ScriptCheck,button" & return & \
         "ScriptSays,field" & return & "ScriptText,field"
   if there is a group "Script_Properties_Group" of tCard then set the visible of group "Script_Properties_Group" of tCard to false
   reset the templateField
   reset the templateButton
   Mk.PartDone "script"
   if there is a card "About" of me then set the text of field "AboutText" of card "About" of me to Mk.AboutWords()
   set the lockMessages to tWas
   unlock screen
end Mk.AddScript

-- the item's handler for a message (none: menuPick)
function Mk.ScriptName pLine, pMsg
   local tIds
   put Screens.MenuIds(sMenu) into tIds
   return Screens.ScriptHandler(tIds["items"][pLine]["id"], pMsg)
end Mk.ScriptName

-- the messages the item has handlers for, by commas
function Mk.ScriptHas pLine
   local tOut, tMsg
   repeat for each item tMsg in Screens.ScriptMessages()
      if Mk.ScriptAt(Mk.ScriptName(pLine, tMsg)) is not empty then put tMsg & comma after tOut
   end repeat
   return char 1 to -2 of tOut
end Mk.ScriptHas

-- "first,last" lines of a handler in the script; empty: not written
function Mk.ScriptAt pName
   local tLine
   repeat for each line tLine in Screens.ScriptHandlers(sMenu["script"])
      if item 1 of tLine is pName then return item 2 to 3 of tLine
   end repeat
   return empty
end Mk.ScriptAt

-- the first mistake ("line,character,words"), checked once a text
function Mk.ScriptWhy
   if sMenu["script"] is not sScriptText then
      put sMenu["script"] into sScriptText
      if sScriptText is empty then
         put empty into sScriptWhy
      else
         put Screens.ScriptMistake(sScriptText) into sScriptWhy
      end if
   end if
   return sScriptWhy
end Mk.ScriptWhy

-- what Does says of an item with "do: script"
function Mk.ScriptDoes pLine
   local tName, tWhy
   put Mk.ScriptName(pLine) into tName
   put Mk.ScriptWhy() into tWhy
   if Mk.ScriptAt(tName) is empty then return "Its own script would run, but" && tName && "is not written yet (SCRIPT tab): until then the game is told its name"
   if tWhy is not empty then return "Its own script runs (" & tName & "), once the script's mistake on line" && item 1 of tWhy && "is put right (SCRIPT tab)"
   return "Its own script runs:" && tName && "(SCRIPT tab)"
end Mk.ScriptDoes

function Mk.FileName pPath
   set the itemDelimiter to "/"
   return item -1 of pPath
end Mk.FileName

-- the items, a line each, and what their script is
command Mk.ScriptList
   local tOut, tLine, i
   if sC is empty or there is not a field "ScriptItems" of sC then exit Mk.ScriptList
   repeat with i = 1 to Mk.Count()
      if not Mk.IsItem(i) then
         put "-" & return after tOut
         next repeat
      end if
      repeat sMenu["items"][i]["level"] times
         put "    " after tOut
      end repeat
      put sMenu["items"][i]["label"] & tab after tOut
      put Mk.ScriptHas(i) into tLine
      if Mk.PartOf(i, "do") is "script" and "menuPick" is not among the items of tLine then
         put "menuPick to write" & comma & tLine into tLine
      else if Mk.PartOf(i, "do") is not "script" and "menuPick" is among the items of tLine then
         put "menuPick (Does is not My script)" into item itemOffset("menuPick", tLine) of tLine
      end if
      if char -1 of tLine is comma then delete char -1 of tLine
      if tLine is Screens.ScriptMessages() then put "all four" into tLine
      replace comma with ", " in tLine
      put tLine & return after tOut
   end repeat
   delete char -1 of tOut
   -- the handlers' column wide enough (it began at 200: cut off)
   if the tabStops of field "ScriptItems" of sC is 200 then set the tabStops of field "ScriptItems" of sC to 130
   if the text of field "ScriptItems" of sC is not tOut then
      lock messages
      set the text of field "ScriptItems" of sC to tOut
      if Mk.IsItem(sLine) then set the hilitedLine of field "ScriptItems" of sC to sLine
      unlock messages
   end if
end Mk.ScriptList

-- what the check says, under the items
command Mk.ScriptSays
   local tWhy, tText
   if sC is empty or there is not a field "ScriptSays" of sC then exit Mk.ScriptSays
   put Mk.ScriptWhy() into tWhy
   if sMenu["script"] is empty then
      put "No script yet. Choose an item, or Does > My script on the Menu tab." into tText
      set the textColor of field "ScriptSays" of sC to kDim
   else if tWhy is empty then
      put "No mistakes. A game runs it; here a pick only says what would run." into tText
      set the textColor of field "ScriptSays" of sC to kDim
   else
      put "Line" && item 1 of tWhy & ", character" && item 2 of tWhy & ":" && item 3 to -1 of tWhy & return & \
            "A game keeps the last script with no mistake until this one is right." into tText
      set the textColor of field "ScriptSays" of sC to kWarn
   end if
   if the text of field "ScriptSays" of sC is not tText then set the text of field "ScriptSays" of sC to tText
end Mk.ScriptSays

-- the script was typed in
command Mk.ScriptTyped pText
   put pText into sMenu["script"]
   Mk.ScriptSays
   Mk.ScriptList
   Mk.ShowDoes
   Mk.ShowStatus
end Mk.ScriptTyped

-- go to an item's handler for a message (made when it is not there). No message: its menuPick when it has one or can have one,
-- else its first handler. menuPick only for an item that tells the game (it then gets Does: My script) or already has My script;
-- the others (mouseEnter, mouseLeave, arrowKey) for any item
command Mk.ScriptGo pLine, pMsg
   local tName, tAt, tDo
   if not Mk.IsItem(pLine) then exit Mk.ScriptGo
   put Screens.MenuIds(sMenu) into sMenu
   put pLine into sLine
   put Mk.PartOf(pLine, "do") into tDo
   if pMsg is empty then
      put "menuPick" into pMsg
      if Mk.ScriptAt(Mk.ScriptName(pLine, "menuPick")) is empty and ((tDo is not empty and tDo is not "script") or (tDo is empty and Mk.HasPage(pLine))) then
         if Mk.ScriptHas(pLine) is not empty then put item 1 of Mk.ScriptHas(pLine) into pMsg
      end if
   end if
   put Mk.ScriptName(pLine, pMsg) into tName
   put Mk.ScriptAt(tName) into tAt
   if tAt is empty then
      if pMsg is "menuPick" and tDo is not empty and tDo is not "script" then
         put sMenu["items"][pLine]["label"] && "does" && Mk.DoesWords(tDo) & ". For its own menuPick choose Does > My script (Menu tab); Add a handler has the others" into sSay
         Mk.ShowStatus
         exit Mk.ScriptGo
      end if
      if pMsg is "menuPick" and tDo is empty and Mk.HasPage(pLine) then
         put sMenu["items"][pLine]["label"] && "opens its page. For its own menuPick choose Does > My script (Menu tab); Add a handler has the others" into sSay
         Mk.ShowStatus
         exit Mk.ScriptGo
      end if
      -- one empty line between handlers
      if sMenu["script"] is not empty then
         repeat while char -1 of sMenu["script"] is return
            delete char -1 of sMenu["script"]
         end repeat
         put return & return after sMenu["script"]
      end if
      put Screens.ScriptNew(sMenu["items"][pLine]["id"], sMenu["items"][pLine]["label"], pMsg) after sMenu["script"]
      Mk.ScriptFill
      put Mk.ScriptAt(tName) into tAt
      put sMenu["items"][pLine]["label"] && "now has its handler," && tName & ": write what it does between its first and last line" into sSay
   else
      put sMenu["items"][pLine]["label"] & ":" && tName into sSay
   end if
   if tDo is empty and pMsg is "menuPick" then
      put Screens.SetItemPart(sMenu["items"][pLine], "do", "script") into sMenu["items"][pLine]
      put sSay & ". Does: My script" into sSay
   end if
   Mk.Tab "Script"
   Mk.Show
   Mk.ScriptShow item 1 of tAt, item 2 of tAt
end Mk.ScriptGo

-- Add a handler (the owner, 15 Dec: every usual one as a template): the four messages for the cursor's item, ticked when written
function Mk.ScriptAddMenu
   local tOut, tMsg, tWords
   if not Mk.IsItem(sLine) then return "(choose an item first)"
   repeat for each item tMsg in Screens.ScriptMessages()
      switch tMsg
         case "menuPick"
            put "picked" into tWords
            break
         case "mouseEnter"
            put "lit (mouse or arrows came onto it)" into tWords
            break
         case "mouseLeave"
            put "no longer lit" into tWords
            break
         case "arrowKey"
            put "Left / Right while lit" into tWords
            break
      end switch
      put Mk.Tick(tMsg is among the items of Mk.ScriptHas(sLine)) & tMsg & ":" && tWords & return after tOut
   end repeat
   return tOut & "-" & return & "All of them"
end Mk.ScriptAddMenu

command Mk.ScriptAddPicked pItem
   local tMsg
   if pItem is "All of them" then
      repeat for each item tMsg in Screens.ScriptMessages()
         Mk.ScriptGo sLine, tMsg
      end repeat
      Mk.ScriptGo sLine
      exit Mk.ScriptAddPicked
   end if
   set the itemDelimiter to ":"
   put item 1 of pItem into tMsg
   set the itemDelimiter to comma
   if tMsg is among the items of Screens.ScriptMessages() then Mk.ScriptGo sLine, tMsg
end Mk.ScriptAddPicked

-- the button for it, beside Check (once)
command Mk.AddScriptAdd
   local tWas, tG
   put the long id of card "Maker" of me into tG
   if there is a group "Script_Properties_Group" of tG then
      set the defaultStack to the short name of me
      lock screen
      put the lockMessages into tWas
      set the lockMessages to true
      put the long id of group "Script_Properties_Group" of tG into tG
      Mk.Template "button"
      create button "ScriptAdd" in tG
      set the rect of button "ScriptAdd" of tG to 116, 480, 290, 504
      set the label of button "ScriptAdd" of tG to "Add a handler  v"
      set the toolTip of button "ScriptAdd" of tG to "menuPick, mouseEnter, mouseLeave, arrowKey: a template for the chosen item"
      reset the templateButton
      set the lockMessages to tWas
      unlock screen
   end if
   Mk.PartDone "scriptadd"
end Mk.AddScriptAdd

-- the words of an action, as the Does menu has them
function Mk.DoesWords pDo
   set the itemDelimiter to tab
   if Mk.Choice("action", pDo) is not empty then return item 3 of Mk.Choice("action", pDo)
   return pDo
end Mk.DoesWords

-- the script field's text from the menu (a load, a new handler): never while it is typed in
command Mk.ScriptFill
   if sC is empty or there is not a field "ScriptText" of sC then exit Mk.ScriptFill
   if the text of field "ScriptText" of sC is sMenu["script"] then exit Mk.ScriptFill
   lock messages
   set the text of field "ScriptText" of sC to sMenu["script"]
   unlock messages
end Mk.ScriptFill

-- lines pFirst to pLast in sight, the cursor at the end of the line under the first (the handler's body)
command Mk.ScriptShow pFirst, pLast
   local tF, tPitch
   if sC is empty or there is not a field "ScriptText" of sC or pFirst is not an integer then exit Mk.ScriptShow
   put the long id of field "ScriptText" of sC into tF
   put the effective textHeight of tF into tPitch
   if tPitch is not an integer or tPitch < 1 then put 18 into tPitch
   set the vScroll of tF to max(0, (pFirst - 3) * tPitch)
   if the visible of tF and Mk.TabNow() is "Script" then
      focus on tF
      if pLast > pFirst + 1 then
         select after line (pLast - 1) of tF
      else
         select after line pFirst of tF
      end if
   end if
end Mk.ScriptShow

-- Check: the mistake selected in the script (true: there was one)
function Mk.ScriptCheck
   local tWhy, tF, tAt, tLine, tChar
   put sMenu["script"] into sScriptText
   if sScriptText is empty then
      put empty into sScriptWhy
   else
      put Screens.ScriptMistake(sScriptText) into sScriptWhy
   end if
   put sScriptWhy into tWhy
   Mk.ScriptSays
   if tWhy is empty then
      if sMenu["script"] is not empty then put "The script has no mistakes" into sSay
      Mk.ShowStatus
      return false
   end if
   put item 1 of tWhy into tLine
   put max(1, item 2 of tWhy) into tChar
   put "The script has a mistake on line" && tLine into sSay
   Mk.ShowStatus
   if sC is empty or there is not a field "ScriptText" of sC or Mk.TabNow() is not "Script" then return true
   put the long id of field "ScriptText" of sC into tF
   if tLine > the number of lines of field "ScriptText" of sC then return true
   put the number of chars of line 1 to (tLine - 1) of field "ScriptText" of sC into tAt
   if tLine > 1 then add 1 to tAt
   if tChar > the number of chars of line tLine of field "ScriptText" of sC then put max(1, the number of chars of line tLine of field "ScriptText" of sC) into tChar
   focus on tF
   if the number of chars of line tLine of field "ScriptText" of sC is 0 then
      select before char (tAt + 1) of tF
   else
      select char (tAt + 1) to (tAt + the number of chars of line tLine of field "ScriptText" of sC) of tF
   end if
   set the vScroll of tF to max(0, (tLine - 3) * the effective textHeight of tF)
   return true
end Mk.ScriptCheck

-- the script tab's group lies over the picture: on top after every drawing
command Mk.ScriptOnTop
   if sC is empty or there is not a group "Script_Properties_Group" of sC then exit Mk.ScriptOnTop
   if Mk.TabNow() is not "Script" then exit Mk.ScriptOnTop
   set the layer of group "Script_Properties_Group" of sC to top
end Mk.ScriptOnTop

-------------------------------------------------------------------- the tabs

-- Game, Menu or Overlay: its group shows, the others hide
command Mk.Tab pTab
   local tWas, tAt, tItem
   put itemOffset(pTab, "Game,Menu,Overlay,Script") into tAt
   if tAt is 0 or sC is empty then exit Mk.Tab
   lock screen
   put the lockMessages into tWas
   set the lockMessages to true       -- choosing a tab by script also sends menuPick
   if there is a button "Layers Tab Menu" of sC then set the menuHistory of button "Layers Tab Menu" of sC to tAt
   repeat for each item tItem in "Game,Menu,Overlay,Script"
      if there is a group (tItem & "_Properties_Group") of sC then set the visible of group (tItem & "_Properties_Group") of sC to tItem is pTab
   end repeat
   if there is a button "Font Renderer Tab Menu" of sC then set the visible of button "Font Renderer Tab Menu" of sC to pTab is "Menu"
   if there is a field "FontList" of sC then set the visible of field "FontList" of sC to false
   if pTab is "Script" then
      Mk.ScriptOnTop
      Mk.ScriptFill
      Mk.ScriptList
      Mk.ScriptSays
   end if
   if pTab is "Overlay" then Mk.ShowOverlayTab
   set the lockMessages to tWas
   unlock screen
end Mk.Tab

function Mk.TabNow
   if sC is empty or there is not a button "Layers Tab Menu" of sC then return "Menu"
   return item (the menuHistory of button "Layers Tab Menu" of sC) of "Game,Menu,Overlay,Script"
end Mk.TabNow

-- a tab the owner chose
command Mk.TabPicked pTab
   focus on nothing       -- a box still being typed in keeps its value
   if pTab is "Game" then
      Mk.ShowGames
   else
      Mk.Tab pTab
   end if
end Mk.TabPicked

-- Font or Vector: the kind of lettering, with its own controls
command Mk.Letters pKind
   focus on nothing
   Mk.ShowFonts false
   Mk.Set "letters", pKind
end Mk.Letters

command Mk.ShowLetters
   local tWas, tVector
   put sMenu["letters"] is "vector" into tVector
   put the lockMessages into tWas
   set the lockMessages to true
   if there is a button "Font Renderer Tab Menu" of sC then
      if tVector then
         set the menuHistory of button "Font Renderer Tab Menu" of sC to 2
      else
         set the menuHistory of button "Font Renderer Tab Menu" of sC to 1
      end if
   end if
   if there is a group "Font_List_Group" of sC then set the visible of group "Font_List_Group" of sC to not tVector
   if there is a group "Vector_Font_List_Group" of sC then set the visible of group "Vector_Font_List_Group" of sC to tVector
   if there is a group "Vector_Line_Group" of sC then set the visible of group "Vector_Line_Group" of sC to tVector
   set the lockMessages to tWas
   Mk.PutField "VectorFont", sMenu["vector style"]
   Mk.PutField "LineWidth", sMenu["line width"]
   Mk.PutField "Spacing", sMenu["letter spacing"]
end Mk.ShowLetters

-------------------------------------------------------------------- the veil over the game (s1-24)

-- the slider moved: only the veil changes, the menu is not made anew
command Mk.Fade pValue
   put Screens.MenuCheck("fade", pValue) into pValue
   if pValue is empty then exit Mk.Fade
   put pValue into sMenu["fade"]
   put empty into sSay
   if pValue > 0 and sGame is empty then put "Fade shows over a game: pick one in the list" into sSay
   Mk.Veil
   Mk.ShowFade
   Mk.ShowStatus
end Mk.Fade

-- the veil in the colour that is behind it now (a game brings its own)
command Mk.Veil
   Screens.FadeMenu sMenu["fade"], Mk.Back()
end Mk.Veil

function Mk.Back
   if there is a group "MkGame" of sC then
      if there is a graphic "UG_Back" of group "MkGame" of sC then return the backgroundColor of graphic "UG_Back" of group "MkGame" of sC
   end if
   if there is a graphic "Picture" of sC then return the backgroundColor of graphic "Picture" of sC
   return empty
end Mk.Back

command Mk.ShowFade
   local tWas
   Mk.PutField "FadeNow", sMenu["fade"]
   if there is not a scrollbar "Fade" of sC then exit Mk.ShowFade
   if round(the thumbPosition of scrollbar "Fade" of sC) is sMenu["fade"] then exit Mk.ShowFade
   put the lockMessages into tWas
   set the lockMessages to true
   set the thumbPosition of scrollbar "Fade" of sC to sMenu["fade"]
   set the lockMessages to tWas
end Mk.ShowFade

on scrollbarDrag pValue
   if sC is empty or the short name of the target is not "Fade" then pass scrollbarDrag
   Mk.Fade round(pValue)
end scrollbarDrag

-------------------------------------------------------------------- the menu screen

-- one part of the look: the same names and checks as the file ("font", "size", "line height"...)
command Mk.Set pKey, pValue
   local tValue
   put Screens.MenuCheck(pKey, pValue) into tValue
   if tValue is empty then return "no"
   switch pKey
      case "line height"
         put tValue into sMenu["height"]
         break
      case "style"
         if tValue is "plain" then put empty into tValue
         put tValue into sMenu["style"]
         break
      default
         put tValue into sMenu[pKey]
   end switch
   put empty into sSay
   Mk.Show
   return empty
end Mk.Set

function Mk.Menu
   return sMenu
end Mk.Menu

-------------------------------------------------------------------- the frame: title, hint, boxes (s1-16)

constant kFrameBoxes = "box|Box round it all,line back|A box behind each line,lit back|The lit line's box"

function Mk.FrameMenu
   local tOut, tPair
   put Mk.Tick(sMenu["title"] is not empty) & "Title..." & return & Mk.Tick(sMenu["hint"] is not empty) & "Hint..." & return & "-" into tOut
   set the itemDelimiter to comma
   repeat for each item tPair in kFrameBoxes
      set the itemDelimiter to "|"
      put return & Mk.Tick(Mk.FrameOn(item 1 of tPair)) & item 2 of tPair after tOut
      set the itemDelimiter to comma
   end repeat
   put return & "-" & return & "As the pause screen" & return & "None" after tOut
   return tOut
end Mk.FrameMenu

function Mk.FrameOn pKey
   local tA
   put Screens.BoxParts(sMenu[pKey], pKey) into tA
   return tA["on"] is true
end Mk.FrameOn

command Mk.FramePick pItem
   local tPair, tKey, tA, tPause, tWords
   switch pItem
      case "Title..."
      case "Hint..."
         put toLower(word 1 of pItem) into tKey
         put char 1 to -4 of pItem into tWords
         ask tWords & " (empty: none). A size if wanted at the end: size 26" with sMenu[tKey]
         if it is empty and the result is "cancel" then exit Mk.FramePick
         Mk.FrameText tKey, it
         exit Mk.FramePick
      case "As the pause screen"
         -- the five lines of our pause screen's file (LIB_SCREENS/Data/GUI/Menus/default_pause.txt)
         set the itemDelimiter to "/"
         put Screens.LoadMenu(item 1 to -2 of Mk.Folder() & "/Data/GUI/Menus/default_pause.txt") into tPause
         if tPause["error"] is not empty then put Screens.NewMenu() into tPause
         set the itemDelimiter to comma
         -- 21 Dec 2026: and its title's own glow (the keepsake look has no boxes: they come off)
         repeat for each item tKey in "title,title glow,hint,box,line back,lit back"
            put tPause[tKey] into sMenu[tKey]
         end repeat
         put "The pause screen's frame: its title (and its glow), its hint, its boxes" into sSay
         Mk.Show
         exit Mk.FramePick
      case "None"
         put empty into sMenu["title"]
         put empty into sMenu["title glow"]
         put "off" into sMenu["title pulse"]
         put empty into sMenu["hint"]
         repeat for each item tKey in "box,line back,lit back"
            put Screens.BoxParts(sMenu[tKey], tKey) into tA
            put false into tA["on"]
            put Screens.BoxText(tKey, tA) into sMenu[tKey]
         end repeat
         put "No frame" into sSay
         Mk.Show
         exit Mk.FramePick
   end switch
   set the itemDelimiter to comma
   repeat for each item tPair in kFrameBoxes
      set the itemDelimiter to "|"
      if item 2 of tPair is pItem then put item 1 of tPair into tKey
      set the itemDelimiter to comma
   end repeat
   if tKey is empty then exit Mk.FramePick
   put Screens.BoxParts(sMenu[tKey], tKey) into tA
   put not tA["on"] into tA["on"]
   put Screens.BoxText(tKey, tA) into sMenu[tKey]
   put pItem & ":" && word -1 of sMenu[tKey] into sSay
   if tA["on"] then put pItem & ": on (its colours are in the menu file:" && sMenu[tKey] & ")" into sSay
   Mk.Show
end Mk.FramePick

-- the title or the hint's words (empty: none)
command Mk.FrameText pKey, pText
   local tValue
   if word 1 to -1 of pText is empty then
      put empty into sMenu[pKey]
   else
      put Screens.MenuCheck(pKey, pText) into tValue
      if tValue is empty then
         put "Not a" && pKey & ":" && pText into sSay
         Mk.ShowStatus
         exit Mk.FrameText
      end if
      put tValue into sMenu[pKey]
   end if
   put empty into sSay
   Mk.Show
end Mk.FrameText

-- the Frame button's words: what there is
function Mk.FrameLabel
   local tOut
   if sMenu["title"] is not empty then put "Title, " after tOut
   if sMenu["hint"] is not empty then put "Hint, " after tOut
   if Mk.FrameOn("box") or Mk.FrameOn("line back") then put "Boxes, " after tOut
   if tOut is empty then return "None  v"
   return char 1 to -3 of tOut & "  v"
end Mk.FrameLabel

-------------------------------------------------------------------- snow and sparkles (s1-28)

constant kFxHowMany = "A few|25|10,Some|60|24,Many|140|60"   -- flakes, sparkles; any other number: in the menu file

function Mk.FxOn pKind
   return Screens.FxPart(sMenu[pKind], "on")
end Mk.FxOn

function Mk.EffectsMenu
   local tOut, tRow, tMany
   put Mk.Tick(Mk.FxOn("snow")) & "Snow" & return & Mk.Tick(Mk.FxOn("sparkles")) & "Sparkles" & return & "-" into tOut
   put Mk.FxMany() into tMany
   repeat for each item tRow in kFxHowMany
      set the itemDelimiter to "|"
      put return & Mk.Tick(item 1 of tRow is tMany) & item 1 of tRow after tOut
      set the itemDelimiter to comma
   end repeat
   put return & "-" & return & Mk.Tick(Screens.FxPart(sMenu["sparkles"], "words")) & "Sparkles on the words only" after tOut
   put return & Mk.Tick(sMenu["shots"] is "on") & "The ship shoots the words" after tOut
   put return & "-" & return & "Color of the snow..." & return & "Color of the sparkles..." & return & "-" & return & "None" after tOut
   -- s1-33: the mouse lag test
   if sLag["on"] is true then
      put return & "-" & return & "Stop the mouse lag test" after tOut
   else
      put return & "-" & return & "Mouse lag test..." after tOut
   end if
   return tOut
end Mk.EffectsMenu

-- A few, Some or Many, empty: a number of its own (of the snow, or of the sparkles when only they are on)
function Mk.FxMany
   local tRow, tKind, tAt
   put "snow" into tKind
   put 2 into tAt
   if Mk.FxOn("sparkles") and not Mk.FxOn("snow") then
      put "sparkles" into tKind
      put 3 into tAt
   end if
   repeat for each item tRow in kFxHowMany
      set the itemDelimiter to "|"
      if item tAt of tRow is Screens.FxPart(sMenu[tKind], "amount") then return item 1 of tRow
      set the itemDelimiter to comma
   end repeat
   return empty
end Mk.FxMany

command Mk.EffectsPick pItem
   local tKind, tLine, tRow
   put empty into sSay
   if pItem is "Mouse lag test..." then
      Mk.LagStart
      exit Mk.EffectsPick
   end if
   if pItem is "Stop the mouse lag test" then
      Mk.LagStop
      exit Mk.EffectsPick
   end if
   switch pItem
      case "Snow"
      case "Sparkles"
         put toLower(pItem) into tKind
         put not Mk.FxOn(tKind) into tLine
         Mk.EffectPart tKind, "on", tLine
         if tLine and sGame is empty then put pItem && "shows best over a game: pick one in the Game tab's list" into sSay
         break
      case "Sparkles on the words only"
         Mk.EffectPart "sparkles", "words", not Screens.FxPart(sMenu["sparkles"], "words")
         if not Mk.FxOn("sparkles") then Mk.EffectPart "sparkles", "on", true
         break
      case "The ship shoots the words"
         if sMenu["shots"] is "on" then
            put "off" into sMenu["shots"]
         else
            put "on" into sMenu["shots"]
            put Mk.ShotsWhy() into sSay
         end if
         break
      case "Color of the snow..."
      case "Color of the sparkles..."
         put char 1 to -4 of word -1 of pItem into tKind
         answer color with Screens.FxPart(sMenu[tKind], "color")
         if it is empty then exit Mk.EffectsPick
         Mk.EffectPart tKind, "color", Screens.RGB(it)
         break
      case "None"
         Mk.EffectPart "snow", "on", false
         Mk.EffectPart "sparkles", "on", false
         put "off" into sMenu["shots"]
         break
      default
         repeat for each item tRow in kFxHowMany
            set the itemDelimiter to "|"
            if item 1 of tRow is pItem then
               Mk.EffectPart "snow", "amount", item 2 of tRow
               Mk.EffectPart "sparkles", "amount", item 3 of tRow
            end if
            set the itemDelimiter to comma
         end repeat
   end switch
   Mk.Show
end Mk.EffectsPick

-- one part (color, amount, size, words, on) of the menu's snow or sparkles line; the caller draws (Mk.Show)
command Mk.EffectPart pKind, pPart, pValue
   local tA, tPart, tLine
   repeat for each item tPart in "color,amount,size,words,on"
      put Screens.FxPart(sMenu[pKind], tPart) into tA[tPart]
   end repeat
   put pValue into tA[pPart]
   put tA["color"] && "amount" && tA["amount"] && "size" && tA["size"] into tLine
   if tA["words"] then put " on words" after tLine
   if not tA["on"] then put " off" after tLine
   put Screens.FxText(pKind, tLine) into tLine
   if tLine is not empty then put tLine into sMenu[pKind]
end Mk.EffectPart

function Mk.EffectsLabel
   local tOut
   if Mk.FxOn("snow") then put ", snow" after tOut
   if Mk.FxOn("sparkles") then put ", sparkles" after tOut
   if sMenu["shots"] is "on" then put ", shots" after tOut
   if tOut is empty then return "None  v"
   delete char 1 to 2 of tOut
   return toUpper(char 1 of tOut) & char 2 to -1 of tOut & "  v"
end Mk.EffectsLabel

command Mk.Use pMenu, pFile
   -- a box still being typed in would put its value into the new one
   if there is a card "Maker" of me and the short name of this card of me is "Maker" then focus on nothing
   put pMenu into sMenu
   put pFile into sFile
   put Mk.SavedText() into sSaved
   put empty into sBefore
   put empty into sStart
   put 1 into sLine
   Screens.ClearMenu sC       -- the new one starts with its first item lit
   Mk.FillList
   Mk.ScriptFill
   Mk.Show
   Mk.ScriptSays
end Mk.Use

command Mk.New
   put empty into sSay
   Mk.Use Screens.NewMenu(), empty
end Mk.New

function Mk.Changed
   return Mk.SavedText() is not sSaved
end Mk.Changed

-- what Save keeps: the menu's text and its script (s1-14)
function Mk.SavedText
   return Screens.MenuText(sMenu) & return & "-- script --" & return & sMenu["script"]
end Mk.SavedText

-- empty, or why not
function Mk.LoadFile pFile
   local tMenu
   put Screens.LoadMenu(pFile) into tMenu
   if tMenu["error"] is not empty then return tMenu["error"]
   put empty into sSay
   if tMenu["notes"] is not empty then put line 1 of tMenu["notes"] into sSay
   delete variable tMenu["notes"]
   Mk.Use tMenu, pFile
   return empty
end Mk.LoadFile

function Mk.SaveFile pFile
   local tWhy
   -- from now on every item keeps the name it is saved under
   put Screens.MenuIds(sMenu) into sMenu
   Screens.SaveMenu pFile, sMenu
   put the result into tWhy
   if tWhy is not empty then return tWhy
   put pFile into sFile
   put Mk.SavedText() into sSaved
   put "Saved" into sSay
   if sMenu["script"] is not empty then
      put "Saved, with its script beside it:" && Mk.FileName(Screens.ScriptFile(pFile)) into sSay
      if Mk.ScriptWhy() is not empty then put " (it has a mistake on line" && item 1 of Mk.ScriptWhy() & ": a game won't use it until it is right)" after sSay
   end if
   Mk.Show
   return empty
end Mk.SaveFile

-------------------------------------------------------------------- the list

command Mk.ListTyped pText
   put Screens.SetMenuList(sMenu, pText) into sMenu
   put empty into sSay
   Mk.Show
end Mk.ListTyped

function Mk.Count
   return the number of elements of sMenu["items"]
end Mk.Count

-- the last line that goes with line pLine: itself, or the last of the indented ones under it
function Mk.BlockEnd pLine
   local tEnd
   put pLine into tEnd
   repeat while tEnd < Mk.Count() and sMenu["items"][tEnd + 1]["level"] > sMenu["items"][pLine]["level"]
      add 1 to tEnd
   end repeat
   return tEnd
end Mk.BlockEnd

-- the items in another order (a comma list of line numbers)
command Mk.Order pOrder
   local tItems, tNew, tNum, i
   put sMenu["items"] into tItems
   repeat for each item tNum in pOrder
      add 1 to i
      put tItems[tNum] into tNew[i]
   end repeat
   put tNew into sMenu["items"]
   put Screens.MenuLevels(sMenu) into sMenu
end Mk.Order

function Mk.Range pFrom, pTo
   local tOut, i
   repeat with i = pFrom to pTo
      put i & comma after tOut
   end repeat
   return tOut
end Mk.Range

command Mk.GoLine pLine
   put max(1, min(pLine, Mk.Count())) into sLine
end Mk.GoLine

-- -1: above the line before it, 1: below the one after it, taking its own indented lines along; stays on its page
command Mk.MoveLine pBy
   local tFrom, tEnd, tOther, tOtherEnd, tLevel
   if Mk.Count() is 0 then exit Mk.MoveLine
   put empty into sSay
   put sLine into tFrom
   put Mk.BlockEnd(tFrom) into tEnd
   put sMenu["items"][tFrom]["level"] into tLevel
   if pBy < 0 then
      put tFrom - 1 into tOther
      repeat while tOther >= 1 and sMenu["items"][tOther]["level"] > tLevel
         subtract 1 from tOther
      end repeat
      if tOther < 1 or sMenu["items"][tOther]["level"] < tLevel then exit Mk.MoveLine
      Mk.Order Mk.Range(1, tOther - 1) & Mk.Range(tFrom, tEnd) & Mk.Range(tOther, tFrom - 1) & Mk.Range(tEnd + 1, Mk.Count())
      put tOther into sLine
   else
      put tEnd + 1 into tOther
      if tOther > Mk.Count() then exit Mk.MoveLine
      if sMenu["items"][tOther]["level"] < tLevel then exit Mk.MoveLine
      put Mk.BlockEnd(tOther) into tOtherEnd
      Mk.Order Mk.Range(1, tFrom - 1) & Mk.Range(tOther, tOtherEnd) & Mk.Range(tFrom, tEnd) & Mk.Range(tOtherEnd + 1, Mk.Count())
      put tFrom + tOtherEnd - tEnd into sLine
   end if
   Mk.FillList
   Mk.Show
end Mk.MoveLine

command Mk.Indent pBy
   if Mk.Count() is 0 then exit Mk.Indent
   put empty into sSay
   put max(0, sMenu["items"][sLine]["level"] + pBy) into sMenu["items"][sLine]["level"]
   put Screens.MenuLevels(sMenu) into sMenu
   Mk.FillList
   Mk.Show
end Mk.Indent

-- a whole list at once; the one before it can be put back
command Mk.WholeList pText, pFrom
   if word 1 of pText is empty then
      put pFrom && "has no text in it" into sSay
      Mk.Show
      exit Mk.WholeList
   end if
   put sMenu["items"] into sBefore
   -- empty lines at the end are not gaps
   repeat while pText is not empty and word 1 of the last line of pText is empty
      delete the last line of pText
   end repeat
   put Screens.SetMenuList(sMenu, pText) into sMenu
   Mk.KeepByWords
   put 1 into sLine
   put "The list is from" && pFrom && "(File > List > Put back brings the old one)" into sSay
   Mk.FillList
   Mk.Show
end Mk.WholeList

-- a whole new list: an item keeps its name, what it does and what it needs only where the same words were in the old list (while
-- typing, a changed line keeps them: that is a rename). sBefore is the old list
command Mk.KeepByWords
   local tOld, tUsed, tItem, i
   repeat with i = 1 to Mk.Count()
      put sMenu["items"][i] into tItem
      delete variable tItem["id"]
      delete variable tItem["rest"]
      repeat with tOld = 1 to the number of elements of sBefore
         if tUsed[tOld] is true or tItem["label"] is empty or ("x" & sBefore[tOld]["label"]) is not ("x" & tItem["label"]) then next repeat
         put true into tUsed[tOld]
         put sBefore[tOld]["id"] into tItem["id"]
         put sBefore[tOld]["rest"] into tItem["rest"]
         exit repeat
      end repeat
      put tItem into sMenu["items"][i]
   end repeat
end Mk.KeepByWords

command Mk.PutBack
   local tNow
   if sBefore is empty then exit Mk.PutBack
   put sMenu["items"] into tNow
   put sBefore into sMenu["items"]
   put tNow into sBefore
   put 1 into sLine
   put "The list from before is back" into sSay
   Mk.FillList
   Mk.Show
end Mk.PutBack

-- the list's text, only when something else than typing changed it
command Mk.FillList
   lock screen
   lock messages
   set the text of field "List" of sC to Screens.MenuList(sMenu)
   if sListTyping is not true and Mk.Count() > 0 then set the hilitedLine of field "List" of sC to sLine
   unlock messages
   unlock screen
end Mk.FillList

-- the cursor back in the line a button worked on
command Mk.SelectLine
   if Mk.Count() is 0 then exit Mk.SelectLine
   if sListTyping is true then
      select after line sLine of field "List" of sC
   else
      set the hilitedLine of field "List" of sC to sLine
   end if
end Mk.SelectLine

-- the list: picked from (a click lights a line, nothing is typed by mistake) or typed in. A right click on it changes that
-- (the owner, 23 Dec 2026)
command Mk.ListMode pTyping
   if sC is empty or there is not a field "List" of sC then exit Mk.ListMode
   put pTyping is true into sListTyping
   lock messages
   if the focusedObject is the long id of field "List" of sC then focus on nothing
   set the listBehavior of field "List" of sC to not sListTyping
   set the lockText of field "List" of sC to not sListTyping
   set the traversalOn of field "List" of sC to true
   if sListTyping then
      set the toolTip of field "List" of sC to "Type here: a line is an item, an empty line a gap. Right click: pick lines again"
   else
      set the toolTip of field "List" of sC to "Click a line to work on it. Right click: type in the list"
   end if
   unlock messages
   if sMenu is an array then Mk.SelectLine
end Mk.ListMode

-------------------------------------------------------------------- showing it all

command Mk.Show
   local tItem
   lock screen
   Screens.MenuHost the long id of me, "Mk.PicturePicked", "Mk.Has", "Mk.ListOf"
   Screens.MenuPictures Mk.PictureFolder()
   put Mk.MenuName() into sMenu["name"]
   Screens.BuildMenu sMenu, sC, the rect of graphic "Picture" of sC, Mk.Back()
   Mk.ScriptOnTop
   Mk.ScriptList
   Mk.ShowLetters
   Mk.PutField "Font", sMenu["font"]
   Mk.PutField "Size", sMenu["size"]
   if there is a button "Frame" of sC then set the label of button "Frame" of sC to Mk.FrameLabel()
   if there is a button "Effects" of sC then set the label of button "Effects" of sC to Mk.EffectsLabel()
   Mk.PutField "Height", Screens.MenuPitch(sMenu)
   Mk.Light "HeightFixed", sMenu["height"] is not "auto"
   if sMenu["height"] is "auto" then
      set the textColor of field "Height" of sC to kDim
   else
      set the textColor of field "Height" of sC to kText
   end if
   repeat for each item tItem in "bold,italic,underline,3d"
      Mk.Light "Style_" & tItem, tItem is among the items of sMenu["style"]
   end repeat
   repeat for each item tItem in "left,center,right"
      Mk.Light "Align_" & tItem, tItem is sMenu["align"]
   end repeat
   set the label of button "Anchor" of sC to sMenu["anchor"] && "  v"
   Mk.PutField "Lines", Mk.BoxValue("Lines")
   Mk.Light "LinesFixed", sMenu["lines"] is an integer
   Mk.Light "ScrollBarOn", sMenu["scrollbar"] is not "off"
   if there is a button "Pictures" of sC then set the label of button "Pictures" of sC to "Pictures  " & Mk.PictureSide() & "  v"
   if there is a field "Lines" of sC then
      if sMenu["lines"] is an integer then
         set the textColor of field "Lines" of sC to kText
      else
         set the textColor of field "Lines" of sC to kDim
      end if
   end if
   Mk.ShowLook
   Mk.ShowFade
   Mk.ShowLine
   Mk.ShowStatus
   Mk.OverlayLayer
   Mk.ConsoleOnTop
   unlock screen
end Mk.Show

-- Color, Shadow and Glow of the look that is chosen
command Mk.ShowLook
   local tKind
   Mk.Light "Look_normal", sLook is empty
   Mk.Light "Look_lit", sLook is not empty
   Mk.Swatch "Color_color", sMenu[sLook & "color"]
   repeat for each item tKind in "Shadow,Glow"
      Mk.Light "On_" & tKind, Screens.MenuPart(sMenu[sLook & tKind], "on")
      Mk.Swatch "Color_" & tKind, Screens.MenuPart(sMenu[sLook & tKind], "color")
      Mk.PutField "Size_" & tKind, Screens.MenuPart(sMenu[sLook & tKind], "size")
   end repeat
end Mk.ShowLook

command Mk.Swatch pButton, pColor
   if there is a button pButton of sC then set the backgroundColor of button pButton of sC to pColor
end Mk.Swatch

command Mk.Look pLook
   -- a size still being typed belongs to the look it was typed for
   focus on nothing
   put empty into sLook
   if pLook is "lit" then put "lit " into sLook
   Mk.ShowLook
end Mk.Look

-- one part of the shadow or glow of the look that is chosen. A new colour or size also turns it on
command Mk.SetEffect pKind, pPart, pValue
   local tColor, tSize, tOn, tNow
   put sMenu[sLook & pKind] into tNow
   put Screens.MenuPart(tNow, "color") into tColor
   put Screens.MenuPart(tNow, "size") into tSize
   put "on" into tOn
   switch pPart
      case "color"
         put pValue into tColor
         break
      case "size"
         put pValue into tSize
         break
      case "on"
         if pValue is not true then put "off" into tOn
         break
   end switch
   Mk.Set sLook & pKind, tColor && "size" && tSize && tOn
end Mk.SetEffect

-- the colour a swatch holds: pWhat is color, Shadow or Glow
function Mk.ColorOf pWhat
   if pWhat is "color" then return sMenu[sLook & "color"]
   return Screens.MenuPart(sMenu[sLook & pWhat], "color")
end Mk.ColorOf

command Mk.SetColor pWhat, pColor
   if pWhat is "color" then
      Mk.Set sLook & "color", pColor
   else
      Mk.SetEffect pWhat, "color", pColor
   end if
end Mk.SetColor

command Mk.ChooseColor pWhat
   answer color with Mk.ColorOf(pWhat)
   if it is empty then exit Mk.ChooseColor
   Mk.SetColor pWhat, it
end Mk.ChooseColor

-- the library tells us what was picked in the picture: the item's line in the list, and the name of a line of a list.
-- Nothing happens here but saying so
command Mk.PicturePicked pLine, pId, pDo, pName
   if Mk.PartOf(pLine, "ask") is "name" then
      put "Picked:" && sMenu["items"][pLine]["label"] && "with the name" && quote & pName & quote & " (nothing is saved here)." && Mk.DoesText(pLine) into sSay
   else if pName is empty then
      put "Picked:" && sMenu["items"][pLine]["label"] & "." && Mk.DoesText(pLine) into sSay
   else
      put "Picked:" && pName && "(a line for each" && Mk.PartOf(pLine, "each") & ")." && Mk.DoesText(pLine) into sSay
   end if
   Mk.ShowStatus
end Mk.PicturePicked

-- the library asks for the picture: the names of a list (s1-08). The Maker answers for the game with the made-up names of
-- menu_actions.txt; Preview Init: what a new player has (no saved games, no high scores)
function Mk.ListOf pKind
   local tChoice, tOut, tName, i
   set the itemDelimiter to tab
   put Mk.Choice("list", pKind) into tChoice
   if tChoice is empty then
      repeat with i = 1 to 8
         put pKind && i & return after tOut
      end repeat
      return char 1 to -2 of tOut
   end if
   if sThere is not true and item 5 of tChoice is "no" then return empty
   put item 6 of tChoice into tChoice
   set the itemDelimiter to comma
   repeat for each item tName in tChoice
      put word 1 to -1 of tName into tName
      -- a game's picture: its name without spaces, in our small GIFs (s1-10)
      if pKind is "game" then
         put tName & tab into tName
         put tName after tOut
         replace space with empty in tName
         replace tab with empty in tName
      end if
      put tName & return after tOut
   end repeat
   return char 1 to -2 of tOut
end Mk.ListOf

-------------------------------------------------------------------- pictures beside the lines (s1-10)

-- Off, Left, Right or Above
function Mk.PictureSide
   local tSide
   put word 1 of sMenu["picture"] into tSide
   if tSide is not among the items of "left,right,above" then return "Off"
   return toUpper(char 1 of tSide) & char 2 to -1 of tSide
end Mk.PictureSide

function Mk.PictureMenu
   local tOut, tSide
   repeat for each item tSide in "Off,Left,Right,Above"
      put Mk.Tick(Mk.PictureSide() is tSide) & tSide & return after tOut
   end repeat
   put "-" & return & Mk.Tick(sMenu["picture"] ends with "by name") & "Find by name" & return after tOut
   put Mk.Tick(sMenu["picture mouseover"] is "on") & "Mouse over pictures" & return after tOut
   put "-" & return & "This line's picture..." & return & "No picture for this line" after tOut
   return tOut
end Mk.PictureMenu

command Mk.PicturePick pItem
   local tFile
   switch pItem
      case "This line's picture..."
         if not Mk.IsItem(sLine) then
            put "Put the cursor in an item's line first" into sSay
            Mk.ShowStatus
            exit Mk.PicturePick
         end if
         answer file "A picture for" && sMenu["items"][sLine]["label"] & ": a GIF or a PNG" with type "Pictures|gif,png,jpg|"
         if it is empty then exit Mk.PicturePick
         Mk.SetLinePicture it
         break
      case "No picture for this line"
         Mk.SetLinePicture empty
         break
      case "Find by name"
         Mk.SetByName not (sMenu["picture"] ends with "by name")
         break
      case "Mouse over pictures"
         if sMenu["picture mouseover"] is "on" then
            Mk.Set "picture mouseover", "off"
            put "Mouse over pictures: off (only the words take the mouse)" into sSay
         else
            Mk.Set "picture mouseover", "on"
            put "Mouse over pictures: on (a picture lights its line and wears the lit look)" into sSay
         end if
         Mk.ShowStatus
         break
      default
         Mk.SetPictureSide pItem
   end switch
end Mk.PicturePick

-- the menu's picture side; a size written by hand and "by name" stay
command Mk.SetPictureSide pSide
   local tSize
   put toLower(pSide) into pSide
   if pSide is not among the items of "off,left,right,above" then exit Mk.SetPictureSide
   put word 2 of sMenu["picture"] into tSize
   if the number of items of tSize is not 2 then put empty into tSize
   if pSide is not "off" and tSize is not empty then put "  " & tSize after pSide
   if pSide is not "off" and sMenu["picture"] ends with "by name" then put "  by name" after pSide
   Mk.Set "picture", pSide
end Mk.SetPictureSide

-- pictures named after the lines (the owner, 14 Dec): on also turns the pictures on (left) when they were off
command Mk.SetByName pOn
   local tValue
   put sMenu["picture"] into tValue
   if word -2 to -1 of tValue is "by name" then delete word -2 to -1 of tValue
   put word 1 to -1 of tValue into tValue
   if tValue is empty or tValue is "off" then
      if not pOn then exit Mk.SetByName
      put "left" into tValue
   end if
   if pOn then put "  by name" after tValue
   Mk.Set "picture", tValue
   if pOn then
      if Mk.MenuName() is empty then
         put "Pictures by name: save the menu first, its file name is the folder" into sSay
      else
         put "Pictures by name, a Data folder: GUI/Menus/" & Mk.MenuName() & "/<line>.png or Images/GUI/" & Mk.MenuName() & "_<line>.png (.gif too)" into sSay
      end if
   else
      put "Pictures by name: off" into sSay
   end if
   Mk.ShowStatus
end Mk.SetByName

-- the menu's name: its file's, without .txt; empty: not saved yet
function Mk.MenuName
   local tName
   if sFile is empty then return empty
   set the itemDelimiter to "/"
   put item -1 of sFile into tName
   if tName ends with ".txt" then delete char -4 to -1 of tName
   return tName
end Mk.MenuName

-- the line the cursor is in gets its own picture (a file; one in the pictures folder is written by its name only)
command Mk.SetLinePicture pFile
   local tDir
   if not Mk.IsItem(sLine) then exit Mk.SetLinePicture
   put Mk.PictureFolder() into tDir
   if tDir is not empty and pFile begins with (tDir & "/") then put char length(tDir) + 2 to -1 of pFile into pFile
   if pFile ends with ".png" and Screens.PictureFiles(pFile) is not empty then put char 1 to -5 of pFile into pFile
   Mk.SetPart "picture", pFile
   if sMenu["picture"] is "off" or sMenu["picture"] is empty then
      Mk.SetPictureSide "left"
   else
      Mk.Show
   end if
   if pFile is empty then
      put sMenu["items"][sLine]["label"] & ": no picture of its own (found by name or a default, else none)" into sSay
   else
      put sMenu["items"][sLine]["label"] & ": picture" && pFile into sSay
   end if
   Mk.ShowStatus
end Mk.SetLinePicture

-- our small GIFs, on this PC only: the games folder of the newest LIB_GIF/GIF_LOGS/GIF_SMALL_ log; empty: none
function Mk.PictureFolder
   local tLogs, tF, tBest
   if sPicDir is not empty then
      if sPicDir is "none" then return empty
      return sPicDir
   end if
   put Mk.Folder() into tLogs
   set the itemDelimiter to "/"
   put item 1 to -3 of tLogs & "/LIB_GIF/GIF_LOGS" into tLogs
   put "none" into sPicDir
   if there is not a folder tLogs then return empty
   repeat for each line tF in folders(tLogs)
      if tF begins with "GIF_SMALL_" and there is a folder (tLogs & "/" & tF & "/games") and Mk.LogStamp(tF) > Mk.LogStamp(tBest) then put tF into tBest
   end repeat
   if tBest is empty then return empty
   put tLogs & "/" & tBest & "/games" into sPicDir
   return sPicDir
end Mk.PictureFolder

-- GIF_SMALL_12_14_2026-0001 as 202612140001, to find the newest
function Mk.LogStamp pName
   if pName is empty then return 0
   set the itemDelimiter to "_"
   put item 3 to -1 of pName into pName
   replace "-" with "_" in pName
   return item 3 of pName & item 1 of pName & item 2 of pName & item 4 of pName
end Mk.LogStamp

-------------------------------------------------------------------- what an item does and needs (s1-06)

-- the lines of menu_actions.txt of one kind ("action" / "need"), tab between the columns, the kind left out
function Mk.Choices pKind
   local tLine, tOut
   set the itemDelimiter to tab
   if sActions is empty then
      repeat for each line tLine in Mk.ReadText(Mk.Folder() & "/menu_actions.txt")
         if char 1 of tLine is "#" or word 1 of tLine is empty then next repeat
         put Screens.Columns(tLine) & return after sActions
      end repeat
   end if
   repeat for each line tLine in sActions
      if item 1 of tLine is pKind then put item 2 to -1 of tLine & return after tOut
   end repeat
   return char 1 to -2 of tOut
end Mk.Choices

-- the line of menu_actions.txt with this name, empty: not one of ours
function Mk.Choice pKind, pName
   local tLine
   set the itemDelimiter to tab
   repeat for each line tLine in Mk.Choices(pKind)
      if item 1 of tLine is pName then return tLine
   end repeat
   return empty
end Mk.Choice

-- pPart is "do" or "needs"
function Mk.PartOf pLine, pPart
   return Screens.ItemPart(sMenu["items"][pLine], pPart)
end Mk.PartOf

-- has the item a page: indented lines under it
function Mk.HasPage pLine
   return Mk.BlockEnd(pLine) > pLine
end Mk.HasPage

-- what a pick of this item would do, as a sentence
function Mk.DoesText pLine
   local tDo, tChoice, tIds
   set the itemDelimiter to tab
   put Mk.PartOf(pLine, "do") into tDo
   if Mk.PartOf(pLine, "text") is "yes" then return "Only words: shown, never lit or picked"
   if tDo is empty and Mk.HasPage(pLine) then return "It opens its page, with Back at the end (Escape goes back too)"
   if tDo is empty then
      put Screens.MenuIds(sMenu) into tIds
      return "The game is told" && quote & tIds["items"][pLine]["id"] & quote & Mk.AskNote(pLine, tDo)
   end if
   if tDo is "script" then return Mk.ScriptDoes(pLine) & Mk.AskNote(pLine, tDo)
   put Mk.Choice("action", tDo) into tChoice
   if tChoice is empty then return quote & tDo & quote && "is not an action I know: no game answers it"
   -- s1-18: a line of a list never opens the list's screen again
   if Mk.PartOf(pLine, "each") is not empty and Mk.Choice("page", tDo) is not empty then return "The game is told" && quote & tDo & quote && "and the name"
   if Mk.Choice("page", tDo) is not empty then return item 5 of tChoice & "." && Mk.PageSays(pLine)
   switch item 4 of tChoice
      case "console"
         if Mk.PartOf(pLine, "runs") is empty then return "A console line, but none is written yet: pick Does > Console line again"
         return "Runs" && quote & Mk.PartOf(pLine, "runs") & quote && "in the console (F4), in the game under it"
      case "player"
         return item 5 of tChoice & Mk.AskNote(pLine, tDo)
      case "game"
         return item 5 of tChoice & ": the game itself has to do that, and none does yet" & Mk.AskNote(pLine, tDo)
   end switch
   return item 5 of tChoice & ": comes in a later step"
end Mk.DoesText

-- s1-13: Restart, Exit, Save game over a saved game, and any item with "ask: yes" ask "Are you sure?" first
function Mk.AskNote pLine, pDo
   local tAsk
   put Mk.PartOf(pLine, "ask") into tAsk
   if tAsk is "name" then
      if sMenu["items"][pLine]["label"] contains "*" then return ". A name is typed first, where the * is (Return keeps it, Escape leaves it), and goes with it"
      return ". A name is typed first, after its words (Return keeps it, Escape leaves it), and goes with it"
   end if
   if tAsk is "no" then return empty
   if tAsk is "yes" or pDo is "restart" or pDo is "exit" then return ". It asks" && quote & "Are you sure?" & quote && "first"
   if pDo is "save game" then return ". Over a saved game it asks" && quote & "Are you sure?" & quote && "first"
   return empty
end Mk.AskNote

-- s1-15: a name is typed in the picture
on Screens.MenuNaming pKind, pWords, pName
   switch pKind
      case "start"
      case "typed"
         put pWords & ": type a name (up to 20 letters, spaces too):" && quote & pName & quote & ". Return keeps it, Escape leaves it" into sSay
         break
      case "left"
         put pWords & ": left, nothing kept" into sSay
         break
      default
         exit Screens.MenuNaming
   end switch
   Mk.ShowStatus
end Screens.MenuNaming

-- s1-13: the picture opened a page, asks "Are you sure?", or is back on its first page
on Screens.MenuPaged pKind, pWords
   switch pKind
      case "page"
         put "The page of" && pWords & ": Back or Escape goes back" into sSay
         break
      case "ask"
         put pWords & ": Are you sure? No or Escape goes back, Yes picks it" into sSay
         break
      default
         put "The first page" into sSay
   end switch
   Mk.ShowStatus
end Screens.MenuPaged

function Mk.NeedsText pLine
   local tNeed, tChoice
   set the itemDelimiter to tab
   put Mk.PartOf(pLine, "needs") into tNeed
   if tNeed is empty then return "It needs nothing: never grey"
   put Mk.Choice("need", tNeed) into tChoice
   if tChoice is empty then return quote & tNeed & quote && "is not a need I know: grey until a game says yes to it"
   if item 3 of tChoice is "player" then return item 4 of tChoice
   return item 4 of tChoice & ": the game itself has to say so, and none does yet"
end Mk.NeedsText

-- the library asks for the picture: is what an item needs there? The switch under the list answers, never the game that plays
function Mk.Has pNeed
   return sThere is true
end Mk.Has

command Mk.There pOn
   put pOn into sThere
   put empty into sSay
   -- drawn again: the lists are asked too (Init: a new player has no saved games)
   Mk.Show
   Mk.ShowDoes
end Mk.There

-- pPart "do" or "needs" of the item the cursor is in; pValue empty: none
command Mk.SetPart pPart, pValue
   if not Mk.IsItem(sLine) then exit Mk.SetPart
   put Screens.SetItemPart(sMenu["items"][sLine], pPart, pValue) into sMenu["items"][sLine]
   put sMenu["items"][sLine]["label"] & "." && Mk.DoesText(sLine) into sSay
   if pPart is "needs" then put sMenu["items"][sLine]["label"] & "." && Mk.NeedsText(sLine) into sSay
   if pPart is "each" then put sMenu["items"][sLine]["label"] & "." && Mk.EachSays(sLine) into sSay
   Mk.Show
end Mk.SetPart

function Mk.IsItem pLine
   return pLine >= 1 and pLine <= Mk.Count() and sMenu["items"][pLine]["label"] is not empty
end Mk.IsItem

command Mk.ShowDoes
   local tDoes, tNeeds, tName
   set the itemDelimiter to tab
   if there is not a button "Does" of sC then exit Mk.ShowDoes
   put "-" into tDoes
   put "-" into tNeeds
   put "A gap" into tName
   if Mk.IsItem(sLine) then
      put sMenu["items"][sLine]["label"] into tName
      if the number of chars of tName > 14 then put char 1 to 13 of tName & "..." into tName
      put Mk.PartOf(sLine, "do") into tDoes
      if Mk.Choice("action", tDoes) is not empty then put item 3 of Mk.Choice("action", tDoes) into tDoes
      if tDoes is empty and Mk.HasPage(sLine) then put "Open its page" into tDoes
      if tDoes is empty then put "Tell the game" into tDoes
      if Mk.PartOf(sLine, "text") is "yes" then put "Only words" into tDoes
      put Mk.PartOf(sLine, "needs") into tNeeds
      if Mk.Choice("need", tNeeds) is not empty then put item 2 of Mk.Choice("need", tNeeds) into tNeeds
      if tNeeds is empty then put "Nothing" into tNeeds
   end if
   Mk.PutField "L_Does", tName && "does"
   set the label of button "Does" of sC to tDoes & "  v"
   if there is a button "Needs" of sC then set the label of button "Needs" of sC to tNeeds & "  v"
   if there is a button "Each" of sC then set the label of button "Each" of sC to Mk.EachText(sLine) & "  v"
   Mk.Light "There_no", sThere is not true
   Mk.Light "There_yes", sThere is true
end Mk.ShowDoes

-- "One line" or the words of the list's kind ("Levels")
function Mk.EachText pLine
   local tEach
   set the itemDelimiter to tab
   if not Mk.IsItem(pLine) then return "-"
   put Mk.PartOf(pLine, "each") into tEach
   if tEach is empty then return "One line"
   if Mk.Choice("list", tEach) is empty then return tEach
   return item 2 of Mk.Choice("list", tEach)
end Mk.EachText

function Mk.EachMenu
   local tOut, tLine, tNow
   set the itemDelimiter to tab
   put Mk.PartOf(sLine, "each") into tNow
   put Mk.Tick(tNow is empty) & "One line" & return & "-" into tOut
   repeat for each line tLine in Mk.Choices("list")
      put return & Mk.Tick(item 1 of tLine is tNow) & item 2 of tLine after tOut
   end repeat
   return tOut
end Mk.EachMenu

-- what a line for each is, as a sentence
function Mk.EachSays pLine
   local tEach, tChoice
   set the itemDelimiter to tab
   put Mk.PartOf(pLine, "each") into tEach
   if tEach is empty then return "One line of its own"
   put Mk.Choice("list", tEach) into tChoice
   if tChoice is empty then return "A line for each" && tEach & ": no game knows that list"
   if item 3 of tChoice is "player" then return "A line for each" && tEach && "(the Game Player answers; made-up names here). None:" && quote & Mk.EmptyOf(pLine) & quote
   return "A line for each" && tEach && "(the game answers: uDead does, from its robot run; made-up names here). None:" && quote & Mk.EmptyOf(pLine) & quote
end Mk.EachSays

function Mk.EmptyOf pLine
   local tEmpty
   put Mk.PartOf(pLine, "empty") into tEmpty
   if tEmpty is empty then return "Nothing here"
   return tEmpty
end Mk.EmptyOf

function Mk.Tick pOn
   if pOn then return "!c"
   return "!n"
end Mk.Tick

-- "Tell the game" (or its page), then the actions, each menu's together
function Mk.DoesMenu
   local tOut, tLine, tNow, tGroup
   set the itemDelimiter to tab
   put Mk.PartOf(sLine, "do") into tNow
   put Mk.Tick(tNow is empty) into tOut
   if Mk.HasPage(sLine) then
      put "Open its page" after tOut
   else
      put "Tell the game" after tOut
   end if
   put return & "-" after tOut
   repeat for each line tLine in Mk.Choices("action")
      if item 2 of tLine is not tGroup then put return & item 2 of tLine after tOut
      put item 2 of tLine into tGroup
      put return & tab & Mk.Tick(item 1 of tLine is tNow) & item 3 of tLine after tOut
   end repeat
   -- s1-15: with any of them, a name typed first ("ask: name")
   put return & "-" after tOut
   -- s1-18: credits, scores: words nobody can pick ("text: yes")
   put return & Mk.Tick(Mk.PartOf(sLine, "text") is "yes") & "Only words, never lit" after tOut
   put return & Mk.Tick(Mk.PartOf(sLine, "ask") is "name") & "Asks a name first" after tOut
   return tOut
end Mk.DoesMenu

function Mk.NeedsMenu
   local tOut, tLine, tNow
   set the itemDelimiter to tab
   put Mk.PartOf(sLine, "needs") into tNow
   put Mk.Tick(tNow is empty) & "Nothing" & return & "-" into tOut
   repeat for each line tLine in Mk.Choices("need")
      put return & Mk.Tick(item 1 of tLine is tNow) & item 2 of tLine after tOut
   end repeat
   -- an item that opens a page (Screen, Sound, Controls) needs its page's file (the owner, 14 Dec: here, not under Does)
   if Mk.Choice("page", Mk.PartOf(sLine, "do")) is not empty then
      put Mk.PartOf(sLine, "opens") into tNow
      put return & "-" & return & "Its page file" & return & tab & Mk.Tick(tNow is empty) & "Found by its name" after tOut
      set the itemDelimiter to "/"
      if tNow is not empty then put return & tab & "!c" & the last item of tNow after tOut
      put return & tab & "Choose a file..." after tOut
   end if
   return tOut
end Mk.NeedsMenu

-- a line of those two menus: "The game|Exit", "A saved game"; one that isn't in the file is the first line: none
command Mk.PartPicked pPart, pItem
   local tLine, tValue
   set the itemDelimiter to tab
   if pItem begins with "Its page file|" then
      Mk.PagePicked char (the number of chars of "Its page file|" + 1) to -1 of pItem
      exit Mk.PartPicked
   end if
   if pPart is "each" then
      -- the grey line's words come with the kind; a hand-written one stays
      if not Mk.IsItem(sLine) then exit Mk.PartPicked
      repeat for each line tLine in Mk.Choices("list")
         if item 2 of tLine is pItem then put item 1 of tLine into tValue
      end repeat
      if Mk.Choice("list", Mk.PartOf(sLine, "each")) is not empty and Mk.PartOf(sLine, "empty") is item 4 of Mk.Choice("list", Mk.PartOf(sLine, "each")) then
         put Screens.SetItemPart(sMenu["items"][sLine], "empty", empty) into sMenu["items"][sLine]
      end if
      if tValue is not empty and Mk.PartOf(sLine, "empty") is empty then
         put Screens.SetItemPart(sMenu["items"][sLine], "empty", item 4 of Mk.Choice("list", tValue)) into sMenu["items"][sLine]
      end if
      if tValue is empty then put Screens.SetItemPart(sMenu["items"][sLine], "empty", empty) into sMenu["items"][sLine]
      -- the game's keys show what they are set to (s1-18)
      if tValue is "control" then
         put Screens.SetItemPart(sMenu["items"][sLine], "bind", "controls") into sMenu["items"][sLine]
      else
         put Screens.SetItemPart(sMenu["items"][sLine], "bind", empty) into sMenu["items"][sLine]
      end if
      Mk.SetPart "each", tValue
      exit Mk.PartPicked
   end if
   if pPart is "do" and pItem is "Asks a name first" then
      if Mk.PartOf(sLine, "ask") is "name" then
         Mk.SetPart "ask", empty
      else
         Mk.SetPart "ask", "name"
      end if
      exit Mk.PartPicked
   end if
   if pPart is "do" and pItem is "Only words, never lit" then
      if Mk.PartOf(sLine, "text") is "yes" then
         Mk.SetPart "text", empty
      else
         Mk.SetPart "text", "yes"
      end if
      exit Mk.PartPicked
   end if
   if pPart is "do" and pItem ends with "|My script" then
      Mk.SetPart "do", "script"
      Mk.ScriptGo sLine
      exit Mk.PartPicked
   end if
   if pPart is "do" then
      if Mk.IsItem(sLine) then put Screens.SetItemPart(sMenu["items"][sLine], "opens", empty) into sMenu["items"][sLine]
      repeat for each line tLine in Mk.Choices("action")
         if item 2 of tLine & "|" & item 3 of tLine is pItem then put item 1 of tLine into tValue
      end repeat
   else
      repeat for each line tLine in Mk.Choices("need")
         if item 2 of tLine is pItem then put item 1 of tLine into tValue
      end repeat
   end if
   Mk.SetPart pPart, tValue
   -- s1-21: a console line is written at once (a dialog: Mk.AskRuns)
   if pPart is "do" and tValue is "console line" then send "Mk.AskRuns" to me in 0 milliseconds
end Mk.PartPicked

-- the one dialog of a console line: what it runs
command Mk.AskRuns
   if not Mk.IsItem(sLine) then exit Mk.AskRuns
   ask "The console line this item runs (as typed after F4):" with Mk.PartOf(sLine, "runs")
   if the result is "Cancel" then exit Mk.AskRuns
   Mk.SetPart "runs", it
end Mk.AskRuns

-------------------------------------------------------------------- the page of Screen, Sound, Controls (the owner, 14 Dec)

-- the game the page is looked for: the one under the menu, else none (the default page)
function Mk.PageGame
   return sGame
end Mk.PageGame

-- where the page of the item's action is, as a sentence
function Mk.PageSays pLine
   local tPage, tOpens, tFile, tRel
   set the itemDelimiter to tab
   put Mk.Choice("page", Mk.PartOf(pLine, "do")) into tPage
   if tPage is empty then return empty
   put Mk.PartOf(pLine, "opens") into tOpens
   put Screens.PageFile(tOpens, item 2 of tPage, item 3 of tPage, Mk.PageGame()) into tFile
   if tFile is not empty then
      put Screens.DataRelative(tFile) into tRel
      if tRel is empty then put tFile into tRel
      return "Its page:" && tRel
   end if
   if tOpens is not empty then return "Its page" && tOpens && "is not there"
   if item 2 of tPage is "GUI/Menus" then return "No page file yet; it would be" && line -1 of Screens.PageNames(item 2 of tPage, item 3 of tPage, Mk.PageGame())
   return "No page file yet; it would be" && line -3 of Screens.PageNames(item 2 of tPage, item 3 of tPage, Mk.PageGame())
end Mk.PageSays

-- "Found by its name", a file chosen before, or "Choose a file..."
command Mk.PagePicked pWhat
   local tPage, tStart, tRoot
   replace "!c" with empty in pWhat
   replace "!n" with empty in pWhat
   if not Mk.IsItem(sLine) then exit Mk.PagePicked
   set the itemDelimiter to tab
   put Mk.Choice("page", Mk.PartOf(sLine, "do")) into tPage
   if tPage is empty then exit Mk.PagePicked
   if pWhat is "Found by its name" then
      Mk.SetPart "opens", empty
      exit Mk.PagePicked
   end if
   if pWhat is not "Choose a file..." then exit Mk.PagePicked     -- the one chosen before: it stays
   -- the dialog starts in the page's folder: the player's own Data folder when it has one, else ours
   repeat for each line tRoot in Screens.DataRoots()
      if tStart is empty and there is a folder (tRoot & "/" & item 2 of tPage) then put tRoot & "/" & item 2 of tPage into tStart
   end repeat
   if tStart is empty then put line -1 of Screens.DataRoots() into tStart
   answer file ("The page for" && sMenu["items"][sLine]["label"] & ": a menu file, a card stack or a group script") with tStart
   if it is not empty then Mk.PageChosen it
end Mk.PagePicked

-- a file chosen for the page: kept relative to its Data folder, so the menu works on any PC; a file outside one is not kept
command Mk.PageChosen pFile
   local tRel, tEnd, tMenu
   set the itemDelimiter to "."
   put the last item of pFile into tEnd
   if pFile is empty or tEnd is not among the words of "txt livecode livecodescript oxtstack" then
      put "A page is a menu file (.txt), a stack (.livecode) or a script (.livecodescript): nothing chosen" into sSay
      Mk.ShowStatus
      exit Mk.PageChosen
   end if
   if tEnd is "txt" then
      put Screens.LoadMenu(pFile) into tMenu
      if tMenu["error"] is not empty then
         put "That text file is" && tMenu["error"] & ": nothing chosen" into sSay
         Mk.ShowStatus
         exit Mk.PageChosen
      end if
   end if
   put Screens.DataRelative(pFile) into tRel
   if tRel is empty then
      put "That file is not in a Data folder (Documents/Data or LIB_SCREENS/Data): nothing chosen" into sSay
      Mk.ShowStatus
      exit Mk.PageChosen
   end if
   Mk.SetPart "opens", tRel
end Mk.PageChosen

command Mk.PartMenu pButton
   if not Mk.IsItem(sLine) then
      put "A gap does nothing: put the cursor in an item's line" into sSay
      Mk.ShowStatus
      exit Mk.PartMenu
   end if
   put empty into sActions       -- the file again: a line may have been added
   if Mk.Choices("action") is empty then
      put "menu_actions.txt is not beside this window" into sSay
      Mk.ShowStatus
      exit Mk.PartMenu
   end if
   if pButton is "Each" then
      Mk.Popup "each", Mk.EachMenu(), "Each"
   else if pButton is "Does" then
      Mk.Popup "do", Mk.DoesMenu(), "Does"
   else
      Mk.Popup "needs", Mk.NeedsMenu(), "Needs"
   end if
end Mk.PartMenu

-- never into the box being typed in
command Mk.PutField pName, pText
   if Mk.Focus() is pName or there is not a field pName of sC then exit Mk.PutField
   if the text of field pName of sC is not pText then set the text of field pName of sC to pText
end Mk.PutField

function Mk.Focus
   local tNow
   put the focusedObject into tNow
   if tNow is empty then return empty
   return the short name of tNow
end Mk.Focus

command Mk.Light pButton, pOn
   if there is not a button pButton of sC then exit Mk.Light
   if pOn then
      set the backgroundColor of button pButton of sC to kOn
   else
      set the backgroundColor of button pButton of sC to kPanel
   end if
end Mk.Light

command Mk.ShowLine
   if Mk.Count() is 0 then
      set the text of field "LineNow" of sC to empty
   else
      set the text of field "LineNow" of sC to sLine && "of" && Mk.Count()
   end if
   Mk.ShowDoes
end Mk.ShowLine

command Mk.ShowStatus
   local tText, tNote
   set the itemDelimiter to "/"
   if sFile is empty then
      put "New menu screen" into tText
   else
      put item -1 of sFile into tText
   end if
   if Mk.Changed() then put ", not saved" after tText
   put line 1 of Screens.MenuNotes() into tNote
   if tNote is empty and sSay is empty then put Mk.PageNote() into tNote
   if sGame is not empty then put "   |   " & sGame && sGameSays after tText
   if sSay is not empty then put "   |   " & sSay after tText
   if tNote is not empty then put "   |   " & tNote after tText
   set the text of field "Status" of sC to tText
   if Screens.MenuNotes() is empty then
      set the textColor of field "Status" of sC to kDim
   else
      set the textColor of field "Status" of sC to kWarn
   end if
end Mk.ShowStatus

function Mk.PageNote
   local i
   repeat with i = 1 to Mk.Count()
      if sMenu["items"][i]["level"] > 0 then return "Indented lines are pages of their own: saved, but not in the picture yet"
   end repeat
   return empty
end Mk.PageNote

-------------------------------------------------------------------- the boxes

-- up / down: the next value (the font's box: the next font)
command Mk.Step pName, pBy
   local tFonts, tNow
   switch pName
      case "Size"
         Mk.Set "size", max(kMkSizeMin, min(kMkSizeMax, sMenu["size"] + pBy))
         break
      case "Size_Shadow"
      case "Size_Glow"
         Mk.SetEffect char 6 to -1 of pName, "size", max(1, min(kMkEffectMax, Mk.BoxValue(pName) + pBy))
         break
      case "Height"
         Mk.Set "line height", max(kMkSizeMin, min(kMkHeightMax, Screens.MenuPitch(sMenu) + pBy))
         break
      case "LineWidth"
         Mk.Set "line width", max(1, min(kMkLineMax, sMenu["line width"] + pBy))
         break
      case "Lines"
         Mk.Set "lines", max(1, min(kMkLinesMax, Mk.BoxValue("Lines") + pBy))
         break
      case "Spacing"
         Mk.Set "letter spacing", max(0, min(kMkSpaceMax, sMenu["letter spacing"] + pBy))
         break
      case "VectorFont"
         put Screens.VectorStyles() into tFonts
         Mk.Set "vector style", item max(1, min(the number of items of tFonts, itemOffset(sMenu["vector style"], tFonts) + pBy)) of tFonts
         break
      case "Font"
         put Mk.Fonts() into tFonts
         put lineOffset(return & Screens.FontFor(sMenu["font"]) & return, return & tFonts & return) into tNow
         Mk.Set "font", line max(1, min(the number of lines of tFonts, tNow + pBy)) of tFonts
         break
   end switch
   set the text of field pName of sC to Mk.BoxValue(pName)
end Mk.Step

function Mk.BoxValue pName
   switch pName
      case "Size"
         return sMenu["size"]
      case "Height"
         return Screens.MenuPitch(sMenu)
      case "Font"
         return sMenu["font"]
      case "VectorFont"
         return sMenu["vector style"]
      case "LineWidth"
         return sMenu["line width"]
      case "Spacing"
         return sMenu["letter spacing"]
      case "Lines"
         -- fixed: the number asked for; else how many show now
         if sMenu["lines"] is an integer then return sMenu["lines"]
         return max(1, Screens.MenuRows())
      case "Size_Shadow"
      case "Size_Glow"
         return Screens.MenuPart(sMenu[sLook & char 6 to -1 of pName], "size")
   end switch
end Mk.BoxValue

-- pDone false: while typing, only what already makes sense; true: Return or leaving the box
command Mk.BoxTyped pName, pText, pDone
   switch pName
      case "Size"
         Mk.Set "size", pText
         break
      case "VectorFont"
         Mk.Set "vector style", pText
         break
      case "LineWidth"
         Mk.Set "line width", pText
         break
      case "Spacing"
         Mk.Set "letter spacing", pText
         break
      case "Lines"
         -- leaving the box untouched does not fix it
         if pDone is true and pText is Mk.BoxValue("Lines") and sMenu["lines"] is not an integer then break
         if pText is empty then put "auto" into pText
         if pDone is not true and pText is "auto" then break
         Mk.Set "lines", pText
         break
      case "Height"
         -- leaving the box untouched does not fix the height
         if pDone is true and pText is Screens.MenuPitch(sMenu) then break
         if pText is empty then put "auto" into pText
         if pDone is not true and pText is "auto" then break
         Mk.Set "line height", pText
         break
      case "Size_Shadow"
      case "Size_Glow"
         -- leaving the box untouched does not turn it on
         if pText is not Mk.BoxValue(pName) then Mk.SetEffect char 6 to -1 of pName, "size", pText
         break
      case "Font"
         if pDone is true or Screens.FontFor(pText) is not empty then Mk.Set "font", pText
         break
   end switch
   if pDone is true then set the text of field pName of sC to Mk.BoxValue(pName)
end Mk.BoxTyped

-- the real fonts, sorted (the names in brackets are the system's own, and @ ones are for writing downwards)
function Mk.Fonts
   local tFonts
   put the fontNames into tFonts
   filter tFonts without "(*"
   filter tFonts without "@*"
   filter tFonts without empty
   sort lines of tFonts
   return tFonts
end Mk.Fonts

command Mk.ShowFonts pOn
   local tFonts, tNow
   if pOn then
      put Mk.Fonts() into tFonts
      lock messages
      set the text of field "FontList" of sC to tFonts
      put lineOffset(return & Screens.FontFor(sMenu["font"]) & return, return & tFonts & return) into tNow
      set the visible of field "FontList" of sC to true
      if tNow > 0 then
         set the hilitedLine of field "FontList" of sC to tNow
         set the vScroll of field "FontList" of sC to max(0, (tNow - 6) * the effective textHeight of field "FontList" of sC)
      end if
      unlock messages
      focus on field "FontList" of sC
   else if the visible of field "FontList" of sC then
      set the visible of field "FontList" of sC to false
      focus on nothing
   end if
end Mk.ShowFonts

command Mk.ToggleStyle pStyle
   local tStyle
   put sMenu["style"] into tStyle
   if pStyle is among the items of tStyle then
      delete item itemOffset(pStyle, tStyle) of tStyle
   else
      if tStyle is not empty then put comma after tStyle
      put pStyle after tStyle
   end if
   if tStyle is empty then put "plain" into tStyle
   Mk.Set "style", tStyle
end Mk.ToggleStyle

-------------------------------------------------------------------- mouse and keys

on mouseUp pButton
   local tName, tBy, tGoes
   if pButton is 3 and sC is not empty and the short name of the target is "List" then
      Mk.ListMode not (sListTyping is true)
      if sListTyping then
         put "The list is a field now: type. Right click on it: a list to pick from" into sSay
      else
         put "A click on the list picks a line. Right click on it: type" into sSay
      end if
      Mk.ShowStatus
      exit mouseUp
   end if
   if pButton is not 1 then pass mouseUp
   -- s1-33: while the mouse lag test runs a click on the picture is a mark (first lag, then too awful), nothing else
   if sLag["on"] is true and sC is not empty and the mouseLoc is within the rect of graphic "Picture" of sC then
      Mk.LagClick
      exit mouseUp
   end if
   put the short name of the target into tName
   put 1 into tBy
   if the shiftKey is down then put 10 into tBy
   if sC is empty then pass mouseUp
   -- s1-27, the owner: what is under the mouse gets the click, once: the menu, else the overlay, else the game
   if the short name of this card of me is "Maker" then put Mk.MouseGoesTo(the long id of the target, the mouseH, the mouseV) into tGoes
   if tGoes is "game" then Mk.GameClick the mouseH, the mouseV, pButton
   if the visible of field "FontList" of sC and tName is not "FontList" then
      Mk.ShowFonts false
      if tName is "FontMore" then exit mouseUp
   end if
   switch tName
      case "FileMenu"
         Mk.Popup "file", Mk.FileMenu(), "FileMenu"
         break
      case "Anchor"
         Mk.Popup "anchor", Mk.AnchorMenu(), "Anchor"
         break
      case "FontMore"
         Mk.ShowFonts true
         break
      case "VectorFontMore"
         Mk.Popup "vector", Mk.VectorMenu(), "VectorFont"
         break
      case "Does"
      case "Needs"
      case "Each"
         Mk.PartMenu tName
         break
      case "ScriptItems"
         if the hilitedLine of field "ScriptItems" of sC is an integer then Mk.ScriptGo the hilitedLine of field "ScriptItems" of sC
         break
      case "ScriptCheck"
         get Mk.ScriptCheck()
         break
      case "ScriptAdd"
         Mk.Popup "scriptadd", Mk.ScriptAddMenu(), "ScriptAdd"
         break
      case "Pictures"
         Mk.Popup "picture", Mk.PictureMenu(), "Pictures"
         break
      case "Frame"
         Mk.Popup "frame", Mk.FrameMenu(), "Frame"
         break
      case "Effects"
         Mk.Popup "effects", Mk.EffectsMenu(), "Effects"
         break
      case "There_no"
         Mk.There false
         break
      case "There_yes"
         Mk.There true
         break
      case "LineWidthLess"
         Mk.Step "LineWidth", -1
         break
      case "LineWidthMore"
         Mk.Step "LineWidth", 1
         break
      case "SpacingLess"
         Mk.Step "Spacing", - tBy
         break
      case "SpacingMore"
         Mk.Step "Spacing", tBy
         break
      case "SizeLess"
         Mk.Step "Size", - tBy
         break
      case "SizeMore"
         Mk.Step "Size", tBy
         break
      case "HeightLess"
         Mk.Step "Height", - tBy
         break
      case "HeightMore"
         Mk.Step "Height", tBy
         break
      case "HeightFixed"
         if sMenu["height"] is "auto" then
            Mk.Set "line height", Screens.MenuPitch(sMenu)
         else
            Mk.Set "line height", "auto"
         end if
         set the text of field "Height" of sC to Mk.BoxValue("Height")
         break
      case "LinesLess"
         Mk.Step "Lines", - tBy
         break
      case "LinesMore"
         Mk.Step "Lines", tBy
         break
      case "ScrollBarOn"
         if sMenu["scrollbar"] is "off" then
            Mk.Set "scrollbar", "on"
         else
            Mk.Set "scrollbar", "off"
         end if
         break
      case "LinesFixed"
         if sMenu["lines"] is an integer then
            Mk.Set "lines", "auto"
         else
            Mk.Set "lines", Mk.BoxValue("Lines")
         end if
         set the text of field "Lines" of sC to Mk.BoxValue("Lines")
         break
      case "LineUp"
         Mk.MoveLine -1
         Mk.SelectLine
         break
      case "LineDown"
         Mk.MoveLine 1
         Mk.SelectLine
         break
      case "AboutBack"
         go card "Maker"
         break
      case "OverlayLoad"
         Mk.FilePick "Load...|Overlay"
         break
      case "OverlayNone"
         Mk.DropOverlay
         break
      case "OverlayConsole"
      case "MkConClose"
         Mk.Console
         break
      default
         if tGoes is among the items of "game,console" or (tGoes is "menu" and not Mk.InMenu(the long id of the target)) then
            focus on nothing
         else if Mk.OverlayLine(Mk.OverlayTarget(the long id of the target)) > 0 then
            send "Mk.OverlayClick" && Mk.OverlayLine(Mk.OverlayTarget(the long id of the target)) to me in 0 milliseconds
         else if Mk.InOverlay(the long id of the target) then
            focus on nothing
         else if Screens.MenuMouseLine(the long id of the target) > 0 then
            -- the arrow keys go to the picture from here on. A moment later: leaving a box can make the picture anew, and
            -- this click's own button with it (a picture counts with "picture mouseover on")
            send "Mk.PictureClick" && Screens.MenuMouseLine(the long id of the target) to me in 0 milliseconds
         else if tName is among the items of "Picture,ScreensBar,ScreensBarThumb" or Mk.SeeThrough(tName) or tName begins with "UG_" then
            focus on nothing
         else if tName begins with "Look_" then
            Mk.Look char 6 to -1 of tName
         else if tName begins with "On_" then
            Mk.SetEffect char 4 to -1 of tName, "on", not Screens.MenuPart(sMenu[sLook & char 4 to -1 of tName], "on")
         else if tName begins with "Color_" then
            Mk.ChooseColor char 7 to -1 of tName
         else if tName begins with "Style_" then
            Mk.ToggleStyle char 7 to -1 of tName
         else if tName begins with "Align_" then
            Mk.Set "align", char 7 to -1 of tName
         else
            pass mouseUp
         end if
   end switch
end mouseUp

-- pLine: a row of the picture (with lists filled in, not the list's line: Screens.MenuSource says which that is)
command Mk.PictureClick pLine
   local tSrc
   focus on nothing
   put Screens.MenuSource(pLine) into tSrc
   if Screens.MenuGrey(pLine) and tSrc > 0 then
      if Screens.MenuName(pLine) is empty and Mk.PartOf(tSrc, "each") is not empty then
         put sMenu["items"][tSrc]["label"] && "is a line for each" && Mk.PartOf(tSrc, "each") & ": there are none (Preview Init), so one grey line shows" into sSay
      else
         put sMenu["items"][tSrc]["label"] && "is grey, so it can't be picked:" && Mk.NeedsText(tSrc) into sSay
      end if
      Mk.ShowStatus
   end if
   if not Mk.Shoot("menu", pLine) then Screens.PickMenu pLine
end Mk.PictureClick

-- the menu's thin bar (s1-07): click or drag, that part of the list shows
on mouseDown pButton
   if sC is empty or pButton is not 1 or the short name of the target is not among the items of "ScreensBar,ScreensBarThumb" then pass mouseDown
   focus on nothing
   Screens.MenuBarAt the mouseV
   repeat while the mouse is down
      Screens.MenuBarAt the mouseV
      wait 15 milliseconds with messages
   end repeat
end mouseDown

on mouseEnter
   if sC is not empty and Mk.InOverlay(the long id of the target) then
      dispatch "Screens.MenuHover" to stack "MkOverlay" with the long id of the target
   else if sC is not empty and the short name of the target begins with "ScreensMenu" then
      Screens.MenuHover the long id of the target
   end if
   pass mouseEnter
end mouseEnter

on selectionChanged
   local tLine
   switch the short name of the target
      case "List"
         if sListTyping is true then
            put word 2 of the selectedLine into tLine
         else
            put the hilitedLine of field "List" of sC into tLine
         end if
         if tLine is an integer then
            Mk.GoLine tLine
            Mk.ShowLine
         end if
         break
      case "GameList"
         set the itemDelimiter to tab
         if the selectedText of field "GameList" of sC is not empty then Mk.PickGame item 1 of the selectedText of field "GameList" of sC
         break
      case "FontList"
         if the selectedText of field "FontList" of sC is not empty then
            Mk.Set "font", the selectedText of field "FontList" of sC
         end if
         break
   end switch
   pass selectionChanged
end selectionChanged

on textChanged
   local tLine
   switch the short name of the target
      case "ScriptText"
         Mk.ScriptTyped the text of the target
         break
      case "List"
         put word 2 of the selectedLine into tLine
         Mk.ListTyped the text of field "List" of sC
         if tLine is an integer then
            Mk.GoLine tLine
            Mk.ShowLine
         end if
         break
      case "Size"
      case "Height"
      case "Font"
      case "Size_Shadow"
      case "Size_Glow"
      case "VectorFont"
      case "LineWidth"
      case "Spacing"
         Mk.BoxTyped the short name of the target, the text of the target, false
         break
   end switch
   pass textChanged
end textChanged

on returnInField
   if the short name of the target is among the items of kBoxes then
      Mk.BoxTyped the short name of the target, the text of the target, true
      select the text of the target
      exit returnInField
   end if
   if the short name of the target is "FontList" then
      Mk.ShowFonts false
      exit returnInField
   end if
   if the short name of the target is "GameList" then exit returnInField
   pass returnInField
end returnInField

on enterInField
   if the short name of the target is among the items of kBoxes then
      Mk.BoxTyped the short name of the target, the text of the target, true
      select the text of the target
      exit enterInField
   end if
   pass enterInField
end enterInField

on closeField
   if the short name of the target is among the items of kBoxes then Mk.BoxTyped the short name of the target, the text of the target, true
   pass closeField
end closeField

on exitField
   if the short name of the target is among the items of kBoxes then set the text of the target to Mk.BoxValue(the short name of the target)
   pass exitField
end exitField

-- an arrow key no script takes flips to the next card: here it only works in a field
on arrowKey pKey
   local tName
   put the short name of the target into tName
   if tName is among the items of kBoxes and pKey is among the items of "up,down" then
      switch
         case (tName is "Font" or tName is "VectorFont") and pKey is "up"
            Mk.Step tName, -1
            break
         case tName is "Font" or tName is "VectorFont"
            Mk.Step tName, 1
            break
         case pKey is "up"
            Mk.Step tName, 1
            break
         default
            Mk.Step tName, -1
      end switch
      exit arrowKey
   end if
   if word 1 of the target is "field" then pass arrowKey
   if Mk.KeysToPicture() then get Screens.MenuKey(pKey)
end arrowKey

-- the keys move the picture's lit item when no box has them
function Mk.KeysToPicture
   if sC is empty or the short name of this card of me is not "Maker" then return false
   if Mk.TabNow() is "Script" then return false     -- the picture is under the script (s1-14)
   return word 1 of the focusedObject is not "field"
end Mk.KeysToPicture

on returnKey
   if Mk.KeysToPicture() and Screens.MenuKey("return") then exit returnKey
   pass returnKey
end returnKey

on enterKey
   if Mk.KeysToPicture() and Screens.MenuKey("enter") then exit enterKey
   pass enterKey
end enterKey

on tabKey
   -- in the script Tab indents (three spaces, as the house writes), never leaves the box
   if the short name of the target is "ScriptText" then
      if the shiftKey is not down then
         put "   " into the selection
         Mk.ScriptTyped the text of the target
      end if
      exit tabKey
   end if
   if the short name of the target is not "List" then pass tabKey
   if the shiftKey is down then
      Mk.Indent -1
   else
      Mk.Indent 1
   end if
   Mk.SelectLine
end tabKey

on escapeKey
   if the short name of this card of me is "About" then
      go card "Maker"
   else if the visible of field "FontList" of sC then
      Mk.ShowFonts false
   else if the short name of this card of me is "Maker" and Mk.TabNow() is not "Script" and (Screens.MenuPageOf() > 0 or Screens.MenuAsking() > 0) then
      -- s1-13: the picture is on a page, or asks "Are you sure?": one step back (also while the item list has the keyboard)
      get Screens.MenuBack()
   else
      Mk.PauseGame
   end if
end escapeKey

-- with a game loaded the engine is in the message path: its Escape would end the game, its Caps Lock turn its view with the mouse
on rawKeyDown pKey
   -- s1-33: Escape ends the mouse lag test (what was measured is written, nothing marked)
   if pKey is 65307 and sLag["on"] is true then
      Mk.LagStop
      exit rawKeyDown
   end if
   -- s1-21: the console line has the keys; Escape gives them back
   if Mk.ConsoleTyping() then
      if pKey is 65307 then
         focus on nothing
         exit rawKeyDown
      end if
      pass rawKeyDown
   end if
   -- s1-15: a name is typed in the picture: every key is the name's (also while a box of the Maker has the keyboard)
   if Screens.MenuTyping() > 0 and sC is not empty and the short name of this card of me is "Maker" and Mk.TabNow() is not "Script" then
      get Screens.MenuKey(pKey)
      exit rawKeyDown
   end if
   -- Home, End, Page Up / Down go to the picture as the arrows do; the wheel when the mouse is over it (s1-07)
   if pKey is among the items of "65360,65367,65365,65366" and Mk.KeysToPicture() then
      if Screens.MenuKey(pKey) then exit rawKeyDown
   end if
   if pKey is among the items of "65308,65309" and sC is not empty and the short name of this card of me is "Maker" and Mk.TabNow() is not "Script" then
      if the mouseLoc is within the rect of graphic "Picture" of sC and Screens.MenuKey(pKey) then exit rawKeyDown
   end if
   if sGame is not empty and pKey is 65509 then exit rawKeyDown
   if sGame is not empty and pKey is 65307 then
      escapeKey
      exit rawKeyDown
   end if
   pass rawKeyDown
end rawKeyDown

on commandKeyDown pKey
   -- with the edit tool the keys are the IDE's: Ctrl S there saves this window, not the menu
   if the tool is not "browse tool" then pass commandKeyDown
   switch pKey
      case "s"
         Mk.FilePick "Save"
         break
      case "o"
         Mk.FilePick "Load...|Menu"
         break
      case "n"
         Mk.FilePick "New"
         break
      default
         pass commandKeyDown
   end switch
end commandKeyDown

-------------------------------------------------------------------- a game under the menu

function Mk.Projects
   local tF
   put Mk.Folder() into tF
   set the itemDelimiter to "/"
   return item 1 to -3 of tF
end Mk.Projects

function Mk.GameFile pName
   return Mk.Projects() & "/LIB_GAMES/Vibecode3D_Games/Vibecode3D_Play_" & pName & ".livecodescript"
end Mk.GameFile

-- our games, the tests left out (LIB_GIF/tags/game_styles.txt)
function Mk.Games
   local tFiles, tStyles, tOut, tName, tFile, tDir
   put Mk.Projects() & "/LIB_GAMES/Vibecode3D_Games" into tDir
   if there is not a folder tDir then return empty
   put files(tDir) into tFiles
   filter tFiles with "Vibecode3D_Play_*.livecodescript"
   put Mk.ReadText(Mk.Projects() & "/LIB_GIF/tags/game_styles.txt") into tStyles
   filter tStyles with ("*" & tab & "*tests*")
   repeat for each line tFile in tFiles
      put char 17 to -16 of tFile into tName
      if return & tStyles contains (return & tName & tab) then next repeat
      put tName & return after tOut
   end repeat
   sort lines of tOut
   return char 1 to -2 of tOut
end Mk.Games

function Mk.ReadText pFile
   local tText
   if there is not a file pFile then return empty
   put textDecode(url ("binfile:" & pFile), "UTF-8") into tText
   replace numToChar(13) & numToChar(10) with numToChar(10) in tText
   return tText
end Mk.ReadText

-- every game's recordings (files, a line each): those of the newest Sequential Runner log that has a GIF of it.
-- tags/hand_names.txt: recordings that show another game than their name says
command Mk.FindRuns
   local tRoot, tDirs, tDir, tFiles, tFile, tName, tRight, tNew
   put empty into sRuns
   put Mk.Projects() & "/LIB_GIF/RUNNER_LOGS" into tRoot
   if there is not a folder tRoot then exit Mk.FindRuns
   put Mk.ReadText(Mk.Projects() & "/LIB_GIF/tags/hand_names.txt") into tRight
   put folders(tRoot) into tDirs
   filter tDirs with "20*"
   sort lines of tDirs descending
   repeat for each line tDir in tDirs
      put files(tRoot & "/" & tDir) into tFiles
      put empty into tNew
      repeat for each line tFile in tFiles
         if not matchText(tFile, "^[0-9]+_(.+)_[0-9]+\.gif$", tName) then next repeat
         if tRight contains (tDir & "/" & tFile & tab) then next repeat
         if sRuns[tName] is not empty and tNew[tName] is empty then next repeat
         put true into tNew[tName]
         put tRoot & "/" & tDir & "/" & char 1 to -5 of tFile & ".txt" & return after sRuns[tName]
      end repeat
   end repeat
end Mk.FindRuns

-- the one of them with the most presses
function Mk.BestRun pName
   local tFile, tSize, tMost, tBest
   repeat for each line tFile in sRuns[pName]
      put the number of lines of Mk.ReadText(tFile) into tSize
      if tSize <= tMost + 0 then next repeat
      put tSize into tMost
      put tFile into tBest
   end repeat
   return tBest
end Mk.BestRun

-- the Game tab, its list fresh
command Mk.ShowGames
   local tText, tLine, tAt
   Mk.Tab "Game"
   if there is not a field "GameList" of sC then exit Mk.ShowGames
   if sRuns is empty then Mk.FindRuns
   put "(no game)" into tText
   repeat for each line tLine in Mk.Games()
      put return & tLine after tText
      if sRuns[tLine] is not empty then put tab & "your play" after tText
      if tLine is sGame then put the number of lines of tText into tAt
   end repeat
   lock messages
   set the text of field "GameList" of sC to tText
   if tAt is not empty then set the hilitedLine of field "GameList" of sC to tAt
   unlock messages
   focus on field "GameList" of sC
   if the number of lines of tText < 2 then
      put "No games found: LIB_GAMES is not beside LIB_SCREENS" into sSay
      Mk.ShowStatus
   end if
end Mk.ShowGames

command Mk.PickGame pName
   local tWhy
   if pName is "(no game)" then
      Mk.NoGame
   else if pName is not sGame then
      put Mk.LoadGame(pName) into tWhy
      put empty into sSay
      if tWhy is not empty then put pName && "does not play here:" && tWhy into sSay
   end if
   Mk.ShowStatus
end Mk.PickGame

-- the game's script as it runs under the menu: keys and mouse are asked from game_under, and it can't hold, hide or move the pointer
function Mk.GameScript pScript
   replace "the keysDown" with "Under.Keys()" in pScript
   replace "Engine.Mouse()" with "Under.Mouse()" in pScript
   replace "the mouseLoc" with "Under.MouseLoc()" in pScript
   replace "the mouseH" with "Under.MouseH()" in pScript
   replace "the mouseV" with "Under.MouseV()" in pScript
   replace "the mouse is" with "Under.Button(1) is" in pScript
   replace "mouse(1)" with "Under.Button(1)" in pScript
   replace "mouse(3)" with "Under.Button(3)" in pScript
   replace "set the lockCursor to true" with "set the lockCursor to false" in pScript
   replace "set the screenMouseLoc to" with "Under.NoPointer" in pScript
   replace "set the cursor to" with "Under.NoPointer" in pScript
   return pScript
end Mk.GameScript

-- the game in the picture, under the menu. Empty, or why not
function Mk.LoadGame pName, pKeysFile
   local tScript, tHost, tEngine, tRect, tKeys, tWhy, tErr, tWas
   Mk.DropGame
   if sRuns is empty then Mk.FindRuns
   put Mk.ReadText(Mk.GameFile(pName)) into tScript
   if tScript is empty then return "no such game"
   put Mk.ReadText(Mk.Folder() & "/game_under.livecodescript") into tHost
   if tHost is empty then return "game_under.livecodescript is not beside this window"
   put Mk.Projects() & "/xt3D_Raylib_Livecode_Bridge/testbench/vibe_engine_xt3d.livecodescript" into tEngine
   if there is not a file tEngine then return "no engine:" && tEngine
   if sLibsBefore is empty then put the stacksInUse & return & "-" into sLibsBefore
   try
      if "VibeEngineXt3d" is not among the lines of the stacksInUse then start using stack tEngine
   catch tErr
      return "the engine did not load:" && line 1 of tErr
   end try
   -- a script can't press keys: the game asks our function for them instead. The mouse too (s1-29): the Maker's, in the game's place
   put Mk.GameScript(tScript) into tScript
   put the rect of graphic "Picture" of sC into tRect
   put the lockMessages into tWas
   set the lockMessages to true
   create invisible stack "MkGame"
   set the destroyStack of stack "MkGame" to true
   set the rect of stack "MkGame" to 0, 0, item 3 of tRect - item 1 of tRect, item 4 of tRect - item 2 of tRect
   set the lockMessages to tWas
   set the defaultStack to the short name of me
   set the script of stack "MkGame" to tHost
   put the result into tWhy
   set the name of card 1 of stack "MkGame" to "Play." & pName
   set the script of card 1 of stack "MkGame" to tScript
   if tWhy is empty then put the result into tWhy
   if tWhy is empty then
      set the uGame of stack "MkGame" to pName
      -- a game that holds the pointer in the middle to look round can't have a live mouse here
      set the uGrabs of stack "MkGame" to ("Under.NoPointer globalLoc" is in tScript)
      -- s1-30: a ship that aims at the mouse and shoots the clicked words
      set the uShoots of stack "MkGame" to ("on Game.OnMenuShot" is in tScript)
      if pKeysFile is empty then put Mk.BestRun(pName) into pKeysFile
      if pKeysFile is not empty then
         dispatch function "Under.ReadKeys" to stack "MkGame" with pKeysFile
         put the result into tKeys
      end if
      put pName into sGame
      put "a usual play" into sGameFrom
      if tKeys is not empty then put "your play" into sGameFrom
      put "(" & sGameFrom & ")" into sGameSays
      dispatch "Under.Play" to stack "MkGame" with Mk.GameFile(pName), sC, tRect, tKeys, the long id of me
      put the result into tWhy
   end if
   set the defaultStack to the short name of me
   if tWhy is not empty then
      Mk.DropGame
   else
      Mk.Veil
   end if
   return tWhy
end Mk.LoadGame

command Mk.DropGame
   local tErr, tWas
   put empty into sGame
   put empty into sGameSays
   if there is not a stack "MkGame" then exit Mk.DropGame
   try
      dispatch "Under.Stop" to stack "MkGame"
   catch tErr
   end try
   put the lockMessages into tWas
   set the lockMessages to true
   delete stack "MkGame"
   set the lockMessages to tWas
   if sC is not empty and exists(sC) then Mk.Veil
end Mk.DropGame

-- no game, and what the games brought in goes too. pLeft: also the picture of one that was saved with this window
command Mk.NoGame pLeft
   local tLib, tErr
   global gNoMouse
   Mk.DropGame
   if pLeft is true and there is a card "Maker" of me then
      if there is a group "MkGame" of card "Maker" of me then delete group "MkGame" of card "Maker" of me
      -- s1-21: an overlay saved with this window goes too (its copy of the library is gone)
      if there is a group "ScreensOverlay" of card "Maker" of me then delete group "ScreensOverlay" of card "Maker" of me
   end if
   if sLibsBefore is empty then exit Mk.NoGame
   repeat for each line tLib in the stacksInUse
      if tLib is among the lines of sLibsBefore then next repeat
      -- s1-21: the console's (F4), even when started after a game
      if tLib is among the items of "LibConsole,LibSuggest" then next repeat
      try
         stop using stack tLib
      catch tErr
      end try
   end repeat
   put empty into sLibsBefore
   put empty into gNoMouse
end Mk.NoGame

command Mk.PauseGame
   local tPaused
   if sGame is empty or there is not a stack "MkGame" then exit Mk.PauseGame
   dispatch function "Under.Paused" to stack "MkGame"
   put the result into tPaused
   dispatch "Under.Pause" to stack "MkGame" with not tPaused
end Mk.PauseGame

-- once a second from the hidden stack
command Mk.GameSays pWhat, pValue, pMore
   if sGame is empty or sC is empty or not exists(sC) then exit Mk.GameSays
   switch pWhat
      case "plays"
         Mk.Veil       -- a game may change its background while it plays
         put "(" & sGameFrom & ")" && pValue && "fps," && pMore && "ms a frame" into sGameSays
         -- a few games put fields or pictures of their own on their card: those are on the hidden one
         if the number of controls of card 1 of stack "MkGame" > 0 then put ", parts of it can't show here" after sGameSays
         break
      case "still"
         put "(stands still: Escape goes on)" into sGameSays
         break
      case "over"
         put "(" & sGameFrom & ") over, starts again" into sGameSays
         break
      case "error"
         put "stopped, an error in" && pValue into sGameSays
         break
   end switch
   Mk.ShowStatus
end Mk.GameSays

-------------------------------------------------------------------- the mouse lag test (s1-33, 21 Dec 2026)
-- The owner, 21 Dec: with much snow and sparkles the menu's mouse-over was "a bit of a drag"; some people are hypersensitive to it.
-- Effects > Mouse lag test...: the menu gets busier by itself at every roll over (the mouse lights its top line, then its bottom
-- line): kLagSnow more flakes (past the usual most, 200) and kLagSparkles more sparkles a level. Click the picture once at the first lag you notice, once more
-- when it is too awful to show anyone: the second click ends it (Escape, or Effects > Stop, ends it with what there is).
-- Measured all along: how late a message is handled (a probe asked for every kLagProbeMS: a mouseMove waits as long), the game's
-- frames a second and ms a frame (none without a game), the game's points. A line a level and one at each click, in
-- Documents/My Games/Vibecode3D/LagTest/lag_<date>_<time>.txt (beside LIB_CONFIG's folder). Run it with and without a game, and
-- with the snow drawn as lines and as markers (F4: Screens.EffectDraw "lines").
constant kLagSnow = 50
constant kLagSparkles = 25
constant kLagProbeMS = 20
constant kLagMax = 40

command Mk.LagUseFolder pDir
   put pDir into sLagDir
end Mk.LagUseFolder

function Mk.LagOn
   return sLag["on"] is true
end Mk.LagOn

-- the whole state, for tests
function Mk.LagState
   return sLag["level"] & "|" & sLag["clicks"] & "|" & sLag["file"]
end Mk.LagState

command Mk.LagStart
   if sLag["on"] is true or sC is empty then exit Mk.LagStart
   if not Screens.MenuShown() then
      put "The mouse lag test needs a menu in the picture" into sSay
      Mk.ShowStatus
      exit Mk.LagStart
   end if
   put empty into sLag
   put true into sLag["on"]
   put 0 into sLag["clicks"]
   put the milliseconds into sLag["start"]
   put Mk.LagFile() into sLag["file"]
   put Screens.EffectNow("snow") into sLag["wassnow"]
   put Screens.EffectNow("sparkles") into sLag["wassparkles"]
   Screens.EffectMostSet kLagSnow * kLagMax
   put "# Mouse lag test (LIB_SCREENS s1-33), " & the long date && the long time & return & \
         "# menu: " & Mk.LagMenuName() & "   game: " & Mk.LagGame() & "   window: " & the width of me & " x " & the height of me & \
         "   picture: " & Mk.LagPictureSize() & "   engine: " & Mk.LagEngine() & return & \
         "# level, seconds, flakes, sparkles, drawn as, game points, game fps, game ms a frame, message wait ms (average), message wait ms (most), probes, mark" & return into sLag["rows"]
   Mk.LagLevel 0
   send "Mk.LagProbe" to me in kLagProbeMS milliseconds
   put the result into sLag["msg"]
end Mk.LagStart

-- the next level: more snow, more sparkles; the measures start again
command Mk.LagLevel pN
   local tErr
   put pN into sLag["level"]
   put the milliseconds into sLag["levelstart"]
   put 0 into sLag["n"]
   put 0 into sLag["sum"]
   put 0 into sLag["max"]
   put false into sLag["top"]
   put empty into sLag["probe"]
   try
      if pN < 1 then
         Screens.Effect "snow", "off"
         Screens.Effect "sparkles", "off"
      else
         Screens.Effect "snow", kLagSnow * pN
         Screens.Effect "snow", "on"
         Screens.Effect "sparkles", kLagSparkles * pN
         Screens.Effect "sparkles", "on"
      end if
   catch tErr
   end try
   put "LAG TEST level" && pN & ":" && kLagSnow * pN && "flakes," && kLagSparkles * pN && "sparkles. Roll over the menu, top to bottom, for more. Click the picture at the first lag, again when it is too awful" into sSay
   Mk.ShowStatus
end Mk.LagLevel

-- every kLagProbeMS: how late it came, and the roll over
command Mk.LagProbe
   local tLate, tLit, tLines
   put empty into sLag["msg"]
   if sLag["on"] is not true then exit Mk.LagProbe
   if sLag["probe"] is a number then
      put max(0, the milliseconds - sLag["probe"]) into tLate
      add 1 to sLag["n"]
      add tLate to sLag["sum"]
      put max(sLag["max"], tLate) into sLag["max"]
   end if
   -- a roll over: the top line lit, later the bottom one (the mouse, or the keys)
   put Screens.MenuPageLines() into tLines
   put Screens.MenuLitWords() into tLit
   if tLit is not empty and tLit is line 1 of tLines then put true into sLag["top"]
   if sLag["top"] is true and tLit is not empty and tLit is line -1 of tLines and the number of lines of tLines > 1 then
      Mk.LagRow empty
      if sLag["level"] < kLagMax then Mk.LagLevel sLag["level"] + 1
   end if
   put the milliseconds + kLagProbeMS into sLag["probe"]
   send "Mk.LagProbe" to me in kLagProbeMS milliseconds
   put the result into sLag["msg"]
end Mk.LagProbe

-- the owner's click: the first lag, then too awful (that ends it)
command Mk.LagClick
   if sLag["on"] is not true then exit Mk.LagClick
   add 1 to sLag["clicks"]
   if sLag["clicks"] is 1 then
      Mk.LagRow "FIRST LAG"
      put "first lag"  into sLag["first"]
      put sLag["level"] into sLag["firstlevel"]
      put "LAG TEST: first lag marked at level" && sLag["level"] & ". Go on; click again when it is too awful" into sSay
      Mk.ShowStatus
   else
      Mk.LagRow "TOO AWFUL"
      put sLag["level"] into sLag["awfullevel"]
      Mk.LagStop
   end if
end Mk.LagClick

-- a line for the level now (pMark: the click's), measured since the level began
command Mk.LagRow pMark
   local tAvg, tFps, tMs
   if sLag["n"] > 0 then
      put round(sLag["sum"] / sLag["n"], 1) into tAvg
   else
      put "-" into tAvg
   end if
   put "-" into tFps
   put "-" into tMs
   if sGame is not empty and sGameSays contains "fps," then
      put sGameSays into tFps
      replace "," with space in tFps
      put tFps into tMs
      put wordOffset("fps", tFps) into tFps
      if tFps > 1 then put word (tFps - 1) of tMs into tFps
      put wordOffset("ms", tMs) into tMs
      if tMs > 1 then put word (tMs - 1) of sGameSays into tMs
   end if
   put sLag["level"] & ", " & round((the milliseconds - sLag["start"]) / 1000, 1) & ", " & kLagSnow * sLag["level"] & ", " & kLagSparkles * sLag["level"] & ", " & \
         Mk.LagDrawnAs() & ", " & Mk.LagGamePoints() & ", " & tFps & ", " & tMs & ", " & tAvg & ", " & sLag["max"] & ", " & sLag["n"] & ", " & pMark & return after sLag["rows"]
end Mk.LagRow

command Mk.LagStop
   local tSum, tErr
   if sLag["on"] is not true then exit Mk.LagStop
   if sLag["msg"] is not empty then cancel sLag["msg"]
   put false into sLag["on"]
   if sLag["clicks"] is 0 then Mk.LagRow "ended"
   put "# first lag at level: " & Mk.LagOr(sLag["firstlevel"]) & "   too awful at level: " & Mk.LagOr(sLag["awfullevel"]) & return after sLag["rows"]
   try
      Mk.LagWrite
   catch tErr
      put "LAG TEST: could not write" && sLag["file"] into sSay
   end try
   if sSay is empty or sSay begins with "LAG TEST level" or sSay begins with "LAG TEST: first" then put "LAG TEST done: " & sLag["file"] into sSay
   -- the menu's snow and sparkles as before the test
   try
      if sLag["wassnow"] is empty then put "off" into sLag["wassnow"]
      if sLag["wassparkles"] is empty then put "off" into sLag["wassparkles"]
      Screens.Effect "snow", sLag["wassnow"]
      Screens.Effect "sparkles", sLag["wassparkles"]
   catch tErr
   end try
   Screens.EffectMostSet empty
   Mk.Show
end Mk.LagStop

function Mk.LagOr pV
   if pV is empty then return "-"
   return pV
end Mk.LagOr

command Mk.LagWrite
   local tFolder, tPart, tSoFar
   set the itemDelimiter to "/"
   put item 1 to -2 of sLag["file"] into tFolder
   repeat for each item tPart in tFolder
      put tPart after tSoFar
      if tSoFar is not empty and there is not a folder tSoFar then create folder tSoFar
      put "/" after tSoFar
   end repeat
   put textEncode(sLag["rows"], "UTF-8") into url ("binfile:" & sLag["file"])
end Mk.LagWrite

-- Documents/My Games/Vibecode3D/LagTest/lag_<date>_<time>.txt (beside LIB_CONFIG's Config folder, a test's own folder there too)
function Mk.LagFile
   local tDir, tErr, tStamp
   if sLagDir is not empty then put sLagDir & "/x" into tDir
   if tDir is empty then
   try
      if "LIB_CONFIG" is among the lines of the stacksInUse then put Config.Folder() into tDir
   catch tErr
   end try
   if tDir is empty then
      put specialFolderPath("documents") into tDir
      if tDir is empty then put $HOME into tDir
      put "/My Games/Vibecode3D/Config" after tDir
   end if
   set the itemDelimiter to "/"
   put item 1 to -2 of tDir & "/LagTest" into tDir
   end if
   if sLagDir is not empty then put sLagDir into tDir
   set the itemDelimiter to comma
   put the seconds into tStamp
   convert tStamp to dateItems
   return tDir & "/lag_" & item 1 of tStamp & format("%02d%02d_%02d%02d%02d", item 2 of tStamp, item 3 of tStamp, item 4 of tStamp, item 5 of tStamp, item 6 of tStamp) & ".txt"
end Mk.LagFile

function Mk.LagMenuName
   set the itemDelimiter to "/"
   if sFile is empty then return "a new menu"
   return item -1 of sFile
end Mk.LagMenuName

function Mk.LagGame
   if sGame is empty then return "none"
   return sGame
end Mk.LagGame

function Mk.LagPictureSize
   local tR
   if sC is empty then return "-"
   put the rect of graphic "Picture" of sC into tR
   return item 3 of tR - item 1 of tR & " x " & item 4 of tR - item 2 of tR
end Mk.LagPictureSize

function Mk.LagEngine
   local tErr
   try
      return the environment && the version && the platform
   catch tErr
   end try
   return "Python"
end Mk.LagEngine

function Mk.LagDrawnAs
   local tErr
   try
      if Screens.FxCanMark() then return "markers"
   catch tErr
   end try
   return "lines"
end Mk.LagDrawnAs

-- the points the game draws now (its lines' and markers' points, in the picture's group "MkGame")
function Mk.LagGamePoints
   local tN, i, tC
   if sC is empty or there is not a group "MkGame" of sC then return 0
   put 0 into tN
   repeat with i = 1 to the number of graphics of group "MkGame" of sC
      put the long id of graphic i of group "MkGame" of sC into tC
      if the visible of tC then add the number of lines of the points of tC + the number of lines of the markerPoints of tC to tN
   end repeat
   return tN
end Mk.LagGamePoints

-------------------------------------------------------------------- overlays (s1-21; decided with the owner, 20 Dec)
-- An overlay is a menu file, drawn see-through over the game and under the menu. A second copy of lib_screens draws it,
-- in the hidden stack "MkOverlay" (its group "ScreensOverlay"), so it has everything a menu has: fonts, glows, pictures,
-- the lit line. An item whose Does is "Console line" ("do: console line" and "runs: <the line>" in the file) runs that line in
-- the developer console, as if typed there: in the game under it (game_under's Under.DoHere), else in this window.
-- THE MOUSE (the owner): what is under it gets the click, and only that: a menu item, else an overlay item, else the game (its
-- Game.OnClick): Mk.MouseGoesTo. While the console or the LLM comment field is open the game gets no mouse at all. The game
-- also reads where the mouse is (Mk.GameMouse, s1-29).
-- F4 (as in the Game Player): the console, in the picture's lower left. Escape there gives the keys back.

local sShots, sShotN                    -- [id] "menu / overlay, line, its words": shots on their way (s1-30)
local sHoverAt                          -- where the mouse was at the last look (Mk.HoverAt)
local sMouseFor, sTestMouse             -- who the button now held was pressed on; a test's mouse
local sOver, sOverFile                  -- the overlay (a menu, as lib_screens reads it) and its file
local sConLoaded, sConWhy               -- lib_console started; why there is none
local sConAttached                      -- the console line is lib_console's in this session (its properties are saved with the window)

-- the second copy of the library. Empty, or why not
function Mk.OverlayLib
   local tLib, tText, tWas, tWhy
   if there is a stack "MkOverlay" then return empty
   put Mk.Folder() into tLib
   set the itemDelimiter to "/"
   put item 1 to -2 of tLib & "/default/lib_screens.livecodescript" into tLib
   put Mk.ReadText(tLib) into tText
   if tText is empty then return "Not found:" && tLib
   if word 1 of line 1 of tText is "script" then delete line 1 of tText
   put the lockMessages into tWas
   set the lockMessages to true
   create invisible stack "MkOverlay"
   set the destroyStack of stack "MkOverlay" to true
   set the lockMessages to tWas
   set the defaultStack to the short name of me
   set the script of stack "MkOverlay" to tText
   put the result into tWhy
   if tWhy is not empty then
      Mk.DropOverlayLib
      return "the overlay's copy of lib_screens has a mistake:" && line 1 of tWhy
   end if
   dispatch "Screens.SetHome" to stack "MkOverlay" with tLib
   Screens.EffectsTo "MkOverlay"       -- s1-28: a console line's Screens.Effect is the overlay's while there is one
   dispatch "Screens.SetLayer" to stack "MkOverlay" with "ScreensOverlay"
   dispatch "Screens.MenuScriptsRun" to stack "MkOverlay" with false
   dispatch "Screens.SettingsLive" to stack "MkOverlay" with false
   return empty
end Mk.OverlayLib

command Mk.DropOverlayLib
   local tWas
   if there is not a stack "MkOverlay" then exit Mk.DropOverlayLib
   put the lockMessages into tWas
   set the lockMessages to true
   delete stack "MkOverlay"
   set the lockMessages to tWas
end Mk.DropOverlayLib

-- a menu file as the overlay. Empty, or why not
function Mk.LoadOverlay pFile
   local tMenu, tWhy, tName
   put Screens.LoadMenu(pFile) into tMenu
   if tMenu["error"] is not empty then return tMenu["error"]
   delete variable tMenu["notes"]
   put Mk.OverlayLib() into tWhy
   if tWhy is not empty then return tWhy
   set the itemDelimiter to "/"
   put item -1 of pFile into tName
   set the itemDelimiter to "."
   if the number of items of tName > 1 then delete the last item of tName
   put tName into tMenu["name"]
   -- see-through: an overlay never veils the game (the menu's Fade does that)
   put 0 into tMenu["fade"]
   put tMenu into sOver
   put pFile into sOverFile
   Mk.ShowOverlay
   put "Overlay:" && tName & "." && Mk.OverlaySays() into sSay
   Mk.ShowOverlayTab
   Mk.ShowStatus
   return empty
end Mk.LoadOverlay

command Mk.DropOverlay
   if there is a stack "MkOverlay" and sC is not empty and exists(sC) then
      dispatch "Screens.ClearMenu" to stack "MkOverlay" with sC
   end if
   Mk.DropOverlayLib
   if sOverFile is not empty then put "No overlay" into sSay
   put empty into sOver
   put empty into sOverFile
   if sC is not empty and exists(sC) then
      Mk.ShowOverlayTab
      Mk.ShowStatus
   end if
end Mk.DropOverlay

function Mk.OverlayFile
   return sOverFile
end Mk.OverlayFile

-- how many of its items run a console line, in words
function Mk.OverlaySays
   local tN, i
   put 0 into tN
   repeat with i = 1 to the number of elements of sOver["items"]
      if Screens.ItemPart(sOver["items"][i], "do") is "console line" and Screens.ItemPart(sOver["items"][i], "runs") is not empty then add 1 to tN
   end repeat
   if tN is 0 then return "No item runs a console line: it only shows"
   if tN is 1 then return "1 item runs a console line"
   return tN && "items run a console line"
end Mk.OverlaySays

-- drawn again (a new picture size, a game's new background); always under the menu
command Mk.ShowOverlay
   if sOver is empty or there is not a stack "MkOverlay" or sC is empty then exit Mk.ShowOverlay
   lock screen
   dispatch "Screens.MenuHost" to stack "MkOverlay" with the long id of me, "Mk.OverlayPicked", "Mk.Has", "Mk.ListOf"
   dispatch "Screens.MenuPictures" to stack "MkOverlay" with Mk.PictureFolder()
   dispatch "Screens.BuildMenu" to stack "MkOverlay" with sOver, sC, the rect of graphic "Picture" of sC, Mk.Back()
   Mk.OverlayLayer
   unlock screen
end Mk.ShowOverlay

command Mk.OverlayLayer
   if sC is empty or there is not a group "ScreensOverlay" of sC then exit Mk.OverlayLayer
   if there is not a group "ScreensMenu" of sC then exit Mk.OverlayLayer
   if the layer of group "ScreensOverlay" of sC > the layer of group "ScreensMenu" of sC then
      set the layer of group "ScreensOverlay" of sC to the layer of group "ScreensMenu" of sC
   end if
end Mk.OverlayLayer

-- a control of the overlay's group
function Mk.InOverlay pControl
   local tG
   if sC is empty or there is not a group "ScreensOverlay" of sC or pControl is empty then return false
   put the long id of group "ScreensOverlay" of sC into tG
   return pControl is tG or (" of " & tG) is in pControl
end Mk.InOverlay

-- the control clicked, or, when it is the menu's veil (Fade) or the picture, the overlay's control under the mouse there
function Mk.OverlayTarget pControl, pX, pY
   local tName
   if there is not a stack "MkOverlay" then return pControl
   put the short name of pControl into tName
   if Mk.InOverlay(pControl) and not Mk.SeeThrough(tName) then return pControl
   if tName is "Picture" or Mk.SeeThrough(tName) or tName begins with "UG_" then
      if pX is empty then put the mouseH into pX
      if pY is empty then put the mouseV into pY
      dispatch function "Screens.MenuControlAt" to stack "MkOverlay" with pX, pY
      if the result is not empty then return the result
      -- a flake of the overlay with nothing of it there: as the bare picture
      if Mk.InOverlay(pControl) then return the long id of graphic "Picture" of sC
   end if
   return pControl
end Mk.OverlayTarget

-- the veil (Fade), snow and sparkles (s1-28) lie over the game and take no click: what is under them gets it
function Mk.SeeThrough pName
   return pName is "ScreensVeil" or pName begins with "ScreensFx_"
end Mk.SeeThrough

-- the overlay's line under that control, 0: none
function Mk.OverlayLine pControl
   if not Mk.InOverlay(pControl) then return 0
   dispatch function "Screens.MenuMouseLine" to stack "MkOverlay" with pControl
   if the result is an integer then return the result
   return 0
end Mk.OverlayLine

command Mk.OverlayClick pLine
   if there is not a stack "MkOverlay" then exit Mk.OverlayClick
   if not Mk.Shoot("overlay", pLine) then dispatch "Screens.PickMenu" to stack "MkOverlay" with pLine
end Mk.OverlayClick

-------------------------------------------------------------------- the ship shoots the clicked words (s1-30; the owner, 20 Dec)
-- A menu or overlay with "shots on", over a game that can: the game shoots at the word (its Game.OnMenuShot, through game_under), the
-- word bursts when the shot is there, and only then it is picked. No game, another game, one standing still: picked at once.

constant kShotWait = 900        -- no word from the game for so long (it ended, it stands still): picked anyway

-- does the menu or the overlay ask for it (game_under asks before every step)
function Mk.ShotsOn
   if Screens.ShotsOn() then return true
   if there is not a stack "MkOverlay" then return false
   dispatch function "Screens.ShotsOn" to stack "MkOverlay"
   return the result is true
end Mk.ShotsOn

-- why there would be no shot, for the status line; empty: there will be
function Mk.ShotsWhy
   if sGame is empty then return "The ship shoots the words over a game that can: pick RockField, CityShield, BatDuel or SquadBuggy in the Game tab's list"
   if there is a stack "MkGame" and the uShoots of stack "MkGame" is true then return empty
   return sGame && "has no ship for that yet; RockField, CityShield, BatDuel and SquadBuggy have"
end Mk.ShotsWhy

-- the menu's or the overlay's copy of the library answers
function Mk.AskLayer pWhose, pFunction, pLine
   if pWhose is "overlay" then
      if there is not a stack "MkOverlay" then return empty
      dispatch function pFunction to stack "MkOverlay" with pLine
   else
      dispatch function pFunction to me with pLine
   end if
   return the result
end Mk.AskLayer

function Mk.LineWords pWhose, pLine
   local tG
   put "ScreensMenu" into tG
   if pWhose is "overlay" then put "ScreensOverlay" into tG
   if there is not a group tG of sC or there is not a button ("ScreensMenu_" & pLine) of group tG of sC then return empty
   return the label of button ("ScreensMenu_" & pLine) of group tG of sC
end Mk.LineWords

-- true: a shot is on its way to that line's word, the pick comes when it is there
function Mk.Shoot pWhose, pLine
   local tR, tPic, tId
   if sGame is empty or there is not a stack "MkGame" or not Mk.ShotsOn() then return false
   if Mk.AskLayer(pWhose, "Screens.MenuCanLight", pLine) is not true then return false
   put Mk.AskLayer(pWhose, "Screens.WordRect", pLine) into tR
   if the number of items of tR is not 4 then return false
   put the rect of graphic "Picture" of sC into tPic
   add 1 to sShotN
   put sShotN into tId
   put pWhose & tab & pLine & tab & Mk.LineWords(pWhose, pLine) into sShots[tId]
   dispatch function "Under.MenuShot" to stack "MkGame" with (item 1 of tR + item 3 of tR) div 2 - item 1 of tPic, (item 2 of tR + item 4 of tR) div 2 - item 2 of tPic, tId
   if the result is not true then
      delete variable sShots[tId]
      return false
   end if
   send "Mk.ShotLands tId" to me in kShotWait milliseconds
   return true
end Mk.Shoot

-- the shot is there (or never will be): the word bursts and is picked, once
command Mk.ShotLands pId
   local tLayer, tLine, tWords
   if sShots[pId] is empty then exit Mk.ShotLands
   set the itemDelimiter to tab
   put item 1 of sShots[pId] into tLayer
   put item 2 of sShots[pId] into tLine
   put item 3 of sShots[pId] into tWords
   set the itemDelimiter to comma
   delete variable sShots[pId]
   if sC is empty or not exists(sC) then exit Mk.ShotLands
   -- the menu changed meanwhile: that line is another word now
   if Mk.LineWords(tLayer, tLine) is not tWords then exit Mk.ShotLands
   if tLayer is "overlay" then
      dispatch "Screens.BurstWord" to stack "MkOverlay" with tLine
      dispatch "Screens.PickMenu" to stack "MkOverlay" with tLine
   else
      Screens.BurstWord tLine
      Screens.PickMenu tLine
   end if
end Mk.ShotLands

-- the overlay's copy of the library tells us of a pick (as Mk.PicturePicked for the menu)
command Mk.OverlayPicked pLine, pId, pDo, pName
   local tRuns, tAnswer
   put Screens.ItemPart(sOver["items"][pLine], "runs") into tRuns
   if pDo is "console line" and tRuns is not empty then
      put Mk.ConsoleRun(tRuns) into tAnswer
      put "Overlay" && quote & sOver["items"][pLine]["label"] & quote & ":" && tRuns && "->" && line 1 of tAnswer into sSay
   else
      put "Overlay" && quote & sOver["items"][pLine]["label"] & quote && "picked: only a console line does something here" into sSay
   end if
   Mk.ShowStatus
end Mk.OverlayPicked

-- a control of the menu's group
function Mk.InMenu pControl
   if sC is empty or pControl is empty or there is not a group "ScreensMenu" of sC then return false
   return pControl is the long id of group "ScreensMenu" of sC or (" of " & the long id of group "ScreensMenu" of sC) is in pControl
end Mk.InMenu

-- WHO GETS THE MOUSE (s1-27, s1-32; the owner, 20 Dec: "a click should go to a menu if a menu is on the screen. Then the
-- overlay. I think it depends on what's under the mouse"; the console or the LLM comment field, when open, keeps it from the game).
-- pControl under the mouse at pX, pY: "menu", "overlay", "console", "game", or empty (the Maker's own buttons and fields). A question
-- ("Are you sure?") or a name being typed is the menu's, wherever the mouse is on the picture.
function Mk.MouseGoesTo pControl, pX, pY
   local tName
   if sC is empty or pControl is empty then return empty
   put the short name of pControl into tName
   if Mk.InMenu(pControl) and not Mk.SeeThrough(tName) then return "menu"
   if tName is not among the items of "Picture,MkGame" and not Mk.SeeThrough(tName) and not (tName begins with "UG_") and not Mk.InOverlay(pControl) then return empty
   if not ((pX & comma & pY) is within the rect of graphic "Picture" of sC) then return empty
   if Screens.MenuAsking() > 0 or Screens.MenuTyping() > 0 then return "menu"
   if Mk.InOverlay(Mk.OverlayTarget(pControl, pX, pY)) then return "overlay"
   if Mk.TypingOpen() then return "console"
   return "game"
end Mk.MouseGoesTo

-- the console, or the LLM comment field (LIB_GAMES/tools/GameNotes: ` or F2), is open in this window
function Mk.TypingOpen
   if Mk.ConsoleShown() then return true
   return sC is not empty and there is a field "GameNote" of sC and the visible of field "GameNote" of sC
end Mk.TypingOpen

-- the live mouse for the game under the menu (s1-29), asked by game_under before every step: "x,y,true / false" and the right
-- button's, in the game's own place; empty: the mouse is not on the picture, or not the game's. The button counts only when it went down
-- on the game (Mk.MouseGoesTo); the place also over a menu item, so a ship can aim at the words
function Mk.GameMouse
   local tAt, tLeft, tRight, tOver, tWas, tR, tErr
   if sC is empty or not exists(sC) or the short name of this card of me is not "Maker" or Mk.TypingOpen() then
      put empty into sMouseFor
      return empty
   end if
   if sTestMouse is not empty then
      put item 1 to 2 of sTestMouse into tAt
      put item 3 of sTestMouse is true into tLeft
      put item 4 of sTestMouse is true into tRight
   else
      put the defaultStack into tWas
      set the defaultStack to the short name of me
      put the mouseLoc into tAt
      put the mouse is down into tLeft
      try
         put mouse(3) is "down" into tRight
         -- another window, ours or another program's (then it is empty), lies over the picture
         if not (the mouseStack contains the short name of me) then put empty into tAt
      catch tErr
         put false into tRight
      end try
   end if
   put the rect of graphic "Picture" of sC into tR
   -- s1-33: during the mouse lag test a click is a mark, never the game's
   if sLag["on"] is true then
      put false into tLeft
      put false into tRight
   end if
   if tAt is not empty and tAt is within tR then
      if not tLeft and not tRight then Mk.HoverAt tAt
      if not tLeft and not tRight then
         put empty into sMouseFor
      else if sMouseFor is empty then
         put Mk.ControlAt(item 1 of tAt, item 2 of tAt) into tOver
         put Mk.MouseGoesTo(tOver, item 1 of tAt, item 2 of tAt) into sMouseFor
         if sMouseFor is empty then put "other" into sMouseFor
      end if
      put (item 1 of tAt - item 1 of tR) & comma & (item 2 of tAt - item 2 of tR) & comma & \
            (tLeft and sMouseFor is "game") & comma & (tRight and sMouseFor is "game") into tAt
   else
      -- pressed outside: dragged in, it is still not the game's
      put empty into tAt
      if tLeft or tRight then
         put "other" into sMouseFor
      else
         put empty into sMouseFor
      end if
   end if
   if tWas is not empty and there is a stack tWas then set the defaultStack to tWas
   return tAt
end Mk.GameMouse

-- the lit line follows the mouse at every step of the game, also when a busy game keeps mouseEnter waiting. Only when the mouse
-- moved: else the arrow keys could light nothing while it rests on a line
command Mk.HoverAt pAt
   local tHit
   if pAt is sHoverAt then exit Mk.HoverAt
   put pAt into sHoverAt
   put Mk.ControlAt(item 1 of pAt, item 2 of pAt) into tHit
   if Mk.InMenu(tHit) then
      Screens.MenuHover tHit
      exit Mk.HoverAt
   end if
   put Mk.OverlayTarget(tHit, item 1 of pAt, item 2 of pAt) into tHit
   if Mk.InOverlay(tHit) then dispatch "Screens.MenuHover" to stack "MkOverlay" with tHit
end Mk.HoverAt

-- the topmost control of the picture there: the menu's, the overlay's, the console's, else the picture itself
function Mk.ControlAt pX, pY
   local tHit, i
   if Mk.ConsoleShown() then
      if (pX & comma & pY) is within the rect of field "MkConOut" of sC or (pX & comma & pY) is within the rect of field "MkConIn" of sC then return the long id of field "MkConIn" of sC
   end if
   if the visible of field "FontList" of sC and (pX & comma & pY) is within the rect of field "FontList" of sC then return the long id of field "FontList" of sC
   put Screens.MenuControlAt(pX, pY) into tHit
   if tHit is not empty then return tHit
   -- the menu's own box round its lines takes a real click too: the same here
   if there is a group "ScreensMenu" of sC then
      repeat with i = 1 to the number of controls of group "ScreensMenu" of sC
         put the long id of control i of group "ScreensMenu" of sC into tHit
         if the short name of tHit begins with "ScreensMenuBack" and the visible of tHit and (pX & comma & pY) is within the rect of tHit then return tHit
      end repeat
   end if
   return the long id of graphic "Picture" of sC
end Mk.ControlAt

-- tests: a mouse at x,y of this window, "x,y,left,right" (true / false); empty: the real one again
command Mk.TestMouse pAt
   put pAt into sTestMouse
   put empty into sMouseFor
end Mk.TestMouse

-- a click on the picture, in the picture's own place (as the game's window, 0,0 its corner)
command Mk.GameClick pX, pY, pButton
   if sGame is empty or there is not a stack "MkGame" or Mk.TypingOpen() then exit Mk.GameClick
   if not ((pX & comma & pY) is within the rect of graphic "Picture" of sC) then exit Mk.GameClick
   dispatch "Under.Click" to stack "MkGame" with pX - item 1 of the rect of graphic "Picture" of sC, pY - item 2 of the rect of graphic "Picture" of sC, pButton
end Mk.GameClick

-- the Overlay tab: what is loaded, and what to do
command Mk.ShowOverlayTab
   local tText
   if sC is empty or there is not a field "OverlayNote" of sC then exit Mk.ShowOverlayTab
   if sOverFile is empty then
      put "No overlay. An overlay is a menu file, shown over the game and under the menu. An item whose Does is Console line runs its line (F4)." into tText
   else
      set the itemDelimiter to "/"
      put "Overlay:" && item -1 of sOverFile & return & Mk.OverlaySays() & "." into tText
   end if
   set the text of field "OverlayNote" of sC to tText
   set the toolTip of field "OverlayNote" of sC to "The mouse: a click goes to the menu item under it, else to the overlay's, else to the game. While the console shows (F4) the game gets no mouse."
   if there is a button "OverlayNone" of sC then set the enabled of button "OverlayNone" of sC to sOverFile is not empty
end Mk.ShowOverlayTab

-------------------------------------------------------------------- the console (F4, s1-21)

-- lib_console from LIB_ig3d. Empty, or why not
function Mk.ConsoleLoad
   local tLib, tErr
   if sConLoaded is true and "LibConsole" is among the lines of the stacksInUse and "LibSuggest" is among the lines of the stacksInUse then return sConWhy
   put true into sConLoaded
   put empty into sConWhy
   if not ("LibConsole" is among the lines of the stacksInUse) then
      put Mk.Projects() & "/LIB_ig3d/livecode/lib_console.livecodescript" into tLib
      if there is not a file tLib then
         put "No console here:" && tLib && "is not there" into sConWhy
         return sConWhy
      end if
      try
         start using stack tLib
      catch tErr
         put "No console:" && line 1 of tErr into sConWhy
         return sConWhy
      end try
   end if
   try
      -- its word list: Con.Load starts it only the first time
      if not ("LibSuggest" is among the lines of the stacksInUse) and there is a file (Con.Folder() & "/lib_suggest.livecodescript") then start using stack (Con.Folder() & "/lib_suggest.livecodescript")
      Con.Load
      if the result is not empty then put "Console:" && the result into sConWhy
   catch tErr
      put "No console:" && line 1 of tErr into sConWhy
   end try
   return sConWhy
end Mk.ConsoleLoad

-- over the menu, which is made anew at every change
command Mk.ConsoleOnTop
   local tName
   if not Mk.ConsoleShown() then exit Mk.ConsoleOnTop
   repeat for each item tName in "MkConOut,MkConIn"
      set the layer of field tName of sC to top
   end repeat
   set the layer of button "MkConClose" of sC to top
end Mk.ConsoleOnTop

function Mk.ConsoleShown
   if sC is empty or there is not a field "MkConIn" of sC then return false
   return the visible of field "MkConIn" of sC
end Mk.ConsoleShown

function Mk.ConsoleTyping
   local tErr
   if sConLoaded is not true or sConWhy is not empty then return false
   try
      return Con.Typing()
   catch tErr
      return false
   end try
end Mk.ConsoleTyping

-- pShow empty: shown / hidden
command Mk.Console pShow
   local tWhy, tErr
   if sC is empty or there is not a field "MkConIn" of sC then exit Mk.Console
   if pShow is empty then put not Mk.ConsoleShown() into pShow
   if pShow then Mk.ConsoleAttach
   lock screen
   set the visible of field "MkConOut" of sC to pShow
   set the visible of field "MkConIn" of sC to pShow
   set the visible of button "MkConClose" of sC to pShow
   Mk.ConsoleOnTop
   unlock screen
   try
      if pShow then
         focus on field "MkConIn" of sC
         select after char (the number of chars of the text of field "MkConIn" of sC) of field "MkConIn" of sC
      else
         focus on nothing
      end if
   catch tErr
   end try
end Mk.Console

command Mk.ConsoleAttach
   if Mk.ConsoleLoad() is not empty then
      set the text of field "MkConOut" of sC to sConWhy
      set the lockText of field "MkConIn" of sC to true
      exit Mk.ConsoleAttach
   end if
   if sConAttached is not true then
      put true into sConAttached
      Con.Attach the long id of field "MkConIn" of sC, the long id of field "MkConOut" of sC, the long id of me
      set the cConHint of field "MkConIn" of sC to "the engine's calls work while a game is loaded (File > Load... > Game)"
      set the text of field "MkConOut" of sC to "Console (F4 hides it). Type Entity. and press Tab; Return runs the line; help lists the groups." & return & \
            "With a game loaded the lines run in it. Escape gives the keys back."
   end if
end Mk.ConsoleAttach

-- one line, as if typed (an overlay item's): it shows in the console's answers. The answer
function Mk.ConsoleRun pLine
   local tIn, tAnswer
   if sC is empty or there is not a field "MkConIn" of sC then return "no console in this window"
   Mk.ConsoleAttach
   if sConWhy is not empty then return sConWhy
   put the long id of field "MkConIn" of sC into tIn
   Con.Say tIn, "> " & pLine
   put Con.Do(tIn, pLine) into tAnswer
   if tAnswer is not empty then Con.Say tIn, tAnswer
   return tAnswer
end Mk.ConsoleRun

-- a console line runs here: with a game loaded, in its hidden stack (its card, its engine); else in this window
on Con.DoHere pGlobals, pCode, pIsValue
   local tAnswer
   if sGame is not empty and there is a stack "MkGame" then
      -- a line with a mistake leaves the game's stack the default (no catch: lib_console says the mistake): set back soon
      send "Mk.DefaultBack" to me in 0 milliseconds
      dispatch function "Under.DoHere" to stack "MkGame" with pGlobals, pCode, pIsValue
      return the result
   end if
   if pIsValue then
      do pGlobals & cr & "put (" & pCode & ") into tAnswer"
      return tAnswer
   end if
   do pGlobals & cr & pCode
   return the result
end Con.DoHere

command Mk.DefaultBack
   set the defaultStack to the short name of me
end Mk.DefaultBack

on functionKey pKey
   if pKey is 4 and sC is not empty and the short name of this card of me is "Maker" then
      Mk.Console
      exit functionKey
   end if
   pass functionKey
end functionKey

-------------------------------------------------------------------- menus and dialogs

-- a popup menu's text: white in OXT-Beyond, black in LiveCode (owner, 12 Dec 2026; its background is not ours).
-- Asked just before every popup command, so a built app gets the colour of the engine it runs in.
function Mk.MenuInk
   local tErr
   try
      if the version contains "Beyond" then return "255,255,255"
   catch tErr
      -- the Python window has no "the version"
   end try
   return "0,0,0"
end Mk.MenuInk

command Mk.Popup pFor, pItems, pUnder
   put pFor into sPopupFor
   set the text of button "MkPopup" of sC to pItems
   set the foregroundColor of button "MkPopup" of sC to Mk.MenuInk()
   if there is a button pUnder of sC then
      popup button "MkPopup" of sC at the bottomLeft of button pUnder of sC
   else
      popup button "MkPopup" of sC at the bottomLeft of field pUnder of sC
   end if
end Mk.Popup

function Mk.FileMenu
   local tBack
   put "Put back the old list" into tBack
   if sBefore is empty then put "(" before tBack
   return "New" & return & "Load..." & return & tab & "Game" & return & tab & "Menu" & return & tab & "Overlay" & return & Mk.ReadyList() & "Save" & return & "Save As..." & return & "List" & return & tab & "Import..." & return & tab & "Paste" & return & \
         tab & tBack & return & "-" & return & "About" & return & "Exit"
end Mk.FileMenu

function Mk.VectorMenu
   local tOut, tItem
   repeat for each item tItem in Screens.VectorStyles()
      if tItem is sMenu["vector style"] then
         put "!c" & tItem & return after tOut
      else
         put "!n" & tItem & return after tOut
      end if
   end repeat
   return char 1 to -2 of tOut
end Mk.VectorMenu

function Mk.AnchorMenu
   local tOut, tRow, tCol, tName
   repeat for each item tRow in "Top,Center,Bottom"
      put tRow & return after tOut
      repeat for each item tCol in "Left,Center,Right"
         put tRow && tCol into tName
         if tRow is tCol then put tRow into tName
         put tab after tOut
         if tName is sMenu["anchor"] then
            put "!c" after tOut
         else
            put "!n" after tOut
         end if
         put tCol & return after tOut
      end repeat
   end repeat
   return char 1 to -2 of tOut
end Mk.AnchorMenu

-- the ready-made screens (s1-18): the files default_<name>.txt of LIB_SCREENS/Data/GUI/Menus, one more file is one more line
function Mk.ReadyList
   local tRoot, tFiles, tName, tOut
   put Mk.Folder() into tRoot
   set the itemDelimiter to "/"
   put item 1 to -2 of tRoot & "/Data/GUI/Menus" into tRoot
   if there is not a folder tRoot then return empty
   put files(tRoot) into tFiles
   sort lines of tFiles
   repeat for each line tName in tFiles
      if not (tName begins with "default_" and tName ends with ".txt") then next repeat
      put char 9 to -5 of tName into tName
      replace "_" with space in tName
      put toUpper(char 1 of tName) into char 1 of tName
      put tab & tName & return after tOut
   end repeat
   if tOut is empty then return empty
   return "Start from" & return & tOut
end Mk.ReadyList

-- starts a new menu screen from a ready-made one ("Game over"); it has no file yet, so Save asks for a name and ours stays as
-- it is. Empty, or why not
function Mk.StartFrom pName
   local tMenu
   replace space with "_" in pName
   put Screens.ReadyMenu(toLower(pName)) into tMenu
   if tMenu["error"] is not empty then return tMenu["error"]
   delete variable tMenu["notes"]
   put empty into tMenu["name"]
   put empty into sSay
   Mk.Use tMenu, empty
   put pName into sStart
   return empty
end Mk.StartFrom

-- the file Save proposes while the menu has none
function Mk.NewFile
   if sStart is empty then return Mk.StartFolder() & "/Pause.txt"
   return Mk.StartFolder() & "/" & toUpper(char 1 of sStart) & char 2 to -1 of sStart & ".txt"
end Mk.NewFile

on menuPick pItem
   if the short name of the target is "Layers Tab Menu" then
      Mk.TabPicked pItem
      exit menuPick
   end if
   if the short name of the target is "Font Renderer Tab Menu" then
      Mk.Letters pItem
      exit menuPick
   end if
   if the short name of the target is not "MkPopup" then pass menuPick
   Mk.Picked sPopupFor, pItem
end menuPick

command Mk.Picked pFor, pItem
   if pFor is "anchor" then
      -- should an engine hand over the tick's mark with the words
      replace "!c" with empty in pItem
      replace "!n" with empty in pItem
      replace "|" with space in pItem
      if pItem is "Center Center" then put "Center" into pItem
      Mk.Set "anchor", pItem
   else if pFor is "vector" then
      replace "!c" with empty in pItem
      replace "!n" with empty in pItem
      Mk.Set "vector style", pItem
   else if pFor is "do" or pFor is "needs" or pFor is "each" then
      replace "!c" with empty in pItem
      replace "!n" with empty in pItem
      Mk.PartPicked pFor, pItem
   else if pFor is "picture" then
      replace "!c" with empty in pItem
      replace "!n" with empty in pItem
      Mk.PicturePick pItem
   else if pFor is "frame" then
      replace "!c" with empty in pItem
      replace "!n" with empty in pItem
      Mk.FramePick pItem
   else if pFor is "effects" then
      replace "!c" with empty in pItem
      replace "!n" with empty in pItem
      Mk.EffectsPick pItem
   else if pFor is "scriptadd" then
      replace "!c" with empty in pItem
      replace "!n" with empty in pItem
      Mk.ScriptAddPicked pItem
   else
      Mk.FilePick pItem
   end if
end Mk.Picked

command Mk.FilePick pItem
   local tWhy
   if pItem begins with "Start from|" then
      if not Mk.MayLeave() then exit Mk.FilePick
      put Mk.StartFrom(char 12 to -1 of pItem) into tWhy
      if tWhy is empty then
         Mk.Tab "Menu"
      else
         answer tWhy
      end if
      exit Mk.FilePick
   end if
   switch pItem
      case "New"
         if Mk.MayLeave() then
            Mk.New
            Mk.Tab "Menu"
         end if
         break
      case "Load...|Game"
         Mk.ShowGames
         break
      case "Load...|Overlay"
         Mk.Tab "Overlay"
         answer file "Load a menu file as the overlay:" with Mk.StartFolder()
         if it is empty then break
         put Mk.LoadOverlay(it) into tWhy
         break
      case "Load...|Menu"
         if not Mk.MayLeave() then break
         answer file "Load a menu screen:" with Mk.StartFolder()
         if it is empty then break
         put Mk.LoadFile(it) into tWhy
         if tWhy is empty then Mk.Tab "Menu"
         break
      case "Save"
         get Mk.SaveNow(false)
         break
      case "Save As..."
         get Mk.SaveNow(true)
         break
      case "List|Import..."
         answer file "Import a list (a text file, a line an item):" with Mk.StartFolder()
         if it is empty then break
         set the itemDelimiter to "/"
         Mk.WholeList textDecode(url ("binfile:" & it), "UTF-8"), item -1 of it
         break
      case "List|Paste"
         Mk.WholeList the clipboardData["text"], "the clipboard"
         break
      case "List|Put back the old list"
         Mk.PutBack
         break
      case "About"
         go card "About"
         break
      case "Exit"
         send "closeStackRequest" to me in 10 milliseconds
         break
   end switch
   if tWhy is not empty then answer tWhy
end Mk.FilePick

-- true: saved
function Mk.SaveNow pAs
   local tFile, tWhy
   put sFile into tFile
   if tFile is empty or pAs is true then
      if tFile is empty then put Mk.NewFile() into tFile
      ask file "Save the menu screen as:" with tFile
      if it is empty then return false
      put it into tFile
      if not (tFile ends with ".txt") then
         put ".txt" after tFile
         if there is a file tFile then
            answer "There is already a" && tFile & "." & return & "Save over it?" with "Cancel" or "Save over it"
            if it is not "Save over it" then return false
         end if
      end if
   end if
   put Mk.SaveFile(tFile) into tWhy
   if tWhy is not empty then
      answer tWhy
      return false
   end if
   return true
end Mk.SaveNow

-- true when nothing is lost by going on
function Mk.MayLeave
   if sC is empty or not Mk.Changed() then return true
   answer "This menu screen is not saved." with "Cancel" or "Don't save" or "Save"
   if it is "Don't save" then return true
   if it is "Save" then return Mk.SaveNow(false)
   return false
end Mk.MayLeave

-- where the dialogs start: the last file's folder, else LIB_SCREENS/Data/Default/MyGame/Screens (made when missing)
function Mk.StartFolder
   local tRoot, tItem
   set the itemDelimiter to "/"
   if sFile is not empty then return item 1 to -2 of sFile
   put Mk.Folder() into tRoot
   put item 1 to -2 of tRoot into tRoot
   repeat for each item tItem in "Data/Default/MyGame/Screens"
      put "/" & tItem after tRoot
      if there is not a folder tRoot then create folder tRoot
   end repeat
   return tRoot
end Mk.StartFolder
