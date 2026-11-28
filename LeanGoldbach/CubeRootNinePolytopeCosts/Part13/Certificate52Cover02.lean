/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part13.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

namespace LeanGoldbach.CubeRootNinePolytopePart13

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
/-- The simplices for row 52 cover branch 2 under its inherited cell and cut inequalities. -/ theorem certificate52Cover02_checked : certificate52Cover02.check certificate52.simplices ((certificate52.constraints.map fun c i => (c.coefficient certificate52.row i : ℚ) - (c.rhsUnits certificate52.row : ℚ)/200) ++ [certificate52Cut01]) = true := by
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart13
