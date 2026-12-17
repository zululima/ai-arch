<p align="center">
  <img src="src/assets/readme-banner.png" alt="steam-friends-at-login: opens Steam's library and friends list every time Steam starts on Linux">
</p>

# steam-friends-at-login

Opens Steam's library and then its friends list each time Steam starts and signs in on Linux: at
login and after every restart, such as Steam's own after an update. Steam has no setting to open
the friends list at start. It waits while a game runs. Needs Steam installed natively, KDE Plasma
6, `jq` and a systemd user session, and is tested on Plasma 6.8 on CachyOS.
[src/installing.md](src/installing.md) says what goes where and how it comes out again. Code under
the AGPL-3.0-or-later in [LICENSE](LICENSE), the rest under CC BY-SA 4.0 in
[LICENSE-PROSE](LICENSE-PROSE).
