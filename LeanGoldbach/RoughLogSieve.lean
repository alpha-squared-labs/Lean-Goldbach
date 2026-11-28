/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.RoughLogArcs
import LeanGoldbach.GroupedMarkBounds

/-! The continuous densities and bounds supplied by marked divisors. -/

noncomputable section

open Finset MeasureTheory
open scoped BigOperators

namespace LeanGoldbach

variable {c : RoughLogCase}

/-- The ordinary-prime density. The last coordinate is changed to the product. -/
def roughLogDensity (x : Scale) (p : RoughLogParameters c) (part : RoughLogPart) (u : ℝ) : ℝ :=
  if 0 < u then
    ∑ d ∈ range 25,
      ∫ v : Fin d → ℝ,
        (let product := ∏ i, v i
         let last := u / product
         roughLogTupleWeight x p part true (Fin.snoc v last) *
           (roughPrimeWindow x last / (product * Real.log last)))
        ∂(Measure.pi (fun _ : Fin d => roughContinuousCoordinate x))
  else 0
/-- Exponential damping on the positive half-line, extended by zero elsewhere. -/
def dampedPositiveDensity (x : Scale) (u : ℝ) : ℝ :=
  if 0 < u then x.damping u else 0
/-- The positive-half-line damping density is nonnegative. -/
theorem dampedPositiveDensity_nonneg (x : Scale) (u : ℝ) : 0 ≤ dampedPositiveDensity x u := by
  unfold dampedPositiveDensity
  split_ifs
  · exact (Real.exp_pos _).le
  · exact le_rfl
/-- The positive-half-line damping density is bounded by one. -/
theorem dampedPositiveDensity_le_one (x : Scale) (u : ℝ) : dampedPositiveDensity x u ≤ 1 := by
  unfold dampedPositiveDensity
  split_ifs with hu
  · exact Real.exp_le_one_iff.mpr (div_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hu.le)
      (by linarith [x.two_le]))
  · exact zero_le_one
/-- The positive-half-line damping density is integrable on the real line. -/
theorem integrable_dampedPositiveDensity (x : Scale) : Integrable (dampedPositiveDensity x) := by
  have hX : 0 < x.X := by linarith [x.two_le]
  have hEq : dampedPositiveDensity x = (Set.Ioi (0 : ℝ)).indicator x.damping := by
    funext u
    by_cases hu : 0 < u <;> simp [dampedPositiveDensity, hu]
  rw [hEq, integrable_indicator_iff measurableSet_Ioi]
  exact (integrableOn_exp_mul_Ioi (a := -x.X⁻¹) (neg_lt_zero.mpr (inv_pos.mpr hX)) 0).congr_fun
    (fun u _ => by simp [Scale.damping, div_eq_mul_inv, mul_comm]) measurableSet_Ioi
/-- Two complementary positive damping factors give the constant exp(−n/X) on (0,n) and zero elsewhere. -/
theorem dampedPositiveDensity_mul_eq_indicator (x : Scale) (n : ℝ) :
    (fun u => dampedPositiveDensity x u * dampedPositiveDensity x (n - u)) =
      (Set.Ioo 0 n).indicator (fun _ => x.damping n) := by
  funext u
  by_cases h : u ∈ Set.Ioo 0 n
  · rw [Set.indicator_of_mem h, dampedPositiveDensity, dampedPositiveDensity,
      ite_eq_left h.1, ite_eq_left (sub_pos.mpr h.2), ← x.damping_add]
    congr 1
    ring
  · rw [Set.indicator_of_notMem h]
    by_cases hu : 0 < u
    · have hn : ¬ 0 < n - u := fun h' => h ⟨hu, sub_pos.mp h'⟩
      simp [dampedPositiveDensity, hu, hn]
    · simp [dampedPositiveDensity, hu]
