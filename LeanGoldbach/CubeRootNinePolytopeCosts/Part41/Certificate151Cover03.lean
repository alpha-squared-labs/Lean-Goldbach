/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part41.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

namespace LeanGoldbach.CubeRootNinePolytopePart41

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
/-- The simplices for row 151 cover branch 3 under its inherited cell and cut inequalities. -/ theorem certificate151Cover03_checked : certificate151Cover03.check certificate151.simplices ((certificate151.constraints.map fun c i => (c.coefficient certificate151.row i : ℚ) - (c.rhsUnits certificate151.row : ℚ)/200) ++ [fun i => -certificate151Cut01 i]) = true := by
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart41
