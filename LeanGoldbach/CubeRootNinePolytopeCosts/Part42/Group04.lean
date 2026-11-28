/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part42.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 152. -/

namespace LeanGoldbach.CubeRootNinePolytopePart42

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 4 of 9-atom row 152, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 1382400000000000000000), (mkRat (-1) 1536000000000000000000), (mkRat (-1) 1433600000000000000000), (mkRat (-1) 1382400000000000000000), (mkRat (-1) 1382400000000000000000), (mkRat 1 3283200000000000000000), (mkRat 1 3283200000000000000000), (mkRat 1 2918400000000000000000), (mkRat (-1) 3283200000000000000000), (mkRat (-243) 871270400000000000000000), (mkRat 243 871270400000000000000000), (mkRat 243 871270400000000000000000), (mkRat 243 958397440000000000000000), (mkRat 243 1071150080000000000000000), (mkRat (-27) 153021440000000000000000), (mkRat 27 62233600000000000000000)]
/-- Every simplex in group 4 of 9-atom row 152 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup04.all (fun s => decide (s.scaledGeometry 7759752000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 4 of 9-atom row 152 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup04.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 7759752000) = determinants := by
  decide +kernel
/-- The simplices in group 4 of 9-atom row 152 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup04_valid_and_cost :
    simplexGroup04.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup04.map (·.upper)).sum = (mkRat 768386609127041837619961779852271508139540194826494431156051240917651621051070435344529214436318758138986128047332775882982544570117 2590561190899334762609093662059164090699121483875380856693568966280487635224405076852568123378768954506496763311487707571385387981861459464192000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup04 7759752000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart42
