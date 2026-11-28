/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootShiftedFloors10
import LeanGoldbach.CubeRootShiftedFloors11
import LeanGoldbach.CubeRootShiftedFloors12
import LeanGoldbach.CubeRootShiftedFloors13
import LeanGoldbach.CubeRootShiftedFloors14
import LeanGoldbach.CubeRootShiftedFloors15
import LeanGoldbach.CubeRootShiftedFloors16
import LeanGoldbach.CubeRootShiftedFloors17
import LeanGoldbach.CubeRootShiftedFloors18
import LeanGoldbach.CubeRootShiftedFloors19
import LeanGoldbach.CubeRootShiftedFloors20
import LeanGoldbach.CubeRootShiftedFloors21
import LeanGoldbach.CubeRootDirectBoxes10
import LeanGoldbach.CubeRootDirectBoxes11
import LeanGoldbach.CubeRootDirectBoxes12
import LeanGoldbach.CubeRootDirectBoxes13
import LeanGoldbach.CubeRootDirectBoxes14
import LeanGoldbach.CubeRootDirectBoxes15
import LeanGoldbach.CubeRootDirectBoxes16
import LeanGoldbach.CubeRootDirectBoxes17

/-! Exhaust the grouped direct budgets, using the same row both for the
actual multiplier and for the volume of its exponent cell. -/

noncomputable section
open Finset

namespace LeanGoldbach.CubeRoot31MarkRow
/-- Verified shifted-floor certificates selected by dimension for the grouped direct estimates. -/
private def shiftedFloors (m : ℕ) : {L : List (CubeRootShiftedFloorCertificate m) //
    L.all CubeRootShiftedFloorCertificate.valid = true} :=
  match m with
  | 8 => ⟨cubeRootShiftedFloors10, cubeRootShiftedFloors10_valid⟩
  | 9 => ⟨cubeRootShiftedFloors11, cubeRootShiftedFloors11_valid⟩
  | 10 => ⟨cubeRootShiftedFloors12, cubeRootShiftedFloors12_valid⟩
  | 11 => ⟨cubeRootShiftedFloors13, cubeRootShiftedFloors13_valid⟩
  | 12 => ⟨cubeRootShiftedFloors14, cubeRootShiftedFloors14_valid⟩
  | 13 => ⟨cubeRootShiftedFloors15, cubeRootShiftedFloors15_valid⟩
  | 14 => ⟨cubeRootShiftedFloors16, cubeRootShiftedFloors16_valid⟩
  | 15 => ⟨cubeRootShiftedFloors17, cubeRootShiftedFloors17_valid⟩
  | 16 => ⟨cubeRootShiftedFloors18, cubeRootShiftedFloors18_valid⟩
  | 17 => ⟨cubeRootShiftedFloors19, cubeRootShiftedFloors19_valid⟩
  | 18 => ⟨cubeRootShiftedFloors20, cubeRootShiftedFloors20_valid⟩
  | 19 => ⟨cubeRootShiftedFloors21, cubeRootShiftedFloors21_valid⟩
  | _ => ⟨[], rfl⟩
/-- Verified projected-box certificates selected by dimension for the grouped direct estimates. -/
private def projectedBoxes (m : ℕ) : {L : List (CubeRootDirectBoxCertificate m) //
    L.all CubeRootDirectBoxCertificate.valid = true} :=
  match m with
  | 8 => ⟨cubeRootDirectBoxes10, cubeRootDirectBoxes10_valid⟩
  | 9 => ⟨cubeRootDirectBoxes11, cubeRootDirectBoxes11_valid⟩
  | 10 => ⟨cubeRootDirectBoxes12, cubeRootDirectBoxes12_valid⟩
  | 11 => ⟨cubeRootDirectBoxes13, cubeRootDirectBoxes13_valid⟩
  | 12 => ⟨cubeRootDirectBoxes14, cubeRootDirectBoxes14_valid⟩
  | 13 => ⟨cubeRootDirectBoxes15, cubeRootDirectBoxes15_valid⟩
  | 14 => ⟨cubeRootDirectBoxes16, cubeRootDirectBoxes16_valid⟩
  | 15 => ⟨cubeRootDirectBoxes17, cubeRootDirectBoxes17_valid⟩
  | _ => ⟨[], rfl⟩

/-- Checks whether a row is paid by a shifted floor, a projected box or the elementary floor integral. -/
private def directChecks (m : ℕ) (r : CubeRoot31MarkRow) : Bool :=
  (shiftedFloors m).val.any (fun s => s.row == r) ||
    (projectedBoxes m).val.any (fun s => s.row == r) || r.floorPays (m+1)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
/-- All direct rows at arities ten through twenty-one pass at least one of the three budget checks. -/ private theorem groupedDirectChecks : ∀ j : Fin 12,
    (cubeRoot31MarkRows (10+j.val)).all (directChecks (8+j.val)) = true := by decide +kernel

/-- Every direct window of arities ten through twenty-one lies within its
stored budget after the closed regions have been classified. -/
theorem grouped_windowDensity_le_units (r : CubeRoot31MarkRow) {d : ℕ} (hk : d+1 ∈ Icc 10 21)
    (hr : r ∈ cubeRoot31MarkRows (d+1)) (x : Scale) (p : CubeRootParameters .saving31Over200)
    (hCells : CubeRoot31ClosedCellsCover p) (part : RoughLogPart) {η : ℝ} (hη : 0 < η) {u : ℝ}
    (hu : 1 < u) (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootWindowDensity x p part (r.directWindow d p hη) u ≤
      (x.damping u * roughProductWindow x u) * ((r.directUnits : ℝ) / 10^12) := by
  obtain ⟨hl, hupp⟩ := mem_Icc.mp hk
  cases d with
  | zero => omega
  | succ m =>
    let j : Fin 12 := ⟨m-8, by omega⟩
    have h := groupedDirectChecks j
    have hm : 8+j.val = m := by dsimp [j]; omega
    have hn : 10+j.val = m+2 := by omega
    rw [hm, hn] at h
    have hR := List.all_eq_true.mp h r hr
    have hMax : m+2 ≤ groupedMaxAtoms := by unfold groupedMaxAtoms; omega
    simp only [directChecks, Bool.or_eq_true, List.any_eq_true, beq_iff_eq] at hR
    rcases hR with ((⟨s, hs, rfl⟩ | ⟨s, hs, rfl⟩) | hFloor)
    · exact s.windowDensity_le_units hMax hr (List.all_eq_true.mp (shiftedFloors m).property s hs)
        x p hCells part hη hu hScale
    · exact s.windowDensity_le_units hMax hr (List.all_eq_true.mp (projectedBoxes m).property s hs)
        x p hCells part hη hu hScale
    · exact r.windowDensity_le_units_of_floorPays _ hMax hr hFloor x p hCells part hη hu hScale

end LeanGoldbach.CubeRoot31MarkRow
