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
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 132, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 7206076416000000000000000000), (mkRat (-815730721) 5147197440000000000000000000), (mkRat 815730721 3269984256000000000000000000), (mkRat (-815730721) 5722472448000000000000000000), (mkRat (-815730721) 8254232985600000000000000000), (mkRat 815730721 9171369984000000000000000000), (mkRat 815730721 7283146752000000000000000000), (mkRat 815730721 6550978560000000000000000000), (mkRat (-815730721) 2675441664000000000000000000), (mkRat 815730721 4682022912000000000000000000), (mkRat (-815730721) 4682022912000000000000000000), (mkRat 815730721 6485468774400000000000000000), (mkRat (-815730721) 7206076416000000000000000000), (mkRat 815730721 4662755328000000000000000000), (mkRat 815730721 3330539520000000000000000000), (mkRat (-815730721) 5147197440000000000000000000)]
/-- Every simplex in group 3 of 9-atom row 132 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 2450448000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 132 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 2450448000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 132 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 8739709017121916676451448809328754482755739350981272994853447364530217768100940309446236638587934963746403862746891262609248702608557708419487860561 69797316542851013027854566392763132696967047721675120932830162705417644951064910150828628351209107950455055659933744301642217164441537046980701217886306304000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 2450448000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart39
