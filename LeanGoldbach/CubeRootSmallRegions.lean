/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootGroupWindows

/-! Exhaustiveness of the 31/200 certificate through five atoms. -/

noncomputable section

open Finset

namespace LeanGoldbach
/-- A closed region with at most three atoms is empty for the 31/200 saving parameters. -/
theorem cubeRoot31_region_le_three_empty (p : CubeRootParameters .saving31Over200) {k : ℕ}
    (hk : k ≤ 3) (short : Finset (Finset (Fin k))) : cubeRootClosedRegion p short = ∅ := by
  apply Set.eq_empty_iff_forall_notMem.mpr
  intro θ hθ
  exact (by omega : ¬ 4 ≤ k) (cubeRootClosedRegion31_card p hθ).1
/-- The short subsets in the four-atom row are precisely the singletons. -/
private theorem quartic_pattern_iff {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 4)
    (S : Finset (Fin 4)) : S ∈ r.pattern 4 ↔ S.card = 1 := by
  simp only [cubeRoot31MarkRows, List.mem_singleton] at hr
  subst r
  revert S
  decide +kernel

/-- Singletons are short, and the complement of any larger block has at most two atoms. -/
theorem cubeRoot31_region4_pattern (p : CubeRootParameters .saving31Over200)
    {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 4)
    {short : Finset (Finset (Fin 4))} (hValid : short ∈ cubeRootBlockPatterns 4)
    {θ : Fin 4 → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short) : short = r.pattern 4 := by
  have hA : p.lower = 31 / 100 := by norm_num [CubeRootParameters.lower, CubeRootCase.endpoint]
  have hB : p.upper = 69 / 200 := by norm_num [CubeRootParameters.upper, CubeRootCase.endpoint]
  ext S
  rw [quartic_pattern_iff hr S]
  by_cases hS : S.Nonempty
  · have hSide := hθ.2.2.2 S (mem_cubeRootNonemptyBlocks.mpr hS)
    constructor
    · intro hShort
      rw [ite_eq_left hShort, hA] at hSide
      by_contra hNot
      let T : Finset (Fin 4) := univ \ S
      have hCards : T.card + S.card = 4 := by
        simpa [T] using card_sdiff_add_card_eq_card (subset_univ S)
      have hTCard : (T.card : ℝ) ≤ 2 := by
        have hPos := card_pos.mpr hS
        exact_mod_cast (show T.card ≤ 2 by omega)
      have hTScale : roughBlockScale θ T ≤ 2 * (31 / 100) := by
        calc
          _ ≤ ∑ _ ∈ T, p.lower := sum_le_sum fun i _ => (hθ.1 i).2
          _ = (T.card : ℝ) * (31 / 100) := by simp [hA, nsmul_eq_mul]
          _ ≤ _ := mul_le_mul_of_nonneg_right hTCard (by norm_num)
      have hSum : roughBlockScale θ T + roughBlockScale θ S = 1 :=
        (sum_sdiff (subset_univ S)).trans hθ.2.2.1
      linarith only [hSide, hTScale, hSum]
    · intro hCard
      obtain ⟨i, rfl⟩ := card_eq_one.mp hCard
      by_contra hLong
      rw [ite_eq_right hLong, hB] at hSide
      simp only [roughBlockScale, sum_singleton] at hSide
      have hMax := (hθ.1 i).2
      rw [hA] at hMax
      linarith only [hMax, hSide]
  · have hNot : S ∉ short := fun h => hS (mem_cubeRootNonemptyBlocks.mp (mem_powerset.mp hValid h))
    simp [hNot, card_eq_zero.mpr (not_nonempty_iff_eq_empty.mp hS)]
/-- The closed region of the four-atom table row contains a feasible point. -/
theorem cubeRoot31_region4_nonempty (p : CubeRootParameters .saving31Over200)
    {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 4) :
    (cubeRootClosedRegion p (r.pattern 4)).Nonempty := by
  refine ⟨fun _ => (1 : ℝ) / 4, fun _ => ⟨?_, ?_⟩, monotone_const, ?_, ?_⟩
  · norm_num [CubeRootParameters.width, CubeRootParameters.lower, CubeRootParameters.upper, CubeRootCase.endpoint]
  · norm_num [CubeRootParameters.lower, CubeRootCase.endpoint]
  · norm_num [nsmul_eq_mul]
  · intro S hS
    simp only [quartic_pattern_iff hr S, roughBlockScale, sum_const, nsmul_eq_mul]
    split_ifs with h
    · norm_num [h, CubeRootParameters.lower, CubeRootCase.endpoint]
    · have hPos := card_pos.mpr (mem_cubeRootNonemptyBlocks.mp hS)
      have hCard : (2 : ℝ) ≤ (S.card : ℝ) := by exact_mod_cast (show 2 ≤ S.card by omega)
      norm_num [CubeRootParameters.upper, CubeRootCase.endpoint]
      linarith only [hCard]
