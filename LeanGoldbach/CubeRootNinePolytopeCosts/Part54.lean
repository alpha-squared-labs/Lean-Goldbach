/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part54.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part54.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part54.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part54.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part54.Certificate198Cover02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part54.Certificate198Cover03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part54.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part54.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part54.Group07
import LeanGoldbach.CubeRootNinePolytopeCosts.Part54.Group08
import LeanGoldbach.CubeRootNinePolytopeCosts.Part54.Group09
import LeanGoldbach.CubeRootNinePolytopeCosts.Part54.Group10
import LeanGoldbach.CubeRootNinePolytopeCosts.Part54.Group11
import LeanGoldbach.CubeRootNinePolytopeCosts.Part54.Group12
import LeanGoldbach.CubeRootNinePolytopeCosts.Part54.Group13

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart54

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for row 198 cover branch 1 under its inherited cell and cut inequalities. -/
private theorem certificate198Cover01_checked : certificate198Cover01.check certificate198.simplices (certificate198.constraints.map fun c i => (c.coefficient certificate198.row i : ℚ) - (c.rhsUnits certificate198.row : ℚ)/200) = true := by
  rw [certificate198Cover01, CubeRootPolytopeCutTree.check, certificate198Cover02_checked, certificate198Cover03_checked] <;> rfl
/-- The simplices for table row 198 in the 9-atom cover, part 54 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate198_valid : certificate198.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate198,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      simplexGroup03_valid_and_cost.1,
      simplexGroup04_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · exact certificate198Cover01_checked
  · simp only [certificate198,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      simplexGroup03_valid_and_cost.2,
      simplexGroup04_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 199 in the 9-atom cover, part 54 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate199_valid : certificate199.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate199,
      simplexGroup05_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate199,
      simplexGroup05_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 200 in the 9-atom cover, part 54 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate200_valid : certificate200.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate200,
      simplexGroup06_valid_and_cost.1,
      simplexGroup07_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate200,
      simplexGroup06_valid_and_cost.2,
      simplexGroup07_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 203 in the 9-atom cover, part 54 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate203_valid : certificate203.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate203,
      simplexGroup08_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate203,
      simplexGroup08_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 204 in the 9-atom cover, part 54 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate204_valid : certificate204.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate204,
      simplexGroup09_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate204,
      simplexGroup09_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 205 in the 9-atom cover, part 54 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate205_valid : certificate205.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate205,
      simplexGroup10_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate205,
      simplexGroup10_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 206 in the 9-atom cover, part 54 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate206_valid : certificate206.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate206,
      simplexGroup11_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate206,
      simplexGroup11_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 208 in the 9-atom cover, part 54 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate208_valid : certificate208.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate208,
      simplexGroup12_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate208,
      simplexGroup12_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 209 in the 9-atom cover, part 54 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate209_valid : certificate209.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate209,
      simplexGroup13_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate209,
      simplexGroup13_valid_and_cost.2]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 54. -/
noncomputable def cubeRootNineDirectPolytopesPart54 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate198, certificate199, certificate200, certificate203, certificate204, certificate205, certificate206, certificate208, certificate209]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 54). -/
theorem cubeRootNineDirectPolytopesPart54_valid :
    cubeRootNineDirectPolytopesPart54.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart54, List.all_cons, List.all_nil,
    certificate198_valid,
    certificate199_valid,
    certificate200_valid,
    certificate203_valid,
    certificate204_valid,
    certificate205_valid,
    certificate206_valid,
    certificate208_valid,
    certificate209_valid, Bool.and_self]

end LeanGoldbach
