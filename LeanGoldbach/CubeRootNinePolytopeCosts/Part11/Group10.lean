/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part11.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 47. -/

namespace LeanGoldbach.CubeRootNinePolytopePart11

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 10 of 9-atom row 47, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 243 762675200000000000000000), (mkRat (-243) 544768000000000000000000), (mkRat 2187 7626752000000000000000000), (mkRat (-243) 953344000000000000000000), (mkRat (-243) 885248000000000000000000), (mkRat 243 652288000000000000000000), (mkRat (-2187) 6196736000000000000000000), (mkRat (-2187) 8028160000000000000000000), (mkRat 2187 5734400000000000000000000), (mkRat 243 401408000000000000000000), (mkRat (-243) 358400000000000000000000), (mkRat (-243) 953344000000000000000000), (mkRat 243 680960000000000000000000), (mkRat (-2187) 9533440000000000000000000), (mkRat 243 1191680000000000000000000), (mkRat 2187 4766720000000000000000000)]
/-- Every simplex in group 10 of 9-atom row 47 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup10.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 10 of 9-atom row 47 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup10.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 10 of 9-atom row 47 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup10_valid_and_cost :
    simplexGroup10.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup10.map (·.upper)).sum = (mkRat 1724372026337731128103636645120126753330162190880658246021357656190771933170818111923378648471636962553 2302177906817357532932567013364779450140315399885179751439209068066087835401447307963306903996865638397061447680000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup10 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart11
