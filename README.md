# pumpstation-runner-test

Test scripts for running DOSBox Staging (https://github.com/dosbox-staging/dosbox-staging, GPL-2.0)
as a PumpStation runtime with the player's own copy of a game folder.

- `pumpstation/configure.cmd`: one-time setup. Writes `dosbox-ps.conf`, a marker file, and overwrites
  `game-dir.txt` on purpose (the launcher writes the game folder back before Play).
- `pumpstation/play.cmd`: reads `game-dir.txt`, logs to `play-log.txt`, writes a test file into the game
  folder, then starts DOSBox on `RUNME.BAT` in the game folder (mounted as drive C:).

These files only test the launcher. No game content is included.
