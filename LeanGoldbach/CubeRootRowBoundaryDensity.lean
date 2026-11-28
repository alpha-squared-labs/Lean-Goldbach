/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootClosedRowComparison
import LeanGoldbach.CubeRootCertifiedRowCosts

/-! The continuous mass of the strips between the grouped row cores. -/

noncomputable section

open Finset MeasureTheory
open scoped ENNReal ContDiff

namespace LeanGoldbach
/-- Bounds the volume of a unit-cube strip of half-width η by 2η when the slope in one coordinate is at least one. -/
private theorem volume_unitCube_affineStrip {d : ℕ} (i : Fin (d+1)) (F : (Fin d → ℝ) → ℝ)
    (hF : Measurable F) {m η : ℝ} (hm : 1 ≤ m) (hη : 0 ≤ η) :
    volume (Set.Icc (fun _ : Fin (d+1) => (0 : ℝ)) (fun _ => 1) ∩
      {v | |F (fun j => v (i.succAbove j)) - m * v i| ≤ η}) ≤ ENNReal.ofReal (2 * η) := by
  let S := Set.Icc (fun _ : Fin (d+1) => (0 : ℝ)) (fun _ => 1) ∩
    {v | |F (fun j => v (i.succAbove j)) - m * v i| ≤ η}
  let B := Set.Icc (fun _ : Fin d => (0 : ℝ)) (fun _ => 1)
  let e := MeasurableEquiv.piFinSuccAbove (fun _ : Fin (d+1) => ℝ) i
  have hMap : Measurable (fun (v : Fin (d+1) → ℝ) (j : Fin d) => v (i.succAbove j)) :=
    Measurable.of_eval (fun _ => measurable_pi_apply _)
  have hLeft : Measurable (fun v : Fin (d+1) → ℝ => F (fun j => v (i.succAbove j))) := hF.comp hMap
  have hRight : Measurable (fun v : Fin (d+1) → ℝ => m * v i) := measurable_const.mul (measurable_pi_apply i)
  have hS : MeasurableSet S := measurableSet_Icc.inter
    (measurableSet_le (hLeft.sub hRight).abs measurable_const)
  have hPres : MeasurePreserving e.symm
      ((volume : Measure ℝ).prod (volume : Measure (Fin d → ℝ))) volume :=
    (volume_preserving_piFinSuccAbove _ _).symm
  have hInsert (z : ℝ × (Fin d → ℝ)) : e.symm z = i.insertNth z.1 z.2 := rfl
  have hPoint (z : ℝ × (Fin d → ℝ)) (hz : e.symm z ∈ S) :
      z.2 ∈ B ∧ |F z.2 - m * z.1| ≤ η := by
    refine ⟨⟨fun j => ?_, fun j => ?_⟩, ?_⟩
    · simpa only [hInsert, Fin.insertNth_apply_succAbove] using hz.1.1 (i.succAbove j)
    · simpa only [hInsert, Fin.insertNth_apply_succAbove] using hz.1.2 (i.succAbove j)
    · have h := hz.2
      change |F (fun j => e.symm z (i.succAbove j)) - m * e.symm z i| ≤ η at h
      simpa only [hInsert, Fin.insertNth_apply_same, Fin.insertNth_apply_succAbove] using h
  have hm₀ : 0 < m := zero_lt_one.trans_le hm
  change volume S ≤ _
  rw [← hPres.measure_preimage hS.nullMeasurableSet, Measure.prod_apply_symm (e.symm.measurable hS)]
  calc
    _ ≤ ∫⁻ y, B.indicator (fun _ => ENNReal.ofReal (2 * η)) y := by
      apply lintegral_mono
      intro y
      by_cases hy : y ∈ B
      · rw [Set.indicator_of_mem hy]
        have hInterval : (fun t : ℝ => (t, y)) ⁻¹' (e.symm ⁻¹' S) ⊆
            Set.Icc ((F y - η) / m) ((F y + η) / m) := by
          intro t ht
          obtain ⟨hLo, hHi⟩ := abs_le.mp (hPoint (t, y) ht).2
          exact ⟨(div_le_iff₀ hm₀).mpr (by linarith only [hHi]),
            (le_div_iff₀ hm₀).mpr (by linarith only [hLo])⟩
        refine (measure_mono hInterval).trans ?_
        rw [Real.volume_Icc]
        apply ENNReal.ofReal_le_ofReal
        rw [← sub_div, show (F y + η) - (F y - η) = 2 * η by ring]
        exact div_le_self (by positivity) hm
      · have hEmpty : (fun t : ℝ => (t, y)) ⁻¹' (e.symm ⁻¹' S) = ∅ :=
          Set.eq_empty_iff_forall_notMem.mpr (fun t ht => hy (hPoint (t,y) ht).1)
        simp only [hEmpty, measure_empty, Set.indicator_of_notMem hy, le_refl]
    _ = _ := by
      rw [lintegral_indicator measurableSet_Icc, lintegral_const, Measure.restrict_apply_univ, Real.volume_Icc_pi]
      simp
