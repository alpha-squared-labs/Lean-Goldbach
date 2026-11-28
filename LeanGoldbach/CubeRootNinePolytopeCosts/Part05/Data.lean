/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part05.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart05

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 102 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex102 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow47, coordinateRow63, coordinateRow30, coordinateRow18, coordinateRow108, coordinateRow102],
       ![coordinateRow122, coordinateRow10, coordinateRow128, coordinateRow129, coordinateRow104, coordinateRow66, coordinateRow109, coordinateRow110, coordinateRow111], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 103 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex103 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow47, coordinateRow63, coordinateRow30, coordinateRow26, coordinateRow8, coordinateRow102],
       ![coordinateRow122, coordinateRow10, coordinateRow128, coordinateRow129, coordinateRow104, coordinateRow112, coordinateRow113, coordinateRow29, coordinateRow107], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 104 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex104 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow47, coordinateRow63, coordinateRow68, coordinateRow26, coordinateRow8, coordinateRow102],
       ![coordinateRow122, coordinateRow10, coordinateRow128, coordinateRow129, coordinateRow114, coordinateRow115, coordinateRow50, coordinateRow29, coordinateRow107], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 105 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex105 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow47, coordinateRow53, coordinateRow68, coordinateRow26, coordinateRow8, coordinateRow102],
       ![coordinateRow122, coordinateRow10, coordinateRow128, coordinateRow54, coordinateRow117, coordinateRow90, coordinateRow50, coordinateRow29, coordinateRow107], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 106 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex106 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow87, coordinateRow47, coordinateRow63, coordinateRow30, coordinateRow18, coordinateRow8, coordinateRow102],
       ![coordinateRow122, coordinateRow130, coordinateRow131, coordinateRow61, coordinateRow104, coordinateRow66, coordinateRow105, coordinateRow106, coordinateRow107], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 107 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex107 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow87, coordinateRow47, coordinateRow63, coordinateRow30, coordinateRow18, coordinateRow108, coordinateRow102],
       ![coordinateRow122, coordinateRow130, coordinateRow131, coordinateRow61, coordinateRow104, coordinateRow66, coordinateRow109, coordinateRow110, coordinateRow111], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 108 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex108 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow87, coordinateRow47, coordinateRow63, coordinateRow30, coordinateRow26, coordinateRow8, coordinateRow102],
       ![coordinateRow122, coordinateRow130, coordinateRow131, coordinateRow61, coordinateRow104, coordinateRow112, coordinateRow113, coordinateRow29, coordinateRow107], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 109 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex109 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow87, coordinateRow47, coordinateRow63, coordinateRow68, coordinateRow26, coordinateRow8, coordinateRow102],
       ![coordinateRow122, coordinateRow130, coordinateRow131, coordinateRow61, coordinateRow114, coordinateRow115, coordinateRow50, coordinateRow29, coordinateRow107], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 110 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex110 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow87, coordinateRow47, coordinateRow53, coordinateRow68, coordinateRow26, coordinateRow8, coordinateRow102],
       ![coordinateRow122, coordinateRow130, coordinateRow131, coordinateRow116, coordinateRow117, coordinateRow90, coordinateRow50, coordinateRow29, coordinateRow107], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 111 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex111 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow87, coordinateRow93, coordinateRow53, coordinateRow68, coordinateRow26, coordinateRow8, coordinateRow102],
       ![coordinateRow122, coordinateRow130, coordinateRow40, coordinateRow118, coordinateRow76, coordinateRow90, coordinateRow50, coordinateRow29, coordinateRow107], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 5, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(1, 600)], [(10, (mkRat 1100 3))], [(7, (mkRat 1100 3))], [(9, 300)], [(16, (mkRat 17 6))], [(17, (mkRat 5 2))], [(13, (mkRat 950 3))], [(14, (mkRat 7 2))], [(0, (mkRat 2000 3))]]
