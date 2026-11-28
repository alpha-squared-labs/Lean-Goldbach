/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootMarkRow

/-! Finite decision trees that depend only on the short subset pattern. -/

open Finset

namespace LeanGoldbach
/-- Decision tree whose integer-valued leaves are selected by short-block bit tests. -/
inductive CubeRootPatternTest
  | value (coefficient : ℤ)
  | test (mask : ℕ) (yes no : CubeRootPatternTest)

namespace CubeRootPatternTest
/-- Coordinate subset represented by the bits of a mask. -/
private def labels (k mask : ℕ) : Finset (Fin k) := univ.filter fun i => mask.testBit i.val
/-- Tests whether a nonempty masked block is flagged short by the encoded row. -/
private def short (k mask : ℕ) (r : CubeRoot31MarkRow) : Bool :=
  (labels k mask).Nonempty && r.shortBits.testBit (r.blockCode k fun j => decide (j < k) && mask.testBit j)
/-- The Boolean mask test is true exactly for a member of the row's short-block pattern. -/
private theorem short_true (k mask : ℕ) (r : CubeRoot31MarkRow) :
    short k mask r = true ↔ labels k mask ∈ r.pattern k := by
  have hSel : (fun j => decide (j < k) && mask.testBit j) =
      (fun j => if h : j < k then decide ((⟨j,h⟩ : Fin k) ∈ labels k mask) else false) := by
    funext j
    by_cases hj : j < k <;> simp [hj, labels]
  rw [CubeRoot31MarkRow.pattern, Finset.mem_filter, mem_cubeRootNonemptyBlocks]
  simp only [short, CubeRoot31MarkRow.shortBlock, Bool.and_eq_true, decide_eq_true_eq, hSel]
/-- Evaluates the decision tree by following the short-block tests for the given row. -/
def eval (r : CubeRoot31MarkRow) (k : ℕ) : CubeRootPatternTest → ℤ
  | .value z => z
  | .test mask yes no => if short k mask r then eval r k yes else eval r k no
/-- Rows with the same short-block pattern give the same decision-tree value. -/
theorem eval_eq_of_pattern_eq (t : CubeRootPatternTest) {k : ℕ} {r s : CubeRoot31MarkRow}
    (h : r.pattern k = s.pattern k) : t.eval r k = t.eval s k := by
  induction t with
  | value z => rfl
  | test mask l q ihL ihR =>
    have hb : (short k mask r = true) = (short k mask s = true) := propext (by rw [short_true, short_true, h])
    simp only [eval, hb, ihL, ihR]

end CubeRootPatternTest
end LeanGoldbach
