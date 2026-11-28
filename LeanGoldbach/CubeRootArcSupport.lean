/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootMarkedArcBoxes

/-! Only boxes on which the coordinate estimates apply can contribute to the comparison. -/

noncomputable section

open Finset MeasureTheory Set Filter
open scoped ENNReal

namespace LeanGoldbach
/-- The discrete prime-power coordinate measure is supported strictly above the rough cutoff. -/
theorem ae_cutoff_lt_cubeRootDiscreteCoordinate (x : Scale) {cutoff : ℝ} (hY : 0 < cutoff)
    (q : ℕ) {j : ℕ} (hj : 0 < j) (g : ℕ) :
    ∀ᵐ u ∂cubeRootDiscreteCoordinate x cutoff q j g, cutoff < u := by
  rw [ae_iff]
  change cubeRootDiscreteCoordinate x cutoff q j g {u | ¬ cutoff < u} = 0
  rw [show {u : ℝ | ¬ cutoff < u} = Set.Iic cutoff from by ext u; exact not_lt,
    cubeRootDiscreteCoordinate, Measure.finsetSum_apply]
  apply Finset.sum_eq_zero
  intro a ha
  have ha' : a.Prime := (Finset.mem_filter.mp (Finset.mem_filter.mp ha).1).2
  by_cases h : ((a ^ j : ℕ) : ℝ) ≤ cutoff
  · have hPow : a ≤ a ^ j := by
      simpa only [pow_one] using pow_le_pow_right₀ ha'.one_lt.le (show 1 ≤ j from hj)
    rw [cubeRootEulerPrimePowerWeight_eq_zero_of_le hY ((Nat.cast_le.mpr hPow).trans h),
      ENNReal.ofReal_zero, zero_smul]
    simp
  · rw [Measure.smul_apply, Measure.dirac_apply' _ measurableSet_Iic,
      Set.indicator_of_notMem (show ((a ^ j : ℕ) : ℝ) ∉ Set.Iic cutoff from h), smul_zero]
/-- The continuous coordinate measure is supported strictly above its rough cutoff. -/
theorem ae_cutoff_lt_groupedContinuousCoordinate (x : Scale) {cutoff : ℝ} (hY : 0 < cutoff) :
    ∀ᵐ u ∂groupedContinuousCoordinate x cutoff, cutoff < u := by
  rw [ae_iff, show {u : ℝ | ¬ cutoff < u} = Set.Iic cutoff from by ext u; exact not_lt]
  unfold groupedContinuousCoordinate
  rw [withDensity_apply _ measurableSet_Iic]
  refine (lintegral_congr_ae ?_).trans lintegral_zero
  filter_upwards [ae_restrict_mem measurableSet_Iic] with u hu
  have h : u / cutoff ≤ 1 := (div_le_iff₀ hY).mpr (by simpa using (show u ≤ cutoff from hu))
  simp only [groupedPrimeWindow, Real.smoothTransition.zero_of_nonpos (sub_nonpos.mpr h),
    zero_div, ENNReal.ofReal_zero]
/-- Every mixed tuple coordinate is almost surely above its own cutoff. -/
theorem ae_cutoff_lt_cubeRootTupleMixedCoordinate (x : Scale) (q : ℕ) {k : ℕ}
    (cutoff : Fin k → ℝ) (j g : Fin k → ℕ) (J : Finset (Fin k)) (i : Fin k)
    (hY : 0 < cutoff i) (hj : 0 < j i) :
    ∀ᵐ u ∂cubeRootTupleMixedCoordinate x q cutoff j g J i, cutoff i < u := by
  unfold cubeRootTupleMixedCoordinate
  split_ifs
  · exact ae_cutoff_lt_groupedContinuousCoordinate x hY
  · simp
  · exact ae_cutoff_lt_cubeRootDiscreteCoordinate x hY _ hj _

/-- Require each dyadic scale to be at least four, twice each scale to stay below or at the product cutoff, and their product to be at most 2^k times that cutoff. -/
def cubeRootBoxScalesValid (x : Scale) {k : ℕ} (r : Fin k → ℕ) : Prop :=
  (∀ i, 4 ≤ (2 : ℝ) ^ r i ∧ 2 * (2 : ℝ) ^ r i ≤ x.X * x.log ^ 2) ∧
    cubeRootBoxScale r ≤ (2 : ℝ) ^ k * (x.X * x.log ^ 2)
