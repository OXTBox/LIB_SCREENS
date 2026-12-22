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
## MENU SCREENS from a file (13 Dec 2026, tube s1-03 step 1): made with menu_maker/Menu_Screen_Maker, which draws its
## picture with the same builder a game will use, so the two can't drift apart. A menu screen is an array:
##   ["letters"] "vector": lines drawn by us, the same on every computer (a new menu), or "font"
##   ["vector style"] one of Screens.VectorStyles()   ["line width"] 1..12   ["letter spacing"] 0..60 pixels more
##   ["anchor"] "Top Left".."Center".."Bottom Right"   ["font"] first choice, second choice   ["size"]
##   ["style"] any of bold,italic,underline,3d   ["align"] left / center / right   ["height"] auto, or pixels a line
##   ["color"] r,g,b   ["shadow"] ["glow"] "r,g,b  size n", with "  off" after it when it is not drawn
##   ["lit color"] ["lit shadow"] ["lit glow"]   the same three for the lit item: the one the arrows or the mouse are on
##   ["title glow"] "r,g,b  size n": the title's own glow (s1-02); none: the title and the hint glow as the lines ("glow")
##   ["title pulse"] on / off: the title's glow breathes (size 22..35, 2 a step, every 100 ms) and its colour drifts a little,
##                  as the old Vibecode3D / Defensive Title card's TitleGlow did (s1-02, the owner 21 Dec)
## A menu with one line only (a title card's PLAY) shows it lit only while the mouse is on it (or after a key): a roll over to see.
## A click beside every line is the host's: it hears dispatch "Screens.MenuMiss" with the mouseH, the mouseV (its own "..." over the veil).
##   ["fade"] 0..100: how strongly a veil lies over the game, under the menu (s1-24; 0: there is none)
##   ["lines"] auto: as many lines show as fit, the rest scroll; 1..99: that many show (smaller when they don't fit) (s1-07)
##   ["scrollbar"] on / off: the thin bar beside a list that scrolls (off: the keys and the wheel still scroll it)
##   ["picture"] off / left / right / above, then a size if wanted ("left  120,80"): a picture beside every line (s1-10). A line's
##                                           picture: its "picture: DotMaze" column, or the 2nd column (tab) of a filled list's name.
##                                           The lines show a still (DotMaze.png); the lit line plays its GIF (DotMaze.gif) once it
##                                           has stayed lit a moment (a GIF costs up to 60 ms to load, a still about nothing).
##                                           What a line shows: its own picture, else one found by name, else a default (by name),
##                                           else nothing: its image is there, empty (no problem). With no size: the first found
##                                           "by name" at the end ("left  by name", the owner 14 Dec): a line with no picture of its
##                                           own takes one named after its words, in a Data folder (the player's own first, then ours):
##                                             GUI/Menus/<menu>/<line>.png (or .gif)   or   Images/GUI/<menu>_<line>.png (or .gif)
##                                           else a default: Images/GUI/Default/<line>.png (for every menu: EXIT, Continue...), else
##                                           the one for all, Images/GUI/Default.png (the owner's gradient, black to 54 %). A default
##                                           never sets the pictures' size: it is drawn at the size of the others (240 x 160 when none)
##                                           <menu> is the menu file's name without .txt (["name"], given by LoadMenu, never written);
##                                           <line> its words as shown, without \ / : * ? " < > |; spaces may also be _
##   ["picture mouseover"] on / off (the owner, 15 Dec): on, the pictures take the mouse as the words do (over one lights its
##                                           line, a click picks it) and the lit line's picture wears the lit look's shadow and glow,
##                                           so the arrows and the mouse show the same line. Off: only the words take the mouse
##   Screens.MenuMouseLine(pControl)         the line the mouse is on through that control, 0: none (an off picture: none)
##   Screens.MenuHover pControl              the host's mouseEnter / mouseMove: lights that line
## A HOST THAT PAINTS THE MENU ITSELF (s1-12, the xt3d bench: raylib draws the whole picture). The menu is built as always,
## its group stays hidden; each frame the host asks what is there and draws it its own way:
##   Screens.MenuPainted pOn / Screens.MenuIsPainted()   on: the group "ScreensMenu" is hidden and no picture is read
##   Screens.MenuScene()                     a line a thing, back to front: rect / lines / text / picture (see the handler)
##   Screens.MenuControlAt(pX, pY)           the menu's control at a point (the mouse, for the host): a line's words, a
##                                           picture (mouseover on), the bar; give it to MenuHover / MenuMouseLine as usual
##   Screens.RGB(pColor)                     r,g,b of any colour (a name too)
##   Screens.MenuPictures pFolder            where pictures without a folder of their own are (the host says; empty: none)
##   Screens.PictureByName(pMenu, pLine)     the picture found by name: its path without .png / .gif; empty: none
##   Screens.MenuDataRoots pRoots            the Data folders "by name" looks in, a line each (tests; empty: Screens.DataRoots())
##   Screens.PictureFiles(pValue)            a line's still and GIF, as two lines (either empty: not there)
##   Screens.MenuPlayLit / Screens.MenuPlaying()   the lit line's GIF now (no waiting) / the line whose GIF plays, 0: none
##   ["items"][n] ["label"] ["id"] ["level"] (1 = a line of the page of the item above) ["rest"]: its other columns in the
##                                           file, "name: value" each. Two have a meaning (s1-06): "do: exit", what a pick does
##                                           (none: the game is told the item's id), and "needs: saved game", what must be there:
##                                           the host says yes or no, and without a yes the item is grey and can't be picked
##                                           s1-08: "each: level" makes the item a line for each level (the host's list
##                                           function answers the names; "*" in the words is the name; none: one grey line,
##                                           "empty: No levels"). "none" true on that grey line
##   Screens.ItemPart(pItem, "do")           one of those columns of ["items"][n]; Screens.SetItemPart(pItem, "do", pValue) gives
##                                           the item back with it changed (empty: taken out), the other columns as they were
##   Screens.NewMenu()                       the starting one
##   Screens.BuildMenu pMenu, pCard [, pRect, pBack]  draws it in group "ScreensMenu", inside pRect (empty: the whole card);
##                                           pBack: the colour behind it, for the veil (empty: the card's own);
##                                           smaller when it would not be wide enough. Screens.MenuNotes() says what to know.
##                                           Only the lines that show have controls (a list of 300 makes as many as one of 10);
##                                           a scroll gives them their new items. A longer list gets a thin bar, "ScreensBar"
##                                           letters "font" and none of its fonts here: vector letters, Plain
##   Screens.VectorWord(pText, pSize, pStyle, pLine, pSpace)   the lines of a piece of text in vector letters
##   Screens.FadeMenu pValue [, pBack]       only the veil of the menu on the screen: quick enough for a slider over a game
##   Screens.ClearMenu pCard                 gone
##   Screens.MenuHost pTarget, pMessage [, pAsk, pList]   who hears a pick: the message, with the item's line, its id, its "do"
##                                           and the name of a filled line (s1-08); who is asked what is there: the function pAsk,
##                                           with a need, true = yes; who answers a list: the function pList, with a kind ("level"),
##                                           a name a line. Lists are asked when the menu is drawn: a game whose list changed draws
##                                           it again. Screens.MenuSource(pRow) the item line a row of the picture came from,
##                                           Screens.MenuName(pRow) its name
##   Screens.CheckMenu                       asks again (a game was just saved); Screens.MenuGrey(pLine) true: that item is grey
##   Screens.MenuKey(pKey)                   up, down, home, end, pageup, pagedown (names or raw key numbers) move the lit
##                                           item, return / enter pick it, wheelup / wheeldown (65309 / 65308) scroll; true: the
##                                           key was for the menu. The lit item always shows
##   Screens.MenuScroll pBy / Screens.MenuScrollTo pTop / Screens.MenuBarAt pY   scroll (the host's wheel and bar drag);
##                                           Screens.MenuTop() the first line that shows, Screens.MenuRows() how many show
##   Screens.LightMenu pLine                 this item is lit (the host's mouseEnter); Screens.MenuLit() says which, 0: none
##   Screens.MenuLineOf(pControl)            the line a control of the picture belongs to, 0: none
##   Screens.PickMenu pLine                  as if picked; the host hears it a moment later (it may take the menu down)
##   Screens.MenuPart(pEffect, "color" / "size" / "on")      one part of a shadow or glow
##   Screens.ReadMenu(pText) / Screens.MenuText(pMenu)      the file's text to a menu and back; lines it does not
##                                           know (comments, later steps) stay where they were. ["error"]: not a menu
##   Screens.LoadMenu(pFile) / Screens.SaveMenu pFile, pMenu   the result: empty, or why not
##   Screens.MenuList(pMenu) / Screens.SetMenuList(pMenu, pLines)   the items as plain lines (tab = indented, an empty
##                                           line = a gap); an item keeps its id while its line is typed in or moved
##   Screens.FontFor(pFonts)                 the first of the fonts this computer has, else empty
## PAGES, BACK and "ARE YOU SURE?" (s1-13, 15 Dec 2026). The indented lines under an item are its page: a pick of an item with
## a page (and no "do:") shows that page in the same place, the same look, with one more line at the end, Back. Pages can hold
## pages. Escape goes back too (Screens.MenuKey, or the host calls Screens.MenuBack()); on the first page Escape is the host's.
## Before Restart, Exit, and Save game over a saved game ("do: restart / exit / save game") one shared page asks first:
## "Are you sure?" (grey, never lit), No (lit first), Yes. No or Escape: back where it was; Yes: the host hears the first pick.
## An item's column "ask: yes" asks before any pick of it, "ask: no" never asks.
##   Screens.MenuBack()                      back one page (or out of "Are you sure?"); false: already on the first page
##   Screens.MenuPageOf()                    the item line (of the menu as written) whose page shows; 0: the first page
##   Screens.MenuAsking()                    the item line waiting for Yes; 0: none
##   Screens.MenuHasPage(pSrc)               true: that item line has indented lines under it
##   Screens.MenuPageLines() / Screens.MenuLitWords()   the words of the page's lines, a line each / of the lit one
##   Screens.MenuOpenPage pSrc               shows that item's page (as a pick would)
## The host hears dispatch "Screens.MenuPaged" with what shows now ("first", "page" or "ask") and the item line's words.
## AN ITEM'S OWN SCRIPT (s1-14, 15 Dec 2026): the menu's script, a file beside the menu file (Pause.txt: Pause_script.livecodescript;
## LoadMenu reads it into ["script"], SaveMenu writes it), has handlers named message.id, as a giant popup's items would hear:
## menuPick.sound pName, pHost (picked; only with "do: script"), mouseEnter.sound / mouseLeave.sound pName, pHost (lit / no longer),
## arrowKey.sound pKey, pName, pHost (Left / Right while lit). pName: a filled list's line; pHost: who shows the menu. With no
## menuPick handler (or no script in use) the host is told the pick as always; Left / Right with no handler stay the host's. A script is checked on a spare hidden button first; only
## one with no mistake is used (BuildMenu does that with ["script"]), else the one before stays.
##   Screens.MenuScript(pText)               use this script: empty, or its first mistake "line, character, words" (kept out)
##   Screens.ScriptMistake(pText)            that check alone (also a handler written twice, which the engine allows)
##   Screens.MenuScriptsRun pOn              false: picks never run a script (the Maker); Screens.MenuScriptNow() what is in use
##   Screens.ScriptHandler(pId, pMsg) / Screens.ScriptHandlers(pText) / Screens.ScriptNew(pId, pLabel, pMsg) / Screens.ScriptFile(pMenuFile)
##                                           an item's handler name; "name, first line, last line" lines; a new empty handler; the file
##   Screens.ScriptMessages()                menuPick,mouseEnter,mouseLeave,arrowKey
## A NAME TO TYPE (s1-15, 15 Dec 2026): an item's column "ask: name" (item  savename  Name: *  ask: name  do: save game) is a box
## typed in place, up to 20 letters, spaces too. A pick (Return, a click) starts it: the line stays lit, its "*" shows the name and
## "_" (no "*": after the words; nothing given yet: "..."). Every key is the name's meanwhile, never the game's: Screens.MenuKey
## takes any key (a key's name of one letter, or its raw number), Backspace takes one back. Return (or a click on it) ends it:
## the name is made safe for a file's name and the host hears the pick with it as pName (as a filled line's name; "do: script":
## menuPick.<id> gets it). Escape, or a pick of another line, leaves it and keeps nothing; an empty name is not told.
## The host hears dispatch "Screens.MenuNaming" with "start", "typed", "left" or "done", the item line's words, the name so far.
##   Screens.MenuTyping() / Screens.MenuTyped()   the item line being typed in, 0: none / the name so far
##   Screens.MenuNameOf(pSrc) / Screens.SetMenuName pSrc, pName   the name given in that item line / give one first (the last one)
##   Screens.SafeName(pText)                 no \ / : * ? " < > |, one space between words, at most 20, CON and the like get "_"
## THE FRAME, AND GAMES USE THESE FILES (s1-16, 15 Dec 2026). Five more lines a menu file may have (none: as before):
##   ["title"] "PAUSED  size 26"            words above the lines, in the menu's letters and colour (no size: the menu's)
##   ["hint"]  "Escape goes on  size 12"     words under the lines
##   ["box"]   "0,16,0  edge 128,255,128 2  blend 10  pad 30,14"   a box round it all: its colour, edge colour and width,
##                                           how see-through (0..100), room beside and above / under; "off" at the end: none
##   ["line back"] "0,40,0  edge 128,255,128 1  wide 220  tall 52"  a box behind each line, at least that wide and tall
##   ["lit back"]  "128,255,128  edge 128,255,128 1"   the lit line's box (with "lit color" for its words)
##   Screens.BoxParts(pValue, pKey) / Screens.BoxText(pKey, pA)   a box line as an array and back
## SNOW AND SPARKLES (s1-28, 21 Dec 2026). Two more lines, over the game and under the words (written only when on):
##   ["snow"] "235,245,255  amount 60  size 4"        how many flakes, the biggest one's size; "off" at the end: none
##   ["sparkles"] "255,240,160  amount 24  size 9  on words"   "on words": they twinkle on the words only, else everywhere
##   Screens.Effect pKind [, pValue]         while the menu shows (a console line, an overlay's item: runs: Screens.Effect "snow"):
##                                           no value: on or off; "on", "off", a number (how many), or a whole line as above. It
##                                           lasts until the menu goes or its own line changes, and is not saved
##   Screens.EffectNow(pKind)                its line now; Screens.EffectsTo pStack: another copy of this library hears
##                                           Screens.Effect instead, while that stack is there (the Maker's overlay)
##   Each kind is one graphic, "ScreensFx_snow", a point for each flake and the flake its markerPoints (the owner, 21 Dec). Python and
##   a host that paints the menu itself draw no markers: there it is lines. Screens.EffectDraw "lines" / "markers": to compare
##   Screens.FxStep                          a host that repaints anyway (a game) calls this inside its own lock screen, each frame: the
##                                           snow costs no repaint of its own. Not called for a while: our own clock goes on
##   ["shots"] "on"                          (s1-30) the game's ship aims at the mouse and shoots the words that are clicked. The library
##                                           only keeps the line; the host asks Screens.ShotsOn() and passes the place on to the game
##                                           (LIB_ig3d/ENGINE_CONTRACT.md, Game.OnMenuShot). Console: Screens.Effect "shots"
##   Screens.WordRect(pLine)                 the letters of a line that shows, on the card (its button is as wide as the widest line)
##   Screens.BurstWord pLine                 its letters fly apart and are back after kFxBurstMS
##   It takes clicks on its lines, as any graphic: a host that passes clicks on lets them through by that name, as it does for "ScreensVeil".
##   Screens.MenuFile(pName, pGame [, pRoots])   a menu file by name: GUI/Menus/<pGame>_<pName>.txt, else default_<pName>.txt,
##                                           in a Data folder, the player's own first; empty: none
##   Screens.MenuOwnMouse pOn                true: the menu's group takes the mouse itself (a game's card script under it hears no
##                                           click); Screens.MenuClick pControl picks that control's line a moment later
## A GAME'S OVERLAY (s1-31, 21 Dec 2026): a menu file over the game while it plays, under every menu: GUI/Menus/<Game>_overlay.txt, the
## player's own first (never a default_: a game without one has none). A second copy of this script draws it (the Maker has its own way).
##   Screens.OverlayFile(pGame)              the file; empty: none
##   Screens.OverlayOpen pFile, pCard, pRect, pHost, pMessage [, pAsk, pList, pPainted]    the result: empty, or why not. The host hears
##                                           a pick as from Screens.MenuHost; Screens.OverlayRuns(pLine, pId) is its console line
##   Screens.OverlayClose                    not from inside a pick: a moment later (the copy goes with it)
##   Screens.OverlayShown(), Screens.OverlayStep (in the host's repaint: snow), Screens.OverlayHold pOn (paused: the snow stands still)
##   Screens.OverlayMouse pX, pY             lights the line there; Screens.OverlayScene() what a host that paints draws under its menu
##   Screens.OverlayClick(pX, pY)            true: a line of it was there and is picked; false: the click is the game's
##   Not painted: its lines take the mouse themselves, everything else of it lets the click through to the game.
##   It wears no Fade, runs no menu script of its own and hears no keys (the game has them).
## The Game Player's pause screen is the menu file "pause" (ours: Data/GUI/Menus/default_pause.txt, as it looked before; EXIT asks
## first). A player's own Documents/Data/GUI/Menus/<Game>_pause.txt or default_pause.txt wins. No file, or a menu already on the
## card (the GAMES list): the pause screen built as before (Screens.ShowPause).
##
## OPTION PAGES (s1-17, 16 Dec 2026). "do: screen options", "do: sound options" (and "do: controls", when its file is there), or
## any item with "opens: GUI/..." show a page of their own, a file found by Screens.PageFile (the item's own, else the game's,
## else ours: GUI/Screen_Options/default_screen_options_page.txt, GUI/Sound_Options/default_sound_options_page.txt):
##   a text page (<who>_<name>_page.txt) is a menu file drawn here in place of the menu that opened it; Back, or Escape on its
##   first level, goes back to that menu, lit where it was. It wears the opening menu's look, but for the look lines it has
##   itself ("size 20" in it: its own size); its title, hint, items and script are its own. No file: the host hears the pick.
##   A box behind each line ("line back") grows to the widest line.
##   a game's own group page (<Game>_<name>_group.livecodescript) becomes a group "ScreensPage" over the hidden menu with that
##   script, told "Page.Open pRect, pHost"; keys go to it ("Page.Key pKey"; Escape closes it); it calls Screens.ClosePage.
##   Not painted in the xRay bench (a text page is).
## A line with "set: <setting>" shows the setting's value ("Full screen  < ON >", or where its "*" is). Left / Right step it,
## Return or a click steps it on; every step counts at once and is kept (LIB_CONFIG, as the ... menu's picks). Settings:
##   fullscreen, window size, music, effects, glow, glow amount, glow size, glow lines, glow wipe, glow this game
##   The arrows stop at the ends; a pick (Return, a click) goes round past the top, so the mouse alone reaches every value.
##   A click left of the value (its "<", the name) steps down, right of it (">") up (owner, 16 Dec); Screens.PickMenu pLine, pX
##   (pX: where across the card; Screens.ClickSide(pLine, pX) -1 / 1). Lines of keys show no "< >" ("Jump:   Space").
##   A menu built from outside (the Maker's redraw, another menu) closes any page over the old one.
##   any other (hiding: the Vibecode3D cull mode) is the host's: dispatch "Screens.Setting" with pKey, pStep (-1, 1; 0: only
##   asked); the result is the words shown. Not handled: "-". The host hears "Screens.SettingChanged" pKey, pWords after a step.
##   Screens.PageGame pGame                   the game whose own pages are looked for first (else the glow's game)
##   Screens.SettingsLive pOn                 false (the Maker): steps change only what shows, nothing real
##   Screens.SettingWords(pKey)               the words a setting shows now; Screens.PageDepth() 0: no page over the menu
##   Screens.MenuLook(pKey)                   a line of the menu that shows, as drawn (a page: the look it wears)
## LINES OF KEYS (s1-26, the Controls page GUI/Keybind_Editor/default_keybind_editor_page.txt): "each: control  bind: controls"
##   a line for each name the host's list gives ("control"), showing the words the host answers to "Screens.Setting"
##   "controls:<name>", 0 ("Jump   < Space, W >"). Return or a click: the line says "press a key"; the next key goes to the host,
##   "Screens.Bind" "controls:<name>", pKey (rawKeyDown's number; the result: what went wrong, empty = done); Escape keeps the
##   old. Every line is drawn again after (a key on two lines). Left / Right do nothing there; the Maker binds nothing.
##   Screens.BindRow() the row waiting for a key (0: none)
## READY-MADE SCREENS (s1-18, 20 Dec 2026): menu files in Data/GUI/Menus (default_game_over.txt, default_levels.txt ...; the list, and
## what a game answers for each, is in the MANIFEST.md there). "do: levels / characters / saved games / save as / difficulty /
## high scores / how to play / credits" opens one over the menu as an option page; <Game>_levels.txt is a game's own.
##   Screens.ReadyMenu(pName [, pGame])       one to show by itself with Screens.BuildMenu ("game_over"), in a new menu's look
##   A line with "text: yes" is only words: never lit or picked; on a page with such lines the arrows and Page keys scroll.
##   "do: back" with nothing to go back to: the host hears it ("back").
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
local sLayer, sHome      -- s1-21: the group's name ("ScreensMenu"), and this script's file (a copy made by a host has none)

