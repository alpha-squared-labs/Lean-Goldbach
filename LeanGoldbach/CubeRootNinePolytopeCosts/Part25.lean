/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part25.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part25.Group02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part25.Group03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part25.Group04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part25.Group05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part25.Group06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part25.Group07
import LeanGoldbach.CubeRootNinePolytopeCosts.Part25.Group08
import LeanGoldbach.CubeRootNinePolytopeCosts.Part25.Group09
import LeanGoldbach.CubeRootNinePolytopeCosts.Part25.Group10
import LeanGoldbach.CubeRootNinePolytopeCosts.Part25.Group11
import LeanGoldbach.CubeRootNinePolytopeCosts.Part25.Group12
import LeanGoldbach.CubeRootNinePolytopeCosts.Part25.Group13

/-! The complete checked cover and direct budget for the nine-factor row 92. -/

namespace LeanGoldbach

open CubeRootNinePolytopePart25

set_option maxHeartbeats 0
set_option maxRecDepth 20000
/-- The simplices for 9-atom row 92 are valid, cover its closed cell and meet its direct-density budget. -/
private theorem certificate_valid : certificate.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.valid_of_shards
  · simp only [certificate, List.all_append,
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
      simplexGroup13_valid_and_cost.1, Bool.and_self]
  · decide +kernel
  · simp only [certificate, List.map_append, List.sum_append,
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
      simplexGroup13_valid_and_cost.2]
    decide +kernel
/-- List of simplex covers with affine cuts for the 9-atom rows in part 25. -/
noncomputable def cubeRootNineDirectPolytopesPart25 : List (CubeRootPolytopeSimplexCertificate 8) :=
  [certificate]
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 25). -/
theorem cubeRootNineDirectPolytopesPart25_valid :
    cubeRootNineDirectPolytopesPart25.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart25, List.all_cons, List.all_nil, certificate_valid, Bool.and_self]

end LeanGoldbach
