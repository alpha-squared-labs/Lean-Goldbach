/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part18.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 73. -/

namespace LeanGoldbach.CubeRootNinePolytopePart18

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 73, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 189620121600000000), (mkRat (-1) 239520153600000000), (mkRat 1 147397017600000000), (mkRat (-1) 179085670400000000), (mkRat 1 226213478400000000), (mkRat (-1) 130507776000000000), (mkRat (-1) 114642124800000000), (mkRat 1 107476992000000000), (mkRat (-1) 60692889600000000), (mkRat 1 98625945600000000), (mkRat 1 47205580800000000), (mkRat (-1) 35404185600000000), (mkRat 1 100311859200000000), (mkRat (-1) 94042368000000000), (mkRat 1 35404185600000000), (mkRat 1 45519667200000000)]
/-- Every simplex in group 3 of 9-atom row 73 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 4232592000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 73 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 4232592000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 73 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 70430113970750624685674931212353466860407807146180866948890674899396134226553356825456787159892359310686740748397559928677622846640625 3931554683143116793482177027703926115660600878097837835305306303947858393645867543426579038245146108871260432179194467334731670680975033921512448) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 4232592000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart18