/-- Bounds the unit-cube volume where an adjacent gap in the simplex chart lies within η of a prescribed width. -/
private theorem volume_simplexChart_adjacentGap {d : ℕ} (i : Fin d) (w : ℝ) {η : ℝ} (hη : 0 ≤ η) :
    volume (Set.Icc (fun _ : Fin d => (0 : ℝ)) (fun _ => 1) ∩
      {a | |cubeRootSimplexLift 1 a i.succ - cubeRootSimplexLift 1 a i.castSucc - w| ≤ η}) ≤
      ENNReal.ofReal (2 * η) := by
  cases d with
  | zero => exact i.elim0
  | succ d =>
    by_cases hi : i.succ = Fin.last (d+1)
    · let F (v : Fin d → ℝ) := 1 - ∑ j, v j - w
      have hSum : Measurable (fun v : Fin d → ℝ => ∑ j, v j) :=
        Finset.measurable_sum _ (fun j _ => measurable_pi_apply j)
      have hF : Measurable F := (measurable_const.sub hSum).sub_const _
      have hEq (a : Fin (d+1) → ℝ) : cubeRootSimplexLift 1 a i.succ - cubeRootSimplexLift 1 a i.castSucc - w =
          F (fun j => a (i.succAbove j)) - 2 * a i := by
        rw [hi]
        simp only [cubeRootSimplexLift, Fin.snoc_last, Fin.snoc_castSucc, F]
        rw [i.sum_univ_succAbove a]
        ring
      simp_rw [hEq]
      exact volume_unitCube_affineStrip i F hF (by norm_num) hη
    · obtain ⟨j, hj⟩ := Fin.eq_castSucc_of_ne_last hi
      have hjne : j ≠ i := by
        rintro rfl
        have h := congrArg Fin.val hj
        simp at h
      obtain ⟨l, hl⟩ := Fin.exists_succAbove_eq hjne
      let F (v : Fin d → ℝ) := v l - w
      have hF : Measurable F := (measurable_pi_apply l).sub_const _
      have hEq (a : Fin (d+1) → ℝ) : cubeRootSimplexLift 1 a i.succ - cubeRootSimplexLift 1 a i.castSucc - w =
          F (fun j => a (i.succAbove j)) - 1 * a i := by
        rw [← hj]
        simp only [cubeRootSimplexLift, Fin.snoc_castSucc, F, hl, one_mul]
        ring
      simp_rw [hEq]
      exact volume_unitCube_affineStrip i F hF le_rfl hη

/-- The normalized simplex where an adjacent gap lies within `η` of the cut. -/
def cubeRootAdjacentGapStrip (p : CubeRootParameters .saving31Over200) (d : ℕ) (η : ℝ) :
    Set (Fin (d+1) → ℝ) :=
  (Set.Icc (fun _ => p.width) (fun _ => p.lower) ∩ {θ | ∑ i, θ i = 1}) ∩
    ⋃ i : Fin d, {θ | |θ i.succ - θ i.castSucc - p.width| ≤ η}
/-- The closed strip of nearly critical adjacent gaps is compact. -/
theorem isCompact_cubeRootAdjacentGapStrip (p : CubeRootParameters .saving31Over200) (d : ℕ) (η : ℝ) :
    IsCompact (cubeRootAdjacentGapStrip p d η) := by
  unfold cubeRootAdjacentGapStrip
  refine (isCompact_Icc.inter_right (isClosed_eq
    (continuous_finsetSum _ (fun i _ => continuous_apply i)) continuous_const)).inter_right ?_
  exact isClosed_iUnion_of_finite (fun i =>
    isClosed_le (((continuous_apply i.succ).sub (continuous_apply i.castSucc)).sub continuous_const).abs continuous_const)

