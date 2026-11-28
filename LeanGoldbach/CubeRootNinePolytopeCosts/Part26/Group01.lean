/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part26.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 93. -/

namespace LeanGoldbach.CubeRootNinePolytopePart26

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 93, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 7654400000000000000000), (mkRat (-1) 3952000000000000000000), (mkRat 1 2392000000000000000000), (mkRat 1 5740800000000000000000), (mkRat (-3) 19136000000000000000000), (mkRat 9 27664000000000000000000), (mkRat (-9) 29120000000000000000000), (mkRat (-1) 2392000000000000000000), (mkRat 1 2080000000000000000000), (mkRat (-9) 14896000000000000000000), (mkRat 9 15680000000000000000000), (mkRat (-9) 22400000000000000000000), (mkRat 9 15491840000000000000000), (mkRat (-1) 2213120000000000000000), (mkRat (-1) 4416000000000000000000), (mkRat 1 3840000000000000000000)]
/-- Every simplex in group 1 of 9-atom row 93 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 5354228880000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 93 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 5354228880000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 93 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 13419784182885636237752857958931930311368591975197395735678869895059665861492588913155938696018927413485737859872291934850150698083141 31848818778680302160941488909697233524119996556689284601225061555750510265270174519095096027357939817176084528890054859089358085411614458636800000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 5354228880000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart26
