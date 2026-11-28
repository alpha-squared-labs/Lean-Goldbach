/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part41.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 151. -/

namespace LeanGoldbach.CubeRootNinePolytopePart41

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 7 of 9-atom row 151, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 15241052160000000000000000000), (mkRat 815730721 9625927680000000000000000000), (mkRat (-62748517) 462422016000000000000000000), (mkRat 815730721 4855431168000000000000000000), (mkRat (-62748517) 317915136000000000000000000), (mkRat (-62748517) 204374016000000000000000000), (mkRat 815730721 1486356480000000000000000000), (mkRat (-62748517) 99090432000000000000000000), (mkRat 815730721 1651507200000000000000000000), (mkRat 815730721 3922329600000000000000000000), (mkRat 815730721 11206656000000000000000000000), (mkRat (-62748517) 176160768000000000000000000), (mkRat 62748517 169554739200000000000000000), (mkRat (-62748517) 246625075200000000000000000), (mkRat 62748517 108999475200000000000000000), (mkRat 62748517 431593881600000000000000000)]
/-- Every simplex in group 7 of 9-atom row 151 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup07.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 7 of 9-atom row 151 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup07.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 7 of 9-atom row 151 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup07_valid_and_cost :
    simplexGroup07.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup07.map (·.upper)).sum = (mkRat 10317052481681778782167281842942075762239355402304595852711181640194745999803378617331575298836012098658544890899944877430742646232695619995313448656058543546021067721970843 65345239948125695048300731503731757023625445561056955091401145657869485604361266622861843770636272835681473232068975505146455508853220519806396033056351288035179764646536674279424000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup07 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart41
