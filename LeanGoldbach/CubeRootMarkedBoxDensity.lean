/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootIntervalCofactorDensity
import LeanGoldbach.CubeRootMarkedBoxCost
import LeanGoldbach.CubeRootPatternCoefficients
import LeanGoldbach.CubeRootProjectionSmoothing
import LeanGoldbach.CubeRootClosedRowComparison

/-! A closed row's certified projection pays for every smooth weight supported
in a single open neighborhood, for both signs of the comparison. -/

noncomputable section

open Finset MeasureTheory
open scoped ContDiff

namespace LeanGoldbach
/-- A projected neighborhood containing the row core on which supported smooth marks obey the row's density budget. -/
structure CubeRoot31PaidNeighborhood (p : CubeRootParameters .saving31Over200) (d : ℕ)
    (r : CubeRoot31MarkRow) extends CubeRoot31ProjectionNeighborhood p d r where
  card_pos : 0 < (r.marks (d+1)).card
  density : ∀ (part : RoughLogPart) (w : (Fin (r.marks (d+1)).card → ℝ) → ℝ),
    ContDiff ℝ ∞ w → (∀ a, w a ∈ Set.Icc 0 1) → (∀ a, w a ≠ 0 → a ∈ supportSet) →
    ∀ (x : Scale) {u : ℝ}, 1 < u → |Real.log u / Real.log x.X - 1| ≤ p.gap / 8 →
    cubeRootMarkedDensity x p (cubeRootProjectedMarkWeight
      (fun a => part.multiplier (cubeRootPatternMultiplier (r.pattern (d+1)) : ℝ) * w a)) u ≤
      (x.damping u * roughProductWindow x u) * ((r.compensationUnits : ℝ) / 10^12)