/-- The complementary product of two positive-half-line damping densities is integrable. -/
theorem integrable_dampedPositiveDensity_mul (x : Scale) (n : ℝ) :
    Integrable (fun u => dampedPositiveDensity x u * dampedPositiveDensity x (n - u)) := by
  rw [dampedPositiveDensity_mul_eq_indicator]
  exact (integrable_indicator_iff measurableSet_Ioo).mpr
    (integrableOn_const (by rw [Real.volume_Ioo]; exact ENNReal.ofReal_ne_top))
/-- The convolution of the positive-half-line damping density with itself equals n exp(−n/X) for n ≥ 0. -/
theorem dampedPositiveDensity_convolution (x : Scale) {n : ℝ} (hn : 0 ≤ n) :
    (∫ u, dampedPositiveDensity x u * dampedPositiveDensity x (n - u)) = n * x.damping n := by
  rw [dampedPositiveDensity_mul_eq_indicator, integral_indicator measurableSet_Ioo,
    setIntegral_const, measureReal_def, Real.volume_Ioo, sub_zero, ENNReal.toReal_ofReal hn, smul_eq_mul]

/-- The lower-bound convolution in (DLV-E44) for \(h=0\). -/
def groupedCrossConvolution (x : Scale) (positive negative compensation : ℝ → ℝ) (n : ℝ) : ℝ :=
  ∫ u, dampedPositiveDensity x u * dampedPositiveDensity x (n - u) -
    positive u * positive (n - u) - negative u * negative (n - u) -
    2 * (compensation u * negative (n - u))
/-- Dominate a product of nonnegative densities by the product of their damping envelopes. -/
private theorem densityMul_le (x : Scale) {g h : ℝ → ℝ} {b c u v : ℝ}
    (hb : 0 ≤ b) (hg : 0 ≤ g u ∧ g u ≤ b * dampedPositiveDensity x u)
    (hh : 0 ≤ h v ∧ h v ≤ c * dampedPositiveDensity x v) :
    g u * h v ≤ (b * c) * (dampedPositiveDensity x u * dampedPositiveDensity x v) := by
  calc
    _ ≤ (b * dampedPositiveDensity x u) * (c * dampedPositiveDensity x v) :=
      mul_le_mul hg.2 hh.2 hh.1 (mul_nonneg hb (dampedPositiveDensity_nonneg x u))
    _ = _ := by ring
/-- The complementary product of measurable densities dominated by the damping envelopes is integrable. -/
private theorem integrable_densityMul (x : Scale) (n : ℝ) {g h : ℝ → ℝ} {b c : ℝ}
    (hb : 0 ≤ b) (hgM : Measurable g) (hhM : Measurable h)
    (hg : ∀ᵐ u ∂volume, 0 ≤ g u ∧ g u ≤ b * dampedPositiveDensity x u)
    (hh : ∀ᵐ v ∂volume, 0 ≤ h v ∧ h v ≤ c * dampedPositiveDensity x v) :
    Integrable (fun u => g u * h (n - u)) := by
  have hi := (integrable_dampedPositiveDensity_mul x n).const_mul (b * c)
  have hReflect := ((volume : Measure ℝ).measurePreserving_sub_left n).quasiMeasurePreserving
  refine hi.mono' (hgM.mul (hhM.comp (measurable_const.sub measurable_id))).aestronglyMeasurable ?_
  filter_upwards [hg, hReflect.ae hh] with u hgu hhu
  rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg hgu.1 hhu.1)]
  exact densityMul_le x hb hgu hhu

