# Menu Screen Maker: plan (12 Dec 2026, tube s1-03)

A small tool for making a game's on-screen menus: type the list, pick the look, see the menu as the game will show
it, save it. Making the screens comes first; loading them into games comes later (the owner, 12 Dec).

**Step 1 is built (13 Dec, branch `menu-maker-1`), waits for the owner's look.** Open `menu_maker/Menu_Screen_Maker_Launcher.livecode`.
The owner's answers of 13 Dec are at the end.

## The owner's sketch: Example_Menu_Screen_Maker

One card, 33 controls, 10 tiny scripts. Window 973 x 375.

| Part of the sketch | What is there | State |
|---|---|---|
| File menu | New, Load, Save, Save As..., List > Import / Paste, Exit | menu written, picks do nothing yet |
| The list | Continue, Screen, Sound, Controls, Restart, Exit; buttons - + ^ v above it | typing works, buttons do nothing yet |
| Font | a box filled with every font on the machine when the mouse enters | works |
| Size, Text Height | empty boxes to type in | not connected |
| Style | B, I, U, 3D | each button lights |
| Align | left, center, right, drawn as tiny lines of text (nice trick, keep it) | each lights by itself, so all three can be on |
| Anchor | Top / Center / Bottom, each with Left / Center / Right | works (shows "Top Left", "Center"...) |
| Fixed Line Height, Foreground Color, Background Color | a name only | needs a control |
| Drop Shadow, Inner Shadow, Inner Glow, Outer Glow, Color Overlay | a name only | needs controls |
| The picture | a black box, 539 x 339, with the list as one centred field | not connected to the options |

## How it will look

The sketch's layout stays: options left, list beside them, picture right. The window grows to about 1320 x 650, so that the
picture is the usual game's **real size, 900 x 600**. What you see is then what the game shows, with nothing scaled. It
opens at 200,32 and still fits a 1536 x 864 screen.

    +--------------------------------------------------------------------------------+
    | File     [ LOOK ] [ SCRIPT ]     - +  ^ v                                      |
    +-----------------------+------------+-------------------------------------------+
    | Font    [Arial     v] | Continue   |                                           |
    | Size    [36]          | Screen     |                                           |
    | Style   B I U 3D      | Sound      |          the menu, 900 x 600,             |
    | Align   L C R         | Controls   |        as the game will show it           |
    | Anchor  [Center    v] | Restart    |                                           |
    | Colors  [ ] [ ]       | Exit       |                                           |
    | Shadow, Glow ...      |            |                                           |
    +-----------------------+------------+-------------------------------------------+

On **SCRIPT** the options and the picture hide, the list stays, and the script fills the free space.

## The design

**1. One builder draws both the picture and the game.** A new handler in `default/lib_screens.livecodescript` takes a
menu screen and a place on a card and makes the controls. The tool calls it for the picture; later a game calls the same
one. The picture can't drift away from the game. 900 x 600 is only the picture's size: the builder fits the menu into whatever
place it is given (the xRay bench gives its 3D view), by the anchor and a margin.

**2. Every item is its own control** (a see-through button, in one group), as the pause screen does today. The sketch
uses one field for the whole menu, but a field's shadow or glow goes on all of its lines at once, and the item you are on
has to look different.

**3. One look for the whole menu, plus a second for the lit item.** The lit item is the one the arrow keys or the mouse
are on. A switch, Normal / Lit, says which of the two the options are changing.

**4. The list.** You type in it, as in the sketch: a line is an item, and the line the cursor is in is the chosen one. - + ^ v
remove, add and move that line. Paste or Import takes a whole list. From step 3 each item also has a hidden name of its own,
so its action and script stay with it when it is renamed or moved; the tool has to match lines to names while you type
(same number of lines: a rename; a line more or less: added or removed at the cursor).

**5. Pages.** Screen, Sound and Controls don't do anything themselves: they open more lines. An indented line belongs to
the item above it, as in our popup menus. The game shows those lines as their own page, with Back added.