/-- The logarithmic factor for an admissible scale X is at least one. -/
private theorem cubeRootScale_log_ge_one (x : Scale) : 1 ≤ x.log := by
  calc
    1 ≤ Real.log 4 := by
      rw [show (4 : ℝ) = 2 ^ (2 : ℕ) by norm_num, Real.log_pow]
      norm_num only [Nat.cast_ofNat]
      linarith only [Real.log_two_gt_d9]
    _ ≤ x.log := Real.log_le_log (by norm_num) (by linarith only [x.two_le])
/-- A nonzero dyadic-weighted tuple in the allowed product range yields an admissible vector of box scales. -/
theorem cubeRootBoxScalesValid_of_nonzero (x : Scale) {k : ℕ} (hk : 0 < k) (hx : 16 ≤ x.X)
    {r : Fin k → ℕ} {t : Fin k → ℝ} (ht : ∀ i, 8 < t i)
    (hD : cubeRootDyadicWeight r t ≠ 0) (hP : (∏ i, t i) ≤ x.X * x.log ^ 2)
    (hSingle : k = 1 → (∏ i, t i) ≤ Real.sqrt x.X) :
    cubeRootBoxScalesValid x r := by
  have hNonneg (i : Fin k) : 0 ≤ t i := by linarith only [ht i]
  have hOne (i : Fin k) : 1 ≤ t i := by linarith only [ht i]
  refine ⟨?_, (cubeRootDyadicWeight_product_range hD).1.trans
    (mul_le_mul_of_nonneg_left hP (by positivity))⟩
  intro i
  obtain ⟨hLo, hHi⟩ := cubeRootDyadicWeight_coordinate_range hD i
  refine ⟨by linarith only [ht i, hHi], ?_⟩
  by_cases hK : k = 1
  · have htI : t i ≤ ∏ j, t j := by
      rw [← Finset.mul_prod_erase Finset.univ t (Finset.mem_univ i)]
      exact le_mul_of_one_le_right (hNonneg i) (Finset.one_le_prod₀ fun j _ => hOne j)
    have hSqrt : 4 ≤ Real.sqrt x.X := Real.le_sqrt_of_sq_le (by linarith only [hx])
    have hX : 0 ≤ x.X := by linarith only [hx]
    have hScale : 4 * Real.sqrt x.X ≤ x.X := by
      calc
        _ ≤ Real.sqrt x.X * Real.sqrt x.X := mul_le_mul_of_nonneg_right hSqrt (Real.sqrt_nonneg _)
        _ = _ := Real.mul_self_sqrt hX
    calc
      _ ≤ 4 * t i := by linarith only [hLo]
      _ ≤ 4 * Real.sqrt x.X := mul_le_mul_of_nonneg_left (htI.trans (hSingle hK)) (by norm_num)
      _ ≤ x.X := hScale
      _ ≤ x.X * x.log ^ 2 := le_mul_of_one_le_right hX (one_le_pow₀ (cubeRootScale_log_ge_one x))
  · have hCard : 1 < Fintype.card (Fin k) := by rw [Fintype.card_fin]; omega
    obtain ⟨j, hj⟩ := Fintype.exists_ne_of_one_lt_card hCard i
    have hMem : j ∈ (Finset.univ : Finset (Fin k)).erase i := Finset.mem_erase.mpr ⟨hj, Finset.mem_univ _⟩
    have hPair : t i * t j ≤ ∏ l, t l := by
      rw [← Finset.mul_prod_erase Finset.univ t (Finset.mem_univ i),
        ← Finset.mul_prod_erase _ t hMem, ← mul_assoc]
      exact le_mul_of_one_le_right (mul_nonneg (hNonneg i) (hNonneg j))
        (Finset.one_le_prod₀ fun l _ => hOne l)
    calc
      _ ≤ 4 * t i := by linarith only [hLo]
      _ ≤ t i * t j := by
        rw [mul_comm 4]
        exact mul_le_mul_of_nonneg_left (by linarith only [ht j]) (hNonneg i)
      _ ≤ _ := hPair.trans hP

