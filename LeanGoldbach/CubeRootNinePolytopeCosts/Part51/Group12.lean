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
/-- Oriented projected determinants of the simplices in group 12 of 9-atom row 193, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 22978560000000000000000), (mkRat 1 24371200000000000000000), (mkRat (-1) 10299520000000000000000), (mkRat 1 11770880000000000000000), (mkRat 1 11235840000000000000000), (mkRat 1 13643520000000000000000), (mkRat (-1) 14981120000000000000000), (mkRat (-1) 15917440000000000000000), (mkRat (-1) 14361600000000000000000), (mkRat 1 11827200000000000000000), (mkRat 1 10531840000000000000000), (mkRat 9 205990400000000000000000), (mkRat (-9) 235417600000000000000000), (mkRat (-9) 210636800000000000000000), (mkRat (-9) 66946880000000000000000), (mkRat 9 76510720000000000000000)]
/-- Every simplex in group 12 of 9-atom row 193 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup12.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 12 of 9-atom row 193 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup12.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 12 of 9-atom row 193 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup12_valid_and_cost :
    simplexGroup12.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup12.map (·.upper)).sum = (mkRat 1077867414728600008429733373320932220548641110881179609639060195003831589968107888445832869267780950828869869174610490749283 24419317189869046214036502882471794746289499323112749211926888570223568198419508655289615811466163099757426033542595002639925898650022400000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup12 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart51
