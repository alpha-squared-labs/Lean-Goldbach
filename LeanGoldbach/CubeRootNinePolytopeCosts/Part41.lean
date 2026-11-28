/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part41.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part41.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part41.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part41.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part41.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part41.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part41.Group07
import LeanGoldbach.CubeRootNinePolytopeCosts.Part41.Group08
import LeanGoldbach.CubeRootNinePolytopeCosts.Part41.Certificate151Cover02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part41.Certificate151Cover03

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart41

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for table row 149 in the 9-atom cover, part 41 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate149_valid : certificate149.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate149,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      simplexGroup03_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate149,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      simplexGroup03_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 150 in the 9-atom cover, part 41 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate150_valid : certificate150.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate150,
      simplexGroup04_valid_and_cost.1,
      simplexGroup05_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate150,
      simplexGroup04_valid_and_cost.2,
      simplexGroup05_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for row 151 cover branch 1 under its inherited cell and cut inequalities. -/
private theorem certificate151Cover01_checked : certificate151Cover01.check certificate151.simplices (certificate151.constraints.map fun c i => (c.coefficient certificate151.row i : ℚ) - (c.rhsUnits certificate151.row : ℚ)/200) = true := by
  rw [certificate151Cover01, CubeRootPolytopeCutTree.check, certificate151Cover02_checked, certificate151Cover03_checked] <;> rfl
/-- The simplices for table row 151 in the 9-atom cover, part 41 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate151_valid : certificate151.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate151,
      simplexGroup06_valid_and_cost.1,
      simplexGroup07_valid_and_cost.1,
      simplexGroup08_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · exact certificate151Cover01_checked
  · simp only [certificate151,
      simplexGroup06_valid_and_cost.2,
      simplexGroup07_valid_and_cost.2,
      simplexGroup08_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 41. -/
noncomputable def cubeRootNineDirectPolytopesPart41 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate149, certificate150, certificate151]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 41). -/
theorem cubeRootNineDirectPolytopesPart41_valid :
    cubeRootNineDirectPolytopesPart41.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart41, List.all_cons, List.all_nil,
    certificate149_valid,
    certificate150_valid,
    certificate151_valid, Bool.and_self]

end LeanGoldbach
