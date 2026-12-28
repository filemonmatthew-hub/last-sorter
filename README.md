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

## Leaderboard and login
Playing needs no account. To appear on the online top 20 (longest survival time), players sign in with Google and pick one nickname. Nicknames are unique and locked, and only the best score per account is shown. The same account works in Last Sorter, Kang Parkir Legend, Warung Madura 24 Jam, Awas Ketipu!, Penjaga Kos Berhantu and Bengkel Kenangan.

- Sign-in happens in the browser at [filemon-portofolio.my.id/masuk](https://www.filemon-portofolio.my.id/masuk), so it also works from the Android app. The game never sees the Google session, only its own random key.
- Players can delete their account and scores on that page. What is stored: [privacy page](https://www.filemon-portofolio.my.id/privasi) (Indonesian).
- Built with Supabase Auth and Postgres. Schema and security rules are in `supabase/leaderboard.sql`; the key in the game is a publishable key.

Built with AI assistance (Claude).

## Versi 2.0
- Sistem Pilah Sampah: empat jenis berlian mengisi meteran Organik, Plastik, Logam, dan B3; tiap meteran penuh memberi kekuatan sendiri.
- Misi Tong Daur Ulang di peta.
- 11 jenis monster, 22 upgrade, 8 evolusi, 4 zona.
- Menang setelah 6 boss, lalu bisa lanjut tanpa batas.
- Menu baru, garasi bertab, pengaturan (musik, efek, guncangan, getar, joystick), bonus harian.

## Download
[Android APK (Android 5+)](https://github.com/filemonmatthew-hub/last-sorter/raw/main/LastSorter.apk)
