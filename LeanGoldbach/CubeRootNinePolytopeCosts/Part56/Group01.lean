/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part56.Data

namespace LeanGoldbach.CubeRootNinePolytopePart56

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192

set_option maxRecDepth 20000 in
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows in part 56, block 0). -/ theorem cubeRootNineDirectPolytopesPart56Block0_valid : cubeRootNineDirectPolytopesPart56Block0.all CubeRootPolytopeSimplexCertificate.valid = true := by
  apply CubeRootPolytopeSimplexCertificate.all_valid_of_check
  decide +kernel

end LeanGoldbach.CubeRootNinePolytopePart56
