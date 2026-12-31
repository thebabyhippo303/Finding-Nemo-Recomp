# Provenance

## Game input (not in this repository)

- Finding Nemo, GameCube `GNEE78`, SHA-256 of `main.dol`: `5042824c6036ce6b5c7f9f1d536e20c6e8e53a7af57887bfcf87f1bc0a5d2be9`

`build.py` checks the game ID and `main.dol` before it uses a disc.

## Finished programs, version 0.1.5

| System | File | SHA-256 |
| :--- | :--- | :--- |
| Linux x86-64 | `finding-nemo-gnee78-linux-x86_64.run` | `5390b3febd24dfd976bbd545cede8d30c3510dc9fba678e84cd6c83e75612d4c` |
| Windows x64 | `finding-nemo-gnee78-windows-x86_64.exe` | `fa75e4741ee269f9e98ba42aefae61ec0a52da400792344a7e232ba80ac9aa61` |
| Android arm64 | `finding-nemo-gnee78-android-arm64.apk` | `ae92ea193a0a058e502964b335bedde9ae76dcc40739b8c21b37ada5575c9dd8` |

These record how the programs were made. They don't say how far the game has been played.

## Parts fetched when building

| Part | Source | Revision |
| :--- | :--- | :--- |
| Host | https://github.com/thebabyhippo303/Kami-No-Shinden | `6d4b5437bf5b5f779dc0931b54af9e8170af176b` |
| Renderer | https://github.com/thebabyhippo303/eye-of-providence | `v0.1.26` |
| Lifter | https://github.com/thebabyhippo303/Nimbus-Lifter | `66c75eb4c045be1be1324e05ce33ac24fa9ce8c0` |
| SDL 3.4.10 | https://github.com/libsdl-org/SDL | `12b34280415ec8418c864408b93d008a20a6530687ee613d60bfbd20411f2785` (archive SHA-256) |

## Third-party files in this repository

| File | What it is | License |
| :--- | :--- | :--- |
| `launcher/src/stb_truetype.h` | Font drawing, by Sean Barrett | MIT or Unlicense |
| `launcher/src/tnrp_fonts.inc` | The Lato font, by Łukasz Dziedzic | OFL-1.1 |
| `launcher/import/src/launcher/vendor/zstd` | zstd, for compressed discs and the program's own package, by Meta Platforms, Inc. and affiliates | BSD-3-Clause |
| `launcher/import/src/launcher/vendor/lzma` | LZMA SDK, for 7z archives and compressed discs, by Igor Pavlov | LZMA-SDK-9.22 |
| `launcher/import/src/launcher/vendor/bzip2` | bzip2, for compressed discs, by Julian R Seward | bzip2-1.0.6 |
| `launcher/import/src/third_party/unrar` | UnRAR 7.3.2, opens RAR archives. It may not be used to make a RAR archiver, by Alexander Roshal | LicenseRef-UnRAR |

The icons are drawn by a program from the game's name and code. They contain no game art.
