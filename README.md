# NadeBook CS2 recording config

One key (F8) puts an offline CS2 practice game into the setup NadeBook needs to
auto-detect your lineup clips, and F8 again puts normal settings back.

## Install

1. Under **Releases** on the right of this page, open the latest one and
   download **nadebook-cs2-config.zip**. Unzip it.
2. Copy all seven `.cfg` files into
   `...\steamapps\common\Counter-Strike Global Offensive\game\csgo\cfg\`
3. Start an offline practice game, open the console (`~`) and run:
   ```
   exec nadebook_record
   ```
   Add that line to your `autoexec.cfg` if you want F8 bound every time.

Only works offline or on your own server: it turns on `sv_cheats`.

## Keys

| Key | What it does |
|---|---|
| F7 | Help: these keys in chat (recording mode stays as it is) |
| F8 | Recording mode on / off |
| F5 | Hide / show money, chat and the rest of the HUD (if they cover the picture-in-picture) |
| F6 | Refill: gives you one of every grenade |
| F9 | Noclip |
| F10 | New spawn (restarts the warmup) |
| F11 | Clear live nades, then re-throw your last nade (for filming the detonation) |
| J | Clear every live smoke, fire and nade |
| H | Clean view: no HUD, gun or crosshair (press again to bring them back) |

F5, F6, F9–F11, J and H only work while recording mode is on. Turning recording
mode off puts F5 back to CS2's screenshot key. F7 and F8 work any time.

The game stays in an endless warmup (timer paused, no round timer, and the buy
time never runs out) the whole time: `exec nadebook_record` starts it, and recording mode on or off keeps it.

Recording mode turns on the grenade-preview picture-in-picture, free nades
(every spawn starts with one of each, and F6 refills them),
$60k buy anywhere and no bots. Your HUD stays as normal; if your money or chat
covers the picture-in-picture, F5 hides them (the crosshair stays).
Keep game audio in your recording: NadeBook finds the pin pull, the jump and
the detonation by sound.

Don't use F11 for the throw clip: a re-throw has no pin pull or jump, so
NadeBook can't detect it. Use it to film the detonation from where the nade lands.
