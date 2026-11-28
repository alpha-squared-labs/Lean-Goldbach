/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part39.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

namespace LeanGoldbach.CubeRootNinePolytopePart39

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
/-- The simplices for row 132 cover branch 4 under its inherited cell and cut inequalities. -/ theorem certificate132Cover04_checked : certificate132Cover04.check certificate132.simplices (((certificate132.constraints.map fun c i => (c.coefficient certificate132.row i : ℚ) - (c.rhsUnits certificate132.row : ℚ)/200) ++ [certificate132Cut01]) ++ [fun i => -certificate132Cut02 i]) = true := by
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart39