/-- The four-atom pattern multiplier agrees with the coefficient stored in the row. -/
theorem cubeRoot31_region4_multiplier {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 4) :
    cubeRootPatternMultiplier (r.pattern 4) = r.coefficient := by
  simp only [cubeRoot31MarkRows, List.mem_singleton] at hr
  subst r
  rw [cubeRootPatternMultiplier_eq_subpatterns]
  decide +kernel

/-- The table uses the full labeled region at these atom counts. -/
theorem cubeRoot31_smallRow_cell {k : ℕ} (hk : k + 1 ≤ 5) {r : CubeRoot31MarkRow}
    (hr : r ∈ cubeRoot31MarkRows (k+1)) (p : CubeRootParameters .saving31Over200) (η : ℝ) :
    r.cell k p η = cubeRootClosedRegion p (r.pattern (k+1)) := by
  have h : ∀ m : Fin 6, (cubeRoot31MarkRows m).all (fun row => row.groupSizes == []) = true := by
    decide +kernel
  have hGroups := beq_iff_eq.mp ((List.all_eq_true.mp (h ⟨k+1, by omega⟩)) r hr)
  rw [CubeRoot31MarkRow.cell, ite_eq_left hGroups]

/-- Every nonzero small-region multiplier is assigned to a table row and its core. -/
theorem cubeRoot31_smallRows_exhaustive (p : CubeRootParameters .saving31Over200) {k : ℕ} (hk : k+1 ≤ 5)
    {short : Finset (Finset (Fin (k+1)))} (hValid : short ∈ cubeRootBlockPatterns (k+1))
    {θ : Fin (k+1) → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short) (hCoeff : cubeRootPatternMultiplier short ≠ 0)
    (η : ℝ) : ∃ r ∈ cubeRoot31MarkRows (k+1), short = r.pattern (k+1) ∧
      cubeRootPatternMultiplier short = r.coefficient ∧ θ ∈ r.cell k p η := by
  suffices hRows : ∃ r ∈ cubeRoot31MarkRows (k+1), short = r.pattern (k+1) ∧
      cubeRootPatternMultiplier short = r.coefficient by
    obtain ⟨r, hr, hPattern, hMultiplier⟩ := hRows
    rw [hPattern] at hθ
    exact ⟨r, hr, hPattern, hMultiplier, cubeRoot31_smallRow_cell hk hr p η ▸ hθ⟩
  have hMin := (cubeRootClosedRegion31_card p hθ).1
  have hDim : k = 3 ∨ k = 4 := by omega
  rcases hDim with h | h <;> subst k
  · have hExists : ∃ r, r ∈ cubeRoot31MarkRows 4 := by exact ⟨_, List.mem_cons_self⟩
    obtain ⟨r, hr⟩ := hExists
    have hPattern := cubeRoot31_region4_pattern p hr hValid hθ
    exact ⟨r, hr, hPattern, hPattern ▸ cubeRoot31_region4_multiplier hr⟩
  · obtain ⟨r, _, hr, hPattern, _, hMultiplier, _⟩ := cubeRoot31FiveRows_exhaustive p hValid ⟨θ, hθ⟩ hCoeff
    exact ⟨r, hr, hPattern, hMultiplier.symm⟩

/-- The quartic two-mark weight covers the actual selected direct window. -/
theorem eventually_cubeRoot31_selectedQuarticRow_covers {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 4)
    (p : CubeRootParameters .saving31Over200) {η : ℝ} (hη : 0 < η) :
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) →
      (n : ℝ) ≤ 2*x.X → Squarefree n →
      cubeRootWindowCoefficient x p .negative (r.directWindow 3 p hη) n ≤
        cubeRootMarkedCoefficient x p p.compensationRoughExponent (cubeRootQuarticMarkWeight p) n := by
  obtain ⟨_, Y, hY, hCover⟩ := cubeRoot31QuarticRow_covers hr p
  refine ⟨Y, hY, fun x n hx hLo hHi hSq => ?_⟩
  exact (cubeRootWindowCoefficient_le_of_window_le x p .negative
    (fun m j θ => (r.directWindow_bounds 3 p hη m j θ).2) n).trans (hCover x n hx hLo hHi hSq)

end LeanGoldbach
