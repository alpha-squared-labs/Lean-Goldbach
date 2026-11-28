/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Group07
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Group08
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Group09
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Group10
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Group11
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Group12
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Group13
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Group14
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Group15
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Group16
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Group17
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Group18
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Group19
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Certificate193Cover05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Certificate193Cover06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Certificate193Cover07
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Certificate193Cover10
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Certificate193Cover11
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Certificate193Cover13
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Certificate193Cover14
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Certificate193Cover18
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Certificate193Cover19
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Certificate193Cover22
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Certificate193Cover23
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Certificate193Cover25
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Certificate193Cover26
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Certificate193Cover28
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Certificate193Cover29

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart51

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for row 193 cover branch 4 under its inherited cell and cut inequalities. -/
private theorem certificate193Cover04_checked : certificate193Cover04.check certificate193.simplices ((((certificate193.constraints.map fun c i => (c.coefficient certificate193.row i : ℚ) - (c.rhsUnits certificate193.row : ℚ)/200) ++ [certificate193Cut01]) ++ [certificate193Cut02]) ++ [certificate193Cut03]) = true := by
  rw [certificate193Cover04, CubeRootPolytopeCutTree.check, certificate193Cover05_checked, certificate193Cover06_checked] <;> rfl
/-- The simplices for row 193 cover branch 3 under its inherited cell and cut inequalities. -/
private theorem certificate193Cover03_checked : certificate193Cover03.check certificate193.simplices (((certificate193.constraints.map fun c i => (c.coefficient certificate193.row i : ℚ) - (c.rhsUnits certificate193.row : ℚ)/200) ++ [certificate193Cut01]) ++ [certificate193Cut02]) = true := by
  rw [certificate193Cover03, CubeRootPolytopeCutTree.check, certificate193Cover04_checked, certificate193Cover07_checked] <;> rfl
/-- The simplices for row 193 cover branch 9 under its inherited cell and cut inequalities. -/
private theorem certificate193Cover09_checked : certificate193Cover09.check certificate193.simplices ((((certificate193.constraints.map fun c i => (c.coefficient certificate193.row i : ℚ) - (c.rhsUnits certificate193.row : ℚ)/200) ++ [certificate193Cut01]) ++ [fun i => -certificate193Cut02 i]) ++ [certificate193Cut08]) = true := by
  rw [certificate193Cover09, CubeRootPolytopeCutTree.check, certificate193Cover10_checked, certificate193Cover11_checked] <;> rfl
/-- The simplices for row 193 cover branch 12 under its inherited cell and cut inequalities. -/
private theorem certificate193Cover12_checked : certificate193Cover12.check certificate193.simplices ((((certificate193.constraints.map fun c i => (c.coefficient certificate193.row i : ℚ) - (c.rhsUnits certificate193.row : ℚ)/200) ++ [certificate193Cut01]) ++ [fun i => -certificate193Cut02 i]) ++ [fun i => -certificate193Cut08 i]) = true := by
  rw [certificate193Cover12, CubeRootPolytopeCutTree.check, certificate193Cover13_checked, certificate193Cover14_checked] <;> rfl
/-- The simplices for row 193 cover branch 8 under its inherited cell and cut inequalities. -/
private theorem certificate193Cover08_checked : certificate193Cover08.check certificate193.simplices (((certificate193.constraints.map fun c i => (c.coefficient certificate193.row i : ℚ) - (c.rhsUnits certificate193.row : ℚ)/200) ++ [certificate193Cut01]) ++ [fun i => -certificate193Cut02 i]) = true := by
  rw [certificate193Cover08, CubeRootPolytopeCutTree.check, certificate193Cover09_checked, certificate193Cover12_checked] <;> rfl
/-- The simplices for row 193 cover branch 2 under its inherited cell and cut inequalities. -/
private theorem certificate193Cover02_checked : certificate193Cover02.check certificate193.simplices ((certificate193.constraints.map fun c i => (c.coefficient certificate193.row i : ℚ) - (c.rhsUnits certificate193.row : ℚ)/200) ++ [certificate193Cut01]) = true := by
  rw [certificate193Cover02, CubeRootPolytopeCutTree.check, certificate193Cover03_checked, certificate193Cover08_checked] <;> rfl
/-- The simplices for row 193 cover branch 17 under its inherited cell and cut inequalities. -/
private theorem certificate193Cover17_checked : certificate193Cover17.check certificate193.simplices ((((certificate193.constraints.map fun c i => (c.coefficient certificate193.row i : ℚ) - (c.rhsUnits certificate193.row : ℚ)/200) ++ [fun i => -certificate193Cut01 i]) ++ [certificate193Cut15]) ++ [certificate193Cut16]) = true := by
  rw [certificate193Cover17, CubeRootPolytopeCutTree.check, certificate193Cover18_checked, certificate193Cover19_checked] <;> rfl
/-- The simplices for row 193 cover branch 21 under its inherited cell and cut inequalities. -/
private theorem certificate193Cover21_checked : certificate193Cover21.check certificate193.simplices (((((certificate193.constraints.map fun c i => (c.coefficient certificate193.row i : ℚ) - (c.rhsUnits certificate193.row : ℚ)/200) ++ [fun i => -certificate193Cut01 i]) ++ [certificate193Cut15]) ++ [fun i => -certificate193Cut16 i]) ++ [certificate193Cut20]) = true := by
  rw [certificate193Cover21, CubeRootPolytopeCutTree.check, certificate193Cover22_checked, certificate193Cover23_checked] <;> rfl
