/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootSimplexMeasure

/-! The Buchstab recurrence for cofactor exponents in the permitted intervals. -/

noncomputable section

open Finset MeasureTheory

namespace LeanGoldbach

/-- The integrand for a cofactor with `n + 1` labeled prime exponents. -/
def cubeRootCofactorHarmonic (I : Set ℝ) (n : ℕ) (t : ℝ) (y : Fin n → ℝ) : ℝ :=
  ∏ i, I.indicator (fun s : ℝ => s⁻¹) (cubeRootSimplexLift t y i)

/-- The harmonic density for one fixed number of cofactor primes. -/
def cubeRootCofactorPowerDensity (I : Set ℝ) (n : ℕ) (t : ℝ) : ℝ :=
  ∫ y, cubeRootCofactorHarmonic I n t y

/-- The cofactor density for up to `n` primes, counting unlabelled tuples. -/
def cubeRootCofactorDensity (I : Set ℝ) (n : ℕ) (t : ℝ) : ℝ :=
  ∑ k ∈ Finset.range n, cubeRootCofactorPowerDensity I k t / ((k + 1).factorial : ℝ)
/-- Each coordinate of a tuple with nonzero cofactor harmonic weight lies in the allowed band. -/
private theorem cubeRootCofactorHarmonic_atom_mem {I : Set ℝ} {n : ℕ} {t : ℝ} {y : Fin n → ℝ}
    (h : cubeRootCofactorHarmonic I n t y ≠ 0) (i : Fin (n + 1)) : cubeRootSimplexLift t y i ∈ I := by
  by_contra hi
  exact h (Finset.prod_eq_zero (Finset.mem_univ i) (Set.indicator_of_notMem hi _))
/-- The reciprocal-product cofactor weight is nonnegative on its support. -/
theorem cubeRootCofactorHarmonic_nonneg {I : Set ℝ} {w : ℝ} (hw : 0 < w) (hI : I ⊆ Set.Ici w)
    (n : ℕ) (t : ℝ) (y : Fin n → ℝ) : 0 ≤ cubeRootCofactorHarmonic I n t y := by
  apply Finset.prod_nonneg
  intro i _
  by_cases h : cubeRootSimplexLift t y i ∈ I
  · rw [Set.indicator_of_mem h]
    exact inv_nonneg.mpr (hw.le.trans (hI h))
  · rw [Set.indicator_of_notMem h]
/-- On the support of the cofactor weight each lifted coordinate is at most the total mass. -/
private theorem cubeRootCofactorHarmonic_atom_le {I : Set ℝ} {w : ℝ} (hw : 0 < w) (hI : I ⊆ Set.Ici w)
    {n : ℕ} {t : ℝ} {y : Fin n → ℝ} (h : cubeRootCofactorHarmonic I n t y ≠ 0) (i : Fin (n + 1)) :
    cubeRootSimplexLift t y i ≤ t := by
  calc
    _ ≤ ∑ j, cubeRootSimplexLift t y j :=
      Finset.single_le_sum (fun j _ => hw.le.trans (hI (cubeRootCofactorHarmonic_atom_mem h j))) (Finset.mem_univ i)
    _ = t := cubeRootSimplexLift_sum t y
/-- The simplex cofactor harmonic weight is measurable in the free coordinates. -/
private theorem measurable_cubeRootCofactorHarmonic {I : Set ℝ} (hI : MeasurableSet I) (n : ℕ) (t : ℝ) :
    Measurable (cubeRootCofactorHarmonic I n t) :=
  Finset.measurable_fun_prod _ (fun i _ => (measurable_id.inv.indicator hI).comp
    ((measurable_pi_apply i).comp (continuous_cubeRootSimplexLift t).measurable))
/-- The band and lower-endpoint hypotheses make the cofactor harmonic weight integrable. -/
theorem integrable_cubeRootCofactorHarmonic {I : Set ℝ} (hI : MeasurableSet I) {w : ℝ}
    (hw : 0 < w) (hLower : I ⊆ Set.Ici w) (n : ℕ) (t : ℝ) : Integrable (cubeRootCofactorHarmonic I n t) := by
  let B := Set.Icc (fun _ : Fin n => w) (fun _ => t)
  let K := (w⁻¹) ^ (n + 1)
  have hB : IsCompact B := isCompact_Icc
  have hBound : Integrable (B.indicator (fun _ => K)) :=
    (integrable_indicator_iff hB.measurableSet).mpr (integrableOn_const hB.measure_lt_top.ne)
  refine hBound.mono' (measurable_cubeRootCofactorHarmonic hI n t).aestronglyMeasurable
    (Filter.Eventually.of_forall (fun y => ?_))
  by_cases hy : cubeRootCofactorHarmonic I n t y = 0
  · rw [hy, norm_zero]
    exact Set.indicator_nonneg (fun _ _ => pow_nonneg (inv_nonneg.mpr hw.le) _) _
  have hyB : y ∈ B := by
    refine ⟨fun i => ?_, fun i => ?_⟩
    · simpa only [cubeRootSimplexLift, Fin.snoc_castSucc, Set.mem_Ici] using hLower (cubeRootCofactorHarmonic_atom_mem hy i.castSucc)
    · simpa only [cubeRootSimplexLift, Fin.snoc_castSucc] using cubeRootCofactorHarmonic_atom_le hw hLower hy i.castSucc
  rw [Real.norm_of_nonneg (cubeRootCofactorHarmonic_nonneg hw hLower n t y), Set.indicator_of_mem hyB]
  unfold cubeRootCofactorHarmonic
  change _ ≤ (w⁻¹) ^ (n + 1)
  rw [← show (∏ _ : Fin (n + 1), w⁻¹) = (w⁻¹) ^ (n + 1) by simp]
  refine Finset.prod_le_prod₀ (fun i _ => ?_) (fun i _ => ?_)
  · rw [Set.indicator_of_mem (cubeRootCofactorHarmonic_atom_mem hy i)]
    exact inv_nonneg.mpr (hw.le.trans (hLower (cubeRootCofactorHarmonic_atom_mem hy i)))
  · rw [Set.indicator_of_mem (cubeRootCofactorHarmonic_atom_mem hy i)]
    exact inv_anti₀ hw (hLower (cubeRootCofactorHarmonic_atom_mem hy i))
