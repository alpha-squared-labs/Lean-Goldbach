/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part56.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part56.Group02

namespace LeanGoldbach

open CubeRootNinePolytopePart56
/-- List of simplex covers with affine cuts for the 9-atom rows in part 56. -/
noncomputable def cubeRootNineDirectPolytopesPart56 : List (CubeRootPolytopeSimplexCertificate 8) :=
  cubeRootNineDirectPolytopesPart56Block0 ++
    cubeRootNineDirectPolytopesPart56Block1
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 56). -/
theorem cubeRootNineDirectPolytopesPart56_valid : cubeRootNineDirectPolytopesPart56.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart56, List.all_append,
    cubeRootNineDirectPolytopesPart56Block0_valid,
    cubeRootNineDirectPolytopesPart56Block1_valid, Bool.and_self]

end LeanGoldbach
