/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part24.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart24

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex83 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow101, coordinateRow115, coordinateRow168, coordinateRow128, coordinateRow118],
       ![coordinateRow166, coordinateRow105, coordinateRow106, coordinateRow145, coordinateRow110, coordinateRow130, coordinateRow170, ![(mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-3228) 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat (-828) 13)], coordinateRow169], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex84 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow101, coordinateRow115, coordinateRow168, coordinateRow128, coordinateRow118, coordinateRow103],
       ![coordinateRow171, coordinateRow105, coordinateRow106, coordinateRow110, coordinateRow130, coordinateRow172, ![(mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13)], ![(mkRat (-3200) 13), (mkRat 3200 13), 0, 0, (mkRat 3200 13), (mkRat 3200 13), 0, (mkRat (-3200) 13), 0], ![0, 0, 0, 0, (mkRat (-3400) 13), (mkRat (-3400) 13), 0, (mkRat 3400 13), 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex85 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow101, coordinateRow115, coordinateRow168, coordinateRow128, coordinateRow126, coordinateRow103],
       ![coordinateRow171, coordinateRow105, coordinateRow106, coordinateRow110, coordinateRow130, coordinateRow172, ![(mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat 3972 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat (-3228) 13), (mkRat (-828) 13)], ![200, -200, 0, 0, -200, -200, 0, 200, 0], coordinateRow111], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex86 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow101, coordinateRow115, coordinateRow168, coordinateRow173, coordinateRow126, coordinateRow103],
       ![coordinateRow171, coordinateRow105, coordinateRow106, coordinateRow110, coordinateRow130, ![(mkRat 2400 13), (mkRat 2400 13), 0, 0, (mkRat 2400 13), 0, 0, (mkRat (-2400) 13), 0], coordinateRow174, coordinateRow135, coordinateRow111], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 87 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex87 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow101, coordinateRow115, coordinateRow102, coordinateRow173, coordinateRow126, coordinateRow103],
       ![coordinateRow171, coordinateRow105, coordinateRow106, coordinateRow110, ![200, 200, 0, 0, 0, 200, 0, -200, 0], ![(mkRat (-2800) 13), (mkRat (-2800) 13), 0, 0, (mkRat (-2800) 13), 0, 0, (mkRat 2800 13), 0], coordinateRow175, coordinateRow135, coordinateRow111], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 88 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex88 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow131, coordinateRow101, coordinateRow102, coordinateRow173, coordinateRow126, coordinateRow103],
       ![coordinateRow171, coordinateRow105, coordinateRow132, coordinateRow133, coordinateRow110, ![0, 0, 0, 0, (mkRat (-2800) 13), (mkRat 2800 13), 0, 0, 0], coordinateRow175, coordinateRow135, coordinateRow111], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 24, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(7, 300)], [(6, (mkRat 700 3))], [(11, (mkRat 800 3))], [(14, 300)], [(10, (mkRat 1100 3))], [(4, (mkRat 800 3))], [(16, (mkRat 5 3))], [(17, 2)], [(0, (mkRat 1700 3))]]
