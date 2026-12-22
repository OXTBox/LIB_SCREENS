# Data/GUI/Menus: pictures found by name, a folder for each menu

The owner, 14 Dec 2026: a menu screen whose `picture` setting ends in `by name` (the Pictures button: Find by name) gives a line
without a picture of its own the one named after its words:

    GUI/Menus/<menu>/<line>.png        a still (and <line>.gif beside it: it plays while the line is lit)

`<menu>` is the menu file's name without `.txt` (`Antack_Main_Menu`), `<line>` the line's words as shown (`EASY.png`, `Save game.png`;
`Save_game.png` is found too). Characters a file name can't have (`\ / : * ? " < > |`) are left out.

The other place, all in one folder: `Images/GUI/<menu>_<line>.png` (see `../../Images/GUI/MANIFEST.md`). Both are looked for,
this one first, in the player's own Data folder (Documents/Data) before ours.

# The ready-made screens (s1-18, 20 Dec 2026)

Menu files, `default_<name>.txt`. In the Maker: **File > Start from** makes a new menu from one; ours never changes, Save asks for a name.
In a menu: the item's action opens the screen over it, in that menu's look; Escape goes back (the hint under it says so; no Back line, the owner, 20 Dec). A game's own (`<Game>_levels.txt`) comes
before `default_levels.txt`, and the player's `Documents/Data/GUI/Menus` before this folder.

| File | Action that opens it | The game answers a list (`<Prefix>.MenuList(kind)`) | The game hears a pick (`<Prefix>.MenuPick id, do, name`) |
|---|---|---|---|
| `default_game_over.txt` | none: the game shows it | `score`: one line | Play again and Exit are the Game Player's |
| `default_levels.txt` | `levels` | `level`: the Game Player knows them | `play level`: the Game Player's |
| `default_characters.txt` | `characters` | `character` | `character`, no action, the name |
| `default_difficulty.txt` | `difficulty` | - | `easy`, `normal`, `hard`, no action |
| `default_load_game.txt` | `saved games` | `saved game` | `load`, `load game`, the name |
| `default_save_game.txt` | `save as` | `saved game` | `new` or `over`, `save game`, the name |
| `default_high_scores.txt` | `high scores` | `high score`, best first | nothing: only words |
| `default_how_to_play.txt` | `how to play` | - (the keys are the Game Player's) | nothing: only words |
| `default_credits.txt` | `credits` | - | nothing: only words |
| `default_title.txt` (s1-02) | `main` (MAIN on the pause screen) | - | `play` is the Game Player's: after MAIN the game starts over |

These files hold few look lines, so they wear the look of the menu that opens them. A screen saved by the Maker has every look line, so it
keeps its own look; take look lines out of the file by hand for it to follow the menu again.
A Back line (`do: back`) on a screen the game shows by itself is told to the game (`back`, `back`); over the pause screen the game just goes on.

Game over's "Load a game" is grey until `<Prefix>.MenuHas("saved game")` says true. Without an answer a list is one grey line.

`text: yes` in an item's line makes it only words: never lit or picked. On a page with such lines the arrows and Page keys scroll.

To show one by itself: `Screens.BuildMenu Screens.ReadyMenu("game_over", "MyGame"), <card>, <rect>`, with `Screens.MenuHost` set. The Game
Player does not show Game over by itself yet.

The first game that answers (s1-25, 20 Dec 2026): **uDead**. Its robot run (`uDead.Run` in the console, or ROBOT RUN on its own
pause screen `uDead_pause.txt`) plays the 30 maps of 2009 in order and keeps each map won in
`Documents/My Games/Vibecode3D/uDead/uDead_runs.txt`; then `uDead.MenuList` gives `level` (the maps reached; a pick plays that map),
`character` (their cast, the 2008 model names; a pick is kept), `high score` (the whole run, then each map's best) and `score`.
The Game Player now asks the game first for every list, `level` too; only when the game gives none does it list Level 1 to n.

# A game's overlay (s1-31, 21 Dec 2026)

`<Game>_overlay.txt`: a menu file that shows over that game while it plays, in the Game Player and the xt3d bench. The player's own
`Documents/Data/GUI/Menus` before this folder. There is no `default_overlay.txt`. An item `do: console line  runs: <line>` runs the line in the game.

# The title card (s1-02, 21 Dec 2026)

`default_title.txt`: the game's name (title `*`) and PLAY. MAIN on the pause screen shows it, the game stopped under it; PLAY starts the
game over. A game with its own `<Game>_title.txt` (the player's own `Documents/Data/GUI/Menus` first) opens on it once the loading screen
is gone; PLAY then lets the game begin. Escape does nothing on it; the ... menu stays above it.
