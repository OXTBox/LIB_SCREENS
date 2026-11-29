# LIB_SCREENS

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

License: GPL-3.0 (see LICENSE).
