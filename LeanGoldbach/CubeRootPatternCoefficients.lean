/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPatternCoefficientsData
import LeanGoldbach.CubeRootClosedRowComparison

/-! Matching the multiplier throughout any nonempty closed row, even when
several choices of adjacent gaps yield the same labelled subset pattern. -/

noncomputable section

open Finset

namespace LeanGoldbach

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
/-- The coefficient decision tree returns the stored multiplier on every tabulated row in the tested arities. -/ private theorem coefficientTree_check : ∀ k : Fin 29, (cubeRoot31MarkRows k).all
    (fun r => (cubeRoot31CoefficientTree k).eval r k == r.coefficient) = true := by decide +kernel
/-- Rows of the same arity with identical short-block patterns have the same signed multiplier. -/
theorem cubeRoot31_coefficient_eq_of_pattern_eq {k : Fin 29} {r s : CubeRoot31MarkRow}
    (hr : r ∈ cubeRoot31MarkRows k) (hs : s ∈ cubeRoot31MarkRows k) (h : r.pattern k = s.pattern k) :
    r.coefficient = s.coefficient := by
  have hR := beq_iff_eq.mp (List.all_eq_true.mp (coefficientTree_check k) r hr)
  have hS := beq_iff_eq.mp (List.all_eq_true.mp (coefficientTree_check k) s hs)
  exact hR.symm.trans (((cubeRoot31CoefficientTree k).eval_eq_of_pattern_eq h).trans hS)

/-- A nonzero actual pattern multiplier on a listed closed region agrees
with that row's coefficient. -/
theorem CubeRoot31MarkRow.multiplier_of_closedCellsCover {d : ℕ} (hd : d+1 < 29) {r : CubeRoot31MarkRow}
    (hr : r ∈ cubeRoot31MarkRows (d+1)) (p : CubeRootParameters .saving31Over200)
    (hCells : CubeRoot31ClosedCellsCover p) (hRegion : (cubeRootClosedRegion p (r.pattern (d+1))).Nonempty)
    (hNonzero : cubeRootPatternMultiplier (r.pattern (d+1)) ≠ 0) :
    cubeRootPatternMultiplier (r.pattern (d+1)) = r.coefficient := by
  obtain ⟨θ, hθ⟩ := hRegion
  obtain ⟨s, hs, hPat, hMult, _⟩ := hCells d (r.pattern_valid _) hθ hNonzero
  exact hMult.symm.trans (cubeRoot31_coefficient_eq_of_pattern_eq (k := ⟨d+1,hd⟩) hs hr hPat.symm)

end LeanGoldbach
