# LIB_SCREENS: plan (27 Nov 2026; step 3 built 29 Nov, see Progress at the bottom)

Screens every game gets for free, through the game player (as LIB_LOADING_SCREEN's loading screen did),
so no game script changes. First set: `default/pause` and `default/options`. A title screen can come later.

Owner, 27 Nov: the old Vibecode3D player's options group (window size, full screen, music volume, effects
volume, sliders and scripts) "should be standard in our games". Rule: a game window matches the Library's
scale unless a fullscreen option is used (tube x1-10 folds in here).

## Source: the owner's keepsake stack

`LIB_LLMIN/Pause_Menu_Group_and_OptionsMenuGroup/OLD_VIBECODE3D_GUI_v1_11152026_keepsake.livecode`
(stack VIBECODE3D_LIB_MCP). Harvest: `~/projects/XTJSON/OLD_VIBECODE3D_GUI_v1` (PARTIAL: the main stack's
JSON + scripts were written, then the LiveCode standalone stopped; no manifest. Harvest again before step 2).

| Card | Group | What is in it |
|---|---|---|
| Edit_Pause | TemplatePause (id 3979) | backdrop; buttons MAIN (GoTitleButton), OPTIONS (OptionsOfPlay), RESUME, EXIT |
| Edit_Options | TemplateOptions (id 3905) | tabs GENERAL / HIDING; ScreenSizesMenu; FullScreen, AntiAlias, UseEffects, BackMountains (+FX) toggles; Music + FX volume sliders (0-100); HidingPageGroup (CullToggle0-3 + notes); Apply |
| Play.Canyon / Play.Hunter / Title | PauseMenuGroup, OptionsGroup | copies of the templates (the older form, no HIDING tab) |

How the old one works (keep this, it is good):
- every control only writes a pending custom property of the main stack: `OptionsNewFullScreen`,
  `newResolution`, `OptionsNewVolume`, `OptionsNewFXVolume`, `OptionsNewCullMode`...;
- Apply hides the group and calls `OptionsApplied`, which makes them real; RESUME sends `ResumeGame`;
- sliders: a rectangle dragged along a track (mouseDown + `send dragMove in 2 ms` while the mouse is down);
- buttons glow on enter / press (outerGlow).

## Where things go

| Piece | Home | Why |
|---|---|---|
| pause + options panels, built by script | `LIB_SCREENS/default/` (lib_screens.livecodescript) | screens, not menus |
| "Options..." item in the player's "..." menu | game player, LIB_MENU style | the one place menus and screens meet |
| music / effects volume | LIB_AUDIO (pool + kit already there) | one sound owner |
| window size, full screen | game player (and the Library for its own window) | it owns the window; Library scale unless fullscreen |
| anti-alias, effects, back mountains, hiding (gCullDefault) | engine settings the player already passes | as in the old OptionsApplied |
| saved choices | per user, Data folder (LIB_DATA / LIB_USERS) | survives reinstall |

Rules: template colours before every create; popups from mouseUp; open placement and close-and-free rules
(LIB_ALPHA 12b); both engines (Engine 1 XT player and the xt3d bench); Python runtime too.

## Steps (each its own branch, his look before merge)

1. Measure in LiveCode: `the fullScreen`, `the fullScreenMode`, window resize while scaled; write LIVECODE_FACTS.
2. Harvest the keepsake fully; lift the two groups' look (sizes, colours, glow) into a script that builds them.
3. Pause screen: Escape shows OPTIONS / RESUME / EXIT (replaces the bare pause), in the game player.
   MAIN (to the title card) comes later with step 8: owner 27 Nov, title cards go behind other work
   ("we will rarely use it during development").
4. Options GENERAL: screen size, full screen, music + effects volume (LIB_AUDIO), Apply; saved per user.
5. Options HIDING + the engine toggles (anti-alias, effects, mountains), as the old card had them.
6. Python: fullScreen in the play window and stack runtime; check every game opens and pauses (survey).
7. Install on V: (after the test-subject notes, as with every V: refresh).
8. LATER (tube s1-02, behind other work): title card on demand + MAIN on the pause screen.