/-- At leaf 1 of the 9-atom cover, part 24, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(7, 300)], [(6, (mkRat 700 3))], [(11, (mkRat 800 3))], [(14, 300)], [(10, (mkRat 1100 3))], [(4, (mkRat 800 3))], [(12, (mkRat 1000 3))], [(17, (mkRat 5 2))], [(2, (mkRat 1700 3))]]
/-- At leaf 2 of the 9-atom cover, part 24, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(7, 300)], [(6, (mkRat 700 3))], [(11, (mkRat 800 3))], [(14, 300)], [(10, (mkRat 1100 3))], [(15, (mkRat 800 3))], [(16, (mkRat 5 3))], [(12, 400)], [(0, (mkRat 1700 3))]]
/-- At leaf 3 of the 9-atom cover, part 24, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(7, 300)], [(6, (mkRat 700 3))], [(11, (mkRat 800 3))], [(14, 300)], [(16, (mkRat 1100 3))], [(15, (mkRat 1300 3))], [(4, (mkRat 1000 3))], [(12, 400)], [(0, (mkRat 1700 3))]]
/-- At leaf 4 of the 9-atom cover, part 24, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(7, 300)], [(6, (mkRat 700 3))], [(11, (mkRat 800 3))], [(5, 300)], [(10, (mkRat 1300 3))], [(16, 300)], [(17, (mkRat 5 3))], [(12, 400), (16, 400)], [(0, (mkRat 1700 3))]]
/-- At leaf 5 of the 9-atom cover, part 24, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(7, 300)], [(6, (mkRat 700 3))], [(11, (mkRat 800 3))], [(5, 300)], [(10, (mkRat 1300 3))], [(4, 300)], [(17, (mkRat 11 6))], [(9, 400)], [(0, (mkRat 1700 3))]]
/-- At leaf 6 of the 9-atom cover, part 24, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(7, 300)], [(6, (mkRat 700 3))], [(13, (mkRat 800 3))], [(14, 300)], [(10, (mkRat 1100 3))], [(4, (mkRat 800 3))], [(17, (mkRat 5 3))], [(15, 2)], [(0, (mkRat 1700 3))]]
/-- At leaf 7 of the 9-atom cover, part 24, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(7, 300)], [(6, (mkRat 700 3))], [(13, (mkRat 800 3))], [(14, 300)], [(10, (mkRat 1100 3))], [(18, (mkRat 800 3))], [(17, (mkRat 5 3))], [(16, 400)], [(0, (mkRat 1700 3))]]
/-- At leaf 8 of the 9-atom cover, part 24, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(7, 300)], [(6, (mkRat 700 3))], [(13, (mkRat 800 3))], [(14, 300)], [(5, (mkRat 1100 3))], [(18, (mkRat 1300 3))], [(4, (mkRat 1000 3))], [(16, 400)], [(0, (mkRat 1700 3))]]
/-- At leaf 9 of the 9-atom cover, part 24, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(7, 300)], [(8, (mkRat 700 3))], [(13, (mkRat 800 3)), (16, (mkRat 800 3))], [(12, 300)], [(10, 300)], [(18, 200)], [(5, (mkRat 800 3))], [(15, (mkRat 5 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 10 of the 9-atom cover, part 24, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(7, 300)], [(8, (mkRat 700 3))], [(13, (mkRat 800 3)), (16, (mkRat 800 3))], [(12, 300)], [(16, 300)], [(18, (mkRat 1100 3))], [(17, (mkRat 800 3))], [(15, (mkRat 5 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 11 of the 9-atom cover, part 24, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(7, 300)], [(8, (mkRat 700 3))], [(13, (mkRat 800 3)), (16, (mkRat 800 3))], [(12, 300)], [(16, 300)], [(5, (mkRat 1100 3))], [(17, (mkRat 1300 3))], [(4, (mkRat 1000 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 12 of the 9-atom cover, part 24, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(7, 300)], [(8, (mkRat 700 3))], [(10, (mkRat 800 3)), (13, (mkRat 800 3)), (16, (mkRat 800 3))], [(12, 300)], [(10, 300)], [(16, 200)], [(17, (mkRat 4 3))], [(15, (mkRat 5 2))], [(2, (mkRat 1700 3))]]
/-- At leaf 13 of the 9-atom cover, part 24, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(7, 300)], [(8, (mkRat 700 3))], [(4, (mkRat 800 3)), (10, (mkRat 800 3)), (13, (mkRat 800 3)), (17, (mkRat 4 3))], [(12, 300)], [(10, 300)], [(4, 200)], [(17, (mkRat 13 6))], [(5, 500)], [(2, (mkRat 1700 3))]]
/-- At leaf 14 of the 9-atom cover, part 24, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(7, 300)], [(6, (mkRat 700 3))], [(13, (mkRat 800 3))], [(14, 300)], [(10, (mkRat 1100 3))], [(4, (mkRat 800 3))], [(17, (mkRat 1000 3))], [(15, (mkRat 5 2))], [(2, (mkRat 1700 3))]]
/-- At leaf 15 of the 9-atom cover, part 24, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(7, 300)], [(8, (mkRat 700 3))], [(13, (mkRat 800 3)), (17, (mkRat 800 3))], [(12, 300)], [(17, 300)], [(16, (mkRat 1100 3))], [(4, (mkRat 800 3))], [(15, (mkRat 5 2))], [(2, (mkRat 1700 3))]]
/-- At leaf 16 of the 9-atom cover, part 24, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(7, 300)], [(8, (mkRat 700 3))], [(15, (mkRat 800 3))], [(12, 300)], [(10, 300)], [(17, 200)], [(5, (mkRat 800 3))], [(14, (mkRat 5 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 17 of the 9-atom cover, part 24, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(7, 300)], [(8, (mkRat 700 3))], [(15, (mkRat 800 3))], [(12, 300)], [(13, 300), (15, 300)], [(17, (mkRat 1100 3))], [(16, (mkRat 800 3))], [(14, (mkRat 5 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 18 of the 9-atom cover, part 24, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(7, 300)], [(8, (mkRat 700 3))], [(15, (mkRat 800 3))], [(12, 300)], [(13, 300), (15, 300)], [(5, (mkRat 1100 3))], [(16, (mkRat 1300 3))], [(4, (mkRat 1000 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 19 of the 9-atom cover, part 24, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(7, 300)], [(3, (mkRat 700 3))], [(11, 300)], [(10, 300)], [(16, 200)], [(17, (mkRat 4 3))], [(18, (mkRat 5 3))], [(14, 2)], [(0, (mkRat 1700 3))]]
/-- At leaf 20 of the 9-atom cover, part 24, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(7, 300)], [(3, (mkRat 700 3))], [(11, 300)], [(10, 300)], [(16, 200)], [(5, (mkRat 800 3))], [(18, (mkRat 5 3))], [(15, 400)], [(0, (mkRat 1700 3))]]
/-- At leaf 21 of the 9-atom cover, part 24, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(7, 300)], [(3, (mkRat 700 3))], [(11, 300)], [(10, 300)], [(4, 200)], [(17, (mkRat 4 3))], [(5, (mkRat 1000 3))], [(14, 2)], [(0, (mkRat 1700 3))]]
/-- At leaf 22 of the 9-atom cover, part 24, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(7, 300)], [(3, (mkRat 700 3))], [(11, 300)], [(13, 300)], [(16, (mkRat 1100 3))], [(4, (mkRat 800 3))], [(17, (mkRat 5 3))], [(14, 2)], [(0, (mkRat 1700 3))]]
/-- At leaf 23 of the 9-atom cover, part 24, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(7, 300)], [(3, (mkRat 700 3))], [(11, 300)], [(13, 300)], [(16, (mkRat 1100 3))], [(18, (mkRat 800 3))], [(17, (mkRat 5 3))], [(15, 400)], [(0, (mkRat 1700 3))]]
/-- At leaf 24 of the 9-atom cover, part 24, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(7, 300)], [(3, (mkRat 700 3))], [(11, 300)], [(13, 300)], [(5, (mkRat 1100 3))], [(18, (mkRat 1300 3))], [(4, (mkRat 1000 3))], [(15, 400)], [(0, (mkRat 1700 3))]]
/-- At leaf 25 of the 9-atom cover, part 24, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(7, 300)], [(8, (mkRat 700 3))], [(15, (mkRat 800 3))], [(12, 300)], [(10, 300)], [(16, 200)], [(17, (mkRat 4 3))], [(14, (mkRat 5 2))], [(2, (mkRat 1700 3))]]
/-- At leaf 26 of the 9-atom cover, part 24, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(7, 300)], [(8, (mkRat 700 3))], [(15, (mkRat 800 3))], [(12, 300)], [(10, 300)], [(4, 200)], [(17, (mkRat 13 6))], [(5, 500)], [(2, (mkRat 1700 3))]]
/-- At leaf 27 of the 9-atom cover, part 24, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(7, 300)], [(8, (mkRat 700 3))], [(15, (mkRat 800 3))], [(12, 300)], [(13, 300), (15, 300)], [(16, (mkRat 1100 3))], [(4, (mkRat 800 3))], [(14, (mkRat 5 2))], [(2, (mkRat 1700 3))]]
/-- At leaf 28 of the 9-atom cover, part 24, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(7, 300)], [(3, (mkRat 700 3))], [(11, 300)], [(10, 300)], [(17, 200)], [(16, (mkRat 4 3))], [(15, (mkRat 1000 3))], [(14, (mkRat 5 2))], [(2, (mkRat 1700 3))]]
/-- At leaf 29 of the 9-atom cover, part 24, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(7, 300)], [(3, (mkRat 700 3))], [(11, 300)], [(13, 300)], [(17, (mkRat 1100 3))], [(4, (mkRat 800 3))], [(15, (mkRat 1000 3))], [(14, (mkRat 5 2))], [(2, (mkRat 1700 3))]]
/-- At leaf 30 of the 9-atom cover, part 24, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(7, 300)], [(3, (mkRat 700 3))], [(11, 300)], [(10, 300)], [(4, 200)], [(16, (mkRat 4 3))], [(17, (mkRat 5 3))], [(14, (mkRat 5 2))], [(2, (mkRat 1700 3))]]
/-- At leaf 31 of the 9-atom cover, part 24, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(7, 300)], [(3, (mkRat 700 3))], [(11, 300)], [(10, 300)], [(4, 200)], [(15, (mkRat 800 3))], [(17, (mkRat 13 6))], [(5, 500)], [(2, (mkRat 1700 3))]]
/-- At leaf 32 of the 9-atom cover, part 24, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(7, 300)], [(8, (mkRat 700 3))], [(11, (mkRat 800 3))], [(10, 300)], [(15, 200)], [(16, (mkRat 4 3))], [(2, 300)], [(14, (mkRat 5 2))], [(13, (mkRat 11 3))]]
/-- At leaf 33 of the 9-atom cover, part 24, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(7, 300)], [(8, (mkRat 700 3))], [(11, (mkRat 800 3))], [(10, 300)], [(9, 200)], [(2, 300)], [(16, (mkRat 13 6))], [(17, 5)], [(13, (mkRat 11 3))]]
/-- At leaf 34 of the 9-atom cover, part 24, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(7, 300)], [(8, (mkRat 700 3))], [(11, (mkRat 800 3))], [(10, 300)], [(9, 200)], [(2, 300)], [(14, (mkRat 13 6))], [(17, 3)], [(5, (mkRat 1100 3))]]
/-- At leaf 35 of the 9-atom cover, part 24, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(7, 300)], [(6, (mkRat 700 3))], [(11, (mkRat 800 3))], [(16, 300)], [(10, (mkRat 1100 3))], [(9, (mkRat 800 3))], [(2, 300)], [(14, (mkRat 5 2))], [(13, (mkRat 11 3))]]
/-- At leaf 36 of the 9-atom cover, part 24, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(7, 300)], [(8, (mkRat 700 3))], [(11, (mkRat 800 3))], [(16, 300)], [(15, (mkRat 1100 3))], [(9, (mkRat 800 3))], [(2, 300)], [(14, (mkRat 5 2))], [(13, (mkRat 11 3))]]
/-- At leaf 37 of the 9-atom cover, part 24, these witnesses imply membership in simplex 42 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 42 ![[(1, 300)], [(8, (mkRat 700 3))], [(11, (mkRat 800 3))], [(10, 300)], [(15, 200)], [(16, (mkRat 4 3))], [(2, 300)], [(14, (mkRat 8 3))], [(0, (mkRat 2200 3))]]
/-- At leaf 38 of the 9-atom cover, part 24, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(1, 300)], [(8, (mkRat 700 3))], [(11, (mkRat 800 3))], [(10, 300)], [(9, 200)], [(2, 300)], [(16, (mkRat 7 3))], [(17, (mkRat 1600 3))], [(0, (mkRat 2200 3))]]
/-- At leaf 39 of the 9-atom cover, part 24, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(1, 300)], [(8, (mkRat 700 3))], [(11, (mkRat 800 3))], [(10, 300)], [(9, 200)], [(2, 300)], [(14, (mkRat 7 3))], [(17, 300)], [(5, (mkRat 1100 3))]]
/-- At leaf 40 of the 9-atom cover, part 24, these witnesses imply membership in simplex 44 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 44 ![[(1, 300)], [(6, (mkRat 700 3))], [(11, (mkRat 800 3))], [(16, 300)], [(10, (mkRat 1100 3))], [(9, (mkRat 800 3))], [(2, 300)], [(14, (mkRat 8 3))], [(0, (mkRat 2200 3))]]
/-- At leaf 41 of the 9-atom cover, part 24, these witnesses imply membership in simplex 43 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 43 ![[(1, 300)], [(8, (mkRat 700 3))], [(11, (mkRat 800 3))], [(16, 300)], [(15, (mkRat 1100 3))], [(9, (mkRat 800 3))], [(2, 300)], [(14, (mkRat 8 3))], [(0, (mkRat 2200 3))]]
/-- At leaf 42 of the 9-atom cover, part 24, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(7, 300)], [(6, (mkRat 700 3))], [(11, (mkRat 800 3))], [(14, 300)], [(10, (mkRat 1100 3))], [(9, (mkRat 800 3))], [(12, 300)], [(16, (mkRat 5 2))], [(13, (mkRat 17 6))]]
/-- At leaf 43 of the 9-atom cover, part 24, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(7, 300)], [(6, (mkRat 700 3))], [(11, (mkRat 800 3))], [(14, 300)], [(10, (mkRat 1100 3))], [(15, (mkRat 800 3))], [(12, 300)], [(16, (mkRat 5 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 44 of the 9-atom cover, part 24, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(7, 300)], [(6, (mkRat 700 3))], [(11, (mkRat 800 3))], [(14, 300)], [(16, (mkRat 1100 3))], [(15, (mkRat 1300 3))], [(12, 300)], [(9, (mkRat 1000 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 45 of the 9-atom cover, part 24, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(7, 300)], [(6, (mkRat 700 3))], [(11, (mkRat 800 3))], [(5, 300)], [(10, (mkRat 1300 3))], [(12, 300), (16, 300)], [(17, (mkRat 5 3))], [(16, 400)], [(0, (mkRat 1700 3))]]
/-- At leaf 46 of the 9-atom cover, part 24, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(7, 300)], [(6, (mkRat 700 3))], [(11, (mkRat 800 3))], [(5, 300)], [(10, (mkRat 1300 3))], [(4, 300)], [(17, (mkRat 11 6))], [(9, 400)], [(0, (mkRat 1700 3))]]
/-- At leaf 47 of the 9-atom cover, part 24, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(7, 300)], [(8, (mkRat 700 3))], [(11, (mkRat 800 3))], [(10, 300)], [(16, 200)], [(17, (mkRat 4 3))], [(12, 300)], [(15, (mkRat 5 2))], [(13, (mkRat 17 6))]]
/-- At leaf 48 of the 9-atom cover, part 24, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(7, 300)], [(8, (mkRat 700 3))], [(11, (mkRat 800 3))], [(10, 300)], [(9, 200)], [(12, 300)], [(17, (mkRat 13 6))], [(5, 500)], [(13, (mkRat 17 6))]]
/-- At leaf 49 of the 9-atom cover, part 24, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(7, 300)], [(8, (mkRat 700 3))], [(11, (mkRat 800 3))], [(14, 300)], [(16, (mkRat 1100 3))], [(9, (mkRat 800 3))], [(12, 300)], [(15, (mkRat 5 2))], [(13, (mkRat 17 6))]]
/-- At leaf 50 of the 9-atom cover, part 24, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(7, 300)], [(8, (mkRat 700 3))], [(11, (mkRat 800 3))], [(10, 300)], [(17, 200)], [(5, (mkRat 800 3))], [(12, 300)], [(15, (mkRat 5 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 51 of the 9-atom cover, part 24, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(7, 300)], [(8, (mkRat 700 3))], [(11, (mkRat 800 3))], [(14, 300)], [(17, (mkRat 1100 3))], [(16, (mkRat 800 3))], [(12, 300)], [(15, (mkRat 5 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 52 of the 9-atom cover, part 24, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(7, 300)], [(8, (mkRat 700 3))], [(11, (mkRat 800 3))], [(14, 300)], [(5, (mkRat 1100 3))], [(16, (mkRat 1300 3))], [(12, 300)], [(9, (mkRat 1000 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 53 of the 9-atom cover, part 24, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(10, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(9, (mkRat 1400 13))], [(17, (mkRat 8 13))], [(15, (mkRat 9 13))], [(11, (mkRat 1600 13))], [(18, (mkRat 2800 13))], [(0, (mkRat 3400 13))]]
/-- At leaf 54 of the 9-atom cover, part 24, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(10, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(9, (mkRat 1400 13))], [(17, (mkRat 8 13))], [(14, (mkRat 9 13))], [(11, (mkRat 1600 13))], [(18, (mkRat 2400 13))], [(13, (mkRat 3400 13))]]
/-- At leaf 55 of the 9-atom cover, part 24, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(10, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(16, (mkRat 1400 13))], [(12, (mkRat 1800 13))], [(11, (mkRat 1600 13))], [(19, (mkRat 8 13))], [(18, 200)], [(0, (mkRat 3400 13))]]
/-- At leaf 56 of the 9-atom cover, part 24, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(10, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(16, (mkRat 1400 13))], [(15, (mkRat 9 13))], [(11, (mkRat 1600 13))], [(19, (mkRat 14 13))], [(17, 1)], [(0, (mkRat 3400 13))]]
/-- At leaf 57 of the 9-atom cover, part 24, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(10, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(16, (mkRat 1400 13))], [(12, (mkRat 1800 13))], [(11, (mkRat 1600 13))], [(17, (mkRat 8 13))], [(18, (mkRat 2400 13))], [(13, (mkRat 3400 13))]]
/-- At leaf 58 of the 9-atom cover, part 24, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(10, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(3, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(12, (mkRat 1800 13))], [(11, (mkRat 1600 13))], [(17, (mkRat 8 13))], [(18, 200)], [(0, (mkRat 3400 13))]]
/-- At leaf 59 of the 9-atom cover, part 24, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(10, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(3, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(12, (mkRat 1800 13))], [(11, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(18, (mkRat 2400 13))], [(13, (mkRat 3400 13))]]
/-- At leaf 60 of the 9-atom cover, part 24, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(10, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(3, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(18, (mkRat 9 13))], [(11, (mkRat 1600 13))], [(17, (mkRat 14 13))], [(9, 200)], [(0, (mkRat 3400 13))]]
/-- At leaf 61 of the 9-atom cover, part 24, these witnesses imply membership in simplex 43 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 43 ![[(1, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(3, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(11, (mkRat 1600 13))], [(12, (mkRat 2800 13))], [(18, 1)], [(9, 200)], [(0, (mkRat 3400 13))]]
/-- At leaf 62 of the 9-atom cover, part 24, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(10, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(9, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(11, (mkRat 1600 13))], [(15, 1)], [(14, (mkRat 14 13))], [(0, (mkRat 3400 13))]]
/-- At leaf 63 of the 9-atom cover, part 24, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(10, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(16, (mkRat 7 13))], [(11, (mkRat 1600 13))], [(12, 200)], [(18, (mkRat 12 13))], [(14, 1)], [(0, (mkRat 3400 13))]]
/-- At leaf 64 of the 9-atom cover, part 24, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(10, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(16, (mkRat 7 13))], [(11, (mkRat 1600 13))], [(15, 1)], [(18, (mkRat 14 13))], [(17, 200)], [(0, (mkRat 3400 13))]]
/-- At leaf 65 of the 9-atom cover, part 24, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(1, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(12, 200)], [(16, (mkRat 12 13))], [(18, (mkRat 12 13))], [(14, 1), (16, 1)], [(0, (mkRat 3400 13))]]
/-- At leaf 66 of the 9-atom cover, part 24, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(1, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(12, 200)], [(17, (mkRat 2400 13))], [(18, 1)], [(9, 200)], [(0, (mkRat 3400 13))]]
/-- At leaf 67 of the 9-atom cover, part 24, these witnesses imply membership in simplex 42 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 42 ![[(1, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(18, 200)], [(17, (mkRat 2800 13))], [(16, 1)], [(9, 200)], [(0, (mkRat 3400 13))]]
/-- At leaf 68 of the 9-atom cover, part 24, these witnesses imply membership in simplex 43 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 43 ![[(1, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(3, (mkRat 1400 13))], [(18, (mkRat 1600 13))], [(11, (mkRat 1600 13))], [(12, (mkRat 2800 13))], [(16, 1)], [(9, 200)], [(0, (mkRat 3400 13))]]
/-- At leaf 69 of the 9-atom cover, part 24, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(10, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(9, (mkRat 1400 13))], [(15, (mkRat 1600 13))], [(11, (mkRat 1600 13))], [(16, 200)], [(14, (mkRat 16 13))], [(17, (mkRat 17 13))]]
/-- At leaf 70 of the 9-atom cover, part 24, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(5, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(9, (mkRat 1400 13))], [(15, (mkRat 1600 13)), (17, (mkRat 8 13))], [(11, (mkRat 1600 13))], [(18, 1)], [(17, (mkRat 12 13))], [(0, (mkRat 3200 13))]]
/-- At leaf 71 of the 9-atom cover, part 24, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(5, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(9, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(11, (mkRat 1600 13))], [(18, (mkRat 14 13))], [(16, (mkRat 2400 13))], [(0, (mkRat 3200 13))]]
/-- At leaf 72 of the 9-atom cover, part 24, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(10, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(9, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(11, (mkRat 1600 13))], [(16, (mkRat 2400 13))], [(14, (mkRat 16 13))], [(18, (mkRat 17 13))]]
/-- At leaf 73 of the 9-atom cover, part 24, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(10, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(9, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(11, (mkRat 1600 13))], [(17, (mkRat 12 13))], [(13, (mkRat 3200 13))], [(18, (mkRat 18 13))]]
/-- At leaf 74 of the 9-atom cover, part 24, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(5, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(9, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(11, (mkRat 1600 13))], [(17, (mkRat 14 13))], [(13, (mkRat 3200 13))], [(16, (mkRat 3600 13))]]
/-- At leaf 75 of the 9-atom cover, part 24, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(10, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(18, (mkRat 7 13))], [(11, (mkRat 1600 13))], [(12, 200)], [(15, (mkRat 2400 13))], [(14, (mkRat 16 13))], [(16, (mkRat 3400 13)), (18, (mkRat 17 13))]]
/-- At leaf 76 of the 9-atom cover, part 24, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(1, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(12, 200)], [(18, (mkRat 12 13))], [(9, (mkRat 2400 13))], [(17, (mkRat 3200 13))], [(16, (mkRat 3400 13))]]
/-- At leaf 77 of the 9-atom cover, part 24, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf77 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(1, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(12, 200)], [(14, (mkRat 12 13)), (17, (mkRat 2400 13))], [(18, (mkRat 12 13))], [(17, 200)], [(0, (mkRat 3400 13))]]
/-- At leaf 78 of the 9-atom cover, part 24, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf78 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(1, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(12, 200)], [(9, (mkRat 2400 13)), (14, (mkRat 12 13))], [(18, 1)], [(9, 200)], [(0, (mkRat 3400 13))]]
/-- At leaf 79 of the 9-atom cover, part 24, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf79 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(10, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(16, (mkRat 1400 13)), (18, (mkRat 7 13))], [(11, (mkRat 1600 13))], [(12, 200)], [(15, (mkRat 2400 13))], [(14, (mkRat 16 13))], [(18, (mkRat 17 13))]]
/-- At leaf 80 of the 9-atom cover, part 24, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf80 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(5, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(16, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(12, 200)], [(18, (mkRat 12 13))], [(17, (mkRat 12 13))], [(0, (mkRat 3200 13))]]
/-- At leaf 81 of the 9-atom cover, part 24, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf81 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(5, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(9, (mkRat 1400 13))], [(17, (mkRat 8 13))], [(11, (mkRat 1600 13))], [(18, 1)], [(15, (mkRat 2400 13)), (17, (mkRat 12 13))], [(0, (mkRat 3200 13))]]
/-- At leaf 82 of the 9-atom cover, part 24, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf82 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(5, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(9, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(11, (mkRat 1600 13))], [(18, (mkRat 14 13))], [(12, (mkRat 2400 13)), (15, (mkRat 2400 13))], [(0, (mkRat 3200 13))]]
/-- At leaf 83 of the 9-atom cover, part 24, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf83 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(10, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(3, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(12, (mkRat 1800 13))], [(11, (mkRat 1600 13))], [(17, (mkRat 8 13))], [(18, (mkRat 2200 13))], [(0, (mkRat 3000 13))]]
/-- At leaf 84 of the 9-atom cover, part 24, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf84 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(10, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(3, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(12, (mkRat 1800 13))], [(11, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(18, (mkRat 2400 13))], [(13, (mkRat 3000 13))]]
/-- At leaf 85 of the 9-atom cover, part 24, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf85 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(10, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(3, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(12, (mkRat 1800 13))], [(6, (mkRat 1600 13))], [(17, (mkRat 11 13))], [(9, (mkRat 2200 13))], [(0, (mkRat 3000 13))]]
/-- At leaf 86 of the 9-atom cover, part 24, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf86 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(10, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(7, (mkRat 1400 13))], [(16, (mkRat 1400 13))], [(12, (mkRat 1800 13))], [(11, (mkRat 1600 13))], [(15, (mkRat 8 13))], [(17, (mkRat 2200 13))], [(0, (mkRat 3000 13))]]
/-- At leaf 87 of the 9-atom cover, part 24, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf87 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(10, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(7, (mkRat 1400 13))], [(16, (mkRat 1400 13))], [(12, (mkRat 1800 13))], [(11, (mkRat 1600 13))], [(18, (mkRat 8 13))], [(17, (mkRat 2400 13))], [(13, (mkRat 3000 13))]]
/-- At leaf 88 of the 9-atom cover, part 24, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf88 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(10, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(7, (mkRat 1400 13))], [(9, (mkRat 1400 13))], [(18, (mkRat 8 13))], [(14, (mkRat 9 13))], [(11, (mkRat 1600 13))], [(17, (mkRat 2400 13))], [(13, (mkRat 3000 13))]]
/-- At leaf 89 of the 9-atom cover, part 24, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf89 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(10, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(3, (mkRat 1400 13))], [(18, (mkRat 1600 13))], [(12, (mkRat 1800 13))], [(6, (mkRat 1600 13))], [(15, (mkRat 11 13)), (18, (mkRat 2200 13))], [(9, (mkRat 2200 13))], [(0, (mkRat 3000 13))]]
/-- At leaf 90 of the 9-atom cover, part 24, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf90 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(10, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(7, (mkRat 1400 13))], [(18, (mkRat 1400 13))], [(12, (mkRat 1800 13))], [(17, (mkRat 8 13))], [(15, (mkRat 11 13))], [(16, (mkRat 11 13))], [(0, (mkRat 3000 13))]]
/-- At leaf 91 of the 9-atom cover, part 24, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf91 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(10, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(7, (mkRat 1400 13))], [(6, (mkRat 1400 13))], [(17, (mkRat 8 13))], [(18, (mkRat 9 13))], [(11, (mkRat 2200 13))], [(16, (mkRat 11 13)), (17, (mkRat 11 13))], [(0, (mkRat 3000 13))]]
/-- At leaf 92 of the 9-atom cover, part 24, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf92 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(10, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(7, (mkRat 1400 13))], [(6, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(11, (mkRat 2200 13))], [(18, (mkRat 10 13))], [(14, (mkRat 11 13))], [(0, (mkRat 3000 13))]]
/-- At leaf 93 of the 9-atom cover, part 24, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf93 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(10, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(7, (mkRat 1400 13))], [(6, (mkRat 1400 13))], [(16, (mkRat 8 13)), (17, (mkRat 1600 13))], [(18, (mkRat 9 13))], [(11, (mkRat 2200 13))], [(17, (mkRat 2200 13))], [(0, (mkRat 3000 13))]]
/-- At leaf 94 of the 9-atom cover, part 24, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf94 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(10, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(7, (mkRat 1400 13))], [(6, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(11, (mkRat 2200 13))], [(18, (mkRat 10 13))], [(14, (mkRat 11 13))], [(0, (mkRat 3000 13))]]
/-- At leaf 95 of the 9-atom cover, part 24, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf95 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(10, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(7, (mkRat 1400 13))], [(9, (mkRat 1400 13))], [(16, (mkRat 8 13))], [(14, (mkRat 9 13))], [(17, (mkRat 1600 13))], [(18, (mkRat 2200 13))], [(0, (mkRat 3000 13))]]
/-- At leaf 96 of the 9-atom cover, part 24, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf96 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(10, (mkRat 1600 13))], [(4, (mkRat 1400 13))], [(7, (mkRat 1400 13))], [(9, (mkRat 1400 13))], [(16, (mkRat 8 13))], [(14, (mkRat 9 13))], [(11, (mkRat 1600 13))], [(18, (mkRat 2400 13))], [(13, (mkRat 3000 13))]]
/-- At leaf 97 of the 9-atom cover, part 24, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf97 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(10, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1400 13))], [(6, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(11, (mkRat 2200 13))], [(16, (mkRat 10 13))], [(17, (mkRat 16 13))], [(0, (mkRat 5400 13))]]
/-- At leaf 98 of the 9-atom cover, part 24, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf98 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(10, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1400 13))], [(6, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(11, (mkRat 2200 13))], [(15, (mkRat 2000 13))], [(17, (mkRat 15 26))], [(14, (mkRat 27 26))]]
/-- At leaf 99 of the 9-atom cover, part 24, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf99 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(10, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1400 13))], [(6, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 11 13))], [(15, (mkRat 3200 13))], [(16, (mkRat 17 13))], [(0, (mkRat 5400 13))]]
/-- At leaf 100 of the 9-atom cover, part 24, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf100 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(5, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1400 13))], [(6, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 14 13))], [(15, (mkRat 3200 13))], [(11, (mkRat 3400 13))], [(0, (mkRat 5400 13))]]
/-- At leaf 101 of the 9-atom cover, part 24, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf101 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(10, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1400 13))], [(9, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(15, (mkRat 1600 13))], [(17, (mkRat 11 13))], [(18, (mkRat 17 13))], [(0, (mkRat 5400 13))]]
/-- At leaf 102 of the 9-atom cover, part 24, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf102 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(10, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1400 13))], [(9, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(15, (mkRat 1600 13))], [(16, (mkRat 2200 13))], [(18, (mkRat 15 26))], [(14, (mkRat 27 26))]]
/-- At leaf 103 of the 9-atom cover, part 24, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf103 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(5, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1400 13))], [(9, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(15, (mkRat 1600 13))], [(17, (mkRat 14 13))], [(16, (mkRat 3400 13))], [(0, (mkRat 5400 13))]]
/-- At leaf 104 of the 9-atom cover, part 24, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf104 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(10, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1400 13))], [(9, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(11, (mkRat 1600 13))], [(17, (mkRat 12 13))], [(18, (mkRat 18 13))], [(13, (mkRat 5400 13))]]
/-- At leaf 105 of the 9-atom cover, part 24, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf105 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(10, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1400 13))], [(9, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(11, (mkRat 1600 13))], [(16, (mkRat 2400 13))], [(18, (mkRat 15 26))], [(14, (mkRat 27 26))]]
/-- At leaf 106 of the 9-atom cover, part 24, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf106 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(5, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1400 13))], [(9, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(11, (mkRat 1600 13))], [(17, (mkRat 14 13))], [(16, (mkRat 3600 13))], [(13, (mkRat 5400 13))]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 9-atom cover, part 24. -/
noncomputable def simplexGroup01 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15]
/-- The list of simplices charged together as group 2 of the 9-atom cover, part 24. -/
noncomputable def simplexGroup02 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20, quadratureSimplex21, quadratureSimplex22, quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27, quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31]
/-- The list of simplices charged together as group 3 of the 9-atom cover, part 24. -/
noncomputable def simplexGroup03 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36, quadratureSimplex37, quadratureSimplex38, quadratureSimplex39, quadratureSimplex40, quadratureSimplex41, quadratureSimplex42, quadratureSimplex43, quadratureSimplex44]
/-- Affine form for split 1 of table row 90 in the 9-atom cover, part 24, with opposite signs on the two branches. -/
noncomputable def certificate90Cut01 : CubeRootCellForm 8 :=
  ![0, 1, 0, 0, 0, 1, 0, -1, 0]
