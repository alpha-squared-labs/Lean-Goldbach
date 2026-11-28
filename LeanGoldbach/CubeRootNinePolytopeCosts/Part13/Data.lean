/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part13.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart13

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow121, coordinateRow148, coordinateRow137, coordinateRow130, coordinateRow125],
       ![coordinateRow15, coordinateRow12, coordinateRow126, coordinateRow127, coordinateRow149, coordinateRow150, coordinateRow151, coordinateRow45, coordinateRow131], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow121, coordinateRow148, coordinateRow137, coordinateRow130, coordinateRow133],
       ![coordinateRow15, coordinateRow12, coordinateRow126, coordinateRow127, coordinateRow149, coordinateRow150, coordinateRow152, coordinateRow140, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow121, coordinateRow148, coordinateRow130, coordinateRow125, coordinateRow142],
       ![coordinateRow15, coordinateRow12, coordinateRow126, coordinateRow127, coordinateRow149, ![(mkRat 2317 6), (mkRat 917 6), (mkRat 2317 6), (mkRat (-161) 2), (mkRat 2317 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-1883) 6)], coordinateRow45, coordinateRow147, coordinateRow146], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex77 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow153, coordinateRow121, coordinateRow122, coordinateRow137, coordinateRow133],
       ![coordinateRow15, coordinateRow12, coordinateRow126, coordinateRow154, coordinateRow155, coordinateRow128, coordinateRow138, coordinateRow139, coordinateRow13], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex78 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow153, coordinateRow121, coordinateRow122, coordinateRow132, coordinateRow133],
       ![coordinateRow15, coordinateRow12, coordinateRow126, coordinateRow154, coordinateRow155, coordinateRow128, coordinateRow134, coordinateRow156, coordinateRow135], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex79 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow153, coordinateRow121, coordinateRow148, coordinateRow137, coordinateRow133],
       ![coordinateRow15, coordinateRow12, coordinateRow126, coordinateRow154, coordinateRow155, coordinateRow149, coordinateRow150, coordinateRow152, coordinateRow13], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex80 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow153, coordinateRow157, coordinateRow148, coordinateRow137, coordinateRow133],
       ![coordinateRow15, coordinateRow12, coordinateRow126, coordinateRow154, ![(mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 807 2), (mkRat (-393) 2)], coordinateRow158, coordinateRow159, coordinateRow152, coordinateRow13], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex81 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow160, coordinateRow148, coordinateRow137, coordinateRow130, coordinateRow125],
       ![coordinateRow15, coordinateRow12, coordinateRow126, coordinateRow161, coordinateRow162, coordinateRow159, coordinateRow151, coordinateRow45, coordinateRow131], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex82 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow160, coordinateRow148, coordinateRow137, coordinateRow130, coordinateRow133],
       ![coordinateRow15, coordinateRow12, coordinateRow126, coordinateRow161, coordinateRow162, coordinateRow159, coordinateRow152, coordinateRow140, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex83 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow160, coordinateRow148, coordinateRow130, coordinateRow125, coordinateRow142],
       ![coordinateRow15, coordinateRow12, coordinateRow126, coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow45, coordinateRow147, coordinateRow146], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex84 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow160, coordinateRow157, coordinateRow148, coordinateRow137, coordinateRow133],
       ![coordinateRow15, coordinateRow12, coordinateRow126, coordinateRow161, ![(mkRat 655 3), -115, -115, -115, (mkRat 655 3), (mkRat 655 3), -115, (mkRat (-1345) 3), (mkRat 655 3)], coordinateRow164, coordinateRow159, coordinateRow152, coordinateRow13], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex85 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow165, coordinateRow153, coordinateRow121, coordinateRow122, coordinateRow137, coordinateRow133],
       ![coordinateRow15, coordinateRow12, coordinateRow166, coordinateRow167, coordinateRow168, coordinateRow128, coordinateRow138, coordinateRow139, coordinateRow13], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex86 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow165, coordinateRow153, coordinateRow121, coordinateRow122, coordinateRow132, coordinateRow133],
       ![coordinateRow15, coordinateRow12, coordinateRow166, coordinateRow167, coordinateRow168, coordinateRow128, coordinateRow134, coordinateRow156, coordinateRow135], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 87 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex87 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow165, coordinateRow153, coordinateRow121, coordinateRow148, coordinateRow137, coordinateRow133],
       ![coordinateRow15, coordinateRow12, coordinateRow166, coordinateRow167, coordinateRow168, coordinateRow149, coordinateRow150, coordinateRow152, coordinateRow13], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 88 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex88 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow165, coordinateRow153, coordinateRow157, coordinateRow148, coordinateRow137, coordinateRow133],
       ![coordinateRow15, coordinateRow12, coordinateRow166, coordinateRow167, ![(mkRat (-807) 2), (mkRat (-1407) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2)], coordinateRow158, coordinateRow159, coordinateRow152, coordinateRow13], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 89 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex89 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow165, coordinateRow121, coordinateRow122, coordinateRow169, coordinateRow132, coordinateRow133],
       ![coordinateRow15, coordinateRow12, coordinateRow166, coordinateRow170, coordinateRow128, coordinateRow134, ![(mkRat (-682) 3), (mkRat 3718 3), 506, 506, (mkRat (-682) 3), (mkRat (-682) 3), 506, (mkRat (-682) 3), (mkRat (-682) 3)], ![(mkRat (-1345) 2), (mkRat (-1345) 2), (mkRat (-1345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat 655 2)], coordinateRow135], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 90 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex90 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow165, coordinateRow121, coordinateRow122, coordinateRow169, coordinateRow171, coordinateRow133],
       ![coordinateRow15, coordinateRow12, coordinateRow166, coordinateRow170, coordinateRow128, coordinateRow134, ![(mkRat (-1441) 2), (mkRat 4477 6), (mkRat 77 6), (mkRat 759 2), (mkRat (-2123) 6), (mkRat (-2123) 6), (mkRat 759 2), (mkRat 77 6), (mkRat 77 6)], ![(mkRat 1345 3), (mkRat 1345 3), (mkRat 1345 3), 115, 115, 115, 115, (mkRat (-655) 3), (mkRat (-655) 3)], coordinateRow172], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 91 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex91 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow165, coordinateRow121, coordinateRow122, coordinateRow137, coordinateRow171, coordinateRow133],
       ![coordinateRow15, coordinateRow12, coordinateRow166, coordinateRow170, coordinateRow128, ![(mkRat (-2489) 2), (mkRat 1311 2), (mkRat 1311 2), (mkRat 1311 2), (mkRat (-3667) 6), (mkRat (-3667) 6), (mkRat 1311 2), (mkRat 133 6), (mkRat 133 6)], ![1179, -1221, -21, -621, 579, 579, -621, -21, -21], coordinateRow173, coordinateRow172], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 92 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex92 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow165, coordinateRow121, coordinateRow148, coordinateRow137, coordinateRow171, coordinateRow133],
       ![coordinateRow15, coordinateRow12, coordinateRow166, coordinateRow170, ![-524, 276, 276, 276, -524, (mkRat 28 3), 276, (mkRat 28 3), (mkRat 28 3)], ![(mkRat 917 2), (mkRat (-483) 2), (mkRat (-483) 2), (mkRat (-483) 2), (mkRat 1351 6), (mkRat 1351 6), (mkRat (-483) 2), (mkRat (-49) 6), (mkRat (-49) 6)], coordinateRow152, coordinateRow173, coordinateRow172], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 93 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex93 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow165, coordinateRow174, coordinateRow157, coordinateRow148, coordinateRow137, coordinateRow133],
       ![coordinateRow15, coordinateRow12, coordinateRow166, coordinateRow175, ![(mkRat 1883 6), (mkRat 3283 6), (mkRat 161 2), (mkRat 161 2), (mkRat 1883 6), (mkRat (-917) 6), (mkRat 161 2), (mkRat (-917) 6), (mkRat (-917) 6)], coordinateRow176, coordinateRow159, coordinateRow152, coordinateRow13], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 94 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex94 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow165, coordinateRow174, coordinateRow148, coordinateRow137, coordinateRow171, coordinateRow133],
       ![coordinateRow15, coordinateRow12, coordinateRow166, coordinateRow175, ![(mkRat 917 2), (mkRat (-483) 2), (mkRat (-483) 2), (mkRat (-483) 2), (mkRat 917 2), (mkRat (-49) 6), (mkRat (-483) 2), (mkRat (-49) 6), (mkRat (-49) 6)], coordinateRow159, coordinateRow152, coordinateRow173, coordinateRow172], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 95 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex95 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow177, coordinateRow160, coordinateRow148, coordinateRow137, coordinateRow130, coordinateRow125],
       ![coordinateRow15, coordinateRow12, coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow159, coordinateRow151, coordinateRow45, coordinateRow131], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 96 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex96 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow177, coordinateRow160, coordinateRow148, coordinateRow137, coordinateRow130, coordinateRow133],
       ![coordinateRow15, coordinateRow12, coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow159, coordinateRow152, coordinateRow140, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 97 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex97 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow177, coordinateRow160, coordinateRow148, coordinateRow130, coordinateRow125, coordinateRow142],
       ![coordinateRow15, coordinateRow12, coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow163, coordinateRow45, coordinateRow147, coordinateRow146], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 98 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex98 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow177, coordinateRow160, coordinateRow157, coordinateRow148, coordinateRow137, coordinateRow133],
       ![coordinateRow15, coordinateRow12, coordinateRow178, coordinateRow179, ![-115, (mkRat (-1345) 3), -115, -115, -115, (mkRat 655 3), -115, -115, (mkRat 655 3)], coordinateRow164, coordinateRow159, coordinateRow152, coordinateRow13], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 99 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex99 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow177, coordinateRow174, coordinateRow157, coordinateRow148, coordinateRow137, coordinateRow133],
       ![coordinateRow15, coordinateRow12, coordinateRow178, coordinateRow181, ![161, (mkRat 1883 3), 161, 161, 161, (mkRat (-917) 3), 161, 161, (mkRat (-917) 3)], coordinateRow176, coordinateRow159, coordinateRow152, coordinateRow13], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 100 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex100 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow177, coordinateRow174, coordinateRow148, coordinateRow137, coordinateRow171, coordinateRow133],
       ![coordinateRow15, coordinateRow12, coordinateRow178, coordinateRow181, ![(mkRat 917 3), -161, -161, -161, (mkRat 917 3), -161, -161, (mkRat 917 3), -161], coordinateRow159, coordinateRow152, coordinateRow173, coordinateRow172], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 101 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex101 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow182, coordinateRow123, coordinateRow124, coordinateRow141, coordinateRow142],
       ![coordinateRow15, coordinateRow183, coordinateRow126, coordinateRow127, coordinateRow184, coordinateRow54, coordinateRow144, coordinateRow185, coordinateRow145], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 102 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex102 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow182, coordinateRow123, coordinateRow124, coordinateRow125, coordinateRow142],
       ![coordinateRow15, coordinateRow183, coordinateRow126, coordinateRow127, coordinateRow184, coordinateRow54, coordinateRow186, coordinateRow187, coordinateRow188], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 103 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex103 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow182, coordinateRow123, coordinateRow130, coordinateRow125, coordinateRow142],
       ![coordinateRow15, coordinateRow183, coordinateRow126, coordinateRow127, coordinateRow184, coordinateRow189, coordinateRow190, coordinateRow147, coordinateRow188], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 104 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex104 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow160, coordinateRow182, coordinateRow130, coordinateRow125, coordinateRow142],
       ![coordinateRow15, coordinateRow183, coordinateRow126, coordinateRow161, coordinateRow162, coordinateRow184, coordinateRow45, coordinateRow147, coordinateRow188], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 105 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex105 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow177, coordinateRow160, coordinateRow182, coordinateRow130, coordinateRow125, coordinateRow142],
       ![coordinateRow15, coordinateRow183, coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow184, coordinateRow45, coordinateRow147, coordinateRow188], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 106 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex106 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow119, coordinateRow120, coordinateRow182, coordinateRow191, coordinateRow123, coordinateRow124, coordinateRow141, coordinateRow142],
       ![coordinateRow85, coordinateRow126, coordinateRow127, coordinateRow62, coordinateRow192, coordinateRow54, coordinateRow144, coordinateRow185, coordinateRow145], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 107 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex107 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow119, coordinateRow120, coordinateRow182, coordinateRow191, coordinateRow123, coordinateRow124, coordinateRow125, coordinateRow142],
       ![coordinateRow85, coordinateRow126, coordinateRow127, coordinateRow62, coordinateRow192, coordinateRow54, coordinateRow186, coordinateRow187, coordinateRow188], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 108 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex108 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow119, coordinateRow120, coordinateRow182, coordinateRow191, coordinateRow123, coordinateRow130, coordinateRow125, coordinateRow142],
       ![coordinateRow85, coordinateRow126, coordinateRow127, coordinateRow62, coordinateRow192, coordinateRow189, coordinateRow190, coordinateRow147, coordinateRow188], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 109 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex109 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow119, coordinateRow120, coordinateRow160, coordinateRow182, coordinateRow191, coordinateRow130, coordinateRow125, coordinateRow142],
       ![coordinateRow85, coordinateRow126, coordinateRow161, coordinateRow162, coordinateRow62, coordinateRow192, coordinateRow45, coordinateRow147, coordinateRow188], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 110 in the 9-atom cover, part 13. -/
