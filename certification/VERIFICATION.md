# Verification record

Lean verification date: 2026-09-01 (UTC)

Manuscript/PDF revision check: 2026-09-03 (UTC)

## Pinned environment

- Lean: `leanprover/lean4:v4.33.1`
- Mathlib: `0df444a360eaa60ab8c11dca51a86af692955474`
- The exact dependency graph is recorded in `lake-manifest.json`.

## Lean verification

The repository-level command

```text
bash scripts/check.sh
```

was run with the pinned Lean toolchain available on `PATH` and returned exit
status 0.  The script performed all of the following checks on the packaged
source tree:

1. rejected every occurrence of `sorry`, `admit`, or a project-defined
   `axiom` in the Lean sources;
2. completed `lake build` successfully (`3157` build jobs); and
3. evaluated all declarations in `Axioms.lean` successfully.

`Axioms.lean` contains 88 manuscript-facing `#print axioms` checks.  Every
listed result has exactly the standard Mathlib/Lean footprint

```text
[propext, Classical.choice, Quot.sound]
```

and no additional axiom.  Build diagnostics are limited to non-failing style
and linter suggestions.

## Manuscript crosswalk

`CERTIFICATION.md` maps each new mathematical claim in the manuscript to its
Lean declaration, including the coset-packing argument, moment and layer
bounds, theta estimate, Gaussian asymptotics, optimality families, the exact
prime-power theorem, and the block-system consequence.  A final independent
quantifier/domain audit found no mismatch between the manuscript statements
and their Lean declarations.

## PDF verification

After the authorship metadata and AI-disclosure revision,
`latexmk -pdf -interaction=nonstopmode -halt-on-error` completed successfully.
The resulting PDF has 8 pages.  Its log contains no overfull box, underfull
box, undefined-reference, LaTeX, or package warning.  All eight rendered pages
were visually inspected for clipping, overlap, missing glyphs, and malformed
mathematics; no defect was found.  The Lean source files and theorem crosswalk
were unchanged by this manuscript-only revision.

## Palomar preparation added on 2026-09-03 (UTC)

The Palomar packaging revision added `Challenge.lean`, `Solution.lean`,
`comparator.json`, `formalization.yaml`, the root Apache-2.0 `LICENSE`, a public
GitHub workflow, and submission documentation.  It also extended
`lakefile.lean` so that the Challenge and Solution are default build targets.

The substantive proof sources under `SharpIntermediateSubgroupBounds/`, the
root proof module, `Axioms.lean`, `CERTIFICATION.md`, the pinned toolchain and
manifest, and both manuscript files are byte-for-byte unchanged from the
previously Lean-built package.  The nine Challenge theorem signatures were
compared mechanically with their proved source declarations after whitespace
normalization and matched exactly.  All nine proved declarations already occur
in `Axioms.lean`.

The Palomar-specific files have passed the included static packaging check.
They have not yet been run through Palomar's Comparator/NanoDa pipeline, because
that pipeline operates on a pushed public GitHub commit.  The historical Lean
build recorded above predates the deliberate `sorry` placeholders in
`Challenge.lean`; those placeholders are outside the substantive development
and are required for Comparator.  No Palomar registration is claimed by this
record.