/-- Affine cut subtree 2 assigning points of row 90 to simplices in the 9-atom cover, part 24. -/
noncomputable def certificate90Cover02 : CubeRootPolytopeCutTree 8 :=
  .split ![0, 0, 1, 0, -1, -1, 1, 0, 0]
        (.split ![0, 0, 1, 0, -1, -1, 0, 1, 0]
          (.split ![0, -1, 0, 1, 0, 1, 0, -1, 0]
            (.split ![131, -69, -69, 131, -69, 331, 131, -269, -69]
              (.split coordinateRow81
                (coverLeaf0)
                (coverLeaf1))
              (coverLeaf2))
            (.split ![0, 0, -1, 1, 0, 1, 0, -1, 0]
              (coverLeaf3)
              (.split coordinateRow82
                (coverLeaf4)
                (coverLeaf5))))
          (.split coordinateRow81
            (.split coordinateRow83
              (.split ![131, -69, 131, 131, -269, 131, 131, -69, -69]
                (coverLeaf6)
                (.split ![0, -1, 1, 1, -1, 0, 0, 0, 0]
                  (coverLeaf7)
                  (coverLeaf8)))
              (.split coordinateRow84
                (.split coordinateRow85
                  (coverLeaf9)
                  (coverLeaf10))
                (coverLeaf11)))
            (.split coordinateRow85
              (.split coordinateRow86
                (coverLeaf12)
                (coverLeaf13))
              (.split coordinateRow83
                (coverLeaf14)
                (coverLeaf15)))))
        (.split coordinateRow81
          (.split coordinateRow87
            (.split coordinateRow84
              (.split coordinateRow85
                (coverLeaf16)
                (coverLeaf17))
              (coverLeaf18))
            (.split coordinateRow88
              (.split coordinateRow89
                (.split coordinateRow90
                  (coverLeaf19)
                  (coverLeaf20))
                (coverLeaf21))
              (.split coordinateRow90
                (coverLeaf22)
                (.split ![0, -1, 0, 1, 0, 1, -1, 0, 0]
                  (coverLeaf23)
                  (coverLeaf24)))))
          (.split coordinateRow87
            (.split coordinateRow85
              (.split coordinateRow86
                (coverLeaf25)
                (coverLeaf26))
              (coverLeaf27))
            (.split coordinateRow89
              (.split coordinateRow88
                (coverLeaf28)
                (coverLeaf29))
              (.split coordinateRow86
                (coverLeaf30)
                (coverLeaf31)))))
