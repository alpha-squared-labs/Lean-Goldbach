/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootLargeRowCompensation
import LeanGoldbach.CubeRootMarkedDensity

/-! A cofactor envelope for actual projected marks supported in absolute exponent coordinates. -/

noncomputable section

open Finset MeasureTheory
open scoped ContDiff

namespace LeanGoldbach
/-- First r coordinates selected as marks, leaving s+1 cofactor coordinates. -/
private def projectedPrefixMarks (r s : ℕ) : Finset (Fin (r + s + 1)) :=
  (Finset.univ : Finset (Fin r)).map (Fin.castAddEmb (s + 1))
/-- Bijection between the first r positions and their corresponding marked labels. -/
private def projectedPrefixLabels (r s : ℕ) : Fin r ≃ ↥(projectedPrefixMarks r s) :=
  Equiv.ofBijective
    (fun i => ⟨Fin.castAdd (s + 1) i, Finset.mem_map.mpr ⟨i, Finset.mem_univ _, rfl⟩⟩)
    ⟨fun i j h => (Fin.castAddEmb (s + 1)).injective (congrArg Subtype.val h), by
      rintro ⟨i, hi⟩
      obtain ⟨j, _, h⟩ := Finset.mem_map.mp hi
      exact ⟨j, Subtype.ext h⟩⟩
/-- Every shifted cofactor label lies outside the marked prefix. -/
private theorem natAdd_notMem_projectedPrefixMarks (r s : ℕ) (i : Fin (s + 1)) :
    Fin.natAdd r i ∉ projectedPrefixMarks r s := by
  intro hi
  obtain ⟨j, _, h⟩ := Finset.mem_map.mp hi
  have hval := congrArg Fin.val h
  change j.val = r + i.val at hval
  omega

/-- Possible normalized exponents of an unmarked atom above the marked point.
Every marked subset and its complement supply a forbidden interval. -/
def cubeRootProjectedCofactorSet {c : CubeRootCase} {r : ℕ} (p : CubeRootParameters c) (a : Fin r → ℝ) : Set ℝ :=
  let v := 1 - ∑ i, a i
  if p.upper < v then
    Set.Icc (p.compensationRoughExponent-p.gap/8) v \
      (Set.Icc p.lower p.upper ∪ Set.Icc (v-p.upper) (v-p.lower) ∪
        ⋃ J : Finset (Fin r), Set.Icc (p.lower-roughBlockScale a J) (p.upper-roughBlockScale a J) ∪
          Set.Icc (1-roughBlockScale a J-p.upper) (1-roughBlockScale a J-p.lower))
  else ∅
/-- The admissible projected cofactor set is measurable. -/
theorem measurableSet_cubeRootProjectedCofactorSet {c : CubeRootCase} {r : ℕ}
    (p : CubeRootParameters c) (a : Fin r → ℝ) : MeasurableSet (cubeRootProjectedCofactorSet p a) := by
  unfold cubeRootProjectedCofactorSet
  dsimp only
  split
  · exact measurableSet_Icc.diff ((measurableSet_Icc.union measurableSet_Icc).union
      (MeasurableSet.iUnion fun _ => measurableSet_Icc.union measurableSet_Icc))
  · exact MeasurableSet.empty
/-- All exponents in the projected cofactor set exceed the specified roughness floor up to the gap allowance. -/
theorem cubeRootProjectedCofactorSet_subset_floor {c : CubeRootCase} {r : ℕ}
    (p : CubeRootParameters c) (a : Fin r → ℝ) :
    cubeRootProjectedCofactorSet p a ⊆ Set.Ici (p.compensationRoughExponent-p.gap/8) := by
  unfold cubeRootProjectedCofactorSet
  dsimp only
  split
  · exact fun _ h => h.1.1
  · exact Set.empty_subset _

