/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootCofactorDensity

/-! Integer prefix sums for the allowed-band Buchstab table. -/

namespace LeanGoldbach

open Finset
/-- Integer numerator for the grid recurrence from the single-band term and the cumulative totals. -/
private def cubeRootCofactorGridNumerator (bands : Finset (ℕ × ℕ)) (scale : ℕ) (totals : Array ℕ) (i : ℕ) : ℕ :=
  cubeRootCofactorGridSingle bands i * scale +
    ∑ b ∈ bands, ((totals[i + 1 - b.1]?).getD 0 - (totals[i - b.2]?).getD 0)
/-- Round the next cofactor-grid quotient upward using integer arithmetic. -/
private def cubeRootCofactorGridNext (bands : Finset (ℕ × ℕ)) (scale : ℕ) (totals : Array ℕ) (i : ℕ) : ℕ :=
  (cubeRootCofactorGridNumerator bands scale totals i + (i - 1)) / i

/-- The entry at index `i` is the sum of the preceding integer cell bounds. -/
def cubeRootCofactorGridPrefix (bands : Finset (ℕ × ℕ)) (scale : ℕ) : ℕ → Array ℕ
  | 0 => #[0]
  | i + 1 =>
    let totals := cubeRootCofactorGridPrefix bands scale i
    totals.push ((totals[i]?).getD 0 + cubeRootCofactorGridNext bands scale totals i)

/-- One integer cell upper bound computed from the previous prefix sums. -/
def cubeRootCofactorGridValue (bands : Finset (ℕ × ℕ)) (scale i : ℕ) : ℕ :=
  cubeRootCofactorGridNext bands scale (cubeRootCofactorGridPrefix bands scale i) i
/-- The array of cumulative grid totals through index i has length i+1. -/
private theorem cubeRootCofactorGridPrefix_size (bands : Finset (ℕ × ℕ)) (scale i : ℕ) :
    (cubeRootCofactorGridPrefix bands scale i).size = i + 1 := by
  induction i with
  | zero => rfl
  | succ i ih => simp only [cubeRootCofactorGridPrefix, Array.size_push, ih]

/-- The stored prefixes agree with the sums of the computed cell values. -/
theorem cubeRootCofactorGridPrefix_get (bands : Finset (ℕ × ℕ)) (scale : ℕ) {j i : ℕ} (h : j ≤ i) :
    ((cubeRootCofactorGridPrefix bands scale i)[j]?).getD 0 = ∑ a ∈ Finset.range j, cubeRootCofactorGridValue bands scale a := by
  induction i generalizing j with
  | zero =>
    have hj : j = 0 := Nat.eq_zero_of_le_zero h
    simp only [hj, cubeRootCofactorGridPrefix, Finset.range_zero, Finset.sum_empty]
    rfl
  | succ i ih =>
    by_cases hj : j = i + 1
    · subst j
      rw [cubeRootCofactorGridPrefix, Array.getElem?_push, ite_eq_left (cubeRootCofactorGridPrefix_size bands scale i).symm,
        Option.getD_some, ih le_rfl, Finset.sum_range_succ]
      rfl
    · have hne : j ≠ (cubeRootCofactorGridPrefix bands scale i).size := by
        rw [cubeRootCofactorGridPrefix_size]
        exact hj
      rw [cubeRootCofactorGridPrefix, Array.getElem?_push, ite_eq_right hne]
      exact ih (j := j) (by omega)

/-- Read a cell value as the difference of adjacent entries in one completed table. -/
theorem cubeRootCofactorGridValue_eq_prefix_sub (bands : Finset (ℕ × ℕ)) (scale : ℕ)
    {i last : ℕ} (hi : i + 1 ≤ last) :
    cubeRootCofactorGridValue bands scale i =
      ((cubeRootCofactorGridPrefix bands scale last)[i + 1]?).getD 0 -
        ((cubeRootCofactorGridPrefix bands scale last)[i]?).getD 0 := by
  rw [cubeRootCofactorGridPrefix_get bands scale hi, cubeRootCofactorGridPrefix_get bands scale (by omega : i ≤ last),
    Finset.sum_range_succ, Nat.add_sub_cancel_left]
/-- Write a sum on a half-open natural interval as the difference of two prefix sums. -/
private theorem sum_Ico_eq_prefix_sub (f : ℕ → ℕ) (lo hi : ℕ) :
    (∑ j ∈ Finset.Ico lo hi, f j) = (∑ j ∈ Finset.range hi, f j) - (∑ j ∈ Finset.range lo, f j) := by
  by_cases h : lo ≤ hi
  · have hSum := Finset.sum_range_add_sum_Ico f h
    omega
  · have hle : hi ≤ lo := le_of_lt (lt_of_not_ge h)
    have hSum : (∑ j ∈ Finset.range hi, f j) ≤ ∑ j ∈ Finset.range lo, f j :=
      Finset.sum_le_sum_of_subset (Finset.range_subset_range.mpr hle)
    rw [Nat.sub_eq_zero_of_le hSum, Finset.Ico_eq_empty_of_le hle, Finset.sum_empty]

