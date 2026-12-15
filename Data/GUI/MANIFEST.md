# Data/GUI: pages a menu item opens

The owner, 14 Dec 2026: a click on Screen, Sound or Controls in a menu screen shows a page with every setting of that kind,
not one setting (single ones, like Full screen, stay in the three dot menu). Each kind has a folder here:

| Folder | The page | Its name |
|---|---|---|
| `Screen_Options/` | full screen, window size, glow | `screen_options` |
| `Sound_Options/` | music and effects volume | `sound_options` |
| `Keybind_Editor/` | every key of the game | `keybind_editor` |

A file is a card stack or a group's script:

    default_screen_options_card.livecode               the one most games use
    MeadowMarsh_screen_options_group.livecodescript    one game's own, made another way

When a menu item names no file, the first of these is used: `<Game>_<name>_card.livecode`, `<Game>_<name>_group.livecodescript`,
`default_<name>_card.livecode`, `default_<name>_group.livecodescript`. The same folders in the player's own Data folder
(Documents/Data/GUI/...) are looked in first, so their copy wins over ours. A menu file that names its own page keeps it
relative to the Data folder (`opens: GUI/Screen_Options/...`), never a whole path, so it works on any PC.

The list of these is `menu_maker/menu_actions.txt` ("page" lines). No page is made yet: they come with the step that shows them.
