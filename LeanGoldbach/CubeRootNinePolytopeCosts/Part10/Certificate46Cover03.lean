/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part10.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

namespace LeanGoldbach.CubeRootNinePolytopePart10

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
/-- The simplices for row 46 cover branch 3 under its inherited cell and cut inequalities. -/ theorem certificate46Cover03_checked : certificate46Cover03.check certificate46.simplices ((certificate46.constraints.map fun c i => (c.coefficient certificate46.row i : ℚ) - (c.rhsUnits certificate46.row : ℚ)/200) ++ [fun i => -certificate46Cut01 i]) = true := by
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart10