noncomputable def quadratureSimplex110 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow117, coordinateRow119, coordinateRow177, coordinateRow160, coordinateRow182, coordinateRow191, coordinateRow130, coordinateRow125, coordinateRow142],
       ![coordinateRow85, coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow62, coordinateRow192, coordinateRow45, coordinateRow147, coordinateRow188], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 13, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(10, (mkRat 800 3))], [(12, (mkRat 700 3))], [(13, (mkRat 4 3))], [(9, 300)], [(3, (mkRat 1400 3))], [(15, (mkRat 19 6))], [(4, (mkRat 700 3))], [(16, (mkRat 5 3))], [(0, 400)]]
/-- At leaf 1 of the 9-atom cover, part 13, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(10, (mkRat 800 3))], [(12, (mkRat 700 3))], [(13, (mkRat 4 3))], [(9, 300)], [(3, (mkRat 1400 3))], [(15, (mkRat 19 6))], [(17, (mkRat 7 3))], [(16, (mkRat 3 2))], [(1, 800)]]
/-- At leaf 2 of the 9-atom cover, part 13, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(10, (mkRat 800 3))], [(12, (mkRat 700 3))], [(13, (mkRat 4 3))], [(9, 300)], [(3, (mkRat 1400 3))], [(11, (mkRat 19 12)), (15, (mkRat 19 12))], [(17, (mkRat 23 6))], [(4, 300)], [(1, 800)]]
/-- At leaf 3 of the 9-atom cover, part 13, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(10, (mkRat 800 3))], [(12, (mkRat 700 3))], [(13, (mkRat 4 3))], [(9, 300)], [(14, (mkRat 7 3))], [(4, (mkRat 700 3))], [(15, (mkRat 5 2))], [(16, (mkRat 5 3))], [(0, 400)]]
/-- At leaf 4 of the 9-atom cover, part 13, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(10, (mkRat 800 3))], [(12, (mkRat 700 3))], [(13, (mkRat 4 3))], [(9, 300)], [(14, (mkRat 7 3))], [(4, (mkRat 700 3))], [(17, 500)], [(16, (mkRat 17 6))], [(2, 800)]]
/-- At leaf 5 of the 9-atom cover, part 13, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(10, (mkRat 800 3))], [(12, (mkRat 700 3))], [(13, (mkRat 4 3))], [(9, 300)], [(14, (mkRat 7 3))], [(11, (mkRat 7 6))], [(17, 300)], [(15, (mkRat 17 6))], [(2, 800)]]
/-- At leaf 6 of the 9-atom cover, part 13, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(10, (mkRat 800 3))], [(12, (mkRat 700 3))], [(5, (mkRat 800 3))], [(9, 300)], [(14, (mkRat 3 2))], [(4, (mkRat 700 3))], [(3, 500)], [(16, (mkRat 5 3))], [(0, 400)]]
/-- At leaf 7 of the 9-atom cover, part 13, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(10, (mkRat 800 3))], [(12, (mkRat 700 3))], [(5, (mkRat 800 3))], [(9, 300)], [(14, (mkRat 3 2))], [(4, (mkRat 700 3))], [(15, (mkRat 5 2))], [(16, (mkRat 17 6))], [(2, 800)]]
/-- At leaf 8 of the 9-atom cover, part 13, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(10, (mkRat 800 3))], [(12, (mkRat 700 3))], [(5, (mkRat 800 3))], [(9, 300)], [(14, (mkRat 3 2))], [(16, (mkRat 700 3))], [(15, (mkRat 3 2))], [(3, (mkRat 1700 3))], [(2, 800)]]
/-- At leaf 9 of the 9-atom cover, part 13, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(10, (mkRat 800 3))], [(12, (mkRat 700 3))], [(5, (mkRat 800 3))], [(9, 300)], [(11, (mkRat 3 2))], [(16, (mkRat 1100 3))], [(4, 300)], [(3, (mkRat 1700 3))], [(2, 800)]]
/-- At leaf 10 of the 9-atom cover, part 13, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(10, (mkRat 800 3))], [(8, (mkRat 700 3))], [(9, 300)], [(13, (mkRat 13 6))], [(14, (mkRat 7 3))], [(15, (mkRat 19 6))], [(4, (mkRat 700 3))], [(16, (mkRat 5 3))], [(0, 400)]]
/-- At leaf 11 of the 9-atom cover, part 13, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(10, (mkRat 800 3))], [(8, (mkRat 700 3))], [(9, 300)], [(13, (mkRat 13 6))], [(14, (mkRat 7 3))], [(15, (mkRat 19 6))], [(17, (mkRat 7 3))], [(16, (mkRat 3 2))], [(1, 800)]]
/-- At leaf 12 of the 9-atom cover, part 13, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(10, (mkRat 800 3))], [(8, (mkRat 700 3))], [(9, 300)], [(13, (mkRat 13 6))], [(14, (mkRat 7 3))], [(11, (mkRat 19 12)), (15, (mkRat 19 12))], [(17, (mkRat 23 6))], [(4, 300)], [(1, 800)]]
/-- At leaf 13 of the 9-atom cover, part 13, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(10, (mkRat 800 3))], [(8, (mkRat 700 3))], [(9, 300)], [(13, (mkRat 13 6))], [(5, (mkRat 1400 3))], [(4, (mkRat 700 3))], [(15, (mkRat 5 2))], [(16, (mkRat 5 3))], [(0, 400)]]
/-- At leaf 14 of the 9-atom cover, part 13, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(10, (mkRat 800 3))], [(8, (mkRat 700 3))], [(9, 300)], [(13, (mkRat 13 6))], [(5, (mkRat 1400 3))], [(4, (mkRat 700 3))], [(17, 500)], [(16, (mkRat 17 6))], [(2, 800)]]
/-- At leaf 15 of the 9-atom cover, part 13, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(10, (mkRat 800 3))], [(8, (mkRat 700 3))], [(9, 300)], [(13, (mkRat 13 6))], [(5, (mkRat 1400 3))], [(11, (mkRat 7 6))], [(17, 300)], [(15, (mkRat 17 6))], [(2, 800)]]
/-- At leaf 16 of the 9-atom cover, part 13, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(10, (mkRat 800 3))], [(8, (mkRat 700 3))], [(9, 300)], [(3, (mkRat 1300 3))], [(14, 3)], [(5, (mkRat 1900 3))], [(4, (mkRat 700 3))], [(16, (mkRat 5 3))], [(0, 400)]]
/-- At leaf 17 of the 9-atom cover, part 13, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(10, (mkRat 800 3))], [(8, (mkRat 700 3))], [(9, 300)], [(3, (mkRat 1300 3))], [(14, 3)], [(5, (mkRat 1900 3))], [(15, (mkRat 7 3))], [(16, (mkRat 3 2))], [(1, 800)]]
/-- At leaf 18 of the 9-atom cover, part 13, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(10, (mkRat 800 3))], [(8, (mkRat 700 3))], [(9, 300)], [(3, (mkRat 1300 3))], [(14, 3)], [(16, (mkRat 19 6))], [(15, (mkRat 23 6))], [(4, 300)], [(1, 800)]]
/-- At leaf 19 of the 9-atom cover, part 13, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(10, (mkRat 800 3))], [(8, (mkRat 700 3))], [(9, 300)], [(3, (mkRat 1300 3))], [(5, 300), (11, (mkRat 3 2)), (14, (mkRat 3 2))], [(16, (mkRat 11 3))], [(5, (mkRat 2300 3))], [(4, 300)], [(1, 800)]]
/-- At leaf 20 of the 9-atom cover, part 13, these witnesses imply membership in simplex 42 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 42 ![[(6, (mkRat 800 3))], [(12, 300)], [(8, (mkRat 800 3))], [(9, 300)], [(3, (mkRat 1400 3))], [(14, (mkRat 19 6))], [(4, (mkRat 700 3))], [(15, (mkRat 5 3))], [(0, 400)]]
/-- At leaf 21 of the 9-atom cover, part 13, these witnesses imply membership in simplex 43 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 43 ![[(6, (mkRat 800 3))], [(12, 300)], [(8, (mkRat 800 3))], [(9, 300)], [(3, (mkRat 1400 3))], [(14, (mkRat 19 6))], [(16, (mkRat 7 3))], [(15, (mkRat 3 2))], [(1, 800)]]
/-- At leaf 22 of the 9-atom cover, part 13, these witnesses imply membership in simplex 44 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 44 ![[(6, (mkRat 800 3))], [(12, 300)], [(8, (mkRat 800 3))], [(9, 300)], [(3, (mkRat 1400 3))], [(11, (mkRat 19 12)), (14, (mkRat 19 12))], [(16, (mkRat 23 6))], [(4, 300)], [(1, 800)]]
/-- At leaf 23 of the 9-atom cover, part 13, these witnesses imply membership in simplex 45 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 45 ![[(6, (mkRat 800 3))], [(12, 300)], [(8, (mkRat 800 3))], [(9, 300)], [(13, (mkRat 7 3))], [(4, (mkRat 700 3))], [(14, (mkRat 5 2))], [(15, (mkRat 5 3))], [(0, 400)]]
/-- At leaf 24 of the 9-atom cover, part 13, these witnesses imply membership in simplex 46 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 46 ![[(6, (mkRat 800 3))], [(12, 300)], [(8, (mkRat 800 3))], [(9, 300)], [(13, (mkRat 7 3))], [(4, (mkRat 700 3))], [(16, 500)], [(15, (mkRat 17 6))], [(2, 800)]]
/-- At leaf 25 of the 9-atom cover, part 13, these witnesses imply membership in simplex 47 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 47 ![[(6, (mkRat 800 3))], [(12, 300)], [(8, (mkRat 800 3))], [(9, 300)], [(13, (mkRat 7 3))], [(11, (mkRat 7 6))], [(16, 300)], [(14, (mkRat 17 6))], [(2, 800)]]
/-- At leaf 26 of the 9-atom cover, part 13, these witnesses imply membership in simplex 52 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 52 ![[(6, (mkRat 800 3))], [(12, 300)], [(16, (mkRat 800 3))], [(9, 300)], [(13, (mkRat 3 2))], [(4, (mkRat 700 3))], [(3, 500)], [(15, (mkRat 5 3))], [(0, 400)]]
/-- At leaf 27 of the 9-atom cover, part 13, these witnesses imply membership in simplex 60 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 60 ![[(6, (mkRat 800 3))], [(5, 300)], [(16, (mkRat 1000 3))], [(9, 300)], [(8, 300)], [(4, (mkRat 700 3))], [(3, 500)], [(15, (mkRat 5 3))], [(0, 400)]]
/-- At leaf 28 of the 9-atom cover, part 13, these witnesses imply membership in simplex 53 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 53 ![[(6, (mkRat 800 3))], [(12, 300)], [(16, (mkRat 800 3))], [(9, 300)], [(13, (mkRat 3 2))], [(4, (mkRat 700 3))], [(14, (mkRat 5 2))], [(15, (mkRat 17 6))], [(2, 800)]]
/-- At leaf 29 of the 9-atom cover, part 13, these witnesses imply membership in simplex 61 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 61 ![[(6, (mkRat 800 3))], [(5, 300)], [(16, (mkRat 1000 3))], [(9, 300)], [(8, 300)], [(4, (mkRat 700 3))], [(14, (mkRat 5 2))], [(15, (mkRat 17 6))], [(2, 800)]]
/-- At leaf 30 of the 9-atom cover, part 13, these witnesses imply membership in simplex 54 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 54 ![[(6, (mkRat 800 3))], [(12, 300)], [(16, (mkRat 800 3))], [(9, 300)], [(13, (mkRat 3 2))], [(15, (mkRat 700 3))], [(14, (mkRat 3 2))], [(3, (mkRat 1700 3))], [(2, 800)]]
/-- At leaf 31 of the 9-atom cover, part 13, these witnesses imply membership in simplex 62 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 62 ![[(6, (mkRat 800 3))], [(5, 300)], [(16, (mkRat 1000 3))], [(9, 300)], [(8, 300)], [(15, (mkRat 700 3))], [(14, (mkRat 3 2))], [(3, (mkRat 1700 3))], [(2, 800)]]
/-- At leaf 32 of the 9-atom cover, part 13, these witnesses imply membership in simplex 55 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 55 ![[(6, (mkRat 800 3))], [(12, 300)], [(16, (mkRat 800 3))], [(9, 300)], [(11, (mkRat 3 2))], [(15, (mkRat 1100 3))], [(4, 300)], [(3, (mkRat 1700 3))], [(2, 800)]]
/-- At leaf 33 of the 9-atom cover, part 13, these witnesses imply membership in simplex 63 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 63 ![[(6, (mkRat 800 3))], [(5, 300)], [(16, (mkRat 1000 3))], [(9, 300)], [(17, (mkRat 3 2))], [(15, (mkRat 1100 3))], [(4, 300)], [(3, (mkRat 1700 3))], [(2, 800)]]
/-- At leaf 34 of the 9-atom cover, part 13, these witnesses imply membership in simplex 64 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 64 ![[(6, (mkRat 800 3))], [(5, 300)], [(16, (mkRat 1000 3))], [(7, 300)], [(17, (mkRat 11 6))], [(8, (mkRat 1100 3))], [(4, 300)], [(3, (mkRat 1700 3))], [(2, 800)]]
/-- At leaf 35 of the 9-atom cover, part 13, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(10, (mkRat 800 3))], [(14, (mkRat 700 3))], [(13, (mkRat 4 3))], [(9, 300)], [(3, (mkRat 1400 3))], [(16, (mkRat 950 3))], [(11, (mkRat 23 12)), (12, (mkRat 23 12))], [(4, 300)], [(1, 800)]]
/-- At leaf 36 of the 9-atom cover, part 13, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(10, (mkRat 800 3))], [(14, (mkRat 700 3))], [(13, (mkRat 4 3))], [(9, 300)], [(15, (mkRat 1400 3))], [(16, (mkRat 1600 3))], [(12, (mkRat 23 6))], [(4, 300)], [(1, 800)]]
/-- At leaf 37 of the 9-atom cover, part 13, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(10, (mkRat 800 3))], [(14, (mkRat 700 3))], [(13, (mkRat 4 3))], [(16, 300)], [(15, (mkRat 1100 3))], [(3, (mkRat 1600 3))], [(12, (mkRat 23 6))], [(4, 300)], [(1, 800)]]
/-- At leaf 38 of the 9-atom cover, part 13, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(10, (mkRat 800 3))], [(14, (mkRat 700 3))], [(17, (mkRat 4 3))], [(9, (mkRat 1100 3))], [(16, (mkRat 1000 3))], [(3, (mkRat 1600 3))], [(12, (mkRat 23 6))], [(4, 300)], [(1, 800)]]
/-- At leaf 39 of the 9-atom cover, part 13, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(10, (mkRat 800 3))], [(7, (mkRat 700 3))], [(9, (mkRat 1100 3))], [(17, (mkRat 3 2))], [(13, (mkRat 5 3))], [(3, (mkRat 1600 3))], [(12, (mkRat 23 6))], [(4, 300)], [(1, 800)]]
/-- At leaf 40 of the 9-atom cover, part 13, these witnesses imply membership in simplex 44 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 44 ![[(6, (mkRat 800 3))], [(14, 300)], [(8, (mkRat 800 3))], [(9, 300)], [(3, (mkRat 1400 3))], [(16, (mkRat 950 3))], [(11, (mkRat 23 12)), (12, (mkRat 23 12))], [(4, 300)], [(1, 800)]]
/-- At leaf 41 of the 9-atom cover, part 13, these witnesses imply membership in simplex 48 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 48 ![[(6, (mkRat 800 3))], [(14, 300)], [(8, (mkRat 800 3))], [(9, 300)], [(15, (mkRat 1400 3))], [(16, (mkRat 1600 3))], [(12, (mkRat 23 6))], [(4, 300)], [(1, 800)]]
/-- At leaf 42 of the 9-atom cover, part 13, these witnesses imply membership in simplex 50 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 50 ![[(6, (mkRat 800 3))], [(14, 300)], [(8, (mkRat 800 3))], [(16, 300)], [(15, (mkRat 1100 3))], [(3, (mkRat 1600 3))], [(12, (mkRat 23 6))], [(4, 300)], [(1, 800)]]
/-- At leaf 43 of the 9-atom cover, part 13, these witnesses imply membership in simplex 57 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 57 ![[(6, (mkRat 800 3))], [(14, 300)], [(7, (mkRat 800 3))], [(9, (mkRat 1100 3))], [(16, (mkRat 1000 3))], [(3, (mkRat 1600 3))], [(12, (mkRat 23 6))], [(4, 300)], [(1, 800)]]
/-- At leaf 44 of the 9-atom cover, part 13, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(10, (mkRat 800 3))], [(8, (mkRat 700 3))], [(9, 300)], [(13, (mkRat 13 6))], [(14, (mkRat 7 3))], [(16, (mkRat 950 3))], [(11, (mkRat 23 12)), (12, (mkRat 23 12))], [(4, 300)], [(1, 800)]]
/-- At leaf 45 of the 9-atom cover, part 13, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(10, (mkRat 800 3))], [(8, (mkRat 700 3))], [(9, 300)], [(13, (mkRat 13 6))], [(17, (mkRat 7 3))], [(16, (mkRat 1600 3))], [(12, (mkRat 23 6))], [(4, 300)], [(1, 800)]]
/-- At leaf 46 of the 9-atom cover, part 13, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(10, (mkRat 800 3))], [(8, (mkRat 700 3))], [(9, 300)], [(15, (mkRat 1300 3))], [(17, (mkRat 5 2))], [(14, (mkRat 8 3))], [(12, (mkRat 23 6))], [(4, 300)], [(1, 800)]]
/-- At leaf 47 of the 9-atom cover, part 13, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(10, (mkRat 800 3))], [(8, (mkRat 700 3))], [(16, 300)], [(15, (mkRat 1100 3))], [(13, (mkRat 5 2))], [(14, (mkRat 8 3))], [(12, (mkRat 23 6))], [(4, 300)], [(1, 800)]]
/-- At leaf 48 of the 9-atom cover, part 13, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(10, (mkRat 800 3))], [(7, (mkRat 700 3))], [(9, (mkRat 1100 3))], [(16, 300)], [(13, (mkRat 5 2))], [(14, (mkRat 8 3))], [(12, (mkRat 23 6))], [(4, 300)], [(1, 800)]]
/-- At leaf 49 of the 9-atom cover, part 13, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(10, (mkRat 800 3))], [(8, (mkRat 700 3))], [(9, 300)], [(3, (mkRat 1300 3))], [(14, 3)], [(16, (mkRat 19 6))], [(11, (mkRat 23 12)), (12, (mkRat 23 12))], [(4, 300)], [(1, 800)]]
/-- At leaf 50 of the 9-atom cover, part 13, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(10, (mkRat 800 3))], [(8, (mkRat 700 3))], [(9, 300)], [(3, (mkRat 1300 3))], [(15, 300)], [(16, (mkRat 11 3))], [(5, (mkRat 2300 3))], [(4, 300)], [(1, 800)]]
/-- At leaf 51 of the 9-atom cover, part 13, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(10, (mkRat 800 3))], [(8, (mkRat 700 3))], [(9, 300)], [(16, (mkRat 1300 3))], [(15, 500)], [(14, (mkRat 11 3))], [(5, (mkRat 2300 3))], [(4, 300)], [(1, 800)]]
/-- At leaf 52 of the 9-atom cover, part 13, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(10, (mkRat 800 3))], [(8, (mkRat 700 3))], [(17, 300)], [(16, (mkRat 1100 3))], [(3, 500)], [(14, (mkRat 11 3))], [(5, (mkRat 2300 3))], [(4, 300)], [(1, 800)]]
/-- At leaf 53 of the 9-atom cover, part 13, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(10, (mkRat 800 3))], [(7, (mkRat 700 3))], [(9, (mkRat 1100 3))], [(17, 300)], [(3, 500)], [(14, (mkRat 11 3))], [(5, (mkRat 2300 3))], [(4, 300)], [(1, 800)]]
/-- At leaf 54 of the 9-atom cover, part 13, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(10, (mkRat 800 3))], [(14, (mkRat 700 3))], [(15, (mkRat 4 3))], [(9, 300)], [(17, (mkRat 1400 3))], [(11, (mkRat 8 3))], [(4, 300)], [(12, (mkRat 17 6))], [(2, 800)]]
/-- At leaf 55 of the 9-atom cover, part 13, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(10, (mkRat 800 3))], [(14, (mkRat 700 3))], [(15, (mkRat 4 3))], [(13, 300)], [(17, (mkRat 1100 3))], [(16, (mkRat 8 3))], [(4, 300)], [(12, (mkRat 17 6))], [(2, 800)]]
/-- At leaf 56 of the 9-atom cover, part 13, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(10, (mkRat 800 3))], [(14, (mkRat 700 3))], [(5, (mkRat 800 3))], [(13, 300), (16, (mkRat 3 2))], [(11, (mkRat 11 6))], [(16, (mkRat 11 6))], [(4, 300)], [(3, (mkRat 1700 3))], [(2, 800)]]
/-- At leaf 57 of the 9-atom cover, part 13, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(10, (mkRat 800 3))], [(8, (mkRat 700 3))], [(9, 300)], [(15, (mkRat 13 6))], [(17, (mkRat 7 3))], [(11, (mkRat 8 3))], [(4, 300)], [(12, (mkRat 17 6))], [(2, 800)]]
/-- At leaf 58 of the 9-atom cover, part 13, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(10, (mkRat 800 3))], [(8, (mkRat 700 3))], [(9, 300)], [(16, (mkRat 1300 3))], [(17, (mkRat 5 2))], [(5, (mkRat 1600 3))], [(4, 300)], [(12, (mkRat 17 6))], [(2, 800)]]
/-- At leaf 59 of the 9-atom cover, part 13, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(10, (mkRat 800 3))], [(8, (mkRat 700 3))], [(13, 300)], [(16, (mkRat 1100 3))], [(15, (mkRat 5 2))], [(5, (mkRat 1600 3))], [(4, 300)], [(12, (mkRat 17 6))], [(2, 800)]]
/-- At leaf 60 of the 9-atom cover, part 13, these witnesses imply membership in simplex 49 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 49 ![[(6, (mkRat 800 3))], [(14, 300)], [(8, (mkRat 800 3))], [(9, 300)], [(16, (mkRat 1400 3))], [(11, (mkRat 8 3))], [(4, 300)], [(12, (mkRat 17 6))], [(2, 800)]]
/-- At leaf 61 of the 9-atom cover, part 13, these witnesses imply membership in simplex 51 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 51 ![[(6, (mkRat 800 3))], [(14, 300)], [(8, (mkRat 800 3))], [(13, 300)], [(16, (mkRat 1100 3))], [(15, (mkRat 8 3))], [(4, 300)], [(12, (mkRat 17 6))], [(2, 800)]]
/-- At leaf 62 of the 9-atom cover, part 13, these witnesses imply membership in simplex 56 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 56 ![[(6, (mkRat 800 3))], [(14, 300)], [(16, (mkRat 800 3))], [(13, 300), (15, (mkRat 3 2))], [(11, (mkRat 11 6))], [(15, (mkRat 11 6))], [(4, 300)], [(3, (mkRat 1700 3))], [(2, 800)]]
/-- At leaf 63 of the 9-atom cover, part 13, these witnesses imply membership in simplex 64 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 64 ![[(6, (mkRat 800 3))], [(5, 300)], [(16, (mkRat 1000 3))], [(7, 300)], [(11, (mkRat 11 6)), (16, (mkRat 1100 3))], [(8, (mkRat 1100 3))], [(4, 300)], [(3, (mkRat 1700 3))], [(2, 800)]]
/-- At leaf 64 of the 9-atom cover, part 13, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(10, (mkRat 800 3))], [(14, (mkRat 700 3))], [(17, (mkRat 4 3))], [(9, (mkRat 1100 3))], [(13, (mkRat 1000 3))], [(15, (mkRat 8 3))], [(4, 300)], [(12, (mkRat 17 6))], [(2, 800)]]
/-- At leaf 65 of the 9-atom cover, part 13, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(10, (mkRat 800 3))], [(7, (mkRat 700 3))], [(9, (mkRat 1100 3))], [(17, (mkRat 3 2))], [(16, (mkRat 5 3))], [(15, (mkRat 8 3))], [(4, 300)], [(12, (mkRat 17 6))], [(2, 800)]]
/-- At leaf 66 of the 9-atom cover, part 13, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(10, (mkRat 800 3))], [(7, (mkRat 700 3))], [(9, (mkRat 1100 3))], [(13, 300)], [(16, (mkRat 5 2))], [(5, (mkRat 1600 3))], [(4, 300)], [(12, (mkRat 17 6))], [(2, 800)]]
/-- At leaf 67 of the 9-atom cover, part 13, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(10, (mkRat 800 3))], [(14, (mkRat 700 3))], [(5, (mkRat 800 3))], [(16, (mkRat 3 2))], [(11, (mkRat 11 6))], [(15, (mkRat 11 6))], [(4, 300)], [(3, (mkRat 1700 3))], [(2, 800)]]
/-- At leaf 68 of the 9-atom cover, part 13, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(10, (mkRat 800 3))], [(14, (mkRat 700 3))], [(17, (mkRat 4 3))], [(9, (mkRat 1100 3))], [(16, (mkRat 5 3))], [(15, (mkRat 11 6))], [(4, 300)], [(3, (mkRat 1700 3))], [(2, 800)]]
/-- At leaf 69 of the 9-atom cover, part 13, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(10, (mkRat 800 3))], [(7, (mkRat 700 3))], [(9, (mkRat 1100 3))], [(17, (mkRat 3 2))], [(5, (mkRat 1000 3))], [(15, (mkRat 11 6))], [(4, 300)], [(3, (mkRat 1700 3))], [(2, 800)]]
/-- At leaf 70 of the 9-atom cover, part 13, these witnesses imply membership in simplex 56 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 56 ![[(6, (mkRat 800 3))], [(14, 300)], [(16, (mkRat 800 3))], [(15, (mkRat 3 2))], [(11, (mkRat 11 6))], [(13, (mkRat 1100 3)), (15, (mkRat 11 6))], [(4, 300)], [(3, (mkRat 1700 3))], [(2, 800)]]
/-- At leaf 71 of the 9-atom cover, part 13, these witnesses imply membership in simplex 64 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 64 ![[(6, (mkRat 800 3))], [(5, 300)], [(16, (mkRat 1000 3))], [(7, 300)], [(11, (mkRat 11 6)), (16, (mkRat 1100 3))], [(8, (mkRat 1100 3))], [(4, 300)], [(3, (mkRat 1700 3))], [(2, 800)]]
/-- At leaf 72 of the 9-atom cover, part 13, these witnesses imply membership in simplex 58 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 58 ![[(6, (mkRat 800 3))], [(14, 300)], [(7, (mkRat 800 3))], [(9, (mkRat 1100 3))], [(13, (mkRat 1000 3))], [(16, (mkRat 8 3))], [(4, 300)], [(12, (mkRat 17 6))], [(2, 800)]]
/-- At leaf 73 of the 9-atom cover, part 13, these witnesses imply membership in simplex 59 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 59 ![[(6, (mkRat 800 3))], [(14, 300)], [(7, (mkRat 800 3))], [(9, (mkRat 1100 3))], [(15, (mkRat 5 3))], [(16, (mkRat 11 6))], [(4, 300)], [(3, (mkRat 1700 3))], [(2, 800)]]
/-- At leaf 74 of the 9-atom cover, part 13, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, (mkRat 700 3))], [(10, 300)], [(4, 300)], [(11, (mkRat 1100 3))], [(6, (mkRat 800 3))], [(14, (mkRat 950 3))], [(1, (mkRat 1700 3))], [(16, (mkRat 23 6))], [(0, (mkRat 2200 3))]]
/-- At leaf 75 of the 9-atom cover, part 13, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, (mkRat 700 3))], [(10, 300)], [(4, 300)], [(11, (mkRat 1100 3))], [(6, (mkRat 800 3))], [(14, (mkRat 950 3))], [(17, (mkRat 17 6))], [(16, (mkRat 8 3))], [(12, (mkRat 1100 3))]]
/-- At leaf 76 of the 9-atom cover, part 13, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, (mkRat 700 3))], [(10, 300)], [(4, 300)], [(11, (mkRat 1100 3))], [(6, (mkRat 800 3))], [(15, (mkRat 19 6))], [(17, 3)], [(1, (mkRat 1600 3))], [(12, (mkRat 1100 3))]]
/-- At leaf 77 of the 9-atom cover, part 13, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf77 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(9, (mkRat 700 3))], [(10, 300)], [(4, 300)], [(11, (mkRat 1100 3))], [(16, (mkRat 4 3))], [(15, (mkRat 7 6))], [(14, 300)], [(1, (mkRat 1600 3))], [(12, (mkRat 1100 3))]]
/-- At leaf 78 of the 9-atom cover, part 13, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf78 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(9, (mkRat 700 3))], [(10, 300)], [(4, 300)], [(17, (mkRat 1100 3))], [(16, (mkRat 5 3))], [(6, (mkRat 700 3))], [(14, 300)], [(1, (mkRat 1600 3))], [(12, (mkRat 1100 3))]]
/-- At leaf 79 of the 9-atom cover, part 13, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf79 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(9, (mkRat 700 3))], [(10, 300)], [(8, 300)], [(17, (mkRat 800 3))], [(11, (mkRat 1000 3))], [(6, (mkRat 700 3))], [(14, 300)], [(1, (mkRat 1600 3))], [(12, (mkRat 1100 3))]]
/-- At leaf 80 of the 9-atom cover, part 13, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf80 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(9, (mkRat 700 3))], [(10, 300)], [(4, 300)], [(11, (mkRat 1100 3))], [(13, (mkRat 800 3))], [(1, (mkRat 1700 3))], [(7, (mkRat 2300 3))], [(16, (mkRat 5 3))], [(0, 300)]]
/-- At leaf 81 of the 9-atom cover, part 13, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf81 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(9, (mkRat 700 3))], [(10, 300)], [(4, 300)], [(11, (mkRat 1100 3))], [(13, (mkRat 800 3))], [(1, (mkRat 1700 3))], [(17, (mkRat 23 6))], [(16, (mkRat 11 3))], [(14, 300)]]
/-- At leaf 82 of the 9-atom cover, part 13, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf82 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(9, (mkRat 700 3))], [(10, 300)], [(4, 300)], [(11, (mkRat 1100 3))], [(13, (mkRat 800 3))], [(15, (mkRat 17 6))], [(17, (mkRat 8 3))], [(7, (mkRat 2200 3))], [(14, 300)]]
/-- At leaf 83 of the 9-atom cover, part 13, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf83 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(9, (mkRat 700 3))], [(10, 300)], [(4, 300)], [(11, (mkRat 1100 3))], [(16, (mkRat 4 3))], [(15, (mkRat 7 6))], [(1, (mkRat 1600 3))], [(7, (mkRat 2200 3))], [(14, 300)]]
/-- At leaf 84 of the 9-atom cover, part 13, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf84 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(9, (mkRat 700 3))], [(10, 300)], [(4, 300)], [(17, (mkRat 1100 3))], [(16, (mkRat 5 3))], [(13, (mkRat 700 3))], [(1, (mkRat 1600 3))], [(7, (mkRat 2200 3))], [(14, 300)]]
/-- At leaf 85 of the 9-atom cover, part 13, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf85 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(9, (mkRat 700 3))], [(10, 300)], [(8, 300)], [(17, (mkRat 800 3))], [(11, (mkRat 1000 3))], [(13, (mkRat 700 3))], [(1, (mkRat 1600 3))], [(7, (mkRat 2200 3))], [(14, 300)]]
/-- At leaf 86 of the 9-atom cover, part 13, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf86 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(9, (mkRat 700 3))], [(14, 300)], [(4, 300)], [(11, (mkRat 1100 3))], [(13, (mkRat 1100 3))], [(1, (mkRat 1700 3))], [(7, (mkRat 2300 3))], [(16, (mkRat 5 3))], [(0, 300)]]
/-- At leaf 87 of the 9-atom cover, part 13, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf87 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(9, (mkRat 700 3))], [(14, 300)], [(4, 300)], [(11, (mkRat 1100 3))], [(13, (mkRat 1100 3))], [(1, (mkRat 1700 3))], [(17, (mkRat 23 6))], [(16, (mkRat 11 3))], [(6, 300)]]
/-- At leaf 88 of the 9-atom cover, part 13, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf88 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(9, (mkRat 700 3))], [(14, 300)], [(4, 300)], [(11, (mkRat 1100 3))], [(13, (mkRat 1100 3))], [(15, (mkRat 17 6))], [(17, (mkRat 8 3))], [(7, (mkRat 2200 3))], [(6, 300)]]
/-- At leaf 89 of the 9-atom cover, part 13, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf89 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(9, (mkRat 700 3))], [(14, 300)], [(4, 300)], [(16, (mkRat 1100 3))], [(15, (mkRat 5 3))], [(13, (mkRat 1100 3))], [(1, (mkRat 1600 3))], [(7, (mkRat 2200 3))], [(6, 300)]]
/-- At leaf 90 of the 9-atom cover, part 13, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf90 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(9, (mkRat 700 3))], [(14, 300)], [(8, 300)], [(16, (mkRat 800 3))], [(11, (mkRat 1000 3))], [(13, (mkRat 1100 3))], [(1, (mkRat 1600 3))], [(7, (mkRat 2200 3))], [(6, 300)]]
/-- At leaf 91 of the 9-atom cover, part 13, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf91 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(2, (mkRat 700 3))], [(4, 300)], [(11, (mkRat 1100 3))], [(10, (mkRat 1100 3))], [(14, 300)], [(1, (mkRat 1700 3))], [(7, (mkRat 2300 3))], [(16, (mkRat 5 3))], [(0, 300)]]
/-- At leaf 92 of the 9-atom cover, part 13, these witnesses imply membership in simplex 42 from the active inequalities. -/
noncomputable def coverLeaf92 : CubeRootPolytopeCutTree 8 :=
  .simplex 42 ![[(2, (mkRat 700 3))], [(4, 300)], [(11, (mkRat 1100 3))], [(10, (mkRat 1100 3))], [(14, 300)], [(1, (mkRat 1700 3))], [(17, (mkRat 23 6))], [(16, (mkRat 11 3))], [(6, 300)]]
