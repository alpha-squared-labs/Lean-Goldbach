/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part02.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part02.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part02.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part02.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part02.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part02.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part02.Group07
import LeanGoldbach.CubeRootNinePolytopeCosts.Part02.Group08
import LeanGoldbach.CubeRootNinePolytopeCosts.Part02.Group09

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart02

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for table row 30 in the 9-atom cover, part 2 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate30_valid : certificate30.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate30,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      simplexGroup03_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate30,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      simplexGroup03_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 31 in the 9-atom cover, part 2 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate31_valid : certificate31.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate31,
      simplexGroup04_valid_and_cost.1,
      simplexGroup05_valid_and_cost.1,
      simplexGroup06_valid_and_cost.1,
      simplexGroup07_valid_and_cost.1,
      simplexGroup08_valid_and_cost.1,
      simplexGroup09_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate31,
      simplexGroup04_valid_and_cost.2,
      simplexGroup05_valid_and_cost.2,
      simplexGroup06_valid_and_cost.2,
      simplexGroup07_valid_and_cost.2,
      simplexGroup08_valid_and_cost.2,
      simplexGroup09_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 2. -/
noncomputable def cubeRootNineDirectPolytopesPart02 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate30, certificate31]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 2). -/
theorem cubeRootNineDirectPolytopesPart02_valid :
    cubeRootNineDirectPolytopesPart02.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart02, List.all_cons, List.all_nil,
    certificate30_valid,
    certificate31_valid, Bool.and_self]

end LeanGoldbach
