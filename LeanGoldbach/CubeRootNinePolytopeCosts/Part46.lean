/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part46.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part46.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part46.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part46.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part46.Certificate166Cover02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part46.Certificate166Cover03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part46.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part46.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part46.Group07
import LeanGoldbach.CubeRootNinePolytopeCosts.Part46.Group08
import LeanGoldbach.CubeRootNinePolytopeCosts.Part46.Certificate167Cover02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part46.Certificate167Cover03

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart46

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for row 166 cover branch 1 under its inherited cell and cut inequalities. -/
private theorem certificate166Cover01_checked : certificate166Cover01.check certificate166.simplices (certificate166.constraints.map fun c i => (c.coefficient certificate166.row i : ℚ) - (c.rhsUnits certificate166.row : ℚ)/200) = true := by
  rw [certificate166Cover01, CubeRootPolytopeCutTree.check, certificate166Cover02_checked, certificate166Cover03_checked] <;> rfl
/-- The simplices for table row 166 in the 9-atom cover, part 46 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate166_valid : certificate166.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate166,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      simplexGroup03_valid_and_cost.1,
      simplexGroup04_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · exact certificate166Cover01_checked
  · simp only [certificate166,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      simplexGroup03_valid_and_cost.2,
      simplexGroup04_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for row 167 cover branch 1 under its inherited cell and cut inequalities. -/
private theorem certificate167Cover01_checked : certificate167Cover01.check certificate167.simplices (certificate167.constraints.map fun c i => (c.coefficient certificate167.row i : ℚ) - (c.rhsUnits certificate167.row : ℚ)/200) = true := by
  rw [certificate167Cover01, CubeRootPolytopeCutTree.check, certificate167Cover02_checked, certificate167Cover03_checked] <;> rfl
/-- The simplices for table row 167 in the 9-atom cover, part 46 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate167_valid : certificate167.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate167,
      simplexGroup05_valid_and_cost.1,
      simplexGroup06_valid_and_cost.1,
      simplexGroup07_valid_and_cost.1,
      simplexGroup08_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · exact certificate167Cover01_checked
  · simp only [certificate167,
      simplexGroup05_valid_and_cost.2,
      simplexGroup06_valid_and_cost.2,
      simplexGroup07_valid_and_cost.2,
      simplexGroup08_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 46. -/
noncomputable def cubeRootNineDirectPolytopesPart46 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate166, certificate167]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 46). -/
theorem cubeRootNineDirectPolytopesPart46_valid :
    cubeRootNineDirectPolytopesPart46.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart46, List.all_cons, List.all_nil,
    certificate166_valid,
    certificate167_valid, Bool.and_self]

end LeanGoldbach