/-- The cofactor density obtained by summing the normalized power densities is nonnegative. -/
theorem cubeRootCofactorDensity_nonneg {I : Set ℝ} {w : ℝ} (hw : 0 < w) (hI : I ⊆ Set.Ici w) (n : ℕ) (t : ℝ) :
    0 ≤ cubeRootCofactorDensity I n t :=
  Finset.sum_nonneg (fun k _ => div_nonneg (integral_nonneg (cubeRootCofactorHarmonic_nonneg hw hI k t)) (Nat.cast_nonneg _))
/-- The cofactor density vanishes below the lower endpoint allowed for its atoms. -/
theorem cubeRootCofactorDensity_eq_zero_of_lt {I : Set ℝ} {w t : ℝ} (hw : 0 < w) (hI : I ⊆ Set.Ici w)
    (n : ℕ) (ht : t < w) : cubeRootCofactorDensity I n t = 0 := by
  apply Finset.sum_eq_zero
  intro k _
  have hZero (y : Fin k → ℝ) : cubeRootCofactorHarmonic I k t y = 0 := by
    by_contra h
    exact (not_le_of_gt ht) ((hI (cubeRootCofactorHarmonic_atom_mem h 0)).trans (cubeRootCofactorHarmonic_atom_le hw hI h 0))
  simp only [cubeRootCofactorPowerDensity, hZero, integral_zero, zero_div]
/-- Relabelling simplex coordinates preserves their product of identical cofactor weights. -/
private theorem cubeRootCofactorHarmonic_permute (I : Set ℝ) {n : ℕ} (t : ℝ) (ρ : Equiv.Perm (Fin (n + 1))) (y : Fin n → ℝ) :
    cubeRootCofactorHarmonic I n t (cubeRootSimplexPermute t ρ y) = cubeRootCofactorHarmonic I n t y := by
  unfold cubeRootCofactorHarmonic
  rw [cubeRootSimplexLift_permute]
  exact Equiv.prod_comp ρ (fun i => I.indicator (fun s : ℝ => s⁻¹) (cubeRootSimplexLift t y i))
/-- Multiplication by a single lifted coordinate preserves integrability of the cofactor harmonic weight. -/
private theorem integrable_cubeRootCofactorHarmonic_mul_atom {I : Set ℝ} (hI : MeasurableSet I) {w : ℝ}
    (hw : 0 < w) (hLower : I ⊆ Set.Ici w) {n : ℕ} (t : ℝ) (i : Fin (n + 1)) :
    Integrable (fun y => cubeRootSimplexLift t y i * cubeRootCofactorHarmonic I n t y) := by
  have hG := (integrable_cubeRootCofactorHarmonic hI hw hLower n t).const_mul |t|
  have hMeas : Measurable (fun y => cubeRootSimplexLift t y i * cubeRootCofactorHarmonic I n t y) :=
    ((measurable_pi_apply i).comp (continuous_cubeRootSimplexLift t).measurable).mul
      (measurable_cubeRootCofactorHarmonic hI n t)
  refine hG.mono' hMeas.aestronglyMeasurable (Filter.Eventually.of_forall (fun y => ?_))
  by_cases hy : cubeRootCofactorHarmonic I n t y = 0
  · simp only [hy, mul_zero, norm_zero, le_refl]
  have hi₀ : 0 ≤ cubeRootSimplexLift t y i := hw.le.trans (hLower (cubeRootCofactorHarmonic_atom_mem hy i))
  have hi := cubeRootCofactorHarmonic_atom_le hw hLower hy i
  rw [Real.norm_of_nonneg (mul_nonneg hi₀ (cubeRootCofactorHarmonic_nonneg hw hLower n t y)), abs_of_nonneg (hi₀.trans hi)]
  exact mul_le_mul_of_nonneg_right hi (cubeRootCofactorHarmonic_nonneg hw hLower n t y)
/-- Express total mass times a power density as the integral with one distinguished coordinate. -/
private theorem cubeRootCofactorPowerDensity_mul {I : Set ℝ} (hI : MeasurableSet I) {w : ℝ}
    (hw : 0 < w) (hLower : I ⊆ Set.Ici w) {n : ℕ} (t : ℝ) (i : Fin (n + 1)) :
    t * cubeRootCofactorPowerDensity I n t = (n + 1 : ℝ) *
      ∫ y, cubeRootSimplexLift t y i * cubeRootCofactorHarmonic I n t y := by
  let g (j : Fin (n + 1)) (y : Fin n → ℝ) := cubeRootSimplexLift t y j * cubeRootCofactorHarmonic I n t y
  have hgInt (j) : Integrable (g j) := integrable_cubeRootCofactorHarmonic_mul_atom hI hw hLower t j
  have hSum (y : Fin n → ℝ) : (∑ j, g j y) = t * cubeRootCofactorHarmonic I n t y := by
    unfold g
    rw [← Finset.sum_mul, cubeRootSimplexLift_sum]
  have hEq (j : Fin (n + 1)) : (∫ y, g j y) = ∫ y, g i y := by
    let ρ := Equiv.swap i j
    have hPres := measurePreserving_cubeRootSimplexPermute t ρ
    have hComp (y : Fin n → ℝ) : g i (cubeRootSimplexPermute t ρ y) = g j y := by
      simp only [g, cubeRootSimplexLift_permute, cubeRootCofactorHarmonic_permute, Function.comp_apply,
        ρ, Equiv.swap_apply_left]
    have hInv := hPres.integral_comp (cubeRootSimplexPermuteEquiv t ρ).measurableEmbedding (g i)
    simpa only [hComp] using hInv
  change t * (∫ y, cubeRootCofactorHarmonic I n t y) = (n + 1 : ℝ) * ∫ y, g i y
  rw [← integral_const_mul]
  simp_rw [← hSum]
  rw [integral_finsetSum _ (fun j _ => hgInt j)]
  simp only [hEq, Finset.sum_const, nsmul_eq_mul, Finset.card_univ, Fintype.card_fin, Nat.cast_add, Nat.cast_one]
/-- Multiplying the band-restricted reciprocal weight by its coordinate leaves the indicator of the band. -/
private theorem cubeRootCofactorHarmonic_mul_cut {I : Set ℝ} {w : ℝ} (hw : 0 < w) (hLower : I ⊆ Set.Ici w) (x : ℝ) :
    x * I.indicator (fun s : ℝ => s⁻¹) x = I.indicator (fun _ => 1) x := by
  by_cases hx : x ∈ I
  · simp only [Set.indicator_of_mem hx]
    exact mul_inv_cancel₀ (hw.trans_le (hLower hx)).ne'
  · simp only [Set.indicator_of_notMem hx, mul_zero]
