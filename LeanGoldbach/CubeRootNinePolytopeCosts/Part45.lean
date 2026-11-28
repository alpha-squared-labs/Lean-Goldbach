/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part45.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part45.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part45.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part45.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part45.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part45.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part45.Group07
import LeanGoldbach.CubeRootNinePolytopeCosts.Part45.Group08
import LeanGoldbach.CubeRootNinePolytopeCosts.Part45.Group09
import LeanGoldbach.CubeRootNinePolytopeCosts.Part45.Certificate164Cover02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part45.Certificate164Cover03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part45.Group10
import LeanGoldbach.CubeRootNinePolytopeCosts.Part45.Group11

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart45

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for table row 159 in the 9-atom cover, part 45 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate159_valid : certificate159.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate159,
      simplexGroup01_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate159,
      simplexGroup01_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 160 in the 9-atom cover, part 45 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate160_valid : certificate160.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate160,
      simplexGroup02_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate160,
      simplexGroup02_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 161 in the 9-atom cover, part 45 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate161_valid : certificate161.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate161,
      simplexGroup03_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate161,
      simplexGroup03_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 162 in the 9-atom cover, part 45 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate162_valid : certificate162.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate162,
      simplexGroup04_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate162,
      simplexGroup04_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 163 in the 9-atom cover, part 45 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate163_valid : certificate163.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate163,
      simplexGroup05_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate163,
      simplexGroup05_valid_and_cost.2]
    decide +kernel
/-- The simplices for row 164 cover branch 1 under its inherited cell and cut inequalities. -/
private theorem certificate164Cover01_checked : certificate164Cover01.check certificate164.simplices (certificate164.constraints.map fun c i => (c.coefficient certificate164.row i : ℚ) - (c.rhsUnits certificate164.row : ℚ)/200) = true := by
  rw [certificate164Cover01, CubeRootPolytopeCutTree.check, certificate164Cover02_checked, certificate164Cover03_checked] <;> rfl
/-- The simplices for table row 164 in the 9-atom cover, part 45 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate164_valid : certificate164.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate164,
      simplexGroup06_valid_and_cost.1,
      simplexGroup07_valid_and_cost.1,
      simplexGroup08_valid_and_cost.1,
      simplexGroup09_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · exact certificate164Cover01_checked
  · simp only [certificate164,
      simplexGroup06_valid_and_cost.2,
      simplexGroup07_valid_and_cost.2,
      simplexGroup08_valid_and_cost.2,
      simplexGroup09_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 165 in the 9-atom cover, part 45 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate165_valid : certificate165.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate165,
      simplexGroup10_valid_and_cost.1,
      simplexGroup11_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate165,
      simplexGroup10_valid_and_cost.2,
      simplexGroup11_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 45. -/
noncomputable def cubeRootNineDirectPolytopesPart45 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate159, certificate160, certificate161, certificate162, certificate163, certificate164, certificate165]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 45). -/
theorem cubeRootNineDirectPolytopesPart45_valid :
    cubeRootNineDirectPolytopesPart45.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart45, List.all_cons, List.all_nil,
    certificate159_valid,
    certificate160_valid,
    certificate161_valid,
    certificate162_valid,
    certificate163_valid,
    certificate164_valid,
    certificate165_valid, Bool.and_self]

end LeanGoldbach
