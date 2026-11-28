/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part47.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part47.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part47.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part47.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part47.Certificate168Cover02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part47.Certificate168Cover03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part47.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part47.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part47.Group07
import LeanGoldbach.CubeRootNinePolytopeCosts.Part47.Group08
import LeanGoldbach.CubeRootNinePolytopeCosts.Part47.Group09
import LeanGoldbach.CubeRootNinePolytopeCosts.Part47.Group10
import LeanGoldbach.CubeRootNinePolytopeCosts.Part47.Group11
import LeanGoldbach.CubeRootNinePolytopeCosts.Part47.Group12
import LeanGoldbach.CubeRootNinePolytopeCosts.Part47.Group13

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart47

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for row 168 cover branch 1 under its inherited cell and cut inequalities. -/
private theorem certificate168Cover01_checked : certificate168Cover01.check certificate168.simplices (certificate168.constraints.map fun c i => (c.coefficient certificate168.row i : ℚ) - (c.rhsUnits certificate168.row : ℚ)/200) = true := by
  rw [certificate168Cover01, CubeRootPolytopeCutTree.check, certificate168Cover02_checked, certificate168Cover03_checked] <;> rfl
/-- The simplices for table row 168 in the 9-atom cover, part 47 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate168_valid : certificate168.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate168,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      simplexGroup03_valid_and_cost.1,
      simplexGroup04_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · exact certificate168Cover01_checked
  · simp only [certificate168,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      simplexGroup03_valid_and_cost.2,
      simplexGroup04_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 169 in the 9-atom cover, part 47 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate169_valid : certificate169.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate169,
      simplexGroup05_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate169,
      simplexGroup05_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 170 in the 9-atom cover, part 47 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate170_valid : certificate170.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate170,
      simplexGroup06_valid_and_cost.1,
      simplexGroup07_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate170,
      simplexGroup06_valid_and_cost.2,
      simplexGroup07_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 171 in the 9-atom cover, part 47 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate171_valid : certificate171.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate171,
      simplexGroup08_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate171,
      simplexGroup08_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 177 in the 9-atom cover, part 47 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate177_valid : certificate177.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate177,
      simplexGroup09_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate177,
      simplexGroup09_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 178 in the 9-atom cover, part 47 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate178_valid : certificate178.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate178,
      simplexGroup10_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate178,
      simplexGroup10_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 180 in the 9-atom cover, part 47 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate180_valid : certificate180.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate180,
      simplexGroup11_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate180,
      simplexGroup11_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 183 in the 9-atom cover, part 47 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate183_valid : certificate183.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate183,
      simplexGroup12_valid_and_cost.1,
      simplexGroup13_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate183,
      simplexGroup12_valid_and_cost.2,
      simplexGroup13_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 47. -/
noncomputable def cubeRootNineDirectPolytopesPart47 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate168, certificate169, certificate170, certificate171, certificate177, certificate178, certificate180, certificate183]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 47). -/
theorem cubeRootNineDirectPolytopesPart47_valid :
    cubeRootNineDirectPolytopesPart47.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart47, List.all_cons, List.all_nil,
    certificate168_valid,
    certificate169_valid,
    certificate170_valid,
    certificate171_valid,
    certificate177_valid,
    certificate178_valid,
    certificate180_valid,
    certificate183_valid, Bool.and_self]

end LeanGoldbach
