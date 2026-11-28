/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part01
import LeanGoldbach.CubeRootEightPolytopeCosts.Part02
import LeanGoldbach.CubeRootEightPolytopeCosts.Part03
import LeanGoldbach.CubeRootEightPolytopeCosts.Part04
import LeanGoldbach.CubeRootEightPolytopeCosts.Part05
import LeanGoldbach.CubeRootEightPolytopeCosts.Part06
import LeanGoldbach.CubeRootEightPolytopeCosts.Part07
import LeanGoldbach.CubeRootEightPolytopeCosts.Part08
import LeanGoldbach.CubeRootEightPolytopeCosts.Part09
import LeanGoldbach.CubeRootEightPolytopeCosts.Part10
import LeanGoldbach.CubeRootEightPolytopeCosts.Part11
import LeanGoldbach.CubeRootEightPolytopeCosts.Part12
import LeanGoldbach.CubeRootEightPolytopeCosts.Part13
import LeanGoldbach.CubeRootEightPolytopeCosts.Part14
import LeanGoldbach.CubeRootEightPolytopeCosts.Part15
import LeanGoldbach.CubeRootEightPolytopeCosts.Part16
import LeanGoldbach.CubeRootEightPolytopeCosts.Part17
import LeanGoldbach.CubeRootEightPolytopeCosts.Part18
import LeanGoldbach.CubeRootEightPolytopeCosts.Part19
import LeanGoldbach.CubeRootEightPolytopeCosts.Part20
import LeanGoldbach.CubeRootEightPolytopeCosts.Part21
import LeanGoldbach.CubeRootEightPolytopeCosts.Part22
import LeanGoldbach.CubeRootEightPolytopeCosts.Part23
import LeanGoldbach.CubeRootEightPolytopeCosts.Part24
import LeanGoldbach.CubeRootEightPolytopeCosts.Part25
import LeanGoldbach.CubeRootEightPolytopeCosts.Part26
import LeanGoldbach.CubeRootEightPolytopeCosts.Part27
import LeanGoldbach.CubeRootEightPolytopeCosts.Part28

/-! The checked affine covers for this arity. -/

namespace LeanGoldbach
/-- List of simplex covers with affine cuts for the 8-atom rows. -/
def cubeRootEightDirectPolytopes : List (CubeRootPolytopeSimplexCertificate 7) :=
  cubeRootEightDirectPolytopesPart01 ++
    cubeRootEightDirectPolytopesPart02 ++
    cubeRootEightDirectPolytopesPart03 ++
    cubeRootEightDirectPolytopesPart04 ++
    cubeRootEightDirectPolytopesPart05 ++
    cubeRootEightDirectPolytopesPart06 ++
    cubeRootEightDirectPolytopesPart07 ++
    cubeRootEightDirectPolytopesPart08 ++
    cubeRootEightDirectPolytopesPart09 ++
    cubeRootEightDirectPolytopesPart10 ++
    cubeRootEightDirectPolytopesPart11 ++
    cubeRootEightDirectPolytopesPart12 ++
    cubeRootEightDirectPolytopesPart13 ++
    cubeRootEightDirectPolytopesPart14 ++
    cubeRootEightDirectPolytopesPart15 ++
    cubeRootEightDirectPolytopesPart16 ++
    cubeRootEightDirectPolytopesPart17 ++
    cubeRootEightDirectPolytopesPart18 ++
    cubeRootEightDirectPolytopesPart19 ++
    cubeRootEightDirectPolytopesPart20 ++
    cubeRootEightDirectPolytopesPart21 ++
    cubeRootEightDirectPolytopesPart22 ++
    cubeRootEightDirectPolytopesPart23 ++
    cubeRootEightDirectPolytopesPart24 ++
    cubeRootEightDirectPolytopesPart25 ++
    cubeRootEightDirectPolytopesPart26 ++
    cubeRootEightDirectPolytopesPart27 ++
    cubeRootEightDirectPolytopesPart28
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (8-atom rows). -/
theorem cubeRootEightDirectPolytopes_valid : cubeRootEightDirectPolytopes.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootEightDirectPolytopes, List.all_append,
    cubeRootEightDirectPolytopesPart01_valid,
    cubeRootEightDirectPolytopesPart02_valid,
    cubeRootEightDirectPolytopesPart03_valid,
    cubeRootEightDirectPolytopesPart04_valid,
    cubeRootEightDirectPolytopesPart05_valid,
    cubeRootEightDirectPolytopesPart06_valid,
    cubeRootEightDirectPolytopesPart07_valid,
    cubeRootEightDirectPolytopesPart08_valid,
    cubeRootEightDirectPolytopesPart09_valid,
    cubeRootEightDirectPolytopesPart10_valid,
    cubeRootEightDirectPolytopesPart11_valid,
    cubeRootEightDirectPolytopesPart12_valid,
    cubeRootEightDirectPolytopesPart13_valid,
    cubeRootEightDirectPolytopesPart14_valid,
    cubeRootEightDirectPolytopesPart15_valid,
    cubeRootEightDirectPolytopesPart16_valid,
    cubeRootEightDirectPolytopesPart17_valid,
    cubeRootEightDirectPolytopesPart18_valid,
    cubeRootEightDirectPolytopesPart19_valid,
    cubeRootEightDirectPolytopesPart20_valid,
    cubeRootEightDirectPolytopesPart21_valid,
    cubeRootEightDirectPolytopesPart22_valid,
    cubeRootEightDirectPolytopesPart23_valid,
    cubeRootEightDirectPolytopesPart24_valid,
    cubeRootEightDirectPolytopesPart25_valid,
    cubeRootEightDirectPolytopesPart26_valid,
    cubeRootEightDirectPolytopesPart27_valid,
    cubeRootEightDirectPolytopesPart28_valid, Bool.and_self]

end LeanGoldbach
