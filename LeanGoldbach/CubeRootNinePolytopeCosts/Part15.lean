/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part15.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part15.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part15.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part15.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part15.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part15.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part15.Certificate61Cover02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part15.Certificate61Cover03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part15.Group07
import LeanGoldbach.CubeRootNinePolytopeCosts.Part15.Group08
import LeanGoldbach.CubeRootNinePolytopeCosts.Part15.Group09

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart15

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for table row 60 in the 9-atom cover, part 15 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate60_valid : certificate60.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate60,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate60,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for row 61 cover branch 1 under its inherited cell and cut inequalities. -/
private theorem certificate61Cover01_checked : certificate61Cover01.check certificate61.simplices (certificate61.constraints.map fun c i => (c.coefficient certificate61.row i : ℚ) - (c.rhsUnits certificate61.row : ℚ)/200) = true := by
  rw [certificate61Cover01, CubeRootPolytopeCutTree.check, certificate61Cover02_checked, certificate61Cover03_checked] <;> rfl
/-- The simplices for table row 61 in the 9-atom cover, part 15 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate61_valid : certificate61.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate61,
      simplexGroup03_valid_and_cost.1,
      simplexGroup04_valid_and_cost.1,
      simplexGroup05_valid_and_cost.1,
      simplexGroup06_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · exact certificate61Cover01_checked
  · simp only [certificate61,
      simplexGroup03_valid_and_cost.2,
      simplexGroup04_valid_and_cost.2,
      simplexGroup05_valid_and_cost.2,
      simplexGroup06_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 62 in the 9-atom cover, part 15 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate62_valid : certificate62.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate62,
      simplexGroup07_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate62,
      simplexGroup07_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 64 in the 9-atom cover, part 15 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate64_valid : certificate64.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate64,
      simplexGroup08_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate64,
      simplexGroup08_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 65 in the 9-atom cover, part 15 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate65_valid : certificate65.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate65,
      simplexGroup09_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate65,
      simplexGroup09_valid_and_cost.2]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 15. -/
noncomputable def cubeRootNineDirectPolytopesPart15 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate60, certificate61, certificate62, certificate64, certificate65]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 15). -/
theorem cubeRootNineDirectPolytopesPart15_valid :
    cubeRootNineDirectPolytopesPart15.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart15, List.all_cons, List.all_nil,
    certificate60_valid,
    certificate61_valid,
    certificate62_valid,
    certificate64_valid,
    certificate65_valid, Bool.and_self]

end LeanGoldbach
