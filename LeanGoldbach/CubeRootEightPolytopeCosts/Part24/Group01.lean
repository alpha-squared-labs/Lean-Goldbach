/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part24.Data

namespace LeanGoldbach.CubeRootEightPolytopePart24

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192

set_option maxRecDepth 20000 in
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (8-atom rows in part 24, block 0). -/ theorem cubeRootEightDirectPolytopesPart24Block0_valid : cubeRootEightDirectPolytopesPart24Block0.all CubeRootPolytopeSimplexCertificate.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.all_valid_of_check
  decide +kernel

end LeanGoldbach.CubeRootEightPolytopePart24