-- s1-21 overlays: a host may run a second copy of this script in a stack of its own (the Menu Screen Maker's "MkOverlay").
-- That copy draws in a group of another name, and finds its folders from the file it was read from
command Screens.SetLayer pName
   put pName into sLayer
end Screens.SetLayer

function Screens.LayerName
   if sLayer is empty then return "ScreensMenu"
   return sLayer
end Screens.LayerName

command Screens.SetHome pFile
   put pFile into sHome
end Screens.SetHome

function Screens.Home
   if sHome is not empty then return sHome
   return the effective filename of me
end Screens.Home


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

-------------------------------------------------------------------- menu screens from a file (s1-03 step 1)

constant kMenuKeys = "screen,letters,anchor,font,vector style,size,style,align,line height,line width,letter spacing,color,shadow,glow,lit color,lit shadow,lit glow,fade,lines,scrollbar,picture,picture mouseover,title,title glow,title pulse,hint,box,line back,lit back,snow,sparkles,shots,item,gap"
constant kMenuEffectMax = 40
constant kMenuAnchors = "Top Left,Top Center,Top Right,Center Left,Center,Center Right,Bottom Left,Bottom Center,Bottom Right"
constant kMenuStyles = "bold,italic,underline,3d"
constant kMenuSizeMin = 6
constant kMenuSizeMax = 200
constant kMenuHeightMax = 400
constant kVectorStyles = "Plain,Wide,Tall,Dotted,Broken"
constant kMenuLineMax = 12        -- how thick a vector letter's lines can be
constant kMenuSpaceMax = 60       -- and how far apart its letters
constant kMenuLinesMax = 99       -- "lines": how many show at once (s1-07)

constant kFxKinds = "snow,sparkles"
constant kFxAll = "snow,sparkles,shots"       -- shots has no graphic: a word of the file, for the host (s1-30)
constant kFxBurstMS = 480       -- a word that was shot is in pieces this long
constant kFxPieces = 90         -- at most so many pieces
constant kFxMS = 40             -- a new drawing this often
constant kFxAmountMax = 200
local sFxMost         -- Screens.EffectMostSet (the mouse lag test); empty: kFxAmountMax
constant kFxSizeMax = 24
constant kFxFall = 70           -- the nearest flakes fall this many pixels a second

local sFx                       -- [kind] ["n"], then [i] its numbers; [kind]["for"]: what they were made for
local sFxSet, sFxOf             -- [kind] what Screens.Effect asked; [kind] the menu's own line then
local sFxLines, sFxMarks, sFxHostAt   -- "lines" asked for; true: markers are drawn; when a host last called Screens.FxStep
local sFxBurst                  -- [line] a word in pieces: ["label"], ["from"], ["color"], ["wide"], ["p"][i] its pieces
local sFxHeld                               -- s1-31: true: they stand still (the game is paused)
local sFxWait, sFxAt, sFxClock, sFxStack, sFxSeed, sFxTo

local sFonts, sMenuNotes
local sMenuNow, sMenuCard, sMenuRows, sMenuFit, sMenuLit      -- the menu on the screen: one at a time
local sMenuTarget, sMenuMsg, sMenuAsk, sMenuBack
local sMenuGrey, sMenuBackRGB       -- [line] true: what it needs is not there; the colour behind the menu as r,g,b
local sMenuTop, sMenuShow, sMenuSlots, sMenuGeo   -- s1-07: the first line that shows, how many show, their controls, where
local sMenuOrig, sMenuSrc, sMenuName, sMenuList   -- s1-08: the menu as written; [row] its item line in it, [row] the name it was
                                                  -- filled with; the host's function that answers "a line for each"
local sMenuPic, sMenuPicDir, sMenuPlayMsg, sMenuPlaying   -- s1-10: [row] its picture; where pictures are; the waiting
                                                  -- message that plays the lit line's GIF; the row whose GIF plays
local sMenuPicBytes                               -- [file] a still's bytes, read once
local sMenuByName, sMenuName0, sMenuRoots         -- "by name" is on; the menu's name; the Data folders to look in (tests)
local sMenuPicSize, sMenuPicFiles                 -- [file] the size of a still, measured once; [value] its files, found once a drawing
local sMenuPainted                                -- s1-12: true when the host paints the menu itself (xRay): the group stays hidden
local sMenuPage, sMenuTrail, sMenuConfirm, sMenuConfirmList, sMenuRect, sMenuBackArg   -- s1-13: the item line whose page shows (0: the first),
                                                  -- the pages before it ("page,top" a line), the row waiting for Yes, where
                                                  -- and on what the menu was drawn (to draw it again on another page)
local sScriptOn, sScriptNow, sScriptWhy, sScriptErrs, sScriptFor   -- sScriptFor: the menu (its name) the script in use is of
local sScriptLit                                  -- "id|name" of the item last told mouseEnter (empty: none)
constant kScriptMsgs = "menuPick,mouseEnter,mouseLeave,arrowKey"   -- the messages an item's script can have (the owner, 15 Dec)   -- s1-14: false: picks never run the menu's script (the Maker); the
                                                  -- script in use; the last mistake found; the engine's error words
local sMenuOwnMouse                               -- s1-16: true: the menu's group takes the mouse itself (the Game Player)
local sMenuDim                                    -- s1-02: true: the one line of the menu shows unlit (the mouse is not on it)
local sPulse                                      -- s1-02: the title pulse: ["inc"] ["base"] ["msg"]
local sPages              -- s1-17: [n] the menus under the page shown: ["menu"] ["lit"] ["top"] ["page"] ["trail"] ["src"] ...
local sPageGame, sSetDead, sSetPretend, sPageGroup, sPageOwn   -- the game whose pages come first; true: settings only shown (the Maker)
local sBindRow, sBindKey, sBindTime   -- s1-26: the row waiting for a key (0: none), its "kind:name", when it began
constant kBindWait = "press a key  (Escape: keep)"
local sClickDir   -- a click on a setting's line: -1 on its "<" side, 1 on its ">" side; empty: a key picked it
constant kVolumePage = "0,10,20,30,40,50,60,70,80,90,100"
constant kSettingsHere = "fullscreen,window size,music,effects,glow,glow amount,glow size,glow lines,glow wipe,glow this game"
local sMenuTyping, sMenuTyped, sMenuNames, sMenuNamesFor   -- s1-15: the item line a name is typed in (0: none), the name so far,
                                                  -- [item line] the name given, the menu (its lines) they belong to
constant kNameMax = 20      -- the longest name (the owner, 15 Dec: 20, spaces yes)
constant kNameBad = "\/:*?<>|"  -- never in a name (and quote): a name may become a file's name
constant kNameMeasure = "MMMMMMMMMMMM_"   -- the room a name line is drawn with (an average 20 letters)
constant kAskFirst = "restart,exit,main"          -- what asks "Are you sure?" first (and "save game" over a saved game; main: s1-02)
constant kPicWait = 150     -- ms a line stays lit before its GIF is loaded (holding an arrow key loads none)
constant kPicGap = 12       -- between a picture and its words

function Screens.NewMenu
   local tA, tLabel, i
   put "vector" into tA["letters"]
   put "Plain" into tA["vector style"]
   put 2 into tA["line width"]
   put 0 into tA["letter spacing"]
   put "Center" into tA["anchor"]
   put "Arial" into tA["font"]
   put 36 into tA["size"]
   put "bold" into tA["style"]
   put "center" into tA["align"]
   put "auto" into tA["height"]
   put kGreen into tA["color"]
   put "0,80,0  size 6  off" into tA["shadow"]
   put "0,200,0  size 10  off" into tA["glow"]
   put "255,240,120" into tA["lit color"]
   put "110,50,0  size 6  off" into tA["lit shadow"]
   put "255,120,0  size 10" into tA["lit glow"]
   put 0 into tA["fade"]
   put "auto" into tA["lines"]
   put "on" into tA["scrollbar"]
   put "off" into tA["picture"]
   put "off" into tA["picture mouseover"]
   -- s1-16: a title above the lines, a hint under them, a box round it all, a box behind each line (and the lit one's)
   put empty into tA["title"]
   put empty into tA["title glow"]       -- s1-02: the title's own glow; empty: the menu's
   put "off" into tA["title pulse"]      -- s1-02: on: the title's glow breathes and drifts (the keepsake's TitleGlow)
   put empty into tA["hint"]
   put "0,16,0  edge 128,255,128 2  blend 10  pad 30,14  off" into tA["box"]
   put "0,40,0  edge 128,255,128 1  wide 220  tall 52  off" into tA["line back"]
   put "128,255,128  edge 128,255,128 1  off" into tA["lit back"]
   -- s1-28: snow falling, sparkles twinkling, over the game and under the words
   put "235,245,255  amount 60  size 4  off" into tA["snow"]
   put "255,240,160  amount 24  size 9  off" into tA["sparkles"]
   put "off" into tA["shots"]
   repeat for each item tLabel in "Continue,Screen,Sound,Controls,Restart,Exit"
      add 1 to i
      put tLabel into tA["items"][i]["label"]
      put 0 into tA["items"][i]["level"]
   end repeat
   return tA
end Screens.NewMenu

-- the first of "Impact, Arial" this computer has (the engine takes any name without a word and draws another font)
function Screens.FontFor pFonts
   local tFont
   if sFonts is empty then put the fontNames into sFonts
   repeat for each item tFont in pFonts
      put word 1 to -1 of tFont into tFont
      if tFont is not empty and tFont is among the lines of sFonts then return tFont
   end repeat
   return empty
end Screens.FontFor

-- from the top of one line to the top of the next
function Screens.MenuPitch pMenu
   if pMenu["height"] is an integer then return pMenu["height"]
   return round(pMenu["size"] * 1.4)
end Screens.MenuPitch

function Screens.MenuNotes
   return sMenuNotes
end Screens.MenuNotes

command Screens.ClearMenu pCard
   put 0 into sBindRow
   put empty into sFxSet
   put empty into sFxOf
   put empty into sFx
   put empty into sFxBurst
   Screens.DropMenu pCard
   put empty into sMenuCard
   put empty into sMenuRows
   put empty into sMenuGrey
   put 0 into sMenuLit
   put empty into sMenuSrc
   put empty into sMenuName
   put 1 into sMenuTop
   put 0 into sMenuShow
   put empty into sMenuSlots
   put empty into sMenuGeo
   put 0 into sMenuPage
   put empty into sMenuTrail
   put empty into sMenuConfirm
   put 0 into sMenuTyping
   put empty into sMenuTyped
   put empty into sMenuNames
   put empty into sMenuNamesFor
   put empty into sPages
   Screens.DropPageGroup
   Screens.LitSoon
end Screens.ClearMenu

command Screens.DropMenu pCard
   local tWas
   if sMenuPlayMsg is not empty then cancel sMenuPlayMsg
   put empty into sMenuPlayMsg
   put 0 into sMenuPlaying
   Screens.FxStop
   if pCard is empty or not exists(pCard) then exit Screens.DropMenu
   if there is a group (Screens.LayerName()) of pCard then
      -- "unlock messages" would also undo the caller's lock (then the IDE hears of every button made: 30 times slower)
      put the lockMessages into tWas
      set the lockMessages to true
      delete group (Screens.LayerName()) of pCard
      set the lockMessages to tWas
   end if
end Screens.DropMenu

command Screens.BuildMenu pMenu, pCard, pRect, pBack
   local tG, tFont, tStyle, t3D, tSize, tPitch, tRows, tN, tWide, tTall, tDepth, tFree, tW, tH, tTop, tLeft, tFit, tMargin, tY, tWas, tVector, tVec, tLine, tSpace, tBox, tShow, tMeasure, tB, tX, tLitSrc, tLitName, s, d, i
   local tPicSide, tPicW0, tPicH0, tPicW, tPicH, tTextW, tTextL, tTextDy, tTextPitch, tFile
   local tTitle, tTitleSize0, tHint, tHintSize0, tBoxA, tBackA, tRoom
   put empty into sMenuNotes
   put 0 into sBindRow
   if pCard is empty or not exists(pCard) then exit Screens.BuildMenu
   -- s1-17: another menu from outside while a page is over the menu (the Maker redraws at every change): the pages go, the new
   -- menu shows from its first page (a page's own redraw, or the menu under it coming back, is this library's: sPageOwn)
   if sPageOwn is not true and the number of elements of sPages > 0 and Screens.MenuList(pMenu) is not Screens.MenuList(sMenuOrig) then
      put empty into sPages
      Screens.DropPageGroup
      put 0 into sMenuLit
      put 0 into sMenuPage
      put empty into sMenuTrail
      put empty into sMenuConfirm
      put 1 into sMenuTop
   end if
   -- s1-15: the names typed belong to the menu they were typed in; another one (or a changed one) starts with none
   if Screens.MenuList(pMenu) is not sMenuNamesFor then
      put Screens.MenuList(pMenu) into sMenuNamesFor
      put empty into sMenuNames
      put 0 into sMenuTyping
      put empty into sMenuTyped
   end if
   if sMenuTyping is an integer and sMenuTyping > 0 and Screens.ItemPart(pMenu["items"][sMenuTyping], "ask") is not "name" then put 0 into sMenuTyping
   -- the lists that fill themselves (s1-08): from here on a row is a line of the filled menu. The lit one stays the same item
   -- and name when the list around it grew or shrank
   if sMenuLit > 0 then
      put sMenuSrc[sMenuLit] into tLitSrc
      put sMenuName[sMenuLit] into tLitName
   end if
   put pMenu into sMenuOrig
   put empty into sMenuPicFiles
   if sScriptOn is not false and (pMenu["script"] is not sScriptNow or pMenu["name"] is not sScriptFor) then
      -- another menu never keeps the one before's script (its own may have a mistake)
      if pMenu["name"] is not sScriptFor then get Screens.MenuScript(empty)
      get Screens.MenuScript(pMenu["script"])
      put pMenu["name"] into sScriptFor
   end if
   put Screens.MenuFillLists(pMenu) into pMenu
   if tLitSrc is not empty then
      repeat with i = the number of elements of pMenu["items"] down to 1
         if sMenuSrc[i] is tLitSrc and (sMenuName[i] is tLitName or tN is empty) then
            put i into tN
            if sMenuName[i] is tLitName then exit repeat
         end if
      end repeat
      if tN is not empty then put tN into sMenuLit
      put empty into tN
   end if
   if the number of items of pRect is not 4 then put 0, 0, the width of pCard, the height of pCard into pRect
   put pMenu["letters"] is "vector" into tVector
   if not tVector then put Screens.FontFor(pMenu["font"]) into tFont
   if tVector then
      put pMenu["vector style"] into tVec
   else if tFont is empty then
      put "This computer has no font" && quote & pMenu["font"] & quote & ": vector letters are drawn" & return after sMenuNotes
      put true into tVector
      put "Plain" into tVec
   else if tFont is not word 1 to -1 of item 1 of pMenu["font"] then
      put "This computer has no font" && quote & item 1 of pMenu["font"] & quote & ":" && tFont && "is drawn" & return after sMenuNotes
   end if
   if tVector then put comma & pMenu["style"] after tVec
   put "3d" is among the items of pMenu["style"] into t3D
   repeat for each item i in pMenu["style"]
      if i is not "3d" then put i & comma after tStyle
   end repeat
   if tStyle is empty then
      put "plain" into tStyle
   else
      delete the last char of tStyle
   end if
   -- the lines of the page that shows (s1-13): the first page, or the indented lines of one item, with Back at the end; or the
   -- one shared "Are you sure?" page. A page whose item went (the menu was changed): the first page again
   put pRect into sMenuRect
   put pBack into sMenuBackArg
   -- "Are you sure?" belongs to the menu it was asked in: another menu (other lines) is drawn without it
   if sMenuConfirm is not empty and Screens.MenuList(sMenuOrig) is not sMenuConfirmList then put empty into sMenuConfirm
   if sMenuPage is not an integer or (sMenuPage > 0 and not Screens.MenuHasPage(sMenuPage)) then
      put 0 into sMenuPage
      put empty into sMenuTrail
   end if
   put 0 into tN
   if sMenuConfirm is empty then
      repeat with i = 1 to the number of elements of pMenu["items"]
         if not Screens.MenuOnPage(sMenuSrc[i]) then next repeat
         add 1 to tN
         put i into tRows[tN]
      end repeat
   end if
   put the number of elements of pMenu["items"] into i
   if sMenuConfirm is not empty then
      put "Are you sure?" into pMenu["items"][i + 1]["label"]
      put "ask" into pMenu["items"][i + 1]["extra"]
      put true into pMenu["items"][i + 1]["none"]
      put "No" into pMenu["items"][i + 2]["label"]
      put "no" into pMenu["items"][i + 2]["extra"]
      put "Yes" into pMenu["items"][i + 3]["label"]
      put "yes" into pMenu["items"][i + 3]["extra"]
      repeat with d = 1 to 3
         put 0 into pMenu["items"][i + d]["level"]
         add 1 to tN
         put i + d into tRows[tN]
      end repeat
   else if sMenuPage > 0 then
      put "Back" into pMenu["items"][i + 1]["label"]
      put "back" into pMenu["items"][i + 1]["extra"]
      put 0 into pMenu["items"][i + 1]["level"]
      add 1 to tN
      put i + 1 into tRows[tN]
   end if
   lock screen
   put the lockMessages into tWas
   set the lockMessages to true
   Screens.DropMenu pCard
   put empty into sMenuSlots
   put empty into sMenuGeo
   -- the group is the whole place, so a glow is never cut off at the words; placed before anything is in it
   reset the templateGroup
   create group (Screens.LayerName()) in pCard
   put it into tG
   set the uScreensLayer of tG to Screens.LayerName()
   set the margins of tG to 0
   set the rect of tG to pRect
   set the lockLoc of tG to true
   put min(item 3 of pRect - item 1 of pRect, item 4 of pRect - item 2 of pRect) div 20 into tMargin
   put item 3 of pRect - item 1 of pRect - 2 * tMargin into tW
   put item 4 of pRect - item 2 of pRect - 2 * tMargin into tH
   -- a font's words are measured on one button that goes again: a list of 300 makes no more controls than one of 10 (s1-07)
   if not tVector then
      Screens.MenuWord tG, "ScreensMenuMeasure", empty, tFont, tStyle, pMenu["align"], pMenu["color"]
      put the result into tMeasure
   end if
   Screens.ResetTemplates
   -- a picture beside every line (s1-10): its size as the file says, else the size of the first still there is
   put word 1 of pMenu["picture"] into tPicSide
   put pMenu["picture"] ends with "by name" into sMenuByName
   put pMenu["name"] into sMenuName0
   if tPicSide is not among the items of "left,right,above" then put "off" into tPicSide
   put 0 into tPicW
   put 0 into tPicH
   if tPicSide is not "off" then
      put word 2 of pMenu["picture"] into tFile
      if the number of items of tFile is 2 then
         put item 1 of tFile into tPicW0
         put item 2 of tFile into tPicH0
      else
         repeat with i = 1 to min(tN, 24)
            put line 1 of Screens.PictureFiles(Screens.RowPicture(tRows[i], pMenu, true)) into tFile
            if tFile is empty then next repeat
            put Screens.PicSize(tFile, tG) into tFile
            put item 1 of tFile into tPicW0
            put item 2 of tFile into tPicH0
            exit repeat
         end repeat
         if tPicW0 is not an integer then
            put 240 into tPicW0
            put 160 into tPicH0
         end if
      end if
   end if
   -- s1-16: the title, the hint, the box round it all, the box behind each line
   put Screens.FrameWords(pMenu["title"]) into tTitle
   put Screens.FrameSize(pMenu["title"], pMenu["size"]) into tTitleSize0
   put Screens.FrameWords(pMenu["hint"]) into tHint
   put Screens.FrameSize(pMenu["hint"], pMenu["size"]) into tHintSize0
   put Screens.BoxParts(pMenu["box"], "box") into tBoxA
   put Screens.BoxParts(pMenu["line back"], "line back") into tBackA
   -- as asked, or smaller until it fits the place. "lines auto" shows as many lines as fit and scrolls the rest; "lines 8"
   -- shows 8, smaller if 8 do not fit
   put 1 into tFit
   repeat 8 times
      put max(1, round(pMenu["size"] * tFit)) into tSize
      put max(1, round(Screens.MenuPitch(pMenu) * tFit)) into tPitch
      put 0 into tWide
      put tPitch into tTall
      put max(1, round(pMenu["line width"] * tFit)) into tLine
      put round(pMenu["letter spacing"] * tFit) into tSpace
      -- s1-16: room above and under the lines (title, hint, the box's edge) and beside them (the box)
      Screens.FrameRoom tFit, tTitle, tTitleSize0, tHint, tHintSize0, tBoxA, tBackA, tMeasure, tVector, tVec, tLine, tSpace
      put the result into tRoom
      if tBackA["on"] then put max(tPitch, tRoom["backh"] + max(2, round(6 * tFit))) into tPitch
      if tMeasure is not empty then set the textSize of tMeasure to tSize
      repeat with i = 1 to tN
         if pMenu["items"][tRows[i]]["label"] is empty then next repeat
         if tVector then
            put Screens.VectorBox(Screens.MeasureWords(pMenu["items"][tRows[i]]), tSize, tVec, tLine, tSpace) into tBox
            put max(tWide, item 1 of tBox) into tWide
            put max(tTall, item 2 of tBox) into tTall
            next repeat
         end if
         set the label of tMeasure to Screens.MeasureWords(pMenu["items"][tRows[i]])
         put max(tWide, the formattedWidth of tMeasure) into tWide
         put max(tTall, the formattedHeight of tMeasure) into tTall
      end repeat
      put tWide into tTextW
      put tPitch into tTextPitch
      -- s1-17: a box behind each line is at least as wide as the widest line (a page's "Window size  < 1280 x 720 >")
      if tBackA["on"] and tTextW + 2 * round(12 * tFit) > tRoom["backw"] then
         put tTextW + 2 * round(12 * tFit) into tRoom["backw"]
         put max(tRoom["wide"], tRoom["backw"]) into tRoom["wide"]
      end if
      if tPicSide is not "off" then
         put max(1, round(tPicW0 * tFit)) into tPicW
         put max(1, round(tPicH0 * tFit)) into tPicH
         if tPicSide is "above" then
            put tPitch + tPicH + 4 into tPitch
            put max(tWide, tPicW) into tWide
         else
            put max(tPitch, tPicH + 6) into tPitch
            put tWide + tPicW + kPicGap into tWide
         end if
      end if
      put max(tWide, tRoom["wide"]) into tWide
      if tPicSide is "off" then put tWide into tTextW
      put 0 into tDepth
      if t3D and tVector then put Screens.VectorDepth(tSize) into tDepth
      if t3D and not tVector then put Screens.MenuDepth(tSize) into tDepth
      put Screens.MenuShowing(pMenu["lines"], tN, tH - tDepth - tRoom["top"] - tRoom["bottom"], tPitch) into tShow
      put min(1, (tW - 2 * tRoom["side"]) / max(1, tWide + tDepth), (tH - tRoom["top"] - tRoom["bottom"]) / max(1, tShow * tPitch + tDepth)) into tFree
      if tFree >= 1 or tSize <= 1 then exit repeat
      put tFit * tFree * 0.99 into tFit
   end repeat
   if tMeasure is not empty then delete tMeasure
   if tFit < 1 then put "Too big for the screen: drawn at size" && tSize && "instead of" && pMenu["size"] & return after sMenuNotes
   -- where the block of lines goes
   switch
      case pMenu["anchor"] begins with "Top"
         put item 2 of pRect + tMargin + tRoom["top"] into tTop
         break
      case pMenu["anchor"] begins with "Bottom"
         put item 4 of pRect - tMargin - tRoom["bottom"] - tShow * tPitch - tDepth into tTop
         break
      default
         put item 2 of pRect + tMargin + (tH - tRoom["top"] - tShow * tPitch - tDepth - tRoom["bottom"]) div 2 + tRoom["top"] into tTop
   end switch
   switch
      case pMenu["anchor"] ends with "Left"
         put item 1 of pRect + tMargin + tRoom["side"] into tLeft
         break
      case pMenu["anchor"] ends with "Right"
         put item 3 of pRect - tMargin - tRoom["side"] - tWide - tDepth into tLeft
         break
      default
         put item 1 of pRect + tMargin + (tW - tWide - tDepth) div 2 into tLeft
   end switch
   -- the words' place in a line: beside or under its picture (s1-10); with no pictures the whole line
   put 0 into tTextL
   put 0 into tTextDy
   if tPicSide is "left" then put tPicW + kPicGap into tTextL
   if tPicSide is "above" then
      put (tWide - tTextW) div 2 into tTextL
      put tPicH + 4 into tTextDy
   else
      put (tPitch - tTextPitch) div 2 into tTextDy
   end if
   put tPicSide into sMenuGeo["picture"]
   put tPicW into sMenuGeo["picw"]
   put tPicH into sMenuGeo["pich"]
   put tTextW into sMenuGeo["textw"]
   put tTextL into sMenuGeo["textl"]
   put tTextDy into sMenuGeo["textdy"]
   put tTextPitch into sMenuGeo["textpitch"]
   put tLeft into sMenuGeo["blockleft"]
   put tWide into sMenuGeo["blockwide"]
   -- what the lines that show need to fill themselves again when the list scrolls
   put tVector into sMenuGeo["vector"]
   put tVec into sMenuGeo["vec"]
   put tSize into sMenuGeo["size"]
   put tLine into sMenuGeo["line"]
   put tSpace into sMenuGeo["space"]
   put tLeft + tTextL into sMenuGeo["left"]
   put tTop into sMenuGeo["top"]
   put tTextW into sMenuGeo["wide"]
   put tPitch into sMenuGeo["pitch"]
   put pMenu["align"] into sMenuGeo["align"]
   -- the lit item stays the lit one as long as it is there, else the nearest; the list stays where it was scrolled to,
   -- as far as the lit item lets it
   put pMenu into sMenuNow
   put pCard into sMenuCard
   put tRows into sMenuRows
   put tShow into sMenuShow
   put min(1, tFit) into sMenuFit
   Screens.MenuBehind pBack
   Screens.AskMenu
   put Screens.MenuNear(sMenuLit) into sMenuLit
   if sMenuTop is not an integer then put 1 into sMenuTop
   put max(1, min(tN - tShow + 1, sMenuTop)) into sMenuTop
   put Screens.MenuIndexOf(sMenuLit) into i
   if i > 0 and i < sMenuTop then put i into sMenuTop
   if i > 0 and i > sMenuTop + tShow - 1 then put i - tShow + 1 into sMenuTop
   -- s1-16: the box round it all, then a box behind each line that shows, then the title and the hint
   Screens.FrameMake tG, tLeft, tTop, tWide, tDepth, tShow, tPitch, tRoom, tBoxA, tBackA, tTitle, tHint, tFont, tStyle, pMenu, tVector, tVec, tLine, tSpace
   Screens.FxMake tG
   -- one set of controls for each line that shows (named after the item it shows, renamed when the list scrolls).
   -- 3D: the same words again behind, darker, a step down and right each (deepest first: all under the items)
   if t3D and not tVector then
      repeat with d = tDepth down to 1
         repeat with s = 1 to tShow
            Screens.MenuWord tG, "ScreensMenuBack_s" & s & "_" & d, empty, tFont, tStyle, pMenu["align"], Screens.Darker(pMenu["color"])
            put the result into tB
            put tB into sMenuSlots[s]["back"][d]
            set the textSize of tB to tSize
            put tTop + (s - 1) * tPitch + tTextDy + (tTextPitch - tTall) div 2 + d into tY
            set the rect of tB to tLeft + tTextL + d, tY, tLeft + tTextL + tTextW + d, tY + tTall
         end repeat
      end repeat
   end if
   -- an image for each line that shows, under its words (s1-10). A line with no picture keeps it, empty: it holds the space
   -- (the owner, 14 Dec: no image is no problem)
   if tPicSide is not "off" then
      repeat with s = 1 to tShow
         put tTop + (s - 1) * tPitch into tY
         put tLeft into tX
         if tPicSide is "right" then put tLeft + tTextW + kPicGap into tX
         if tPicSide is "above" then put tLeft + (tWide - tPicW) div 2 into tX
         if tPicSide is not "above" then add (tPitch - tPicH) div 2 to tY
         reset the templateImage
         set the traversalOn of the templateImage to false
         set the lockLoc of the templateImage to true
         -- a size other than the pictures' own is scaled smoothly (our thin lines grey a little: the small copies are made
         -- at the size they are shown, 240 x 160)
         set the resizeQuality of the templateImage to "good"
         create image ("ScreensMenuPic_s" & s) in tG
         set the rect of it to tX, tY, tX + tPicW, tY + tPicH
         put the long id of it into sMenuSlots[s]["pic"]
         reset the templateImage
      end repeat
   end if
   -- every item as wide as the widest, so align shows; as tall as its letters even when the lines are closer
   repeat with s = 1 to tShow
      Screens.MenuWord tG, "ScreensMenu_s" & s, empty, tFont, tStyle, pMenu["align"], pMenu["color"]
      put the result into tB
      put tB into sMenuSlots[s]["front"]
      if not tVector then set the textSize of tB to tSize
      put tTop + (s - 1) * tPitch + tTextDy + (tTextPitch - tTall) div 2 into tY
      set the rect of tB to tLeft + tTextL, tY, tLeft + tTextL + tTextW, tY + tTall
      if not tVector then next repeat
      -- the letters are lines, under the button that takes the mouse (an unfilled graphic feels it on its lines only). The
      -- button keeps the words, unseen
      set the showName of tB to false
      if t3D then
         Screens.VectorLines tG, "ScreensMenuBack_s" & s, empty, Screens.VectorLine(tVec, tLine), "ScreensMenu_s" & s
         put the long id of graphic ("ScreensMenuBack_s" & s) of tG into sMenuSlots[s]["vback"]
      end if
      Screens.VectorLines tG, "ScreensMenuLines_s" & s, empty, Screens.VectorLine(tVec, tLine), "ScreensMenu_s" & s
      put the long id of graphic ("ScreensMenuLines_s" & s) of tG into sMenuSlots[s]["lines"]
   end repeat
   Screens.ResetTemplates
   if tVector then
      put empty into tB
      repeat with i = 1 to tN
         put Screens.VectorMissing(pMenu["items"][tRows[i]]["label"]) after tB
      end repeat
      if tB is not empty then put "No vector shape for" && tB & ": a box is drawn" & return after sMenuNotes
   end if
   -- the thin bar beside a list that is longer than what shows (above the veil, which goes first in the group); "scrollbar off":
   -- none, the keys and the wheel still scroll
   if tShow < tN and pMenu["scrollbar"] is not "off" then
      put min(item 3 of pRect - 8, tLeft + tWide + tDepth + max(8, tMargin div 2)) into tX
      reset the templateGraphic
      set the style of the templateGraphic to "rectangle"
      set the filled of the templateGraphic to true
      set the opaque of the templateGraphic to true
      set the lineSize of the templateGraphic to 0
      set the traversalOn of the templateGraphic to false
      set the backgroundColor of the templateGraphic to Screens.Darker(pMenu["color"])
      create graphic "ScreensBar" in tG
      set the rect of it to tX - 1, tTop, tX + 2, tTop + tShow * tPitch
      put the long id of it into sMenuGeo["bar"]
      set the backgroundColor of the templateGraphic to pMenu["color"]
      create graphic "ScreensBarThumb" in tG
      put the long id of it into sMenuGeo["thumb"]
      set the toolTip of sMenuGeo["bar"] to "Click or drag: this part of the list"
      set the toolTip of sMenuGeo["thumb"] to "Drag: scrolls the list"
      reset the templateGraphic
   end if
   Screens.MenuFill
   Screens.MenuVeil
   Screens.FxStart
   -- a host that paints the menu itself (s1-12, xRay) keeps the controls as its plan: where things are, what is lit
   if sMenuPainted is true then set the visible of tG to false
   -- s1-16: a host whose card has a game's script under the menu: the group keeps the mouse to itself
   if sMenuOwnMouse is true then set the script of tG to "on mouseDown" & cr & "end mouseDown" & cr & \
         "on mouseUp pButton" & cr & "   if pButton is 1 then Screens.MenuClick the long id of the target" & cr & "end mouseUp" & cr & \
         "on mouseMove" & cr & "   Screens.MenuHover the long id of the target" & cr & "end mouseMove"
   if sMenuOwnMouse is "lines" then set the script of tG to Screens.LinesMouse()
   -- s1-02: one line alone shows lit only under the mouse; the title's pulse
   put false into sMenuDim
   if sMenuLit > 0 and Screens.MenuAlone() then
      put true into sMenuDim
      Screens.MenuDress sMenuLit, false
   end if
   Screens.PulseStart
   set the lockMessages to tWas
   unlock screen
   Screens.LitSoon
end Screens.BuildMenu

-- s1-02: true when one line only of the page can be lit
function Screens.MenuAlone
   local i, tN
   put 0 into tN
   repeat with i = 1 to the number of lines of Screens.MenuPageLines()
      if Screens.MenuCanLight(i) then add 1 to tN
      if tN > 1 then return false
   end repeat
   return tN is 1
end Screens.MenuAlone

-- s1-02: the one line lit again (a key, the mouse on it)
command Screens.MenuUndim
   if sMenuDim is not true then exit Screens.MenuUndim
   put false into sMenuDim
   if sMenuLit > 0 then Screens.MenuDress sMenuLit, true
end Screens.MenuUndim

function Screens.MenuDimmed
   return sMenuDim is true
end Screens.MenuDimmed

-- s1-02 (the owner, 21 Dec): the keepsake title's glow, alive. Its TitleGlow, every 100 ms: the size two up or down between 22 and
-- 35, the colour a few steps the same way (kept within 40 of the file's colour, so it never wanders off)
command Screens.PulseStart
   if sPulse["msg"] is not empty then cancel sPulse["msg"]
   put empty into sPulse["msg"]
   if sMenuNow["title pulse"] is not "on" then exit Screens.PulseStart
   put 2 into sPulse["inc"]
   put Screens.RGB(Screens.MenuPart(Screens.FrameGlow("ScreensTitle", sMenuNow), "color")) into sPulse["base"]
   send "Screens.TitlePulse" to me in 100 milliseconds
   put the result into sPulse["msg"]
end Screens.PulseStart

command Screens.TitlePulse
   local tC, tA, tRGB, i, tV
   put empty into sPulse["msg"]
   if not Screens.MenuShown() or sMenuNow["title pulse"] is not "on" then exit Screens.TitlePulse
   put Screens.TitleControl() into tC
   if tC is empty then exit Screens.TitlePulse
   put the outerGlow of tC into tA
   if tA["size"] is not a number then exit Screens.TitlePulse
   add sPulse["inc"] to tA["size"]
   if tA["size"] > 35 then put -2 into sPulse["inc"]
   if tA["size"] < 22 then put 2 into sPulse["inc"]
   put Screens.RGB(tA["color"]) into tRGB
   repeat with i = 1 to 3
      put item i of tRGB + random(4) * sPulse["inc"] into tV
      put max(0, item i of sPulse["base"] - 40, min(255, item i of sPulse["base"] + 40, tV)) into item i of tRGB
   end repeat
   put tRGB into tA["color"]
   set the outerGlow of tC to tA
   send "Screens.TitlePulse" to me in 100 milliseconds
   put the result into sPulse["msg"]
end Screens.TitlePulse

-- the title's words (a button, or a graphic in vector letters); empty: none
function Screens.TitleControl
   local tG
   if sMenuCard is empty or there is not a group (Screens.LayerName()) of sMenuCard then return empty
   put the long id of group (Screens.LayerName()) of sMenuCard into tG
   if there is a button "ScreensTitle" of tG then return the long id of button "ScreensTitle" of tG
   if there is a graphic "ScreensTitle" of tG then return the long id of graphic "ScreensTitle" of tG
   return empty
end Screens.TitleControl

-- s1-31: an overlay over a game that plays: only its lines take the mouse, what lies between them (snow, a box) is the game's
function Screens.LinesMouse
   local tOut
   put "function Layer.Line" & cr & "   dispatch function `Screens.MenuMouseLine` to stack `" & the short name of me & "` with the long id of the target" & cr & \
         "   put the result into sLine" & cr & "   dispatch function `Screens.MenuCanLight` to stack `" & the short name of me & "` with sLine" & cr & \
         "   return the result is true" & cr & "end Layer.Line" & cr into tOut
   put "local sLine" & cr before tOut
   put "on mouseDown pB" & cr & "   if pB is 1 and Layer.Line() then exit mouseDown" & cr & "   pass mouseDown" & cr & "end mouseDown" & cr after tOut
   put "on mouseUp pB" & cr & "   if pB is not 1 or not Layer.Line() then pass mouseUp" & cr & \
         "   dispatch `Screens.PickMenu` to stack `" & the short name of me & "` with sLine, the mouseH" & cr & "end mouseUp" after tOut
   replace "`" with quote in tOut
   return tOut
end Screens.LinesMouse

-------------------------------------------------------------------- long lists scroll (s1-07)
-- Only the lines that show have controls. A scroll gives each of them the item it shows now: its name, words or lines, look.

-- how many lines show: "lines 8" (or all, when there are fewer), "auto": as many as fit in pHeight
function Screens.MenuShowing pLines, pCount, pHeight, pPitch
   if pCount < 1 then return 0
   if pLines is an integer and pLines > 0 then return min(pCount, pLines)
   return min(pCount, max(1, pHeight div max(1, pPitch)))
end Screens.MenuShowing

-- the place of the first line that shows, counted in the page's lines (1 = the top of the list)
function Screens.MenuTop
   if not Screens.MenuShown() then return 0
   return sMenuTop
end Screens.MenuTop

-- how many lines show
function Screens.MenuRows
   if not Screens.MenuShown() then return 0
   return sMenuShow
end Screens.MenuRows

-- pLine's place in the page's lines; 0: not on this page
function Screens.MenuIndexOf pLine
   local i
   repeat with i = 1 to the number of elements of sMenuRows
      if sMenuRows[i] is pLine then return i
   end repeat
   return 0
end Screens.MenuIndexOf

function Screens.MenuInView pLine
   local tAt
   if not Screens.MenuShown() then return false
   put Screens.MenuIndexOf(pLine) into tAt
   return tAt >= sMenuTop and tAt > 0 and tAt < sMenuTop + sMenuShow
end Screens.MenuInView

-- every line that shows, from sMenuTop: the item, its words or lines, its look; then the bar
command Screens.MenuFill
   local s
   lock screen
   repeat with s = 1 to sMenuShow
      Screens.MenuFillSlot s
   end repeat
   repeat with s = 1 to sMenuShow
      Screens.MenuDress sMenuRows[sMenuTop + s - 1], sMenuRows[sMenuTop + s - 1] is sMenuLit
   end repeat
   Screens.MenuBarShow
   if sMenuPlaying > 0 and Screens.MenuSlotOf(sMenuPlaying) is 0 then put 0 into sMenuPlaying
   Screens.MenuPlaySoon
   unlock screen
end Screens.MenuFill

command Screens.MenuFillSlot pSlot
   local tRow, tLabel, tB, tBox, tAt, tY, tOn, d
   put sMenuRows[sMenuTop + pSlot - 1] into tRow
   put sMenuNow["items"][tRow]["label"] into tLabel
   put tLabel is not empty into tOn
   -- s1-16: the box behind the line (none behind a grey line that is never lit, as "Are you sure?")
   put sMenuSlots[pSlot]["box"] into tB
   if tB is not empty then
      set the name of tB to "ScreensMenuBox_" & tRow
      set the uScreensLine of tB to tRow
      set the visible of tB to tOn and sMenuNow["items"][tRow]["none"] is not true and not Screens.MenuIsText(tRow)
   end if
   put sMenuSlots[pSlot]["front"] into tB
   set the name of tB to "ScreensMenu_" & tRow
   set the uScreensLine of tB to tRow
   set the label of tB to tLabel
   set the visible of tB to tOn
   -- s1-30: the slot's last word may have been in pieces
   if sMenuGeo["vector"] is not true and the showName of tB is false then set the showName of tB to true
   repeat for each key d in sMenuSlots[pSlot]["back"]
      put sMenuSlots[pSlot]["back"][d] into tB
      set the name of tB to "ScreensMenuBack_" & tRow & "_" & d
      set the uScreensLine of tB to tRow
      set the label of tB to tLabel
      set the visible of tB to tOn
      if the showName of tB is false then set the showName of tB to true
   end repeat
   Screens.MenuFillPic pSlot, tRow, tOn
   if not sMenuGeo["vector"] then exit Screens.MenuFillSlot
   if tOn then
      put Screens.VectorWord(tLabel, sMenuGeo["size"], sMenuGeo["vec"], sMenuGeo["line"], sMenuGeo["space"]) into tBox
      put sMenuGeo["left"] into tAt
      if sMenuGeo["align"] is "center" then put sMenuGeo["left"] + (sMenuGeo["wide"] - tBox["width"]) div 2 into tAt
      if sMenuGeo["align"] is "right" then put sMenuGeo["left"] + sMenuGeo["wide"] - tBox["width"] into tAt
      put sMenuGeo["top"] + (pSlot - 1) * sMenuGeo["pitch"] + sMenuGeo["textdy"] + (sMenuGeo["textpitch"] - tBox["height"]) div 2 into tY
   end if
   put sMenuSlots[pSlot]["lines"] into tB
   set the name of tB to "ScreensMenuLines_" & tRow
   set the uScreensLine of tB to tRow
   if tOn then set the points of tB to Screens.VectorAt(tBox["front"], tAt, tY)
   set the visible of tB to tOn
   put sMenuSlots[pSlot]["vback"] into tB
   if tB is empty then exit Screens.MenuFillSlot
   set the name of tB to "ScreensMenuBack_" & tRow
   set the uScreensLine of tB to tRow
   if tOn then set the points of tB to Screens.VectorAt(tBox["back"], tAt, tY)
   set the visible of tB to tOn
end Screens.MenuFillSlot

-------------------------------------------------------------------- pictures beside the lines (s1-10)
-- Each line that shows has an image (empty when the line has no picture). A line shows its still; the lit one plays its GIF once it has stayed
-- lit kPicWait ms (measured 14 Dec: a small GIF 1 to 65 ms to load, as the engine unpacks every picture; 8 stills on a
-- scroll step 1 ms with no window, a still 3 to 4 ms in OXT-Beyond on Windows). Read as bytes, see Screens.MenuSetPic.

command Screens.MenuPictures pFolder
   put pFolder into sMenuPicDir
   replace "\" with "/" in sMenuPicDir
   if sMenuPicDir is not empty and the last char of sMenuPicDir is not "/" then put "/" after sMenuPicDir
   put empty into sMenuPicFiles
end Screens.MenuPictures

-- "DotMaze" (in the host's folder), "DotMaze.gif", a full path: its still and its GIF as two lines, either empty when not there.
-- The still is the .png of the same name; a GIF without one is its own still (held on its first picture)
function Screens.PictureFiles pValue
   local tKey, tBase, tStill, tGif
   put word 1 to -1 of pValue into pValue
   if pValue is empty then return empty
   put pValue into tKey
   if sMenuPicFiles[tKey] is not empty then return sMenuPicFiles[tKey]
   replace "\" with "/" in pValue
   if char 1 of pValue is not "/" and char 2 of pValue is not ":" then put sMenuPicDir & pValue into pValue
   if pValue ends with ".png" or pValue ends with ".jpg" then
      if there is a file pValue then
         put pValue into tStill
      end if
   else
      put pValue into tBase
      if pValue ends with ".gif" then put char 1 to -5 of pValue into tBase
      if there is a file (tBase & ".gif") then put tBase & ".gif" into tGif
      if there is a file (tBase & ".png") then put tBase & ".png" into tStill
      if tStill is empty then put tGif into tStill
   end if
   put tStill & return & tGif into sMenuPicFiles[tKey]
   return sMenuPicFiles[tKey]
end Screens.PictureFiles

-- a row's picture: its own (a "picture:" column, a filled list's picture), else one found by its words (by name)
function Screens.RowPicture pRow, pMenu, pNoDefault
   local tLabel
   if sMenuPic[pRow] is not empty then return sMenuPic[pRow]
   if sMenuByName is not true then return empty
   if pMenu is empty then put sMenuNow into pMenu
   put pMenu["items"][pRow]["label"] into tLabel
   if tLabel is empty then return empty
   return Screens.PictureByName(sMenuName0, tLabel, pNoDefault)
end Screens.RowPicture

command Screens.MenuDataRoots pRoots
   put pRoots into sMenuRoots
   put empty into sMenuPicFiles
end Screens.MenuDataRoots

-- GUI/Menus/<menu>/<line> or Images/GUI/<menu>_<line> (.png or .gif) in a Data folder, the player's own first: that path
-- without its extension, found once a drawing; empty: none
function Screens.PictureByName pMenu, pLine, pNoDefault
   local tKey, tRoots, tRoot, tName, tTry, tC, tPlaces
   put "byname:" & pMenu & "/" & pLine & "/" & (pNoDefault is true) into tKey
   if sMenuPicFiles[tKey] is not empty then
      if sMenuPicFiles[tKey] is "none" then return empty
      return sMenuPicFiles[tKey]
   end if
   put "none" into sMenuPicFiles[tKey]
   repeat for each char tC in "\/:*?" & quote & "<>|"
      replace tC with empty in pLine
      replace tC with empty in pMenu
   end repeat
   put word 1 to -1 of pLine into pLine
   if pLine is empty then return empty
   put sMenuRoots into tRoots
   if tRoots is empty then put Screens.DataRoots() into tRoots
   -- the menu's own pictures in every Data folder first, then the defaults: one for the line's words, then the one for all
   -- (a menu not saved yet has no name: only the defaults)
   if pMenu is not empty then put "/GUI/Menus/" & pMenu & "/<line>" & return & "/Images/GUI/" & pMenu & "_<line>" & return into tPlaces
   if pNoDefault is not true then put "/Images/GUI/Default/<line>" & return & "/Images/GUI/Default" after tPlaces
   repeat for each line tTry in tPlaces
      repeat for each line tRoot in tRoots
         put pLine into tName
         repeat 2 times
            get tTry
            replace "<line>" with tName in it
            if there is a file (tRoot & it & ".png") or there is a file (tRoot & it & ".gif") then
               put tRoot & it into sMenuPicFiles[tKey]
               return sMenuPicFiles[tKey]
            end if
            if tName contains space and tTry contains "<line>" then
               replace space with "_" in tName
            else
               exit repeat
            end if
         end repeat
      end repeat
   end repeat
   return empty
end Screens.PictureByName

-- a still's own width,height (measured once, on an image that goes again)
function Screens.PicSize pFile, pGroup
   local tWas
   if sMenuPicSize[pFile] is not empty then return sMenuPicSize[pFile]
   put the lockMessages into tWas
   set the lockMessages to true
   reset the templateImage
   create image "ScreensMenuMeasurePic" in pGroup
   set the text of it to url ("binfile:" & pFile)
   put the formattedWidth of it, the formattedHeight of it into sMenuPicSize[pFile]
   delete it
   set the lockMessages to tWas
   if item 1 of sMenuPicSize[pFile] < 1 then put 240, 160 into sMenuPicSize[pFile]
   return sMenuPicSize[pFile]
end Screens.PicSize

-- the slot (1 = the top line that shows) a row is in; 0: not showing
function Screens.MenuSlotOf pRow
   local i
   put Screens.MenuIndexOf(pRow) into i
   if i < 1 or i < sMenuTop or i >= sMenuTop + sMenuShow then return 0
   return i - sMenuTop + 1
end Screens.MenuSlotOf

-- the picture of the row a slot shows now: its still, or nothing (the image stays, empty); a playing GIF is left playing
command Screens.MenuFillPic pSlot, pRow, pOn
   local tP, tFiles
   put sMenuSlots[pSlot]["pic"] into tP
   if tP is empty then exit Screens.MenuFillPic
   if pOn then put Screens.PictureFiles(Screens.RowPicture(pRow)) into tFiles
   set the name of tP to "ScreensMenuPic_" & pRow
   set the uScreensLine of tP to pRow
   if line 1 of tFiles is empty then
      Screens.MenuSetPic tP, empty
      set the visible of tP to pOn
      if pRow is sMenuPlaying then put 0 into sMenuPlaying
      exit Screens.MenuFillPic
   end if
   if sMenuGrey[pRow] is true then
      set the blendLevel of tP to 60
   else
      set the blendLevel of tP to 0
   end if
   if pRow is sMenuPlaying and the uScreensFile of tP is line 2 of tFiles then
      set the visible of tP to true
      exit Screens.MenuFillPic
   end if
   if pRow is sMenuPlaying then put 0 into sMenuPlaying
   Screens.MenuSetPic tP, line 1 of tFiles
   set the repeatCount of tP to 0
   set the currentFrame of tP to 1
   set the visible of tP to true
end Screens.MenuFillPic

-- a file into an image, unless it is there already. Its bytes are read and put in: measured 14 Dec in OXT-Beyond on Windows,
-- from \\wsl$: "set the filename" 1.7 to 14 s for a small GIF (the engine reads it in small pieces), this way 6 to 65 ms
-- A still's bytes are kept once read (all 71 of ours: 0.5 MB), so a scroll reads nothing; a GIF is read each time it is lit
command Screens.MenuSetPic pImage, pFile
   if the uScreensFile of pImage is pFile then exit Screens.MenuSetPic
   if sMenuPainted is true then
      -- the host paints the picture from the file itself (s1-12): nothing is read here
      set the uScreensFile of pImage to pFile
      exit Screens.MenuSetPic
   end if
   if pFile is empty then
      set the text of pImage to empty
   else if pFile ends with ".gif" then
      set the text of pImage to url ("binfile:" & pFile)
   else
      if sMenuPicBytes[pFile] is empty then put url ("binfile:" & pFile) into sMenuPicBytes[pFile]
      set the text of pImage to sMenuPicBytes[pFile]
   end if
   set the uScreensFile of pImage to pFile
end Screens.MenuSetPic

-- the lit line's GIF in a moment; the one playing before goes back to its still
command Screens.MenuPlaySoon
   if sMenuPlayMsg is not empty then cancel sMenuPlayMsg
   put empty into sMenuPlayMsg
   if sMenuPlaying > 0 and sMenuPlaying is sMenuLit then exit Screens.MenuPlaySoon
   Screens.MenuStopPlay
   if sMenuGeo["picture"] is empty or sMenuGeo["picture"] is "off" or sMenuLit < 1 then exit Screens.MenuPlaySoon
   send "Screens.MenuPlayLit" to me in kPicWait milliseconds
   put the result into sMenuPlayMsg
end Screens.MenuPlaySoon

command Screens.MenuStopPlay
   local tSlot, tRow
   if sMenuPlaying < 1 then exit Screens.MenuStopPlay
   put sMenuPlaying into tRow
   put 0 into sMenuPlaying
   put Screens.MenuSlotOf(tRow) into tSlot
   if tSlot > 0 then Screens.MenuFillPic tSlot, tRow, sMenuNow["items"][tRow]["label"] is not empty
end Screens.MenuStopPlay

-- now: the lit line's GIF plays (a grey line's does not)
command Screens.MenuPlayLit
   local tSlot, tP, tFile
   put empty into sMenuPlayMsg
   if not Screens.MenuShown() or sMenuLit < 1 or sMenuGrey[sMenuLit] is true then exit Screens.MenuPlayLit
   if sMenuPlaying is sMenuLit then exit Screens.MenuPlayLit
   Screens.MenuStopPlay
   put Screens.MenuSlotOf(sMenuLit) into tSlot
   if tSlot < 1 then exit Screens.MenuPlayLit
   put sMenuSlots[tSlot]["pic"] into tP
   if tP is empty or not exists(tP) then exit Screens.MenuPlayLit
   put line 2 of Screens.PictureFiles(Screens.RowPicture(sMenuLit)) into tFile
   if tFile is empty then exit Screens.MenuPlayLit
   Screens.MenuSetPic tP, tFile
   set the repeatCount of tP to -1
   put sMenuLit into sMenuPlaying
end Screens.MenuPlayLit

function Screens.MenuPlaying
   if not Screens.MenuShown() then return 0
   return sMenuPlaying + 0
end Screens.MenuPlaying

-- the bar's thumb: as long as the part that shows, where it is
command Screens.MenuBarShow
   local tR, tLen, tMax, tY
   if sMenuGeo["thumb"] is empty or not exists(sMenuGeo["thumb"]) then exit Screens.MenuBarShow
   put the rect of sMenuGeo["bar"] into tR
   put max(12, round((item 4 of tR - item 2 of tR) * sMenuShow / max(1, the number of elements of sMenuRows))) into tLen
   put max(1, the number of elements of sMenuRows - sMenuShow) into tMax
   put item 2 of tR + round((item 4 of tR - item 2 of tR - tLen) * (sMenuTop - 1) / tMax) into tY
   set the rect of sMenuGeo["thumb"] to item 1 of tR - 2, tY, item 3 of tR + 2, tY + tLen
end Screens.MenuBarShow

-- the first line that shows becomes pTop (kept inside the list). Safe in a line's own message: nothing is made or deleted
command Screens.MenuScrollTo pTop
   local tWas
   if not Screens.MenuShown() or sMenuShow < 1 or pTop is not a number then exit Screens.MenuScrollTo
   put max(1, min(the number of elements of sMenuRows - sMenuShow + 1, round(pTop))) into pTop
   if pTop is sMenuTop then exit Screens.MenuScrollTo
   put pTop into sMenuTop
   put the lockMessages into tWas
   set the lockMessages to true
   Screens.MenuFill
   set the lockMessages to tWas
end Screens.MenuScrollTo

-- the least scroll that shows pLine. The first item the arrows can stop on also shows what is above it (a grey Continue
-- at the top), as far as pLine stays in view; the last one what is below it
command Screens.MenuIntoView pLine
   local tAt, tCount, tOther, i
   if not Screens.MenuShown() then exit Screens.MenuIntoView
   put Screens.MenuIndexOf(pLine) into tAt
   if tAt is 0 then exit Screens.MenuIntoView
   put the number of elements of sMenuRows into tCount
   if tAt < sMenuTop then Screens.MenuScrollTo tAt
   if tAt > sMenuTop + sMenuShow - 1 then Screens.MenuScrollTo tAt - sMenuShow + 1
   if sMenuTop > 1 and tAt <= sMenuShow then
      put false into tOther
      repeat with i = 1 to tAt - 1
         if Screens.MenuCanLight(sMenuRows[i]) then put true into tOther
      end repeat
      if not tOther then Screens.MenuScrollTo 1
   end if
   if sMenuTop < tCount - sMenuShow + 1 and tAt >= tCount - sMenuShow + 1 then
      put false into tOther
      repeat with i = tAt + 1 to tCount
         if Screens.MenuCanLight(sMenuRows[i]) then put true into tOther
      end repeat
      if not tOther then Screens.MenuScrollTo tCount - sMenuShow + 1
   end if
end Screens.MenuIntoView

-- the wheel: the list moves pBy lines; a lit item that would leave comes along (the nearest the arrows can stop on). A window of
-- only grey lines and gaps leaves it where it was
command Screens.MenuScroll pBy
   local tAt, tBest, tFar, i
   if not Screens.MenuShown() then exit Screens.MenuScroll
   Screens.MenuScrollTo sMenuTop + pBy
   if sMenuLit is 0 or Screens.MenuInView(sMenuLit) then exit Screens.MenuScroll
   put Screens.MenuIndexOf(sMenuLit) into tAt
   repeat with i = sMenuTop to sMenuTop + sMenuShow - 1
      if not Screens.MenuCanLight(sMenuRows[i]) then next repeat
      if tBest is empty or abs(i - tAt) < tFar then
         put i into tBest
         put abs(i - tAt) into tFar
      end if
   end repeat
   if tBest is not empty then Screens.LightMenu sMenuRows[tBest]
end Screens.MenuScroll

-- a click or drag on the bar at pY: that part of the list shows
command Screens.MenuBarAt pY
   local tR, tLen, tMax
   if sMenuGeo["bar"] is empty or not exists(sMenuGeo["bar"]) then exit Screens.MenuBarAt
   put the rect of sMenuGeo["bar"] into tR
   put the height of sMenuGeo["thumb"] into tLen
   put the number of elements of sMenuRows - sMenuShow into tMax
   Screens.MenuScroll round((pY - item 2 of tR - tLen / 2) / max(1, item 4 of tR - item 2 of tR - tLen) * tMax) + 1 - sMenuTop
end Screens.MenuBarAt

-- Page Up / Down: a page less one further (pDir -1 or 1), or the nearest there the arrows can stop on
function Screens.MenuPage pDir
   local tAt, i
   put Screens.MenuIndexOf(sMenuLit) + pDir * max(1, sMenuShow - 1) into tAt
   put max(1, min(the number of elements of sMenuRows, tAt)) into tAt
   repeat with i = tAt to Screens.MenuIndexOf(sMenuLit) step - pDir
      if Screens.MenuCanLight(sMenuRows[i]) then return sMenuRows[i]
   end repeat
   return Screens.MenuNext(sMenuLit, pDir)
end Screens.MenuPage

-------------------------------------------------------------------- the veil between the game and the menu (s1-24, the owner's idea)

-- pValue 0..100; pBack empty: the colour it had. Touches nothing but the veil
command Screens.FadeMenu pValue, pBack
   local tLine
   if not Screens.MenuShown() then exit Screens.FadeMenu
   put Screens.MenuCheck("fade", pValue) into pValue
   if pValue is empty then exit Screens.FadeMenu
   put pValue into sMenuNow["fade"]
   if pBack is not empty and pBack is not sMenuBack then
      Screens.MenuBehind pBack
      -- grey is made from the colour behind it
      repeat for each key tLine in sMenuGrey
         Screens.MenuDress tLine, false
      end repeat
   end if
   Screens.MenuVeil
end Screens.FadeMenu

command Screens.MenuBehind pBack
   local tColor, tPixel
   put pBack into sMenuBack
   put pBack into tColor
   if tColor is not a color then put the effective backgroundColor of sMenuCard into tColor
   if tColor is not a color then put "0,0,0" into tColor
   -- a colour may be a name ("black"): its number tells
   reset the templateGraphic
   set the backgroundColor of the templateGraphic to tColor
   put the backgroundPixel of the templateGraphic into tPixel
   reset the templateGraphic
   put (tPixel div 65536 mod 256) & comma & (tPixel div 256 mod 256) & comma & (tPixel mod 256) into sMenuBackRGB
end Screens.MenuBehind

-- one graphic as big as the menu's place, the first thing in its group: over the game, under the words. It has the colour behind
-- it: black multiplies (the game goes dark), white screens (it goes light). With any other colour those two never end at the colour
-- itself, so there it is plain ink (the owner, 14 Dec)
command Screens.MenuVeil
   local tG, tV, tBack, tPixel, tSum, tWas, tLayers
   put the long id of group (Screens.LayerName()) of sMenuCard into tG
   put the lockMessages into tWas
   lock screen
   set the lockMessages to true
   if sMenuNow["fade"] is not an integer or sMenuNow["fade"] <= 0 then
      if there is a graphic "ScreensVeil" of tG then delete graphic "ScreensVeil" of tG
      set the lockMessages to tWas
      unlock screen
      exit Screens.MenuVeil
   end if
   if there is not a graphic "ScreensVeil" of tG then
      reset the templateGraphic
      set the style of the templateGraphic to "rectangle"
      set the filled of the templateGraphic to true
      set the lineSize of the templateGraphic to 0
      set the traversalOn of the templateGraphic to false
      create graphic "ScreensVeil" in tG
      reset the templateGraphic
      put the relayerGroupedControls into tLayers
      set the relayerGroupedControls to true
      set the layer of graphic "ScreensVeil" of tG to the layer of tG + 1
      set the relayerGroupedControls to tLayers
   end if
   put the long id of graphic "ScreensVeil" of tG into tV
   put sMenuBack into tBack
   if tBack is not a color then put the effective backgroundColor of sMenuCard into tBack
   if tBack is not a color then put "0,0,0" into tBack
   set the rect of tV to the rect of tG
   set the backgroundColor of tV to tBack
   -- a colour may be a name ("black"): its number tells
   put the backgroundPixel of tV into tPixel
   put (tPixel mod 256) + (tPixel div 256 mod 256) + (tPixel div 65536 mod 256) into tSum
   switch tSum
      case 0
         set the ink of tV to "blendMultiply"
         break
      case 765
         set the ink of tV to "blendScreen"
         break
      default
         set the ink of tV to "srcCopy"
   end switch
   set the blendLevel of tV to 100 - sMenuNow["fade"]
   set the lockMessages to tWas
   unlock screen
end Screens.MenuVeil

-------------------------------------------------------------------- snow and sparkles (s1-28)
-- The numbers live in sFx and outlast a redraw of the menu (BuildMenu makes the graphics anew at every change). Moved by the
-- clock, not by the frame: a slow computer sees the same snow. Chance has its own row of numbers: a game's random numbers
-- (and a recording that counts on them) stay as they were.

-- a line as we keep it ("235,245,255  amount 60  size 4"), empty when it makes no sense. In any order; what is not there is as a
-- new menu has it
function Screens.FxText pKind, pValue
   local tStart, tColor, tAmount, tSize, tOn, tWords, tItem, tNext
   put word 1 to -1 of Screens.OneSpace(pValue) into pValue
   if pValue is empty or pKind is not among the items of kFxAll then return empty
   if pKind is "shots" then
      put toLower(pValue) into pValue
      if pValue is among the items of "on,off" then return pValue
      return empty
   end if
   repeat while pValue contains (comma & space) or pValue contains (space & comma)
      replace (comma & space) with comma in pValue
      replace (space & comma) with comma in pValue
   end repeat
   put Screens.NewMenu() into tStart
   put word 1 of tStart[pKind] into tColor
   put word 3 of tStart[pKind] into tAmount
   put word 5 of tStart[pKind] into tSize
   put true into tOn
   put false into tWords
   repeat for each word tItem in pValue
      if tNext is "amount" or tNext is "size" then
         if tItem is not an integer or tItem < 1 then return empty
         if tNext is "amount" then
            put min(Screens.EffectMost(), tItem) into tAmount
         else
            put min(kFxSizeMax, tItem) into tSize
         end if
         put empty into tNext
      else if tItem is "amount" or tItem is "size" then
         put tItem into tNext
      else if tItem is "on" then
         put true into tOn
      else if tItem is "off" then
         put false into tOn
      else if tItem is "words" and pKind is "sparkles" then
         put true into tWords
      else if tItem is a color and the number of items of tItem is 3 then
         put tItem into tColor
      else
         return empty
      end if
   end repeat
   if tNext is not empty then return empty
   put tColor & "  amount" && tAmount & "  size" && tSize into tItem
   if tWords then put "  on words" after tItem
   if not tOn then put "  off" after tItem
   return tItem
end Screens.FxText

-- one part of such a line: color, amount, size, words, on
function Screens.FxPart pValue, pPart
   switch pPart
      case "color"
         return word 1 of pValue
      case "amount"
         return word 3 of pValue
      case "size"
         return word 5 of pValue
      case "words"
         return "words" is among the words of pValue
      case "on"
         return pValue is not empty and word -1 of pValue is not "off"
   end switch
   return empty
end Screens.FxPart

function Screens.EffectNow pKind
   if pKind is not among the items of kFxAll then return empty
   if sFxSet[pKind] is not empty then return sFxSet[pKind]
   return Screens.FxText(pKind, sMenuNow[pKind])
end Screens.EffectNow

-- the most flakes or sparkles a line may ask for: kFxAmountMax; the Maker's mouse lag test (s1-33) asks for more, for a while.
-- Screens.EffectMostSet empty: kFxAmountMax again
function Screens.EffectMost
   if sFxMost is an integer and sFxMost > 0 then return sFxMost
   return kFxAmountMax
end Screens.EffectMost

command Screens.EffectMostSet pN
   if sFxTo is not empty and there is a stack sFxTo then dispatch "Screens.EffectMostSet" to stack sFxTo with pN
   put pN into sFxMost
end Screens.EffectMostSet

command Screens.EffectsTo pStack
   put pStack into sFxTo
end Screens.EffectsTo

-- the result: what it is now, in words
command Screens.Effect pKind, pValue
   local tNow, tNew
   put toLower(word 1 to -1 of pKind) into pKind
   if pKind is "sparkle" then put "sparkles" into pKind
   if pKind is not among the items of kFxAll then return "there is no effect" && quote & pKind & quote & ": snow, sparkles, shots"
   if sFxTo is not empty and there is a stack sFxTo then
      dispatch "Screens.Effect" to stack sFxTo with pKind, pValue
      return the result
   end if
   if not Screens.MenuShown() then return "no menu or overlay shows"
   put Screens.EffectNow(pKind) into tNow
   if pKind is "shots" then
      put word 1 to -1 of pValue into pValue
      if pValue is empty then
         put "on" into pValue
         if tNow is "on" then put "off" into pValue
      end if
      put Screens.FxText("shots", pValue) into tNew
      if tNew is empty then return "shots: on or off?"
      put tNew into sFxSet["shots"]
      return "shots" && tNew
   end if
   put tNow into tNew
   if word -1 of tNew is "off" then put word 1 to -2 of tNew into tNew
   put word 1 to -1 of pValue into pValue
   switch
      case pValue is empty
         if Screens.FxPart(tNow, "on") then put " off" after tNew
         break
      case pValue is "on"
         break
      case pValue is "off"
         put " off" after tNew
         break
      case pValue is an integer
         if pValue < 1 then
            put " off" after tNew
         else
            put pValue into word 3 of tNew
         end if
         break
      default
         put pValue into tNew
   end switch
   put Screens.FxText(pKind, tNew) into tNew
   if tNew is empty then return "not a line for" && pKind & ":" && pValue
   put tNew into sFxSet[pKind]
   Screens.MenuRedraw
   if Screens.FxPart(tNew, "on") then return pKind && "on:" && tNew
   return pKind && "off"
end Screens.Effect

-- how they are drawn: "markers" (one point a flake) or "lines" (each flake its own lines), to compare the two
command Screens.EffectDraw pHow
   if pHow is not among the items of "lines,markers" then return "lines or markers?"
   if sFxTo is not empty and there is a stack sFxTo then
      dispatch "Screens.EffectDraw" to stack sFxTo with pHow
      return the result
   end if
   put pHow is "lines" into sFxLines
   Screens.MenuRedraw
   return "drawn as" && pHow
end Screens.EffectDraw

function Screens.FxCanMark
   local tErr
   if sFxLines is true or sMenuPainted is true then return false
   try
      -- the Python window has no "the version", and draws no markers
      return the version is not empty
   catch tErr
   end try
   return false
end Screens.FxCanMark

-- the shape stamped at every point (a blank line lifts the pen)
function Screens.FxShape pKind, pSize
   local tX, tY
   if pKind is "snow" then
      put max(2, round(pSize * 0.8)) into tY
      put max(1, round(tY * 0.87)) into tX
      put max(1, round(tY * 0.5)) into pSize
      return 0 & comma & - tY & return & 0 & comma & tY & return & return & - tX & comma & - pSize & return & tX & comma & pSize & return & return & - tX & comma & pSize & return & tX & comma & - pSize
   end if
   put max(2, round(pSize * 0.8)) into tY
   put max(1, round(tY * 0.7)) into tX
   return 0 & comma & - tY & return & 0 & comma & tY & return & return & - tX & ",0" & return & tX & ",0"
end Screens.FxShape

-- the graphics, empty: called where the words' controls are about to be made, so the words lie over them and keep the mouse
command Screens.FxMake pG
   local tKind, tLine, tC
   put Screens.FxCanMark() into sFxMarks
   repeat for each item tKind in kFxAll
      -- the menu's own line changed (not by a page opening over it): what was asked for the one before is over
      if sPageOwn is not true then
         if sFxOf[tKind] is not (sMenuNow["name"] & tab & sMenuNow[tKind]) then delete variable sFxSet[tKind]
         put sMenuNow["name"] & tab & sMenuNow[tKind] into sFxOf[tKind]
      end if
      if tKind is "shots" then next repeat
      put Screens.EffectNow(tKind) into tLine
      if not Screens.FxPart(tLine, "on") then
         delete variable sFx[tKind]
         next repeat
      end if
      reset the templateGraphic
      set the style of the templateGraphic to "polygon"
      set the filled of the templateGraphic to false
      set the opaque of the templateGraphic to false
      set the traversalOn of the templateGraphic to false
      set the foregroundColor of the templateGraphic to Screens.FxPart(tLine, "color")
      set the lineSize of the templateGraphic to max(1, Screens.FxPart(tLine, "size") div 6)
      create graphic ("ScreensFx_" & tKind) in pG
      if sFxMarks then
         put the long id of graphic ("ScreensFx_" & tKind) of pG into tC
         set the markerLineSize of tC to the lineSize of tC
         set the lineSize of tC to 0
         set the markerFilled of tC to false
         set the borderColor of tC to Screens.FxPart(tLine, "color")
         set the hiliteColor of tC to Screens.FxPart(tLine, "color")
         set the markerPoints of tC to Screens.FxShape(tKind, Screens.FxPart(tLine, "size"))
         set the markerDrawn of tC to true
      end if
      reset the templateGraphic
   end repeat
   -- s1-30: a word still in pieces when the menu is made anew
   if the number of elements of sFxBurst > 0 then Screens.FxBurstGraphic pG
end Screens.FxMake

command Screens.FxStop
   if sFxWait is not empty then cancel sFxWait
   put empty into sFxWait
end Screens.FxStop

command Screens.FxStart
   Screens.FxStop
   if the number of elements of sFx is 0 and not Screens.FxAny() and the number of elements of sFxBurst is 0 then exit Screens.FxStart
   -- the window by name: asking "exists" of a card of a closed stack would read that stack in again from its file
   put the short name of the owner of sMenuCard into sFxStack
   put 0 into sFxAt
   Screens.FxDraw
   if the result is true then Screens.FxLater kFxMS
end Screens.FxStart

function Screens.FxAny
   local tKind
   repeat for each item tKind in kFxKinds
      if Screens.FxPart(Screens.EffectNow(tKind), "on") then return true
   end repeat
   return false
end Screens.FxAny

command Screens.FxLater pMS
   Screens.FxStop
   send "Screens.FxTick" to me in pMS milliseconds
   put the result into sFxWait
end Screens.FxLater

-- our own clock. A host that steps us in its own repaint (a game): only a look now and then whether it still does
command Screens.FxTick
   local tNow
   put the milliseconds into tNow
   Screens.FxStop
   if sFxStack is empty or not (sFxStack is among the lines of the openStacks) then exit Screens.FxTick
   if sFxHeld is true or (sFxHostAt is a number and tNow - sFxHostAt < 250) then
      Screens.FxLater 250
      exit Screens.FxTick
   end if
   Screens.FxDraw
   if the result is true then Screens.FxLater max(10, kFxMS - (the milliseconds - tNow))
end Screens.FxTick

command Screens.FxHold pOn
   put pOn is true into sFxHeld
end Screens.FxHold

-- a host's frame: call it while the screen is locked, before the host's own unlock
command Screens.FxStep
   if sFxWait is empty then exit Screens.FxStep
   put the milliseconds into sFxHostAt
   Screens.FxDraw
   -- nothing left to move (the last piece of a word that was shot)
   if the result is not true then Screens.FxStop
end Screens.FxStep

-- one step and one drawing of each kind that is on. The result false: nothing on, or the menu gone
command Screens.FxDraw
   local tG, tNow, tDt, tKind, tC, tAny, tWas
   if not Screens.MenuShown() then return false
   put the long id of group (Screens.LayerName()) of sMenuCard into tG
   put the milliseconds into tNow
   put 0 into tDt
   if sFxAt > 0 then put max(0, min(200, tNow - sFxAt)) into tDt
   put tNow into sFxAt
   add tDt to sFxClock
   put false into tAny
   put the lockMessages into tWas
   lock screen
   set the lockMessages to true
   repeat for each item tKind in kFxKinds
      if there is not a graphic ("ScreensFx_" & tKind) of tG then next repeat
      put the long id of graphic ("ScreensFx_" & tKind) of tG into tC
      put true into tAny
      if tKind is "snow" then
         set the points of tC to Screens.FxSnow(Screens.EffectNow("snow"), the rect of tG, tDt / 1000)
      else
         set the points of tC to Screens.FxSparkles(Screens.EffectNow("sparkles"), the rect of tG)
      end if
   end repeat
   if the number of elements of sFxBurst > 0 then
      Screens.FxBurstDraw tG
      if the result is true then put true into tAny
   end if
   set the lockMessages to tWas
   unlock screen
   return tAny
end Screens.FxDraw

-- is it still going (tests, a host that wants to know)
function Screens.FxRunning
   return sFxWait is not empty and sFxWait is among the items of Screens.FxPending()
end Screens.FxRunning

function Screens.FxPending
   local tLine, tOut
   repeat for each line tLine in the pendingMessages
      put item 1 of tLine & comma after tOut
   end repeat
   return tOut
end Screens.FxPending

-- 0 up to 1
function Screens.FxChance
   if sFxSeed is not a number or sFxSeed < 1 then put 20261221 into sFxSeed
   put (sFxSeed * 16807) mod 2147483647 into sFxSeed
   return sFxSeed / 2147483647
end Screens.FxChance

-- pStep seconds later: the points of all flakes. A small flake is far: it falls slower
function Screens.FxSnow pLine, pRect, pStep
   local tN, tSize, tW, tH, tL, tT, tFor, i, tF, tX, tY, tR, tA, tB, tOut, tAll
   put Screens.FxPart(pLine, "amount") into tN
   put Screens.FxPart(pLine, "size") into tSize
   put item 1 of pRect into tL
   put item 2 of pRect into tT
   put item 3 of pRect - tL into tW
   put item 4 of pRect - tT into tH
   put tN && tSize && tW && tH into tFor
   if sFx["snow"]["for"] is not tFor then
      put empty into tAll
      repeat with i = 1 to tN
         put 0.35 + 0.65 * Screens.FxChance() into tF["near"]
         put Screens.FxChance() * tW into tF["x"]
         put Screens.FxChance() * tH into tF["y"]
         put Screens.FxChance() * 6.283 into tF["sway"]
         put max(1, tSize * tF["near"]) into tR
         put tR into tF["r"]
         -- its arms, turned a little: half of each
         put Screens.FxChance() * 1.047 into tA
         put round(tR * cos(tA), 1) into tF["ax"]
         put round(tR * sin(tA), 1) into tF["ay"]
         put round(tR * cos(tA + 1.047), 1) into tF["bx"]
         put round(tR * sin(tA + 1.047), 1) into tF["by"]
         put round(tR * cos(tA + 2.094), 1) into tF["cx"]
         put round(tR * sin(tA + 2.094), 1) into tF["cy"]
         put tF into tAll[i]
      end repeat
      put empty into sFx["snow"]
      put tAll into sFx["snow"]["all"]
      put tFor into sFx["snow"]["for"]
   end if
   repeat with i = 1 to tN
      put sFx["snow"]["all"][i] into tF
      put tF["y"] + pStep * kFxFall * tF["near"] into tY
      if tY > tH + tF["r"] then
         put - tF["r"] into tY
         put Screens.FxChance() * tW into sFx["snow"]["all"][i]["x"]
      end if
      put tY into sFx["snow"]["all"][i]["y"]
      put tL + tF["x"] + 14 * tF["near"] * sin(tF["sway"] + sFxClock / 1400) into tX
      add tT to tY
      if sFxMarks then
         put round(tX) & comma & round(tY) & return after tOut
         next repeat
      end if
      put round(tX - tF["ax"]) & comma & round(tY - tF["ay"]) & return & round(tX + tF["ax"]) & comma & round(tY + tF["ay"]) & return & return after tOut
      put round(tX - tF["bx"]) & comma & round(tY - tF["by"]) & return & round(tX + tF["bx"]) & comma & round(tY + tF["by"]) & return & return after tOut
      if tF["r"] >= 2.5 then put round(tX - tF["cx"]) & comma & round(tY - tF["cy"]) & return & round(tX + tF["cx"]) & comma & round(tY + tF["cy"]) & return & return after tOut
   end repeat
   if sFxMarks then return char 1 to -2 of tOut
   return char 1 to -3 of tOut
end Screens.FxSnow

-- the points of all sparkles now: each opens, closes, and comes again somewhere else
function Screens.FxSparkles pLine, pRect
   local tN, tSize, tFor, i, tF, tR, tK, tOut, tX, tY
   put Screens.FxPart(pLine, "amount") into tN
   put Screens.FxPart(pLine, "size") into tSize
   put tN && tSize && pRect && Screens.FxPart(pLine, "words") into tFor
   if sFx["sparkles"]["for"] is not tFor then
      put empty into sFx["sparkles"]
      put tFor into sFx["sparkles"]["for"]
   end if
   repeat with i = 1 to tN
      put sFx["sparkles"]["all"][i] into tF
      if tF is empty or sFxClock >= tF["end"] then
         put empty into tK
         if tF is empty then put Screens.FxChance() * 1200 into tK
         put Screens.FxPlace(pRect, Screens.FxPart(pLine, "words")) into tR
         put empty into tF
         put item 1 of tR into tF["x"]
         put item 2 of tR into tF["y"]
         put tSize * (0.4 + 0.6 * Screens.FxChance()) into tF["r"]
         put sFxClock + tK into tF["from"]
         put tF["from"] + 500 + 800 * Screens.FxChance() into tF["end"]
         put tF into sFx["sparkles"]["all"][i]
      end if
      put (sFxClock - tF["from"]) / (tF["end"] - tF["from"]) into tK
      if tK <= 0 then next repeat
      if sFxMarks then
         -- all one shape: it is there or not
         put tF["x"] & comma & tF["y"] & return after tOut
         next repeat
      end if
      put tF["r"] * sin(3.1416 * tK) into tR
      if tR < 0.8 then next repeat
      put tF["x"] into tX
      put tF["y"] into tY
      put tX & comma & round(tY - tR) & return & tX & comma & round(tY + tR) & return & return after tOut
      put round(tX - tR * 0.7) & comma & tY & return & round(tX + tR * 0.7) & comma & tY & return & return after tOut
      if tR >= 5 then
         put round(tR * 0.3) into tR
         put (tX - tR) & comma & (tY - tR) & return & (tX + tR) & comma & (tY + tR) & return & return after tOut
         put (tX - tR) & comma & (tY + tR) & return & (tX + tR) & comma & (tY - tR) & return & return after tOut
      end if
   end repeat
   if sFxMarks then return char 1 to -2 of tOut
   return char 1 to -3 of tOut
end Screens.FxSparkles

-- where the next sparkle opens: anywhere, or on the words that show (a corner of a vector letter, any place on a font's word)
function Screens.FxPlace pRect, pOnWords
   local tTry, tS, tC, tPts, tAt, tWide, tL
   if pOnWords and sMenuShow > 0 then
      repeat with tTry = 1 to 6
         put 1 + trunc(Screens.FxChance() * sMenuShow) into tS
         put sMenuSlots[tS]["front"] into tC
         if tC is empty or not exists(tC) or the label of tC is empty then next repeat
         if sMenuSlots[tS]["lines"] is not empty then
            put the points of sMenuSlots[tS]["lines"] into tPts
            put line (1 + trunc(Screens.FxChance() * the number of lines of tPts)) of tPts into tAt
            if the number of items of tAt is 2 then return round(item 1 of tAt) & comma & round(item 2 of tAt)
            next repeat
         end if
         put min(the width of tC, the formattedWidth of tC) into tWide
         switch the textAlign of tC
            case "left"
               put the left of tC into tL
               break
            case "right"
               put the right of tC - tWide into tL
               break
            default
               put item 1 of the loc of tC - tWide div 2 into tL
         end switch
         return round(tL + Screens.FxChance() * tWide) & comma & round(the top of tC + Screens.FxChance() * the height of tC)
      end repeat
   end if
   return round(item 1 of pRect + Screens.FxChance() * (item 3 of pRect - item 1 of pRect)) & comma & round(item 2 of pRect + Screens.FxChance() * (item 4 of pRect - item 2 of pRect))
end Screens.FxPlace

-------------------------------------------------------------------- a word that is shot (s1-30)

-- shall the game's ship shoot the clicked words? The host asks (and the game must be able to: Game.OnMenuShot)
function Screens.ShotsOn
   return Screens.MenuShown() and Screens.EffectNow("shots") is "on"
end Screens.ShotsOn

-- the letters of pLine, on the card; empty: it does not show
function Screens.WordRect pLine
   local tG, tC, tWide, tL
   if not Screens.MenuInView(pLine) then return empty
   put the long id of group (Screens.LayerName()) of sMenuCard into tG
   if there is not a button ("ScreensMenu_" & pLine) of tG then return empty
   put the long id of button ("ScreensMenu_" & pLine) of tG into tC
   if the label of tC is empty then return empty
   if there is a graphic ("ScreensMenuLines_" & pLine) of tG then return the rect of graphic ("ScreensMenuLines_" & pLine) of tG
   put min(the width of tC, the formattedWidth of tC) into tWide
   switch the textAlign of tC
      case "left"
         put the left of tC into tL
         break
      case "right"
         put the right of tC - tWide into tL
         break
      default
         put item 1 of the loc of tC - tWide div 2 into tL
   end switch
   return tL & comma & the top of tC & comma & (tL + tWide) & comma & the bottom of tC
end Screens.WordRect

-- its letters fly apart: a vector word in its own lines, a font's word in short strokes as many as it has room for
command Screens.BurstWord pLine
   local tG, tR, tA, tPts, tWas, tPt, tN, tStep, tCX, tCY, tX, tY, tD, i
   put Screens.WordRect(pLine) into tR
   if tR is empty then exit Screens.BurstWord
   put the long id of group (Screens.LayerName()) of sMenuCard into tG
   Screens.FxBurstHide tG, pLine, false
   delete variable sFxBurst[pLine]
   put the label of button ("ScreensMenu_" & pLine) of tG into tA["label"]
   put Screens.RGB(the foregroundColor of button ("ScreensMenu_" & pLine) of tG) into tA["color"]
   put 2 into tA["wide"]
   put sFxClock + 0 into tA["from"]
   put (item 1 of tR + item 3 of tR) / 2 into tCX
   put (item 2 of tR + item 4 of tR) / 2 into tCY
   if there is a graphic ("ScreensMenuLines_" & pLine) of tG then
      put the lineSize of graphic ("ScreensMenuLines_" & pLine) of tG into tA["wide"]
      repeat for each line tPt in the points of graphic ("ScreensMenuLines_" & pLine) of tG
         if tPt is not empty and tWas is not empty and tPt is not tWas then put tWas & comma & tPt & return after tPts
         put tPt into tWas
      end repeat
   else
      repeat with i = 1 to min(60, 6 * the number of chars of tA["label"])
         put item 1 of tR + Screens.FxChance() * (item 3 of tR - item 1 of tR) into tX
         put item 2 of tR + Screens.FxChance() * (item 4 of tR - item 2 of tR) into tY
         put Screens.FxChance() * 6.283 into tD
         put tX & comma & tY & comma & (tX + 8 * cos(tD)) & comma & (tY + 8 * sin(tD)) & return after tPts
      end repeat
   end if
   put the number of lines of tPts into tN
   if tN is 0 then exit Screens.BurstWord
   -- a long word: every second, third... of its lines
   put max(1, -trunc(- tN / kFxPieces - 0.999)) into tStep
   put 0 into tN
   put 0 into i
   repeat for each line tPt in tPts
      add 1 to i
      if i mod tStep is not 0 then next repeat
      add 1 to tN
      put (item 1 of tPt + item 3 of tPt) / 2 into tX
      put (item 2 of tPt + item 4 of tPt) / 2 into tY
      put tX into tA["p"][tN]["x"]
      put tY into tA["p"][tN]["y"]
      put item 3 of tPt - tX into tA["p"][tN]["dx"]
      put item 4 of tPt - tY into tA["p"][tN]["dy"]
      -- away from the middle, where the shot went in: pixels a second
      put (tX - tCX) * 1.5 + (Screens.FxChance() - 0.5) * 260 into tA["p"][tN]["vx"]
      put (tY - tCY) * 5 + (Screens.FxChance() - 0.5) * 260 into tA["p"][tN]["vy"]
      put (Screens.FxChance() - 0.5) * 14 into tA["p"][tN]["turn"]
   end repeat
   put tA into sFxBurst[pLine]
   put the lockMessages into tWas
   lock screen
   set the lockMessages to true
   Screens.FxBurstGraphic tG
   Screens.FxBurstDraw tG
   set the lockMessages to tWas
   unlock screen
   -- our clock, when no snow keeps it going
   if sFxWait is empty then
      put the short name of the owner of sMenuCard into sFxStack
      put the milliseconds into sFxAt
      Screens.FxLater kFxMS
   end if
end Screens.BurstWord

-- one graphic for all pieces, under the words as the snow is, so it takes no word's click
command Screens.FxBurstGraphic pG
   local tC, tAt, tWas, i
   if there is a graphic "ScreensFx_burst" of pG then exit Screens.FxBurstGraphic
   reset the templateGraphic
   set the style of the templateGraphic to "polygon"
   set the filled of the templateGraphic to false
   set the opaque of the templateGraphic to false
   set the traversalOn of the templateGraphic to false
   set the capStyle of the templateGraphic to "round"
   create graphic "ScreensFx_burst" in pG
   put the long id of graphic "ScreensFx_burst" of pG into tC
   reset the templateGraphic
   repeat with i = 1 to the number of controls of pG
      if the short name of control i of pG begins with "ScreensMenu" then
         put the layer of control i of pG into tAt
         exit repeat
      end if
   end repeat
   if tAt is empty or tAt > the layer of tC then exit Screens.FxBurstGraphic
   put the relayerGroupedControls into tWas
   set the relayerGroupedControls to true
   set the layer of tC to tAt
   set the relayerGroupedControls to tWas
end Screens.FxBurstGraphic

-- the word itself is away while its pieces fly (its button stays: it keeps the mouse)
command Screens.FxBurstHide pG, pLine, pAway
   local tName, tB
   if there is a graphic ("ScreensMenuLines_" & pLine) of pG then
      repeat for each item tName in "ScreensMenuLines_,ScreensMenuBack_"
         if there is a graphic (tName & pLine) of pG and the visible of graphic (tName & pLine) of pG is pAway then set the visible of graphic (tName & pLine) of pG to not pAway
      end repeat
   else if there is a button ("ScreensMenu_" & pLine) of pG then
      repeat for each item tName in ",1,2,3,4,5"
         put "ScreensMenuBack_" & pLine & "_" & tName into tB
         if tName is empty then put "ScreensMenu_" & pLine into tB
         if there is a button tB of pG and the showName of button tB of pG is pAway then set the showName of button tB of pG to not pAway
      end repeat
   end if
end Screens.FxBurstHide

-- the pieces now. The result false: all words are whole again
command Screens.FxBurstDraw pG
   local tLine, tA, tP, tK, tS, tOut, tC, tC2, tX, tY, tDX, tDY, tSame, tKeys
   put the keys of sFxBurst into tKeys
   repeat for each line tLine in tKeys
      put sFxBurst[tLine] into tA
      put (sFxClock - tA["from"]) / 1000 into tS
      -- another page, or the list scrolled: that line is another word now, and shows (Screens.MenuFillSlot)
      put false into tSame
      if there is a button ("ScreensMenu_" & tLine) of pG then put (the label of button ("ScreensMenu_" & tLine) of pG) is tA["label"] into tSame
      if tS * 1000 >= kFxBurstMS then
         if tSame then Screens.FxBurstHide pG, tLine, false
         delete variable sFxBurst[tLine]
         next repeat
      end if
      if tSame then Screens.FxBurstHide pG, tLine, true
      put 1 - tS * 1000 / kFxBurstMS into tK
      if there is a graphic "ScreensFx_burst" of pG then
         put the long id of graphic "ScreensFx_burst" of pG into tC
         set the foregroundColor of tC to tA["color"]
         set the lineSize of tC to max(1, round(tA["wide"] * tK))
      end if
      repeat for each element tP in tA["p"]
         put cos(tP["turn"] * tS) into tC2
         put sin(tP["turn"] * tS) into tY
         put (tP["dx"] * tC2 - tP["dy"] * tY) * tK into tDX
         put (tP["dx"] * tY + tP["dy"] * tC2) * tK into tDY
         put tP["x"] + tP["vx"] * tS into tX
         put tP["y"] + tP["vy"] * tS into tY
         put round(tX - tDX) & comma & round(tY - tDY) & return & round(tX + tDX) & comma & round(tY + tDY) & return & return after tOut
      end repeat
   end repeat
   if the number of elements of sFxBurst is 0 then
      if there is a graphic "ScreensFx_burst" of pG then delete graphic "ScreensFx_burst" of pG
      return false
   end if
   if tC is not empty then set the points of tC to char 1 to -3 of tOut
   return true
end Screens.FxBurstDraw

-------------------------------------------------------------------- the lit item, keys and picks (s1-05)

command Screens.MenuHost pTarget, pMessage, pAsk, pList
   local tNew
   put pTarget is not sMenuTarget or pAsk is not sMenuAsk into tNew
   put pTarget into sMenuTarget
   put pMessage into sMenuMsg
   put pAsk into sMenuAsk
   -- who answers the lists is asked when the menu is drawn (a new answerer: draw it again)
   put pList into sMenuList
   if tNew then Screens.CheckMenu
end Screens.MenuHost

-------------------------------------------------------------------- lists that fill themselves (s1-08)
-- An item with "each: level" in its line is a line for each level: the host's list function (Screens.MenuHost's fourth) is asked
-- with "level" and answers with lines, a name each (later columns, tab between: a picture, s1-10). A "*" in the item's words is
-- the name ("Load *"); without one the name is the words. No names: one grey line, the item's "empty: No saved games" (or
-- "Nothing here"). The pick tells the item's own line, id and action, and the name.

-- pMenu with every such item made into its lines; sMenuSrc and sMenuName say where each line came from
function Screens.MenuFillLists pMenu
   local tOut, tN, tItem, tEach, tNames, tAsked, tName, tLabel, tPic, i
   put pMenu into tOut
   delete variable tOut["items"]
   put empty into sMenuSrc
   put empty into sMenuName
   put empty into sMenuPic
   put 0 into tN
   repeat with i = 1 to the number of elements of pMenu["items"]
      put pMenu["items"][i] into tItem
      put empty into tEach
      if tItem["label"] is not empty then put Screens.ItemPart(tItem, "each") into tEach
      if tEach is empty then
         add 1 to tN
         put tItem into tOut["items"][tN]
         put i into sMenuSrc[tN]
         if tItem["label"] is not empty then put Screens.ItemPart(tItem, "picture") into sMenuPic[tN]
         -- s1-15: a name to type shows the name (being typed) where its "*" is
         if tItem["label"] is not empty and Screens.ItemPart(tItem, "ask") is "name" then
            put Screens.NameLabel(tItem["label"], Screens.NameShown(i)) into tOut["items"][tN]["label"]
            put Screens.NameLabel(tItem["label"], kNameMeasure) into tOut["items"][tN]["measure"]
         end if
         -- s1-17: a setting shows its value ("Full screen  < ON >"), measured with the longest it can show
         if tItem["label"] is not empty and Screens.ItemPart(tItem, "set") is not empty then
            put Screens.SetLabel(tItem["label"], Screens.SettingWords(Screens.ItemPart(tItem, "set"))) into tOut["items"][tN]["label"]
            put Screens.SetLabel(tItem["label"], Screens.SettingLongest(Screens.ItemPart(tItem, "set"))) into tOut["items"][tN]["measure"]
         end if
         next repeat
      end if
      if tAsked[tEach] is not true then
         put Screens.AskList(tEach) into tNames[tEach]
         put true into tAsked[tEach]
      end if
      put tItem["label"] into tLabel
      repeat for each line tName in tNames[tEach]
         set the itemDelimiter to tab
         -- a name line: the name, then its picture (s1-10)
         put word 1 to -1 of item 2 of tName into tPic
         put item 1 of tName into tName
         if word 1 to -1 of tName is empty then next repeat
         add 1 to tN
         put tItem into tOut["items"][tN]
         if tLabel contains "*" then
            put tLabel into tOut["items"][tN]["label"]
            replace "*" with tName in tOut["items"][tN]["label"]
         else
            put tName into tOut["items"][tN]["label"]
         end if
         put i into sMenuSrc[tN]
         put tName into sMenuName[tN]
         put tPic into sMenuPic[tN]
         if tPic is empty then put Screens.ItemPart(tItem, "picture") into sMenuPic[tN]
         -- s1-26: a line of keys shows them ("Jump   < Space, W >"), measured with the longer of them and "press a key"
         if Screens.ItemPart(tItem, "bind") is not empty then
            put Screens.BindWords(Screens.ItemPart(tItem, "bind"), tName) into tPic
            if the number of chars of tPic < the number of chars of kBindWait then put kBindWait into tPic
            put Screens.KeyLabel(tOut["items"][tN]["label"], tPic) into tOut["items"][tN]["measure"]
            put Screens.KeyLabel(tOut["items"][tN]["label"], Screens.BindWords(Screens.ItemPart(tItem, "bind"), tName)) into tOut["items"][tN]["label"]
         end if
         -- only the first line keeps what was written above the item in the file
         if tLabel is not empty then put empty into tItem["above"]
      end repeat
      if sMenuSrc[tN] is not i then
         add 1 to tN
         put tItem into tOut["items"][tN]
         put Screens.ItemPart(tItem, "empty") into tOut["items"][tN]["label"]
         if tOut["items"][tN]["label"] is empty then put "Nothing here" into tOut["items"][tN]["label"]
         put true into tOut["items"][tN]["none"]
         put i into sMenuSrc[tN]
      end if
   end repeat
   return tOut
end Screens.MenuFillLists

-- the host's names for "each: pKind"; empty: none, or nobody answers
function Screens.AskList pKind
   local tErr
   if sMenuTarget is empty or sMenuList is empty or not exists(sMenuTarget) then return empty
   try
      dispatch function sMenuList to sMenuTarget with pKind
      if it is "handled" then return the result
   catch tErr
      put "Asking for the list of" && quote & pKind & quote && "went wrong:" && line 1 of tErr & return after sMenuNotes
   end try
   return empty
end Screens.AskList

-- a row of the menu on the screen: the item line of the menu as written that made it; 0: none
function Screens.MenuSource pLine
   if sMenuSrc[pLine] is an integer then return sMenuSrc[pLine]
   if pLine is an integer and sMenuSrc is empty then return pLine
   return 0
end Screens.MenuSource

-- the name a row was filled with; empty: a line of its own
function Screens.MenuName pLine
   return sMenuName[pLine]
end Screens.MenuName

-------------------------------------------------------------------- what an item does and needs, grey items (s1-06)

function Screens.ItemPart pItem, pPart
   local tCol
   set the itemDelimiter to tab
   repeat for each item tCol in pItem["rest"]
      if tCol begins with (pPart & ":") then return Screens.OneSpace(char (the number of chars of pPart + 2) to -1 of tCol)
   end repeat
   return empty
end Screens.ItemPart

function Screens.SetItemPart pItem, pPart, pValue
   local tCol, tOut, tDone
   set the itemDelimiter to tab
   put Screens.OneSpace(pValue) into pValue
   repeat for each item tCol in pItem["rest"]
      if tCol begins with (pPart & ":") then
         if pValue is empty or tDone is true then next repeat
         put pPart & ":" && pValue into tCol
         put true into tDone
      end if
      put tab & tCol after tOut
   end repeat
   if pValue is not empty and tDone is not true then put tab & pPart & ":" && pValue after tOut
   delete char 1 of tOut
   put tOut into pItem["rest"]
   return pItem
end Screens.SetItemPart

-------------------------------------------------------------------- pages from files (the owner, 14 Dec)

-- Screen, Sound and Controls open a page of their own, every setting of the kind together. A page is a file in a Data folder:
-- the item's own ("opens: GUI/Screen_Options/MeadowMarsh_screen_options_group.livecodescript"), else the first of these in
-- pFolder: <pGame>_<pName>_page.txt, <pGame>_<pName>_card.livecode, <pGame>_<pName>_group.livecodescript, then the same for
-- default_<pName> (s1-17: the text page first). Names relative to a Data folder, a line each
function Screens.PageNames pFolder, pName, pGame
   local tOut, tWho, tKind
   -- s1-18: the ready-made screens are menu files, named as Screens.MenuFile names them
   if pFolder is "GUI/Menus" then
      if pGame is not empty then put pFolder & "/" & pGame & "_" & pName & ".txt" & return into tOut
      return tOut & pFolder & "/default_" & pName & ".txt"
   end if
   repeat for each item tWho in pGame & comma & "default"
      if tWho is empty then next repeat
      repeat for each item tKind in "_page.txt,_card.livecode,_group.livecodescript"
         put pFolder & "/" & tWho & "_" & pName & tKind & return after tOut
      end repeat
   end repeat
   return char 1 to -2 of tOut
end Screens.PageNames

-- the Data folders a page is looked for in, the player's own first: Documents/Data (or where LIB_DATA says it moved), then
-- LIB_SCREENS/Data beside this library. Nothing is made
function Screens.DataRoots
   local tOut, tRoot, tErr
   try
      if "lib_data" is among the lines of the stacksInUse then put Data.SavedRoot() into tRoot
   catch tErr
      put empty into tRoot
   end try
   if tRoot is empty then put specialFolderPath("documents") & "/Data" into tRoot
   if tRoot is not empty and there is a folder tRoot then put tRoot & return into tOut
   put Screens.Home() into tRoot
   set the itemDelimiter to "/"
   put item 1 to -3 of tRoot & "/Data" into tRoot
   if there is a folder tRoot then put tRoot after tOut
   if char -1 of tOut is return then delete char -1 of tOut
   return tOut
end Screens.DataRoots

-- the whole path of a page's file, empty: none there. pOpens: the item's own name (relative to a Data folder); pRoots: Data folders,
-- a line each (empty: Screens.DataRoots()). A name that leaves its Data folder ("..", a drive) is never looked at
function Screens.PageFile pOpens, pFolder, pName, pGame, pRoots
   local tRoot, tTry, tNames
   if pRoots is empty then put Screens.DataRoots() into pRoots
   if pOpens is not empty then
      put pOpens into tNames
   else
      put Screens.PageNames(pFolder, pName, pGame) into tNames
   end if
   repeat for each line tTry in tNames
      if tTry contains ".." or char 1 of tTry is "/" or char 2 of tTry is ":" then next repeat
      repeat for each line tRoot in pRoots
         if there is a file (tRoot & "/" & tTry) then return tRoot & "/" & tTry
      end repeat
   end repeat
   return empty
end Screens.PageFile

-- a whole path written relative to the Data folder it is in, empty: it is in none of them
function Screens.DataRelative pPath, pRoots
   local tRoot
   if pRoots is empty then put Screens.DataRoots() into pRoots
   repeat for each line tRoot in pRoots
      if tRoot is not empty and pPath begins with (tRoot & "/") then return char (the number of chars of tRoot + 2) to -1 of pPath
   end repeat
   return empty
end Screens.DataRelative

-- which items of the page are grey now. The host is asked here and nowhere else: not for every arrow key
command Screens.AskMenu
   local tNeed, tHas, tErr, tKnown, i
   put empty into sMenuGrey
   repeat with i = 1 to the number of elements of sMenuRows
      -- the one line of an empty list (s1-08)
      if sMenuNow["items"][sMenuRows[i]]["none"] is true then
         put true into sMenuGrey[sMenuRows[i]]
         next repeat
      end if
      put Screens.ItemPart(sMenuNow["items"][sMenuRows[i]], "needs") into tNeed
      if tNeed is empty then next repeat
      -- the lines of a list all need the same: asked once
      if tNeed is among the keys of tKnown then
         if not tKnown[tNeed] then put true into sMenuGrey[sMenuRows[i]]
         next repeat
      end if
      put false into tHas
      if sMenuTarget is not empty and sMenuAsk is not empty and exists(sMenuTarget) then
         try
            dispatch function sMenuAsk to sMenuTarget with tNeed
            if it is "handled" then put the result is true into tHas
         catch tErr
            put "Asking for" && quote & tNeed & quote && "went wrong:" && line 1 of tErr & return after sMenuNotes
         end try
      end if
      put tHas is true into tKnown[tNeed]
      if not tHas then put true into sMenuGrey[sMenuRows[i]]
   end repeat
end Screens.AskMenu

command Screens.CheckMenu
   local i
   if not Screens.MenuShown() then exit Screens.CheckMenu
   Screens.AskMenu
   put Screens.MenuNear(sMenuLit) into sMenuLit
   lock screen
   -- the new lit one may be out of view (s1-07)
   Screens.MenuIntoView sMenuLit
   repeat with i = 1 to the number of elements of sMenuRows
      Screens.MenuDress sMenuRows[i], sMenuRows[i] is sMenuLit
   end repeat
   unlock screen
end Screens.CheckMenu

function Screens.MenuGrey pLine
   return Screens.MenuShown() and sMenuGrey[pLine] is true
end Screens.MenuGrey

-- an item's colour when it is grey: as light as it was, most of the way to the colour behind it
function Screens.Greyed pColor
   local tLight, tOut, tBack, tGot, i
   put (item 1 of pColor * 30 + item 2 of pColor * 59 + item 3 of pColor * 11) div 100 into tLight
   repeat with i = 1 to 3
      put comma & (tLight * 2 + item i of sMenuBackRGB * 3) div 5 after tOut
   end repeat
   delete char 1 of tOut
   -- tg-03 (owner, 22 Dec 2026: "grey letters, no glow"): the keepsake look's black letters greyed on a black background were
   -- black: too close to the background, a plain grey instead
   put (item 1 of sMenuBackRGB * 30 + item 2 of sMenuBackRGB * 59 + item 3 of sMenuBackRGB * 11) div 100 into tBack
   put (item 1 of tOut * 30 + item 2 of tOut * 59 + item 3 of tOut * 11) div 100 into tGot
   -- (on a light background the faint light grey stays, as t96 wants)
   if tBack < 128 and abs(tGot - tBack) < 60 then return "110,110,110"
   return tOut
end Screens.Greyed

function Screens.MenuShown
   if sMenuCard is empty or not exists(sMenuCard) then return false
   return there is a group (Screens.LayerName()) of sMenuCard
end Screens.MenuShown

function Screens.MenuLit
   if not Screens.MenuShown() then return 0
   return sMenuLit
end Screens.MenuLit

function Screens.MenuLineOf pControl
   local tLine
   if pControl is empty or not exists(pControl) then return 0
   put the uScreensLine of pControl into tLine
   if tLine is an integer then return tLine
   return 0
end Screens.MenuLineOf

-- the line the mouse points at through pControl: a picture counts only with "picture mouseover on" (15 Dec)
function Screens.MenuMouseLine pControl
   local tOwner
   if pControl is empty or not exists(pControl) then return 0
   -- s1-21: a control of another copy of this library (the Maker's overlay) is not ours, though its name is
   put the long owner of pControl into tOwner
   repeat while word 1 of tOwner is "group"
      if the uScreensLayer of tOwner is not empty then
         if the uScreensLayer of tOwner is not Screens.LayerName() then return 0
         exit repeat
      end if
      put the long owner of tOwner into tOwner
   end repeat
   if the short name of pControl begins with "ScreensMenuPic_" and sMenuNow["picture mouseover"] is not "on" then return 0
   return Screens.MenuLineOf(pControl)
end Screens.MenuMouseLine

command Screens.MenuHover pControl
   local tLine
   if not Screens.MenuShown() then exit Screens.MenuHover
   put Screens.MenuMouseLine(pControl) into tLine
   if tLine > 0 and tLine is sMenuLit then Screens.MenuUndim
   if tLine > 0 and tLine is not sMenuLit then Screens.LightMenu tLine
   -- s1-02: the mouse off the one line: it shows unlit again
   if tLine is 0 and sMenuDim is not true and sMenuLit > 0 and Screens.MenuAlone() then
      put true into sMenuDim
      Screens.MenuDress sMenuLit, false
   end if
end Screens.MenuHover

-------------------------------------------------------------------- a host that paints the menu itself (s1-12, xRay)
-- The xt3d bench draws with raylib into one picture: LiveCode controls over it would not be "drawn with raylib". So the menu
-- is built as always (the same places, scrolling, lit line, pictures, keys), its group stays hidden, and the host asks
-- Screens.MenuScene() each frame what is there and draws it its own way. The mouse: Screens.MenuControlAt(x, y).

command Screens.MenuPainted pOn
   put pOn is true into sMenuPainted
   if Screens.MenuShown() then set the visible of group (Screens.LayerName()) of sMenuCard to not sMenuPainted
end Screens.MenuPainted

function Screens.MenuIsPainted
   return sMenuPainted is true
end Screens.MenuIsPainted

-- what the menu on the screen looks like, a line a thing, back to front, tab between the parts, card pixels:
--   rect      l,t,r,b   r,g,b,a                              the veil (a = how strong), the bar, its thumb
--   lines     width     r,g,b,a   shadow   glow   points     vector letters; points "x,y x,y - x,y": "-" lifts the pen
--   text      l,t,r,b   r,g,b,a   shadow   glow   size  align  words      letters of a font
--   picture   l,t,r,b   file      a        shadow   glow   playing          a still, or the lit line's GIF (playing true)
-- shadow and glow: "r,g,b size", empty when none. The lit look's, or the plain one's, as the file says
function Screens.MenuScene
   local tG, tC, tName, tRow, tOut, tFx, tPts, tPt, tA, tR, tFile, i
   if not Screens.MenuShown() then return empty
   put the long id of group (Screens.LayerName()) of sMenuCard into tG
   repeat with i = 1 to the number of controls of tG
      put the long id of control i of tG into tC
      if not the visible of tC then next repeat
      put the short name of tC into tName
      put the rect of tC into tR
      switch
         case tName is "ScreensBox" or tName begins with "ScreensMenuBox_"
            -- s1-16: a box: its inside (see-through as its blend), then its edge as four thin rects
            put Screens.SceneBox(tC) after tOut
            break
         case tName is "ScreensTitle" or tName is "ScreensHint"
            if word 1 of tC is "button" then
               put "text" & tab & tR & tab & Screens.RGB(the foregroundColor of tC) & ",255" & tab & Screens.SceneFrameFx(tC) & tab & the textSize of tC & tab & the textAlign of tC & tab & the label of tC & return after tOut
            else
               put empty into tPts
               repeat for each line tPt in the points of tC
                  if tPt is empty then
                     put "- " after tPts
                  else
                     put tPt & space after tPts
                  end if
               end repeat
               put "lines" & tab & the lineSize of tC & tab & Screens.RGB(the foregroundColor of tC) & ",255" & tab & Screens.SceneFrameFx(tC) & tab & word 1 to -1 of tPts & return after tOut
            end if
            break
         case tName is "ScreensVeil"
            put round((100 - the blendLevel of tC) * 255 / 100) into tA
            put "rect" & tab & tR & tab & Screens.RGB(the backgroundColor of tC) & comma & tA & return after tOut
            break
         case tName begins with "ScreensFx_"
            -- s1-28: snow or sparkles, as they are now
            put empty into tPts
            repeat for each line tPt in the points of tC
               if tPt is empty then
                  put "- " after tPts
               else
                  put tPt & space after tPts
               end if
            end repeat
            if tPts is not empty then put "lines" & tab & the lineSize of tC & tab & Screens.RGB(the foregroundColor of tC) & ",255" & tab & tab & tab & word 1 to -1 of tPts & return after tOut
            break
         case tName begins with "ScreensBar"
            put "rect" & tab & tR & tab & Screens.RGB(the backgroundColor of tC) & ",255" & return after tOut
            break
         case word 1 of tC is "graphic" and (tName begins with "ScreensMenuLines_" or tName begins with "ScreensMenuBack_")
            set the itemDel to "_"
            put item -1 of tName into tRow
            set the itemDel to comma
            put empty into tPts
            repeat for each line tPt in the points of tC
               if tPt is empty then
                  put "- " after tPts
               else
                  put tPt & space after tPts
               end if
            end repeat
            put Screens.SceneFx(tRow, tName begins with "ScreensMenuBack_" or there is not a graphic ("ScreensMenuBack_" & tRow) of tG) into tFx
            put "lines" & tab & the lineSize of tC & tab & Screens.RGB(the foregroundColor of tC) & ",255" & tab & tFx & tab & word 1 to -1 of tPts & return after tOut
            break
         case word 1 of tC is "button" and (tName begins with "ScreensMenu_" or tName begins with "ScreensMenuBack_")
            if sMenuGeo["vector"] is true then break
            set the itemDel to "_"
            put item 2 of tName into tRow
            set the itemDel to comma
            -- the effects sit on the deepest word of a 3D line (as Screens.MenuDress has it)
            put Screens.SceneFx(tRow, Screens.SceneFxHere(tG, tName, tRow)) into tFx
            put "text" & tab & tR & tab & Screens.RGB(the foregroundColor of tC) & ",255" & tab & tFx & tab & the textSize of tC & tab & the textAlign of tC & tab & the label of tC & return after tOut
            break
         case word 1 of tC is "image" and tName begins with "ScreensMenuPic_"
            put the uScreensFile of tC into tFile
            if tFile is empty then break
            set the itemDel to "_"
            put item 2 of tName into tRow
            set the itemDel to comma
            put round((100 - the blendLevel of tC) * 255 / 100) into tA
            put empty & tab into tFx
            if tRow is sMenuLit and sMenuNow["picture mouseover"] is "on" and sMenuGrey[tRow] is not true then put Screens.SceneFx(tRow, true) into tFx
            put "picture" & tab & tR & tab & tFile & tab & tA & tab & tFx & tab & (tRow is sMenuPlaying) & return after tOut
            break
      end switch
   end repeat
   delete the last char of tOut
   return tOut
end Screens.MenuScene

-- the font word of a row that wears its shadow and glow: the deepest of a 3D line, else the front one (as Screens.MenuDress)
function Screens.SceneFxHere pG, pName, pRow
   local d
   repeat with d = 5 down to 1
      if there is a button ("ScreensMenuBack_" & pRow & "_" & d) of pG then return pName is ("ScreensMenuBack_" & pRow & "_" & d)
   end repeat
   return pName is ("ScreensMenu_" & pRow)
end Screens.SceneFxHere

-- a row's shadow and glow for Screens.MenuScene: "shadow<tab>glow", each "r,g,b size" or empty. pOn false: none on this control
function Screens.SceneFx pRow, pOn
   local tLook, tOut, tKind, tValue
   if not pOn or sMenuGrey[pRow] is true then return tab
   if pRow is sMenuLit and sMenuDim is not true then put "lit " into tLook
   repeat for each item tKind in "shadow,glow"
      put sMenuNow[tLook & tKind] into tValue
      if Screens.MenuPart(tValue, "on") then put Screens.RGB(Screens.MenuPart(tValue, "color")) && max(1, round(Screens.MenuPart(tValue, "size") * sMenuFit)) after tOut
      if tKind is "shadow" then put tab after tOut
   end repeat
   return tOut
end Screens.SceneFx

-- a colour as r,g,b (a name such as "black" too)
function Screens.RGB pColor
   local tPixel
   if the number of items of pColor is 3 then return pColor
   if pColor is not a color then return "0,0,0"
   reset the templateGraphic
   set the backgroundColor of the templateGraphic to pColor
   put the backgroundPixel of the templateGraphic into tPixel
   reset the templateGraphic
   return (tPixel div 65536 mod 256) & comma & (tPixel div 256 mod 256) & comma & (tPixel mod 256)
end Screens.RGB

-- the menu's control at a point of the card, as the mouse would find it (top first), for a host that paints the menu: a line's
-- words, a picture (with "picture mouseover on"), the bar or its thumb; empty: none
function Screens.MenuControlAt pX, pY
   local tG, tC, tName, i
   if not Screens.MenuShown() then return empty
   put the long id of group (Screens.LayerName()) of sMenuCard into tG
   repeat with i = the number of controls of tG down to 1
      put the long id of control i of tG into tC
      if not the visible of tC or not ((pX, pY) is within the rect of tC) then next repeat
      put the short name of tC into tName
      if tName begins with "ScreensBar" then return tC
      if word 1 of tC is "button" and tName begins with "ScreensMenu_" then return tC
      if tName begins with "ScreensMenuBox_" then return tC
      if word 1 of tC is "image" and tName begins with "ScreensMenuPic_" and sMenuNow["picture mouseover"] is "on" then return tC
   end repeat
   return empty
end Screens.MenuControlAt

-- can the arrows stop on it? Gaps, grey items and the lines of other pages: no
function Screens.MenuCanLight pLine
   local i
   if pLine is not an integer then return false
   repeat with i = 1 to the number of elements of sMenuRows
      if sMenuRows[i] is pLine then return sMenuNow["items"][pLine]["label"] is not empty and sMenuGrey[pLine] is not true and not Screens.MenuIsText(pLine)
   end repeat
   return false
end Screens.MenuCanLight

-- s1-18: only words ("text: yes": credits, scores): shown in the menu's plain look, never lit, never picked
function Screens.MenuIsText pLine
   return Screens.ItemPart(sMenuNow["items"][pLine], "text") is "yes"
end Screens.MenuIsText

-- has the page that shows any line of only words
function Screens.MenuHasText
   local i
   repeat with i = 1 to the number of elements of sMenuRows
      if Screens.MenuIsText(sMenuRows[i]) then return true
   end repeat
   return false
end Screens.MenuHasText

-- a page with words the arrows can't stop on (s1-18): the keys scroll it, so all of it can be read. true: the key was used here.
-- Up / Down light the next line when it shows or comes next, else the page moves one line; Page Up / Down and End likewise
function Screens.MenuTextKey pKey
   local tBy, tNext, tAt, tLast, tTo
   switch pKey
      case 65362
      case "up"
         put -1 into tBy
         break
      case 65364
      case "down"
         put 1 into tBy
         break
      case 65365
      case "pageup"
         put - max(1, sMenuShow - 1) into tBy
         break
      case 65366
      case "pagedown"
         put max(1, sMenuShow - 1) into tBy
         break
      case 65360
      case "home"
         put - the number of elements of sMenuRows into tBy
         break
      case 65367
      case "end"
         put the number of elements of sMenuRows into tBy
         break
      default
         return false
   end switch
   if not Screens.MenuHasText() then return false
   put the number of elements of sMenuRows - sMenuShow + 1 into tLast
   put max(1, min(tLast, sMenuTop + tBy)) into tTo
   if abs(tBy) > 1 then
      if tTo is sMenuTop then return false
      Screens.MenuScroll tBy
      return true
   end if
   put Screens.MenuNext(sMenuLit, tBy) into tNext
   if tNext is not sMenuLit then
      put Screens.MenuIndexOf(tNext) into tAt
      if Screens.MenuInView(tNext) or tAt is sMenuTop - 1 or tAt is sMenuTop + sMenuShow then return false
   end if
   if tTo is sMenuTop then return false
   Screens.MenuScrollTo tTo
   return true
end Screens.MenuTextKey

-- pLine, or the nearest the arrows can stop on (the one above first); 0: there is none
function Screens.MenuNear pLine
   local i, tBest, tFar
   put 0 into tBest
   if pLine is not an integer then put 0 into pLine
   repeat with i = 1 to the number of elements of sMenuRows
      if not Screens.MenuCanLight(sMenuRows[i]) then next repeat
      if tBest is 0 or abs(sMenuRows[i] - pLine) < tFar then
         put sMenuRows[i] into tBest
         put abs(tBest - pLine) into tFar
      end if
   end repeat
   return tBest
end Screens.MenuNear

-- only the two items that change are touched, so it is safe in an item's own message and quick over a game
command Screens.LightMenu pLine
   local tOld
   if not Screens.MenuShown() then exit Screens.LightMenu
   if not Screens.MenuCanLight(pLine) then exit Screens.LightMenu
   -- s1-15: while a name is typed its line stays lit (the mouse passing over another line changes nothing)
   if sMenuTyping is an integer and sMenuTyping > 0 and sMenuSrc[pLine] is not sMenuTyping then exit Screens.LightMenu
   -- the lit line always shows (s1-07)
   Screens.MenuIntoView pLine
   if pLine is sMenuLit then exit Screens.LightMenu
   put sMenuLit into tOld
   put pLine into sMenuLit
   lock screen
   if tOld > 0 then Screens.MenuDress tOld, false
   Screens.MenuDress pLine, true
   Screens.MenuPlaySoon
   unlock screen
   Screens.LitSoon
end Screens.LightMenu

-- the next item the arrows can stop on, pBy -1 or 1; the same one at the ends (as on the pause screen)
function Screens.MenuNext pFrom, pBy
   local i, tAt
   repeat with i = 1 to the number of elements of sMenuRows
      if sMenuRows[i] is pFrom then put i into tAt
   end repeat
   if tAt is empty then return pFrom
   repeat forever
      add pBy to tAt
      if tAt < 1 or tAt > the number of elements of sMenuRows then return pFrom
      if Screens.MenuCanLight(sMenuRows[tAt]) then return sMenuRows[tAt]
   end repeat
end Screens.MenuNext

function Screens.MenuKey pKey
   if not Screens.MenuShown() then return false
   Screens.MenuUndim                       -- s1-02: a key lights the one line again
   -- the wheel moves the list, also when nothing can be lit (s1-07)
   switch pKey
      case 65308
      case "wheeldown"
         Screens.MenuScroll max(1, min(3, sMenuShow - 1))
         return true
      case 65309
      case "wheelup"
         Screens.MenuScroll - max(1, min(3, sMenuShow - 1))
         return true
   end switch
   -- s1-17: a group page takes every key; Escape closes it
   if Screens.PageGroupShown() then return Screens.PageGroupKey(pKey)
   -- s1-26: a line waits for its new key: every key is that line's (Escape: keep the old)
   if sBindRow is an integer and sBindRow > 0 then return Screens.BindKey(pKey)
   -- s1-15: while a name is typed every other key is the name's, never the game's
   if sMenuTyping is an integer and sMenuTyping > 0 then return Screens.NameKey(pKey)
   -- Escape: back one page, or out of "Are you sure?" (s1-13); on the first page it is the host's
   if pKey is 65307 or pKey is "escape" then return Screens.MenuBack()
   if Screens.MenuTextKey(pKey) then return true
   if sMenuLit is 0 then return false
   switch pKey
      case 65362
      case "up"
         Screens.LightMenu Screens.MenuNext(sMenuLit, -1)
         return true
      case 65364
      case "down"
         Screens.LightMenu Screens.MenuNext(sMenuLit, 1)
         return true
      case 65360
      case "home"
         Screens.LightMenu Screens.MenuNear(0)
         return true
      case 65367
      case "end"
         Screens.LightMenu Screens.MenuNear(the number of elements of sMenuNow["items"] + 1)
         return true
      case 65365
      case "pageup"
         Screens.LightMenu Screens.MenuPage(-1)
         return true
      case 65366
      case "pagedown"
         Screens.LightMenu Screens.MenuPage(1)
         return true
      case 65293
      case 65421
      case "return"
      case "enter"
         Screens.PickMenu sMenuLit
         return true
      case 65361
      case "left"
         return Screens.MenuArrow("left")
      case 65363
      case "right"
         return Screens.MenuArrow("right")
   end switch
   return false
end Screens.MenuKey

command Screens.PickMenu pLine, pX
   if not Screens.MenuShown() or not Screens.MenuCanLight(pLine) then exit Screens.PickMenu
   -- a click (pX: where, across the card): on a setting's "<" side it steps down, on its ">" side up
   put empty into sClickDir
   if pX is a number then put Screens.ClickSide(pLine, pX) into sClickDir
   -- s1-15: a click on the name being typed keeps it; on another line leaves it (nothing kept), then picks that line
   if sMenuTyping is an integer and sMenuTyping > 0 then
      if sMenuSrc[pLine] is sMenuTyping and sMenuNow["items"][pLine]["extra"] is empty then
         Screens.NameDone true
         exit Screens.PickMenu
      end if
      Screens.NameDone false
   end if
   Screens.LightMenu pLine
   send "Screens.TellPick pLine" to me in 0 milliseconds
end Screens.PickMenu

command Screens.TellPick pLine
   local tSrc, tDo, tName
   if not Screens.MenuShown() then exit Screens.TellPick
   -- the lines this library adds (s1-13): Back, No, Yes
   switch sMenuNow["items"][pLine]["extra"]
      case "back"
      case "no"
         get Screens.MenuBack()
         exit Screens.TellPick
      case "yes"
         put Screens.MenuSource(sMenuConfirm) into tSrc
         put sMenuName[sMenuConfirm] into tName
         put sMenuConfirm into sMenuLit
         put empty into sMenuConfirm
         Screens.MenuRedraw
         Screens.TellHost tSrc, tName
         exit Screens.TellPick
   end switch
   put Screens.MenuSource(pLine) into tSrc
   if tSrc is 0 then exit Screens.TellPick
   if Screens.ItemPart(sMenuOrig["items"][tSrc], "ask") is "name" then
      Screens.NameStart tSrc
      exit Screens.TellPick
   end if
   -- s1-26: a line of keys waits for the new key
   if Screens.ItemPart(sMenuOrig["items"][tSrc], "bind") is not empty and sMenuName[pLine] is not empty then
      Screens.BindStart pLine
      exit Screens.TellPick
   end if
   -- s1-17: a setting's line steps on; an option page opens over the menu (no file: the host hears it as before)
   if Screens.ItemPart(sMenuOrig["items"][tSrc], "set") is not empty then
      if sClickDir is -1 then
         Screens.SettingStep tSrc, -1, true
      else
         Screens.SettingStep tSrc, 1, true
      end if
      put empty into sClickDir
      exit Screens.TellPick
   end if
   put Screens.ItemPart(sMenuOrig["items"][tSrc], "do") into tDo
   if Screens.OpenPage(tSrc) then exit Screens.TellPick
   if tDo is "back" then
      -- nothing to go back to (the screen was shown by itself): the host hears it
      if not Screens.MenuBack() then Screens.TellHost tSrc
      exit Screens.TellPick
   end if
   if tDo is empty and Screens.MenuHasPage(tSrc) then
      Screens.MenuOpenPage tSrc
      exit Screens.TellPick
   end if
   if Screens.MenuAsksFirst(tSrc) then
      put pLine into sMenuConfirm
      put Screens.MenuList(sMenuOrig) into sMenuConfirmList
      -- No is lit first: the second of the three lines added at the end
      put the number of elements of sMenuNow["items"] + 2 into sMenuLit
      if sMenuPage > 0 then subtract 1 from sMenuLit
      put 1 into sMenuTop
      Screens.MenuRedraw
      Screens.TellPaged
      exit Screens.TellPick
   end if
   Screens.TellHost tSrc, sMenuName[pLine]
end Screens.TellPick

-- the host hears a pick: the item line, its id (one that was never saved has no id yet: the one it will get), its "do", and the
-- name of a line of a list (s1-08)
command Screens.TellHost pSrc, pName
   local tNow
   if pSrc is not an integer or pSrc < 1 then exit Screens.TellHost
   put Screens.MenuIds(sMenuOrig) into tNow
   if Screens.ItemPart(tNow["items"][pSrc], "do") is "script" and Screens.RunItem(tNow["items"][pSrc]["id"], pName, "menuPick") then exit Screens.TellHost
   if sMenuTarget is empty or sMenuMsg is empty or not exists(sMenuTarget) then exit Screens.TellHost
   dispatch sMenuMsg to sMenuTarget with pSrc, tNow["items"][pSrc]["id"], Screens.ItemPart(tNow["items"][pSrc], "do"), pName
end Screens.TellHost

-------------------------------------------------------------------- the frame: title, hint, boxes (s1-16)
-- The pause screen of today, as a file: "title  PAUSED  size 26", "hint  ...  size 12", "box  0,16,0  edge 128,255,128 2  blend 10
-- pad 30,14" (round it all; pad: beside, above / under), "line back  0,40,0  edge 128,255,128 1  wide 220  tall 52" (behind each
-- line, as wide and tall as that at the least), "lit back  128,255,128  edge 128,255,128 1" (behind the lit line). "off" at the end:
-- none. The title and the hint are in the menu's letters and colour, never lit.

-- a box's parts from its line, what is not there as a new menu has it: ["fill"] ["edge"] ["width"] ["blend"] ["padh"] ["padv"]
-- ["wide"] ["tall"] ["on"]; ["error"] true: a word it does not know
function Screens.BoxParts pValue, pKey
   local tA, tStart, tWord, tWant, tN
   if pKey is not empty then
      put Screens.NewMenu() into tStart
      if pValue is not tStart[pKey] then put Screens.BoxParts(tStart[pKey], empty) into tA
   end if
   if tA is not an array then
      put "0,0,0" into tA["fill"]
      put empty into tA["edge"]
      put 1 into tA["width"]
      put 0 into tA["blend"]
      put 0 into tA["padh"]
      put 0 into tA["padv"]
      put 0 into tA["wide"]
      put 0 into tA["tall"]
   end if
   put true into tA["on"]
   put Screens.OneSpace(pValue) into pValue
   repeat while pValue contains (comma & space) or pValue contains (space & comma)
      replace (comma & space) with comma in pValue
      replace (space & comma) with comma in pValue
   end repeat
   repeat for each word tWord in pValue
      switch
         case tWant is "edge" and tWord is a color and the number of items of tWord is 3
            put tWord into tA["edge"]
            put "width" into tWant
            break
         case tWant is "width" and tWord is an integer
            if tWord < 1 or tWord > kMenuLineMax then put true into tA["error"]
            put tWord + 0 into tA["width"]
            put empty into tWant
            break
         case tWant is "blend" or tWant is "wide" or tWant is "tall"
            if tWord is not an integer or tWord < 0 or (tWant is "blend" and tWord > 100) or tWord > 2000 then put true into tA["error"]
            put tWord + 0 into tA[tWant]
            put empty into tWant
            break
         case tWant is "pad"
            if the number of items of tWord is 1 then put tWord & comma & tWord into tWord
            if the number of items of tWord is not 2 or item 1 of tWord is not an integer or item 2 of tWord is not an integer then
               put true into tA["error"]
            else
               put item 1 of tWord + 0 into tA["padh"]
               put item 2 of tWord + 0 into tA["padv"]
            end if
            put empty into tWant
            break
         case tWord is among the items of "edge,blend,pad,wide,tall"
            put tWord into tWant
            break
         case tWord is "on" or tWord is "off"
            put tWord is "on" into tA["on"]
            put empty into tWant
            break
         case tWord is a color and the number of items of tWord is 3
            put tWord into tA["fill"]
            put empty into tWant
            break
         default
            put true into tA["error"]
      end switch
   end repeat
   if tWant is not empty and tWant is not "width" then put true into tA["error"]
   return tA
end Screens.BoxParts

-- a box's line as kept (empty: a mistake)
function Screens.BoxText pKey, pA
   local tOut
   if pA["error"] is true then return empty
   put pA["fill"] into tOut
   if pA["edge"] is not empty then put "  edge" && pA["edge"] && pA["width"] after tOut
   if pKey is "box" then put "  blend" && pA["blend"] & "  pad" && pA["padh"] & comma & pA["padv"] after tOut
   if pKey is "line back" then put "  wide" && pA["wide"] & "  tall" && pA["tall"] after tOut
   if pKey is not "box" and pKey is not "line back" and pA["blend"] > 0 then put "  blend" && pA["blend"] after tOut
   if not pA["on"] then put "  off" after tOut
   return tOut
end Screens.BoxText

-- a title's or a hint's words, and its size (none given: pSize, the menu's)
function Screens.FrameWords pValue
   if word -2 of pValue is "size" and the number of words of pValue > 2 then return word 1 to -3 of pValue
   return word 1 to -1 of pValue
end Screens.FrameWords

function Screens.FrameSize pValue, pSize
   if word -2 of pValue is "size" and word -1 of pValue is an integer then return word -1 of pValue
   return pSize
end Screens.FrameSize

-- the room the frame takes at this fit: ["top"] above the lines, ["bottom"] under them, ["side"] beside them, ["wide"] the
-- least width of the block (a line's box, the title, the hint), ["titleh"] ["hinth"] ["titlesize"] ["hintsize"] ["gap"]
-- ["backw"] ["backh"] ["padv"]
command Screens.FrameRoom pFit, pTitle, pTitleSize, pHint, pHintSize, pBoxA, pBackA, pMeasure, pVector, pVec, pLine, pSpace
   local tA, tPadV, tWas
   put 0 into tA["side"]
   put 0 into tPadV
   if pBoxA["on"] then
      put round(pBoxA["padh"] * pFit) into tA["side"]
      put round(pBoxA["padv"] * pFit) into tPadV
   end if
   put tPadV into tA["padv"]
   put max(2, round(10 * pFit)) into tA["gap"]
   put 0 into tA["wide"]
   put 0 into tA["titleh"]
   put 0 into tA["hinth"]
   if pBackA["on"] then
      put round(pBackA["wide"] * pFit) into tA["backw"]
      put round(pBackA["tall"] * pFit) into tA["backh"]
      put tA["backw"] into tA["wide"]
   end if
   if pTitle is not empty then
      put max(1, round(pTitleSize * pFit)) into tA["titlesize"]
      put round(tA["titlesize"] * 1.5) into tA["titleh"]
      -- the title and the hint may use the box's sides (the pause screen's hint is wider than its buttons)
      put max(tA["wide"], Screens.FrameWidth(pTitle, tA["titlesize"], pMeasure, pVector, pVec, pLine, pSpace) - 2 * tA["side"]) into tA["wide"]
   end if
   if pHint is not empty then
      put max(1, round(pHintSize * pFit)) into tA["hintsize"]
      put round(tA["hintsize"] * 1.8) into tA["hinth"]
      put max(tA["wide"], Screens.FrameWidth(pHint, tA["hintsize"], pMeasure, pVector, pVec, pLine, pSpace) - 2 * tA["side"]) into tA["wide"]
   end if
   put tPadV into tA["top"]
   if pTitle is not empty then add tA["titleh"] + tA["gap"] to tA["top"]
   put tPadV into tA["bottom"]
   if pHint is not empty then put tA["gap"] + tA["hinth"] + tPadV div 2 into tA["bottom"]
   return tA
end Screens.FrameRoom

function Screens.FrameWidth pText, pSize, pMeasure, pVector, pVec, pLine, pSpace
   if pVector then return item 1 of Screens.VectorBox(pText, pSize, pVec, pLine, pSpace)
   if pMeasure is empty then return 0
   set the textSize of pMeasure to pSize
   set the label of pMeasure to pText
   return the formattedWidth of pMeasure
end Screens.FrameWidth

command Screens.FrameMake pG, pLeft, pTop, pWide, pDepth, pShow, pPitch, pRoom, pBoxA, pBackA, pTitle, pHint, pFont, pStyle, pMenu, pVector, pVec, pLine, pSpace
   local tTop, tX, tY, s
   put pTop - pRoom["top"] into tTop
   if pBoxA["on"] then
      Screens.BoxGraphic pG, "ScreensBox", pBoxA
      set the rect of graphic "ScreensBox" of pG to pLeft - pRoom["side"], tTop, pLeft + pWide + pDepth + pRoom["side"], pTop + pShow * pPitch + pDepth + pRoom["bottom"]
   end if
   if pBackA["on"] then
      put pLeft + (pWide - pRoom["backw"]) div 2 into tX
      repeat with s = 1 to pShow
         Screens.BoxGraphic pG, "ScreensMenuBox_s" & s, pBackA
         put pTop + (s - 1) * pPitch + (pPitch - pRoom["backh"]) div 2 into tY
         set the rect of graphic ("ScreensMenuBox_s" & s) of pG to tX, tY, tX + pRoom["backw"], tY + pRoom["backh"]
         put the long id of graphic ("ScreensMenuBox_s" & s) of pG into sMenuSlots[s]["box"]
      end repeat
   end if
   if pTitle is not empty then Screens.FrameText pG, "ScreensTitle", pTitle, pRoom["titlesize"], pLeft - pRoom["side"], tTop + pRoom["padv"], pWide + pDepth + 2 * pRoom["side"], pRoom["titleh"], pFont, pStyle, pMenu, pVector, pVec, pLine, pSpace
   if pHint is not empty then Screens.FrameText pG, "ScreensHint", pHint, pRoom["hintsize"], pLeft - pRoom["side"], pTop + pShow * pPitch + pDepth + pRoom["gap"], pWide + pDepth + 2 * pRoom["side"], pRoom["hinth"], pFont, pStyle, pMenu, pVector, pVec, pLine, pSpace
   Screens.ResetTemplates
end Screens.FrameMake

-- a box: its fill, its edge (none: no edge), see-through as its blend
command Screens.BoxGraphic pG, pName, pA
   reset the templateGraphic
   set the style of the templateGraphic to "rectangle"
   set the filled of the templateGraphic to true
   set the opaque of the templateGraphic to true
   set the traversalOn of the templateGraphic to false
   create graphic pName in pG
   Screens.BoxColours the long id of graphic pName of pG, pA
   reset the templateGraphic
end Screens.BoxGraphic

command Screens.BoxColours pC, pA
   set the backgroundColor of pC to pA["fill"]
   if pA["edge"] is empty then
      set the lineSize of pC to 0
   else
      set the lineSize of pC to pA["width"]
      set the foregroundColor of pC to pA["edge"]
   end if
   set the blendLevel of pC to pA["blend"]
end Screens.BoxColours

-- a line's box, lit or not
command Screens.BoxDress pC, pLit
   local tA
   if pLit then put Screens.BoxParts(sMenuNow["lit back"], "lit back") into tA
   if not pLit or not tA["on"] then put Screens.BoxParts(sMenuNow["line back"], "line back") into tA
   Screens.BoxColours pC, tA
end Screens.BoxDress

-- the title or the hint, centred over the block, in the menu's letters and colour
command Screens.FrameText pG, pName, pText, pSize, pLeft, pTop, pWide, pTall, pFont, pStyle, pMenu, pVector, pVec, pLine, pSpace
   local tBox, tAt, tY
   if not pVector then
      Screens.MenuWord pG, pName, pText, pFont, pStyle, "center", pMenu["color"]
      put the result into tBox
      set the textSize of tBox to pSize
      set the rect of tBox to pLeft, pTop, pLeft + pWide, pTop + pTall
      set the outerGlow of tBox to Screens.MenuEffect("glow", Screens.FrameGlow(pName, pMenu))
      exit Screens.FrameText
   end if
   put Screens.VectorWord(pText, pSize, pVec, pLine, pSpace) into tBox
   put pLeft + (pWide - tBox["width"]) div 2 into tAt
   put pTop + (pTall - tBox["height"]) div 2 into tY
   reset the templateGraphic
   set the style of the templateGraphic to "polygon"
   set the filled of the templateGraphic to false
   set the lineSize of the templateGraphic to Screens.VectorLine(pVec, pLine)
   set the capStyle of the templateGraphic to "round"
   set the joinStyle of the templateGraphic to "round"
   set the foregroundColor of the templateGraphic to pMenu["color"]
   set the traversalOn of the templateGraphic to false
   create graphic pName in pG
   set the points of graphic pName of pG to Screens.VectorAt(tBox["front"], tAt, tY)
   set the outerGlow of graphic pName of pG to Screens.MenuEffect("glow", Screens.FrameGlow(pName, pMenu))
   reset the templateGraphic
end Screens.FrameText

-- s1-02 (21 Dec 2026): the title and the hint glow as the lines do (black letters, the keepsake look, show by their glow alone);
-- the title with its own "title glow" when the file has one
function Screens.FrameGlow pName, pMenu
   if pName is "ScreensTitle" and pMenu["title glow"] is not empty then return pMenu["title glow"]
   return pMenu["glow"]
end Screens.FrameGlow

-- the glow of the title or the hint for a host that paints: as Screens.SceneFx, no shadow
function Screens.SceneFrameFx pC
   local tA
   put the outerGlow of pC into tA
   if tA["size"] is not a number or tA["size"] < 1 then return tab
   return tab & Screens.RGB(tA["color"]) && tA["size"]
end Screens.SceneFrameFx

-- a box for a host that paints (Screens.MenuScene): its inside, then its edge as four thin rects
function Screens.SceneBox pC
   local tR, tOut, tA, tW, tE
   put the rect of pC into tR
   put round((100 - the blendLevel of pC) * 255 / 100) into tA
   put "rect" & tab & tR & tab & Screens.RGB(the backgroundColor of pC) & comma & tA & return into tOut
   put the lineSize of pC into tW
   if tW < 1 then return tOut
   put Screens.RGB(the foregroundColor of pC) & ",255" into tE
   put "rect" & tab & item 1 of tR, item 2 of tR, item 3 of tR, item 2 of tR + tW & tab & tE & return after tOut
   put "rect" & tab & item 1 of tR, item 4 of tR - tW, item 3 of tR, item 4 of tR & tab & tE & return after tOut
   put "rect" & tab & item 1 of tR, item 2 of tR, item 1 of tR + tW, item 4 of tR & tab & tE & return after tOut
   put "rect" & tab & item 3 of tR - tW, item 2 of tR, item 3 of tR, item 4 of tR & tab & tE & return after tOut
   return tOut
end Screens.SceneBox

-- a host whose card has a script under the menu (a game's): the menu's group takes the mouse itself, the card hears nothing
command Screens.MenuOwnMouse pOn
   put pOn is true into sMenuOwnMouse
   if pOn is "lines" then put "lines" into sMenuOwnMouse      -- s1-31: only its lines
end Screens.MenuOwnMouse

-- a click in the group (Screens.MenuOwnMouse): its line is picked a moment later (the pick may take the group away)
command Screens.MenuClick pControl
   local tLine
   put Screens.MenuMouseLine(pControl) into tLine
   if tLine > 0 then send "Screens.PickMenu tLine, the mouseH" to me in 0 milliseconds
   -- s1-02: beside every line: the host's (its "..." lies over the veil, the click reached the veil)
   if tLine is 0 and sMenuTarget is not empty and exists(sMenuTarget) then dispatch "Screens.MenuMiss" to sMenuTarget with the mouseH, the mouseV
end Screens.MenuClick

-- a menu file by its name: the game's own (<pGame>_<pName>.txt), else ours (default_<pName>.txt), in GUI/Menus of a Data
-- folder, the player's own first. Empty: none
function Screens.MenuFile pName, pGame, pRoots
   local tNames
   if pGame is not empty then put "GUI/Menus/" & pGame & "_" & pName & ".txt" & return into tNames
   put "GUI/Menus/default_" & pName & ".txt" after tNames
   if pRoots is empty then put sMenuRoots into pRoots      -- the tests' own Data folders (Screens.MenuDataRoots)
   return Screens.PageFile(tNames, empty, empty, empty, pRoots)
end Screens.MenuFile

-------------------------------------------------------------------- a game's overlay (s1-31, 21 Dec 2026)
-- One at a time: the game's in the Game Player or the xt3d bench. A stack of its own holds a second copy of this script, its group is
-- "ScreensOverlay", so the pause menu, the glow panel and the option pages of this copy know nothing of it.

constant kOverlayLib = "ScreensOverlayLib"
local sOverlay                              -- ["menu"] as read, ["file"]

function Screens.OverlayFile pGame
   local tFile
   if pGame is empty then return empty
   put Screens.MenuFile("overlay", pGame) into tFile
   if tFile ends with ("/" & pGame & "_overlay.txt") then return tFile
   return empty
end Screens.OverlayFile

command Screens.OverlayOpen pFile, pCard, pRect, pHost, pMessage, pAsk, pList, pPainted
   local tMenu, tWas, tDefault, tWhy, tScript
   put Screens.LoadMenu(pFile) into tMenu
   if tMenu["error"] is not empty then return tMenu["error"]
   put 0 into tMenu["fade"]
   if there is not a stack kOverlayLib then
      put the script of me into tScript
      put the defaultStack into tDefault
      put the lockMessages into tWas
      set the lockMessages to true          -- a new window's messages would end the game (ISSUES 0070)
      create invisible stack kOverlayLib
      set the destroyStack of stack kOverlayLib to true
      set the script of stack kOverlayLib to tScript
      put the result into tWhy
      set the lockMessages to tWas
      if tDefault is not empty and there is a stack tDefault then set the defaultStack to tDefault
      if tWhy is not empty then
         Screens.OverlayClose
         return "the overlay's copy of lib_screens:" && line 1 of tWhy
      end if
   else
      dispatch "Screens.ClearMenu" to stack kOverlayLib with pCard
   end if
   dispatch "Screens.SetHome" to stack kOverlayLib with Screens.Home()
   dispatch "Screens.SetLayer" to stack kOverlayLib with "ScreensOverlay"
   dispatch "Screens.MenuScriptsRun" to stack kOverlayLib with false      -- one stack holds the menu's script: the pause menu's
   dispatch "Screens.MenuPainted" to stack kOverlayLib with (pPainted is true)
   if pPainted is true then
      dispatch "Screens.MenuOwnMouse" to stack kOverlayLib with false
   else
      dispatch "Screens.MenuOwnMouse" to stack kOverlayLib with "lines"
   end if
   dispatch "Screens.MenuHost" to stack kOverlayLib with pHost, pMessage, pAsk, pList
   dispatch "Screens.FxHold" to stack kOverlayLib with false
   put tMenu into sOverlay["menu"]
   put pFile into sOverlay["file"]
   put pCard into sOverlay["card"]
   Screens.EffectsTo kOverlayLib
   dispatch "Screens.BuildMenu" to stack kOverlayLib with tMenu, pCard, pRect
   return empty
end Screens.OverlayOpen

command Screens.OverlayClose
   local tWas, tErr
   if sFxTo is kOverlayLib then put empty into sFxTo
   if there is a stack kOverlayLib then
      put the lockMessages into tWas
      set the lockMessages to true
      try
         dispatch "Screens.ClearMenu" to stack kOverlayLib with sOverlay["card"]
      catch tErr
      end try
      try
         delete stack kOverlayLib
      catch tErr
      end try
      set the lockMessages to tWas
   end if
   put empty into sOverlay
end Screens.OverlayClose

function Screens.OverlayShown
   if sOverlay is empty or there is not a stack kOverlayLib then return false
   dispatch function "Screens.MenuShown" to stack kOverlayLib
   return the result is true
end Screens.OverlayShown

command Screens.OverlayStep
   if sOverlay is not empty and there is a stack kOverlayLib then dispatch "Screens.FxStep" to stack kOverlayLib
end Screens.OverlayStep

command Screens.OverlayHold pOn
   if sOverlay is not empty and there is a stack kOverlayLib then dispatch "Screens.FxHold" to stack kOverlayLib with pOn
end Screens.OverlayHold

command Screens.OverlayMouse pX, pY
   if not Screens.OverlayShown() then exit Screens.OverlayMouse
   dispatch function "Screens.MenuControlAt" to stack kOverlayLib with pX, pY
   if the result is not empty then dispatch "Screens.MenuHover" to stack kOverlayLib with the result
end Screens.OverlayMouse

function Screens.OverlayClick pX, pY
   local tLine
   if not Screens.OverlayShown() then return false
   dispatch function "Screens.MenuControlAt" to stack kOverlayLib with pX, pY
   if the result is empty then return false
   dispatch function "Screens.MenuMouseLine" to stack kOverlayLib with the result
   put the result into tLine
   dispatch function "Screens.MenuCanLight" to stack kOverlayLib with tLine
   if the result is not true then return false
   dispatch "Screens.PickMenu" to stack kOverlayLib with tLine, pX
   return true
end Screens.OverlayClick

-- the console line of a pick (its line in the file and its id: on an option page the lines are others), empty: none
function Screens.OverlayRuns pLine, pId
   local tMenu
   put Screens.MenuIds(sOverlay["menu"]) into tMenu
   if tMenu["items"][pLine]["id"] is not pId then return empty
   return Screens.ItemPart(tMenu["items"][pLine], "runs")
end Screens.OverlayRuns

function Screens.OverlayScene
   if not Screens.OverlayShown() then return empty
   dispatch function "Screens.MenuScene" to stack kOverlayLib
   return the result
end Screens.OverlayScene

-------------------------------------------------------------------- a name to type (s1-15)
-- An item with "ask: name" is a box typed in place: a pick starts it (the line keeps the lit look, its "*" becomes the name and a
-- "_"), Return or a click on it ends it and the host hears the pick with the name (as a filled line's name); Escape, or a pick of
-- another line, leaves it and keeps nothing. Every key goes to the name meanwhile, none to the game (Screens.MenuKey says true).

-- the words of an item line with a name in them: where "*" is, else after the words
function Screens.NameLabel pLabel, pName
   if pLabel contains "*" then
      replace "*" with pName in pLabel
      return pLabel
   end if
   return pLabel && pName
end Screens.NameLabel

-- what shows in the item line pSrc: the name being typed and "_", else the name given, else "..."
function Screens.NameShown pSrc
   if sMenuTyping is pSrc and pSrc > 0 then return sMenuTyped & "_"
   if sMenuNames[pSrc] is not empty then return sMenuNames[pSrc]
   return "..."
end Screens.NameShown

-- the words a line is measured with: a name line has room for a name
function Screens.MeasureWords pItem
   if pItem["measure"] is not empty then return pItem["measure"]
   return pItem["label"]
end Screens.MeasureWords

-- the item line (of the menu as written) a name is typed in; 0: none. What is typed so far
function Screens.MenuTyping
   if not Screens.MenuShown() then return 0
   return sMenuTyping
end Screens.MenuTyping

function Screens.MenuTyped
   return sMenuTyped
end Screens.MenuTyped

-- the name given in the item line pSrc (empty: none yet); the host may give one first (the name used last time)
function Screens.MenuNameOf pSrc
   return sMenuNames[pSrc]
end Screens.MenuNameOf

command Screens.SetMenuName pSrc, pName
   if pSrc is not an integer or pSrc < 1 then exit Screens.SetMenuName
   put Screens.SafeName(pName) into sMenuNames[pSrc]
   Screens.NameShow pSrc
end Screens.SetMenuName

-- a name that is safe as a file's name: no \ / : * ? " < > | or control characters, one space between words, none at either end,
-- no dot at the end, at most 20 letters; CON, PRN, AUX, NUL, COM1..9, LPT1..9 get a "_" (Windows keeps those names)
function Screens.SafeName pText
   local tOut, tBase, c
   repeat for each char c in pText
      if Screens.NameChar(c) then put c after tOut
   end repeat
   put Screens.OneSpace(tOut) into tOut
   put char 1 to kNameMax of tOut into tOut
   repeat while tOut is not empty and (char -1 of tOut is "." or char -1 of tOut is space)
      delete char -1 of tOut
   end repeat
   repeat while char 1 of tOut is "." or char 1 of tOut is space
      delete char 1 of tOut
   end repeat
   -- the name before its first dot is what Windows looks at: CON.txt is CON too
   set the itemDelimiter to "."
   put item 1 of tOut into tBase
   set the itemDelimiter to comma
   if tBase is among the items of "CON,PRN,AUX,NUL,COM1,COM2,COM3,COM4,COM5,COM6,COM7,COM8,COM9,LPT1,LPT2,LPT3,LPT4,LPT5,LPT6,LPT7,LPT8,LPT9" then
      put "_" after char (the number of chars of tBase) of tOut
      put char 1 to kNameMax of tOut into tOut
   end if
   return tOut
end Screens.SafeName

function Screens.NameChar pChar
   local n
   if the number of chars of pChar is not 1 then return false
   put charToNum(pChar) into n
   if n < 32 or n is 127 then return false
   if pChar is quote then return false
   return not (kNameBad contains pChar)
end Screens.NameChar

-- the letter a key types: a key's name of one letter, or its raw number (32..126, the keypad's digits); empty: none
function Screens.KeyChar pKey
   if the number of chars of pKey is 1 then return pKey
   if pKey is not an integer then
      if pKey is "space" then return space
      return empty
   end if
   if pKey >= 32 and pKey <= 126 then return numToChar(pKey)
   if pKey >= 65456 and pKey <= 65465 then return numToChar(pKey - 65456 + 48)
   return empty
end Screens.KeyChar

command Screens.NameStart pSrc
   put pSrc into sMenuTyping
   put sMenuNames[pSrc] into sMenuTyped
   Screens.NameShow pSrc
   Screens.TellNaming "start"
end Screens.NameStart

-- a key while a name is typed: always the name's (true)
function Screens.NameKey pKey
   local c
   switch pKey
      case 65307
      case "escape"
         Screens.NameDone false
         return true
      case 65293
      case 65421
      case "return"
      case "enter"
         Screens.NameDone true
         return true
      case 65288
      case 65535
      case "backspace"
      case "delete"
         if sMenuTyped is empty then return true
         delete char -1 of sMenuTyped
         break
      default
         put Screens.KeyChar(pKey) into c
         if not Screens.NameChar(c) then return true
         if the number of chars of sMenuTyped >= kNameMax then return true
         -- no space first, never two together
         if c is space and (sMenuTyped is empty or char -1 of sMenuTyped is space) then return true
         put c after sMenuTyped
   end switch
   Screens.NameShow sMenuTyping
   Screens.TellNaming "typed"
   return true
end Screens.NameKey

-- the name ends: pKeep true (Return, a click on it): made safe, kept, and the host hears the pick with it; an empty name, or
-- pKeep false (Escape, another line picked): nothing kept, the name before stays
command Screens.NameDone pKeep
   local tSrc, tName
   put sMenuTyping into tSrc
   if tSrc is not an integer or tSrc < 1 then exit Screens.NameDone
   if pKeep then put Screens.SafeName(sMenuTyped) into tName
   put 0 into sMenuTyping
   put empty into sMenuTyped
   if tName is not empty then put tName into sMenuNames[tSrc]
   Screens.NameShow tSrc
   if tName is empty then
      Screens.TellNaming "left", tSrc
      exit Screens.NameDone
   end if
   Screens.TellNaming "done", tSrc, tName
   Screens.TellHost tSrc, tName
end Screens.NameDone

-- the item line pSrc's words again, in place (only that line is touched: quick over a game, and painted hosts see it next frame)
command Screens.NameShow pSrc
   local r, s
   if not Screens.MenuShown() then exit Screens.NameShow
   repeat with r = 1 to the number of elements of sMenuNow["items"]
      if sMenuSrc[r] is pSrc and sMenuNow["items"][r]["extra"] is empty then exit repeat
   end repeat
   if r > the number of elements of sMenuNow["items"] then exit Screens.NameShow
   put Screens.NameLabel(sMenuOrig["items"][pSrc]["label"], Screens.NameShown(pSrc)) into sMenuNow["items"][r]["label"]
   put Screens.MenuSlotOf(r) into s
   if s is 0 then exit Screens.NameShow
   lock screen
   Screens.MenuFillSlot s
   Screens.MenuDress r, r is sMenuLit
   unlock screen
end Screens.NameShow

-- the host hears dispatch "Screens.MenuNaming" with "start", "typed", "left" or "done", the item line's words, and the name
command Screens.TellNaming pKind, pSrc, pName
   if pSrc is empty then put sMenuTyping into pSrc
   if pName is empty and pKind is not "left" then put sMenuTyped into pName
   if sMenuTarget is empty or not exists(sMenuTarget) then exit Screens.TellNaming
   dispatch "Screens.MenuNaming" to sMenuTarget with pKind, sMenuOrig["items"][pSrc]["label"], pName
end Screens.TellNaming

-------------------------------------------------------------------- pages, Back and "Are you sure?" (s1-13)

-- the item line pSrc (of the menu as written) has indented lines under it
function Screens.MenuHasPage pSrc
   if pSrc is not an integer or pSrc < 1 then return false
   if sMenuOrig["items"][pSrc]["label"] is empty then return false
   if pSrc + 1 > the number of elements of sMenuOrig["items"] then return false
   return sMenuOrig["items"][pSrc + 1]["level"] > sMenuOrig["items"][pSrc]["level"]
end Screens.MenuHasPage

-- is the item line pSrc a line of the page that shows: one step deeper than the page's item, inside its block
function Screens.MenuOnPage pSrc
   local tLevel, j
   if pSrc is not an integer or pSrc < 1 then return false
   if sMenuPage is not an integer or sMenuPage < 1 then return sMenuOrig["items"][pSrc]["level"] is 0
   if pSrc <= sMenuPage then return false
   put sMenuOrig["items"][sMenuPage]["level"] into tLevel
   repeat with j = sMenuPage + 1 to pSrc
      if sMenuOrig["items"][j]["level"] <= tLevel then return false
   end repeat
   return sMenuOrig["items"][pSrc]["level"] is tLevel + 1
end Screens.MenuOnPage

-- the words of every line of the page that shows, a line each (the ones scrolled away too); the words of the lit one
function Screens.MenuPageLines
   local tOut, i
   if not Screens.MenuShown() then return empty
   repeat with i = 1 to the number of elements of sMenuRows
      put sMenuNow["items"][sMenuRows[i]]["label"] & return after tOut
   end repeat
   return char 1 to -2 of tOut
end Screens.MenuPageLines

function Screens.MenuLitWords
   if not Screens.MenuShown() or sMenuLit < 1 then return empty
   return sMenuNow["items"][sMenuLit]["label"]
end Screens.MenuLitWords

function Screens.MenuPageOf
   if sMenuPage is an integer then return sMenuPage
   return 0
end Screens.MenuPageOf

function Screens.MenuAsking
   if sMenuConfirm is empty then return 0
   return Screens.MenuSource(sMenuConfirm)
end Screens.MenuAsking

command Screens.MenuOpenPage pSrc
   local i
   if not Screens.MenuShown() or not Screens.MenuHasPage(pSrc) then exit Screens.MenuOpenPage
   if sMenuPage is not an integer then put 0 into sMenuPage
   put sMenuPage & comma & sMenuTop & return after sMenuTrail
   put pSrc into sMenuPage
   put empty into sMenuConfirm
   put 1 into sMenuTop
   -- the page's first line is lit (the nearest one that can be, when it is grey)
   put 0 into sMenuLit
   repeat with i = 1 to the number of elements of sMenuSrc
      if sMenuSrc[i] > pSrc then
         put i into sMenuLit
         exit repeat
      end if
   end repeat
   Screens.MenuRedraw
   Screens.TellPaged
end Screens.MenuOpenPage

-- Back, No, Escape: out of "Are you sure?" (the line asked about lit again), else the page before (the item of this page lit)
function Screens.MenuBack
   local tLast, tWas, i
   if not Screens.MenuShown() then return false
   if sMenuConfirm is not empty then
      put sMenuConfirm into sMenuLit
      put empty into sMenuConfirm
      Screens.MenuRedraw
      Screens.TellPaged
      return true
   end if
   if sMenuPage is not an integer or sMenuPage < 1 then return Screens.PopPage()
   put sMenuPage into tWas
   put line -1 of sMenuTrail into tLast
   delete line -1 of sMenuTrail
   put item 1 of tLast into sMenuPage
   if sMenuPage is not an integer then put 0 into sMenuPage
   put item 2 of tLast into sMenuTop
   put 0 into sMenuLit
   repeat with i = 1 to the number of elements of sMenuSrc
      if sMenuSrc[i] is tWas then
         put i into sMenuLit
         exit repeat
      end if
   end repeat
   Screens.MenuRedraw
   Screens.TellPaged
   return true
end Screens.MenuBack

-- does a pick of the item line pSrc ask "Are you sure?" first
function Screens.MenuAsksFirst pSrc
   local tAsk, tDo
   put Screens.ItemPart(sMenuOrig["items"][pSrc], "ask") into tAsk
   if tAsk is "no" then return false
   if tAsk is "yes" then return true
   put Screens.ItemPart(sMenuOrig["items"][pSrc], "do") into tDo
   if tDo is among the items of kAskFirst then return true
   -- saving over a game that is there
   if tDo is "save game" then return Screens.MenuNeedHas("saved game")
   return false
end Screens.MenuAsksFirst

-- the host's answer to one need (as Screens.AskMenu asks it); no host: false
function Screens.MenuNeedHas pNeed
   local tErr
   if sMenuTarget is empty or sMenuAsk is empty or not exists(sMenuTarget) then return false
   try
      dispatch function sMenuAsk to sMenuTarget with pNeed
      if it is "handled" then return the result is true
   catch tErr
   end try
   return false
end Screens.MenuNeedHas

-- the same menu again in the same place, on the page that is to show now
command Screens.MenuRedraw
   if not Screens.MenuShown() then exit Screens.MenuRedraw
   Screens.BuildMenu sMenuOrig, sMenuCard, sMenuRect, sMenuBackArg
end Screens.MenuRedraw

-- the host hears what shows now: "first", "page" or "ask", and the words of the item line it is for
command Screens.TellPaged
   local tKind, tSrc
   if sMenuTarget is empty or not exists(sMenuTarget) then exit Screens.TellPaged
   if sMenuConfirm is not empty then
      put "ask" into tKind
      put Screens.MenuSource(sMenuConfirm) into tSrc
   else if sMenuPage > 0 then
      put "page" into tKind
      put sMenuPage into tSrc
   else
      put "first" into tKind
      put 0 into tSrc
   end if
   -- s1-17: an option page over the menu, on its first level: "page" and its title
   if tKind is "first" and Screens.PageDepth() > 0 then
      dispatch "Screens.MenuPaged" to sMenuTarget with "page", Screens.FrameWords(sMenuOrig["title"])
      exit Screens.TellPaged
   end if
   if tSrc > 0 then
      dispatch "Screens.MenuPaged" to sMenuTarget with tKind, sMenuOrig["items"][tSrc]["label"]
   else
      dispatch "Screens.MenuPaged" to sMenuTarget with tKind, empty
   end if
end Screens.TellPaged

-- one item in its Normal or its Lit look, or grey: the Normal one, without its colour, shadow and glow. Shadow and glow go on the
-- control that lies deepest: on a 3D menu a glow on the words themselves would cover the dark copies
command Screens.MenuDress pLine, pLit
   local tG, tLook, tBase, tName, tColor, tShadow, tGlow, d
   put the long id of group (Screens.LayerName()) of sMenuCard into tG
   put "ScreensMenu_" & pLine into tBase
   if there is not a button tBase of tG then exit Screens.MenuDress
   if sMenuGrey[pLine] is true then
      put Screens.Greyed(sMenuNow["color"]) into tColor
   else
      if pLit then put "lit " into tLook
      put sMenuNow[tLook & "color"] into tColor
      put Screens.MenuEffect("shadow", sMenuNow[tLook & "shadow"]) into tShadow
      put Screens.MenuEffect("glow", sMenuNow[tLook & "glow"]) into tGlow
   end if
   set the foregroundColor of button tBase of tG to tColor
   -- s1-16: the box behind the line: the lit one's look when lit (and "lit back" is on)
   if there is a graphic ("ScreensMenuBox_" & pLine) of tG then Screens.BoxDress the long id of graphic ("ScreensMenuBox_" & pLine) of tG, pLit and sMenuGrey[pLine] is not true
   -- "picture mouseover on": the lit line's picture wears the lit look's shadow and glow too
   if there is an image ("ScreensMenuPic_" & pLine) of tG then
      if pLit and sMenuNow["picture mouseover"] is "on" and sMenuGrey[pLine] is not true then
         set the dropShadow of image ("ScreensMenuPic_" & pLine) of tG to tShadow
         set the outerGlow of image ("ScreensMenuPic_" & pLine) of tG to tGlow
      else
         set the dropShadow of image ("ScreensMenuPic_" & pLine) of tG to empty
         set the outerGlow of image ("ScreensMenuPic_" & pLine) of tG to empty
      end if
   end if
   if there is a graphic ("ScreensMenuLines_" & pLine) of tG then
      -- vector letters; the 3D's back has the front's lines in it too, so its glow goes round the whole of it
      put "ScreensMenuLines_" & pLine into tBase
      set the foregroundColor of graphic tBase of tG to tColor
      if there is a graphic ("ScreensMenuBack_" & pLine) of tG then
         put "ScreensMenuBack_" & pLine into tBase
         set the foregroundColor of graphic tBase of tG to Screens.Darker(tColor)
      end if
      set the dropShadow of graphic tBase of tG to tShadow
      set the outerGlow of graphic tBase of tG to tGlow
      exit Screens.MenuDress
   end if
   repeat with d = 1 to 5
      put "ScreensMenuBack_" & pLine & "_" & d into tName
      if there is not a button tName of tG then exit repeat
      set the foregroundColor of button tName of tG to Screens.Darker(tColor)
      put tName into tBase
   end repeat
   set the dropShadow of button tBase of tG to tShadow
   set the outerGlow of button tBase of tG to tGlow
end Screens.MenuDress

-- the engine's own settings for a shadow or glow; empty: none. Smaller with a menu that was drawn smaller to fit
function Screens.MenuEffect pKind, pValue
   local tA, tSize
   if not Screens.MenuPart(pValue, "on") then return empty
   put max(1, round(Screens.MenuPart(pValue, "size") * sMenuFit)) into tSize
   put Screens.MenuPart(pValue, "color") into tA["color"]
   put "normal" into tA["blendMode"]
   put 255 into tA["opacity"]
   put "gaussian" into tA["filter"]
   put tSize into tA["size"]
   if pKind is "shadow" then
      put 0 into tA["spread"]
      put tSize into tA["distance"]
      put 45 into tA["angle"]
   else
      put 64 into tA["spread"]
   end if
   return tA
end Screens.MenuEffect

function Screens.MenuPart pValue, pPart
   switch pPart
      case "color"
         return word 1 of pValue
      case "size"
         return word 3 of pValue
      case "on"
         return pValue is not empty and word 4 of pValue is not "off"
   end switch
   return empty
end Screens.MenuPart

-- one see-through button holding a menu line's words; it is the new button
command Screens.MenuWord pGroup, pName, pLabel, pFont, pStyle, pAlign, pColor
   Screens.Template "button", pColor, "0,0,0"
   set the style of the templateButton to "transparent"
   set the opaque of the templateButton to false
   set the showBorder of the templateButton to false
   set the textStyle of the templateButton to pStyle
   set the textAlign of the templateButton to pAlign
   if pFont is not empty then set the textFont of the templateButton to pFont
   create button pName in pGroup
   set the label of it to pLabel
   return it
end Screens.MenuWord

-------------------------------------------------------------------- vector letters (s1-22)
-- Letters made of lines, as on the games' own screens: each is a few strokes on a grid 4 wide and 6 high ("06 20 46|03 43" = two
-- strokes, each point a digit across and a digit down). The shapes are the one table of all
-- our programs, LIB_FONT/Data/Scripts/GUI/Text/letters.txt; a copy is built in below. Capitals only. Everything here is sums, no engine needed: a game or another engine can draw the same lines.
-- pStyle is a comma list: one of Screens.VectorStyles() and any of bold, italic, underline, 3d

--
-- The styles: a folder each in LIB_FONT/Data/Scripts/GUI/Text (Wide/wide_001.txt), a small script with Text.Width (how wide a letter
-- is, 1 = as drawn) and / or Text.Strokes pPoints, pUnit, pLine (the same lines drawn another way). Ours are built in below, made
-- from those files. A folder of the user's own, Documents/Vibecode3D/Data/Scripts/GUI/Text/<Style>/<any>_001.txt, is a new style in
-- the Maker's list, or another way to draw one of ours; the highest number is used. A style that fails draws as ours, else plain.

local sVector
local sTextFolders                             -- set by a test: folders, a line each (empty: LIB_FONT's and the user's)
local sStyles, sStyleId, sStyleWide, sStyleFaults   -- the list; by style: the button with its script, its width; what went wrong

-- where letters.txt and the styles are, ours first, the user's last (it wins)
function Screens.TextFolders
   local tOurs
   if sTextFolders is not empty then return sTextFolders
   put Screens.Home() into tOurs
   set the itemDelimiter to "/"
   put item 1 to -4 of tOurs & "/LIB_FONT/Data/Scripts/GUI/Text" into tOurs
   return tOurs & return & specialFolderPath("documents") & "/Vibecode3D/Data/Scripts/GUI/Text"
end Screens.TextFolders

-- read them again (after a change); pFolders: other folders, for a test
command Screens.UseTextFolders pFolders
   put pFolders into sTextFolders
   put empty into sVector
   put empty into sStyles
   if there is a stack "ScreensTextStyles" then delete stack "ScreensTextStyles"
end Screens.UseTextFolders

function Screens.TextRead pFile
   local tText
   if there is not a file pFile then return empty
   put textDecode(url ("binfile:" & pFile), "UTF-8") into tText
   replace numToChar(13) & numToChar(10) with return in tText
   replace numToChar(13) with return in tText
   return tText
end Screens.TextRead

-- the styles with a script of their own in a folder: the user's, and any of LIB_FONT's that is not built in yet
command Screens.FindStyles
   local tFolder, tOurs, tName, tFile, tBest, tText, tNew, tWhy, tErr
   put kVectorStyles into sStyles
   put empty into sStyleId
   put empty into sStyleWide
   put empty into sStyleFaults
   put line 1 of Screens.TextFolders() into tOurs
   repeat for each line tFolder in Screens.TextFolders()
      if there is not a folder tFolder then next repeat
      put folders(tFolder) into tNew
      sort lines of tNew
      repeat for each line tName in tNew
         if not matchText(tName, "^[A-Za-z0-9][A-Za-z0-9_-]*$") then next repeat
         if tName is among the items of "bold,italic,underline,3d" then next repeat
         if tFolder is tOurs and sTextFolders is empty and tName is among the items of kVectorStyles then next repeat
         put empty into tBest
         put files(tFolder & "/" & tName) into tText
         sort lines of tText
         repeat for each line tFile in tText
            if matchText(tFile, "(?i)_[0-9]+[.]txt$") then put tFile into tBest
         end repeat
         if tBest is empty then next repeat
         put Screens.TextRead(tFolder & "/" & tName & "/" & tBest) into tText
         put Screens.ScriptMistake(tText) into tWhy
         if tWhy is empty and not matchText(tText, "(?im)^\s*function\s+Text[.](Width|Strokes)\b") then put "no function Text.Width or Text.Strokes" into tWhy
         if tWhy is not empty then
            put tName & ":" && tWhy & return after sStyleFaults
            next repeat
         end if
         put Screens.StyleButton(tName) into sStyleId[tName]
         set the script of sStyleId[tName] to tText
         if tName is not among the items of sStyles then put comma & tName after sStyles
      end repeat
   end repeat
end Screens.FindStyles

function Screens.StyleButton pName
   local tWas
   put the defaultStack into tWas
   if there is not a stack "ScreensTextStyles" then
      create invisible stack "ScreensTextStyles"
      set the destroyStack of stack "ScreensTextStyles" to true
   end if
   if there is not a button pName of card 1 of stack "ScreensTextStyles" then
      set the defaultStack to "ScreensTextStyles"
      create invisible button pName
   end if
   set the defaultStack to tWas
   return the long id of button pName of card 1 of stack "ScreensTextStyles"
end Screens.StyleButton

-- what went wrong with a style's script, a line each
function Screens.StyleFaults
   return sStyleFaults
end Screens.StyleFaults

-- the style among the words of pStyle ("Wide,bold" -> Wide)
function Screens.StyleOf pStyle
   local tItem
   if sStyles is empty then Screens.FindStyles
   repeat for each item tItem in pStyle
      if tItem is among the items of sStyles then return tItem
   end repeat
   return "Plain"
end Screens.StyleOf

-- one of a style's two functions, "Width" or "Strokes": its own script's, else the one built in; empty: it has none, or it failed
function Screens.StyleAsk pName, pWhat, pPoints, pUnit, pLine
   local tGot, tErr
   if sStyleId[pName] is not empty then
      try
         dispatch function ("Text." & pWhat) to sStyleId[pName] with pPoints, pUnit, pLine
         if it is "handled" then
            put the result into tGot
            if pWhat is "Width" and tGot is a number and tGot >= 0.2 and tGot <= 5 then return tGot
            if pWhat is "Strokes" and matchText(tGot, "^([-0-9.]+,[-0-9.]+|\n)+$") then return tGot
            put pName & ": Text." & pWhat && "gave back something that cannot be used" & return after sStyleFaults
         else if pName is not among the items of kVectorStyles then
            return empty
         end if
      catch tErr
         put pName & ": Text." & pWhat && "stopped in line" && item 2 of line 1 of tErr & return after sStyleFaults
      end try
   end if
   dispatch function ("Screens.Built" & pWhat & pName) to me with pPoints, pUnit, pLine
   if it is "handled" then return the result
   return empty
end Screens.StyleAsk

-- STYLES BEGIN (made by LIB_FONT/tools/sync_letters.py from its style scripts: do not edit here)
-- Broken
-- a gap in the middle of every long line, as a stencil has
-- pPoints: "x,y" lines, an empty line starts a new stroke. pUnit: one step of the letter grid in pixels. pLine: the line's thickness
function Screens.BuiltStrokesBroken pPoints, pUnit, pLine
   local tOut, tP, tX, tY, tOX, tOY, tFar, tGap, tAt
   put max(pLine + 2, pUnit * 1.1) into tGap
   repeat for each line tP in pPoints
      if tP is empty then
         put empty into tOX
         next repeat
      end if
      put item 1 of tP into tX
      put item 2 of tP into tY
      if tOX is not empty then
         put sqrt((tX - tOX) ^ 2 + (tY - tOY) ^ 2) into tFar
         if tFar < pUnit * 2.5 then
            put return & tOX & comma & tOY & return & tP & return after tOut
         else
            put (1 - tGap / tFar) / 2 into tAt
            put return & tOX & comma & tOY & return & (tOX + (tX - tOX) * tAt) & comma & (tOY + (tY - tOY) * tAt) & return & \
                  return & (tX - (tX - tOX) * tAt) & comma & (tY - (tY - tOY) * tAt) & return & tP & return after tOut
         end if
      end if
      put tX into tOX
      put tY into tOY
   end repeat
   return tOut
end Screens.BuiltStrokesBroken

-- Dotted
-- dots along every line instead of the line
-- pPoints: "x,y" lines, an empty line starts a new stroke. pUnit: one step of the letter grid in pixels. pLine: the line's thickness
function Screens.BuiltStrokesDotted pPoints, pUnit, pLine
   local tOut, tP, tX, tY, tOX, tOY, tFar, tStep, tAt, tN, i
   put max(pLine * 2 + 1, pUnit) into tStep
   repeat for each line tP in pPoints
      if tP is empty then
         put empty into tOX
         next repeat
      end if
      put item 1 of tP into tX
      put item 2 of tP into tY
      if tOX is not empty then
         put sqrt((tX - tOX) ^ 2 + (tY - tOY) ^ 2) into tFar
         put max(1, round(tFar / tStep)) into tN
         repeat with i = 0 to tN
            put i / tN into tAt
            put return & round(tOX + (tX - tOX) * tAt) & comma & round(tOY + (tY - tOY) * tAt) & return & \
                  (round(tOX + (tX - tOX) * tAt) + 1) & comma & round(tOY + (tY - tOY) * tAt) & return after tOut
         end repeat
      end if
      put tX into tOX
      put tY into tOY
   end repeat
   return tOut
end Screens.BuiltStrokesDotted

-- Plain
-- the letters as they are in letters.txt
function Screens.BuiltWidthPlain
   return 1
end Screens.BuiltWidthPlain

-- Tall
-- narrow letters, so they look tall
function Screens.BuiltWidthTall
   return 0.6
end Screens.BuiltWidthTall

-- Wide
-- every letter 1.7 times as wide
function Screens.BuiltWidthWide
   return 1.7
end Screens.BuiltWidthWide
-- STYLES END

command Screens.VectorTable
   local tFolder, tLine
   -- LETTERS BEGIN (made by LIB_FONT/tools/sync_letters.py from its letters.txt: do not edit here)
   put "00 40 46 06 00|06 40" into sVector["0"]
   put "10 20 26|16 36" into sVector["1"]
   put "00 40 43 03 06 46" into sVector["2"]
   put "00 40 46 06|03 43" into sVector["3"]
   put "00 03 43|40 46" into sVector["4"]
   put "40 00 03 33 44 45 36 06" into sVector["5"]
   put "40 00 06 46 43 03" into sVector["6"]
   put "00 40 46" into sVector["7"]
   put "00 40 46 06 00|03 43" into sVector["8"]
   put "43 03 00 40 46 06" into sVector["9"]
   put "06 02 20 42 46|03 43" into sVector["A"]
   put "00 30 41 42 33 03|33 44 45 36 06 00" into sVector["B"]
   put "40 00 06 46" into sVector["C"]
   put "00 30 41 45 36 06 00" into sVector["D"]
   put "40 00 06 46|03 33" into sVector["E"]
   put "40 00 06|03 33" into sVector["F"]
   put "40 00 06 46 43 23" into sVector["G"]
   put "00 06|40 46|03 43" into sVector["H"]
   put "00 40|20 26|06 46" into sVector["I"]
   put "40 45 36 16 05" into sVector["J"]
   put "00 06|40 03 46" into sVector["K"]
   put "00 06 46" into sVector["L"]
   put "06 00 23 40 46" into sVector["M"]
   put "06 00 46 40" into sVector["N"]
   put "00 40 46 06 00" into sVector["O"]
   put "06 00 40 43 03" into sVector["P"]
   put "00 40 46 06 00|24 46" into sVector["Q"]
   put "06 00 40 43 03 46" into sVector["R"]
   put "40 00 03 43 46 06" into sVector["S"]
   put "00 40|20 26" into sVector["T"]
   put "00 06 46 40" into sVector["U"]
   put "00 26 40" into sVector["V"]
   put "00 06 23 46 40" into sVector["W"]
   put "00 46|40 06" into sVector["X"]
   put "00 23 40|23 26" into sVector["Y"]
   put "00 40 06 46" into sVector["Z"]
   put "21 22|24 25" into sVector[":"]
   put "03 43" into sVector["-"]
   put "03 43|21 25" into sVector["+"]
   put "25 26" into sVector["."]
   put "20 24|25 26" into sVector["!"]
   put "06 40" into sVector["/"]
   put "06 20 46 06" into sVector["^"]
   put "11 33 15" into sVector[">"]
   put "31 13 35" into sVector["<"]
   put "30 10 16 36" into sVector["["]
   put "10 30 36 16" into sVector["]"]
   put "01 10 30 41 42 22 23|25 26" into sVector["?"]
   put "25 16" into sVector[","]
   put "21 22|24 15" into sVector[";"]
   put "20 21" into sVector["'"]
   put "10 11|30 31" into sVector[quote]
   put "02 42|04 44" into sVector["="]
   put "06 46" into sVector["_"]
   put "06 40|00 11|35 46" into sVector["%"]
   put "10 16|30 36|02 42|04 44" into sVector["#"]
   put "11 35|31 15|03 43" into sVector["*"]
   put "30 11 15 36" into sVector["("]
   put "10 31 35 16" into sVector[")"]
   put "00 46" into sVector["\"]
   put "46 11 20 31 04 05 16 26 44" into sVector["&"]
   -- LETTERS END
   repeat for each line tFolder in Screens.TextFolders()
      repeat for each line tLine in Screens.TextRead(tFolder & "/letters.txt")
         set the itemDelimiter to tab
         if char 1 of tLine is "#" or item 1 of tLine is not an integer then next repeat
         if matchText(item 2 of tLine, "^[0-9]{2}([ |][0-9]{2})+$") then put item 2 of tLine into sVector[numToCodepoint(item 1 of tLine)]
      end repeat
   end repeat
end Screens.VectorTable

function Screens.VectorStyles
   if sStyles is empty then Screens.FindStyles
   return sStyles
end Screens.VectorStyles

-- the characters of pText nobody has drawn yet, each once
function Screens.VectorMissing pText
   local tOut, tCh
   if sVector is not an array then Screens.VectorTable
   repeat for each char tCh in toUpper(pText)
      if tCh is space or sVector[tCh] is not empty or tCh is in tOut then next repeat
      put tCh after tOut
   end repeat
   return tOut
end Screens.VectorMissing

-- how far back the 3D letters go
function Screens.VectorDepth pSize
   return max(2, round(pSize / 8))
end Screens.VectorDepth

-- a letter's width on the grid, in steps of one size
function Screens.VectorWide pStyle
   local tName
   put Screens.StyleOf(pStyle) into tName
   if sStyleWide[tName] is empty then
      put Screens.StyleAsk(tName, "Width") into sStyleWide[tName]
      if sStyleWide[tName] is empty then put 1 into sStyleWide[tName]
   end if
   return sStyleWide[tName]
end Screens.VectorWide

-- the lines' real thickness
function Screens.VectorLine pStyle, pLine
   if "bold" is among the items of pStyle then return pLine * 2
   return pLine
end Screens.VectorLine

-- "width,height" of a line of text, without the 3D's depth. The size is a font's: capitals are 0.72 of it high
function Screens.VectorBox pText, pSize, pStyle, pLine, pSpace
   local k, tW, tH
   put pSize * 0.12 into k
   put the number of chars of pText * ((4 * Screens.VectorWide(pStyle) + 2) * k + pSpace) - 2 * k - pSpace into tW
   if "italic" is among the items of pStyle then add 1.5 * k to tW
   put 6 * k into tH
   if "underline" is among the items of pStyle then add 2 * k to tH
   return round(tW + Screens.VectorLine(pStyle, pLine)), round(tH + Screens.VectorLine(pStyle, pLine))
end Screens.VectorBox

-- a line of text: ["front"] the points of its lines from 0,0 (an empty line parts two strokes), ["back"] for 3D: those, the
-- same letters further back and the lines that join their corners, ["width"] ["height"] without the depth, ["line"] thickness
function Screens.VectorWord pText, pSize, pStyle, pLine, pSpace
   local tA, k, tWide, tLine, tSlant, tX, tCh, tGlyph, tStroke, tP, tPX, tPY, tFront, tBack, tDone, tDepth, t3D
   if sVector is not an array then Screens.VectorTable
   put pSize * 0.12 into k
   put Screens.VectorWide(pStyle) into tWide
   put Screens.VectorLine(pStyle, pLine) into tLine
   put 0 into tSlant
   if "italic" is among the items of pStyle then put 0.25 * k into tSlant
   put "3d" is among the items of pStyle into t3D
   put Screens.VectorDepth(pSize) into tDepth
   put tLine / 2 into tX
   repeat for each char tCh in toUpper(pText)
      put sVector[tCh] into tGlyph
      if tGlyph is empty and tCh is not space then put "00 40 46 06 00" into tGlyph
      put empty into tDone
      replace "|" with return in tGlyph
      repeat for each line tStroke in tGlyph
         put return after tFront
         if t3D then put return after tBack
         repeat for each word tP in tStroke
            put tX + (char 1 of tP) * tWide * k + (6 - char 2 of tP) * tSlant into tPX
            put tLine / 2 + (char 2 of tP) * k into tPY
            put tPX & comma & tPY & return after tFront
            if not t3D then next repeat
            put (tPX + tDepth) & comma & (tPY + tDepth) & return after tBack
            if tP is among the words of tDone then next repeat
            put space & tP after tDone
            put return & tPX & comma & tPY & return & (tPX + tDepth) & comma & (tPY + tDepth) & return after tA["join"]
         end repeat
      end repeat
      add (4 * tWide + 2) * k + pSpace to tX
   end repeat
   if "underline" is among the items of pStyle and pText is not empty then
      put return & (tLine / 2) & comma & (tLine / 2 + 8 * k) & return & (tX - 2 * k - pSpace) & comma & (tLine / 2 + 8 * k) & return after tFront
   end if
   put Screens.VectorCut(tFront, pStyle, k, tLine) into tA["front"]
   if t3D then put tA["front"] & Screens.VectorCut(tBack & tA["join"], pStyle, k, tLine) into tA["back"]
   put Screens.VectorBox(pText, pSize, pStyle, pLine, pSpace) into tP
   put item 1 of tP into tA["width"]
   put item 2 of tP into tA["height"]
   put tLine into tA["line"]
   delete variable tA["join"]
   return tA
end Screens.VectorWord

-- the strokes as the style draws them (Dotted, Broken: dots along them, a gap in each long one); most styles leave them alone
function Screens.VectorCut pPoints, pStyle, pK, pLine
   local tOut
   put Screens.StyleAsk(Screens.StyleOf(pStyle), "Strokes", pPoints, pK, pLine) into tOut
   if tOut is empty then return pPoints
   return tOut
end Screens.VectorCut

-- points somewhere else, in whole pixels
function Screens.VectorAt pPoints, pX, pY
   local tOut, tP
   repeat for each line tP in pPoints
      if tP is empty then
         put return after tOut
      else
         put round(item 1 of tP + pX) & comma & round(item 2 of tP + pY) & return after tOut
      end if
   end repeat
   return tOut
end Screens.VectorAt

-- one line graphic of the menu, just under its button
command Screens.VectorLines pGroup, pName, pPoints, pLine, pButton
   local tWas
   reset the templateGraphic
   set the style of the templateGraphic to "polygon"
   set the filled of the templateGraphic to false
   set the lineSize of the templateGraphic to pLine
   set the capStyle of the templateGraphic to "round"
   set the joinStyle of the templateGraphic to "round"
   create graphic pName in pGroup
   set the points of graphic pName of pGroup to pPoints
   set the uScreensLine of graphic pName of pGroup to the uScreensLine of button pButton of pGroup
   put the relayerGroupedControls into tWas
   set the relayerGroupedControls to true
   set the layer of graphic pName of pGroup to the layer of button pButton of pGroup
   set the relayerGroupedControls to tWas
   reset the templateGraphic
end Screens.VectorLines

function Screens.MenuDepth pSize
   return max(1, min(5, round(pSize / 14)))
end Screens.MenuDepth

function Screens.Darker pColor
   return item 1 of pColor * 2 div 5, item 2 of pColor * 2 div 5, item 3 of pColor * 2 div 5
end Screens.Darker

-- the items as plain lines, for a field
function Screens.MenuList pMenu
   local tOut, i
   repeat with i = 1 to the number of elements of pMenu["items"]
      repeat pMenu["items"][i]["level"] times
         put tab after tOut
      end repeat
      put pMenu["items"][i]["label"] & return after tOut
   end repeat
   delete the last char of tOut
   return tOut
end Screens.MenuList

-- typed, pasted or imported lines. The lines that did not change at the top and at the bottom stay the items they
-- were; between them the first new line takes the place of the first old one, and so on (a rename keeps its id)
function Screens.SetMenuList pMenu, pLines
   local tNew, tItems, tOld, tN, tWas, tTop, tEnd, tLevel, tLine, i, tFrom
   set the caseSensitive to true
   replace (numToChar(13) & numToChar(10)) with numToChar(10) in pLines
   replace numToChar(13) with numToChar(10) in pLines
   put pMenu["items"] into tOld
   put the number of elements of tOld into tWas
   repeat for each line tLine in pLines
      add 1 to tN
      put 0 into tLevel
      repeat while char 1 of tLine is tab
         delete char 1 of tLine
         add 1 to tLevel
      end repeat
      if char 1 of tLine is space and word 1 of tLine is not empty then add 1 to tLevel
      put Screens.OneSpace(tLine) into tNew[tN]["label"]
      put tLevel into tNew[tN]["level"]
   end repeat
   if tN is empty then put 0 into tN
   put 0 into tTop
   repeat while tTop < min(tN, tWas) and ("x" & tNew[tTop + 1]["label"]) is ("x" & tOld[tTop + 1]["label"])
      add 1 to tTop
   end repeat
   put 0 into tEnd
   repeat while tEnd < min(tN, tWas) - tTop and ("x" & tNew[tN - tEnd]["label"]) is ("x" & tOld[tWas - tEnd]["label"])
      add 1 to tEnd
   end repeat
   repeat with i = 1 to tN
      put 0 into tFrom
      if i > tN - tEnd then
         put tWas - (tN - i) into tFrom
      else if i <= tWas - tEnd then
         put i into tFrom
      end if
      if tFrom > 0 then put tOld[tFrom] into tItems[i]
      put tNew[i]["label"] into tItems[i]["label"]
      put tNew[i]["level"] into tItems[i]["level"]
   end repeat
   put tItems into pMenu["items"]
   return Screens.MenuLevels(pMenu)
end Screens.SetMenuList

-- a line can be one step deeper than the one above it, not more; the first is never indented
function Screens.MenuLevels pMenu
   local i, tMost
   put 0 into tMost
   repeat with i = 1 to the number of elements of pMenu["items"]
      put min(tMost, pMenu["items"][i]["level"]) into pMenu["items"][i]["level"]
      -- a gap has no page
      if pMenu["items"][i]["label"] is empty then
         put pMenu["items"][i]["level"] into tMost
      else
         put pMenu["items"][i]["level"] + 1 into tMost
      end if
   end repeat
   return pMenu
end Screens.MenuLevels

-- trimmed, and never two spaces in a row: those part the columns in the file
function Screens.OneSpace pText
   replace tab with space in pText
   put word 1 to -1 of pText into pText
   repeat while pText contains "  "
      replace "  " with space in pText
   end repeat
   return pText
end Screens.OneSpace

-- every item gets a name of its own (from its words) the first time it is saved, and keeps it
function Screens.MenuIds pMenu
   local tUsed, tId, tTry, tChar, tNum, i
   repeat with i = 1 to the number of elements of pMenu["items"]
      if pMenu["items"][i]["id"] is not empty then put true into tUsed[pMenu["items"][i]["id"]]
   end repeat
   repeat with i = 1 to the number of elements of pMenu["items"]
      if pMenu["items"][i]["id"] is not empty or pMenu["items"][i]["label"] is empty then next repeat
      put empty into tId
      repeat for each char tChar in toLower(pMenu["items"][i]["label"])
         if tChar is in "abcdefghijklmnopqrstuvwxyz0123456789" then put tChar after tId
      end repeat
      if tId is empty then put "item" into tId
      put tId into tTry
      put 1 into tNum
      repeat while tUsed[tTry] is true
         add 1 to tNum
         put tId & "_" & tNum into tTry
      end repeat
      put true into tUsed[tTry]
      put tTry into pMenu["items"][i]["id"]
   end repeat
   return pMenu
end Screens.MenuIds

-- pText and spaces up to pWide, always two or more
function Screens.Column pText, pWide
   put "  " after pText
   repeat while the number of chars of pText < pWide
      put space after pText
   end repeat
   return pText
end Screens.Column

function Screens.MenuText pMenu
   local tOut, tKey, tValue, tPath, tLevel, tRest, i
   put Screens.MenuIds(pMenu) into pMenu
   repeat for each item tKey in item 1 to -3 of kMenuKeys
      switch tKey
         case "screen"
            put 1 into tValue
            break
         case "line height"
            put pMenu["height"] into tValue
            break
         case "lines"
            put pMenu["lines"] into tValue
            if tValue is empty then put "auto" into tValue
            break
         case "scrollbar"
            put pMenu["scrollbar"] into tValue
            if tValue is not "off" then put "on" into tValue
            break
         case "picture"
            put pMenu["picture"] into tValue
            if tValue is empty then put "off" into tValue
            break
         case "picture mouseover"
            put pMenu["picture mouseover"] into tValue
            if tValue is not "on" then put "off" into tValue
            break
         case "style"
            put pMenu["style"] into tValue
            if tValue is empty then put "plain" into tValue
            break
         case "title"
         case "title glow"
         case "title pulse"
         case "hint"
         case "box"
         case "line back"
         case "lit back"
         case "snow"
         case "sparkles"
         case "shots"
            -- s1-16: written only when there is one (a file from before stays as it was)
            put pMenu[tKey] into tValue
            if tValue is empty or word -1 of tValue is "off" then
               if pMenu["above"][tKey] is not empty then put pMenu["above"][tKey] after tOut
               next repeat
            end if
            break
         default
            put pMenu[tKey] into tValue
      end switch
      put pMenu["above"][tKey] & Screens.Column(tKey, 13) & tValue & return after tOut
   end repeat
   repeat with i = 1 to the number of elements of pMenu["items"]
      put pMenu["items"][i]["above"] after tOut
      put pMenu["items"][i]["level"] into tLevel
      if pMenu["items"][i]["label"] is empty then
         put "gap" into tValue
         if tLevel > 0 then put Screens.Column("gap", 13) & tPath[tLevel] into tValue
         put tValue & return after tOut
         next repeat
      end if
      put pMenu["items"][i]["id"] into tPath[tLevel + 1]
      if tLevel > 0 then put tPath[tLevel] & "/" before tPath[tLevel + 1]
      put Screens.Column("item", 13) & Screens.Column(tPath[tLevel + 1], 20) into tValue
      put pMenu["items"][i]["rest"] into tRest
      replace tab with "  " in tRest
      if tRest is empty then
         put pMenu["items"][i]["label"] after tValue
      else
         put Screens.Column(pMenu["items"][i]["label"], 20) & tRest after tValue
      end if
      put tValue & return after tOut
   end repeat
   put pMenu["above"]["end"] after tOut
   return tOut
end Screens.MenuText

function Screens.ReadMenu pText
   local tA, tLine, tCols, tKey, tValue, tAbove, tKnown, tNum, tN, tStart, tItem, tErr
   set the itemDelimiter to tab
   replace (numToChar(13) & numToChar(10)) with numToChar(10) in pText
   replace numToChar(13) with numToChar(10) in pText
   if char 1 of pText is numToCodepoint(65279) then delete char 1 of pText
   put Screens.NewMenu() into tA
   -- a file from before the vector letters has no "letters" line: it was designed with a font
   put "font" into tA["letters"]
   put empty into tA["items"]
   put 0 into tN
   repeat for each line tLine in pText
      add 1 to tNum
      put Screens.Columns(tLine) into tCols
      put item 1 of tCols into tKey
      put item 2 to -1 of tCols into tValue
      if char 1 of tKey is "#" or tKey is empty or not Screens.In(tKey, kMenuKeys) then
         put tLine & return after tAbove
         next repeat
      end if
      if tStart is empty then
         if tKey is not "screen" then exit repeat
         if tValue is not 1 then
            put "made by a newer Menu Screen Maker (screen" && tValue & ")" into tErr["error"]
            return tErr
         end if
         put true into tStart
      end if
      if tKey is "item" then
         add 1 to tN
         put empty into tItem
         if the number of items of tValue < 2 then
            put tValue into tItem["label"]
            put 0 into tItem["level"]
         else if item 2 of tValue begins with "do:" or item 2 of tValue begins with "needs:" then
            -- written by hand, without an id: "item  Exit  do: exit"
            put item 1 of tValue into tItem["label"]
            put item 2 to -1 of tValue into tItem["rest"]
            put 0 into tItem["level"]
         else
            put item 2 of tValue into tItem["label"]
            put item 3 to -1 of tValue into tItem["rest"]
            put item 1 of tValue into tValue
            set the itemDelimiter to "/"
            put the number of items of tValue - 1 into tItem["level"]
            put item -1 of tValue into tItem["id"]
            set the itemDelimiter to tab
         end if
         put tAbove into tItem["above"]
         put tItem into tA["items"][tN]
      else if tKey is "gap" then
         add 1 to tN
         put empty into tItem
         put tAbove into tItem["above"]
         put 0 into tItem["level"]
         if tValue is not empty then
            set the itemDelimiter to "/"
            put the number of items of tValue into tItem["level"]
            set the itemDelimiter to tab
         end if
         put tItem into tA["items"][tN]
      else
         put tAbove into tA["above"][tKey]
         put Screens.MenuCheck(tKey, tValue) into tKnown
         if tKnown is empty then
            put "line" && tNum & ":" && tKey && quote & tValue & quote && "is not one I know, left as it starts" & return after tA["notes"]
         else if tKey is "line height" then
            put tKnown into tA["height"]
         else if tKey is "style" and tKnown is "plain" then
            put empty into tA["style"]
         else if tKey is not "screen" then
            put tKnown into tA[tKey]
         end if
      end if
      put empty into tAbove
   end repeat
   if tStart is empty then
      put "not a menu screen (its first line is not" && quote & "screen 1" & quote & ")" into tErr["error"]
      return tErr
   end if
   put tAbove into tA["above"]["end"]
   return Screens.MenuLevels(tA)
end Screens.ReadMenu

-- is pWhat one of the items of a comma list (whatever the itemDelimiter of the caller is)
function Screens.In pWhat, pList
   return pWhat is among the items of pList
end Screens.In

-- a line's columns, tab between them: parted by a tab or two spaces, and after a word we know one space is enough
function Screens.Columns pLine
   local tKey, tBest
   put word 1 to -1 of pLine into pLine
   repeat while pLine contains "   "
      replace "   " with "  " in pLine
   end repeat
   replace "  " with tab in pLine
   repeat while pLine contains (tab & space) or pLine contains (space & tab) or pLine contains (tab & tab)
      replace (tab & space) with tab in pLine
      replace (space & tab) with tab in pLine
      replace (tab & tab) with tab in pLine
   end repeat
   -- the longest key that fits: "picture mouseover" before "picture"
   put empty into tBest
   repeat for each item tKey in kMenuKeys
      if (pLine begins with (tKey & space) or pLine begins with (tKey & tab) or pLine is tKey) and length(tKey) > length(tBest) then put tKey into tBest
   end repeat
   if tBest is not empty and pLine begins with (tBest & space) then put tab into char (the number of chars of tBest + 1) of pLine
   return pLine
end Screens.Columns

-- a setting's value as we keep it, or empty when it makes no sense (the tool asks here too)
function Screens.MenuCheck pKey, pValue
   local tItem, tOut, tStart, tColor, tSize, tOn
   put Screens.OneSpace(pValue) into pValue
   switch pKey
      case "screen"
      case "font"
         return pValue
      case "anchor"
         repeat for each item tItem in kMenuAnchors
            if pValue is tItem then return tItem
         end repeat
         return empty
      case "align"
         if pValue is among the items of "left,center,right" then return toLower(pValue)
         return empty
      case "size"
         if pValue is an integer and pValue >= kMenuSizeMin and pValue <= kMenuSizeMax then return pValue
         return empty
      case "fade"
         if pValue is an integer and pValue >= 0 and pValue <= 100 then return pValue + 0
         return empty
      case "letters"
         if pValue is among the items of "vector,font" then return toLower(pValue)
         return empty
      case "vector style"
         repeat for each item tItem in Screens.VectorStyles()
            if pValue is tItem then return tItem
         end repeat
         return empty
      case "line width"
         if pValue is an integer and pValue >= 1 and pValue <= kMenuLineMax then return pValue
         return empty
      case "letter spacing"
         if pValue is an integer and pValue >= 0 and pValue <= kMenuSpaceMax then return pValue
         return empty
      case "scrollbar"
      case "title pulse"
         if pValue is among the items of "on,off" then return toLower(pValue)
         return empty
      case "picture mouseover"
         if pValue is among the items of "on,off" then return toLower(pValue)
         return empty
      case "picture"
         -- off / left / right / above, and a size if wanted: "left  120,80"; "by name" at the end (s1-10, the owner)
         put empty into tColor
         if word -2 to -1 of pValue is "by name" and the number of words of pValue > 2 then
            put "  by name" into tColor
            delete word -2 to -1 of pValue
         end if
         if word 1 of pValue is not among the items of "off,left,right,above" then return empty
         if word 1 of pValue is "off" then put empty into tColor
         if the number of words of pValue is 1 then return toLower(pValue) & tColor
         put toLower(word 1 of pValue) into tItem
         put word 2 to -1 of pValue into tOut
         replace space with empty in tOut
         if tItem is not among the items of "left,right,above" then return empty
         if the number of items of tOut is not 2 then return empty
         if item 1 of tOut is not an integer or item 2 of tOut is not an integer then return empty
         if item 1 of tOut < 16 or item 1 of tOut > 960 or item 2 of tOut < 16 or item 2 of tOut > 640 then return empty
         return tItem & "  " & (item 1 of tOut + 0) & comma & (item 2 of tOut + 0) & tColor
      case "lines"
         if pValue is "auto" then return "auto"
         if pValue is an integer and pValue >= 1 and pValue <= kMenuLinesMax then return pValue + 0
         return empty
      case "line height"
         if pValue is "auto" then return "auto"
         if pValue is an integer and pValue >= kMenuSizeMin and pValue <= kMenuHeightMax then return pValue
         return empty
      case "shadow"
      case "glow"
      case "lit shadow"
      case "lit glow"
      case "title glow"
         -- in any order: a colour, size n, on / off; what is not there is as a new menu has it
         if pValue is empty then return empty
         repeat while pValue contains (comma & space) or pValue contains (space & comma)
            replace (comma & space) with comma in pValue
            replace (space & comma) with comma in pValue
         end repeat
         put Screens.NewMenu() into tStart
         put Screens.MenuPart(tStart[pKey], "color") into tColor
         put Screens.MenuPart(tStart[pKey], "size") into tSize
         put "on" into tOn
         repeat for each word tItem in pValue
            if tOut is "size" then
               if not (tItem is an integer and tItem >= 1 and tItem <= kMenuEffectMax) then return empty
               put tItem into tSize
               put empty into tOut
            else if tItem is "size" then
               put "size" into tOut
            else if tItem is "on" or tItem is "off" then
               put toLower(tItem) into tOn
            else if tItem is a color and the number of items of tItem is 3 then
               put tItem into tColor
            else
               return empty
            end if
         end repeat
         if tOut is "size" then return empty
         put tColor & "  size" && tSize into tOut
         if tOn is "off" then put "  off" after tOut
         return tOut
      case "title"
      case "hint"
         -- s1-16: words, then a size if wanted: "PAUSED  size 26"
         if pValue is empty then return empty
         if word -2 of pValue is "size" and the number of words of pValue > 2 then
            put word -1 of pValue into tSize
            if not (tSize is an integer and tSize >= kMenuSizeMin and tSize <= kMenuSizeMax) then return empty
            return word 1 to -3 of pValue & "  size" && (tSize + 0)
         end if
         return pValue
      case "box"
      case "line back"
      case "lit back"
         return Screens.BoxText(pKey, Screens.BoxParts(pValue, pKey))
      case "snow"
      case "sparkles"
      case "shots"
         return Screens.FxText(pKey, pValue)
      case "color"
      case "lit color"
         replace space with empty in pValue
         if pValue is a color and the number of items of pValue is 3 then return pValue
         return empty
      case "style"
         if pValue is "plain" then return "plain"
         replace space with empty in pValue
         repeat for each item tItem in pValue
            if tItem is not among the items of kMenuStyles then return empty
         end repeat
         -- always in the same order
         repeat for each item tItem in kMenuStyles
            if tItem is among the items of pValue then put comma & tItem after tOut
         end repeat
         delete char 1 of tOut
         return tOut
   end switch
   return empty
end Screens.MenuCheck

-------------------------------------------------------------------- an item's own script (s1-14)
-- A menu file can have a script beside it: Pause.txt -> Pause_script.livecodescript, plain handlers named as the message a
-- control would get, a dot, and the item's id (the owner, 15 Dec: the menu is a giant popup, its items hear what a popup's do):
--    on menuPick.sound pName, pHost        picked (a click, Return or Enter); only for an item whose line says "do: script"
--    on mouseEnter.sound pName, pHost      lit: the mouse or the arrow keys came onto it
--    on mouseLeave.sound pName, pHost      no longer lit
--    on arrowKey.sound pKey, pName, pHost  Left or Right while it is lit (pKey "left" / "right"); not written: the host has the key
-- pName: the line's name in a list that fills itself; pHost: who shows the menu. An id "a/b" is "a.b"; any other sign that a
-- handler name can't hold is a "_".
-- The script is tried on a spare hidden button first, and only a script with no mistake takes the place of the one in use
-- (setting a wrong script replaces the good one without a word: 12 Dec measure). It lives in a hidden button, so "me" is
-- that button; the game is pHost (dispatch "MyHandler" to pHost: a bare call never reaches the game). Up / Down stay the menu's:
-- they move the lit item (mouseLeave, mouseEnter).

-- the handler of an item id for a message (none: menuPick)
function Screens.ScriptHandler pId, pMsg
   local tOut, tChar
   if pMsg is empty then put "menuPick" into pMsg
   repeat for each char tChar in pId
      if tChar is "/" or tChar is "." then
         put "." after tOut
      else if tChar is in "abcdefghijklmnopqrstuvwxyz0123456789_" then
         put tChar after tOut
      else
         put "_" after tOut
      end if
   end repeat
   return pMsg & "." & tOut
end Screens.ScriptHandler

-- the messages an item's script can have
function Screens.ScriptMessages
   return kScriptMsgs
end Screens.ScriptMessages

-- the script file of a menu file
function Screens.ScriptFile pMenuFile
   if pMenuFile ends with ".txt" then delete char -4 to -1 of pMenuFile
   return pMenuFile & "_script.livecodescript"
end Screens.ScriptFile

-- a new, empty handler for an item and a message (none: menuPick): what the Maker puts in
function Screens.ScriptNew pId, pLabel, pMsg
   local tName, tParams, tSays
   if pMsg is empty then put "menuPick" into pMsg
   put Screens.ScriptHandler(pId, pMsg) into tName
   put "pName, pHost" into tParams
   switch pMsg
      case "menuPick"
         put "picked (a click, Return or Enter). To reach the game: dispatch " & quote & "MyHandler" & quote & " to pHost" into tSays
         break
      case "mouseEnter"
         put "lit (the mouse or the arrow keys came onto it)" into tSays
         break
      case "mouseLeave"
         put "no longer lit" into tSays
         break
      case "arrowKey"
         put "pKey, pName, pHost" into tParams
         put "Left or Right while it is lit (pKey: left / right)" into tSays
         break
   end switch
   return "on" && tName && tParams & return & "   -- " & pLabel & ":" && tSays & return & "   " & return & "end" && tName
end Screens.ScriptNew

-- the handlers of a script, a line each: name, first line, last line (as the text is: also a handler written twice)
function Screens.ScriptHandlers pText
   local tOut, tLine, tName, tFirst, tW, n
   repeat for each line tLine in pText
      add 1 to n
      put word 1 to -1 of tLine into tW
      if tW begins with "--" or tW begins with "#" then next repeat
      if tName is empty then
         if word 1 of tW is "private" then delete word 1 of tW
         if word 1 of tW is among the items of "on,command,function,before,after,getProp,setProp" and word 2 of tW is not empty then
            put word 2 of tW into tName
            put n into tFirst
         end if
      else if word 1 of tW is "end" and word 2 of tW is tName then
         put tName & comma & tFirst & comma & n & return after tOut
         put empty into tName
      end if
   end repeat
   return char 1 to -2 of tOut
end Screens.ScriptHandlers

-- the engine's words for a mistake number: its own list (LiveCode), else ours (default/script_errors.txt, made from it 15 Dec;
-- OXT-Beyond has no list)
function Screens.ScriptWords pCode
   local tFile
   if sScriptErrs is empty then
      try
         put the scriptParsingErrors into sScriptErrs
      end try
      if sScriptErrs is empty then
         put Screens.Home() into tFile
         set the itemDelimiter to "/"
         put item 1 to -2 of tFile & "/script_errors.txt" into tFile
         if there is a file tFile then put textDecode(url ("binfile:" & tFile), "UTF-8") into sScriptErrs
         replace numToChar(13) with empty in sScriptErrs
      end if
      if sScriptErrs is empty then put "-" into sScriptErrs
   end if
   if pCode is an integer and pCode > 0 and line pCode of sScriptErrs is not empty then return line pCode of sScriptErrs
   return "a mistake (the engine's number" && pCode & ")"
end Screens.ScriptWords

-- the first mistake in a script, as "line, character, words"; empty: none. Tried on a spare hidden button
function Screens.ScriptMistake pText
   local tB, tErr, tSeen, tLine
   put Screens.ScriptButton("ScreensScriptTry") into tB
   set the script of tB to pText
   put line 1 of the result into tErr
   set the script of tB to empty
   if tErr is not empty then
      set the itemDelimiter to comma
      return item 2 of tErr & comma & item 3 of tErr & comma & Screens.ScriptWords(item 1 of tErr) & Screens.ScriptToken(item 4 to -1 of tErr)
   end if
   -- the engine says nothing of a handler written twice, and only the first one runs
   repeat for each line tLine in Screens.ScriptHandlers(pText)
      if tSeen[item 1 of tLine] is not empty then return item 2 of tLine & ",1," & item 1 of tLine && "is written twice (line" && tSeen[item 1 of tLine] & "): only the first one would run"
      put item 2 of tLine into tSeen[item 1 of tLine]
   end repeat
   return empty
end Screens.ScriptMistake

function Screens.ScriptToken pToken
   if pToken is empty then return empty
   return " (near" && quote & pToken & quote & ")"
end Screens.ScriptToken

-- the menu's script, in use from now on: empty when it had no mistake, else the mistake ("line, character, words") and the
-- script in use stays as it was. Empty text: no script
function Screens.MenuScript pText
   local tWhy
   if pText is empty then
      put empty into sScriptNow
      put empty into sScriptWhy
      if there is a stack "ScreensScripts" then delete stack "ScreensScripts"
      return empty
   end if
   put Screens.ScriptMistake(pText) into tWhy
   put tWhy into sScriptWhy
   if tWhy is not empty then return tWhy
   set the script of Screens.ScriptButton("ScreensScriptUse") to pText
   put pText into sScriptNow
   return empty
end Screens.MenuScript

-- false: picks never run a script (the Maker: nothing an item does happens while a menu is made); true, as it starts: they do
command Screens.MenuScriptsRun pOn
   put pOn into sScriptOn
end Screens.MenuScriptsRun

-- the script in use; the last mistake that kept a script out
function Screens.MenuScriptNow
   return sScriptNow
end Screens.MenuScriptNow

function Screens.MenuScriptWhy
   return sScriptWhy
end Screens.MenuScriptWhy

-- an item's handler for a message (none: menuPick): true when it was there and ran. pKey: arrowKey's left / right
-- (a mistake while it runs is caught: Screens.MenuScriptWhy() has it, "run: " and the engine's words, and it counts as done)
function Screens.RunItem pId, pName, pMsg, pKey
   local tErr, tB, tName
   if sScriptOn is false or sScriptNow is empty or there is not a stack "ScreensScripts" then return false
   put Screens.ScriptHandler(pId, pMsg) into tName
   put Screens.ScriptButton("ScreensScriptUse") into tB
   try
      if pMsg is "arrowKey" then
         dispatch tName to tB with pKey, pName, sMenuTarget
      else
         dispatch tName to tB with pName, sMenuTarget
      end if
   catch tErr
      set the itemDelimiter to comma
      put "run:" && tName & comma & item 2 of line 1 of tErr & comma & Screens.ScriptWords(item 1 of line 1 of tErr) into sScriptWhy
      return true
   end try
   return it is "handled"
end Screens.RunItem

-- the lit item changed (or the menu went): mouseLeave to the one before, mouseEnter to this one, a moment later (a handler may
-- take the menu down). "Are you sure?" lines and Back are the library's: they hear nothing
command Screens.LitSoon
   if sScriptOn is false or (sScriptNow is empty and sScriptLit is empty) then exit Screens.LitSoon
   send "Screens.LitTell" to me in 0 milliseconds
end Screens.LitSoon

command Screens.LitTell
   local tNow, tOld, tSrc, tIds
   if Screens.MenuShown() and sMenuLit > 0 and sMenuNow["items"][sMenuLit]["extra"] is empty and sMenuConfirm is empty then
      put Screens.MenuSource(sMenuLit) into tSrc
      if tSrc is an integer and tSrc > 0 then
         put Screens.MenuIds(sMenuOrig) into tIds
         put tIds["items"][tSrc]["id"] & "|" & sMenuName[sMenuLit] into tNow
      end if
   end if
   if tNow is sScriptLit then exit Screens.LitTell
   put sScriptLit into tOld
   put tNow into sScriptLit
   set the itemDelimiter to "|"
   if tOld is not empty then get Screens.RunItem(item 1 of tOld, item 2 to -1 of tOld, "mouseLeave")
   if tNow is not empty then get Screens.RunItem(item 1 of tNow, item 2 to -1 of tNow, "mouseEnter")
end Screens.LitTell

-- Left / Right on the lit item: its arrowKey handler; false when it has none (the host keeps the key)
function Screens.MenuArrow pKey
   local tSrc, tIds
   if sMenuLit < 1 or sMenuNow["items"][sMenuLit]["extra"] is not empty or sMenuConfirm is not empty then return false
   put Screens.MenuSource(sMenuLit) into tSrc
   if tSrc is not an integer or tSrc < 1 then return false
   -- s1-17: a setting's line steps its value
   if Screens.ItemPart(sMenuOrig["items"][tSrc], "set") is not empty then
      if pKey is "left" then
         Screens.SettingStep tSrc, -1
      else
         Screens.SettingStep tSrc, 1
      end if
      return true
   end if
   put Screens.MenuIds(sMenuOrig) into tIds
   return Screens.RunItem(tIds["items"][tSrc]["id"], sMenuName[sMenuLit], "arrowKey", pKey)
end Screens.MenuArrow

-- the hidden stack of the two buttons, made when first wanted; the default stack stays what it was
function Screens.ScriptButton pName
   local tWas
   put the defaultStack into tWas
   if there is not a stack "ScreensScripts" then
      create invisible stack "ScreensScripts"
      set the destroyStack of stack "ScreensScripts" to true
   end if
   if there is not a button pName of card 1 of stack "ScreensScripts" then
      set the defaultStack to "ScreensScripts"
      create invisible button pName
   end if
   set the defaultStack to tWas
   return the long id of button pName of card 1 of stack "ScreensScripts"
end Screens.ScriptButton

function Screens.LoadMenu pFile
   local tA, tText
   if there is not a file pFile then
      put "there is no file" && pFile into tA["error"]
      return tA
   end if
   put url ("binfile:" & pFile) into tText
   if the result is not empty then
      put "could not read" && pFile && "(" & the result & ")" into tA["error"]
      return tA
   end if
   put Screens.ReadMenu(textDecode(tText, "UTF-8")) into tA
   -- its name, for pictures found by name (not a line of the file)
   set the itemDelimiter to "/"
   put item -1 of pFile into tA["name"]
   if tA["name"] ends with ".txt" then delete char -4 to -1 of tA["name"]
   -- s1-14: its script, when there is one beside it
   if there is a file Screens.ScriptFile(pFile) then
      put textDecode(url ("binfile:" & Screens.ScriptFile(pFile)), "UTF-8") into tA["script"]
      replace numToChar(13) & numToChar(10) with return in tA["script"]
   end if
   return tA
end Screens.LoadMenu

command Screens.SaveMenu pFile, pMenu
   local tFile
   put textEncode(Screens.MenuText(pMenu), "UTF-8") into url ("binfile:" & pFile)
   if the result is not empty then return "could not save" && pFile && "(" & the result & ")"
   -- s1-14: its script beside it (as typed, also with a mistake: nothing is lost; a game checks it before using it). An emptied
   -- script empties its file; no script and no file: no file
   put Screens.ScriptFile(pFile) into tFile
   if pMenu["script"] is not empty or there is a file tFile then
      put textEncode(pMenu["script"], "UTF-8") into url ("binfile:" & tFile)
      if the result is not empty then return "could not save" && tFile && "(" & the result & ")"
   end if
   return empty
end Screens.SaveMenu

-------------------------------------------------------------------- option pages (s1-17, 16 Dec 2026)
-- see OPTION PAGES in the head of this library

command Screens.PageGame pGame
   put pGame into sPageGame
end Screens.PageGame

function Screens.PageGameNow
   if sPageGame is not empty then return sPageGame
   return sGlowGame
end Screens.PageGameNow

command Screens.SettingsLive pOn
   put (pOn is false) into sSetDead
   if not sSetDead then put empty into sSetPretend
end Screens.SettingsLive

function Screens.PageDepth
   return the number of elements of sPages
end Screens.PageDepth

-- a line of the menu (or page) that shows, as drawn: Screens.MenuLook("color")
function Screens.MenuLook pKey
   return sMenuOrig[pKey]
end Screens.MenuLook

-- "folder|name" of an action's page ("screen options": GUI/Screen_Options|screen_options); empty: the action has none
function Screens.PageKind pDo
   switch pDo
      case "screen options"
         return "GUI/Screen_Options|screen_options"
      case "sound options"
         return "GUI/Sound_Options|sound_options"
      case "controls"
         return "GUI/Keybind_Editor|keybind_editor"
      case "saved games"
         return "GUI/Menus|load_game"
      case "save as"
         return "GUI/Menus|save_game"
      case "levels"
      case "characters"
      case "difficulty"
      case "high scores"
      case "how to play"
      case "credits"
         replace space with "_" in pDo
         return "GUI/Menus|" & pDo
   end switch
   return empty
end Screens.PageKind

-- the file the item line pSrc opens: its own ("opens:"), else the one of its action, the game's first; empty: none
function Screens.PageForItem pSrc
   local tItem, tKind, tOpens
   put sMenuOrig["items"][pSrc] into tItem
   put Screens.ItemPart(tItem, "opens") into tOpens
   put Screens.PageKind(Screens.ItemPart(tItem, "do")) into tKind
   -- s1-18: a line of a list (a level picked) is the host's, it never opens the list's screen again
   if tKind begins with "GUI/Menus|" and Screens.ItemPart(tItem, "each") is not empty then put empty into tKind
   if tOpens is empty and tKind is empty then return empty
   set the itemDelimiter to "|"
   return Screens.PageFile(tOpens, item 1 of tKind, item 2 of tKind, Screens.PageGameNow(), sMenuRoots)
end Screens.PageForItem

-- true: the item line pSrc opened its page (a text page or a group page); false: it has none (the host hears the pick)
function Screens.OpenPage pSrc
   local tFile
   if not Screens.MenuShown() or pSrc is not an integer or pSrc < 1 then return false
   put Screens.PageForItem(pSrc) into tFile
   if tFile ends with ".txt" then return Screens.PushPage(tFile)
   if tFile ends with "_group.livecodescript" then return Screens.PageGroup(tFile)
   return false     -- none, or a card stack: the host's
end Screens.OpenPage

-- the look lines a page file has itself (their keys, comma list): those win over the opening menu's look
function Screens.PageOwnKeys pFile
   local tLine, tK, tBest, tOut
   repeat for each line tLine in textDecode(url ("binfile:" & pFile), "UTF-8")
      put word 1 to -1 of tLine into tLine
      if tLine is empty or char 1 of tLine is "#" then next repeat
      put empty into tBest
      repeat for each item tK in kMenuKeys
         if (tLine begins with (tK & space) or tLine begins with (tK & tab) or tLine is tK) and the number of chars of tK > the number of chars of tBest then put tK into tBest
      end repeat
      if tBest is not empty and tBest is not among the items of "screen,item,title,hint" then put tBest & comma after tOut
   end repeat
   return char 1 to -2 of tOut
end Screens.PageOwnKeys

-- the opening menu pParent with the page's title, hint, items, script and name, and every look line the page has itself
-- (pOwn); no pictures unless the page asks for them (a page's lines have none)
function Screens.PageLook pParent, pPage, pOwn
   local tOut, tK
   put pParent into tOut
   put "off" into tOut["picture"]
   put "off" into tOut["picture mouseover"]
   repeat for each item tK in "items,title,hint,script,name"
      put pPage[tK] into tOut[tK]
   end repeat
   repeat for each item tK in pOwn
      if tK is "line height" then put "height" into tK
      put pPage[tK] into tOut[tK]
   end repeat
   return tOut
end Screens.PageLook

-- a ready-made screen by name ("game_over", "credits"...), to show by itself: the file Screens.MenuFile finds, in a new menu's
-- look but for the look lines it has. ["error"]: none, or why not (s1-18)
function Screens.ReadyMenu pName, pGame, pRoots
   local tFile, tPage
   put Screens.MenuFile(pName, pGame, pRoots) into tFile
   if tFile is empty then
      put "there is no screen named" && pName into tPage["error"]
      return tPage
   end if
   put Screens.LoadMenu(tFile) into tPage
   if tPage["error"] is not empty then return tPage
   return Screens.PageLook(Screens.NewMenu(), tPage, Screens.PageOwnKeys(tFile))
end Screens.ReadyMenu

-- the page in pFile drawn in place of the menu; the menu (and where it was) kept under it
function Screens.PushPage pFile
   local tPage, tN
   put Screens.LoadMenu(pFile) into tPage
   if tPage["error"] is not empty then
      put tPage["error"] & return after sMenuNotes
      return false
   end if
   put Screens.PageLook(sMenuOrig, tPage, Screens.PageOwnKeys(pFile)) into tPage
   put the number of elements of sPages + 1 into tN
   put sMenuOrig into sPages[tN]["menu"]
   put sMenuLit into sPages[tN]["lit"]
   put sMenuTop into sPages[tN]["top"]
   put sMenuPage into sPages[tN]["page"]
   put sMenuTrail into sPages[tN]["trail"]
   put sMenuSrc into sPages[tN]["src"]
   put sMenuName into sPages[tN]["name"]
   put sMenuNames into sPages[tN]["names"]
   put sMenuNamesFor into sPages[tN]["namesFor"]
   put 0 into sMenuLit
   put 1 into sMenuTop
   put 0 into sMenuPage
   put empty into sMenuTrail
   put empty into sMenuConfirm
   put true into sPageOwn
   Screens.BuildMenu tPage, sMenuCard, sMenuRect, sMenuBackArg
   put false into sPageOwn
   Screens.LightMenu Screens.MenuNear(0)
   Screens.TellPaged
   return true
end Screens.PushPage

-- back to the menu under the page, lit where it was; false: no page is over it
function Screens.PopPage
   local tN, tA
   put the number of elements of sPages into tN
   if tN < 1 then return false
   put sPages[tN] into tA
   delete variable sPages[tN]
   put tA["src"] into sMenuSrc
   put tA["name"] into sMenuName
   put tA["names"] into sMenuNames
   put tA["namesFor"] into sMenuNamesFor
   put tA["lit"] into sMenuLit
   put tA["top"] into sMenuTop
   put tA["page"] into sMenuPage
   put tA["trail"] into sMenuTrail
   put empty into sMenuConfirm
   put true into sPageOwn
   Screens.BuildMenu tA["menu"], sMenuCard, sMenuRect, sMenuBackArg
   put false into sPageOwn
   Screens.TellPaged
   return true
end Screens.PopPage

-------------------------------------------------- a game's own group page

function Screens.PageGroupShown
   if sPageGroup is empty then return false
   return exists(sPageGroup)
end Screens.PageGroupShown

function Screens.PageGroup pFile
   local tScript, tWas, tG
   put textDecode(url ("binfile:" & pFile), "UTF-8") into tScript
   if tScript is empty or sMenuCard is empty or not exists(sMenuCard) then return false
   Screens.DropPageGroup
   put the lockMessages into tWas
   set the lockMessages to true
   reset the templateGroup
   create group "ScreensPage" in sMenuCard
   put the long id of it into tG
   set the script of tG to tScript
   if the result is not empty then
      put "The page" && pFile && "has a mistake:" && the result & return after sMenuNotes
      delete tG
      set the lockMessages to tWas
      return false
   end if
   if there is a group (Screens.LayerName()) of sMenuCard then hide group (Screens.LayerName()) of sMenuCard
   set the lockMessages to tWas
   put tG into sPageGroup
   dispatch "Page.Open" to tG with sMenuRect, sMenuTarget
   return true
end Screens.PageGroup

-- the group page goes, the menu shows again (a group page calls it when it is done; Escape does)
command Screens.ClosePage
   Screens.DropPageGroup
   if sMenuCard is not empty and exists(sMenuCard) and there is a group (Screens.LayerName()) of sMenuCard then
      show group (Screens.LayerName()) of sMenuCard
   end if
   Screens.TellPaged
end Screens.ClosePage

command Screens.DropPageGroup
   local tWas
   if Screens.PageGroupShown() then
      put the lockMessages into tWas
      set the lockMessages to true
      delete sPageGroup
      set the lockMessages to tWas
   end if
   put empty into sPageGroup
end Screens.DropPageGroup

function Screens.PageGroupKey pKey
   if pKey is 65307 or pKey is "escape" then
      Screens.ClosePage
      return true
   end if
   dispatch "Page.Key" to sPageGroup with pKey
   return true
end Screens.PageGroupKey

-------------------------------------------------- settings

-- the words of a line with a setting: where its "*" is, else after them ("Full screen  < ON >")
function Screens.SetLabel pLabel, pWords
   if pLabel contains "*" then
      replace "*" with pWords in pLabel
      return pLabel
   end if
   return pLabel & "   <" && pWords && ">"
end Screens.SetLabel

-- a click at pX (across the card) on row pLine: -1 left of the middle of its "< value >", 1 right of it; empty: not a
-- setting's line. Where the words are: measured as drawn (vector letters, or the line's own font)
function Screens.ClickSide pLine, pX
   local tLabel, tA, tB, tW, tLeft, tBox, tBtn, tErr, tMid
   put Screens.MenuSource(pLine) into tA
   if tA < 1 or Screens.ItemPart(sMenuOrig["items"][tA], "set") is empty then return empty
   put sMenuNow["items"][pLine]["label"] into tLabel
   put offset("<", tLabel) into tA
   put offset(">", tLabel) into tB
   if tA is 0 or tB <= tA then return empty
   if sMenuGeo["vector"] then
      put Screens.VectorWord(tLabel, sMenuGeo["size"], sMenuGeo["vec"], sMenuGeo["line"], sMenuGeo["space"]) into tBox
      put tBox["width"] into tW
   else
      try
         put sMenuSlots[Screens.MenuSlotOf(pLine)]["front"] into tBtn
         put measureText(tLabel, tBtn) into tW
      catch tErr
         put empty into tW
      end try
      if tW is not a number or tW <= 0 then put round(the number of chars of tLabel * sMenuGeo["size"] * 0.6) into tW
   end if
   put sMenuGeo["left"] into tLeft
   if sMenuGeo["align"] is "center" then put sMenuGeo["left"] + (sMenuGeo["wide"] - tW) div 2 into tLeft
   if sMenuGeo["align"] is "right" then put sMenuGeo["left"] + sMenuGeo["wide"] - tW into tLeft
   -- the middle of the value: a share of the width as its chars are of the label
   put tLeft + tW * ((tA + tB - 1) / 2) / the number of chars of tLabel into tMid
   if pX < tMid then return -1
   return 1
end Screens.ClickSide

-- the window the menu is in (full screen and size are its own)
function Screens.SetStack
   if sMenuCard is empty or not exists(sMenuCard) then return empty
   return the long id of the owner of sMenuCard
end Screens.SetStack

-- a setting's values, low to high (comma list); empty: the host's own setting
function Screens.SettingValues pKey
   local tOut, tLine, tStack
   switch pKey
      case "fullscreen"
      case "glow"
      case "glow lines"
      case "glow this game"
         return "false,true"
      case "music"
      case "effects"
         return kVolumePage
      case "glow amount"
         return kGlowAmounts
      case "glow size"
         return kGlowSizes
      case "glow wipe"
         return kGlowWipes
      case "window size"
         put Screens.SetStack() into tStack
         if tStack is empty then return 1
         set the itemDelimiter to tab
         repeat for each line tLine in Screens.Sizes(tStack)
            put item 2 of tLine & comma before tOut
         end repeat
         return char 1 to -2 of tOut
   end switch
   return empty
end Screens.SettingValues

-- the value now (from the window, the volumes, the glow); the Maker's pretend one first
function Screens.SettingRaw pKey
   local tA, tStack
   if sSetDead is true and sSetPretend[pKey] is not empty then return sSetPretend[pKey]
   put Screens.SetStack() into tStack
   switch pKey
      case "fullscreen"
         if tStack is empty then return false
         return the fullScreen of tStack is true
      case "window size"
         if tStack is empty then return 1
         return Screens.Scale(tStack)
      case "music"
      case "effects"
         return Screens.Volume(pKey)
      case "glow this game"
         return Screens.GlowOwn()
   end switch
   put Screens.GlowSettings() into tA
   switch pKey
      case "glow"
         return tA["on"]
      case "glow amount"
         return tA["amount"]
      case "glow size"
         return tA["size"]
      case "glow lines"
         return tA["lines"]
      case "glow wipe"
         return tA["wipe"]
   end switch
   return empty
end Screens.SettingRaw

-- a value's words: ON / OFF, "75", "1280 x 720", "200%"...
function Screens.SettingWord pKey, pValue
   local tLine, tStack
   switch pKey
      case "fullscreen"
      case "glow"
      case "glow this game"
         if pValue is true then return "ON"
         return "OFF"
      case "music"
      case "effects"
         if pValue is 0 then return "OFF"
         return pValue
      case "glow amount"
         return Screens.GlowText("amount", pValue)
      case "glow size"
         return Screens.GlowText("size", pValue)
      case "glow lines"
         return Screens.GlowText("lines", pValue is true)
      case "glow wipe"
         return Screens.GlowText("wipe", pValue)
      case "window size"
         put Screens.SetStack() into tStack
         if tStack is not empty then
            set the itemDelimiter to tab
            repeat for each line tLine in Screens.Sizes(tStack)
               if abs(item 2 of tLine - pValue) < 0.001 then return item 1 of tLine
            end repeat
         end if
         return round(pValue * 100) & "%"
   end switch
   return pValue
end Screens.SettingWord

-- the words a setting shows now; a host's own setting: what the host answers ("-": nobody answers)
function Screens.SettingWords pKey
   if pKey is among the items of kSettingsHere then return Screens.SettingWord(pKey, Screens.SettingRaw(pKey))
   return Screens.HostSetting(pKey, 0)
end Screens.SettingWords

-- the longest words a setting can show (a line is made that wide, so a step never moves the others)
function Screens.SettingLongest pKey
   local tV, tW, tBest
   if pKey is among the items of kSettingsHere then
      repeat for each item tV in Screens.SettingValues(pKey)
         put Screens.SettingWord(pKey, tV) into tW
         if the number of chars of tW > the number of chars of tBest then put tW into tBest
      end repeat
   else
      put Screens.SettingWords(pKey) into tBest
      if the number of chars of tBest < 13 then put "Whole Objects" into tBest
   end if
   return tBest
end Screens.SettingLongest

-- the host's own setting: stepped by pStep (0: only asked); its words
function Screens.HostSetting pKey, pStep
   local tErr
   if sSetDead is true and pStep is not 0 then return "-"
   if sMenuTarget is empty or not exists(sMenuTarget) then return "-"
   try
      dispatch "Screens.Setting" to sMenuTarget with pKey, pStep
      if it is "handled" and the result is not empty then return the result
   catch tErr
      put "The setting" && pKey && "went wrong:" && line 1 of tErr & return after sMenuNotes
   end try
   return "-"
end Screens.HostSetting

-- where pValue is in a list of values (numbers: the nearest); 0: not there
function Screens.SettingIndex pList, pValue
   local i, tBest, tFar
   put 0 into tBest
   repeat with i = 1 to the number of items of pList
      if item i of pList is pValue then return i
      if pValue is a number and item i of pList is a number then
         if tBest is 0 or abs(item i of pList - pValue) < tFar then
            put i into tBest
            put abs(item i of pList - pValue) into tFar
         end if
      end if
   end repeat
   return tBest
end Screens.SettingIndex

-- a value set: the window, the volumes, the glow; kept for the next run (LIB_CONFIG); the Maker only shows it
command Screens.SettingPut pKey, pValue
   local tStack
   if sSetDead is true then
      put pValue into sSetPretend[pKey]
      exit Screens.SettingPut
   end if
   put Screens.SetStack() into tStack
   switch pKey
      case "fullscreen"
         if tStack is empty then exit Screens.SettingPut
         Screens.FullScreen tStack, pValue is true
         Screens.Remember tStack
         break
      case "window size"
         if tStack is empty then exit Screens.SettingPut
         Screens.WindowScale tStack, pValue
         Screens.Remember tStack
         break
      case "music"
      case "effects"
         if tStack is not empty then Screens.SetVolume tStack, pKey, pValue
         break
      case "glow this game"
         Screens.GlowThisGame pValue is true
         Screens.SettingGlowOn
         break
      case "glow"
         Screens.SetGlow "on", pValue
         Screens.SettingGlowOn
         break
      default
         if pKey begins with "glow " then
            Screens.SetGlow word 2 of pKey, pValue
            Screens.SettingGlowOn
         end if
   end switch
end Screens.SettingPut

-- the glow just set, on the game: the host (the Game Player answers Screens.Glow), else the window
command Screens.SettingGlowOn
   if sMenuTarget is not empty and exists(sMenuTarget) then
      Screens.ApplyGlow sMenuTarget
   else if Screens.SetStack() is not empty then
      Screens.ApplyGlow Screens.SetStack()
   end if
end Screens.SettingGlowOn

-- the setting of item line pSrc one step down (-1) or up (1): on / off flip, names go round, numbers stop at the ends (the
-- arrows); pRound true (a pick: Return, a click): past the top it goes round to the lowest, so the mouse alone reaches every value
command Screens.SettingStep pSrc, pDir, pRound
   local tKey, tList, tN, tCount, tWords
   if pSrc is not an integer or pSrc < 1 then exit Screens.SettingStep
   put Screens.ItemPart(sMenuOrig["items"][pSrc], "set") into tKey
   if tKey is empty then exit Screens.SettingStep
   if tKey is among the items of kSettingsHere then
      put Screens.SettingValues(tKey) into tList
      put the number of items of tList into tCount
      put Screens.SettingIndex(tList, Screens.SettingRaw(tKey)) into tN
      if tN is 0 then put 1 into tN
      add pDir to tN
      if tCount is not 2 and tKey is not "glow wipe" and pRound is not true then
         put max(1, min(tCount, tN)) into tN
      else if tN < 1 then
         put tCount into tN
      else if tN > tCount then
         put 1 into tN
      end if
      Screens.SettingPut tKey, item tN of tList
      put Screens.SettingWords(tKey) into tWords
   else
      put Screens.HostSetting(tKey, pDir) into tWords
   end if
   Screens.SettingsShow
   if sMenuTarget is not empty and exists(sMenuTarget) then dispatch "Screens.SettingChanged" to sMenuTarget with tKey, tWords
end Screens.SettingStep

-- every setting's line again, in place (one step may change others: THIS GAME ONLY brings the game's own glow)
command Screens.SettingsShow
   local r, s, tSrc, tKey
   if not Screens.MenuShown() then exit Screens.SettingsShow
   lock screen
   repeat with r = 1 to the number of elements of sMenuNow["items"]
      if sMenuNow["items"][r]["extra"] is not empty then next repeat
      put sMenuSrc[r] into tSrc
      if tSrc is not an integer or tSrc < 1 then next repeat
      put Screens.ItemPart(sMenuOrig["items"][tSrc], "set") into tKey
      if tKey is empty then next repeat
      put Screens.SetLabel(sMenuOrig["items"][tSrc]["label"], Screens.SettingWords(tKey)) into sMenuNow["items"][r]["label"]
      put Screens.MenuSlotOf(r) into s
      if s is 0 then next repeat
      Screens.MenuFillSlot s
      Screens.MenuDress r, r is sMenuLit
   end repeat
   unlock screen
end Screens.SettingsShow

-------------------------------------------------- lines of keys (s1-26, the Controls page)
-- "each: control  bind: controls": a line for each of the host's names, showing its keys; Return or a click waits for a key,
-- the next key is the line's (the host binds it), Escape keeps the old. Left / Right do nothing on such a line.
-- The host: function <list>("control") the names; "Screens.Setting" "controls:<name>", 0 the words shown;
-- "Screens.Bind" "controls:<name>", pKey (rawKeyDown's number): bind it, the result is what went wrong (empty: done).

-- a line of keys: "Jump:   Space, W" (no "< >": a click there waits for a key, it does not step)
function Screens.KeyLabel pLabel, pWords
   return pLabel & ":   " & pWords
end Screens.KeyLabel

-- the words a line of keys shows: the host's answer ("-": nobody answers)
function Screens.BindWords pKind, pName
   return Screens.HostSetting(pKind & ":" & pName, 0)
end Screens.BindWords

-- the row waiting for a key now (0: none)
function Screens.BindRow
   if sBindRow is an integer then return sBindRow
   return 0
end Screens.BindRow

command Screens.BindStart pLine
   local tSrc, s
   put Screens.MenuSource(pLine) into tSrc
   if tSrc < 1 then exit Screens.BindStart
   -- another line was waiting (a click on this one): it shows its keys again
   if sBindRow is an integer and sBindRow > 0 then
      put 0 into sBindRow
      put true into sPageOwn
      Screens.BuildMenu sMenuOrig, sMenuCard, sMenuRect, sMenuBackArg
      put false into sPageOwn
      Screens.LightMenu pLine
   end if
   put pLine into sBindRow
   put Screens.ItemPart(sMenuOrig["items"][tSrc], "bind") & ":" & sMenuName[pLine] into sBindKey
   put the milliseconds into sBindTime
   put Screens.KeyLabel(sMenuName[pLine], kBindWait) into sMenuNow["items"][pLine]["label"]
   put Screens.MenuSlotOf(pLine) into s
   if s > 0 then
      lock screen
      Screens.MenuFillSlot s
      Screens.MenuDress pLine, pLine is sMenuLit
      unlock screen
   end if
end Screens.BindStart

-- a key while a line waits: Escape keeps the old keys; the Return that started it, held down, is not the new key
function Screens.BindKey pKey
   local tKey, tLit, tErr, tWhy
   if pKey is "wheelup" or pKey is "wheeldown" then return true
   if (pKey is 65293 or pKey is 65421) and the milliseconds - sBindTime < 400 then return true
   put sBindKey into tKey
   put sBindRow into tLit                 -- the line that was waiting is lit again after
   put 0 into sBindRow
   if pKey is not 65307 and pKey is not "escape" and sSetDead is not true and sMenuTarget is not empty and exists(sMenuTarget) then
      try
         dispatch "Screens.Bind" to sMenuTarget with tKey, pKey
         if it is "handled" then put the result into tWhy
      catch tErr
         put "The key for" && tKey && "went wrong:" && line 1 of tErr into tWhy
      end try
   end if
   -- every line again: one key may now be on two lines, and the box grows to the widest
   put true into sPageOwn
   Screens.BuildMenu sMenuOrig, sMenuCard, sMenuRect, sMenuBackArg
   put false into sPageOwn
   if tWhy is not empty then put tWhy & return after sMenuNotes
   if tLit is an integer and tLit > 0 then Screens.LightMenu tLit
   return true
end Screens.BindKey