/-- At leaf 1 of the 9-atom cover, part 5, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(1, 600)], [(10, (mkRat 1100 3))], [(7, (mkRat 1100 3))], [(9, 300)], [(6, (mkRat 1700 3))], [(17, (mkRat 23 12))], [(3, (mkRat 950 3))], [(14, (mkRat 7 2))], [(0, (mkRat 2000 3))]]
/-- At leaf 2 of the 9-atom cover, part 5, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(1, 600)], [(10, (mkRat 1100 3))], [(7, (mkRat 1100 3))], [(15, (mkRat 3 2))], [(16, (mkRat 7 6))], [(6, 500)], [(13, (mkRat 950 3))], [(14, (mkRat 7 2))], [(0, (mkRat 2000 3))]]
/-- At leaf 3 of the 9-atom cover, part 5, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(1, 600)], [(10, (mkRat 1100 3))], [(16, (mkRat 1100 3))], [(15, (mkRat 3 2))], [(9, (mkRat 700 3))], [(6, 500)], [(13, (mkRat 950 3))], [(14, (mkRat 7 2))], [(0, (mkRat 2000 3))]]
/-- At leaf 4 of the 9-atom cover, part 5, these witnesses imply membership in simplex 45 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 45 ![[(1, 600)], [(17, (mkRat 1100 3))], [(16, 300)], [(7, 300)], [(9, (mkRat 700 3))], [(6, 500)], [(13, (mkRat 950 3))], [(14, (mkRat 7 2))], [(0, (mkRat 2000 3))]]
/-- At leaf 5 of the 9-atom cover, part 5, these witnesses imply membership in simplex 63 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 63 ![[(4, 300)], [(17, (mkRat 700 3))], [(10, 300)], [(7, 300)], [(9, (mkRat 700 3))], [(6, 500)], [(13, (mkRat 950 3))], [(14, (mkRat 7 2))], [(0, (mkRat 2000 3))]]
/-- At leaf 6 of the 9-atom cover, part 5, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(1, 600)], [(10, (mkRat 1100 3))], [(7, (mkRat 1100 3))], [(9, 300)], [(15, (mkRat 17 6))], [(16, (mkRat 5 2))], [(12, (mkRat 19 6))], [(14, 3)], [(2, (mkRat 1000 3))]]
/-- At leaf 7 of the 9-atom cover, part 5, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(1, 600)], [(10, (mkRat 1100 3))], [(7, (mkRat 1100 3))], [(9, 300)], [(6, (mkRat 1700 3))], [(16, (mkRat 23 12))], [(17, (mkRat 19 12))], [(14, 3)], [(2, (mkRat 1000 3))]]
/-- At leaf 8 of the 9-atom cover, part 5, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(1, 600)], [(10, (mkRat 1100 3))], [(7, (mkRat 1100 3))], [(9, 300)], [(6, (mkRat 1700 3))], [(12, (mkRat 23 6))], [(17, (mkRat 11 6))], [(3, 300)], [(2, (mkRat 1000 3))]]
/-- At leaf 9 of the 9-atom cover, part 5, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(1, 600)], [(10, (mkRat 1100 3))], [(7, (mkRat 1100 3))], [(17, (mkRat 3 2))], [(15, (mkRat 7 6))], [(6, 500)], [(12, (mkRat 19 6))], [(14, 3)], [(2, (mkRat 1000 3))]]
/-- At leaf 10 of the 9-atom cover, part 5, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(1, 600)], [(10, (mkRat 1100 3))], [(16, (mkRat 1100 3))], [(17, (mkRat 3 2))], [(9, (mkRat 700 3))], [(6, 500)], [(12, (mkRat 19 6))], [(14, 3)], [(2, (mkRat 1000 3))]]
/-- At leaf 11 of the 9-atom cover, part 5, these witnesses imply membership in simplex 46 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 46 ![[(1, 600)], [(17, (mkRat 1100 3))], [(16, 300)], [(7, 300)], [(9, (mkRat 700 3))], [(6, 500)], [(12, (mkRat 19 6))], [(14, 3)], [(2, (mkRat 1000 3))]]
/-- At leaf 12 of the 9-atom cover, part 5, these witnesses imply membership in simplex 64 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 64 ![[(4, 300)], [(17, (mkRat 700 3))], [(10, 300)], [(7, 300)], [(9, (mkRat 700 3))], [(6, 500)], [(12, (mkRat 19 6))], [(14, 3)], [(2, (mkRat 1000 3))]]
/-- At leaf 13 of the 9-atom cover, part 5, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(1, 600)], [(10, (mkRat 1100 3))], [(7, (mkRat 1100 3))], [(9, 300)], [(16, (mkRat 17 6))], [(3, 500)], [(13, (mkRat 1600 3))], [(12, (mkRat 7 2))], [(0, (mkRat 2000 3))]]
/-- At leaf 14 of the 9-atom cover, part 5, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(1, 600)], [(10, (mkRat 1100 3))], [(7, (mkRat 1100 3))], [(15, (mkRat 3 2))], [(16, (mkRat 7 6))], [(17, 500)], [(13, (mkRat 1600 3))], [(12, (mkRat 7 2))], [(0, (mkRat 2000 3))]]
/-- At leaf 15 of the 9-atom cover, part 5, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(1, 600)], [(10, (mkRat 1100 3))], [(7, (mkRat 1100 3))], [(15, (mkRat 3 2))], [(3, (mkRat 700 3))], [(17, (mkRat 800 3))], [(6, (mkRat 1600 3))], [(12, (mkRat 7 2))], [(0, (mkRat 2000 3))]]
/-- At leaf 16 of the 9-atom cover, part 5, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(1, 600)], [(10, (mkRat 1100 3))], [(14, (mkRat 1100 3))], [(15, (mkRat 3 2))], [(9, (mkRat 700 3))], [(16, 500)], [(13, (mkRat 1600 3))], [(12, (mkRat 7 2))], [(0, (mkRat 2000 3))]]
/-- At leaf 17 of the 9-atom cover, part 5, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(1, 600)], [(10, (mkRat 1100 3))], [(14, (mkRat 1100 3))], [(15, (mkRat 3 2))], [(17, (mkRat 700 3))], [(16, (mkRat 800 3))], [(6, (mkRat 1600 3))], [(12, (mkRat 7 2))], [(0, (mkRat 2000 3))]]
/-- At leaf 18 of the 9-atom cover, part 5, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(1, 600)], [(10, (mkRat 1100 3))], [(14, (mkRat 1100 3))], [(3, 300)], [(17, (mkRat 1000 3))], [(9, (mkRat 800 3))], [(6, (mkRat 1600 3))], [(12, (mkRat 7 2))], [(0, (mkRat 2000 3))]]
/-- At leaf 19 of the 9-atom cover, part 5, these witnesses imply membership in simplex 47 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 47 ![[(1, 600)], [(17, (mkRat 1100 3))], [(14, 300)], [(7, 300)], [(9, (mkRat 700 3))], [(16, 500)], [(13, (mkRat 1600 3))], [(12, (mkRat 7 2))], [(0, (mkRat 2000 3))]]
/-- At leaf 20 of the 9-atom cover, part 5, these witnesses imply membership in simplex 65 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 65 ![[(4, 300)], [(17, (mkRat 700 3))], [(10, 300)], [(7, 300)], [(9, (mkRat 700 3))], [(16, 500)], [(13, (mkRat 1600 3))], [(12, (mkRat 7 2))], [(0, (mkRat 2000 3))]]
/-- At leaf 21 of the 9-atom cover, part 5, these witnesses imply membership in simplex 51 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 51 ![[(1, 600)], [(17, (mkRat 1100 3))], [(14, 300)], [(7, 300)], [(15, (mkRat 700 3))], [(16, (mkRat 800 3))], [(6, (mkRat 1600 3))], [(12, (mkRat 7 2))], [(0, (mkRat 2000 3))]]
/-- At leaf 22 of the 9-atom cover, part 5, these witnesses imply membership in simplex 69 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 69 ![[(4, 300)], [(17, (mkRat 700 3))], [(10, 300)], [(7, 300)], [(15, (mkRat 700 3))], [(16, (mkRat 800 3))], [(6, (mkRat 1600 3))], [(12, (mkRat 7 2))], [(0, (mkRat 2000 3))]]
/-- At leaf 23 of the 9-atom cover, part 5, these witnesses imply membership in simplex 57 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 57 ![[(1, 600)], [(16, (mkRat 1100 3))], [(14, 300)], [(17, (mkRat 3 2))], [(15, (mkRat 1000 3))], [(9, (mkRat 800 3))], [(6, (mkRat 1600 3))], [(12, (mkRat 7 2))], [(0, (mkRat 2000 3))]]
/-- At leaf 24 of the 9-atom cover, part 5, these witnesses imply membership in simplex 60 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 60 ![[(1, 600)], [(16, (mkRat 1100 3))], [(3, 300)], [(17, (mkRat 5 3))], [(7, (mkRat 1000 3))], [(9, (mkRat 800 3))], [(6, (mkRat 1600 3))], [(12, (mkRat 7 2))], [(0, (mkRat 2000 3))]]
/-- At leaf 25 of the 9-atom cover, part 5, these witnesses imply membership in simplex 75 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 75 ![[(4, 300)], [(16, (mkRat 700 3))], [(10, 300)], [(17, (mkRat 3 2))], [(15, (mkRat 1000 3))], [(9, (mkRat 800 3))], [(6, (mkRat 1600 3))], [(12, (mkRat 7 2))], [(0, (mkRat 2000 3))]]
/-- At leaf 26 of the 9-atom cover, part 5, these witnesses imply membership in simplex 78 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 78 ![[(4, 300)], [(16, (mkRat 700 3))], [(18, (mkRat 3 2))], [(17, (mkRat 5 3))], [(7, (mkRat 1000 3))], [(9, (mkRat 800 3))], [(6, (mkRat 1600 3))], [(12, (mkRat 7 2))], [(0, (mkRat 2000 3))]]
/-- At leaf 27 of the 9-atom cover, part 5, these witnesses imply membership in simplex 87 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 87 ![[(4, 300)], [(3, (mkRat 700 3))], [(18, (mkRat 4 3))], [(10, (mkRat 1000 3))], [(7, (mkRat 1000 3))], [(9, (mkRat 800 3))], [(6, (mkRat 1600 3))], [(12, (mkRat 7 2))], [(0, (mkRat 2000 3))]]
/-- At leaf 28 of the 9-atom cover, part 5, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(1, 600)], [(10, (mkRat 1100 3))], [(7, (mkRat 1100 3))], [(9, 300)], [(16, (mkRat 17 6))], [(3, 500)], [(13, (mkRat 8 3))], [(12, (mkRat 5 2))], [(5, (mkRat 2000 3))]]
/-- At leaf 29 of the 9-atom cover, part 5, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(1, 600)], [(10, (mkRat 1100 3))], [(7, (mkRat 1100 3))], [(15, (mkRat 3 2))], [(16, (mkRat 7 6))], [(17, 500)], [(13, (mkRat 8 3))], [(12, (mkRat 5 2))], [(5, (mkRat 2000 3))]]
/-- At leaf 30 of the 9-atom cover, part 5, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(1, 600)], [(10, (mkRat 1100 3))], [(7, (mkRat 1100 3))], [(15, (mkRat 3 2))], [(3, (mkRat 700 3))], [(17, (mkRat 800 3))], [(11, (mkRat 8 3))], [(12, (mkRat 5 2))], [(5, (mkRat 2000 3))]]
/-- At leaf 31 of the 9-atom cover, part 5, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(1, 600)], [(10, (mkRat 1100 3))], [(14, (mkRat 1100 3))], [(15, (mkRat 3 2))], [(9, (mkRat 700 3))], [(16, 500)], [(13, (mkRat 8 3))], [(12, (mkRat 5 2))], [(5, (mkRat 2000 3))]]
/-- At leaf 32 of the 9-atom cover, part 5, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(1, 600)], [(10, (mkRat 1100 3))], [(14, (mkRat 1100 3))], [(15, (mkRat 3 2))], [(17, (mkRat 700 3))], [(16, (mkRat 800 3))], [(11, (mkRat 8 3))], [(12, (mkRat 5 2))], [(5, (mkRat 2000 3))]]
/-- At leaf 33 of the 9-atom cover, part 5, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(1, 600)], [(10, (mkRat 1100 3))], [(14, (mkRat 1100 3))], [(3, 300)], [(17, (mkRat 1000 3))], [(9, (mkRat 800 3))], [(11, (mkRat 8 3))], [(12, (mkRat 5 2))], [(5, (mkRat 2000 3))]]
/-- At leaf 34 of the 9-atom cover, part 5, these witnesses imply membership in simplex 48 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 48 ![[(1, 600)], [(17, (mkRat 1100 3))], [(14, 300)], [(7, 300)], [(9, (mkRat 700 3))], [(16, 500)], [(13, (mkRat 8 3))], [(12, (mkRat 5 2))], [(5, (mkRat 2000 3))]]
/-- At leaf 35 of the 9-atom cover, part 5, these witnesses imply membership in simplex 66 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 66 ![[(4, 300)], [(17, (mkRat 700 3))], [(10, 300)], [(7, 300)], [(9, (mkRat 700 3))], [(16, 500)], [(13, (mkRat 8 3))], [(12, (mkRat 5 2))], [(5, (mkRat 2000 3))]]
/-- At leaf 36 of the 9-atom cover, part 5, these witnesses imply membership in simplex 52 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 52 ![[(1, 600)], [(17, (mkRat 1100 3))], [(14, 300)], [(7, 300)], [(15, (mkRat 700 3))], [(16, (mkRat 800 3))], [(11, (mkRat 8 3))], [(12, (mkRat 5 2))], [(5, (mkRat 2000 3))]]
/-- At leaf 37 of the 9-atom cover, part 5, these witnesses imply membership in simplex 70 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 70 ![[(4, 300)], [(17, (mkRat 700 3))], [(10, 300)], [(7, 300)], [(15, (mkRat 700 3))], [(16, (mkRat 800 3))], [(11, (mkRat 8 3))], [(12, (mkRat 5 2))], [(5, (mkRat 2000 3))]]
/-- At leaf 38 of the 9-atom cover, part 5, these witnesses imply membership in simplex 58 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 58 ![[(1, 600)], [(16, (mkRat 1100 3))], [(14, 300)], [(17, (mkRat 3 2))], [(15, (mkRat 1000 3))], [(9, (mkRat 800 3))], [(11, (mkRat 8 3))], [(12, (mkRat 5 2))], [(5, (mkRat 2000 3))]]
/-- At leaf 39 of the 9-atom cover, part 5, these witnesses imply membership in simplex 61 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 61 ![[(1, 600)], [(16, (mkRat 1100 3))], [(3, 300)], [(17, (mkRat 5 3))], [(7, (mkRat 1000 3))], [(9, (mkRat 800 3))], [(11, (mkRat 8 3))], [(12, (mkRat 5 2))], [(5, (mkRat 2000 3))]]
/-- At leaf 40 of the 9-atom cover, part 5, these witnesses imply membership in simplex 76 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 76 ![[(4, 300)], [(16, (mkRat 700 3))], [(10, 300)], [(17, (mkRat 3 2))], [(15, (mkRat 1000 3))], [(9, (mkRat 800 3))], [(11, (mkRat 8 3))], [(12, (mkRat 5 2))], [(5, (mkRat 2000 3))]]
/-- At leaf 41 of the 9-atom cover, part 5, these witnesses imply membership in simplex 79 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 79 ![[(4, 300)], [(16, (mkRat 700 3))], [(18, (mkRat 3 2))], [(17, (mkRat 5 3))], [(7, (mkRat 1000 3))], [(9, (mkRat 800 3))], [(11, (mkRat 8 3))], [(12, (mkRat 5 2))], [(5, (mkRat 2000 3))]]
/-- At leaf 42 of the 9-atom cover, part 5, these witnesses imply membership in simplex 88 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 88 ![[(4, 300)], [(3, (mkRat 700 3))], [(18, (mkRat 4 3))], [(10, (mkRat 1000 3))], [(7, (mkRat 1000 3))], [(9, (mkRat 800 3))], [(11, (mkRat 8 3))], [(12, (mkRat 5 2))], [(5, (mkRat 2000 3))]]
/-- At leaf 43 of the 9-atom cover, part 5, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(1, 600)], [(10, (mkRat 1100 3))], [(7, (mkRat 1100 3))], [(9, 300)], [(15, (mkRat 17 6))], [(17, 500)], [(12, (mkRat 7 3))], [(14, 300)], [(2, (mkRat 1000 3))]]
/-- At leaf 44 of the 9-atom cover, part 5, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(1, 600)], [(10, (mkRat 1100 3))], [(7, (mkRat 1100 3))], [(9, 300)], [(11, (mkRat 17 6))], [(17, (mkRat 1600 3))], [(16, (mkRat 7 3))], [(14, 300)], [(2, (mkRat 1000 3))]]
/-- At leaf 45 of the 9-atom cover, part 5, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(1, 600)], [(10, (mkRat 1100 3))], [(7, (mkRat 1100 3))], [(9, 300)], [(11, (mkRat 17 6))], [(12, (mkRat 8 3))], [(16, (mkRat 11 6))], [(3, 300)], [(2, (mkRat 1000 3))]]
/-- At leaf 46 of the 9-atom cover, part 5, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(1, 600)], [(10, (mkRat 1100 3))], [(7, (mkRat 1100 3))], [(17, (mkRat 3 2))], [(15, (mkRat 7 6))], [(11, (mkRat 5 2))], [(12, (mkRat 7 3))], [(14, 300)], [(2, (mkRat 1000 3))]]
/-- At leaf 47 of the 9-atom cover, part 5, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(1, 600)], [(10, (mkRat 1100 3))], [(16, (mkRat 1100 3))], [(17, (mkRat 3 2))], [(9, (mkRat 700 3))], [(11, (mkRat 5 2))], [(12, (mkRat 7 3))], [(14, 300)], [(2, (mkRat 1000 3))]]
/-- At leaf 48 of the 9-atom cover, part 5, these witnesses imply membership in simplex 49 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 49 ![[(1, 600)], [(17, (mkRat 1100 3))], [(16, 300)], [(7, 300)], [(9, (mkRat 700 3))], [(11, (mkRat 5 2))], [(12, (mkRat 7 3))], [(14, 300)], [(2, (mkRat 1000 3))]]
/-- At leaf 49 of the 9-atom cover, part 5, these witnesses imply membership in simplex 67 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 67 ![[(4, 300)], [(17, (mkRat 700 3))], [(10, 300)], [(7, 300)], [(9, (mkRat 700 3))], [(11, (mkRat 5 2))], [(12, (mkRat 7 3))], [(14, 300)], [(2, (mkRat 1000 3))]]
/-- At leaf 50 of the 9-atom cover, part 5, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(1, 600)], [(10, (mkRat 1100 3))], [(7, (mkRat 1100 3))], [(9, 300)], [(16, (mkRat 17 6))], [(17, 500)], [(13, (mkRat 7 3))], [(14, 500)], [(5, (mkRat 2000 3))]]
/-- At leaf 51 of the 9-atom cover, part 5, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(1, 600)], [(10, (mkRat 1100 3))], [(7, (mkRat 1100 3))], [(9, 300)], [(11, (mkRat 17 6))], [(17, (mkRat 1600 3))], [(3, (mkRat 1400 3))], [(14, 500)], [(5, (mkRat 2000 3))]]
/-- At leaf 52 of the 9-atom cover, part 5, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(1, 600)], [(10, (mkRat 1100 3))], [(7, (mkRat 1100 3))], [(15, (mkRat 3 2))], [(16, (mkRat 7 6))], [(11, (mkRat 5 2))], [(13, (mkRat 7 3))], [(14, 500)], [(5, (mkRat 2000 3))]]
/-- At leaf 53 of the 9-atom cover, part 5, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(1, 600)], [(10, (mkRat 1100 3))], [(16, (mkRat 1100 3))], [(15, (mkRat 3 2))], [(9, (mkRat 700 3))], [(11, (mkRat 5 2))], [(13, (mkRat 7 3))], [(14, 500)], [(5, (mkRat 2000 3))]]
/-- At leaf 54 of the 9-atom cover, part 5, these witnesses imply membership in simplex 50 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 50 ![[(1, 600)], [(17, (mkRat 1100 3))], [(16, 300)], [(7, 300)], [(9, (mkRat 700 3))], [(11, (mkRat 5 2))], [(13, (mkRat 7 3))], [(14, 500)], [(5, (mkRat 2000 3))]]
/-- At leaf 55 of the 9-atom cover, part 5, these witnesses imply membership in simplex 68 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 68 ![[(4, 300)], [(17, (mkRat 700 3))], [(10, 300)], [(7, 300)], [(9, (mkRat 700 3))], [(11, (mkRat 5 2))], [(13, (mkRat 7 3))], [(14, 500)], [(5, (mkRat 2000 3))]]
/-- At leaf 56 of the 9-atom cover, part 5, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(1, 600)], [(10, (mkRat 1100 3))], [(16, (mkRat 1100 3))], [(17, 300)], [(9, (mkRat 700 3))], [(11, (mkRat 4 3))], [(6, (mkRat 1400 3))], [(14, 300)], [(2, (mkRat 1000 3))]]
/-- At leaf 57 of the 9-atom cover, part 5, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(1, 600)], [(10, (mkRat 1100 3))], [(12, (mkRat 1100 3))], [(17, 300)], [(15, (mkRat 700 3))], [(11, (mkRat 4 3))], [(6, (mkRat 1400 3))], [(14, 300)], [(2, (mkRat 1000 3))]]
/-- At leaf 58 of the 9-atom cover, part 5, these witnesses imply membership in simplex 53 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 53 ![[(1, 600)], [(17, (mkRat 1100 3))], [(16, 300)], [(12, 300)], [(9, (mkRat 700 3))], [(11, (mkRat 4 3))], [(6, (mkRat 1400 3))], [(14, 300)], [(2, (mkRat 1000 3))]]
/-- At leaf 59 of the 9-atom cover, part 5, these witnesses imply membership in simplex 71 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 71 ![[(4, 300)], [(17, (mkRat 700 3))], [(10, 300)], [(12, 300)], [(9, (mkRat 700 3))], [(11, (mkRat 4 3))], [(6, (mkRat 1400 3))], [(14, 300)], [(2, (mkRat 1000 3))]]
/-- At leaf 60 of the 9-atom cover, part 5, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(1, 600)], [(10, (mkRat 1100 3))], [(12, (mkRat 1100 3))], [(9, 300)], [(11, (mkRat 5 3))], [(16, (mkRat 8 3))], [(17, (mkRat 7 3))], [(14, 300)], [(2, (mkRat 1000 3))]]
/-- At leaf 61 of the 9-atom cover, part 5, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(1, 600)], [(10, (mkRat 1100 3))], [(12, (mkRat 1100 3))], [(9, 300)], [(11, (mkRat 5 3))], [(6, (mkRat 1600 3))], [(17, (mkRat 11 6))], [(3, 300)], [(2, (mkRat 1000 3))]]
/-- At leaf 62 of the 9-atom cover, part 5, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(1, 600)], [(10, (mkRat 1100 3))], [(12, (mkRat 1100 3))], [(9, 300)], [(15, (mkRat 1000 3))], [(16, (mkRat 4 3))], [(6, (mkRat 1400 3))], [(14, 300)], [(2, (mkRat 1000 3))]]
/-- At leaf 63 of the 9-atom cover, part 5, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(1, 600)], [(10, (mkRat 1100 3))], [(16, (mkRat 1100 3))], [(15, 300)], [(9, (mkRat 700 3))], [(11, (mkRat 4 3))], [(13, (mkRat 1400 3))], [(14, 500)], [(5, (mkRat 2000 3))]]
/-- At leaf 64 of the 9-atom cover, part 5, these witnesses imply membership in simplex 54 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 54 ![[(1, 600)], [(17, (mkRat 1100 3))], [(16, 300)], [(12, 300)], [(9, (mkRat 700 3))], [(11, (mkRat 4 3))], [(13, (mkRat 1400 3))], [(14, 500)], [(5, (mkRat 2000 3))]]
/-- At leaf 65 of the 9-atom cover, part 5, these witnesses imply membership in simplex 72 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 72 ![[(4, 300)], [(17, (mkRat 700 3))], [(10, 300)], [(12, 300)], [(9, (mkRat 700 3))], [(11, (mkRat 4 3))], [(13, (mkRat 1400 3))], [(14, 500)], [(5, (mkRat 2000 3))]]
/-- At leaf 66 of the 9-atom cover, part 5, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(1, 600)], [(10, (mkRat 1100 3))], [(12, (mkRat 1100 3))], [(9, 300)], [(11, (mkRat 5 3))], [(16, (mkRat 8 3))], [(3, (mkRat 1400 3))], [(14, 500)], [(5, (mkRat 2000 3))]]
/-- At leaf 67 of the 9-atom cover, part 5, these witnesses imply membership in simplex 42 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 42 ![[(1, 600)], [(10, (mkRat 1100 3))], [(12, (mkRat 1100 3))], [(15, 300)], [(17, (mkRat 700 3))], [(11, (mkRat 4 3))], [(13, (mkRat 1400 3))], [(14, 500)], [(5, (mkRat 2000 3))]]
/-- At leaf 68 of the 9-atom cover, part 5, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(1, 600)], [(10, (mkRat 1100 3))], [(12, (mkRat 1100 3))], [(9, 300)], [(17, (mkRat 1000 3))], [(16, (mkRat 4 3))], [(13, (mkRat 1400 3))], [(14, 500)], [(5, (mkRat 2000 3))]]
/-- At leaf 69 of the 9-atom cover, part 5, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(1, 600)], [(10, (mkRat 1100 3))], [(14, (mkRat 1100 3))], [(16, 300)], [(17, (mkRat 7 6))], [(15, (mkRat 4 3))], [(11, (mkRat 3 2))], [(6, 500)], [(5, (mkRat 2000 3))]]
/-- At leaf 70 of the 9-atom cover, part 5, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(1, 600)], [(10, (mkRat 1100 3))], [(14, (mkRat 1100 3))], [(3, 300)], [(17, (mkRat 5 3))], [(9, (mkRat 800 3))], [(11, (mkRat 3 2))], [(6, 500)], [(5, (mkRat 2000 3))]]
/-- At leaf 71 of the 9-atom cover, part 5, these witnesses imply membership in simplex 44 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 44 ![[(1, 600)], [(10, (mkRat 1100 3))], [(12, (mkRat 1100 3))], [(16, 300)], [(3, (mkRat 700 3))], [(15, (mkRat 4 3))], [(11, (mkRat 3 2))], [(6, 500)], [(5, (mkRat 2000 3))]]
/-- At leaf 72 of the 9-atom cover, part 5, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(1, 600)], [(10, (mkRat 1100 3))], [(14, (mkRat 1100 3))], [(17, 300)], [(9, (mkRat 700 3))], [(15, (mkRat 4 3))], [(13, 300)], [(6, 500)], [(5, (mkRat 2000 3))]]
/-- At leaf 73 of the 9-atom cover, part 5, these witnesses imply membership in simplex 43 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 43 ![[(1, 600)], [(10, (mkRat 1100 3))], [(12, (mkRat 1100 3))], [(17, 300)], [(16, (mkRat 700 3))], [(15, (mkRat 4 3))], [(13, 300)], [(6, 500)], [(5, (mkRat 2000 3))]]
/-- At leaf 74 of the 9-atom cover, part 5, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(1, 600)], [(10, (mkRat 1100 3))], [(12, (mkRat 1100 3))], [(9, 300)], [(16, (mkRat 1000 3))], [(3, (mkRat 800 3))], [(13, 300)], [(6, 500)], [(5, (mkRat 2000 3))]]
/-- At leaf 75 of the 9-atom cover, part 5, these witnesses imply membership in simplex 56 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 56 ![[(1, 600)], [(17, (mkRat 1100 3))], [(14, 300)], [(12, 300)], [(15, (mkRat 7 6))], [(16, (mkRat 4 3))], [(11, (mkRat 3 2))], [(6, 500)], [(5, (mkRat 2000 3))]]
/-- At leaf 76 of the 9-atom cover, part 5, these witnesses imply membership in simplex 74 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 74 ![[(4, 300)], [(17, (mkRat 700 3))], [(10, 300)], [(12, 300)], [(15, (mkRat 7 6))], [(16, (mkRat 4 3))], [(11, (mkRat 3 2))], [(6, 500)], [(5, (mkRat 2000 3))]]
/-- At leaf 77 of the 9-atom cover, part 5, these witnesses imply membership in simplex 55 from the active inequalities. -/
noncomputable def coverLeaf77 : CubeRootPolytopeCutTree 8 :=
  .simplex 55 ![[(1, 600)], [(17, (mkRat 1100 3))], [(14, 300)], [(12, 300)], [(9, (mkRat 700 3))], [(16, (mkRat 4 3))], [(13, 300)], [(6, 500)], [(5, (mkRat 2000 3))]]
