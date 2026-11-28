/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part26.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part26.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part26.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part26.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part26.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part26.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part26.Group07
import LeanGoldbach.CubeRootNinePolytopeCosts.Part26.Group08
import LeanGoldbach.CubeRootNinePolytopeCosts.Part26.Group09

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart26

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for table row 93 in the 9-atom cover, part 26 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate93_valid : certificate93.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate93,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      simplexGroup03_valid_and_cost.1,
      simplexGroup04_valid_and_cost.1,
      simplexGroup05_valid_and_cost.1,
      simplexGroup06_valid_and_cost.1,
      simplexGroup07_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate93,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      simplexGroup03_valid_and_cost.2,
      simplexGroup04_valid_and_cost.2,
      simplexGroup05_valid_and_cost.2,
      simplexGroup06_valid_and_cost.2,
      simplexGroup07_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 94 in the 9-atom cover, part 26 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate94_valid : certificate94.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate94,
      simplexGroup08_valid_and_cost.1,
      simplexGroup09_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate94,
      simplexGroup08_valid_and_cost.2,
      simplexGroup09_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 26. -/
noncomputable def cubeRootNineDirectPolytopesPart26 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate93, certificate94]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 26). -/
theorem cubeRootNineDirectPolytopesPart26_valid :
    cubeRootNineDirectPolytopesPart26.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart26, List.all_cons, List.all_nil,
    certificate93_valid,
    certificate94_valid, Bool.and_self]

end LeanGoldbach
