/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part22.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

namespace LeanGoldbach.CubeRootNinePolytopePart22

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
/-- The simplices for row 85 cover branch 5 under its inherited cell and cut inequalities. -/ theorem certificate85Cover05_checked : certificate85Cover05.check certificate85.simplices (((certificate85.constraints.map fun c i => (c.coefficient certificate85.row i : ℚ) - (c.rhsUnits certificate85.row : ℚ)/200) ++ [fun i => -certificate85Cut01 i]) ++ [fun i => -certificate85Cut03 i]) = true := by
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart22