/-- At leaf 78 of the 9-atom cover, part 5, these witnesses imply membership in simplex 73 from the active inequalities. -/
noncomputable def coverLeaf78 : CubeRootPolytopeCutTree 8 :=
  .simplex 73 ![[(4, 300)], [(17, (mkRat 700 3))], [(10, 300)], [(12, 300)], [(9, (mkRat 700 3))], [(16, (mkRat 4 3))], [(13, 300)], [(6, 500)], [(5, (mkRat 2000 3))]]
/-- At leaf 79 of the 9-atom cover, part 5, these witnesses imply membership in simplex 59 from the active inequalities. -/
noncomputable def coverLeaf79 : CubeRootPolytopeCutTree 8 :=
  .simplex 59 ![[(1, 600)], [(16, (mkRat 1100 3))], [(14, 300)], [(17, (mkRat 3 2))], [(15, (mkRat 5 3))], [(9, (mkRat 800 3))], [(11, (mkRat 3 2))], [(6, 500)], [(5, (mkRat 2000 3))]]
/-- At leaf 80 of the 9-atom cover, part 5, these witnesses imply membership in simplex 62 from the active inequalities. -/
noncomputable def coverLeaf80 : CubeRootPolytopeCutTree 8 :=
  .simplex 62 ![[(1, 600)], [(16, (mkRat 1100 3))], [(3, 300)], [(17, (mkRat 5 3))], [(12, (mkRat 1000 3))], [(9, (mkRat 800 3))], [(11, (mkRat 3 2))], [(6, 500)], [(5, (mkRat 2000 3))]]