/-- Apply a cofactor density cap in the normalized fibers, keeping the actual
harmonic mass in absolute mark coordinates. -/
theorem cubeRootProjectedMarkedTupleDensity_sum_le_residualCap {c : CubeRootCase} {r : ℕ}
    (x : Scale) (p : CubeRootParameters c) (weight : (Fin r → ℝ) → ℝ) (hW : ContDiff ℝ ∞ weight)
    (hr : 0 < r) (limit : ℕ) {u C : ℝ} (hu : 1 < u)
    (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8)
    (hC : 0 ≤ C) (hRange : ∀ a, weight a ∈ Set.Icc 0 C)
    {L : Set (Fin r → ℝ)} (hL : IsCompact L) (hLP : ∀ a ∈ L, ∀ i, 0 < a i)
    (hSupport : ∀ a, weight a ≠ 0 → a ∈ L) {B : ℝ}
    (hBound : ∀ a : Fin r → ℝ, (Real.log u / Real.log x.X) • a ∈ L →
      cubeRootCofactorDensity (cubeRootProjectedCofactorSet p a) limit (1 - ∑ i, a i) ≤ B) :
    (∑ s ∈ Finset.range limit, ∑ J ∈ groupedMarkSets (r + s + 1) .compensation,
      cubeRootContinuousTupleDensity x (cubeRootMarkedCutoff x p p.compensationRoughExponent J)
        (cubeRootMarkedTupleWeight x p (cubeRootProjectedMarkWeight weight) J (fun _ => 1)) u) ≤
      (x.damping u * roughProductWindow x u) * ((C * B) * ∫ a in L, ∏ i, (a i)⁻¹) := by
  let z := p.compensationRoughExponent
  let s₀ := Real.log u / Real.log x.X
  let K := (fun a : Fin r → ℝ => s₀⁻¹ • a) '' L
  let S := cubeRootProjectedCofactorSet p (r := r)
  let I := projectedPrefixMarks r
  let e := projectedPrefixLabels r
  have hs₀ : 0 < s₀ := div_pos (Real.log_pos hu) (Real.log_pos (by linarith only [x.two_le]))
  have hK : IsCompact K := hL.image (continuous_const_smul (s₀⁻¹ : ℝ))
  have hKP : ∀ a ∈ K, ∀ i, 0 < a i := by
    rintro _ ⟨a, ha, rfl⟩ i
    exact mul_pos (inv_pos.mpr hs₀) (hLP a ha i)
  have hKmem (a : Fin r → ℝ) : a ∈ K ↔ s₀ • a ∈ L := by
    constructor
    · rintro ⟨b, hb, rfl⟩
      simpa only [smul_smul, mul_inv_cancel₀ hs₀.ne', one_smul] using hb
    · intro ha
      refine ⟨s₀ • a, ha, ?_⟩
      change s₀⁻¹ • (s₀ • a) = a
      rw [smul_smul, inv_mul_cancel₀ hs₀.ne', one_smul]
  have hInt : (∫ a in K, ∏ i, (a i)⁻¹) = ∫ a in L, ∏ i, (a i)⁻¹ := by
    let f : (Fin r → ℝ) → ℝ := fun a => ∏ i, (a i)⁻¹
    let w := L.indicator (fun _ : Fin r → ℝ => (1 : ℝ))
    have hIndicator (a : Fin r → ℝ) : K.indicator f a = w (s₀ • a) * f a := by
      by_cases ha : a ∈ K
      · simp only [w, Set.indicator_of_mem ha, Set.indicator_of_mem ((hKmem a).mp ha), one_mul]
      · simp only [w, Set.indicator_of_notMem ha, Set.indicator_of_notMem (mt (hKmem a).mpr ha), zero_mul]
    calc
      _ = ∫ a, K.indicator f a := (integral_indicator hK.measurableSet).symm
      _ = ∫ a, w (s₀ • a) * f a := integral_congr_ae (Filter.Eventually.of_forall hIndicator)
      _ = ∫ a, w a * f a := integral_cubeRoot_mark_harmonic_smul w hs₀
      _ = ∫ a, L.indicator f a := by
        refine integral_congr_ae (Filter.Eventually.of_forall fun a => ?_)
        by_cases ha : a ∈ L
        · simp only [w, Set.indicator_of_mem ha, one_mul]
        · simp only [w, Set.indicator_of_notMem ha, zero_mul]
      _ = _ := integral_indicator hL.measurableSet
  have hz : p.gap / 8 < min p.roughExponent z := by
    unfold z CubeRootParameters.roughExponent CubeRootParameters.compensationRoughExponent
    exact lt_min (lt_min (by linarith only [p.gap_lt])
      (by linarith only [p.width_bounds.1, p.gap_lt]))
      (by linarith only [p.width_bounds.1, p.gap_lt])
  have hz₀ : 0 ≤ z := p.roughExponent_pos.le.trans p.compensationRoughExponent_bounds.1.le
  have hCof : (1 / 40 : ℝ) ≤ z - p.gap / 8 := by
    unfold z CubeRootParameters.compensationRoughExponent
    linarith only [p.width_bounds.1, p.gap_lt]
  have hPrefix s (i : Fin r) : (e s i : Fin (r + s + 1)) = Fin.castAdd (s + 1) i := rfl
  have hNotMarked s (j : Fin (s + 1)) : Fin.natAdd r j ∉ I s :=
    natAdd_notMem_projectedPrefixMarks r s j
  have hProper s : I s ≠ Finset.univ := by
    intro h
    apply hNotMarked s 0
    rw [h]
    exact Finset.mem_univ _
  have hSupport' (s : ℕ) (_hs : s ∈ Finset.range limit) (a : Fin r → ℝ) (b : Fin s → ℝ)
      (hActive : cubeRootProjectedMarkLabelIntegrand x p z weight (I s) (e s) u
        (Fin.append (m := r) (n := s + 1) a (cubeRootSimplexLift (1 - ∑ i, a i) b)) ≠ 0) :
      a ∈ K ∧ ∀ j, cubeRootSimplexLift (1 - ∑ i, a i) b j ∈ S a := by
    let t := cubeRootSimplexLift (1 - ∑ i, a i) b
    let θ := Fin.append (m := r) (n := s + 1) a t
    obtain ⟨hKer, hWeight⟩ := mul_ne_zero_iff.mp hActive
    have hPick : (fun i => s₀ * θ (e s i)) = s₀ • a := by
      funext i
      simp only [hPrefix, θ, Fin.append_left, Pi.smul_apply, smul_eq_mul]
    change weight (fun i => s₀ * θ (e s i)) ≠ 0 at hWeight
    rw [hPick] at hWeight
    have hSum : ∑ i, θ i = 1 := by
      rw [Fin.sum_univ_add]
      simp only [θ, t, Fin.append_left, Fin.append_right, cubeRootSimplexLift_sum, add_sub_cancel]
    obtain ⟨hPos, _, _, _, hLong, hFloor⟩ := cubeRootMarkedExponentIntegrand_support x p hz₀
      (fun _ _ _ => 1) (I s) (hProper s) hu hScale hSum hKer
    have hResidual : roughBlockScale θ (univ \ I s) = 1 - ∑ i, a i := by
      have hSplit := (Finset.sum_sdiff (f := θ) (subset_univ (I s))).trans hSum
      change roughBlockScale θ (univ \ I s) + ∑ j ∈ projectedPrefixMarks r s, θ j = 1 at hSplit
      simp only [projectedPrefixMarks, sum_map, Fin.castAddEmb_apply, θ, Fin.append_left] at hSplit
      linarith only [hSplit]
    rw [hResidual] at hLong
    refine ⟨(hKmem a).mpr (hSupport _ hWeight), fun j => ?_⟩
    let j' := Fin.natAdd r j
    have hNot := hNotMarked s j
    have hAtom := hFloor j'
    rw [ite_eq_right hNot] at hAtom
    have hTop : θ j' ≤ roughBlockScale θ (univ \ I s) :=
      Finset.single_le_sum (fun l _ => (hPos l).le) (mem_sdiff.mpr ⟨mem_univ _, hNot⟩)
    rw [hResidual] at hTop
    have hExc (J : Finset (Fin r)) := cubeRootMarkedExponentIntegrand_cofactor_exclusions x p hz₀
      (fun _ _ _ => 1) (I s) (hProper s) hu hScale hSum hKer hNot
      (show J.map (Fin.castAddEmb (s+1)) ⊆ I s from map_subset_map.mpr (subset_univ J))
      (show roughBlockScale θ (univ \ I s) ∈ Set.Icc (1-∑ i, a i) (1-∑ i, a i) from
        hResidual ▸ ⟨le_rfl, le_rfl⟩)
      (show roughBlockScale θ (J.map (Fin.castAddEmb (s+1))) ∈ Set.Icc (roughBlockScale a J) (roughBlockScale a J) by
        simp only [roughBlockScale, sum_map, Fin.castAddEmb_apply, θ, Fin.append_left, Set.mem_Icc, le_rfl, and_self])
    have hEntry : θ j' = t j := Fin.append_right _ _ _
    change t j ∈ cubeRootProjectedCofactorSet p a
    rw [← hEntry]
    rw [cubeRootProjectedCofactorSet, if_pos hLong]
    refine ⟨⟨hAtom.le, hTop⟩, ?_⟩
    simp only [Set.mem_union, Set.mem_iUnion, not_or, not_exists]
    exact ⟨⟨(hExc ∅).1, (hExc ∅).2.1⟩, fun J => (hExc J).2.2⟩
  rw [← hInt]
  exact cubeRootProjectedMarkedTupleDensity_sum_le_fiberCap x p hz weight hW hr limit I e hu hScale
    hC hRange hK hKP (measurableSet_cubeRootProjectedCofactorSet p) (by norm_num : (0 : ℝ) < 1/40)
    (fun a z h => hCof.trans (cubeRootProjectedCofactorSet_subset_floor p a h)) hSupport'
    (fun a ha => hBound a ((hKmem a).mp ha))

/-- The full cofactor envelope times the harmonic mass of the absolute mark
region bounds the actual compensation density for any finite atom cutoff. -/
theorem cubeRootProjectedMarkedTupleDensity_sum_le_absoluteProjection {c : CubeRootCase} {r : ℕ}
    (x : Scale) (p : CubeRootParameters c) (weight : (Fin r → ℝ) → ℝ) (hW : ContDiff ℝ ∞ weight)
    (hr : 0 < r) (limit : ℕ) {u C : ℝ} (hu : 1 < u)
    (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8)
    (hC : 0 ≤ C) (hRange : ∀ a, weight a ∈ Set.Icc 0 C)
    {L : Set (Fin r → ℝ)} (hL : IsCompact L) (hLP : ∀ a ∈ L, ∀ i, 0 < a i)
    (hSupport : ∀ a, weight a ≠ 0 → a ∈ L) :
    (∑ s ∈ Finset.range limit, ∑ J ∈ groupedMarkSets (r + s + 1) .compensation,
      cubeRootContinuousTupleDensity x (cubeRootMarkedCutoff x p p.compensationRoughExponent J)
        (cubeRootMarkedTupleWeight x p (cubeRootProjectedMarkWeight weight) J (fun _ => 1)) u) ≤
      (x.damping u * roughProductWindow x u) * ((C * 40) * ∫ a in L, ∏ i, (a i)⁻¹) := by
  apply cubeRootProjectedMarkedTupleDensity_sum_le_residualCap x p weight hW hr limit hu hScale hC hRange hL hLP hSupport
  intro a _
  have hFloor : 1/40 ≤ p.compensationRoughExponent-p.gap/8 := by
    unfold CubeRootParameters.compensationRoughExponent
    linarith only [p.width_bounds.1, p.gap_lt]
  have h := cubeRootCofactorDensity_le_inv (measurableSet_cubeRootProjectedCofactorSet p a)
    (by norm_num : (0 : ℝ) < 1 / 40) (fun z hz => hFloor.trans (cubeRootProjectedCofactorSet_subset_floor p a hz))
    limit (1 - ∑ i, a i)
  norm_num at h
  exact h

end LeanGoldbach
