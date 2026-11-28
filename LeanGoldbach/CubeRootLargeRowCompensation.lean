/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootLargeRegions
import LeanGoldbach.CubeRootOrderedBox
import LeanGoldbach.CubeRootCofactorDensity

/-! Harmonic projection and cofactor budgets for the 26-atom compensation. -/

noncomputable section

open Finset MeasureTheory
open scoped ContDiff

namespace LeanGoldbach

/-- A uniform envelope for any finite number of cofactor atoms. Only their
positive lower cutoff is used, so deleting further exponent bands is harmless. -/
theorem cubeRootCofactorDensity_le_inv {I : Set ℝ} (hI : MeasurableSet I) {w : ℝ} (hw : 0 < w)
    (hLower : I ⊆ Set.Ici w) (n : ℕ) (t : ℝ) : cubeRootCofactorDensity I n t ≤ w⁻¹ := by
  induction n generalizing t with
  | zero => simpa [cubeRootCofactorDensity] using (inv_nonneg.mpr hw.le)
  | succ n ih =>
    by_cases ht : t < w
    · rw [cubeRootCofactorDensity_eq_zero_of_lt hw hLower _ ht]
      exact inv_nonneg.mpr hw.le
    have hwt : w ≤ t := le_of_not_gt ht
    let J := Set.Icc w t
    let U := J.indicator (fun _ => w⁻¹)
    have hMeas : MeasurableSet J := measurableSet_Icc
    have hInt : Integrable U := (integrable_indicator_iff hMeas).mpr (integrableOn_const (measure_Icc_lt_top.ne))
    have hBound : (∫ x in I, cubeRootCofactorDensity I n (t-x)) ≤ ∫ x, U x := by
      rw [← integral_indicator hI]
      apply integral_mono ((integrable_indicator_iff hI).mpr (integrableOn_cubeRootCofactorDensity_sub hI hw hLower n t)) hInt
      intro x
      by_cases hx : x ∈ I
      · rw [Set.indicator_of_mem hx]
        by_cases hxJ : x ∈ J
        · simpa only [U, Set.indicator_of_mem hxJ] using ih (t-x)
        · have hxw := hLower hx
          have htx : t < x := lt_of_not_ge (fun h => hxJ ⟨hxw,h⟩)
          rw [cubeRootCofactorDensity_eq_zero_of_lt hw hLower _ (by linarith only [htx, hw])]
          exact (Set.indicator_of_notMem hxJ _).symm.le
      · rw [Set.indicator_of_notMem hx]
        exact Set.indicator_nonneg (fun _ _ => inv_nonneg.mpr hw.le) x
    have hVol : (∫ x, U x) = (t-w) * w⁻¹ := by
      rw [show (∫ x, U x) = ∫ _ in Set.Icc w t, w⁻¹ from integral_indicator hMeas,
        setIntegral_const, smul_eq_mul, Real.volume_real_Icc_of_le hwt]
    have hOne : I.indicator (fun _ => (1:ℝ)) t ≤ 1 := by by_cases h : t ∈ I <;> simp [h]
    have h := (cubeRootCofactorDensity_recurrence hI hw hLower n t).le.trans
      (add_le_add hOne (hBound.trans_eq hVol))
    apply (mul_le_mul_iff_of_pos_left (hw.trans_le hwt)).mp
    calc
      _ ≤ 1 + (t-w) * w⁻¹ := h
      _ = _ := by rw [sub_mul, mul_inv_cancel₀ hw.ne']; ring

/-- Bound the projected marks of a 26-atom cell by the ordered box obtained
from the nine-subset inequalities. The labels need not form a prefix. -/
theorem cubeRoot31_region26_projection_le (p : CubeRootParameters .saving31Over200)
    {short : Finset (Finset (Fin 26))} {K : Set (Fin 26 → ℝ)} (hK : K ⊆ cubeRootClosedRegion p short)
    (I : Finset (Fin 26)) :
    (∫ a in cubeRootMarkProjection I '' K, ∏ i, (a i)⁻¹) ≤
      (4/21 : ℝ)^I.card / (I.card.factorial : ℝ) := by
  let B := cubeRootOrderedBox I.card (7/200) (1/24)
  have hSub : cubeRootMarkProjection I '' K ⊆ B := by
    rintro _ ⟨θ,hθ,rfl⟩
    refine ⟨(hK hθ).2.1.comp (I.orderEmbOfFin rfl).monotone, fun i => ?_, fun i => ?_⟩
    · exact (cubeRoot31_region26_coordinate p (hK hθ) _).1
    · exact (cubeRoot31_region26_coordinate p (hK hθ) _).2
  have hNonneg : 0 ≤ᵐ[volume.restrict B] fun a => ∏ i, (a i)⁻¹ :=
    (ae_restrict_mem (isCompact_cubeRootOrderedBox _ _ _).measurableSet).mono (fun _ h =>
      prod_nonneg (fun i _ => inv_nonneg.mpr (le_trans (by norm_num : (0 : ℝ) ≤ 7/200) (h.2.1 i))))
  have hInt := setIntegral_mono_set (integrableOn_orderedBox_harmonic _ (by norm_num : (0 : ℝ) < 7/200))
    hNonneg hSub.eventuallySubset
  refine hInt.trans ?_
  rw [integral_cubeRootOrderedBox_harmonic _ (by norm_num) (by norm_num), ← Real.log_div (by norm_num) (by norm_num)]
  apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg _)
  apply pow_le_pow_left₀ (Real.log_nonneg (by norm_num))
  exact (Real.log_le_sub_one_of_pos (by norm_num)).trans (by norm_num)
