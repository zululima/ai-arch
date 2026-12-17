<p align="center">
  <img src="src/assets/readme-banner.png" alt="steam-friends-at-login: opens Steam's library and friends list every time Steam starts on Linux">
</p>

# steam-friends-at-login

Opens Steam's library and then its friends list each time Steam starts and signs in on Linux: at
login, where Steam starts hidden in the tray, and after every later start, from the menu, a script
or Steam's own restart after an update. Steam's settings have no option to open the friends list at
start. While a game runs it waits, and the windows open once the game has ended.

Needs Steam installed natively in `~/.local/share/Steam`, KDE Plasma 6, `jq` and a systemd user
session. Tested on KDE Plasma 6.8 on CachyOS. [src/installing.md](src/installing.md) says what goes
where, what it does and how it comes out again. Code under the AGPL-3.0-or-later in
[LICENSE](LICENSE); README, docs and pictures under CC BY-SA 4.0 in [LICENSE-PROSE](LICENSE-PROSE).
