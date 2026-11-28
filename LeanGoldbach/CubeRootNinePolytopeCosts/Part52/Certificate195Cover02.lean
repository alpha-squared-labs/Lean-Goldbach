/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part52.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

namespace LeanGoldbach.CubeRootNinePolytopePart52

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
/-- The simplices for row 195 cover branch 2 under its inherited cell and cut inequalities. -/ theorem certificate195Cover02_checked : certificate195Cover02.check certificate195.simplices ((certificate195.constraints.map fun c i => (c.coefficient certificate195.row i : ℚ) - (c.rhsUnits certificate195.row : ℚ)/200) ++ [certificate195Cut01]) = true := by
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart52
