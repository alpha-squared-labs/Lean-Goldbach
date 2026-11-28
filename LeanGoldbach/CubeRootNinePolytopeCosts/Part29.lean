/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part29.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part29.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part29.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part29.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part29.Certificate97Cover02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part29.Certificate97Cover03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part29.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part29.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part29.Group07
import LeanGoldbach.CubeRootNinePolytopeCosts.Part29.Group08
import LeanGoldbach.CubeRootNinePolytopeCosts.Part29.Group09

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart29

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for row 97 cover branch 1 under its inherited cell and cut inequalities. -/
private theorem certificate97Cover01_checked : certificate97Cover01.check certificate97.simplices (certificate97.constraints.map fun c i => (c.coefficient certificate97.row i : ℚ) - (c.rhsUnits certificate97.row : ℚ)/200) = true := by
  rw [certificate97Cover01, CubeRootPolytopeCutTree.check, certificate97Cover02_checked, certificate97Cover03_checked] <;> rfl
/-- The simplices for table row 97 in the 9-atom cover, part 29 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate97_valid : certificate97.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate97,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      simplexGroup03_valid_and_cost.1,
      simplexGroup04_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · exact certificate97Cover01_checked
  · simp only [certificate97,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      simplexGroup03_valid_and_cost.2,
      simplexGroup04_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 98 in the 9-atom cover, part 29 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate98_valid : certificate98.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate98,
      simplexGroup05_valid_and_cost.1,
      simplexGroup06_valid_and_cost.1,
      simplexGroup07_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate98,
      simplexGroup05_valid_and_cost.2,
      simplexGroup06_valid_and_cost.2,
      simplexGroup07_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 99 in the 9-atom cover, part 29 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate99_valid : certificate99.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate99,
      simplexGroup08_valid_and_cost.1,
      simplexGroup09_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate99,
      simplexGroup08_valid_and_cost.2,
      simplexGroup09_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 29. -/
noncomputable def cubeRootNineDirectPolytopesPart29 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate97, certificate98, certificate99]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 29). -/
theorem cubeRootNineDirectPolytopesPart29_valid :
    cubeRootNineDirectPolytopesPart29.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart29, List.all_cons, List.all_nil,
    certificate97_valid,
    certificate98_valid,
    certificate99_valid, Bool.and_self]

end LeanGoldbach
