/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part18.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part18.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part18.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part18.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part18.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part18.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part18.Group07

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart18

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for table row 72 in the 9-atom cover, part 18 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate72_valid : certificate72.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate72,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate72,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 73 in the 9-atom cover, part 18 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate73_valid : certificate73.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate73,
      simplexGroup03_valid_and_cost.1,
      simplexGroup04_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate73,
      simplexGroup03_valid_and_cost.2,
      simplexGroup04_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 74 in the 9-atom cover, part 18 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate74_valid : certificate74.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate74,
      simplexGroup05_valid_and_cost.1,
      simplexGroup06_valid_and_cost.1,
      simplexGroup07_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate74,
      simplexGroup05_valid_and_cost.2,
      simplexGroup06_valid_and_cost.2,
      simplexGroup07_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 18. -/
noncomputable def cubeRootNineDirectPolytopesPart18 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate72, certificate73, certificate74]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 18). -/
theorem cubeRootNineDirectPolytopesPart18_valid :
    cubeRootNineDirectPolytopesPart18.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart18, List.all_cons, List.all_nil,
    certificate72_valid,
    certificate73_valid,
    certificate74_valid, Bool.and_self]

end LeanGoldbach
