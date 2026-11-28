/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part01
import LeanGoldbach.CubeRootNinePolytopeCosts.Part02
import LeanGoldbach.CubeRootNinePolytopeCosts.Part03
import LeanGoldbach.CubeRootNinePolytopeCosts.Part04
import LeanGoldbach.CubeRootNinePolytopeCosts.Part05
import LeanGoldbach.CubeRootNinePolytopeCosts.Part06
import LeanGoldbach.CubeRootNinePolytopeCosts.Part07
import LeanGoldbach.CubeRootNinePolytopeCosts.Part08
import LeanGoldbach.CubeRootNinePolytopeCosts.Part09
import LeanGoldbach.CubeRootNinePolytopeCosts.Part10
import LeanGoldbach.CubeRootNinePolytopeCosts.Part11
import LeanGoldbach.CubeRootNinePolytopeCosts.Part12
import LeanGoldbach.CubeRootNinePolytopeCosts.Part13
import LeanGoldbach.CubeRootNinePolytopeCosts.Part14
import LeanGoldbach.CubeRootNinePolytopeCosts.Part15
import LeanGoldbach.CubeRootNinePolytopeCosts.Part16
import LeanGoldbach.CubeRootNinePolytopeCosts.Part17
import LeanGoldbach.CubeRootNinePolytopeCosts.Part18
import LeanGoldbach.CubeRootNinePolytopeCosts.Part19
import LeanGoldbach.CubeRootNinePolytopeCosts.Part20
import LeanGoldbach.CubeRootNinePolytopeCosts.Part21
import LeanGoldbach.CubeRootNinePolytopeCosts.Part22
import LeanGoldbach.CubeRootNinePolytopeCosts.Part23
import LeanGoldbach.CubeRootNinePolytopeCosts.Part24
import LeanGoldbach.CubeRootNinePolytopeCosts.Part25
import LeanGoldbach.CubeRootNinePolytopeCosts.Part26
import LeanGoldbach.CubeRootNinePolytopeCosts.Part27
import LeanGoldbach.CubeRootNinePolytopeCosts.Part28
import LeanGoldbach.CubeRootNinePolytopeCosts.Part29
import LeanGoldbach.CubeRootNinePolytopeCosts.Part30
import LeanGoldbach.CubeRootNinePolytopeCosts.Part31
import LeanGoldbach.CubeRootNinePolytopeCosts.Part32
import LeanGoldbach.CubeRootNinePolytopeCosts.Part33
import LeanGoldbach.CubeRootNinePolytopeCosts.Part34
import LeanGoldbach.CubeRootNinePolytopeCosts.Part35
import LeanGoldbach.CubeRootNinePolytopeCosts.Part36
import LeanGoldbach.CubeRootNinePolytopeCosts.Part37
import LeanGoldbach.CubeRootNinePolytopeCosts.Part38
import LeanGoldbach.CubeRootNinePolytopeCosts.Part39
import LeanGoldbach.CubeRootNinePolytopeCosts.Part40
import LeanGoldbach.CubeRootNinePolytopeCosts.Part41
import LeanGoldbach.CubeRootNinePolytopeCosts.Part42
import LeanGoldbach.CubeRootNinePolytopeCosts.Part43
import LeanGoldbach.CubeRootNinePolytopeCosts.Part44
import LeanGoldbach.CubeRootNinePolytopeCosts.Part45
import LeanGoldbach.CubeRootNinePolytopeCosts.Part46
import LeanGoldbach.CubeRootNinePolytopeCosts.Part47
import LeanGoldbach.CubeRootNinePolytopeCosts.Part48
import LeanGoldbach.CubeRootNinePolytopeCosts.Part49
import LeanGoldbach.CubeRootNinePolytopeCosts.Part50
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51
import LeanGoldbach.CubeRootNinePolytopeCosts.Part52
import LeanGoldbach.CubeRootNinePolytopeCosts.Part53
import LeanGoldbach.CubeRootNinePolytopeCosts.Part54
import LeanGoldbach.CubeRootNinePolytopeCosts.Part55
import LeanGoldbach.CubeRootNinePolytopeCosts.Part56
import LeanGoldbach.CubeRootNinePolytopeCosts.Part57

/-! The checked affine covers for this arity. -/

