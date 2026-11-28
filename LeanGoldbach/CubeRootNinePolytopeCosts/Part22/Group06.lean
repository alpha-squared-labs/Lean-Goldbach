/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part22.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 86. -/

namespace LeanGoldbach.CubeRootNinePolytopePart22

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 86, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 1164800000000000000000), (mkRat 1 1523200000000000000000), (mkRat (-27) 66150400000000000000000), (mkRat (-9) 14470400000000000000000), (mkRat 3 3481600000000000000000), (mkRat (-3) 3584000000000000000000), (mkRat 3 3046400000000000000000), (mkRat 3 2912000000000000000000), (mkRat 3 4096000000000000000000), (mkRat 9 13926400000000000000000), (mkRat 27 35840000000000000000000), (mkRat (-27) 30464000000000000000000), (mkRat (-27) 29120000000000000000000), (mkRat 9 6809600000000000000000), (mkRat (-9) 9318400000000000000000), (mkRat (-27) 23296000000000000000000)]
/-- Every simplex in group 6 of 9-atom row 86 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 16224936000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 86 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 16224936000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 86 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 99315347874733328482383129175317905119926112835844859148064612947278329621420279668512312481449021757611069892749 109787316551743950439096612029828786910138746261171922477689818934236976337375680258298338014849028872481673994506752000000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 16224936000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart22
