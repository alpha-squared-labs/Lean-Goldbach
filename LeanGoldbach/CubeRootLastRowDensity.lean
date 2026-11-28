/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootProjectedEnvelope
import LeanGoldbach.CubeRootActualConvolution
import LeanGoldbach.CubeRootRowDensity

/-! The actual compensating density of the last nonempty row at 31/200. -/

noncomputable section

open Finset MeasureTheory
open scoped ContDiff

namespace LeanGoldbach

/-- The row window vanishes in every other arity in the actual density. -/
theorem CubeRoot31MarkRow.windowDensity_eq_tuple (r : CubeRoot31MarkRow) (d : ℕ)
    (hd : d+1 ≤ groupedMaxAtoms) (x : Scale) (p : CubeRootParameters .saving31Over200)
    (part : RoughLogPart) {η : ℝ} (hη : 0 < η) (u : ℝ) :
    cubeRootWindowDensity x p part (r.directWindow d p hη) u =
      cubeRootContinuousTupleDensity x (fun _ : Fin (d+1) => x.X ^ p.roughExponent)
        (cubeRootWindowTupleWeight x p part (r.directWindow d p hη) (fun _ => 1)) u := by
  unfold cubeRootWindowDensity
  rw [sum_eq_single_of_mem (d+1) (mem_Icc.mpr ⟨by omega, hd⟩)]
  · rfl
  · intro k _ hNe
    cases k with
    | zero => rfl
    | succ k =>
      have hkd : k ≠ d := by omega
      simp [cubeRootDensityAtArity, cubeRootContinuousTupleDensity, cubeRootWindowTupleWeight,
        CubeRoot31MarkRow.directWindow, hkd]
