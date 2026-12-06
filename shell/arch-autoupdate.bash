# Sourced by ~/.bashrc: holds that wait on you, then what arch-autoupdate updated since the last terminal.
for f in /var/lib/arch-autoupdate/attention-check.txt /var/lib/arch-autoupdate/attention-install.txt; do
    [ -s "$f" ] && cat "$f"
done
__aau_seen=~/.cache/arch-autoupdate-seen
for f in /var/lib/arch-autoupdate/updated/*.txt; do
    [ -e "$f" ] || break
    [ -e "$__aau_seen" ] && [ ! "$f" -nt "$__aau_seen" ] && continue
    cat "$f"
done
mkdir -p ~/.cache && touch "$__aau_seen"
unset f __aau_seen
