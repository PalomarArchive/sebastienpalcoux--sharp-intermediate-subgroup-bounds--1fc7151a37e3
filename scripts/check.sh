#!/usr/bin/env bash
set -euo pipefail

project_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
cd "$project_root"

python3 scripts/palomar_static_check.py

if rg -n --glob '*.lean' '(^|[^A-Za-z])(sorry|admit)([^A-Za-z]|$)|^[[:space:]]*axiom[[:space:]]' \
    SharpIntermediateSubgroupBounds SharpIntermediateSubgroupBounds.lean Solution.lean Axioms.lean; then
  echo 'forbidden proof hole or project-defined axiom found in the substantive development' >&2
  exit 1
fi

# All three default targets are built: the substantive proof development, the
# deliberately incomplete Challenge statement surface, and the proved Solution
# wrappers. The Challenge holes are expected and are checked by Comparator
# against the proved Solution during Palomar verification.
lake build
lake env lean Axioms.lean

echo 'Lean certification and Palomar packaging checks passed.'
