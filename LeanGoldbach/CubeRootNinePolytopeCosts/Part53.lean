/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part53.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part53.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part53.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part53.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part53.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part53.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part53.Certificate197Cover02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part53.Certificate197Cover04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part53.Certificate197Cover06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part53.Certificate197Cover07

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart53

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for row 197 cover branch 5 under its inherited cell and cut inequalities. -/
private theorem certificate197Cover05_checked : certificate197Cover05.check certificate197.simplices (((certificate197.constraints.map fun c i => (c.coefficient certificate197.row i : ℚ) - (c.rhsUnits certificate197.row : ℚ)/200) ++ [fun i => -certificate197Cut01 i]) ++ [fun i => -certificate197Cut03 i]) = true := by
  rw [certificate197Cover05, CubeRootPolytopeCutTree.check, certificate197Cover06_checked, certificate197Cover07_checked] <;> rfl
/-- The simplices for row 197 cover branch 3 under its inherited cell and cut inequalities. -/
private theorem certificate197Cover03_checked : certificate197Cover03.check certificate197.simplices ((certificate197.constraints.map fun c i => (c.coefficient certificate197.row i : ℚ) - (c.rhsUnits certificate197.row : ℚ)/200) ++ [fun i => -certificate197Cut01 i]) = true := by
  rw [certificate197Cover03, CubeRootPolytopeCutTree.check, certificate197Cover04_checked, certificate197Cover05_checked] <;> rfl
/-- The simplices for row 197 cover branch 1 under its inherited cell and cut inequalities. -/
private theorem certificate197Cover01_checked : certificate197Cover01.check certificate197.simplices (certificate197.constraints.map fun c i => (c.coefficient certificate197.row i : ℚ) - (c.rhsUnits certificate197.row : ℚ)/200) = true := by
  rw [certificate197Cover01, CubeRootPolytopeCutTree.check, certificate197Cover02_checked, certificate197Cover03_checked] <;> rfl
/-- The simplices for table row 197 in the 9-atom cover, part 53 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate197_valid : certificate197.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate197,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      simplexGroup03_valid_and_cost.1,
      simplexGroup04_valid_and_cost.1,
      simplexGroup05_valid_and_cost.1,
      simplexGroup06_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · exact certificate197Cover01_checked
  · simp only [certificate197,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      simplexGroup03_valid_and_cost.2,
      simplexGroup04_valid_and_cost.2,
      simplexGroup05_valid_and_cost.2,
      simplexGroup06_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 53. -/
noncomputable def cubeRootNineDirectPolytopesPart53 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate197]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 53). -/
theorem cubeRootNineDirectPolytopesPart53_valid :
    cubeRootNineDirectPolytopesPart53.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart53, List.all_cons, List.all_nil,
    certificate197_valid, Bool.and_self]

end LeanGoldbach
