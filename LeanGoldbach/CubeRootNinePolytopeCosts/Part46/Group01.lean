/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part46.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 166. -/

namespace LeanGoldbach.CubeRootNinePolytopePart46

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 1 of 9-atom row 166, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 28235760000000000), (mkRat 1 65883440000000000), (mkRat (-1) 72471784000000000), (mkRat 1 57977427200000000), (mkRat (-1) 52706752000000000), (mkRat 1 45177216000000000), (mkRat 1 107672364800000000), (mkRat 1 127860933200000000), (mkRat (-1) 117460761600000000), (mkRat 1 174355818000000000), (mkRat 1 67295228000000000), (mkRat (-1) 97883968000000000), (mkRat 1 83900544000000000), (mkRat (-1) 113884232000000000), (mkRat 1 91107385600000000), (mkRat 1 74024750800000000)]
/-- Every simplex in group 1 of 9-atom row 166 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup01.all (fun s => decide (s.scaledGeometry 535422888000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 1 of 9-atom row 166 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup01.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 535422888000) = determinants := by
  decide +kernel
/-- The simplices in group 1 of 9-atom row 166 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup01_valid_and_cost :
    simplexGroup01.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup01.map (·.upper)).sum = (mkRat 6404456537683362476703697146324172767047077870786845368812333357549456029822614416249854453247697974286035309375 831005462029619095840732664783414448392869851898936022014257922164672010305569711539355516022733587540156316651492283972304) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup01 535422888000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart46
