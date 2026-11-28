/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPrimeBoxes

/-! The actual gcd-layer coordinates on a normalized prime-power box. -/

noncomputable section

open Finset MeasureTheory Set Filter
open scoped ENNReal

namespace LeanGoldbach
/-- Push the coordinate measure forward by division by the dyadic scale Y. -/
def cubeRootScaleCoordinate (ν : Measure ℝ) (Y : ℝ) : Measure ℝ :=
  ν.map (fun u => u / Y)
/-- Rescaling a finite coordinate measure preserves finiteness. -/
theorem finite_cubeRootScaleCoordinate (ν : Measure ℝ) [IsFiniteMeasure ν] (Y : ℝ) :
    IsFiniteMeasure (cubeRootScaleCoordinate ν Y) :=
  ν.isFiniteMeasure_map _
/-- Pull integration for a rescaled coordinate measure back to the original coordinate. -/
theorem integral_cubeRootScaleCoordinate (ν : Measure ℝ) {Y : ℝ} (hY : 0 < Y) (f : ℝ → ℂ) :
    (∫ u, f u ∂cubeRootScaleCoordinate ν Y) = ∫ u, f (u / Y) ∂ν := by
  let E := MeasurableEquiv.mulLeft₀ Y⁻¹ (inv_ne_zero hY.ne')
  have hE : (E : ℝ → ℝ) = fun u => u / Y := by
    funext u
    change Y⁻¹ * u = u / Y
    rw [div_eq_mul_inv, mul_comm]
  simpa only [hE, cubeRootScaleCoordinate] using (integral_map_equiv (μ := ν) E f)
/-- Positive support is preserved almost everywhere by a positive rescaling. -/
theorem ae_pos_cubeRootScaleCoordinate (ν : Measure ℝ) {Y : ℝ} (hY : 0 < Y)
    (hν : ∀ᵐ u ∂ν, 0 < u) :
    ∀ᵐ u ∂cubeRootScaleCoordinate ν Y, 0 < u := by
  exact (ae_map_iff ((measurable_id.div_const Y).aemeasurable) measurableSet_Ioi).mpr
    (hν.mono fun _ hu => div_pos hu hY)

/-- Multiply the coordinate weight by the character at the natural floor of Yu when the gcd is one. For every other gcd use the coordinate weight itself. -/
def cubeRootLayerAtomWeight {v : ℕ} (χ : DirichletCharacter ℂ v) (g : ℕ)
    (Y : ℝ) (w : ℝ → ℂ) (u : ℝ) : ℂ :=
  w u * if g = 1 then χ ((⌊Y * u⌋₊ : ℕ) : ZMod v) else 1
/-- The character-weighted atom of a gcd layer is measurable. -/
theorem measurable_cubeRootLayerAtomWeight {v : ℕ} (χ : DirichletCharacter ℂ v) (g : ℕ)
    (Y : ℝ) {w : ℝ → ℂ} (hw : Measurable w) : Measurable (cubeRootLayerAtomWeight χ g Y w) := by
  unfold cubeRootLayerAtomWeight
  by_cases hg : g = 1
  · simp only [hg, ite_true]
    exact hw.mul ((Measurable.of_discrete (f := fun a : ℕ => χ (a : ZMod v))).comp
      (Nat.measurable_floor.comp (measurable_id.const_mul _)))
  · simp only [hg, ite_false, mul_one]
    exact hw
/-- The character twist can only decrease the norm of the coordinate weight. -/
theorem norm_cubeRootLayerAtomWeight_le {v : ℕ} (χ : DirichletCharacter ℂ v) (g : ℕ)
    (Y : ℝ) (w : ℝ → ℂ) (u : ℝ) :
    ‖cubeRootLayerAtomWeight χ g Y w u‖ ≤ ‖w u‖ := by
  unfold cubeRootLayerAtomWeight
  split_ifs
  · rw [norm_mul]
    exact mul_le_of_le_one_right (norm_nonneg _) (χ.norm_le_one _)
  · rw [mul_one]
/-- Mellin transform of the discrete prime-power coordinate in a gcd layer, including its character weight. -/
def cubeRootLayerDiscreteMellin {v : ℕ} (χ : DirichletCharacter ℂ v)
    (x : Scale) (q j g : ℕ) (Y cutoff : ℝ) (w : ℝ → ℂ) (t : ℝ) : ℂ :=
  mellinBoxCoordinate (cubeRootScaleCoordinate (cubeRootDiscreteCoordinate x cutoff q j g) Y)
    (cubeRootLayerAtomWeight χ g Y w) t
/-- Continuous Mellin coordinate for an ordinary prime, extended by zero to the other layers. -/
def cubeRootLayerContinuousMellin (x : Scale) (j g : ℕ) (Y cutoff : ℝ)
    (w : ℝ → ℂ) (t : ℝ) : ℂ :=
  if j = 1 ∧ g = 1 then
    mellinBoxCoordinate (cubeRootScaleCoordinate (groupedContinuousCoordinate x cutoff) Y) w t
  else 0
/-- Subtract the continuous term from the discrete Mellin coordinate for the principal character. -/
def cubeRootLayerCenteredMellin {v : ℕ} [NeZero v] (χ : DirichletCharacter ℂ v)
    (x : Scale) (q j g : ℕ) (Y cutoff : ℝ) (w : ℝ → ℂ) (t : ℝ) : ℂ :=
  cubeRootLayerDiscreteMellin χ x q j g Y cutoff w t -
    if χ = 1 then cubeRootLayerContinuousMellin x j g Y cutoff w t else 0
/-- Expand the discrete Mellin coordinate as the finite sum over its prime atoms. -/
theorem cubeRootLayerDiscreteMellin_eq_sum {v : ℕ} (χ : DirichletCharacter ℂ v)
    (x : Scale) (q j g : ℕ) {Y : ℝ} (hY : 0 < Y) (cutoff : ℝ) (w : ℝ → ℂ) (t : ℝ) :
    cubeRootLayerDiscreteMellin χ x q j g Y cutoff w t =
      ∑ a ∈ (roughPrimeIndices x).filter (fun a => (a ^ j).gcd q = g),
        (cubeRootEulerPrimePowerWeight cutoff a j : ℂ) *
        w (((a ^ j : ℕ) : ℝ) / Y) *
        (if g = 1 then χ ((a ^ j : ℕ) : ZMod v) else 1) *
        mellinBoxPhase t (((a ^ j : ℕ) : ℝ) / Y) := by
  unfold cubeRootLayerDiscreteMellin mellinBoxCoordinate
  rw [integral_cubeRootScaleCoordinate _ hY, integral_cubeRootDiscreteCoordinate_eq_sum]
  apply Finset.sum_congr rfl
  intro a _ha
  have hN : Y * (((a ^ j : ℕ) : ℝ) / Y) = ((a ^ j : ℕ) : ℝ) := by field_simp
  simp only [cubeRootLayerAtomWeight, hN, Nat.floor_natCast, mul_assoc]
/-- At exponent and gcd both one the discrete layer gives the ordinary prime Mellin sum. -/
theorem cubeRootLayerDiscreteMellin_eq_ordinary {v : ℕ} [NeZero v] (χ : DirichletCharacter ℂ v)
    (x : Scale) (q : ℕ) {Y cutoff t : ℝ} {bounds : ℕ → ℝ} {w : ℝ → ℂ}
    (hY : 0 < Y) (hY' : 2 * Y ≤ x.X * x.log ^ 2) (hw : SmoothBoxWeight bounds w) :
    cubeRootLayerDiscreteMellin χ x q 1 1 Y cutoff w t =
      cubeRootOrdinaryPrimeMellin χ q Y cutoff w t := by
  unfold cubeRootLayerDiscreteMellin mellinBoxCoordinate
  rw [integral_cubeRootScaleCoordinate _ hY]
  have hEq (u : ℝ) : Y * (u / Y) = u := by field_simp
  simp only [cubeRootLayerAtomWeight, ite_true, hEq]
  exact integral_cubeRootDiscreteCoordinate_eq_ordinaryPrimeMellin χ x q hY hY' hw
/-- At exponent and gcd both one the continuous layer gives the continuous prime Mellin transform. -/
theorem cubeRootLayerContinuousMellin_eq_prime (x : Scale) {Y cutoff t : ℝ}
    {bounds : ℕ → ℝ} {w : ℝ → ℂ} (hY : 4 ≤ Y) (hY' : 2 * Y ≤ x.X * x.log ^ 2)
    (hw : SmoothBoxWeight bounds w) :
    cubeRootLayerContinuousMellin x 1 1 Y cutoff w t = cubeRootContinuousPrimeMellin Y cutoff w t := by
  simp only [cubeRootLayerContinuousMellin, and_self, ite_true, mellinBoxCoordinate]
  rw [integral_cubeRootScaleCoordinate _ (by linarith)]
  exact integral_groupedContinuousCoordinate_eq_primeMellin x hY hY' hw

/-- The dyadic upper support gives a finite prime-power range even before cutting by the product. -/
theorem cubeRootLayerDiscreteMellin_eq_box_sum {v : ℕ} (χ : DirichletCharacter ℂ v)
    (x : Scale) (q j g : ℕ) {Y : ℝ} (hY : 0 < Y) (cutoff : ℝ) {w : ℝ → ℂ} (t : ℝ)
    {bounds : ℕ → ℝ} (hw : SmoothBoxWeight bounds w) :
    cubeRootLayerDiscreteMellin χ x q j g Y cutoff w t =
      ∑ a ∈ (roughPrimeIndices x).filter
        (fun a => (a ^ j).gcd q = g ∧ ((a ^ j : ℕ) : ℝ) ≤ 2 * Y),
        (cubeRootEulerPrimePowerWeight cutoff a j : ℂ) *
        w (((a ^ j : ℕ) : ℝ) / Y) *
        (if g = 1 then χ ((a ^ j : ℕ) : ZMod v) else 1) *
        mellinBoxPhase t (((a ^ j : ℕ) : ℝ) / Y) := by
  rw [cubeRootLayerDiscreteMellin_eq_sum χ x q j g hY]
  symm
  refine Finset.sum_subset (fun a ha => Finset.mem_filter.mpr
    ⟨(Finset.mem_filter.mp ha).1, (Finset.mem_filter.mp ha).2.1⟩) ?_
  intro a ha hA
  have hAbove : 2 * Y < ((a ^ j : ℕ) : ℝ) := lt_of_not_ge (fun h => hA
    (Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp ha).1, (Finset.mem_filter.mp ha).2, h⟩))
  rw [hw.2.1 _ (fun h => hAbove.not_ge ((div_le_iff₀ hY).mp h.2)), mul_zero, zero_mul, zero_mul]
/-- The bound for the coordinate weight controls a single character-twisted discrete summand. -/
private theorem norm_layer_discrete_summand_le {v : ℕ} (χ : DirichletCharacter ℂ v)
    {j : ℕ} (hj : 0 < j) (g a : ℕ) (cutoff Y t : ℝ) (w : ℝ → ℂ)
    {B : ℝ} (hw : ‖w (((a ^ j : ℕ) : ℝ) / Y)‖ ≤ B) :
    ‖(cubeRootEulerPrimePowerWeight cutoff a j : ℂ) *
      w (((a ^ j : ℕ) : ℝ) / Y) *
      (if g = 1 then χ ((a ^ j : ℕ) : ZMod v) else 1) *
      mellinBoxPhase t (((a ^ j : ℕ) : ℝ) / Y)‖ ≤ B := by
  have hChar : ‖if g = 1 then χ ((a ^ j : ℕ) : ZMod v) else 1‖ ≤ 1 := by
    split_ifs <;> first | exact χ.norm_le_one _ | simp
  rw [norm_mul, norm_mul, norm_mul, norm_mellinBoxPhase, mul_one,
    Complex.norm_of_nonneg (cubeRootEulerPrimePowerWeight_nonneg _ _ _)]
  exact (mul_le_of_le_one_right (mul_nonneg (cubeRootEulerPrimePowerWeight_nonneg _ _ _) (norm_nonneg _)) hChar).trans
    ((mul_le_of_le_one_left (norm_nonneg _) (cubeRootEulerPrimePowerWeight_le_one cutoff a hj)).trans hw)
/-- Bound a discrete Mellin coordinate by a constant times the mass scale Y. -/
theorem norm_cubeRootLayerDiscreteMellin_le_mass {v : ℕ} (χ : DirichletCharacter ℂ v)
    (x : Scale) (q : ℕ) {j : ℕ} (hj : 0 < j) (g : ℕ) {Y : ℝ} (hY : 1 ≤ Y)
    (cutoff t : ℝ) {w : ℝ → ℂ} {bounds : ℕ → ℝ} (hw : SmoothBoxWeight bounds w) :
    ‖cubeRootLayerDiscreteMellin χ x q j g Y cutoff w t‖ ≤ 3 * max 1 (bounds 0) * Y := by
  let S := (roughPrimeIndices x).filter
    (fun a => (a ^ j).gcd q = g ∧ ((a ^ j : ℕ) : ℝ) ≤ 2 * Y)
  let B := max 1 (bounds 0)
  have hB : 0 ≤ B := zero_le_one.trans (le_max_left _ _)
  have hSub : S ⊆ Finset.range (⌊2 * Y⌋₊ + 1) := by
    intro a ha
    have hp := (Finset.mem_filter.mp (Finset.mem_filter.mp ha).1).2
    have hPow : a ≤ a ^ j := by
      simpa only [pow_one] using pow_le_pow_right₀ hp.one_lt.le (show 1 ≤ j from hj)
    exact Finset.mem_range.mpr (Nat.lt_succ_of_le ((Nat.le_floor
      ((Nat.cast_le.mpr hPow).trans (Finset.mem_filter.mp ha).2.2))))
  have hCard : (S.card : ℝ) ≤ 3 * Y := by
    have hc : (S.card : ℝ) ≤ ((Finset.range (⌊2 * Y⌋₊ + 1)).card : ℝ) :=
      Nat.cast_le.mpr (Finset.card_le_card hSub)
    rw [Finset.card_range, Nat.cast_add, Nat.cast_one] at hc
    linarith only [hc, Nat.floor_le (show 0 ≤ 2 * Y by linarith), hY]
  rw [cubeRootLayerDiscreteMellin_eq_box_sum χ x q j g (zero_lt_one.trans_le hY) cutoff t hw]
  refine (norm_sum_le _ _).trans ((Finset.sum_le_sum (g := fun _ => B) (fun a _ => ?_)).trans ?_)
  · apply norm_layer_discrete_summand_le χ hj
    exact (by simpa only [iteratedDeriv_zero] using hw.2.2 0 _ : ‖w _‖ ≤ bounds 0).trans (le_max_right _ _)
  · rw [Finset.sum_const, nsmul_eq_mul]
    exact (mul_le_mul_of_nonneg_right hCard hB).trans_eq (by ring)
/-- A coordinate fixed by a nontrivial gcd contributes at most the zeroth-order weight bound. -/
theorem norm_cubeRootLayerDiscreteMellin_le_fixed {v : ℕ} (χ : DirichletCharacter ℂ v)
    (x : Scale) (q : ℕ) {j : ℕ} (hj : 0 < j) {g : ℕ} (hg : 1 < g) {Y : ℝ} (hY : 0 < Y)
    (cutoff t : ℝ) {w : ℝ → ℂ} {bounds : ℕ → ℝ} (hw : SmoothBoxWeight bounds w) :
    ‖cubeRootLayerDiscreteMellin χ x q j g Y cutoff w t‖ ≤ max 1 (bounds 0) := by
  let S := (roughPrimeIndices x).filter (fun a => (a ^ j).gcd q = g)
  let B := max 1 (bounds 0)
  have hB : 0 ≤ B := zero_le_one.trans (le_max_left _ _)
  have hOnly (a : ℕ) (ha : a ∈ S) : a = g.minFac := by
    have hp := (Finset.mem_filter.mp (Finset.mem_filter.mp ha).1).2
    exact bottom_prime_eq_minFac_of_dvd_power hp hg ((Finset.mem_filter.mp ha).2 ▸ Nat.gcd_dvd_left _ _)
  have hCard : (S.card : ℝ) ≤ 1 := by
    exact_mod_cast (Finset.card_le_one.mpr fun a ha b hb => (hOnly a ha).trans (hOnly b hb).symm)
  rw [cubeRootLayerDiscreteMellin_eq_sum χ x q j g hY]
  refine (norm_sum_le _ _).trans ((Finset.sum_le_sum (g := fun _ => B) (fun a _ => ?_)).trans ?_)
  · apply norm_layer_discrete_summand_le χ hj
    exact (by simpa only [iteratedDeriv_zero] using hw.2.2 0 _ : ‖w _‖ ≤ bounds 0).trans (le_max_right _ _)
  · simpa only [Finset.sum_const, nsmul_eq_mul, one_mul] using mul_le_mul_of_nonneg_right hCard hB
/-- A higher prime power on a free coordinate contributes at most a constant times the square root of Y. -/
theorem norm_cubeRootLayerDiscreteMellin_le_higher {v : ℕ} [NeZero v] (χ : DirichletCharacter ℂ v)
    (x : Scale) (q : ℕ) {j : ℕ} (hj : 2 ≤ j) {Y : ℝ} (hY : 0 < Y)
    (cutoff t : ℝ) {w : ℝ → ℂ} {bounds : ℕ → ℝ} (hw : SmoothBoxWeight bounds w) :
    ‖cubeRootLayerDiscreteMellin χ x q j 1 Y cutoff w t‖ ≤
      (max 1 (bounds 0) * Real.sqrt 2) * Real.sqrt Y := by
  rw [cubeRootLayerDiscreteMellin_eq_box_sum χ x q j 1 hY cutoff t hw]
  simp only [ite_true]
  apply norm_cubeRootHigherPowerMellin_le χ _ hj cutoff t w (zero_le_one.trans (le_max_left _ _))
  · intro a ha
    exact ⟨(Finset.mem_filter.mp (Finset.mem_filter.mp ha).1).2.one_lt.le,
      (Finset.mem_filter.mp ha).2.2⟩
  · intro a _
    exact (by simpa only [iteratedDeriv_zero] using hw.2.2 0 _ : ‖w _‖ ≤ bounds 0).trans (le_max_right _ _)
/-- Under GRH a centred layer coordinate of polynomially bounded height has square-root size up to a small power of X. -/
theorem norm_cubeRootLayerCenteredMellin_le (hGRH : DirichletLZerosOnLine)
    (bounds : ℕ → ℝ) (B ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ (x : Scale) (q r v : ℕ) [NeZero v]
      (χ : DirichletCharacter ℂ v) (j g : ℕ) (Y cutoff t : ℝ) (w : ℝ → ℂ),
      r ∣ q → v ∣ r → 0 < q → (q : ℝ) ≤ 2 * x.X →
      0 < j → 0 < g → 4 ≤ Y → 2 * Y ≤ x.X * x.log ^ 2 → Y ≤ x.X ^ B →
      0 < cutoff → |t| ≤ x.X ^ B → SmoothBoxWeight bounds w →
      ‖cubeRootLayerCenteredMellin χ x r j g Y cutoff w t‖ ≤ C * x.X ^ ε * Real.sqrt Y := by
  obtain ⟨D, hD, hOrd⟩ := norm_cubeRootOrdinaryPrimeMellin_sub_principal hGRH bounds B ε hε
  let K := max 1 (bounds 0)
  let C := max D (K * Real.sqrt 2)
  have hK : 0 ≤ K := zero_le_one.trans (le_max_left _ _)
  have hC : 0 < C := hD.trans_le (le_max_left _ _)
  refine ⟨C, hC, ?_⟩
  intro x q r v _ χ j g Y cutoff t w hr hv hq hqX hj hg hY hTop hYX hc ht hw
  have hY₀ : 0 < Y := by linarith
  have hX : 1 ≤ x.X := (by norm_num : (1 : ℝ) ≤ 2).trans x.two_le
  have hPow : 1 ≤ x.X ^ ε := Real.one_le_rpow hX hε.le
  have hSq : 1 ≤ Real.sqrt Y := Real.le_sqrt_of_sq_le (by linarith)
  have hD' : D ≤ C := le_max_left _ _
  have hK' : K ≤ C := (le_mul_of_one_le_right hK (Real.le_sqrt_of_sq_le (by norm_num))).trans (le_max_right _ _)
  by_cases hgu : g = 1
  · subst g
    by_cases hju : j = 1
    · subst j
      rw [cubeRootLayerCenteredMellin, cubeRootLayerDiscreteMellin_eq_ordinary χ x r hY₀ hTop hw,
        cubeRootLayerContinuousMellin_eq_prime x hY hTop hw]
      exact (hOrd x q r v χ Y cutoff t w hr hv hq hqX hY hYX hc ht hw).trans
        (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hD' (by positivity)) (Real.sqrt_nonneg _))
    · have hj₂ : 2 ≤ j := by omega
      have hZero : cubeRootLayerContinuousMellin x j 1 Y cutoff w t = 0 := by simp [cubeRootLayerContinuousMellin, hju]
      simp only [cubeRootLayerCenteredMellin, hZero, ite_self, sub_zero]
      refine (norm_cubeRootLayerDiscreteMellin_le_higher χ x r hj₂ hY₀ cutoff t hw).trans ?_
      exact mul_le_mul_of_nonneg_right ((le_max_right _ _).trans (le_mul_of_one_le_right hC.le hPow)) (Real.sqrt_nonneg _)
  · have hg₂ : 1 < g := by omega
    have hZero : cubeRootLayerContinuousMellin x j g Y cutoff w t = 0 := by simp [cubeRootLayerContinuousMellin, hgu]
    simp only [cubeRootLayerCenteredMellin, hZero, ite_self, sub_zero]
    exact (norm_cubeRootLayerDiscreteMellin_le_fixed χ x r hj hg₂ hY₀ cutoff t hw).trans
      (hK'.trans ((le_mul_of_one_le_right hC.le hPow).trans
        (le_mul_of_one_le_right (by positivity) hSq)))
/-- The final reduced modulus of a gcd layer divides the modulus used at each coordinate. -/
theorem roughGcdLayer_reduced_dvd_coordinate {q k : ℕ} {g : Fin k → ℕ}
    (hg : g ∈ roughGcdLayers q k) (i : Fin k) :
    q / (∏ i, g i) ∣ q / roughGcdPrefix g i := by
  apply Nat.div_dvd_div_left (Finset.mem_filter.mp hg).2
  exact Finset.prod_dvd_prod_of_subset _ _ g (Finset.filter_subset _ _)
/-- Every coordinate modulus in a gcd layer divides the original modulus. -/
theorem roughGcdLayer_coordinate_dvd {q k : ℕ} {g : Fin k → ℕ}
    (hg : g ∈ roughGcdLayers q k) (i : Fin k) : q / roughGcdPrefix g i ∣ q :=
  Nat.div_dvd_of_dvd ((Finset.prod_dvd_prod_of_subset _ _ g (Finset.filter_subset _ _)).trans
    (Finset.mem_filter.mp hg).2)
/-- The discrete layer Mellin transform is measurable in height. -/
theorem measurable_cubeRootLayerDiscreteMellin {v : ℕ} (χ : DirichletCharacter ℂ v)
    (x : Scale) (q j g : ℕ) {Y : ℝ} (hY : 0 < Y) (cutoff : ℝ) (w : ℝ → ℂ) :
    Measurable (cubeRootLayerDiscreteMellin χ x q j g Y cutoff w) := by
  have hPhase (u : ℝ) : Continuous (fun t => mellinBoxPhase t u) := by
    unfold mellinBoxPhase
    fun_prop
  change Measurable (fun t => cubeRootLayerDiscreteMellin χ x q j g Y cutoff w t)
  simp_rw [cubeRootLayerDiscreteMellin_eq_sum χ x q j g hY]
  exact Finset.measurable_sum _ (fun a _ => (hPhase _).measurable.const_mul _)
/-- Measurability of the weight suffices for measurability of its one-coordinate Mellin integral. -/
private theorem measurable_mellinBoxCoordinate_of_measurable (ν : Measure ℝ) [SigmaFinite ν]
    {w : ℝ → ℂ} (hw : Measurable w) : Measurable (mellinBoxCoordinate ν w) := by
  let F (p : ℝ × ℝ) := w p.2 * mellinBoxPhase p.1 p.2
  have hPhase : Measurable (fun p : ℝ × ℝ => mellinBoxPhase p.1 p.2) := by
    unfold mellinBoxPhase
    exact Complex.continuous_exp.measurable.comp
      ((Complex.measurable_ofReal.comp (measurable_fst.mul
        (Real.measurable_log.comp measurable_snd))).mul_const _)
  have hMeas : Measurable F := (hw.comp measurable_snd).mul hPhase
  exact (hMeas.stronglyMeasurable.integral_prod_right' (ν := ν)).measurable
/-- The continuous layer Mellin transform is measurable in height. -/
theorem measurable_cubeRootLayerContinuousMellin (x : Scale) (j g : ℕ) (Y : ℝ)
    {cutoff : ℝ} (hCutoff : 1 < cutoff) {w : ℝ → ℂ} (hw : Measurable w) :
    Measurable (cubeRootLayerContinuousMellin x j g Y cutoff w) := by
  change Measurable (fun t => cubeRootLayerContinuousMellin x j g Y cutoff w t)
  by_cases hh : j = 1 ∧ g = 1
  · simp only [cubeRootLayerContinuousMellin, ite_eq_left hh]
    let hFin := finite_groupedContinuousCoordinate x _ hCutoff
    let hScale := finite_cubeRootScaleCoordinate (groupedContinuousCoordinate x cutoff) Y
    exact measurable_mellinBoxCoordinate_of_measurable _ hw
  · simp only [cubeRootLayerContinuousMellin, ite_eq_right hh]
    exact measurable_const
/-- The difference defining the centred layer Mellin transform is measurable in height. -/
theorem measurable_cubeRootLayerCenteredMellin {v : ℕ} [NeZero v] (χ : DirichletCharacter ℂ v)
    (x : Scale) (q j g : ℕ) {Y cutoff : ℝ} (hY : 0 < Y) (hCutoff : 1 < cutoff)
    {w : ℝ → ℂ} (hw : Measurable w) :
    Measurable (cubeRootLayerCenteredMellin χ x q j g Y cutoff w) := by
  change Measurable (fun t => cubeRootLayerCenteredMellin χ x q j g Y cutoff w t)
  by_cases hh : χ = 1
  · simp only [cubeRootLayerCenteredMellin, ite_eq_left hh]
    exact (measurable_cubeRootLayerDiscreteMellin _ x q j g hY cutoff w).sub
      (measurable_cubeRootLayerContinuousMellin x j g Y hCutoff hw)
  · simp only [cubeRootLayerCenteredMellin, ite_eq_right hh, sub_zero]
    exact measurable_cubeRootLayerDiscreteMellin χ x q j g hY cutoff w

/-- Even when a fixed coordinate is empty, its mass saves the coordinate gcd. -/
theorem norm_cubeRootLayerDiscreteMellin_le_div_gcd {v : ℕ} (χ : DirichletCharacter ℂ v)
    (x : Scale) (q : ℕ) {j g : ℕ} (hj : 0 < j) (hg : 0 < g) {Y : ℝ} (hY : 1 ≤ Y)
    (cutoff t : ℝ) {w : ℝ → ℂ} {bounds : ℕ → ℝ} (hw : SmoothBoxWeight bounds w) :
    ‖cubeRootLayerDiscreteMellin χ x q j g Y cutoff w t‖ ≤
      3 * max 1 (bounds 0) * Y / (g : ℝ) := by
  by_cases hgu : g = 1
  · simpa only [hgu, Nat.cast_one, div_one] using
      norm_cubeRootLayerDiscreteMellin_le_mass χ x q hj g hY cutoff t hw
  have hg' : 1 < g := by omega
  have hGR : (0 : ℝ) < g := Nat.cast_pos.mpr hg
  have hY₀ : 0 < Y := zero_lt_one.trans_le hY
  by_cases hab : (g : ℝ) ≤ 2 * Y
  · refine (norm_cubeRootLayerDiscreteMellin_le_fixed χ x q hj hg' hY₀ cutoff t hw).trans ?_
    apply (le_div_iff₀ hGR).mpr
    have hB : 0 ≤ max 1 (bounds 0) := by positivity
    calc
      _ ≤ max 1 (bounds 0) * (2 * Y) := mul_le_mul_of_nonneg_left hab hB
      _ ≤ _ := by nlinarith only [mul_nonneg hB hY₀.le]
  · have hEmpty :
        ((roughPrimeIndices x).filter
          (fun a => (a ^ j).gcd q = g ∧ ((a ^ j : ℕ) : ℝ) ≤ 2 * Y)) = ∅ := by
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro a ha
      have hp := (Finset.mem_filter.mp (Finset.mem_filter.mp ha).1).2
      have hd : g ∣ a ^ j := (Finset.mem_filter.mp ha).2.1 ▸ Nat.gcd_dvd_left _ _
      exact hab ((Nat.cast_le.mpr (Nat.le_of_dvd (pow_pos hp.pos _) hd)).trans (Finset.mem_filter.mp ha).2.2)
    rw [cubeRootLayerDiscreteMellin_eq_box_sum χ x q j g hY₀ cutoff t hw, hEmpty, Finset.sum_empty, norm_zero]
    positivity
/-- Bound the smooth continuous Mellin coordinate by a constant times Y/g with any prescribed polynomial decay in height. -/
theorem norm_cubeRootLayerContinuousMellin_le (bounds : ℕ → ℝ) (m : ℕ) :
    ∃ C : ℝ, 0 < C ∧ ∀ (x : Scale) (j g : ℕ) (Y cutoff t : ℝ) (w : ℝ → ℂ),
      0 < g → 4 ≤ Y → 2 * Y ≤ x.X * x.log ^ 2 → 0 < cutoff → SmoothBoxWeight bounds w →
      ‖cubeRootLayerContinuousMellin x j g Y cutoff w t‖ ≤ C * Y / ((g : ℝ) * (1 + |t|) ^ m) := by
  obtain ⟨C, hC, h⟩ := norm_cubeRootContinuousPrimeMellin_le bounds m
  refine ⟨C, hC, ?_⟩
  intro x j g Y cutoff t w hg hY hU hc hw
  by_cases hh : j = 1 ∧ g = 1
  · obtain ⟨rfl, rfl⟩ := hh
    rw [cubeRootLayerContinuousMellin_eq_prime x hY hU hw, Nat.cast_one, one_mul]
    exact h Y cutoff t w hY hc hw
  · rw [cubeRootLayerContinuousMellin, ite_eq_right hh, norm_zero]
    positivity
/-- The centred layer coordinate has size at most a constant times Y/g uniformly in Mellin height. -/
theorem norm_cubeRootLayerCenteredMellin_le_mass (bounds : ℕ → ℝ) :
    ∃ C : ℝ, 0 < C ∧ ∀ (x : Scale) (r v : ℕ) [NeZero v] (χ : DirichletCharacter ℂ v)
      (j g : ℕ) (Y cutoff t : ℝ) (w : ℝ → ℂ),
      0 < j → 0 < g → 4 ≤ Y → 2 * Y ≤ x.X * x.log ^ 2 → 0 < cutoff → SmoothBoxWeight bounds w →
      ‖cubeRootLayerCenteredMellin χ x r j g Y cutoff w t‖ ≤ C * Y / (g : ℝ) := by
  obtain ⟨C, hC, h⟩ := norm_cubeRootLayerContinuousMellin_le bounds 0
  refine ⟨3 * max 1 (bounds 0) + C, by positivity, ?_⟩
  intro x r v _ χ j g Y cutoff t w hj hg hY hU hc hw
  have hY₁ : 1 ≤ Y := by linarith only [hY]
  have hDiscrete := norm_cubeRootLayerDiscreteMellin_le_div_gcd χ x r hj hg hY₁ cutoff t hw
  have hContinuous := h x j g Y cutoff t w hg hY hU hc hw
  simp only [pow_zero, mul_one] at hContinuous
  have hMain :
      ‖if χ = 1 then cubeRootLayerContinuousMellin x j g Y cutoff w t else 0‖ ≤ C * Y / (g : ℝ) := by
    split_ifs
    · exact hContinuous
    · rw [norm_zero]
      positivity
  unfold cubeRootLayerCenteredMellin
  exact ((norm_sub_le _ _).trans (add_le_add hDiscrete hMain)).trans_eq (by ring)

end LeanGoldbach
