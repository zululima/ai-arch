# ai-arch

An Arch Linux install USB stick where Claude installs Arch with you, and an updater for the system it installs.

1. Plug a USB stick of 2 GB or more into a Mac or Linux machine and paste this into Claude Code:
   ```text
   clone https://github.com/zululima/ai-arch into ~/Projects/ai-arch, read its CLAUDE.md and make me an arch install usb stick
   ```
2. Claude asks your keyboard layout and timezone, then you write the image to the stick or try it in a VM.
3. Boot it with Secure Boot off and a network cable in, sign in to the Claude app and Chrome, and say "install arch" in the app's Code tab.
4. Run archinstall in the app's terminal with the config Claude wrote from your wishes.
5. Claude adds your apps and arch-autoupdate, makes the stick exFAT, and you reboot.

- `scripts/` builds the ISO, and writes it to the stick when you run `write-stick.sh` yourself.
- `stick/` goes on the stick: it opens the Claude app and Chrome, and holds the procedure Claude follows.
- `arch-autoupdate/` upgrades the system when fixed rules call the upgrade safe: [how it works](arch-autoupdate/docs/how-it-works.md).

The stick has booted in a VM, not yet on a PC ([rough edges](docs/design.md)). Code AGPL-3.0-or-later, text [CC BY-SA 4.0](LICENSE-PROSE).
