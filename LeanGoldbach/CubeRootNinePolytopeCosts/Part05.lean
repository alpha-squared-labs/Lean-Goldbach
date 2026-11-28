/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part05.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part05.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part05.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part05.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part05.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part05.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part05.Group07
import LeanGoldbach.CubeRootNinePolytopeCosts.Part05.Certificate38Cover03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part05.Certificate38Cover04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part05.Certificate38Cover06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part05.Certificate38Cover07

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart05

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for row 38 cover branch 2 under its inherited cell and cut inequalities. -/
private theorem certificate38Cover02_checked : certificate38Cover02.check certificate38.simplices ((certificate38.constraints.map fun c i => (c.coefficient certificate38.row i : ℚ) - (c.rhsUnits certificate38.row : ℚ)/200) ++ [certificate38Cut01]) = true := by
  rw [certificate38Cover02, CubeRootPolytopeCutTree.check, certificate38Cover03_checked, certificate38Cover04_checked] <;> rfl
/-- The simplices for row 38 cover branch 5 under its inherited cell and cut inequalities. -/
private theorem certificate38Cover05_checked : certificate38Cover05.check certificate38.simplices ((certificate38.constraints.map fun c i => (c.coefficient certificate38.row i : ℚ) - (c.rhsUnits certificate38.row : ℚ)/200) ++ [fun i => -certificate38Cut01 i]) = true := by
  rw [certificate38Cover05, CubeRootPolytopeCutTree.check, certificate38Cover06_checked, certificate38Cover07_checked] <;> rfl
/-- The simplices for row 38 cover branch 1 under its inherited cell and cut inequalities. -/
private theorem certificate38Cover01_checked : certificate38Cover01.check certificate38.simplices (certificate38.constraints.map fun c i => (c.coefficient certificate38.row i : ℚ) - (c.rhsUnits certificate38.row : ℚ)/200) = true := by
  rw [certificate38Cover01, CubeRootPolytopeCutTree.check, certificate38Cover02_checked, certificate38Cover05_checked] <;> rfl
/-- The simplices for table row 38 in the 9-atom cover, part 5 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate38_valid : certificate38.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate38,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      simplexGroup03_valid_and_cost.1,
      simplexGroup04_valid_and_cost.1,
      simplexGroup05_valid_and_cost.1,
      simplexGroup06_valid_and_cost.1,
      simplexGroup07_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · exact certificate38Cover01_checked
  · simp only [certificate38,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      simplexGroup03_valid_and_cost.2,
      simplexGroup04_valid_and_cost.2,
      simplexGroup05_valid_and_cost.2,
      simplexGroup06_valid_and_cost.2,
      simplexGroup07_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 5. -/
noncomputable def cubeRootNineDirectPolytopesPart05 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate38]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 5). -/
theorem cubeRootNineDirectPolytopesPart05_valid :
    cubeRootNineDirectPolytopesPart05.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart05, List.all_cons, List.all_nil,
    certificate38_valid, Bool.and_self]

end LeanGoldbach
