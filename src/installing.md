# Installing ds5-rumble-power

ds5-rumble-power is one Python 3 script, `src/ds5-rumble-power`, that uses only the standard
library.

## What it needs

- Python 3.
- Write access to the DualSense's hidraw device, such as `/dev/hidraw5`. The udev rules of Steam's
  `steam-devices` package give it to the user at the seat (`60-steam-input.rules` tags the DualSense
  and DualSense Edge with `uaccess`). Without access the script prints the device and the error.

## Where it goes

The script goes on the PATH as a link or a copy, such as `~/.local/bin/ds5-rumble-power`. A link
keeps it up to date with a `git pull`.

## Holding it for one game

`ds5-rumble-power 50` sets 50% on every connected DualSense once. `ds5-rumble-power hold 50 PID`
keeps every DualSense, pads connected later included, at 50% while process PID runs, then sets 100%
again. A game's launch script can run `ds5-rumble-power hold 50 $$ &` right before it execs the
game, which keeps the script's process ID. That suits games and emulators with no rumble strength
setting of their own, such as Slippi Dolphin 3.7.0 on Linux, which runs the pad's small motor at
full and its large one at a quarter whenever Melee rumbles.

It has been tried over USB, with Steam Input off for the game. Bluetooth is untested.

## What it changes

Only the power level the DualSense keeps for its rumble motors and its trigger effects, both set to
the same step. The pad keeps it until it is switched off or unplugged, or until
`ds5-rumble-power 100` sets full power again. `ds5-rumble-power hold` sets full power again itself
when the process it watches exits, or when it gets SIGTERM, SIGINT or SIGHUP, and logs each change
to its standard output.

## Removing it

Delete the link or copy from the PATH, and the line that starts it from any launch script. A pad
left at a lower power gets full power back with `ds5-rumble-power 100`, or when it is switched off.
