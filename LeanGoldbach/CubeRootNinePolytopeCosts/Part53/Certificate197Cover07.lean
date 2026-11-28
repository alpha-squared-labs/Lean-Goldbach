/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part53.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

namespace LeanGoldbach.CubeRootNinePolytopePart53

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
/-- The simplices for row 197 cover branch 7 under its inherited cell and cut inequalities. -/ theorem certificate197Cover07_checked : certificate197Cover07.check certificate197.simplices ((((certificate197.constraints.map fun c i => (c.coefficient certificate197.row i : ℚ) - (c.rhsUnits certificate197.row : ℚ)/200) ++ [fun i => -certificate197Cut01 i]) ++ [fun i => -certificate197Cut03 i]) ++ [fun i => -certificate197Cut05 i]) = true := by
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart53