/-- At leaf 81 of the 9-atom cover, part 5, these witnesses imply membership in simplex 77 from the active inequalities. -/
noncomputable def coverLeaf81 : CubeRootPolytopeCutTree 8 :=
  .simplex 77 ![[(4, 300)], [(16, (mkRat 700 3))], [(10, 300)], [(17, (mkRat 3 2))], [(15, (mkRat 5 3))], [(9, (mkRat 800 3))], [(11, (mkRat 3 2))], [(6, 500)], [(5, (mkRat 2000 3))]]
/-- At leaf 82 of the 9-atom cover, part 5, these witnesses imply membership in simplex 80 from the active inequalities. -/
noncomputable def coverLeaf82 : CubeRootPolytopeCutTree 8 :=
  .simplex 80 ![[(4, 300)], [(16, (mkRat 700 3))], [(18, (mkRat 3 2))], [(17, (mkRat 5 3))], [(12, (mkRat 1000 3))], [(9, (mkRat 800 3))], [(11, (mkRat 3 2))], [(6, 500)], [(5, (mkRat 2000 3))]]
/-- At leaf 83 of the 9-atom cover, part 5, these witnesses imply membership in simplex 89 from the active inequalities. -/
noncomputable def coverLeaf83 : CubeRootPolytopeCutTree 8 :=
  .simplex 89 ![[(4, 300)], [(3, (mkRat 700 3))], [(18, (mkRat 4 3))], [(10, (mkRat 1000 3))], [(12, (mkRat 1000 3))], [(9, (mkRat 800 3))], [(11, (mkRat 3 2))], [(6, 500)], [(5, (mkRat 2000 3))]]