/-- In the free coordinates the union of all adjacent-gap strips has volume at most `2 d η`. -/
theorem volume_cubeRootAdjacentGapStrip_projection (p : CubeRootParameters .saving31Over200)
    (d : ℕ) {η : ℝ} (hη : 0 ≤ η) :
    volume (cubeRootSimplexProjection '' cubeRootAdjacentGapStrip p d η) ≤ ENNReal.ofReal (2 * d * η) := by
  let B := Set.Icc (fun _ : Fin d => (0 : ℝ)) (fun _ => 1)
  let S (i : Fin d) := B ∩
    {a | |cubeRootSimplexLift 1 a i.succ - cubeRootSimplexLift 1 a i.castSucc - p.width| ≤ η}
  have hw : 0 ≤ p.width := by linarith only [p.width_bounds.1]
  have hA : p.lower ≤ 1 := by norm_num [CubeRootParameters.lower, CubeRootCase.endpoint]
  have hSubset : cubeRootSimplexProjection '' cubeRootAdjacentGapStrip p d η ⊆ ⋃ i : Fin d, S i := by
    rintro _ ⟨θ, hθ, rfl⟩
    obtain ⟨i, hi⟩ := Set.mem_iUnion.mp hθ.2
    refine Set.mem_iUnion.mpr ⟨i, ⟨⟨fun j => hw.trans (hθ.1.1.1 j.castSucc),
      fun j => (hθ.1.1.2 j.castSucc).trans hA⟩, ?_⟩⟩
    have hSum : ∑ j, θ j = 1 := hθ.1.2
    change |cubeRootSimplexLift 1 (cubeRootSimplexProjection θ) i.succ -
      cubeRootSimplexLift 1 (cubeRootSimplexProjection θ) i.castSucc - p.width| ≤ η
    rw [cubeRootSimplexLift_projection hSum]
    exact hi
  calc
    _ ≤ volume (⋃ i : Fin d, S i) := measure_mono hSubset
    _ ≤ ∑' i, volume (S i) := measure_iUnion_le S
    _ ≤ ∑' _ : Fin d, ENNReal.ofReal (2 * η) := ENNReal.tsum_le_tsum
      (fun i => volume_simplexChart_adjacentGap i p.width hη)
    _ = _ := by
      rw [tsum_fintype, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul,
        ← ENNReal.ofReal_natCast, ← ENNReal.ofReal_mul (Nat.cast_nonneg _)]
      congr 1
      ring
/-- Bounds the harmonic integral over the adjacent-gap strip by an explicit multiple of its width. -/
private theorem harmonic_integral_adjacentGapStrip_le (p : CubeRootParameters .saving31Over200)
    (d : ℕ) {η : ℝ} (hη : 0 ≤ η) :
    (∫ a in cubeRootSimplexProjection '' cubeRootAdjacentGapStrip p d η, cubeRootSimplexHarmonic 1 a) ≤
      (200 / 7 : ℝ) ^ (d+1) * (2 * d * η) := by
  let D := cubeRootSimplexProjection '' cubeRootAdjacentGapStrip p d η
  let C : ℝ := (200 / 7) ^ (d+1)
  have hComp : IsCompact D := (isCompact_cubeRootAdjacentGapStrip p d η).image
    (continuous_pi (fun i => continuous_apply i.castSucc))
  have hVolume : volume.real D ≤ 2 * d * η :=
    (ENNReal.toReal_mono ENNReal.ofReal_ne_top (volume_cubeRootAdjacentGapStrip_projection p d hη)).trans_eq
      (ENNReal.toReal_ofReal (by positivity))
  have hBound (a : Fin d → ℝ) (ha : a ∈ D) : ‖cubeRootSimplexHarmonic 1 a‖ ≤ C := by
    obtain ⟨θ, hθ, rfl⟩ := ha
    have hSum : ∑ i, θ i = 1 := hθ.1.2
    have hCoord (i : Fin (d+1)) : (7 / 200 : ℝ) ≤ θ i := p.width_bounds.1.trans (hθ.1.1.1 i)
    have hPos (i : Fin (d+1)) : 0 < θ i := (by norm_num : (0 : ℝ) < 7 / 200).trans_le (hCoord i)
    unfold cubeRootSimplexHarmonic
    rw [cubeRootSimplexLift_projection hSum,
      Real.norm_of_nonneg (prod_nonneg (fun i _ => inv_nonneg.mpr (hPos i).le))]
    calc
      _ ≤ ∏ _ : Fin (d+1), (200 / 7 : ℝ) := prod_le_prod₀
        (fun i _ => inv_nonneg.mpr (hPos i).le) (fun i _ => by
          have h := inv_anti₀ (by norm_num : (0 : ℝ) < 7 / 200) (hCoord i)
          simpa only [show (7 / 200 : ℝ)⁻¹ = 200 / 7 by norm_num] using h)
      _ = _ := by simp only [prod_const, card_univ, Fintype.card_fin, C]
  calc
    _ ≤ ‖∫ a in D, cubeRootSimplexHarmonic 1 a‖ := le_abs_self _
    _ ≤ C * volume.real D := norm_setIntegral_le_of_norm_le_const hComp.measure_lt_top hBound
    _ ≤ _ := mul_le_mul_of_nonneg_left hVolume (by dsimp only [C]; positivity)