## The owner's answers (27 Nov)

1. **Title card in every game, to fall back to.** MAIN on the pause screen goes to the game's title card.
   It need not be card 1; it only has to exist when MAIN is clicked: the player makes it on demand if the
   game has none (`default/title`). Source: the keepsake's card "Title" (group "Title": field TITLE = the
   game's name, button PLAY, field Instructions; plus its PauseMenuGroup with OPTIONS and EXIT).
   Title text from game.txt (name) and the script header (keys line) where the game has them.
2. **Flat style for now** (the game player's current look). A glow review comes after shaders (x1-09).
3. **Screen sizes: my choice** (his old menu: the screen divided by 1, 1.2, 1.4 ... 3, i.e. 1536x864,
   1280x720, 1097x617, 960x540 ... 511x287 on his 1536x864 screen). Chosen:
   - same list, worked out from the screen the window is on (not fixed numbers), largest first;
   - a size changes the WINDOW's scale, not the game's view: the game keeps drawing its 900x600 units, so
     nothing is cropped (the g1-03 lesson); sizes that would not fit the screen are left out;
   - "Match the Library" at the top = the default (his rule); Full screen = the largest scale that fills
     the screen, black bars on the long side (the 3:2 view is kept);
   - the pick is saved per user and used by every game until changed.

## Progress

| Step | State |
|---|---|
| 1 measure fullScreen | open: needs a shown window (headless has no screen); asked of the owner before taking his screen. Needed by steps 4 and 6 only |
| 2 harvest | DONE 29 Nov without a new run: the 27 Nov harvest (`XTJSON/OLD_VIBECODE3D_GUI_v1/stack_VIBECODE3D_LIB_MCP.json`, cards Edit_Pause and Edit_Options) holds both groups whole: every control, its props and its script (HidingPageGroup 15 controls incl. CullToggle0-3). The keepsake stays in LIB_LLMIN until step 5 has used it |
| 3 pause screen | MERGED + pushed 29 Nov (his look: "pause and exit work clean", tried in 3 games; "looks good, not amazing" -> tube s1-03, a GUI for quick on-screen menus, bottom of the tube). Tests `tests/t83_pause_screen.txt` 32/32 both headless engines |
| 3b the xt3d bench (xRay) | MERGED + pushed 29 Nov (+ `bench-audio`: sound and music via LIB_AUDIO, his ear: "works fine"): Escape pauses (RESUME / EXIT over the 3D view; EXIT ends the game as Escape did). `Screens.Host` takes the rect to cover. Seen in the Python play window (uDead, SquadBuggy) |
| 4 options, CHANGED by the owner 29 Nov | no OPTIONS button and no options panel ("the game OPTIONS menu group ... we don't need if we have the three dot menu"): an **Options** line in the ... menu, MERGED + pushed 29 Nov: Full screen (letterbox, SEEN: "the Pause Menu is perfectly placed") and Window size (the screen / 1 .. 3 list). The ... is a see-through label found by the window's mouseUp (his rule: a label over a hidden real menu with black words). t84 27/27 |
| 4a remembered | MERGED + pushed 29 Nov: branch `options-memory` (here + LIB_DEV) + new LIB_CONFIG: a pick is kept for every game (Documents/My Games/Vibecode3D/Config/screens.txt); each window takes it once; a saved size this screen does not offer -> Normal; after a size change the window is centred on its screen. t85 10/10 both engines. Window sizes still not seen by him |
| 4b volumes | MERGED + pushed 29 Nov (branches `volumes` here + LIB_DEV, LIB_AUDIO `master-volume`): Music / Effects volume 100 / 75 / 50 / 25 / Off under Options, kept in LIB_CONFIG (section audio); LIB_AUDIO got a music / effects master (each word's own volume scaled by it). t87 11/11 |
| 4c pages again (owner, 14 Dec 2026) | on-screen menus DO get category pages: Screen, Sound, Controls each open a page of every setting of the kind, from a file in `Data/GUI/...` (see MENU_SCREENS_BIG_PLAN.md, s1-17). The three dot menu keeps its single lines |
| 5 old Options card's HIDING + toggles | only if he wants them, as lines under Options |
| 6 Python | MERGED + pushed 29 Nov, xtalk_py branch `play-pause`: Escape in the play window goes to the game's pause first; the mouse is never grabbed while paused; a script's scaleFactor / fullScreen move the window (8 window rule checks). All 61 games pause and resume hidden in Python (DeadDays: its first Escape turns mouse look off, by design) |
| 7 V: | DONE, MERGED + pushed 29 Nov (LIB_PUBLIC branch `player-libs`): the Game Player finds libraries in Vibecode3D Common; the install ships the loading screen, LIB_SCREENS and LIB_CONFIG (the copies on V: had no loading screen before). verify: 54 titles start. ComfyGames app not touched |
| 8 title card + MAIN | BUILT 21 Dec on `title-card` (LIB_SCREENS, LIB_DEV, xt3d bridge), waits for the owner's look. See below |

Step 3 as built:
- `default/lib_screens.livecodescript` (stack LIB_SCREENS): `Screens.Host`, `Screens.ShowPause "RESUME,EXIT"`, `Screens.HidePause`,
  `Screens.PauseShown()`, `Screens.Key(code)`; the old TemplatePause look made flat: green 128,255,128 words, the game
  seen through a black veil (blendLevel 45 on the veil graphic only, ISSUES 0034), the chosen item bright.
- Game Player: Escape and ... > Pause show it; Up / Down / Return or a click; the ... menu stays above it (Reset, Levels,
  Quit while paused). Pauses the player makes itself (in the background, Sounds..., Controls...) keep the plain message.
  The screen goes with the pause however it ends (each tick checks bPaused), and on Reset, Levels, Halt, game over, close.
- OPTIONS is not shown until step 4 builds the options screen (no dead button). MAIN waits for step 8.
- No LIB_SCREENS beside the game (the copies on V: until step 7): the plain PAUSED message, exactly as before.

Tube s1-03, the GUI for on-screen menus: its own plan, `MENU_SCREEN_MAKER_PLAN.md` (12 Dec 2026).

## Step 8, the title card (tube s1-02, 21 Dec 2026)

The owner's answers, 21 Dec: **MAIN stops the game, PLAY starts it over**; a game opens on its title card **only if it has its own**
(`<Game>_title.txt`); the ready-made card is **only the game's name and PLAY** ("keep it simple and elegant ... the other details
should be in the pause menu and/or three dot menu").

As built:
- `Data/GUI/Menus/default_title.txt`: the pause screen's look, bigger; title `*` = the game's name ("BatDuel" -> "Bat Duel"), one
  line PLAY (`do: play`), a darker veil (fade 85). The player's own copy wins, as with every menu file.
- `default_pause.txt` (and `uDead_pause.txt`): MAIN above EXIT (`do: main`). MAIN asks "Are you sure?" first (lib_screens kAskFirst).
  Lines 52 high (were 58), boxes 46 (were 52): seven lines fit the xRay bench's 720 x 540 view as six did.
- `menu_maker/menu_actions.txt`: actions `main` and `play` (player).
- Game Player (LIB_DEV `game_player.livecodescript`): Player.TitleUp / TitlePlay / TitleMenu / OwnTitle / TitleWords / TitleShown.
  The game stays paused under the card; Escape does nothing there; the ... menu's Resume is PLAY. A game's own card shows once a
  window, after the loading screen; Reset and levels never show it.
- xRay bench: the same (xbTitleUp, painted); a game's own card when it is picked, never on Restart.
- Tests: `tests/t122_title_card.txt` (20 checks, both engines), bridge `tests/title_card_bench_headless.txt` (12).