/-- At leaf 84 of the 9-atom cover, part 5, these witnesses imply membership in simplex 91 from the active inequalities. -/
noncomputable def coverLeaf84 : CubeRootPolytopeCutTree 8 :=
  .simplex 91 ![[(8, 600)], [(10, (mkRat 1100 3))], [(9, 300)], [(7, (mkRat 1000 3))], [(16, (mkRat 8 3))], [(17, (mkRat 7 3))], [(13, 300)], [(14, (mkRat 1000 3))], [(12, 500)]]
/-- At leaf 85 of the 9-atom cover, part 5, these witnesses imply membership in simplex 94 from the active inequalities. -/
noncomputable def coverLeaf85 : CubeRootPolytopeCutTree 8 :=
  .simplex 94 ![[(8, 600)], [(10, (mkRat 1100 3))], [(9, 300)], [(7, (mkRat 1000 3))], [(6, (mkRat 1600 3))], [(17, (mkRat 11 6))], [(3, 300)], [(14, (mkRat 1000 3))], [(12, 500)]]
/-- At leaf 86 of the 9-atom cover, part 5, these witnesses imply membership in simplex 97 from the active inequalities. -/
noncomputable def coverLeaf86 : CubeRootPolytopeCutTree 8 :=
  .simplex 97 ![[(8, 600)], [(10, (mkRat 1100 3))], [(9, 300)], [(15, (mkRat 1000 3))], [(16, (mkRat 4 3))], [(6, (mkRat 1400 3))], [(13, 300)], [(14, (mkRat 1000 3))], [(12, 500)]]
/-- At leaf 87 of the 9-atom cover, part 5, these witnesses imply membership in simplex 81 from the active inequalities. -/
noncomputable def coverLeaf87 : CubeRootPolytopeCutTree 8 :=
  .simplex 81 ![[(4, 300)], [(16, (mkRat 700 3))], [(10, 300)], [(9, (mkRat 700 3))], [(7, (mkRat 800 3))], [(6, (mkRat 1400 3))], [(13, 300)], [(14, (mkRat 1000 3))], [(12, 500)]]
/-- At leaf 88 of the 9-atom cover, part 5, these witnesses imply membership in simplex 101 from the active inequalities. -/
noncomputable def coverLeaf88 : CubeRootPolytopeCutTree 8 :=
  .simplex 101 ![[(8, 600)], [(10, (mkRat 1100 3))], [(17, 300)], [(15, (mkRat 700 3))], [(7, (mkRat 800 3))], [(6, (mkRat 1400 3))], [(13, 300)], [(14, (mkRat 1000 3))], [(12, 500)]]
/-- At leaf 89 of the 9-atom cover, part 5, these witnesses imply membership in simplex 106 from the active inequalities. -/
noncomputable def coverLeaf89 : CubeRootPolytopeCutTree 8 :=
  .simplex 106 ![[(8, 600)], [(16, (mkRat 1100 3))], [(17, 300)], [(9, (mkRat 700 3))], [(7, (mkRat 800 3))], [(6, (mkRat 1400 3))], [(13, 300)], [(14, (mkRat 1000 3))], [(12, 500)]]
