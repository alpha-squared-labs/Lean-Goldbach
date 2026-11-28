/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part55.Data
import LeanGoldbach.CubeRootPolytopeShardCheck

/-! Geometry and cost for part of the simplex cover of the nine-factor row 214. -/

namespace LeanGoldbach.CubeRootNinePolytopePart55

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- Oriented projected determinants of the simplices in group 6 of 9-atom row 214, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-81) 641280640000000000000000), (mkRat 81 542622080000000000000000), (mkRat 81 932771840000000000000000), (mkRat 9 45805760000000000000000), (mkRat (-9) 38758720000000000000000), (mkRat 1 3523520000000000000000), (mkRat 243 2565122560000000000000000), (mkRat (-243) 2170488320000000000000000), (mkRat (-243) 3731087360000000000000000), (mkRat 27 533012480000000000000000), (mkRat 27 91611520000000000000000), (mkRat (-27) 77517440000000000000000), (mkRat (-27) 133253120000000000000000), (mkRat (-3) 6543680000000000000000), (mkRat 3 5536960000000000000000), (mkRat (-1) 1510080000000000000000)]
/-- Every simplex in group 6 of 9-atom row 214 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup06.all (fun s => decide (s.scaledGeometry 16062686640000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 6 of 9-atom row 214 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup06.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 16062686640000) = determinants := by
  decide +kernel
/-- The simplices in group 6 of 9-atom row 214 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup06_valid_and_cost :
    simplexGroup06.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup06.map (·.upper)).sum = (mkRat 2805503613593033058267416260317546058460622841296110250444875888325844706776545689 28098589527221459440205917777037417190536992260265298883104647846358499968508147345149952000000000) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup06 16062686640000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart55
