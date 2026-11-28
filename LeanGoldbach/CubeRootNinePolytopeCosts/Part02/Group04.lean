/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part02.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 31. -/

namespace LeanGoldbach.CubeRootNinePolytopePart02

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 31, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 9 9900800000000000000000), (mkRat (-9) 10662400000000000000000), (mkRat (-3) 3960320000000000000000), (mkRat 3 4874240000000000000000), (mkRat 9 13861120000000000000000), (mkRat (-9) 15841280000000000000000), (mkRat (-81) 79206400000000000000000), (mkRat 81 85299200000000000000000), (mkRat 81 87127040000000000000000), (mkRat 27 39603200000000000000000), (mkRat (-27) 48742400000000000000000), (mkRat (-81) 108908800000000000000000), (mkRat 9 11315200000000000000000), (mkRat (-9) 12185600000000000000000), (mkRat (-9) 12446720000000000000000), (mkRat 3 6223360000000000000000)]
/-- Every simplex in group 4 of 9-atom row 31 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 31 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 31 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 202845345404572890234740628363084715901960581704500442813355983268673740651166352448633695766368142728969232163 146005038259167395812310588893609345884052611933002894216925932770556386011304166573858076734363886947680751771566080000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart02