/-- Affine cut subtree 3 assigning points of row 90 to simplices in the 9-atom cover, part 24. -/
noncomputable def certificate90Cover03 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow91
        (.split coordinateRow92
          (.split coordinateRow85
            (.split coordinateRow93
              (coverLeaf32)
              (.split ![69, 269, 69, -31, -31, 69, -131, -131, 69]
                (coverLeaf33)
                (coverLeaf34)))
            (.split coordinateRow83
              (coverLeaf35)
              (coverLeaf36)))
          (.split coordinateRow85
            (.split coordinateRow93
              (coverLeaf37)
              (.split ![-2, 2, 0, 1, -1, 0, 0, 0, 0]
                (coverLeaf38)
                (coverLeaf39)))
            (.split coordinateRow83
              (coverLeaf40)
              (coverLeaf41))))
        (.split coordinateRow83
          (.split coordinateRow84
            (.split coordinateRow94
              (coverLeaf42)
              (coverLeaf43))
            (.split ![0, -1, -1, 1, 0, 0, 0, 0, 0]
              (coverLeaf44)
              (.split coordinateRow82
                (coverLeaf45)
                (coverLeaf46))))
          (.split coordinateRow94
            (.split coordinateRow85
              (.split coordinateRow93
                (coverLeaf47)
                (coverLeaf48))
              (coverLeaf49))
            (.split coordinateRow84
              (.split coordinateRow85
                (coverLeaf50)
                (coverLeaf51))
              (coverLeaf52))))
