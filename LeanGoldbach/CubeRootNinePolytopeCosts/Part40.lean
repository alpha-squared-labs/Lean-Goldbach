/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part40.Group01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part40.Group02

namespace LeanGoldbach

open CubeRootNinePolytopePart40
/-- List of simplex covers with affine cuts for the 9-atom rows in part 40. -/
noncomputable def cubeRootNineDirectPolytopesPart40 : List (CubeRootPolytopeSimplexCertificate 8) :=
  cubeRootNineDirectPolytopesPart40Block0 ++
    cubeRootNineDirectPolytopesPart40Block1
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 40). -/
theorem cubeRootNineDirectPolytopesPart40_valid : cubeRootNineDirectPolytopesPart40.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopesPart40, List.all_append,
    cubeRootNineDirectPolytopesPart40Block0_valid,
    cubeRootNineDirectPolytopesPart40Block1_valid, Bool.and_self]

end LeanGoldbach
