/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part54.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

namespace LeanGoldbach.CubeRootNinePolytopePart54

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
/-- The simplices for row 198 cover branch 2 under its inherited cell and cut inequalities. -/ theorem certificate198Cover02_checked : certificate198Cover02.check certificate198.simplices ((certificate198.constraints.map fun c i => (c.coefficient certificate198.row i : ℚ) - (c.rhsUnits certificate198.row : ℚ)/200) ++ [certificate198Cut01]) = true := by
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart54
