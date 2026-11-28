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
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 132, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 815730721 6103970611200000000000000000), (mkRat (-815730721) 10376750039040000000000000000), (mkRat 815730721 11529722265600000000000000000), (mkRat (-815730721) 7460408524800000000000000000), (mkRat (-815730721) 5328863232000000000000000000), (mkRat 815730721 8235515904000000000000000000), (mkRat (-815730721) 5595306393600000000000000000), (mkRat (-815730721) 9155955916800000000000000000), (mkRat (-815730721) 5231974809600000000000000000), (mkRat (-815730721) 9325510656000000000000000000), (mkRat 815730721 13988265984000000000000000000), (mkRat (-815730721) 9325510656000000000000000000), (mkRat (-815730721) 4238868480000000000000000000), (mkRat 815730721 6358302720000000000000000000), (mkRat 815730721 4238868480000000000000000000), (mkRat 815730721 6485468774400000000000000000)]
/-- Every simplex in group 2 of 9-atom row 132 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 2450448000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 132 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 2450448000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 132 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 201826332526974410193985786988475279818073907782892458616240816740609800231919532964108836377991435596723463824552971084475982036586240569999 2150962090740881100403437004636282266391488664546262078246469224442231021884100363103791124305004986325447990838320458158693581327153011525507927244800000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 2450448000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart39
