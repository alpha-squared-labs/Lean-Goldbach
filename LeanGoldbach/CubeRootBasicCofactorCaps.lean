/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootBasicCofactorValues
import LeanGoldbach.CubeRootBasicCofactorCaps0
import LeanGoldbach.CubeRootBasicCofactorCaps1
import LeanGoldbach.CubeRootBasicCofactorCaps2
import LeanGoldbach.CubeRootBasicCofactorCaps3
import LeanGoldbach.CubeRootBasicCofactorCaps4
import LeanGoldbach.CubeRootBasicCofactorCaps5
import LeanGoldbach.CubeRootBasicCofactorCaps6
import LeanGoldbach.CubeRootBasicCofactorCaps7
import LeanGoldbach.CubeRootBasicCofactorCaps8
import LeanGoldbach.CubeRootBasicCofactorCaps9
import LeanGoldbach.CubeRootBasicCofactorCaps10
import LeanGoldbach.CubeRootBasicCofactorCaps11

/-! Upper bounds for every ordinary bucket for a residual in [69/200, 37/40]. -/

namespace LeanGoldbach

set_option maxRecDepth 16384
/-- List of ordinary residual buckets 157 through 422 paired with their certified integer caps. -/
private def caps : List (ℕ × ℕ) := cubeRootBasicCofactorCaps0 ++ cubeRootBasicCofactorCaps1 ++ cubeRootBasicCofactorCaps2 ++ cubeRootBasicCofactorCaps3 ++ cubeRootBasicCofactorCaps4 ++ cubeRootBasicCofactorCaps5 ++ cubeRootBasicCofactorCaps6 ++ cubeRootBasicCofactorCaps7 ++ cubeRootBasicCofactorCaps8 ++ cubeRootBasicCofactorCaps9 ++ cubeRootBasicCofactorCaps10 ++ cubeRootBasicCofactorCaps11
/-- The true cofactor bucket value is bounded by the cap in each pair of the combined list. -/
private theorem caps_sound : ∀ b ∈ caps, cubeRoot31CofactorBucketUnits b.1 ≤ b.2 := by
  simp only [caps, List.forall_mem_append]
  repeat' first | constructor | exact cubeRootBasicCofactorCaps0_sound | exact cubeRootBasicCofactorCaps1_sound | exact cubeRootBasicCofactorCaps2_sound | exact cubeRootBasicCofactorCaps3_sound | exact cubeRootBasicCofactorCaps4_sound | exact cubeRootBasicCofactorCaps5_sound | exact cubeRootBasicCofactorCaps6_sound | exact cubeRootBasicCofactorCaps7_sound | exact cubeRootBasicCofactorCaps8_sound | exact cubeRootBasicCofactorCaps9_sound | exact cubeRootBasicCofactorCaps10_sound | exact cubeRootBasicCofactorCaps11_sound
/-- For each offset i below 266, the combined entry is bucket 157 + i paired with its tabulated cap. -/
private theorem capIndices : ∀ i : Fin 266, caps[i.val]?.getD (0, 0) = (157+i.val, cubeRootBasicCofactorCapUnits (157+i.val)) := by decide +kernel
/-- Each ordinary cofactor bucket from 157 through 422 is bounded by the integer cap at its index. -/
theorem cubeRoot31CofactorBucketUnits_le_cap {j : ℕ} (hj : j ∈ Finset.Icc 157 422) :
    cubeRoot31CofactorBucketUnits j ≤ cubeRootBasicCofactorCapUnits j := by
  obtain ⟨hl, hu⟩ := Finset.mem_Icc.mp hj
  let i : Fin 266 := ⟨j-157, by omega⟩
  have hIndex := capIndices i
  have hLen : caps.length = 266 := by decide +kernel
  have hi : i.val < caps.length := by rw [hLen]; exact i.isLt
  rw [List.getElem?_eq_getElem hi, Option.getD_some] at hIndex
  have hid : 157+i.val = j := by dsimp [i]; omega
  have h := caps_sound _ (List.getElem_mem hi)
  simpa only [hIndex, hid] using h

end LeanGoldbach
