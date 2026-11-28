/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part50.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

namespace LeanGoldbach.CubeRootNinePolytopePart50

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
/-- The simplices for row 192 cover branch 4 under its inherited cell and cut inequalities. -/ theorem certificate192Cover04_checked : certificate192Cover04.check certificate192.simplices (((certificate192.constraints.map fun c i => (c.coefficient certificate192.row i : ℚ) - (c.rhsUnits certificate192.row : ℚ)/200) ++ [certificate192Cut01]) ++ [fun i => -certificate192Cut02 i]) = true := by
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart50
