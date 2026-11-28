/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part39.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 134. -/

namespace LeanGoldbach.CubeRootNinePolytopePart39

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 8 of 9-atom row 134, in list order. -/
private def determinants : List ℚ :=
  [(mkRat 1 87325056000000000), (mkRat 1 72770880000000000), (mkRat (-1) 54578160000000000), (mkRat (-1) 49120344000000000), (mkRat 1 32746896000000000), (mkRat (-1) 174650112000000000), (mkRat (-1) 145541760000000000), (mkRat 1 118252680000000000), (mkRat (-1) 101359440000000000), (mkRat (-1) 17632944000000000), (mkRat (-1) 29388240000000000), (mkRat (-1) 54578160000000000), (mkRat (-1) 6223392000000000), (mkRat 1 11557728000000000), (mkRat (-1) 15891876000000000)]
/-- Every simplex in group 8 of 9-atom row 134 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup08.all (fun s => decide (s.scaledGeometry 2450448000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 8 of 9-atom row 134 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup08.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 2450448000) = determinants := by
  decide +kernel
/-- The simplices in group 8 of 9-atom row 134 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup08_valid_and_cost :
    simplexGroup08.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup08.map (·.upper)).sum = (mkRat 254596848186827997149063665110485215759699106420215630482942004140770796756324625669495931354996144572956832363024412453125 10751801855813120422918302438304187451225358364625428208925931080222096846066567120966441102534979301917182178554392261474227715915408) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup08 2450448000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart39
