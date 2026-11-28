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
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 31, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 9 15558400000000000000000), (mkRat (-3) 7779200000000000000000), (mkRat (-3) 7168000000000000000000), (mkRat (-3) 6272000000000000000000), (mkRat 27 57075200000000000000000), (mkRat (-27) 54221440000000000000000), (mkRat (-243) 456601600000000000000000), (mkRat 243 521830400000000000000000), (mkRat 27 74197760000000000000000), (mkRat (-27) 50348480000000000000000), (mkRat (-27) 57075200000000000000000), (mkRat 243 456601600000000000000000), (mkRat (-27) 74547200000000000000000), (mkRat (-27) 65228800000000000000000), (mkRat (-3) 12587120000000000000000), (mkRat 3 13249600000000000000000)]
/-- Every simplex in group 6 of 9-atom row 31 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 31 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 31 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 12869735446853529045842635784682284570212754412712359184335754824985755195337663067058670370990957613873287305868166079157970820937 16062538349081217676350389597035431225096870924091822494820924630554354221653159457617151756120355473771207908662582804448029794701486080000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart02