/-- Records the seventeen marked labels, negative multiplier, nonzero mask and single compensation unit of the 26-factor row. -/
private theorem region26_rowData {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 26) :
    (r.marks 26).card = 17 ∧ r.coefficient = -4716980032050 ∧ r.compensationUnits = 1 ∧ r.markBits ≠ 0 := by
  simp only [cubeRoot31MarkRows, List.mem_singleton] at hr
  subst r
  decide +kernel

/-- A cofactor cutoff of 1/40 already leaves room within the recorded 10⁻¹²
compensation budget for the harmonic mass of the closed projected cell. -/
theorem cubeRoot31_region26_compensation_budget (p : CubeRootParameters .saving31Over200)
    {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 26) {I : Set ℝ} (hI : MeasurableSet I)
    (hAtoms : I ⊆ Set.Ici (1/40)) (n : ℕ) (t : ℝ) :
    |(r.coefficient : ℝ)| * (∫ a in cubeRootMarkProjection (r.marks 26) '' r.cell 25 p 0, ∏ i, (a i)⁻¹) *
      cubeRootCofactorDensity I n t ≤ (r.compensationUnits : ℝ) / 10^12 := by
  have hProjection := cubeRoot31_region26_projection_le p (r.cell_subset 25 p 0) (r.marks 26)
  have hDensity := cubeRootCofactorDensity_le_inv hI (by norm_num : (0 : ℝ) < 1/40) hAtoms n t
  have h := mul_le_mul (mul_le_mul_of_nonneg_left hProjection (abs_nonneg (r.coefficient : ℝ))) hDensity
    (cubeRootCofactorDensity_nonneg (by norm_num : (0 : ℝ) < 1/40) hAtoms n t)
    (mul_nonneg (abs_nonneg (r.coefficient : ℝ)) (by positivity))
  refine h.trans ?_
  obtain ⟨hCard, hCoeff, hUnits, _⟩ := region26_rowData hr
  rw [hCard, hCoeff, hUnits]
  norm_num [Nat.factorial_succ]

