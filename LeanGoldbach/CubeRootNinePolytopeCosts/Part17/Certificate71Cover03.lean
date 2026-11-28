/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part17.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

namespace LeanGoldbach.CubeRootNinePolytopePart17

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
/-- The simplices for row 71 cover branch 3 under its inherited cell and cut inequalities. -/ theorem certificate71Cover03_checked : certificate71Cover03.check certificate71.simplices ((certificate71.constraints.map fun c i => (c.coefficient certificate71.row i : ℚ) - (c.rhsUnits certificate71.row : ℚ)/200) ++ [fun i => -certificate71Cut01 i]) = true := by
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart17
