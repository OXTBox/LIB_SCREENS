# Data/Images/GUI/Default: a default picture for a menu line's words, in every menu

When a menu finds its pictures by name (`picture  left  by name`) and has none of its own for a line, `Default/<line>.png` is
used (or `.gif`, which plays while the line is lit): `Default/EXIT.png`, `Default/Continue.png`, `Default/Save game.png`.
The words of the ready-made actions are in `menu_maker/menu_actions.txt` (Continue, Restart, Exit, Save game, Load game,
Screen, Sound, Controls...). Empty for now: the owner decides which lines get their own default.

Last of all comes `../Default.png`, one picture for every line (the owner's gradient, black to 54 %, from `../../Gradients`).
Your own Data folder (Documents/Data/Images/GUI/...) is looked in first, so your copy of a default wins over ours.