/-- Changing the logarithmic normalization of every marked exponent by the
same positive factor preserves its harmonic integral. -/
theorem integral_cubeRoot_mark_harmonic_smul {k : ℕ} (w : (Fin k → ℝ) → ℝ) {s : ℝ} (hs : 0 < s) :
    (∫ a, w (s • a) * ∏ i, (a i)⁻¹) = ∫ a, w a * ∏ i, (a i)⁻¹ := by
  let F (a : Fin k → ℝ) := w a * ∏ i, (a i)⁻¹
  have h (a : Fin k → ℝ) : w (s • a) * ∏ i, (a i)⁻¹ = s^k * F (s • a) := by
    simp only [F, Pi.smul_apply, smul_eq_mul, mul_inv_rev, prod_mul_distrib, prod_const, card_univ,
      Fintype.card_fin, inv_pow]
    field_simp
  simp_rw [h]
  rw [integral_const_mul, Measure.integral_comp_smul_of_nonneg volume F s (hR := hs.le)]
  simp [smul_eq_mul, hs.ne', F]

/-- A compact neighborhood of the projected 26-atom cell pays for the
support of the very same smooth mark that covers its discrete coefficients. -/
theorem cubeRoot31_region26_smooth_cover_budget (p : CubeRootParameters .saving31Over200)
    {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 26) {η : ℝ} (hη : 0 < η) :
    ∃ (L : Set (Fin (r.marks 26).card → ℝ)) (w : (Fin (r.marks 26).card → ℝ) → ℝ),
      IsCompact L ∧ (∀ a ∈ L, ∀ i, 0 < a i) ∧ ContDiff ℝ ∞ w ∧ (∀ a, w a ∈ Set.Icc 0 1) ∧
      (∀ a, w a ≠ 0 → a ∈ L ∧ (∑ i, a i) < 1 - p.lower) ∧
      (|(r.coefficient : ℝ)| * 40) * (∫ a in L, ∏ i, (a i)⁻¹) ≤ (r.compensationUnits : ℝ) / 10^12 ∧
      ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) →
        (n : ℝ) ≤ 2 * x.X → Squarefree n → ∀ part : RoughLogPart,
        cubeRootWindowCoefficient x p part (r.directWindow 25 p hη) n ≤
          cubeRootMarkedCoefficient x p p.compensationRoughExponent
            (cubeRootProjectedMarkWeight (fun a => part.multiplier (r.coefficient : ℝ) * w a)) n := by
  obtain ⟨hCard, hCoeff, hUnits, hBits⟩ := region26_rowData hr
  let P := cubeRootMarkProjection (r.marks 26) '' r.cell 25 p 0
  have hP : IsCompact P := (r.cell_compact 25 p 0).image
    (continuous_pi (fun j => continuous_apply ((r.marks 26).orderEmbOfFin rfl j)))
  have hLower : ∀ a ∈ P, ∀ i, 1/32 < a i := by
    rintro _ ⟨θ,hθ,rfl⟩ i
    have hi := cubeRoot31_region26_coordinate p (r.cell_subset _ p 0 hθ) ((r.marks 26).orderEmbOfFin rfl i)
    exact (by norm_num : (1/32 : ℝ) < 7/200).trans_le hi.1
  have hε : (0 : ℝ) < 1/10^28 := by norm_num
  obtain ⟨U, hU, hPU, hPos, hCost⟩ := cubeRootProjection_harmonic_neighborhood hP
    (by norm_num : (0 : ℝ) < 1/32) hLower hε
  obtain ⟨L, hL, hPL, hLU⟩ := exists_compact_between hP hU hPU
  obtain ⟨w, hSmooth, hRange, hSupport, _, hCover⟩ := eventually_cubeRoot31_selectedRow_covers
    (k := 25) (by decide) hr hBits p hη hε isOpen_interior hPL
  refine ⟨L, w, hL, fun a ha i => (by norm_num : (0 : ℝ) < 1/32).trans (hPos a (hLU ha) i),
    hSmooth, hRange, fun a ha => ⟨interior_subset (hSupport a ha).1, (hSupport a ha).2⟩, ?_, ?_⟩
  · let ind := L.indicator (fun _ => (1 : ℝ))
    have hMass := hCost ind (measurable_const.indicator hL.measurableSet)
      (fun a => by by_cases ha : a ∈ L <;> simp [ind, ha]) (fun a ha => hLU (Set.mem_of_indicator_ne_zero ha))
    have hInt : (∫ a, ind a * ∏ i, (a i)⁻¹) = ∫ a in L, ∏ i, (a i)⁻¹ := by
      rw [← integral_indicator hL.measurableSet]
      apply integral_congr_ae
      exact Filter.Eventually.of_forall (fun a => by by_cases ha : a ∈ L <;> simp [ind, ha])
    have hProj := cubeRoot31_region26_projection_le p (r.cell_subset 25 p 0) (r.marks 26)
    have hCap := hInt.symm.le.trans (hMass.trans (add_le_add hProj (le_refl (1/10^28 : ℝ))))
    refine (mul_le_mul_of_nonneg_left hCap (mul_nonneg (abs_nonneg (r.coefficient : ℝ)) (by norm_num : (0:ℝ) ≤ 40))).trans ?_
    rw [hCard, hCoeff, hUnits]
    norm_num [Nat.factorial_succ]
  · simpa only [cubeRoot31_region26_multiplier hr] using hCover

end LeanGoldbach
