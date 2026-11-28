/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part19.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part19.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part19.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part19.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part19.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part19.Group06

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart19

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for table row 75 in the 9-atom cover, part 19 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate75_valid : certificate75.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate75,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      simplexGroup03_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate75,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      simplexGroup03_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 76 in the 9-atom cover, part 19 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate76_valid : certificate76.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate76,
      simplexGroup04_valid_and_cost.1,
      simplexGroup05_valid_and_cost.1,
      simplexGroup06_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate76,
      simplexGroup04_valid_and_cost.2,
      simplexGroup05_valid_and_cost.2,
      simplexGroup06_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 19. -/
noncomputable def cubeRootNineDirectPolytopesPart19 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate75, certificate76]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 19). -/
theorem cubeRootNineDirectPolytopesPart19_valid :
    cubeRootNineDirectPolytopesPart19.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart19, List.all_cons, List.all_nil,
    certificate75_valid,
    certificate76_valid, Bool.and_self]

end LeanGoldbach
