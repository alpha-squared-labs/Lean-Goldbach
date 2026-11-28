/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part42.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part42.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part42.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part42.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part42.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part42.Certificate152Cover02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part42.Certificate152Cover03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part42.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part42.Group07
import LeanGoldbach.CubeRootNinePolytopeCosts.Part42.Group08
import LeanGoldbach.CubeRootNinePolytopeCosts.Part42.Certificate153Cover02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part42.Certificate153Cover03

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart42

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for row 152 cover branch 1 under its inherited cell and cut inequalities. -/
private theorem certificate152Cover01_checked : certificate152Cover01.check certificate152.simplices (certificate152.constraints.map fun c i => (c.coefficient certificate152.row i : ℚ) - (c.rhsUnits certificate152.row : ℚ)/200) = true := by
  rw [certificate152Cover01, CubeRootPolytopeCutTree.check, certificate152Cover02_checked, certificate152Cover03_checked] <;> rfl
/-- The simplices for table row 152 in the 9-atom cover, part 42 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate152_valid : certificate152.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate152,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      simplexGroup03_valid_and_cost.1,
      simplexGroup04_valid_and_cost.1,
      simplexGroup05_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · exact certificate152Cover01_checked
  · simp only [certificate152,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      simplexGroup03_valid_and_cost.2,
      simplexGroup04_valid_and_cost.2,
      simplexGroup05_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for row 153 cover branch 1 under its inherited cell and cut inequalities. -/
private theorem certificate153Cover01_checked : certificate153Cover01.check certificate153.simplices (certificate153.constraints.map fun c i => (c.coefficient certificate153.row i : ℚ) - (c.rhsUnits certificate153.row : ℚ)/200) = true := by
  rw [certificate153Cover01, CubeRootPolytopeCutTree.check, certificate153Cover02_checked, certificate153Cover03_checked] <;> rfl
/-- The simplices for table row 153 in the 9-atom cover, part 42 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate153_valid : certificate153.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate153,
      simplexGroup06_valid_and_cost.1,
      simplexGroup07_valid_and_cost.1,
      simplexGroup08_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · exact certificate153Cover01_checked
  · simp only [certificate153,
      simplexGroup06_valid_and_cost.2,
      simplexGroup07_valid_and_cost.2,
      simplexGroup08_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 42. -/
noncomputable def cubeRootNineDirectPolytopesPart42 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate152, certificate153]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 42). -/
theorem cubeRootNineDirectPolytopesPart42_valid :
    cubeRootNineDirectPolytopesPart42.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart42, List.all_cons, List.all_nil,
    certificate152_valid,
    certificate153_valid, Bool.and_self]

end LeanGoldbach