/-- A compact projection with a certified harmonic mass and a uniform
cofactor bound on an open neighborhood yields the actual paid row weight. -/
theorem cubeRoot31_exists_paidNeighborhood_of_open_cap {d : ℕ} (r : CubeRoot31MarkRow)
    (p : CubeRootParameters .saving31Over200) (hd : d+1 < 29) (hr : r ∈ cubeRoot31MarkRows (d+1))
    (hCells : CubeRoot31ClosedCellsCover p) (hCardPos : 0 < (r.marks (d+1)).card)
    {M B : ℝ} (hCap : 0 ≤ B)
    (hMassBound : (∫ a in cubeRootMarkProjection (r.marks (d+1)) '' r.cell d p 0, ∏ i, (a i)⁻¹) ≤ M)
    (hPrice : |(r.coefficient : ℝ)| * B * (M + 1/10^28) ≤ (r.compensationUnits : ℝ) / 10^12)
    {T : Set (Fin (r.marks (d+1)).card → ℝ)} (hT : IsOpen T)
    (hPT : cubeRootMarkProjection (r.marks (d+1)) '' r.cell d p 0 ⊆ T)
    (hDensity : ∀ (L : Set (Fin (r.marks (d+1)).card → ℝ)), IsCompact L →
      (∀ a ∈ L, ∀ i, 1/32 < a i) → L ⊆ T →
      ∀ (w : (Fin (r.marks (d+1)).card → ℝ) → ℝ) (A : ℝ), ContDiff ℝ ∞ w → 0 ≤ A →
      (∀ a, w a ∈ Set.Icc 0 A) → (∀ a, w a ≠ 0 → a ∈ L) →
      ∀ (x : Scale) {u : ℝ}, 1 < u → |Real.log u / Real.log x.X - 1| ≤ p.gap / 8 →
      cubeRootMarkedDensity x p (cubeRootProjectedMarkWeight w) u ≤
        (x.damping u * roughProductWindow x u) * ((A*B) * ∫ a in L, ∏ i, (a i)⁻¹)) :
    Nonempty (CubeRoot31PaidNeighborhood p d r) := by
  classical
  let I := r.marks (d+1)
  let P := cubeRootMarkProjection I '' r.cell d p 0
  have hP : IsCompact P := (r.cell_compact d p 0).image
    (continuous_pi (fun j => continuous_apply (I.orderEmbOfFin rfl j)))
  have hLower : ∀ a ∈ P, ∀ i, (1/32 : ℝ) < a i := by
    rintro _ ⟨b, hb, rfl⟩ i
    exact (by norm_num : (1/32 : ℝ) < 7/200).trans_le
      (p.width_bounds.1.trans ((r.cell_subset d p 0 hb).1 (I.orderEmbOfFin rfl i)).1)
  obtain ⟨V, hV, hPV, hPos, hCost⟩ := cubeRootProjection_harmonic_neighborhood hP
    (by norm_num : (0 : ℝ) < 1/32) hLower (by norm_num : (0 : ℝ) < 1/10^28)
  obtain ⟨L, hL, hPL, hLV⟩ := exists_compact_between hP (hV.inter hT) (Set.subset_inter hPV hPT)
  let W := L.indicator (fun _ => (1 : ℝ))
  have hMass := hCost W (measurable_const.indicator hL.measurableSet)
    (fun a => by by_cases ha : a ∈ L <;> simp [W, ha]) (fun a ha => (hLV (Set.mem_of_indicator_ne_zero ha)).1)
  have hIntegral : (∫ a, W a * ∏ i, (a i)⁻¹) = ∫ a in L, ∏ i, (a i)⁻¹ := by
    rw [← integral_indicator hL.measurableSet]
    refine integral_congr_ae (Filter.Eventually.of_forall (fun a => ?_))
    by_cases ha : a ∈ L <;> simp [W, ha]
  rw [hIntegral] at hMass
  have hMassCap := hMass.trans (add_le_add hMassBound (le_refl (1/10^28 : ℝ)))
  have hLarge : ∀ a ∈ L, ∀ i, (1/32 : ℝ) < a i := fun a ha i => hPos a (hLV ha).1 i
  have hPositive : ∀ a ∈ L, ∀ i, 0 < a i := fun a ha i => (by norm_num : (0:ℝ) < 1/32).trans (hLarge a ha i)
  by_cases hNonempty : (r.cell d p 0).Nonempty
  · refine ⟨⟨⟨interior L, isOpen_interior, hPL, 1/10^28, by norm_num⟩, hCardPos, ?_⟩⟩
    intro part w hSm hRange hSupp x u hu hScale
    let C := cubeRootPatternMultiplier (r.pattern (d+1))
    let A := part.multiplier (C : ℝ)
    have hA : 0 ≤ A := part.multiplier_nonneg _
    have hW (a) : A * w a ∈ Set.Icc 0 A :=
      ⟨mul_nonneg hA (hRange a).1, mul_le_of_le_one_right hA (hRange a).2⟩
    have hS (a) (ha : A * w a ≠ 0) : a ∈ L := interior_subset (hSupp a (right_ne_zero_of_mul ha))
    have hMult : A ≤ |(r.coefficient : ℝ)| := by
      have hm : |(C : ℝ)| ≤ |(r.coefficient : ℝ)| := by
        by_cases hZero : C = 0
        · simp [hZero]
        · rw [show C = r.coefficient from r.multiplier_of_closedCellsCover hd hr p hCells
              (hNonempty.mono (r.cell_subset d p 0)) hZero]
      apply le_trans _ hm
      cases part <;> simp only [A, RoughLogPart.multiplier, max_le_iff]
      · exact ⟨le_abs_self _, abs_nonneg _⟩
      · exact ⟨neg_le_abs _, abs_nonneg _⟩
    have hMassNonneg : 0 ≤ ∫ a in L, ∏ i, (a i)⁻¹ :=
      setIntegral_nonneg hL.measurableSet (fun a ha => prod_nonneg (fun i _ => inv_nonneg.mpr (hPositive a ha i).le))
    have hFinal := (mul_le_mul (mul_le_mul_of_nonneg_right hMult hCap) hMassCap hMassNonneg
      (mul_nonneg (abs_nonneg _) hCap)).trans hPrice
    apply le_trans _ (mul_le_mul_of_nonneg_left hFinal (mul_nonneg (Real.exp_nonneg _) (Real.smoothTransition.nonneg _)))
    exact hDensity L hL hLarge (fun _ ha => (hLV ha).2) (fun a => A * w a) A (contDiff_const.mul hSm)
      hA hW hS x hu hScale
  · have hEmpty := Set.not_nonempty_iff_eq_empty.mp hNonempty
    refine ⟨⟨⟨∅, isOpen_empty, by simp [hEmpty], 1/10^28, by norm_num⟩, hCardPos, ?_⟩⟩
    intro part w hSm hRange hSupp x u hu hScale
    let A := part.multiplier (cubeRootPatternMultiplier (r.pattern (d+1)) : ℝ)
    have hA : 0 ≤ A := part.multiplier_nonneg _
    have hB := cubeRootMarkedDensity_projected_le_absoluteProjection x p (fun a => A * w a)
      (contDiff_const.mul hSm) hCardPos hu hScale hA (fun a =>
        ⟨mul_nonneg hA (hRange a).1, mul_le_of_le_one_right hA (hRange a).2⟩)
      (L := ∅) isCompact_empty (by simp) (fun a ha => hSupp a (right_ne_zero_of_mul ha))
    rw [setIntegral_empty, mul_zero, mul_zero] at hB
    exact hB.trans (mul_nonneg (mul_nonneg (Real.exp_nonneg _) (Real.smoothTransition.nonneg _)) (by positivity))

