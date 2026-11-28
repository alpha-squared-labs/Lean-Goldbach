/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part38.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part38.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part38.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part38.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part38.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part38.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part38.Group07
import LeanGoldbach.CubeRootNinePolytopeCosts.Part38.Group08
import LeanGoldbach.CubeRootNinePolytopeCosts.Part38.Group09

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart38

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for table row 127 in the 9-atom cover, part 38 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate127_valid : certificate127.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate127,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      simplexGroup03_valid_and_cost.1,
      simplexGroup04_valid_and_cost.1,
      simplexGroup05_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate127,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      simplexGroup03_valid_and_cost.2,
      simplexGroup04_valid_and_cost.2,
      simplexGroup05_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 128 in the 9-atom cover, part 38 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate128_valid : certificate128.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate128,
      simplexGroup06_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate128,
      simplexGroup06_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 129 in the 9-atom cover, part 38 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate129_valid : certificate129.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate129,
      simplexGroup07_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate129,
      simplexGroup07_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 130 in the 9-atom cover, part 38 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate130_valid : certificate130.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate130,
      simplexGroup08_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate130,
      simplexGroup08_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 131 in the 9-atom cover, part 38 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate131_valid : certificate131.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate131,
      simplexGroup09_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate131,
      simplexGroup09_valid_and_cost.2]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 38. -/
noncomputable def cubeRootNineDirectPolytopesPart38 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate127, certificate128, certificate129, certificate130, certificate131]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 38). -/
theorem cubeRootNineDirectPolytopesPart38_valid :
    cubeRootNineDirectPolytopesPart38.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart38, List.all_cons, List.all_nil,
    certificate127_valid,
    certificate128_valid,
    certificate129_valid,
    certificate130_valid,
    certificate131_valid, Bool.and_self]

end LeanGoldbach
