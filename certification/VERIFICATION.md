# Verification record

Lean verification date: 2026-09-03 (UTC)

Manuscript/PDF revision check: 2026-09-03 (UTC)

## Pinned environment

- Lean: `leanprover/lean4:v4.33.0`
- Mathlib: `db584cd6d46c92f209a44c0f1c829460d327499d`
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
2. completed `lake build` successfully; and
3. evaluated all declarations in `Axioms.lean` successfully.

`Axioms.lean` contains 93 source- and Palomar-facing `#print axioms` checks.  Every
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

## Palomar preparation and Comparator correction on 2026-09-03 (UTC)

The repository was first adapted to Palomar's Challenge/Solution layout and
then repinned from a noncanonical Mathlib toolchain-only child commit to the
canonical Mathlib parent
`db584cd6d46c92f209a44c0f1c829460d327499d` with Lean 4.33.0. Neither change
altered a substantive mathematical declaration or proof.

A subsequent Palomar run exposed an export-level statement mismatch at
`primePower_interval_bound_optimal`. The printed statements agreed, but the
original `Fintype.card` formulation carried a separately elaborated local
instance in the Challenge environment. The correction adds five namespaced
`Nat.card` adapters in `Solution.lean`, each proved directly from its unchanged
manuscript-facing theorem. The four analogous elementary-abelian targets were
adapted proactively. The standard equality between `Nat.card` and
`Fintype.card` on finite types is the only mathematical bridge.

`Axioms.lean` now imports `Solution` and checks these five adapters in addition
to the original declarations. The GitHub workflow additionally runs the
pinned Palomar Comparator and NanoDa replay. Verification status is tied to the
exact Git commit and must be read from that commit's workflow result. The
presence of deliberate holes in `Challenge.lean` is expected; no such hole is
permitted in the substantive development or `Solution.lean`.

No Palomar registration is claimed by this record.
