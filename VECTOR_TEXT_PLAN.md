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

## The window
Tabs, drawn by us (not the engine's tab control), in the options column: **VECTOR | FONT**, and later **SCRIPT** (s1-14) in the same row.

- **VECTOR** (a new menu starts here): Font = the list of styles; size, spacing between letters, line thickness, align, line height, anchor; then Look of
  Normal / Lit with Color, Shadow and Glow as now.
- **FONT**: today's controls, exactly as the owner placed them.
- The tab that is open is the kind of lettering the menu has. Changing tabs keeps the other side's settings, so going back loses nothing.
- The owner's controls are never moved. The tabs need a place: ask, or put them where there is room (beside File, x 70 to 244, y 8 to 32).
  Controls that only FONT has (Font, v, Style) hide in VECTOR mode, and the vector ones lie in the same places.

## Styles to start with (the list's labels; the owner names and picks them by eye)
Plain, Bold (doubled lines), Wide, Tall, Slanted, Double (an outline round the line), 3D wire (the letter twice, its corners joined),
Dotted (dots at the corners and along the lines), Broken (stencil gaps), Blocks (from LIB_BIT, outlined). Each style is one small handler that
turns a letter's strokes into other strokes, so a new one is a few lines. **Begin with Plain, Bold, Wide, Slanted and 3D wire, show them, then go on.**

## How it is built
1. **Letters in LIB_SCREENS**: one table (the Sequencer's set, the engine's strokes unchanged), plus `&`. A character nobody has drawn becomes a small
   box, and the status line says which one. Small letters show as capitals.
2. **`Screens.VectorPoints(text, size, style...)`**: the points of a line of text, and its width. Pure script, no engine needed.
3. **The builder**: in vector mode an item is a line graphic (the letters) plus a see-through rectangle that takes the mouse, because an unfilled
   graphic only feels a click on its lines. Names, lit item, keys, picks, shrinking to fit, shadow and glow stay as they are:
   a glow on a line graphic is what the engine's own glow does. 3D of the FONT side (dark copies) is not used here.
4. **The file**: a first line `letters      vector` or `letters      font`, and `vector style`, `line width`, `letter spacing`. Old files have no
   `letters` line: they stay FONT menus, as the owner designed them.
5. **The fallback**: a FONT menu whose fonts are all missing is drawn in vector letters, Plain, at the same size, and the status line says so. The file
   is not changed. Today another font is drawn instead.

Tests: every character has a shape; widths and align; the fallback with a made-up font name; old files load and look as before; t92 (the owner's
layout) and t93 (games under the menu) still pass. Then look at it in a real window, with a game under it, and measure the frame rate.

About 3 hours. Branch `menu-maker-vector`, from main.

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
