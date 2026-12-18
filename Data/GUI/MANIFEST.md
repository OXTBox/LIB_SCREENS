# Data/GUI: pages a menu item opens

The owner, 14 Dec 2026: a click on Screen, Sound or Controls in a menu screen shows a page with every setting of that kind,
not one setting (single ones, like Full screen, stay in the three dot menu). Each kind has a folder here:

| Folder | The page | Its name |
|---|---|---|
| `Screen_Options/` | full screen, window size, glow | `screen_options` |
| `Effect_Options/` | glow, shadow, color per object or kind (ef-01) | `effect_options` |
| `Sound_Options/` | music and effects volume | `sound_options` |
| `Keybind_Editor/` | every key of the game | `keybind_editor` |

A file is a text page, a card stack or a group's script (the owner, 16 Dec: text pages + groups):

    default_screen_options_page.txt                    the one most games use: a menu file, lines with "set: <setting>"
    MeadowMarsh_screen_options_group.livecodescript    one game's own, made another way (a group's script, told Page.Open)
    default_screen_options_card.livecode               a card stack: looked for, not shown yet (the host hears the pick)

When a menu item names no file, the first of these is used: `<Game>_<name>_page.txt`, `<Game>_<name>_card.livecode`,
`<Game>_<name>_group.livecodescript`, then the same three for `default_<name>`. The same folders in the player's own Data folder
(Documents/Data/GUI/...) are looked in first, so their copy wins over ours. A menu file that names its own page keeps it
relative to the Data folder (`opens: GUI/Screen_Options/...`), never a whole path, so it works on any PC.

The list of these is `menu_maker/menu_actions.txt` ("page" lines). The Screen and Sound pages came with s1-17 (16 Dec 2026), Controls with s1-26 (the same day): a line for each of the game's keys
("each: control  bind: controls"), Return then the new key.
How a page works: OPTION PAGES in the head of `default/lib_screens.livecodescript`.
