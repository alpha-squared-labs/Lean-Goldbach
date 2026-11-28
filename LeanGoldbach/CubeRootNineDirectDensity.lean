/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts
import LeanGoldbach.CubeRootLabelledPolytopeDensity

/-! Direct-window budgets for all labelled nine-atom rows. -/

namespace LeanGoldbach.CubeRoot31MarkRow

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
/-- Every nine-factor row has a paying simplex or a matching direct polytope. -/ private theorem nine_paid_check :
    (cubeRoot31MarkRows 9).all (fun r =>
      r.simplexPays 8 || cubeRootNineDirectPolytopes.any (fun c => decide (c.row = r))) = true := by
  decide +kernel
/-- On the central logarithmic range, each nine-atom row's direct-window density is at most the damped rough product window times its direct units divided by 10^12. -/
theorem nine_windowDensity_le_units {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 9)
    (x : Scale) (p : CubeRootParameters .saving31Over200) (part : RoughLogPart)
    {η : ℝ} (hη : 0 < η) {u : ℝ} (hu : 1 < u)
    (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap / 8) :
    cubeRootWindowDensity x p part (r.directWindow 8 p hη) u ≤
      (x.damping u * roughProductWindow x u) * ((r.directUnits : ℝ) / 10^12) :=
  labelled_windowDensity_le_units cubeRootNineDirectPolytopes cubeRootNineDirectPolytopes_valid
    (by decide) (by decide) nine_paid_check hr x p part hη hu hScale

end LeanGoldbach.CubeRoot31MarkRow
