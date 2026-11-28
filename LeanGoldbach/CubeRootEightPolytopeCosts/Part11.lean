/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part11.Group01
import LeanGoldbach.CubeRootEightPolytopeCosts.Part11.Group02
import LeanGoldbach.CubeRootEightPolytopeCosts.Part11.Group03
import LeanGoldbach.CubeRootEightPolytopeCosts.Part11.Group04
import LeanGoldbach.CubeRootEightPolytopeCosts.Part11.Group05
import LeanGoldbach.CubeRootEightPolytopeCosts.Part11.Group06
import LeanGoldbach.CubeRootEightPolytopeCosts.Part11.Group07

/-! Verified covers and budgets for the eight-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootEightPolytopePart11

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for table row 89 in the 8-atom cover, part 11 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate89_valid : certificate89.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate89,
      simplexGroup01_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate89,
      simplexGroup01_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 90 in the 8-atom cover, part 11 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate90_valid : certificate90.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate90,
      simplexGroup02_valid_and_cost.1,
      simplexGroup03_valid_and_cost.1,
      simplexGroup04_valid_and_cost.1,
      simplexGroup05_valid_and_cost.1,
      simplexGroup06_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate90,
      simplexGroup02_valid_and_cost.2,
      simplexGroup03_valid_and_cost.2,
      simplexGroup04_valid_and_cost.2,
      simplexGroup05_valid_and_cost.2,
      simplexGroup06_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 91 in the 8-atom cover, part 11 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate91_valid : certificate91.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate91,
      simplexGroup07_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate91,
      simplexGroup07_valid_and_cost.2]
    decide +kernel
/-- List of simplex covers with affine cuts for the 8-atom rows in part 11. -/
def cubeRootEightDirectPolytopesPart11 : List (CubeRootPolytopeSimplexCertificate 7) :=
  [certificate89, certificate90, certificate91]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (8-atom rows in part 11). -/
theorem cubeRootEightDirectPolytopesPart11_valid :
    cubeRootEightDirectPolytopesPart11.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootEightDirectPolytopesPart11, List.all_cons, List.all_nil,
    certificate89_valid,
    certificate90_valid,
    certificate91_valid, Bool.and_self]

end LeanGoldbach
