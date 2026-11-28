/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part47.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

namespace LeanGoldbach.CubeRootNinePolytopePart47

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
/-- The simplices for row 168 cover branch 2 under its inherited cell and cut inequalities. -/ theorem certificate168Cover02_checked : certificate168Cover02.check certificate168.simplices ((certificate168.constraints.map fun c i => (c.coefficient certificate168.row i : ℚ) - (c.rhsUnits certificate168.row : ℚ)/200) ++ [certificate168Cut01]) = true := by
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart47
