# Menu screens in vector letters: plan (13 Dec 2026, tube s1-22, the next step)

The owner, 13 Dec: the wireframe text of the games' own screens becomes the **default** lettering of a menu screen, and the **fallback** when a font is
missing. Vector mode gets **its own set of controls**: there FONT is a list of ways to draw the letters with lines, not a list of fonts. Tabs
switch between the editor's modes. Font files come later.

## Why this first
Vector letters are lines our own script draws. They need no font file, so they look the same on every computer, and they match the games: the title
screens (Antack's, for one) are already drawn this way. Lines are also what all our engines can draw, so xRay and the Python window can follow.

## What we have (checked 13 Dec)
| | |
|---|---|
| The engine's letters | `VectorText.Points(text, x, y, size)` in the Vibecode3D engine: each letter is a few strokes on a grid 4 wide, 6 high, 6 steps to the next. Capitals only |
| Characters there | A to Z, 0 to 9, `! ' + , - . / : ? ^` (`^` is the triangle used for lives) |
| Characters missing there | `( ) [ ] " & _ = % # * < > \ ;` and small letters |
| A bigger set of ours | `Term.Points` / `Term.Font` in `LIB_GAMES/Vibecode3D_Games/Sequencer/sequencer.livecodescript`: the same grid, with `> < [ ] ? , ' " = _ % # * ( ) \ ;` added, and two styles already: bold (each line twice, a pixel apart) and wide (letters further apart) |
| Other shapes to use | LIB_BIT's fonts made of squares (`LIB_BIT/fonts`), and its clean outlines round them (`lib_lean`): blocky outlined letters |

`Screens.BuildMenu` draws see-through buttons with a font today. The Maker does not load the engine unless a game plays, so the letters have to be
in LIB_SCREENS itself.

## The window (the owner's sketch of 13 Dec, evening, replaces our first idea; BUILT)
From the stack `Menu_Maker_Sketch12132026843Pm` (read with LIB_XTJSON, now in `LIB_LLMOUT/Read/LIB_XTJSON`). The tabs are the engine's own:
- **Game | Menu | Overlay**: Menu is the one it opens with and shows `Menu_Properties_Group`.
- Inside Menu, **Font | Vector**: Vector is the one a new menu has. The tab that is open is the kind of lettering the menu uses. Only the box beside
  Font changes (`Font_List_Group` / `Vector_Font_List_Group`); size, B I U 3D, align, line height, anchor, the list and the colours are shared.
- Changing tabs keeps the other side's settings. Loading a menu opens the tab it was made with.

Ours, where the sketch said nothing: the list of games is on the Game tab; Overlay says it comes later; Line (thickness) and Spacing lie under Glow
(`Vector_Line_Group`, Vector only). SCRIPT (s1-14) can be a tab beside Font | Vector.

## Styles to start with (the list's labels; the owner names and picks them by eye)
Plain, Bold (doubled lines), Wide, Tall, Slanted, Double (an outline round the line), 3D wire (the letter twice, its corners joined),
Dotted (dots at the corners and along the lines), Broken (stencil gaps), Blocks (from LIB_BIT, outlined). Each style is one small handler that
turns a letter's strokes into other strokes, so a new one is a few lines. **Begin with Plain, Bold, Wide, Slanted and 3D wire, show them, then go on.**

**Built (13 Dec):** the sketch has B I U 3D in Vector too, so Bold (lines twice as thick), Slanted (I), a line under it (U) and 3D wire (3D, its back darker) are
those buttons and go with every style. The list has **Plain, Wide, Tall, Dotted, Broken**. Not yet: Double, Blocks.
The owner, 13 Dec: "All styles stay, those are really great, so versatile"; Line and Spacing are in a good place.

## How it is built (done, tests t90 to t94)
1. **Letters in LIB_SCREENS**: one table (the Sequencer's set, the engine's strokes unchanged), plus `&`. A character nobody has drawn becomes a small
   box, and the status line says which one. Small letters show as capitals.
2. **`Screens.VectorPoints(text, size, style...)`**: the points of a line of text, and its width. Pure script, no engine needed.
3. **The builder**: in vector mode an item is a line graphic (the letters) plus a see-through rectangle that takes the mouse, because an unfilled
   graphic only feels a click on its lines. Names, lit item, keys, picks, shrinking to fit, shadow and glow stay as they are:
   a glow on a line graphic is what the engine's own glow does. 3D of the FONT side (dark copies) is not used here.
4. **The file**: a line `letters      vector` under `screen 1` or `letters      font`, and `vector style`, `line width`, `letter spacing`. Old files have no
   `letters` line: they stay FONT menus, as the owner designed them.
5. **The fallback**: a FONT menu whose fonts are all missing is drawn in vector letters, Plain, at the same size, and the status line says so. The file
   is not changed. Today another font is drawn instead.

Tests: every character has a shape; widths and align; the fallback with a made-up font name; old files load and look as before; t92 (the owner's
layout) and t93 (games under the menu) still pass. Then look at it in a real window, with a game under it, and measure the frame rate.

Measured in OXT-Beyond on Windows, 13 Dec: over Antack, 60 high, 3D, all items glowing, Dotted: 30 fps, as without a menu. A menu is built in about 2 ms.
Branch `menu-maker-vector`. Not tried: LiveCode's own editor, the Python window, xRay.

## Font files, later (tube s1-23): what is known
Fonts can travel without an install. `start using font file <file>` loads one for our program only; `stop using font file` lets it go.
Don't add `globally`, which offers the font to every program on the computer. Tried on 13 Dec in OXT-Beyond on Windows with a font that was not installed:

| The font file is | Result |
|---|---|
| on a local drive | works: its name appears in the list of fonts, and is gone again after `stop using` |
| on our project path (`\\wsl$\...`) | "can't load font file" |

So for us: copy it to the temporary folder first, then load it. A player's copy lies on a local drive. Not tried: LiveCode itself, a built program, a Mac,
the Python window. It failed in the hidden Linux engines (one font tried, from a local drive), so tests there can't check it. **A font may only travel with a
game when its licence allows it**: check each one, AquaDouble12mo16 (the owner's Antack menu) first.

## The owner's answers (13 Dec)
- Nothing a menu item does ever happens in the main design view: a pick only says what it would do.
- Vector letters first, before chasing font files.