/-- At leaf 90 of the 9-atom cover, part 5, these witnesses imply membership in simplex 92 from the active inequalities. -/
noncomputable def coverLeaf90 : CubeRootPolytopeCutTree 8 :=
  .simplex 92 ![[(8, 600)], [(10, (mkRat 1100 3))], [(9, 300)], [(7, (mkRat 1000 3))], [(15, (mkRat 8 3))], [(16, (mkRat 7 3))], [(5, 600)], [(14, (mkRat 650 3))], [(2, 250)]]
/-- At leaf 91 of the 9-atom cover, part 5, these witnesses imply membership in simplex 95 from the active inequalities. -/
noncomputable def coverLeaf91 : CubeRootPolytopeCutTree 8 :=
  .simplex 95 ![[(8, 600)], [(10, (mkRat 1100 3))], [(9, 300)], [(7, (mkRat 1000 3))], [(6, (mkRat 1600 3))], [(16, (mkRat 11 6))], [(17, (mkRat 3 2))], [(14, (mkRat 650 3))], [(2, 250)]]
/-- At leaf 92 of the 9-atom cover, part 5, these witnesses imply membership in simplex 96 from the active inequalities. -/
noncomputable def coverLeaf92 : CubeRootPolytopeCutTree 8 :=
  .simplex 96 ![[(8, 600)], [(10, (mkRat 1100 3))], [(9, 300)], [(7, (mkRat 1000 3))], [(6, (mkRat 1600 3))], [(5, (mkRat 2200 3))], [(17, (mkRat 17 12))], [(3, (mkRat 650 3))], [(2, 250)]]
/-- At leaf 93 of the 9-atom cover, part 5, these witnesses imply membership in simplex 98 from the active inequalities. -/
noncomputable def coverLeaf93 : CubeRootPolytopeCutTree 8 :=
  .simplex 98 ![[(8, 600)], [(10, (mkRat 1100 3))], [(9, 300)], [(17, (mkRat 1000 3))], [(15, (mkRat 4 3))], [(6, (mkRat 1400 3))], [(5, 600)], [(14, (mkRat 650 3))], [(2, 250)]]
/-- At leaf 94 of the 9-atom cover, part 5, these witnesses imply membership in simplex 102 from the active inequalities. -/
noncomputable def coverLeaf94 : CubeRootPolytopeCutTree 8 :=
  .simplex 102 ![[(8, 600)], [(10, (mkRat 1100 3))], [(16, 300)], [(17, (mkRat 700 3))], [(7, (mkRat 800 3))], [(6, (mkRat 1400 3))], [(5, 600)], [(14, (mkRat 650 3))], [(2, 250)]]
/-- At leaf 95 of the 9-atom cover, part 5, these witnesses imply membership in simplex 82 from the active inequalities. -/
noncomputable def coverLeaf95 : CubeRootPolytopeCutTree 8 :=
  .simplex 82 ![[(4, 300)], [(17, (mkRat 700 3))], [(10, 300)], [(9, (mkRat 700 3))], [(7, (mkRat 800 3))], [(6, (mkRat 1400 3))], [(5, 600)], [(14, (mkRat 650 3))], [(2, 250)]]
/-- At leaf 96 of the 9-atom cover, part 5, these witnesses imply membership in simplex 107 from the active inequalities. -/
noncomputable def coverLeaf96 : CubeRootPolytopeCutTree 8 :=
  .simplex 107 ![[(8, 600)], [(17, (mkRat 1100 3))], [(16, 300)], [(9, (mkRat 700 3))], [(7, (mkRat 800 3))], [(6, (mkRat 1400 3))], [(5, 600)], [(14, (mkRat 650 3))], [(2, 250)]]
/-- At leaf 97 of the 9-atom cover, part 5, these witnesses imply membership in simplex 93 from the active inequalities. -/
noncomputable def coverLeaf97 : CubeRootPolytopeCutTree 8 :=
  .simplex 93 ![[(8, 600)], [(10, (mkRat 1100 3))], [(9, 300)], [(7, (mkRat 1000 3))], [(17, (mkRat 8 3))], [(3, (mkRat 1400 3))], [(13, 500)], [(5, (mkRat 2000 3))], [(12, 500)]]
/-- At leaf 98 of the 9-atom cover, part 5, these witnesses imply membership in simplex 99 from the active inequalities. -/
noncomputable def coverLeaf98 : CubeRootPolytopeCutTree 8 :=
  .simplex 99 ![[(8, 600)], [(10, (mkRat 1100 3))], [(9, 300)], [(16, (mkRat 1000 3))], [(17, (mkRat 4 3))], [(15, (mkRat 1400 3))], [(13, 500)], [(5, (mkRat 2000 3))], [(12, 500)]]
/-- At leaf 99 of the 9-atom cover, part 5, these witnesses imply membership in simplex 83 from the active inequalities. -/
noncomputable def coverLeaf99 : CubeRootPolytopeCutTree 8 :=
  .simplex 83 ![[(4, 300)], [(17, (mkRat 700 3))], [(10, 300)], [(9, (mkRat 700 3))], [(7, (mkRat 800 3))], [(15, (mkRat 1400 3))], [(13, 500)], [(5, (mkRat 2000 3))], [(12, 500)]]
/-- At leaf 100 of the 9-atom cover, part 5, these witnesses imply membership in simplex 103 from the active inequalities. -/
noncomputable def coverLeaf100 : CubeRootPolytopeCutTree 8 :=
  .simplex 103 ![[(8, 600)], [(10, (mkRat 1100 3))], [(18, 300)], [(16, (mkRat 700 3))], [(7, (mkRat 800 3))], [(15, (mkRat 1400 3))], [(13, 500)], [(5, (mkRat 2000 3))], [(12, 500)]]
/-- At leaf 101 of the 9-atom cover, part 5, these witnesses imply membership in simplex 108 from the active inequalities. -/
noncomputable def coverLeaf101 : CubeRootPolytopeCutTree 8 :=
  .simplex 108 ![[(8, 600)], [(17, (mkRat 1100 3))], [(18, 300)], [(9, (mkRat 700 3))], [(7, (mkRat 800 3))], [(15, (mkRat 1400 3))], [(13, 500)], [(5, (mkRat 2000 3))], [(12, 500)]]
/-- At leaf 102 of the 9-atom cover, part 5, these witnesses imply membership in simplex 100 from the active inequalities. -/
noncomputable def coverLeaf102 : CubeRootPolytopeCutTree 8 :=
  .simplex 100 ![[(8, 600)], [(10, (mkRat 1100 3))], [(9, 300)], [(17, (mkRat 1000 3))], [(3, (mkRat 800 3))], [(15, 300)], [(6, 500)], [(5, (mkRat 2000 3))], [(12, 500)]]
/-- At leaf 103 of the 9-atom cover, part 5, these witnesses imply membership in simplex 104 from the active inequalities. -/
noncomputable def coverLeaf103 : CubeRootPolytopeCutTree 8 :=
  .simplex 104 ![[(8, 600)], [(10, (mkRat 1100 3))], [(16, 300)], [(17, (mkRat 700 3))], [(14, (mkRat 4 3))], [(15, 300)], [(6, 500)], [(5, (mkRat 2000 3))], [(12, 500)]]
/-- At leaf 104 of the 9-atom cover, part 5, these witnesses imply membership in simplex 84 from the active inequalities. -/
noncomputable def coverLeaf104 : CubeRootPolytopeCutTree 8 :=
  .simplex 84 ![[(4, 300)], [(17, (mkRat 700 3))], [(10, 300)], [(9, (mkRat 700 3))], [(14, (mkRat 4 3))], [(15, 300)], [(6, 500)], [(5, (mkRat 2000 3))], [(12, 500)]]
