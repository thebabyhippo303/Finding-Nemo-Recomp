# Provenance

Everything in this repository is GPL-3.0-only unless a file says otherwise.

## Started from

- **BIONICLE Heroes GameCube port** (same owner, GPL-3.0-only,
  https://github.com/thebabyhippo303/Bionicle-heros-recomp) at `719c4c0`:
  the host (`host/`), scripts, launcher, tests and build files, renamed (`fn-gc`, `FN_*`
  switches, `scripts/fndisc.py`) and adapted to this game (disc ID, `main.dol`
  digest). It carries the save states and the draw-done ordering written in
  that port and in the Battalion Wars port. Its own provenance carries over
  with the files: it started from the Power Rangers: Dino Thunder port at
  `69f0acf`, which started from the Yu-Gi-Oh! The Falsebound Kingdom port
  (https://github.com/thebabyhippo303/Yu-Gi-Oh-The-Falsebound-Kingdom-Timed-Bring-Up
  at `c73687c`), which started from the Harvest Moon: A Wonderful Life port,
  which started from the Super Mario Sunshine port, which started from the
  Beyblade VForce port (Hashi components in `third_party/hashi`,
  the DejaVu font for the IPL ROM font).
- Function names and boundaries: the game's own `/GCNemo.elf` on its disc,
  byte-identical to `main.dol` in every section once converted with
  `dtk elf2dol`; the names stay in `../work`, outside this repository.
- Not used: any decompilation of this game, any emulator code.

- **Lifter:** the public Nimbus Lifter at commit `70c9e2c` (pinned in
  `scripts/make_core.sh`). It has the `known_stops` profile option inside it;
  until 2026-12-19 this port carried that option as a patch to a private copy
  of Kit 07 (`c88fc71`).

## Hashi

`third_party/hashi` holds Hashi components (`gc-dev`: memory card, DTK, SRAM;
`gc-cheats`). Upstream, https://github.com/thebabyhippo303/hashi-lib, is now
licensed GPL-3.0 (its `LICENSE` at `5759a7031c9cbeef36b8af0333ca1bca4ca06981`,
copied to `third_party/hashi/LICENSE`); its source files still carry the MIT SPDX
header they had, as the copies here do.

## Finished programs, version 0.1.3

| System | File | SHA-256 |
| :--- | :--- | :--- |
| Linux x86-64 | `finding-nemo-gnee78-linux-x86_64.run` | `1c8f37ed02a03e0c76bb901a44c63ae310a746b3972f3cb6f4ae678969092224` |
| Windows x64 | `finding-nemo-gnee78-windows-x86_64.exe` | `44b7edce82e7c2ba19d395d0d64ba4d073f51b966196d1fc277b7ad491274639` |
| Android arm64 | `finding-nemo-gnee78-android-arm64.apk` | `a7a76f106b1c1d8cde656dcfdab55b8f9088720ff3b58ea56e3acf2e1e6acb6c` |

- **Host:** https://github.com/thebabyhippo303/Kami-No-Shinden (`5edcd97a8040bb4d02544514998df20b15785244`)
- **Renderer:** https://github.com/thebabyhippo303/eye-of-providence (`v0.1.21`)
- **Lifter:** https://github.com/thebabyhippo303/Nimbus-Lifter (`3afce85e80091062fe991789825548c9d95c1408`)
- **Bundled shader seed:** `initial_pipeline_cache.db` (58 verified Aurora pipelines precompiled at startup)