/-- Apply the ordinary residual bucket bound to any certified projection mass. -/
theorem cubeRoot31_exists_paidNeighborhood_of_interval {d : ℕ} (r : CubeRoot31MarkRow)
    (p : CubeRootParameters .saving31Over200) (hd : d+1 < 29) (hr : r ∈ cubeRoot31MarkRows (d+1))
    (hCells : CubeRoot31ClosedCellsCover p) (hGap : p.gap ≤ 1/10^30) (hCard : 3 ≤ (r.marks (d+1)).card)
    (lo hi : ℚ) {M : ℝ}
    (hMassBound : (∫ a in cubeRootMarkProjection (r.marks (d+1)) '' r.cell d p 0, ∏ i, (a i)⁻¹) ≤ M)
    (hSum : ∀ a ∈ cubeRootMarkProjection (r.marks (d+1)) '' r.cell d p 0,
      ∑ j, a j ∈ Set.Icc (lo : ℝ) (hi : ℝ))
    (hPrice : |(r.coefficient : ℝ)| * ((CubeRootIntervalCofactorCap (1-hi-1/10^16) (1-lo+1/10^16) : ℝ)
      + 1/10^25) * (M+1/10^28) ≤ (r.compensationUnits : ℝ)/10^12)
    (hBuckets : ∀ j ∈ Icc 157 422, cubeRoot31CofactorBucketUnits j ≤ cubeRootBasicCofactorCapUnits j) :
    Nonempty (CubeRoot31PaidNeighborhood p d r) := by
  let T := {a : Fin (r.marks (d+1)).card → ℝ | ∑ j, a j ∈ Set.Ioo
    ((lo : ℝ) - 1/(2*10^16)) ((hi : ℝ) + 1/(2*10^16))}
  have hT : IsOpen T := isOpen_Ioo.preimage (continuous_finsetSum _ fun i _ => continuous_apply i)
  refine cubeRoot31_exists_paidNeighborhood_of_open_cap r p hd hr hCells (by omega) ?_ hMassBound hPrice hT ?_ ?_
  · unfold CubeRootIntervalCofactorCap
    push_cast
    positivity
  · intro a ha
    obtain ⟨hl,hu⟩ := hSum a ha
    exact ⟨by linarith, by linarith⟩
  · intro L hL hLarge hLT w A hSm hA hW hS x u hu hScale
    exact cubeRootMarkedDensity_projected_le_interval x p w hSm hCard hu hScale hGap hA hW lo hi hL hLarge hS
      (fun a ha => ⟨(hLT ha).1.le, (hLT ha).2.le⟩) hBuckets

