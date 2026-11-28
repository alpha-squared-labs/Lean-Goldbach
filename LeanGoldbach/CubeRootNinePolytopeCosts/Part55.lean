/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part55.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part55.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part55.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part55.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part55.Certificate211Cover02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part55.Certificate211Cover03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part55.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part55.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part55.Group07
import LeanGoldbach.CubeRootNinePolytopeCosts.Part55.Group08
import LeanGoldbach.CubeRootNinePolytopeCosts.Part55.Group09
import LeanGoldbach.CubeRootNinePolytopeCosts.Part55.Group10

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart55

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for table row 210 in the 9-atom cover, part 55 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate210_valid : certificate210.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate210,
      simplexGroup01_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate210,
      simplexGroup01_valid_and_cost.2]
    decide +kernel
/-- The simplices for row 211 cover branch 1 under its inherited cell and cut inequalities. -/
private theorem certificate211Cover01_checked : certificate211Cover01.check certificate211.simplices (certificate211.constraints.map fun c i => (c.coefficient certificate211.row i : ℚ) - (c.rhsUnits certificate211.row : ℚ)/200) = true := by
  rw [certificate211Cover01, CubeRootPolytopeCutTree.check, certificate211Cover02_checked, certificate211Cover03_checked] <;> rfl
/-- The simplices for table row 211 in the 9-atom cover, part 55 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate211_valid : certificate211.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate211,
      simplexGroup02_valid_and_cost.1,
      simplexGroup03_valid_and_cost.1,
      simplexGroup04_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · exact certificate211Cover01_checked
  · simp only [certificate211,
      simplexGroup02_valid_and_cost.2,
      simplexGroup03_valid_and_cost.2,
      simplexGroup04_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 213 in the 9-atom cover, part 55 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate213_valid : certificate213.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate213,
      simplexGroup05_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate213,
      simplexGroup05_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 214 in the 9-atom cover, part 55 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate214_valid : certificate214.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate214,
      simplexGroup06_valid_and_cost.1,
      simplexGroup07_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate214,
      simplexGroup06_valid_and_cost.2,
      simplexGroup07_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 215 in the 9-atom cover, part 55 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate215_valid : certificate215.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate215,
      simplexGroup08_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate215,
      simplexGroup08_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 216 in the 9-atom cover, part 55 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate216_valid : certificate216.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate216,
      simplexGroup09_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate216,
      simplexGroup09_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 217 in the 9-atom cover, part 55 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate217_valid : certificate217.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate217,
      simplexGroup10_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate217,
      simplexGroup10_valid_and_cost.2]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 55. -/
noncomputable def cubeRootNineDirectPolytopesPart55 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate210, certificate211, certificate213, certificate214, certificate215, certificate216, certificate217]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 55). -/
theorem cubeRootNineDirectPolytopesPart55_valid :
    cubeRootNineDirectPolytopesPart55.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart55, List.all_cons, List.all_nil,
    certificate210_valid,
    certificate211_valid,
    certificate213_valid,
    certificate214_valid,
    certificate215_valid,
    certificate216_valid,
    certificate217_valid, Bool.and_self]

end LeanGoldbach