/-- Affine cut subtree 1 assigning points of row 90 to simplices in the 9-atom cover, part 24. -/
noncomputable def certificate90Cover01 : CubeRootPolytopeCutTree 8 := .split certificate90Cut01 certificate90Cover02 certificate90Cover03
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 90 in the 9-atom cover, part 24. -/
noncomputable def certificate90 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 90, [.gapLower 0, .subset 55, .subset 104, .subset 59, .subset 99, .gapLower 3, .subset 79, .subset 257, .subset 89, .subset 193, .gapLower 1, .gapLower 6],
    (simplexGroup01 ++
      simplexGroup02 ++
      simplexGroup03),
    certificate90Cover01⟩
/-- The list of simplices charged together as group 4 of the 9-atom cover, part 24. -/
noncomputable def simplexGroup04 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex45, quadratureSimplex46, quadratureSimplex47, quadratureSimplex48, quadratureSimplex49, quadratureSimplex50, quadratureSimplex51, quadratureSimplex52, quadratureSimplex53, quadratureSimplex54, quadratureSimplex55, quadratureSimplex56, quadratureSimplex57, quadratureSimplex58, quadratureSimplex59, quadratureSimplex60]
/-- The list of simplices charged together as group 5 of the 9-atom cover, part 24. -/
noncomputable def simplexGroup05 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex61, quadratureSimplex62, quadratureSimplex63, quadratureSimplex64, quadratureSimplex65, quadratureSimplex66, quadratureSimplex67, quadratureSimplex68, quadratureSimplex69, quadratureSimplex70, quadratureSimplex71, quadratureSimplex72, quadratureSimplex73, quadratureSimplex74, quadratureSimplex75, quadratureSimplex76]
/-- The list of simplices charged together as group 6 of the 9-atom cover, part 24. -/
noncomputable def simplexGroup06 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex77, quadratureSimplex78, quadratureSimplex79, quadratureSimplex80, quadratureSimplex81, quadratureSimplex82, quadratureSimplex83, quadratureSimplex84, quadratureSimplex85, quadratureSimplex86, quadratureSimplex87, quadratureSimplex88]
/-- Affine form for split 1 of table row 91 in the 9-atom cover, part 24, with opposite signs on the two branches. -/
noncomputable def certificate91Cut01 : CubeRootCellForm 8 :=
  ![-1, -1, 0, 0, 1, 0, 0, 0, 0]
