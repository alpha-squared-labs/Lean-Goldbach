/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part07.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 42. -/

namespace LeanGoldbach.CubeRootNinePolytopePart07

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 42, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 47667200000000000000000), (mkRat (-3) 16683520000000000000000), (mkRat 3 17561600000000000000000), (mkRat 9 47667200000000000000000), (mkRat (-27) 108442880000000000000000), (mkRat 27 91320320000000000000000), (mkRat 3 15491840000000000000000), (mkRat (-3) 16307200000000000000000), (mkRat (-9) 32614400000000000000000), (mkRat 9 40768000000000000000000), (mkRat 27 77459200000000000000000), (mkRat (-9) 30983680000000000000000), (mkRat 27 77459200000000000000000), (mkRat 3 8341760000000000000000), (mkRat (-3) 7024640000000000000000), (mkRat (-3) 5958400000000000000000)]
/-- Every simplex in group 4 of 9-atom row 42 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 7759752000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 42 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7759752000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 42 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 108919252735302898689110005283936260180317735639940086351507918032165896045708678577552552830807 271223344698786604401974862991203581017508003345353262339668546189664432500390701753192041362723429232640000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 7759752000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart07
