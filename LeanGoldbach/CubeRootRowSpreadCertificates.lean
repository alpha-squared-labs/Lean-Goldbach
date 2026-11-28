/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootCellLinearBounds

/-! Rational bounds on the spread of the marked labels in the 21- and 22-atom cells. -/

open Finset

namespace LeanGoldbach

/-- The gap and subset weights, and the coefficient of the sum equation,
are stored with a common denominator. -/
private def spreadDual (d : ℕ) (denominator : ℚ) (offset : ℤ)
    (gaps : List ℕ) (subsets : List (ℕ × ℕ)) : CubeRootCellDual d :=
  ⟨((List.finRange d).map fun i => (.gapLower i, ((gaps[i.val]?.getD 0 : ℕ) : ℚ) / denominator)) ++
    (subsets.map fun (mask, weight) => (.subset mask, (weight : ℚ) / denominator)),
    (offset : ℚ) / denominator⟩
/-- The tabulated dual certificate for the spread of the marked coordinates in a high-arity row. -/
private def rowSpreadDual (d : ℕ) (r : CubeRoot31MarkRow) : CubeRootCellDual d :=
  match d, r.shortBits with
  | 20, 295163668310641213950 => spreadDual 20 36 4
      [0, 7, 14, 21, 28, 35, 42, 49, 56, 52, 48, 44, 40, 36, 0, 0, 25, 50, 43, 36]
      [(983041, 29), (1884160, 32), (511, 11)]
  | 20, 973574230373378675577299100500478 => spreadDual 20 27 3
      [0, 27, 27, 26, 25, 24, 23, 22, 21, 18, 15, 12, 9, 6, 3, 0, 0, 25, 26, 0]
      [(1900544, 24), (1441795, 27), (917511, 1), (511, 2)]
  | 20, 39614610164339995335548469758 | 20, 39614610166645829548669141502 => spreadDual 20 17 9
      [0, 8, 16, 24, 32, 40, 48, 56, 64, 55, 46, 37, 28, 19, 10, 1, 9, 0, 0, 0]
      [(1835009, 9), (511, 17)]
  | 20, 3458781006628127230 => spreadDual 20 18 1
      [9, 0, 8, 16, 16, 16, 16, 16, 16, 15, 14, 13, 12, 11, 10, 9, 0, 9, 0, 0]
      [(1572867, 1), (1507328, 8), (1048591, 8), (511, 1)]
  | 20, 3458798598747062782 => spreadDual 20 18 1
      [9, 0, 4, 8, 12, 16, 20, 24, 28, 27, 26, 25, 24, 23, 18, 9, 0, 9, 0, 0]
      [(1572867, 5), (1540096, 4), (1032192, 4), (511, 5)]
  | 20, 16492740477182 => spreadDual 20 30 8
      [15, 0, 15, 30, 37, 44, 51, 58, 50, 42, 34, 26, 18, 10, 2, 24, 16, 8, 0, 0]
      [(1572879, 8), (255, 15)]
  | 20, 14680574 => spreadDual 20 54 11
      [27, 0, 27, 43, 59, 75, 91, 107, 123, 112, 101, 90, 72, 54, 36, 18, 0, 36, 18, 0]
      [(1048583, 11), (1044480, 7), (511, 27)]
  | 20, 65011966 => spreadDual 20 96 11
      [32, 64, 0, 32, 64, 72, 80, 88, 77, 66, 55, 44, 33, 22, 11, 0, 72, 48, 24, 0]
      [(2031616, 13), (1048607, 24), (255, 19)]
  | 21, 75558872540752136110590 => spreadDual 21 17 9
      [0, 8, 16, 24, 32, 40, 48, 56, 64, 55, 46, 37, 28, 19, 10, 1, 9, 0, 0, 0, 0]
      [(3932161, 9), (511, 17)]
  | 21, 3802969934644616512802955198974 => spreadDual 21 54 3
      [27, 0, 8, 16, 24, 32, 40, 48, 56, 53, 50, 47, 44, 41, 38, 27, 0, 27, 0, 8, 0]
      [(3670019, 19), (3604480, 16), (2064384, 8), (511, 11)]
  | 21, 64563740597691613694 => spreadDual 21 54 11
      [27, 0, 27, 43, 59, 68, 77, 86, 95, 84, 73, 62, 51, 40, 29, 18, 0, 36, 18, 0, 0]
      [(3145735, 11), (3080192, 7), (2097183, 7), (511, 20)]
  | 21, 30786457698814 => spreadDual 21 108 22
      [54, 0, 54, 79, 104, 129, 154, 179, 204, 182, 160, 138, 116, 94, 72, 36, 0, 72, 36, 0, 7]
      [(3145735, 29), (3112960, 14), (511, 47)]
  | 21, 62915070 => spreadDual 21 34 9
      [17, 0, 17, 34, 42, 50, 58, 66, 74, 65, 56, 47, 38, 29, 20, 11, 2, 27, 18, 9, 0]
      [(2097167, 9), (511, 17)]
  | 21, 264241406 => spreadDual 21 120 19
      [40, 80, 0, 40, 80, 120, 136, 152, 133, 114, 95, 76, 57, 38, 19, 0, 96, 72, 48, 24, 0]
      [(4128768, 5), (2097215, 24), (255, 35)]
  | _, _ => ⟨[], 0⟩
