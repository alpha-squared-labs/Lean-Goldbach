/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part29.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

namespace LeanGoldbach.CubeRootNinePolytopePart29

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
/-- The simplices for row 97 cover branch 3 under its inherited cell and cut inequalities. -/ theorem certificate97Cover03_checked : certificate97Cover03.check certificate97.simplices ((certificate97.constraints.map fun c i => (c.coefficient certificate97.row i : ℚ) - (c.rhsUnits certificate97.row : ℚ)/200) ++ [fun i => -certificate97Cut01 i]) = true := by
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart29
