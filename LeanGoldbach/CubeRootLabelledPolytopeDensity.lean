/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootLabelledSimplexDensity
import LeanGoldbach.CubeRootPolytopeDirectDensity

/-! Direct density bounds from a complete list of labelled simplex covers. -/

namespace LeanGoldbach.CubeRoot31MarkRow
/-- Transfers the verified labelled polytope budget to the actual direct window density. -/
theorem labelled_windowDensity_le_units {d : ℕ} (certificates : List (CubeRootPolytopeSimplexCertificate d))
    (hValid : certificates.all CubeRootPolytopeSimplexCertificate.valid = true)
    (hLower : 6 ≤ d) (hUpper : d ≤ 8)
    (hAll : (cubeRoot31MarkRows (d+1)).all (fun r =>
      r.simplexPays d || certificates.any (fun c => decide (c.row = r))) = true)
    {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows (d+1))
    (x : Scale) (p : CubeRootParameters .saving31Over200) (part : RoughLogPart)
    {η : ℝ} (hη : 0 < η) {u : ℝ} (hu : 1 < u)
    (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootWindowDensity x p part (r.directWindow d p hη) u ≤
      (x.damping u * roughProductWindow x u) * ((r.directUnits : ℝ) / 10^12) := by
  obtain hPays | hPays := Bool.or_eq_true_iff.mp (List.all_eq_true.mp hAll r hr)
  · exact r.windowDensity_le_units_of_simplexPays d hr hPays x p part hη hu hScale
  · obtain ⟨c, hc, hEq⟩ := List.any_eq_true.mp hPays
    have hRow : c.row = r := of_decide_eq_true hEq
    have hChecked := List.all_eq_true.mp hValid c hc
    have hcRow : c.row ∈ cubeRoot31MarkRows (d+1) := by simpa only [hRow] using hr
    have hMult := c.row.labelled_multiplier (by omega) (by omega) hcRow
    have hd : d+1 ≤ groupedMaxAtoms := by unfold groupedMaxAtoms; omega
    simpa only [hRow] using c.windowDensity_le_units hd hChecked hMult x p part hη hu hScale

end LeanGoldbach.CubeRoot31MarkRow
