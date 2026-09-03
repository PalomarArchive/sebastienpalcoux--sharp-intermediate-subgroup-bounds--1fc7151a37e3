# Palomar preparation report

Date: 3 September 2026 (UTC)

## Result

The original complete Lean-certification package has been converted to the
ordinary root-level Palomar layout without changing the substantive Lean proof
sources. The manuscript was changed only in its machine-environment line.

Added:

- `Challenge.lean` — 214 lines, 8,115 bytes, nine advertised declarations;
- `Solution.lean` — imports the complete proved development;
- `comparator.json` — names the nine declarations and only the three standard
  permitted axioms;
- `formalization.yaml` — v0.4 metadata with sources, classifications,
  AI provenance, review status, fidelity qualifications, and a nine-row
  alignment table;
- `LICENSE` — Apache-2.0;
- `.github/workflows/lean.yml` — public Lean and packaging CI;
- `.gitignore`, `PALOMAR_SUBMISSION.md`, and a static packaging checker.

Modified only for packaging:

- `lakefile.lean` — adds Challenge and Solution as default targets;
- `scripts/check.sh` — adds the static Palomar check and builds all targets;
- `README.md` — documents the Palomar surface and trust boundary;
- `certification/VERIFICATION.md` — records this packaging revision without
  claiming a new Lean or Palomar verification.

## Preservation and compatibility check

The following substantive proof files are byte-for-byte unchanged from the
uploaded revised certification ZIP:

- all files under `SharpIntermediateSubgroupBounds/`;
- `SharpIntermediateSubgroupBounds.lean`;
- `Axioms.lean`.

Palomar's first mechanical run rejected Mathlib commit
`0df444a360eaa60ab8c11dca51a86af692955474` because it is not in the canonical
`master` ancestry. That commit changed only Mathlib's `lean-toolchain` from
Lean 4.33.0 to 4.33.1. The submission was therefore repinned to its canonical
parent `db584cd6d46c92f209a44c0f1c829460d327499d` and Lean 4.33.0. The root
manifest, environment documentation, and the corresponding line in the
manuscript were updated consistently; no mathematical Lean declaration or
proof was changed.

## Statement check

For every theorem named in `comparator.json`, the declaration from
`Challenge.lean` was extracted up to its proof and compared with the
corresponding proved declaration in the substantive source. All nine matched
exactly after normalization of whitespace. Every selected proved theorem is
also present in the existing `Axioms.lean` audit.

## Static checks completed

- exactly one Lake file and one conventional root licence;
- all conventional Palomar root files present;
- Challenge below both hard limits and the preferred review threshold;
- Challenge imports only the pinned canonical `Mathlib` root;
- valid JSON Comparator configuration, unique theorem names, standard axiom
  set;
- parsable `formalization.yaml` v0.4 with no template placeholders;
- source-based provenance contract satisfied;
- the metadata alignment table covers exactly the compared declarations;
- repository size far below Palomar's limit.

## Still requiring the public commit

The Palomar Comparator, Lean export replay, NanoDa replay, official metadata
validator, dependency-policy checks, and editorial review have not run in this
preparation environment. Palomar launches them against the exact public GitHub
commit submitted through its form. The GitHub workflow supplied here provides
an earlier full Lean build and axiom-audit check after the repository is
pushed.

## Licence notice

The prepared snapshot uses Apache-2.0. Publishing it licenses the included Lean
sources and manuscript files under those terms. This should be treated as a
conscious publication decision, not merely a technical placeholder.
