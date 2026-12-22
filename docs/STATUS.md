# Status

## Timeline (2026-12-19, CST)

- 00:23:41 start: `Disney_Pixar Finding Nemo.zip` and an empty
  repository (GPL-3.0 `LICENSE`).
- 00:25 the archive is a 7-Zip file named `.zip` (its first bytes `7z BC AF
  27 1C`); one member, `Disney-Pixar Finding Nemo (USA) (Rev 1).nkit.iso`,
  1,011,677,184 bytes, unpacked into `../work/disc`.
- 00:25-00:37 paused: the Battalion Wars, Bionicle Heroes and Dino Thunder
  READMEs brought up to the template first.
- 00:38 intake (`new_port.sh GNEE78`, into `../work/intake`): `GNEE78`
  "Finding Nemo", 1,279 files; `main.dol` 2,044,096 bytes, SHA-256
  `5042824c6036ce6b5c7f9f1d536e20c6e8e53a7af57887bfcf87f1bc0a5d2be9`, entry
  `0x80003100`; no REL modules. SDK April 2003: GX Apr 21 2003 14:55:46; OS,
  AX, AR, AI, ARQ, DSP, EXI, PAD, SI, VI, CARD Apr 17 2003; DVD Apr 22 2003.
  Engine data of Traveller's Tales (`.nus` 44, `.hgo` 74, `.ter` 42, `.cut`
  98, `.ani` 176), 197 DSP-ADPCM `.adp` sounds, 60 HVQM4 `.h4m` movies
  (606 MB), 5 TPL textures. Disc SHA-256 `ff353d66…0446`.
- 00:39 first commit: the Bionicle Heroes host and scripts, renamed.
- 00:40 `/GCNemo.elf` (2,395,968 bytes): ELF32 PowerPC executable, not
  stripped, `.symtab` with 5,587 functions, entry `0x80003100`. Compared
  section by section with `main.dol`: 1 of 6 identical (a 6,848-byte data
  section), the others differ; `main.dol`'s main code section is 1,325,152
  bytes against the ELF's 1,325,148. A different build: its names are used
  only through signature matching.
- 00:41 correction: the 00:40 comparison read the ELF's program segments
  wrongly. `dtk elf2dol GCNemo.elf` gives a DOL whose code and data sections
  are byte-identical to `main.dol` (all 48 differing bytes are in the DOL
  header's section table, which dtk lays out with two extra small
  sections). So the ELF is this build: `dtk elf config` gives its
  `symbols.txt` with 5,587 functions, valid for `main.dol` by address.
- 00:41 Direct GX profile (`lift/dgx.json`, `dgx_game.py` with the ELF's
  names): GXBegin `80096620` (header store `800966CC`, vertex count in r30),
  `__GXData` at `r13-20160`, GX library `8009329C..8009D8F4`, proven word for
  word against Dino Thunder's (2003 SDK). Lift profile written: no known
  stops (the first lift decides whether one is needed).
- 00:43 first lift (5070, Kit 07 `c88fc71`, `-O2`, 12 jobs) stopped:
  "unknown PowerPC opcode at 8006F1C4 (00000000)". The game's own symbols
  name it: `_exit`, an 8-byte stub (a zero word, then `blr`), reached only by
  `bl` from `exit` (`8006A288`). On a GameCube that word raises an
  illegal-instruction exception. Named as a known stop in the profile
  (`"known_stops": ["8006F1C4:00000000"]`, through `lift/kit07-known-stops.patch`
  on a private copy of the kit), as in the Battalion Wars and Bionicle Heroes
  ports. The `gcc2_compiled.` labels show the game was built with GCC.
- 00:50 second lift compiled (5070, Kit 07 `c88fc71` with the known-stops
  patch, `-O2`, 12 jobs, 392 s): 5,759 guest functions, 296 Direct GX sites
  in 125 files (125 scopes, 138 gather-pipe batches, 32 continuations, one
  GXBegin lift), 19 functions with `mtmsr`; one core `GNEE78.so`, 83,862,928
  bytes, SHA-256 `842b102c23cf1dabdddac3255c0a44dc8cf9699dd53fe1947fada7c477a41265`.
- The SDK idle loop named from the game's own symbols: `SelectThread`'s
  self-loop at `0x80077D40` (`lwz r0,-25304(r13); cmplwi r0,0; beq` itself);
  `scripts/run.sh` passes `--idle 0x80077D40:-25304`, and the host checks
  those words against the DOL before using them.
- 00:52 first boot (laptop, Eye of Providence 0.1.4 release, the core from
  00:50): no stop. The DSP microcode is the AX Dino Thunder uses (0x1EC0
  bytes, fnv `df45d3dc67675988`), already accepted by fingerprint. First
  picture: "No Finding Nemo save data present on the Memory Card… Do you
  want to create save data?", 60 FPS; "Create Save Data" writes it ("Creating
  Save Data… Do not touch the Memory Card"); then the copyright screen. The
  renderer reports the game drawing widescreen (16:9). `DVDOpen` warnings
  for `LEVELS/START/START.*` files are the game probing for optional files.
