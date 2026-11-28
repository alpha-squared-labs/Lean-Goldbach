/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part46.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

namespace LeanGoldbach.CubeRootNinePolytopePart46

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
/-- The simplices for row 166 cover branch 3 under its inherited cell and cut inequalities. -/ theorem certificate166Cover03_checked : certificate166Cover03.check certificate166.simplices ((certificate166.constraints.map fun c i => (c.coefficient certificate166.row i : ℚ) - (c.rhsUnits certificate166.row : ℚ)/200) ++ [fun i => -certificate166Cut01 i]) = true := by
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart46
