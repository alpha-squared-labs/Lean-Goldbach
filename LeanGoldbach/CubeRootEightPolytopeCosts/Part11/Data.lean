/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part11.Data01

namespace LeanGoldbach.CubeRootEightPolytopePart11

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 8-atom cover, part 11. -/
def quadratureSimplex84 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow167, coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow180, coordinateRow173, coordinateRow174],
       ![coordinateRow175, coordinateRow176, coordinateRow177, coordinateRow57, ![(mkRat (-1100) 3), (mkRat (-1100) 3), (mkRat (-1100) 3), (mkRat (-1100) 3), 0, 0, 0, (mkRat 1100 3)], ![(mkRat 655 3), (mkRat 655 3), (mkRat 655 3), (mkRat 1655 3), -115, -115, (mkRat 655 3), (mkRat (-1345) 3)], coordinateRow87, coordinateRow179], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 8-atom cover, part 11. -/
def quadratureSimplex85 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow167, coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow181, coordinateRow180, coordinateRow173, coordinateRow174],
       ![coordinateRow175, coordinateRow176, coordinateRow177, ![(mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-1883) 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat 917 6)], ![200, 200, 200, 200, 0, 0, 0, -200], coordinateRow182, coordinateRow87, coordinateRow179], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 8-atom cover, part 11. -/
def quadratureSimplex86 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow167, coordinateRow168, coordinateRow169, ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 93 800), (mkRat 93 800), (mkRat 31 160), (mkRat 183 800), (mkRat 183 800)], coordinateRow181, coordinateRow180, coordinateRow173, coordinateRow174],
       ![![93, -207, -207, -207, -207, 93, 93, 93], coordinateRow176, coordinateRow177, ![92, 92, 92, (mkRat 1076 3), 92, 92, (mkRat (-524) 3), (mkRat (-524) 3)], ![131, 131, 131, -69, -69, -69, 131, -69], coordinateRow182, coordinateRow87, coordinateRow179], 0, []⟩
/-- At leaf 0 of the 8-atom cover, part 11, these witnesses imply membership in simplex 0 from the active inequalities. -/
def coverLeaf0 : CubeRootPolytopeCutTree 7 :=
  .simplex 0 ![[(9, (mkRat 600 13))], [(8, (mkRat 1200 13))], [(1, (mkRat 2400 13))], [(3, (mkRat 1000 13))], [(11, (mkRat 1400 13))], [(0, (mkRat 1600 13))], [(13, (mkRat 2000 13))], [(4, (mkRat 2200 13))]]
