/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part33.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 106. -/

namespace LeanGoldbach.CubeRootNinePolytopePart33

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 5 of 9-atom row 106, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 92461824000000000), (mkRat 1 80133580800000000), (mkRat (-1) 53422387200000000), (mkRat 1 53422387200000000), (mkRat (-1) 33710040000000000), (mkRat 1 26968032000000000), (mkRat 1 26486460000000000), (mkRat (-1) 21189168000000000), (mkRat 1 21189168000000000), (mkRat 1 62326118400000000), (mkRat 1 66221500800000000), (mkRat 1 38204712000000000), (mkRat (-1) 24720696000000000), (mkRat 1 142459699200000000), (mkRat 1 24720696000000000), (mkRat (-1) 37081044000000000)]
/-- Every simplex in group 5 of 9-atom row 106 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup05.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 5 of 9-atom row 106 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup05.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 5 of 9-atom row 106 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup05_valid_and_cost :
    simplexGroup05.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup05.map (·.upper)).sum = (mkRat 444538788841727106668750762424114197907254318630118570553574046654921992973059413785813617287765933197678125 19727226091280692285273643830116542438100702470026851292996709583945445343062756585997183477214777080055678270837634752) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup05 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart33
