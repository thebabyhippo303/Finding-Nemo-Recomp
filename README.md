# Finding Nemo · GameCube to Linux - Windows & Android coming soon

A native static-recompilation port of **Disney-Pixar Finding Nemo**
(GameCube, USA, Rev 1, `GNEE78`) built with the TNRP method: the game's
PowerPC code is lifted ahead of time to C (**[Nimbus Lifter](https://github.com/thebabyhippo303/Nimbus-Lifter)
Kit 07**) and compiled to a native module, and a GPL-3.0 host supplies guest
RAM, the Flipper device registers, timing and interrupts, pads, memory card,
disc and the audio DSP's work. Graphics go only through
**[Eye of Providence](https://github.com/thebabyhippo303/eye-of-providence)
(EoP)**, the TNRP Vulkan renderer, opened as a GX window session. There is no
emulator and no interpreter anywhere in this tree, and no fallback path: an
unlifted guest address, an unknown device register or an unrecognised DSP
command is a loud stop that names itself. You supply your own disc.

A timed bring-up, built live on stream. This README is updated with every
step; `docs/STATUS.md` has the exact state.

[Quick start](#quick-start) · [Controls](#controls) · [Status](#status) ·
[Timed development](#timed-development)

## Going To School gameplay

| | |
|---|---|
| ![The first picture: no save data on the card, create it?](docs/screenshots/memory-card.png) | ![The Pixar logo movie, decoded by the game's own HVQM4 player](docs/screenshots/pixar-movie.png) |
| ![The main menu: a 3D reef, Nemo and Dory swimming by; New Game, Load Game, Play Trailer](docs/screenshots/main-menu.png) | ![The first level: Going To School](docs/screenshots/going-to-school.png) |
| ![The level's film clip: Nemo in his anemone](docs/screenshots/film-clip.png) | ![The level's scene: Marlin calls "Nemo!"](docs/screenshots/marlin.png) |
| ![The goal: "…all those rings of bubbles on the way?"](docs/screenshots/rings-of-bubbles.png) | ![Nemo under control in the reef](docs/screenshots/reef.png) |
| ![A ring of bubbles bursting as Nemo swims through](docs/screenshots/ring-burst.png) | ![Nemo over a rock ledge, the next ring ahead](docs/screenshots/ledge.png) |

Captured directly from the Linux port in the EoP window, at 1× (640 × 480),
with the performance overlay on, played live with the keyboard. The movie
picture needs the unreleased renderer change below. The ring burst is a
frame from the live feed.

**Verified so far** — the disc intake, the lift (one native core of 5,759
functions) and a boot with no stop: the memory card prompt, the game's save
data created and found again on a second start; the logo movies and the
level's film clip on a renderer build with the unreleased XFB change (see
below); the main menu, New Game, and the first level, "Going To School":
its scene, then Nemo under control, swimming through the reef and through
the rings of bubbles, at the game's 30 FPS (60 in some stretches). Not yet
done: finishing the level, the save the game writes after it, the other
levels, a game started with the launcher's PLAY button, a controller,
speaker output, Windows and Android.

## No game code or assets are in this repository

You need your own disc of the USA release, Rev 1 (`GNEE78`): a plain ISO,
an NKit ISO, or the 7z/zip archive it came in (the common download is a
7-Zip archive named `.zip`; the type is read from its first bytes). Setup
checks the game ID and the SHA-256 of its `main.dol`. Everything made from
the disc (the lifted C, the compiled core, saves, save states, renderer
caches) is written to `../work` next to this checkout and is never committed
(see `.gitignore`).

## Requirements

- Linux x86-64 with a Vulkan driver (the renderer needs `libvulkan.so.1`,
  `libpng16` and `libfreetype`; see EoP's `REQUIREMENTS.txt`).
- Clang 20 (or clang), CMake 3.25+, Ninja, Python 3.12+, git, curl, patch,
  binutils (`nm`).
- For the launcher window: `python3-gi` with GTK 3. For archives: `7z`.

## Quick start

```sh
# 1. Once: download Eye of Providence 0.1.4 (checksum pinned), build the host,
#    unpack and check your disc, lift and compile the game (all into ../work).
scripts/setup.sh "/path/to/your/Finding Nemo disc or archive"

# 2. Play: the graphical launcher ...
scripts/launcher.sh
#    ... or straight from the command line
scripts/run.sh
```

The scripts are in place from the Bionicle Heroes port (below); the lift
profile for this game is not written yet, so setup does not finish a lift
today.

## Controls

The port's key table (the launcher's **Controls**):

| Keyboard | GameCube |
|---|---|
| Arrow keys | Control stick |
| `X` | A |
| `Z` | B |
| `C` / `S` | X / Y |
| `D` | Z |
| `Q` / `W` | L / R |
| `I` `J` `K` `L` | C-stick |
| `T` `F` `G` `H` | D-pad |
| `Return` | Start |
| `F5` / `F7` | Save state / load the newest state |
| `F1` / `F3` / `F11` | Renderer menu / performance overlay / full screen |

In the game so far: the stick swims, A continues a line of dialogue and
picks in menus, Start skips a logo movie and pauses a level (Resume /
Restart / Exit / Options). The rest is filled in as it is played.

## Status

**Disc intake done.** What the disc holds, read by the lifter's intake tool
(`new_port.sh`):

- `GNEE78`, "Finding Nemo", USA Rev 1; NKit ISO of 1,011,677,184 bytes in a
  7-Zip archive; 1,279 files.
- `main.dol`: 2,044,096 bytes, SHA-256 `5042824c…2be9`, entry `0x80003100`.
  No REL modules.
- SDK of April 2003 (GX built Apr 21 2003, OS / AX / DSP Apr 17 2003, DVD
  Apr 22 2003): a year older than the Bionicle Heroes and Battalion Wars
  SDK (April 2004).
- Traveller's Tales engine data (`.nus`, `.hgo`, `.ter`, `.cut`, `.ani`),
  197 DSP-ADPCM sounds (`.adp`), 60 HVQM4 movies (`.h4m`, 606 MB; decoded by
  the game's own code, as in Battalion Wars).
- `/GCNemo.elf` on the disc: the game's own executable, not stripped, with
  its symbol table (5,587 named functions, entry `0x80003100`). Converted to
  a DOL (`dtk elf2dol`) it is byte-identical to `main.dol` in every code and
  data section (the 48 differing bytes are all in the DOL header's section
  table), so its function boundaries and names apply to `main.dol` as they
  are. They stay in `../work`, outside this repository.

## Timed development

Clock started with the Owner's go, 2026-12-19 00:23:41 CST. Times are from
then, taken from this repository's commits and the build's files.

- **T+0** — Bring-up given: the disc archive and an empty repository
  (GPL-3.0 `LICENSE`).
- **T+1–2 min** — The disc archive identified (a 7-Zip archive named
  `.zip`) and unpacked; the references re-read before starting.
- **T+2–13 min** — Paused for the three earlier GameCube READMEs, which had
  fallen behind their work.
- **T+14 min** — Intake: `GNEE78`, SDK April 2003, TT engine data, HVQM4
  movies; the unstripped `/GCNemo.elf` found.
- **T+15 min** — This repository's first commit: the host, scripts,
  launcher and tests from the Bionicle Heroes port, renamed for this game
  (`fn-gc`, `FN_*`, `scripts/fndisc.py`, disc ID and `main.dol` digest).
- **T+17 min** — `GCNemo.elf` checked against `main.dol`: converted with
  `dtk elf2dol`, every code and data byte is the same, so its 5,587 function
  names apply directly. (A first comparison that read the ELF's segments
  wrongly had called it a different build.)
- **T+18 min** — The Direct GX profile: `GXBegin` (`80096620`) proven word
  for word against Dino Thunder's; the lift profile written.
- **T+20 min** — First lift on the desktop stopped at `8006F1C4`: the game's
  `_exit` stub (a zero word, then `blr`), reached only from `exit`. Named as
  a known stop in the profile, as in Battalion Wars and Bionicle Heroes.
- **T+26 min** — Lifted on the desktop in 392 s: 5,759 guest functions, 296
  Direct GX sites, one 84 MB core. The SDK idle loop named from the game's
  symbols (`0x80077D40`) and passed to the host.
- **T+29 min** — First boot, no stop: the memory card prompt at 60 FPS (the
  first picture), the game's save data created, the copyright screen.
- **T+30 min** — The intro movies need the unreleased Eye of Providence XFB
  change (the game writes them into the XFB from the CPU), as Dino Thunder's
  do: black on the 0.1.4 release, the Pixar logo plays on a build with the
  change. Second start: the game finds the save data from the first.
- **T+31–35 min** — The logo movies, the main menu (a 3D reef), New Game,
  the first level "Going To School": its film clip and scene, then Nemo
  under control, swimming through the reef (30 FPS).
- **T+36–39 min** — Marlin's "And don't forget the rings!", then Nemo
  through the first rings of bubbles; this README's gallery from the live
  play.

## Changes made to Eye of Providence

This game's intro movies (HVQM4) are decoded by its own code straight into
the XFB from the CPU, with no GX draws. Eye of Providence 0.1.4 shows only
pictures the GPU made, so on the release the movies stay black while the
game runs on. A renderer change that presents a CPU-written XFB exists
locally (made for Dino Thunder's Bink movies) and is **not released yet**;
until it is, the movies need a renderer built with it (`EOP_LIB`).

## License and provenance

The host, scripts, launcher and documents are **GPL-3.0-only** (`LICENSE`).
The vendored Hashi components keep their MIT notice
(`third_party/hashi/LICENSE-MIT.txt`). Nimbus Lifter (pinned Kit 07 commit),
Eye of Providence (0.1.4 release) and the game disc are not bundled and stay
under their own terms. The host started from the BIONICLE Heroes port, whose
lineage goes back through Power Rangers: Dino Thunder, Yu-Gi-Oh! The
Falsebound Kingdom, Harvest Moon: A Wonderful Life and Super Mario Sunshine
to Beyblade VForce; no emulator code is used and no decompilation of this
game. Exact revisions and borrowed components are in `PROVENANCE.md`.