/-- Density bounds almost everywhere yield the \(h=0\) continuous loss in (DLV-E44). -/
theorem groupedCrossConvolution_lower_of_ae_densityBounds (x : Scale) {n : ℝ} (hn : 0 ≤ n)
    {positive negative compensation : ℝ → ℝ} {β κ D : ℝ}
    (hβ : 0 ≤ β) (hκ : 0 ≤ κ) (hD : 0 ≤ D)
    (hPositiveM : Measurable positive) (hNegativeM : Measurable negative)
    (hCompensationM : Measurable compensation)
    (hPositive : ∀ᵐ u ∂volume, 0 ≤ positive u ∧ positive u ≤ β * dampedPositiveDensity x u)
    (hNegative : ∀ᵐ u ∂volume, 0 ≤ negative u ∧ negative u ≤ κ * dampedPositiveDensity x u)
    (hCompensation : ∀ᵐ u ∂volume, 0 ≤ compensation u ∧ compensation u ≤ D * dampedPositiveDensity x u) :
    (1 - β ^ 2 - κ ^ 2 - 2 * D * κ) * (n * x.damping n) ≤
      groupedCrossConvolution x positive negative compensation n := by
  have hBase := integrable_dampedPositiveDensity_mul x n
  have hPP := integrable_densityMul x n hβ hPositiveM hPositiveM hPositive hPositive
  have hNN := integrable_densityMul x n hκ hNegativeM hNegativeM hNegative hNegative
  have hCN := integrable_densityMul x n hD hCompensationM hNegativeM hCompensation hNegative
  have hReflect := ((volume : Measure ℝ).measurePreserving_sub_left n).quasiMeasurePreserving
  calc
    _ = ∫ u, (1 - β ^ 2 - κ ^ 2 - 2 * D * κ) *
        (dampedPositiveDensity x u * dampedPositiveDensity x (n - u)) := by
      rw [integral_const_mul, dampedPositiveDensity_convolution x hn]
    _ ≤ _ := by
      refine integral_mono_ae (hBase.const_mul _) (((hBase.sub hPP).sub hNN).sub (hCN.const_mul 2)) ?_
      filter_upwards [hPositive, hNegative, hCompensation, hReflect.ae hPositive, hReflect.ae hNegative]
        with u hp hn hc hp' hn'
      have hpp := densityMul_le x hβ hp hp'
      have hnn := densityMul_le x hκ hn hn'
      have hcn := densityMul_le x hD hc hn'
      change _ ≤ dampedPositiveDensity x u * dampedPositiveDensity x (n - u) -
        positive u * positive (n - u) - negative u * negative (n - u) -
        2 * (compensation u * negative (n - u))
      linarith only [hpp, hnn, hcn]

/-- Pointwise density bounds yield the same continuous loss. -/
theorem groupedCrossConvolution_lower_of_densityBounds (x : Scale) {n : ℝ} (hn : 0 ≤ n)
    {positive negative compensation : ℝ → ℝ} {β κ D : ℝ}
    (hβ : 0 ≤ β) (hκ : 0 ≤ κ) (hD : 0 ≤ D)
    (hPositiveM : Measurable positive) (hNegativeM : Measurable negative)
    (hCompensationM : Measurable compensation)
    (hPositive : ∀ u, 0 ≤ positive u ∧ positive u ≤ β * dampedPositiveDensity x u)
    (hNegative : ∀ u, 0 ≤ negative u ∧ negative u ≤ κ * dampedPositiveDensity x u)
    (hCompensation : ∀ u, 0 ≤ compensation u ∧ compensation u ≤ D * dampedPositiveDensity x u) :
    (1 - β ^ 2 - κ ^ 2 - 2 * D * κ) * (n * x.damping n) ≤
      groupedCrossConvolution x positive negative compensation n :=
  groupedCrossConvolution_lower_of_ae_densityBounds x hn hβ hκ hD
    hPositiveM hNegativeM hCompensationM (Filter.Eventually.of_forall hPositive)
    (Filter.Eventually.of_forall hNegative) (Filter.Eventually.of_forall hCompensation)
/-- Continuous signed convolution obtained from the positive and negative rough logarithmic densities. -/
def roughSignedConvolution (x : Scale) (p : RoughLogParameters c) (n : ℝ) : ℝ :=
  let a := fun u => dampedPositiveDensity x u - roughLogDensity x p .positive u
  let w := roughLogDensity x p .negative
  ∫ u : ℝ, a u * a (n - u) - w u * w (n - u)
/-- Sieve exponent for the remaining cofactor, with a strict margin below the three available cutoffs. -/
def cofactorSieveExponent (s u t v : ℝ) : ℝ :=
  (199 / 200) * min u (min v ((1 - s - t) / 2))