/-- A box outside the range of the coordinate estimates has both actual arc components zero. -/
theorem cubeRootWeightedBox_zero_of_invalid (x : Scale) {k : ℕ} (hk : 0 < k) (hx : 16 ≤ x.X)
    (cutoff : Fin k → ℝ) (w : (Fin k → ℝ) → ℝ) (j r : Fin k → ℕ)
    (hY : ∀ i, 8 ≤ cutoff i) (hj : ∀ i, 0 < j i)
    (hw : ∀ t, x.X * x.log ^ 2 < ∏ i, t i → w t = 0)
    (hSingle : k = 1 → ∀ t, (∀ i, 1 ≤ t i) → w t ≠ 0 → (∏ i, t i) ≤ Real.sqrt x.X)
    (hBox : ¬ cubeRootBoxScalesValid x r) :
    (∀ α, cubeRootWeightedBoxValue x cutoff w j r α = 0) ∧
    (∀ q β, cubeRootWeightedTupleReference x cutoff j (fun t => w t * cubeRootDyadicWeight r t) q β = 0) := by
  have hZero (t : Fin k → ℝ) (ht : ∀ i, 8 < t i) : w t * cubeRootDyadicWeight r t = 0 := by
    by_contra h
    obtain ⟨hW, hD⟩ := mul_ne_zero_iff.mp h
    have hP := le_of_not_gt (fun hp => hW (hw t hp))
    exact hBox (cubeRootBoxScalesValid_of_nonzero x hk hx ht hD hP
      (fun hK => hSingle hK t (fun i => by linarith only [ht i]) hW))
  constructor
  · intro α
    unfold cubeRootWeightedBoxValue
    refine Finset.sum_eq_zero fun a ha => ?_
    by_cases h : (∏ i, cubeRootEulerPrimePowerWeight (cutoff i) (a i) (j i)) = 0
    · simp only [h, mul_zero, zero_mul, Complex.ofReal_zero]
    · have ht (i : Fin k) : 8 < cubeRootAtomCoords j a i := by
        have hp := (Finset.mem_filter.mp (Fintype.mem_piFinset.mp ha i)).2
        have hCut : cutoff i < (a i : ℝ) := by
          apply lt_of_not_ge
          intro hA
          exact h (Finset.prod_eq_zero (Finset.mem_univ i)
            (cubeRootEulerPrimePowerWeight_eq_zero_of_le
              ((by norm_num : (0 : ℝ) < 8).trans_le (hY i)) hA (j i)))
        have hPow : a i ≤ a i ^ j i := by
          simpa only [pow_one] using pow_le_pow_right₀ hp.one_lt.le (show 1 ≤ j i from hj i)
        exact ((hY i).trans_lt hCut).trans_le (Nat.cast_le.mpr hPow)
      rw [mul_right_comm (w (cubeRootAtomCoords j a)), hZero _ ht, zero_mul, Complex.ofReal_zero, zero_mul]
  · intro q β
    unfold cubeRootWeightedTupleReference
    refine Finset.sum_eq_zero fun g _ => ?_
    suffices h : (∑ J ∈ (Finset.univ : Finset (Fin k)).powerset.erase ∅, (-1 : ℂ) ^ (J.card + 1) *
        ∫ t : Fin k → ℝ, ((w t * cubeRootDyadicWeight r t : ℝ) : ℂ) * e (β * ∏ i, t i)
          ∂Measure.pi (cubeRootTupleMixedCoordinate x q cutoff j g J)) = 0 by rw [h, mul_zero]
    refine Finset.sum_eq_zero fun J _ => ?_
    let ν := cubeRootTupleMixedCoordinate x q cutoff j g J
    let hSigma (i : Fin k) : SigmaFinite (ν i) := sigmaFinite_cubeRootTupleMixedCoordinate x q cutoff j g J i
    have hAE : ∀ᵐ t : Fin k → ℝ ∂Measure.pi ν, ∀ i, 8 < t i :=
      Filter.eventually_all.2 (fun i => Measure.tendsto_eval_ae_ae.eventually
        ((ae_cutoff_lt_cubeRootTupleMixedCoordinate x q cutoff j g J i
          ((by norm_num : (0 : ℝ) < 8).trans_le (hY i)) (hj i)).mono
          (fun _ ht => (hY i).trans_lt ht)))
    have hInt : (∫ t : Fin k → ℝ, ((w t * cubeRootDyadicWeight r t : ℝ) : ℂ) * e (β * ∏ i, t i)
        ∂Measure.pi ν) = 0 := by
      refine integral_eq_zero_of_ae ?_
      filter_upwards [hAE] with t ht
      simp only [hZero t ht, Complex.ofReal_zero, zero_mul, Pi.zero_apply]
    change (-1 : ℂ) ^ (J.card + 1) * _ = 0
    rw [hInt, mul_zero]

