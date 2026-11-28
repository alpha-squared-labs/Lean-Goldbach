/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part32.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part32.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part32.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part32.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part32.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part32.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part32.Group07
import LeanGoldbach.CubeRootNinePolytopeCosts.Part32.Group08
import LeanGoldbach.CubeRootNinePolytopeCosts.Part32.Group09

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart32

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for table row 103 in the 9-atom cover, part 32 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate103_valid : certificate103.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate103,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate103,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 104 in the 9-atom cover, part 32 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate104_valid : certificate104.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate104,
      simplexGroup03_valid_and_cost.1,
      simplexGroup04_valid_and_cost.1,
      simplexGroup05_valid_and_cost.1,
      simplexGroup06_valid_and_cost.1,
      simplexGroup07_valid_and_cost.1,
      simplexGroup08_valid_and_cost.1,
      simplexGroup09_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate104,
      simplexGroup03_valid_and_cost.2,
      simplexGroup04_valid_and_cost.2,
      simplexGroup05_valid_and_cost.2,
      simplexGroup06_valid_and_cost.2,
      simplexGroup07_valid_and_cost.2,
      simplexGroup08_valid_and_cost.2,
      simplexGroup09_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 32. -/
noncomputable def cubeRootNineDirectPolytopesPart32 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate103, certificate104]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 32). -/
theorem cubeRootNineDirectPolytopesPart32_valid :
    cubeRootNineDirectPolytopesPart32.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart32, List.all_cons, List.all_nil,
    certificate103_valid,
    certificate104_valid, Bool.and_self]

end LeanGoldbach
