/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part45.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

namespace LeanGoldbach.CubeRootNinePolytopePart45

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
/-- The simplices for row 164 cover branch 2 under its inherited cell and cut inequalities. -/ theorem certificate164Cover02_checked : certificate164Cover02.check certificate164.simplices ((certificate164.constraints.map fun c i => (c.coefficient certificate164.row i : ℚ) - (c.rhsUnits certificate164.row : ℚ)/200) ++ [certificate164Cut01]) = true := by
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart45
