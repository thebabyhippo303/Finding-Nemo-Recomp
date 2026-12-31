# Finding Nemo · GameCube to Linux - Windows & Android | Still needs work

A native static-recompilation port of **Disney-Pixar Finding Nemo**
(GameCube, USA, Rev 1, `GNEE78`) built with the TNRP method: the game's
PowerPC code is lifted ahead of time to C (**[Nimbus Lifter](https://github.com/thebabyhippo303/Nimbus-Lifter)
commit `70c9e2c`**) and compiled to a native module, and a GPL-3.0 host supplies guest
RAM, the Flipper device registers, timing and interrupts, pads, memory card,
disc and the audio DSP's work. Graphics go only through
**[Eye of Providence](https://github.com/thebabyhippo303/eye-of-providence)
(EoP)**, the TNRP Vulkan renderer, opened as a GX window session. There is no
emulator and no interpreter anywhere in this tree, and no fallback path: an
unlifted guest address, an unknown device register or an unrecognised DSP
command is a loud stop that names itself. You supply your own disc.

A timed bring-up, built live on stream. This README is updated with every
step; `docs/STATUS.md` has the exact state.

[Quick start](#quick-start) · [Controls](#controls) · [Save states](#save-states) ·
[Status](#status) · [Performance](#performance) · [Timed development](#timed-development)

> **Playability Status:** Mostly playable according to DecompBuddy standards. A finished playthrough has not been completed yet.

> **Android Touch Controls:** On-screen touch controls are available in every game on Android — and always have been — alongside Bluetooth/USB controllers and handheld rumble (`F1` / on-screen Eye button → **Controls**). Any source reporting on a week-old `v0.1.x` build as an official release or claiming touch controls are missing is fake news; nothing has been publicly announced outside our personal subreddit (~12 weekly visitors).

## Standalone Single-File Releases

This standalone release was built as a streamlined single-file port packaging system for **Linux x86-64 (`.run`)**, **Windows x64 (`.exe`)**, and **Android arm64 (`.apk`)**.

- **More efficient & lightweight:** each game ships as one self-contained standalone launcher instead of a full multi-console hub, with direct intake for `.iso`, `.gcm`, `.nkit.iso`, `.rvz`, `.wia`, `.ciso`, `.gcz`, `.zip`, `.7z`, and `.rar` discs.
- **Pre-built Aurora shader warmup:** ships with a verified initial Aurora shader pipeline table (`initial_pipeline_cache.db`, **58 pipelines**) precompiled at startup so shaders warm up before gameplay begins, while any unseen shaders still compile seamlessly on demand.
- **Same-day upgrades across every port:** because every title shares the same open packaging pipeline, once shader tooling or any new host, renderer, or launcher feature is integrated, **all ports can be updated together quickly** so every game receives the update together.

**Related standalone GameCube ports:**
[Beyblade VForce: Super Tournament Battle](https://github.com/thebabyhippo303/BeyBlade-VForce-GameCube-Recomp) (`GBTE70`) · [Darkened Skye](https://github.com/thebabyhippo303/Darkened-Sky-Recomp) (`GDQE7L`) · [Finding Nemo](https://github.com/thebabyhippo303/Finding-Nemo-Recomp) (`GNEE78`) · [Disney-Pixar Cars](https://github.com/thebabyhippo303/Cars-Recomp-GC-Bringup) (`GKJE78`) · [Hello Kitty Roller Rescue](https://github.com/thebabyhippo303/Hello-Kitty-Roller-Rescue-GC-Recomp) (`GH6EAF`) · [TMNT 3: Mutant Nightmare](https://github.com/thebabyhippo303/TMNT3-GC-RECOMP) (`G3QEA4`) · [Samurai Jack: The Shadow of Aku](https://github.com/thebabyhippo303/Samurai-Jack-The-Shadow-of-Aku-GC-Recomp) (`GJCE8P`) · [BIONICLE Heroes](https://github.com/thebabyhippo303/Bionicle-heros-recomp) (`GVHE4F`) · [Power Rangers: Dino Thunder](https://github.com/thebabyhippo303/Power-Rangers-Dino-Thunder-Recomp) (`GRUE78`) · [BIONICLE](https://github.com/thebabyhippo303/Bionicle-GC-Recomp) (`GVOE69`) · [Teenage Mutant Ninja Turtles (2003)](https://github.com/thebabyhippo303/TMNT-GC-RECOMP) (`GTFEA4`) · [Battalion Wars](https://github.com/thebabyhippo303/Batallion-Wars-recomp) (`G8WE01`) · [Army Men: RTS](https://github.com/thebabyhippo303/Army-Men-RTS-Recomp-) (`GARE5H`) · [Godzilla: Destroy All Monsters Melee](https://github.com/thebabyhippo303/Godzilla-KOAM-GC-Recomp) (`GZDE70`) · [Harvest Moon: A Wonderful Life](https://github.com/thebabyhippo303/Harvest-Moon-AWL-GC-RECOMP) (`GYWEE9`) · [TMNT 2: Battle Nexus](https://github.com/thebabyhippo303/TMNT2-GC-RECOMP) (`GNIEA4`) · [Dragon Ball Z: Sagas, Budokai & Budokai 2](https://github.com/thebabyhippo303/SAGAS-BK-BK2-RECOMP-Rebuilt-on-the-new-Dev-Stack-to-feed-the-other-ports-made-with-it-) (`GZEE70`/`GD7E70`/`GZ3E70`) · **[TNRP GameCube Vault](https://github.com/thebabyhippo303/TNRP-GameCube-Vault)** (all 19 games in one package)

---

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
picture needs the renderer change below (released in Eye of Providence 0.1.5). The ring burst is a
frame from the live feed.

**Verified so far** — the disc intake, the lift (one native core of 5,759
functions) and a boot with no stop: the memory card prompt, the game's save
data created and found again on a second start; the logo movies and the
level's film clip, first on a renderer build with the XFB change, now
released in Eye of Providence 0.1.5 (see
below); the main menu, New Game, and the first level, "Going To School":
its scene, then Nemo under control, swimming through the reef and through
the rings of bubbles at 60 FPS (the game drops to its own 30 in scenes);
save states (F5, F7, `--load-state`); a recorded route that replays picture
for picture, measured at real speed and uncapped (below). The first level is finished and its save loads after a restart
(2026-12-22, `docs/STATUS.md`). Not yet done: the later levels, a game started with the launcher's PLAY button, a controller,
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

### Prebuilt Launchers ([`v0.1.5` on Releases](https://github.com/thebabyhippo303/Finding-Nemo-Recomp/releases/tag/v0.1.5))

Download the standalone launcher for your platform (powered by [Eye of Providence `v0.1.26`](https://github.com/thebabyhippo303/eye-of-providence) with full-range radial sticks, per-axis invert/swap, C-stick sensitivity, fixed rebinding, and a live stick monitor), pick your legally dumped USA `GNEE78` disc, and press **Play**:

| Platform | Download (`v0.1.5`) | Size | How to run |
| :--- | :--- | ---: | :--- |
| **Linux x86-64** | [`finding-nemo-gnee78-linux-x86_64.run`](https://github.com/thebabyhippo303/Finding-Nemo-Recomp/releases/download/v0.1.5/finding-nemo-gnee78-linux-x86_64.run) | 78.0 MiB | `chmod +x finding-nemo-gnee78-linux-x86_64.run && ./finding-nemo-gnee78-linux-x86_64.run` |
| **Windows x64** | [`finding-nemo-gnee78-windows-x86_64.exe`](https://github.com/thebabyhippo303/Finding-Nemo-Recomp/releases/download/v0.1.5/finding-nemo-gnee78-windows-x86_64.exe) | 50.7 MiB | Double-click to launch |
| **Android arm64** | [`finding-nemo-gnee78-android-arm64.apk`](https://github.com/thebabyhippo303/Finding-Nemo-Recomp/releases/download/v0.1.5/finding-nemo-gnee78-android-arm64.apk) | 64.7 MiB | Install APK, choose your disc, and tap **Play** |
| **Checksums** | [`SHA256SUMS`](https://github.com/thebabyhippo303/Finding-Nemo-Recomp/releases/download/v0.1.5/SHA256SUMS) | — | Verify download integrity |

### Building from source

```sh
# 1. Once: download Eye of Providence 0.1.6 (checksum pinned), build the host,
#    unpack and check your disc, lift and compile the game (all into ../work).
scripts/setup.sh "/path/to/your/Finding Nemo disc or archive"

# 2. Play: the graphical launcher ...
scripts/launcher.sh
#    ... or straight from the command line
scripts/run.sh
```

| Script | What it does |
|---|---|
| `scripts/setup.sh [DISC]` | Checks the tools, gets Eye of Providence, builds the host, stages your disc and lifts the game |
| `scripts/build_eop.sh` | Downloads the Eye of Providence 0.1.6 release and checks its SHA-256 (`EOP_FROM_SOURCE=1` builds tag v0.1.6 instead) |
| `scripts/build_host.sh` | Builds `build/fn-gc` |
| `scripts/make_core.sh DISC` | Lifts `main.dol` into one native core at `-O2` with the pinned Nimbus Lifter |
| `scripts/run.sh [DISC] [options]` | Plays: checks the disc, builds what is missing, starts `fn-gc` with the core and the renderer |
| `scripts/launcher.sh` | The GTK launcher |
| `scripts/desktop.py` | A desktop entry with the disc's banner |

The lift makes one native core from `main.dol` (no REL modules on this
disc), about 84 MB in `../work/ppc`. The core used for everything in this
README was lifted with this repository's profile (`lift/`) and the pinned
kit on a 22-thread machine in 392 s; a whole `setup.sh` run on a fresh
checkout has not been done yet. `EOP_LIB=/path/to/libsagas_live_graphics.so`
uses a renderer library you already have. The movies need Eye of Providence
0.1.5 or later, which setup downloads (see [Changes made to Eye of Providence](#changes-made-to-eye-of-providence)).

### Launcher

![The launcher: disc GNEE78 verified, Eye of Providence 0.1.5 (release), host built, one core lifted (main.dol); internal resolution, full screen, vertical sync, performance overlay and volume](docs/screenshots/launcher.png)

**Choose disc…** takes an ISO, NKit ISO or an archive (unpacked once into
`../work/disc`); the cover is your disc's own banner. **Set up…** runs
`scripts/setup.sh` with a live log. **PLAY** starts the game with the
settings on the right: internal resolution 1× to 6×, full screen, vertical
sync, the performance overlay (on by default) and volume. These are Eye of
Providence settings: the launcher writes them to the renderer's files in
`../work/eop/user` before each start, and the in-game **F1** menu changes the
same files. **Controls** lists the keys, **Saves folder** opens
`../work/saves`. The picture is this launcher on this checkout; a game
started with its PLAY button has not been played yet.

## Rumble

Game vibration reaches controllers and Android handhelds, at 33% strength by default; `F1` → Controls → Rumble switches it off or changes the strength.

## Real-Time AI (A.P.I.S)

Eye of Providence `v0.1.26` integrates **[A.P.I.S — Asynchronous Pyramid Inference Shaders](https://github.com/thebabyhippo303/A.P.I.S-Asynchronous-Pyramid-Inference-Shaders)** for zero-stall real-time 4× texture upscaling directly on the GPU:

- **APIS Scout V2.1 (4×):** lightweight embedded real-time upscaler (~380K folded FP16 parameters) tailored for handhelds, iGPUs, and everyday GPUs.
- **APIS Worker V2 (4×):** higher-quality embedded real-time upscaler (~4.09M folded FP16 parameters) tailored for discrete GPUs.
- **Async off-thread compute & HD-pack lock:** runs on a dedicated worker thread and secondary GPU device so gameplay holds target frame rate without stalls. Press **`F9`** (or open **`F1` → AI**) to cycle **Off → Scout V2.1 → Worker V2 → Off**. When an HD texture pack is loaded, live AI locks off automatically (`Off (HD pack loaded)`).
- **Alpha & format accuracy:** preserves specular/matte alpha masks, dual-IA8 alpha pairing, tiled Wrap/Mirror borders, and skips streaming FMV frames cleanly. See the [A.P.I.S repository](https://github.com/thebabyhippo303/A.P.I.S-Asynchronous-Pyramid-Inference-Shaders) for architecture details, visual comparisons, the technical write-up, and Pack Forge releases.

## Controls

| Keyboard | GameCube | In Finding Nemo |
|---|---|---|
| Arrow keys | Control stick | Steer while swimming: up climbs, down dives, left / right turn; menus |
| `X` | A | Swim faster (hold); pick in menus |
| `Z` | B | Hold to grab and carry; press to dart |
| `C` / `S` | X / Y | No use while swimming |
| `D` | Z | No use while swimming |
| `Q` / `W` | L / R | No use while swimming |
| `I` `J` `K` `L` | C-stick | No use while swimming |
| `T` `F` `G` `H` | D-pad | Steer, like the stick |
| `Return` | Start | Skip a logo movie or film clip; pause a level (Resume / Restart / Exit / Options) |
| `F5` / `F7` | — | Save state / load the newest state |
| `F1` / `F3` / `F11` | — | Renderer menu / performance overlay / full screen |

The first two columns are the port's key table (the launcher's
**Controls**). A controller goes through the renderer's SDL3 input as
player 1; it has not been tried with this game yet.

## Save states

**F5** saves a state and **F7** loads the newest one; the F1 menu's Save and
Load do the same. States are files in `../work/states` (`--state-dir DIR`
puts them elsewhere), and `--load-state FILE` starts the game from one.

A state is taken between two runs of the lifted code, so it holds the whole
machine: CPU registers, main RAM, ARAM, every device the host models, the
Direct GX gather state, the GX register file the renderer was last handed,
and a draw-done held behind a GPU token. A load resets the renderer's
stream and hands it every register again. The memory card is never part of
a state: loading one never takes your saves back. A state belongs to one
lift of the game; another is refused with the reason, and the game goes on.

![Save states in Going To School: F5 by the anemone (left), swum down to the sand (middle), F7 back by the anemone (right)](docs/screenshots/save-states.png)

Checked on this port: a start with `--load-state` from a state saved at the
level's start (field 10249) went straight into the level at 60 FPS; F5 there
(field 11395), a swim down to the sand, then F7 put Nemo back by the
anemone and play went on. The overlay reads low for a moment after a load
(it averages over the load).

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

## Bring-up notes

- **The game's own symbols.** The disc carries `/GCNemo.elf`, the game's
  unstripped executable. Converted to a DOL it is byte-identical to
  `main.dol` in every code and data section, so its 5,587 function names
  and boundaries are used as they are (they stay in `../work`). The GX
  library was proven against Dino Thunder's with them (`dgx_game.py`,
  `lift/dgx.json`).
- **A known stop.** `_exit` (`8006F1C4`) is a zero word, then `blr`, reached
  only from `exit`. The lifter stops on such a word by design; the lift
  profile names it in `known_stops`, an option of the pinned Nimbus Lifter
  (`70c9e2c`), which checks the word and emits the console's own stop there.
- **The idle loop** is the SDK's `SelectThread` self-loop at `0x80077D40`,
  named by the game's symbols; `scripts/run.sh` passes it with `--idle`, and
  the host checks its words against the DOL before using it.
- **The AX microcode** of this game's 2003 SDK is the one Dino Thunder uses
  (0x1EC0 bytes, fnv `df45d3dc67675988`), accepted by its fingerprint.
- **Draw-done behind a token**, as found in Bionicle Heroes: a draw-done that
  meets a pending PE token is raised once the game has acknowledged the
  token, the order the GPU reaches them in.
- **Movies from the CPU.** The HVQM4 movies (logos, the levels' film clips)
  are decoded by the game into the XFB with no GX draws; they need the
  renderer change described below. While a movie plays the overlay reads
  0 FPS, because it counts only pictures the GPU made.

## Performance

**Not a clean measurement; to be redone.** Every number below was taken
while the same laptop also encoded the live stream (the encoder used about a
full core) and showed the stream's pages, so it understates the port and is
kept only until a clean run replaces it: an idle machine, the CPU clocks
checked before the run, the conditions written beside the numbers.

Measured 2026-12-19 on the laptop (Intel Core Ultra 7 155H, Arc graphics,
Linux, 15 GB) with the core described above and the Eye of Providence build
with the XFB change at `49ef132` (now in the 0.1.5 release; 0.1.5 would show the movies black;
the game's own work is the same), renderer at 1× (640 × 480), the
performance overlay on, while the laptop also encoded a live stream. One
route of real play was recorded from an empty card with `FN_PAD_RECORD`,
played live with the keyboard: the card's save data created, the logo
movies, the main menu, New Game, "Going To School" with its film clip and
scene, then about two minutes of swimming through the reef and its rings
(16,626 video fields = 277 guest seconds). Every replay below reproduced
the live run exactly: the same 12,110 game pictures, each at the same field
with the same number of draws. FPS counts game pictures (display copies,
timed from `FN_FRAME_LOG`); the statistics are computed with the release
tools' `timing_stats` (1% low = the FPS of the slowest 1% of frame times).

**At real speed** (what you play):

| Stretch | Avg FPS | 1% low | Lowest second | Frame ms p50 / p99 / max |
|---|---|---|---|---|
| Swimming in the reef (129 s) | **57.9** | **28.8** | 30 | 16.9 / 34.7 / 49.8 |
| Level pick, film clip, scene | 41.5 | 25.0 | 0 (film clip) | 17.0 / 40.0 / 11,649 |
| Boot, card, logos, menu | 24.1 | 26.8 | 0 (movies) | 17.0 / 37.4 / 15,682 |

In the swimming stretch 7,245 pictures came one field apart (60 a second)
and 247 two fields apart: the game's own 30-picture moments, such as
Marlin's lines. 95 pictures (1.3%) were late by up to a field (25–29 ms
where 16.7 was due): that is the port, not the game, and it is what the 1%
low shows. The movies and the film clip make no game pictures (the CPU
writes them), so those stretches show long gaps; they play at their own
rate.

**Uncapped** (`--uncapped`, how much headroom there is; two runs):

| Stretch | Avg FPS | 1% low | Lowest second | Frame ms p50 / p99 / max |
|---|---|---|---|---|
| Swimming in the reef | **89.0 / 95.4** | **40.7 / 45.9** | 56 / 62 | 9.8 / 24.6 / 41.1 · 9.3 / 21.8 / 40.5 |
| Level pick, film clip, scene | 83.0 / 82.3 | 43.5 / 45.2 | 0 / 0 | 9.5 / 23.0 · 9.7 / 22.1 |
| Boot, card, logos, menu | 86.4 / 82.6 | 39.1 / 37.7 | 0 / 0 | 3.5 / 25.6 · 4.0 / 26.6 |
| Whole route | 87.2 / 90.0 | 40.8 / 45.0 | 0 / 0 | 9.4 / 24.5 · 9.2 / 22.2 |

The whole route ran in 139 s and 135 s instead of 277 s (2.0× real time).
Even uncapped each movie takes 3–4 s: the game decodes them on the guest
CPU. In the reef the overlay showed the CPU thread at about 83% and the GPU
under 20%: the lifted CPU work is the limit, and the headroom (about 1.5×
on average, under 1× in the slowest 1%) is thin. Speeding up the core (the
lifter's fast paths, profile-guided builds) has not been started.

## Replay and diagnostics

Run options: `--frames N`, `--seconds N`, `--uncapped`, `--status-every N`,
`--trace-{mmio,spr,di,si,dsp,exi} N`, `--save-dir DIR`, `--card-a FILE`,
`--eop-dir DIR`, `--state-dir DIR`, `--load-state FILE`, `--idle ADDR:OFF`;
see `build/fn-gc --help`. `--frames` (video fields) and `--seconds` only stop
a run; only `--uncapped` lifts the real-speed pacing.

The pad of channel 1 can be recorded and replayed by video field:
`FN_PAD_RECORD=FILE` writes `FIELD BUTTONS X Y` lines, `FN_PAD_REPLAY=FILE`
plays them back and then hands the pad back to live input. GPU sync is
deterministic, so a recorded route replays exactly; give each replay its own
empty `--save-dir`. `FN_FRAME_LOG=FILE` writes one line per game picture
(field, time in ns, REL image, draws): the performance numbers above come
from it. Other switches: `FN_TRACE_PAD`, `FN_TRACE_MC`, `FN_TRACE_PERF`,
`FN_TRACE_FIN=LO:HI` (GPU sync state per field), `FN_TRACE_DL`,
`FN_TRACE_IRQ`, `FN_TRACE_VI`, `FN_THREADS` (the guest threads at a stop),
`FN_WATCH_PC`, `FN_DUMP_RAM=FILE`, `FN_AUDIO_DUMP`. `FN_DET_SYNC=0` raises GPU
interrupts when the renderer reports instead of at the emulated point
(faster, not exact).

The recorded route is game input only and is not in this repository yet.

## Smoke test

```sh
tests/smoke.sh ../work/ppc/native/*.so /path/to/disc.iso /path/to/libsagas_live_graphics.so 120
ctest --test-dir build --output-on-failure   # Hashi gc-dev contract test
scripts/gate.sh                               # source rules (EoP required, no FIFO path)
```

## Source layout

| Path | What |
|---|---|
| `host/gc_host.cpp` | The host: DOL/disc loader, Flipper device model (CP/PE/VI/PI/MI/DSP+ARAM+AI/DI/SI/EXI/GP), timing and interrupts, the EoP session (Direct GX records, audio, pads, overlay numbers), memory card, IPL RTC/SRAM/font, save states |
| `host/gc_ax.cpp` | The AX DSP microcode's frame work: command lists, voice decode (ADPCM/PCM), resampling, mixing, AI-DMA output |
| `host/gc_disc.cpp` | The disc image (or a bare `main.dol`): the DOL, the apploader's hand-off, the file table (FST) |
| `lift/` | The lift profile (with its known stop) and the Direct GX descriptor |
| `launcher/launcher.py` | The GTK launcher (`--check` prints what is ready without a window) |
| `scripts/` | Setup, play, launcher, desktop entry, renderer, host and core builds, disc check (`fndisc.py`), source gate |
| `tests/smoke.sh` | The headless smoke run |
| `third_party/hashi/` | Vendored Hashi components (GPL-3.0): `gc-dev` (DTK, memory card, SRAM) and `gc-cheats` |
| `docs/STATUS.md` | What is verified, the stops met and how each was closed |

## Timed development

Clock started 2026-12-19 00:23:41 CST. Times are from then, taken from this
repository's commits and the build's files.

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
  do: black on the 0.1.5 release, the Pixar logo plays on a build with the
  change. Second start: the game finds the save data from the first.
- **T+31–35 min** — The logo movies, the main menu (a 3D reef), New Game,
  the first level "Going To School": its film clip and scene, then Nemo
  under control, swimming through the reef (30 FPS).
- **T+33–36 min** — Marlin's "And don't forget the rings!", then Nemo
  through the first rings of bubbles; this README's gallery from the live
  play.
- **T+37–41 min** — A route of real play recorded from an empty card (the
  card's save, the movies, the menus, the level, two minutes of swimming).
- **T+42–53 min** — The route replayed at real speed and twice uncapped,
  each identical to the live run picture for picture: swimming 57.9 FPS at
  real speed, 89–95 uncapped (see [Performance](#performance)).
- **T+53–55 min** — The launcher picture; save states checked: a start from
  a state, F5, F7.

## Changes made to Eye of Providence

This game's movies (HVQM4: the logos and the levels' film clips) are
decoded by its own code straight into the XFB from the CPU, with no GX
draws. Eye of Providence 0.1.5 and earlier showed only pictures the GPU
made, so the movies stayed black while the game ran on. The change that
shows a CPU-written XFB was made for Dino Thunder and this port and is
released in **Eye of Providence 0.1.5** (tag commit `2da1430`); `scripts/build_eop.sh`
now downloads and checks 0.1.6, which carries them: `49ef132` (show the CPU's
picture), `1824c61` and `2da1430` (no green flashes: only the copy's own
rows count, and memory still zero is shown black). Checked on 0.1.5 from
boot, off screen: 2,303 frames, no flashed frame, the logo movies play.

## License and provenance

The host, scripts, launcher and documents are **GPL-3.0-only** (`LICENSE`).
The vendored Hashi components are GPL-3.0, as upstream Hashi now is
(`third_party/hashi/LICENSE`). Nimbus Lifter (pinned commit `70c9e2c`),
Eye of Providence (0.1.6 release) and the game disc are not bundled and stay
under their own terms. The host started from the BIONICLE Heroes port, whose
lineage goes back through Power Rangers: Dino Thunder, Yu-Gi-Oh! The
Falsebound Kingdom, Harvest Moon: A Wonderful Life and Super Mario Sunshine
to Beyblade VForce; no emulator code is used and no decompilation of this
game. Exact revisions and borrowed components are in `PROVENANCE.md`.
