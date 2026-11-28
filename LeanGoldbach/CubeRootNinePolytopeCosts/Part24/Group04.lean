/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part24.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 91. -/

namespace LeanGoldbach.CubeRootNinePolytopePart24

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 91, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-815730721) 962993848320000000000000000), (mkRat 815730721 825423298560000000000000000), (mkRat (-62748517) 106999316480000000000000000), (mkRat 62748517 122284933120000000000000000), (mkRat (-815730721) 1467419197440000000000000000), (mkRat (-815730721) 825423298560000000000000000), (mkRat 62748517 68785274880000000000000000), (mkRat (-62748517) 120374231040000000000000000), (mkRat (-62748517) 183427399680000000000000000), (mkRat 4826809 11464212480000000000000000), (mkRat (-4826809) 13374914560000000000000000), (mkRat 815730721 943340912640000000000000000), (mkRat (-62748517) 78611742720000000000000000), (mkRat 62748517 137570549760000000000000000), (mkRat 815730721 762996326400000000000000000), (mkRat (-815730721) 832359628800000000000000000)]
/-- Every simplex in group 4 of 9-atom row 91 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 7351344000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 91 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7351344000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 91 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 86661611743411266899556711805668775556705697140150004770302572895186947567714257944698540493518562617701743019552708823667 119175169639429445022659096462116191772121688035266834103829932112065775614089454095707151072602376544666238956661169193401442107392000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 7351344000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart24
