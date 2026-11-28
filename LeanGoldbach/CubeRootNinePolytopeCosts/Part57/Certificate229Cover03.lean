/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part57.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

namespace LeanGoldbach.CubeRootNinePolytopePart57

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
/-- The simplices for row 229 cover branch 3 under its inherited cell and cut inequalities. -/ theorem certificate229Cover03_checked : certificate229Cover03.check certificate229.simplices ((certificate229.constraints.map fun c i => (c.coefficient certificate229.row i : ℚ) - (c.rhsUnits certificate229.row : ℚ)/200) ++ [fun i => -certificate229Cut01 i]) = true := by
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart57