/-- A closed-cell point separated from every critical adjacent gap belongs to the inner cell. -/
private theorem mem_core_of_gap_separation (r : CubeRoot31MarkRow) (d : ℕ)
    (p : CubeRootParameters .saving31Over200) {θ : Fin (d+1) → ℝ} (hθ : θ ∈ r.cell d p 0)
    {η : ℝ} (hGap : ∀ i : Fin d, η < |θ i.succ - θ i.castSucc - p.width|) :
    θ ∈ r.cell d p η := by
  by_cases hGroup : r.groupSizes = []
  · simpa only [CubeRoot31MarkRow.cell, ite_eq_left hGroup] using hθ
  · simp only [CubeRoot31MarkRow.cell, ite_eq_right hGroup] at hθ ⊢
    refine ⟨hθ.1, fun i => ?_⟩
    have hNonneg := hθ.2 i
    have hFar := hGap i
    unfold cubeRootGroupGap at hNonneg ⊢
    split_ifs at hNonneg ⊢
    · rw [abs_of_nonneg hNonneg] at hFar
      exact hFar.le
    · rw [abs_of_nonpos (by linarith only [hNonneg] : θ i.succ - θ i.castSucc - p.width ≤ 0)] at hFar
      linarith only [hFar]
/-- Places a table row in the signed list when its coefficient contributes positively to the chosen part. -/
private theorem mem_signedRows_of_multiplier {part : RoughLogPart} {d : ℕ} {r : CubeRoot31MarkRow}
    (hd : d < 28) (hr : r ∈ cubeRoot31MarkRows (d+1))
    (hSign : 0 < part.multiplier (r.coefficient : ℝ)) :
    (d, r) ∈ cubeRoot31SignedRows part := by
  apply List.mem_filter.mpr
  refine ⟨List.mem_flatMap.mpr ⟨d, List.mem_range.mpr hd, List.mem_map.mpr ⟨r, hr, rfl⟩⟩, ?_⟩
  cases part with
  | positive =>
    have h : (0 : ℝ) < r.coefficient := by simpa [RoughLogPart.multiplier, lt_max_iff] using hSign
    simpa using (show 0 < r.coefficient by exact_mod_cast h)
  | negative =>
    have h : (r.coefficient : ℝ) < 0 := by simpa [RoughLogPart.multiplier, lt_max_iff] using hSign
    simpa using (show r.coefficient < 0 by exact_mod_cast h)
/-- The residual window of a signed side is bounded above by one. -/
private theorem boundary_window_le_one {p : CubeRootParameters .saving31Over200}
    {η : ℝ} {hη : 0 < η} {part : RoughLogPart} (W : CubeRoot31RowMarks p hη part)
    (k : ℕ) (j : Fin k → ℕ) (θ : Fin k → ℝ) : W.side.boundary k j θ ≤ 1 := by
  have h := sum_nonneg (fun i (_ : i ∈ W.side.modes) => W.side.window_nonneg i k j θ)
  linarith only [h, W.side.partition k j θ]
