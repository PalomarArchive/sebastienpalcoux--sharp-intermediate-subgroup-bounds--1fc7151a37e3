# Certification manifest

This manifest records the correspondence between the mathematical results in
`manuscript/sharp_intermediate_subgroup_bounds_certified.tex` and the Lean 4
declarations that certify them.  Every declaration named below is imported by
the root module `SharpIntermediateSubgroupBounds.lean` and is included in the
kernel-axiom audit in `Axioms.lean`.

## Reproducibility and trust boundary

- Lean is pinned to `v4.33.0` by `lean-toolchain`.
- Mathlib is pinned to commit
  `db584cd6d46c92f209a44c0f1c829460d327499d` by both `lakefile.lean` and
  `lake-manifest.json`.
- `bash scripts/check.sh` rejects `sorry`, `admit`, and project-defined
  `axiom` declarations in the substantive development and `Solution.lean`,
  builds all three targets, and runs the axiom audit.
- The accepted logical footprint is Mathlib's standard `propext`,
  `Classical.choice`, and `Quot.sound` (individual declarations may use only a
  subset).

The certificate covers every new mathematical result proved in the manuscript.
It intentionally does not certify cited background theorems, bibliography,
historical attribution, priority or novelty claims, prose descriptions of a
proof's style, or claims about the current status of open problems.

## Palomar Comparator adapters

The substantive manuscript-facing declarations remain unchanged. For five
Comparator targets whose original types contain `Fintype.card` under local
instances, `Solution.lean` proves namespaced adapters using `Nat.card`:

- `Palomar.primePower_interval_bound_optimal`;
- `Palomar.manuscript_elementaryAbelian_displayed_ratio_tendsto_sharpConstant`;
- `Palomar.manuscript_elementaryAbelian_interval_div_finiteUQ_tendsto_one`;
- `Palomar.manuscript_sharpConstant_le_of_positive_elementaryAbelian_bound`;
- `Palomar.manuscript_no_subquarter_positive_elementaryAbelian_rpow_bound`.

Each follows immediately from the corresponding declaration listed in the
crosswalk below by the standard equality between `Nat.card` and
`Fintype.card` on a finite type. The adapters eliminate non-mathematical local
instance terms from the exported statement telescope. They neither weaken nor
strengthen the manuscript claims. `Axioms.lean` audits both the original
results and these five adapters.

## Manuscript-to-Lean crosswalk

All names below lie in the namespace `SharpIntermediateSubgroupBounds`.

