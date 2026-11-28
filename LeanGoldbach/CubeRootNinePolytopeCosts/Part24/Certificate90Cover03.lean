/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part24.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

namespace LeanGoldbach.CubeRootNinePolytopePart24

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
/-- The simplices for row 90 cover branch 3 under its inherited cell and cut inequalities. -/ theorem certificate90Cover03_checked : certificate90Cover03.check certificate90.simplices ((certificate90.constraints.map fun c i => (c.coefficient certificate90.row i : ℚ) - (c.rhsUnits certificate90.row : ℚ)/200) ++ [fun i => -certificate90Cut01 i]) = true := by
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart24
