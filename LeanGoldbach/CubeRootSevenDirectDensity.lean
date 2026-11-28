/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootSevenSimplexCosts
import LeanGoldbach.CubeRootSevenPolytopeCosts
import LeanGoldbach.CubeRootLabelledMultipliers
import LeanGoldbach.CubeRootPolytopeDirectDensity

/-! Full direct-window budgets on the 132 labelled seven-atom rows. -/

namespace LeanGoldbach.CubeRoot31MarkRow
/-- Tests whether a seven-atom row occurs in the simplex certificate table. -/
private def sevenSimplexPays (r : CubeRoot31MarkRow) : Bool :=
  cubeRootSevenDirectSimplices.any (fun s => decide (s.row = r))

/-- Test whether a polytope certificate in the seven-atom table has this row. -/
def sevenPolytopePays (r : CubeRoot31MarkRow) : Bool :=
  cubeRootSevenDirectPolytopes.any (fun s => decide (s.row = r))

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
/-- Checks that a simplex or polytope certificate covers every seven-atom row. -/ private theorem seven_paid_check :
    (cubeRoot31MarkRows 7).all (fun r => sevenSimplexPays r || sevenPolytopePays r) = true := by
  decide +kernel
/-- Bounds the central direct-window density of a seven-atom row using its polytope certificate and stored direct units. -/
theorem seven_polytope_windowDensity_le_units {r : CubeRoot31MarkRow}
    (hr : r ∈ cubeRoot31MarkRows 7) (hPays : r.sevenPolytopePays = true)
    (x : Scale) (p : CubeRootParameters .saving31Over200) (part : RoughLogPart)
    {η : ℝ} (hη : 0 < η) {u : ℝ} (hu : 1 < u)
    (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootWindowDensity x p part (r.directWindow 6 p hη) u ≤
      (x.damping u * roughProductWindow x u) * ((r.directUnits : ℝ) / 10^12) := by
  obtain ⟨s, hs, hEq⟩ := List.any_eq_true.mp hPays
  have hRow : s.row = r := of_decide_eq_true hEq
  have hValid := List.all_eq_true.mp cubeRootSevenDirectPolytopes_valid s hs
  have hMult := seven_multiplier (show s.row ∈ cubeRoot31MarkRows 7 by simpa only [hRow] using hr)
  simpa only [hRow] using s.windowDensity_le_units (by decide) hValid hMult x p part hη hu hScale

/-- Every labelled seven-atom window is bounded by its stored direct units. -/
theorem seven_windowDensity_le_units {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 7)
    (x : Scale) (p : CubeRootParameters .saving31Over200) (part : RoughLogPart)
    {η : ℝ} (hη : 0 < η) {u : ℝ} (hu : 1 < u)
    (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootWindowDensity x p part (r.directWindow 6 p hη) u ≤
      (x.damping u * roughProductWindow x u) * ((r.directUnits : ℝ) / 10^12) := by
  obtain hPays | hPays := Bool.or_eq_true_iff.mp (List.all_eq_true.mp seven_paid_check r hr)
  · obtain ⟨s, hs, hEq⟩ := List.any_eq_true.mp hPays
    have hRow : s.row = r := of_decide_eq_true hEq
    have hValid := List.all_eq_true.mp cubeRootSevenDirectSimplices_valid s hs
    have hMult := seven_multiplier (show s.row ∈ cubeRoot31MarkRows 7 by simpa only [hRow] using hr)
    simpa only [hRow] using s.windowDensity_le_units (by decide) hValid hMult x p part hη hu hScale
  · exact seven_polytope_windowDensity_le_units hr hPays x p part hη hu hScale

end LeanGoldbach.CubeRoot31MarkRow
