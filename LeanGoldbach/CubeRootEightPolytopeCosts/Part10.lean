/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part10.Group01
import LeanGoldbach.CubeRootEightPolytopeCosts.Part10.Group02
import LeanGoldbach.CubeRootEightPolytopeCosts.Part10.Group03
import LeanGoldbach.CubeRootEightPolytopeCosts.Part10.Group04
import LeanGoldbach.CubeRootEightPolytopeCosts.Part10.Group05
import LeanGoldbach.CubeRootEightPolytopeCosts.Part10.Group06
import LeanGoldbach.CubeRootEightPolytopeCosts.Part10.Group07
import LeanGoldbach.CubeRootEightPolytopeCosts.Part10.Group08

/-! Verified covers and budgets for the eight-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootEightPolytopePart10

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for table row 86 in the 8-atom cover, part 10 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate86_valid : certificate86.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate86,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate86,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 87 in the 8-atom cover, part 10 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate87_valid : certificate87.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate87,
      simplexGroup03_valid_and_cost.1,
      simplexGroup04_valid_and_cost.1,
      simplexGroup05_valid_and_cost.1,
      simplexGroup06_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate87,
      simplexGroup03_valid_and_cost.2,
      simplexGroup04_valid_and_cost.2,
      simplexGroup05_valid_and_cost.2,
      simplexGroup06_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 88 in the 8-atom cover, part 10 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate88_valid : certificate88.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate88,
      simplexGroup07_valid_and_cost.1,
      simplexGroup08_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate88,
      simplexGroup07_valid_and_cost.2,
      simplexGroup08_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- List of simplex covers with affine cuts for the 8-atom rows in part 10. -/
def cubeRootEightDirectPolytopesPart10 : List (CubeRootPolytopeSimplexCertificate 7) :=
  [certificate86, certificate87, certificate88]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (8-atom rows in part 10). -/
theorem cubeRootEightDirectPolytopesPart10_valid :
    cubeRootEightDirectPolytopesPart10.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootEightDirectPolytopesPart10, List.all_cons, List.all_nil,
    certificate86_valid,
    certificate87_valid,
    certificate88_valid, Bool.and_self]

end LeanGoldbach
