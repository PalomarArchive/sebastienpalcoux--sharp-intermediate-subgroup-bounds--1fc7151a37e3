import Mathlib

/-!
# Sharp bounds for intervals in finite subgroup lattices: advertised statements

This is the small statement surface submitted to the Palomar Registry.  The
proofs are deliberately replaced by `sorry` here.  `Solution.lean` imports the
substantive proof development, and Palomar's Comparator is intended to check
that each declaration listed in `comparator.json` has exactly the statement
shown below and is proved using only the permitted axioms.

For a subgroup `H` of a finite group `G`, `interval H` is the type of all
subgroups containing `H`.  The first theorem below is the bandwise packing
inequality from which the interval estimates are derived.  The remaining
statements record the exact finite envelope, the sharp least-prime bound, a
universal explicit decimal bound, the exact prime-power theorem, and the
asymptotic witnesses proving optimality of the constant and exponent.
-/

namespace SharpIntermediateSubgroupBounds

open scoped BigOperators Topology
open Filter Finset Real

noncomputable section

universe u

variable {G : Type u} [Group G] [Fintype G]

/-- The numerator of `∏_{j=1}^r (1 - p⁻ʲ)` after clearing powers of `p`. -/
def gammaNum (p r : ℕ) : ℕ :=
  ∏ j ∈ Finset.range r, (p ^ (j + 1) - 1)

/-- The common denominator of `∏_{j=1}^r (1 - p⁻ʲ)`. -/
def gammaDen (p r : ℕ) : ℕ :=
  p ^ (r * (r + 1) / 2)

/-- The finite Euler factor `γ_{p,r}`, represented exactly in `ℚ`. -/
def gammaQ (p r : ℕ) : ℚ :=
  (gammaNum p r : ℚ) / gammaDen p r

