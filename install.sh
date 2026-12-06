#!/bin/bash
# Installs or updates arch-autoupdate system-wide: sudo bash install.sh
set -euo pipefail
[[ $EUID -eq 0 ]] || { echo "run it with sudo bash install.sh"; exit 1; }
src=$(cd "$(dirname "$0")" && pwd)

# Arch's pacman resolves "auto" to x86_64 alone and refuses the cachyos-v4 kernels
if ! pacman-conf Architecture | grep -qx x86_64_v4; then
  cp -a /etc/pacman.conf /etc/pacman.conf.before-arch-autoupdate
  sed -i 's/^Architecture = auto$/Architecture = auto x86_64_v4/' /etc/pacman.conf
  pacman-conf Architecture | grep -qx x86_64_v4 || { echo "pacman.conf: Architecture fix failed"; exit 1; }
  echo "pacman.conf: Architecture = auto x86_64_v4 (old copy /etc/pacman.conf.before-arch-autoupdate)"
fi

install -Dm755 "$src/arch-autoupdate" /usr/local/bin/arch-autoupdate
[[ -e /etc/arch-autoupdate.conf ]] || install -Dm644 "$src/arch-autoupdate.conf" /etc/arch-autoupdate.conf
for u in arch-autoupdate.service arch-autoupdate.timer arch-autoupdate-install.service; do
  install -Dm644 "$src/systemd/$u" "/etc/systemd/system/$u"
done
install -d /etc/systemd/system/system-update.target.wants
ln -sfn ../arch-autoupdate-install.service \
  /etc/systemd/system/system-update.target.wants/arch-autoupdate-install.service
install -Dm644 "$src/50-arch-autoupdate.rules" /etc/polkit-1/rules.d/50-arch-autoupdate.rules

# AUR packages build as this user, in a sandbox that hides /home
install -Dm644 "$src/sysusers.conf" /etc/sysusers.d/arch-autoupdate.conf
systemd-sysusers /etc/sysusers.d/arch-autoupdate.conf
install -d -o aurbuild -g aurbuild /var/lib/arch-autoupdate-build

systemctl daemon-reload
echo "AUR sandbox test, keeps nothing:"
/usr/local/bin/arch-autoupdate aur-test libdeep_filter_ladspa-bin

# the timer's 15 minutes after boot are past, so enabling it starts the first check at once
systemctl enable --now arch-autoupdate.timer
systemctl start --wait arch-autoupdate.service
echo
/usr/local/bin/arch-autoupdate status
