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
/-- The simplices for row 167 cover branch 3 under its inherited cell and cut inequalities. -/ theorem certificate167Cover03_checked : certificate167Cover03.check certificate167.simplices ((certificate167.constraints.map fun c i => (c.coefficient certificate167.row i : ℚ) - (c.rhsUnits certificate167.row : ℚ)/200) ++ [fun i => -certificate167Cut01 i]) = true := by
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart46