/-- At each positive index, the integer ceiling enforces the recurrence inequality. -/
theorem cubeRootCofactorGridValue_recurrence (bands : Finset (ℕ × ℕ)) (hBand : ∀ b ∈ bands, 1 ≤ b.1)
    (scale i : ℕ) (hi : 0 < i) :
    cubeRootCofactorGridSingle bands i * scale +
      (∑ b ∈ bands, ∑ j ∈ Finset.Ico (i - b.2) (i + 1 - b.1), cubeRootCofactorGridValue bands scale j) ≤
      i * cubeRootCofactorGridValue bands scale i := by
  let totals := cubeRootCofactorGridPrefix bands scale i
  let numerator := cubeRootCofactorGridNumerator bands scale totals i
  have hSum : (∑ b ∈ bands, ∑ j ∈ Finset.Ico (i - b.2) (i + 1 - b.1), cubeRootCofactorGridValue bands scale j) =
      ∑ b ∈ bands, ((totals[i + 1 - b.1]?).getD 0 - (totals[i - b.2]?).getD 0) := by
    refine Finset.sum_congr rfl (fun b hb => ?_)
    have hlo : i + 1 - b.1 ≤ i := by
      have h := hBand b hb
      omega
    rw [cubeRootCofactorGridPrefix_get bands scale hlo, cubeRootCofactorGridPrefix_get bands scale (Nat.sub_le _ _)]
    exact sum_Ico_eq_prefix_sub _ _ _
  rw [hSum]
  change numerator ≤ i * ((numerator + (i - 1)) / i)
  have hCeil := Nat.div_add_mod (numerator + (i - 1)) i
  have hMod := Nat.mod_lt (numerator + (i - 1)) hi
  omega

/-- The certified analytic cofactor bound with the computed table entries. -/
theorem cubeRootCofactorDensity_le_computedGrid {step : ℝ} (hstep : 0 < step)
    (bands : Finset (ℕ × ℕ)) (hBand : ∀ b ∈ bands, 1 ≤ b.1)
    {subdivisions unit : ℕ} (hSubdivisions : 0 < subdivisions) (hUnit : 0 < unit)
    (n i : ℕ) {t : ℝ} (ht : t ∈ cubeRootExponentCell step i) :
    cubeRootCofactorDensity (cubeRootCofactorGridBands step bands) n t ≤
      (cubeRootCofactorGridValue bands (subdivisions * unit) i : ℝ) / (step * (subdivisions * unit : ℕ)) :=
  cubeRootCofactorDensity_le_grid_integer hstep bands hBand hSubdivisions hUnit
    (cubeRootCofactorGridValue bands (subdivisions * unit))
    (fun j _ hj => cubeRootCofactorGridValue_recurrence bands hBand (subdivisions * unit) j hj)
    n i le_rfl ht

/-- A certificate may supply the integer prefix sums directly. Each row is
then checked with only its adjacent prefixes and the endpoints of the allowed bands. -/
theorem cubeRootCofactorDensity_le_prefixGrid {step : ℝ} (hstep : 0 < step)
    (bands : Finset (ℕ × ℕ)) (hBand : ∀ b ∈ bands, 1 ≤ b.1)
    {subdivisions unit last : ℕ} (hSubdivisions : 0 < subdivisions) (hUnit : 0 < unit)
    (totals : ℕ → ℕ) (hZero : totals 0 = 0) (hMono : ∀ i ≤ last, totals i ≤ totals (i + 1))
    (hRows : ∀ i ≤ last, 0 < i →
      cubeRootCofactorGridSingle bands i * (subdivisions * unit) +
        (∑ b ∈ bands, (totals (i + 1 - b.1) - totals (i - b.2))) ≤ i * (totals (i + 1) - totals i))
    (n i : ℕ) (hi : i ≤ last) {t : ℝ} (ht : t ∈ cubeRootExponentCell step i) :
    cubeRootCofactorDensity (cubeRootCofactorGridBands step bands) n t ≤
      ((totals (i + 1) - totals i : ℕ) : ℝ) / (step * (subdivisions * unit : ℕ)) := by
  let upper (j : ℕ) := totals (j + 1) - totals j
  have hPrefix (j : ℕ) (hj : j ≤ last + 1) : (∑ k ∈ Finset.range j, upper k) = totals j := by
    induction j with
    | zero => simp only [Finset.range_zero, Finset.sum_empty, hZero]
    | succ j ih =>
      rw [Finset.sum_range_succ, ih (by omega)]
      exact Nat.add_sub_of_le (hMono j (by omega))
  refine cubeRootCofactorDensity_le_grid_integer hstep bands hBand hSubdivisions hUnit upper ?_ n i hi ht
  intro j hj hj₀
  have hSum :
      (∑ b ∈ bands, ∑ k ∈ Finset.Ico (j - b.2) (j + 1 - b.1), upper k) =
        ∑ b ∈ bands, (totals (j + 1 - b.1) - totals (j - b.2)) := by
    refine Finset.sum_congr rfl (fun b hb => ?_)
    have hLo := hBand b hb
    rw [sum_Ico_eq_prefix_sub, hPrefix _ (by omega), hPrefix _ (by omega)]
  rw [hSum]
  exact hRows j hj hj₀

end LeanGoldbach
