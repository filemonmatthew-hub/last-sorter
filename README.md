# Last Sorter

A survival roguelike: a waste-sorting robot fights trash monsters. The game UI is in Indonesian.

![cover](docs/cover.png)

**[Play on itch.io](https://dragoanza.itch.io/last-sorter)**

- 8 monster types, 6 bosses, 20 upgrades, 6 weapon evolutions, 4 robots, missions
- Online top-20 leaderboard (Supabase)
- Plain HTML5 Canvas and Web Audio in a single file; installable PWA and Android WebView app

## Controls
Phone: drag to move, DASH and ULTI buttons. Laptop: WASD, Space (dash), E (ulti), P (pause).

## Run
Open `index.html` in a browser.

## Android build
`KEYSTORE=/path/key.keystore KEYSTORE_PASS=... android/build.sh`

## Leaderboard
Schema and security rules are in `supabase/leaderboard.sql`. The key in `index.html` is the public (publishable) key.

Built with AI assistance (Claude).