/-- The strict bounds needed for the remainder and for the two rough cofactors. -/
theorem cofactorSieveExponent_bounds {s u t v : ℝ} (hu : 0 < u) (hv : 0 < v)
    (h : s + t < 1) :
    0 < cofactorSieveExponent s u t v ∧
      cofactorSieveExponent s u t v < u ∧ cofactorSieveExponent s u t v < v ∧
        2 * cofactorSieveExponent s u t v < 1 - s - t := by
  let m := min u (min v ((1 - s - t) / 2))
  have hm : 0 < m := lt_min hu (lt_min hv (by linarith))
  have hlevel : cofactorSieveExponent s u t v < m :=
    mul_lt_of_lt_one_left hm (by norm_num)
  have hm₁ : m ≤ u := min_le_left _ _
  have hm₂ : m ≤ v := (min_le_right _ _).trans (min_le_left _ _)
  have hm₃ : m ≤ (1 - s - t) / 2 := (min_le_right _ _).trans (min_le_right _ _)
  exact ⟨mul_pos (by norm_num) hm, hlevel.trans_le hm₁, hlevel.trans_le hm₂, by linarith⟩

/-- A prime away from the marking modulus forbids one or two residue classes in the remaining
progression. -/
theorem cofactorSieve_forbiddenResidues (n p : ℕ) [Fact p.Prime] (a b : ZMod p) (hb : b ≠ 0) :
    ((Finset.univ : Finset (ZMod p)).filter
        (fun k => a + b * k = 0 ∨ a + b * k = (n : ZMod p))).card =
      if p ∣ n then 1 else 2 := by
  classical
  let e : ZMod p ≃ ZMod p :=
    { toFun := fun k => a + b * k
      invFun := fun r => (r - a) / b
      left_inv := by
        intro k
        dsimp
        field_simp [hb]
        ring
      right_inv := by
        intro r
        dsimp
        field_simp [hb]
        ring }
  let bad : Finset (ZMod p) := {0, (n : ZMod p)}
  have heq :
      ((Finset.univ : Finset (ZMod p)).filter
        (fun k => a + b * k = 0 ∨ a + b * k = (n : ZMod p))) = bad.map e.symm.toEmbedding := by
    ext k
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_map, Equiv.toEmbedding_apply,
      Equiv.symm_apply_eq]
    simp [bad, e]
  rw [heq, Finset.card_map]
  by_cases hn : p ∣ n
  · have hzero := (ZMod.natCast_eq_zero_iff n p).mpr hn
    simp [bad, hzero, hn]
  · have hn' : (n : ZMod p) ≠ 0 := fun h => hn ((ZMod.natCast_eq_zero_iff n p).mp h)
    simp [bad, hn, hn'.symm]

/- Archived historical estimate. /-- The continuous part of the signed main term, including the small-coordinate end ranges. -/
theorem roughSignedConvolution_lower (p : RoughLogParameters c) (ε : ℝ) (hε : 0 < ε) :
    ∃ X₀ : ℝ, 2 ≤ X₀ ∧ ∀ (x : Scale) (N : ℕ), X₀ ≤ x.X → x.X < (N : ℝ) → (N : ℝ) ≤ 2 * x.X →
      (1 - 2 * c.positiveDensityBound - c.negativeDensityBound ^ 2 - ε) * (N * x.damping N) ≤
        roughSignedConvolution x p N := by
  sorry -/

/- Archived historical estimate. /-- The marked upper sieve for the adverse discrete coefficient, equations (6)–(10). -/
theorem roughLog_positiveSquare_bound (p : RoughLogParameters c) (ε : ℝ) (hε : 0 < ε) :
    ∃ X₀ : ℝ, 2 ≤ X₀ ∧ ∀ (x : Scale) (N : ℕ), X₀ ≤ x.X → x.X < (N : ℝ) → (N : ℝ) ≤ 2 * x.X →
      Even N →
      (coefficient (fun α => roughLogSum x p .positive α ^ 2) N).re ≤
        (c.sieveBound + ε) * (N * x.damping N * singularSeries N) := by
  sorry -/

end LeanGoldbach