/-- The linear objective giving the last marked coordinate minus the first. -/
private def spreadTarget {d : ℕ} (b e i : Fin (d+1)) : ℚ :=
  (if i = e then 1 else 0) - (if i = b then 1 else 0)
/-- The first and last set bits of the row's mark, interpreted as coordinate labels. -/
private def markEndpoints (d : ℕ) (r : CubeRoot31MarkRow) : Fin (d+1) × Fin (d+1) :=
  (Fin.ofNat _ (r.markBits.bitIndices.headD 0), Fin.ofNat _ (r.markBits.bitIndices.getLastD 0))
/-- Checks that the chosen endpoints bracket all marks and that their difference is at most 1/300. -/
private def rowSpreadCheck (d : ℕ) (r : CubeRoot31MarkRow) : Prop :=
  let (b, e) := markEndpoints d r
  let c := rowSpreadDual d r
  (∀ i : Fin (d+1), i ∈ r.marks (d+1) → b ≤ i ∧ i ≤ e) ∧
    c.check r (spreadTarget b e) = true ∧ c.bound r ≤ 1/300
/-- Decides whether the endpoints enclose all marked labels and the dual certifies a spread of at most 1/300. -/
private instance (d : ℕ) (r : CubeRoot31MarkRow) : Decidable (rowSpreadCheck d r) := by
  unfold rowSpreadCheck
  infer_instance

set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
/-- Verifies the spread certificates for every row of arity 21 or 22. -/ private theorem rowSpreadChecks : ∀ j : Fin 2, (cubeRoot31MarkRows (20+j.val+1)).all
    (fun r => decide (rowSpreadCheck (20+j.val) r)) = true := by decide +kernel

/-- The marked coordinates in each 21- or 22-atom row span at most `1/300`. -/
theorem CubeRoot31MarkRow.spread_le_of_arity21_22 (p : CubeRootParameters .saving31Over200)
    {d : ℕ} (hk : d+1 ∈ Icc 21 22) {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows (d+1))
    {θ : Fin (d+1) → ℝ} (hθ : θ ∈ r.cell d p 0) {i j : Fin (d+1)}
    (hi : i ∈ r.marks (d+1)) (hj : j ∈ r.marks (d+1)) : θ j - θ i ≤ 1/300 := by
  obtain ⟨hLo, hHi⟩ := mem_Icc.mp hk
  let k : Fin 2 := ⟨d-20, by omega⟩
  have he : 20+k.val = d := by dsimp [k]; omega
  have hTest := rowSpreadChecks k
  rw [he] at hTest
  let b := (markEndpoints d r).1
  let e := (markEndpoints d r).2
  let c := rowSpreadDual d r
  obtain ⟨hMarks, hCheck, hBound⟩ :
      (∀ i : Fin (d+1), i ∈ r.marks (d+1) → b ≤ i ∧ i ≤ e) ∧
        c.check r (spreadTarget b e) = true ∧ c.bound r ≤ 1/300 :=
    of_decide_eq_true (List.all_eq_true.mp hTest r hr)
  have hOrder := (r.cell_subset d p 0 hθ).2.1
  have hSpread := c.sound r (spreadTarget b e) hCheck p hθ
  have hSum : (∑ l, (spreadTarget b e l : ℝ) * θ l) = θ e - θ b := by
    unfold spreadTarget
    simp only [Rat.cast_sub, apply_ite (fun a : ℚ => (a : ℝ)), Rat.cast_one, Rat.cast_zero,
      sub_mul, ite_mul, one_mul, zero_mul, sum_sub_distrib, sum_ite_eq', mem_univ, ite_true]
  rw [hSum] at hSpread
  have hBoundReal := (Rat.cast_le (K := ℝ)).mpr hBound
  push_cast at hBoundReal
  exact (sub_le_sub (hOrder (hMarks j hj).2) (hOrder (hMarks i hi).1)).trans
    (hSpread.trans hBoundReal)

end LeanGoldbach
