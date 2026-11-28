/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 193. -/

namespace LeanGoldbach.CubeRootNinePolytopePart51

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 193, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 4065600000000000000000), (mkRat 1 4065600000000000000000), (mkRat (-1) 10929600000000000000000), (mkRat 1 9439200000000000000000), (mkRat 1 20644800000000000000000), (mkRat (-1) 14361600000000000000000), (mkRat 1 7603200000000000000000), (mkRat (-1) 9676800000000000000000), (mkRat (-1) 15139520000000000000000), (mkRat 1 10531840000000000000000), (mkRat 1 9472320000000000000000), (mkRat (-1) 8180640000000000000000), (mkRat (-1) 15787200000000000000000), (mkRat 1 13358400000000000000000), (mkRat 1 9363200000000000000000), (mkRat (-1) 10700800000000000000000)]
/-- Every simplex in group 5 of 9-atom row 193 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 193 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 193 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 4039547285451615116979185492359965731271168012461761878866142526668254280885418273847781009617826457926591092770664716790252955153546599173891914757 61936293283566357856855143618672525484094399843640658843967052449170778976657434639301642632990727716964095244530692791406964795423650485575908802197815585792000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart51
