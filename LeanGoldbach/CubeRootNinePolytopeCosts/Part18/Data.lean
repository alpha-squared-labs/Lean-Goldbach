/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part18.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart18

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex64 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow142, coordinateRow166, coordinateRow171, coordinateRow159, coordinateRow146],
       ![coordinateRow147, coordinateRow148, coordinateRow149, coordinateRow150, coordinateRow167, ![0, (mkRat 2800 13), 0, (mkRat (-2800) 13), (mkRat 2800 13), (mkRat 2800 13), (mkRat (-2800) 13), 0, 0], coordinateRow129, coordinateRow172, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex65 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow142, coordinateRow173, coordinateRow162, coordinateRow154, coordinateRow146],
       ![coordinateRow147, coordinateRow148, coordinateRow149, coordinateRow150, coordinateRow174, coordinateRow175, coordinateRow176, coordinateRow164, coordinateRow155], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex66 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow142, coordinateRow173, coordinateRow162, coordinateRow159, coordinateRow146],
       ![coordinateRow147, coordinateRow148, coordinateRow149, coordinateRow150, coordinateRow174, coordinateRow175, coordinateRow177, coordinateRow165, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex67 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow142, coordinateRow173, coordinateRow171, coordinateRow159, coordinateRow146],
       ![coordinateRow147, coordinateRow148, coordinateRow149, coordinateRow150, coordinateRow174, ![0, (mkRat (-2800) 13), 0, (mkRat 2800 13), (mkRat (-2800) 13), (mkRat (-2800) 13), (mkRat 2800 13), 0, 0], coordinateRow178, coordinateRow172, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow179, coordinateRow166, coordinateRow156, coordinateRow145, coordinateRow146],
       ![coordinateRow147, coordinateRow148, coordinateRow149, coordinateRow180, coordinateRow181, coordinateRow182, coordinateRow169, coordinateRow158, coordinateRow153], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow179, coordinateRow166, coordinateRow156, coordinateRow159, coordinateRow146],
       ![coordinateRow147, coordinateRow148, coordinateRow149, coordinateRow180, coordinateRow181, coordinateRow182, coordinateRow170, coordinateRow160, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow179, coordinateRow166, coordinateRow171, coordinateRow159, coordinateRow146],
       ![coordinateRow147, coordinateRow148, coordinateRow149, coordinateRow180, coordinateRow181, coordinateRow183, coordinateRow129, coordinateRow172, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow184, coordinateRow141, coordinateRow173, coordinateRow162, coordinateRow154, coordinateRow146],
       ![coordinateRow147, coordinateRow148, coordinateRow185, coordinateRow186, coordinateRow150, coordinateRow182, coordinateRow176, coordinateRow164, coordinateRow155], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow184, coordinateRow141, coordinateRow173, coordinateRow162, coordinateRow159, coordinateRow146],
       ![coordinateRow147, coordinateRow148, coordinateRow185, coordinateRow186, coordinateRow150, coordinateRow182, coordinateRow177, coordinateRow165, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex73 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow184, coordinateRow141, coordinateRow173, coordinateRow171, coordinateRow159, coordinateRow146],
       ![coordinateRow147, coordinateRow148, coordinateRow185, coordinateRow186, coordinateRow150, coordinateRow187, coordinateRow178, coordinateRow172, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow184, coordinateRow141, coordinateRow179, coordinateRow171, coordinateRow159, coordinateRow146],
       ![coordinateRow147, coordinateRow148, coordinateRow185, coordinateRow186, coordinateRow180, coordinateRow181, coordinateRow188, coordinateRow172, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow184, coordinateRow189, coordinateRow179, coordinateRow171, coordinateRow159, coordinateRow146],
       ![coordinateRow147, coordinateRow148, coordinateRow185, ![(mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-1883) 13), (mkRat (-1883) 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat 917 13)], coordinateRow190, coordinateRow191, coordinateRow188, coordinateRow172, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow192, coordinateRow179, coordinateRow166, coordinateRow156, coordinateRow145, coordinateRow146],
       ![coordinateRow147, coordinateRow148, coordinateRow193, coordinateRow194, coordinateRow191, coordinateRow182, coordinateRow169, coordinateRow158, coordinateRow153], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex77 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow192, coordinateRow179, coordinateRow166, coordinateRow156, coordinateRow159, coordinateRow146],
       ![coordinateRow147, coordinateRow148, coordinateRow193, coordinateRow194, coordinateRow191, coordinateRow182, coordinateRow170, coordinateRow160, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex78 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow192, coordinateRow179, coordinateRow166, coordinateRow171, coordinateRow159, coordinateRow146],
       ![coordinateRow147, coordinateRow148, coordinateRow193, coordinateRow194, coordinateRow191, coordinateRow183, coordinateRow129, coordinateRow172, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex79 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow192, coordinateRow189, coordinateRow179, coordinateRow171, coordinateRow159, coordinateRow146],
       ![coordinateRow147, coordinateRow148, coordinateRow193, ![(mkRat (-917) 13), (mkRat 483 13), (mkRat 483 13), (mkRat (-917) 13), (mkRat 1883 13), (mkRat 1883 13), (mkRat (-917) 13), (mkRat 483 13), (mkRat (-917) 13)], coordinateRow195, coordinateRow191, coordinateRow188, coordinateRow172, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex80 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow139, coordinateRow196, coordinateRow192, coordinateRow179, coordinateRow166, coordinateRow156, coordinateRow145, coordinateRow146],
       ![coordinateRow147, coordinateRow197, coordinateRow198, coordinateRow199, coordinateRow191, coordinateRow182, coordinateRow169, coordinateRow158, coordinateRow153], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex81 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow139, coordinateRow196, coordinateRow192, coordinateRow179, coordinateRow166, coordinateRow156, coordinateRow159, coordinateRow146],
       ![coordinateRow147, coordinateRow197, coordinateRow198, coordinateRow199, coordinateRow191, coordinateRow182, coordinateRow170, coordinateRow160, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex82 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow139, coordinateRow196, coordinateRow192, coordinateRow179, coordinateRow166, coordinateRow171, coordinateRow159, coordinateRow146],
       ![coordinateRow147, coordinateRow197, coordinateRow198, coordinateRow199, coordinateRow191, coordinateRow183, coordinateRow129, coordinateRow172, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex83 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow139, coordinateRow196, coordinateRow192, coordinateRow189, coordinateRow179, coordinateRow171, coordinateRow159, coordinateRow146],
       ![coordinateRow147, coordinateRow197, coordinateRow198, coordinateRow200, coordinateRow195, coordinateRow191, coordinateRow188, coordinateRow172, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex84 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow201, coordinateRow139, coordinateRow184, coordinateRow141, coordinateRow173, coordinateRow162, coordinateRow154, coordinateRow146],
       ![coordinateRow202, coordinateRow203, coordinateRow148, coordinateRow199, coordinateRow150, coordinateRow182, coordinateRow176, coordinateRow164, coordinateRow155], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex85 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow201, coordinateRow139, coordinateRow184, coordinateRow141, coordinateRow173, coordinateRow162, coordinateRow159, coordinateRow146],
       ![coordinateRow202, coordinateRow203, coordinateRow148, coordinateRow199, coordinateRow150, coordinateRow182, coordinateRow177, coordinateRow165, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex86 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow201, coordinateRow139, coordinateRow184, coordinateRow141, coordinateRow173, coordinateRow171, coordinateRow159, coordinateRow146],
       ![coordinateRow202, coordinateRow203, coordinateRow148, coordinateRow199, coordinateRow150, coordinateRow187, coordinateRow178, coordinateRow172, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 87 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex87 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow201, coordinateRow139, coordinateRow184, coordinateRow141, coordinateRow179, coordinateRow171, coordinateRow159, coordinateRow146],
       ![coordinateRow202, coordinateRow203, coordinateRow148, coordinateRow199, coordinateRow180, coordinateRow181, coordinateRow188, coordinateRow172, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 88 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex88 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow201, coordinateRow139, coordinateRow184, coordinateRow189, coordinateRow179, coordinateRow171, coordinateRow159, coordinateRow146],
       ![coordinateRow202, coordinateRow203, coordinateRow148, ![(mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-1883) 13), (mkRat (-1883) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13)], coordinateRow190, coordinateRow191, coordinateRow188, coordinateRow172, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 89 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex89 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow201, coordinateRow139, coordinateRow196, coordinateRow189, coordinateRow179, coordinateRow171, coordinateRow159, coordinateRow146],
       ![coordinateRow202, coordinateRow203, coordinateRow197, coordinateRow198, coordinateRow204, coordinateRow191, coordinateRow188, coordinateRow172, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 90 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex90 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow201, coordinateRow205, coordinateRow196, coordinateRow189, coordinateRow179, coordinateRow171, coordinateRow159, coordinateRow146],
       ![coordinateRow202, ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-2152) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13)], ![(mkRat 483 13), (mkRat 483 13), (mkRat 483 13), (mkRat 483 13), (mkRat 483 13), (mkRat 1883 13), (mkRat 483 13), (mkRat (-917) 13), (mkRat (-917) 13)], coordinateRow206, coordinateRow204, coordinateRow191, coordinateRow188, coordinateRow172, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 91 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex91 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow207, coordinateRow196, coordinateRow192, coordinateRow179, coordinateRow166, coordinateRow156, coordinateRow145, coordinateRow146],
       ![coordinateRow208, coordinateRow209, coordinateRow206, coordinateRow199, coordinateRow191, coordinateRow182, coordinateRow169, coordinateRow158, coordinateRow153], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 92 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex92 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow207, coordinateRow196, coordinateRow192, coordinateRow179, coordinateRow166, coordinateRow156, coordinateRow159, coordinateRow146],
       ![coordinateRow208, coordinateRow209, coordinateRow206, coordinateRow199, coordinateRow191, coordinateRow182, coordinateRow170, coordinateRow160, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 93 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex93 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow207, coordinateRow196, coordinateRow192, coordinateRow179, coordinateRow166, coordinateRow171, coordinateRow159, coordinateRow146],
       ![coordinateRow208, coordinateRow209, coordinateRow206, coordinateRow199, coordinateRow191, coordinateRow183, coordinateRow129, coordinateRow172, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 94 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex94 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow207, coordinateRow196, coordinateRow192, coordinateRow189, coordinateRow179, coordinateRow171, coordinateRow159, coordinateRow146],
       ![coordinateRow208, coordinateRow209, coordinateRow206, coordinateRow200, coordinateRow195, coordinateRow191, coordinateRow188, coordinateRow172, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 95 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex95 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow207, coordinateRow205, coordinateRow196, coordinateRow189, coordinateRow179, coordinateRow171, coordinateRow159, coordinateRow146],
       ![coordinateRow208, ![(mkRat (-1048) 13), (mkRat 552 13), (mkRat 552 13), (mkRat 552 13), (mkRat 552 13), (mkRat 2152 13), (mkRat (-1048) 13), (mkRat 552 13), (mkRat (-1048) 13)], ![(mkRat 1400 13), 0, 0, 0, 0, 0, (mkRat 1400 13), (mkRat (-1400) 13), 0], coordinateRow206, coordinateRow204, coordinateRow191, coordinateRow188, coordinateRow172, coordinateRow161], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 18, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(8, (mkRat 1000 3))], [(7, (mkRat 1400 3))], [(6, 300)], [(13, (mkRat 7 4))], [(14, (mkRat 19 12))], [(12, 3)], [(0, (mkRat 1400 3))]]
