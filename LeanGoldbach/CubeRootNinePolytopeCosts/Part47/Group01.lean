/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part47.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 168. -/

namespace LeanGoldbach.CubeRootNinePolytopePart47

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 168, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 89850222000000000), (mkRat 1 166864698000000000), (mkRat (-1) 138859434000000000), (mkRat 1 376904178000000000), (mkRat 1 94841901000000000), (mkRat 1 189683802000000000), (mkRat (-1) 169717086000000000), (mkRat 1 64470451500000000), (mkRat (-1) 174991225500000000), (mkRat 1 78797218500000000), (mkRat (-1) 157594437000000000), (mkRat 1 272208573000000000), (mkRat (-1) 128940903000000000), (mkRat 1 144110421000000000), (mkRat 1 136525662000000000), (mkRat (-1) 199537506000000000)]
/-- Every simplex in group 1 of 9-atom row 168 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 3212537328000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 168 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 3212537328000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 168 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 259746765696430217402336704166675327826263878971302516123701728309670691802311890327035949603817241501180166192118144343641520473299079064062500 74347466968517434885846915274624939716900190041400067213503310291002690704581134492763741921299313079544352300206612593359645447937464318886481213165015799) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 3212537328000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart47
