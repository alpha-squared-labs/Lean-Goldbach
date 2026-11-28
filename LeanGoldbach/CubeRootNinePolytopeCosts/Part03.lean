/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part03.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part03.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part03.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part03.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part03.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part03.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part03.Group07
import LeanGoldbach.CubeRootNinePolytopeCosts.Part03.Group08
import LeanGoldbach.CubeRootNinePolytopeCosts.Part03.Group09

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart03

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for table row 32 in the 9-atom cover, part 3 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate32_valid : certificate32.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate32,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate32,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 33 in the 9-atom cover, part 3 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate33_valid : certificate33.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate33,
      simplexGroup03_valid_and_cost.1,
      simplexGroup04_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate33,
      simplexGroup03_valid_and_cost.2,
      simplexGroup04_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 34 in the 9-atom cover, part 3 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate34_valid : certificate34.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate34,
      simplexGroup05_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate34,
      simplexGroup05_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 35 in the 9-atom cover, part 3 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate35_valid : certificate35.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate35,
      simplexGroup06_valid_and_cost.1,
      simplexGroup07_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate35,
      simplexGroup06_valid_and_cost.2,
      simplexGroup07_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 36 in the 9-atom cover, part 3 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate36_valid : certificate36.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate36,
      simplexGroup08_valid_and_cost.1,
      simplexGroup09_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate36,
      simplexGroup08_valid_and_cost.2,
      simplexGroup09_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 3. -/
noncomputable def cubeRootNineDirectPolytopesPart03 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate32, certificate33, certificate34, certificate35, certificate36]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 3). -/
theorem cubeRootNineDirectPolytopesPart03_valid :
    cubeRootNineDirectPolytopesPart03.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart03, List.all_cons, List.all_nil,
    certificate32_valid,
    certificate33_valid,
    certificate34_valid,
    certificate35_valid,
    certificate36_valid, Bool.and_self]

end LeanGoldbach