/-- Bounds the boundary tuple density at fixed arity using the harmonic integral over the adjacent-gap strip. -/
private theorem boundaryTupleDensity_le_strip (p : CubeRootParameters .saving31Over200)
    (hRows : CubeRoot31ClosedCellsCover p) {η : ℝ} {hη : 0 < η}
    (part : RoughLogPart) (W : CubeRoot31RowMarks p hη part) (d : ℕ) (hd : d+1 ≤ groupedMaxAtoms)
    (x : Scale) {u : ℝ} (hu : 1 < u) (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootContinuousTupleDensity x (k := d) (fun _ => x.X ^ p.roughExponent)
        (cubeRootWindowTupleWeight x p part W.side.boundary (fun _ => 1)) u ≤
      (x.damping u * roughProductWindow x u) *
        (groupedPartitionBudget (d+1) * ∫ a in cubeRootSimplexProjection '' cubeRootAdjacentGapStrip p d η,
          cubeRootSimplexHarmonic 1 a) := by
  refine cubeRootWindowTupleDensity_le_of_activeSimplexCover x p part W.side.boundary
    (W.side_smooth.2 (d+1) _) (W.side.boundary_nonneg (d+1) _) hu hScale
    (isCompact_cubeRootAdjacentGapStrip p d η) (fun θ hθ => hθ.1.2)
    (fun θ hθ i => (by linarith only [p.width_bounds.1] : 0 < p.width).trans_le (hθ.1.1.1 i))
    (groupedPartitionBudget_nonneg _) ?_
  intro θ hCoords hSum absolute hDel hClose hBoundary hSign
  let ρ := Tuple.sort θ
  have hDel' : cubeRootDeletionProduct p (absolute ∘ ρ) ≠ 0 := by rwa [cubeRootDeletionProduct_comp_perm]
  have hClose' (S : Finset (Fin (d+1))) (hS : S.Nonempty) :
      |roughBlockScale (absolute ∘ ρ) S - roughBlockScale (θ ∘ ρ) S| ≤ p.gap / 8 := by
    simp only [roughBlockScale_comp_perm]
    exact hClose _ hS.map
  have hCoords' (i : Fin (d+1)) : (θ ∘ ρ) i ∈ Set.Icc p.width p.lower :=
    Set.Ioo_subset_Icc_self (hCoords (ρ i))
  have hSum' : ∑ i, (θ ∘ ρ) i = 1 := (Equiv.sum_comp ρ θ).trans hSum
  obtain ⟨short, hShort, hRegion, hCoeff⟩ := cubeRootClosedRegion_cover_of_surviving p
    (absolute ∘ ρ) (θ ∘ ρ) hDel' hClose' hCoords' (Tuple.monotone_sort θ) hSum'
  rw [roughPartitionMultiplier_comp_perm] at hCoeff
  have hNonzero : cubeRootPatternMultiplier short ≠ 0 := by
    intro h
    rw [hCoeff, h, Int.cast_zero] at hSign
    cases part <;> simp [RoughLogPart.multiplier] at hSign
  obtain ⟨r, hr, _, hValue, hCell⟩ := hRows d hShort hRegion hNonzero
  have hIndex : d < 28 := by
    have hCard := (cubeRootClosedRegion31_card p hRegion).2
    omega
  have hSignR : 0 < part.multiplier (r.coefficient : ℝ) := by simpa only [hCoeff, hValue] using hSign
  have hStrip : (θ ∘ ρ) ∈ cubeRootAdjacentGapStrip p d η := by
    refine ⟨⟨⟨fun i => (hCoords' i).1, fun i => (hCoords' i).2⟩, hSum'⟩, ?_⟩
    by_contra h
    have hFar (i : Fin d) : η < |(θ ∘ ρ) i.succ - (θ ∘ ρ) i.castSucc - p.width| :=
      lt_of_not_ge (fun hNear => h (Set.mem_iUnion.mpr ⟨i, hNear⟩))
    have hCore := mem_core_of_gap_separation r d p hCell hFar
    let s := Real.log u / Real.log x.X
    have hUndo : (s • (θ ∘ ρ)) ∘ ρ.symm = absolute := by
      funext i
      simp only [s, absolute, Function.comp_apply, Pi.smul_apply, smul_eq_mul, Equiv.apply_symm_apply]
    have hOne : r.directWindow d p hη (d+1) (fun _ => 1) absolute = 1 := by
      rw [← hUndo]
      exact r.directWindow_eq_one_of_core d p hη hd hCore ρ.symm _ hScale (by rwa [hUndo])
    obtain ⟨i, hi⟩ := List.mem_iff_get.mp (mem_signedRows_of_multiplier hIndex hr hSignR)
    have hZero := (W.side_boundary_eq_zero_iff (d+1) (fun _ => 1) absolute).mpr
      ⟨i, by simpa only [hi] using hOne⟩
    exact hBoundary.ne' hZero
  refine ⟨ρ, hStrip, (mul_le_of_le_one_right hSign.le (boundary_window_le_one W (d+1) _ absolute)).trans ?_⟩
  have hAbs := roughPartitionMultiplier_abs_le_of_unitInterval absolute (window := cubeRootBlockWindow p)
    (fun t => ⟨Real.smoothTransition.nonneg _, Real.smoothTransition.le_one _⟩)
  cases part with
  | positive => exact max_le ((le_abs_self _).trans hAbs) (groupedPartitionBudget_nonneg _)
  | negative => exact max_le ((neg_le_abs _).trans hAbs) (groupedPartitionBudget_nonneg _)

/-- A uniform coefficient multiplying the strip width in the actual boundary density. -/
def cubeRoot31BoundaryConstant : ℝ :=
  ∑ k ∈ Icc 1 groupedMaxAtoms,
    groupedPartitionBudget k * ((200 / 7 : ℝ) ^ k * (2 * ((k-1 : ℕ) : ℝ)))
/-- The constant charging the adjacent-gap boundary is nonnegative. -/
theorem cubeRoot31BoundaryConstant_nonneg : 0 ≤ cubeRoot31BoundaryConstant := by
  unfold cubeRoot31BoundaryConstant
  exact sum_nonneg (fun k _ => mul_nonneg (groupedPartitionBudget_nonneg k) (by positivity))

/-- Closed-cell exhaustiveness bounds the actual continuous boundary of either
sign by the common strip width times the damped density. -/
theorem cubeRoot31_boundaryDensity_le_linear (p : CubeRootParameters .saving31Over200)
    (hRows : CubeRoot31ClosedCellsCover p) {η : ℝ} {hη : 0 < η}
    (part : RoughLogPart) (W : CubeRoot31RowMarks p hη part) (x : Scale) {u : ℝ}
    (hu : 1 < u) (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootWindowDensity x p part W.side.boundary u ≤
      cubeRoot31BoundaryConstant * η * dampedPositiveDensity x u := by
  unfold cubeRootWindowDensity cubeRoot31BoundaryConstant
  rw [sum_mul, sum_mul]
  refine sum_le_sum fun k hk => ?_
  cases k with
  | zero => have := (mem_Icc.mp hk).1; omega
  | succ d =>
    have hMain := boundaryTupleDensity_le_strip p hRows part W d (mem_Icc.mp hk).2 x hu hScale
    have hCommon : 0 ≤ x.damping u * roughProductWindow x u :=
      mul_nonneg (Real.exp_nonneg _) (Real.smoothTransition.nonneg _)
    have hWindow : x.damping u * roughProductWindow x u ≤ dampedPositiveDensity x u := by
      rw [dampedPositiveDensity, ite_eq_left (zero_lt_one.trans hu)]
      exact mul_le_of_le_one_right (Real.exp_nonneg _) (Real.smoothTransition.le_one _)
    calc
      _ ≤ _ := hMain
      _ ≤ (x.damping u * roughProductWindow x u) *
          (groupedPartitionBudget (d+1) * ((200 / 7 : ℝ) ^ (d+1) * (2 * d * η))) :=
        mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
          (harmonic_integral_adjacentGapStrip_le p d hη.le) (groupedPartitionBudget_nonneg _)) hCommon
      _ ≤ dampedPositiveDensity x u *
          (groupedPartitionBudget (d+1) * ((200 / 7 : ℝ) ^ (d+1) * (2 * d * η))) :=
        mul_le_mul_of_nonneg_right hWindow (mul_nonneg (groupedPartitionBudget_nonneg _) (by positivity))
      _ = _ := by rw [Nat.succ_sub_one]; ring
/-- Chooses a positive width threshold for which the boundary charge fits the prescribed slack. -/
theorem exists_cubeRoot31_boundaryWidth_cap {τ : ℝ} (hτ : 0 < τ) :
    ∃ η₀ > (0 : ℝ), ∀ η : ℝ, η ≤ η₀ → cubeRoot31BoundaryConstant * η ≤ τ := by
  let C := cubeRoot31BoundaryConstant
  let η₀ := τ / (C+1)
  have hC : 0 ≤ C := cubeRoot31BoundaryConstant_nonneg
  have hDen : 0 < C+1 := by linarith only [hC]
  have hη₀ : 0 < η₀ := div_pos hτ hDen
  refine ⟨η₀, hη₀, fun η hWidth => ?_⟩
  calc
    C * η ≤ C * η₀ := mul_le_mul_of_nonneg_left hWidth hC
    _ ≤ (C+1) * η₀ := mul_le_mul_of_nonneg_right (le_add_of_nonneg_right zero_le_one) hη₀.le
    _ = _ := by rw [mul_comm]; exact div_mul_cancel₀ _ hDen.ne'

/-- A single choice of the strip width controls both signs and all choices
of row marks, at a common threshold for the central scale. -/
theorem exists_cubeRoot31_boundaryDensity_cap {τ : ℝ} (hτ : 0 < τ) :
    ∃ η₀ > (0 : ℝ), ∀ (p : CubeRootParameters .saving31Over200), CubeRoot31ClosedCellsCover p →
      ∃ Y : ℝ, 2 ≤ Y ∧ ∀ {η : ℝ} (hη : 0 < η), η ≤ η₀ →
        ∀ (part : RoughLogPart) (W : CubeRoot31RowMarks p hη part) (x : Scale) (u : ℝ),
          Y ≤ x.X → x.X / x.log^8 ≤ u → u ≤ 2*x.X →
          cubeRootWindowDensity x p part W.side.boundary u ≤ τ * dampedPositiveDensity x u := by
  obtain ⟨η₀, hη₀, hBudget⟩ := exists_cubeRoot31_boundaryWidth_cap hτ
  refine ⟨η₀, hη₀, fun p hRows => ?_⟩
  obtain ⟨Y, hY, hCentral⟩ := eventually_cubeRootCentralLogScale p
  refine ⟨Y, hY, ?_⟩
  intro η hη hWidth part W x u hx hLo hHi
  obtain ⟨hu, hScale⟩ := hCentral x u hx hLo hHi
  exact (cubeRoot31_boundaryDensity_le_linear p hRows part W x hu hScale).trans
    (mul_le_mul_of_nonneg_right (hBudget η hWidth) (dampedPositiveDensity_nonneg x u))

/-- Compensation on the rows below the final arity, before adding the boundary cost. -/
def CubeRoot31RemainingModeCaps {p : CubeRootParameters .saving31Over200}
    {η : ℝ} {hη : 0 < η} {part : RoughLogPart} (W : CubeRoot31RowMarks p hη part) (τ : ℝ) : Prop :=
  ∃ Y : ℝ, ∀ (x : Scale) (u : ℝ), Y ≤ x.X → x.X / x.log^8 ≤ u → u ≤ 2*x.X →
    ∀ i : Fin (cubeRoot31SignedRows part).length,
      ((cubeRoot31SignedRows part).get i).1 ≠ 25 →
      cubeRootMarkedDensity x p (W.side.mark i) u ≤
        (W.side.markDensityBound i + τ) * dampedPositiveDensity x u
/-- Adds the boundary-strip estimate to the mode caps under the closed-cell cover and width budget. -/
theorem CubeRoot31RemainingModeCaps.to_rowCaps {p : CubeRootParameters .saving31Over200}
    {η : ℝ} {hη : 0 < η} {part : RoughLogPart} {W : CubeRoot31RowMarks p hη part} {τ : ℝ}
    (h : CubeRoot31RemainingModeCaps W τ) (hRows : CubeRoot31ClosedCellsCover p)
    (hBudget : cubeRoot31BoundaryConstant * η ≤ τ) : CubeRoot31RemainingRowCaps W τ := by
  obtain ⟨Y, hY⟩ := h
  obtain ⟨Z, _, hCentral⟩ := eventually_cubeRootCentralLogScale p
  refine ⟨max Y Z, fun x u hx hLo hHi => ?_⟩
  obtain ⟨hu, hScale⟩ := hCentral x u ((le_max_right _ _).trans hx) hLo hHi
  have hComp := hY x u ((le_max_left _ _).trans hx) hLo hHi
  refine ⟨hComp, (cubeRoot31_boundaryDensity_le_linear p hRows part W x hu hScale).trans ?_⟩
  exact mul_le_mul_of_nonneg_right hBudget (dampedPositiveDensity_nonneg x u)

end LeanGoldbach