/-- At leaf 105 of the 9-atom cover, part 5, these witnesses imply membership in simplex 109 from the active inequalities. -/
noncomputable def coverLeaf105 : CubeRootPolytopeCutTree 8 :=
  .simplex 109 ![[(8, 600)], [(17, (mkRat 1100 3))], [(16, 300)], [(9, (mkRat 700 3))], [(14, (mkRat 4 3))], [(15, 300)], [(6, 500)], [(5, (mkRat 2000 3))], [(12, 500)]]
/-- At leaf 106 of the 9-atom cover, part 5, these witnesses imply membership in simplex 85 from the active inequalities. -/
noncomputable def coverLeaf106 : CubeRootPolytopeCutTree 8 :=
  .simplex 85 ![[(4, 300)], [(15, (mkRat 700 3))], [(10, 300)], [(16, (mkRat 7 6))], [(14, (mkRat 4 3))], [(7, 300)], [(6, 500)], [(5, (mkRat 2000 3))], [(12, 500)]]
/-- At leaf 107 of the 9-atom cover, part 5, these witnesses imply membership in simplex 86 from the active inequalities. -/
noncomputable def coverLeaf107 : CubeRootPolytopeCutTree 8 :=
  .simplex 86 ![[(4, 300)], [(15, (mkRat 700 3))], [(17, (mkRat 3 2))], [(16, (mkRat 5 3))], [(9, (mkRat 800 3))], [(7, 300)], [(6, 500)], [(5, (mkRat 2000 3))], [(12, 500)]]
/-- At leaf 108 of the 9-atom cover, part 5, these witnesses imply membership in simplex 90 from the active inequalities. -/
noncomputable def coverLeaf108 : CubeRootPolytopeCutTree 8 :=
  .simplex 90 ![[(4, 300)], [(3, (mkRat 700 3))], [(17, (mkRat 4 3))], [(10, (mkRat 1000 3))], [(9, (mkRat 800 3))], [(7, 300)], [(6, 500)], [(5, (mkRat 2000 3))], [(12, 500)]]
/-- At leaf 109 of the 9-atom cover, part 5, these witnesses imply membership in simplex 105 from the active inequalities. -/
noncomputable def coverLeaf109 : CubeRootPolytopeCutTree 8 :=
  .simplex 105 ![[(8, 600)], [(10, (mkRat 1100 3))], [(17, 300)], [(3, (mkRat 700 3))], [(14, (mkRat 4 3))], [(7, 300)], [(6, 500)], [(5, (mkRat 2000 3))], [(12, 500)]]
/-- At leaf 110 of the 9-atom cover, part 5, these witnesses imply membership in simplex 110 from the active inequalities. -/
noncomputable def coverLeaf110 : CubeRootPolytopeCutTree 8 :=
  .simplex 110 ![[(8, 600)], [(15, (mkRat 1100 3))], [(17, 300)], [(16, (mkRat 7 6))], [(14, (mkRat 4 3))], [(7, 300)], [(6, 500)], [(5, (mkRat 2000 3))], [(12, 500)]]
/-- At leaf 111 of the 9-atom cover, part 5, these witnesses imply membership in simplex 111 from the active inequalities. -/
noncomputable def coverLeaf111 : CubeRootPolytopeCutTree 8 :=
  .simplex 111 ![[(8, 600)], [(15, (mkRat 1100 3))], [(3, 300)], [(16, (mkRat 5 3))], [(9, (mkRat 800 3))], [(7, 300)], [(6, 500)], [(5, (mkRat 2000 3))], [(12, 500)]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 9-atom cover, part 5. -/
noncomputable def simplexGroup01 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15]
/-- The list of simplices charged together as group 2 of the 9-atom cover, part 5. -/
noncomputable def simplexGroup02 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20, quadratureSimplex21, quadratureSimplex22, quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27, quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31]
/-- The list of simplices charged together as group 3 of the 9-atom cover, part 5. -/
noncomputable def simplexGroup03 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36, quadratureSimplex37, quadratureSimplex38, quadratureSimplex39, quadratureSimplex40, quadratureSimplex41, quadratureSimplex42, quadratureSimplex43, quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47]
/-- The list of simplices charged together as group 4 of the 9-atom cover, part 5. -/
noncomputable def simplexGroup04 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex48, quadratureSimplex49, quadratureSimplex50, quadratureSimplex51, quadratureSimplex52, quadratureSimplex53, quadratureSimplex54, quadratureSimplex55, quadratureSimplex56, quadratureSimplex57, quadratureSimplex58, quadratureSimplex59, quadratureSimplex60, quadratureSimplex61, quadratureSimplex62, quadratureSimplex63]
/-- The list of simplices charged together as group 5 of the 9-atom cover, part 5. -/
noncomputable def simplexGroup05 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex64, quadratureSimplex65, quadratureSimplex66, quadratureSimplex67, quadratureSimplex68, quadratureSimplex69, quadratureSimplex70, quadratureSimplex71, quadratureSimplex72, quadratureSimplex73, quadratureSimplex74, quadratureSimplex75, quadratureSimplex76, quadratureSimplex77, quadratureSimplex78, quadratureSimplex79]
/-- The list of simplices charged together as group 6 of the 9-atom cover, part 5. -/
noncomputable def simplexGroup06 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex80, quadratureSimplex81, quadratureSimplex82, quadratureSimplex83, quadratureSimplex84, quadratureSimplex85, quadratureSimplex86, quadratureSimplex87, quadratureSimplex88, quadratureSimplex89, quadratureSimplex90, quadratureSimplex91, quadratureSimplex92, quadratureSimplex93, quadratureSimplex94, quadratureSimplex95]
/-- The list of simplices charged together as group 7 of the 9-atom cover, part 5. -/
noncomputable def simplexGroup07 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex96, quadratureSimplex97, quadratureSimplex98, quadratureSimplex99, quadratureSimplex100, quadratureSimplex101, quadratureSimplex102, quadratureSimplex103, quadratureSimplex104, quadratureSimplex105, quadratureSimplex106, quadratureSimplex107, quadratureSimplex108, quadratureSimplex109, quadratureSimplex110, quadratureSimplex111]
/-- Affine form for split 1 of table row 38 in the 9-atom cover, part 5, with opposite signs on the two branches. -/
noncomputable def certificate38Cut01 : CubeRootCellForm 8 :=
  ![331, 131, -69, -69, -69, 131, 131, -69, -69]
/-- Affine form for split 2 of table row 38 in the 9-atom cover, part 5, with opposite signs on the two branches. -/
noncomputable def certificate38Cut02 : CubeRootCellForm 8 :=
  ![131, 331, -69, -69, -69, 131, 131, -69, -69]
/-- Affine cut subtree 3 assigning points of row 38 to simplices in the 9-atom cover, part 5. -/
noncomputable def certificate38Cover03 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow132
          (.split ![131, 131, 131, -69, -69, 231, 31, -69, -69]
            (.split coordinateRow133
              (.split coordinateRow134
                (.split coordinateRow135
                  (coverLeaf0)
                  (coverLeaf1))
                (coverLeaf2))
              (.split coordinateRow136
                (coverLeaf3)
                (.split coordinateRow137
                  (coverLeaf4)
                  (coverLeaf5))))
            (.split coordinateRow134
              (.split coordinateRow135
                (coverLeaf6)
                (.split ![131, 131, 131, -269, -269, 331, 131, -69, -69]
                  (coverLeaf7)
                  (coverLeaf8)))
              (.split coordinateRow136
                (.split coordinateRow133
                  (coverLeaf9)
                  (coverLeaf10))
                (.split coordinateRow137
                  (coverLeaf11)
                  (coverLeaf12)))))
          (.split coordinateRow136
            (.split coordinateRow133
              (.split coordinateRow134
                (coverLeaf13)
                (.split coordinateRow138
                  (coverLeaf14)
                  (coverLeaf15)))
              (.split coordinateRow138
                (coverLeaf16)
                (.split coordinateRow139
                  (coverLeaf17)
                  (coverLeaf18))))
            (.split coordinateRow139
              (.split coordinateRow138
                (.split coordinateRow137
                  (coverLeaf19)
                  (coverLeaf20))
                (.split coordinateRow137
                  (coverLeaf21)
                  (coverLeaf22)))
              (.split coordinateRow137
                (.split coordinateRow140
                  (coverLeaf23)
                  (coverLeaf24))
                (.split coordinateRow140
                  (coverLeaf25)
                  (.split coordinateRow141
                    (coverLeaf26)
                    (coverLeaf27))))))