/-- Prepending a simplex coordinate x leaves a simplex of total mass t minus x. -/
private theorem cubeRootSimplexLift_cons {n : ℕ} (t x : ℝ) (y : Fin n → ℝ) :
    cubeRootSimplexLift t (Fin.cons x y) = Fin.cons x (cubeRootSimplexLift (t - x) y) := by
  funext i
  refine Fin.cases ?_ (fun j => ?_) i
  · change cubeRootSimplexLift t (Fin.cons x y) (0 : Fin (n + 1)).castSucc = x
    simp only [cubeRootSimplexLift, Fin.snoc_castSucc, Fin.cons_zero]
  · simp only [Fin.cons_succ]
    refine Fin.lastCases ?_ (fun j => ?_) j
    · simp only [cubeRootSimplexLift, Fin.succ_last, Fin.snoc_last, Fin.sum_univ_succ, Fin.cons_zero, Fin.cons_succ]
      ring
    · simp only [cubeRootSimplexLift, ← Fin.castSucc_succ, Fin.snoc_castSucc, Fin.cons_succ]
/-- Relate successive normalized cofactor powers by integrating the previous density over the first atom. -/
private theorem cubeRootCofactorPowerDensity_succ {I : Set ℝ} (hI : MeasurableSet I) {w : ℝ}
    (hw : 0 < w) (hLower : I ⊆ Set.Ici w) (n : ℕ) (t : ℝ) :
    IntegrableOn (fun x => cubeRootCofactorPowerDensity I n (t - x)) I ∧
      t * cubeRootCofactorPowerDensity I (n + 1) t = (n + 2 : ℝ) * ∫ x in I, cubeRootCofactorPowerDensity I n (t - x) := by
  let E := MeasurableEquiv.piFinSuccAbove (fun _ : Fin (n + 1) => ℝ) 0
  let G (y : Fin (n + 1) → ℝ) := cubeRootSimplexLift t y 0 * cubeRootCofactorHarmonic I (n + 1) t y
  let F (p : ℝ × (Fin n → ℝ)) := G (E.symm p)
  have hG := integrable_cubeRootCofactorHarmonic_mul_atom hI hw hLower (n := n + 1) t 0
  have hE : MeasurePreserving E.symm ((volume : Measure ℝ).prod (volume : Measure (Fin n → ℝ))) volume :=
    (volume_preserving_piFinSuccAbove (fun _ : Fin (n + 1) => ℝ) 0).symm
  have hF : Integrable F ((volume : Measure ℝ).prod (volume : Measure (Fin n → ℝ))) :=
    (hE.integrable_comp_emb E.symm.measurableEmbedding).mpr hG
  have hPoint (x : ℝ) (y : Fin n → ℝ) : F (x, y) =
      I.indicator (fun _ => 1) x * cubeRootCofactorHarmonic I n (t - x) y := by
    have hE' : E.symm (x, y) = Fin.cons x y := by
      simp [E, MeasurableEquiv.piFinSuccAbove_symm_apply, Fin.insertNthEquiv]
    simp only [F, G, hE', cubeRootCofactorHarmonic, cubeRootSimplexLift_cons, Fin.cons_zero]
    rw [Fin.prod_univ_succ]
    simp only [Fin.cons_zero, Fin.cons_succ, ← mul_assoc, cubeRootCofactorHarmonic_mul_cut hw hLower]
  have hInner (x : ℝ) : (∫ y, F (x, y)) = I.indicator (fun s => cubeRootCofactorPowerDensity I n (t - s)) x := by
    simp_rw [hPoint]
    rw [integral_const_mul]
    by_cases h : x ∈ I <;> simp [Set.indicator_of_mem, Set.indicator_of_notMem, h, cubeRootCofactorPowerDensity]
  have hOuter := hF.integral_prod_left
  simp_rw [hInner] at hOuter
  refine ⟨(integrable_indicator_iff hI).mp hOuter, ?_⟩
  have hStep : (∫ y, G y) = ∫ x in I, cubeRootCofactorPowerDensity I n (t - x) := by
    rw [← hE.integral_comp E.symm.measurableEmbedding G, integral_prod F hF]
    simp_rw [hInner]
    rw [integral_indicator hI]
  rw [cubeRootCofactorPowerDensity_mul hI hw hLower t 0]
  change (↑(n + 1) + 1 : ℝ) * (∫ y, G y) = _
  rw [hStep, Nat.cast_add, Nat.cast_one]
  ring
/-- The first cofactor power is the reciprocal weight restricted to the band. -/
private theorem cubeRootCofactorPowerDensity_zero (I : Set ℝ) (t : ℝ) :
    cubeRootCofactorPowerDensity I 0 t = I.indicator (fun s : ℝ => s⁻¹) t := by
  rw [cubeRootCofactorPowerDensity, Measure.volume_pi_eq_dirac, integral_dirac]
  change (∏ i : Fin 1, I.indicator (fun s : ℝ => s⁻¹) (cubeRootSimplexLift t (fun a => isEmptyElim a) i)) = _
  rw [Fin.prod_univ_one]
  simp only [cubeRootSimplexLift, Finset.univ_eq_empty, Finset.sum_empty, sub_zero,
    show (0 : Fin 1) = Fin.last 0 from rfl, Fin.snoc_last]

/-- Truncating the number of unmarked primes gives a finite Buchstab identity.
The convolution term uses one fewer prime because the logarithmic weight selects one coordinate. -/
theorem cubeRootCofactorDensity_recurrence {I : Set ℝ} (hI : MeasurableSet I) {w : ℝ}
    (hw : 0 < w) (hLower : I ⊆ Set.Ici w) (n : ℕ) (t : ℝ) :
    t * cubeRootCofactorDensity I (n + 1) t = I.indicator (fun _ => 1) t +
      ∫ x in I, cubeRootCofactorDensity I n (t - x) := by
  have hTerm (k : ℕ) : t * (cubeRootCofactorPowerDensity I (k + 1) t / ((k + 1 + 1).factorial : ℝ)) =
      ∫ x in I, cubeRootCofactorPowerDensity I k (t - x) / ((k + 1).factorial : ℝ) := by
    rw [MeasureTheory.integral_div, ← mul_div_assoc, (cubeRootCofactorPowerDensity_succ hI hw hLower k t).2,
      Nat.factorial_succ, Nat.cast_mul, Nat.cast_add, Nat.cast_add, Nat.cast_one]
    field_simp
    ring
  have hInt (k : ℕ) : IntegrableOn (fun x => cubeRootCofactorPowerDensity I k (t - x) / ((k + 1).factorial : ℝ)) I :=
    ((cubeRootCofactorPowerDensity_succ hI hw hLower k t).1).div_const _
  unfold cubeRootCofactorDensity
  rw [Finset.sum_range_succ', mul_add, Finset.mul_sum, integral_finsetSum _ (fun k _ => hInt k)]
  simp only [cubeRootCofactorPowerDensity_zero, Nat.zero_add, Nat.factorial_one, Nat.cast_one, div_one,
    cubeRootCofactorHarmonic_mul_cut hw hLower]
  rw [add_comm]
  exact congrArg (fun a => I.indicator (fun _ => 1) t + a) (Finset.sum_congr rfl (fun k _ => hTerm k))

/-- The translated cofactor density is integrable over the allowed band. -/
theorem integrableOn_cubeRootCofactorDensity_sub {I : Set ℝ} (hI : MeasurableSet I) {w : ℝ}
    (hw : 0 < w) (hLower : I ⊆ Set.Ici w) (n : ℕ) (t : ℝ) :
    IntegrableOn (fun x => cubeRootCofactorDensity I n (t - x)) I := by
  unfold cubeRootCofactorDensity
  exact integrable_finsetSum _ (fun k _ => ((cubeRootCofactorPowerDensity_succ hI hw hLower k t).1).div_const _)
/-- Bound mass times the cofactor density by its single-atom contribution plus the translated cofactor integral. -/
theorem cubeRootCofactorDensity_le_recurrence {I : Set ℝ} (hI : MeasurableSet I) {w : ℝ}
    (hw : 0 < w) (hLower : I ⊆ Set.Ici w) (n : ℕ) {t : ℝ} (ht : 0 ≤ t) :
    t * cubeRootCofactorDensity I n t ≤ I.indicator (fun _ => 1) t +
      ∫ x in I, cubeRootCofactorDensity I n (t - x) := by
  rw [← cubeRootCofactorDensity_recurrence hI hw hLower n t]
  apply mul_le_mul_of_nonneg_left _ ht
  unfold cubeRootCofactorDensity
  exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_subset_range.mpr (Nat.le_succ n))
    (fun k _ _ => div_nonneg (integral_nonneg (cubeRootCofactorHarmonic_nonneg hw hLower k t)) (Nat.cast_nonneg _))

/-- The half-open exponent cell on a grid of spacing `step`. -/
def cubeRootExponentCell (step : ℝ) (i : ℕ) : Set ℝ := Set.Ico (step * i) (step * (i + 1))
/-- Subtracting a point from one grid band puts the remainder in a cell of the specified index interval. -/
private theorem cubeRootExponentCell_sub_mem {step t x : ℝ} (hstep : 0 < step) {i lo hi : ℕ}
    (ht : t ∈ cubeRootExponentCell step i) (hx : x ∈ Set.Ico (step * lo) (step * hi)) (h₀ : 0 ≤ t - x) :
    ∃ j ∈ Finset.Ico (i - hi) (i + 1 - lo), t - x ∈ cubeRootExponentCell step j := by
  let j := ⌊(t - x) / step⌋₊
  have hj : t - x ∈ cubeRootExponentCell step j := by
    refine ⟨?_, ?_⟩
    · simpa only [mul_comm] using (le_div_iff₀ hstep).mp (Nat.floor_le (div_nonneg h₀ hstep.le))
    · simpa only [mul_comm] using (div_lt_iff₀ hstep).mp (Nat.lt_floor_add_one ((t - x) / step))
  have ht₁ : t < step * ((i + 1 : ℕ) : ℝ) := by simpa only [Nat.cast_add, Nat.cast_one] using ht.2
  have hLeft : i - hi ≤ j := by
    by_cases hhi : hi ≤ i
    · have hlo : step * ((i - hi : ℕ) : ℝ) ≤ t - x := by
        rw [Nat.cast_sub hhi, mul_sub]
        linarith only [ht.1, hx.2]
      by_contra! h
      have hc : (j : ℝ) + 1 ≤ ((i - hi : ℕ) : ℝ) := by exact_mod_cast (Nat.succ_le_of_lt h)
      exact (not_lt_of_ge ((mul_le_mul_of_nonneg_left hc hstep.le).trans hlo)) hj.2
    · simp only [Nat.sub_eq_zero_of_le (le_of_not_ge hhi), Nat.zero_le]
  have hlo : lo ≤ i + 1 := by
    by_contra! h
    have hc : ((i + 1 : ℕ) : ℝ) ≤ (lo : ℝ) := by exact_mod_cast h.le
    have hle := mul_le_mul_of_nonneg_left hc hstep.le
    linarith only [hle, ht₁, hx.1, h₀]
  have hRight : j < i + 1 - lo := by
    have hhi : t - x < step * ((i + 1 - lo : ℕ) : ℝ) := by
      rw [Nat.cast_sub hlo, mul_sub]
      linarith only [ht₁, hx.1]
    by_contra! h
    have hc : ((i + 1 - lo : ℕ) : ℝ) ≤ (j : ℝ) := by exact_mod_cast h
    exact (not_lt_of_ge ((mul_le_mul_of_nonneg_left hc hstep.le).trans hj.1)) hhi
  exact ⟨j, Finset.mem_Ico.mpr ⟨hLeft, hRight⟩, hj⟩

/-- A grid recurrence bounds the cofactor density simultaneously throughout every
cell. Each allowed band uses the old cells between its two extreme differences. -/
theorem cubeRootCofactorDensity_le_grid {I : Set ℝ} (hI : MeasurableSet I) {step : ℝ} (hstep : 0 < step)
    (hLower : I ⊆ Set.Ici step) (bands : Finset (ℕ × ℕ)) (hBand : ∀ b ∈ bands, 1 ≤ b.1)
    (hCover : ∀ x ∈ I, ∃ b ∈ bands, x ∈ Set.Ico (step * b.1) (step * b.2))
    (single upper : ℕ → ℝ) (hUpper : ∀ i, 0 ≤ upper i)
    (hSingle : ∀ i t, t ∈ cubeRootExponentCell step i → I.indicator (fun _ => 1) t ≤ single i)
    {lastCell : ℕ} (hTable : ∀ i : ℕ, i ≤ lastCell → 0 < i →
      single i + step * (∑ b ∈ bands, ∑ j ∈ Finset.Ico (i - b.2) (i + 1 - b.1), upper j) ≤ step * i * upper i)
    (n i : ℕ) (hIndex : i ≤ lastCell) {t : ℝ} (ht : t ∈ cubeRootExponentCell step i) :
    cubeRootCofactorDensity I n t ≤ upper i := by
  classical
  induction i using Nat.strong_induction_on generalizing t with
  | h i ih =>
    by_cases hi : i = 0
    · subst i
      have ht' : t < step := by simpa only [Nat.cast_zero, zero_add, mul_one] using ht.2
      rw [cubeRootCofactorDensity_eq_zero_of_lt hstep hLower n ht']
      exact hUpper 0
    have hi' : 0 < i := Nat.pos_of_ne_zero hi
    have hA : 0 ≤ t := (mul_nonneg hstep.le (Nat.cast_nonneg _)).trans ht.1
    let F := I.indicator (fun x => cubeRootCofactorDensity I n (t - x))
    let cells (b : ℕ × ℕ) := Finset.Ico (i - b.2) (i + 1 - b.1)
    let U (j : ℕ) (x : ℝ) := (cubeRootExponentCell step j).indicator (fun _ => upper j) (t - x)
    let G (x : ℝ) := ∑ b ∈ bands, ∑ j ∈ cells b, U j x
    have hF : Integrable F := (integrable_indicator_iff hI).mpr
      (integrableOn_cubeRootCofactorDensity_sub hI hstep hLower n t)
    have hU₀ (j : ℕ) (x : ℝ) : 0 ≤ U j x := Set.indicator_nonneg (fun _ _ => hUpper j) _
    have hU (j : ℕ) : Integrable (U j) := by
      have hCell : Integrable ((cubeRootExponentCell step j).indicator (fun _ => upper j)) := by
        refine (integrable_indicator_iff (show MeasurableSet (cubeRootExponentCell step j) from measurableSet_Ico)).mpr
          (integrableOn_const ?_)
        rw [cubeRootExponentCell, Real.volume_Ico]
        exact ENNReal.ofReal_ne_top
      exact ((Measure.measurePreserving_sub_left (volume : Measure ℝ) t).integrable_comp_emb
        (MeasurableEquiv.subLeft t).measurableEmbedding).mpr hCell
    have hG : Integrable G := integrable_finsetSum _ (fun b _ => integrable_finsetSum _ (fun j _ => hU j))
    have hG₀ (x : ℝ) : 0 ≤ G x := Finset.sum_nonneg (fun b _ => Finset.sum_nonneg (fun j _ => hU₀ j x))
    have hFG (x : ℝ) : F x ≤ G x := by
      by_cases hx : x ∈ I
      · change I.indicator (fun x => cubeRootCofactorDensity I n (t - x)) x ≤ G x
        rw [Set.indicator_of_mem hx]
        by_cases htx : 0 ≤ t - x
        · obtain ⟨b, hb, hbx⟩ := hCover x hx
          obtain ⟨j, hj, hjx⟩ := cubeRootExponentCell_sub_mem hstep ht hbx htx
          have hjlt : j < i := by
            have h := (Finset.mem_Ico.mp hj).2
            have hlo := hBand b hb
            omega
          calc
            _ ≤ upper j := ih j hjlt (hjlt.le.trans hIndex) hjx
            _ = U j x := (Set.indicator_of_mem hjx (fun _ : ℝ => upper j)).symm
            _ ≤ ∑ l ∈ cells b, U l x := Finset.single_le_sum (fun l _ => hU₀ l x) hj
            _ ≤ G x := Finset.single_le_sum (fun c _ => Finset.sum_nonneg (fun l _ => hU₀ l x)) hb
        · rw [cubeRootCofactorDensity_eq_zero_of_lt hstep hLower n ((lt_of_not_ge htx).trans hstep)]
          exact hG₀ x
      · simpa only [F, Set.indicator_of_notMem hx] using hG₀ x
    have hUIntegral (j : ℕ) : (∫ x, U j x) = step * upper j := by
      have hPres : MeasurePreserving (MeasurableEquiv.subLeft t) volume volume :=
        Measure.measurePreserving_sub_left volume t
      have hCell : MeasurableSet (cubeRootExponentCell step j) := measurableSet_Ico
      change (∫ x, (cubeRootExponentCell step j).indicator (fun _ => upper j) ((MeasurableEquiv.subLeft t) x)) = _
      rw [hPres.integral_comp (MeasurableEquiv.subLeft t).measurableEmbedding, integral_indicator hCell,
        setIntegral_const, smul_eq_mul, measureReal_def, cubeRootExponentCell, Real.volume_Ico,
        show step * ((j : ℝ) + 1) - step * j = step by ring, ENNReal.toReal_ofReal hstep.le]
    have hConvolution : (∫ x in I, cubeRootCofactorDensity I n (t - x)) ≤
        step * (∑ b ∈ bands, ∑ j ∈ cells b, upper j) := by
      rw [← integral_indicator hI]
      change (∫ x, F x) ≤ _
      refine (integral_mono hF hG hFG).trans_eq ?_
      unfold G
      rw [integral_finsetSum _ (fun b _ => integrable_finsetSum _ (fun j _ => hU j))]
      simp_rw [integral_finsetSum _ (fun j _ => hU j), hUIntegral, ← Finset.mul_sum]
    refine le_of_mul_le_mul_left ?_ (mul_pos hstep (Nat.cast_pos.mpr hi'))
    calc
      step * i * cubeRootCofactorDensity I n t ≤ t * cubeRootCofactorDensity I n t :=
        mul_le_mul_of_nonneg_right ht.1 (cubeRootCofactorDensity_nonneg hstep hLower n t)
      _ ≤ I.indicator (fun _ => 1) t + ∫ x in I, cubeRootCofactorDensity I n (t - x) :=
        cubeRootCofactorDensity_le_recurrence hI hstep hLower n hA
      _ ≤ single i + step * (∑ b ∈ bands, ∑ j ∈ cells b, upper j) := add_le_add (hSingle i t ht) hConvolution
      _ ≤ _ := hTable i hIndex hi'

/-- The union of the allowed half-open grid bands. -/
def cubeRootCofactorGridBands (step : ℝ) (bands : Finset (ℕ × ℕ)) : Set ℝ :=
  ⋃ b ∈ bands, Set.Ico (step * b.1) (step * b.2)

/-- The one-prime term of the cofactor recurrence at a grid cell. -/
def cubeRootCofactorGridSingle (bands : Finset (ℕ × ℕ)) (i : ℕ) : ℕ :=
  if (bands.filter fun b => b.1 ≤ i ∧ i < b.2).Nonempty then 1 else 0

/-- The integer upper sums of the rational certificate give an analytic cofactor
bound after scaling by the grid width, subdivisions and rounding unit. -/
theorem cubeRootCofactorDensity_le_grid_integer {step : ℝ} (hstep : 0 < step)
    (bands : Finset (ℕ × ℕ)) (hBand : ∀ b ∈ bands, 1 ≤ b.1)
    {subdivisions unit lastCell : ℕ} (hSubdivisions : 0 < subdivisions) (hUnit : 0 < unit)
    (upper : ℕ → ℕ) (hTable : ∀ i ≤ lastCell, 0 < i →
      cubeRootCofactorGridSingle bands i * (subdivisions * unit) +
        (∑ b ∈ bands, ∑ j ∈ Finset.Ico (i - b.2) (i + 1 - b.1), upper j) ≤ i * upper i)
    (n i : ℕ) (hi : i ≤ lastCell) {t : ℝ} (ht : t ∈ cubeRootExponentCell step i) :
    cubeRootCofactorDensity (cubeRootCofactorGridBands step bands) n t ≤
      (upper i : ℝ) / (step * (subdivisions * unit : ℕ)) := by
  let I := cubeRootCofactorGridBands step bands
  let scale : ℝ := step * (subdivisions * unit : ℕ)
  have hscale : 0 < scale := mul_pos hstep (Nat.cast_pos.mpr (Nat.mul_pos hSubdivisions hUnit))
  have hI : MeasurableSet I :=
    MeasurableSet.iUnion fun b => MeasurableSet.iUnion fun _ => measurableSet_Ico
  have hCover : ∀ x ∈ I, ∃ b ∈ bands, x ∈ Set.Ico (step * b.1) (step * b.2) := by
    intro x hx
    simp only [I, cubeRootCofactorGridBands, Set.mem_iUnion] at hx
    obtain ⟨b, hb, hbx⟩ := hx
    exact ⟨b, hb, hbx⟩
  have hLower : I ⊆ Set.Ici step := by
    intro x hx
    obtain ⟨b, hb, hx⟩ := hCover x hx
    have h : (1 : ℝ) ≤ b.1 := by exact_mod_cast hBand b hb
    exact (by simpa only [mul_one] using mul_le_mul_of_nonneg_left h hstep.le : step ≤ step * b.1).trans hx.1
  refine cubeRootCofactorDensity_le_grid hI hstep hLower bands hBand hCover
    (fun j => (cubeRootCofactorGridSingle bands j : ℝ)) (fun j => (upper j : ℝ) / scale)
    (fun j => div_nonneg (Nat.cast_nonneg _) hscale.le) ?_ ?_ n i hi ht
  · intro j x hx
    by_cases h : x ∈ I
    · obtain ⟨b, hb, hx'⟩ := hCover x h
      have hLo : b.1 ≤ j := by
        by_contra! hLo
        have h' : (j : ℝ) + 1 ≤ b.1 := by exact_mod_cast Nat.succ_le_of_lt hLo
        exact (not_lt_of_ge ((mul_le_mul_of_nonneg_left h' hstep.le).trans hx'.1)) hx.2
      have hHi : j < b.2 := by
        by_contra! hHi
        have h' : (b.2 : ℝ) ≤ j := by exact_mod_cast hHi
        exact (not_lt_of_ge ((mul_le_mul_of_nonneg_left h' hstep.le).trans hx.1)) hx'.2
      have hSingle : (bands.filter fun b => b.1 ≤ j ∧ j < b.2).Nonempty :=
        ⟨b, Finset.mem_filter.mpr ⟨hb, hLo, hHi⟩⟩
      simp only [Set.indicator_of_mem h, cubeRootCofactorGridSingle, ite_eq_left hSingle, Nat.cast_one, le_refl]
    · rw [Set.indicator_of_notMem h]
      exact Nat.cast_nonneg _
  · intro j hj hj₀
    let single := cubeRootCofactorGridSingle bands j
    let total : ℕ := ∑ b ∈ bands, ∑ m ∈ Finset.Ico (j - b.2) (j + 1 - b.1), upper m
    have h' : (single : ℝ) * (subdivisions * unit : ℕ) + total ≤ (j : ℝ) * upper j := by
      exact_mod_cast hTable j hj hj₀
    have hSum : (∑ b ∈ bands, ∑ m ∈ Finset.Ico (j - b.2) (j + 1 - b.1), (upper m : ℝ) / scale) =
        (total : ℝ) / scale := by
      unfold total
      push_cast
      simp_rw [← Finset.sum_div]
    change (single : ℝ) + step * (∑ b ∈ bands, ∑ m ∈ Finset.Ico (j - b.2) (j + 1 - b.1), (upper m : ℝ) / scale) ≤
      step * j * ((upper j : ℝ) / scale)
    rw [hSum, ← mul_div_assoc (step * (j : ℝ))]
    apply (le_div_iff₀ hscale).mpr
    calc
      ((single : ℝ) + step * ((total : ℝ) / scale)) * scale =
          step * ((single : ℝ) * (subdivisions * unit : ℕ) + total) := by
        rw [add_mul, mul_assoc step, div_mul_cancel₀ _ hscale.ne']
        dsimp only [scale]
        ring
      _ ≤ step * ((j : ℝ) * upper j) := mul_le_mul_of_nonneg_left h' hstep.le
      _ = _ := by ring

/-- Measurable equivalence concatenating two finite real-coordinate vectors. -/
private def cubeRootAppendEquiv (r s : ℕ) :
    (Fin r → ℝ) × (Fin s → ℝ) ≃ᵐ (Fin (r + s) → ℝ) :=
  (MeasurableEquiv.sumPiEquivProdPi (fun _ : Fin r ⊕ Fin s => ℝ)).symm.trans
    (MeasurableEquiv.piCongrLeft (fun _ : Fin (r + s) => ℝ) finSumFinEquiv)
/-- The measurable concatenation equivalence acts by appending the coordinate vectors. -/
private theorem cubeRootAppendEquiv_apply {r s : ℕ} (a : Fin r → ℝ) (b : Fin s → ℝ) :
    cubeRootAppendEquiv r s (a, b) = Fin.append a b := by
  funext i
  refine Fin.addCases (fun j => ?_) (fun j => ?_) i
  · rw [Fin.append_left, ← finSumFinEquiv_apply_left]
    exact Equiv.piCongrLeft_sumInl (fun _ : Fin (r + s) => ℝ) finSumFinEquiv a b j
  · rw [Fin.append_right, ← finSumFinEquiv_apply_right]
    exact Equiv.piCongrLeft_sumInr (fun _ : Fin (r + s) => ℝ) finSumFinEquiv a b j
/-- Concatenation carries product Lebesgue measure to Lebesgue measure on the combined coordinates. -/
private theorem measurePreserving_cubeRootAppendEquiv (r s : ℕ) : MeasurePreserving (cubeRootAppendEquiv r s)
    ((volume : Measure (Fin r → ℝ)).prod (volume : Measure (Fin s → ℝ))) volume :=
  (volume_measurePreserving_piCongrLeft (fun _ : Fin (r + s) => ℝ) (finSumFinEquiv : Fin r ⊕ Fin s ≃ Fin (r + s))).comp
    (volume_measurePreserving_sumPiEquivProdPi_symm (fun _ : Fin r ⊕ Fin s => ℝ))
/-- Give the coordinates of a simplex lift after concatenating two blocks of free coordinates. -/
theorem cubeRootSimplexLift_append {r s : ℕ} (t : ℝ) (a : Fin r → ℝ) (b : Fin s → ℝ) :
    cubeRootSimplexLift t (Fin.append a b) = Fin.append (m := r) (n := s + 1) a (cubeRootSimplexLift (t - ∑ i, a i) b) := by
  have hSum : (∑ i, Fin.append (m := r) (n := s + 1) a (cubeRootSimplexLift (t - ∑ j, a j) b) i) = t := by
    rw [Fin.sum_univ_add]
    simp only [Fin.append_left, Fin.append_right, cubeRootSimplexLift_sum, add_sub_cancel]
  have hProj : cubeRootSimplexProjection (Fin.append (m := r) (n := s + 1) a (cubeRootSimplexLift (t - ∑ j, a j) b)) =
      Fin.append (m := r) (n := s) a b := by
    funext i
    refine Fin.addCases (fun j => ?_) (fun j => ?_) i
    · simp only [cubeRootSimplexProjection, Fin.castSucc_castAdd, Fin.append_left]
    · simp only [cubeRootSimplexProjection, ← Fin.natAdd_castSucc, Fin.append_right, cubeRootSimplexLift, Fin.snoc_castSucc]
  rw [← hProj, cubeRootSimplexLift_projection hSum]

/-- Normalize the full slice and split off the marked coordinates without a Jacobian. -/
theorem cubeRootSimplexIntegral_split {r s : ℕ} (t : ℝ) (f : (Fin (r + s + 1) → ℝ) → ℝ)
    (hf : Integrable (fun y => f (cubeRootSimplexLift t y))) :
    let g : (Fin r → ℝ) × (Fin s → ℝ) → ℝ := fun z =>
      f (Fin.append (m := r) (n := s + 1) z.1 (cubeRootSimplexLift (t - ∑ i, z.1 i) z.2))
    Integrable g ((volume : Measure (Fin r → ℝ)).prod (volume : Measure (Fin s → ℝ))) ∧
      (∫ y, f (cubeRootSimplexLift t y)) = ∫ a : Fin r → ℝ, ∫ b : Fin s → ℝ, g (a, b) := by
  intro g
  let E := cubeRootAppendEquiv r s
  have h : MeasurePreserving E ((volume : Measure (Fin r → ℝ)).prod (volume : Measure (Fin s → ℝ))) volume :=
    measurePreserving_cubeRootAppendEquiv r s
  let F (y : Fin (r + s) → ℝ) := f (cubeRootSimplexLift t y)
  have hEq (z : (Fin r → ℝ) × (Fin s → ℝ)) : F (E z) = g z := by
    rcases z with ⟨a, b⟩
    simp only [E, F, cubeRootAppendEquiv_apply, cubeRootSimplexLift_append, g]
  have hInt : Integrable g ((volume : Measure (Fin r → ℝ)).prod (volume : Measure (Fin s → ℝ))) := by
    have hComp : Integrable (fun z => F (E z)) ((volume : Measure (Fin r → ℝ)).prod (volume : Measure (Fin s → ℝ))) :=
      (h.integrable_comp_emb E.measurableEmbedding).mpr hf
    exact hComp.congr (Filter.Eventually.of_forall hEq)
  refine ⟨hInt, ?_⟩
  have hChange := (h.integral_comp E.measurableEmbedding F).symm
  simp only [hEq] at hChange
  exact hChange.trans (integral_prod g hInt)

/-- A separate admissible cofactor set can be used above every marked point. -/
theorem cubeRootSimplexIntegral_sum_le_fiberCofactor {r : ℕ} (limit : ℕ)
    (f : ∀ s : ℕ, (Fin (r + s + 1) → ℝ) → ℝ)
    (hf : ∀ s ∈ Finset.range limit, Integrable (fun y => f s (cubeRootSimplexLift 1 y)))
    {K : Set (Fin r → ℝ)} (hK : IsCompact K) (hKP : ∀ a ∈ K, ∀ i, 0 < a i)
    {I : (Fin r → ℝ) → Set ℝ} (hI : ∀ a, MeasurableSet (I a)) {w C B : ℝ} (hw : 0 < w) (hLower : ∀ a, I a ⊆ Set.Ici w)
    (hC : 0 ≤ C)
    (hWeight : ∀ s ∈ Finset.range limit, ∀ (a : Fin r → ℝ) (b : Fin s → ℝ),
      f s (Fin.append (m := r) (n := s + 1) a (cubeRootSimplexLift (1 - ∑ i, a i) b)) ≤
        (C * K.indicator (fun a => ∏ i, (a i)⁻¹) a) * cubeRootCofactorHarmonic (I a) s (1 - ∑ i, a i) b)
    (hBound : ∀ a ∈ K, cubeRootCofactorDensity (I a) limit (1 - ∑ i, a i) ≤ B) :
    (∑ s ∈ Finset.range limit, (∫ y, f s (cubeRootSimplexLift 1 y)) / ((s + 1).factorial : ℝ)) ≤
      (C * B) * ∫ a in K, ∏ i, (a i)⁻¹ := by
  let G (s : ℕ) (z : (Fin r → ℝ) × (Fin s → ℝ)) :=
    f s (Fin.append (m := r) (n := s + 1) z.1 (cubeRootSimplexLift (1 - ∑ i, z.1 i) z.2))
  let P := K.indicator (fun a => ∏ i, (a i)⁻¹)
  have hP₀ (a : Fin r → ℝ) : 0 ≤ P a :=
    Set.indicator_nonneg (fun a ha => Finset.prod_nonneg (fun i _ => inv_nonneg.mpr (hKP a ha i).le)) _
  have hP : Integrable P := by
    apply (integrable_indicator_iff hK.measurableSet).mpr
    have hPC : ContinuousOn (fun a : Fin r → ℝ => ∏ i, (a i)⁻¹) K :=
      continuousOn_finsetProd _ (fun i _ => (continuous_apply i).continuousOn.inv₀ (fun a ha => (hKP a ha i).ne'))
    exact hPC.integrableOn_compact hK
  have hSplit (s) (hs : s ∈ Finset.range limit) := cubeRootSimplexIntegral_split 1 (f s) (hf s hs)
  have hInt (s) (hs : s ∈ Finset.range limit) : Integrable (fun a => (∫ b, G s (a, b)) / ((s + 1).factorial : ℝ)) :=
    ((hSplit s hs).1.integral_prod_left).div_const _
  have hInner (s) (hs : s ∈ Finset.range limit) : ∀ᵐ a : Fin r → ℝ,
      (∫ b, G s (a, b)) ≤ (C * P a) * cubeRootCofactorPowerDensity (I a) s (1 - ∑ i, a i) := by
    filter_upwards [(hSplit s hs).1.prod_right_ae] with a ha
    calc
      _ ≤ ∫ b, (C * P a) * cubeRootCofactorHarmonic (I a) s (1 - ∑ i, a i) b := by
        exact integral_mono ha ((integrable_cubeRootCofactorHarmonic (hI a) hw (hLower a) s _).const_mul _) (hWeight s hs a)
      _ = _ := integral_const_mul _ _
  have hInnerAll : ∀ᵐ a : Fin r → ℝ, ∀ s ∈ Finset.range limit,
      (∫ b, G s (a, b)) ≤ (C * P a) * cubeRootCofactorPowerDensity (I a) s (1 - ∑ i, a i) := by
    refine ae_all_iff.mpr fun s => ?_
    by_cases hs : s ∈ Finset.range limit
    · exact (hInner s hs).mono (fun a h _ => h)
    · exact Filter.Eventually.of_forall (fun _ h => (hs h).elim)
  have hPoint : ∀ᵐ a : Fin r → ℝ,
      (∑ s ∈ Finset.range limit, (∫ b, G s (a, b)) / ((s + 1).factorial : ℝ)) ≤ (C * B) * P a := by
    filter_upwards [hInnerAll] with a ha
    calc
      _ ≤ ∑ s ∈ Finset.range limit,
          (C * P a) * cubeRootCofactorPowerDensity (I a) s (1 - ∑ i, a i) / ((s + 1).factorial : ℝ) :=
        Finset.sum_le_sum (fun s hs => div_le_div_of_nonneg_right (ha s hs) (Nat.cast_nonneg _))
      _ = (C * P a) * cubeRootCofactorDensity (I a) limit (1 - ∑ i, a i) := by
        unfold cubeRootCofactorDensity
        simp only [Finset.mul_sum, mul_div_assoc]
      _ ≤ _ := by
        by_cases haK : a ∈ K
        · calc
            _ ≤ (C * P a) * B := mul_le_mul_of_nonneg_left (hBound a haK) (mul_nonneg hC (hP₀ a))
            _ = _ := by ring
        · simp only [P, Set.indicator_of_notMem haK, mul_zero, zero_mul, le_refl]
  calc
    _ = ∫ a, ∑ s ∈ Finset.range limit, (∫ b, G s (a, b)) / ((s + 1).factorial : ℝ) := by
      rw [integral_finsetSum _ hInt]
      refine Finset.sum_congr rfl (fun s hs => ?_)
      rw [(hSplit s hs).2, MeasureTheory.integral_div]
    _ ≤ ∫ a, (C * B) * P a := integral_mono_ae (integrable_finsetSum _ hInt) (hP.const_mul _) hPoint
    _ = _ := by rw [integral_const_mul, integral_indicator hK.measurableSet]

/-- Given a cap on the residual density in a marked region, the full truncated
integral is bounded by that cap times the harmonic mass of the projection. -/
theorem cubeRootSimplexIntegral_sum_le_markedCofactor {r : ℕ} (limit : ℕ)
    (f : ∀ s : ℕ, (Fin (r + s + 1) → ℝ) → ℝ)
    (hf : ∀ s ∈ Finset.range limit, Integrable (fun y => f s (cubeRootSimplexLift 1 y)))
    {K : Set (Fin r → ℝ)} (hK : IsCompact K) (hKP : ∀ a ∈ K, ∀ i, 0 < a i)
    {I : Set ℝ} (hI : MeasurableSet I) {w C B : ℝ} (hw : 0 < w) (hLower : I ⊆ Set.Ici w)
    (hC : 0 ≤ C)
    (hWeight : ∀ s ∈ Finset.range limit, ∀ (a : Fin r → ℝ) (b : Fin s → ℝ),
      f s (Fin.append (m := r) (n := s + 1) a (cubeRootSimplexLift (1 - ∑ i, a i) b)) ≤
        (C * K.indicator (fun a => ∏ i, (a i)⁻¹) a) * cubeRootCofactorHarmonic I s (1 - ∑ i, a i) b)
    (hBound : ∀ a ∈ K, cubeRootCofactorDensity I limit (1 - ∑ i, a i) ≤ B) :
    (∑ s ∈ Finset.range limit, (∫ y, f s (cubeRootSimplexLift 1 y)) / ((s + 1).factorial : ℝ)) ≤
      (C * B) * ∫ a in K, ∏ i, (a i)⁻¹ := by
  exact cubeRootSimplexIntegral_sum_le_fiberCofactor (I := fun _ => I) limit f hf hK hKP
    (fun _ => hI) hw (fun _ => hLower) hC hWeight hBound

end LeanGoldbach