/-- At leaf 1 of the 9-atom cover, part 18, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(8, (mkRat 1000 3))], [(7, (mkRat 1400 3))], [(6, 300)], [(11, (mkRat 7 2))], [(14, (mkRat 5 3))], [(15, (mkRat 3 2))], [(0, (mkRat 1400 3))]]
/-- At leaf 2 of the 9-atom cover, part 18, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(8, (mkRat 1000 3))], [(7, (mkRat 1400 3))], [(6, 300)], [(11, (mkRat 7 2))], [(12, (mkRat 10 3))], [(15, (mkRat 4 3))], [(2, (mkRat 700 3))]]
/-- At leaf 3 of the 9-atom cover, part 18, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(9, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(8, (mkRat 1000 3))], [(7, (mkRat 1400 3))], [(15, (mkRat 3 2))], [(13, (mkRat 4 3))], [(11, (mkRat 19 6))], [(12, 3)], [(0, (mkRat 1400 3))]]
/-- At leaf 4 of the 9-atom cover, part 18, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(9, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(8, (mkRat 1000 3))], [(14, (mkRat 7 3))], [(15, (mkRat 13 6))], [(6, (mkRat 800 3))], [(11, (mkRat 19 6))], [(12, 3)], [(0, (mkRat 1400 3))]]
/-- At leaf 5 of the 9-atom cover, part 18, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(9, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(15, (mkRat 5 3))], [(14, (mkRat 3 2))], [(7, (mkRat 1300 3))], [(6, (mkRat 800 3))], [(11, (mkRat 19 6))], [(12, 3)], [(0, (mkRat 1400 3))]]
/-- At leaf 6 of the 9-atom cover, part 18, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(3, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(15, (mkRat 3 2))], [(8, 300)], [(7, (mkRat 1300 3))], [(6, (mkRat 800 3))], [(11, (mkRat 19 6))], [(12, 3)], [(0, (mkRat 1400 3))]]
/-- At leaf 7 of the 9-atom cover, part 18, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(8, (mkRat 1000 3))], [(7, (mkRat 1400 3))], [(6, 300)], [(13, (mkRat 7 4))], [(14, (mkRat 19 12))], [(12, (mkRat 4 3))], [(1, (mkRat 700 3))]]
/-- At leaf 8 of the 9-atom cover, part 18, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(8, (mkRat 1000 3))], [(7, (mkRat 1400 3))], [(6, 300)], [(5, 700)], [(14, (mkRat 3 2))], [(15, (mkRat 800 3))], [(1, (mkRat 700 3))]]
/-- At leaf 9 of the 9-atom cover, part 18, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(9, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(8, (mkRat 1000 3))], [(7, (mkRat 1400 3))], [(6, 300)], [(5, 700)], [(12, (mkRat 3 2))], [(15, (mkRat 800 3))], [(2, (mkRat 700 3))]]
/-- At leaf 10 of the 9-atom cover, part 18, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(9, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(8, (mkRat 1000 3))], [(7, (mkRat 1400 3))], [(15, (mkRat 3 2))], [(13, (mkRat 4 3))], [(5, (mkRat 1900 3))], [(12, (mkRat 4 3))], [(1, (mkRat 700 3))]]
/-- At leaf 11 of the 9-atom cover, part 18, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(9, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(8, (mkRat 1000 3))], [(14, (mkRat 7 3))], [(15, (mkRat 13 6))], [(6, (mkRat 800 3))], [(5, (mkRat 1900 3))], [(12, (mkRat 4 3))], [(1, (mkRat 700 3))]]
/-- At leaf 12 of the 9-atom cover, part 18, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(9, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(15, (mkRat 5 3))], [(14, (mkRat 3 2))], [(7, (mkRat 1300 3))], [(6, (mkRat 800 3))], [(5, (mkRat 1900 3))], [(12, (mkRat 4 3))], [(1, (mkRat 700 3))]]
/-- At leaf 13 of the 9-atom cover, part 18, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(3, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(15, (mkRat 3 2))], [(8, 300)], [(7, (mkRat 1300 3))], [(6, (mkRat 800 3))], [(5, (mkRat 1900 3))], [(12, (mkRat 4 3))], [(1, (mkRat 700 3))]]
/-- At leaf 14 of the 9-atom cover, part 18, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(9, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(8, (mkRat 1000 3))], [(7, (mkRat 1400 3))], [(15, (mkRat 3 2))], [(11, (mkRat 4 3))], [(13, (mkRat 5 3))], [(14, (mkRat 3 2))], [(0, (mkRat 1400 3))]]
/-- At leaf 15 of the 9-atom cover, part 18, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(4, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(15, (mkRat 3 2))], [(8, (mkRat 1000 3))], [(7, (mkRat 1400 3))], [(6, (mkRat 800 3))], [(13, (mkRat 5 3))], [(14, (mkRat 3 2))], [(0, (mkRat 1400 3))]]
/-- At leaf 16 of the 9-atom cover, part 18, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(9, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(8, (mkRat 1000 3))], [(7, (mkRat 1400 3))], [(15, (mkRat 3 2))], [(11, (mkRat 4 3))], [(5, (mkRat 2000 3))], [(14, (mkRat 4 3))], [(2, (mkRat 700 3))]]
/-- At leaf 17 of the 9-atom cover, part 18, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(4, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(15, (mkRat 3 2))], [(8, (mkRat 1000 3))], [(7, (mkRat 1400 3))], [(6, (mkRat 800 3))], [(5, (mkRat 2000 3))], [(14, (mkRat 4 3))], [(2, (mkRat 700 3))]]
/-- At leaf 18 of the 9-atom cover, part 18, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(9, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(8, (mkRat 1000 3))], [(7, (mkRat 1400 3))], [(12, (mkRat 3 2))], [(14, (mkRat 800 3))], [(11, (mkRat 7 6))], [(5, 600)], [(0, (mkRat 1400 3))]]
/-- At leaf 19 of the 9-atom cover, part 18, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(9, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(8, (mkRat 1000 3))], [(7, (mkRat 1400 3))], [(15, (mkRat 3 2))], [(14, (mkRat 800 3))], [(13, (mkRat 7 6))], [(5, 600)], [(0, (mkRat 1400 3))]]
/-- At leaf 20 of the 9-atom cover, part 18, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(4, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(15, (mkRat 3 2))], [(8, (mkRat 1000 3))], [(7, (mkRat 1400 3))], [(12, (mkRat 4 3))], [(13, (mkRat 7 6))], [(5, 600)], [(0, (mkRat 1400 3))]]
/-- At leaf 21 of the 9-atom cover, part 18, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(9, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(8, (mkRat 1000 3))], [(14, (mkRat 7 3))], [(12, (mkRat 13 6))], [(13, (mkRat 4 3))], [(11, (mkRat 7 6))], [(5, 600)], [(0, (mkRat 1400 3))]]
/-- At leaf 22 of the 9-atom cover, part 18, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(9, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(15, (mkRat 5 3))], [(14, (mkRat 3 2))], [(7, (mkRat 1300 3))], [(13, (mkRat 4 3))], [(11, (mkRat 7 6))], [(5, 600)], [(0, (mkRat 1400 3))]]
/-- At leaf 23 of the 9-atom cover, part 18, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(3, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(15, (mkRat 3 2))], [(8, 300)], [(7, (mkRat 1300 3))], [(13, (mkRat 4 3))], [(11, (mkRat 7 6))], [(5, 600)], [(0, (mkRat 1400 3))]]
/-- At leaf 24 of the 9-atom cover, part 18, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(4, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(13, (mkRat 3 2))], [(8, (mkRat 1000 3))], [(15, (mkRat 7 3))], [(12, (mkRat 13 6))], [(6, (mkRat 700 3))], [(5, 600)], [(0, (mkRat 1400 3))]]
/-- At leaf 25 of the 9-atom cover, part 18, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(4, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(13, (mkRat 3 2))], [(14, (mkRat 5 3))], [(15, (mkRat 3 2))], [(7, (mkRat 1300 3))], [(6, (mkRat 700 3))], [(5, 600)], [(0, (mkRat 1400 3))]]
/-- At leaf 26 of the 9-atom cover, part 18, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(4, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(15, 300)], [(14, (mkRat 4 3))], [(8, 300)], [(7, (mkRat 1300 3))], [(6, (mkRat 700 3))], [(5, 600)], [(0, (mkRat 1400 3))]]
/-- At leaf 27 of the 9-atom cover, part 18, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(3, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(15, 300)], [(13, (mkRat 4 3))], [(8, 300)], [(7, (mkRat 1300 3))], [(6, (mkRat 700 3))], [(5, 600)], [(0, (mkRat 1400 3))]]
/-- At leaf 28 of the 9-atom cover, part 18, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(10, 70)], [(9, 80)], [(8, 70)], [(7, 80)], [(5, 160)], [(12, (mkRat 9 10))], [(3, 130)], [(14, (mkRat 19 40))], [(0, 85)]]
/-- At leaf 29 of the 9-atom cover, part 18, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(10, 70)], [(9, 80)], [(8, 70)], [(7, 80)], [(5, 160)], [(12, (mkRat 9 10))], [(15, (mkRat 13 20))], [(14, (mkRat 3 5))], [(11, (mkRat 17 20))]]
/-- At leaf 30 of the 9-atom cover, part 18, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(10, 70)], [(9, 80)], [(8, 70)], [(7, 80)], [(5, 160)], [(13, (mkRat 9 20))], [(15, (mkRat 2 5))], [(3, 120)], [(11, (mkRat 17 20))]]
/-- At leaf 31 of the 9-atom cover, part 18, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(10, 70)], [(9, 80)], [(8, 70)], [(7, 80)], [(15, (mkRat 2 5))], [(13, (mkRat 7 20))], [(12, (mkRat 4 5))], [(3, 120)], [(11, (mkRat 17 20))]]
/-- At leaf 32 of the 9-atom cover, part 18, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(10, 70)], [(9, 80)], [(8, 70)], [(14, 80)], [(15, (mkRat 7 20))], [(5, 140)], [(12, (mkRat 4 5))], [(3, 120)], [(11, (mkRat 17 20))]]
/-- At leaf 33 of the 9-atom cover, part 18, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(10, 70)], [(9, 80)], [(15, (mkRat 7 20))], [(14, 60)], [(7, 70)], [(5, 140)], [(12, (mkRat 4 5))], [(3, 120)], [(11, (mkRat 17 20))]]
/-- At leaf 34 of the 9-atom cover, part 18, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(10, 70)], [(4, 80)], [(15, (mkRat 7 20))], [(8, 60)], [(7, 70)], [(5, 140)], [(12, (mkRat 4 5))], [(3, 120)], [(11, (mkRat 17 20))]]
/-- At leaf 35 of the 9-atom cover, part 18, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(10, 70)], [(9, 80)], [(8, 70)], [(7, 80)], [(6, 160)], [(12, (mkRat 17 20))], [(3, 130)], [(15, (mkRat 19 40))], [(0, 85)]]
/-- At leaf 36 of the 9-atom cover, part 18, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(10, 70)], [(9, 80)], [(8, 70)], [(7, 80)], [(6, 160)], [(12, (mkRat 17 20))], [(14, (mkRat 13 20))], [(15, (mkRat 3 5))], [(2, 170)]]
/-- At leaf 37 of the 9-atom cover, part 18, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(10, 70)], [(9, 80)], [(8, 70)], [(7, 80)], [(6, 160)], [(13, (mkRat 17 40))], [(14, (mkRat 3 8))], [(3, 120)], [(2, 170)]]
/-- At leaf 38 of the 9-atom cover, part 18, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(10, 70)], [(9, 80)], [(8, 70)], [(7, 80)], [(15, (mkRat 2 5))], [(13, (mkRat 7 20))], [(12, (mkRat 3 4))], [(3, 120)], [(2, 170)]]
/-- At leaf 39 of the 9-atom cover, part 18, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(10, 70)], [(9, 80)], [(8, 70)], [(14, 80)], [(15, (mkRat 7 20))], [(6, 140)], [(12, (mkRat 3 4))], [(3, 120)], [(2, 170)]]
/-- At leaf 40 of the 9-atom cover, part 18, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(10, 70)], [(9, 80)], [(15, (mkRat 7 20))], [(14, 60)], [(7, 70)], [(6, 140)], [(12, (mkRat 3 4))], [(3, 120)], [(2, 170)]]
/-- At leaf 41 of the 9-atom cover, part 18, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(10, 70)], [(4, 80)], [(15, (mkRat 7 20))], [(8, 60)], [(7, 70)], [(6, 140)], [(12, (mkRat 3 4))], [(3, 120)], [(2, 170)]]
/-- At leaf 42 of the 9-atom cover, part 18, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(10, 70)], [(9, 80)], [(8, 70)], [(12, 80)], [(11, (mkRat 7 20))], [(5, 160)], [(14, (mkRat 9 20))], [(15, (mkRat 2 5))], [(3, 120)]]
/-- At leaf 43 of the 9-atom cover, part 18, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(10, 70)], [(9, 80)], [(8, 70)], [(12, 80)], [(11, (mkRat 7 20))], [(5, 160)], [(2, 180)], [(15, (mkRat 13 20))], [(0, 120)]]
/-- At leaf 44 of the 9-atom cover, part 18, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(10, 70)], [(9, 80)], [(8, 70)], [(12, 80)], [(11, (mkRat 7 20))], [(13, (mkRat 2 5))], [(14, (mkRat 7 20))], [(2, 160)], [(3, 120)]]
/-- At leaf 45 of the 9-atom cover, part 18, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(10, 70)], [(9, 80)], [(8, 70)], [(12, 80)], [(15, 70)], [(13, (mkRat 3 10))], [(5, 140)], [(2, 160)], [(3, 120)]]
/-- At leaf 46 of the 9-atom cover, part 18, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(10, 70)], [(9, 80)], [(8, 70)], [(14, 80)], [(15, 70)], [(11, (mkRat 3 10))], [(5, 140)], [(2, 160)], [(3, 120)]]
/-- At leaf 47 of the 9-atom cover, part 18, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(10, 70)], [(9, 80)], [(15, (mkRat 7 20))], [(14, 60)], [(12, 70)], [(11, (mkRat 3 10))], [(5, 140)], [(2, 160)], [(3, 120)]]
/-- At leaf 48 of the 9-atom cover, part 18, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(10, 70)], [(4, 80)], [(15, (mkRat 7 20))], [(8, 60)], [(12, 70)], [(11, (mkRat 3 10))], [(5, 140)], [(2, 160)], [(3, 120)]]
/-- At leaf 49 of the 9-atom cover, part 18, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(10, 70)], [(9, 80)], [(1, 70)], [(12, 60)], [(7, 70)], [(5, 160)], [(14, (mkRat 9 20))], [(15, (mkRat 2 5))], [(3, 120)]]
/-- At leaf 50 of the 9-atom cover, part 18, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(10, 70)], [(9, 80)], [(1, 70)], [(12, 60)], [(7, 70)], [(5, 160)], [(2, 180)], [(15, (mkRat 13 20))], [(0, 120)]]
/-- At leaf 51 of the 9-atom cover, part 18, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(10, 70)], [(9, 80)], [(1, 70)], [(12, 60)], [(7, 70)], [(13, (mkRat 2 5))], [(14, (mkRat 7 20))], [(2, 160)], [(3, 120)]]
/-- At leaf 52 of the 9-atom cover, part 18, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(10, 70)], [(9, 80)], [(1, 70)], [(12, 60)], [(15, 70)], [(13, (mkRat 3 10))], [(5, 140)], [(2, 160)], [(3, 120)]]
/-- At leaf 53 of the 9-atom cover, part 18, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(10, 70)], [(9, 80)], [(1, 70)], [(14, 60)], [(15, 50)], [(7, 60)], [(5, 140)], [(2, 160)], [(3, 120)]]
/-- At leaf 54 of the 9-atom cover, part 18, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(10, 70)], [(9, 80)], [(15, (mkRat 7 20))], [(14, 60)], [(12, 50)], [(7, 60)], [(5, 140)], [(2, 160)], [(3, 120)]]
/-- At leaf 55 of the 9-atom cover, part 18, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(10, 70)], [(4, 80)], [(15, (mkRat 7 20))], [(1, 60)], [(12, 50)], [(7, 60)], [(5, 140)], [(2, 160)], [(3, 120)]]
/-- At leaf 56 of the 9-atom cover, part 18, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(10, (mkRat 1800 13))], [(9, (mkRat 1800 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(4, (mkRat 3000 13))], [(3, (mkRat 3800 13))], [(14, (mkRat 21 26))], [(15, (mkRat 19 26))], [(0, (mkRat 3600 13))]]
/-- At leaf 57 of the 9-atom cover, part 18, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(10, (mkRat 1800 13))], [(9, (mkRat 1800 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(4, (mkRat 3000 13))], [(3, (mkRat 3800 13))], [(13, (mkRat 21 13))], [(15, (mkRat 10 13))], [(1, (mkRat 1800 13))]]
/-- At leaf 58 of the 9-atom cover, part 18, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(10, (mkRat 1800 13))], [(9, (mkRat 1800 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(4, (mkRat 3000 13))], [(15, (mkRat 19 26))], [(14, (mkRat 17 26))], [(13, (mkRat 19 13))], [(0, (mkRat 3600 13))]]
/-- At leaf 59 of the 9-atom cover, part 18, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(10, (mkRat 1800 13))], [(9, (mkRat 1800 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 15 13))], [(15, (mkRat 14 13))], [(3, (mkRat 3400 13))], [(13, (mkRat 19 13))], [(0, (mkRat 3600 13))]]
/-- At leaf 60 of the 9-atom cover, part 18, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(10, (mkRat 1800 13))], [(9, (mkRat 1800 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(4, (mkRat 3000 13))], [(15, (mkRat 19 26))], [(14, (mkRat 17 26))], [(13, (mkRat 16 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 61 of the 9-atom cover, part 18, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(10, (mkRat 1800 13))], [(9, (mkRat 1800 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 15 13))], [(15, (mkRat 14 13))], [(12, (mkRat 17 13))], [(13, (mkRat 16 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 62 of the 9-atom cover, part 18, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(10, (mkRat 1800 13))], [(9, (mkRat 1800 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(4, (mkRat 3000 13))], [(12, (mkRat 19 13))], [(13, (mkRat 18 13))], [(15, (mkRat 10 13))], [(1, (mkRat 1800 13))]]
/-- At leaf 63 of the 9-atom cover, part 18, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(10, (mkRat 1800 13))], [(9, (mkRat 1800 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(4, (mkRat 3000 13))], [(12, (mkRat 19 13))], [(14, (mkRat 9 13))], [(15, (mkRat 8 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 64 of the 9-atom cover, part 18, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(10, (mkRat 1800 13))], [(9, (mkRat 1800 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(15, (mkRat 15 13))], [(12, (mkRat 14 13))], [(3, (mkRat 3600 13))], [(14, (mkRat 10 13))], [(1, (mkRat 1800 13))]]
/-- At leaf 65 of the 9-atom cover, part 18, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(10, (mkRat 1800 13))], [(9, (mkRat 1800 13))], [(16, (mkRat 1600 13))], [(15, (mkRat 7 13))], [(7, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(3, (mkRat 3600 13))], [(14, (mkRat 10 13))], [(1, (mkRat 1800 13))]]
/-- At leaf 66 of the 9-atom cover, part 18, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(6, (mkRat 1800 13))], [(16, (mkRat 1600 13))], [(9, (mkRat 1800 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(3, (mkRat 3600 13))], [(14, (mkRat 10 13))], [(1, (mkRat 1800 13))]]
/-- At leaf 67 of the 9-atom cover, part 18, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(10, (mkRat 1800 13))], [(9, (mkRat 1800 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(15, (mkRat 15 13))], [(12, (mkRat 14 13))], [(13, (mkRat 9 13))], [(14, (mkRat 8 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 68 of the 9-atom cover, part 18, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(10, (mkRat 1800 13))], [(9, (mkRat 1800 13))], [(16, (mkRat 1600 13))], [(15, (mkRat 7 13))], [(7, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(13, (mkRat 9 13))], [(14, (mkRat 8 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 69 of the 9-atom cover, part 18, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(6, (mkRat 1800 13))], [(16, (mkRat 1600 13))], [(9, (mkRat 1800 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(13, (mkRat 9 13))], [(14, (mkRat 8 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 70 of the 9-atom cover, part 18, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(10, (mkRat 1800 13))], [(9, (mkRat 1800 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 15 13))], [(15, (mkRat 2800 13))], [(12, 1)], [(3, (mkRat 3200 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 71 of the 9-atom cover, part 18, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(10, (mkRat 1800 13))], [(9, (mkRat 1800 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(14, (mkRat 15 13))], [(15, (mkRat 2800 13))], [(13, 1)], [(3, (mkRat 3200 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 72 of the 9-atom cover, part 18, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(10, (mkRat 1800 13))], [(9, (mkRat 1800 13))], [(15, (mkRat 1600 13))], [(14, (mkRat 7 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 14 13))], [(13, 1)], [(3, (mkRat 3200 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 73 of the 9-atom cover, part 18, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(6, (mkRat 1800 13))], [(15, (mkRat 1600 13))], [(9, (mkRat 1800 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 14 13))], [(13, 1)], [(3, (mkRat 3200 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 74 of the 9-atom cover, part 18, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(10, (mkRat 1800 13))], [(9, (mkRat 1800 13))], [(8, (mkRat 1600 13))], [(14, (mkRat 1600 13))], [(11, (mkRat 7 13))], [(4, (mkRat 2800 13))], [(3, (mkRat 3400 13))], [(15, (mkRat 19 13))], [(0, (mkRat 3600 13))]]
/-- At leaf 75 of the 9-atom cover, part 18, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(10, (mkRat 1800 13))], [(9, (mkRat 1800 13))], [(8, (mkRat 1600 13))], [(14, (mkRat 1600 13))], [(11, (mkRat 7 13))], [(4, (mkRat 2800 13))], [(16, (mkRat 17 13))], [(15, (mkRat 16 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 76 of the 9-atom cover, part 18, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(10, (mkRat 1800 13))], [(9, (mkRat 1800 13))], [(8, (mkRat 1600 13))], [(14, (mkRat 1600 13))], [(11, (mkRat 7 13))], [(13, (mkRat 14 13))], [(16, 1)], [(3, (mkRat 3200 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 77 of the 9-atom cover, part 18, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf77 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(10, (mkRat 1800 13))], [(9, (mkRat 1800 13))], [(12, (mkRat 8 13))], [(14, (mkRat 1400 13))], [(7, (mkRat 1400 13))], [(4, (mkRat 2800 13))], [(3, (mkRat 3400 13))], [(15, (mkRat 19 13))], [(0, (mkRat 3600 13))]]
/-- At leaf 78 of the 9-atom cover, part 18, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf78 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(10, (mkRat 1800 13))], [(9, (mkRat 1800 13))], [(12, (mkRat 8 13))], [(14, (mkRat 1400 13))], [(7, (mkRat 1400 13))], [(4, (mkRat 2800 13))], [(16, (mkRat 17 13))], [(15, (mkRat 16 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 79 of the 9-atom cover, part 18, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf79 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(10, (mkRat 1800 13))], [(9, (mkRat 1800 13))], [(12, (mkRat 8 13))], [(14, (mkRat 1400 13))], [(7, (mkRat 1400 13))], [(13, (mkRat 14 13))], [(16, 1)], [(3, (mkRat 3200 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 80 of the 9-atom cover, part 18, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf80 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(10, (mkRat 1800 13))], [(9, (mkRat 1800 13))], [(15, (mkRat 1600 13))], [(13, (mkRat 7 13))], [(14, (mkRat 1600 13))], [(11, (mkRat 7 13))], [(4, 200)], [(3, (mkRat 3200 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 81 of the 9-atom cover, part 18, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf81 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(6, (mkRat 1800 13))], [(15, (mkRat 1600 13))], [(9, (mkRat 1800 13))], [(8, (mkRat 1400 13))], [(14, (mkRat 1600 13))], [(11, (mkRat 7 13))], [(4, 200)], [(3, (mkRat 3200 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 82 of the 9-atom cover, part 18, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf82 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(10, (mkRat 1800 13))], [(9, (mkRat 1800 13))], [(15, (mkRat 1600 13))], [(16, (mkRat 7 13))], [(14, (mkRat 1200 13))], [(7, (mkRat 1400 13))], [(4, 200)], [(3, (mkRat 3200 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 83 of the 9-atom cover, part 18, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf83 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(10, (mkRat 1800 13))], [(9, (mkRat 1800 13))], [(12, (mkRat 8 13))], [(16, (mkRat 7 13))], [(13, (mkRat 6 13))], [(7, (mkRat 1400 13))], [(4, 200)], [(3, (mkRat 3200 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 84 of the 9-atom cover, part 18, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf84 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(6, (mkRat 1800 13))], [(15, (mkRat 1600 13))], [(9, (mkRat 1800 13))], [(12, (mkRat 7 13))], [(14, (mkRat 1200 13))], [(7, (mkRat 1400 13))], [(4, 200)], [(3, (mkRat 3200 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 85 of the 9-atom cover, part 18, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf85 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(10, (mkRat 1800 13))], [(14, (mkRat 9 13))], [(12, (mkRat 8 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1400 13))], [(4, (mkRat 2800 13))], [(3, (mkRat 3400 13))], [(15, (mkRat 19 13))], [(0, (mkRat 3600 13))]]
/-- At leaf 86 of the 9-atom cover, part 18, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf86 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(10, (mkRat 1800 13))], [(14, (mkRat 9 13))], [(12, (mkRat 8 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1400 13))], [(4, (mkRat 2800 13))], [(16, (mkRat 17 13))], [(15, (mkRat 16 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 87 of the 9-atom cover, part 18, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf87 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(10, (mkRat 1800 13))], [(14, (mkRat 9 13))], [(12, (mkRat 8 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1400 13))], [(13, (mkRat 14 13))], [(16, 1)], [(3, (mkRat 3200 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 88 of the 9-atom cover, part 18, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf88 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(5, (mkRat 1800 13))], [(14, (mkRat 8 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1400 13))], [(4, (mkRat 2800 13))], [(3, (mkRat 3400 13))], [(15, (mkRat 19 13))], [(0, (mkRat 3600 13))]]
/-- At leaf 89 of the 9-atom cover, part 18, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf89 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(5, (mkRat 1800 13))], [(14, (mkRat 8 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1400 13))], [(4, (mkRat 2800 13))], [(16, (mkRat 17 13))], [(15, (mkRat 16 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 90 of the 9-atom cover, part 18, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf90 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(5, (mkRat 1800 13))], [(14, (mkRat 8 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1400 13))], [(13, (mkRat 14 13))], [(16, 1)], [(3, (mkRat 3200 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 91 of the 9-atom cover, part 18, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf91 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(10, (mkRat 1800 13))], [(15, (mkRat 9 13))], [(12, (mkRat 8 13))], [(14, (mkRat 1400 13))], [(13, (mkRat 6 13))], [(7, (mkRat 1400 13))], [(4, 200)], [(3, (mkRat 3200 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 92 of the 9-atom cover, part 18, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf92 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(5, (mkRat 1800 13))], [(15, (mkRat 8 13))], [(9, (mkRat 1600 13))], [(14, (mkRat 1400 13))], [(13, (mkRat 6 13))], [(7, (mkRat 1400 13))], [(4, 200)], [(3, (mkRat 3200 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 93 of the 9-atom cover, part 18, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf93 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(6, (mkRat 1800 13))], [(14, (mkRat 1600 13))], [(15, (mkRat 9 13))], [(12, (mkRat 8 13))], [(8, (mkRat 1200 13))], [(7, (mkRat 1400 13))], [(4, 200)], [(3, (mkRat 3200 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 94 of the 9-atom cover, part 18, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf94 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(6, (mkRat 1800 13))], [(16, (mkRat 8 13))], [(15, (mkRat 7 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 1200 13))], [(7, (mkRat 1400 13))], [(4, 200)], [(3, (mkRat 3200 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 95 of the 9-atom cover, part 18, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf95 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(5, (mkRat 1800 13))], [(16, (mkRat 8 13))], [(14, (mkRat 1400 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 1200 13))], [(7, (mkRat 1400 13))], [(4, 200)], [(3, (mkRat 3200 13))], [(2, (mkRat 3600 13))]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 9-atom cover, part 18. -/
noncomputable def simplexGroup01 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15]
/-- The list of simplices charged together as group 2 of the 9-atom cover, part 18. -/
noncomputable def simplexGroup02 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20, quadratureSimplex21, quadratureSimplex22, quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 72 in the 9-atom cover, part 18. -/
noncomputable def certificate72 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 72, [.subset 135, .subset 79, .subset 63, .subset 62, .subset 92, .gapLower 2, .gapLower 7, .gapLower 1, .gapLower 3, .subset 96, .gapLower 0],
    (simplexGroup01 ++
      simplexGroup02),
    .split ![-131, -131, 69, 69, 69, 69, 269, -331, 69]
      (.split ![131, 131, 131, -269, -69, -69, -269, 331, -69]
        (.split coordinateRow60
          (.split ![-131, -131, -131, 269, -131, -131, 469, -331, 69]
            (coverLeaf0)
            (.split coordinateRow61
              (coverLeaf1)
              (coverLeaf2)))
          (.split coordinateRow62
            (.split coordinateRow63
              (coverLeaf3)
              (coverLeaf4))
            (.split coordinateRow64
              (coverLeaf5)
              (coverLeaf6))))
        (.split coordinateRow60
          (.split coordinateRow61
            (coverLeaf7)
            (.split ![0, 0, 0, 0, -1, -1, 1, 0, 0]
              (coverLeaf8)
              (coverLeaf9)))
          (.split coordinateRow62
            (.split coordinateRow63
              (coverLeaf10)
              (coverLeaf11))
            (.split coordinateRow64
              (coverLeaf12)
              (coverLeaf13)))))
      (.split coordinateRow63
        (.split coordinateRow60
          (.split coordinateRow61
            (.split coordinateRow65
              (coverLeaf14)
              (coverLeaf15))
            (.split coordinateRow65
              (coverLeaf16)
              (coverLeaf17)))
          (.split ![0, 0, -1, 1, -1, -1, 1, 0, 0]
            (coverLeaf18)
            (.split coordinateRow65
              (coverLeaf19)
              (coverLeaf20))))
        (.split coordinateRow65
          (.split coordinateRow62
            (coverLeaf21)
            (.split coordinateRow64
              (coverLeaf22)
              (coverLeaf23)))
          (.split coordinateRow64
            (.split coordinateRow62
              (coverLeaf24)
              (coverLeaf25))
            (.split ![0, 1, 0, 0, 0, 1, -1, 0, 0]
              (coverLeaf26)
              (coverLeaf27)))))⟩
/-- The list of simplices charged together as group 3 of the 9-atom cover, part 18. -/
noncomputable def simplexGroup03 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31, quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36, quadratureSimplex37, quadratureSimplex38, quadratureSimplex39, quadratureSimplex40, quadratureSimplex41, quadratureSimplex42, quadratureSimplex43]
/-- The list of simplices charged together as group 4 of the 9-atom cover, part 18. -/
noncomputable def simplexGroup04 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47, quadratureSimplex48, quadratureSimplex49, quadratureSimplex50, quadratureSimplex51, quadratureSimplex52, quadratureSimplex53, quadratureSimplex54, quadratureSimplex55]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 73 in the 9-atom cover, part 18. -/
noncomputable def certificate73 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 73, [.subset 63, .subset 161, .gapLower 1, .gapLower 0, .subset 192, .gapLower 2, .subset 79, .subset 99, .subset 135, .gapLower 3, .subset 257],
    (simplexGroup03 ++
      simplexGroup04),
    .split coordinateRow129
      (.split ![-131, -131, -331, 69, 69, 69, -131, 69, 69]
        (.split coordinateRow130
          (.split ![393, 793, 393, -7, -7, -7, 193, -207, -207]
            (coverLeaf28)
            (.split coordinateRow131
              (coverLeaf29)
              (coverLeaf30)))
          (.split coordinateRow132
            (.split coordinateRow133
              (coverLeaf31)
              (coverLeaf32))
            (.split coordinateRow134
              (coverLeaf33)
              (coverLeaf34))))
        (.split coordinateRow131
          (.split coordinateRow130
            (.split coordinateRow135
              (coverLeaf35)
              (coverLeaf36))
            (coverLeaf37))
          (.split coordinateRow132
            (.split coordinateRow133
              (coverLeaf38)
              (coverLeaf39))
            (.split coordinateRow134
              (coverLeaf40)
              (coverLeaf41)))))
      (.split ![0, 1, 1, 0, 0, -1, 0, 0, 0]
        (.split coordinateRow133
          (.split coordinateRow130
            (.split coordinateRow136
              (coverLeaf42)
              (coverLeaf43))
            (coverLeaf44))
          (.split coordinateRow132
            (.split coordinateRow137
              (coverLeaf45)
              (coverLeaf46))
            (.split coordinateRow134
              (coverLeaf47)
              (coverLeaf48))))
        (.split coordinateRow133
          (.split coordinateRow130
            (.split coordinateRow136
              (coverLeaf49)
              (coverLeaf50))
            (coverLeaf51))
          (.split coordinateRow137
            (.split coordinateRow132
              (coverLeaf52)
              (coverLeaf53))
            (.split coordinateRow134
              (coverLeaf54)
              (coverLeaf55)))))⟩
/-- The list of simplices charged together as group 5 of the 9-atom cover, part 18. -/
noncomputable def simplexGroup05 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex56, quadratureSimplex57, quadratureSimplex58, quadratureSimplex59, quadratureSimplex60, quadratureSimplex61, quadratureSimplex62, quadratureSimplex63, quadratureSimplex64, quadratureSimplex65, quadratureSimplex66, quadratureSimplex67, quadratureSimplex68, quadratureSimplex69, quadratureSimplex70, quadratureSimplex71]
/-- The list of simplices charged together as group 6 of the 9-atom cover, part 18. -/
noncomputable def simplexGroup06 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex72, quadratureSimplex73, quadratureSimplex74, quadratureSimplex75, quadratureSimplex76, quadratureSimplex77, quadratureSimplex78, quadratureSimplex79, quadratureSimplex80, quadratureSimplex81, quadratureSimplex82, quadratureSimplex83, quadratureSimplex84, quadratureSimplex85, quadratureSimplex86, quadratureSimplex87]
/-- The list of simplices charged together as group 7 of the 9-atom cover, part 18. -/
noncomputable def simplexGroup07 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex88, quadratureSimplex89, quadratureSimplex90, quadratureSimplex91, quadratureSimplex92, quadratureSimplex93, quadratureSimplex94, quadratureSimplex95]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 74 in the 9-atom cover, part 18. -/
noncomputable def certificate74 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 74, [.subset 79, .subset 63, .gapLower 1, .gapLower 2, .gapLower 0, .subset 62, .subset 160, .subset 259, .subset 135, .gapLower 3, .subset 97],
    (simplexGroup05 ++
      simplexGroup06 ++
      simplexGroup07),
    .split coordinateRow133
      (.split coordinateRow129
        (.split coordinateRow210
          (.split coordinateRow135
            (.split coordinateRow211
              (coverLeaf56)
              (coverLeaf57))
            (.split coordinateRow178
              (coverLeaf58)
              (coverLeaf59)))
          (.split coordinateRow211
            (.split coordinateRow178
              (coverLeaf60)
              (coverLeaf61))
            (.split coordinateRow135
              (coverLeaf62)
              (coverLeaf63))))
        (.split coordinateRow178
          (.split coordinateRow135
            (.split coordinateRow212
              (coverLeaf64)
              (.split coordinateRow213
                (coverLeaf65)
                (coverLeaf66)))
            (.split coordinateRow212
              (coverLeaf67)
              (.split coordinateRow213
                (coverLeaf68)
                (coverLeaf69))))
          (.split coordinateRow212
            (.split ![0, -1, 0, 1, -1, -1, 1, 0, 0]
              (coverLeaf70)
              (coverLeaf71))
            (.split coordinateRow213
              (coverLeaf72)
              (coverLeaf73)))))
      (.split ![69, 69, 69, -131, 269, 269, 69, -131, -131]
        (.split coordinateRow212
          (.split coordinateRow214
            (.split coordinateRow210
              (coverLeaf74)
              (.split coordinateRow129
                (coverLeaf75)
                (coverLeaf76)))
            (.split coordinateRow210
              (coverLeaf77)
              (.split coordinateRow129
                (coverLeaf78)
                (coverLeaf79))))
          (.split coordinateRow214
            (.split coordinateRow213
              (coverLeaf80)
              (coverLeaf81))
            (.split coordinateRow213
              (.split ![-131, 69, 69, -131, 269, 269, -131, 69, -131]
                (coverLeaf82)
                (coverLeaf83))
              (coverLeaf84))))
        (.split coordinateRow212
          (.split coordinateRow215
            (.split coordinateRow210
              (coverLeaf85)
              (.split coordinateRow129
                (coverLeaf86)
                (coverLeaf87)))
            (.split coordinateRow210
              (coverLeaf88)
              (.split coordinateRow129
                (coverLeaf89)
                (coverLeaf90))))
          (.split coordinateRow213
            (.split coordinateRow215
              (coverLeaf91)
              (coverLeaf92))
            (.split coordinateRow215
              (coverLeaf93)
              (.split ![-131, 69, 69, 69, 69, 269, -131, 69, -131]
                (coverLeaf94)
                (coverLeaf95))))))⟩

end LeanGoldbach.CubeRootNinePolytopePart18
