/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootGroupPatterns

/-! Integer certificates for closed linear regions and ordered group means. -/

noncomputable section

open Finset

namespace LeanGoldbach

/-- Integer coefficient rows and right-hand sides, interpreted at the common denominator supplied to Holds. -/
structure IntegralInequalities (dimension : ℕ) where
  coefficient : ℕ → Fin dimension → ℤ
  rhs : ℕ → ℤ

namespace IntegralInequalities

variable {d : ℕ}
/-- Evaluate an integer coefficient vector as a real linear form on the given coordinates. -/
private def linearValue (a : Fin d → ℤ) (θ : Fin d → ℝ) : ℝ :=
  ∑ i, (a i : ℝ) * θ i
/-- A row holds when its linear form is at most its integer right side divided by the common denominator. -/
def Holds (A : IntegralInequalities d) (denominator : ℝ) (θ : Fin d → ℝ) (row : ℕ) : Prop :=
  linearValue (A.coefficient row) θ ≤ (A.rhs row : ℝ) / denominator
/-- Form one coefficient of a nonnegative integer combination of constraint rows. -/
private def combinationCoeff (A : IntegralInequalities d) (terms : List (ℕ × ℕ)) (i : Fin d) : ℤ :=
  (terms.map fun (row, w) => (w : ℤ) * A.coefficient row i).sum
/-- Combine the integer right sides using the same row multipliers. -/
private def combinationRhs (A : IntegralInequalities d) (terms : List (ℕ × ℕ)) : ℤ :=
  (terms.map fun (row, w) => (w : ℤ) * A.rhs row).sum
/-- A nonnegative combination of valid rows gives the corresponding bound on the combined linear form. -/
private theorem combination_bound (A : IntegralInequalities d) (denominator : ℝ) (θ : Fin d → ℝ)
    (terms : List (ℕ × ℕ)) (h : ∀ rw ∈ terms, A.Holds denominator θ rw.1) :
    linearValue (A.combinationCoeff terms) θ ≤ (A.combinationRhs terms : ℝ) / denominator := by
  induction terms with
  | nil => simp [combinationCoeff, combinationRhs, linearValue]
  | cons rw ts ih =>
    obtain ⟨r, w⟩ := rw
    have hHead := h (r, w) (List.mem_cons_self)
    have hTail := ih (fun item hi => h item (List.mem_cons_of_mem _ hi))
    simp only [combinationCoeff, combinationRhs, List.map_cons, List.sum_cons, Int.cast_add, Int.cast_mul,
      Int.cast_natCast, linearValue, add_mul, mul_assoc, Finset.sum_add_distrib, ← Finset.mul_sum, add_div]
    exact add_le_add
      (by simpa only [Holds, linearValue, mul_div_assoc] using mul_le_mul_of_nonneg_left hHead (Nat.cast_nonneg w))
      hTail

/-- The integers in an infeasibility certificate are nonnegative weights on
active inequalities. Their sum has zero coefficients and negative right side. -/
def checkCombination (A : IntegralInequalities d) (active : ℕ) (terms : List (ℕ × ℕ)) : Bool :=
  terms.all (fun rw => active.testBit rw.1) &&
    (List.finRange d).all (fun i => A.combinationCoeff terms i == 0) && decide (A.combinationRhs terms < 0)
