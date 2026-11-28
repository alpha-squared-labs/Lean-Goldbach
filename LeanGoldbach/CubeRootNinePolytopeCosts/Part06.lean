/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part06.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part06.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part06.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part06.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part06.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part06.Group06

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart06

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for table row 39 in the 9-atom cover, part 6 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate39_valid : certificate39.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate39,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate39,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 40 in the 9-atom cover, part 6 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate40_valid : certificate40.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate40,
      simplexGroup03_valid_and_cost.1,
      simplexGroup04_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate40,
      simplexGroup03_valid_and_cost.2,
      simplexGroup04_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 41 in the 9-atom cover, part 6 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate41_valid : certificate41.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate41,
      simplexGroup05_valid_and_cost.1,
      simplexGroup06_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate41,
      simplexGroup05_valid_and_cost.2,
      simplexGroup06_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 6. -/
noncomputable def cubeRootNineDirectPolytopesPart06 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate39, certificate40, certificate41]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 6). -/
theorem cubeRootNineDirectPolytopesPart06_valid :
    cubeRootNineDirectPolytopesPart06.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart06, List.all_cons, List.all_nil,
    certificate39_valid,
    certificate40_valid,
    certificate41_valid, Bool.and_self]

end LeanGoldbach
