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
| F7 | Help: leaves recording mode and opens the console with these keys (`~` closes it) |
| F8 | Recording mode on / off |
| F9 | Noclip |
| F10 | Restart the round (random spawn) |
| F11 | Clear live nades, then re-throw your last nade (for filming the detonation) |
| J | Clear every live smoke, fire and nade |
| H | Clean view: no HUD, gun or crosshair (press again to bring them back) |

F9–F11, J and H only work while recording mode is on. F7 and F8 work any time.

Recording mode turns on the grenade-preview picture-in-picture, infinite nades,
$60k buy anywhere, a 60-minute round and no bots. It hides your money, chat and
the rest of the HUD (the crosshair stays) so nothing covers the picture-in-picture.
Keep game audio in your recording: NadeBook finds the pin pull, the jump and
the detonation by sound.

Don't use F11 for the throw clip: a re-throw has no pin pull or jump, so
NadeBook can't detect it. Use it to film the detonation from where the nade lands.
