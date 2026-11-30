<p align="center"><img src="media/logo.png" alt="BRBoss logo" width="200"></p>

# BRBoss (WoW: Forever) v1.1.1

[![MasterRed](https://img.shields.io/badge/MasterRed-Play%20smarter%20%7C%20Know%20more-DB353A?labelColor=141416)](https://github.com/masterred92) ![Independent developer](https://img.shields.io/badge/Independent-Developer-E7E7EA?labelColor=141416)

**Hear a vanilla boss call the raid back when the break timer ends.**

[Explore the MasterRed addon collection](https://github.com/masterred92)


[![Tests](https://github.com/masterred92/BRBoss/actions/workflows/tests.yml/badge.svg)](https://github.com/masterred92/BRBoss/actions/workflows/tests.yml) [![WoW: Forever](https://img.shields.io/badge/WoW%3A%20Forever-Interface%2016001-c8a165)](https://github.com/masterred92/BRBoss/blob/main/BRBoss.toc) [![Release](https://img.shields.io/github/v/release/masterred92/BRBoss?label=release)](https://github.com/masterred92/BRBoss/releases) [![License: MIT](https://img.shields.io/github/license/masterred92/BRBoss)](https://github.com/masterred92/BRBoss/blob/main/LICENSE)

Raid breaks always run long. **BRBoss** waits for the break timer to end and then has a vanilla boss call everyone back. Lord Victor Nefarius says "Let the games begin!", Ragnaros roars "TOO SOON!", and a kobold wants its candle back.

- **Break Quote:** plays when a break timer ends. It hears DBM and BigWigs break timers, from you or anyone in your group. If both addons report the same timer it only plays once, and a cancelled break stays quiet.
- **Pull Quote (option, off by default):** the same idea for pull timers, including Blizzard's own `/countdown`.
- **`/brboss 5`:** starts a 5-minute break. If you're leader or assist it starts the real DBM or BigWigs group break. If not, you get a personal bar (BigWigs bar or DBM timer) that only you see.
- **Lines from the game:** boss voice lines that are already in the WoW: Forever client, played by their sound ID. Nothing is bundled.
- **Polite:** never plays in combat or during a boss encounter, throttled to one line a minute, and it can ignore people on your ignore list or only listen to friends and guild.
- **Optional group line:** when you start a break it can post "Break: 5 min" to party or raid. Off by default.

It doesn't send hidden addon messages and doesn't automate anything. It only reacts to timers your boss addon (or the game) already shows you.

<p align="center"><img src="media/screenshots/banner.png" alt="BRBoss preview" width="560"></p>
<p align="center"><img src="media/screenshots/mockup-break.png" alt="BRBoss preview" width="560"></p>

**Needs:** Optional: [DBM](https://www.curseforge.com/wow/addons/deadly-boss-mods) or [BigWigs](https://www.curseforge.com/wow/addons/big-wigs). Without either, it still hears Blizzard's own pull countdown.

**Works with:** DBM or BigWigs (required for the timers). Never talks over Wipe & Win Lines, Questie: Job's Done or a Grunt Count countdown.

## Download
- **CurseForge:** https://www.curseforge.com/wow/addons/brboss. Author: [MasterRed92](https://www.curseforge.com/members/masterred92/projects).
- **Wago Addons:** https://addons.wago.io/addons/brboss.
- **GitHub:** [Releases](https://github.com/masterred92/BRBoss/releases) · [Issues](https://github.com/masterred92/BRBoss/issues)
- **More by Kenny:** [WipeAndWin](https://github.com/masterred92/WipeAndWin) · [FloorIsLava](https://github.com/masterred92/FloorIsLava) · [GruntCount](https://github.com/masterred92/GruntCount) · [ParchmentBars](https://github.com/masterred92/ParchmentBars) · [all WoW: Forever addons](https://github.com/masterred92/wow-forever-addons)

## Commands
`/brboss` help · `/brboss 5` 5-minute break · `/brboss 0` cancel · `/brboss pull 10` pull timer · `/brboss test` (`/brboss test pull`) · `/brboss mute` · `/brboss options`. The options are also in Esc > Options > AddOns > BRBoss, and on an LDB launcher (Titan Panel, ChocolateBar and similar).

## Install
Put the `BRBoss` folder in `World of Warcraft\_forever_\Interface\AddOns\` and restart the game or `/reload`.

## In-game test checklist (launch day)
1. BRBoss is in the AddOns list with its icon and isn't marked out of date.
2. `/brboss test` plays a boss line with a subtitle in chat. Note whether each line in the options cycle button matches its label.
3. With DBM: `/dbm break 1` (as leader, or solo). After 60 s one line plays. With BigWigs too, still only one line.
4. `/brboss 1` as a non-leader in a group: a personal bar appears and a line plays when it ends.
5. `/brboss 0` during a break: no line at the end.
6. Turn on Pull Quote, then use `/countdown 5` or a DBM/BigWigs pull: a line plays at 0. Nothing plays while you're in combat.
7. `/reload` and log out/in: settings are kept (Forever has had a SavedVariables-on-login bug in other addons).

## Licence
MIT. Written from scratch; no code copied from other addons. Free, no paid features. It doesn't automate gameplay: everything it does is a reaction you can see or something you typed.

## Development
`tests/run.sh [path-to-wow-ui-source-forever]` runs `luac -p`, luacheck, the mock-client tests and (with a path) an API check against Blizzard's Forever UI source and the host addons' source. GitHub Actions runs the tests on every push. Releases are packaged by [BigWigsMods/packager](https://github.com/BigWigsMods/packager) only when a `v*` tag is pushed.

## More from MasterRed

- [Grunt Count](https://github.com/masterred92/GruntCount)
- [Wipe & Win Lines](https://github.com/masterred92/WipeAndWin)