/-- At leaf 93 of the 9-atom cover, part 13, these witnesses imply membership in simplex 43 from the active inequalities. -/
noncomputable def coverLeaf93 : CubeRootPolytopeCutTree 8 :=
  .simplex 43 ![[(2, (mkRat 700 3))], [(4, 300)], [(11, (mkRat 1100 3))], [(10, (mkRat 1100 3))], [(14, 300)], [(15, (mkRat 17 6))], [(17, (mkRat 8 3))], [(7, (mkRat 2200 3))], [(6, 300)]]
/-- At leaf 94 of the 9-atom cover, part 13, these witnesses imply membership in simplex 44 from the active inequalities. -/
noncomputable def coverLeaf94 : CubeRootPolytopeCutTree 8 :=
  .simplex 44 ![[(2, (mkRat 700 3))], [(4, 300)], [(16, (mkRat 1100 3))], [(15, (mkRat 5 3))], [(10, (mkRat 1100 3))], [(14, 300)], [(1, (mkRat 1600 3))], [(7, (mkRat 2200 3))], [(6, 300)]]
/-- At leaf 95 of the 9-atom cover, part 13, these witnesses imply membership in simplex 45 from the active inequalities. -/
noncomputable def coverLeaf95 : CubeRootPolytopeCutTree 8 :=
  .simplex 45 ![[(2, (mkRat 700 3))], [(8, 300)], [(16, (mkRat 800 3))], [(11, (mkRat 1000 3))], [(10, (mkRat 1100 3))], [(14, 300)], [(1, (mkRat 1600 3))], [(7, (mkRat 2200 3))], [(6, 300)]]
