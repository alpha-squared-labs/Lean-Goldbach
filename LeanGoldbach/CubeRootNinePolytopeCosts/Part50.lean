/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part50.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part50.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part50.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part50.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part50.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part50.Certificate192Cover03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part50.Certificate192Cover04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part50.Certificate192Cover05

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart50

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for row 192 cover branch 2 under its inherited cell and cut inequalities. -/
private theorem certificate192Cover02_checked : certificate192Cover02.check certificate192.simplices ((certificate192.constraints.map fun c i => (c.coefficient certificate192.row i : ℚ) - (c.rhsUnits certificate192.row : ℚ)/200) ++ [certificate192Cut01]) = true := by
  rw [certificate192Cover02, CubeRootPolytopeCutTree.check, certificate192Cover03_checked, certificate192Cover04_checked] <;> rfl
/-- The simplices for row 192 cover branch 1 under its inherited cell and cut inequalities. -/
private theorem certificate192Cover01_checked : certificate192Cover01.check certificate192.simplices (certificate192.constraints.map fun c i => (c.coefficient certificate192.row i : ℚ) - (c.rhsUnits certificate192.row : ℚ)/200) = true := by
  rw [certificate192Cover01, CubeRootPolytopeCutTree.check, certificate192Cover02_checked, certificate192Cover05_checked] <;> rfl
/-- The simplices for table row 192 in the 9-atom cover, part 50 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate192_valid : certificate192.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate192,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      simplexGroup03_valid_and_cost.1,
      simplexGroup04_valid_and_cost.1,
      simplexGroup05_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · exact certificate192Cover01_checked
  · simp only [certificate192,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      simplexGroup03_valid_and_cost.2,
      simplexGroup04_valid_and_cost.2,
      simplexGroup05_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 50. -/
noncomputable def cubeRootNineDirectPolytopesPart50 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate192]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 50). -/
theorem cubeRootNineDirectPolytopesPart50_valid :
    cubeRootNineDirectPolytopesPart50.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart50, List.all_cons, List.all_nil,
    certificate192_valid, Bool.and_self]

end LeanGoldbach
