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

## Modes

Recording a lineup has three stages. In recording mode each has one key that puts
you straight into it (pressing it twice changes nothing):

| Key | Mode | What it sets | Use it to |
|---|---|---|---|
| F5 | **Lineup** | Walking, grenade camera on, HUD/gun/crosshair shown, old nades cleared, nades refilled | Record the throw |
| F6 | **Normal** | Walking, normal view, grenade camera off | Run to where it lands |
| F7 | **Detonation** | Flying (hover in place), clean view (no HUD, gun or crosshair), grenade camera off | Film it going off: press F11 |

Recording mode starts in lineup mode, and F10 takes you back to it.

## Keys

| Key | What it does |
|---|---|
| F8 | Recording mode on / off |
| F9 | Help: these keys in chat |
| F5 / F6 / F7 | Lineup / normal / detonation mode |
| F11 | Clear live nades, then re-throw your last nade (for filming the detonation) |
| F10 | New spawn (restarts the warmup), back in lineup mode |
| J | Clear every live smoke, fire and nade |
| H | Hide / show money, chat and the rest of the HUD (if they cover the picture-in-picture) |

F5–F7, F10, F11, J and H only work while recording mode is on. Turning recording
mode off lands you, puts the normal view back and gives F5 back to CS2's
screenshot key. F8 and F9 work any time.

The game stays in an endless warmup (timer paused, no round timer, and the buy
time never runs out) the whole time: `exec nadebook_record` starts it, and recording mode on or off keeps it.

Recording mode also gives free nades (every spawn starts with one of each, and
lineup mode refills them), $60k buy anywhere and no bots. Your HUD stays as
normal; if your money or chat covers the picture-in-picture, H hides them (the
crosshair stays).
Keep game audio in your recording: NadeBook finds the pin pull, the jump and
the detonation by sound.

Don't use F11 for the throw clip: a re-throw has no pin pull or jump, so
NadeBook can't detect it. Use it to film the detonation from where the nade lands.
