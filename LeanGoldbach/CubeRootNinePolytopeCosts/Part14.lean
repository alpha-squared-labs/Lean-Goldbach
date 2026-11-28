/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part14.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part14.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part14.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part14.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part14.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part14.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part14.Group07
import LeanGoldbach.CubeRootNinePolytopeCosts.Part14.Group08
import LeanGoldbach.CubeRootNinePolytopeCosts.Part14.Group09
import LeanGoldbach.CubeRootNinePolytopeCosts.Part14.Group10

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart14

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for table row 54 in the 9-atom cover, part 14 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate54_valid : certificate54.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate54,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      simplexGroup03_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate54,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      simplexGroup03_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 55 in the 9-atom cover, part 14 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate55_valid : certificate55.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate55,
      simplexGroup04_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate55,
      simplexGroup04_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 56 in the 9-atom cover, part 14 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate56_valid : certificate56.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate56,
      simplexGroup05_valid_and_cost.1,
      simplexGroup06_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate56,
      simplexGroup05_valid_and_cost.2,
      simplexGroup06_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 57 in the 9-atom cover, part 14 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate57_valid : certificate57.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate57,
      simplexGroup07_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate57,
      simplexGroup07_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 58 in the 9-atom cover, part 14 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate58_valid : certificate58.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate58,
      simplexGroup08_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate58,
      simplexGroup08_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 59 in the 9-atom cover, part 14 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate59_valid : certificate59.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate59,
      simplexGroup09_valid_and_cost.1,
      simplexGroup10_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate59,
      simplexGroup09_valid_and_cost.2,
      simplexGroup10_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 14. -/
noncomputable def cubeRootNineDirectPolytopesPart14 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate54, certificate55, certificate56, certificate57, certificate58, certificate59]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 14). -/
theorem cubeRootNineDirectPolytopesPart14_valid :
    cubeRootNineDirectPolytopesPart14.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart14, List.all_cons, List.all_nil,
    certificate54_valid,
    certificate55_valid,
    certificate56_valid,
    certificate57_valid,
    certificate58_valid,
    certificate59_valid, Bool.and_self]

end LeanGoldbach
