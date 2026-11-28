/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part35.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 113. -/

namespace LeanGoldbach.CubeRootNinePolytopePart35

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 113, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-9) 40960000000000000000000), (mkRat 9 48640000000000000000000), (mkRat 3 8192000000000000000000), (mkRat (-1) 3993600000000000000000), (mkRat (-1) 3727360000000000000000), (mkRat 1 6144000000000000000000), (mkRat (-1) 2867200000000000000000), (mkRat 1 4096000000000000000000), (mkRat (-1) 3584000000000000000000), (mkRat 243 969113600000000000000000), (mkRat 729 2713518080000000000000000), (mkRat (-81) 208732160000000000000000), (mkRat (-27) 242278400000000000000000), (mkRat (-81) 678379520000000000000000), (mkRat 27 372736000000000000000000), (mkRat 27 74547200000000000000000)]
/-- Every simplex in group 4 of 9-atom row 113 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 46558512000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 113 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 46558512000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 113 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 137374456620096044509589898071856763524062399319346403560079718549644725431599186775282679460887 616092879174527868519626990254067397309507445022643549606352272880327028414442742761650349286890700800000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 46558512000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart35
