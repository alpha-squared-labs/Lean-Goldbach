/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part05.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 38. -/

namespace LeanGoldbach.CubeRootNinePolytopePart05

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 38, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 9 273581000000000000000000), (mkRat (-3) 78166000000000000000000), (mkRat (-9) 460768000000000000000000), (mkRat 9 329120000000000000000000), (mkRat 3 57596000000000000000000), (mkRat (-9) 287980000000000000000000), (mkRat (-27) 629236300000000000000000), (mkRat 9 179781800000000000000000), (mkRat (-9) 208168400000000000000000), (mkRat (-9) 184307200000000000000000), (mkRat 27 921536000000000000000000), (mkRat 9 144812800000000000000000), (mkRat (-9) 112651000000000000000000), (mkRat 3 32186000000000000000000), (mkRat 9 189728000000000000000000), (mkRat (-9) 135520000000000000000000)]
/-- Every simplex in group 1 of 9-atom row 38 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 38 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 38 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 15229680027563486783995439947202590522752591982162183852011785811486695048470073652754882126699366792443437608984884161971852056098510492193490249 129916385260205902464815090216338797733914794593185533266212324293758696945839453068769818719426881150332104298989627666539726571655395351059934162235564880000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart05
