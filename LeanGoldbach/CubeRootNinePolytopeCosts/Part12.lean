/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part12.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part12.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part12.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part12.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part12.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part12.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part12.Group07
import LeanGoldbach.CubeRootNinePolytopeCosts.Part12.Certificate51Cover02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part12.Certificate51Cover03

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart12

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for table row 49 in the 9-atom cover, part 12 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate49_valid : certificate49.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate49,
      simplexGroup01_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate49,
      simplexGroup01_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 50 in the 9-atom cover, part 12 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate50_valid : certificate50.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate50,
      simplexGroup02_valid_and_cost.1,
      simplexGroup03_valid_and_cost.1,
      simplexGroup04_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate50,
      simplexGroup02_valid_and_cost.2,
      simplexGroup03_valid_and_cost.2,
      simplexGroup04_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for row 51 cover branch 1 under its inherited cell and cut inequalities. -/
private theorem certificate51Cover01_checked : certificate51Cover01.check certificate51.simplices (certificate51.constraints.map fun c i => (c.coefficient certificate51.row i : ℚ) - (c.rhsUnits certificate51.row : ℚ)/200) = true := by
  rw [certificate51Cover01, CubeRootPolytopeCutTree.check, certificate51Cover02_checked, certificate51Cover03_checked] <;> rfl
/-- The simplices for table row 51 in the 9-atom cover, part 12 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate51_valid : certificate51.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate51,
      simplexGroup05_valid_and_cost.1,
      simplexGroup06_valid_and_cost.1,
      simplexGroup07_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · exact certificate51Cover01_checked
  · simp only [certificate51,
      simplexGroup05_valid_and_cost.2,
      simplexGroup06_valid_and_cost.2,
      simplexGroup07_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 12. -/
noncomputable def cubeRootNineDirectPolytopesPart12 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate49, certificate50, certificate51]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 12). -/
theorem cubeRootNineDirectPolytopesPart12_valid :
    cubeRootNineDirectPolytopesPart12.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart12, List.all_cons, List.all_nil,
    certificate49_valid,
    certificate50_valid,
    certificate51_valid, Bool.and_self]

end LeanGoldbach
