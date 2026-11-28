/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootActualConvolution
import LeanGoldbach.CubeRootCompensationSampling
import LeanGoldbach.CubeRootCofactorEnvelope31
import LeanGoldbach.CubeRootMarkedDensity
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Data.Rat.Floor
import Mathlib.MeasureTheory.Group.Prod
import Mathlib.Order.Interval.Set.Union

/-! Cofactor bounds for the actual negative quartic compensation. -/

noncomputable section

open Finset MeasureTheory
open scoped ContDiff

namespace LeanGoldbach

local notation "Parameters31" => CubeRootParameters CubeRootCase.saving31Over200
/-- The lower block exponent for the quartic calculation is 31/100. -/
private theorem quarticLower (p : Parameters31) : p.lower = 31 / 100 := by
  norm_num [CubeRootParameters.lower, CubeRootCase.endpoint]
/-- The upper block exponent for the quartic calculation is 69/200. -/
private theorem quarticUpper (p : Parameters31) : p.upper = 69 / 200 := by
  norm_num [CubeRootParameters.upper, CubeRootCase.endpoint]
/-- The quartic block window has width 7/200. -/
private theorem quarticWidth (p : Parameters31) : p.width = 7 / 200 := by
  rw [CubeRootParameters.width, quarticLower, quarticUpper]
  norm_num
/-- Selects the first two coordinates as the distinguished quartic marked pair. -/
private def quarticMarks (s : ℕ) : Finset (Fin (2 + s + 1)) :=
  (Finset.univ : Finset (Fin 2)).map (Fin.castAddEmb (s + 1))
/-- Bijection from the two pair positions to the marked coordinate labels. -/
private def quarticLabels (s : ℕ) : Fin 2 ≃ ↥(quarticMarks s) :=
  Equiv.ofBijective
    (fun i => ⟨Fin.castAdd (s + 1) i, Finset.mem_map.mpr ⟨i, Finset.mem_univ _, rfl⟩⟩)
    ⟨fun _ _ h => (Fin.castAddEmb (s + 1)).injective (congrArg Subtype.val h), by
      rintro ⟨i, hi⟩
      obtain ⟨j, _, h⟩ := Finset.mem_map.mp hi
      exact ⟨j, Subtype.ext h⟩⟩
/-- A cofactor-coordinate label is disjoint from the distinguished pair. -/
private theorem quartic_notMarked (s : ℕ) (i : Fin (s + 1)) :
    Fin.natAdd 2 i ∉ quarticMarks s := by
  intro hi
  obtain ⟨j, _, h⟩ := Finset.mem_map.mp hi
  have hval := congrArg Fin.val h
  change j.val = 2 + i.val at hval
  omega
/-- The two quartic marks form a proper subset of the full tuple. -/
private theorem quarticMarks_proper (s : ℕ) : quarticMarks s ≠ Finset.univ := by
  intro h
  exact quartic_notMarked s 0 (h ▸ Finset.mem_univ _)
/-- Each of the first two coordinate labels belongs to the quartic mark. -/
private theorem quarticMark_mem (s : ℕ) (i : Fin 2) : Fin.castAdd (s + 1) i ∈ quarticMarks s :=
  Finset.mem_map.mpr ⟨i, Finset.mem_univ _, rfl⟩
/-- The projected quartic pair-marking cutoff is smooth. -/
private theorem quarticMark_smooth (p : Parameters31) : ContDiff ℝ ∞ (cubeRootQuarticProjectedMark p) := by
  have hCut (v : ℝ) : ContDiff ℝ ∞ (groupedLowerCut p.gap v) := by
    unfold groupedLowerCut
    exact Real.smoothTransition.contDiff.comp ((contDiff_id.sub contDiff_const).div_const _)
  exact ((hCut (1 / 2)).comp (ContDiff.sum (fun i _ => contDiff_apply ℝ _ i))).mul
    (contDiff_prod (fun i _ => (hCut (-p.lower)).comp (contDiff_apply ℝ _ i).neg))
/-- The projected quartic marking cutoff takes values in the unit interval. -/
private theorem quarticMark_range (p : Parameters31) (a : Fin 2 → ℝ) :
    cubeRootQuarticProjectedMark p a ∈ Set.Icc 0 1 := by
  refine ⟨?_, (le_abs_self _).trans (abs_cubeRootQuarticProjectedMark_le_one p a)⟩
  exact mul_nonneg (Real.smoothTransition.nonneg _)
    (Finset.prod_nonneg (fun _ _ => Real.smoothTransition.nonneg _))
/-- The eighth-gap scaling allowance is below both roughness exponents. -/
private theorem quarticCutoff (p : Parameters31) :
    p.gap / 8 < min p.roughExponent p.compensationRoughExponent := by
  unfold CubeRootParameters.roughExponent CubeRootParameters.compensationRoughExponent
  rw [quarticWidth]
  exact lt_min (lt_min (by linarith only [p.gap_lt]) (by linarith only [p.gap_lt]))
    (by linarith only [p.gap_lt])

/-- The normalized lower cutoff of an unmarked coordinate. -/
def cubeRootQuarticCofactorFloor (p : Parameters31) : ℝ :=
  7 / 200 - 3 * p.gap / 8
/-- The quartic cofactor floor lies between 7/400 and 7/200. -/
private theorem quarticCofactorFloor_bounds (p : Parameters31) :
    7 / 400 ≤ cubeRootQuarticCofactorFloor p ∧ cubeRootQuarticCofactorFloor p ≤ 7 / 200 := by
  unfold cubeRootQuarticCofactorFloor
  exact ⟨by linarith only [p.gap_lt], by linarith only [p.gap_pos]⟩

/-- The marked exponents are below 31/100. Smoothing permits their sum to
extend below one half by at most `3 * p.gap / 8`. -/
def cubeRootQuarticNormalizedMarkRegion (p : Parameters31) : Set (Fin 2 → ℝ) :=
  {a | (∀ i, a i ∈ Set.Icc (3 / 16) (31 / 100)) ∧ 1 / 2 - 3 * p.gap / 8 ≤ ∑ i, a i}

/-- The two cofactor exclusions and the four exclusions involving a mark. -/
def cubeRootQuarticCofactorSet (p : Parameters31) (a : Fin 2 → ℝ) : Set ℝ :=
  let v := 1 - ∑ i, a i
  Set.Icc (cubeRootQuarticCofactorFloor p) v \
    (Set.Icc p.lower p.upper ∪ Set.Icc (v - p.upper) (v - p.lower) ∪
      ⋃ i, Set.Icc (p.lower - a i) (p.upper - a i) ∪ Set.Icc (1 - a i - p.upper) (1 - a i - p.lower))
/-- The cofactor exponent set for a fixed marked pair is measurable. -/
theorem measurableSet_cubeRootQuarticCofactorSet (p : Parameters31) (a : Fin 2 → ℝ) :
    MeasurableSet (cubeRootQuarticCofactorSet p a) := by
  exact measurableSet_Icc.diff ((measurableSet_Icc.union measurableSet_Icc).union
    (MeasurableSet.iUnion fun _ => measurableSet_Icc.union measurableSet_Icc))
/-- Every admissible quartic cofactor exponent is above its specified floor. -/
theorem cubeRootQuarticCofactorSet_subset_floor (p : Parameters31) (a : Fin 2 → ℝ) :
    cubeRootQuarticCofactorSet p a ⊆ Set.Ici (cubeRootQuarticCofactorFloor p) := fun _ h => h.1.1
/-- Marked exponent integrand with two pair labels and the remaining cofactor labels. -/
private def quarticKernel (x : Scale) (p : Parameters31) (u : ℝ) (s : ℕ) : (Fin (2 + s + 1) → ℝ) → ℝ :=
  cubeRootProjectedMarkLabelIntegrand x p p.compensationRoughExponent
    (cubeRootQuarticProjectedMark p) (quarticMarks s) (quarticLabels s) u
/-- The quartic kernel restricted to a fixed pair and the complementary sum hyperplane. -/
private def quarticFiber (x : Scale) (p : Parameters31) (u : ℝ) (s : ℕ) (a : Fin 2 → ℝ)
    (b : Fin s → ℝ) : ℝ :=
  quarticKernel x p u s (Fin.append (m := 2) (n := s + 1) a (cubeRootSimplexLift (1 - ∑ i, a i) b))
