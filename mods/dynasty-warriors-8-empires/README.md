# Dynasty Warriors 8 Empires: borderless launcher

`jogar-sem-borda.ps1` (or `Jogar DW8E sem borda.cmd`, which calls it) starts the game and removes the window caption and borders so the client area is exactly the monitor size, without exclusive fullscreen.

Why: in exclusive fullscreen the game minimizes when it loses focus and, after the device reset, part of the menu is no longer drawn. The script sets `WindowMode=1` under `HKCU\Software\KoeiTecmo\Dynasty Warriors 8 Empires\Graphic Setting` before it starts the game.

Do not switch to fullscreen from inside the game (Alt+Enter or System > Display): the game writes `WindowMode=0` back and the problem returns.
