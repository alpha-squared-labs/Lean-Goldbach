/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part13.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 52. -/

namespace LeanGoldbach.CubeRootNinePolytopePart13

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 52, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 243 1072332800000000000000000), (mkRat (-243) 737228800000000000000000), (mkRat 243 1084428800000000000000000), (mkRat (-27) 108442880000000000000000), (mkRat 27 178156160000000000000000), (mkRat 81 285376000000000000000000), (mkRat (-81) 485139200000000000000000), (mkRat 27 97027840000000000000000), (mkRat (-27) 300052480000000000000000), (mkRat (-27) 221777920000000000000000), (mkRat (-27) 154918400000000000000000), (mkRat 3 15491840000000000000000), (mkRat (-3) 25450880000000000000000), (mkRat 3 29469440000000000000000), (mkRat 9 107161600000000000000000), (mkRat 9 79206400000000000000000)]
/-- Every simplex in group 2 of 9-atom row 52 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 178474296000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 52 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 178474296000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 52 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 42422346500360687745433386093888534447140537797389901064622753451873009686298342247117978057811432726409030280634445126801981172325958515358520852165141741861662358743 124001673091547343158809300633670892736861286675636332776726051022658434363756612135812527057985184802486151306304083932766182401867207156923199257447465197842874721732605921280000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 178474296000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart13
