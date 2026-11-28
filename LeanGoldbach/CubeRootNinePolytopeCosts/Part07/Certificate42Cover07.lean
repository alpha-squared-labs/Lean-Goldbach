/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part07.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

namespace LeanGoldbach.CubeRootNinePolytopePart07

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
/-- The simplices for row 42 cover branch 7 under its inherited cell and cut inequalities. -/ theorem certificate42Cover07_checked : certificate42Cover07.check certificate42.simplices (((certificate42.constraints.map fun c i => (c.coefficient certificate42.row i : ℚ) - (c.rhsUnits certificate42.row : ℚ)/200) ++ [fun i => -certificate42Cut01 i]) ++ [fun i => -certificate42Cut05 i]) = true := by
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart07