namespace CubeRootMarkedBoxCertificate
/-- Constructs a paid neighborhood from a marked box with valid geometry and compensation budget. -/
theorem exists_paidNeighborhood {d : ℕ} (s : CubeRootMarkedBoxCertificate d)
    (hValid : s.valid = true) (hBudget : s.budgetValid = true) (hd : d+1 < 29)
    (hr : s.row ∈ cubeRoot31MarkRows (d+1)) (p : CubeRootParameters .saving31Over200)
    (hCells : CubeRoot31ClosedCellsCover p) (hGap : p.gap ≤ 1/10^30)
    (hBuckets : ∀ j ∈ Icc 157 422, cubeRoot31CofactorBucketUnits j ≤ cubeRootBasicCofactorCapUnits j) :
    Nonempty (CubeRoot31PaidNeighborhood p d s.row) := by
  obtain ⟨hCard,hPrice⟩ := s.budget_of_check hBudget
  by_cases hn : s.sumDuals.isNone = true
  · simp only [cofactorCap, ite_eq_left hn, Rat.cast_ofNat] at hPrice
    apply cubeRoot31_exists_paidNeighborhood_of_open_cap s.row p hd hr hCells (s.selected_pos hValid)
      (by norm_num : (0 : ℝ) ≤ 40) (s.projection_harmonic_le hValid p) hPrice isOpen_univ (Set.subset_univ _)
    intro L hL hLarge _ w A hSm hA hW hS x u hu hScale
    exact cubeRootMarkedDensity_projected_le_absoluteProjection x p w hSm (s.selected_pos hValid) hu hScale hA hW hL
      (fun a ha i => (by norm_num : (0 : ℝ) < 1/32).trans (hLarge a ha i)) hS
  · simp only [cofactorCap, ite_eq_right hn, Rat.cast_add, Rat.cast_div, Rat.cast_one, Rat.cast_pow, Rat.cast_ofNat] at hPrice
    exact cubeRoot31_exists_paidNeighborhood_of_interval s.row p hd hr hCells hGap hCard s.sumLower s.sumUpper
      (s.projection_harmonic_le hValid p) (fun _ ha => s.projection_sum_mem hValid p ha) hPrice hBuckets

end CubeRootMarkedBoxCertificate

/-- A paid neighborhood also gives a single mark covering the signed raw window. -/
theorem CubeRoot31PaidNeighborhood.exists_mark_density {p : CubeRootParameters .saving31Over200}
    {η : ℝ} (hη : 0 < η) {part : RoughLogPart} {d : ℕ} {r : CubeRoot31MarkRow}
    (U : CubeRoot31PaidNeighborhood p d r) (hs : (d,r) ∈ cubeRoot31SignedRows part) (hm : r.markBits ≠ 0) :
    ∃ M : CubeRoot31RowMark p hη part d r, ∀ (x : Scale) (u : ℝ), 1 < u →
      |Real.log u / Real.log x.X - 1| ≤ p.gap / 8 → cubeRootMarkedDensity x p M.mark u ≤
        (x.damping u * roughProductWindow x u) * ((r.compensationUnits : ℝ) / 10^12) := by
  obtain ⟨hd, hr, _⟩ := cubeRoot31SignedRows_mem hs
  obtain ⟨w, hSm, hRange, hSupp, _, Y, hY, hCover⟩ := eventually_cubeRoot31_selectedRow_covers hd hr hm p hη
    U.tolerance_pos U.isOpen U.contains
  let A := part.multiplier (cubeRootPatternMultiplier (r.pattern (d+1)) : ℝ)
  have hA : 0 ≤ A := part.multiplier_nonneg _
  have hW (a) : A * w a ∈ Set.Icc 0 A :=
    ⟨mul_nonneg hA (hRange a).1, mul_le_of_le_one_right hA (hRange a).2⟩
  let M : CubeRoot31RowMark p hη part d r :=
    ⟨cubeRootProjectedMarkWeight (fun a => A * w a), cubeRootProjectedMarkWeight_nonneg (fun a => (hW a).1),
      .projected _ U.card_pos (contDiff_const.mul hSm) hA (fun a => (abs_of_nonneg (hW a).1).trans_le (hW a).2),
      Y, hY, fun x n hx hn hTop hSq => hCover x n hx hn hTop hSq part⟩
  exact ⟨M, fun x u hu hScale => U.density part w hSm hRange (fun a ha => (hSupp a ha).1) x hu hScale⟩

end LeanGoldbach
