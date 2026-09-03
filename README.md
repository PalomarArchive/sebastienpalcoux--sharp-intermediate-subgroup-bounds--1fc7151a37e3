# Lean certification of *Sharp bounds for intervals in finite subgroup lattices*

This repository contains the substantive Lean 4 formalization accompanying
`manuscript/sharp_intermediate_subgroup_bounds_certified.tex` and a curated
statement surface prepared for submission to the Palomar Registry.

## Palomar statement surface

- `Challenge.lean` is the short, human-auditable statement file. Its nine
  advertised theorems deliberately end in `sorry`.
- `Solution.lean` imports the complete proved development and proves five
  thin `Nat.card` adapters in the namespace
  `SharpIntermediateSubgroupBounds.Palomar`. These adapters remove
  elaborator-specific local `Fintype` terms from exported theorem statements;
  they do not change the mathematical claims.
- `comparator.json` asks Comparator to match the nine Challenge declarations
  with their proved declarations and permits only `propext`, `Quot.sound`, and
  `Classical.choice`.
- `formalization.yaml` records mathematical scope, sources, authorship, AI
  involvement, review status, fidelity qualifications, and theorem alignment.
- `LICENSE` applies Apache-2.0 to the submitted repository snapshot.
- `PALOMAR_SUBMISSION.md` gives the exact GitHub and Palomar procedure prepared
  for `sebastienpalcoux/sharp-intermediate-subgroup-bounds`.

## Reproducible environment

- Lean: `v4.33.0` (pinned by `lean-toolchain`)
- Mathlib: commit `db584cd6d46c92f209a44c0f1c829460d327499d`
  (pinned by `lakefile.lean` and `lake-manifest.json`)

On a standard Lean installation, run:

```text
lake update
bash scripts/check.sh
```

The check script:

1. validates the Palomar packaging and metadata surface;
2. rejects `sorry`, `admit`, and project-defined axioms in the substantive
   development and in `Solution.lean` (the deliberate Challenge holes are
   excluded);
3. builds the substantive library, Challenge, and Solution targets; and
4. runs the kernel axiom audit in `Axioms.lean`.

The GitHub workflow `.github/workflows/lean.yml` runs this procedure and then
runs the pinned Palomar Comparator and NanoDa replay. A green workflow is
therefore required before another Palomar submission.

For an exact local reproduction of the Comparator/NanoDa stage, with Git, Go,
Rust, and Lean installed, run:

```text
bash scripts/verify-comparator.sh
```

This downloads the pinned verification tools into the ignored `.cache/`
directory. The ordinary local Lean check does not require this additional
step; GitHub Actions runs it automatically.

## Source organization

- `Basic.lean`: rational finite Euler products.
- `Tree.lean`: finite rooted-tree leaf-product inequality.
- `Escape.lean`: subgroup-index growth and the relative escape tree.
- `Packing.lean`: disjoint tuple packing, moment, band, layer, and finite-sum
  bounds.
- `Theta.lean`: Euler product, Poisson summation, and the sharp shifted-theta
  maximum.
- `QBinomial.lean`: Gaussian recurrence/product identities and finite-field
  subspace counts.
- `Gaussian.lean`: even/odd rank asymptotics and constant/exponent optimality.
- `PrimePower.lean`: exact prime-power layer and interval bounds.
- `GroupMain.lean`: the manuscript's main and universal bounds.
- `Manuscript.lean`: literal group-interval sharpness ratios and cross-module
  statement bridges.
- `Blocks.lean`: subgroup/block-system correspondence consequence.
- `Decimal.lean`: exact rational enclosure for the displayed decimal.
- `Axioms.lean`: kernel axiom audit for the exported certificate.

`CERTIFICATION.md` gives the full label-by-label manuscript crosswalk and
explains the exact reformulation used for the universe-sized supremum `F(p^a)`.

## Provenance and trust boundary

The accompanying manuscript states that it was generated in one shot by
GPT-5.6 Sol at Ultra effort in approximately 45 minutes. Sébastien Palcoux
supplied the prompt but did not modify or mathematically review the generated
mathematical content before this repository version. The Lean project was also
produced with AI assistance; the exact session-level model history for every
Lean file was not independently recorded and is disclosed as such in
`formalization.yaml`.

The mathematical certificate is checked by Lean's kernel. The expected axiom
footprint is limited to Mathlib's standard logical implementation axioms
(`propext`, `Quot.sound`, and `Classical.choice`, as applicable); no additional
axiom is introduced by the substantive project. This does not certify the
manuscript prose, informal-to-formal fidelity, bibliographic accuracy,
historical attribution, priority, novelty, or research significance. No human
mathematician has yet performed the independent mathematical review described
as absent in the manuscript and metadata.

## Palomar submission form

The current submission form is:

<https://submit.palomar-registry.org/>

Use the full immutable Git commit SHA, not `main`, a shortened hash, or a tag.
The repository must be public. See `PALOMAR_SUBMISSION.md` before submitting.
