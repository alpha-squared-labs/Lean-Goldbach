/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part16.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 67. -/

namespace LeanGoldbach.CubeRootNinePolytopePart16

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 67, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 5984000000000000000000), (mkRat 1 5440000000000000000000), (mkRat 3 16456000000000000000000), (mkRat (-1) 4488000000000000000000), (mkRat (-3) 13600000000000000000000), (mkRat 1 4080000000000000000000), (mkRat (-9) 65824000000000000000000), (mkRat 1 5984000000000000000000), (mkRat (-1) 7616000000000000000000), (mkRat 3 17000000000000000000000), (mkRat (-1) 5100000000000000000000), (mkRat 1 7140000000000000000000), (mkRat 9 30976000000000000000000), (mkRat (-1) 2816000000000000000000), (mkRat 1 3584000000000000000000), (mkRat (-1) 1344000000000000000000)]
/-- Every simplex in group 4 of 9-atom row 67 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 2450448000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 67 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 2450448000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 67 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 44580526401553979083583015770742780031514700387716307940829210183499964824916531884005696617295655172840712301 90565259146852983066712812840956909349035106776985924991561467710552233482659010637069173220190883142995327238468608000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 2450448000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart16
