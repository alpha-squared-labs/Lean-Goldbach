/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part05.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

namespace LeanGoldbach.CubeRootNinePolytopePart05

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
/-- The simplices for row 38 cover branch 4 under its inherited cell and cut inequalities. -/ theorem certificate38Cover04_checked : certificate38Cover04.check certificate38.simplices (((certificate38.constraints.map fun c i => (c.coefficient certificate38.row i : ℚ) - (c.rhsUnits certificate38.row : ℚ)/200) ++ [certificate38Cut01]) ++ [fun i => -certificate38Cut02 i]) = true := by
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart05