/-- All intermediate subgroups above `H`. -/
def interval (H : Subgroup G) : Type u :=
  {K : Subgroup G // H ≤ K}

/-- The `r`-th multiplicative band in base `q`. -/
def band (H : Subgroup G) (q r : ℕ) : Type u :=
  {K : Subgroup G // H ≤ K ∧ q ^ r ≤ H.relIndex K ∧
    H.relIndex K < q ^ (r + 1)}

instance intervalFintype (H : Subgroup G) : Fintype (interval H) := by
  letI : Finite (interval H) :=
    Finite.of_injective Subtype.val Subtype.val_injective
  exact Fintype.ofFinite _

instance bandFintype (H : Subgroup G) (q r : ℕ) : Fintype (band H q r) := by
  letI : Finite (band H q r) :=
    Finite.of_injective Subtype.val Subtype.val_injective
  exact Fintype.ofFinite _

/-- Exact finite sum appearing in the interval bound. -/
def finiteUQ (n q : ℕ) : ℚ :=
  ∑ r : Fin (Nat.log q n + 1),
    (n : ℚ) ^ (r : ℕ) /
      (gammaQ q (r : ℕ) * (q : ℚ) ^ ((r : ℕ) * (r : ℕ)))

/-- The finite Euler factor `γ_{p,r}`, represented in `ℝ`. -/
noncomputable def gammaR (p : ℝ) (r : ℕ) : ℝ :=
  ∏ j ∈ Finset.range r, (1 - p⁻¹ ^ (j + 1))

/-- The reciprocal Euler product occurring in the sharp constant. -/
noncomputable def eulerC (p : ℝ) : ℝ :=
  ∏' n : ℕ, (1 - p⁻¹ ^ (n + 1))⁻¹

/-- The Gaussian theta series in exponential normal form. -/
noncomputable def gaussianTheta (p : ℝ) : ℝ :=
  ∑' z : ℤ, Real.exp (-Real.log p * (z : ℝ) ^ 2)

/-- The sharp analytic constant `C_p Θ_p`. -/
noncomputable def sharpConstant (p : ℝ) : ℝ :=
  eulerC p * gaussianTheta p

/-- The real logarithm to the natural base `q`, specialized to natural
arguments. -/
def indexLog (q n : ℕ) : ℝ :=
  Real.log (n : ℝ) / Real.log (q : ℝ)

/-- The Gaussian binomial coefficient `n choose k` with parameter `q`. -/
def qBinom (q : ℕ) : ℕ → ℕ → ℕ
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | n + 1, k + 1 => qBinom q n k + q ^ (k + 1) * qBinom q n (k + 1)

/-- The total Gaussian sum. -/
def totalQBinom (q n : ℕ) : ℕ :=
  ∑ k : Fin (n + 1), qBinom q n k.val

/-- The standard elementary-abelian group of rank `n` over `ZMod p`. -/
abbrev ElementaryAbelianGroup (p n : ℕ) :=
  Multiplicative (Fin n → ZMod p)

/-- The closed subgroup interval above the trivial subgroup in the standard
 elementary-abelian group. -/
abbrev elementaryAbelianInterval (p n : ℕ) :=
  Set.Ici (⊥ : Subgroup (ElementaryAbelianGroup p n))

/-- For every band, the weighted `r`-th moment of relative indices is at most
`[G:H]^r`.  This is the structural packing estimate. -/
theorem bandwise_moment {H : Subgroup G} (hn : 1 < H.index)
    {q : ℕ} (hq : 1 < q) (hqp : q ≤ H.index.minFac) (r : ℕ) :
    gammaQ q r *
        (∑ K : band H q r, (H.relIndex K.1 : ℚ) ^ r) ≤
      (H.index : ℚ) ^ r := by
  sorry

/-- The exact finite envelope and the strict sharp bound using the least prime
 divisor of `[G:H]`. -/
theorem finiteU_and_sharp_leastPrime {H : Subgroup G} (hn : 1 < H.index) :
    ((Nat.card (interval H) : ℚ) ≤
        finiteUQ H.index H.index.minFac) ∧
      (Nat.card (interval H) : ℝ) <
        sharpConstant (H.index.minFac : ℝ) *
          (H.index : ℝ) ^
            (indexLog H.index.minFac H.index / 4) := by
  sorry

/-- Uniform base-two form with an explicit rational decimal coefficient. -/
theorem interval_card_lt_universal_decimal {H : Subgroup G} (hn : 1 < H.index) :
    (Nat.card (interval H) : ℝ) <
      ((3685984401 : ℝ) / 500000000) *
        (H.index : ℝ) ^ (indexLog 2 H.index / 4) := by
  sorry

/-- Certified twelve-decimal enclosure of the universal sharp constant. -/
theorem sharpConstant_two_decimal_enclosure :
    (7371968801461 : ℝ) / 10 ^ 12 < sharpConstant 2 ∧
      sharpConstant 2 < (3685984400731 : ℝ) / 500000000000 := by
  sorry

section PrimePower

noncomputable local instance subgroupIntervalFintype
    {G : Type*} [Group G] [Fintype G] (H : Subgroup G) : Fintype (Set.Ici H) :=
  Fintype.ofFinite (Set.Ici H)

/-- For index `p^a`, the total Gaussian sum is a universal upper bound, and the
 elementary-abelian example attains it exactly. -/
theorem primePower_interval_bound_optimal (p a : ℕ) [Fact p.Prime] :
    (∀ {G : Type*} [Group G] [Fintype G] (H : Subgroup G), H.index = p ^ a →
      Fintype.card (Set.Ici H) ≤ totalQBinom p a) ∧
    Fintype.card
        (Set.Ici (⊥ : Subgroup (Multiplicative (Fin a → ZMod p)))) =
      totalQBinom p a := by
  sorry

end PrimePower

section Sharpness

noncomputable local instance manuscriptSubgroupIntervalFintype
    {G : Type*} [Group G] [Fintype G] (H : Subgroup G) :
    Fintype (Set.Ici H) :=
  Fintype.ofFinite _

/-- The elementary-abelian displayed ratio tends to the Euler--theta constant,
 showing that the leading constant is attained asymptotically. -/
theorem manuscript_elementaryAbelian_displayed_ratio_tendsto_sharpConstant
    {p : ℕ} [Fact p.Prime] :
    Tendsto (fun a : ℕ ↦
      (Fintype.card (elementaryAbelianInterval p (2 * a)) : ℝ) /
        (((⊥ : Subgroup (ElementaryAbelianGroup p (2 * a))).index : ℝ) ^
          (indexLog p
            (⊥ : Subgroup (ElementaryAbelianGroup p (2 * a))).index / 4)))
      atTop (nhds (sharpConstant (p : ℝ))) := by
  sorry

/-- The elementary-abelian interval count asymptotically exhausts the exact
 finite rational envelope. -/
theorem manuscript_elementaryAbelian_interval_div_finiteUQ_tendsto_one
    {p : ℕ} [Fact p.Prime] :
    Tendsto (fun a : ℕ ↦
      (Fintype.card (elementaryAbelianInterval p (2 * a)) : ℝ) /
        (((finiteUQ
          (⊥ : Subgroup (ElementaryAbelianGroup p (2 * a))).index p : ℚ) : ℝ)))
      atTop (nhds 1) := by
  sorry

/-- No smaller constant can bound all positive-rank elementary-abelian
 witnesses after the sharp normalization. -/
theorem manuscript_sharpConstant_le_of_positive_elementaryAbelian_bound
    {p : ℕ} [Fact p.Prime] {C : ℝ}
    (hC : ∀ a : ℕ, 0 < a →
      (p : ℝ)⁻¹ ^ (a * a) *
        (Fintype.card (elementaryAbelianInterval p (2 * a)) : ℝ) ≤ C) :
    sharpConstant (p : ℝ) ≤ C := by
  sorry

/-- The exponent `1/4` cannot be decreased, even when restricted to positive
 ranks in the elementary-abelian witness family. -/
theorem manuscript_no_subquarter_positive_elementaryAbelian_rpow_bound
    {p : ℕ} [Fact p.Prime] {alpha C : ℝ} (halpha : alpha < 1 / 4) :
    ¬ ∀ a : ℕ, 0 < a →
      (Fintype.card (elementaryAbelianInterval p (2 * a)) : ℝ) ≤
        C * Real.rpow (p : ℝ) (4 * alpha * (a : ℝ) ^ 2) := by
  sorry

end Sharpness

end

end SharpIntermediateSubgroupBounds
