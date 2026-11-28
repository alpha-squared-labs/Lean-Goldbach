/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part35.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part35.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part35.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part35.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part35.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part35.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part35.Group07
import LeanGoldbach.CubeRootNinePolytopeCosts.Part35.Group08
import LeanGoldbach.CubeRootNinePolytopeCosts.Part35.Group09

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart35

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for table row 113 in the 9-atom cover, part 35 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate113_valid : certificate113.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate113,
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
  · simp only [certificate113,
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
/-- The simplices for table row 114 in the 9-atom cover, part 35 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate114_valid : certificate114.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate114,
      simplexGroup08_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate114,
      simplexGroup08_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 117 in the 9-atom cover, part 35 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate117_valid : certificate117.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate117,
      simplexGroup09_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate117,
      simplexGroup09_valid_and_cost.2]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 35. -/
noncomputable def cubeRootNineDirectPolytopesPart35 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate113, certificate114, certificate117]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 35). -/
theorem cubeRootNineDirectPolytopesPart35_valid :
    cubeRootNineDirectPolytopesPart35.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart35, List.all_cons, List.all_nil,
    certificate113_valid,
    certificate114_valid,
    certificate117_valid, Bool.and_self]

end LeanGoldbach
