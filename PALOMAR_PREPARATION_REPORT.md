# Palomar preparation and correction report

Date: 3 September 2026 (UTC)

## Current correction

The second Palomar mechanical run, on commit
`fe4fd113754b2e2fac9468e9523f75d2cc0b2dcb`, built the project but Comparator
reported that the exported Challenge and Solution statements did not match for
`SharpIntermediateSubgroupBounds.primePower_interval_bound_optimal`.

The displayed Lean source statements were mathematically and textually the
same. The original declaration, however, uses `Fintype.card` through a local
`Fintype (Set.Ici H)` instance. Comparator compares kernel exports, including
such elaborated instance terms, rather than only the printed proposition. The
Challenge copy had a separately elaborated local instance, so the two exported
constants differed.

This correction leaves every substantive theorem and proof under
`SharpIntermediateSubgroupBounds/` unchanged. It introduces five thin proved
adapters under `SharpIntermediateSubgroupBounds.Palomar` whose statements use
`Nat.card` instead of `Fintype.card`. On finite types these cardinalities are
standardly equal. The prime-power theorem is adapted, together with the four
remaining selected elementary-abelian statements that had the same local
instance pattern, so Comparator does not merely stop at the next analogous
mismatch.

Changed for this correction:

- `Challenge.lean`: the five fragile targets are isolated, instance-free
  `Nat.card` statements in the `Palomar` namespace;
- `Solution.lean`: proves the five adapters directly from the unchanged
  manuscript-facing declarations;
- `comparator.json` and `formalization.yaml`: point to the five adapter names
  and document their exact relationship to the source theorems;
- `Axioms.lean`: imports `Solution` and audits the five adapters as well;
- `scripts/check.sh` and `scripts/palomar_static_check.py`: check that the
  Solution has no holes and that Challenge/Solution adapter signatures agree
  textually;
- `.github/workflows/lean.yml`: runs the full pinned Comparator and NanoDa
  replay after the ordinary Lean checks;
- `scripts/verify-comparator.sh` and `scripts/landrun-wrapper.sh`: reproduce the
  verification-tool revisions used by the failed Palomar run;
- documentation and `.gitignore`: describe and ignore the local verification
  cache.

The manuscript source and PDF are unchanged by this Comparator correction.

## Earlier dependency correction

The first Palomar mechanical run rejected Mathlib commit
`0df444a360eaa60ab8c11dca51a86af692955474` because it was not in canonical
`master` ancestry. That commit changed only Mathlib's `lean-toolchain` from
Lean 4.33.0 to 4.33.1. The repository was repinned to its canonical parent
`db584cd6d46c92f209a44c0f1c829460d327499d` and Lean 4.33.0 without changing
any mathematical declaration or proof.

## Verification gates before resubmission

The local command

```text
lake update
bash scripts/check.sh
```

must finish with

```text
Lean certification and Palomar packaging checks passed.
```

After the correction is committed and pushed, the GitHub workflow
**Lean, Comparator, and NanoDa checks** must be green. Its last step executes
Comparator and NanoDa with the same pinned tool revisions used by Palomar's
second mechanical run. A third Palomar submission should not be made unless
that exact-commit workflow succeeds.

No Palomar registration is claimed by this report.