/-- The simplices for row 193 cover branch 24 under its inherited cell and cut inequalities. -/
private theorem certificate193Cover24_checked : certificate193Cover24.check certificate193.simplices (((((certificate193.constraints.map fun c i => (c.coefficient certificate193.row i : ℚ) - (c.rhsUnits certificate193.row : ℚ)/200) ++ [fun i => -certificate193Cut01 i]) ++ [certificate193Cut15]) ++ [fun i => -certificate193Cut16 i]) ++ [fun i => -certificate193Cut20 i]) = true := by
  rw [certificate193Cover24, CubeRootPolytopeCutTree.check, certificate193Cover25_checked, certificate193Cover26_checked] <;> rfl
/-- The simplices for row 193 cover branch 20 under its inherited cell and cut inequalities. -/
private theorem certificate193Cover20_checked : certificate193Cover20.check certificate193.simplices ((((certificate193.constraints.map fun c i => (c.coefficient certificate193.row i : ℚ) - (c.rhsUnits certificate193.row : ℚ)/200) ++ [fun i => -certificate193Cut01 i]) ++ [certificate193Cut15]) ++ [fun i => -certificate193Cut16 i]) = true := by
  rw [certificate193Cover20, CubeRootPolytopeCutTree.check, certificate193Cover21_checked, certificate193Cover24_checked] <;> rfl
/-- The simplices for row 193 cover branch 16 under its inherited cell and cut inequalities. -/
private theorem certificate193Cover16_checked : certificate193Cover16.check certificate193.simplices (((certificate193.constraints.map fun c i => (c.coefficient certificate193.row i : ℚ) - (c.rhsUnits certificate193.row : ℚ)/200) ++ [fun i => -certificate193Cut01 i]) ++ [certificate193Cut15]) = true := by
  rw [certificate193Cover16, CubeRootPolytopeCutTree.check, certificate193Cover17_checked, certificate193Cover20_checked] <;> rfl
/-- The simplices for row 193 cover branch 27 under its inherited cell and cut inequalities. -/
private theorem certificate193Cover27_checked : certificate193Cover27.check certificate193.simplices (((certificate193.constraints.map fun c i => (c.coefficient certificate193.row i : ℚ) - (c.rhsUnits certificate193.row : ℚ)/200) ++ [fun i => -certificate193Cut01 i]) ++ [fun i => -certificate193Cut15 i]) = true := by
  rw [certificate193Cover27, CubeRootPolytopeCutTree.check, certificate193Cover28_checked, certificate193Cover29_checked] <;> rfl
/-- The simplices for row 193 cover branch 15 under its inherited cell and cut inequalities. -/
private theorem certificate193Cover15_checked : certificate193Cover15.check certificate193.simplices ((certificate193.constraints.map fun c i => (c.coefficient certificate193.row i : ℚ) - (c.rhsUnits certificate193.row : ℚ)/200) ++ [fun i => -certificate193Cut01 i]) = true := by
  rw [certificate193Cover15, CubeRootPolytopeCutTree.check, certificate193Cover16_checked, certificate193Cover27_checked] <;> rfl
/-- The simplices for row 193 cover branch 1 under its inherited cell and cut inequalities. -/
private theorem certificate193Cover01_checked : certificate193Cover01.check certificate193.simplices (certificate193.constraints.map fun c i => (c.coefficient certificate193.row i : ℚ) - (c.rhsUnits certificate193.row : ℚ)/200) = true := by
  rw [certificate193Cover01, CubeRootPolytopeCutTree.check, certificate193Cover02_checked, certificate193Cover15_checked] <;> rfl
/-- The simplices for table row 193 in the 9-atom cover, part 51 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate193_valid : certificate193.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate193,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      simplexGroup03_valid_and_cost.1,
      simplexGroup04_valid_and_cost.1,
      simplexGroup05_valid_and_cost.1,
      simplexGroup06_valid_and_cost.1,
      simplexGroup07_valid_and_cost.1,
      simplexGroup08_valid_and_cost.1,
      simplexGroup09_valid_and_cost.1,
      simplexGroup10_valid_and_cost.1,
      simplexGroup11_valid_and_cost.1,
      simplexGroup12_valid_and_cost.1,
      simplexGroup13_valid_and_cost.1,
      simplexGroup14_valid_and_cost.1,
      simplexGroup15_valid_and_cost.1,
      simplexGroup16_valid_and_cost.1,
      simplexGroup17_valid_and_cost.1,
      simplexGroup18_valid_and_cost.1,
      simplexGroup19_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · exact certificate193Cover01_checked
  · simp only [certificate193,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      simplexGroup03_valid_and_cost.2,
      simplexGroup04_valid_and_cost.2,
      simplexGroup05_valid_and_cost.2,
      simplexGroup06_valid_and_cost.2,
      simplexGroup07_valid_and_cost.2,
      simplexGroup08_valid_and_cost.2,
      simplexGroup09_valid_and_cost.2,
      simplexGroup10_valid_and_cost.2,
      simplexGroup11_valid_and_cost.2,
      simplexGroup12_valid_and_cost.2,
      simplexGroup13_valid_and_cost.2,
      simplexGroup14_valid_and_cost.2,
      simplexGroup15_valid_and_cost.2,
      simplexGroup16_valid_and_cost.2,
      simplexGroup17_valid_and_cost.2,
      simplexGroup18_valid_and_cost.2,
      simplexGroup19_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 51. -/
noncomputable def cubeRootNineDirectPolytopesPart51 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate193]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 51). -/
theorem cubeRootNineDirectPolytopesPart51_valid :
    cubeRootNineDirectPolytopesPart51.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart51, List.all_cons, List.all_nil,
    certificate193_valid, Bool.and_self]

end LeanGoldbach
