# arch-autoupdate

- Dry run, no root: `./arch-autoupdate check` (reads `/etc/arch-autoupdate.conf`, or the file
  `ARCH_AUTOUPDATE_CONF` names).
- Syntax check after an edit: `python3 -c 'import ast,sys; ast.parse(open(sys.argv[1]).read())' arch-autoupdate`
  and `bash -n install.sh update`.
- The installed copy is `/usr/local/bin/arch-autoupdate`, root-owned, so a change reaches the timer
  only through `sudo bash install.sh`, which the cachyos skill's sudo run rules cover.
- `install` runs only in systemd's offline-update mode at boot; never run it by hand on a running
  system.
