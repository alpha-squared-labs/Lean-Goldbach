/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part23.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 87. -/

namespace LeanGoldbach.CubeRootNinePolytopePart23

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 3 of 9-atom row 87, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-729) 23915528000000000000000000), (mkRat 729 25174240000000000000000000), (mkRat 81 1762196800000000000000000), (mkRat (-243) 7048787200000000000000000), (mkRat 729 11957764000000000000000000), (mkRat (-729) 12587120000000000000000000), (mkRat 729 4027878400000000000000000), (mkRat (-81) 542214400000000000000000), (mkRat 243 2168857600000000000000000), (mkRat 9 38729600000000000000000), (mkRat (-81) 1708252000000000000000000), (mkRat 81 1798160000000000000000000), (mkRat (-81) 575411200000000000000000), (mkRat (-81) 575411200000000000000000), (mkRat (-81) 542214400000000000000000), (mkRat 243 2168857600000000000000000)]
/-- Every simplex in group 3 of 9-atom row 87 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup03.all (fun s => decide (s.scaledGeometry 10581480000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 3 of 9-atom row 87 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup03.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 10581480000) = determinants := by
  decide +kernel
/-- The simplices in group 3 of 9-atom row 87 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup03_valid_and_cost :
    simplexGroup03.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup03.map (·.upper)).sum = (mkRat 51103050118791999718571894276022165678119359641404740374462525993876906429102970067085847072730790224473469437 563863284828164434055196444074145110009008048612517221864027852597670678356288923405830768496927466973647422658560000000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup03 10581480000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart23
