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
/-- The simplices for row 167 cover branch 2 under its inherited cell and cut inequalities. -/ theorem certificate167Cover02_checked : certificate167Cover02.check certificate167.simplices ((certificate167.constraints.map fun c i => (c.coefficient certificate167.row i : ℚ) - (c.rhsUnits certificate167.row : ℚ)/200) ++ [certificate167Cut01]) = true := by
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart46
