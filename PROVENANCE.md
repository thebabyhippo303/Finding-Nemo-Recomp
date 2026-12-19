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
