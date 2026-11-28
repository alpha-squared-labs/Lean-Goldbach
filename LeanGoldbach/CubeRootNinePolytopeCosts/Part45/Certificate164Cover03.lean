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
/-- The simplices for row 164 cover branch 3 under its inherited cell and cut inequalities. -/ theorem certificate164Cover03_checked : certificate164Cover03.check certificate164.simplices ((certificate164.constraints.map fun c i => (c.coefficient certificate164.row i : ℚ) - (c.rhsUnits certificate164.row : ℚ)/200) ++ [fun i => -certificate164Cut01 i]) = true := by
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart45
