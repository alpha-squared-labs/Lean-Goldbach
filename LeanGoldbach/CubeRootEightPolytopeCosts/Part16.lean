/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part16.Group01
import LeanGoldbach.CubeRootEightPolytopeCosts.Part16.Group02
import LeanGoldbach.CubeRootEightPolytopeCosts.Part16.Group03
import LeanGoldbach.CubeRootEightPolytopeCosts.Part16.Group04
import LeanGoldbach.CubeRootEightPolytopeCosts.Part16.Group05
import LeanGoldbach.CubeRootEightPolytopeCosts.Part16.Group06
import LeanGoldbach.CubeRootEightPolytopeCosts.Part16.Group07
import LeanGoldbach.CubeRootEightPolytopeCosts.Part16.Group08
import LeanGoldbach.CubeRootEightPolytopeCosts.Part16.Group09

/-! Verified covers and budgets for the eight-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootEightPolytopePart16

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for table row 97 in the 8-atom cover, part 16 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate97_valid : certificate97.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate97,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      simplexGroup03_valid_and_cost.1,
      simplexGroup04_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate97,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      simplexGroup03_valid_and_cost.2,
      simplexGroup04_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 98 in the 8-atom cover, part 16 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate98_valid : certificate98.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate98,
      simplexGroup05_valid_and_cost.1,
      simplexGroup06_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate98,
      simplexGroup05_valid_and_cost.2,
      simplexGroup06_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 99 in the 8-atom cover, part 16 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate99_valid : certificate99.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate99,
      simplexGroup07_valid_and_cost.1,
      simplexGroup08_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate99,
      simplexGroup07_valid_and_cost.2,
      simplexGroup08_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 100 in the 8-atom cover, part 16 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate100_valid : certificate100.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate100,
      simplexGroup09_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate100,
      simplexGroup09_valid_and_cost.2]
    decide +kernel
/-- List of simplex covers with affine cuts for the 8-atom rows in part 16. -/
def cubeRootEightDirectPolytopesPart16 : List (CubeRootPolytopeSimplexCertificate 7) :=
  [certificate97, certificate98, certificate99, certificate100]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (8-atom rows in part 16). -/
theorem cubeRootEightDirectPolytopesPart16_valid :
    cubeRootEightDirectPolytopesPart16.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootEightDirectPolytopesPart16, List.all_cons, List.all_nil,
    certificate97_valid,
    certificate98_valid,
    certificate99_valid,
    certificate100_valid, Bool.and_self]

end LeanGoldbach