/-- Affine cut subtree 4 assigning points of row 38 to simplices in the 9-atom cover, part 5. -/
noncomputable def certificate38Cover04 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow142
          (.split coordinateRow136
            (.split coordinateRow133
              (.split coordinateRow134
                (coverLeaf28)
                (.split coordinateRow138
                  (coverLeaf29)
                  (coverLeaf30)))
              (.split coordinateRow138
                (coverLeaf31)
                (.split coordinateRow139
                  (coverLeaf32)
                  (coverLeaf33))))
            (.split coordinateRow139
              (.split coordinateRow138
                (.split coordinateRow137
                  (coverLeaf34)
                  (coverLeaf35))
                (.split coordinateRow137
                  (coverLeaf36)
                  (coverLeaf37)))
              (.split coordinateRow137
                (.split coordinateRow140
                  (coverLeaf38)
                  (coverLeaf39))
                (.split coordinateRow140
                  (coverLeaf40)
                  (.split coordinateRow141
                    (coverLeaf41)
                    (coverLeaf42))))))
          (.split coordinateRow132
            (.split coordinateRow134
              (.split coordinateRow135
                (.split coordinateRow143
                  (coverLeaf43)
                  (coverLeaf44))
                (coverLeaf45))
              (.split coordinateRow136
                (.split coordinateRow133
                  (coverLeaf46)
                  (coverLeaf47))
                (.split coordinateRow137
                  (coverLeaf48)
                  (coverLeaf49))))
            (.split coordinateRow133
              (.split coordinateRow134
                (.split coordinateRow143
                  (coverLeaf50)
                  (coverLeaf51))
                (coverLeaf52))
              (.split coordinateRow136
                (coverLeaf53)
                (.split coordinateRow137
                  (coverLeaf54)
                  (coverLeaf55)))))
/-- Affine cut subtree 2 assigning points of row 38 to simplices in the 9-atom cover, part 5. -/
noncomputable def certificate38Cover02 : CubeRootPolytopeCutTree 8 := .split certificate38Cut02 certificate38Cover03 certificate38Cover04
/-- Affine form for split 5 of table row 38 in the 9-atom cover, part 5, with opposite signs on the two branches. -/
noncomputable def certificate38Cut05 : CubeRootCellForm 8 :=
  ![1, 1, 0, 0, -1, 0, 0, 0, 0]
/-- Affine cut subtree 6 assigning points of row 38 to simplices in the 9-atom cover, part 5. -/
noncomputable def certificate38Cover06 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow138
          (.split coordinateRow132
            (.split coordinateRow143
              (.split coordinateRow136
                (.split coordinateRow144
                  (coverLeaf56)
                  (coverLeaf57))
                (.split coordinateRow137
                  (coverLeaf58)
                  (coverLeaf59)))
              (.split coordinateRow134
                (.split coordinateRow135
                  (coverLeaf60)
                  (coverLeaf61))
                (coverLeaf62)))
            (.split coordinateRow144
              (.split coordinateRow136
                (coverLeaf63)
                (.split coordinateRow137
                  (coverLeaf64)
                  (coverLeaf65)))
              (.split coordinateRow134
                (coverLeaf66)
                (.split coordinateRow143
                  (coverLeaf67)
                  (coverLeaf68)))))
          (.split coordinateRow136
            (.split coordinateRow142
              (.split coordinateRow144
                (.split coordinateRow145
                  (coverLeaf69)
                  (coverLeaf70))
                (coverLeaf71))
              (.split coordinateRow143
                (.split coordinateRow144
                  (coverLeaf72)
                  (coverLeaf73))
                (coverLeaf74)))
            (.split coordinateRow145
              (.split coordinateRow142
                (.split coordinateRow137
                  (coverLeaf75)
                  (coverLeaf76))
                (.split coordinateRow137
                  (coverLeaf77)
                  (coverLeaf78)))
              (.split coordinateRow137
                (.split coordinateRow140
                  (coverLeaf79)
                  (coverLeaf80))
                (.split coordinateRow140
                  (coverLeaf81)
                  (.split coordinateRow141
                    (coverLeaf82)
                    (coverLeaf83))))))
/-- Affine cut subtree 7 assigning points of row 38 to simplices in the 9-atom cover, part 5. -/
noncomputable def certificate38Cover07 : CubeRootPolytopeCutTree 8 :=
  .split ![-2, 0, -2, 0, 2, -1, 1, 0, 0]
          (.split ![2, 2, 0, 0, -2, 1, -1, 0, 0]
            (.split coordinateRow146
              (.split coordinateRow147
                (.split coordinateRow148
                  (coverLeaf84)
                  (coverLeaf85))
                (coverLeaf86))
              (.split coordinateRow149
                (coverLeaf87)
                (.split coordinateRow150
                  (coverLeaf88)
                  (coverLeaf89))))
            (.split coordinateRow147
              (.split coordinateRow148
                (coverLeaf90)
                (.split ![269, 269, -131, -131, -531, 69, -131, 69, 69]
                  (coverLeaf91)
                  (coverLeaf92)))
              (.split coordinateRow150
                (.split coordinateRow146
                  (coverLeaf93)
                  (coverLeaf94))
                (.split coordinateRow149
                  (coverLeaf95)
                  (coverLeaf96)))))
          (.split ![-331, -131, -331, 69, 269, -331, 69, 69, 69]
            (.split ![-1, -1, -2, 0, 2, -1, 1, 0, 0]
              (.split coordinateRow146
                (.split coordinateRow147
                  (coverLeaf97)
                  (coverLeaf98))
                (.split coordinateRow149
                  (coverLeaf99)
                  (.split coordinateRow150
                    (coverLeaf100)
                    (coverLeaf101))))
              (.split coordinateRow150
                (.split coordinateRow146
                  (coverLeaf102)
                  (coverLeaf103))
                (.split coordinateRow149
                  (coverLeaf104)
                  (coverLeaf105))))
            (.split coordinateRow149
              (.split coordinateRow151
                (coverLeaf106)
                (.split ![-331, -131, -131, -131, 269, -331, 69, 269, -131]
                  (coverLeaf107)
                  (coverLeaf108)))
              (.split coordinateRow151
                (.split coordinateRow150
                  (coverLeaf109)
                  (coverLeaf110))
                (coverLeaf111))))
/-- Affine cut subtree 5 assigning points of row 38 to simplices in the 9-atom cover, part 5. -/
noncomputable def certificate38Cover05 : CubeRootPolytopeCutTree 8 := .split certificate38Cut05 certificate38Cover06 certificate38Cover07
/-- Affine cut subtree 1 assigning points of row 38 to simplices in the 9-atom cover, part 5. -/
noncomputable def certificate38Cover01 : CubeRootPolytopeCutTree 8 := .split certificate38Cut01 certificate38Cover02 certificate38Cover05
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 38 in the 9-atom cover, part 5. -/
noncomputable def certificate38 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 38, [.subset 103, .subset 131, .gapLower 5, .subset 63, .subset 94, .gapLower 1, .gapLower 0, .subset 113, .subset 144, .gapLower 7, .gapLower 2],
    (simplexGroup01 ++
      simplexGroup02 ++
      simplexGroup03 ++
      simplexGroup04 ++
      simplexGroup05 ++
      simplexGroup06 ++
      simplexGroup07),
    certificate38Cover01⟩

end LeanGoldbach.CubeRootNinePolytopePart05
