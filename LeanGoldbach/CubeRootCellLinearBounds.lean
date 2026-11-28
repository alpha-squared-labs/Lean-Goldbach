/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootGroupWindows

/-! Rational dual certificates for linear functionals on an individual table cell. -/

noncomputable section

open Finset
open scoped Matrix

namespace LeanGoldbach

/-- Coordinate, adjacent-gap and subset-sum inequalities on the ordered cell.
The subset is encoded by its labelled bit mask. -/
inductive CubeRootCellConstraint (d : ℕ)
  | lower (i : Fin (d+1))
  | upper (i : Fin (d+1))
  | gapLower (i : Fin d)
  | gapUpper (i : Fin d)
  | subset (bits : ℕ)
  deriving DecidableEq, Repr

namespace CubeRootCellConstraint
/-- Coordinate labels selected by the set bits of a subset mask. -/
private def labels (k mask : ℕ) : Finset (Fin k) := univ.filter (fun i => mask.testBit i.val)
/-- Integer Kronecker coefficient selecting one coordinate of the ordered cell. -/
private def entry {d : ℕ} (a j : Fin (d+1)) : ℤ := if a = j then 1 else 0
/-- Integer coefficient of a coordinate in a row's order, gap or subset-sum inequality. -/
def coefficient {d : ℕ} (r : CubeRoot31MarkRow) : CubeRootCellConstraint d → Fin (d+1) → ℤ
  | .lower a, i => -entry a i
  | .upper a, i => entry a i
  | .gapLower a, i => entry a.castSucc i - entry a.succ i
  | .gapUpper a, i => entry a.succ i - entry a.castSucc i
  | .subset bits, i =>
    if i ∈ labels (d+1) bits then (if r.shortBlock (labels (d+1) bits) then 1 else -1) else 0

/-- Numerators in units of 1/200. An empty block supplies the zero inequality. -/
def rhsUnits {d : ℕ} (r : CubeRoot31MarkRow) : CubeRootCellConstraint d → ℤ
  | .lower _ => -7
  | .upper _ => 62
  | .gapLower a => if a ∈ r.groupEnds d then -7 else 0
  | .gapUpper a => if r.groupSizes ≠ [] ∧ a ∉ r.groupEnds d then 7 else 62
  | .subset bits =>
    let A := labels (d+1) bits
    if A.Nonempty then (if r.shortBlock A then 62 else -69) else 0
/-- Summing the coordinate selector against a tuple recovers the selected coordinate. -/
private theorem entry_eval {d : ℕ} (a : Fin (d+1)) (θ : Fin (d+1) → ℝ) :
    ∑ i, ((entry a i : ℤ) : ℝ) * θ i = θ a := by
  simp [entry, ite_mul]
/-- Points in the certified cell satisfy each of the encoded linear inequalities. -/
theorem holds {d : ℕ} (c : CubeRootCellConstraint d) (r : CubeRoot31MarkRow)
    (p : CubeRootParameters .saving31Over200) {θ : Fin (d+1) → ℝ} (hθ : θ ∈ r.cell d p 0) :
    (∑ i, ((c.coefficient r i : ℤ) : ℝ) * θ i) ≤ (c.rhsUnits r : ℝ) / 200 := by
  have hR := r.cell_subset d p 0 hθ
  have hW : p.width = 7/200 := by
    norm_num [CubeRootParameters.width, CubeRootParameters.upper, CubeRootParameters.lower, CubeRootCase.endpoint]
  have hA : p.lower = 62/200 := by norm_num [CubeRootParameters.lower, CubeRootCase.endpoint]
  have hB : p.upper = 69/200 := by norm_num [CubeRootParameters.upper, CubeRootCase.endpoint]
  have hGap {a : Fin d} (hg : r.groupSizes ≠ []) : 0 ≤ cubeRootGroupGap p.width (r.groupEnds d) θ a := by
    rw [CubeRoot31MarkRow.cell, ite_eq_right hg] at hθ
    exact hθ.2 a
  cases c with
  | lower a =>
    simp only [coefficient, rhsUnits, Int.cast_neg, neg_mul, sum_neg_distrib, entry_eval]
    linarith only [(hR.1 a).1, hW]
  | upper a =>
    simpa only [coefficient, entry_eval, rhsUnits, Int.cast_ofNat, ← hA] using (hR.1 a).2
  | gapLower a =>
    simp only [coefficient, rhsUnits, Int.cast_sub, sub_mul, sum_sub_distrib, entry_eval]
    split_ifs with hCut
    · have hg : r.groupSizes ≠ [] := by
        rintro he
        have := (mem_filter.mp hCut).2
        simp [he] at this
      have h := hGap (a := a) hg
      simp only [cubeRootGroupGap, ite_eq_left hCut] at h
      linarith only [h, hW]
    · simp only [Int.cast_zero, zero_div, sub_nonpos]
      exact hR.2.1 a.castSucc_le_succ
  | gapUpper a =>
    simp only [coefficient, rhsUnits, Int.cast_sub, sub_mul, sum_sub_distrib, entry_eval]
    split_ifs with hCut
    · have h := hGap (a := a) hCut.1
      simp only [cubeRootGroupGap, ite_eq_right hCut.2] at h
      linarith only [h, hW]
    · linarith only [(hR.1 a.castSucc).1, (hR.1 a.succ).2, hW, hA]
  | subset bits =>
    let A := labels (d+1) bits
    by_cases hN : A.Nonempty
    · have hBlock := hR.2.2.2 A (mem_cubeRootNonemptyBlocks.mpr hN)
      have hMem : A ∈ r.pattern (d+1) ↔ r.shortBlock A = true := by
        simp [CubeRoot31MarkRow.pattern, mem_cubeRootNonemptyBlocks.mpr hN]
      change (∑ i, ((if i ∈ A then (if r.shortBlock A then 1 else -1) else 0 : ℤ) : ℝ) * θ i) ≤
        ((if A.Nonempty then (if r.shortBlock A then 62 else -69) else 0 : ℤ) : ℝ) / 200
      rw [ite_eq_left hN]
      by_cases hS : r.shortBlock A = true
      · simp only [ite_eq_left hS, ite_eq_left (hMem.mpr hS)] at hBlock ⊢
        simpa [Int.cast_ite, ite_mul, ← Finset.sum_filter, hA, roughBlockScale] using hBlock
      · rw [ite_eq_right (mt hMem.mp hS)] at hBlock
        simp only [ite_eq_right hS, Int.cast_ite, Int.cast_neg, Int.cast_one, Int.cast_zero,
          ite_mul, neg_one_mul, zero_mul, ← Finset.sum_filter, sum_neg_distrib]
        rw [filter_mem_eq_of_subset (subset_univ A)]
        norm_num only [Int.cast_neg, Int.cast_ofNat]
        simp only [roughBlockScale, hB] at hBlock
        linarith only [hBlock]
    · have he := not_nonempty_iff_eq_empty.mp hN
      change labels (d+1) bits = ∅ at he
      simp [coefficient, rhsUnits, he]

