/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part39.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part39.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part39.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part39.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part39.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part39.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part39.Certificate132Cover03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part39.Certificate132Cover04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part39.Certificate132Cover05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part39.Group07
import LeanGoldbach.CubeRootNinePolytopeCosts.Part39.Group08
import LeanGoldbach.CubeRootNinePolytopeCosts.Part39.Group09

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart39

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for row 132 cover branch 2 under its inherited cell and cut inequalities. -/
private theorem certificate132Cover02_checked : certificate132Cover02.check certificate132.simplices ((certificate132.constraints.map fun c i => (c.coefficient certificate132.row i : ℚ) - (c.rhsUnits certificate132.row : ℚ)/200) ++ [certificate132Cut01]) = true := by
  rw [certificate132Cover02, CubeRootPolytopeCutTree.check, certificate132Cover03_checked, certificate132Cover04_checked] <;> rfl
/-- The simplices for row 132 cover branch 1 under its inherited cell and cut inequalities. -/
private theorem certificate132Cover01_checked : certificate132Cover01.check certificate132.simplices (certificate132.constraints.map fun c i => (c.coefficient certificate132.row i : ℚ) - (c.rhsUnits certificate132.row : ℚ)/200) = true := by
  rw [certificate132Cover01, CubeRootPolytopeCutTree.check, certificate132Cover02_checked, certificate132Cover05_checked] <;> rfl
/-- The simplices for table row 132 in the 9-atom cover, part 39 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate132_valid : certificate132.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate132,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      simplexGroup03_valid_and_cost.1,
      simplexGroup04_valid_and_cost.1,
      simplexGroup05_valid_and_cost.1,
      simplexGroup06_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · exact certificate132Cover01_checked
  · simp only [certificate132,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      simplexGroup03_valid_and_cost.2,
      simplexGroup04_valid_and_cost.2,
      simplexGroup05_valid_and_cost.2,
      simplexGroup06_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 133 in the 9-atom cover, part 39 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate133_valid : certificate133.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate133,
      simplexGroup07_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate133,
      simplexGroup07_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 134 in the 9-atom cover, part 39 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate134_valid : certificate134.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate134,
      simplexGroup08_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate134,
      simplexGroup08_valid_and_cost.2]
    decide +kernel
/-- The simplices for table row 135 in the 9-atom cover, part 39 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate135_valid : certificate135.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate135,
      simplexGroup09_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate135,
      simplexGroup09_valid_and_cost.2]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 39. -/
noncomputable def cubeRootNineDirectPolytopesPart39 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate132, certificate133, certificate134, certificate135]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 39). -/
theorem cubeRootNineDirectPolytopesPart39_valid :
    cubeRootNineDirectPolytopesPart39.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart39, List.all_cons, List.all_nil,
    certificate132_valid,
    certificate133_valid,
    certificate134_valid,
    certificate135_valid, Bool.and_self]

end LeanGoldbach
