/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part50.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 192. -/

namespace LeanGoldbach.CubeRootNinePolytopePart50

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 192, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 28904325120000000000000000000), (mkRat 815730721 50582568960000000000000000000), (mkRat (-815730721) 28904325120000000000000000000), (mkRat 815730721 12132679680000000000000000000), (mkRat 815730721 12846366720000000000000000000), (mkRat (-815730721) 12846366720000000000000000000), (mkRat 815730721 22481141760000000000000000000), (mkRat 815730721 19269550080000000000000000000), (mkRat (-815730721) 26977370112000000000000000000), (mkRat (-815730721) 4853071872000000000000000000), (mkRat (-815730721) 5138546688000000000000000000), (mkRat (-815730721) 5994971136000000000000000000), (mkRat 815730721 22930764595200000000000000000), (mkRat (-815730721) 15287176396800000000000000000), (mkRat 815730721 13488685056000000000000000000), (mkRat (-62748517) 208158720000000000000000000)]
/-- Every simplex in group 1 of 9-atom row 192 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 2450448000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 192 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 2450448000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 192 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 25594649670753248609685771281621687107478918068967250585241743838233156332022977263199741534867807739973275712626589717924827269881080013 629916723584378565793820051991936258069764584380154916147421530458182784766121441900039001336239737641127904021382210322268052742355505932926976000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 2450448000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart50
