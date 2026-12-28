# Last Sorter

A survival roguelike: a waste-sorting robot fights trash monsters. The game UI is in Indonesian.

![cover](docs/cover.png)

**[Play on itch.io](https://dragoanza.itch.io/last-sorter)**

- 8 monster types, 6 bosses, 20 upgrades, 6 weapon evolutions, 4 robots, missions
- Online top-20 leaderboard: optional Google login, one locked nickname per account (Supabase)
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

## Versi 2.0
- Sistem Pilah Sampah: empat jenis berlian mengisi meteran Organik, Plastik, Logam, dan B3; tiap meteran penuh memberi kekuatan sendiri.
- Misi Tong Daur Ulang di peta.
- 11 jenis monster, 22 upgrade, 8 evolusi, 4 zona.
- Menang setelah 6 boss, lalu bisa lanjut tanpa batas.
- Menu baru, garasi bertab, pengaturan (musik, efek, guncangan, getar, joystick), bonus harian.

## Download
[Android APK (Android 5+)](https://github.com/filemonmatthew-hub/last-sorter/raw/main/LastSorter.apk)
