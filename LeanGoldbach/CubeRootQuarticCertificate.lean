/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootQuarticCertificateBasic
import LeanGoldbach.CubeRootQuarticCertificateBatch0
import LeanGoldbach.CubeRootQuarticCertificateBatch1
import LeanGoldbach.CubeRootQuarticCertificateBatch2
import LeanGoldbach.CubeRootQuarticCertificateBatch3

/-! The checked numerical budget for the actual quartic compensation. -/

noncomputable section

open Finset

namespace LeanGoldbach
/-- The fine radial rows assembled in order from the four certified quartic batches. -/
private def fineRows : List CubeRootQuarticFineRow :=
  cubeRootQuarticFineBatch0 ++ cubeRootQuarticFineBatch1 ++ cubeRootQuarticFineBatch2 ++ cubeRootQuarticFineBatch3
/-- Every fine radial row passes the cofactor cell checks. -/
private theorem fineRows_checked : fineRows.all CubeRootQuarticFineRow.check = true := by
  simp only [fineRows, List.all_append, cubeRootQuarticFineBatch0_valid, cubeRootQuarticFineBatch1_valid,
    cubeRootQuarticFineBatch2_valid, cubeRootQuarticFineBatch3_valid, Bool.and_self]
/-- There are 47 individually certified fine radial rows. -/
private theorem fineRows_length : fineRows.length = 47 := by decide +kernel
/-- Looks up one of the fine radial rows by its position. -/
private def fineRowAt (i : ℕ) : CubeRootQuarticFineRow := (fineRows[i]?).getD ⟨47, []⟩
/-- Each of the first 47 stored radial indices agrees with its lookup index. -/
private theorem fineRowAt_index : ∀ i : Fin 47, (fineRowAt i.val).1.val = i.val := by
  decide +kernel
/-- Each valid fine-radial lookup selects a row of the assembled list. -/
private theorem fineRowAt_mem (i : ℕ) (hi : i < 47) : fineRowAt i ∈ fineRows := by
  have h : i < fineRows.length := fineRows_length ▸ hi
  unfold fineRowAt
  rw [List.getElem?_eq_getElem h, Option.getD_some]
  exact List.getElem_mem h
/-- Integer cap for each radial-angular cell, using the two coarse buckets on the final radial row. -/
private def checkedCapUnits (i : Fin 48) (j : Fin 24) : ℕ :=
  if i.val < 47 then ((fineRowAt i.val).cell j).cap else max basicBucket173.cap basicBucket174.cap
/-- The final radial row spans precisely the basic cofactor buckets 173 and 174. -/
private theorem lastRadial_basicSpan : cubeRootQuarticBasicSpan (47 : Fin 48) = {173, 174} := by
  decide +kernel
/-- The checked integer cap dominates the actual cofactor cap of each quartic grid cell after scaling. -/
private theorem checkedCapUnits_bounds (i : Fin 48) (j : Fin 24) :
    cubeRootQuarticCofactorCap i j ≤ (checkedCapUnits i j : ℝ) / 350000000 := by
  unfold checkedCapUnits
  split_ifs with hi
  · have hValid := List.all_eq_true.mp fineRows_checked (fineRowAt i.val) (fineRowAt_mem _ hi)
    have hIndex : (fineRowAt i.val).1 = i := Fin.ext (fineRowAt_index ⟨i.val, hi⟩)
    have h := (fineRowAt i.val).cap_le hValid j
    rw [hIndex] at h
    exact h
  · have hi' : i = 47 := Fin.ext (by
      have hb := i.isLt
      change i.val = 47
      omega)
    refine (min_le_left _ _).trans ?_
    rw [cubeRootQuarticBasicCofactorCap_eq_grid, hi', lastRadial_basicSpan]
    refine div_le_div_of_nonneg_right ?_ (by norm_num)
    apply Nat.cast_le.mpr
    refine Finset.sup_le (fun k hk => ?_)
    simp only [Finset.mem_insert, Finset.mem_singleton] at hk
    rcases hk with rfl | rfl
    · exact (cubeRootQuartic_basic_le_of_certificate 173 basicBucket173 basicBucket173_valid).trans (le_max_left _ _)
    · exact (cubeRootQuartic_basic_le_of_certificate 174 basicBucket174 basicBucket174_valid).trans (le_max_right _ _)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
/-- Summing the checked budgets over all 48 by 24 cells costs at most 649921640306 integer units. -/ private theorem checkedCapUnits_total :
    (∑ i, ∑ j, cubeRootQuarticCellBudgetUnits i j (checkedCapUnits i j)) ≤ 649921640306 := by
  decide +kernel

/-- The 48 by 24 rational sum for the negative quartic mark. -/
theorem cubeRootQuarticGridCertificate :
    (∑ i, ∑ j, cubeRootQuarticCofactorCap i j * cubeRootQuarticCellMass i j) ≤ 649921640306 / 10^12 :=
  cubeRootQuartic_grid_le_of_capUnits checkedCapUnits checkedCapUnits_bounds checkedCapUnits_total

/-- Every arity of the actual quartic compensation obeys the certified coefficient
with smoothing error bounded by the prescribed tolerance. -/
theorem cubeRootQuarticMarkedDensity_le (x : Scale) (p : CubeRootParameters .saving31Over200) {u τ : ℝ}
    (hu : 1 < u) (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) (hGap : 600*p.gap ≤ τ) :
    cubeRootMarkedDensity x p (cubeRootQuarticMarkWeight p) u ≤
      (649921640306 / 10^12 + τ) * (x.damping u * roughProductWindow x u) :=
  cubeRootQuarticMarkedDensity_le_of_grid_certificate x p hu hScale hGap cubeRootQuarticGridCertificate

end LeanGoldbach
