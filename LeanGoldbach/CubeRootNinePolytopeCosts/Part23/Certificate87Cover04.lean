/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part23.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

namespace LeanGoldbach.CubeRootNinePolytopePart23

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
/-- The simplices for row 87 cover branch 4 under its inherited cell and cut inequalities. -/ theorem certificate87Cover04_checked : certificate87Cover04.check certificate87.simplices (((certificate87.constraints.map fun c i => (c.coefficient certificate87.row i : ℚ) - (c.rhsUnits certificate87.row : ℚ)/200) ++ [certificate87Cut01]) ++ [fun i => -certificate87Cut02 i]) = true := by
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart23
