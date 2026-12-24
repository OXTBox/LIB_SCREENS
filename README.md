# LIB_SCREENS

The Menu Screen Maker, a tool for making game menus by typing a list and picking the look, and the library that shows those menus, pause and options screens in a game (0.9, early access).

<!-- PICTURE SLOT: the Menu Screen Maker with a glowing title menu over a running game -->

**You need:** an xTalk IDE such as OXT-Beyond. Nothing else to make menus. To see a menu over one of our games: [LIB_GAMES](https://github.com/OXTBox/LIB_GAMES) and [raylib-xtalk](https://github.com/OXTBox/raylib-xtalk) (saved as `xt3D_Raylib_Livecode_Bridge`) in the same folder.

**Start it:**

**Game makers**
1. Clone or download this repo.
2. In the IDE, open `menu_maker/Menu_Screen_Maker_Launcher.livecode`. It opens the Maker and closes itself.
3. Type your menu, one line an item, and pick font, colour and glow. Walk it with the arrow keys. **File > Start from** has ready-made screens; **File > Save** keeps yours as a text file.

**Developers**
1. Clone or download this repo.
2. Show a saved menu on a card of your own stack, with your own folder:
   ```
   start using stack "C:/you/LIB_SCREENS/default/lib_screens.livecodescript"
   put Screens.LoadMenu("C:/you/LIB_SCREENS/Data/Default/MyGame/Screens/Example.txt") into tMenu
   Screens.BuildMenu tMenu, the long id of this card
   ```
3. `Screens.ClearMenu the long id of this card` takes it away; `Screens.MenuHost` tells your script what was picked (below).

**Ask or report:** [Issues](https://github.com/OXTBox/LIB_SCREENS/issues) for bugs, [Discussions](https://github.com/orgs/OXTBox/discussions) for questions.

---

## More about this project

Screens every xTalk game gets for free through the game player: a pause screen and an options screen
(window size, full screen, music and effects volume, hiding), later a title card.
Built from the old Vibecode3D player's Pause and Options groups.

Status: the pause screen is built (step 3, 29 Nov 2026, branch `pause-screen`); options next. Read `PLAN.md`.

## Use

    start using stack "<path>/LIB_SCREENS/default/lib_screens.livecodescript"
    Screens.Host the long id of card 1 of me, the long id of me, "MyHost.ScreenPick"
    Screens.ShowPause "RESUME,EXIT"       -- the host hears MyHost.ScreenPick "RESUME" (or "EXIT")

The Game Player (LIB_DEV) finds it upward from the game's folder and uses it by itself.
Test: `python3 -I ~/projects/OXT-BEYOND/tests/oxt_headless.py --engine both tests/t83_pause_screen.txt`.

## Menu Screen Maker

`menu_maker/Menu_Screen_Maker_Launcher.livecode` opens the tool: type a menu as a list, pick font, size, style, align, line
height and anchor, colour, shadow and glow for the items and for the lit item (the one you are on), see it at the game's real size
(900 x 600), walk it with the arrows, Enter or the mouse, save it as a text file. No game loads these files yet. An example: `Data/Default/MyGame/Screens/Example.txt`.

The window is kept in `Menu_Screen_Maker.livecode`: move and size its controls in the IDE, save, and they stay. Its script is the text file
`menu_maker/maker_script.livecodescript`; `python3 -I menu_maker/put_script.py` puts it into the stack and touches no control.

The picture is drawn by the library, with the call a game will use:

    put Screens.LoadMenu("<path>/Example.txt") into tMenu
    Screens.BuildMenu tMenu, the long id of this card      -- group "ScreensMenu"; Screens.ClearMenu takes it away

Overlays (s1-21, 20 Dec): File > Load... > Overlay, or the Overlay tab, loads a menu file that shows over the game and under the
menu. A second copy of the library draws it (hidden stack "MkOverlay", `Screens.SetLayer "ScreensOverlay"`, `Screens.SetHome`). An
item with Does > Console line (`do: console line  runs: <a line>`) runs its line in the developer console. F4 shows the console;
with a game loaded its lines run in the game. The mouse: the game first (its Game.OnClick), then the overlay or the menu; while the
console shows, the game gets no click.
    Screens.MenuHost the long id of me, "MyGame.Picked", "MyGame.Has"     -- hears the item's line, id and action; is asked what is there
    get Screens.MenuKey("down")                            -- true: the key was for the menu

**File > Load... > Game** plays one of our games in the picture, under the menu (needs LIB_GAMES and xt3D_Raylib_Livecode_Bridge beside this folder).

**Fade**, under the list of games, lays a veil between the game and the menu (0 to 100, in the background's colour). It is saved with the menu (`fade  40`);
`Screens.BuildMenu` draws it, `Screens.FadeMenu 40` changes only the veil.

**Long lists scroll** (s1-07): `lines  auto` shows as many lines as fit and scrolls the rest; `lines  8` shows 8 (smaller when 8 don't fit).
Only the lines that show have controls. Home / End, Page Up / Down, the wheel (`Screens.MenuKey`) and the thin bar (`Screens.MenuBarAt`) move the
list; the lit line always shows. In the Maker: **Lines shown**, under Spacing (Fixed off = auto), and **Scroll bar** On / off
(`scrollbar  off`: no bar, the keys and the wheel still scroll).

**Lists that fill themselves** (s1-08): `item  levels  Level *  each: level  do: play level  empty: No levels` is a line for each level the
game names (`*` = the name; no `*`: the name is the words). None: one grey line with the `empty:` words. The host answers with the fourth
`Screens.MenuHost` function (`Player.MenuList` in the Game Player: levels from uLevels, the rest `<Prefix>.MenuList(kind)`); a pick tells
the item's line, id, action and the name. Kinds and the Maker's made-up names: the `list` lines of `menu_actions.txt`. In the Maker:
"and is a line for each", under Preview.

**What an item does and needs** is chosen under the list, for the item the cursor is in, and kept in its line of the file:
`item  load  Load game  do: load game  needs: saved game`. The choices are the lines of `menu_maker/menu_actions.txt`. No `do:` = the game is told the
item's id (`easy`). An item whose need is not there is grey: the arrows and the mouse skip it. The Game Player answers with `Player.MenuDo` and
`Player.MenuHas`, and passes on what it doesn't know to the game (`<Prefix>.MenuPick id, action`, `<Prefix>.MenuHas(need)`).

**Ready-made screens** (s1-18): **File > Start from** in the Maker: game over, levels, characters, difficulty, load / save, high scores, how to
play, credits. A menu item opens one with `do: levels` and so on. What a game answers: `Data/GUI/Menus/MANIFEST.md`. A line with `text: yes` is only words.

**Effects opens the Entity Editor** (18 Dec 2026; `LIB_EDITOR/entity_editor`): a window beside the game for glow, shadow, overlay and see-through, for all objects, a kind of object or one object, seen at once and kept per game. `do: entity editor`. Grey in xRay.

**Screen, Sound and Controls open a page**, every setting of the kind together, from a file in `Data/GUI/Screen_Options`, `Sound_Options` or `Keybind_Editor`
(`Data/GUI/MANIFEST.md`): an item's own (`opens: GUI/...`), else the game's own, else `default_...`; the player's Documents/Data first. `Screens.PageFile`. The pages themselves come in s1-17.

Tabs: Game | Menu | Overlay, and in Menu Font | Vector. A new menu has **vector letters** (lines our script draws, the same on every computer; see
`VECTOR_TEXT_PLAN.md`); Font uses a font of this computer, and falls back to vector letters when it is missing.

Tests: `tests/t114_ready_screens.txt`, `tests/t99_lists_fill_themselves.txt`, `tests/t98_long_lists_scroll.txt`, `tests/t96_actions_grey.txt`, `tests/t97_player_menu_actions.txt`, `tests/t95_fade.txt`, `tests/t94_vector_letters.txt`, `tests/t90_menu_maker_library.txt`, `tests/t91_menu_maker.txt`, `tests/t92_maker_keeps_layout.py`, `tests/t93_game_under_menu.txt` (about 90 s an engine), `tests/t115_overlays.txt` (s1-21).

License: GPL-3.0 (see LICENSE).
