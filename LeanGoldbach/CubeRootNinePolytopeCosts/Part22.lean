/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part22.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part22.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part22.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part22.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part22.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part22.Certificate85Cover02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part22.Certificate85Cover04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part22.Certificate85Cover05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part22.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part22.Group07

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart22

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for row 85 cover branch 3 under its inherited cell and cut inequalities. -/
private theorem certificate85Cover03_checked : certificate85Cover03.check certificate85.simplices ((certificate85.constraints.map fun c i => (c.coefficient certificate85.row i : ℚ) - (c.rhsUnits certificate85.row : ℚ)/200) ++ [fun i => -certificate85Cut01 i]) = true := by
  rw [certificate85Cover03, CubeRootPolytopeCutTree.check, certificate85Cover04_checked, certificate85Cover05_checked] <;> rfl
/-- The simplices for row 85 cover branch 1 under its inherited cell and cut inequalities. -/
private theorem certificate85Cover01_checked : certificate85Cover01.check certificate85.simplices (certificate85.constraints.map fun c i => (c.coefficient certificate85.row i : ℚ) - (c.rhsUnits certificate85.row : ℚ)/200) = true := by
  rw [certificate85Cover01, CubeRootPolytopeCutTree.check, certificate85Cover02_checked, certificate85Cover03_checked] <;> rfl
/-- The simplices for table row 85 in the 9-atom cover, part 22 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate85_valid : certificate85.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate85,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      simplexGroup03_valid_and_cost.1,
      simplexGroup04_valid_and_cost.1,
      simplexGroup05_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · exact certificate85Cover01_checked
  · simp only [certificate85,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      simplexGroup03_valid_and_cost.2,
      simplexGroup04_valid_and_cost.2,
      simplexGroup05_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 86 in the 9-atom cover, part 22 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate86_valid : certificate86.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate86,
      simplexGroup06_valid_and_cost.1,
      simplexGroup07_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate86,
      simplexGroup06_valid_and_cost.2,
      simplexGroup07_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 22. -/
noncomputable def cubeRootNineDirectPolytopesPart22 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate85, certificate86]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 22). -/
theorem cubeRootNineDirectPolytopesPart22_valid :
    cubeRootNineDirectPolytopesPart22.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart22, List.all_cons, List.all_nil,
    certificate85_valid,
    certificate86_valid, Bool.and_self]

end LeanGoldbach