namespace LeanGoldbach
/-- List of simplex covers with affine cuts for the 9-atom rows. -/
noncomputable def cubeRootNineDirectPolytopes : List (CubeRootPolytopeSimplexCertificate 8) :=
  cubeRootNineDirectPolytopesPart01 ++
    cubeRootNineDirectPolytopesPart02 ++
    cubeRootNineDirectPolytopesPart03 ++
    cubeRootNineDirectPolytopesPart04 ++
    cubeRootNineDirectPolytopesPart05 ++
    cubeRootNineDirectPolytopesPart06 ++
    cubeRootNineDirectPolytopesPart07 ++
    cubeRootNineDirectPolytopesPart08 ++
    cubeRootNineDirectPolytopesPart09 ++
    cubeRootNineDirectPolytopesPart10 ++
    cubeRootNineDirectPolytopesPart11 ++
    cubeRootNineDirectPolytopesPart12 ++
    cubeRootNineDirectPolytopesPart13 ++
    cubeRootNineDirectPolytopesPart14 ++
    cubeRootNineDirectPolytopesPart15 ++
    cubeRootNineDirectPolytopesPart16 ++
    cubeRootNineDirectPolytopesPart17 ++
    cubeRootNineDirectPolytopesPart18 ++
    cubeRootNineDirectPolytopesPart19 ++
    cubeRootNineDirectPolytopesPart20 ++
    cubeRootNineDirectPolytopesPart21 ++
    cubeRootNineDirectPolytopesPart22 ++
    cubeRootNineDirectPolytopesPart23 ++
    cubeRootNineDirectPolytopesPart24 ++
    cubeRootNineDirectPolytopesPart25 ++
    cubeRootNineDirectPolytopesPart26 ++
    cubeRootNineDirectPolytopesPart27 ++
    cubeRootNineDirectPolytopesPart28 ++
    cubeRootNineDirectPolytopesPart29 ++
    cubeRootNineDirectPolytopesPart30 ++
    cubeRootNineDirectPolytopesPart31 ++
    cubeRootNineDirectPolytopesPart32 ++
    cubeRootNineDirectPolytopesPart33 ++
    cubeRootNineDirectPolytopesPart34 ++
    cubeRootNineDirectPolytopesPart35 ++
    cubeRootNineDirectPolytopesPart36 ++
    cubeRootNineDirectPolytopesPart37 ++
    cubeRootNineDirectPolytopesPart38 ++
    cubeRootNineDirectPolytopesPart39 ++
    cubeRootNineDirectPolytopesPart40 ++
    cubeRootNineDirectPolytopesPart41 ++
    cubeRootNineDirectPolytopesPart42 ++
    cubeRootNineDirectPolytopesPart43 ++
    cubeRootNineDirectPolytopesPart44 ++
    cubeRootNineDirectPolytopesPart45 ++
    cubeRootNineDirectPolytopesPart46 ++
    cubeRootNineDirectPolytopesPart47 ++
    cubeRootNineDirectPolytopesPart48 ++
    cubeRootNineDirectPolytopesPart49 ++
    cubeRootNineDirectPolytopesPart50 ++
    cubeRootNineDirectPolytopesPart51 ++
    cubeRootNineDirectPolytopesPart52 ++
    cubeRootNineDirectPolytopesPart53 ++
    cubeRootNineDirectPolytopesPart54 ++
    cubeRootNineDirectPolytopesPart55 ++
    cubeRootNineDirectPolytopesPart56 ++
    cubeRootNineDirectPolytopesPart57
/-- Verifies the simplex coverage and direct-density budgets for every listed certificate (9-atom rows). -/
theorem cubeRootNineDirectPolytopes_valid : cubeRootNineDirectPolytopes.all CubeRootPolytopeSimplexCertificate.valid = true := by
  simp only [cubeRootNineDirectPolytopes, List.all_append,
    cubeRootNineDirectPolytopesPart01_valid,
    cubeRootNineDirectPolytopesPart02_valid,
    cubeRootNineDirectPolytopesPart03_valid,
    cubeRootNineDirectPolytopesPart04_valid,
    cubeRootNineDirectPolytopesPart05_valid,
    cubeRootNineDirectPolytopesPart06_valid,
    cubeRootNineDirectPolytopesPart07_valid,
    cubeRootNineDirectPolytopesPart08_valid,
    cubeRootNineDirectPolytopesPart09_valid,
    cubeRootNineDirectPolytopesPart10_valid,
    cubeRootNineDirectPolytopesPart11_valid,
    cubeRootNineDirectPolytopesPart12_valid,
    cubeRootNineDirectPolytopesPart13_valid,
    cubeRootNineDirectPolytopesPart14_valid,
    cubeRootNineDirectPolytopesPart15_valid,
    cubeRootNineDirectPolytopesPart16_valid,
    cubeRootNineDirectPolytopesPart17_valid,
    cubeRootNineDirectPolytopesPart18_valid,
    cubeRootNineDirectPolytopesPart19_valid,
    cubeRootNineDirectPolytopesPart20_valid,
    cubeRootNineDirectPolytopesPart21_valid,
    cubeRootNineDirectPolytopesPart22_valid,
    cubeRootNineDirectPolytopesPart23_valid,
    cubeRootNineDirectPolytopesPart24_valid,
    cubeRootNineDirectPolytopesPart25_valid,
    cubeRootNineDirectPolytopesPart26_valid,
    cubeRootNineDirectPolytopesPart27_valid,
    cubeRootNineDirectPolytopesPart28_valid,
    cubeRootNineDirectPolytopesPart29_valid,
    cubeRootNineDirectPolytopesPart30_valid,
    cubeRootNineDirectPolytopesPart31_valid,
    cubeRootNineDirectPolytopesPart32_valid,
    cubeRootNineDirectPolytopesPart33_valid,
    cubeRootNineDirectPolytopesPart34_valid,
    cubeRootNineDirectPolytopesPart35_valid,
    cubeRootNineDirectPolytopesPart36_valid,
    cubeRootNineDirectPolytopesPart37_valid,
    cubeRootNineDirectPolytopesPart38_valid,
    cubeRootNineDirectPolytopesPart39_valid,
    cubeRootNineDirectPolytopesPart40_valid,
    cubeRootNineDirectPolytopesPart41_valid,
    cubeRootNineDirectPolytopesPart42_valid,
    cubeRootNineDirectPolytopesPart43_valid,
    cubeRootNineDirectPolytopesPart44_valid,
    cubeRootNineDirectPolytopesPart45_valid,
    cubeRootNineDirectPolytopesPart46_valid,
    cubeRootNineDirectPolytopesPart47_valid,
    cubeRootNineDirectPolytopesPart48_valid,
    cubeRootNineDirectPolytopesPart49_valid,
    cubeRootNineDirectPolytopesPart50_valid,
    cubeRootNineDirectPolytopesPart51_valid,
    cubeRootNineDirectPolytopesPart52_valid,
    cubeRootNineDirectPolytopesPart53_valid,
    cubeRootNineDirectPolytopesPart54_valid,
    cubeRootNineDirectPolytopesPart55_valid,
    cubeRootNineDirectPolytopesPart56_valid,
    cubeRootNineDirectPolytopesPart57_valid, Bool.and_self]

end LeanGoldbach
