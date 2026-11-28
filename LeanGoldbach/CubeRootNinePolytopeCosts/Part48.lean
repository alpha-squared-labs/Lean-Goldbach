/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part48.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part48.Group02

namespace LeanGoldbach

open CubeRootNinePolytopePart48
/-- List of simplex covers with affine cuts for the 9-atom rows in part 48. -/
noncomputable def cubeRootNineDirectPolytopesPart48 : List (CubeRootPolytopeSimplexCertificate 8) :=
  cubeRootNineDirectPolytopesPart48Block0 ++
    cubeRootNineDirectPolytopesPart48Block1
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 48). -/
theorem cubeRootNineDirectPolytopesPart48_valid : cubeRootNineDirectPolytopesPart48.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart48, List.all_append,
    cubeRootNineDirectPolytopesPart48Block0_valid,
    cubeRootNineDirectPolytopesPart48Block1_valid, Bool.and_self]

end LeanGoldbach
