/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part07.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part07.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part07.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part07.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part07.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part07.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part07.Certificate42Cover03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part07.Certificate42Cover04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part07.Certificate42Cover06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part07.Certificate42Cover07

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart07

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for row 42 cover branch 2 under its inherited cell and cut inequalities. -/
private theorem certificate42Cover02_checked : certificate42Cover02.check certificate42.simplices ((certificate42.constraints.map fun c i => (c.coefficient certificate42.row i : ℚ) - (c.rhsUnits certificate42.row : ℚ)/200) ++ [certificate42Cut01]) = true := by
  rw [certificate42Cover02, CubeRootPolytopeCutTree.check, certificate42Cover03_checked, certificate42Cover04_checked] <;> rfl
/-- The simplices for row 42 cover branch 5 under its inherited cell and cut inequalities. -/
private theorem certificate42Cover05_checked : certificate42Cover05.check certificate42.simplices ((certificate42.constraints.map fun c i => (c.coefficient certificate42.row i : ℚ) - (c.rhsUnits certificate42.row : ℚ)/200) ++ [fun i => -certificate42Cut01 i]) = true := by
  rw [certificate42Cover05, CubeRootPolytopeCutTree.check, certificate42Cover06_checked, certificate42Cover07_checked] <;> rfl
/-- The simplices for row 42 cover branch 1 under its inherited cell and cut inequalities. -/
private theorem certificate42Cover01_checked : certificate42Cover01.check certificate42.simplices (certificate42.constraints.map fun c i => (c.coefficient certificate42.row i : ℚ) - (c.rhsUnits certificate42.row : ℚ)/200) = true := by
  rw [certificate42Cover01, CubeRootPolytopeCutTree.check, certificate42Cover02_checked, certificate42Cover05_checked] <;> rfl
/-- The simplices for table row 42 in the 9-atom cover, part 7 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate42_valid : certificate42.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate42,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      simplexGroup03_valid_and_cost.1,
      simplexGroup04_valid_and_cost.1,
      simplexGroup05_valid_and_cost.1,
      simplexGroup06_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · exact certificate42Cover01_checked
  · simp only [certificate42,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      simplexGroup03_valid_and_cost.2,
      simplexGroup04_valid_and_cost.2,
      simplexGroup05_valid_and_cost.2,
      simplexGroup06_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 7. -/
noncomputable def cubeRootNineDirectPolytopesPart07 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate42]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 7). -/
theorem cubeRootNineDirectPolytopesPart07_valid :
    cubeRootNineDirectPolytopesPart07.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart07, List.all_cons, List.all_nil,
    certificate42_valid, Bool.and_self]

end LeanGoldbach
