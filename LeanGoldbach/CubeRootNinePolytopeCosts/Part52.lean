/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part52.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part52.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part52.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part52.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part52.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part52.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part52.Group07
import LeanGoldbach.CubeRootNinePolytopeCosts.Part52.Certificate195Cover02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part52.Certificate195Cover03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part52.Group08

/-! Verified covers and budgets for the nine-factor rows of this block. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart52

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for table row 194 in the 9-atom cover, part 52 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate194_valid : certificate194.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate194,
      simplexGroup01_valid_and_cost.1,
      simplexGroup02_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · decide +kernel
  · simp only [certificate194,
      simplexGroup01_valid_and_cost.2,
      simplexGroup02_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for row 195 cover branch 1 under its inherited cell and cut inequalities. -/
private theorem certificate195Cover01_checked : certificate195Cover01.check certificate195.simplices (certificate195.constraints.map fun c i => (c.coefficient certificate195.row i : ℚ) - (c.rhsUnits certificate195.row : ℚ)/200) = true := by
  rw [certificate195Cover01, CubeRootPolytopeCutTree.check, certificate195Cover02_checked, certificate195Cover03_checked] <;> rfl
/-- The simplices for table row 195 in the 9-atom cover, part 52 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate195_valid : certificate195.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate195,
      simplexGroup03_valid_and_cost.1,
      simplexGroup04_valid_and_cost.1,
      simplexGroup05_valid_and_cost.1,
      simplexGroup06_valid_and_cost.1,
      simplexGroup07_valid_and_cost.1,
      List.all_append,
      Bool.and_self]
  · exact certificate195Cover01_checked
  · simp only [certificate195,
      simplexGroup03_valid_and_cost.2,
      simplexGroup04_valid_and_cost.2,
      simplexGroup05_valid_and_cost.2,
      simplexGroup06_valid_and_cost.2,
      simplexGroup07_valid_and_cost.2,
      List.map_append,
      List.sum_append]
    decide +kernel
/-- The simplices for table row 196 in the 9-atom cover, part 52 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate196_valid : certificate196.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate196,
      simplexGroup08_valid_and_cost.1]
  · decide +kernel
  · simp only [certificate196,
      simplexGroup08_valid_and_cost.2]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 52. -/
noncomputable def cubeRootNineDirectPolytopesPart52 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate194, certificate195, certificate196]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 52). -/
theorem cubeRootNineDirectPolytopesPart52_valid :
    cubeRootNineDirectPolytopesPart52.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart52, List.all_cons, List.all_nil,
    certificate194_valid,
    certificate195_valid,
    certificate196_valid, Bool.and_self]

end LeanGoldbach
