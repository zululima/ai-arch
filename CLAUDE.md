# arch-autoupdate

- Dry run, no root: `./arch-autoupdate check` (reads `/etc/arch-autoupdate.conf`, or the file
  `ARCH_AUTOUPDATE_CONF` names).
- Check after an edit: `python3 -m unittest discover -s tests` and `bash -n install.sh update`.
  `githooks/pre-commit` runs both before each commit, with `core.hooksPath` set to `githooks` in
  the checkout. A change to a rule comes with a test that fails without it.
- The installed copy is `/usr/local/bin/arch-autoupdate`, root-owned, so a change reaches the timer
  only through `sudo bash install.sh`, which the cachyos skill's sudo run rules cover. A change to
  `arch-autoupdate` goes into that turn's sudo script, and no reply calls it live before
  `cmp arch-autoupdate /usr/local/bin/arch-autoupdate` passes: on 2026-12-06 the bash summaries
  were committed but never installed, so the boot of 2026-12-07 installed 407 packages and no
  terminal listed them.
- `install` runs only in systemd's offline-update mode at boot; never run it by hand on a running
  system.
