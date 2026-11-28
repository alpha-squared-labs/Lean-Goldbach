/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part10.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part10.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part10.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part10.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part10.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part10.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part10.Group07
import LeanGoldbach.CubeRootNinePolytopeCosts.Part10.Group08
import LeanGoldbach.CubeRootNinePolytopeCosts.Part10.Certificate46Cover02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part10.Certificate46Cover03

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart10

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for table row 45 in the 9-atom cover, part 10 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate45_valid : certificate45.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate45,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      simplexGroup03_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate45,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      simplexGroup03_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for row 46 cover branch 1 under its inherited cell and cut inequalities. -/
private theorem certificate46Cover01_checked : certificate46Cover01.check certificate46.simplices (certificate46.constraints.map fun c i => (c.coefficient certificate46.row i : ℚ) - (c.rhsUnits certificate46.row : ℚ)/200) = true := by
  rw [certificate46Cover01, CubeRootPolytopeCutTree.check, certificate46Cover02_checked, certificate46Cover03_checked] <;> rfl
/-- The simplices for table row 46 in the 9-atom cover, part 10 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate46_valid : certificate46.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate46,
      simplexGroup04_valid_and_cost.1,
      simplexGroup05_valid_and_cost.1,
      simplexGroup06_valid_and_cost.1,
      simplexGroup07_valid_and_cost.1,
      simplexGroup08_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · exact certificate46Cover01_checked
  · simp only [certificate46,
      simplexGroup04_valid_and_cost.2,
      simplexGroup05_valid_and_cost.2,
      simplexGroup06_valid_and_cost.2,
      simplexGroup07_valid_and_cost.2,
      simplexGroup08_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 10. -/
noncomputable def cubeRootNineDirectPolytopesPart10 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate45, certificate46]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 10). -/
theorem cubeRootNineDirectPolytopesPart10_valid :
    cubeRootNineDirectPolytopesPart10.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart10, List.all_cons, List.all_nil,
    certificate45_valid,
    certificate46_valid, Bool.and_self]

end LeanGoldbach
