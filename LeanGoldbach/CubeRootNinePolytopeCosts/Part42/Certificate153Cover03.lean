/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part42.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

namespace LeanGoldbach.CubeRootNinePolytopePart42

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
/-- The simplices for row 153 cover branch 3 under its inherited cell and cut inequalities. -/ theorem certificate153Cover03_checked : certificate153Cover03.check certificate153.simplices ((certificate153.constraints.map fun c i => (c.coefficient certificate153.row i : ℚ) - (c.rhsUnits certificate153.row : ℚ)/200) ++ [fun i => -certificate153Cut01 i]) = true := by
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart42
