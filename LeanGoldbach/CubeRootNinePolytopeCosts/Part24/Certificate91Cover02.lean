/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part24.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

namespace LeanGoldbach.CubeRootNinePolytopePart24

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
/-- The simplices for row 91 cover branch 2 under its inherited cell and cut inequalities. -/ theorem certificate91Cover02_checked : certificate91Cover02.check certificate91.simplices ((certificate91.constraints.map fun c i => (c.coefficient certificate91.row i : ℚ) - (c.rhsUnits certificate91.row : ℚ)/200) ++ [certificate91Cut01]) = true := by
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart24
