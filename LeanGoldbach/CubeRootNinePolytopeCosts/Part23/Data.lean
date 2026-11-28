/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part23.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart23

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex81 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow130, coordinateRow131, coordinateRow162, coordinateRow133, coordinateRow158, coordinateRow137, coordinateRow154, coordinateRow138, coordinateRow144],
       ![coordinateRow139, coordinateRow63, coordinateRow163, coordinateRow155, coordinateRow164, coordinateRow146, coordinateRow156, coordinateRow40, coordinateRow157], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex82 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow174, coordinateRow175, coordinateRow176],
       ![coordinateRow139, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow96, ![(mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 1407 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2)], ![-115, -115, (mkRat 655 3), (mkRat (-2345) 3), -115, -115, -115, (mkRat 655 3), (mkRat 655 3)], coordinateRow157], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex83 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow174, coordinateRow181, coordinateRow176],
       ![coordinateRow139, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow96, coordinateRow60, ![184, 184, (mkRat (-1048) 3), (mkRat 3752 3), 184, 184, 184, (mkRat (-1048) 3), (mkRat (-1048) 3)], ![(mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-4573) 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6), (mkRat 2227 6)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex84 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow175, coordinateRow176, coordinateRow182],
       ![coordinateRow139, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow180, ![(mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 807 2), (mkRat 807 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2)], coordinateRow164, coordinateRow157, ![-115, -115, (mkRat 655 3), (mkRat (-2345) 3), (mkRat 655 3), (mkRat (-1345) 3), -115, (mkRat 655 3), (mkRat 655 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex85 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow183, coordinateRow173, coordinateRow174, coordinateRow181],
       ![coordinateRow139, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow184, ![(mkRat 621 2), (mkRat 621 2), (mkRat 621 2), (mkRat 2421 2), (mkRat 621 2), (mkRat 621 2), (mkRat 621 2), (mkRat (-1179) 2), (mkRat (-1179) 2)], coordinateRow96, coordinateRow60, ![-184, -184, (mkRat (-2152) 3), -184, -184, -184, -184, (mkRat 1048 3), (mkRat 1048 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex86 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow185, coordinateRow175, coordinateRow176, coordinateRow182],
       ![coordinateRow139, coordinateRow177, coordinateRow178, coordinateRow179, ![0, 0, 0, 400, 400, 400, 400, -400, -400], ![(mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-3497) 6), (mkRat (-3497) 6), (mkRat (-299) 2), (mkRat 1703 6), (mkRat 1703 6)], coordinateRow164, coordinateRow157, coordinateRow40], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 87 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex87 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow185, coordinateRow186, coordinateRow175, coordinateRow176, coordinateRow182],
       ![coordinateRow139, coordinateRow177, coordinateRow178, coordinateRow103, coordinateRow187, ![0, 0, 0, -300, -300, -300, -300, 300, 300], coordinateRow164, coordinateRow157, coordinateRow40], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 88 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex88 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow183, coordinateRow173, coordinateRow174, ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 307 1600), (mkRat 307 1600), (mkRat 183 800)]],
       ![coordinateRow139, coordinateRow177, ![(mkRat 155 3), (mkRat 155 3), -115, -115, -115, -115, (mkRat 155 3), (mkRat 155 3), (mkRat 155 3)], coordinateRow179, coordinateRow184, ![0, 0, -900, 900, 0, 0, 0, 0, 0], coordinateRow96, coordinateRow60, ![184, 184, (mkRat 2152 3), 184, 184, 184, 184, (mkRat (-1048) 3), (mkRat (-1048) 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 89 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex89 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow168, coordinateRow169, coordinateRow170, ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 120), (mkRat 23 120), (mkRat 7 30)], coordinateRow185, coordinateRow186, coordinateRow175, coordinateRow176, coordinateRow182],
       ![coordinateRow139, coordinateRow63, coordinateRow178, ![0, 0, 0, -300, -300, -300, 0, 0, 300], coordinateRow187, ![0, 0, 0, 0, 0, 0, -300, 300, 0], coordinateRow164, coordinateRow157, coordinateRow40], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 23, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(8, (mkRat 400 3))], [(15, (mkRat 800 3))], [(16, (mkRat 19 6))], [(10, 300)], [(9, (mkRat 1300 3))], [(4, (mkRat 2600 3))], [(17, (mkRat 10 3))], [(12, (mkRat 19 6))], [(2, (mkRat 1400 3))]]
