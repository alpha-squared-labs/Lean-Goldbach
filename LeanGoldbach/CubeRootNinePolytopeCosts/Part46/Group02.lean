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
/-- Oriented projected determinants of the simplices in group 2 of 9-atom row 166, in list order. -/
private def determinants : List ℚ :=
  [(mkRat (-1) 107672364800000000), (mkRat 1 169199430400000000), (mkRat 1 200924323600000000), (mkRat (-1) 100462161800000000), (mkRat 1 136993857000000000), (mkRat (-1) 165834669000000000), (mkRat 1 210057247400000000), (mkRat (-1) 286441701000000000), (mkRat (-1) 24202080000000000), (mkRat 1 56471520000000000), (mkRat (-1) 62118672000000000), (mkRat 1 49694937600000000), (mkRat (-1) 45177216000000000), (mkRat 1 38723328000000000), (mkRat 1 97615056000000000), (mkRat (-1) 78092044800000000)]
/-- Every simplex in group 2 of 9-atom row 166 passes the vertex and barycentric geometry checks after denominators are cleared. -/
private theorem geometryChecked : simplexGroup02.all (fun s => decide (s.scaledGeometry 535422888000)) = true := by
  decide +kernel
/-- The projected determinants computed from group 2 of 9-atom row 166 agree entry by entry with the stored rationals. -/
private theorem determinantsChecked :
    simplexGroup02.map (fun s => CubeRootPolytopeSimplex.scaledProjectedDet s.vertices 535422888000) = determinants := by
  decide +kernel
/-- The simplices in group 2 of 9-atom row 166 are valid and their quadrature bounds sum to the stated rational cost. -/
theorem simplexGroup02_valid_and_cost :
    simplexGroup02.all CubeRootPolytopeSimplex.valid = true ∧ (simplexGroup02.map (·.upper)).sum = (mkRat 26516244914174063312912704580073839421230292787867349561423740034419728632740987318443680562757618319488673833793027735251778125 3575231728816297101097668483673975685070917002391230977485368514734919022850800033970917624733381080891222307121879993851231956130817300928) := by
  obtain ⟨hValid, hCost⟩ := CubeRootPolytopeSimplex.list_valid_and_upper_eq
    simplexGroup02 535422888000 determinants geometryChecked determinantsChecked (by decide +kernel)
  refine ⟨hValid, hCost.trans ?_⟩
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart46
