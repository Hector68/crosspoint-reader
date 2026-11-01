#!/bin/sh
# Re-apply the "Anki cards" work onto a newer upstream checkout of
# crosspoint-reader.  Run from the repository root (the folder that contains
# src/ and platformio.ini):
#
#   git fetch && git checkout <newer-upstream>
#   scripts/apply_anki_patch.sh
#   .venv/bin/pio run -e simulator
#
# To undo it again:
#   git apply --binary -R patches/anki-cards.patch
#
# NOTE: the one-line host-build fix lives in the *sibling* repository
# (crosspoint-simulator/src/esp_sntp.h: it needs #include <sys/time.h>), so
# re-apply that by hand if the simulator stops building after a pull.
set -e
cd "$(dirname "$0")/.."

if ! git apply --check --binary patches/anki-cards.patch 2>/dev/null; then
  echo "The patch does not apply cleanly (upstream moved the touched files)."
  echo "New files can be copied as-is; re-make the small edits described in"
  echo "docs/anki-cards.md, section 'Firmware changes / how to re-apply'."
  exit 1
fi

git apply --binary patches/anki-cards.patch
echo "OK: Anki cards support applied."
echo "Next: .venv/bin/pio run -e simulator   (then -t run_simulator)"