/-- Affine cut subtree 2 assigning points of row 91 to simplices in the 9-atom cover, part 24. -/
noncomputable def certificate91Cover02 : CubeRootPolytopeCutTree 8 :=
  .split ![69, 269, 69, -131, 69, 69, -131, -131, 69]
        (.split coordinateRow117
          (.split coordinateRow176
            (.split coordinateRow127
              (.split coordinateRow177
                (coverLeaf53)
                (coverLeaf54))
              (.split coordinateRow177
                (.split ![469, 269, 69, -131, -331, 269, -131, -131, 69]
                  (coverLeaf55)
                  (coverLeaf56))
                (coverLeaf57)))
            (.split ![269, 69, 69, -131, -331, 69, -131, 69, 69]
              (.split coordinateRow177
                (coverLeaf58)
                (coverLeaf59))
              (.split coordinateRow175
                (coverLeaf60)
                (coverLeaf61))))
          (.split coordinateRow175
            (.split coordinateRow178
              (coverLeaf62)
              (.split ![-469, -269, -69, 131, -69, 131, 131, 131, -69]
                (coverLeaf63)
                (coverLeaf64)))
            (.split ![-1, -1, 0, 0, -1, 0, 0, 1, 0]
              (.split coordinateRow174
                (coverLeaf65)
                (coverLeaf66))
              (.split coordinateRow176
                (coverLeaf67)
                (coverLeaf68)))))
        (.split coordinateRow178
          (.split coordinateRow177
            (.split coordinateRow92
              (coverLeaf69)
              (.split coordinateRow179
                (coverLeaf70)
                (coverLeaf71)))
            (.split coordinateRow92
              (.split coordinateRow179
                (coverLeaf72)
                (coverLeaf73))
              (coverLeaf74)))
          (.split coordinateRow180
            (.split ![1, -1, 0, 0, -1, -1, 0, 1, 0]
              (.split coordinateRow175
                (coverLeaf75)
                (coverLeaf76))
              (.split coordinateRow174
                (coverLeaf77)
                (coverLeaf78)))
            (.split coordinateRow181
              (.split coordinateRow92
                (coverLeaf79)
                (coverLeaf80))
              (.split coordinateRow179
                (coverLeaf81)
                (coverLeaf82)))))