/-- At leaf 96 of the 9-atom cover, part 13, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf96 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, (mkRat 700 3))], [(10, 300)], [(4, 300)], [(11, (mkRat 1100 3))], [(6, (mkRat 800 3))], [(7, (mkRat 1900 3))], [(14, (mkRat 1700 3))], [(16, (mkRat 5 2))], [(0, (mkRat 1400 3))]]
/-- At leaf 97 of the 9-atom cover, part 13, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf97 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 700 3))], [(10, 300)], [(4, 300)], [(11, (mkRat 1100 3))], [(6, (mkRat 800 3))], [(7, (mkRat 1900 3))], [(17, (mkRat 17 6))], [(16, (mkRat 8 3))], [(12, (mkRat 1400 3))]]
/-- At leaf 98 of the 9-atom cover, part 13, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf98 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(9, (mkRat 700 3))], [(10, 300)], [(4, 300)], [(11, (mkRat 1100 3))], [(6, (mkRat 800 3))], [(15, (mkRat 19 6))], [(17, 3)], [(14, (mkRat 1600 3))], [(12, (mkRat 1400 3))]]
/-- At leaf 99 of the 9-atom cover, part 13, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf99 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(9, (mkRat 700 3))], [(10, 300)], [(4, 300)], [(11, (mkRat 1100 3))], [(16, (mkRat 4 3))], [(15, (mkRat 7 6))], [(7, 600)], [(14, (mkRat 1600 3))], [(12, (mkRat 1400 3))]]
/-- At leaf 100 of the 9-atom cover, part 13, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf100 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(9, (mkRat 700 3))], [(10, 300)], [(4, 300)], [(17, (mkRat 1100 3))], [(16, (mkRat 5 3))], [(6, (mkRat 700 3))], [(7, 600)], [(14, (mkRat 1600 3))], [(12, (mkRat 1400 3))]]
/-- At leaf 101 of the 9-atom cover, part 13, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf101 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(9, (mkRat 700 3))], [(10, 300)], [(8, 300)], [(17, (mkRat 800 3))], [(11, (mkRat 1000 3))], [(6, (mkRat 700 3))], [(7, 600)], [(14, (mkRat 1600 3))], [(12, (mkRat 1400 3))]]
/-- At leaf 102 of the 9-atom cover, part 13, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf102 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(9, (mkRat 700 3))], [(10, 300)], [(4, 300)], [(13, (mkRat 11 6))], [(14, 300)], [(6, (mkRat 800 3))], [(7, (mkRat 1900 3))], [(16, (mkRat 5 2))], [(0, (mkRat 1400 3))]]
/-- At leaf 103 of the 9-atom cover, part 13, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf103 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(9, (mkRat 700 3))], [(10, 300)], [(4, 300)], [(13, (mkRat 11 6))], [(14, 300)], [(6, (mkRat 800 3))], [(17, (mkRat 19 6))], [(16, 3)], [(1, (mkRat 1400 3))]]
/-- At leaf 104 of the 9-atom cover, part 13, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf104 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(9, (mkRat 700 3))], [(10, 300)], [(4, 300)], [(13, (mkRat 11 6))], [(14, 300)], [(15, (mkRat 4 3))], [(17, (mkRat 7 6))], [(7, 600)], [(1, (mkRat 1400 3))]]
/-- At leaf 105 of the 9-atom cover, part 13, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf105 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(9, (mkRat 700 3))], [(10, 300)], [(4, 300)], [(13, (mkRat 11 6))], [(16, (mkRat 3 2))], [(15, (mkRat 4 3))], [(6, (mkRat 700 3))], [(7, 600)], [(1, (mkRat 1400 3))]]
/-- At leaf 106 of the 9-atom cover, part 13, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf106 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(9, (mkRat 700 3))], [(10, 300)], [(4, 300)], [(17, (mkRat 1100 3))], [(16, (mkRat 5 3))], [(14, (mkRat 800 3))], [(6, (mkRat 700 3))], [(7, 600)], [(1, (mkRat 1400 3))]]
/-- At leaf 107 of the 9-atom cover, part 13, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf107 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(9, (mkRat 700 3))], [(10, 300)], [(8, 300)], [(17, (mkRat 800 3))], [(13, (mkRat 5 3))], [(14, (mkRat 800 3))], [(6, (mkRat 700 3))], [(7, 600)], [(1, (mkRat 1400 3))]]
/-- At leaf 108 of the 9-atom cover, part 13, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf108 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(9, (mkRat 700 3))], [(10, 300)], [(5, 300)], [(13, (mkRat 8 3))], [(14, 3)], [(6, (mkRat 800 3))], [(7, (mkRat 1900 3))], [(16, (mkRat 5 2))], [(0, (mkRat 1400 3))]]
/-- At leaf 109 of the 9-atom cover, part 13, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf109 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(9, (mkRat 700 3))], [(10, 300)], [(5, 300)], [(13, (mkRat 8 3))], [(14, 3)], [(6, (mkRat 800 3))], [(17, (mkRat 19 6))], [(16, 3)], [(1, (mkRat 1400 3))]]
/-- At leaf 110 of the 9-atom cover, part 13, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf110 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(9, (mkRat 700 3))], [(10, 300)], [(5, 300)], [(13, (mkRat 8 3))], [(14, 3)], [(15, (mkRat 4 3))], [(17, (mkRat 7 6))], [(7, 600)], [(1, (mkRat 1400 3))]]
/-- At leaf 111 of the 9-atom cover, part 13, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf111 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(9, (mkRat 700 3))], [(10, 300)], [(5, 300)], [(13, (mkRat 8 3))], [(17, (mkRat 3 2))], [(15, (mkRat 4 3))], [(6, (mkRat 700 3))], [(7, 600)], [(1, (mkRat 1400 3))]]
/-- At leaf 112 of the 9-atom cover, part 13, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf112 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(9, (mkRat 700 3))], [(10, 300)], [(5, 300)], [(16, (mkRat 4 3))], [(17, (mkRat 7 6))], [(14, (mkRat 8 3))], [(6, (mkRat 700 3))], [(7, 600)], [(1, (mkRat 1400 3))]]
/-- At leaf 113 of the 9-atom cover, part 13, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf113 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(9, (mkRat 700 3))], [(10, 300)], [(8, 300)], [(16, (mkRat 4 3))], [(13, (mkRat 7 3))], [(14, (mkRat 8 3))], [(6, (mkRat 700 3))], [(7, 600)], [(1, (mkRat 1400 3))]]
/-- At leaf 114 of the 9-atom cover, part 13, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf114 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(9, (mkRat 700 3))], [(10, 300)], [(5, 300)], [(11, (mkRat 1600 3))], [(6, (mkRat 800 3))], [(7, (mkRat 1900 3))], [(14, (mkRat 22 3))], [(16, (mkRat 5 2))], [(0, (mkRat 1400 3))]]
/-- At leaf 115 of the 9-atom cover, part 13, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf115 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(9, (mkRat 700 3))], [(10, 300)], [(5, 300)], [(11, (mkRat 1600 3))], [(6, (mkRat 800 3))], [(7, (mkRat 1900 3))], [(17, (mkRat 11 6))], [(16, (mkRat 5 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 116 of the 9-atom cover, part 13, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf116 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(9, (mkRat 700 3))], [(10, 300)], [(5, 300)], [(11, (mkRat 1600 3))], [(6, (mkRat 800 3))], [(15, (mkRat 19 6))], [(17, 3)], [(14, (mkRat 20 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 117 of the 9-atom cover, part 13, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf117 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(9, (mkRat 700 3))], [(10, 300)], [(5, 300)], [(11, (mkRat 1600 3))], [(17, (mkRat 4 3))], [(15, (mkRat 7 6))], [(7, 600)], [(14, (mkRat 20 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 118 of the 9-atom cover, part 13, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf118 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(9, (mkRat 700 3))], [(10, 300)], [(5, 300)], [(16, (mkRat 4 3))], [(17, (mkRat 7 6))], [(6, (mkRat 700 3))], [(7, 600)], [(14, (mkRat 20 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 119 of the 9-atom cover, part 13, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf119 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(9, (mkRat 700 3))], [(10, 300)], [(8, 300)], [(16, (mkRat 4 3))], [(11, (mkRat 1400 3))], [(6, (mkRat 700 3))], [(7, 600)], [(14, (mkRat 20 3))], [(3, (mkRat 1400 3))]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 9-atom cover, part 13. -/
noncomputable def simplexGroup01 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15]
/-- The list of simplices charged together as group 2 of the 9-atom cover, part 13. -/
noncomputable def simplexGroup02 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20, quadratureSimplex21, quadratureSimplex22, quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27, quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31]
/-- The list of simplices charged together as group 3 of the 9-atom cover, part 13. -/
noncomputable def simplexGroup03 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36, quadratureSimplex37, quadratureSimplex38, quadratureSimplex39, quadratureSimplex40, quadratureSimplex41, quadratureSimplex42, quadratureSimplex43, quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47]
/-- The list of simplices charged together as group 4 of the 9-atom cover, part 13. -/
noncomputable def simplexGroup04 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex48, quadratureSimplex49, quadratureSimplex50, quadratureSimplex51, quadratureSimplex52, quadratureSimplex53, quadratureSimplex54, quadratureSimplex55, quadratureSimplex56, quadratureSimplex57, quadratureSimplex58, quadratureSimplex59, quadratureSimplex60, quadratureSimplex61, quadratureSimplex62, quadratureSimplex63]
/-- The list of simplices charged together as group 5 of the 9-atom cover, part 13. -/
noncomputable def simplexGroup05 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex64]
/-- Affine form for split 1 of table row 52 in the 9-atom cover, part 13, with opposite signs on the two branches. -/
noncomputable def certificate52Cut01 : CubeRootCellForm 8 :=
  ![-131, 69, -131, 69, 269, -131, 69, -131, 69]
/-- Affine cut subtree 2 assigning points of row 52 to simplices in the 9-atom cover, part 13. -/
noncomputable def certificate52Cover02 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow99
        (.split coordinateRow100
          (.split coordinateRow101
            (.split coordinateRow102
              (.split coordinateRow103
                (coverLeaf0)
                (.split coordinateRow104
                  (coverLeaf1)
                  (coverLeaf2)))
              (.split coordinateRow105
                (coverLeaf3)
                (.split coordinateRow106
                  (coverLeaf4)
                  (coverLeaf5))))
            (.split coordinateRow107
              (.split coordinateRow105
                (coverLeaf6)
                (coverLeaf7))
              (.split coordinateRow108
                (coverLeaf8)
                (coverLeaf9))))
          (.split coordinateRow109
            (.split coordinateRow102
              (.split coordinateRow103
                (coverLeaf10)
                (.split coordinateRow104
                  (coverLeaf11)
                  (coverLeaf12)))
              (.split coordinateRow105
                (coverLeaf13)
                (.split coordinateRow106
                  (coverLeaf14)
                  (coverLeaf15))))
            (.split coordinateRow104
              (.split coordinateRow103
                (coverLeaf16)
                (coverLeaf17))
              (.split coordinateRow110
                (coverLeaf18)
                (coverLeaf19)))))
        (.split coordinateRow101
          (.split coordinateRow102
            (.split coordinateRow103
              (coverLeaf20)
              (.split coordinateRow104
                (coverLeaf21)
                (coverLeaf22)))
            (.split coordinateRow105
              (coverLeaf23)
              (.split coordinateRow106
                (coverLeaf24)
                (coverLeaf25))))
          (.split coordinateRow107
            (.split coordinateRow105
              (.split coordinateRow111
                (coverLeaf26)
                (coverLeaf27))
              (.split coordinateRow111
                (coverLeaf28)
                (coverLeaf29)))
            (.split coordinateRow108
              (.split coordinateRow111
                (coverLeaf30)
                (coverLeaf31))
              (.split coordinateRow111
                (coverLeaf32)
                (.split ![-131, -131, -331, 69, 69, 69, 69, -131, 69]
                  (coverLeaf33)
                  (coverLeaf34))))))
/-- Affine cut subtree 3 assigning points of row 52 to simplices in the 9-atom cover, part 13. -/
noncomputable def certificate52Cover03 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow102
        (.split coordinateRow100
          (.split coordinateRow99
            (.split coordinateRow108
              (.split coordinateRow112
                (coverLeaf35)
                (coverLeaf36))
              (.split coordinateRow113
                (coverLeaf37)
                (.split coordinateRow114
                  (coverLeaf38)
                  (coverLeaf39))))
            (.split coordinateRow108
              (.split coordinateRow112
                (coverLeaf40)
                (coverLeaf41))
              (.split coordinateRow113
                (coverLeaf42)
                (coverLeaf43))))
          (.split coordinateRow109
            (.split coordinateRow108
              (.split coordinateRow112
                (coverLeaf44)
                (.split coordinateRow115
                  (coverLeaf45)
                  (coverLeaf46)))
              (.split coordinateRow113
                (coverLeaf47)
                (coverLeaf48)))
            (.split coordinateRow112
              (.split coordinateRow110
                (coverLeaf49)
                (coverLeaf50))
              (.split coordinateRow108
                (coverLeaf51)
                (.split coordinateRow113
                  (coverLeaf52)
                  (coverLeaf53))))))
        (.split coordinateRow113
          (.split coordinateRow99
            (.split coordinateRow100
              (.split coordinateRow101
                (.split coordinateRow108
                  (coverLeaf54)
                  (coverLeaf55))
                (coverLeaf56))
              (.split coordinateRow108
                (.split coordinateRow115
                  (coverLeaf57)
                  (coverLeaf58))
                (coverLeaf59)))
            (.split coordinateRow101
              (.split coordinateRow108
                (coverLeaf60)
                (coverLeaf61))
              (.split coordinateRow111
                (coverLeaf62)
                (coverLeaf63))))
          (.split coordinateRow99
            (.split coordinateRow101
              (.split coordinateRow100
                (.split coordinateRow114
                  (coverLeaf64)
                  (coverLeaf65))
                (coverLeaf66))
              (.split coordinateRow116
                (coverLeaf67)
                (.split coordinateRow114
                  (coverLeaf68)
                  (coverLeaf69))))
            (.split coordinateRow116
              (.split coordinateRow111
                (coverLeaf70)
                (coverLeaf71))
              (.split coordinateRow101
                (coverLeaf72)
                (coverLeaf73)))))
/-- Affine cut subtree 1 assigning points of row 52 to simplices in the 9-atom cover, part 13. -/
noncomputable def certificate52Cover01 : CubeRootPolytopeCutTree 8 := .split certificate52Cut01 certificate52Cover02 certificate52Cover03
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 52 in the 9-atom cover, part 13. -/
noncomputable def certificate52 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 52, [.subset 272, .subset 160, .gapLower 1, .gapLower 0, .subset 259, .gapLower 5, .subset 55, .subset 143, .subset 147, .gapLower 2, .subset 97],
    (simplexGroup01 ++
      simplexGroup02 ++
      simplexGroup03 ++
      simplexGroup04 ++
      simplexGroup05),
    certificate52Cover01⟩
/-- The list of simplices charged together as group 6 of the 9-atom cover, part 13. -/
noncomputable def simplexGroup06 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex65, quadratureSimplex66, quadratureSimplex67, quadratureSimplex68, quadratureSimplex69, quadratureSimplex70, quadratureSimplex71, quadratureSimplex72, quadratureSimplex73, quadratureSimplex74, quadratureSimplex75, quadratureSimplex76, quadratureSimplex77, quadratureSimplex78, quadratureSimplex79, quadratureSimplex80]
/-- The list of simplices charged together as group 7 of the 9-atom cover, part 13. -/
noncomputable def simplexGroup07 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex81, quadratureSimplex82, quadratureSimplex83, quadratureSimplex84, quadratureSimplex85, quadratureSimplex86, quadratureSimplex87, quadratureSimplex88, quadratureSimplex89, quadratureSimplex90, quadratureSimplex91, quadratureSimplex92, quadratureSimplex93, quadratureSimplex94, quadratureSimplex95, quadratureSimplex96]
/-- The list of simplices charged together as group 8 of the 9-atom cover, part 13. -/
noncomputable def simplexGroup08 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex97, quadratureSimplex98, quadratureSimplex99, quadratureSimplex100, quadratureSimplex101, quadratureSimplex102, quadratureSimplex103, quadratureSimplex104, quadratureSimplex105, quadratureSimplex106, quadratureSimplex107, quadratureSimplex108, quadratureSimplex109, quadratureSimplex110]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 53 in the 9-atom cover, part 13. -/
noncomputable def certificate53 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 53, [.subset 55, .gapLower 0, .subset 143, .subset 79, .subset 83, .subset 142, .gapLower 4, .gapLower 1, .subset 192, .subset 259, .gapLower 2, .subset 145],
    (simplexGroup06 ++
      simplexGroup07 ++
      simplexGroup08),
    .split ![0, 2, 0, 0, 1, -1, 0, 1, -1]
      (.split ![0, 0, -2, 0, 0, 0, 0, -1, 1]
        (.split ![0, 0, -2, 0, -1, 1, 0, -1, 1]
          (.split coordinateRow193
            (.split ![131, 331, 131, -69, 231, 31, -69, 31, -169]
              (coverLeaf74)
              (.split ![331, 131, 131, -69, 231, 31, -69, 31, -169]
                (coverLeaf75)
                (coverLeaf76)))
            (.split coordinateRow194
              (coverLeaf77)
              (.split coordinateRow195
                (coverLeaf78)
                (coverLeaf79))))
          (.split ![331, 131, 331, -69, 331, -69, -69, 131, -269]
            (.split ![131, 131, 531, -69, 331, -69, -69, 131, -269]
              (coverLeaf80)
              (.split ![131, 331, 331, -69, 331, -69, -69, 131, -269]
                (coverLeaf81)
                (coverLeaf82)))
            (.split coordinateRow194
              (coverLeaf83)
              (.split coordinateRow195
                (coverLeaf84)
                (coverLeaf85)))))
        (.split ![0, 0, -1, -1, 0, 0, 0, -1, 1]
          (.split coordinateRow194
            (.split coordinateRow196
              (coverLeaf86)
              (.split coordinateRow197
                (coverLeaf87)
                (coverLeaf88)))
            (.split coordinateRow195
              (coverLeaf89)
              (coverLeaf90)))
          (.split coordinateRow194
            (.split coordinateRow196
              (coverLeaf91)
              (.split coordinateRow197
                (coverLeaf92)
                (coverLeaf93)))
            (.split coordinateRow195
              (coverLeaf94)
              (coverLeaf95)))))
      (.split ![69, 269, 69, 69, 69, -131, 69, 69, -131]
        (.split ![1, 1, 0, 0, 1, -1, 0, 1, -1]
          (.split coordinateRow193
            (.split ![131, -269, 131, -69, -69, 331, -69, -269, 131]
              (coverLeaf96)
              (.split coordinateRow198
                (coverLeaf97)
                (coverLeaf98)))
            (.split coordinateRow194
              (coverLeaf99)
              (.split coordinateRow195
                (coverLeaf100)
                (coverLeaf101))))
          (.split coordinateRow194
            (.split coordinateRow198
              (coverLeaf102)
              (.split coordinateRow193
                (coverLeaf103)
                (coverLeaf104)))
            (.split coordinateRow199
              (coverLeaf105)
              (.split coordinateRow195
                (coverLeaf106)
                (coverLeaf107)))))
        (.split ![-31, 169, 69, 69, -31, -31, 69, -31, -31]
          (.split coordinateRow194
            (.split coordinateRow198
              (coverLeaf108)
              (.split coordinateRow193
                (coverLeaf109)
                (coverLeaf110)))
            (.split coordinateRow199
              (.split ![269, 469, 69, 69, 269, -131, 69, -131, -131]
                (coverLeaf111)
                (coverLeaf112))
              (coverLeaf113)))
          (.split ![393, -207, -207, -207, 193, 193, -207, -7, -7]
            (.split ![269, 269, 269, 69, 69, 69, 69, -131, -131]
              (coverLeaf114)
              (.split ![393, -407, -7, -207, 193, 193, -207, -7, -7]
                (coverLeaf115)
                (coverLeaf116)))
            (.split coordinateRow199
              (.split ![393, -207, -207, -207, 393, -7, -207, -7, -7]
                (coverLeaf117)
                (coverLeaf118))
              (coverLeaf119)))))⟩

end LeanGoldbach.CubeRootNinePolytopePart13
