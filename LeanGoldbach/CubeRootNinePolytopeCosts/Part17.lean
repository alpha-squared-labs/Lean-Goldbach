/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part17.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part17.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part17.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part17.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part17.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part17.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part17.Group07
import LeanGoldbach.CubeRootNinePolytopeCosts.Part17.Group08
import LeanGoldbach.CubeRootNinePolytopeCosts.Part17.Certificate71Cover02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part17.Certificate71Cover03

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart17

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for table row 69 in the 9-atom cover, part 17 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate69_valid : certificate69.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate69,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate69,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 70 in the 9-atom cover, part 17 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate70_valid : certificate70.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate70,
      simplexGroup03_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate70,
      simplexGroup03_valid_and_cost.2]
    decide +kernel
/-- The simplices for row 71 cover branch 1 under its inherited cell and cut inequalities. -/
private theorem certificate71Cover01_checked : certificate71Cover01.check certificate71.simplices (certificate71.constraints.map fun c i => (c.coefficient certificate71.row i : ℚ) - (c.rhsUnits certificate71.row : ℚ)/200) = true := by
  rw [certificate71Cover01, CubeRootPolytopeCutTree.check, certificate71Cover02_checked, certificate71Cover03_checked] <;> rfl
/-- The simplices for table row 71 in the 9-atom cover, part 17 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate71_valid : certificate71.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate71,
      simplexGroup04_valid_and_cost.1,
      simplexGroup05_valid_and_cost.1,
      simplexGroup06_valid_and_cost.1,
      simplexGroup07_valid_and_cost.1,
      simplexGroup08_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · exact certificate71Cover01_checked
  · simp only [certificate71,
      simplexGroup04_valid_and_cost.2,
      simplexGroup05_valid_and_cost.2,
      simplexGroup06_valid_and_cost.2,
      simplexGroup07_valid_and_cost.2,
      simplexGroup08_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 17. -/
noncomputable def cubeRootNineDirectPolytopesPart17 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate69, certificate70, certificate71]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 17). -/
theorem cubeRootNineDirectPolytopesPart17_valid :
    cubeRootNineDirectPolytopesPart17.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart17, List.all_cons, List.all_nil,
    certificate69_valid,
    certificate70_valid,
    certificate71_valid, Bool.and_self]

end LeanGoldbach