/-- Affine cut subtree 3 assigning points of row 91 to simplices in the 9-atom cover, part 24. -/
noncomputable def certificate91Cover03 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow179
        (.split ![-131, -331, 69, -131, 269, 269, -131, -131, 69]
          (.split coordinateRow180
            (.split ![-131, -331, 69, -131, 69, 69, -131, 69, 69]
              (.split coordinateRow182
                (coverLeaf83)
                (coverLeaf84))
              (coverLeaf85))
            (.split coordinateRow182
              (coverLeaf86)
              (.split coordinateRow181
                (coverLeaf87)
                (coverLeaf88))))
          (.split coordinateRow181
            (.split ![-131, -131, -131, -131, 269, 269, -131, -131, 69]
              (.split coordinateRow180
                (coverLeaf89)
                (coverLeaf90))
              (.split coordinateRow183
                (coverLeaf91)
                (coverLeaf92)))
            (.split coordinateRow83
              (.split coordinateRow183
                (coverLeaf93)
                (coverLeaf94))
              (.split coordinateRow182
                (coverLeaf95)
                (coverLeaf96)))))
        (.split coordinateRow83
          (.split ![269, -131, 269, -131, 69, 69, -131, -131, 69]
            (.split coordinateRow184
              (coverLeaf97)
              (coverLeaf98))
            (.split coordinateRow92
              (coverLeaf99)
              (coverLeaf100)))
          (.split coordinateRow182
            (.split coordinateRow92
              (.split coordinateRow184
                (coverLeaf101)
                (coverLeaf102))
              (coverLeaf103))
            (.split coordinateRow92
              (.split ![-269, -469, -69, 131, 131, -69, 131, 131, -69]
                (coverLeaf104)
                (coverLeaf105))
              (coverLeaf106))))
/-- Affine cut subtree 1 assigning points of row 91 to simplices in the 9-atom cover, part 24. -/
noncomputable def certificate91Cover01 : CubeRootPolytopeCutTree 8 := .split certificate91Cut01 certificate91Cover02 certificate91Cover03
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 91 in the 9-atom cover, part 24. -/
noncomputable def certificate91 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 91, [.gapLower 0, .subset 135, .subset 152, .subset 59, .gapLower 3, .subset 55, .subset 79, .subset 139, .subset 193, .subset 89, .subset 257, .gapLower 1, .gapLower 4],
    (simplexGroup04 ++
      simplexGroup05 ++
      simplexGroup06),
    certificate91Cover01⟩

end LeanGoldbach.CubeRootNinePolytopePart24
