/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part24.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part24.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part24.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part24.Certificate90Cover02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part24.Certificate90Cover03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part24.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part24.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part24.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part24.Certificate91Cover02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part24.Certificate91Cover03

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart24

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for row 90 cover branch 1 under its inherited cell and cut inequalities. -/
private theorem certificate90Cover01_checked : certificate90Cover01.check certificate90.simplices (certificate90.constraints.map fun c i => (c.coefficient certificate90.row i : ℚ) - (c.rhsUnits certificate90.row : ℚ)/200) = true := by
  rw [certificate90Cover01, CubeRootPolytopeCutTree.check, certificate90Cover02_checked, certificate90Cover03_checked] <;> rfl
/-- The simplices for table row 90 in the 9-atom cover, part 24 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate90_valid : certificate90.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate90,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      simplexGroup03_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · exact certificate90Cover01_checked
  · simp only [certificate90,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      simplexGroup03_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for row 91 cover branch 1 under its inherited cell and cut inequalities. -/
private theorem certificate91Cover01_checked : certificate91Cover01.check certificate91.simplices (certificate91.constraints.map fun c i => (c.coefficient certificate91.row i : ℚ) - (c.rhsUnits certificate91.row : ℚ)/200) = true := by
  rw [certificate91Cover01, CubeRootPolytopeCutTree.check, certificate91Cover02_checked, certificate91Cover03_checked] <;> rfl
/-- The simplices for table row 91 in the 9-atom cover, part 24 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate91_valid : certificate91.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate91,
      simplexGroup04_valid_and_cost.1,
      simplexGroup05_valid_and_cost.1,
      simplexGroup06_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · exact certificate91Cover01_checked
  · simp only [certificate91,
      simplexGroup04_valid_and_cost.2,
      simplexGroup05_valid_and_cost.2,
      simplexGroup06_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 24. -/
noncomputable def cubeRootNineDirectPolytopesPart24 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate90, certificate91]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 24). -/
theorem cubeRootNineDirectPolytopesPart24_valid :
    cubeRootNineDirectPolytopesPart24.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart24, List.all_cons, List.all_nil,
    certificate90_valid,
    certificate91_valid, Bool.and_self]

end LeanGoldbach
