/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part57.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part57.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part57.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part57.Certificate229Cover02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part57.Certificate229Cover03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part57.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part57.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part57.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part57.Group07
import LeanGoldbach.CubeRootNinePolytopeCosts.Part57.Group08

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart57

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for row 229 cover branch 1 under its inherited cell and cut inequalities. -/
private theorem certificate229Cover01_checked : certificate229Cover01.check certificate229.simplices (certificate229.constraints.map fun c i => (c.coefficient certificate229.row i : ℚ) - (c.rhsUnits certificate229.row : ℚ)/200) = true := by
  rw [certificate229Cover01, CubeRootPolytopeCutTree.check, certificate229Cover02_checked, certificate229Cover03_checked] <;> rfl
/-- The simplices for table row 229 in the 9-atom cover, part 57 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate229_valid : certificate229.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate229,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      simplexGroup03_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · exact certificate229Cover01_checked
  · simp only [certificate229,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      simplexGroup03_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 230 in the 9-atom cover, part 57 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate230_valid : certificate230.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate230,
      simplexGroup04_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate230,
      simplexGroup04_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 231 in the 9-atom cover, part 57 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate231_valid : certificate231.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate231,
      simplexGroup05_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate231,
      simplexGroup05_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 232 in the 9-atom cover, part 57 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate232_valid : certificate232.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate232,
      simplexGroup06_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate232,
      simplexGroup06_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 234 in the 9-atom cover, part 57 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate234_valid : certificate234.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate234,
      simplexGroup07_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate234,
      simplexGroup07_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 246 in the 9-atom cover, part 57 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate246_valid : certificate246.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate246,
      simplexGroup08_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate246,
      simplexGroup08_valid_and_cost.2]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 57. -/
noncomputable def cubeRootNineDirectPolytopesPart57 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate229, certificate230, certificate231, certificate232, certificate234, certificate246]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 57). -/
theorem cubeRootNineDirectPolytopesPart57_valid :
    cubeRootNineDirectPolytopesPart57.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart57, List.all_cons, List.all_nil,
    certificate229_valid,
    certificate230_valid,
    certificate231_valid,
    certificate232_valid,
    certificate234_valid,
    certificate246_valid, Bool.and_self]

end LeanGoldbach