end CubeRootCellConstraint

/-- Rational multipliers of the listed inequalities and an offset for the unit-sum equation.
The dual check tests that every inequality multiplier is nonnegative. -/
structure CubeRootCellDual (d : ℕ) where
  terms : List (CubeRootCellConstraint d × ℚ)
  offset : ℚ
  deriving Repr

namespace CubeRootCellDual

variable {d : ℕ}
/-- Coefficient of one coordinate in the rational combination of cell inequalities. -/
def column (c : CubeRootCellDual d) (r : CubeRoot31MarkRow) (i : Fin (d+1)) : ℚ :=
  (c.terms.map fun v => v.2 * (v.1.coefficient r i : ℚ)).sum
/-- Upper bound obtained from the same multipliers on the right sides and the normalization offset. -/
def bound (c : CubeRootCellDual d) (r : CubeRoot31MarkRow) : ℚ :=
  c.offset + (c.terms.map fun v => v.2 * (v.1.rhsUnits r : ℚ) / 200).sum
/-- Check nonnegative multipliers and domination of the target coefficients in every column. -/
def check (c : CubeRootCellDual d) (r : CubeRoot31MarkRow) (target : Fin (d+1) → ℚ) : Bool :=
  c.terms.all (fun v => decide (0 ≤ v.2)) &&
    (List.finRange (d+1)).all (fun i => decide (target i ≤ c.offset + c.column r i))
/-- A passing dual certificate bounds the target linear form at every admissible cell point. -/
theorem sound (c : CubeRootCellDual d) (r : CubeRoot31MarkRow) (target : Fin (d+1) → ℚ)
    (hCheck : c.check r target = true) (p : CubeRootParameters .saving31Over200)
    {θ : Fin (d+1) → ℝ} (hθ : θ ∈ r.cell d p 0) :
    (∑ i, (target i : ℝ) * θ i) ≤ (c.bound r : ℝ) := by
  obtain ⟨terms, off⟩ := c
  simp only [check, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at hCheck
  have hSumTerms (ts : List (CubeRootCellConstraint d × ℚ)) (hW : ∀ v ∈ ts, 0 ≤ v.2) :
      (∑ i, ((ts.map fun v => v.2 * (v.1.coefficient r i : ℚ)).sum : ℚ) * θ i) ≤
        (((ts.map fun v => v.2 * (v.1.rhsUnits r : ℚ) / 200).sum : ℚ) : ℝ) := by
    induction ts with
    | nil => simp
    | cons v ts ih =>
      have hw : (0:ℝ) ≤ (v.2 : ℝ) := by exact_mod_cast hW v List.mem_cons_self
      have h := mul_le_mul_of_nonneg_left (v.1.holds r p hθ) hw
      simp only [List.map_cons, List.sum_cons, Rat.cast_add, Rat.cast_mul, Rat.cast_intCast, add_mul,
        sum_add_distrib, mul_assoc, ← Finset.mul_sum, Rat.cast_div, Rat.cast_ofNat]
      exact add_le_add (by simpa only [mul_div_assoc] using h) (ih fun u hu => hW u (List.mem_cons_of_mem _ hu))
  have hR := r.cell_subset d p 0 hθ
  have hRow (i : Fin (d+1)) : (target i : ℝ) ≤ (off : ℝ) + ((⟨terms,off⟩ : CubeRootCellDual d).column r i : ℝ) := by
    exact_mod_cast hCheck.2 i (List.mem_finRange i)
  calc
    _ ≤ ∑ i, ((off : ℝ) + ((⟨terms,off⟩ : CubeRootCellDual d).column r i : ℝ)) * θ i :=
      sum_le_sum fun i _ => mul_le_mul_of_nonneg_right (hRow i)
        ((by linarith only [p.width_bounds.1] : 0 ≤ p.width).trans (hR.1 i).1)
    _ = (off : ℝ) + ∑ i, ((⟨terms,off⟩ : CubeRootCellDual d).column r i : ℝ) * θ i := by
      simp only [add_mul, sum_add_distrib, ← mul_sum, hR.2.2.1, mul_one]
    _ ≤ _ := by simpa only [bound, Rat.cast_add, column] using add_le_add_right (hSumTerms terms hCheck.1) (off : ℝ)

end CubeRootCellDual
end LeanGoldbach
