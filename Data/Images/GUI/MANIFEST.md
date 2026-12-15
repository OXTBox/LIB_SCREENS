# Data/Images/GUI: pictures found by name, all menus in one folder

The second place a menu line's picture is found by name (the first is `../../GUI/Menus/<menu>/<line>.png`):

    Images/GUI/<menu>_<line>.png       a still (and .gif beside it: it plays while the line is lit)

`Antack_Main_Menu_EASY.png` is the picture of EASY in the menu file `Antack_Main_Menu.txt`. See `../../GUI/Menus/MANIFEST.md`.

**Defaults** (14 Dec): a line still without a picture takes `Default/<line>.png` (a default for its words, any menu), then
`Default.png` (one for all: the owner's gradient). A default never sets the pictures' size: it is drawn at the size of the others.
