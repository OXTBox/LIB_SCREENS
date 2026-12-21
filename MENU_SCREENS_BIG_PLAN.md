# Menu screens: the big plan (13 Dec 2026)

The owner, 13 Dec, after trying step 1: "looking good", and yes to every idea on the list: lists filled while playing, long lists
that scroll, grey items, "Are you sure?", a name to type, pictures beside items, more screens. The example for pictures: **an
in-engine scrolling list of our games, with our GIFs.**

Step 1 (the list, its look, the picture, save and load) is built. This page has the rest, one tube bubble a step, in tube order.
It takes the place of steps 2 to 6 in `MENU_SCREEN_MAKER_PLAN.md`; the design, file format and house rules there still hold.

## The steps

| Tube | Step | You can then | Needs | Min |
|---|---|---|---|---|
| s1-04 | **The tool keeps your layout** | move and resize its controls, save, and they stay | - | 30 |
| s1-05 | **Colours, shadow, glow, and the lit item** | set them for Normal and Lit; walk the picture with arrows, Enter and the mouse | - | 120 |
| s1-22 | **Vector letters, the default** (next, before s1-06) | draw a menu in the games' own wireframe letters, in several styles, with tabs VECTOR / FONT: `VECTOR_TEXT_PLAN.md` | 05 | 180 |
| s1-06 | **Ready-made actions, grey items** | say what an item does; Continue is grey when there is nothing to continue | 05 | 90 |
| s1-07 | **Long lists scroll** (built 14 Dec, branch menu-maker-4) | make a menu longer than the screen: keys, wheel and a thin bar move it | 05 | 75 |
| s1-08 | **Lists that fill themselves** (built 14 Dec, branch menu-maker-5; written `each: level` in the item's line) | write one line, "a line for each level", and see it filled | 06, 07 | 75 |
| s1-09 | **Small GIFs of our games** | look at a page of small copies and say if they are good enough | - | 45 |
| s1-10 | **Pictures beside items** | put a still or a GIF left, right or above an item | 07, 09 | 90 |
| s1-11 | **GAME LIST, Vibecode3D** | scroll our games with their GIFs, pick one, play it, come back to the list | 06 to 10 | 120 |
| s1-12 | **GAME LIST, xRay** | the same list in the raylib engine | 11 | 120 |
| s1-13 | **Pages, Back, "Are you sure?"** | open Sound from the menu and come back; get asked before Restart or Exit | 06 | 75 |
| s1-14 | **My script** | write an item's own script in the SCRIPT tab, checked before it is used | 13 | 90 |
| s1-15 | **A name to type** | type a name for a saved game or a high score | 13 | 45 |
| s1-16 | **Games use these files** | play a game whose pause screen comes from a file, looking as it does today | 13 | 90 |
| s1-17 | **The Screen, Sound and Controls pages** | click Screen in a menu and see every screen setting on one page, from a file; step them with left / right; they are remembered | 13, 16 | 150 |
| s1-18 | **More screens, ready made** | start from game over, levels, characters, load / save, difficulty, high scores, how to play, credits | 08, 13, 15 | 90 |
| s1-19 | **The Python window** | see the same screens there, with effects and moving GIFs | 11 | 120 |

About 22 hours in all; about 13 to the end of the game list in both engines. s1-02 (title cards) comes right after these: it is one more
ready-made screen by then. Each step is a branch and ends in something to open and try.

## The game list (s1-07 to s1-12)

    +------------------------------------------------------------+
    |  [GIF]  Dead Days           <- still, a little dark         |
    | >[GIF]  DOT MAZE            <- lit: its GIF plays           |
    |  [GIF]  Eagle Dive                                         ||
    |  [GIF]  Fare Dash                                          ||  <- thin bar
    |   All   Road   Ball   Maze   Flight   Racing  ...           |
    +------------------------------------------------------------+

- **It is a menu screen like any other**: a text file made with the Maker, filled by "a line for each game". Nothing in it is
  special to games: the same file kinds make a level picker or a character picker.
- **Where it runs:** a game of its own (`LIB_GAMES/Vibecode3D_Games`, name to choose: GameList for now) in the Game Player, with a
  slow 3D scene behind it. Picking opens the game in the same program (`GL.Open`, as the Sequential Runner already does), and
  leaving the game brings the list back at the same line. Like an arcade cabinet.
- **The list:** the game scripts in LIB_GAMES (67 files today), styles from `LIB_GIF/tags/game_styles.txt` as filter pages,
  title and keys from each game's script (`GL.Info`).
- **The GIFs:** the owner's own recordings, `GIF_HAND_12_11_2026-0002_TRIMMED` (71 GIFs of games, a few are second takes). A game
  without one gets a plain card with its name. The originals are never changed.

### What was measured (13 Dec)

| | |
|---|---|
| The originals | 480 x 320, 9 KB to 1.9 MB; 4,556 frames together, 2.7 GB if every frame were unpacked at once |
| Twelve originals playing at once in a scrolling list, OXT-Beyond | **not known**: the test never came back and held OXT-Beyond for many minutes. Loading, playing or something else: s1-10 finds out, one GIF at a time, with a time limit |
| Why (14 Dec, s1-10) | `set the filename` of a GIF from \\wsl$ in OXT-Beyond on Windows: 1.7 s (Dot Maze) to 14 s (Grid Sprint, 372 pictures) for a SMALL copy. Read the bytes and set the text: 6 to 65 ms. ISSUES 0060 |
| A small copy (240 x 160, 10 pictures a second, first 4 s, 64 colours) | 13 KB (Dot Maze), 72 KB (Grid Sprint), 161 KB (Dead Days) |

The design doesn't lean on it, whatever the cause: **small copies, and only the lit item's GIF plays.** The others show one still picture. Only the lines
on the screen and a few either side are loaded. s1-10 begins by measuring that: a step of the scroll must stay under 33 ms (30 a
second) before the list is built on it. If playing even one GIF is too slow in XT, its frames become one long picture strip,
and the list shows one window of it at a time.

A warning from 11 Dec: the owner found the half-size copies of the gallery ugly ("look awful"). Those threw away colours and
small changes. These are made another way, straight from the originals; s1-09 is the owner's look at them **before** anything uses them.

- **Vibecode3D (XT):** image objects in the menu's group; the still is the first good frame, the GIF is put in when the item is lit.
- **xRay:** raylib textures; the bridge can already step through a GIF's frames (`xt3d_LoadImageAnim`). A small GIF of 40 frames is
  6 MB unpacked, so the lit one and its two neighbours are kept.

## The other steps, in short

- **s1-04.** A script file can't keep a moved control: on 13 Dec the owner's changes (a smaller list, a thin bar under it) were lost on
  save, and were put into the script by hand. The tool becomes a real stack file, as the Priority Tube is: the stack holds the layout,
  the script stays a text file in git and is put into it. Its script must never move a control that is already there.
- **s1-05.** Very few controls (the owner's word): shadow and glow each on/off, colour, size. A glow on a 3D menu goes on the
  deepest copy. The lit item's look is the second set. Text effects over a moving game are measured here.
- **s1-06.** The actions are lines in a text file the tool reads. The same names as the three dot menu, ending in the same handler.
  An action no game answers says so. Grey: an item can say what it needs (`needs: saved game`); the game answers yes or no, and
  the arrows skip grey lines.
- **s1-07.** The lit line always stays in view; Page Up / Down, Home and End too. Lines are reused, not made anew: a list
  of 300 costs no more than one of 10. The file says how many lines show (`lines 8`), or as many as fit.
- **s1-17 (changed by the owner, 14 Dec).** "Screen", "Sound" and "Controls" can't be a single option: a click on them on screen
  must show a page with every setting of the kind. Single settings stay in the three dot menu. A page is a file, in a folder of
  its kind: `Data/GUI/Screen_Options`, `Data/GUI/Sound_Options`, `Data/GUI/Keybind_Editor`. `default_screen_options_card.livecode`
  is the one most games use; `MeadowMarsh_screen_options_group.livecodescript` is one game's own, made another way. With no file
  named, the game's own is tried first, then the default; the player's own Data folder (Documents/Data/GUI/...) before ours
  (`LIB_SCREENS/Data/GUI`). A menu item may name its own file (`opens: GUI/Screen_Options/...`), always relative to the Data
  folder. Already built (with s1-06): the three actions, the folders, the lookup (`Screens.PageFile`), and in the Maker "Its page
  file" in the Needs menu (found by its name, or a file chosen; the owner moved it there, 14 Dec). Still to do here: the pages themselves (the old Options card,
  TemplateOptions in the owner's keepsake, is the first look), shown in the game's window over the game as the glow panel is,
  and in the xRay bench. Controls has a window today (LIB_INPUT's), used until its page exists.
  **Built 16 Dec, MERGED 16 Dec night. Controls page = s1-26, built 16 Dec night on `controls-page` (`default_keybind_editor_page.txt`: a line a key, Return then the key; LIB_INPUT).** The owner chose text pages + groups: a page is a menu
  file (`default_screen_options_page.txt`, `default_sound_options_page.txt` in Data/GUI) drawn over the menu in its look, lines
  `set: <setting>` stepped with Left / Right (full screen, window size, glow on / amount / size / this game only, hiding = the
  host's cull mode; music, effects), kept through LIB_CONFIG; a game's own `_group.livecodescript` page too. Rows: "all of the
  above" (the owner). Controls keeps LIB_INPUT's window (no keybind page yet). Test t110.
- **s1-08.** `item  levels/*  a line for each: level`. The game (or the player) answers with names, and a picture for each if it has
  one. The tool fills it with made-up lines so that it can be designed. An empty list shows one grey line ("No saved games").
- **s1-13.** Indented lines become their own page, with Back; Escape goes back too. Yes / No is one shared page with No lit first.
- **s1-14.** A script is tried on a spare hidden button first: a wrong one replaces the good one without a sound otherwise.
- **s1-15.** Keys go to the name box, not the game; Escape leaves it; names are made safe for file names.
- **s1-16.** First the pause screen of today, rebuilt as a file and compared with the old one. A user's own file wins over ours.
- **s1-18.** Saving and loading a game, characters and the level editor are not things every game can do today. The screens come
  first; a game joins by answering them.
- **s1-19.** Known gap: a stack's GIF stands still in the Python window (first frame only).

## The owner's answers (13 Dec)

1. The list is called **GAMES** on the screen.
2. In it: every game with a style in `game_styles.txt`, except "tests"; Comfy games later.
3. A game opens in the same program, so the list comes back when it ends.
4. It does not take the Library's place: it is "a type of player but not always the best type of player for the job".

5. Nothing a menu item does ever happens in the main design view; a pick only says what it would do.
   One exception (the owner, 20 Dec): an overlay's console lines run in the Maker's picture, because the console is meant to be
   one consistent console on every screen of a game or app (tube ac-01, App-Console Review/Plan).
6. Vector letters are the default and the fallback (s1-22). Font files that travel with a game come later (s1-23).

## Done

- **s1-25, a real game answers** (20 Dec, built on `udead-run`, waits for the owner's look): uDead's robot run (LIB_GAMES) plays
  the 30 maps of 2009, LivingInn to ArcadeTwoHard (rush 6 s, then the J cheat), a line a map in the runs file; uDead answers the
  lists level, character, high score, score and hears the picks (a map plays, a character is kept, `robot` starts / stops the
  robot). Game Player: the game is asked first for every list (LIB_DEV). uDead's own pause screen `Data/GUI/Menus/uDead_pause.txt`.
  The scores are made up from the run (100 a living taken before the cheat, 10 a dead standing, less 2 a second). Test t116.
  Not yet: the Maker asking the game under it (it still shows made-up names), Game over shown by the player.

- **s1-18, ready-made screens** (20 Dec, merged 20 Dec; the owner: "the menus look great", no Back line in them): nine menu files in `Data/GUI/Menus` (game over, levels,
  characters, difficulty, load game, save game, high scores, how to play, credits); the Maker's **File > Start from**; the actions `levels`,
  `characters`, `saved games` work now, and `difficulty`, `save as`, `high scores`, `how to play`, `credits` are new. New in a menu file: `text: yes`,
  a line of only words (Does > Only words, never lit). What a game answers: `Data/GUI/Menus/MANIFEST.md`. Test t114. Not yet: a game that
  answers (s1-25), the Game Player showing Game over by itself, the xRay bench tried.

- **s1-16, games use these files** (15 Dec, built on `menu-files`, waits for the owner's look; his answers: add the missing parts so
  it looks as today, EXIT asks first): menu files learn five lines, **title**, **hint**, **box** (round it all), **line back** and
  **lit back** (behind each line, and the lit one's), in the builder, the painted scene (xRay) and the Maker (Menu tab, **Frame v**:
  Title..., Hint..., the three boxes, As the pause screen, None; colours in the file). The Game Player's pause screen is now the file
  `Data/GUI/Menus/default_pause.txt`: PAUSED, RESUME, EXIT in the dark box with the green edge, the lit one solid green, the hint;
  compared with the old one in t108 (the box 285 wide instead of 280, RESUME 3 pixels lower). EXIT asks "Are you sure?"; Escape goes
  back a page, then goes on; the mouse is the menu's (the game's card hears no click). The player's own file wins
  (`Documents/Data/GUI/Menus/<Game>_pause.txt`, then `default_pause.txt`). No file, or the GAMES list already on the card: the old
  pause screen. Installs copy the file (vibeinstall.py, LIB_PUBLIC `menu-files`). Tests t108 (player), t109 (Maker), t83 now asks
  for no file. Not yet: the xt3d bench's pause screen (still the old one), the Python window.
- **s1-15, a name to type** (15 Dec, built on `menu-name`, waits for the owner's look; his answers: 20 letters, spaces yes, typed
  in place): an item's column `ask: name` (`item  save  Save as *  ask: name  do: save game`) is a box typed in the line itself. A
  pick starts it: the line stays lit and shows the name and "_" where its `*` is (no `*`: after the words; none given yet: "...").
  Every key is the name's meanwhile, never the game's; Backspace takes one back; at most 20. Return (or a click on it) keeps it:
  made safe for a file's name (no `\ / : * ? " < > |`, one space between words, no dot at the end, CON / LPT1 and the like get a
  "_") and the host hears the pick with the name (a filled line's place; My script: `menuPick.<id>` gets it as pName). Escape, or a
  pick of another line, leaves it: nothing kept, and the name before stays. The host may give a name first
  (`Screens.SetMenuName`, the one used last time). Maker: Does > **Asks a name first** (with any action), the picture takes the
  keys while a name is typed and the status says what would go to the game; nothing is saved. Example:
  `Data/Default/MyGame/Screens/Name_Example.txt`. Tests t106 (63 x 2), t107 (Maker). Painted (xRay) shows it too (t106); in a real
  game only once games use these files (s1-16). Ready-made save / high score screens: s1-18.
- **s1-14, My script** (15 Dec, built on `menu-script`, waits for the owner's look): Does > **My script** ("do: script") gives an
  item its own handler. Handlers are named message.item, as a giant popup's items would hear them (the owner, 15 Dec: "Item" is a
  LiveCode word and confusing): `menuPick.sound pName, pHost` (picked), `mouseEnter.sound` / `mouseLeave.sound` (lit by the mouse
  or the arrows / no longer), `arrowKey.sound pKey, pName, pHost` (Left / Right while lit); Add a handler (Script tab) makes any
  of the four from a template, or all of them. One script for the whole menu, saved beside the menu
  file (`Pause.txt` -> `Pause_script.livecodescript`). The Maker's fourth tab, **Script**: the items on the left (a click goes to the
  handler; an item that tells the game gets one), the script over the picture, checked as it is typed ("Line 4, character 7: ...",
  Check selects it). In a game, lib_screens tries the script on a spare hidden button first and uses only one with no mistake; the
  one before stays. No handler: the game is told the pick, as before. Nothing runs in the Maker (a pick says which handler would).
  OXT-Beyond has no list of the engine's error words: `default/script_errors.txt` (LiveCode's 584). Example:
  `Data/Default/MyGame/Screens/Script_Example.txt`. Tests t104 (34 x 2), t105 (31 x 2). Not yet: games loading these files (s1-16).
- **s1-13, pages, Back and "Are you sure?"** (15 Dec, built on `menu-pages`, waits for the owner's look): in lib_screens, an item
  with indented lines under it (and no `do:`) opens them as its page, same place and look, with **Back** added at the end; pages in
  pages; Escape goes back (on the first page Escape stays the host's). Restart, Exit, and Save game over a saved game ask first: one
  shared page, "Are you sure?" (grey), **No** lit first, Yes; No or Escape: back on the line asked about; Yes: the host hears the pick.
  `ask: yes` / `ask: no` in an item's line changes that. The Maker's picture does all of it (its status says which page shows) and
  its Does text says what asks first. Works painted too (xRay). Example: `Data/Default/MyGame/Screens/Pages_Example.txt`.
  Test t103 (48 x 2); t96, t97, t99 now answer Yes. Not yet in games: the Game Player's pause screen and ... menu are not menu
  files until s1-16, so they don't ask yet.
- **s1-09, small GIFs** (14 Dec; the owner picked "thin": lines widened a little, then halved): `LIB_GIF/python/small_gifs.py`, copies in
  `LIB_GIF/GIF_LOGS/GIF_SMALL_12_14_2026-0001/games` (never in git), a still `.png` beside each.
- **s1-11, GAMES** (14 Dec, built on `menu-maker-7`, waits for the owner's look): `games/Vibecode3D_Play_GameList.livecodescript`, `GAMES_menu.txt`,
  `GameList.exe`. 62 games with pictures, Left / Right a style, a pick plays in the same program and the list comes back lit on it
  (tried live with two games). Kept out of LIB_GAMES (everything that walks it would meet it). 3 lines show at 240 x 160.
- **s1-10, pictures beside items** (14 Dec, built on `menu-maker-6`, waits for the owner's look): `picture left` (right, above, a size) in
  the file; stills on the lines, the lit line's GIF plays after 150 ms; plain card when none. Maker: "Pictures" right of Scroll bar.
  At 240 x 160, 3 lines show on a 600 high picture. Measured live: scroll step 13 ms worst, lit GIF 30 ms.

- **s1-06, what an item does and needs** (14 Dec, built, waits for the owner's look): under the list, for the item the cursor is in: `Does` and `Needs`, two menus
  whose lines come from `menu_maker/menu_actions.txt`. In the file: `do: exit`, `needs: saved game`. Without a `do:` the game is told the item's
  name, so EASY, MEDIUM and HARD need nothing chosen. `Missing | There` says how the picture shows the items that need something; it starts on
  Missing, so grey is seen.
  Screen, Sound and Controls open a page, not one setting (the owner, 14 Dec, see s1-17): their page file is shown and can be chosen
  in the Needs menu; Full screen, the volumes and Window size left that menu (the three dot menu keeps them, the player still answers them). Grey is made from the item's own lightness and the colour behind it: no new look control. A pick only says what it would do.
  A renamed line keeps its action; a pasted or imported list keeps it only where the words are the same.
  In the Game Player `Player.MenuDo` / `Player.MenuHas` answer (restart, exit, full screen, glow, controls, sounds and console end in the three dot menu's own
  handler); nothing calls them in a real game until s1-16. Volumes and window size wait for s1-17, the lists for s1-08, Back for s1-13. Not in the xRay bench yet.
- **s1-24, Fade** (14 Dec; the owner: "looks excellent"): on the Game tab the list of games is half as high, under it the
  slider Fade, 0 to 100. A veil as big as the picture lies over the game and under the menu, in the colour behind it, blendLevel 100 - the value.
  Black uses blendMultiply, white blendScreen, any other colour plain ink (the owner, 14 Dec); at 0 there is no veil at all. In the file: `fade  40` (no line = 0). The library draws it
  (`Screens.BuildMenu`; `Screens.FadeMenu` changes only the veil, 0.3 ms), so a game gets it too.
  **Measured, the same in LiveCode and OXT-Beyond:** on black and on white it ends exactly at the background. On colours between, these inks don't: on 20,20,40
  a full veil leaves the background 2,2,6 and a bright line 10,20,20; on 90,60,60 the line is still 45,60,30.
  Plain ink (srcCopy) ends exactly there at any colour, so it is used for those. All 62 listed games start on pure black (checked).
  In a real OXT-Beyond window the veil costs about 2 ms a drawing on a bare picture; over Dead Days and Squad Buggy held still, 0 and 50 can't be told apart.
- **s1-04** (13 Dec): the tool is `menu_maker/Menu_Screen_Maker.livecode`, its script `maker_script.livecodescript`, put in with `put_script.py`.
  The - and + buttons are gone (the owner: typing does it); the list is 250,40,400,220, text 15, an upright bar 12 thick.
  A later step that needs new controls adds only those, once, and never moves what is there.
- **s1-05** (13 Dec; the owner: "looking great"): Look of Normal / Lit, Color, Shadow and Glow (on, colour, size 1 to 40) under
  Anchor. The lit item, its keys, the mouse and the pick are in `lib_screens`, so a game gets them too. In the file:
  `glow  0,200,0  size 10  off` ("off" keeps the colour and size). A new menu starts with a yellow lit item with an orange glow.
  Measured with no window: shadow and glow on all six items add about 3 ms to a full drawing of 900 x 600 (20 to 23 ms, saving the
  picture included). Over a moving game: see the next entry. The colour chooser works (the owner).
- **s1-22** (13 Dec, night; the owner: "super great", every style stays, Line and Spacing sit well): the owner's own tabs, Game | Menu | Overlay and in Menu Font | Vector, every control where their
  sketch has it, and vector letters as the default and the fallback. `VECTOR_TEXT_PLAN.md` says what is built. The list of games is on the Game tab now.
- **A game under the menu** (13 Dec, the owner's idea, the owner: "everything is looking excellent"): File > Load... has Game, Menu and Overlay. Game
  lists our games; the one picked plays in the picture under the menu, steered by the keys of the GIF recordings (`LIB_GIF/RUNNER_LOGS`, on
  this PC only; a game without one gets a usual play). Escape stops and starts it, `(no game)` takes it away. The status line says its frames a
  second. The game runs in a hidden stack (`menu_maker/game_under.livecodescript`), on the engine as it is; its script is not changed, only
  `the keysDown` is read from the recording in the copy that plays. All 62 listed games start and play (t93, both engines). No sound.
  ConeProbe3D, CorridorLab, LanternLadders and Thrmnlra also use controls of their own, which can't show there yet.
  **Measured in a real OXT-Beyond window, effects on all six items off / on:** Dot Maze Lean 30 / 30 frames a second, Squad Buggy 28 / 30,
  Dead Days 13 / 13. The effects cost nothing that shows.

## Later: overlays (the owner, 13 Dec)

File > Load... > Overlay is in the menu and says it comes later. The idea: a layer between or over the game and the menu that can work with the menu, the
mouse and the developer console, opened with a right click (Control click) or a three dot menu. To decide with the owner first: what an
overlay is made of (a menu file, a picture, a stack?), what it may do to the game, and who gets the mouse when they lie on each other. The
hidden stack already has the game's own engine, so the console (`LIB_ig3d/livecode/lib_console`) can run its lines there.

**Decided with the owner, 20 Dec (s1-21 starts):**
- An overlay is **a menu file**: the same kind of file as a menu screen (items, fonts, glows), saved and loaded the same way, drawn as a
  see-through layer over the game.
- What it may do: **send lines to the developer console**, which run in the game's own engine. What the owner first had in mind: special
  effects, "like the game's spaceship pointing at the mouse and shooting at the text the player clicks on, or adding some sparkles or
  snowflakes whatever". Not sure yet, so the console is the start. The console key: Control + Tilde, Control+M or an F key (the Game Player
  already uses F4).
- The mouse: **the game first**, unless the command line / LLM comment field is open.

**s1-21 step 1, built 20 Dec, MERGED + PUSHED 20 Dec (the owner: "looks great"):**
- File > Load... > Overlay and the Overlay tab (Load overlay..., No overlay, Console (F4)): a menu file drawn over the game, under
  the menu, by a second copy of lib_screens (hidden stack "MkOverlay", its group "ScreensOverlay"); fonts, glows, pictures and the
  lit line work as in a menu. lib_screens: `Screens.SetLayer`, `Screens.SetHome`; a control of another copy is not its own.
- Does > Console line (`do: console line  runs: <the line>`, menu_actions.txt): the line runs in the console, as if typed there.
  Two spaces inside a line become one (they part a menu file's columns).
- F4 in the Maker: the console (lib_console, the Game Player's colours) over the picture's lower left. With a game loaded the
  lines run in it (game_under's Under.DoHere: its card, its engine); else in the Maker. Escape gives the keys back.
- The mouse: a click on the picture goes to the game first (Under.Click: its Game.OnClick, in the game's own place), then to
  the overlay or the menu. While the console shows the game gets none. The game's keys stay the recording's (as before).
- Measured headless: DotMaze 19 fps with or without the overlay. Test: tests/t115_overlays.txt, 48 checks, both engines.
- With Fade above 0 the menu's veil dims the overlay too; its clicks still reach the overlay items (Mk.OverlayTarget).
- Not yet: effects (sparkles, snow, the ship that aims at the mouse and shoots the clicked words); the live mouse position for
  the game; overlays in the Game Player itself (a game's own overlay file); the LLM comment field as a mouse taker.

**s1-21, the owner's answer of 20 Dec (after the push):** "a click should go to a menu if a menu is on the screen. Then the
overlay. I think it depends on what's under the mouse and/or screen partitions if the overlay is some kind of tool palette,
top of the screen menu, or GUI application features." Step 1's "game first" gets turned round. The rest of s1-21 is on the
tube: s1-27 click order (menu, overlay, game), s1-28 sparkles and snow, s1-29 the live mouse for the game, s1-30 the ship that
aims and shoots the clicked words, s1-31 overlays in the Game Player, s1-32 the console / LLM comment field taking the mouse.
The click rule by screen parts: LIB_GUI/NEXT.md. Overlay console lines may run in the Maker's picture (the owner, 20 Dec: yes).

**s1-27, s1-32, s1-29, built, MERGED + PUSHED 21 Dec (the owner: "everything is looking great"):**
- One rule for every click, `Mk.MouseGoesTo`: the menu item under the mouse, else the overlay item, else the game. One gets it, not
  two. While "Are you sure?" shows or a name is typed, the whole picture is the menu's. The rule by screen parts (LIB_GUI) comes here later.
- The console (F4) or the LLM comment field, when open, keeps the mouse from the game. In the Game Player: the click that leaves the
  console's line only gives the keys back, it is no longer also a click in the game; an open comment field takes every click.
  In the Maker the console counts while it shows; nothing opens the comment field there yet (GameNotes knows only a game's window).
- The game under the menu reads the live mouse in its own place (`Mk.GameMouse`, game_under's `Under.Mouse()` ...), also over a menu
  item, so a ship can aim at the words (s1-30). A held button counts only when it went down on the game. Hunter and uDead look round by
  holding the pointer in the middle, so they get no live mouse here.
- Off the picture nothing changes: the game follows the recording.
- The Maker's character list says "Character / Names Are / Managed By / Game Script / This Is A / Template" (the owner's words, 21 Dec).


**s1-28, sparkles and snow, built, MERGED + PUSHED 21 Dec:**
- Two more lines of a menu file, so a menu and an overlay can both have them: `snow  235,245,255  amount 60  size 4` and
  `sparkles  255,240,160  amount 24  size 9  on words` ("on words": they twinkle on the words only). Over the game, under the words.
- The Maker: Effects, under Frame: Snow, Sparkles, A few / Some / Many, Sparkles on the words only, the two colours, None.
- A console line, so an overlay's item too: `Screens.Effect "snow"` (on / off), also "on", "off" or a number. It goes to the overlay
  while there is one, else to the menu; it is not saved.
- A click on a flake is the click of what lies under it (`Mk.SeeThrough`, as for the veil).
- Each kind is one graphic. Its chance is its own, a game's random stays the same.
- The owner, 21 Dec: "Busy overlay does slow and/or interfere with the mouseover menu response"; try markerPoints. Now a point a flake and
  the flake its markerPoints (`Screens.EffectDraw "lines"` / "markers" compares; Python and xRay: lines). Headless, OXT-Beyond, lines ->
  markers: 60 flakes + 30 sparkles, script 0.8 -> 0.3 ms a drawing; 200 + 100, 2.5 -> 0.9 ms; paint about the same (2.5 to 3.1 ms, 2.5 with none).
  The price: one size for all flakes, and sparkles come and go instead of opening and closing.
- Two more things that slowed the mouse: the snow had a repaint of its own, up to 25 a second beside the game's 30 (now it moves inside the
  game's: Screens.FxStep, Mk.FxStep, Under.Draw); and mouseEnter waits when a game fills its 33 ms (now the lit line also follows the
  mouse at every step of the game: Mk.HoverAt). Test: tests/t118_snow_and_sparkles.txt, 56 checks, both engines.

**s1-30, the ship shoots the clicked words, built and merged 21 Dec (the owner: "Looks great, better than I expected. Timing is fine"):**
- A line of a menu file, `shots  on` (written only when on); the Maker: Effects > The ship shoots the words; a console line, `Screens.Effect "shots"`.
- Rock Field is the first game. The mouse on the picture has the ship: it turns to the mouse, the recording's keys and clicks are left out, rocks
  do not hurt it. A click on a word of the menu or the overlay: a shot flies there (0.1 to 0.3 s), the word bursts into its own lines (0.48 s), then
  it is picked. A click beside the words: the game's ordinary shot.
- The click stays the menu's (s1-27). The Maker asks the game (Mk.Shoot, Under.MenuShot, `Game.OnMenuShot`), the game answers `Menu.ShotLands`; after
  0.9 s it is picked anyway. A game without the handlers, or standing still: picked at once.
- lib_screens: Screens.ShotsOn, Screens.WordRect, Screens.BurstWord. The messages: LIB_ig3d/ENGINE_CONTRACT.md. Test: t119, both engines.

**s1-34, three more games shoot the words, built 21 Dec on `ship-shoots-2`, waits for the owner's look:** same line in the file, same timing.
- City Shield: the cross is at the mouse; a shot goes up from the nearest block. Beside the words: a burst, free. No streak takes a block.
- Bat Duel: the bat follows the mouse and throws a ball. Beside the words: it serves (by itself after a second). A ball past the bat costs nothing.
- Squad Buggy: the gun. The recorded play's keys go on driving, only its clicks are left out; holding the button beside the words keeps firing;
  no soldier falls. The shot flies over the screen, not the course, so it meets the word while the buggy drives.
- Test: t120, both engines (T120_GAMES=<game>: one game, they can run side by side).

**s1-31, a game's overlay in the Game Player and the xt3d bench, built 21 Dec on `player-overlays`, waits for the owner's look:**
- `GUI/Menus/<Game>_overlay.txt`, the player's own (Documents/Data) before ours; no `default_`. Over the game, under the ..., the console and every menu.
- A click on a line is the overlay's, anywhere else the game's. Console lines run in the game. Paused: the snow stands still. ... > Hide overlay.
- Any file, to try: `Player.OverlayTry "<file>"` in the console (the bench: `xbOverlayTry`).
- All of it is lib_screens' Screens.Overlay... ; tests: t121, xt3D_Raylib_Livecode_Bridge/tests/overlay_bench_headless.txt.
