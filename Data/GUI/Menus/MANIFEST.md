# Data/GUI/Menus: pictures found by name, a folder for each menu

The owner, 14 Dec 2026: a menu screen whose `picture` setting ends in `by name` (the Pictures button: Find by name) gives a line
without a picture of its own the one named after its words:

    GUI/Menus/<menu>/<line>.png        a still (and <line>.gif beside it: it plays while the line is lit)

`<menu>` is the menu file's name without `.txt` (`Antack_Main_Menu`), `<line>` the line's words as shown (`EASY.png`, `Save game.png`;
`Save_game.png` is found too). Characters a file name can't have (`\ / : * ? " < > |`) are left out.

The other place, all in one folder: `Images/GUI/<menu>_<line>.png` (see `../../Images/GUI/MANIFEST.md`). Both are looked for,
this one first, in the player's own Data folder (Documents/Data) before ours.
