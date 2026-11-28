/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part23.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part23.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part23.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part23.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part23.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part23.Certificate87Cover03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part23.Certificate87Cover04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part23.Certificate87Cover05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part23.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part23.Group07
import LeanGoldbach.CubeRootNinePolytopeCosts.Part23.Group08

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart23

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for row 87 cover branch 2 under its inherited cell and cut inequalities. -/
private theorem certificate87Cover02_checked : certificate87Cover02.check certificate87.simplices ((certificate87.constraints.map fun c i => (c.coefficient certificate87.row i : ℚ) - (c.rhsUnits certificate87.row : ℚ)/200) ++ [certificate87Cut01]) = true := by
  rw [certificate87Cover02, CubeRootPolytopeCutTree.check, certificate87Cover03_checked, certificate87Cover04_checked] <;> rfl
/-- The simplices for row 87 cover branch 1 under its inherited cell and cut inequalities. -/
private theorem certificate87Cover01_checked : certificate87Cover01.check certificate87.simplices (certificate87.constraints.map fun c i => (c.coefficient certificate87.row i : ℚ) - (c.rhsUnits certificate87.row : ℚ)/200) = true := by
  rw [certificate87Cover01, CubeRootPolytopeCutTree.check, certificate87Cover02_checked, certificate87Cover05_checked] <;> rfl
/-- The simplices for table row 87 in the 9-atom cover, part 23 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate87_valid : certificate87.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate87,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      simplexGroup03_valid_and_cost.1,
      simplexGroup04_valid_and_cost.1,
      simplexGroup05_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · exact certificate87Cover01_checked
  · simp only [certificate87,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      simplexGroup03_valid_and_cost.2,
      simplexGroup04_valid_and_cost.2,
      simplexGroup05_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 88 in the 9-atom cover, part 23 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate88_valid : certificate88.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate88,
      simplexGroup06_valid_and_cost.1,
      simplexGroup07_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate88,
      simplexGroup06_valid_and_cost.2,
      simplexGroup07_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 89 in the 9-atom cover, part 23 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate89_valid : certificate89.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate89,
      simplexGroup08_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate89,
      simplexGroup08_valid_and_cost.2]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 23. -/
noncomputable def cubeRootNineDirectPolytopesPart23 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate87, certificate88, certificate89]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 23). -/
theorem cubeRootNineDirectPolytopesPart23_valid :
    cubeRootNineDirectPolytopesPart23.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart23, List.all_cons, List.all_nil,
    certificate87_valid,
    certificate88_valid,
    certificate89_valid, Bool.and_self]

end LeanGoldbach
