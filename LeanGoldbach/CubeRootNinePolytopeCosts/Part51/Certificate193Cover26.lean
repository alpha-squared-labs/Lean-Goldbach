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
/-- The simplices for row 193 cover branch 26 under its inherited cell and cut inequalities. -/ theorem certificate193Cover26_checked : certificate193Cover26.check certificate193.simplices ((((((certificate193.constraints.map fun c i => (c.coefficient certificate193.row i : ℚ) - (c.rhsUnits certificate193.row : ℚ)/200) ++ [fun i => -certificate193Cut01 i]) ++ [certificate193Cut15]) ++ [fun i => -certificate193Cut16 i]) ++ [fun i => -certificate193Cut20 i]) ++ [fun i => -certificate193Cut24 i]) = true := by
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart51