/-- At leaf 1 of the 8-atom cover, part 11, these witnesses imply membership in simplex 1 from the active inequalities. -/
def coverLeaf1 : CubeRootPolytopeCutTree 7 :=
  .simplex 1 ![[(9, (mkRat 600 13))], [(8, (mkRat 1200 13))], [(1, (mkRat 2400 13))], [(3, (mkRat 1000 13))], [(11, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(13, (mkRat 1800 13))], [(14, (mkRat 2200 13))]]
/-- At leaf 2 of the 8-atom cover, part 11, these witnesses imply membership in simplex 7 from the active inequalities. -/
def coverLeaf2 : CubeRootPolytopeCutTree 7 :=
  .simplex 7 ![[(9, (mkRat 600 13))], [(8, (mkRat 1200 13))], [(2, (mkRat 2400 13))], [(3, (mkRat 1000 13))], [(11, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(4, (mkRat 1800 13))], [(14, (mkRat 2000 13))]]
/-- At leaf 3 of the 8-atom cover, part 11, these witnesses imply membership in simplex 2 from the active inequalities. -/
def coverLeaf3 : CubeRootPolytopeCutTree 7 :=
  .simplex 2 ![[(9, (mkRat 600 13))], [(8, (mkRat 1200 13))], [(1, (mkRat 2400 13))], [(3, (mkRat 1000 13))], [(10, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(0, (mkRat 1800 13))], [(13, (mkRat 2200 13))]]
/-- At leaf 4 of the 8-atom cover, part 11, these witnesses imply membership in simplex 5 from the active inequalities. -/
def coverLeaf4 : CubeRootPolytopeCutTree 7 :=
  .simplex 5 ![[(9, (mkRat 600 13))], [(8, (mkRat 1200 13))], [(2, (mkRat 2400 13))], [(3, (mkRat 1000 13))], [(10, (mkRat 1400 13))], [(4, (mkRat 1600 13))], [(14, (mkRat 1800 13))], [(0, (mkRat 2000 13))]]
/-- At leaf 5 of the 8-atom cover, part 11, these witnesses imply membership in simplex 6 from the active inequalities. -/
def coverLeaf5 : CubeRootPolytopeCutTree 7 :=
  .simplex 6 ![[(9, (mkRat 600 13))], [(8, (mkRat 1200 13))], [(2, (mkRat 2400 13))], [(3, (mkRat 1000 13))], [(10, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(14, (mkRat 1800 13))], [(13, (mkRat 2000 13))]]
/-- At leaf 6 of the 8-atom cover, part 11, these witnesses imply membership in simplex 3 from the active inequalities. -/
def coverLeaf6 : CubeRootPolytopeCutTree 7 :=
  .simplex 3 ![[(9, (mkRat 600 13))], [(8, (mkRat 1200 13))], [(1, (mkRat 2400 13))], [(7, (mkRat 1000 13))], [(0, (mkRat 1600 13))], [(12, (mkRat 2000 13))], [(4, (mkRat 2200 13))], [(11, (mkRat 1600 13))]]
/-- At leaf 7 of the 8-atom cover, part 11, these witnesses imply membership in simplex 4 from the active inequalities. -/
def coverLeaf7 : CubeRootPolytopeCutTree 7 :=
  .simplex 4 ![[(9, (mkRat 600 13))], [(8, (mkRat 1200 13))], [(1, (mkRat 2400 13))], [(7, (mkRat 1000 13))], [(10, (mkRat 1600 13))], [(12, (mkRat 1800 13))], [(13, (mkRat 2200 13))], [(11, (mkRat 1600 13))]]
/-- At leaf 8 of the 8-atom cover, part 11, these witnesses imply membership in simplex 8 from the active inequalities. -/
def coverLeaf8 : CubeRootPolytopeCutTree 7 :=
  .simplex 8 ![[(9, (mkRat 600 13))], [(8, (mkRat 1200 13))], [(5, (mkRat 2400 13))], [(7, (mkRat 1000 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 1800 13))], [(11, (mkRat 1600 13))], [(13, (mkRat 2000 13))]]
/-- At leaf 9 of the 8-atom cover, part 11, these witnesses imply membership in simplex 11 from the active inequalities. -/
def coverLeaf9 : CubeRootPolytopeCutTree 7 :=
  .simplex 11 ![[(9, (mkRat 600 13))], [(6, (mkRat 1200 13))], [(10, (mkRat 1400 13))], [(2, (mkRat 2400 13))], [(3, (mkRat 1000 13))], [(13, (mkRat 1600 13))], [(12, (mkRat 1800 13))], [(0, (mkRat 2000 13))]]
/-- At leaf 10 of the 8-atom cover, part 11, these witnesses imply membership in simplex 14 from the active inequalities. -/
def coverLeaf10 : CubeRootPolytopeCutTree 7 :=
  .simplex 14 ![[(9, (mkRat 600 13))], [(6, (mkRat 1200 13))], [(4, (mkRat 1400 13))], [(13, (mkRat 1600 13))], [(2, (mkRat 2400 13))], [(3, (mkRat 1000 13))], [(11, (mkRat 1800 13))], [(0, (mkRat 2000 13))]]
/-- At leaf 11 of the 8-atom cover, part 11, these witnesses imply membership in simplex 9 from the active inequalities. -/
def coverLeaf11 : CubeRootPolytopeCutTree 7 :=
  .simplex 9 ![[(9, (mkRat 600 13))], [(6, (mkRat 1200 13))], [(10, (mkRat 1400 13))], [(1, (mkRat 2400 13))], [(3, (mkRat 1000 13))], [(11, (mkRat 1600 13))], [(0, (mkRat 1800 13))], [(13, (mkRat 2200 13))]]
/-- At leaf 12 of the 8-atom cover, part 11, these witnesses imply membership in simplex 12 from the active inequalities. -/
def coverLeaf12 : CubeRootPolytopeCutTree 7 :=
  .simplex 12 ![[(9, (mkRat 600 13))], [(6, (mkRat 1200 13))], [(10, (mkRat 1400 13))], [(2, (mkRat 2400 13))], [(3, (mkRat 1000 13))], [(11, (mkRat 1600 13))], [(12, (mkRat 1800 13))], [(13, (mkRat 2000 13))]]
/-- At leaf 13 of the 8-atom cover, part 11, these witnesses imply membership in simplex 10 from the active inequalities. -/
def coverLeaf13 : CubeRootPolytopeCutTree 7 :=
  .simplex 10 ![[(9, (mkRat 600 13))], [(6, (mkRat 1200 13))], [(10, (mkRat 1400 13))], [(1, (mkRat 2400 13))], [(7, (mkRat 1000 13))], [(0, (mkRat 1800 13))], [(12, (mkRat 2200 13))], [(11, (mkRat 1600 13))]]
/-- At leaf 14 of the 8-atom cover, part 11, these witnesses imply membership in simplex 13 from the active inequalities. -/
def coverLeaf14 : CubeRootPolytopeCutTree 7 :=
  .simplex 13 ![[(9, (mkRat 600 13))], [(6, (mkRat 1200 13))], [(10, (mkRat 1400 13))], [(5, (mkRat 2400 13))], [(7, (mkRat 1000 13))], [(13, (mkRat 1800 13))], [(11, (mkRat 1600 13))], [(12, (mkRat 2000 13))]]
/-- At leaf 15 of the 8-atom cover, part 11, these witnesses imply membership in simplex 15 from the active inequalities. -/
def coverLeaf15 : CubeRootPolytopeCutTree 7 :=
  .simplex 15 ![[(9, (mkRat 600 13))], [(6, (mkRat 1200 13))], [(4, (mkRat 1400 13))], [(13, (mkRat 1600 13))], [(5, (mkRat 2400 13))], [(7, (mkRat 1000 13))], [(11, (mkRat 1600 13))], [(0, (mkRat 2000 13))]]
/-- At leaf 16 of the 8-atom cover, part 11, these witnesses imply membership in simplex 0 from the active inequalities. -/
def coverLeaf16 : CubeRootPolytopeCutTree 7 :=
  .simplex 0 ![[(2, (mkRat 700 3))], [(1, 300)], [(12, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(13, 300)], [(15, (mkRat 4 3))], [(16, (mkRat 11 6))], [(0, (mkRat 1300 3))]]
/-- At leaf 17 of the 8-atom cover, part 11, these witnesses imply membership in simplex 1 from the active inequalities. -/
def coverLeaf17 : CubeRootPolytopeCutTree 7 :=
  .simplex 1 ![[(2, (mkRat 700 3))], [(1, 300)], [(12, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(13, 300)], [(14, (mkRat 800 3))], [(16, (mkRat 5 3))], [(6, (mkRat 1300 3))]]
/-- At leaf 18 of the 8-atom cover, part 11, these witnesses imply membership in simplex 2 from the active inequalities. -/
def coverLeaf18 : CubeRootPolytopeCutTree 7 :=
  .simplex 2 ![[(2, (mkRat 700 3))], [(1, 300)], [(12, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(16, (mkRat 3 2))], [(15, 2)], [(14, (mkRat 1100 3))], [(0, (mkRat 1300 3))]]
/-- At leaf 19 of the 8-atom cover, part 11, these witnesses imply membership in simplex 9 from the active inequalities. -/
def coverLeaf19 : CubeRootPolytopeCutTree 7 :=
  .simplex 9 ![[(2, (mkRat 700 3))], [(1, 300)], [(11, (mkRat 5 3))], [(10, (mkRat 700 3))], [(16, (mkRat 13 6))], [(13, 400)], [(14, (mkRat 1100 3))], [(0, (mkRat 1300 3))]]
/-- At leaf 20 of the 8-atom cover, part 11, these witnesses imply membership in simplex 3 from the active inequalities. -/
def coverLeaf20 : CubeRootPolytopeCutTree 7 :=
  .simplex 3 ![[(2, (mkRat 700 3))], [(1, 300)], [(12, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(16, (mkRat 3 2))], [(15, 2)], [(14, (mkRat 1400 3))], [(3, (mkRat 1300 3))]]
/-- At leaf 21 of the 8-atom cover, part 11, these witnesses imply membership in simplex 10 from the active inequalities. -/
def coverLeaf21 : CubeRootPolytopeCutTree 7 :=
  .simplex 10 ![[(2, (mkRat 700 3))], [(1, 300)], [(11, (mkRat 5 3))], [(10, (mkRat 700 3))], [(16, (mkRat 13 6))], [(8, 400)], [(14, (mkRat 1400 3))], [(3, (mkRat 1300 3))]]
/-- At leaf 22 of the 8-atom cover, part 11, these witnesses imply membership in simplex 4 from the active inequalities. -/
def coverLeaf22 : CubeRootPolytopeCutTree 7 :=
  .simplex 4 ![[(2, (mkRat 700 3))], [(1, 300)], [(12, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(8, 300)], [(14, (mkRat 1100 3))], [(16, (mkRat 5 3))], [(6, (mkRat 1300 3))]]
/-- At leaf 23 of the 8-atom cover, part 11, these witnesses imply membership in simplex 5 from the active inequalities. -/
def coverLeaf23 : CubeRootPolytopeCutTree 7 :=
  .simplex 5 ![[(2, (mkRat 700 3))], [(1, 300)], [(12, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(8, 300)], [(15, (mkRat 11 6))], [(16, (mkRat 7 3))], [(3, (mkRat 1300 3))]]
/-- At leaf 24 of the 8-atom cover, part 11, these witnesses imply membership in simplex 6 from the active inequalities. -/
def coverLeaf24 : CubeRootPolytopeCutTree 7 :=
  .simplex 6 ![[(2, (mkRat 700 3))], [(1, 300)], [(16, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(13, 300)], [(14, (mkRat 4 3))], [(15, (mkRat 11 6))], [(0, (mkRat 1300 3))]]
/-- At leaf 25 of the 8-atom cover, part 11, these witnesses imply membership in simplex 24 from the active inequalities. -/
def coverLeaf25 : CubeRootPolytopeCutTree 7 :=
  .simplex 24 ![[(2, (mkRat 700 3))], [(17, (mkRat 3 2))], [(16, (mkRat 800 3))], [(10, (mkRat 700 3))], [(12, 300)], [(14, (mkRat 4 3))], [(15, (mkRat 11 6))], [(0, (mkRat 1300 3))]]
/-- At leaf 26 of the 8-atom cover, part 11, these witnesses imply membership in simplex 55 from the active inequalities. -/
def coverLeaf26 : CubeRootPolytopeCutTree 7 :=
  .simplex 55 ![[(4, (mkRat 700 3))], [(17, 1)], [(1, (mkRat 800 3))], [(10, (mkRat 700 3))], [(12, 300)], [(14, (mkRat 4 3))], [(15, (mkRat 11 6))], [(0, (mkRat 1300 3))]]
/-- At leaf 27 of the 8-atom cover, part 11, these witnesses imply membership in simplex 7 from the active inequalities. -/
def coverLeaf27 : CubeRootPolytopeCutTree 7 :=
  .simplex 7 ![[(2, (mkRat 700 3))], [(1, 300)], [(16, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(13, 300)], [(8, (mkRat 800 3))], [(15, (mkRat 5 3))], [(6, (mkRat 1300 3))]]
/-- At leaf 28 of the 8-atom cover, part 11, these witnesses imply membership in simplex 25 from the active inequalities. -/
def coverLeaf28 : CubeRootPolytopeCutTree 7 :=
  .simplex 25 ![[(2, (mkRat 700 3))], [(17, (mkRat 3 2))], [(16, (mkRat 800 3))], [(10, (mkRat 700 3))], [(12, 300)], [(8, (mkRat 800 3))], [(15, (mkRat 5 3))], [(6, (mkRat 1300 3))]]
/-- At leaf 29 of the 8-atom cover, part 11, these witnesses imply membership in simplex 56 from the active inequalities. -/
def coverLeaf29 : CubeRootPolytopeCutTree 7 :=
  .simplex 56 ![[(4, (mkRat 700 3))], [(17, 1)], [(1, (mkRat 800 3))], [(10, (mkRat 700 3))], [(12, 300)], [(8, (mkRat 800 3))], [(15, (mkRat 5 3))], [(6, (mkRat 1300 3))]]
/-- At leaf 30 of the 8-atom cover, part 11, these witnesses imply membership in simplex 8 from the active inequalities. -/
def coverLeaf30 : CubeRootPolytopeCutTree 7 :=
  .simplex 8 ![[(2, (mkRat 700 3))], [(1, 300)], [(15, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(16, (mkRat 3 2))], [(14, 2)], [(8, (mkRat 1100 3))], [(0, (mkRat 1300 3))]]
/-- At leaf 31 of the 8-atom cover, part 11, these witnesses imply membership in simplex 11 from the active inequalities. -/
def coverLeaf31 : CubeRootPolytopeCutTree 7 :=
  .simplex 11 ![[(2, (mkRat 700 3))], [(1, 300)], [(11, (mkRat 5 3))], [(10, (mkRat 700 3))], [(16, (mkRat 13 6))], [(13, 400)], [(8, (mkRat 1100 3))], [(0, (mkRat 1300 3))]]
/-- At leaf 32 of the 8-atom cover, part 11, these witnesses imply membership in simplex 26 from the active inequalities. -/
def coverLeaf32 : CubeRootPolytopeCutTree 7 :=
  .simplex 26 ![[(2, (mkRat 700 3))], [(16, (mkRat 3 2))], [(15, (mkRat 800 3))], [(10, (mkRat 700 3))], [(11, (mkRat 3 2))], [(14, 2)], [(8, (mkRat 1100 3))], [(0, (mkRat 1300 3))]]
/-- At leaf 33 of the 8-atom cover, part 11, these witnesses imply membership in simplex 57 from the active inequalities. -/
def coverLeaf33 : CubeRootPolytopeCutTree 7 :=
  .simplex 57 ![[(4, (mkRat 700 3))], [(16, 1)], [(1, (mkRat 800 3))], [(10, (mkRat 700 3))], [(11, (mkRat 3 2))], [(14, 2)], [(8, (mkRat 1100 3))], [(0, (mkRat 1300 3))]]
/-- At leaf 34 of the 8-atom cover, part 11, these witnesses imply membership in simplex 12 from the active inequalities. -/
def coverLeaf34 : CubeRootPolytopeCutTree 7 :=
  .simplex 12 ![[(2, (mkRat 700 3))], [(9, 300)], [(12, (mkRat 800 3))], [(10, (mkRat 700 3))], [(13, 300)], [(14, (mkRat 4 3))], [(16, (mkRat 11 6))], [(0, (mkRat 1300 3))]]
/-- At leaf 35 of the 8-atom cover, part 11, these witnesses imply membership in simplex 13 from the active inequalities. -/
def coverLeaf35 : CubeRootPolytopeCutTree 7 :=
  .simplex 13 ![[(2, (mkRat 700 3))], [(9, 300)], [(12, (mkRat 800 3))], [(10, (mkRat 700 3))], [(13, 300)], [(15, (mkRat 800 3))], [(16, (mkRat 5 3))], [(6, (mkRat 1300 3))]]
/-- At leaf 36 of the 8-atom cover, part 11, these witnesses imply membership in simplex 16 from the active inequalities. -/
def coverLeaf36 : CubeRootPolytopeCutTree 7 :=
  .simplex 16 ![[(2, (mkRat 700 3))], [(9, 300)], [(12, (mkRat 800 3))], [(10, (mkRat 700 3))], [(16, 300)], [(15, (mkRat 1100 3))], [(14, (mkRat 5 3))], [(6, (mkRat 1300 3))]]
/-- At leaf 37 of the 8-atom cover, part 11, these witnesses imply membership in simplex 21 from the active inequalities. -/
def coverLeaf37 : CubeRootPolytopeCutTree 7 :=
  .simplex 21 ![[(2, (mkRat 700 3))], [(9, 300)], [(8, (mkRat 800 3))], [(10, (mkRat 700 3))], [(16, (mkRat 1000 3))], [(13, (mkRat 1100 3))], [(14, (mkRat 5 3))], [(6, (mkRat 1300 3))]]
/-- At leaf 38 of the 8-atom cover, part 11, these witnesses imply membership in simplex 14 from the active inequalities. -/
def coverLeaf38 : CubeRootPolytopeCutTree 7 :=
  .simplex 14 ![[(2, (mkRat 700 3))], [(9, 300)], [(12, (mkRat 800 3))], [(10, (mkRat 700 3))], [(11, (mkRat 3 2))], [(14, 2)], [(16, (mkRat 1100 3))], [(0, (mkRat 1300 3))]]
/-- At leaf 39 of the 8-atom cover, part 11, these witnesses imply membership in simplex 15 from the active inequalities. -/
def coverLeaf39 : CubeRootPolytopeCutTree 7 :=
  .simplex 15 ![[(2, (mkRat 700 3))], [(9, 300)], [(12, (mkRat 800 3))], [(10, (mkRat 700 3))], [(11, (mkRat 3 2))], [(15, 2)], [(16, (mkRat 1400 3))], [(3, (mkRat 1300 3))]]
/-- At leaf 40 of the 8-atom cover, part 11, these witnesses imply membership in simplex 17 from the active inequalities. -/
def coverLeaf40 : CubeRootPolytopeCutTree 7 :=
  .simplex 17 ![[(2, (mkRat 700 3))], [(9, 300)], [(12, (mkRat 800 3))], [(10, (mkRat 700 3))], [(16, 300)], [(15, (mkRat 11 6))], [(14, (mkRat 7 3))], [(3, (mkRat 1300 3))]]
/-- At leaf 41 of the 8-atom cover, part 11, these witnesses imply membership in simplex 22 from the active inequalities. -/
def coverLeaf41 : CubeRootPolytopeCutTree 7 :=
  .simplex 22 ![[(2, (mkRat 700 3))], [(9, 300)], [(8, (mkRat 800 3))], [(10, (mkRat 700 3))], [(16, (mkRat 1000 3))], [(11, (mkRat 11 6))], [(14, (mkRat 7 3))], [(3, (mkRat 1300 3))]]
/-- At leaf 42 of the 8-atom cover, part 11, these witnesses imply membership in simplex 18 from the active inequalities. -/
def coverLeaf42 : CubeRootPolytopeCutTree 7 :=
  .simplex 18 ![[(2, (mkRat 700 3))], [(9, 300)], [(14, (mkRat 800 3))], [(13, (mkRat 700 3))], [(10, (mkRat 700 3))], [(11, (mkRat 4 3))], [(16, (mkRat 11 6))], [(0, (mkRat 1300 3))]]
/-- At leaf 43 of the 8-atom cover, part 11, these witnesses imply membership in simplex 19 from the active inequalities. -/
def coverLeaf43 : CubeRootPolytopeCutTree 7 :=
  .simplex 19 ![[(2, (mkRat 700 3))], [(9, 300)], [(14, (mkRat 800 3))], [(13, (mkRat 700 3))], [(10, (mkRat 700 3))], [(15, (mkRat 800 3))], [(16, (mkRat 5 3))], [(6, (mkRat 1300 3))]]
/-- At leaf 44 of the 8-atom cover, part 11, these witnesses imply membership in simplex 20 from the active inequalities. -/
def coverLeaf44 : CubeRootPolytopeCutTree 7 :=
  .simplex 20 ![[(2, (mkRat 700 3))], [(9, 300)], [(14, (mkRat 800 3))], [(16, (mkRat 700 3))], [(10, (mkRat 700 3))], [(15, 300)], [(11, (mkRat 5 3))], [(6, (mkRat 1300 3))]]
/-- At leaf 45 of the 8-atom cover, part 11, these witnesses imply membership in simplex 23 from the active inequalities. -/
def coverLeaf45 : CubeRootPolytopeCutTree 7 :=
  .simplex 23 ![[(2, (mkRat 700 3))], [(9, 300)], [(8, (mkRat 800 3))], [(10, (mkRat 700 3))], [(16, (mkRat 1000 3))], [(13, 300)], [(11, (mkRat 5 3))], [(6, (mkRat 1300 3))]]
/-- At leaf 46 of the 8-atom cover, part 11, these witnesses imply membership in simplex 27 from the active inequalities. -/
def coverLeaf46 : CubeRootPolytopeCutTree 7 :=
  .simplex 27 ![[(2, (mkRat 700 3))], [(15, (mkRat 3 2))], [(14, (mkRat 800 3))], [(12, (mkRat 700 3))], [(10, (mkRat 700 3))], [(11, (mkRat 4 3))], [(16, (mkRat 11 6))], [(0, (mkRat 1300 3))]]
/-- At leaf 47 of the 8-atom cover, part 11, these witnesses imply membership in simplex 28 from the active inequalities. -/
def coverLeaf47 : CubeRootPolytopeCutTree 7 :=
  .simplex 28 ![[(2, (mkRat 700 3))], [(15, (mkRat 3 2))], [(14, (mkRat 800 3))], [(12, (mkRat 700 3))], [(10, (mkRat 700 3))], [(17, (mkRat 800 3))], [(16, (mkRat 5 3))], [(6, (mkRat 1300 3))]]
/-- At leaf 48 of the 8-atom cover, part 11, these witnesses imply membership in simplex 29 from the active inequalities. -/
def coverLeaf48 : CubeRootPolytopeCutTree 7 :=
  .simplex 29 ![[(2, (mkRat 700 3))], [(15, (mkRat 3 2))], [(14, (mkRat 800 3))], [(8, (mkRat 700 3))], [(10, (mkRat 700 3))], [(17, 300)], [(11, (mkRat 5 3))], [(6, (mkRat 1300 3))]]
/-- At leaf 49 of the 8-atom cover, part 11, these witnesses imply membership in simplex 58 from the active inequalities. -/
def coverLeaf49 : CubeRootPolytopeCutTree 7 :=
  .simplex 58 ![[(4, (mkRat 700 3))], [(15, 1)], [(9, (mkRat 800 3))], [(12, (mkRat 700 3))], [(10, (mkRat 700 3))], [(11, (mkRat 4 3))], [(16, (mkRat 11 6))], [(0, (mkRat 1300 3))]]
/-- At leaf 50 of the 8-atom cover, part 11, these witnesses imply membership in simplex 59 from the active inequalities. -/
def coverLeaf50 : CubeRootPolytopeCutTree 7 :=
  .simplex 59 ![[(4, (mkRat 700 3))], [(15, 1)], [(9, (mkRat 800 3))], [(12, (mkRat 700 3))], [(10, (mkRat 700 3))], [(17, (mkRat 800 3))], [(16, (mkRat 5 3))], [(6, (mkRat 1300 3))]]
/-- At leaf 51 of the 8-atom cover, part 11, these witnesses imply membership in simplex 60 from the active inequalities. -/
def coverLeaf51 : CubeRootPolytopeCutTree 7 :=
  .simplex 60 ![[(4, (mkRat 700 3))], [(15, 1)], [(9, (mkRat 800 3))], [(8, (mkRat 700 3))], [(10, (mkRat 700 3))], [(17, 300)], [(11, (mkRat 5 3))], [(6, (mkRat 1300 3))]]
/-- At leaf 52 of the 8-atom cover, part 11, these witnesses imply membership in simplex 51 from the active inequalities. -/
def coverLeaf52 : CubeRootPolytopeCutTree 7 :=
  .simplex 51 ![[(7, (mkRat 700 3))], [(1, 300)], [(10, (mkRat 700 3))], [(11, (mkRat 5 3))], [(13, (mkRat 1300 3))], [(15, 400)], [(16, (mkRat 1100 3))], [(0, (mkRat 1300 3))]]
/-- At leaf 53 of the 8-atom cover, part 11, these witnesses imply membership in simplex 52 from the active inequalities. -/
def coverLeaf53 : CubeRootPolytopeCutTree 7 :=
  .simplex 52 ![[(7, (mkRat 700 3))], [(1, 300)], [(10, (mkRat 700 3))], [(11, (mkRat 5 3))], [(13, (mkRat 1300 3))], [(8, 400)], [(16, (mkRat 1400 3))], [(3, (mkRat 1300 3))]]
/-- At leaf 54 of the 8-atom cover, part 11, these witnesses imply membership in simplex 53 from the active inequalities. -/
def coverLeaf54 : CubeRootPolytopeCutTree 7 :=
  .simplex 53 ![[(7, (mkRat 700 3))], [(1, 300)], [(10, (mkRat 700 3))], [(11, (mkRat 5 3))], [(14, (mkRat 1300 3))], [(15, 400)], [(8, (mkRat 1100 3))], [(0, (mkRat 1300 3))]]
/-- At leaf 55 of the 8-atom cover, part 11, these witnesses imply membership in simplex 50 from the active inequalities. -/
def coverLeaf55 : CubeRootPolytopeCutTree 7 :=
  .simplex 50 ![[(7, (mkRat 700 3))], [(16, 300)], [(15, (mkRat 4 3))], [(10, (mkRat 700 3))], [(11, (mkRat 3 2))], [(13, 400)], [(8, (mkRat 1100 3))], [(0, (mkRat 1300 3))]]
/-- At leaf 56 of the 8-atom cover, part 11, these witnesses imply membership in simplex 65 from the active inequalities. -/
def coverLeaf56 : CubeRootPolytopeCutTree 7 :=
  .simplex 65 ![[(4, (mkRat 700 3))], [(16, 200)], [(1, (mkRat 800 3))], [(10, (mkRat 700 3))], [(11, (mkRat 3 2))], [(13, 400)], [(8, (mkRat 1100 3))], [(0, (mkRat 1300 3))]]
/-- At leaf 57 of the 8-atom cover, part 11, these witnesses imply membership in simplex 54 from the active inequalities. -/
def coverLeaf57 : CubeRootPolytopeCutTree 7 :=
  .simplex 54 ![[(7, (mkRat 700 3))], [(1, 300)], [(10, (mkRat 700 3))], [(15, (mkRat 5 3))], [(14, 300)], [(13, 400)], [(8, (mkRat 1100 3))], [(0, (mkRat 1300 3))]]
/-- At leaf 58 of the 8-atom cover, part 11, these witnesses imply membership in simplex 42 from the active inequalities. -/
def coverLeaf58 : CubeRootPolytopeCutTree 7 :=
  .simplex 42 ![[(7, (mkRat 700 3))], [(9, 300)], [(15, (mkRat 4 3))], [(14, (mkRat 7 6))], [(10, (mkRat 700 3))], [(11, (mkRat 3 2))], [(12, (mkRat 1100 3))], [(0, (mkRat 1300 3))]]
/-- At leaf 59 of the 8-atom cover, part 11, these witnesses imply membership in simplex 49 from the active inequalities. -/
def coverLeaf59 : CubeRootPolytopeCutTree 7 :=
  .simplex 49 ![[(7, (mkRat 700 3))], [(16, 300)], [(15, (mkRat 4 3))], [(13, (mkRat 700 3))], [(10, (mkRat 700 3))], [(11, (mkRat 3 2))], [(12, (mkRat 1100 3))], [(0, (mkRat 1300 3))]]
/-- At leaf 60 of the 8-atom cover, part 11, these witnesses imply membership in simplex 64 from the active inequalities. -/
def coverLeaf60 : CubeRootPolytopeCutTree 7 :=
  .simplex 64 ![[(4, (mkRat 700 3))], [(16, 200)], [(9, (mkRat 800 3))], [(13, (mkRat 700 3))], [(10, (mkRat 700 3))], [(11, (mkRat 3 2))], [(12, (mkRat 1100 3))], [(0, (mkRat 1300 3))]]
/-- At leaf 61 of the 8-atom cover, part 11, these witnesses imply membership in simplex 43 from the active inequalities. -/
def coverLeaf61 : CubeRootPolytopeCutTree 7 :=
  .simplex 43 ![[(7, (mkRat 700 3))], [(9, 300)], [(13, (mkRat 800 3))], [(10, (mkRat 700 3))], [(11, (mkRat 5 3))], [(16, 400)], [(15, (mkRat 1100 3))], [(0, (mkRat 1300 3))]]
/-- At leaf 62 of the 8-atom cover, part 11, these witnesses imply membership in simplex 45 from the active inequalities. -/
def coverLeaf62 : CubeRootPolytopeCutTree 7 :=
  .simplex 45 ![[(7, (mkRat 700 3))], [(9, 300)], [(13, (mkRat 800 3))], [(10, (mkRat 700 3))], [(14, (mkRat 5 3))], [(16, 300)], [(12, (mkRat 1100 3))], [(0, (mkRat 1300 3))]]
/-- At leaf 63 of the 8-atom cover, part 11, these witnesses imply membership in simplex 44 from the active inequalities. -/
def coverLeaf63 : CubeRootPolytopeCutTree 7 :=
  .simplex 44 ![[(7, (mkRat 700 3))], [(9, 300)], [(13, (mkRat 800 3))], [(10, (mkRat 700 3))], [(11, (mkRat 5 3))], [(12, 400)], [(15, (mkRat 1400 3))], [(3, (mkRat 1300 3))]]
/-- At leaf 64 of the 8-atom cover, part 11, these witnesses imply membership in simplex 32 from the active inequalities. -/
def coverLeaf64 : CubeRootPolytopeCutTree 7 :=
  .simplex 32 ![[(7, (mkRat 700 3))], [(9, 300)], [(8, (mkRat 800 3))], [(10, (mkRat 700 3))], [(13, (mkRat 5 3))], [(15, 300)], [(12, 300)], [(14, (mkRat 13 6))]]
/-- At leaf 65 of the 8-atom cover, part 11, these witnesses imply membership in simplex 31 from the active inequalities. -/
def coverLeaf65 : CubeRootPolytopeCutTree 7 :=
  .simplex 31 ![[(7, (mkRat 700 3))], [(9, 300)], [(8, (mkRat 800 3))], [(10, (mkRat 700 3))], [(11, (mkRat 5 3))], [(12, (mkRat 1000 3))], [(16, (mkRat 1400 3))], [(3, (mkRat 1300 3))]]
/-- At leaf 66 of the 8-atom cover, part 11, these witnesses imply membership in simplex 30 from the active inequalities. -/
def coverLeaf66 : CubeRootPolytopeCutTree 7 :=
  .simplex 30 ![[(7, (mkRat 700 3))], [(9, 300)], [(8, (mkRat 800 3))], [(10, (mkRat 700 3))], [(11, (mkRat 5 3))], [(15, (mkRat 1000 3))], [(16, 300)], [(14, (mkRat 13 6))]]
/-- At leaf 67 of the 8-atom cover, part 11, these witnesses imply membership in simplex 33 from the active inequalities. -/
def coverLeaf67 : CubeRootPolytopeCutTree 7 :=
  .simplex 33 ![[(7, (mkRat 700 3))], [(9, 300)], [(8, (mkRat 800 3))], [(10, (mkRat 700 3))], [(13, (mkRat 5 3))], [(16, (mkRat 3 2))], [(15, 3)], [(14, (mkRat 7 3))]]
/-- At leaf 68 of the 8-atom cover, part 11, these witnesses imply membership in simplex 34 from the active inequalities. -/
def coverLeaf68 : CubeRootPolytopeCutTree 7 :=
  .simplex 34 ![[(7, (mkRat 700 3))], [(9, 300)], [(8, (mkRat 800 3))], [(10, (mkRat 700 3))], [(6, (mkRat 1000 3))], [(16, (mkRat 5 3))], [(17, (mkRat 3 2))], [(14, (mkRat 7 3))]]
/-- At leaf 69 of the 8-atom cover, part 11, these witnesses imply membership in simplex 35 from the active inequalities. -/
def coverLeaf69 : CubeRootPolytopeCutTree 7 :=
  .simplex 35 ![[(7, (mkRat 700 3))], [(9, 300)], [(8, (mkRat 800 3))], [(10, (mkRat 700 3))], [(6, (mkRat 1000 3))], [(15, (mkRat 10 3))], [(17, (mkRat 4 3))], [(3, (mkRat 700 3))]]
/-- At leaf 70 of the 8-atom cover, part 11, these witnesses imply membership in simplex 36 from the active inequalities. -/
def coverLeaf70 : CubeRootPolytopeCutTree 7 :=
  .simplex 36 ![[(7, (mkRat 700 3))], [(9, 300)], [(8, (mkRat 800 3))], [(5, (mkRat 700 3))], [(15, (mkRat 13 3))], [(16, (mkRat 5 3))], [(17, (mkRat 3 2))], [(0, (mkRat 1400 3))]]
/-- At leaf 71 of the 8-atom cover, part 11, these witnesses imply membership in simplex 37 from the active inequalities. -/
def coverLeaf71 : CubeRootPolytopeCutTree 7 :=
  .simplex 37 ![[(7, (mkRat 700 3))], [(9, 300)], [(8, (mkRat 800 3))], [(5, (mkRat 700 3))], [(15, (mkRat 13 3))], [(6, (mkRat 1000 3))], [(17, (mkRat 4 3))], [(3, (mkRat 700 3))]]
/-- At leaf 72 of the 8-atom cover, part 11, these witnesses imply membership in simplex 38 from the active inequalities. -/
def coverLeaf72 : CubeRootPolytopeCutTree 7 :=
  .simplex 38 ![[(7, (mkRat 700 3))], [(9, 300)], [(8, (mkRat 800 3))], [(5, (mkRat 700 3))], [(13, (mkRat 13 6))], [(16, 2)], [(6, 300)], [(0, (mkRat 1400 3))]]
/-- At leaf 73 of the 8-atom cover, part 11, these witnesses imply membership in simplex 39 from the active inequalities. -/
def coverLeaf73 : CubeRootPolytopeCutTree 7 :=
  .simplex 39 ![[(7, (mkRat 700 3))], [(9, 300)], [(15, (mkRat 4 3))], [(13, (mkRat 7 6))], [(10, (mkRat 700 3))], [(11, (mkRat 3 2))], [(12, 300)], [(14, (mkRat 13 6))]]
/-- At leaf 74 of the 8-atom cover, part 11, these witnesses imply membership in simplex 46 from the active inequalities. -/
def coverLeaf74 : CubeRootPolytopeCutTree 7 :=
  .simplex 46 ![[(7, (mkRat 700 3))], [(16, 300)], [(15, (mkRat 4 3))], [(8, (mkRat 700 3))], [(10, (mkRat 700 3))], [(11, (mkRat 3 2))], [(12, 300)], [(14, (mkRat 13 6))]]
/-- At leaf 75 of the 8-atom cover, part 11, these witnesses imply membership in simplex 61 from the active inequalities. -/
def coverLeaf75 : CubeRootPolytopeCutTree 7 :=
  .simplex 61 ![[(4, (mkRat 700 3))], [(16, 200)], [(9, (mkRat 800 3))], [(8, (mkRat 700 3))], [(10, (mkRat 700 3))], [(11, (mkRat 3 2))], [(12, 300)], [(14, (mkRat 13 6))]]
/-- At leaf 76 of the 8-atom cover, part 11, these witnesses imply membership in simplex 40 from the active inequalities. -/
def coverLeaf76 : CubeRootPolytopeCutTree 7 :=
  .simplex 40 ![[(7, (mkRat 700 3))], [(9, 300)], [(16, (mkRat 4 3))], [(13, (mkRat 7 6))], [(10, (mkRat 700 3))], [(6, 300)], [(15, 3)], [(14, (mkRat 7 3))]]
/-- At leaf 77 of the 8-atom cover, part 11, these witnesses imply membership in simplex 47 from the active inequalities. -/
def coverLeaf77 : CubeRootPolytopeCutTree 7 :=
  .simplex 47 ![[(7, (mkRat 700 3))], [(17, 300)], [(16, (mkRat 4 3))], [(8, (mkRat 700 3))], [(10, (mkRat 700 3))], [(6, 300)], [(15, 3)], [(14, (mkRat 7 3))]]
/-- At leaf 78 of the 8-atom cover, part 11, these witnesses imply membership in simplex 62 from the active inequalities. -/
def coverLeaf78 : CubeRootPolytopeCutTree 7 :=
  .simplex 62 ![[(4, (mkRat 700 3))], [(17, 200)], [(9, (mkRat 800 3))], [(8, (mkRat 700 3))], [(10, (mkRat 700 3))], [(6, 300)], [(15, 3)], [(14, (mkRat 7 3))]]
/-- At leaf 79 of the 8-atom cover, part 11, these witnesses imply membership in simplex 41 from the active inequalities. -/
def coverLeaf79 : CubeRootPolytopeCutTree 7 :=
  .simplex 41 ![[(7, (mkRat 700 3))], [(9, 300)], [(16, (mkRat 4 3))], [(13, (mkRat 7 6))], [(5, (mkRat 700 3))], [(15, 4)], [(6, 300)], [(0, (mkRat 1400 3))]]
/-- At leaf 80 of the 8-atom cover, part 11, these witnesses imply membership in simplex 48 from the active inequalities. -/
def coverLeaf80 : CubeRootPolytopeCutTree 7 :=
  .simplex 48 ![[(7, (mkRat 700 3))], [(17, 300)], [(16, (mkRat 4 3))], [(8, (mkRat 700 3))], [(5, (mkRat 700 3))], [(15, 4)], [(6, 300)], [(0, (mkRat 1400 3))]]
/-- At leaf 81 of the 8-atom cover, part 11, these witnesses imply membership in simplex 63 from the active inequalities. -/
def coverLeaf81 : CubeRootPolytopeCutTree 7 :=
  .simplex 63 ![[(4, (mkRat 700 3))], [(17, 200)], [(9, (mkRat 800 3))], [(8, (mkRat 700 3))], [(5, (mkRat 700 3))], [(15, 4)], [(6, 300)], [(0, (mkRat 1400 3))]]
/-- At leaf 82 of the 8-atom cover, part 11, these witnesses imply membership in simplex 0 from the active inequalities. -/
def coverLeaf82 : CubeRootPolytopeCutTree 7 :=
  .simplex 0 ![[(6, 300)], [(8, 200)], [(7, 100)], [(5, (mkRat 700 3))], [(4, (mkRat 1100 3))], [(9, (mkRat 3 2))], [(10, (mkRat 4 3))], [(0, 300)]]
/-- At leaf 83 of the 8-atom cover, part 11, these witnesses imply membership in simplex 1 from the active inequalities. -/
def coverLeaf83 : CubeRootPolytopeCutTree 7 :=
  .simplex 1 ![[(6, 300)], [(8, 200)], [(7, 100)], [(5, (mkRat 700 3))], [(4, (mkRat 1100 3))], [(3, 300)], [(10, (mkRat 5 3))], [(1, 300)]]
/-- At leaf 84 of the 8-atom cover, part 11, these witnesses imply membership in simplex 2 from the active inequalities. -/
def coverLeaf84 : CubeRootPolytopeCutTree 7 :=
  .simplex 2 ![[(6, 300)], [(8, 200)], [(7, 100)], [(5, (mkRat 700 3))], [(10, (mkRat 1100 3))], [(9, (mkRat 5 3))], [(3, (mkRat 800 3))], [(0, 300)]]
/-- At leaf 85 of the 8-atom cover, part 11, these witnesses imply membership in simplex 3 from the active inequalities. -/
def coverLeaf85 : CubeRootPolytopeCutTree 7 :=
  .simplex 3 ![[(6, 300)], [(8, 200)], [(7, 100)], [(11, (mkRat 7 6))], [(10, 200)], [(4, (mkRat 1000 3))], [(3, (mkRat 800 3))], [(0, 300)]]
/-- At leaf 86 of the 8-atom cover, part 11, these witnesses imply membership in simplex 4 from the active inequalities. -/
def coverLeaf86 : CubeRootPolytopeCutTree 7 :=
  .simplex 4 ![[(2, 300)], [(8, 200)], [(7, 100)], [(11, (mkRat 4 3))], [(5, 200)], [(4, (mkRat 1000 3))], [(3, (mkRat 800 3))], [(0, 300)]]
/-- Retrieves a row of the 8-atom mark table by its bounded index. -/
def rowAt (i : Fin 227) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 8)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 8-atom cover, part 11. -/
def simplexGroup01 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 89 in the 8-atom cover, part 11. -/
def certificate89 : CubeRootPolytopeSimplexCertificate 7 :=
  ⟨rowAt 89, [.gapLower 2, .subset 80, .subset 132, .subset 131, .gapLower 4, .subset 52, .subset 29, .subset 51, .subset 69, .gapLower 0],
    (simplexGroup01),
    .split ![0, 0, 0, -1, -1, 0, 1, 0]
      (.split coordinateRow44
        (.split ![0, 0, 0, -1, 0, 1, 1, -1]
          (.split ![0, 0, -1, 0, 0, 1, 1, -1]
            (coverLeaf0)
            (.split coordinateRow45
              (coverLeaf1)
              (coverLeaf2)))
          (.split coordinateRow45
            (coverLeaf3)
            (.split coordinateRow46
              (coverLeaf4)
              (coverLeaf5))))
        (.split ![0, 0, -1, 0, -1, 0, 1, 0]
          (coverLeaf6)
          (.split coordinateRow47
            (coverLeaf7)
            (coverLeaf8))))
      (.split coordinateRow44
        (.split coordinateRow46
          (.split coordinateRow48
            (coverLeaf9)
            (coverLeaf10))
          (.split coordinateRow45
            (coverLeaf11)
            (coverLeaf12)))
        (.split coordinateRow47
          (coverLeaf13)
          (.split coordinateRow48
            (coverLeaf14)
            (coverLeaf15))))⟩
/-- The list of simplices charged together as group 2 of the 8-atom cover, part 11. -/
def simplexGroup02 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20, quadratureSimplex21, quadratureSimplex22, quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27, quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31]
/-- The list of simplices charged together as group 3 of the 8-atom cover, part 11. -/
def simplexGroup03 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36, quadratureSimplex37, quadratureSimplex38, quadratureSimplex39, quadratureSimplex40, quadratureSimplex41, quadratureSimplex42, quadratureSimplex43, quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47]
/-- The list of simplices charged together as group 4 of the 8-atom cover, part 11. -/
def simplexGroup04 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex48, quadratureSimplex49, quadratureSimplex50, quadratureSimplex51, quadratureSimplex52, quadratureSimplex53, quadratureSimplex54, quadratureSimplex55, quadratureSimplex56, quadratureSimplex57, quadratureSimplex58, quadratureSimplex59, quadratureSimplex60, quadratureSimplex61, quadratureSimplex62, quadratureSimplex63]
/-- The list of simplices charged together as group 5 of the 8-atom cover, part 11. -/
def simplexGroup05 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex64, quadratureSimplex65, quadratureSimplex66, quadratureSimplex67, quadratureSimplex68, quadratureSimplex69, quadratureSimplex70, quadratureSimplex71, quadratureSimplex72, quadratureSimplex73, quadratureSimplex74, quadratureSimplex75, quadratureSimplex76, quadratureSimplex77, quadratureSimplex78, quadratureSimplex79]
/-- The list of simplices charged together as group 6 of the 8-atom cover, part 11. -/
def simplexGroup06 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex80, quadratureSimplex81]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 90 in the 8-atom cover, part 11. -/
def certificate90 : CubeRootPolytopeSimplexCertificate 7 :=
  ⟨rowAt 90, [.subset 73, .subset 43, .subset 71, .subset 31, .subset 30, .subset 39, .gapLower 1, .subset 44, .gapLower 6, .subset 48, .gapLower 0],
    (simplexGroup02 ++
      simplexGroup03 ++
      simplexGroup04 ++
      simplexGroup05 ++
      simplexGroup06),
    .split ![69, 69, 269, 69, -131, 69, 69, -131]
      (.split coordinateRow155
        (.split coordinateRow156
          (.split coordinateRow157
            (.split coordinateRow158
              (.split coordinateRow159
                (coverLeaf16)
                (coverLeaf17))
              (.split coordinateRow160
                (coverLeaf18)
                (coverLeaf19)))
            (.split coordinateRow159
              (.split coordinateRow160
                (coverLeaf20)
                (coverLeaf21))
              (.split coordinateRow158
                (coverLeaf22)
                (coverLeaf23))))
          (.split coordinateRow160
            (.split coordinateRow159
              (.split coordinateRow161
                (coverLeaf24)
                (.split coordinateRow151
                  (coverLeaf25)
                  (coverLeaf26)))
              (.split coordinateRow161
                (coverLeaf27)
                (.split coordinateRow151
                  (coverLeaf28)
                  (coverLeaf29))))
            (.split coordinateRow161
              (.split coordinateRow158
                (coverLeaf30)
                (coverLeaf31))
              (.split coordinateRow151
                (coverLeaf32)
                (coverLeaf33)))))
        (.split coordinateRow161
          (.split coordinateRow158
            (.split coordinateRow157
              (.split coordinateRow159
                (coverLeaf34)
                (coverLeaf35))
              (.split coordinateRow162
                (coverLeaf36)
                (coverLeaf37)))
            (.split coordinateRow159
              (.split coordinateRow157
                (coverLeaf38)
                (coverLeaf39))
              (.split coordinateRow162
                (coverLeaf40)
                (coverLeaf41))))
          (.split coordinateRow156
            (.split coordinateRow162
              (.split coordinateRow159
                (coverLeaf42)
                (coverLeaf43))
              (.split coordinateRow157
                (coverLeaf44)
                (coverLeaf45)))
            (.split coordinateRow151
              (.split coordinateRow159
                (coverLeaf46)
                (.split coordinateRow162
                  (coverLeaf47)
                  (coverLeaf48)))
              (.split coordinateRow159
                (coverLeaf49)
                (.split coordinateRow162
                  (coverLeaf50)
                  (coverLeaf51)))))))
      (.split coordinateRow162
        (.split coordinateRow155
          (.split coordinateRow161
            (.split coordinateRow156
              (.split coordinateRow157
                (coverLeaf52)
                (coverLeaf53))
              (coverLeaf54))
            (.split coordinateRow158
              (.split coordinateRow163
                (coverLeaf55)
                (coverLeaf56))
              (coverLeaf57)))
          (.split coordinateRow158
            (.split coordinateRow164
              (coverLeaf58)
              (.split coordinateRow163
                (coverLeaf59)
                (coverLeaf60)))
            (.split coordinateRow157
              (.split coordinateRow161
                (coverLeaf61)
                (coverLeaf62))
              (coverLeaf63))))
        (.split ![-69, 131, -69, -69, 331, -69, -269, 131]
          (.split coordinateRow165
            (.split coordinateRow157
              (coverLeaf64)
              (.split coordinateRow161
                (coverLeaf65)
                (coverLeaf66)))
            (.split coordinateRow166
              (.split ![69, 69, -131, 69, -331, 69, 269, -131]
                (coverLeaf67)
                (.split ![7, 407, 7, 7, -393, 207, 207, -193]
                  (coverLeaf68)
                  (coverLeaf69)))
              (.split ![-131, 469, 69, -131, 269, 69, -331, 69]
                (.split ![131, -269, -269, 131, -269, -69, 331, -69]
                  (coverLeaf70)
                  (coverLeaf71))
                (coverLeaf72))))
          (.split coordinateRow165
            (.split coordinateRow164
              (coverLeaf73)
              (.split coordinateRow163
                (coverLeaf74)
                (coverLeaf75)))
            (.split coordinateRow166
              (.split coordinateRow164
                (coverLeaf76)
                (.split coordinateRow163
                  (coverLeaf77)
                  (coverLeaf78)))
              (.split coordinateRow164
                (coverLeaf79)
                (.split coordinateRow163
                  (coverLeaf80)
                  (coverLeaf81)))))))⟩
/-- The list of simplices charged together as group 7 of the 8-atom cover, part 11. -/
def simplexGroup07 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex82, quadratureSimplex83, quadratureSimplex84, quadratureSimplex85, quadratureSimplex86]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 91 in the 8-atom cover, part 11. -/
def certificate91 : CubeRootPolytopeSimplexCertificate 7 :=
  ⟨rowAt 91, [.gapLower 3, .subset 31, .subset 30, .gapLower 6, .subset 72, .subset 71, .subset 41, .gapLower 1, .gapLower 0],
    (simplexGroup07),
    .split ![131, 131, 131, 331, -69, -69, 131, -269]
      (.split ![-131, -131, -131, -331, 69, 69, 69, 69]
        (coverLeaf82)
        (coverLeaf83))
      (.split ![1, 1, 1, 1, 0, 0, 0, -1]
        (coverLeaf84)
        (.split ![69, 69, 69, 269, 69, 69, -131, -131]
          (coverLeaf85)
          (coverLeaf86)))⟩

end LeanGoldbach.CubeRootEightPolytopePart11
