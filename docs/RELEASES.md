# Releases on the hosted bot

Which build played each Symbia game on Lichess. A game belongs to the release installed when the game started; the updater never installs during a game, so a release staged mid-game takes over when that game ends.

Times are UTC. **Recorded** means the time is in the build's own doc or the apply log. **From games** means the doc gave only the staging time, and the install time is the end of the game that was running, read from the Lichess export.

| Build | Release | Installed (UTC) | Source |
| --- | --- | --- | --- |
| B6 to B8 | none (ran on the Mac) | 2026-10-20, first game 12:05 | Lichess export |
| B9 | none (installed before B10 wrote `RELEASE`) | 2026-10-20 15:19:58 | Recorded, B9.md (Symbia online on symbia-bot-2) |
| B10 | not recorded | 2026-10-20, time not recorded | B10.md (held on the third push) |
| B11 | `81c66467f209` | 2026-10-20, before 2026-10-21 00:01 | B11.md; the commit that holds its "Deployed" line is from 00:01 |
| B12 | `beb8274b353f` | 12:40:32 on 2026-10-21, 22 or 23 | Recorded time, B12.md; the day is not recorded |
| B13 | `fbdc33784b0b` | 2026-10-23 14:31:57 | Recorded, B13.md |
| B14 | `47e185467bc4` | 2026-10-23 15:35:31 | From games: staged 15:34, game hCUnDnqR ended 15:35:31 |
| B15 | `91e671eec2c9` | 2026-10-23 22:09 | Recorded, paper section 6 |
| B16 | `7fe9d28b85d8` | 2026-10-24 00:07:46 | From games: staged during JSW4IZGV, which ended 00:07:46 |
| B17 + B18 | `89f164f62bc5` | 2026-11-01, before 15:55 | Pushed 1 November; the paper, committed 15:55, describes the hosted bot with the B17 cooldown |

Two games on 21 and 22 October (nt4FXPxS, UbK8gYDu) could have been played by B11 or B12. Game yrp6moOl started 50 seconds after JSW4IZGV ended and may still have been B15. The exact times for B10, B11 and B12 are in `/var/lib/symbia/apply.log` on symbia-bot-2 if they are needed.

## Adding a release

After each release reaches the bot, add a row with the build or tag, the 12-character `RELEASE`, and the time from the apply log line `release <RELEASE> is installed` (`symbia-apply status` prints the recent log). Mark it **Recorded**.