| Manuscript result | Principal Lean declaration(s) | Exact formal content |
|---|---|---|
| Closed versus strict interval count (Introduction) | `strictIntermediate_card_add_two`, `strictIntermediate_card_eq_sub_two` | For `H < ⊤`, the closed interval is equivalent to its strict interior plus two distinct endpoints. |
| Elementary generating-set estimate | `elementary_interval_bound_all`, `elementary_interval_bound_rpow_all` | The bound holds for every finite inclusion, including index one, in both natural-log-floor and literal real-power notation. |
| Theorem 1.1, finite bound | `finiteU_and_sharp_leastPrime`, `finiteU_bound` | With `p = minFac [G:H]`, the interval cardinal is at most the exact rational finite sum `finiteUQ`. |
| Formula for `U_p(n)` | `finiteUQ`, `ratCast_finiteUQ_eq_finiteThetaSum`, `exp_log_band_term`, `natFloor_indexLog` | The rational expression `n^r /(gamma_{p,r} p^{r^2})` is identified with the displayed logarithmic/exponential sum through `⌊log_p n⌋`. |
| Theorem 1.1, strict sharp bound | `interval_card_lt_leastPrime_rpow`, `interval_card_lt_sharpConstant`, `sharpScale_eq_rpow` | Literal `c(p) n^((log_p n)/4)` inequality for the least prime divisor. |
| Theorem 1.1, sharp witness and first limit | `manuscript_elementaryAbelian_interval_card_eq`, `manuscript_elementaryAbelian_bottom_index`, `manuscript_elementaryAbelian_bottom_index_minFac`, `manuscript_elementaryAbelian_indexLog_rpow_eq`, `manuscript_elementaryAbelian_displayed_ratio_tendsto_sharpConstant` | The bottom interval in the positive even-rank elementary-abelian family has displayed index, least prime divisor `p`, and exact displayed normalized ratio tending to `c(p)`. |
| Theorem 1.1, finite-envelope ratio | `manuscript_primePowerU_eq_ratCast_finiteUQ`, `manuscript_elementaryAbelian_interval_div_finiteUQ_tendsto_one` | The witness interval divided by the manuscript's exact finite sum tends to one. |
| Optimality of the constant | `manuscript_sharpConstant_le_of_positive_elementaryAbelian_bound` | Any uniform constant on the positive-rank (`index > 1`) elementary-abelian intervals is at least `c(p)`. |
| Optimality of exponent `1/4` | `manuscript_no_subquarter_positive_elementaryAbelian_rpow_bound` | For every `alpha < 1/4` and fixed `C`, the proposed real-power bound fails at some positive-rank witness. |
| Corollary 1.2 | `interval_card_lt_universal_rpow`, `interval_card_lt_universal_decimal` | The universal base-two sharp bound and the rational coefficient `7.371968802`. |
| Exact digits for `c(2)` | `sharpConstant_two_decimal_enclosure` | `7.371968801461 < c(2) < 7.371968801462`, proved by exact rational estimates. |
| Theorem 1.3 | `bandwise_moment`, `bandwise_moment_nat` | The bandwise moment inequality, with the least-prime choice and the more general uniform base `2 ≤ q ≤ minFac n`. |
| Theorem 1.4 | `primePower_interval_bound_optimal` | Pointwise upper bound for every finite inclusion of index `p^a`, together with an elementary-abelian equality witness. |
| Normal-quotient equality in Theorem 1.4 | `normal_elementaryAbelian_quotient_interval_card_eq`, `manuscript_normal_elementaryAbelian_quotient_interval_card_eq` | A normal inclusion with elementary-abelian quotient has the exact Gaussian total. |
| Lemma 2.1 | `minFac_le_relIndex_of_lt` | Every strict subgroup step above `H` has relative index at least the least prime divisor of `[G:H]`. |
| Lemma 2.2 | `BranchingTree.leaf_product_bound`, `BranchingTree.leaf_product_bound_sameUniverse` | The manuscript's finite rooted tree is encoded as a dependent fixed-depth branching tree; the theorem gives the same path-product lower bound. |
| Representative independence for nonnormal cosets | `generatedFrom_mul_right`, `generatedFrom_cosetRep_raw` | Replacing representatives by right `H`-multiples leaves relative generation unchanged. |
| Proposition 2.3 | `CosetTuple`, `CosetRelGen`, `relative_escape_coset_band` | Literal tuples in the left-coset set `K/H`; no normality hypothesis is used. |
| Exact raw/coset conversion behind Proposition 2.3 | `rawRelGenEquivCosetRelGenProd`, `rawRelGen_card_eq_cardH_pow_mul_cosetRelGen_card` | Raw generating tuples are equivalent to a generating coset tuple plus one freely chosen `H`-factor per coordinate, hence have exactly `|H|^r` representatives. |
| Remark 2.4 | `addClosure_eq_top_iff_linearIndependent_fin_zmod`, `generatingFramesEquivOrderedBasesFinZMod`, `manuscript_rawRelGenEquivGeneratingFrames`, `manuscript_cosetRelGen_elementaryAbelian_card_cast_eq_gammaR` | Literal bottom/top coset-generating tuples in the elementary-abelian rank-`r` group are identified with generating frames, hence with ordered bases, and have cardinal `gamma_{p,r} p^{r^2}`. |
| Corollary 3.1, band bound | `band_card_bound`, `band_card_bound_nat`, `exp_log_band_term` | Exact rational and literal logarithmic forms of the band estimate. |
| Corollary 3.1, layer bound | `layer_card_bound`, `layer_card_moment`, `layer_card_bound_nat` | The literal division bound for `q^r ≤ m < q^(r+1)`, plus denominator-cleared forms. |
| Bands form the asserted partition | `intermediate_unique_band`, `band_zero_eq_bottom`, `band_zero_card_eq_one` | Every intermediate subgroup lies in a unique band through `floor(log_q n)` and the zeroth band is the singleton `{H}`. |
| Lemma 3.2 | `shiftedTheta_le`, `shiftedTheta_eq_iff`, `shiftedTheta_lt_of_not_integer` | The shifted theta sum is maximized exactly at integer shifts. |
| Strict finite theta comparison | `finiteThetaSum_lt`, `gammaR_inv_lt_eulerC` | Supplies the strict second inequality in Theorem 1.1. |
| Proposition 4.1 | `gaussian_even_rank_asymptotic` | Full-constant asymptotic for the total number of subspaces in even rank. |
| Gaussian product and pointwise limits used in Proposition 4.1 | `qBinom_cast_real_eq_gammaR`, `qBinom_symm`, `normalizedGaussianCentered_eq`, `normalizedGaussianCentered_tendsto` | Symmetry-folded centered formula and limit: integer displacement is represented by `j.natAbs`, with `qBinom_symm` identifying the negative displacement in the manuscript's signed zero-extension. |
| Sharp Gaussian majorant | `normalizedGaussianCentered_le_eulerC` | The symmetry-folded equivalent of the displayed `C_p p^{-j^2}` dominated-convergence majorant. |
| Finite-envelope asymptotic and ratio | `primePowerU_even_rank_asymptotic`, `gaussian_total_div_primePowerU_tendsto_one` | Both normalized sequences tend to `c(p)`, and their quotient tends to one. |
| Odd-rank remark | `gaussian_odd_rank_rpow_asymptotic`, `oddGaussianConstant_lt_sharpConstant` | The half-shifted limiting constant and its strict inequality from the even-rank constant. |
| Proposition 5.1 | `pGroup_primePowerLayer_card_le`, `primePowerLayer_card_subgroup` | Gaussian layer bound for a subgroup interval in a finite `p`-group. |
| Proposition 5.2 | `primePowerLayer_card_le` | Gaussian layer bound for an arbitrary finite inclusion of prime-power index. |
| Equality in every elementary-abelian layer | `elementaryAbelian_primePowerLayer_card_eq_qBinom`, `primePower_layer_bound_optimal`, `manuscript_elementaryAbelian_fixed_layer_eq` | Exact equality at each fixed codimension/index layer. |
| Product witnesses `H_0 × 1 ≤ H_0 × E` | `productTopBotQuotientEquiv`, `product_elementaryAbelian_family`, `product_elementaryAbelian_even_family` | Exact quotient, index, and interval cardinal for the fixed-factor family. |
| Concluding system-of-imprimitivity consequence | `IsSystemOfImprimitivity`, `pointedBlock_systemOfImprimitivityEquiv`, `systemOfImprimitivity_card_eq_interval_card`, `systemOfImprimitivity_card_lt_universal_all_degrees` | Genuine invariant partitions are equivalent to pointed blocks and hence to subgroups above a point stabilizer; the universal estimate holds in every finite degree. |

## The prime-power extremal function

The informal notation `F(p^a)` takes a supremum over finite groups of
arbitrary underlying types, which is inconvenient as a single universe-sized
Lean set.  The declaration `primePower_interval_bound_optimal` certifies the
logically equivalent and more informative formulation:

1. for every finite group in every universe and every inclusion of index
   `p^a`, the Gaussian total is an upper bound; and
2. one explicit elementary-abelian inclusion attains that total.

Together these two clauses are exactly the asserted value of `F(p^a)`.

## Analytic definitions

The finite Euler products are `gammaQ` over `ℚ` and `gammaR` over `ℝ`;
`ratCast_gammaQ_eq_gammaR` identifies them.  The infinite Euler factor, theta
sum, and sharp constant are respectively `eulerC`, `gaussianTheta`, and
`sharpConstant`.  Their convergence and positivity are proved in `Theta.lean`.
The decimal enclosure in `Decimal.lean` is theorem-proved from rational tail
bounds; it is not a floating-point computation trusted by the certificate.