- 00:53 after the copyright screen the window stayed black (0 FPS) while
  the game ran at full speed: its HVQM4 movies are decoded by the game's own
  code straight into the XFB from the CPU, with no GX draws, and the
  Eye of Providence 0.1.4 release shows only pictures the GPU made (the same
  gap as Dino Thunder's Bink movies). On a local renderer build carrying the
  unreleased XFB change (`EOP_LIB`), the Pixar logo movie plays.
- 00:54 second start: no card prompt; the game found the save data it wrote
  on the first start (the card works across a restart). The copyright
  screen waits for a button.
- 00:55-00:58 the logo movies (Pixar, Disney Interactive, THQ, Traveller's
  Tales; Start skips most), the main menu in 3D (a reef, fish swimming by;
  New Game / Load Game / Play Trailer, 30 FPS), New Game, the first level
  "Going To School": its film clip (Nemo in the anemone), the in-engine scene
  (Marlin: "Nemo!", the rings of bubbles shown), Start pauses it (Resume /
  Restart / Exit / Options). Then in control: Nemo swims through the reef
  under the stick, Marlin following, 30 FPS. In the heavier moments of the
  scene the overlay showed CPU 86% and Max 112% (little headroom on the
  laptop at 1×), Speed dipping to 93-97%. A save state made at the level's
  start.
- 00:56-00:59 Marlin: "And don't forget the rings!"; Nemo swims through
  the first rings of bubbles (they burst into green bubbles as he passes),
  Marlin ahead, 30 FPS with stretches at 60. The README gallery is made
  from this play.
- 00:59 forward with A held makes Nemo rise: over the rock ledge and
  through the white ring above it. Level not finished in this session; a
  save state is kept at the level's start.
- (Times of the two lines above corrected from the pictures' file times;
  they had been written as 01:00-01:04.)
- 01:00-01:05 route recorded live from an empty card (`FN_PAD_RECORD`,
  `FN_FRAME_LOG`): card save created, the logo movies, menu, New Game,
  Going To School, its film clip and scene, then about two minutes of
  swimming. 16,626 fields, 52 pad changes. Controls learned: the stick steers
  (up climbs, down dives, left/right turn), A swims forward.
- 01:06-01:16 replays from an empty card, `--frames 16626`: real speed once,
  uncapped twice. All three identical to the live run (12,110 pictures, each
  at the same field with the same draw count). Swimming: 57.9 FPS at real
  speed (1% low 28.8; 247 two-field pictures are the game's own, 95 late
  pictures of 25-29 ms are the port's), 89.0 / 95.4 uncapped (1% low
  40.7 / 45.9); whole route 2.0x real time uncapped. CPU-bound (CPU thread
  ~83%, GPU <20% in the reef). Numbers in the README.
- 01:17 launcher picture (`launcher.py` on this checkout: disc verified,
  EoP 0.1.4 release, host built, core lifted).
- 01:18 save states: `--load-state` of the level-start state (field 10249)
  went straight into the level at 60 FPS; F5 at field 11395, swam to the
  sand, F7 back by the anemone, play went on.
- 2026-12-19 02:35 Eye of Providence 0.1.5 (tag commit `2da1430`, the CPU-written XFB) pinned in `scripts/build_eop.sh`. This game's boot checked on the published 0.1.5 library off screen: no flashed frame.
- 2026-12-19 02:35 Lifter pin: the public Nimbus Lifter `70c9e2c` (known_stops is in it), replacing Kit 07 `c88fc71` plus this port's patch (`lift/kit07-known-stops.patch`, `scripts/patch_kit.sh`, both removed). Proven on Finding Nemo: relifted on the desktop with the unpatched `70c9e2c`, the core is byte-identical (`842b102c...`).
- 2026-12-19 02:52 Performance numbers marked not clean (taken while the laptop also encoded the live stream); no measurement unless the run is clean. To be redone on an idle machine.
- 2026-12-19 08:35 Eye of Providence 0.1.6 (tag commit `d5b8fdf`: a texture copy sampled through a larger texture descriptor sits at its top-left, which puts Budokai's projected shadows back under the fighters) pinned in `scripts/build_eop.sh`. This game was not re-run on 0.1.6.

## 2026-12-22

Played on the shared host [Kami-No-Shinden](https://github.com/thebabyhippo303/Kami-No-Shinden) (`d0c9a8d`) with
Eye of Providence 0.1.14 and the core of 2026-12-19, from an empty memory card, in slow motion where it got tight.

- Going To School to its end in 6:51.26: the rings, Pearl led out of the cave, the clam fed, the boulders, the race to school
  (2nd) and the baby clams, with all scenes and film clips.
- The game's save after the level. After a restart it loaded, and the second level, Field Trip, was open and started.
- Controls: stick and D-pad steer, A swims faster, B grabs and darts, Start pauses. X, Y, Z, L, R and the C-stick have no use
  while swimming.
- The sound from the logos to the level select was checked as data: no clicks. Nobody has listened to it yet.
- Found: the whole game was shown squashed to 16:9. Its camera is 4:3 and it draws 512 pixels a line, which the renderer's
  automatic aspect ratio took for widescreen. Fixed in Eye of Providence `2f348a0`. With 0.1.14 and older, choose
  F1 > Video > Aspect ratio > 4:3.
- Found: fringed lines on everything that moves in the Pixar logo, a movie stored as two TV fields. Fixed in Eye of
  Providence `8889ed2`.
- The pinned Nimbus Lifter's successor (`6243a59`) translates the game without a stop: 5,759 functions.