variable {c : CubeRootCase}
/-- For one coordinate with normalized logarithm at least one half the block-window partition multiplier vanishes. -/
private theorem roughPartitionMultiplier_fin_one_eq_zero (p : CubeRootParameters c)
    (θ : Fin 1 → ℝ) (hθ : 1 / 2 ≤ θ 0) :
    roughPartitionMultiplier θ (cubeRootBlockWindow p) = 0 := by
  unfold roughPartitionMultiplier
  refine Finset.sum_eq_zero fun π _ => ?_
  obtain ⟨S, hS⟩ := π.parts_nonempty (by simp : (Finset.univ : Finset (Fin 1)) ≠ ⊥)
  obtain ⟨i, hi⟩ := π.nonempty_of_mem_parts hS
  have hEq : S = {0} := by
    ext l
    have hL : l = (0 : Fin 1) := Subsingleton.elim _ _
    have hI : i = (0 : Fin 1) := Subsingleton.elim _ _
    have h0 : (0 : Fin 1) ∈ S := hI ▸ hi
    simp [hL, h0]
  have hWindow : cubeRootBlockWindow p (roughBlockScale θ S) = 0 := by
    rw [hEq, roughBlockScale, Finset.sum_singleton, cubeRootBlockWindow]
    apply Real.smoothTransition.zero_of_nonpos
    exact div_nonpos_of_nonpos_of_nonneg
      (by dsimp [CubeRootParameters.width, CubeRootParameters.lower, CubeRootParameters.upper]; linarith only [hθ])
      (by linarith only [p.width_bounds.1])
  rw [Finset.prod_eq_zero hS hWindow, mul_zero]
/-- A contributing one-coordinate partition has product at most the square root of the ambient scale. -/
private theorem cubeRootProduct_le_sqrt_of_fin_one_partition (x : Scale) (p : CubeRootParameters c)
    (t : Fin 1 → ℝ) (ht : ∀ i, 1 ≤ t i)
    (hP : roughPartitionMultiplier (fun i => roughAtomScale x (t i)) (cubeRootBlockWindow p) ≠ 0) :
    (∏ i, t i) ≤ Real.sqrt x.X := by
  have hX : 1 < x.X := (by norm_num : (1 : ℝ) < 2).trans_le x.two_le
  have hLog : 0 < Real.log x.X := Real.log_pos hX
  have hθ : roughAtomScale x (t 0) < 1 / 2 :=
    lt_of_not_ge fun h => hP (roughPartitionMultiplier_fin_one_eq_zero p _ h)
  have hL := (div_lt_iff₀ hLog).mp hθ
  rw [Fin.prod_univ_one]
  apply (Real.log_le_log_iff (zero_lt_one.trans_le (ht 0)) (Real.sqrt_pos.2 (zero_lt_one.trans hX))).mp
  rw [Real.log_sqrt (zero_lt_one.trans hX).le]
  linarith only [hL]
/-- A nonzero one-coordinate logarithmic weight satisfies the short-product hypothesis of the box estimate. -/
theorem cubeRootLogTupleWeight_fin_one_support (x : Scale) (p : CubeRootParameters c)
    (t : Fin 1 → ℝ) (ht : ∀ i, 1 ≤ t i) (hW : cubeRootLogTupleWeight x p t ≠ 0) :
    (∏ i, t i) ≤ Real.sqrt x.X := by
  apply cubeRootProduct_le_sqrt_of_fin_one_partition x p t ht
  intro h
  exact hW (by simp [cubeRootLogTupleWeight, h])
/-- A nonzero one-coordinate signed-window weight also satisfies the short-product hypothesis. -/
theorem cubeRootWindowTupleWeight_fin_one_support (x : Scale) (p : CubeRootParameters c)
    (part : RoughLogPart) (W : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ)
    (j : Fin 1 → ℕ) (t : Fin 1 → ℝ) (ht : ∀ i, 1 ≤ t i)
    (hW : cubeRootWindowTupleWeight x p part W j t ≠ 0) :
    (∏ i, t i) ≤ Real.sqrt x.X := by
  apply cubeRootProduct_le_sqrt_of_fin_one_partition x p t ht
  intro h
  exact hW (by cases part <;> simp [cubeRootWindowTupleWeight, cubeRootPartTupleWeight, RoughLogPart.multiplier, h])
/-- A compensation marking can occur only on a tuple with at least two coordinates. -/
theorem groupedMarkSets_compensation_two_le {k : ℕ} {I : Finset (Fin k)}
    (hI : I ∈ groupedMarkSets k .compensation) : 2 ≤ k := by
  have h₀ : I ≠ ∅ := (Finset.mem_erase.mp (Finset.mem_erase.mp hI).2).1
  have h₁ : I ≠ Finset.univ := (Finset.mem_erase.mp hI).1
  have hC : I.card < k := by
    simpa only [Finset.card_univ, Fintype.card_fin] using
      Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨Finset.subset_univ _, h₁⟩)
  have hN : 0 < I.card := Finset.card_pos.mpr (Finset.nonempty_iff_ne_empty.mpr h₀)
  omega

end LeanGoldbach
