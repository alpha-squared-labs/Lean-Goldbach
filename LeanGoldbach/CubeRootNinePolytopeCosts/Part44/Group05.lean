/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part44.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 158. -/

namespace LeanGoldbach.CubeRootNinePolytopePart44

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 158, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 30257500000000000000000), (mkRat 1 33442500000000000000000), (mkRat (-9) 101761660000000000000000), (mkRat (-3) 54794740000000000000000), (mkRat 1 11911900000000000000000), (mkRat (-3) 39139100000000000000000), (mkRat 9 110610500000000000000000), (mkRat 9 195695500000000000000000), (mkRat 1 29008980000000000000000), (mkRat (-1) 31531500000000000000000), (mkRat (-1) 17957940000000000000000), (mkRat 1 13273260000000000000000), (mkRat (-1) 22522500000000000000000), (mkRat 1 15315300000000000000000), (mkRat 3 64757420000000000000000), (mkRat (-3) 70388500000000000000000)]
/-- Every simplex in group 5 of 9-atom row 158 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 334639305000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 158 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 334639305000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 158 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 207843133333098467728525828922106070799949809961484388564679357369196849647725177887469604865529937368204534963923746039245476182314603979713660974284581377 6647194953782834497241764046801071039305918114676093257425642152365001645298651581063815559630866520053288049839702672925579101265733880799184748497455148198908500000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 334639305000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart44
