/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part33.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part33.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part33.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part33.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part33.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part33.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part33.Group07
import LeanGoldbach.CubeRootNinePolytopeCosts.Part33.Group08
import LeanGoldbach.CubeRootNinePolytopeCosts.Part33.Group09
import LeanGoldbach.CubeRootNinePolytopeCosts.Part33.Group10

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart33

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for table row 105 in the 9-atom cover, part 33 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate105_valid : certificate105.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate105,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      simplexGroup03_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate105,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      simplexGroup03_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 106 in the 9-atom cover, part 33 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate106_valid : certificate106.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate106,
      simplexGroup04_valid_and_cost.1,
      simplexGroup05_valid_and_cost.1,
      simplexGroup06_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate106,
      simplexGroup04_valid_and_cost.2,
      simplexGroup05_valid_and_cost.2,
      simplexGroup06_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 107 in the 9-atom cover, part 33 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate107_valid : certificate107.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate107,
      simplexGroup07_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate107,
      simplexGroup07_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 108 in the 9-atom cover, part 33 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate108_valid : certificate108.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate108,
      simplexGroup08_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate108,
      simplexGroup08_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 110 in the 9-atom cover, part 33 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate110_valid : certificate110.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate110,
      simplexGroup09_valid_and_cost.1,
      simplexGroup10_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate110,
      simplexGroup09_valid_and_cost.2,
      simplexGroup10_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 33. -/
noncomputable def cubeRootNineDirectPolytopesPart33 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate105, certificate106, certificate107, certificate108, certificate110]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 33). -/
theorem cubeRootNineDirectPolytopesPart33_valid :
    cubeRootNineDirectPolytopesPart33.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart33, List.all_cons, List.all_nil,
    certificate105_valid,
    certificate106_valid,
    certificate107_valid,
    certificate108_valid,
    certificate110_valid, Bool.and_self]

end LeanGoldbach
