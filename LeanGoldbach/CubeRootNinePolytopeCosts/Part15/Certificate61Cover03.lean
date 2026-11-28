/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part15.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

namespace LeanGoldbach.CubeRootNinePolytopePart15

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
/-- The simplices for row 61 cover branch 3 under its inherited cell and cut inequalities. -/ theorem certificate61Cover03_checked : certificate61Cover03.check certificate61.simplices ((certificate61.constraints.map fun c i => (c.coefficient certificate61.row i : ℚ) - (c.rhsUnits certificate61.row : ℚ)/200) ++ [fun i => -certificate61Cut01 i]) = true := by
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart15
