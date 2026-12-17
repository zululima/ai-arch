# arch-autoupdate

- Dry run, no root: `src/arch-autoupdate check` (reads `/etc/arch-autoupdate.conf`, or the file
  `ARCH_AUTOUPDATE_CONF` names).
- Check after an edit: `python3 -m unittest discover -s src/tests` and `bash -n src/update
  src/shell/arch-autoupdate.bash`. `src/githooks/pre-commit` runs both before each commit, with
  `core.hooksPath` set to `src/githooks` in the checkout. A change to a rule comes with a test that
  fails without it.
- The installed copy is `/usr/local/bin/arch-autoupdate`, root-owned, so a change reaches the timer
  only through the root steps that Updating in `src/installing.md` gives, which the cachyos skill's
  sudo run rules cover. A change to `src/arch-autoupdate` goes into that turn's sudo script, and no
  reply calls it live before `cmp src/arch-autoupdate /usr/local/bin/arch-autoupdate` passes: on
  2026-12-06 the bash summaries were committed but never installed, so the boot of 2026-12-07
  installed 407 packages and no terminal listed them.
- `install` runs only in systemd's offline-update mode at boot; never run it by hand on a running
  system.
