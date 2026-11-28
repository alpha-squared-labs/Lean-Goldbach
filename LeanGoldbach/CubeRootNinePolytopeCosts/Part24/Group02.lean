/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part24.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 90. -/

namespace LeanGoldbach.CubeRootNinePolytopePart24

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 90, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 3 1523200000000000000000), (mkRat 1 1601600000000000000000), (mkRat (-1) 960960000000000000000), (mkRat (-1) 1237600000000000000000), (mkRat (-3) 5420800000000000000000), (mkRat 3 4188800000000000000000), (mkRat (-9) 8377600000000000000000), (mkRat 9 13613600000000000000000), (mkRat (-9) 8377600000000000000000), (mkRat 3 4188800000000000000000), (mkRat 9 13613600000000000000000), (mkRat 3 1523200000000000000000), (mkRat (-1) 761600000000000000000), (mkRat 1 1237600000000000000000), (mkRat (-1) 761600000000000000000), (mkRat 1 952000000000000000000)]
/-- Every simplex in group 2 of 9-atom row 90 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 7351344000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 90 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7351344000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 90 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 38177950861033798104606412997480914272511509964982253072266415671460307837239805661394465974509633547845449760589 27008376134974555664993028205329245686268206181029216188813377558784635339125947150749571497512815874458592982715536640000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 7351344000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart24