/-- At leaf 1 of the 9-atom cover, part 23, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(8, (mkRat 400 3))], [(15, (mkRat 800 3))], [(16, (mkRat 19 6))], [(10, 300)], [(9, (mkRat 1300 3))], [(13, (mkRat 13 3)), (15, (mkRat 5200 3))], [(17, (mkRat 25 6))], [(18, (mkRat 1900 3))], [(2, (mkRat 1400 3))]]
/-- At leaf 2 of the 9-atom cover, part 23, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(8, (mkRat 400 3))], [(15, (mkRat 800 3))], [(16, (mkRat 19 6))], [(10, 300)], [(9, (mkRat 1300 3))], [(13, (mkRat 13 3)), (15, (mkRat 5200 3))], [(12, (mkRat 25 6))], [(18, (mkRat 2000 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 3 of the 9-atom cover, part 23, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(8, (mkRat 400 3))], [(6, (mkRat 800 3))], [(16, (mkRat 3 2))], [(10, 300)], [(9, (mkRat 1300 3))], [(4, (mkRat 2600 3))], [(18, (mkRat 2000 3))], [(12, (mkRat 19 6))], [(2, (mkRat 1400 3))]]
/-- At leaf 4 of the 9-atom cover, part 23, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(8, (mkRat 400 3))], [(6, (mkRat 800 3))], [(16, (mkRat 3 2))], [(10, 300)], [(9, (mkRat 1300 3))], [(6, (mkRat 2600 3)), (13, (mkRat 13 3)), (15, (mkRat 2600 3))], [(18, (mkRat 2500 3))], [(17, (mkRat 19 6))], [(2, (mkRat 1400 3))]]
/-- At leaf 5 of the 9-atom cover, part 23, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(8, (mkRat 400 3))], [(6, (mkRat 800 3))], [(16, (mkRat 3 2))], [(10, 300)], [(9, (mkRat 1300 3))], [(6, (mkRat 2600 3)), (13, (mkRat 13 3)), (15, (mkRat 2600 3))], [(12, (mkRat 25 6))], [(17, (mkRat 10 3))], [(18, (mkRat 7 3))]]
/-- At leaf 6 of the 9-atom cover, part 23, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(8, (mkRat 400 3))], [(6, (mkRat 800 3))], [(3, 300)], [(10, 300)], [(9, (mkRat 1300 3))], [(6, (mkRat 2600 3)), (13, (mkRat 13 3)), (15, (mkRat 2600 3))], [(12, (mkRat 25 6))], [(18, (mkRat 5 2))], [(2, (mkRat 2000 3))]]
/-- At leaf 7 of the 9-atom cover, part 23, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(5, (mkRat 400 3))], [(6, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(15, (mkRat 1400 3))], [(4, (mkRat 2600 3))], [(17, (mkRat 10 3))], [(14, (mkRat 19 6))], [(2, (mkRat 1400 3))]]
/-- At leaf 8 of the 9-atom cover, part 23, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(5, (mkRat 400 3))], [(6, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(15, (mkRat 1400 3))], [(18, (mkRat 13 3))], [(17, (mkRat 25 6))], [(16, (mkRat 1900 3))], [(2, (mkRat 1400 3))]]
/-- At leaf 9 of the 9-atom cover, part 23, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(5, (mkRat 400 3))], [(6, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(13, (mkRat 7 3))], [(18, (mkRat 13 6))], [(4, (mkRat 2500 3))], [(16, (mkRat 1900 3))], [(2, (mkRat 1400 3))]]
/-- At leaf 10 of the 9-atom cover, part 23, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(5, (mkRat 400 3))], [(6, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(15, (mkRat 1400 3))], [(18, (mkRat 13 3))], [(14, (mkRat 25 6))], [(16, (mkRat 2000 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 11 of the 9-atom cover, part 23, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(5, (mkRat 400 3))], [(6, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(13, (mkRat 7 3))], [(18, (mkRat 13 6))], [(17, (mkRat 2500 3))], [(16, (mkRat 2000 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 12 of the 9-atom cover, part 23, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(5, (mkRat 400 3))], [(6, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(13, (mkRat 7 3))], [(14, (mkRat 13 6))], [(17, (mkRat 800 3))], [(4, (mkRat 2000 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 13 of the 9-atom cover, part 23, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(5, (mkRat 400 3))], [(6, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(12, (mkRat 7 3)), (14, (mkRat 7 3))], [(4, (mkRat 2600 3))], [(16, (mkRat 2000 3))], [(14, (mkRat 5 2))], [(1, (mkRat 1400 3))]]
/-- At leaf 14 of the 9-atom cover, part 23, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(5, (mkRat 400 3))], [(6, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(12, (mkRat 7 3)), (14, (mkRat 7 3))], [(15, (mkRat 2600 3))], [(16, 700)], [(17, (mkRat 5 2))], [(1, (mkRat 1400 3))]]
/-- At leaf 15 of the 9-atom cover, part 23, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(5, (mkRat 400 3))], [(6, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(12, (mkRat 7 3)), (14, (mkRat 7 3))], [(15, (mkRat 2600 3))], [(14, (mkRat 7 2))], [(17, (mkRat 10 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 16 of the 9-atom cover, part 23, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(5, (mkRat 400 3))], [(6, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(16, (mkRat 1400 3))], [(15, (mkRat 800 3))], [(4, 700)], [(17, (mkRat 5 2))], [(18, (mkRat 7 3))]]
/-- At leaf 17 of the 9-atom cover, part 23, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(5, (mkRat 400 3))], [(6, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(16, (mkRat 1400 3))], [(1, (mkRat 800 3))], [(18, (mkRat 3 2))], [(4, 700)], [(3, 500)]]
/-- At leaf 18 of the 9-atom cover, part 23, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(5, (mkRat 400 3))], [(6, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(16, (mkRat 1400 3))], [(15, (mkRat 800 3))], [(14, (mkRat 7 2))], [(17, (mkRat 10 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 19 of the 9-atom cover, part 23, these witnesses imply membership in simplex 46 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 46 ![[(5, (mkRat 400 3))], [(11, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(4, (mkRat 400 3)), (12, (mkRat 2 3)), (15, (mkRat 400 3)), (17, (mkRat 2 3))], [(16, (mkRat 1400 3))], [(4, 700)], [(17, (mkRat 5 2))], [(18, (mkRat 7 3))]]
/-- At leaf 20 of the 9-atom cover, part 23, these witnesses imply membership in simplex 49 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 49 ![[(5, (mkRat 400 3))], [(11, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(1, (mkRat 800 3))], [(16, (mkRat 1400 3))], [(18, (mkRat 3 2))], [(4, 700)], [(3, 500)]]
/-- At leaf 21 of the 9-atom cover, part 23, these witnesses imply membership in simplex 47 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 47 ![[(5, (mkRat 400 3))], [(11, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(12, (mkRat 2 3)), (13, (mkRat 2 3)), (15, (mkRat 400 3))], [(16, (mkRat 1400 3))], [(13, (mkRat 7 2))], [(17, (mkRat 10 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 22 of the 9-atom cover, part 23, these witnesses imply membership in simplex 50 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 50 ![[(7, (mkRat 400 3))], [(6, (mkRat 800 3))], [(11, (mkRat 1600 3))], [(3, 300)], [(10, 300)], [(9, (mkRat 1300 3))], [(2, (mkRat 800 3))], [(16, 6)], [(17, 5)]]
/-- At leaf 23 of the 9-atom cover, part 23, these witnesses imply membership in simplex 52 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 52 ![[(7, (mkRat 400 3))], [(6, (mkRat 800 3))], [(11, (mkRat 1600 3))], [(3, 300)], [(10, 300)], [(18, (mkRat 13 6))], [(2, (mkRat 800 3))], [(17, (mkRat 19 6))], [(4, 600)]]
/-- At leaf 24 of the 9-atom cover, part 23, these witnesses imply membership in simplex 53 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 53 ![[(7, (mkRat 400 3))], [(6, (mkRat 800 3))], [(11, (mkRat 1600 3))], [(3, 300)], [(0, 300)], [(2, (mkRat 800 3))], [(18, 4)], [(9, (mkRat 1900 3))], [(4, 600)]]
/-- At leaf 25 of the 9-atom cover, part 23, these witnesses imply membership in simplex 51 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 51 ![[(7, (mkRat 400 3))], [(6, (mkRat 800 3))], [(11, (mkRat 1600 3))], [(3, 300)], [(10, 300)], [(9, (mkRat 1300 3))], [(15, (mkRat 8 3))], [(17, 5)], [(16, (mkRat 20 3))]]
/-- At leaf 26 of the 9-atom cover, part 23, these witnesses imply membership in simplex 54 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 54 ![[(7, (mkRat 400 3))], [(6, (mkRat 800 3))], [(11, (mkRat 1600 3))], [(18, 3)], [(10, 300)], [(9, (mkRat 1300 3))], [(15, (mkRat 8 3))], [(4, (mkRat 2000 3))], [(17, (mkRat 14 3))]]
/-- At leaf 27 of the 9-atom cover, part 23, these witnesses imply membership in simplex 57 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 57 ![[(7, (mkRat 400 3))], [(6, (mkRat 800 3))], [(14, (mkRat 8 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(18, (mkRat 13 3))], [(15, (mkRat 8 3)), (18, (mkRat 8 3))], [(4, (mkRat 2000 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 28 of the 9-atom cover, part 23, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(8, (mkRat 400 3))], [(6, (mkRat 800 3))], [(14, (mkRat 3 2)), (16, 300)], [(10, 300)], [(9, (mkRat 1300 3))], [(4, (mkRat 2600 3))], [(18, (mkRat 2000 3))], [(12, (mkRat 19 6))], [(2, (mkRat 1400 3))]]
/-- At leaf 29 of the 9-atom cover, part 23, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(8, (mkRat 400 3))], [(6, (mkRat 800 3))], [(14, (mkRat 3 2)), (16, 300)], [(10, 300)], [(9, (mkRat 1300 3))], [(16, (mkRat 2600 3))], [(18, (mkRat 2500 3))], [(17, (mkRat 19 6))], [(2, (mkRat 1400 3))]]
/-- At leaf 30 of the 9-atom cover, part 23, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(8, (mkRat 400 3))], [(6, (mkRat 800 3))], [(14, (mkRat 3 2)), (16, 300)], [(10, 300)], [(9, (mkRat 1300 3))], [(16, (mkRat 2600 3))], [(12, (mkRat 25 6))], [(17, (mkRat 10 3))], [(18, (mkRat 7 3))]]
/-- At leaf 31 of the 9-atom cover, part 23, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(8, (mkRat 400 3))], [(6, (mkRat 800 3))], [(3, 300)], [(10, 300)], [(9, (mkRat 1300 3))], [(16, (mkRat 2600 3))], [(12, (mkRat 25 6))], [(18, (mkRat 5 2))], [(2, (mkRat 2000 3))]]
/-- At leaf 32 of the 9-atom cover, part 23, these witnesses imply membership in simplex 55 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 55 ![[(7, (mkRat 400 3))], [(6, (mkRat 800 3))], [(14, (mkRat 8 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(17, (mkRat 13 3))], [(4, (mkRat 2500 3))], [(18, (mkRat 1900 3))], [(2, (mkRat 1400 3))]]
/-- At leaf 33 of the 9-atom cover, part 23, these witnesses imply membership in simplex 56 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 56 ![[(7, (mkRat 400 3))], [(6, (mkRat 800 3))], [(14, (mkRat 8 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(17, (mkRat 13 3))], [(19, (mkRat 2500 3))], [(18, (mkRat 2000 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 34 of the 9-atom cover, part 23, these witnesses imply membership in simplex 57 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 57 ![[(7, (mkRat 400 3))], [(6, (mkRat 800 3))], [(14, (mkRat 8 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(15, (mkRat 13 3)), (19, (mkRat 1300 3))], [(19, (mkRat 800 3))], [(4, (mkRat 2000 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 35 of the 9-atom cover, part 23, these witnesses imply membership in simplex 58 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 58 ![[(7, (mkRat 400 3))], [(6, (mkRat 800 3))], [(16, (mkRat 800 3))], [(17, (mkRat 3 2))], [(10, 300)], [(9, (mkRat 1300 3))], [(4, (mkRat 2500 3))], [(18, (mkRat 19 6))], [(2, (mkRat 1400 3))]]
/-- At leaf 36 of the 9-atom cover, part 23, these witnesses imply membership in simplex 59 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 59 ![[(7, (mkRat 400 3))], [(6, (mkRat 800 3))], [(16, (mkRat 800 3))], [(17, (mkRat 3 2))], [(10, 300)], [(9, (mkRat 1300 3))], [(15, (mkRat 25 6))], [(18, (mkRat 10 3))], [(19, (mkRat 7 3))]]
/-- At leaf 37 of the 9-atom cover, part 23, these witnesses imply membership in simplex 60 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 60 ![[(7, (mkRat 400 3))], [(6, (mkRat 800 3))], [(16, (mkRat 800 3))], [(3, 300)], [(10, 300)], [(9, (mkRat 1300 3))], [(15, (mkRat 25 6))], [(19, (mkRat 5 2))], [(2, (mkRat 2000 3))]]
/-- At leaf 38 of the 9-atom cover, part 23, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(8, (mkRat 400 3))], [(13, (mkRat 2 3)), (15, (mkRat 2 3))], [(16, (mkRat 19 6))], [(10, 300)], [(9, (mkRat 1300 3))], [(4, (mkRat 2600 3))], [(17, (mkRat 10 3))], [(12, (mkRat 19 6))], [(2, (mkRat 1400 3))]]
/-- At leaf 39 of the 9-atom cover, part 23, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(8, (mkRat 400 3))], [(13, (mkRat 2 3)), (15, (mkRat 2 3))], [(16, (mkRat 19 6))], [(10, 300)], [(9, (mkRat 1300 3))], [(15, (mkRat 13 3))], [(17, (mkRat 25 6))], [(18, (mkRat 1900 3))], [(2, (mkRat 1400 3))]]
/-- At leaf 40 of the 9-atom cover, part 23, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(8, (mkRat 400 3))], [(13, (mkRat 2 3)), (15, (mkRat 2 3))], [(16, (mkRat 19 6))], [(10, 300)], [(9, (mkRat 1300 3))], [(15, (mkRat 13 3))], [(12, (mkRat 25 6))], [(18, (mkRat 2000 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 41 of the 9-atom cover, part 23, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(8, (mkRat 400 3))], [(6, (mkRat 800 3))], [(16, (mkRat 3 2))], [(10, 300)], [(9, (mkRat 1300 3))], [(4, (mkRat 2600 3))], [(18, (mkRat 2000 3))], [(12, (mkRat 19 6))], [(2, (mkRat 1400 3))]]
/-- At leaf 42 of the 9-atom cover, part 23, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(8, (mkRat 400 3))], [(6, (mkRat 800 3))], [(16, (mkRat 3 2))], [(10, 300)], [(9, (mkRat 1300 3))], [(14, (mkRat 13 6)), (15, (mkRat 13 6))], [(18, (mkRat 2500 3))], [(17, (mkRat 19 6))], [(2, (mkRat 1400 3))]]
/-- At leaf 43 of the 9-atom cover, part 23, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(8, (mkRat 400 3))], [(6, (mkRat 800 3))], [(16, (mkRat 3 2))], [(10, 300)], [(9, (mkRat 1300 3))], [(14, (mkRat 13 6)), (15, (mkRat 13 6))], [(12, (mkRat 25 6))], [(17, (mkRat 10 3))], [(18, (mkRat 7 3))]]
/-- At leaf 44 of the 9-atom cover, part 23, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(8, (mkRat 400 3))], [(6, (mkRat 800 3))], [(3, 300)], [(10, 300)], [(9, (mkRat 1300 3))], [(14, (mkRat 13 6)), (15, (mkRat 13 6))], [(12, (mkRat 25 6))], [(18, (mkRat 5 2))], [(2, (mkRat 2000 3))]]
/-- At leaf 45 of the 9-atom cover, part 23, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(8, (mkRat 400 3))], [(18, (mkRat 800 3))], [(19, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(15, 3)], [(4, (mkRat 2500 3))], [(17, (mkRat 1900 3))], [(2, (mkRat 1400 3))]]
/-- At leaf 46 of the 9-atom cover, part 23, these witnesses imply membership in simplex 61 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 61 ![[(7, (mkRat 400 3))], [(18, (mkRat 800 3)), (19, (mkRat 800 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(14, 3)], [(19, (mkRat 1300 3))], [(4, (mkRat 2500 3))], [(17, (mkRat 1900 3))], [(2, (mkRat 1400 3))]]
/-- At leaf 47 of the 9-atom cover, part 23, these witnesses imply membership in simplex 42 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 42 ![[(5, (mkRat 400 3))], [(19, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(13, 3)], [(18, (mkRat 1300 3))], [(4, (mkRat 2500 3))], [(17, (mkRat 1900 3))], [(2, (mkRat 1400 3))]]
/-- At leaf 48 of the 9-atom cover, part 23, these witnesses imply membership in simplex 61 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 61 ![[(7, (mkRat 400 3))], [(19, (mkRat 800 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(14, 3)], [(18, (mkRat 1300 3)), (19, (mkRat 1300 3))], [(4, (mkRat 2500 3))], [(17, (mkRat 1900 3))], [(2, (mkRat 1400 3))]]
/-- At leaf 49 of the 9-atom cover, part 23, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(8, (mkRat 400 3))], [(18, (mkRat 800 3))], [(19, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(15, 3)], [(16, (mkRat 2500 3))], [(17, (mkRat 2000 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 50 of the 9-atom cover, part 23, these witnesses imply membership in simplex 62 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 62 ![[(7, (mkRat 400 3))], [(18, (mkRat 800 3)), (19, (mkRat 800 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(14, 3)], [(19, (mkRat 1300 3))], [(16, (mkRat 2500 3))], [(17, (mkRat 2000 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 51 of the 9-atom cover, part 23, these witnesses imply membership in simplex 43 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 43 ![[(5, (mkRat 400 3))], [(19, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(13, 3)], [(18, (mkRat 1300 3))], [(16, (mkRat 2500 3))], [(17, (mkRat 2000 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 52 of the 9-atom cover, part 23, these witnesses imply membership in simplex 62 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 62 ![[(7, (mkRat 400 3))], [(19, (mkRat 800 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(14, 3)], [(18, (mkRat 1300 3)), (19, (mkRat 1300 3))], [(16, (mkRat 2500 3))], [(17, (mkRat 2000 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 53 of the 9-atom cover, part 23, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(8, (mkRat 400 3))], [(18, (mkRat 800 3))], [(17, (mkRat 1900 3)), (18, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(12, 3)], [(16, (mkRat 1300 3))], [(4, (mkRat 2000 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 54 of the 9-atom cover, part 23, these witnesses imply membership in simplex 44 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 44 ![[(5, (mkRat 400 3))], [(17, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(13, 3)], [(20, (mkRat 1300 3))], [(16, (mkRat 800 3))], [(4, (mkRat 2000 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 55 of the 9-atom cover, part 23, these witnesses imply membership in simplex 45 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 45 ![[(5, (mkRat 400 3))], [(17, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(19, 3)], [(18, (mkRat 800 3))], [(20, (mkRat 1300 3))], [(4, (mkRat 2000 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 56 of the 9-atom cover, part 23, these witnesses imply membership in simplex 48 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 48 ![[(5, (mkRat 400 3))], [(11, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(18, (mkRat 800 3))], [(19, (mkRat 7 3))], [(13, (mkRat 13 6))], [(4, (mkRat 2000 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 57 of the 9-atom cover, part 23, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(8, (mkRat 400 3))], [(17, (mkRat 800 3)), (18, (mkRat 800 3))], [(18, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(12, 3)], [(16, (mkRat 1300 3))], [(4, (mkRat 2000 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 58 of the 9-atom cover, part 23, these witnesses imply membership in simplex 63 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 63 ![[(7, (mkRat 400 3))], [(17, (mkRat 800 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(14, 3)], [(19, (mkRat 1300 3))], [(16, (mkRat 800 3))], [(4, (mkRat 2000 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 59 of the 9-atom cover, part 23, these witnesses imply membership in simplex 64 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 64 ![[(7, (mkRat 400 3))], [(17, (mkRat 800 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(11, 600)], [(18, (mkRat 800 3))], [(19, (mkRat 1300 3))], [(4, (mkRat 2000 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 60 of the 9-atom cover, part 23, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(8, (mkRat 400 3))], [(16, (mkRat 800 3))], [(15, (mkRat 19 6))], [(10, 300)], [(9, (mkRat 1300 3))], [(4, (mkRat 2600 3))], [(18, (mkRat 2000 3))], [(12, (mkRat 5 2))], [(14, (mkRat 7 3))]]
/-- At leaf 61 of the 9-atom cover, part 23, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(8, (mkRat 400 3))], [(16, (mkRat 800 3))], [(15, (mkRat 19 6))], [(10, 300)], [(9, (mkRat 1300 3))], [(13, (mkRat 2600 3))], [(18, 700)], [(17, (mkRat 5 2))], [(14, (mkRat 7 3))]]
/-- At leaf 62 of the 9-atom cover, part 23, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(8, (mkRat 400 3))], [(16, (mkRat 800 3))], [(15, (mkRat 19 6))], [(10, 300)], [(9, (mkRat 1300 3))], [(13, (mkRat 2600 3))], [(12, (mkRat 7 2))], [(17, (mkRat 10 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 63 of the 9-atom cover, part 23, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(5, (mkRat 400 3))], [(6, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(16, (mkRat 1400 3))], [(4, (mkRat 2600 3))], [(17, (mkRat 2000 3))], [(12, (mkRat 5 2)), (16, 500)], [(1, (mkRat 1400 3))]]
/-- At leaf 64 of the 9-atom cover, part 23, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(5, (mkRat 400 3))], [(6, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(16, (mkRat 1400 3))], [(13, (mkRat 2600 3))], [(17, 700)], [(18, (mkRat 5 2))], [(1, (mkRat 1400 3))]]
/-- At leaf 65 of the 9-atom cover, part 23, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(5, (mkRat 400 3))], [(6, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(16, (mkRat 1400 3))], [(13, (mkRat 2600 3))], [(12, (mkRat 7 2)), (16, 700)], [(18, (mkRat 10 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 66 of the 9-atom cover, part 23, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(8, (mkRat 400 3))], [(6, (mkRat 800 3))], [(15, (mkRat 3 2))], [(10, 300)], [(9, (mkRat 1300 3))], [(4, (mkRat 2600 3))], [(17, (mkRat 10 3))], [(12, (mkRat 5 2))], [(14, (mkRat 7 3))]]
/-- At leaf 67 of the 9-atom cover, part 23, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(8, (mkRat 400 3))], [(6, (mkRat 800 3))], [(15, (mkRat 3 2))], [(10, 300)], [(9, (mkRat 1300 3))], [(11, (mkRat 2600 3))], [(17, (mkRat 7 2))], [(16, 500)], [(14, (mkRat 7 3))]]
/-- At leaf 68 of the 9-atom cover, part 23, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(8, (mkRat 400 3))], [(6, (mkRat 800 3))], [(15, (mkRat 3 2))], [(10, 300)], [(9, (mkRat 1300 3))], [(11, (mkRat 2600 3))], [(12, (mkRat 7 2))], [(16, (mkRat 2000 3))], [(17, (mkRat 7 3))]]
/-- At leaf 69 of the 9-atom cover, part 23, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(8, (mkRat 400 3))], [(6, (mkRat 800 3))], [(3, 300)], [(10, 300)], [(9, (mkRat 1300 3))], [(11, (mkRat 2600 3))], [(17, (mkRat 8 3))], [(18, 700)], [(16, (mkRat 2000 3))]]
/-- At leaf 70 of the 9-atom cover, part 23, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(8, (mkRat 400 3))], [(6, (mkRat 800 3))], [(3, 300)], [(10, 300)], [(9, (mkRat 1300 3))], [(11, (mkRat 2600 3))], [(12, (mkRat 8 3))], [(18, 500)], [(2, (mkRat 2000 3))]]
/-- At leaf 71 of the 9-atom cover, part 23, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(8, (mkRat 400 3))], [(6, (mkRat 800 3))], [(15, 300)], [(10, 300)], [(9, (mkRat 1300 3))], [(4, (mkRat 2600 3))], [(17, (mkRat 10 3))], [(14, (mkRat 5 3))], [(2, 500)]]
/-- At leaf 72 of the 9-atom cover, part 23, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(8, (mkRat 400 3))], [(6, (mkRat 800 3))], [(15, 300)], [(10, 300)], [(9, (mkRat 1300 3))], [(11, (mkRat 2600 3))], [(14, (mkRat 8 3))], [(18, 700)], [(16, 500)]]
/-- At leaf 73 of the 9-atom cover, part 23, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(8, (mkRat 400 3))], [(6, (mkRat 800 3))], [(15, 300)], [(10, 300)], [(9, (mkRat 1300 3))], [(11, (mkRat 2600 3))], [(17, (mkRat 8 3))], [(18, (mkRat 1000 3))], [(2, 500)]]
/-- At leaf 74 of the 9-atom cover, part 23, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(8, (mkRat 400 3))], [(6, (mkRat 800 3))], [(3, 300)], [(10, 300)], [(9, (mkRat 1300 3))], [(11, (mkRat 2600 3))], [(14, (mkRat 8 3)), (16, (mkRat 1600 3))], [(17, 700)], [(16, (mkRat 2000 3))]]
/-- At leaf 75 of the 9-atom cover, part 23, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(8, (mkRat 400 3))], [(6, (mkRat 800 3))], [(3, 300)], [(10, 300)], [(9, (mkRat 1300 3))], [(11, (mkRat 2600 3))], [(12, (mkRat 8 3))], [(17, 500)], [(2, (mkRat 2000 3))]]
/-- At leaf 76 of the 9-atom cover, part 23, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(8, (mkRat 400 3))], [(1, (mkRat 800 3))], [(15, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(17, (mkRat 13 3))], [(18, (mkRat 8 3))], [(16, (mkRat 1000 3))], [(2, 500)]]
/-- At leaf 77 of the 9-atom cover, part 23, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf77 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(8, (mkRat 400 3))], [(1, (mkRat 800 3))], [(15, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(4, (mkRat 2600 3))], [(18, (mkRat 10 3))], [(14, (mkRat 5 3))], [(2, 500)]]
/-- At leaf 78 of the 9-atom cover, part 23, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf78 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(8, (mkRat 400 3))], [(1, (mkRat 800 3))], [(11, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(17, (mkRat 3 2))], [(4, (mkRat 1600 3))], [(16, (mkRat 1000 3))], [(2, 500)]]
/-- At leaf 79 of the 9-atom cover, part 23, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf79 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(8, (mkRat 400 3))], [(1, (mkRat 800 3))], [(15, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(17, (mkRat 13 3))], [(14, (mkRat 8 3))], [(16, 700)], [(3, 500)]]
/-- At leaf 80 of the 9-atom cover, part 23, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf80 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(8, (mkRat 400 3))], [(1, (mkRat 800 3))], [(11, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(17, (mkRat 3 2))], [(13, (mkRat 1600 3))], [(16, 700)], [(3, 500)]]
/-- At leaf 81 of the 9-atom cover, part 23, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf81 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(8, (mkRat 400 3))], [(14, (mkRat 800 3))], [(11, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(13, (mkRat 1400 3))], [(4, 700)], [(15, (mkRat 5 2))], [(16, (mkRat 7 3))]]
/-- At leaf 82 of the 9-atom cover, part 23, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf82 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(8, (mkRat 400 3))], [(1, (mkRat 800 3))], [(11, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(16, (mkRat 3 2))], [(13, (mkRat 1400 3))], [(4, 700)], [(3, 500)]]
/-- At leaf 83 of the 9-atom cover, part 23, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf83 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(8, (mkRat 400 3))], [(14, (mkRat 800 3))], [(11, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(13, (mkRat 1400 3))], [(16, (mkRat 7 2))], [(15, (mkRat 10 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 84 of the 9-atom cover, part 23, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf84 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(8, (mkRat 400 3))], [(14, (mkRat 800 3))], [(11, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(12, (mkRat 7 3))], [(16, (mkRat 13 6))], [(4, (mkRat 2000 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 85 of the 9-atom cover, part 23, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf85 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(5, (mkRat 400 3))], [(6, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(15, (mkRat 1400 3))], [(13, (mkRat 800 3))], [(4, 700)], [(16, (mkRat 5 2))], [(17, (mkRat 7 3))]]
/-- At leaf 86 of the 9-atom cover, part 23, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf86 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(5, (mkRat 400 3))], [(6, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(15, (mkRat 1400 3))], [(1, (mkRat 800 3))], [(17, (mkRat 3 2))], [(4, 700)], [(3, 500)]]
/-- At leaf 87 of the 9-atom cover, part 23, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf87 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(5, (mkRat 400 3))], [(6, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(15, (mkRat 1400 3))], [(13, (mkRat 800 3))], [(12, (mkRat 7 2)), (14, 700)], [(16, (mkRat 10 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 88 of the 9-atom cover, part 23, these witnesses imply membership in simplex 46 from the active inequalities. -/
noncomputable def coverLeaf88 : CubeRootPolytopeCutTree 8 :=
  .simplex 46 ![[(5, (mkRat 400 3))], [(11, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(14, (mkRat 800 3))], [(15, (mkRat 1400 3))], [(4, 700)], [(16, (mkRat 5 2))], [(17, (mkRat 7 3))]]
/-- At leaf 89 of the 9-atom cover, part 23, these witnesses imply membership in simplex 49 from the active inequalities. -/
noncomputable def coverLeaf89 : CubeRootPolytopeCutTree 8 :=
  .simplex 49 ![[(5, (mkRat 400 3))], [(11, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(1, (mkRat 800 3))], [(15, (mkRat 1400 3))], [(17, (mkRat 3 2))], [(4, 700)], [(3, 500)]]
/-- At leaf 90 of the 9-atom cover, part 23, these witnesses imply membership in simplex 47 from the active inequalities. -/
noncomputable def coverLeaf90 : CubeRootPolytopeCutTree 8 :=
  .simplex 47 ![[(5, (mkRat 400 3))], [(11, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(14, (mkRat 800 3))], [(15, (mkRat 1400 3))], [(17, (mkRat 7 2))], [(16, (mkRat 10 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 91 of the 9-atom cover, part 23, these witnesses imply membership in simplex 48 from the active inequalities. -/
noncomputable def coverLeaf91 : CubeRootPolytopeCutTree 8 :=
  .simplex 48 ![[(5, (mkRat 400 3))], [(11, (mkRat 1900 3))], [(10, 300)], [(9, (mkRat 1300 3))], [(14, (mkRat 800 3))], [(12, (mkRat 7 3)), (14, (mkRat 1400 3))], [(17, (mkRat 13 6))], [(4, (mkRat 2000 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 92 of the 9-atom cover, part 23, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf92 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(8, 300)], [(6, (mkRat 1300 3))], [(0, (mkRat 1900 3))], [(11, (mkRat 800 3))], [(13, 300)], [(2, (mkRat 500 3))], [(14, (mkRat 1000 3))]]
/-- At leaf 93 of the 9-atom cover, part 23, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf93 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(8, 300)], [(1, (mkRat 1300 3))], [(0, (mkRat 1900 3))], [(14, 400)], [(11, (mkRat 800 3))], [(5, 600)], [(2, (mkRat 500 3))]]
/-- At leaf 94 of the 9-atom cover, part 23, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf94 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(8, 300)], [(6, (mkRat 1300 3))], [(0, (mkRat 1900 3))], [(12, (mkRat 800 3))], [(2, (mkRat 500 3))], [(13, 300)], [(5, (mkRat 2000 3))]]
/-- At leaf 95 of the 9-atom cover, part 23, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf95 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(8, 300)], [(6, (mkRat 1300 3))], [(13, (mkRat 950 3))], [(2, (mkRat 500 3))], [(11, 300)], [(5, (mkRat 2000 3))], [(12, 350)]]
/-- At leaf 96 of the 9-atom cover, part 23, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf96 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(14, 300)], [(6, (mkRat 1300 3))], [(13, (mkRat 1000 3))], [(2, (mkRat 500 3))], [(11, 300)], [(5, (mkRat 2000 3))], [(0, 700)]]
/-- At leaf 97 of the 9-atom cover, part 23, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf97 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(10, (mkRat 400 3))], [(4, (mkRat 800 3))], [(14, 300)], [(6, (mkRat 1300 3))], [(8, (mkRat 1000 3))], [(2, (mkRat 500 3))], [(11, 300)], [(5, (mkRat 2000 3))], [(0, 700)]]
/-- At leaf 98 of the 9-atom cover, part 23, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf98 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(8, 300)], [(6, (mkRat 1300 3))], [(14, (mkRat 1900 3))], [(15, 300)], [(7, (mkRat 500 3))], [(13, (mkRat 1000 3))], [(11, (mkRat 1700 3))]]
/-- At leaf 99 of the 9-atom cover, part 23, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf99 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(8, 300)], [(6, (mkRat 1300 3))], [(12, (mkRat 950 3))], [(7, (mkRat 500 3))], [(5, (mkRat 2000 3))], [(15, 350)], [(11, (mkRat 1700 3))]]
/-- At leaf 100 of the 9-atom cover, part 23, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf100 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(8, 300)], [(3, (mkRat 1300 3))], [(12, 300)], [(7, (mkRat 500 3))], [(14, 300)], [(13, (mkRat 1000 3)), (14, (mkRat 2000 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 101 of the 9-atom cover, part 23, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf101 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(8, 300)], [(6, (mkRat 1300 3))], [(14, (mkRat 1900 3)), (15, (mkRat 1900 3))], [(5, 600)], [(7, (mkRat 500 3))], [(13, (mkRat 1600 3))], [(15, (mkRat 1700 3))]]
/-- At leaf 102 of the 9-atom cover, part 23, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf102 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(8, 300)], [(1, (mkRat 1300 3))], [(0, (mkRat 1900 3))], [(16, 400)], [(5, 600)], [(7, (mkRat 500 3))], [(11, 300)]]
/-- At leaf 103 of the 9-atom cover, part 23, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf103 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(8, 300)], [(1, (mkRat 1300 3))], [(14, (mkRat 1900 3))], [(5, 600)], [(7, (mkRat 500 3))], [(15, 300)], [(16, (mkRat 1600 3))]]
/-- At leaf 104 of the 9-atom cover, part 23, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf104 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(8, 300)], [(6, (mkRat 1300 3))], [(15, (mkRat 1900 3))], [(5, 600)], [(7, (mkRat 500 3))], [(13, (mkRat 1600 3))], [(14, (mkRat 1700 3)), (15, (mkRat 1700 3))]]
/-- At leaf 105 of the 9-atom cover, part 23, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf105 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(8, 300)], [(3, (mkRat 1300 3))], [(12, 300)], [(7, (mkRat 500 3))], [(15, 300)], [(16, (mkRat 1000 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 106 of the 9-atom cover, part 23, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf106 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(8, 300)], [(3, (mkRat 1300 3))], [(5, 600)], [(7, (mkRat 500 3))], [(15, 300)], [(16, (mkRat 1600 3))], [(14, (mkRat 1700 3))]]
/-- At leaf 107 of the 9-atom cover, part 23, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf107 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(14, 300)], [(6, (mkRat 1300 3))], [(12, (mkRat 1000 3))], [(7, (mkRat 500 3))], [(5, (mkRat 2000 3))], [(13, 700)], [(11, (mkRat 1700 3))]]
/-- At leaf 108 of the 9-atom cover, part 23, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf108 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(10, (mkRat 400 3))], [(4, (mkRat 800 3))], [(14, 300)], [(6, (mkRat 1300 3))], [(8, (mkRat 1000 3))], [(7, (mkRat 500 3))], [(5, (mkRat 2000 3))], [(13, 700)], [(11, (mkRat 1700 3))]]
/-- At leaf 109 of the 9-atom cover, part 23, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf109 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(14, 300)], [(3, (mkRat 1300 3))], [(12, (mkRat 1000 3))], [(7, (mkRat 500 3))], [(13, 300)], [(5, (mkRat 2000 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 110 of the 9-atom cover, part 23, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf110 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(10, (mkRat 400 3))], [(4, (mkRat 800 3))], [(14, 300)], [(3, (mkRat 1300 3))], [(8, (mkRat 1000 3))], [(7, (mkRat 500 3))], [(13, 300)], [(5, (mkRat 2000 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 111 of the 9-atom cover, part 23, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf111 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(8, (mkRat 500 3))], [(6, (mkRat 800 3))], [(7, 400)], [(2, 600)], [(11, (mkRat 3 2))], [(13, (mkRat 5 3))], [(3, (mkRat 1700 3))]]
/-- At leaf 112 of the 9-atom cover, part 23, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf112 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(8, (mkRat 500 3))], [(6, (mkRat 800 3))], [(7, 400)], [(2, 600)], [(5, 300)], [(13, (mkRat 8 3))], [(12, (mkRat 17 6))]]
/-- At leaf 113 of the 9-atom cover, part 23, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf113 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(8, (mkRat 500 3))], [(6, (mkRat 800 3))], [(1, 400)], [(12, (mkRat 9 2))], [(2, 600)], [(5, 300)], [(13, (mkRat 8 3))]]
/-- At leaf 114 of the 9-atom cover, part 23, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf114 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(0, (mkRat 500 3))], [(6, (mkRat 800 3))], [(1, 400)], [(3, 900)], [(2, 600)], [(5, 300)], [(13, (mkRat 8 3))]]
/-- At leaf 115 of the 9-atom cover, part 23, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf115 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(8, (mkRat 500 3))], [(6, (mkRat 800 3))], [(7, 400)], [(13, (mkRat 3 2))], [(5, (mkRat 1000 3))], [(3, (mkRat 1700 3))], [(11, (mkRat 5 3))]]
/-- At leaf 116 of the 9-atom cover, part 23, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf116 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(8, (mkRat 500 3))], [(6, (mkRat 800 3))], [(12, 400)], [(13, (mkRat 13 6))], [(5, (mkRat 1000 3))], [(3, (mkRat 1700 3))], [(2, (mkRat 2000 3))]]
/-- At leaf 117 of the 9-atom cover, part 23, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf117 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(8, (mkRat 500 3))], [(13, (mkRat 800 3))], [(7, (mkRat 1300 3))], [(12, 300)], [(5, (mkRat 1000 3))], [(3, (mkRat 1700 3))], [(2, (mkRat 2000 3))]]
/-- At leaf 118 of the 9-atom cover, part 23, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf118 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(10, (mkRat 400 3))], [(4, (mkRat 800 3))], [(8, (mkRat 500 3))], [(13, 300)], [(7, (mkRat 1300 3))], [(6, 300)], [(5, (mkRat 1000 3))], [(3, (mkRat 1700 3))], [(2, (mkRat 2000 3))]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 9-atom cover, part 23. -/
noncomputable def simplexGroup01 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15]
/-- The list of simplices charged together as group 2 of the 9-atom cover, part 23. -/
noncomputable def simplexGroup02 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20, quadratureSimplex21, quadratureSimplex22, quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27, quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31]
/-- The list of simplices charged together as group 3 of the 9-atom cover, part 23. -/
noncomputable def simplexGroup03 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36, quadratureSimplex37, quadratureSimplex38, quadratureSimplex39, quadratureSimplex40, quadratureSimplex41, quadratureSimplex42, quadratureSimplex43, quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47]
/-- The list of simplices charged together as group 4 of the 9-atom cover, part 23. -/
noncomputable def simplexGroup04 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex48, quadratureSimplex49, quadratureSimplex50, quadratureSimplex51, quadratureSimplex52, quadratureSimplex53, quadratureSimplex54, quadratureSimplex55, quadratureSimplex56, quadratureSimplex57, quadratureSimplex58, quadratureSimplex59, quadratureSimplex60, quadratureSimplex61, quadratureSimplex62, quadratureSimplex63]
/-- The list of simplices charged together as group 5 of the 9-atom cover, part 23. -/
noncomputable def simplexGroup05 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex64]
/-- Affine form for split 1 of table row 87 in the 9-atom cover, part 23, with opposite signs on the two branches. -/
noncomputable def certificate87Cut01 : CubeRootCellForm 8 :=
  ![-131, 69, -131, -131, -131, 69, 269, -131, 69]
/-- Affine form for split 2 of table row 87 in the 9-atom cover, part 23, with opposite signs on the two branches. -/
noncomputable def certificate87Cut02 : CubeRootCellForm 8 :=
  coordinateRow106
/-- Affine cut subtree 3 assigning points of row 87 to simplices in the 9-atom cover, part 23. -/
noncomputable def certificate87Cover03 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow107
          (.split coordinateRow108
            (.split coordinateRow109
              (.split coordinateRow110
                (coverLeaf0)
                (.split coordinateRow111
                  (coverLeaf1)
                  (coverLeaf2)))
              (.split coordinateRow112
                (.split coordinateRow113
                  (coverLeaf3)
                  (coverLeaf4))
                (.split coordinateRow114
                  (coverLeaf5)
                  (coverLeaf6))))
            (.split coordinateRow111
              (.split coordinateRow115
                (coverLeaf7)
                (.split coordinateRow116
                  (coverLeaf8)
                  (coverLeaf9)))
              (.split coordinateRow117
                (.split coordinateRow116
                  (coverLeaf10)
                  (coverLeaf11))
                (coverLeaf12))))
          (.split coordinateRow117
            (.split coordinateRow111
              (coverLeaf13)
              (.split coordinateRow115
                (coverLeaf14)
                (coverLeaf15)))
            (.split coordinateRow118
              (.split coordinateRow119
                (.split coordinateRow120
                  (coverLeaf16)
                  (coverLeaf17))
                (coverLeaf18))
              (.split coordinateRow121
                (.split coordinateRow122
                  (coverLeaf19)
                  (coverLeaf20))
                (coverLeaf21))))
/-- Affine cut subtree 4 assigning points of row 87 to simplices in the 9-atom cover, part 23. -/
noncomputable def certificate87Cover04 : CubeRootPolytopeCutTree 8 :=
  .split ![131, -69, 131, -69, -269, -269, 131, -69, 131]
          (.split ![131, -69, 131, -169, -169, -69, 31, 131, -69]
            (.split ![131, -69, 131, -169, -169, -69, 31, 31, 31]
              (.split ![-131, 69, -131, 269, 69, 69, -31, -31, -31]
                (coverLeaf22)
                (.split ![-131, 69, 69, 69, 69, 69, -31, -31, -31]
                  (coverLeaf23)
                  (coverLeaf24)))
              (.split ![131, -69, 131, -69, -269, -69, 31, 31, 31]
                (coverLeaf25)
                (.split ![131, -69, 131, -69, -169, -169, 31, 31, 31]
                  (coverLeaf26)
                  (coverLeaf27))))
            (.split coordinateRow123
              (.split coordinateRow112
                (.split coordinateRow113
                  (coverLeaf28)
                  (coverLeaf29))
                (.split coordinateRow114
                  (coverLeaf30)
                  (coverLeaf31)))
              (.split ![-131, 69, -131, -31, 169, 269, -31, 69, -131]
                (.split coordinateRow111
                  (coverLeaf32)
                  (.split coordinateRow117
                    (coverLeaf33)
                    (coverLeaf34)))
                (.split ![-131, 69, -131, -31, 369, 69, -31, -131, 69]
                  (coverLeaf35)
                  (.split ![-131, 69, -131, -31, 369, 69, -31, 69, -131]
                    (coverLeaf36)
                    (coverLeaf37))))))
          (.split coordinateRow124
            (.split coordinateRow109
              (.split coordinateRow110
                (coverLeaf38)
                (.split coordinateRow111
                  (coverLeaf39)
                  (coverLeaf40)))
              (.split coordinateRow112
                (.split coordinateRow113
                  (coverLeaf41)
                  (coverLeaf42))
                (.split coordinateRow114
                  (coverLeaf43)
                  (coverLeaf44))))
            (.split coordinateRow117
              (.split coordinateRow111
                (.split coordinateRow108
                  (.split coordinateRow123
                    (coverLeaf45)
                    (coverLeaf46))
                  (.split coordinateRow125
                    (coverLeaf47)
                    (coverLeaf48)))
                (.split coordinateRow108
                  (.split coordinateRow123
                    (coverLeaf49)
                    (coverLeaf50))
                  (.split coordinateRow125
                    (coverLeaf51)
                    (coverLeaf52))))
              (.split coordinateRow125
                (.split coordinateRow108
                  (coverLeaf53)
                  (.split coordinateRow107
                    (.split coordinateRow118
                      (coverLeaf54)
                      (coverLeaf55))
                    (coverLeaf56)))
                (.split coordinateRow123
                  (coverLeaf57)
                  (.split ![0, 0, 0, 0, -1, -1, 1, -1, 1]
                    (coverLeaf58)
                    (coverLeaf59))))))
/-- Affine cut subtree 2 assigning points of row 87 to simplices in the 9-atom cover, part 23. -/
noncomputable def certificate87Cover02 : CubeRootPolytopeCutTree 8 := .split certificate87Cut02 certificate87Cover03 certificate87Cover04
/-- Affine cut subtree 5 assigning points of row 87 to simplices in the 9-atom cover, part 23. -/
noncomputable def certificate87Cover05 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow117
        (.split coordinateRow126
          (.split coordinateRow109
            (.split coordinateRow108
              (.split coordinateRow110
                (.split coordinateRow111
                  (coverLeaf60)
                  (coverLeaf61))
                (coverLeaf62))
              (.split coordinateRow111
                (coverLeaf63)
                (.split coordinateRow115
                  (coverLeaf64)
                  (coverLeaf65))))
            (.split coordinateRow113
              (.split coordinateRow112
                (coverLeaf66)
                (coverLeaf67))
              (.split coordinateRow114
                (coverLeaf68)
                (.split coordinateRow127
                  (coverLeaf69)
                  (coverLeaf70)))))
          (.split coordinateRow128
            (.split coordinateRow113
              (.split coordinateRow112
                (coverLeaf71)
                (.split ![0, 0, 0, 0, -2, 0, 1, 1, -1]
                  (coverLeaf72)
                  (coverLeaf73)))
              (.split coordinateRow127
                (coverLeaf74)
                (coverLeaf75)))
            (.split coordinateRow111
              (.split coordinateRow129
                (.split ![131, -69, 131, 131, -69, 131, -269, 131, -69]
                  (coverLeaf76)
                  (coverLeaf77))
                (coverLeaf78))
              (.split coordinateRow129
                (coverLeaf79)
                (coverLeaf80)))))
        (.split coordinateRow108
          (.split coordinateRow110
            (.split coordinateRow126
              (coverLeaf81)
              (coverLeaf82))
            (.split coordinateRow124
              (coverLeaf83)
              (coverLeaf84)))
          (.split coordinateRow118
            (.split coordinateRow119
              (.split coordinateRow120
                (coverLeaf85)
                (coverLeaf86))
              (coverLeaf87))
            (.split coordinateRow121
              (.split coordinateRow122
                (coverLeaf88)
                (coverLeaf89))
              (.split coordinateRow106
                (coverLeaf90)
                (coverLeaf91)))))
/-- Affine cut subtree 1 assigning points of row 87 to simplices in the 9-atom cover, part 23. -/
noncomputable def certificate87Cover01 : CubeRootPolytopeCutTree 8 := .split certificate87Cut01 certificate87Cover02 certificate87Cover05
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 87 in the 9-atom cover, part 23. -/
noncomputable def certificate87 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 87, [.subset 60, .subset 61, .gapLower 7, .gapLower 4, .gapLower 3, .subset 259, .subset 77, .subset 59, .subset 99, .gapLower 2, .gapLower 0, .subset 133],
    (simplexGroup01 ++
      simplexGroup02 ++
      simplexGroup03 ++
      simplexGroup04 ++
      simplexGroup05),
    certificate87Cover01⟩
/-- The list of simplices charged together as group 6 of the 9-atom cover, part 23. -/
noncomputable def simplexGroup06 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex65, quadratureSimplex66, quadratureSimplex67, quadratureSimplex68, quadratureSimplex69, quadratureSimplex70, quadratureSimplex71, quadratureSimplex72, quadratureSimplex73, quadratureSimplex74, quadratureSimplex75, quadratureSimplex76, quadratureSimplex77, quadratureSimplex78, quadratureSimplex79, quadratureSimplex80]
/-- The list of simplices charged together as group 7 of the 9-atom cover, part 23. -/
noncomputable def simplexGroup07 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex81]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 88 in the 9-atom cover, part 23. -/
noncomputable def certificate88 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 88, [.gapLower 2, .subset 192, .subset 259, .subset 140, .subset 61, .gapLower 3, .subset 260, .subset 135, .gapLower 4, .subset 77, .gapLower 0],
    (simplexGroup06 ++
      simplexGroup07),
    .split ![0, 0, -1, 0, 0, 0, 0, -1, 1]
      (.split ![0, 0, -2, 2, -2, 0, 1, 0, 0]
        (.split ![0, 0, -1, 2, -2, 0, 1, 1, -1]
          (.split coordinateRow165
            (coverLeaf92)
            (coverLeaf93))
          (coverLeaf94))
        (.split coordinateRow166
          (coverLeaf95)
          (.split coordinateRow128
            (coverLeaf96)
            (coverLeaf97))))
      (.split coordinateRow166
        (.split ![0, 0, 0, 0, 0, 0, -1, -2, 2]
          (.split coordinateRow167
            (.split ![0, 0, 0, 2, -2, 0, 1, 2, -2]
              (coverLeaf98)
              (coverLeaf99))
            (coverLeaf100))
          (.split ![0, 0, -1, -1, 0, 0, 1, 0, 0]
            (.split coordinateRow165
              (coverLeaf101)
              (.split ![0, 0, -2, 0, 0, 0, 1, 0, 0]
                (coverLeaf102)
                (coverLeaf103)))
            (.split coordinateRow167
              (coverLeaf104)
              (.split ![0, 0, 0, 2, 0, 0, -1, 0, 0]
                (coverLeaf105)
                (coverLeaf106)))))
        (.split coordinateRow167
          (.split coordinateRow128
            (coverLeaf107)
            (coverLeaf108))
          (.split coordinateRow128
            (coverLeaf109)
            (coverLeaf110))))⟩
/-- The list of simplices charged together as group 8 of the 9-atom cover, part 23. -/
noncomputable def simplexGroup08 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex82, quadratureSimplex83, quadratureSimplex84, quadratureSimplex85, quadratureSimplex86, quadratureSimplex87, quadratureSimplex88, quadratureSimplex89]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 89 in the 9-atom cover, part 23. -/
noncomputable def certificate89 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 89, [.subset 60, .subset 59, .gapLower 3, .gapLower 2, .subset 61, .gapLower 4, .gapLower 6, .subset 76, .subset 71, .subset 261, .gapLower 0],
    (simplexGroup08),
    .split ![-69, -69, 131, -469, 131, -269, -69, 131, 131]
      (.split ![69, 69, 69, 269, 69, 69, 69, -131, -131]
        (.split ![69, 69, -131, 469, 69, 69, 69, -131, -131]
          (coverLeaf111)
          (coverLeaf112))
        (.split ![69, 69, 269, 69, 69, 69, 69, -131, -131]
          (coverLeaf113)
          (coverLeaf114)))
      (.split ![0, 0, 0, -1, -1, -1, -1, 1, 1]
        (.split ![-69, -69, 131, -69, -269, -269, -69, 131, 131]
          (coverLeaf115)
          (coverLeaf116))
        (.split ![0, 0, 0, -1, -1, -1, 0, 0, 1]
          (coverLeaf117)
          (coverLeaf118)))⟩

end LeanGoldbach.CubeRootNinePolytopePart23