/-- A passing infeasibility certificate contradicts simultaneous satisfaction of the active inequalities. -/
theorem false_of_checkCombination (A : IntegralInequalities d) {denominator : ℝ} (hDen : 0 < denominator)
    (θ : Fin d → ℝ) (active : ℕ) (terms : List (ℕ × ℕ))
    (hActive : ∀ r, active.testBit r = true → A.Holds denominator θ r)
    (hCheck : A.checkCombination active terms = true) : False := by
  simp only [checkCombination, Bool.and_eq_true, List.all_eq_true, beq_iff_eq, decide_eq_true_eq] at hCheck
  obtain ⟨⟨hTerms, hCols⟩, hRhs⟩ := hCheck
  have hBound := A.combination_bound denominator θ terms (fun rw hrw => hActive _ (hTerms rw hrw))
  have hCoeff (i : Fin d) : A.combinationCoeff terms i = 0 := hCols i (List.mem_finRange i)
  simp only [linearValue, hCoeff, Int.cast_zero, zero_mul, Finset.sum_const_zero] at hBound
  have hRhs' : (A.combinationRhs terms : ℝ) < 0 := by exact_mod_cast hRhs
  exact (not_le_of_gt (div_neg_of_neg_of_pos hRhs' hDen)) hBound

end IntegralInequalities

/-- Each split appends a closed inequality, and each discarded branch carries
an explicit Farkas combination. A retained branch carries its pattern bits. -/
inductive ClosedRegionDecisionTree
  | impossible (terms : List (ℕ × ℕ))
  | leaf (bits : ℕ)
  | split (key : ℕ) (short long : ClosedRegionDecisionTree)

namespace ClosedRegionDecisionTree
/-- Activate one more constraint by setting its bit in the row mask. -/
def addBound (active row : ℕ) : ℕ := active ||| (2 ^ row)
/-- A bit of the augmented mask is set exactly when it was set before or is the newly activated row. -/
theorem testBit_addBound (active row r : ℕ) :
    (addBound active row).testBit r = true ↔ active.testBit r = true ∨ r = row := by
  simp only [addBound, Nat.testBit_or, Nat.testBit_two_pow, Bool.or_eq_true, decide_eq_true_eq]
  exact or_congr Iff.rfl eq_comm
/-- Check each split, certified impossible branch and terminal leaf against the active constraint mask. -/
def check {d : ℕ} (A : IntegralInequalities d) (shortRow longRow : ℕ → ℕ)
    (isKey : ℕ → Bool) (checkLeaf : ℕ → ℕ → Bool) : ClosedRegionDecisionTree → ℕ → Bool
  | .impossible terms, active => A.checkCombination active terms
  | .leaf bits, active => checkLeaf active bits
  | .split key left right, active => isKey key &&
      check A shortRow longRow isKey checkLeaf left (addBound active (shortRow key)) &&
      check A shortRow longRow isKey checkLeaf right (addBound active (longRow key))
/-- A checked tree gives the asserted property wherever the active inequalities hold and the accepted leaves imply it. -/
theorem sound {d : ℕ} (A : IntegralInequalities d) {denominator : ℝ} (hDen : 0 < denominator)
    (θ : Fin d → ℝ) (shortRow longRow : ℕ → ℕ) (isKey : ℕ → Bool) (checkLeaf : ℕ → ℕ → Bool)
    (hSplit : ∀ key, isKey key = true → A.Holds denominator θ (shortRow key) ∨ A.Holds denominator θ (longRow key))
    {P : Prop} (hLeaf : ∀ active bits, (∀ r, active.testBit r = true → A.Holds denominator θ r) →
      checkLeaf active bits = true → P)
    (tree : ClosedRegionDecisionTree) (active : ℕ) (hActive : ∀ r, active.testBit r = true → A.Holds denominator θ r)
    (hCheck : check A shortRow longRow isKey checkLeaf tree active = true) : P := by
  induction tree generalizing active with
  | impossible terms => exact (A.false_of_checkCombination hDen θ active terms hActive hCheck).elim
  | leaf bits => exact hLeaf active bits hActive hCheck
  | split key left right ihLeft ihRight =>
    simp only [check, Bool.and_eq_true] at hCheck
    obtain ⟨⟨hKey, hLeft⟩, hRight⟩ := hCheck
    have hExtend {row : ℕ} (hrow : A.Holds denominator θ row) :
        ∀ r, (addBound active row).testBit r = true → A.Holds denominator θ r := by
      intro r hr
      rcases (testBit_addBound _ _ _).mp hr with hs | rfl
      · exact hActive r hs
      · exact hrow
    rcases hSplit key hKey with hShort | hLong
    · exact ihLeft _ (hExtend hShort) hLeft
    · exact ihRight _ (hExtend hLong) hRight

end ClosedRegionDecisionTree

/-- The multiplicities give the weighted simplex of the group means. A key
specifies how many elements a block selects from each group. -/
structure CubeRootMeanInequalities (g : ℕ) where
  multiplicity : Fin (g + 1) → ℕ
  selected : ℕ → Fin (g + 1) → ℕ
  gapUnits : ℕ

namespace CubeRootMeanInequalities

variable {g : ℕ}
/-- Row number reserved for the short alternative of a grouped block key. -/
def shortRow (g key : ℕ) : ℕ := g + 4 + 2 * key
/-- Row number reserved for the long alternative of the same key. -/
def longRow (g key : ℕ) : ℕ := shortRow g key + 1
/-- Bit mask activating the initial order, endpoint and normalization constraints. -/
def base (g : ℕ) : ℕ := 2 ^ (g + 4) - 1
/-- Weighted sum of group means for the coordinates selected by a block key. -/
def blockValue (f : CubeRootMeanInequalities g) (μ : Fin (g + 1) → ℝ) (key : ℕ) : ℝ :=
  ∑ i, (f.selected key i : ℝ) * μ i
/-- Encode order, endpoint, normalization and short-or-long block conditions as integer linear inequalities. -/
def inequalities (f : CubeRootMeanInequalities g) : IntegralInequalities (g + 1) where
  coefficient r i :=
    if h₀ : r = 0 then (if i = 0 then -1 else 0)
    else if h₁ : r = 1 then (if i = Fin.last g then 1 else 0)
    else if h : r < g + 2 then
      let j : Fin g := ⟨r - 2, by omega⟩
      (if i = j.castSucc then 1 else 0) - (if i = j.succ then 1 else 0)
    else if r = g + 2 then (f.multiplicity i : ℤ)
    else if r = g + 3 then -(f.multiplicity i : ℤ)
    else let m := (r - (g + 4)) / 2
      if (r - (g + 4)) % 2 = 0 then (f.selected m i : ℤ) else -(f.selected m i : ℤ)
  rhs r :=
    if r = 0 then -7
    else if r = 1 then 62
    else if r < g + 2 then -(f.gapUnits : ℤ)
    else if r = g + 2 then 200
    else if r = g + 3 then -200
    else if (r - (g + 4)) % 2 = 0 then 62 else -69
/-- Identify the short row inequality with the upper threshold for the block mass. -/
theorem shortRow_iff (f : CubeRootMeanInequalities g) (μ : Fin (g + 1) → ℝ) (key : ℕ) :
    f.inequalities.Holds 200 μ (shortRow g key) ↔ f.blockValue μ key ≤ (31 : ℝ) / 100 := by
  have h0 : shortRow g key ≠ 0 := by unfold shortRow; omega
  have h1 : shortRow g key ≠ 1 := by unfold shortRow; omega
  have h2 : ¬ shortRow g key < g + 2 := by unfold shortRow; omega
  have h3 : shortRow g key ≠ g + 2 := by unfold shortRow; omega
  have h4 : shortRow g key ≠ g + 3 := by unfold shortRow; omega
  have hSub : shortRow g key - (g + 4) = 2 * key := by unfold shortRow; omega
  have hMod : (2 * key) % 2 = 0 := by omega
  have hDiv : (2 * key) / 2 = key := by omega
  simp only [IntegralInequalities.Holds, IntegralInequalities.linearValue, inequalities, h0, h1, h2, h3,
    h4, hSub, hMod, hDiv, ite_false, dite_false, ite_true, Int.cast_natCast, blockValue]
  norm_num
/-- Identify the long row inequality with the lower threshold for the block mass. -/
theorem longRow_iff (f : CubeRootMeanInequalities g) (μ : Fin (g + 1) → ℝ) (key : ℕ) :
    f.inequalities.Holds 200 μ (longRow g key) ↔ (69 : ℝ) / 200 ≤ f.blockValue μ key := by
  have h0 : longRow g key ≠ 0 := by unfold longRow shortRow; omega
  have h1 : longRow g key ≠ 1 := by unfold longRow shortRow; omega
  have h2 : ¬ longRow g key < g + 2 := by unfold longRow shortRow; omega
  have h3 : longRow g key ≠ g + 2 := by unfold longRow shortRow; omega
  have h4 : longRow g key ≠ g + 3 := by unfold longRow shortRow; omega
  have hSub : longRow g key - (g + 4) = 2 * key + 1 := by unfold longRow shortRow; omega
  have hMod : ¬ (2 * key + 1) % 2 = 0 := by omega
  have hDiv : (2 * key + 1) / 2 = key := by omega
  simp only [IntegralInequalities.Holds, IntegralInequalities.linearValue, inequalities, h0, h1, h2, h3,
    h4, hSub, hMod, hDiv, ite_false, dite_false, Int.cast_neg, Int.cast_natCast, neg_mul,
    Finset.sum_neg_distrib, blockValue]
  norm_num
/-- The defining mean-region conditions imply all initially active inequalities. -/
theorem base_holds (f : CubeRootMeanInequalities g) (μ : Fin (g + 1) → ℝ)
    (hLo : (7 : ℝ) / 200 ≤ μ 0) (hHi : μ (Fin.last g) ≤ (31 : ℝ) / 100)
    (hOrder : ∀ j : Fin g, (f.gapUnits : ℝ) / 200 + μ j.castSucc ≤ μ j.succ)
    (hTotal : ∑ i, (f.multiplicity i : ℝ) * μ i = 1)
    {row : ℕ} (hRow : (base g).testBit row = true) : f.inequalities.Holds 200 μ row := by
  have hr : row < g + 4 := by
    simpa only [base, Nat.testBit_two_pow_sub_one, decide_eq_true_eq] using hRow
  by_cases h0 : row = 0
  · subst row
    simpa [IntegralInequalities.Holds, IntegralInequalities.linearValue, inequalities, ite_mul,
      Finset.sum_ite_eq'] using show -(μ 0) ≤ (-7 : ℝ) / 200 by linarith only [hLo]
  by_cases h1 : row = 1
  · subst row
    simpa [IntegralInequalities.Holds, IntegralInequalities.linearValue, inequalities, ite_mul,
      Finset.sum_ite_eq'] using show μ (Fin.last g) ≤ (62 : ℝ) / 200 by linarith only [hHi]
  by_cases h2 : row < g + 2
  · have hg := hOrder ⟨row - 2, by omega⟩
    have hgap : μ (Fin.castSucc ⟨row - 2, by omega⟩) - μ (Fin.succ ⟨row - 2, by omega⟩) ≤
        -(f.gapUnits : ℝ) / 200 := by linarith only [hg]
    simpa [IntegralInequalities.Holds, IntegralInequalities.linearValue, inequalities, h0, h1, h2,
      sub_mul, ite_mul, Finset.sum_sub_distrib, Finset.sum_ite_eq'] using hgap
  by_cases h3 : row = g + 2
  · norm_num [IntegralInequalities.Holds, IntegralInequalities.linearValue, inequalities, h0, h1, h2, h3, hTotal]
  · have h4 : row = g + 3 := by omega
    norm_num [IntegralInequalities.Holds, IntegralInequalities.linearValue, inequalities, h0, h1, h2,
      h3, h4, Finset.sum_neg_distrib, hTotal]

end CubeRootMeanInequalities

end LeanGoldbach
