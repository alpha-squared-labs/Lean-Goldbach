/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part03.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 36. -/

namespace LeanGoldbach.CubeRootNinePolytopePart03

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 8 of 9-atom row 36, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 44532180000000000), (mkRat (-1) 71251488000000000), (mkRat 1 38864448000000000), (mkRat (-1) 115783668000000000), (mkRat 1 185253868800000000), (mkRat 1 99994986000000000), (mkRat (-1) 44532180000000000), (mkRat 1 71251488000000000), (mkRat (-1) 38864448000000000), (mkRat 1 62183116800000000), (mkRat 1 34636140000000000), (mkRat (-1) 55417824000000000), (mkRat 1 30227904000000000), (mkRat (-1) 48364646400000000), (mkRat 1 55273881600000000), (mkRat (-1) 23090760000000000)]
/-- Every simplex in group 8 of 9-atom row 36 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup08.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 8 of 9-atom row 36 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup08.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 8 of 9-atom row 36 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup08_valid_and_cost :
    simplexGroup08.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup08.map (·.upper)).sum = (mkRat 2496755798141989419834907258557077111316636534154307456855959947974298470268575245041763493833370436955161389128671191552691375078637594562509375 72491408225652837421397250203259444908295072728129695945830128350755056860580676646584107747216780929189424174329441099558504787931303725949465755433186048) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup08 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart03