**6. One text file a screen**, readable and editable by hand, in a `Screens` folder beside the game's `Menus` folder
(`Data/Default/<game>/Screens/Pause.txt`; a user's own copy wins, as LIB_MENU already does for menus). Until games load them
(step 5), Save offers `LIB_SCREENS/Data/Default/MyGame/Screens/`, and Save As... goes anywhere. Roughly:

    screen 1
    title      PAUSED
    anchor     Center
    font       Arial        (and a second choice, for a machine without the first)
    size       36
    color      128,255,128
    lit color  0,40,0
    lit glow   255,120,0  size 10
    item       continue     Continue     do: continue
    item       sound        Sound        do: page
    item       sound/music  Music        do: music volume
    item       exit         Exit         do: exit

## What happens when an item is picked

Click, Enter and the arrow keys all end in the same place. Two levels, so most menus need no script:

1. **A ready-made action**, chosen from a short menu for the chosen item: Continue, Restart, Exit, open its page, Back, Full
   screen, Window size, Music volume, Effects volume. The menu tells the game which one, in one message, as the pause screen
   already does with RESUME and EXIT. The game (or the Game Player) decides what it means.
2. **My script.** The owner's tab idea. The SCRIPT tab shows the chosen item's handler, ready to fill in:

       on Pause.Exit pWhat
          -- pWhat: "pick" (click or Enter), "lit" (arrow or mouse moved onto it), "left" / "right"
          if pWhat is "pick" then ...
       end Pause.Exit

   All the items of a screen share one script file beside the screen file, as LIB_MENU keeps its `Functions` beside its
   menus. Choosing another item in the list jumps to its handler.

A script is checked before it is used. A wrong line is shown and selected ("line 2, character 5"), and the last
good script stays in place until the new one is right. The tool has to do this itself: see the first measurement below.

In the picture, ready-made actions only say what they would do ("Exit: the game would close"). Nothing quits while you design.

## Measured for this plan (12 Dec, OXT-Beyond and LiveCode, no window: the same in both)

- Setting a script with a mistake in it **replaces** the good one: the new text is kept, no handler answers, and calling
  it gives no error. The engine does report the line and character.
- Drop shadow, outer glow, inner glow and colour overlay follow the letters' shape on see-through fields, buttons and
  graphics, and look right in a picture. Inner shadow was not tried.
- A font the machine doesn't have is accepted without a word, and something else is drawn. The tool must check the name
  against the font list and say so. This matters for the sketch's list: most of those fonts are not on a player's PC.

Not measured yet: text effects in our Python window; the colour chooser in OXT-Beyond; how fast glowing
words draw over a moving game (a pause screen stands still, a title screen may not).

## Steps (a branch each; every one ends in something to open and try)

**Since 13 Dec the steps after 1 are in `MENU_SCREENS_BIG_PLAN.md`** (tube s1-04 to s1-19). The table below is how it began.

| Step | You can | About |
|---|---|---|
| 1 | make a list, set font, size, style, align, text height and anchor, see it at once, save and load it | 2 h |
| 2 | set colours, shadows and glows, for Normal and Lit; use arrow keys, Enter and the mouse in the picture | 2 h |
| 3 | give items ready-made actions and pages with Back | 1.5 h |
| 4 | write an item's script in the SCRIPT tab, checked, and try it in the picture | 1.5 h |
| 5 LATER | play a game whose pause screen comes from a file. First the pause screen of today, rebuilt as a file, looking the same | 1.5 h |
| 6 LATER | settings that step with left / right and are remembered (LIB_CONFIG); the Python window | 2 h |

What step 1 settled: the file format is in `default/lib_screens.livecodescript` (columns parted by two spaces; lines a step doesn't
know, such as `title` or `lit color`, are kept where they were). "3D" is the same words again behind, darker, a few
pixels down and right: the engines have no bevel for a see-through button. A menu too big for its place is drawn smaller, and the
tool says so. Build with the caller's message lock kept (`the lockMessages`): `unlock messages` in a helper made every change 70
times slower in the IDE. For step 2: a glow on a 3D menu has to go on the deepest copy, or it covers the others.

Title cards (tube s1-02, right below this one) are the same kind of screen: a title, PLAY, OPTIONS, EXIT. They should be made
with this tool after step 3, not by hand before it.

Built in `LIB_SCREENS/menu_maker/`, with a launcher stack. A clean script text in the repo; dev copies under dated names
while it is being made.

## House rules that apply

- Popup text black in LiveCode, white in OXT-Beyond, set on the line before `popup` (File, Anchor, actions); popups open on mouseUp.
- Drawn tabs, not the engine's tab control. Template colours before every create.
- An arrow key that no script handles flips the card: the tool and the builder handle all four (the Energy Editor had this trap).
- A menu can't delete its own group from inside an item's script: the pick is sent on a moment later, as `Screens.Click` does.
- Closing the window frees the stack. Windows are never made over a scaled card.
- Tests with no window in both engines (`tests/t90...`), then the owner's look, then merge on their word.

## The owner's answers (13 Dec 2026)

1. **Scripts:** ready-made actions are right. Items from the three dot menu will likely show in these screens too, and there
   may be more menus: picking a character, editing or loading a level, loading or saving the game. ("I'm just trying to
   predict some options, I'm sure there's something I'm missing.")
2. **Shadows and glows:** a very small set of controls is fine: on/off, colour, size.
3. **Look:** all items look the same. No looks for single items. (The lit item still has to show which one you are on.)

### What that means for the ready-made actions (step 3)

| Kind | Actions |
|---|---|
| The game | Continue, Restart (the three dot menu's Reset), Exit (its Quit), Load game, Save game |
| From the three dot menu (12 Dec) | Pause / Resume, Reset, Levels, Options (full screen, window size, volumes, glow), Controls..., Sounds..., Console, Quit |
| Choosing | a level, a character, a saved game |
| Level editor | edit a level, load a level |
| Moving around | open a page, Back |
| Anything else | My script |

- The three dot menu and these screens should use the same action names and end in the same handler in the Game Player, so that
  an action is written once. Console is a tool for us: offer it, but not in a new menu by default.
- The list of actions is a text file the tool reads, not a list inside its script. A forgotten action is then one more line.
- Load / save game, characters and the level editor are not things the Game Player can do for every game today. The
  tool can offer the action now; each game has to answer it, and an action no game answers must say so, not do nothing.

### Maybe also missing (Claude's guesses, for the owner to keep or strike)

- **Lists filled while playing:** levels, characters and saves can't be typed in beforehand. One item, "a line for each
  level", filled when the menu opens, as LIB_MENU's `folders:` lines do. The file format needs this from the start.
- **Long lists:** more lines than fit on the screen need scrolling or a next page.
- **Grey items:** Continue or Load when there is no saved game.
- **"Are you sure?"** before Restart, Exit, or saving over a game: one small ready-made Yes / No page.
- **A name to type** for a saved game; **a picture beside the item** for characters and levels.
- **More screens:** game over (Retry, Next level, Exit), difficulty, high scores, how to play, credits.

Steps 1 and 2 don't change. Steps 5 and 6 carry the filled lists and what games must answer.
