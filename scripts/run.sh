#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-only
# Play from the command line.
#
#   scripts/run.sh [DISC.iso | DISC.nkit.iso | ARCHIVE.7z/.zip] [host options...]
#
# The disc is checked (GNEE78, main.dol digest); an archive is unpacked once
# into ../work/disc. Without a disc argument the staged disc in ../work/disc
# is used. Missing pieces are built first: the host (scripts/build_host.sh)
# and the lifted core (scripts/make_core.sh). Saves go to ../work/saves, the
# renderer's settings and caches to ../work/eop.
#
# Environment: FN_WORK, FN_CORE (main core .so), EOP_LIB (renderer library).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
WORK="${FN_WORK:-$(dirname "$ROOT")/work}"
export FN_WORK="$WORK"

DISC=""
if [ $# -gt 0 ] && [ "${1#-}" = "$1" ]; then DISC="$1"; shift; fi
DISC="${DISC:-${FN_DISC:-}}"
if [ -z "$DISC" ]; then
  DISC="$(ls "$WORK"/disc/*.iso "$WORK"/disc/*.gcm 2>/dev/null | head -1 || true)"
  [ -n "$DISC" ] || { echo "run: give your disc (ISO, NKit ISO, or the 7z/zip it came in)" >&2; exit 2; }
fi
DISC="$(python3 -I "$ROOT/scripts/fndisc.py" import "$DISC")"

HOST="$ROOT/build/fn-gc"
[ -x "$HOST" ] || "$ROOT/scripts/build_host.sh"

CORE="${FN_CORE:-$(ls "$WORK"/ppc/native/*.so 2>/dev/null | head -1 || true)}"
if [ -z "$CORE" ]; then
  "$ROOT/scripts/make_core.sh" "$DISC"
  CORE="$(ls "$WORK"/ppc/native/*.so | head -1)"
fi
# One core: main.dol. A core from an older lift (no Direct GX hooks) is refused.
if command -v nm >/dev/null; then
  SYMS="$(nm -D --defined-only "$CORE")"
  for s in nimbus_gx_stream; do
    printf '%s\n' "$SYMS" | grep -w "$s" >/dev/null || { echo "run: $CORE is an older lift (no $s); remove $WORK/ppc and run scripts/make_core.sh" >&2; exit 1; }
  done
fi

if [ -z "${EOP_LIB:-}" ]; then
  # the newest downloaded release first (version order: 0.1.10 after 0.1.9)
  for c in $(ls -d "$WORK"/eye-of-providence-*-linux-x86_64 2>/dev/null | sort -rV | sed 's|$|/lib/libsagas_live_graphics.so|') \
           "$WORK/eye-of-providence/build/renderer/base/native/sagas/libsagas_live_graphics.so" \
           "$HOME/eye-of-providence-public/build/renderer/base/native/sagas/libsagas_live_graphics.so"; do
    [ -f "$c" ] && { EOP_LIB="$c"; break; }
  done
fi
[ -n "${EOP_LIB:-}" ] && [ -f "$EOP_LIB" ] || { echo "run: Eye of Providence is required: run scripts/setup.sh or set EOP_LIB" >&2; exit 1; }

# --idle: the SDK idle loop in SelectThread (lwz r0,-25304(r13); cmplwi r0,0; beq itself), named by the game's own
# symbols (GCNemo.elf on its disc); the host checks these words against the DOL before using them.
IDLE=(--idle 0x80077D40:-25304)
# --rel-image: a REL module at the address the game links it, when make_core.sh lifted any (none on this disc)
# The performance overlay is on by default, as the launcher sets it (launcher.py: the rows of
# eop/user/performance.ini); a start from here writes the same rows when there are none yet.
if [ ! -f "$WORK/eop/user/performance.ini" ]; then
  mkdir -p "$WORK/eop/user"
  printf '%s=1\n' fps speed maximum load frametime vi resolution > "$WORK/eop/user/performance.ini"
fi
REL_IMAGES=()
[ -f "$WORK/rel-images.txt" ] && while read -r spec; do REL_IMAGES+=(--rel-image "$spec"); done < "$WORK/rel-images.txt"
exec "$HOST" --core "$CORE" "${REL_IMAGES[@]}" "${IDLE[@]}" \
  --disc "$DISC" --eop "$EOP_LIB" \
  --eop-dir "$WORK/eop" --save-dir "$WORK/saves" "$@"