/-- A nonzero fibre lies in the allowed pair region with every cofactor exponent in its allowed set. -/
private theorem quarticFiber_support (x : Scale) (p : Parameters31) {u : ℝ} (hu : 1 < u)
    (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) (s : ℕ) (a : Fin 2 → ℝ) (b : Fin s → ℝ)
    (hActive : quarticFiber x p u s a b ≠ 0) :
    a ∈ cubeRootQuarticNormalizedMarkRegion p ∧
      ∀ j, cubeRootSimplexLift (1 - ∑ i, a i) b j ∈ cubeRootQuarticCofactorSet p a := by
  let v := 1 - ∑ i, a i
  let t := cubeRootSimplexLift v b
  let θ := Fin.append (m := 2) (n := s + 1) a t
  let dilation := Real.log u / Real.log x.X
  let A (i : Fin (2 + s + 1)) := dilation * θ i
  change cubeRootMarkedExponentIntegrand x p p.compensationRoughExponent (fun _ _ _ => 1) (quarticMarks s) u θ *
    cubeRootQuarticProjectedMark p (fun i => A ((quarticLabels s i).val)) ≠ 0 at hActive
  obtain ⟨hKer, hMark⟩ := mul_ne_zero_iff.mp hActive
  have hSum : ∑ i, θ i = 1 := by
    rw [Fin.sum_univ_add]
    simp only [θ, t, v, Fin.append_left, Fin.append_right, cubeRootSimplexLift_sum, add_sub_cancel]
  have hCut₀ := p.roughExponent_pos.le.trans p.compensationRoughExponent_bounds.1.le
  obtain ⟨hPos, hDel, _, hClose, _, hFloor⟩ := cubeRootMarkedExponentIntegrand_support x p hCut₀
    (fun _ _ _ => 1) (quarticMarks s) (quarticMarks_proper s) hu hScale hSum hKer
  have hPick (i : Fin 2) : A (quarticLabels s i) = dilation * a i := by
    change dilation * (Fin.append (m := 2) (n := s + 1) a t (Fin.castAdd (s + 1) i)) = _
    rw [Fin.append_left]
  simp only [hPick, cubeRootQuarticProjectedMark] at hMark
  obtain ⟨hMarkSum, hMarkProd⟩ := mul_ne_zero_iff.mp hMark
  have hCoord (i : Fin 2) : a i < 31 / 100 := by
    have hCut := groupedLowerCut_lt_of_ne_zero p.gap_pos (fun h => hMarkProd
      (Finset.prod_eq_zero (Finset.mem_univ i) h) :
        groupedLowerCut p.gap (-p.lower) (-(dilation * a i)) ≠ 0)
    have hSingleton := hClose {Fin.castAdd (s + 1) i}
    have hSide := (cubeRootSurvivingBlock_normalized_side p hDel (Finset.singleton_nonempty _) hSingleton).1
    simp only [roughBlockScale, Finset.sum_singleton, θ, Fin.append_left] at hSingleton hSide
    rw [quarticLower, quarticUpper] at hSide
    rw [quarticLower] at hCut
    exact hSide.resolve_right (by
      intro h
      linarith only [hCut, h, (abs_le.mp hSingleton).1, p.gap_lt])
  have hMarkedClose := hClose (quarticMarks s)
  simp only [roughBlockScale, quarticMarks, Finset.sum_map, Fin.castAddEmb_apply, θ, Fin.append_left] at hMarkedClose
  have hMarkedLower := groupedLowerCut_lt_of_ne_zero p.gap_pos hMarkSum
  have hMarkSumLower : 1/2 - 3 * p.gap / 8 ≤ ∑ i, a i := by
    linarith only [hMarkedLower, (abs_le.mp hMarkedClose).2]
  have hCofactor : roughBlockScale θ (Finset.univ \ quarticMarks s) = v := by
    have h := (Finset.sum_sdiff (f := θ) (Finset.subset_univ (quarticMarks s))).trans hSum
    simp only [quarticMarks, Finset.sum_map, Fin.castAddEmb_apply, θ, Fin.append_left] at h
    change roughBlockScale θ (Finset.univ \ quarticMarks s) + ∑ i, a i = 1 at h
    linarith only [h]
  refine ⟨⟨fun i => ⟨?_, (hCoord i).le⟩, hMarkSumLower⟩, fun j => ?_⟩
  · have hPair := hMarkSumLower
    rw [Fin.sum_univ_two] at hPair
    fin_cases i
    · change 3/16 ≤ a 0
      linarith only [hPair, hCoord 1, p.gap_lt]
    · change 3/16 ≤ a 1
      linarith only [hPair, hCoord 0, p.gap_lt]
  · let j' := Fin.natAdd 2 j
    have hNot : j' ∉ quarticMarks s := quartic_notMarked s j
    have hFloor' := hFloor j'
    rw [ite_eq_right hNot, CubeRootParameters.compensationRoughExponent, quarticWidth] at hFloor'
    simp only [j', θ, Fin.append_right] at hFloor'
    have hCofactor' : roughBlockScale θ (Finset.univ \ quarticMarks s) ∈ Set.Icc v v := by rw [hCofactor]; exact ⟨le_rfl, le_rfl⟩
    have hExc (i : Fin 2) := cubeRootMarkedExponentIntegrand_cofactor_exclusions x p hCut₀ (fun _ _ _ => 1)
      (quarticMarks s) (quarticMarks_proper s) hu hScale hSum hKer hNot
      (Finset.singleton_subset_iff.mpr (quarticMark_mem s i)) hCofactor'
      (show roughBlockScale θ {Fin.castAdd (s + 1) i} ∈ Set.Icc (a i) (a i) by
        simp only [roughBlockScale, Finset.sum_singleton, θ, Fin.append_left, Set.mem_Icc, le_refl, and_self])
    have hAmt := Finset.single_le_sum (f := θ) (fun l _ => (hPos l).le) (Finset.mem_sdiff.mpr ⟨Finset.mem_univ j', hNot⟩)
    change θ j' ≤ roughBlockScale θ (Finset.univ \ quarticMarks s) at hAmt
    rw [hCofactor] at hAmt
    simp only [j', θ, Fin.append_right] at hAmt
    refine ⟨⟨by unfold cubeRootQuarticCofactorFloor; linarith only [hFloor'], hAmt⟩, ?_⟩
    simp only [Set.mem_union, Set.mem_iUnion, not_or, not_exists]
    have hex := fun i => hExc i
    simp only [j', θ, Fin.append_right] at hex
    exact ⟨⟨(hex 0).1, (hex 0).2.1⟩, fun i => ⟨(hex i).2.2.1, (hex i).2.2.2⟩⟩
/-- Bounds the quartic kernel by the full harmonic product of reciprocals. -/
private theorem quarticKernel_le_harmonic (x : Scale) (p : Parameters31) {u : ℝ} (hu : 1 < u)
    (s : ℕ) (θ : Fin (2 + s + 1) → ℝ) (hPos : ∀ i, 0 ≤ θ i) :
    quarticKernel x p u s θ ≤ ∏ i, (θ i)⁻¹ := by
  let z := p.compensationRoughExponent
  let I := quarticMarks s
  let A (i : Fin (2 + s + 1)) := (Real.log u / Real.log x.X) * θ i
  let q (i : Fin (2 + s + 1)) := cubeRootExponentCoordinateWeight x (cubeRootMarkedCutoff x p z I i) u (θ i)
  let D := cubeRootDeletionProduct p A
  let M := groupedLowerCut p.gap p.upper (roughBlockScale A (Finset.univ \ I))
  let W := cubeRootQuarticProjectedMark p (fun i => A (quarticLabels s i))
  have hD := cubeRootDeletionProduct_mem_unitInterval p A
  have hM : M ∈ Set.Icc 0 1 := ⟨Real.smoothTransition.nonneg _, Real.smoothTransition.le_one _⟩
  have hW := quarticMark_range p (fun i => A (quarticLabels s i))
  have hq (i : Fin (2 + s + 1)) : q i ∈ Set.Icc 0 (θ i)⁻¹ := by
    simpa only [q, max_eq_right (inv_nonneg.mpr (hPos i))] using
      (cubeRootExponentCoordinateWeight_mem_Icc x (cubeRootMarkedCutoff x p z I i) (θ := θ i) hu)
  have hProd₀ : 0 ≤ ∏ i, q i := Finset.prod_nonneg (fun i _ => (hq i).1)
  have hProd : (∏ i, q i) ≤ ∏ i, (θ i)⁻¹ := Finset.prod_le_prod₀ (fun i _ => (hq i).1) (fun i _ => (hq i).2)
  have hMult : cubeRootMarkedMultiplier p (fun _ _ _ => 1) I (fun _ => 1) A = M := by
    simp [cubeRootMarkedMultiplier, M]
  change D * cubeRootMarkedMultiplier p (fun _ _ _ => 1) I (fun _ => 1) A * (∏ i, q i) * W ≤ _
  rw [hMult]
  exact (mul_le_of_le_one_right (mul_nonneg (mul_nonneg hD.1 hM.1) hProd₀) hW.2).trans
    ((mul_le_of_le_one_left hProd₀ ((mul_le_of_le_one_left hM.1 hD.2).trans hM.2)).trans hProd)
/-- Bounds the fixed-pair kernel by the marked reciprocal product times the cofactor harmonic integrand. -/
private theorem quarticFiber_le_harmonic (x : Scale) (p : Parameters31) {u : ℝ} (hu : 1 < u)
    (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) (s : ℕ) {a : Fin 2 → ℝ}
    (ha : a ∈ cubeRootQuarticNormalizedMarkRegion p) (b : Fin s → ℝ) :
    quarticFiber x p u s a b ≤
      (∏ i, (a i)⁻¹) * cubeRootCofactorHarmonic (cubeRootQuarticCofactorSet p a) s (1 - ∑ i, a i) b := by
  have hw : 0 < cubeRootQuarticCofactorFloor p := lt_of_lt_of_le (by norm_num) (quarticCofactorFloor_bounds p).1
  have ha₀ (i : Fin 2) : 0 ≤ a i := (by norm_num : (0 : ℝ) ≤ 3 / 16).trans (ha.1 i).1
  by_cases hZero : quarticFiber x p u s a b = 0
  · rw [hZero]
    exact mul_nonneg (Finset.prod_nonneg (fun i _ => inv_nonneg.mpr (ha₀ i)))
      (cubeRootCofactorHarmonic_nonneg hw (cubeRootQuarticCofactorSet_subset_floor p a) _ _ _)
  let t := cubeRootSimplexLift (1 - ∑ i, a i) b
  let θ := Fin.append (m := 2) (n := s + 1) a t
  obtain ⟨_, ht⟩ := quarticFiber_support x p hu hScale s a b hZero
  have hθ : ∀ i, 0 ≤ θ i := by
    refine Fin.addCases (m := 2) (n := s + 1) (fun i => ?_) (fun j => ?_)
    · simpa only [θ, Fin.append_left] using ha₀ i
    · simpa only [θ, Fin.append_right] using hw.le.trans (cubeRootQuarticCofactorSet_subset_floor p a (ht j))
  change quarticKernel x p u s θ ≤ _
  calc
    _ ≤ ∏ i : Fin (2 + (s + 1)), (θ i)⁻¹ := quarticKernel_le_harmonic x p hu s θ hθ
    _ = (∏ i, (a i)⁻¹) * ∏ i, (t i)⁻¹ := by
      rw [Fin.prod_univ_add (a := 2) (b := s + 1)]
      simp only [θ, Fin.append_left, Fin.append_right]
    _ = _ := by
      congr 1
      exact Finset.prod_congr rfl (fun j _ => (Set.indicator_of_mem (ht j) _).symm)
/-- The normalized quartic kernel is integrable in the free simplex coordinates. -/
private theorem quarticKernel_integrable (x : Scale) (p : Parameters31) {u : ℝ} (hu : 1 < u)
    (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) (s : ℕ) :
    Integrable (fun a => quarticKernel x p u s (cubeRootSimplexLift 1 a)) :=
  integrable_cubeRootProjectedMarkLabelIntegrand x p (quarticCutoff p) (cubeRootQuarticProjectedMark p)
    (quarticMark_smooth p).continuous zero_le_one (quarticMark_range p) (quarticMarks s) (quarticMarks_proper s)
    (quarticLabels s) hu hScale
/-- Reindexes a positive arity sum with vanishing initial terms by the number of free cofactor coordinates. -/
private theorem sum_positive_shift_quartic (F : ℕ → ℝ) (M : ℕ) (h : ∀ k, 1 ≤ k → k ≤ 2 → F k = 0) :
    ∑ k ∈ Icc 1 M, F k = ∑ s ∈ range (M - 2), F (2 + s + 1) := by
  induction M with
  | zero => simp
  | succ M ih =>
    rw [sum_Icc_succ_top (by omega : 1 ≤ M + 1), ih]
    by_cases hr : M < 2
    · rw [h (M+1) (by omega) hr, add_zero, Nat.sub_eq_zero_of_le (by omega : M ≤ 2),
        Nat.sub_eq_zero_of_le (by omega : M+1 ≤ 2)]
    · rw [show M+1-2 = M-2+1 by omega, sum_range_succ, show 2 + (M-2) + 1 = M+1 by omega]
/-- Disintegrates the marked density over the pair coordinates and their complementary cofactor fibres. -/
private theorem quarticMarkedDensity_eq_fiber (x : Scale) (p : Parameters31) {u : ℝ} (hu : 1 < u)
    (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootMarkedDensity x p (cubeRootQuarticMarkWeight p) u =
      (x.damping u * roughProductWindow x u) * ∑ s ∈ range (groupedMaxAtoms - 2),
        (∫ a, ∫ b, quarticFiber x p u s a b) / ((s + 1).factorial : ℝ) := by
  rw [cubeRootQuarticMarkWeight_eq_projected]
  let w := cubeRootQuarticProjectedMark p
  let F (k : ℕ) := ∑ I ∈ groupedMarkSets k .compensation,
    cubeRootDensityAtArity x (cubeRootMarkedCutoff x p p.compensationRoughExponent I)
      (cubeRootMarkedTupleWeight x p (cubeRootProjectedMarkWeight w) I (fun _ => 1)) u
  have hZero (k : ℕ) (hk : 1 ≤ k) (hk' : k ≤ 2) : F k = 0 := by
    cases k with
    | zero => omega
    | succ k =>
      apply sum_eq_zero
      intro I hI
      have hProper : I ≠ univ := (mem_erase.mp hI).1
      have hCard : I.card ≠ 2 := by
        have hLt := card_lt_card (ssubset_univ_iff.mpr hProper)
        simp only [card_univ, Fintype.card_fin] at hLt
        omega
      have hMark := cubeRootProjectedMarkWeight_eq_zero_of_card_ne w hCard
      simp [cubeRootDensityAtArity, cubeRootContinuousTupleDensity, cubeRootMarkedTupleWeight,
        cubeRootMarkedMultiplier, hMark]
  change (∑ k ∈ Icc 1 groupedMaxAtoms, F k) = _
  rw [sum_positive_shift_quartic F groupedMaxAtoms hZero, Finset.mul_sum]
  refine Finset.sum_congr rfl (fun s _ => ?_)
  unfold F cubeRootDensityAtArity
  rw [cubeRootProjectedMarkedTupleDensity_sum_eq_singleOrder x p p.compensationRoughExponent w
    (quarticMark_smooth p) (by decide : 0 < 2) (by omega : 2 < 2 + s + 1) (quarticMarks s) (quarticLabels s) hu
    (quarticKernel_integrable x p hu hScale s), show 2 + s + 1 - 2 = s + 1 by omega]
  have hSplit := cubeRootSimplexIntegral_split 1 (quarticKernel x p u s) (quarticKernel_integrable x p hu hScale s)
  change (_ / _ * ∫ a, quarticKernel x p u s (cubeRootSimplexLift 1 a)) = _
  rw [hSplit.2]
  change (_ / _ * ∫ a, ∫ b, quarticFiber x p u s a b) = _
  ring
/-- The pair reciprocal product is integrable over the indicated compact positive region. -/
private theorem integrableOn_quarticHarmonic {K : Set (Fin 2 → ℝ)}
    (hK : ∀ a ∈ K, ∀ i, a i ∈ Set.Icc (3 / 16 : ℝ) (31 / 100)) :
    IntegrableOn (fun a : Fin 2 → ℝ => ∏ i, (a i)⁻¹) K := by
  let box : Set (Fin 2 → ℝ) := Set.univ.pi (fun _ => Set.Icc (3 / 16 : ℝ) (31 / 100))
  have hBox : IsCompact box := isCompact_univ_pi (fun _ => isCompact_Icc)
  have hCont : ContinuousOn (fun a : Fin 2 → ℝ => ∏ i, (a i)⁻¹) box := by
    refine continuousOn_finsetProd _ (fun i _ => (continuous_apply i).continuousOn.inv₀ (fun a ha => ?_))
    exact (lt_of_lt_of_le (by norm_num : (0 : ℝ) < 3 / 16) (ha i trivial).1).ne'
  exact (hCont.integrableOn_compact hBox).mono_set (fun a ha i _ => hK a ha i)

/-- A finite cover of the normalized marked projection bounds the complete
actual quartic compensation. Each cell only needs a uniform cofactor cap on
that cell. The arity sum includes every allowed cofactor length. -/
theorem cubeRootQuarticMarkedDensity_le_cells (x : Scale) (p : Parameters31) {u : ℝ} (hu : 1 < u)
    (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8)
    {ι : Type*} (cells : Finset ι) (K : ι → Set (Fin 2 → ℝ)) (B : ι → ℝ)
    (hMeas : ∀ j ∈ cells, MeasurableSet (K j)) (hNonneg : ∀ j ∈ cells, 0 ≤ B j)
    (hBox : ∀ j ∈ cells, ∀ a ∈ K j, ∀ i, a i ∈ Set.Icc (3 / 16 : ℝ) (31 / 100))
    (hCover : ∀ a ∈ cubeRootQuarticNormalizedMarkRegion p, ∃ j ∈ cells, a ∈ K j)
    (hBounds : ∀ j ∈ cells, ∀ a ∈ K j,
      cubeRootCofactorDensity (cubeRootQuarticCofactorSet p a) (groupedMaxAtoms - 2) (1 - ∑ i, a i) ≤ B j) :
    cubeRootMarkedDensity x p (cubeRootQuarticMarkWeight p) u ≤
      (x.damping u * roughProductWindow x u) * ∑ j ∈ cells, B j * ∫ a in K j, ∏ i, (a i)⁻¹ := by
  classical
  let S := range (groupedMaxAtoms - 2)
  let f (s : ℕ) (a : Fin 2 → ℝ) := (∫ b, quarticFiber x p u s a b) / ((s + 1).factorial : ℝ)
  let H (a : Fin 2 → ℝ) : ℝ := ∏ i, (a i)⁻¹
  let g (j : ι) := (K j).indicator (fun a => B j * H a)
  have hSplit (s : ℕ) := cubeRootSimplexIntegral_split 1 (quarticKernel x p u s) (quarticKernel_integrable x p hu hScale s)
  have hInt (s : ℕ) : Integrable (f s) := ((hSplit s).1.integral_prod_left).div_const _
  have hInner : ∀ᵐ a : Fin 2 → ℝ, ∀ s : ℕ, Integrable (quarticFiber x p u s a) :=
    ae_all_iff.mpr (fun s => (hSplit s).1.prod_right_ae)
  have hGInt (j : ι) (hj : j ∈ cells) : Integrable (g j) :=
    (integrable_indicator_iff (hMeas j hj)).mpr ((integrableOn_quarticHarmonic (hBox j hj)).const_mul (B j))
  have hG₀ (a : Fin 2 → ℝ) (j : ι) (hj : j ∈ cells) : 0 ≤ g j a := by
    refine Set.indicator_nonneg (fun z hz => mul_nonneg (hNonneg j hj) (Finset.prod_nonneg (fun i _ => ?_))) a
    exact inv_nonneg.mpr ((by norm_num : (0 : ℝ) ≤ 3 / 16).trans (hBox j hj z hz i).1)
  have hPoint : ∀ᵐ a : Fin 2 → ℝ, ∑ s ∈ S, f s a ≤ ∑ j ∈ cells, g j a := by
    filter_upwards [hInner] with a haInt
    by_cases ha : a ∈ cubeRootQuarticNormalizedMarkRegion p
    · obtain ⟨j, hj, hja⟩ := hCover a ha
      have hH : 0 ≤ H a := Finset.prod_nonneg (fun i _ =>
        inv_nonneg.mpr ((by norm_num : (0 : ℝ) ≤ 3 / 16).trans (ha.1 i).1))
      have hFiber (s : ℕ) : f s a ≤ H a *
          cubeRootCofactorPowerDensity (cubeRootQuarticCofactorSet p a) s (1 - ∑ i, a i) / ((s + 1).factorial : ℝ) := by
        apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg _)
        rw [cubeRootCofactorPowerDensity, ← integral_const_mul]
        exact integral_mono (haInt s)
          ((integrable_cubeRootCofactorHarmonic (measurableSet_cubeRootQuarticCofactorSet p a)
            (lt_of_lt_of_le (by norm_num) (quarticCofactorFloor_bounds p).1)
            (cubeRootQuarticCofactorSet_subset_floor p a) s _).const_mul _) (quarticFiber_le_harmonic x p hu hScale s ha)
      calc
        _ ≤ ∑ s ∈ S, H a * cubeRootCofactorPowerDensity (cubeRootQuarticCofactorSet p a) s (1 - ∑ i, a i) /
            ((s + 1).factorial : ℝ) := Finset.sum_le_sum (fun s _ => hFiber s)
        _ = H a * cubeRootCofactorDensity (cubeRootQuarticCofactorSet p a) (groupedMaxAtoms - 2) (1 - ∑ i, a i) := by
          simp only [cubeRootCofactorDensity, S, Finset.mul_sum, mul_div_assoc]
        _ ≤ H a * B j := mul_le_mul_of_nonneg_left (hBounds j hj a hja) hH
        _ = g j a := by dsimp only [g]; rw [Set.indicator_of_mem hja, mul_comm]
        _ ≤ _ := Finset.single_le_sum (fun i hi => hG₀ a i hi) hj
    · have hZero (s : ℕ) : f s a = 0 := by
        have hZ : quarticFiber x p u s a = 0 := by
          funext b
          exact not_ne_iff.mp (fun h => ha (quarticFiber_support x p hu hScale s a b h).1)
        simp [f, hZ]
      simp only [hZero, sum_const_zero]
      exact sum_nonneg (fun j hj => hG₀ a j hj)
  rw [quarticMarkedDensity_eq_fiber x p hu hScale]
  apply mul_le_mul_of_nonneg_left _ (mul_nonneg (Real.exp_nonneg _) (Real.smoothTransition.nonneg _))
  calc
    _ = ∫ a, ∑ s ∈ S, f s a := by simp only [integral_finsetSum S (fun s _ => hInt s), f, integral_div, S]
    _ ≤ ∫ a, ∑ j ∈ cells, g j a := integral_mono_ae
      (integrable_finsetSum S (fun s _ => hInt s)) (integrable_finsetSum cells hGInt) hPoint
    _ = _ := by
      rw [integral_finsetSum cells hGInt]
      exact Finset.sum_congr rfl (fun j hj => by
        dsimp only [g]
        rw [integral_indicator (hMeas j hj), integral_const_mul])
/-- Change of variables to the pair sum and one of its two coordinates. -/
private def pairCoordinates (swap : Bool) (a : Fin 2 → ℝ) : ℝ × ℝ :=
  (a 0 + a 1, if swap then a 0 else a 1)
/-- Using pair sum and one coordinate as variables preserves planar Lebesgue measure. -/
private theorem pairCoordinates_preservesVolume (swap : Bool) :
    MeasurePreserving (pairCoordinates swap) volume volume := by
  have hA := volume_preserving_finTwoArrow ℝ
  have hB := measurePreserving_add_prod (volume : Measure ℝ) (volume : Measure ℝ)
  have hSwap : MeasurePreserving (@Prod.swap ℝ ℝ) volume volume := Measure.measurePreserving_swap
  cases swap
  · exact hB.comp hA
  · convert hB.comp (hSwap.comp hA) using 1
    funext a
    exact Prod.ext (add_comm _ _) rfl
/-- The radial variable of the pair transformation equals the sum of both exponents. -/
private theorem pairCoordinates_sum (swap : Bool) (a : Fin 2 → ℝ) :
    (pairCoordinates swap a).1 = ∑ i, a i := (Fin.sum_univ_two a).symm
/-- Expresses pair harmonic weight as reciprocals of the selected coordinate and its complement to the sum. -/
private theorem pairCoordinates_prod (swap : Bool) (a : Fin 2 → ℝ) :
    (∏ i, (a i)⁻¹) = ((pairCoordinates swap a).1 - (pairCoordinates swap a).2)⁻¹ *
      ((pairCoordinates swap a).2)⁻¹ := by
  cases swap <;> simp [pairCoordinates, Fin.prod_univ_two, add_sub_cancel_left, mul_comm]
/-- Radial-angular grid cell written in pair-sum and single-coordinate variables. -/
private def pairAngleCell (sLo sHi qLo qHi : ℝ) : Set (ℝ × ℝ) :=
  {z | z.1 ∈ Set.Ioc sLo sHi ∧ z.2 ∈ Set.Icc
    (31/100 - (31/100 - z.1/2) * qHi) (31/100 - (31/100 - z.1/2) * qLo)}
/-- Each radial-angular pair cell is measurable. -/
private theorem measurableSet_pairAngleCell (sLo sHi qLo qHi : ℝ) :
    MeasurableSet (pairAngleCell sLo sHi qLo qHi) :=
  (measurable_fst measurableSet_Ioc).inter (measurableSet_le (by fun_prop) measurable_snd |>.inter
    (measurableSet_le measurable_snd (by fun_prop)))
/-- The two exponents on an admissible grid cell lie between 3/16 and 31/100. -/
private theorem pairAngleCell_bounds {sLo sHi qLo qHi : ℝ}
    (hsLo : 1 / 2 ≤ sLo) (hsHi : sHi ≤ 2 * (31 / 100))
    (hqLo : 0 ≤ qLo) (hqHi : qHi ≤ 1)
    {z : ℝ × ℝ} (hz : z ∈ pairAngleCell sLo sHi qLo qHi) :
    z.1 - z.2 ∈ Set.Icc (3 / 16 : ℝ) (31 / 100) ∧ z.2 ∈ Set.Icc (3 / 16 : ℝ) (31 / 100) := by
  have hw : 0 ≤ 31 / 100 - z.1 / 2 := by linarith only [hsHi, hz.1.2]
  have hyHi : z.2 ≤ 31 / 100 := by linarith only [hz.2.2, mul_nonneg hw hqLo]
  have hyLo : z.1 / 2 ≤ z.2 := by linarith only [hz.2.1, mul_le_of_le_one_right hw hqHi]
  exact ⟨⟨by linarith only [hz.1.1, hsLo, hyHi], by linarith only [hz.1.2, hsHi, hyLo]⟩,
    ⟨by linarith only [hz.1.1, hsLo, hyLo], hyHi⟩⟩
/-- Computes the area of a radial-angular pair cell from its radial endpoints and angular width. -/
private theorem pairAngleCell_volume {sLo sHi qLo qHi : ℝ}
    (hsLo : 1 / 2 ≤ sLo) (hsHi : sHi ≤ 2 * (31 / 100)) (hs : sLo ≤ sHi)
    (hqLo : 0 ≤ qLo) (hqHi : qHi ≤ 1) (hq : qLo ≤ qHi) :
    (volume : Measure (ℝ × ℝ)).real (pairAngleCell sLo sHi qLo qHi) =
      (sHi-sLo) * (qHi-qLo) * ((31/100-sLo/2)+(31/100-sHi/2)) / 2 := by
  let T := pairAngleCell sLo sHi qLo qHi
  let W : ℝ × ℝ → ℝ := T.indicator (fun _ => 1)
  have hT : MeasurableSet T := measurableSet_pairAngleCell ..
  have hFin : volume T ≠ ⊤ := by
    have hBox : IsCompact (Set.Icc sLo sHi ×ˢ Set.Icc (3/16 : ℝ) (31/100)) := isCompact_Icc.prod isCompact_Icc
    apply ne_top_of_le_ne_top (hBox.measure_lt_top (μ := (volume : Measure (ℝ × ℝ)))).ne
    exact measure_mono (fun z hz => ⟨Set.Ioc_subset_Icc_self hz.1, (pairAngleCell_bounds hsLo hsHi hqLo hqHi hz).2⟩)
  have hInt : Integrable W := (integrable_indicator_iff hT).mpr (integrableOn_const hFin)
  calc
    _ = ∫ z, W z := by
      change volume.real T = _
      dsimp only [W]
      rw [integral_indicator hT, setIntegral_const]
      simp
    _ = ∫ s : ℝ, ∫ y : ℝ, W (s,y) := integral_prod W hInt
    _ = ∫ s in Set.Ioc sLo sHi, (qHi-qLo) * (31/100-s/2) := by
      rw [← integral_indicator measurableSet_Ioc]
      refine integral_congr_ae (Filter.Eventually.of_forall (fun s => ?_))
      by_cases hS : s ∈ Set.Ioc sLo sHi
      · let B := Set.Icc (31/100 - (31/100-s/2)*qHi) (31/100 - (31/100-s/2)*qLo)
        have hB (y : ℝ) : W (s,y) = B.indicator (fun _ => 1) y := by
          by_cases hy : y ∈ B
          · dsimp only [W]
            rw [Set.indicator_of_mem (show (s,y) ∈ T from ⟨hS,hy⟩), Set.indicator_of_mem hy]
          · dsimp only [W]
            rw [Set.indicator_of_notMem (fun h : (s,y) ∈ T => hy h.2), Set.indicator_of_notMem hy]
        simp only [hB, Set.indicator_of_mem hS]
        rw [integral_indicator (show MeasurableSet B from measurableSet_Icc), setIntegral_const, smul_eq_mul, mul_one]
        have hW : 0 ≤ 31/100 - s/2 := by linarith only [hS.2, hsHi]
        rw [Real.volume_real_Icc_of_le (by linarith only [mul_le_mul_of_nonneg_left hq hW])]
        ring
      · have hZero (y : ℝ) : W (s,y) = 0 := Set.indicator_of_notMem (fun h : (s,y) ∈ T => hS h.1) _
        simp only [hZero, integral_zero, Set.indicator_of_notMem hS]
    _ = _ := by
      have hCont : Continuous (fun x : ℝ => x / 2) := continuous_id.div_const 2
      rw [← intervalIntegral.integral_of_le hs, intervalIntegral.integral_const_mul,
        intervalIntegral.integral_sub intervalIntegrable_const (hCont.intervalIntegrable sLo sHi),
        intervalIntegral.integral_const, intervalIntegral.integral_div, integral_id, smul_eq_mul]
      ring

/-- Endpoints of the 48 radial intervals, from 1/2 to 62/100. -/
def cubeRootQuarticRadial (i : ℕ) : ℝ := 1/2 + (i : ℝ)/400
/-- Normalized angular breakpoint at one twenty-fourth of the index. -/
private def quarticAngle (j : ℕ) : ℝ := (j : ℝ)/24
/-- The radial breakpoints increase from one half and stay below twice 31/100. -/
private theorem quarticRadial_bounds (i : Fin 48) :
    1/2 ≤ cubeRootQuarticRadial i ∧ cubeRootQuarticRadial (i.val+1) ≤ 2 * (31/100) ∧
      cubeRootQuarticRadial i ≤ cubeRootQuarticRadial (i.val+1) := by
  have hi : (i.val : ℝ) + 1 ≤ 48 := by exact_mod_cast i.isLt
  have hi₀ : (0 : ℝ) ≤ i.val := Nat.cast_nonneg _
  unfold cubeRootQuarticRadial
  push_cast
  exact ⟨by linarith only [hi₀], by linarith only [hi], by linarith⟩
/-- The angular breakpoints increase and stay in the unit interval. -/
private theorem quarticAngle_bounds (j : Fin 24) :
    0 ≤ quarticAngle j ∧ quarticAngle (j.val+1) ≤ 1 ∧ quarticAngle j ≤ quarticAngle (j.val+1) := by
  have hj : (j.val : ℝ) + 1 ≤ 24 := by exact_mod_cast j.isLt
  have hj₀ : (0 : ℝ) ≤ j.val := Nat.cast_nonneg _
  unfold quarticAngle
  push_cast
  exact ⟨by linarith only [hj₀], by linarith only [hj], by linarith⟩

/-- One marked cell, using either labeling of the ordered pair. The radial
interval is open at its lower endpoint, hence the cofactor top is strict. -/
def cubeRootQuarticMarkedCell (i : Fin 48) (j : Fin 24) (swap : Bool) : Set (Fin 2 → ℝ) :=
  pairCoordinates swap ⁻¹' pairAngleCell (cubeRootQuarticRadial i) (cubeRootQuarticRadial (i.val+1))
    (quarticAngle j) (quarticAngle (j.val+1))
/-- The marked coordinate cell, including the selected orientation, is measurable. -/
private theorem markedCell_measurable (i : Fin 48) (j : Fin 24) (swap : Bool) :
    MeasurableSet (cubeRootQuarticMarkedCell i j swap) :=
  (pairCoordinates_preservesVolume swap).measurable (measurableSet_pairAngleCell ..)
/-- Each marked exponent on a quartic grid cell lies in the common positive box. -/
private theorem markedCell_box (i : Fin 48) (j : Fin 24) (swap : Bool) {a : Fin 2 → ℝ}
    (ha : a ∈ cubeRootQuarticMarkedCell i j swap) (k : Fin 2) :
    a k ∈ Set.Icc (3/16 : ℝ) (31/100) := by
  obtain ⟨hX,hY⟩ := pairAngleCell_bounds (quarticRadial_bounds i).1 (quarticRadial_bounds i).2.1
    (quarticAngle_bounds j).1 (quarticAngle_bounds j).2.1 ha
  cases swap <;> simp only [pairCoordinates, Bool.false_eq_true, ↓reduceIte, add_sub_cancel_left,
    add_sub_cancel_right] at hX hY
  all_goals fin_cases k <;> assumption

/-- The extrema used to bound each marked prime and round its exclusions inward. -/
def cubeRootQuarticMarkRange (i : Fin 48) (j : Fin 24) : (ℝ × ℝ) × (ℝ × ℝ) :=
  let sLo := cubeRootQuarticRadial i
  let sHi := cubeRootQuarticRadial (i.val+1)
  let qLo := quarticAngle j
  let qHi := quarticAngle (j.val+1)
  let a := (31/100 : ℝ)
  let wHi := a-sLo/2
  let wLo := a-sHi/2
  ((sLo-a+wHi*qLo, sHi-a+wLo*qHi), (a-wHi*qHi, a-wLo*qLo))
/-- Locates each oriented pair coordinate in its recorded cellwise mark interval. -/
private theorem markedCell_markRange (i : Fin 48) (j : Fin 24) (swap : Bool) {a : Fin 2 → ℝ}
    (ha : a ∈ cubeRootQuarticMarkedCell i j swap) :
    let z := pairCoordinates swap a
    let range := cubeRootQuarticMarkRange i j
    z.1-z.2 ∈ Set.Icc range.1.1 range.1.2 ∧ z.2 ∈ Set.Icc range.2.1 range.2.2 := by
  let z := pairCoordinates swap a
  let sLo := cubeRootQuarticRadial i
  let sHi := cubeRootQuarticRadial (i.val+1)
  let qLo := quarticAngle j
  let qHi := quarticAngle (j.val+1)
  have hz : z ∈ pairAngleCell sLo sHi qLo qHi := ha
  obtain ⟨hS,hY⟩ := hz
  obtain ⟨hqLo,hqHi,hq⟩ := quarticAngle_bounds j
  have hsLo : 0 ≤ z.1-sLo := sub_nonneg.mpr hS.1.le
  have hsHi : 0 ≤ sHi-z.1 := sub_nonneg.mpr hS.2
  have hqHi₀ : 0 ≤ qHi := hqLo.trans hq
  have hqLo₁ : qLo ≤ 1 := hq.trans hqHi
  change z.1-z.2 ∈ Set.Icc (sLo-31/100+(31/100-sLo/2)*qLo) (sHi-31/100+(31/100-sHi/2)*qHi) ∧
    z.2 ∈ Set.Icc (31/100-(31/100-sLo/2)*qHi) (31/100-(31/100-sHi/2)*qLo)
  exact ⟨⟨by nlinarith only [hY.2, mul_nonneg hsLo (show 0 ≤ 1-qLo/2 by linarith only [hqLo₁])],
      by nlinarith only [hY.1, mul_nonneg hsHi (show 0 ≤ 1-qHi/2 by linarith only [hqHi]) ]⟩,
    ⟨by nlinarith only [hY.1, mul_nonneg hsLo hqHi₀], by nlinarith only [hY.2, mul_nonneg hsHi hqLo]⟩⟩
/-- Both lower endpoints of the mark-coordinate ranges are at least 3/16. -/
private theorem quarticMarkRange_lower (i : Fin 48) (j : Fin 24) :
    3/16 ≤ (cubeRootQuarticMarkRange i j).1.1 ∧ 3/16 ≤ (cubeRootQuarticMarkRange i j).2.1 := by
  obtain ⟨hLo,hHi,hMid⟩ := quarticRadial_bounds i
  have hw : 0 ≤ 31/100 - cubeRootQuarticRadial i / 2 := by linarith only [hHi,hMid]
  obtain ⟨h₀,h₁,hq⟩ := quarticAngle_bounds j
  exact ⟨by
    change 3/16 ≤ cubeRootQuarticRadial i-31/100+(31/100-cubeRootQuarticRadial i/2)*quarticAngle j
    linarith only [hLo, mul_nonneg hw h₀], by
    change 3/16 ≤ 31/100-(31/100-cubeRootQuarticRadial i/2)*quarticAngle (j.val+1)
    linarith only [hLo, mul_le_of_le_one_right hw h₁]⟩

/-- The area estimate times the reciprocal of both coordinate minima. It
includes both orders of each pair. -/
def cubeRootQuarticCellMass (i : Fin 48) (j : Fin 24) : ℝ :=
  let sLo := cubeRootQuarticRadial i
  let sHi := cubeRootQuarticRadial (i.val+1)
  let bounds := cubeRootQuarticMarkRange i j
  (sHi-sLo)*((31/100-sLo/2)+(31/100-sHi/2))/(24*bounds.1.1*bounds.2.1)
/-- Each marked cell mass is nonnegative and at most 1/2800. -/
private theorem quarticCellMass_bounds (i : Fin 48) (j : Fin 24) :
    0 ≤ cubeRootQuarticCellMass i j ∧ cubeRootQuarticCellMass i j ≤ 1/2800 := by
  let sLo := cubeRootQuarticRadial i
  let sHi := cubeRootQuarticRadial (i.val+1)
  let bounds := cubeRootQuarticMarkRange i j
  obtain ⟨hsLo, hsHi, hs⟩ := quarticRadial_bounds i
  have hsDiff : sHi-sLo = 1/400 := by unfold sHi sLo cubeRootQuarticRadial; push_cast; ring
  obtain ⟨hX,hY⟩ := quarticMarkRange_lower i j
  have hW₀ : 0 ≤ (31/100-sLo/2)+(31/100-sHi/2) := by linarith only [hsHi, hs]
  have hW₁ : (31/100-sLo/2)+(31/100-sHi/2) ≤ 3/25 := by linarith only [hsLo, hs]
  have hX₀ : 0 < bounds.1.1 := lt_of_lt_of_le (by norm_num) hX
  have hY₀ : 0 < bounds.2.1 := lt_of_lt_of_le (by norm_num) hY
  change 0 ≤ (sHi-sLo)*((31/100-sLo/2)+(31/100-sHi/2))/(24*bounds.1.1*bounds.2.1) ∧
    (sHi-sLo)*((31/100-sLo/2)+(31/100-sHi/2))/(24*bounds.1.1*bounds.2.1) ≤ 1/2800
  rw [hsDiff]
  constructor
  · exact div_nonneg (mul_nonneg (by norm_num) hW₀) (by positivity)
  · apply (div_le_iff₀ (by positivity)).mpr
    have hXY := mul_le_mul hX hY (by norm_num : (0:ℝ) ≤ 3/16) hX₀.le
    change (3/16:ℝ)*(3/16) ≤ bounds.1.1*bounds.2.1 at hXY
    nlinarith only [hW₁, hXY]
/-- A pointwise majorant for pair harmonic weight bounds its integral by that majorant times area. -/
private theorem quarticHarmonic_integral_le {K : Set (Fin 2 → ℝ)} (hM : MeasurableSet K)
    (hBox : ∀ a ∈ K, ∀ i, a i ∈ Set.Icc (3/16 : ℝ) (31/100)) (C : ℝ)
    (hWeight : ∀ a ∈ K, (∏ i, (a i)⁻¹) ≤ C) :
    (∫ a in K, ∏ i, (a i)⁻¹) ≤ C * volume.real K := by
  let box : Set (Fin 2 → ℝ) := Set.univ.pi (fun _ => Set.Icc (3 / 16 : ℝ) (31 / 100))
  have hBoxCompact : IsCompact box := isCompact_univ_pi (fun _ => isCompact_Icc)
  have hFin : volume K ≠ ⊤ :=
    ne_top_of_le_ne_top hBoxCompact.measure_lt_top.ne (measure_mono (fun a ha i _ => hBox a ha i))
  rw [mul_comm C, ← smul_eq_mul, ← setIntegral_const]
  exact setIntegral_mono_on (integrableOn_quarticHarmonic hBox) (integrableOn_const hFin) hM hWeight
/-- Each orientation contributes at most half the assigned harmonic cell mass. -/
private theorem markedCell_harmonic_le (i : Fin 48) (j : Fin 24) (swap : Bool) :
    (∫ a in cubeRootQuarticMarkedCell i j swap, ∏ k, (a k)⁻¹) ≤ cubeRootQuarticCellMass i j / 2 := by
  let bounds := cubeRootQuarticMarkRange i j
  obtain ⟨hX,hY⟩ := quarticMarkRange_lower i j
  have hX₀ : 0 < bounds.1.1 := lt_of_lt_of_le (by norm_num) hX
  have hY₀ : 0 < bounds.2.1 := lt_of_lt_of_le (by norm_num) hY
  have hW (a : Fin 2 → ℝ) (ha : a ∈ cubeRootQuarticMarkedCell i j swap) :
      (∏ k, (a k)⁻¹) ≤ (bounds.1.1)⁻¹ * (bounds.2.1)⁻¹ := by
    have hR := markedCell_markRange i j swap ha
    rw [pairCoordinates_prod swap]
    exact mul_le_mul (inv_anti₀ hX₀ hR.1.1) (inv_anti₀ hY₀ hR.2.1)
      (inv_nonneg.mpr (hY₀.le.trans hR.2.1)) (inv_nonneg.mpr hX₀.le)
  refine (quarticHarmonic_integral_le (markedCell_measurable i j swap)
    (fun _ ha => markedCell_box i j swap ha) _ hW).trans_eq ?_
  rw [cubeRootQuarticMarkedCell,
    (pairCoordinates_preservesVolume swap).measureReal_preimage (measurableSet_pairAngleCell ..).nullMeasurableSet,
    pairAngleCell_volume (quarticRadial_bounds i).1 (quarticRadial_bounds i).2.1
      (quarticRadial_bounds i).2.2 (quarticAngle_bounds j).1 (quarticAngle_bounds j).2.1 (quarticAngle_bounds j).2.2]
  have hAngle : quarticAngle (j.val+1)-quarticAngle j = 1/24 := by unfold quarticAngle; push_cast; ring
  rw [hAngle, cubeRootQuarticCellMass]
  change _ = (cubeRootQuarticRadial (i.val+1)-cubeRootQuarticRadial i) *
    ((31/100-cubeRootQuarticRadial i/2)+(31/100-cubeRootQuarticRadial (i.val+1)/2)) /
      (24*bounds.1.1*bounds.2.1) / 2
  field_simp [hX₀.ne', hY₀.ne']
/-- The 48 radial and 24 angular subdivisions in both orientations cover the indicated pair region. -/
private theorem markedCell_cover {a : Fin 2 → ℝ} (hA : ∀ i, a i ≤ 31/100)
    (hS : 1/2 < ∑ i, a i) : ∃ (i : Fin 48) (j : Fin 24) (swap : Bool), a ∈ cubeRootQuarticMarkedCell i j swap := by
  have hSumTop : ∑ i, a i ≤ 2*(31/100) := by
    rw [Fin.sum_univ_two]
    linarith only [hA 0, hA 1]
  have hRad : (∑ i, a i) ∈ Set.Ioc (cubeRootQuarticRadial 0) (cubeRootQuarticRadial 48) := by
    rw [show cubeRootQuarticRadial 0 = 1/2 by norm_num [cubeRootQuarticRadial],
      show cubeRootQuarticRadial 48 = 2*(31/100) by norm_num [cubeRootQuarticRadial]]
    exact ⟨hS, hSumTop⟩
  have hRad' := Ioc_subset_biUnion_Ioc 48 cubeRootQuarticRadial hRad
  simp only [Set.mem_iUnion, Finset.mem_range, exists_prop] at hRad'
  obtain ⟨i, hi, hR⟩ := hRad'
  let swap := decide (a 1 ≤ a 0)
  let z := pairCoordinates swap a
  have hY : z.1 / 2 ≤ z.2 ∧ z.2 ≤ 31/100 := by
    by_cases h : a 1 ≤ a 0
    · change (a 0 + a 1)/2 ≤ (if swap then a 0 else a 1) ∧ (if swap then a 0 else a 1) ≤ _
      simp only [swap, decide_eq_true h, ↓reduceIte]
      exact ⟨by linarith only [h], hA 0⟩
    · change (a 0 + a 1)/2 ≤ (if swap then a 0 else a 1) ∧ (if swap then a 0 else a 1) ≤ _
      simp only [swap, decide_eq_false h, Bool.false_eq_true, ↓reduceIte]
      exact ⟨by linarith only [lt_of_not_ge h], hA 1⟩
  let width := (31/100 : ℝ) - z.1/2
  have hWidth : 0 ≤ width := by dsimp only [width]; rw [pairCoordinates_sum]; linarith only [hSumTop]
  have hR' : z.1 ∈ Set.Ioc (cubeRootQuarticRadial i) (cubeRootQuarticRadial (i+1)) := by
    rwa [pairCoordinates_sum]
  by_cases hZero : width = 0
  · have hEq : z.2 = 31/100 := by dsimp only [width] at hZero; linarith only [hY.1, hY.2, hZero]
    refine ⟨⟨i,hi⟩, 0, swap, hR', ?_⟩
    change z.2 ∈ Set.Icc (31/100-width*quarticAngle 1) (31/100-width*quarticAngle 0)
    simp [hZero, hEq]
  let q := ((31/100:ℝ) - z.2)/width
  have hWp := lt_of_le_of_ne hWidth (Ne.symm hZero)
  have hQ₀ : 0 ≤ q := div_nonneg (sub_nonneg.mpr hY.2) hWidth
  have hQ₁ : q ≤ 1 := (div_le_one hWp).mpr (sub_le_sub_left hY.1 _)
  have hQ : ∃ j < 24, q ∈ Set.Icc (quarticAngle j) (quarticAngle (j+1)) := by
    by_cases hq : q = 0
    · exact ⟨0, by decide, by norm_num [hq, quarticAngle]⟩
    · have hqI : q ∈ Set.Ioc (quarticAngle 0) (quarticAngle 24) := by
        norm_num [quarticAngle]
        exact ⟨lt_of_le_of_ne hQ₀ (Ne.symm hq), hQ₁⟩
      have h := Ioc_subset_biUnion_Ioc 24 quarticAngle hqI
      simp only [Set.mem_iUnion, Finset.mem_range, exists_prop] at h
      obtain ⟨j, hj, h⟩ := h
      exact ⟨j, hj, Set.Ioc_subset_Icc_self h⟩
  obtain ⟨j, hj, hQ⟩ := hQ
  refine ⟨⟨i,hi⟩, ⟨j,hj⟩, swap, hR', ?_⟩
  change z.2 ∈ Set.Icc (31/100-width*quarticAngle (j+1)) (31/100-width*quarticAngle j)
  have hyEq : width*q = 31/100-z.2 := by unfold q; field_simp [hZero]
  exact ⟨by linarith only [hyEq, mul_le_mul_of_nonneg_left hQ.2 hWidth],
    by linarith only [hyEq, mul_le_mul_of_nonneg_left hQ.1 hWidth]⟩
/-- Narrow strip near pair sum one half caused by smoothing the marking cutoff. -/
private def quarticSmoothingStrip (p : Parameters31) : Set (Fin 2 → ℝ) :=
  Set.univ.pi (fun _ => Set.Icc (3/16 : ℝ) (31/100)) ∩
    (fun a : Fin 2 → ℝ => ∑ i, a i) ⁻¹' Set.Icc (1/2-3*p.gap/8) (1/2)
/-- The quartic smoothing strip is measurable. -/
private theorem quarticStrip_measurable (p : Parameters31) : MeasurableSet (quarticSmoothingStrip p) := by
  exact (MeasurableSet.univ_pi (fun _ => measurableSet_Icc)).inter ((by fun_prop :
    Measurable (fun a : Fin 2 → ℝ => ∑ i, a i)) measurableSet_Icc)
/-- The harmonic mass of the smoothing strip is at most 53/40 times the gap. -/
private theorem quarticStrip_harmonic_le (p : Parameters31) :
    (∫ a in quarticSmoothingStrip p, ∏ i, (a i)⁻¹) ≤ (53/40) * p.gap := by
  let R := Set.Icc (1/2-3*p.gap/8) (1/2) ×ˢ Set.Icc (3/16 : ℝ) (31/100)
  have hM : MeasurableSet R := measurableSet_Icc.prod measurableSet_Icc
  have hCompact : IsCompact R := isCompact_Icc.prod isCompact_Icc
  have hSub : quarticSmoothingStrip p ⊆ pairCoordinates false ⁻¹' R := by
    intro a ha
    exact ⟨by rw [pairCoordinates_sum]; exact ha.2, ha.1 1 trivial⟩
  have hVol := (pairCoordinates_preservesVolume false).measure_preimage hM.nullMeasurableSet
  have hVol' : volume.real (quarticSmoothingStrip p) ≤ (volume : Measure (ℝ × ℝ)).real R := by
    have h := measureReal_mono hSub (by rw [hVol]; exact (hCompact.measure_lt_top (μ := (volume : Measure (ℝ × ℝ)))).ne)
    simpa only [measureReal_def, hVol] using h
  have hConst (a : Fin 2 → ℝ) (ha : a ∈ quarticSmoothingStrip p) : (∏ i, (a i)⁻¹) ≤ (16/3)^2 := by
    rw [Fin.prod_univ_two, sq]
    have hi (i : Fin 2) : (a i)⁻¹ ≤ 16/3 := by
      simpa only [show ((3/16:ℝ)⁻¹) = 16/3 by norm_num] using inv_anti₀ (by norm_num : (0:ℝ) < 3/16) (ha.1 i trivial).1
    exact mul_le_mul (hi 0) (hi 1) (inv_nonneg.mpr ((by norm_num : (0:ℝ) ≤ 3/16).trans (ha.1 1 trivial).1)) (by norm_num)
  refine (quarticHarmonic_integral_le (quarticStrip_measurable p) (fun _ ha i => ha.1 i trivial) _ hConst).trans ?_
  refine (mul_le_mul_of_nonneg_left hVol' (by positivity)).trans ?_
  have hg : 1/2 - 3*p.gap/8 ≤ (1/2:ℝ) := by linarith only [p.gap_pos]
  dsimp only [R]
  rw [measureReal_def, Measure.volume_eq_prod, Measure.prod_prod, ENNReal.toReal_mul,
    ← measureReal_def, ← measureReal_def, Real.volume_real_Icc_of_le hg, Real.volume_real_Icc_of_le (by norm_num)]
  linarith only [p.gap_pos]
/-- Replaces the smoothed cofactor floor by the ideal 7/200 floor with a controlled density error. -/
private theorem quarticCofactorDensity_le_cutoff (p : Parameters31) (a : Fin 2 → ℝ) (n : ℕ)
    (hA : ∀ i, a i ≤ 31/100) :
    cubeRootCofactorDensity (cubeRootQuarticCofactorSet p a) n (1 - ∑ i, a i) ≤
      cubeRootCofactorDensity (cubeRootQuarticCofactorSet p a ∩ Set.Ici (7/200)) n (1 - ∑ i, a i) +
        (400/7)^2 * (3*p.gap/8) := by
  have hV : (7/200 : ℝ) ≤ 1 - ∑ i, a i := by
    rw [Fin.sum_univ_two]
    linarith only [hA 0, hA 1]
  have h := cubeRootCofactorDensity_le_cutoff_add_strip (measurableSet_cubeRootQuarticCofactorSet p a)
    (by norm_num : (0 : ℝ) < 7/400) (quarticCofactorFloor_bounds p).1
    (cubeRootQuarticCofactorSet_subset_floor p a) (quarticCofactorFloor_bounds p).2 n hV
  rw [show (7/400 : ℝ)⁻¹ = 400/7 by norm_num,
    show 7/200 - cubeRootQuarticCofactorFloor p = 3*p.gap/8 by unfold cubeRootQuarticCofactorFloor; ring] at h
  exact h

/-- The 48 by 24 cell sum bounds the full quartic compensation up to an
explicit error for both smooth cutoffs. The cofactor caps are stated at the
limiting roughness cutoff 7/200. -/
theorem cubeRootQuarticMarkedDensity_le_angularSum (x : Scale) (p : Parameters31) {u : ℝ} (hu : 1 < u)
    (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) (cap : Fin 48 → Fin 24 → ℝ)
    (hCap₀ : ∀ i j, 0 ≤ cap i j)
    (hCap : ∀ i j swap a, a ∈ cubeRootQuarticMarkedCell i j swap →
      cubeRootCofactorDensity (cubeRootQuarticCofactorSet p a ∩ Set.Ici (7/200)) (groupedMaxAtoms - 2)
        (1 - ∑ k, a k) ≤ cap i j) :
    cubeRootMarkedDensity x p (cubeRootQuarticMarkWeight p) u ≤
      (x.damping u * roughProductWindow x u) * ((∑ i, ∑ j, cap i j * cubeRootQuarticCellMass i j) + 600*p.gap) := by
  classical
  let E := (400/7 : ℝ)^2 * (3*p.gap/8)
  have hE : 0 ≤ E := mul_nonneg (sq_nonneg _) (by linarith only [p.gap_pos])
  let K : Option (Fin 48 × Fin 24 × Bool) → Set (Fin 2 → ℝ)
    | none => quarticSmoothingStrip p
    | some (i,j,swap) => cubeRootQuarticMarkedCell i j swap
  let B : Option (Fin 48 × Fin 24 × Bool) → ℝ
    | none => 40
    | some (i,j,_) => cap i j + E
  have hM (c : Option (Fin 48 × Fin 24 × Bool)) : MeasurableSet (K c) := by
    rcases c with _ | ⟨i,j,swap⟩
    · exact quarticStrip_measurable p
    · exact markedCell_measurable i j swap
  have hB₀ (c : Option (Fin 48 × Fin 24 × Bool)) : 0 ≤ B c := by
    rcases c with _ | ⟨i,j,swap⟩
    · norm_num [B]
    · exact add_nonneg (hCap₀ i j) hE
  have hBox (c : Option (Fin 48 × Fin 24 × Bool)) (a : Fin 2 → ℝ) (ha : a ∈ K c) (i : Fin 2) :
      a i ∈ Set.Icc (3/16 : ℝ) (31/100) := by
    rcases c with _ | ⟨j,k,swap⟩
    · exact ha.1 i trivial
    · exact markedCell_box j k swap ha i
  have hCover (a : Fin 2 → ℝ) (ha : a ∈ cubeRootQuarticNormalizedMarkRegion p) :
      ∃ c : Option (Fin 48 × Fin 24 × Bool), a ∈ K c := by
    by_cases hs : (∑ i, a i) ≤ 1/2
    · exact ⟨none, (fun i _ => ha.1 i), ha.2, hs⟩
    · obtain ⟨i,j,swap,h⟩ := markedCell_cover (fun i => (ha.1 i).2) (lt_of_not_ge hs)
      exact ⟨some (i,j,swap), h⟩
  have hActual (c : Option (Fin 48 × Fin 24 × Bool)) (a : Fin 2 → ℝ) (ha : a ∈ K c) :
      cubeRootCofactorDensity (cubeRootQuarticCofactorSet p a) (groupedMaxAtoms - 2) (1 - ∑ i, a i) ≤ B c := by
    rcases c with _ | ⟨i,j,swap⟩
    · have hFloor : (1/40 : ℝ) ≤ cubeRootQuarticCofactorFloor p := by
        unfold cubeRootQuarticCofactorFloor
        linarith only [p.gap_lt]
      have h := cubeRootCofactorDensity_le_inv (measurableSet_cubeRootQuarticCofactorSet p a)
        (by norm_num : (0 : ℝ) < 1/40)
        (fun t ht => hFloor.trans (cubeRootQuarticCofactorSet_subset_floor p a ht)) (groupedMaxAtoms - 2) (1 - ∑ i, a i)
      simpa only [show (1/40 : ℝ)⁻¹ = 40 by norm_num] using h
    · exact (quarticCofactorDensity_le_cutoff p a _ (fun k => (markedCell_box i j swap ha k).2)).trans
        (add_le_add (hCap i j swap a ha) le_rfl)
  have hMain := cubeRootQuarticMarkedDensity_le_cells x p hu hScale Finset.univ K B (fun c _ => hM c)
    (fun c _ => hB₀ c) (fun c _ => hBox c) (fun a ha => by
      obtain ⟨c,hc⟩ := hCover a ha
      exact ⟨c, Finset.mem_univ _, hc⟩) (fun c _ => hActual c)
  refine hMain.trans (mul_le_mul_of_nonneg_left ?_ (mul_nonneg (Real.exp_nonneg _) (Real.smoothTransition.nonneg _)))
  have hSum :
      (∑ c, B c * ∫ a in K c, ∏ k, (a k)⁻¹) ≤
        53*p.gap + ∑ i : Fin 48, ∑ j : Fin 24, (cap i j + E) * cubeRootQuarticCellMass i j := by
    rw [Fintype.sum_option, Fintype.sum_prod_type]
    simp_rw [Fintype.sum_prod_type]
    refine add_le_add ?_ (Finset.sum_le_sum (fun i _ => Finset.sum_le_sum (fun j _ => ?_)))
    · change 40 * (∫ a in quarticSmoothingStrip p, ∏ k, (a k)⁻¹) ≤ 53*p.gap
      linarith only [quarticStrip_harmonic_le p]
    · calc
        _ ≤ ∑ _ : Bool, (cap i j + E) * (cubeRootQuarticCellMass i j / 2) := by
          exact Finset.sum_le_sum (fun swap _ =>
            mul_le_mul_of_nonneg_left (markedCell_harmonic_le i j swap) (add_nonneg (hCap₀ i j) hE))
        _ = _ := by simp [Finset.sum_const]; ring
  refine hSum.trans ?_
  simp_rw [add_mul, Finset.sum_add_distrib, ← Finset.mul_sum]
  have hMass : (∑ i : Fin 48, ∑ j : Fin 24, cubeRootQuarticCellMass i j) ≤ 48 * 24 / 2800 := by
    calc
      _ ≤ ∑ _ : Fin 48, ∑ _ : Fin 24, (1/2800 : ℝ) :=
        Finset.sum_le_sum (fun i _ => Finset.sum_le_sum (fun j _ => (quarticCellMass_bounds i j).2))
      _ = _ := by norm_num [Finset.sum_const]
  have hError := mul_le_mul_of_nonneg_left hMass hE
  dsimp only [E] at hError ⊢
  linarith only [hError, p.gap_pos]
/-- Lower endpoint of the cofactor residual sum after fixing the radial cell. -/
private def quarticResidualLo (i : Fin 48) : ℝ := 1 - cubeRootQuarticRadial (i.val+1)
/-- Upper endpoint of the cofactor residual sum after fixing the radial cell. -/
private def quarticResidualHi (i : Fin 48) : ℝ := 1 - cubeRootQuarticRadial i
/-- Places the unmarked residual sum in the half-open interval belonging to the marked radial cell. -/
private theorem markedCell_residual {i : Fin 48} {j : Fin 24} {swap : Bool} {a : Fin 2 → ℝ}
    (ha : a ∈ cubeRootQuarticMarkedCell i j swap) :
    1 - ∑ k, a k ∈ Set.Ico (quarticResidualLo i) (quarticResidualHi i) := by
  have hs := ha.1
  rw [pairCoordinates_sum] at hs
  exact ⟨sub_le_sub_left hs.2 _, sub_lt_sub_left hs.1 _⟩
/-- The admissible radial residual sums lie between 69/200 and one. -/
private theorem quarticResidual_bounds {i : Fin 48} {v : ℝ}
    (hv : v ∈ Set.Ico (quarticResidualLo i) (quarticResidualHi i)) : v ∈ Set.Icc (69/200 : ℝ) 1 := by
  have hLo := hv.1
  have hHi := hv.2
  dsimp only [quarticResidualLo, quarticResidualHi] at hLo hHi
  exact ⟨by linarith only [hLo, (quarticRadial_bounds i).2.1], by linarith only [hHi, (quarticRadial_bounds i).1]⟩
/-- Index of the mesh cell at the residual interval's lower endpoint. -/
private def quarticGridLeft (s : ℝ) (i : Fin 48) : ℕ := ⌊quarticResidualLo i / s⌋₊
/-- Upper index obtained by rounding the residual interval's high endpoint upwards. -/
private def quarticGridRight (s : ℝ) (i : Fin 48) : ℕ := ⌈quarticResidualHi i / s⌉₊
/-- A grid cell containing the chosen residual has index within the stored radial span. -/
private theorem quarticGrid_mem_span {s : ℝ} (hs : 0 < s) {i : Fin 48} {v : ℝ}
    (hv : v ∈ Set.Ico (quarticResidualLo i) (quarticResidualHi i))
    {m : ℕ} (hm : v ∈ cubeRootExponentCell s m) :
    m ∈ Finset.Ico (quarticGridLeft s i) (quarticGridRight s i) := by
  have hV : 0 ≤ v := (by norm_num : (0 : ℝ) ≤ 69/200).trans (quarticResidual_bounds hv).1
  have hFloor : ⌊v / s⌋₊ = m := by
    apply (Nat.floor_eq_iff (div_nonneg hV hs.le)).mpr
    exact ⟨(le_div_iff₀ hs).2 (by simpa only [mul_comm] using hm.1),
      (div_lt_iff₀ hs).2 (by simpa only [mul_comm, Nat.cast_add, Nat.cast_one] using hm.2)⟩
  refine Finset.mem_Ico.mpr ⟨?_, ?_⟩
  · exact hFloor ▸ Nat.floor_mono (div_le_div_of_nonneg_right hv.1 hs.le)
  · rw [quarticGridRight, Nat.lt_ceil, ← hFloor]
    exact (Nat.floor_le (div_nonneg hV hs.le)).trans_lt (div_lt_div_of_pos_right hv.2 hs)
/-- Every residual in the radial interval belongs to a mesh cell in that span. -/
private theorem quarticGrid_exists {s : ℝ} (hs : 0 < s) {i : Fin 48} {v : ℝ}
    (hv : v ∈ Set.Ico (quarticResidualLo i) (quarticResidualHi i)) :
    ∃ m ∈ Finset.Ico (quarticGridLeft s i) (quarticGridRight s i), v ∈ cubeRootExponentCell s m := by
  have hV : 0 ≤ v := (by norm_num : (0 : ℝ) ≤ 69/200).trans (quarticResidual_bounds hv).1
  let m := ⌊v / s⌋₊
  have hm : v ∈ cubeRootExponentCell s m := by
    have hl : (m : ℝ) ≤ v/s := Nat.floor_le (div_nonneg hV hs.le)
    have hr : v/s < (m : ℝ) + 1 := Nat.lt_floor_add_one _
    exact ⟨by simpa only [mul_comm] using (le_div_iff₀ hs).mp hl,
      by simpa only [mul_comm, Nat.cast_add, Nat.cast_one] using (div_lt_iff₀ hs).mp hr⟩
  exact ⟨m, quarticGrid_mem_span hs hv hm, hm⟩
/-- The ideal cofactor set excludes the intervals forced by the marked coordinates and the block window. -/
private theorem quarticIdealCofactorSet_exclusions (p : Parameters31) {a : Fin 2 → ℝ} {t : ℝ}
    (ht : t ∈ cubeRootQuarticCofactorSet p a ∩ Set.Ici (7/200)) :
    let v := 1 - ∑ k, a k
    7/200 ≤ t ∧ t ≤ v ∧ t ∉ Set.Icc (31/100) (69/200) ∧ t ∉ Set.Icc (v-69/200) (v-31/100) ∧
      ∀ i, t ∉ Set.Icc (31/100-a i) (69/200-a i) ∧ t ∉ Set.Icc (1-a i-69/200) (1-a i-31/100) := by
  have h := ht.1.2
  simp only [Set.mem_union, Set.mem_iUnion, not_or, not_exists, quarticLower, quarticUpper] at h
  exact ⟨ht.2, ht.1.1.2, h.1.1, h.1.2, h.2⟩

/-- The cap from the ordinary cofactor buckets meeting a given radial cell. -/
def cubeRootQuarticBasicCofactorCap (i : Fin 48) : ℝ :=
  ((Finset.Ico (quarticGridLeft (7/3200) i) (quarticGridRight (7/3200) i)).sup cubeRoot31CofactorBucketUnits : ℕ) /
    (350000000 : ℝ)
/-- The coarse radial cofactor cap bounds the ideal cofactor density throughout the marked cell. -/
private theorem quarticIdealCofactor_le_basic (p : Parameters31) {i : Fin 48} {j : Fin 24}
    {swap : Bool} {a : Fin 2 → ℝ} (ha : a ∈ cubeRootQuarticMarkedCell i j swap) (n : ℕ) :
    cubeRootCofactorDensity (cubeRootQuarticCofactorSet p a ∩ Set.Ici (7/200)) n (1 - ∑ k, a k) ≤
      cubeRootQuarticBasicCofactorCap i := by
  let v := 1 - ∑ k, a k
  let I := cubeRootQuarticCofactorSet p a ∩ Set.Ici (7/200)
  have hv := markedCell_residual ha
  obtain ⟨k,hk,m,hm,hCell⟩ := cubeRoot31CofactorBucket_exists (quarticResidual_bounds hv)
  obtain ⟨hmLo,hmHi⟩ := Finset.mem_Ico.mp hm
  have hCastLo : ((8*k : ℕ) : ℝ) ≤ m := by exact_mod_cast hmLo
  have hCastHi : (m : ℝ) + 1 ≤ ((8*k+8 : ℕ) : ℝ) := by exact_mod_cast hmHi
  have hKCell : v ∈ cubeRootExponentCell (7/3200) k := by
    obtain ⟨hLow,hHigh⟩ := hCell
    push_cast at hCastLo hCastHi hLow hHigh
    constructor
    · change (7/3200:ℝ)*k ≤ v
      linarith only [hCastLo, hLow]
    · change v < (7/3200:ℝ)*((k:ℝ)+1)
      linarith only [hCastHi, hHigh]
  have hMeas : MeasurableSet I := (measurableSet_cubeRootQuarticCofactorSet p a).inter measurableSet_Ici
  have hIn (t : ℝ) (ht : t ∈ I) :
      t < (7/25600:ℝ)*((8*k+8 : ℕ) : ℝ) ∧ t ∉ Set.Icc (31/100) (69/200) ∧
      t ∉ Set.Icc ((7/25600:ℝ)*((8*k+8 : ℕ) : ℝ)-69/200) ((7/25600:ℝ)*((8*k : ℕ) : ℝ)-31/100) := by
    obtain ⟨_,hTop,hAtom,hOther,_⟩ := quarticIdealCofactorSet_exclusions p ht
    have hKTop : v < (7/25600:ℝ)*((8*k+8 : ℕ) : ℝ) := by
      have h := hKCell.2
      change v < (7/3200:ℝ)*((k:ℝ)+1) at h
      push_cast
      linarith only [h]
    have hKLo : (7/25600:ℝ)*((8*k : ℕ) : ℝ) ≤ v := by
      have h := hKCell.1
      change (7/3200:ℝ)*k ≤ v at h
      push_cast
      linarith only [h]
    exact ⟨hTop.trans_lt hKTop, hAtom, fun h => hOther
      ⟨(sub_le_sub_right hKTop.le _).trans h.1, h.2.trans (sub_le_sub_right hKLo _)⟩⟩
  have h := cubeRoot31CofactorDensity_le_bucket_add_strip (Finset.mem_Icc.mp hk).1 hmLo hmHi hCell
    (by norm_num : (7/400:ℝ) ≤ 7/200) (le_refl _) hMeas (fun _ ht => ht.2) hIn (n := n)
  simp only [sub_self, mul_zero, add_zero] at h
  refine h.trans (div_le_div_of_nonneg_right ?_ (by norm_num))
  have hMem := quarticGrid_mem_span (by norm_num : (0 : ℝ) < 7/3200) hv hKCell
  exact_mod_cast Finset.le_sup (f := cubeRoot31CofactorBucketUnits) hMem
/-- Fine cofactor mesh width for quartic compensation, equal to 7/12800. -/
private def quarticFineStep : ℝ := 7/12800
/-- The fine cofactor mesh has positive width. -/
private theorem quarticFineStep_pos : 0 < quarticFineStep := by norm_num [quarticFineStep]
/-- Converts an excluded real interval into inward-rounded integer grid endpoints. -/
private def quarticRoundedCut (l r : ℝ) : ℕ × ℕ := (⌈l / quarticFineStep⌉₊, ⌊r / quarticFineStep⌋₊)
/-- The inward-rounded excluded grid interval lies inside the given real interval. -/
private theorem quarticRoundedCut_subset {l r : ℝ} :
    Set.Ico (quarticFineStep * (quarticRoundedCut l r).1) (quarticFineStep * (quarticRoundedCut l r).2) ⊆
      Set.Icc l r := by
  intro t ht
  have hl := (div_le_iff₀ quarticFineStep_pos).mp (Nat.le_ceil (l/quarticFineStep))
  have hLower : l ≤ t := by simpa only [mul_comm, quarticRoundedCut] using hl.trans (by
    simpa only [mul_comm, quarticRoundedCut] using ht.1)
  by_cases hr : 0 ≤ r/quarticFineStep
  · have hUpper := (le_div_iff₀ quarticFineStep_pos).mp (Nat.floor_le hr)
    simp only [mul_comm] at hUpper
    exact ⟨hLower, ht.2.le.trans hUpper⟩
  · have hZero : (quarticRoundedCut l r).2 = 0 := Nat.floor_of_nonpos (le_of_not_ge hr)
    have ht₀ : 0 ≤ t := (mul_nonneg quarticFineStep_pos.le (Nat.cast_nonneg _)).trans ht.1
    simp only [hZero, Nat.cast_zero, mul_zero] at ht
    exact (not_lt_of_ge ht₀ ht.2).elim
/-- All excluded mesh intervals for the chosen radial and angular cells. -/
private def quarticFineCuts (i : Fin 48) (j : Fin 24) : List (ℕ × ℕ) :=
  let l := quarticGridLeft quarticFineStep i
  let r := quarticGridRight quarticFineStep i
  let k := cubeRootQuarticMarkRange i j
  [quarticRoundedCut (31/100) (69/200),
    quarticRoundedCut (quarticFineStep*r-69/200) (quarticFineStep*l-31/100),
    quarticRoundedCut (31/100-k.1.1) (69/200-k.1.2),
    quarticRoundedCut (31/100-k.2.1) (69/200-k.2.2),
    quarticRoundedCut (1-k.1.1-69/200) (1-k.1.2-31/100),
    quarticRoundedCut (1-k.2.1-69/200) (1-k.2.2-31/100)]
/-- Initial cofactor band starting at grid index 64 and ending at the radial residual cutoff. -/
private def quarticFineBase (i : Fin 48) : Finset (ℕ × ℕ) := {(64, quarticGridRight quarticFineStep i)}

/-- The cap from the 64-subdivision grid with all six exclusions. -/
def cubeRootQuarticFineCofactorCap (i : Fin 48) (j : Fin 24) : ℝ :=
  ((Finset.Ico (quarticGridLeft quarticFineStep i) (quarticGridRight quarticFineStep i)).sup
    (cubeRootCofactorGridValue (cubeRootCofactorClipBands (quarticFineBase i) (quarticFineCuts i j)) (64*10^10)) : ℕ) /
      (350000000 : ℝ)
/-- The angularly refined grid cap bounds the ideal cofactor density on the marked cell. -/
private theorem quarticIdealCofactor_le_fine (p : Parameters31) {i : Fin 48} {j : Fin 24}
    {swap : Bool} {a : Fin 2 → ℝ} (ha : a ∈ cubeRootQuarticMarkedCell i j swap) (n : ℕ) :
    cubeRootCofactorDensity (cubeRootQuarticCofactorSet p a ∩ Set.Ici (7/200)) n (1 - ∑ k, a k) ≤
      cubeRootQuarticFineCofactorCap i j := by
  let v := 1 - ∑ k, a k
  let I := cubeRootQuarticCofactorSet p a ∩ Set.Ici (7/200)
  let left := quarticGridLeft quarticFineStep i
  let right := quarticGridRight quarticFineStep i
  let k := cubeRootQuarticMarkRange i j
  have hv := markedCell_residual ha
  have hMeas : MeasurableSet I := (measurableSet_cubeRootQuarticCofactorSet p a).inter measurableSet_Ici
  have hLeft : quarticFineStep * left ≤ v := by
    have hLo : 0 ≤ quarticResidualLo i := by
      unfold quarticResidualLo
      linarith only [(quarticRadial_bounds i).2.1]
    have h := (le_div_iff₀ quarticFineStep_pos).mp (Nat.floor_le (div_nonneg hLo quarticFineStep_pos.le))
    have h' : quarticFineStep * left ≤ quarticResidualLo i := by
      simpa only [left, quarticGridLeft, mul_comm] using h
    exact h'.trans hv.1
  have hRight : v < quarticFineStep * right := by
    have h := (div_le_iff₀ quarticFineStep_pos).mp (Nat.le_ceil (quarticResidualHi i/quarticFineStep))
    exact hv.2.trans_le (by simpa only [right, quarticGridRight, mul_comm] using h)
  have hBase : I ⊆ cubeRootCofactorGridBands quarticFineStep (quarticFineBase i) := by
    intro t ht
    obtain ⟨hLo,hTop,_,_,_⟩ := quarticIdealCofactorSet_exclusions p ht
    simp only [cubeRootCofactorGridBands, quarticFineBase, Set.mem_iUnion, Finset.mem_singleton, exists_prop, exists_eq_left]
    exact ⟨by norm_num [quarticFineStep]; linarith only [hLo], hTop.trans_lt hRight⟩
  have hCut (t : ℝ) (ht : t ∈ I) (cut : ℕ × ℕ) (hc : cut ∈ quarticFineCuts i j) :
      t ∉ Set.Ico (quarticFineStep * cut.1) (quarticFineStep * cut.2) := by
    obtain ⟨_,_,hAtom,hOther,hMarks⟩ := quarticIdealCofactorSet_exclusions p ht
    have hMark (e : Fin 2) {lo hi : ℝ} (hRange : a e ∈ Set.Icc lo hi) :
        t ∉ Set.Icc (31/100-lo) (69/200-hi) ∧ t ∉ Set.Icc (1-lo-69/200) (1-hi-31/100) := by
      refine ⟨fun h => (hMarks e).1 ⟨?_, ?_⟩, fun h => (hMarks e).2 ⟨?_, ?_⟩⟩
      · linarith only [hRange.1,h.1]
      · linarith only [hRange.2,h.2]
      · linarith only [hRange.1,h.1]
      · linarith only [hRange.2,h.2]
    have hRange := markedCell_markRange i j swap ha
    have hx : ∃ e, a e ∈ Set.Icc k.1.1 k.1.2 := by
      cases swap
      · exact ⟨0, by simpa only [pairCoordinates, Bool.false_eq_true, ↓reduceIte, add_sub_cancel_right] using hRange.1⟩
      · exact ⟨1, by simpa only [pairCoordinates, ↓reduceIte, add_sub_cancel_left] using hRange.1⟩
    have hy : ∃ e, a e ∈ Set.Icc k.2.1 k.2.2 := by
      cases swap
      · exact ⟨1, hRange.2⟩
      · exact ⟨0, hRange.2⟩
    obtain ⟨e₁,hx⟩ := hx
    obtain ⟨e₂,hy⟩ := hy
    change cut ∈ [quarticRoundedCut (31/100) (69/200),
      quarticRoundedCut (quarticFineStep*right-69/200) (quarticFineStep*left-31/100),
      quarticRoundedCut (31/100-k.1.1) (69/200-k.1.2), quarticRoundedCut (31/100-k.2.1) (69/200-k.2.2),
      quarticRoundedCut (1-k.1.1-69/200) (1-k.1.2-31/100),
      quarticRoundedCut (1-k.2.1-69/200) (1-k.2.2-31/100)] at hc
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hc
    rcases hc with rfl | rfl | rfl | rfl | rfl | rfl
    · exact fun h => hAtom (quarticRoundedCut_subset h)
    · intro h
      have h' := quarticRoundedCut_subset h
      exact hOther ⟨by linarith only [hRight,h'.1], by linarith only [hLeft,h'.2]⟩
    · exact fun h => (hMark e₁ hx).1 (quarticRoundedCut_subset h)
    · exact fun h => (hMark e₂ hy).1 (quarticRoundedCut_subset h)
    · exact fun h => (hMark e₁ hx).2 (quarticRoundedCut_subset h)
    · exact fun h => (hMark e₂ hy).2 (quarticRoundedCut_subset h)
  obtain ⟨m,hm,hCell⟩ := quarticGrid_exists quarticFineStep_pos hv
  have hBand (b : ℕ × ℕ) (hb : b ∈ quarticFineBase i) : 1 ≤ b.1 := by
    obtain rfl := Finset.mem_singleton.mp hb
    change 1 ≤ 64
    decide
  have hGrid := cubeRootCofactorDensity_le_clippedGrid quarticFineStep_pos (quarticFineCuts i j)
    (quarticFineBase i) hBand hMeas hBase hCut (divisions := 64) (unit := 10^10) (by decide) (by decide) n m hCell
  rw [show quarticFineStep * ((64*10^10 : ℕ) : ℝ) = 350000000 by norm_num [quarticFineStep]] at hGrid
  refine hGrid.trans (div_le_div_of_nonneg_right ?_ (by norm_num))
  exact_mod_cast Finset.le_sup (f := cubeRootCofactorGridValue
    (cubeRootCofactorClipBands (quarticFineBase i) (quarticFineCuts i j)) (64*10^10)) hm

/-- The better of the ordinary and marked cofactor grid bounds in each cell. -/
def cubeRootQuarticCofactorCap (i : Fin 48) (j : Fin 24) : ℝ :=
  min (cubeRootQuarticBasicCofactorCap i) (cubeRootQuarticFineCofactorCap i j)

/-- The analytic bound with all cofactor caps given by explicit integer recurrences. -/
theorem cubeRootQuarticMarkedDensity_le_grid (x : Scale) (p : Parameters31) {u : ℝ} (hu : 1 < u)
    (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootMarkedDensity x p (cubeRootQuarticMarkWeight p) u ≤
      (x.damping u * roughProductWindow x u) *
        ((∑ i, ∑ j, cubeRootQuarticCofactorCap i j * cubeRootQuarticCellMass i j) + 600*p.gap) := by
  refine cubeRootQuarticMarkedDensity_le_angularSum x p hu hScale cubeRootQuarticCofactorCap ?_ ?_
  · intro i j
    unfold cubeRootQuarticCofactorCap cubeRootQuarticBasicCofactorCap cubeRootQuarticFineCofactorCap
    exact le_min (by positivity) (by positivity)
  · intro i j swap a ha
    exact le_min (quarticIdealCofactor_le_basic p ha _) (quarticIdealCofactor_le_fine p ha _)

/-- Once the finite angular sum is bounded by the recorded rational, the
actual density has the same bound with arbitrarily small smoothing loss. -/
theorem cubeRootQuarticMarkedDensity_le_of_grid_certificate (x : Scale) (p : Parameters31) {u τ : ℝ}
    (hu : 1 < u) (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) (hGap : 600*p.gap ≤ τ)
    (hCertificate : (∑ i, ∑ j, cubeRootQuarticCofactorCap i j * cubeRootQuarticCellMass i j) ≤ 649921640306 / 10^12) :
    cubeRootMarkedDensity x p (cubeRootQuarticMarkWeight p) u ≤
      (649921640306 / 10^12 + τ) * (x.damping u * roughProductWindow x u) := by
  rw [mul_comm]
  exact (cubeRootQuarticMarkedDensity_le_grid x p hu hScale).trans (mul_le_mul_of_nonneg_left
    (add_le_add hCertificate hGap) (mul_nonneg (Real.exp_nonneg _) (Real.smoothTransition.nonneg _)))
/-- Exact rational radial breakpoint indexed in steps of 1/400 above one half. -/
private def quarticRadialRat (i : ℕ) : ℚ := (1 : ℚ)/2 + (i : ℚ)/400
/-- Exact rational angular breakpoint indexed in steps of 1/24. -/
private def quarticAngleRat (j : ℕ) : ℚ := (j : ℚ)/24
/-- Rational lower and upper bounds for both marked exponents in a grid cell. -/
private def quarticMarkRangeRat (i : Fin 48) (j : Fin 24) : (ℚ × ℚ) × (ℚ × ℚ) :=
  let sLo := quarticRadialRat i
  let sHi := quarticRadialRat (i.val+1)
  let qLo := quarticAngleRat j
  let qHi := quarticAngleRat (j.val+1)
  let a := (31/100 : ℚ)
  let wHi := a-sLo/2
  let wLo := a-sHi/2
  ((sLo-a+wHi*qLo, sHi-a+wLo*qHi), (a-wHi*qHi, a-wLo*qLo))
/-- The rational radial breakpoint casts to its real counterpart. -/
private theorem quarticRadialRat_cast (i : ℕ) : (quarticRadialRat i : ℝ) = cubeRootQuarticRadial i := by
  simp [quarticRadialRat, cubeRootQuarticRadial]
/-- The rational angular breakpoint casts to its real counterpart. -/
private theorem quarticAngleRat_cast (j : ℕ) : (quarticAngleRat j : ℝ) = quarticAngle j := by
  simp [quarticAngleRat, quarticAngle]
/-- The rational mark-coordinate endpoints cast to the real mark ranges of the cell. -/
private theorem quarticMarkRangeRat_cast (i : Fin 48) (j : Fin 24) :
    let t := quarticMarkRangeRat i j
    (((t.1.1 : ℝ), (t.1.2 : ℝ)), ((t.2.1 : ℝ), (t.2.2 : ℝ))) = cubeRootQuarticMarkRange i j := by
  simp [quarticMarkRangeRat, cubeRootQuarticMarkRange, quarticRadialRat_cast, quarticAngleRat_cast]

/-- A rational copy of the two-orientation mass bound for the arithmetic certificate. -/
def cubeRootQuarticCellMassRat (i : Fin 48) (j : Fin 24) : ℚ :=
  let sLo := quarticRadialRat i
  let sHi := quarticRadialRat (i.val+1)
  let bounds := quarticMarkRangeRat i j
  (sHi-sLo)*((31/100-sLo/2)+(31/100-sHi/2))/(24*bounds.1.1*bounds.2.1)
/-- The exact rational cell mass casts to the corresponding analytic harmonic mass bound. -/
theorem cubeRootQuarticCellMassRat_cast (i : Fin 48) (j : Fin 24) :
    (cubeRootQuarticCellMassRat i j : ℝ) = cubeRootQuarticCellMass i j := by
  simp only [cubeRootQuarticCellMassRat, cubeRootQuarticCellMass]
  push_cast
  simp only [quarticRadialRat_cast]
  have hx := congrArg (fun a : (ℝ × ℝ) × (ℝ × ℝ) => a.1.1) (quarticMarkRangeRat_cast i j)
  have hy := congrArg (fun a : (ℝ × ℝ) × (ℝ × ℝ) => a.2.1) (quarticMarkRangeRat_cast i j)
  dsimp only at hx hy
  rw [hx,hy]
/-- Lower grid index obtained by rounding down the rational lower residual endpoint. -/
private def quarticGridLeftRat (s : ℚ) (i : Fin 48) : ℕ := ⌊(1-quarticRadialRat (i.val+1))/s⌋₊
/-- Upper grid index obtained by rounding up the rational upper residual endpoint. -/
private def quarticGridRightRat (s : ℚ) (i : Fin 48) : ℕ := ⌈(1-quarticRadialRat i)/s⌉₊
/-- The rational and real lower-grid calculations produce the same index. -/
private theorem quarticGridLeftRat_eq (s : ℚ) (i : Fin 48) : quarticGridLeftRat s i = quarticGridLeft (s : ℝ) i := by
  unfold quarticGridLeftRat quarticGridLeft quarticResidualLo
  have hCast : (((1-quarticRadialRat (i.val+1))/s : ℚ) : ℝ) =
      (1-cubeRootQuarticRadial (i.val+1))/(s : ℝ) := by push_cast; rw [quarticRadialRat_cast]
  rw [← hCast]
  exact (Nat.map_floor (Rat.castHom ℝ) Rat.cast_strictMono _).symm
/-- The rational and real upper-grid calculations produce the same index. -/
private theorem quarticGridRightRat_eq (s : ℚ) (i : Fin 48) : quarticGridRightRat s i = quarticGridRight (s : ℝ) i := by
  unfold quarticGridRightRat quarticGridRight quarticResidualHi
  have hCast : (((1-quarticRadialRat i)/s : ℚ) : ℝ) =
      (1-cubeRootQuarticRadial i)/(s : ℝ) := by push_cast; rw [quarticRadialRat_cast]
  rw [← hCast]
  exact (Nat.map_ceil (Rat.castHom ℝ) Rat.cast_strictMono _).symm

/-- The finite search span for the basic cofactor buckets. -/
def cubeRootQuarticBasicSpan (i : Fin 48) : Finset ℕ :=
  Finset.Ico (quarticGridLeftRat (7/3200) i) (quarticGridRightRat (7/3200) i)
/-- Exact rational version of the fine quartic cofactor mesh. -/
private def quarticFineStepRat : ℚ := 7/12800
/-- The rational fine mesh has the same real width as the analytic mesh. -/
private theorem quarticFineStepRat_cast : (quarticFineStepRat : ℝ) = quarticFineStep := by
  norm_num [quarticFineStepRat, quarticFineStep]
/-- Inward-rounded integer grid endpoints for a rational exclusion interval. -/
private def quarticRoundedCutRat (l r : ℚ) : ℕ × ℕ :=
  (⌈l / quarticFineStepRat⌉₊, ⌊r / quarticFineStepRat⌋₊)
/-- Rational rounding gives the analytic exclusion indices after casting to reals. -/
private theorem quarticRoundedCutRat_eq (l r : ℚ) : quarticRoundedCutRat l r = quarticRoundedCut (l : ℝ) (r : ℝ) := by
  unfold quarticRoundedCutRat quarticRoundedCut
  rw [← quarticFineStepRat_cast, ← Rat.cast_div, ← Rat.cast_div]
  exact Prod.ext (Nat.map_ceil (Rat.castHom ℝ) Rat.cast_strictMono _).symm
    (Nat.map_floor (Rat.castHom ℝ) Rat.cast_strictMono _).symm
/-- Exact rational implementation of the fine cut list for a marked cell. -/
private def quarticFineCutsRat (i : Fin 48) (j : Fin 24) : List (ℕ × ℕ) :=
  let l := quarticGridLeftRat quarticFineStepRat i
  let r := quarticGridRightRat quarticFineStepRat i
  let k := quarticMarkRangeRat i j
  [quarticRoundedCutRat (31/100) (69/200),
    quarticRoundedCutRat (quarticFineStepRat*r-69/200) (quarticFineStepRat*l-31/100),
    quarticRoundedCutRat (31/100-k.1.1) (69/200-k.1.2),
    quarticRoundedCutRat (31/100-k.2.1) (69/200-k.2.2),
    quarticRoundedCutRat (1-k.1.1-69/200) (1-k.1.2-31/100),
    quarticRoundedCutRat (1-k.2.1-69/200) (1-k.2.2-31/100)]
/-- The rational cut list agrees with the analytically defined cut list. -/
private theorem quarticFineCutsRat_eq (i : Fin 48) (j : Fin 24) : quarticFineCutsRat i j = quarticFineCuts i j := by
  have hx := congrArg (fun a : (ℝ × ℝ) × (ℝ × ℝ) => a.1) (quarticMarkRangeRat_cast i j)
  have hy := congrArg (fun a : (ℝ × ℝ) × (ℝ × ℝ) => a.2) (quarticMarkRangeRat_cast i j)
  dsimp only at hx hy
  have hx₁ := congrArg Prod.fst hx
  have hx₂ := congrArg Prod.snd hx
  have hy₁ := congrArg Prod.fst hy
  have hy₂ := congrArg Prod.snd hy
  dsimp only at hx₁ hx₂ hy₁ hy₂
  simp only [quarticFineCutsRat, quarticFineCuts, quarticRoundedCutRat_eq]
  push_cast
  simp only [quarticGridLeftRat_eq, quarticGridRightRat_eq, quarticFineStepRat_cast, hx₁, hx₂, hy₁, hy₂]

/-- Fine cofactor indices and clipped bands, with all endpoints computable. -/
def cubeRootQuarticFineSpan (i : Fin 48) : Finset ℕ :=
  Finset.Ico (quarticGridLeftRat quarticFineStepRat i) (quarticGridRightRat quarticFineStepRat i)
/-- Retained cofactor bands after clipping the initial fine radial band by its excluded intervals. -/
def cubeRootQuarticFineBands (i : Fin 48) (j : Fin 24) : Finset (ℕ × ℕ) :=
  cubeRootCofactorClipBands {(64, quarticGridRightRat quarticFineStepRat i)} (quarticFineCutsRat i j)
/-- Identifies the basic analytic cap with the scaled maximum of its integer bucket values. -/
theorem cubeRootQuarticBasicCofactorCap_eq_grid (i : Fin 48) :
    cubeRootQuarticBasicCofactorCap i =
      (((cubeRootQuarticBasicSpan i).sup cubeRoot31CofactorBucketUnits : ℕ) : ℝ) / 350000000 := by
  simp only [cubeRootQuarticBasicCofactorCap, cubeRootQuarticBasicSpan, quarticGridLeftRat_eq, quarticGridRightRat_eq]
  norm_num
/-- Identifies the fine analytic cap with the scaled maximum on its retained grid bands. -/
theorem cubeRootQuarticFineCofactorCap_eq_grid (i : Fin 48) (j : Fin 24) :
    cubeRootQuarticFineCofactorCap i j = (((cubeRootQuarticFineSpan i).sup
      (cubeRootCofactorGridValue (cubeRootQuarticFineBands i j) (64*10^10)) : ℕ) : ℝ) / 350000000 := by
  simp only [cubeRootQuarticFineCofactorCap, cubeRootQuarticFineSpan, cubeRootQuarticFineBands, quarticFineBase,
    quarticFineCutsRat_eq, quarticGridLeftRat_eq, quarticGridRightRat_eq, quarticFineStepRat_cast]

/-- The upward-rounded contribution of one cell, in units of 10⁻¹². -/
def cubeRootQuarticCellBudgetUnits (i : Fin 48) (j : Fin 24) (cap : ℕ) : ℕ :=
  ⌈(10^12 : ℚ) * (cap : ℚ) * cubeRootQuarticCellMassRat i j / 350000000⌉₊
/-- Converts checked cell budgets to the upper bound 649921640306 divided by ten to the twelfth for the full grid cost. -/
theorem cubeRootQuartic_grid_le_of_capUnits (cap : Fin 48 → Fin 24 → ℕ)
    (hCap : ∀ i j, cubeRootQuarticCofactorCap i j ≤ (cap i j : ℝ)/350000000)
    (hSum : ∑ i, ∑ j, cubeRootQuarticCellBudgetUnits i j (cap i j) ≤ 649921640306) :
    (∑ i, ∑ j, cubeRootQuarticCofactorCap i j * cubeRootQuarticCellMass i j) ≤ 649921640306 / 10^12 := by
  have hCell (i : Fin 48) (j : Fin 24) :
      cubeRootQuarticCofactorCap i j * cubeRootQuarticCellMass i j ≤
        (cubeRootQuarticCellBudgetUnits i j (cap i j) : ℝ) / 10^12 := by
    refine (mul_le_mul_of_nonneg_right (hCap i j) (quarticCellMass_bounds i j).1).trans ?_
    have h := Nat.le_ceil ((10^12 : ℚ) * (cap i j : ℚ) * cubeRootQuarticCellMassRat i j / 350000000)
    have hR := Rat.cast_mono (K := ℝ) h
    change _ ≤ (((⌈(10^12 : ℚ) * (cap i j : ℚ) * cubeRootQuarticCellMassRat i j / 350000000⌉₊ : ℕ) : ℚ) : ℝ) at hR
    rw [Rat.cast_natCast, ← cubeRootQuarticCellBudgetUnits] at hR
    push_cast at hR
    rw [cubeRootQuarticCellMassRat_cast] at hR
    apply (le_div_iff₀ (by norm_num : (0:ℝ) < 10^12)).mpr
    convert hR using 1
    ring
  refine (Finset.sum_le_sum (fun i _ => Finset.sum_le_sum (fun j _ => hCell i j))).trans ?_
  simp_rw [← Finset.sum_div]
  exact div_le_div_of_nonneg_right (by exact_mod_cast hSum) (by norm_num)

end LeanGoldbach
