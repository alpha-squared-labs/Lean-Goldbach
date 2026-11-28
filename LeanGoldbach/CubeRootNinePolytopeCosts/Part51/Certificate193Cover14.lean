/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

namespace LeanGoldbach.CubeRootNinePolytopePart51

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
/-- The simplices for row 193 cover branch 14 under its inherited cell and cut inequalities. -/ theorem certificate193Cover14_checked : certificate193Cover14.check certificate193.simplices (((((certificate193.constraints.map fun c i => (c.coefficient certificate193.row i : ℚ) - (c.rhsUnits certificate193.row : ℚ)/200) ++ [certificate193Cut01]) ++ [fun i => -certificate193Cut02 i]) ++ [fun i => -certificate193Cut08 i]) ++ [fun i => -certificate193Cut12 i]) = true := by
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart51
