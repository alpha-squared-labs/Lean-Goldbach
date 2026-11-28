/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part39.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 132. -/

namespace LeanGoldbach.CubeRootNinePolytopePart39

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 132, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 815730721 3497066496000000000000000000), (mkRat 815730721 5722472448000000000000000000), (mkRat 815730721 3269984256000000000000000000), (mkRat 815730721 5828444160000000000000000000), (mkRat (-815730721) 8742666240000000000000000000), (mkRat 815730721 5828444160000000000000000000), (mkRat 815730721 6782189568000000000000000000), (mkRat (-815730721) 10173284352000000000000000000), (mkRat (-815730721) 6782189568000000000000000000), (mkRat (-815730721) 10376750039040000000000000000), (mkRat 815730721 11529722265600000000000000000), (mkRat 815730721 8235515904000000000000000000), (mkRat (-815730721) 5231974809600000000000000000), (mkRat 815730721 9155955916800000000000000000), (mkRat 815730721 13206772776960000000000000000), (mkRat (-815730721) 14674191974400000000000000000)]
/-- Every simplex in group 4 of 9-atom row 132 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 2450448000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 132 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 2450448000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 132 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 73255208167472660054696901790079330806835823153570200479360284870863716808002415670680629129181549797467727659538939399738778311454759822308111 768981718875823797922093608089986343372589341731704779120916439572665822306616210562384348129558906229870773664096859199819075701241214184064551380582400000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 2450448000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart39
