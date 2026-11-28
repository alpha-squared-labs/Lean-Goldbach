/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part26.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 93. -/

namespace LeanGoldbach.CubeRootNinePolytopePart26

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 93, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 3057600000000000000000), (mkRat (-3) 9682400000000000000000), (mkRat (-1) 8832000000000000000000), (mkRat 1 7680000000000000000000), (mkRat (-1) 7680000000000000000000), (mkRat 1 9600000000000000000000), (mkRat 1 4468800000000000000000), (mkRat 1 3724000000000000000000), (mkRat 1 3920000000000000000000), (mkRat (-1) 5600000000000000000000), (mkRat 1 9600000000000000000000), (mkRat 1 3165400000000000000000), (mkRat (-1) 2826250000000000000000), (mkRat (-1) 3570000000000000000000), (mkRat 1 4200000000000000000000), (mkRat 1 2327500000000000000000)]
/-- Every simplex in group 6 of 9-atom row 93 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 5354228880000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 93 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 5354228880000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 93 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 12070711016023725823461594388212467296028825183079034327364819343759269358666155276782228800651065189499597213860912528078059828456834099836843543947 43296674426699835611142471923685171983532065265449231805198332953822174699427555626715049663726244642266786071700932303743107999932057770826624592807800394240000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 5354228880000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart26
