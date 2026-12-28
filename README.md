# miyoo-games

Educational and family games for the Miyoo Mini Plus running OnionOS,
with signed over-the-air updates.

## Games

- **Mijo's Academy** — six school subjects as separate games:
  Geography, Math, Missions, Spanish, Science, and Reading & Words.
  Spaced-repetition mastery, duels, and missions that combine subjects.
- **Star Jump Native** — bounce on clouds, catch stars, and hope the
  golden rescue cloud is feeling generous. Easy / Normal / Hard.
- **Carrot Racer POV** — driver-seat racing with traffic, carrots,
  edge grazes, and jumps.
- **Comet Courier** — deliver packages among the stars.

## How updates work

`manifest.json` at the repo root lists every package, its version, and
the SHA-256 of every file. It is signed with an RSA-2048 publishing key
(`manifest.json.sig`); the updater app on the device embeds the public
key and refuses unsigned or tampered manifests. Release files live
under `releases/<game>/<version>/` mirroring their SD-card paths.

Saves, logs, and parental-control files are never part of a release
and can never be overwritten by an update.

## Notes

Original games, built for one family's Miyoo. No ROMs, no personal
data. Binaries target the original Miyoo Mini Plus (MY354) running
OnionOS.