/-- Bounds the negative four-factor direct window density by its verified direct budget. -/
theorem CubeRoot31MarkRow.quartic_windowDensity_le_units {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 4)
    (x : Scale) (p : CubeRootParameters .saving31Over200) {η : ℝ} (hη : 0 < η) {u : ℝ}
    (hu : 1 < u) (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootWindowDensity x p .negative (r.directWindow 3 p hη) u ≤
      (x.damping u * roughProductWindow x u) * ((r.directUnits : ℝ) / 10^12) := by
  rw [r.windowDensity_eq_tuple 3 (by decide)]
  exact quartic_directDensity_le_units hr x p hη hu hScale
/-- Bounds the positive five-factor direct window density by its verified direct budget. -/
theorem CubeRoot31MarkRow.five_windowDensity_le_units {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 5)
    (x : Scale) (p : CubeRootParameters .saving31Over200) {η : ℝ} (hη : 0 < η) {u : ℝ}
    (hu : 1 < u) (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootWindowDensity x p .positive (r.directWindow 4 p hη) u ≤
      (x.damping u * roughProductWindow x u) * ((r.directUnits : ℝ) / 10^12) := by
  rw [r.windowDensity_eq_tuple 4 (by decide)]
  exact five_directDensity_le_units hr x p hη hu hScale
/-- Bounds the negative 26-factor direct window density by its verified direct budget. -/
theorem CubeRoot31MarkRow.last_windowDensity_le_units {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 26)
    (x : Scale) (p : CubeRootParameters .saving31Over200) {η : ℝ} (hη : 0 < η) {u : ℝ}
    (hu : 1 < u) (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootWindowDensity x p .negative (r.directWindow 25 p hη) u ≤
      (x.damping u * roughProductWindow x u) * ((r.directUnits : ℝ) / 10^12) := by
  rw [r.windowDensity_eq_tuple 25 (by decide)]
  exact last_directDensity_le_units hr x p hη hu hScale
/-- Drops the vanishing initial terms from a positive-index sum and shifts the remaining index to zero. -/
private theorem sum_positive_shift (F : ℕ → ℝ) (r M : ℕ) (h : ∀ k, 1 ≤ k → k ≤ r → F k = 0) :
    ∑ k ∈ Icc 1 M, F k = ∑ s ∈ range (M - r), F (r + s + 1) := by
  induction M with
  | zero => simp
  | succ M ih =>
    rw [sum_Icc_succ_top (by omega : 1 ≤ M + 1), ih]
    by_cases hr : M < r
    · rw [h (M+1) (by omega) hr, add_zero, Nat.sub_eq_zero_of_le (by omega : M ≤ r),
        Nat.sub_eq_zero_of_le (by omega : M+1 ≤ r)]
    · rw [show M+1-r = M-r+1 by omega, sum_range_succ, show r + (M-r) + 1 = M+1 by omega]

/-- All terms of a projected compensation mark, indexed by the positive number of residual atoms. -/
theorem cubeRootMarkedDensity_projected_eq_sum {c : CubeRootCase} {r : ℕ}
    (x : Scale) (p : CubeRootParameters c) (w : (Fin r → ℝ) → ℝ) (u : ℝ) :
    cubeRootMarkedDensity x p (cubeRootProjectedMarkWeight w) u =
      ∑ s ∈ range (groupedMaxAtoms-r), ∑ I ∈ groupedMarkSets (r+s+1) .compensation,
        cubeRootContinuousTupleDensity x (cubeRootMarkedCutoff x p p.compensationRoughExponent I)
          (cubeRootMarkedTupleWeight x p (cubeRootProjectedMarkWeight w) I (fun _ => 1)) u := by
  let F (k : ℕ) := ∑ I ∈ groupedMarkSets k .compensation,
    cubeRootDensityAtArity x (cubeRootMarkedCutoff x p p.compensationRoughExponent I)
      (cubeRootMarkedTupleWeight x p (cubeRootProjectedMarkWeight w) I (fun _ => 1)) u
  have hZero (k : ℕ) (hk : 1 ≤ k) (hk' : k ≤ r) : F k = 0 := by
    cases k with
    | zero => omega
    | succ k =>
      apply sum_eq_zero
      intro I hI
      have hProper : I ≠ univ := (mem_erase.mp hI).1
      have hCard : I.card ≠ r := by
        have hLt := card_lt_card (ssubset_univ_iff.mpr hProper)
        simp only [card_univ, Fintype.card_fin] at hLt
        omega
      have hMark := cubeRootProjectedMarkWeight_eq_zero_of_card_ne w hCard
      simp [cubeRootDensityAtArity, cubeRootContinuousTupleDensity, cubeRootMarkedTupleWeight,
        cubeRootMarkedMultiplier, hMark]
  change (∑ k ∈ Icc 1 groupedMaxAtoms, F k) = _
  rw [sum_positive_shift F r groupedMaxAtoms hZero]
  rfl

/-- The terms with at most r atoms vanish since every compensation mark has a
nonempty complement. This recovers the entire positive-arity reference. -/
theorem cubeRootMarkedDensity_projected_le_absoluteProjection {c : CubeRootCase} {r : ℕ}
    (x : Scale) (p : CubeRootParameters c) (w : (Fin r → ℝ) → ℝ) (hW : ContDiff ℝ ∞ w)
    (hr : 0 < r) {u C : ℝ} (hu : 1 < u) (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8)
    (hC : 0 ≤ C) (hRange : ∀ a, w a ∈ Set.Icc 0 C)
    {L : Set (Fin r → ℝ)} (hL : IsCompact L) (hLP : ∀ a ∈ L, ∀ i, 0 < a i)
    (hSupport : ∀ a, w a ≠ 0 → a ∈ L) :
    cubeRootMarkedDensity x p (cubeRootProjectedMarkWeight w) u ≤
      (x.damping u * roughProductWindow x u) * ((C * 40) * ∫ a in L, ∏ i, (a i)⁻¹) := by
  rw [cubeRootMarkedDensity_projected_eq_sum]
  exact cubeRootProjectedMarkedTupleDensity_sum_le_absoluteProjection x p w hW hr _ hu hScale hC hRange hL hLP hSupport

/-- The same projected mark covers the last row at squarefree frequencies and
pays its complete compensating density, summed over every allowed arity. -/
theorem cubeRoot31_lastRow_cover_and_density (p : CubeRootParameters .saving31Over200)
    {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 26) {η : ℝ} (hη : 0 < η) :
    ∃ weight : (Fin (r.marks 26).card → ℝ) → ℝ, ContDiff ℝ ∞ weight ∧
      (∀ a, weight a ∈ Set.Icc 0 |(r.coefficient : ℝ)|) ∧
      (∀ (x : Scale) (u : ℝ), 1 < u → |Real.log u / Real.log x.X - 1| ≤ p.gap / 8 →
        cubeRootMarkedDensity x p (cubeRootProjectedMarkWeight weight) u ≤
          (x.damping u * roughProductWindow x u) * ((r.compensationUnits : ℝ) / 10^12)) ∧
      ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) →
        (n : ℝ) ≤ 2 * x.X → Squarefree n →
        cubeRootWindowCoefficient x p .negative (r.directWindow 25 p hη) n ≤
          cubeRootMarkedCoefficient x p p.compensationRoughExponent (cubeRootProjectedMarkWeight weight) n := by
  obtain ⟨L, w, hL, hPos, hW, hRange, hSupport, hCap, Y, hY, hCover⟩ :=
    cubeRoot31_region26_smooth_cover_budget p hr hη
  let C := |(r.coefficient : ℝ)|
  let weight := fun a => C * w a
  have hC : 0 ≤ C := abs_nonneg _
  have hSmooth : ContDiff ℝ ∞ weight := contDiff_const.mul hW
  have hRange' (a) : weight a ∈ Set.Icc 0 C :=
    ⟨mul_nonneg hC (hRange a).1, mul_le_of_le_one_right hC (hRange a).2⟩
  have hData : 0 < (r.marks 26).card ∧ r.coefficient < 0 := by
    simp only [cubeRoot31MarkRows, List.mem_singleton] at hr
    subst r
    decide +kernel
  refine ⟨weight, hSmooth, hRange', ?_, Y, hY, ?_⟩
  · intro x u hu hScale
    have hBound := cubeRootMarkedDensity_projected_le_absoluteProjection x p weight hSmooth hData.1 hu hScale
      hC hRange' hL hPos (fun a ha => (hSupport a (right_ne_zero_of_mul ha)).1)
    exact hBound.trans (mul_le_mul_of_nonneg_left hCap (mul_nonneg (Real.exp_nonneg _) (Real.smoothTransition.nonneg _)))
  · intro x n hx hn hTop hSq
    have hNeg : (r.coefficient : ℝ) < 0 := by exact_mod_cast hData.2
    simpa only [weight, C, RoughLogPart.multiplier, max_eq_left (neg_nonneg.mpr hNeg.le), abs_of_neg hNeg] using
      hCover x n hx hn hTop hSq .negative

end LeanGoldbach
