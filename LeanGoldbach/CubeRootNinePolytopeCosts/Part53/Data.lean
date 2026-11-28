/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part53.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart53

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex84 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow37, coordinateRow74, coordinateRow75, coordinateRow90, coordinateRow110],
       ![coordinateRow131, coordinateRow10, coordinateRow132, coordinateRow144, coordinateRow77, coordinateRow147, coordinateRow79, coordinateRow142, coordinateRow140], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex85 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow60, coordinateRow37, coordinateRow19, coordinateRow45, coordinateRow46, coordinateRow110],
       ![coordinateRow131, coordinateRow10, coordinateRow61, coordinateRow148, coordinateRow63, coordinateRow41, coordinateRow135, coordinateRow136, coordinateRow137], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex86 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow60, coordinateRow37, coordinateRow19, coordinateRow45, coordinateRow90, coordinateRow110],
       ![coordinateRow131, coordinateRow10, coordinateRow61, coordinateRow148, coordinateRow63, coordinateRow41, coordinateRow138, coordinateRow139, coordinateRow140], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 87 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex87 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow60, coordinateRow37, coordinateRow19, coordinateRow75, coordinateRow90, coordinateRow110],
       ![coordinateRow131, coordinateRow10, coordinateRow61, coordinateRow148, coordinateRow63, coordinateRow146, coordinateRow141, coordinateRow142, coordinateRow140], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 88 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex88 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow60, coordinateRow37, coordinateRow74, coordinateRow75, coordinateRow90, coordinateRow110],
       ![coordinateRow131, coordinateRow10, coordinateRow61, coordinateRow148, ![(mkRat 2317 13), (mkRat 2317 13), (mkRat (-3283) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13)], coordinateRow147, coordinateRow79, coordinateRow142, coordinateRow140], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 89 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex89 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow60, coordinateRow87, coordinateRow74, coordinateRow75, coordinateRow90, coordinateRow110],
       ![coordinateRow131, coordinateRow10, coordinateRow61, coordinateRow88, ![(mkRat (-1655) 13), (mkRat (-1655) 13), (mkRat 2345 13), (mkRat 345 13), (mkRat 345 13), (mkRat 345 13), (mkRat 345 13), (mkRat (-655) 13), (mkRat (-655) 13)], coordinateRow98, coordinateRow79, coordinateRow142, coordinateRow140], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 53, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(2, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(9, (mkRat 2400 13))], [(14, (mkRat 8 13))], [(15, (mkRat 11 13))], [(16, 200)], [(13, (mkRat 3600 13))]]
/-- At leaf 1 of the 9-atom cover, part 53, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(2, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(9, (mkRat 2400 13))], [(14, (mkRat 8 13))], [(12, (mkRat 11 13))], [(16, (mkRat 3200 13))], [(6, (mkRat 3600 13))]]
/-- At leaf 2 of the 9-atom cover, part 53, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(2, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(9, (mkRat 2400 13))], [(16, (mkRat 1600 13))], [(15, (mkRat 10 13))], [(12, 1)], [(13, (mkRat 3600 13))]]
/-- At leaf 3 of the 9-atom cover, part 53, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(2, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(17, (mkRat 2400 13))], [(16, (mkRat 2800 13))], [(14, (mkRat 10 13))], [(12, 1)], [(13, (mkRat 3600 13))]]
/-- At leaf 4 of the 9-atom cover, part 53, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(2, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(17, (mkRat 1600 13))], [(9, (mkRat 2800 13))], [(14, (mkRat 10 13))], [(12, 1)], [(13, (mkRat 3600 13))]]
/-- At leaf 5 of the 9-atom cover, part 53, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(2, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(0, (mkRat 2400 13))], [(10, (mkRat 2200 13))], [(16, (mkRat 16 13))], [(17, (mkRat 18 13))], [(14, (mkRat 17 13))]]
/-- At leaf 6 of the 9-atom cover, part 53, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(2, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(0, (mkRat 2400 13))], [(10, (mkRat 2200 13))], [(13, (mkRat 3200 13))], [(17, (mkRat 15 13))], [(6, (mkRat 3400 13))]]
/-- At leaf 7 of the 9-atom cover, part 53, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(2, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(0, (mkRat 2400 13))], [(15, (mkRat 11 13))], [(16, 1)], [(13, (mkRat 3600 13))], [(14, (mkRat 17 13))]]
/-- At leaf 8 of the 9-atom cover, part 53, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(2, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(16, (mkRat 2400 13))], [(15, (mkRat 14 13))], [(10, 200)], [(13, (mkRat 3600 13))], [(14, (mkRat 17 13))]]
/-- At leaf 9 of the 9-atom cover, part 53, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(2, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(16, (mkRat 1600 13))], [(0, (mkRat 2800 13))], [(10, 200)], [(13, (mkRat 3600 13))], [(14, (mkRat 17 13))]]
/-- At leaf 10 of the 9-atom cover, part 53, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(13, (mkRat 3800 13))], [(17, (mkRat 2400 13))], [(16, (mkRat 8 13))], [(15, (mkRat 11 13))], [(6, 200)]]
/-- At leaf 11 of the 9-atom cover, part 53, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(9, (mkRat 3800 13))], [(17, (mkRat 3000 13))], [(0, (mkRat 1600 13))], [(15, (mkRat 11 13))], [(6, 200)]]
/-- At leaf 12 of the 9-atom cover, part 53, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(13, (mkRat 3800 13))], [(0, (mkRat 2400 13))], [(10, (mkRat 2200 13))], [(17, (mkRat 15 13))], [(6, (mkRat 3400 13))]]
/-- At leaf 13 of the 9-atom cover, part 53, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(13, (mkRat 3800 13))], [(0, (mkRat 2400 13))], [(15, (mkRat 11 13))], [(17, 1)], [(16, (mkRat 17 13))]]
/-- At leaf 14 of the 9-atom cover, part 53, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(13, (mkRat 3800 13))], [(18, (mkRat 2400 13))], [(17, (mkRat 1600 13))], [(15, (mkRat 10 13))], [(14, 1)]]
/-- At leaf 15 of the 9-atom cover, part 53, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(9, (mkRat 3800 13))], [(18, (mkRat 3000 13))], [(16, (mkRat 1600 13))], [(15, (mkRat 10 13))], [(14, 1)]]
/-- At leaf 16 of the 9-atom cover, part 53, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(13, (mkRat 3800 13))], [(16, (mkRat 2400 13))], [(17, (mkRat 2800 13))], [(18, (mkRat 10 13))], [(14, 1)]]
/-- At leaf 17 of the 9-atom cover, part 53, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(13, (mkRat 3800 13))], [(16, (mkRat 2400 13))], [(15, (mkRat 14 13))], [(10, 200)], [(18, (mkRat 17 13))]]
/-- At leaf 18 of the 9-atom cover, part 53, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(16, (mkRat 1600 13))], [(13, (mkRat 3800 13))], [(17, (mkRat 2800 13))], [(18, (mkRat 10 13))], [(14, 1)]]
/-- At leaf 19 of the 9-atom cover, part 53, these witnesses imply membership in simplex 42 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 42 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(16, (mkRat 1600 13))], [(13, (mkRat 3800 13))], [(0, (mkRat 2800 13))], [(10, 200)], [(18, (mkRat 17 13))]]
/-- At leaf 20 of the 9-atom cover, part 53, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(16, (mkRat 1600 13))], [(9, (mkRat 3800 13))], [(17, (mkRat 3000 13))], [(0, (mkRat 2000 13))], [(14, 1)]]
/-- At leaf 21 of the 9-atom cover, part 53, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(12, (mkRat 19 13))], [(15, (mkRat 2400 13))], [(6, (mkRat 2800 13))], [(17, (mkRat 16 13))], [(10, (mkRat 2400 13))]]
/-- At leaf 22 of the 9-atom cover, part 53, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(12, (mkRat 19 13))], [(15, (mkRat 2400 13))], [(16, (mkRat 14 13))], [(17, (mkRat 10 13))], [(14, (mkRat 12 13))]]
/-- At leaf 23 of the 9-atom cover, part 53, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(12, (mkRat 19 13))], [(17, (mkRat 12 13))], [(16, (mkRat 8 13))], [(6, (mkRat 2000 13))], [(14, (mkRat 12 13))]]
/-- At leaf 24 of the 9-atom cover, part 53, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(9, (mkRat 3800 13))], [(17, (mkRat 15 13))], [(15, (mkRat 1600 13))], [(6, (mkRat 2000 13))], [(14, (mkRat 12 13))]]
/-- At leaf 25 of the 9-atom cover, part 53, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(15, (mkRat 1600 13))], [(12, (mkRat 19 13))], [(18, (mkRat 2800 13))], [(17, (mkRat 16 13))], [(10, (mkRat 2400 13))]]
/-- At leaf 26 of the 9-atom cover, part 53, these witnesses imply membership in simplex 44 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 44 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(6, (mkRat 1600 13))], [(18, (mkRat 2000 13))], [(12, (mkRat 19 13))], [(16, (mkRat 16 13))], [(10, (mkRat 2400 13))]]
/-- At leaf 27 of the 9-atom cover, part 53, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(15, (mkRat 1600 13))], [(12, (mkRat 19 13))], [(16, (mkRat 14 13))], [(17, (mkRat 10 13))], [(14, (mkRat 12 13))]]
/-- At leaf 28 of the 9-atom cover, part 53, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(15, (mkRat 1600 13))], [(9, (mkRat 3800 13))], [(16, (mkRat 15 13))], [(17, (mkRat 2000 13))], [(14, (mkRat 12 13))]]
/-- At leaf 29 of the 9-atom cover, part 53, these witnesses imply membership in simplex 43 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 43 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(6, (mkRat 1600 13))], [(17, (mkRat 2000 13))], [(9, (mkRat 3800 13))], [(16, (mkRat 15 13))], [(0, (mkRat 2400 13))]]
/-- At leaf 30 of the 9-atom cover, part 53, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(2, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 1200 13))], [(16, (mkRat 8 13))], [(9, (mkRat 2400 13))], [(18, (mkRat 8 13))], [(17, (mkRat 10 13))], [(15, 1)], [(13, (mkRat 4000 13))]]
/-- At leaf 31 of the 9-atom cover, part 53, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(2, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 1200 13))], [(16, (mkRat 8 13))], [(19, (mkRat 12 13))], [(18, (mkRat 14 13))], [(10, (mkRat 2000 13))], [(15, 1)], [(13, (mkRat 4000 13))]]
/-- At leaf 32 of the 9-atom cover, part 53, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(2, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1200 13))], [(16, (mkRat 8 13))], [(19, (mkRat 8 13))], [(9, (mkRat 2800 13))], [(10, (mkRat 2000 13))], [(15, 1)], [(13, (mkRat 4000 13))]]
/-- At leaf 33 of the 9-atom cover, part 53, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(2, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 1200 13))], [(16, (mkRat 8 13))], [(9, (mkRat 2400 13))], [(10, (mkRat 1600 13))], [(17, (mkRat 11 13))], [(18, 200)], [(13, (mkRat 4000 13))]]
/-- At leaf 34 of the 9-atom cover, part 53, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(2, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 1200 13))], [(16, (mkRat 8 13))], [(9, (mkRat 2400 13))], [(10, (mkRat 1600 13))], [(15, (mkRat 11 13))], [(18, (mkRat 1600 13))], [(6, (mkRat 2000 13))]]
/-- At leaf 35 of the 9-atom cover, part 53, these witnesses imply membership in simplex 75 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 75 ![[(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 1200 13)), (16, (mkRat 3 13))], [(9, (mkRat 2400 13))], [(17, (mkRat 4 13))], [(18, (mkRat 5 13))], [(4, 200)], [(13, (mkRat 4000 13)), (16, (mkRat 5 13))], [(16, (mkRat 6 13))]]
/-- At leaf 36 of the 9-atom cover, part 53, these witnesses imply membership in simplex 78 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 78 ![[(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 1200 13)), (16, (mkRat 3 13))], [(9, (mkRat 2400 13))], [(10, (mkRat 1600 13))], [(18, (mkRat 11 26))], [(19, (mkRat 1 2))], [(13, (mkRat 4000 13)), (16, (mkRat 5 13))], [(16, (mkRat 6 13))]]
/-- At leaf 37 of the 9-atom cover, part 53, these witnesses imply membership in simplex 80 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 80 ![[(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 1200 13)), (16, (mkRat 3 13))], [(9, (mkRat 2400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2200 13))], [(19, (mkRat 4 13))], [(6, (mkRat 2000 13))], [(16, (mkRat 6 13))]]
/-- At leaf 38 of the 9-atom cover, part 53, these witnesses imply membership in simplex 81 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 81 ![[(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 1200 13)), (16, (mkRat 3 13))], [(18, (mkRat 6 13))], [(17, (mkRat 7 13))], [(10, (mkRat 2000 13))], [(4, 200)], [(13, (mkRat 4000 13)), (16, (mkRat 5 13))], [(16, (mkRat 6 13))]]
/-- At leaf 39 of the 9-atom cover, part 53, these witnesses imply membership in simplex 85 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 85 ![[(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1200 13))], [(18, (mkRat 4 13))], [(9, (mkRat 2800 13))], [(10, (mkRat 2000 13))], [(4, 200)], [(13, (mkRat 4000 13)), (16, (mkRat 5 13))], [(16, (mkRat 6 13))]]
/-- At leaf 40 of the 9-atom cover, part 53, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(2, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(9, (mkRat 2400 13))], [(18, (mkRat 1600 13))], [(17, (mkRat 2000 13))], [(16, (mkRat 18 13))], [(12, (mkRat 15 13))]]
/-- At leaf 41 of the 9-atom cover, part 53, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(2, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(19, (mkRat 2400 13))], [(18, (mkRat 2800 13))], [(10, (mkRat 2000 13))], [(16, (mkRat 18 13))], [(12, (mkRat 15 13))]]
/-- At leaf 42 of the 9-atom cover, part 53, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(2, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(19, (mkRat 1600 13))], [(9, (mkRat 2800 13))], [(10, (mkRat 2000 13))], [(16, (mkRat 18 13))], [(12, (mkRat 15 13))]]
/-- At leaf 43 of the 9-atom cover, part 53, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(2, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(9, (mkRat 2400 13))], [(10, (mkRat 1600 13))], [(17, (mkRat 3200 13))], [(18, (mkRat 18 13))], [(12, (mkRat 15 13))]]
/-- At leaf 44 of the 9-atom cover, part 53, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(2, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(9, (mkRat 2400 13))], [(10, (mkRat 1600 13))], [(16, (mkRat 16 13))], [(18, 1)], [(6, (mkRat 3000 13))]]
/-- At leaf 45 of the 9-atom cover, part 53, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(2, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(9, (mkRat 2400 13))], [(18, (mkRat 8 13))], [(17, (mkRat 10 13))], [(16, (mkRat 20 13))], [(15, (mkRat 15 13))]]
/-- At leaf 46 of the 9-atom cover, part 53, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(2, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(19, (mkRat 12 13))], [(18, (mkRat 14 13))], [(10, (mkRat 2000 13))], [(16, (mkRat 20 13))], [(15, (mkRat 15 13))]]
/-- At leaf 47 of the 9-atom cover, part 53, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(2, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(19, (mkRat 8 13))], [(9, (mkRat 2800 13))], [(10, (mkRat 2000 13))], [(16, (mkRat 20 13))], [(15, (mkRat 15 13))]]
/-- At leaf 48 of the 9-atom cover, part 53, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(2, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(9, (mkRat 2400 13))], [(10, (mkRat 1600 13))], [(17, (mkRat 8 13))], [(18, (mkRat 10 13))], [(15, (mkRat 15 13))]]
/-- At leaf 49 of the 9-atom cover, part 53, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(2, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 1200 13))], [(4, (mkRat 1600 13))], [(9, (mkRat 2400 13))], [(10, (mkRat 1600 13))], [(16, (mkRat 16 13))], [(18, 1)], [(6, (mkRat 3000 13))]]
/-- At leaf 50 of the 9-atom cover, part 53, these witnesses imply membership in simplex 55 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 55 ![[(8, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(4, (mkRat 1600 13))], [(9, (mkRat 2400 13))], [(17, (mkRat 8 13))], [(16, (mkRat 10 13))], [(14, (mkRat 3400 13))], [(1, (mkRat 4000 13))], [(18, (mkRat 15 13))]]
/-- At leaf 51 of the 9-atom cover, part 53, these witnesses imply membership in simplex 56 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 56 ![[(8, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(4, (mkRat 1600 13))], [(9, (mkRat 2400 13))], [(17, (mkRat 8 13))], [(16, (mkRat 10 13))], [(15, (mkRat 17 13))], [(1, (mkRat 2000 13)), (13, (mkRat 2000 13))], [(18, (mkRat 12 13))]]
/-- At leaf 52 of the 9-atom cover, part 53, these witnesses imply membership in simplex 61 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 61 ![[(8, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(4, (mkRat 1600 13))], [(7, (mkRat 2400 13))], [(17, (mkRat 14 13))], [(10, (mkRat 2000 13))], [(14, (mkRat 3400 13))], [(1, (mkRat 4000 13))], [(18, (mkRat 15 13))]]
/-- At leaf 53 of the 9-atom cover, part 53, these witnesses imply membership in simplex 62 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 62 ![[(8, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(4, (mkRat 1600 13))], [(7, (mkRat 2400 13))], [(17, (mkRat 14 13))], [(10, (mkRat 2000 13))], [(15, (mkRat 17 13))], [(1, (mkRat 2000 13)), (13, (mkRat 2000 13))], [(18, (mkRat 12 13))]]
/-- At leaf 54 of the 9-atom cover, part 53, these witnesses imply membership in simplex 58 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 58 ![[(8, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(4, (mkRat 1600 13))], [(9, (mkRat 2400 13))], [(10, (mkRat 1600 13))], [(14, (mkRat 3400 13))], [(16, (mkRat 8 13))], [(18, (mkRat 10 13))], [(17, (mkRat 15 13))]]
/-- At leaf 55 of the 9-atom cover, part 53, these witnesses imply membership in simplex 59 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 59 ![[(8, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(4, (mkRat 1600 13))], [(9, (mkRat 2400 13))], [(10, (mkRat 1600 13))], [(14, (mkRat 3400 13))], [(1, (mkRat 3200 13))], [(18, 1)], [(6, (mkRat 3000 13))]]
/-- At leaf 56 of the 9-atom cover, part 53, these witnesses imply membership in simplex 60 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 60 ![[(8, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(4, (mkRat 1600 13))], [(9, (mkRat 2400 13))], [(10, (mkRat 1600 13))], [(15, (mkRat 17 13))], [(16, (mkRat 8 13))], [(6, (mkRat 2000 13))], [(17, (mkRat 12 13))]]
/-- At leaf 57 of the 9-atom cover, part 53, these witnesses imply membership in simplex 65 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 65 ![[(8, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(16, (mkRat 8 13))], [(9, (mkRat 2400 13))], [(18, (mkRat 8 13))], [(17, (mkRat 10 13))], [(15, 1)], [(13, (mkRat 4000 13)), (14, (mkRat 2000 13))], [(14, (mkRat 2400 13))]]
/-- At leaf 58 of the 9-atom cover, part 53, these witnesses imply membership in simplex 71 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 71 ![[(8, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(16, (mkRat 8 13))], [(7, (mkRat 2400 13))], [(18, (mkRat 14 13))], [(10, (mkRat 2000 13))], [(15, 1)], [(13, (mkRat 4000 13)), (14, (mkRat 2000 13))], [(14, (mkRat 2400 13))]]
/-- At leaf 59 of the 9-atom cover, part 53, these witnesses imply membership in simplex 68 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 68 ![[(8, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(16, (mkRat 8 13))], [(9, (mkRat 2400 13))], [(10, (mkRat 1600 13))], [(17, (mkRat 11 13))], [(18, 200)], [(13, (mkRat 4000 13)), (14, (mkRat 2000 13))], [(14, (mkRat 2400 13))]]
/-- At leaf 60 of the 9-atom cover, part 53, these witnesses imply membership in simplex 70 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 70 ![[(8, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(16, (mkRat 8 13))], [(9, (mkRat 2400 13))], [(10, (mkRat 1600 13))], [(15, (mkRat 11 13))], [(18, (mkRat 1600 13))], [(6, (mkRat 2000 13))], [(14, (mkRat 2400 13))]]
/-- At leaf 61 of the 9-atom cover, part 53, these witnesses imply membership in simplex 75 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 75 ![[(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(16, (mkRat 3 13))], [(9, (mkRat 2400 13))], [(17, (mkRat 4 13))], [(18, (mkRat 5 13))], [(4, 200)], [(13, (mkRat 4000 13)), (14, (mkRat 2000 13)), (16, (mkRat 5 13))], [(14, (mkRat 2400 13)), (16, (mkRat 6 13))]]
/-- At leaf 62 of the 9-atom cover, part 53, these witnesses imply membership in simplex 78 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 78 ![[(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(16, (mkRat 3 13))], [(9, (mkRat 2400 13))], [(10, (mkRat 1600 13))], [(18, (mkRat 11 26))], [(19, (mkRat 1 2))], [(13, (mkRat 4000 13)), (14, (mkRat 2000 13)), (16, (mkRat 5 13))], [(14, (mkRat 2400 13)), (16, (mkRat 6 13))]]
/-- At leaf 63 of the 9-atom cover, part 53, these witnesses imply membership in simplex 80 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 80 ![[(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(16, (mkRat 3 13))], [(9, (mkRat 2400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2200 13))], [(19, (mkRat 4 13))], [(6, (mkRat 2000 13))], [(14, (mkRat 2400 13)), (16, (mkRat 6 13))]]
/-- At leaf 64 of the 9-atom cover, part 53, these witnesses imply membership in simplex 81 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 81 ![[(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(16, (mkRat 3 13))], [(18, (mkRat 6 13))], [(17, (mkRat 7 13))], [(10, (mkRat 2000 13))], [(4, 200)], [(13, (mkRat 4000 13)), (14, (mkRat 2000 13)), (16, (mkRat 5 13))], [(14, (mkRat 2400 13)), (16, (mkRat 6 13))]]
/-- At leaf 65 of the 9-atom cover, part 53, these witnesses imply membership in simplex 85 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 85 ![[(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1200 13))], [(18, (mkRat 4 13))], [(9, (mkRat 2800 13))], [(10, (mkRat 2000 13))], [(4, 200)], [(13, (mkRat 4000 13)), (14, (mkRat 2000 13)), (16, (mkRat 5 13))], [(14, (mkRat 2400 13)), (16, (mkRat 6 13))]]
/-- At leaf 66 of the 9-atom cover, part 53, these witnesses imply membership in simplex 45 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 45 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1200 13))], [(14, (mkRat 8 13)), (15, (mkRat 3200 13))], [(16, (mkRat 8 13))], [(9, (mkRat 2800 13))], [(17, (mkRat 10 13))], [(18, (mkRat 12 13))], [(12, (mkRat 15 13))]]
/-- At leaf 67 of the 9-atom cover, part 53, these witnesses imply membership in simplex 46 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 46 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1200 13))], [(14, (mkRat 8 13)), (15, (mkRat 3200 13))], [(16, (mkRat 8 13))], [(9, (mkRat 2800 13))], [(10, (mkRat 2000 13))], [(18, 1)], [(13, (mkRat 3000 13))]]
/-- At leaf 68 of the 9-atom cover, part 53, these witnesses imply membership in simplex 47 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 47 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1200 13))], [(14, (mkRat 8 13)), (15, (mkRat 3200 13))], [(16, (mkRat 8 13))], [(18, (mkRat 14 13))], [(17, (mkRat 16 13))], [(10, (mkRat 2400 13))], [(12, (mkRat 15 13))]]
/-- At leaf 69 of the 9-atom cover, part 53, these witnesses imply membership in simplex 48 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 48 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1200 13))], [(14, (mkRat 8 13)), (15, (mkRat 3200 13))], [(6, (mkRat 1600 13))], [(18, (mkRat 10 13))], [(9, (mkRat 3200 13))], [(10, (mkRat 2400 13))], [(12, (mkRat 15 13))]]
/-- At leaf 70 of the 9-atom cover, part 53, these witnesses imply membership in simplex 49 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 49 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(15, (mkRat 1200 13))], [(14, (mkRat 8 13)), (15, (mkRat 3200 13))], [(16, (mkRat 12 13))], [(19, (mkRat 14 13))], [(18, (mkRat 10 13))], [(17, (mkRat 12 13))], [(12, (mkRat 15 13))]]
/-- At leaf 71 of the 9-atom cover, part 53, these witnesses imply membership in simplex 52 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 52 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(15, (mkRat 1200 13))], [(14, (mkRat 8 13)), (15, (mkRat 3200 13))], [(9, (mkRat 2400 13))], [(19, (mkRat 8 13))], [(6, (mkRat 2000 13))], [(17, (mkRat 12 13))], [(12, (mkRat 15 13))]]
/-- At leaf 72 of the 9-atom cover, part 53, these witnesses imply membership in simplex 51 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 51 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(15, (mkRat 1200 13))], [(14, (mkRat 8 13)), (15, (mkRat 3200 13))], [(16, (mkRat 12 13))], [(6, (mkRat 2800 13))], [(18, (mkRat 16 13))], [(10, (mkRat 2400 13))], [(12, (mkRat 15 13))]]
/-- At leaf 73 of the 9-atom cover, part 53, these witnesses imply membership in simplex 50 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 50 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(15, (mkRat 1200 13))], [(14, (mkRat 8 13)), (15, (mkRat 3200 13))], [(16, (mkRat 12 13))], [(18, (mkRat 14 13))], [(10, (mkRat 2000 13))], [(17, 1)], [(13, (mkRat 3000 13))]]
/-- At leaf 74 of the 9-atom cover, part 53, these witnesses imply membership in simplex 53 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 53 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(15, (mkRat 1200 13))], [(14, (mkRat 8 13)), (15, (mkRat 3200 13))], [(9, (mkRat 2400 13))], [(18, (mkRat 8 13))], [(19, (mkRat 10 13))], [(17, 1)], [(13, (mkRat 3000 13))]]
/-- At leaf 75 of the 9-atom cover, part 53, these witnesses imply membership in simplex 54 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 54 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(15, (mkRat 1200 13))], [(14, (mkRat 8 13)), (15, (mkRat 3200 13))], [(9, (mkRat 2400 13))], [(10, (mkRat 1600 13))], [(19, (mkRat 11 13))], [(6, 200)], [(13, (mkRat 3000 13))]]
/-- At leaf 76 of the 9-atom cover, part 53, these witnesses imply membership in simplex 56 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 56 ![[(8, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(4, (mkRat 1600 13))], [(9, (mkRat 2400 13))], [(16, (mkRat 8 13))], [(17, (mkRat 10 13))], [(18, (mkRat 17 13))], [(19, (mkRat 10 13))], [(1, (mkRat 2400 13)), (13, (mkRat 2400 13))]]
/-- At leaf 77 of the 9-atom cover, part 53, these witnesses imply membership in simplex 57 from the active inequalities. -/
noncomputable def coverLeaf77 : CubeRootPolytopeCutTree 8 :=
  .simplex 57 ![[(8, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(4, (mkRat 1600 13))], [(9, (mkRat 2400 13))], [(16, (mkRat 8 13))], [(6, (mkRat 2000 13))], [(19, (mkRat 12 13))], [(18, (mkRat 17 13))], [(1, (mkRat 4800 13))]]
/-- At leaf 78 of the 9-atom cover, part 53, these witnesses imply membership in simplex 65 from the active inequalities. -/
noncomputable def coverLeaf78 : CubeRootPolytopeCutTree 8 :=
  .simplex 65 ![[(8, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 8 13))], [(9, (mkRat 2400 13))], [(16, (mkRat 8 13))], [(17, (mkRat 10 13))], [(18, 1)], [(20, (mkRat 2000 13))], [(13, (mkRat 2400 13)), (15, (mkRat 2400 13))]]
/-- At leaf 79 of the 9-atom cover, part 53, these witnesses imply membership in simplex 66 from the active inequalities. -/
noncomputable def coverLeaf79 : CubeRootPolytopeCutTree 8 :=
  .simplex 66 ![[(8, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 8 13))], [(9, (mkRat 2400 13))], [(16, (mkRat 8 13))], [(17, (mkRat 10 13))], [(19, 1)], [(20, (mkRat 3000 13))], [(15, (mkRat 4800 13))]]
/-- At leaf 80 of the 9-atom cover, part 53, these witnesses imply membership in simplex 67 from the active inequalities. -/
noncomputable def coverLeaf80 : CubeRootPolytopeCutTree 8 :=
  .simplex 67 ![[(8, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 8 13))], [(9, (mkRat 2400 13))], [(16, (mkRat 8 13))], [(6, (mkRat 2000 13))], [(19, (mkRat 12 13))], [(18, (mkRat 15 13))], [(15, (mkRat 4800 13))]]
/-- At leaf 81 of the 9-atom cover, part 53, these witnesses imply membership in simplex 68 from the active inequalities. -/
noncomputable def coverLeaf81 : CubeRootPolytopeCutTree 8 :=
  .simplex 68 ![[(8, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 8 13))], [(9, (mkRat 2400 13))], [(10, (mkRat 1600 13))], [(17, (mkRat 11 13))], [(18, 200)], [(19, (mkRat 2000 13))], [(13, (mkRat 2400 13)), (15, (mkRat 2400 13))]]
/-- At leaf 82 of the 9-atom cover, part 53, these witnesses imply membership in simplex 69 from the active inequalities. -/
noncomputable def coverLeaf82 : CubeRootPolytopeCutTree 8 :=
  .simplex 69 ![[(8, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 8 13))], [(9, (mkRat 2400 13))], [(10, (mkRat 1600 13))], [(17, (mkRat 11 13))], [(6, 200)], [(19, (mkRat 3000 13))], [(15, (mkRat 4800 13))]]
/-- At leaf 83 of the 9-atom cover, part 53, these witnesses imply membership in simplex 60 from the active inequalities. -/
noncomputable def coverLeaf83 : CubeRootPolytopeCutTree 8 :=
  .simplex 60 ![[(8, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(4, (mkRat 1600 13))], [(9, (mkRat 2400 13))], [(10, (mkRat 1600 13))], [(19, (mkRat 17 13))], [(17, (mkRat 8 13))], [(6, (mkRat 2000 13))], [(1, (mkRat 2400 13)), (13, (mkRat 2400 13))]]
/-- At leaf 84 of the 9-atom cover, part 53, these witnesses imply membership in simplex 70 from the active inequalities. -/
noncomputable def coverLeaf84 : CubeRootPolytopeCutTree 8 :=
  .simplex 70 ![[(8, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 8 13))], [(9, (mkRat 2400 13))], [(10, (mkRat 1600 13))], [(19, (mkRat 11 13))], [(18, (mkRat 1600 13))], [(6, (mkRat 2000 13))], [(13, (mkRat 2400 13)), (15, (mkRat 2400 13))]]
/-- At leaf 85 of the 9-atom cover, part 53, these witnesses imply membership in simplex 62 from the active inequalities. -/
noncomputable def coverLeaf85 : CubeRootPolytopeCutTree 8 :=
  .simplex 62 ![[(8, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(4, (mkRat 1600 13))], [(7, (mkRat 2400 13))], [(16, (mkRat 14 13))], [(10, (mkRat 2000 13))], [(17, (mkRat 17 13))], [(18, (mkRat 10 13))], [(1, (mkRat 2400 13)), (13, (mkRat 2400 13))]]
/-- At leaf 86 of the 9-atom cover, part 53, these witnesses imply membership in simplex 63 from the active inequalities. -/
noncomputable def coverLeaf86 : CubeRootPolytopeCutTree 8 :=
  .simplex 63 ![[(8, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(4, (mkRat 1600 13))], [(7, (mkRat 2400 13))], [(16, (mkRat 14 13))], [(19, (mkRat 10 13))], [(18, (mkRat 12 13))], [(17, (mkRat 17 13))], [(1, (mkRat 4800 13))]]
/-- At leaf 87 of the 9-atom cover, part 53, these witnesses imply membership in simplex 64 from the active inequalities. -/
noncomputable def coverLeaf87 : CubeRootPolytopeCutTree 8 :=
  .simplex 64 ![[(8, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(4, (mkRat 1600 13))], [(7, (mkRat 2400 13))], [(6, (mkRat 2800 13))], [(19, (mkRat 16 13))], [(10, (mkRat 2400 13))], [(17, (mkRat 17 13))], [(1, (mkRat 4800 13))]]
/-- At leaf 88 of the 9-atom cover, part 53, these witnesses imply membership in simplex 71 from the active inequalities. -/
noncomputable def coverLeaf88 : CubeRootPolytopeCutTree 8 :=
  .simplex 71 ![[(8, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 8 13))], [(7, (mkRat 2400 13))], [(16, (mkRat 14 13))], [(10, (mkRat 2000 13))], [(17, 1)], [(19, (mkRat 2000 13))], [(13, (mkRat 2400 13)), (15, (mkRat 2400 13))]]
/-- At leaf 89 of the 9-atom cover, part 53, these witnesses imply membership in simplex 72 from the active inequalities. -/
noncomputable def coverLeaf89 : CubeRootPolytopeCutTree 8 :=
  .simplex 72 ![[(8, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 8 13))], [(7, (mkRat 2400 13))], [(16, (mkRat 14 13))], [(10, (mkRat 2000 13))], [(18, 1)], [(19, (mkRat 3000 13))], [(15, (mkRat 4800 13))]]
/-- At leaf 90 of the 9-atom cover, part 53, these witnesses imply membership in simplex 73 from the active inequalities. -/
noncomputable def coverLeaf90 : CubeRootPolytopeCutTree 8 :=
  .simplex 73 ![[(8, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 8 13))], [(7, (mkRat 2400 13))], [(16, (mkRat 14 13))], [(19, (mkRat 10 13))], [(18, (mkRat 12 13))], [(17, (mkRat 15 13))], [(15, (mkRat 4800 13))]]
/-- At leaf 91 of the 9-atom cover, part 53, these witnesses imply membership in simplex 74 from the active inequalities. -/
noncomputable def coverLeaf91 : CubeRootPolytopeCutTree 8 :=
  .simplex 74 ![[(8, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 8 13))], [(7, (mkRat 2400 13))], [(6, (mkRat 2800 13))], [(19, (mkRat 16 13))], [(10, (mkRat 2400 13))], [(17, (mkRat 15 13))], [(15, (mkRat 4800 13))]]
/-- At leaf 92 of the 9-atom cover, part 53, these witnesses imply membership in simplex 45 from the active inequalities. -/
noncomputable def coverLeaf92 : CubeRootPolytopeCutTree 8 :=
  .simplex 45 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1200 13))], [(15, (mkRat 8 13))], [(16, (mkRat 8 13))], [(9, (mkRat 2800 13))], [(17, (mkRat 10 13))], [(18, (mkRat 12 13))], [(12, (mkRat 15 13))]]
/-- At leaf 93 of the 9-atom cover, part 53, these witnesses imply membership in simplex 46 from the active inequalities. -/
noncomputable def coverLeaf93 : CubeRootPolytopeCutTree 8 :=
  .simplex 46 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1200 13))], [(15, (mkRat 8 13))], [(16, (mkRat 8 13))], [(9, (mkRat 2800 13))], [(10, (mkRat 2000 13))], [(18, 1)], [(13, (mkRat 3000 13))]]
/-- At leaf 94 of the 9-atom cover, part 53, these witnesses imply membership in simplex 47 from the active inequalities. -/
noncomputable def coverLeaf94 : CubeRootPolytopeCutTree 8 :=
  .simplex 47 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1200 13))], [(15, (mkRat 8 13))], [(16, (mkRat 8 13))], [(18, (mkRat 14 13))], [(17, (mkRat 16 13))], [(10, (mkRat 2400 13))], [(12, (mkRat 15 13))]]
/-- At leaf 95 of the 9-atom cover, part 53, these witnesses imply membership in simplex 48 from the active inequalities. -/
noncomputable def coverLeaf95 : CubeRootPolytopeCutTree 8 :=
  .simplex 48 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1200 13))], [(15, (mkRat 8 13))], [(6, (mkRat 1600 13))], [(18, (mkRat 10 13))], [(9, (mkRat 3200 13))], [(10, (mkRat 2400 13))], [(12, (mkRat 15 13))]]
/-- At leaf 96 of the 9-atom cover, part 53, these witnesses imply membership in simplex 49 from the active inequalities. -/
noncomputable def coverLeaf96 : CubeRootPolytopeCutTree 8 :=
  .simplex 49 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 3 13)), (15, (mkRat 3 13))], [(15, (mkRat 8 13))], [(16, (mkRat 12 13))], [(19, (mkRat 14 13))], [(18, (mkRat 10 13))], [(17, (mkRat 12 13))], [(12, (mkRat 15 13))]]
/-- At leaf 97 of the 9-atom cover, part 53, these witnesses imply membership in simplex 52 from the active inequalities. -/
noncomputable def coverLeaf97 : CubeRootPolytopeCutTree 8 :=
  .simplex 52 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 3 13)), (15, (mkRat 3 13))], [(15, (mkRat 8 13))], [(9, (mkRat 2400 13))], [(19, (mkRat 8 13))], [(6, (mkRat 2000 13))], [(17, (mkRat 12 13))], [(12, (mkRat 15 13))]]
/-- At leaf 98 of the 9-atom cover, part 53, these witnesses imply membership in simplex 51 from the active inequalities. -/
noncomputable def coverLeaf98 : CubeRootPolytopeCutTree 8 :=
  .simplex 51 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 3 13)), (15, (mkRat 3 13))], [(15, (mkRat 8 13))], [(16, (mkRat 12 13))], [(6, (mkRat 2800 13))], [(18, (mkRat 16 13))], [(10, (mkRat 2400 13))], [(12, (mkRat 15 13))]]
/-- At leaf 99 of the 9-atom cover, part 53, these witnesses imply membership in simplex 50 from the active inequalities. -/
noncomputable def coverLeaf99 : CubeRootPolytopeCutTree 8 :=
  .simplex 50 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 3 13)), (15, (mkRat 3 13))], [(15, (mkRat 8 13))], [(16, (mkRat 12 13))], [(18, (mkRat 14 13))], [(10, (mkRat 2000 13))], [(17, 1)], [(13, (mkRat 3000 13))]]
/-- At leaf 100 of the 9-atom cover, part 53, these witnesses imply membership in simplex 53 from the active inequalities. -/
noncomputable def coverLeaf100 : CubeRootPolytopeCutTree 8 :=
  .simplex 53 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 3 13)), (15, (mkRat 3 13))], [(15, (mkRat 8 13))], [(9, (mkRat 2400 13))], [(18, (mkRat 8 13))], [(19, (mkRat 10 13))], [(17, 1)], [(13, (mkRat 3000 13))]]
/-- At leaf 101 of the 9-atom cover, part 53, these witnesses imply membership in simplex 54 from the active inequalities. -/
noncomputable def coverLeaf101 : CubeRootPolytopeCutTree 8 :=
  .simplex 54 ![[(3, (mkRat 4000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 3 13)), (15, (mkRat 3 13))], [(15, (mkRat 8 13))], [(9, (mkRat 2400 13))], [(10, (mkRat 1600 13))], [(19, (mkRat 11 13))], [(6, 200)], [(13, (mkRat 3000 13))]]
/-- At leaf 102 of the 9-atom cover, part 53, these witnesses imply membership in simplex 75 from the active inequalities. -/
noncomputable def coverLeaf102 : CubeRootPolytopeCutTree 8 :=
  .simplex 75 ![[(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 3 13))], [(9, (mkRat 2400 13))], [(16, (mkRat 4 13))], [(17, (mkRat 5 13))], [(4, 200)], [(18, (mkRat 5 13))], [(13, (mkRat 2400 13)), (15, (mkRat 6 13))]]
/-- At leaf 103 of the 9-atom cover, part 53, these witnesses imply membership in simplex 76 from the active inequalities. -/
noncomputable def coverLeaf103 : CubeRootPolytopeCutTree 8 :=
  .simplex 76 ![[(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 3 13))], [(9, (mkRat 2400 13))], [(16, (mkRat 4 13))], [(17, (mkRat 5 13))], [(19, (mkRat 1 2))], [(18, (mkRat 15 26))], [(15, (mkRat 12 13))]]
/-- At leaf 104 of the 9-atom cover, part 53, these witnesses imply membership in simplex 77 from the active inequalities. -/
noncomputable def coverLeaf104 : CubeRootPolytopeCutTree 8 :=
  .simplex 77 ![[(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 3 13))], [(9, (mkRat 2400 13))], [(16, (mkRat 4 13))], [(6, (mkRat 2000 13))], [(19, (mkRat 6 13))], [(4, (mkRat 3000 13))], [(15, (mkRat 12 13))]]
/-- At leaf 105 of the 9-atom cover, part 53, these witnesses imply membership in simplex 78 from the active inequalities. -/
noncomputable def coverLeaf105 : CubeRootPolytopeCutTree 8 :=
  .simplex 78 ![[(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 3 13))], [(9, (mkRat 2400 13))], [(10, (mkRat 1600 13))], [(17, (mkRat 11 26))], [(19, (mkRat 1 2))], [(18, (mkRat 5 13))], [(13, (mkRat 2400 13)), (15, (mkRat 6 13))]]
/-- At leaf 106 of the 9-atom cover, part 53, these witnesses imply membership in simplex 80 from the active inequalities. -/
noncomputable def coverLeaf106 : CubeRootPolytopeCutTree 8 :=
  .simplex 80 ![[(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 3 13))], [(9, (mkRat 2400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2200 13))], [(19, (mkRat 4 13))], [(6, (mkRat 2000 13))], [(13, (mkRat 2400 13)), (15, (mkRat 6 13))]]
/-- At leaf 107 of the 9-atom cover, part 53, these witnesses imply membership in simplex 79 from the active inequalities. -/
noncomputable def coverLeaf107 : CubeRootPolytopeCutTree 8 :=
  .simplex 79 ![[(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 3 13))], [(9, (mkRat 2400 13))], [(10, (mkRat 1600 13))], [(17, (mkRat 11 26))], [(6, 200)], [(18, (mkRat 15 26))], [(15, (mkRat 12 13))]]
/-- At leaf 108 of the 9-atom cover, part 53, these witnesses imply membership in simplex 81 from the active inequalities. -/
noncomputable def coverLeaf108 : CubeRootPolytopeCutTree 8 :=
  .simplex 81 ![[(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 3 13))], [(19, (mkRat 6 13))], [(16, (mkRat 7 13))], [(10, (mkRat 2000 13))], [(4, 200)], [(18, (mkRat 5 13))], [(13, (mkRat 2400 13)), (15, (mkRat 6 13))]]
/-- At leaf 109 of the 9-atom cover, part 53, these witnesses imply membership in simplex 85 from the active inequalities. -/
noncomputable def coverLeaf109 : CubeRootPolytopeCutTree 8 :=
  .simplex 85 ![[(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1200 13))], [(19, (mkRat 4 13))], [(9, (mkRat 2800 13))], [(10, (mkRat 2000 13))], [(4, 200)], [(18, (mkRat 5 13))], [(13, (mkRat 2400 13)), (15, (mkRat 6 13))]]
/-- At leaf 110 of the 9-atom cover, part 53, these witnesses imply membership in simplex 82 from the active inequalities. -/
noncomputable def coverLeaf110 : CubeRootPolytopeCutTree 8 :=
  .simplex 82 ![[(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 3 13))], [(19, (mkRat 6 13))], [(16, (mkRat 7 13))], [(10, (mkRat 2000 13))], [(17, (mkRat 1 2))], [(18, (mkRat 15 26))], [(15, (mkRat 12 13))]]
/-- At leaf 111 of the 9-atom cover, part 53, these witnesses imply membership in simplex 86 from the active inequalities. -/
noncomputable def coverLeaf111 : CubeRootPolytopeCutTree 8 :=
  .simplex 86 ![[(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1200 13))], [(19, (mkRat 4 13))], [(9, (mkRat 2800 13))], [(10, (mkRat 2000 13))], [(17, (mkRat 1 2))], [(18, (mkRat 15 26))], [(15, (mkRat 12 13))]]
/-- At leaf 112 of the 9-atom cover, part 53, these witnesses imply membership in simplex 83 from the active inequalities. -/
noncomputable def coverLeaf112 : CubeRootPolytopeCutTree 8 :=
  .simplex 83 ![[(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 3 13))], [(18, (mkRat 6 13))], [(16, (mkRat 7 13))], [(19, (mkRat 5 13))], [(17, (mkRat 6 13))], [(4, (mkRat 3000 13))], [(15, (mkRat 12 13))]]
/-- At leaf 113 of the 9-atom cover, part 53, these witnesses imply membership in simplex 84 from the active inequalities. -/
noncomputable def coverLeaf113 : CubeRootPolytopeCutTree 8 :=
  .simplex 84 ![[(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 3 13))], [(18, (mkRat 6 13))], [(6, (mkRat 2800 13))], [(19, (mkRat 8 13))], [(10, (mkRat 2400 13))], [(4, (mkRat 3000 13))], [(15, (mkRat 12 13))]]
/-- At leaf 114 of the 9-atom cover, part 53, these witnesses imply membership in simplex 87 from the active inequalities. -/
noncomputable def coverLeaf114 : CubeRootPolytopeCutTree 8 :=
  .simplex 87 ![[(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1200 13))], [(18, (mkRat 4 13))], [(9, (mkRat 2800 13))], [(19, (mkRat 5 13))], [(17, (mkRat 6 13))], [(4, (mkRat 3000 13))], [(15, (mkRat 12 13))]]
/-- At leaf 115 of the 9-atom cover, part 53, these witnesses imply membership in simplex 88 from the active inequalities. -/
noncomputable def coverLeaf115 : CubeRootPolytopeCutTree 8 :=
  .simplex 88 ![[(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1200 13))], [(18, (mkRat 4 13))], [(20, (mkRat 7 13))], [(19, (mkRat 8 13))], [(10, (mkRat 2400 13))], [(4, (mkRat 3000 13))], [(15, (mkRat 12 13))]]
/-- At leaf 116 of the 9-atom cover, part 53, these witnesses imply membership in simplex 89 from the active inequalities. -/
noncomputable def coverLeaf116 : CubeRootPolytopeCutTree 8 :=
  .simplex 89 ![[(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1200 13))], [(6, (mkRat 1600 13))], [(20, (mkRat 5 13))], [(9, (mkRat 3200 13))], [(10, (mkRat 2400 13))], [(4, (mkRat 3000 13))], [(15, (mkRat 12 13))]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 9-atom cover, part 53. -/
noncomputable def simplexGroup01 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15]
/-- The list of simplices charged together as group 2 of the 9-atom cover, part 53. -/
noncomputable def simplexGroup02 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20, quadratureSimplex21, quadratureSimplex22, quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27, quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31]
/-- The list of simplices charged together as group 3 of the 9-atom cover, part 53. -/
noncomputable def simplexGroup03 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36, quadratureSimplex37, quadratureSimplex38, quadratureSimplex39, quadratureSimplex40, quadratureSimplex41, quadratureSimplex42, quadratureSimplex43, quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47]
/-- The list of simplices charged together as group 4 of the 9-atom cover, part 53. -/
noncomputable def simplexGroup04 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex48, quadratureSimplex49, quadratureSimplex50, quadratureSimplex51, quadratureSimplex52, quadratureSimplex53, quadratureSimplex54, quadratureSimplex55, quadratureSimplex56, quadratureSimplex57, quadratureSimplex58, quadratureSimplex59, quadratureSimplex60, quadratureSimplex61, quadratureSimplex62, quadratureSimplex63]
/-- The list of simplices charged together as group 5 of the 9-atom cover, part 53. -/
noncomputable def simplexGroup05 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex64, quadratureSimplex65, quadratureSimplex66, quadratureSimplex67, quadratureSimplex68, quadratureSimplex69, quadratureSimplex70, quadratureSimplex71, quadratureSimplex72, quadratureSimplex73, quadratureSimplex74, quadratureSimplex75, quadratureSimplex76, quadratureSimplex77, quadratureSimplex78, quadratureSimplex79]
/-- The list of simplices charged together as group 6 of the 9-atom cover, part 53. -/
noncomputable def simplexGroup06 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex80, quadratureSimplex81, quadratureSimplex82, quadratureSimplex83, quadratureSimplex84, quadratureSimplex85, quadratureSimplex86, quadratureSimplex87, quadratureSimplex88, quadratureSimplex89]
/-- Affine form for split 1 of table row 197 in the 9-atom cover, part 53, with opposite signs on the two branches. -/
noncomputable def certificate197Cut01 : CubeRootCellForm 8 :=
  ![331, -69, -69, -69, 331, -69, -69, -69, -69]
/-- Affine cut subtree 2 assigning points of row 197 to simplices in the 9-atom cover, part 53. -/
noncomputable def certificate197Cover02 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow149
        (.split ![-131, -131, 69, 69, -331, 69, 69, 69, 69]
          (.split coordinateRow150
            (.split coordinateRow151
              (coverLeaf0)
              (coverLeaf1))
            (.split coordinateRow152
              (coverLeaf2)
              (.split coordinateRow153
                (coverLeaf3)
                (coverLeaf4))))
          (.split coordinateRow150
            (.split coordinateRow36
              (.split ![-131, -131, 269, -131, -331, 69, 69, 69, 69]
                (coverLeaf5)
                (coverLeaf6))
              (coverLeaf7))
            (.split coordinateRow153
              (coverLeaf8)
              (coverLeaf9))))
        (.split coordinateRow154
          (.split coordinateRow150
            (.split coordinateRow155
              (.split coordinateRow156
                (coverLeaf10)
                (coverLeaf11))
              (.split coordinateRow36
                (coverLeaf12)
                (coverLeaf13)))
            (.split coordinateRow153
              (.split ![1, -1, -1, 1, 0, 0, 0, 0, 0]
                (.split coordinateRow156
                  (coverLeaf14)
                  (coverLeaf15))
                (.split coordinateRow155
                  (coverLeaf16)
                  (coverLeaf17)))
              (.split coordinateRow156
                (.split coordinateRow155
                  (coverLeaf18)
                  (coverLeaf19))
                (coverLeaf20))))
          (.split coordinateRow153
            (.split ![-331, 269, 69, -131, -331, -131, 69, 269, 69]
              (.split coordinateRow157
                (coverLeaf21)
                (coverLeaf22))
              (.split coordinateRow158
                (coverLeaf23)
                (coverLeaf24)))
            (.split coordinateRow158
              (.split coordinateRow157
                (.split coordinateRow159
                  (coverLeaf25)
                  (coverLeaf26))
                (coverLeaf27))
              (.split coordinateRow159
                (coverLeaf28)
                (coverLeaf29)))))
/-- Affine form for split 3 of table row 197 in the 9-atom cover, part 53, with opposite signs on the two branches. -/
noncomputable def certificate197Cut03 : CubeRootCellForm 8 :=
  coordinateRow149
/-- Affine cut subtree 4 assigning points of row 197 to simplices in the 9-atom cover, part 53. -/
noncomputable def certificate197Cover04 : CubeRootPolytopeCutTree 8 :=
  .split ![0, 0, 0, -1, 1, 1, 0, -1, 0]
          (.split ![69, 69, -331, 69, -331, -331, 69, 469, 69]
            (.split ![-69, -69, 331, -69, 331, 331, -69, -269, -269]
              (.split coordinateRow28
                (.split coordinateRow160
                  (coverLeaf30)
                  (.split coordinateRow161
                    (coverLeaf31)
                    (coverLeaf32)))
                (.split ![2, 0, -1, -1, 0, -2, 0, 2, 0]
                  (coverLeaf33)
                  (coverLeaf34)))
              (.split coordinateRow162
                (.split coordinateRow163
                  (coverLeaf35)
                  (.split coordinateRow164
                    (coverLeaf36)
                    (coverLeaf37)))
                (.split coordinateRow165
                  (coverLeaf38)
                  (coverLeaf39))))
            (.split coordinateRow154
              (.split coordinateRow151
                (.split coordinateRow152
                  (coverLeaf40)
                  (.split coordinateRow153
                    (coverLeaf41)
                    (coverLeaf42)))
                (.split coordinateRow28
                  (coverLeaf43)
                  (coverLeaf44)))
              (.split coordinateRow28
                (.split coordinateRow160
                  (coverLeaf45)
                  (.split coordinateRow161
                    (coverLeaf46)
                    (coverLeaf47)))
                (.split coordinateRow58
                  (coverLeaf48)
                  (coverLeaf49)))))
          (.split coordinateRow123
            (.split coordinateRow166
              (.split coordinateRow167
                (.split coordinateRow168
                  (coverLeaf50)
                  (coverLeaf51))
                (.split coordinateRow168
                  (coverLeaf52)
                  (coverLeaf53)))
              (.split coordinateRow168
                (.split coordinateRow117
                  (coverLeaf54)
                  (coverLeaf55))
                (coverLeaf56)))
            (.split coordinateRow169
              (.split coordinateRow166
                (.split coordinateRow167
                  (coverLeaf57)
                  (coverLeaf58))
                (.split coordinateRow170
                  (coverLeaf59)
                  (coverLeaf60)))
              (.split coordinateRow162
                (.split coordinateRow163
                  (coverLeaf61)
                  (.split coordinateRow164
                    (coverLeaf62)
                    (coverLeaf63)))
                (.split coordinateRow165
                  (coverLeaf64)
                  (coverLeaf65)))))
/-- Affine form for split 5 of table row 197 in the 9-atom cover, part 53, with opposite signs on the two branches. -/
noncomputable def certificate197Cut05 : CubeRootCellForm 8 :=
  coordinateRow169
/-- Affine cut subtree 6 assigning points of row 197 to simplices in the 9-atom cover, part 53. -/
noncomputable def certificate197Cover06 : CubeRootPolytopeCutTree 8 :=
  .split ![1, 0, -1, -1, 1, 0, 0, 0, 0]
            (.split coordinateRow171
              (.split coordinateRow172
                (.split coordinateRow95
                  (coverLeaf66)
                  (coverLeaf67))
                (.split coordinateRow173
                  (coverLeaf68)
                  (coverLeaf69)))
              (.split coordinateRow95
                (.split coordinateRow172
                  (.split coordinateRow174
                    (coverLeaf70)
                    (coverLeaf71))
                  (coverLeaf72))
                (.split coordinateRow174
                  (coverLeaf73)
                  (.split coordinateRow175
                    (coverLeaf74)
                    (coverLeaf75)))))
            (.split coordinateRow167
              (.split coordinateRow166
                (.split coordinateRow123
                  (.split coordinateRow176
                    (coverLeaf76)
                    (coverLeaf77))
                  (.split coordinateRow176
                    (.split coordinateRow177
                      (coverLeaf78)
                      (coverLeaf79))
                    (coverLeaf80)))
                (.split coordinateRow170
                  (.split coordinateRow177
                    (coverLeaf81)
                    (coverLeaf82))
                  (.split coordinateRow123
                    (coverLeaf83)
                    (coverLeaf84))))
              (.split coordinateRow123
                (.split coordinateRow176
                  (coverLeaf85)
                  (.split coordinateRow178
                    (coverLeaf86)
                    (coverLeaf87)))
                (.split coordinateRow176
                  (.split coordinateRow177
                    (coverLeaf88)
                    (coverLeaf89))
                  (.split coordinateRow178
                    (coverLeaf90)
                    (coverLeaf91)))))
/-- Affine cut subtree 7 assigning points of row 197 to simplices in the 9-atom cover, part 53. -/
noncomputable def certificate197Cover07 : CubeRootPolytopeCutTree 8 :=
  .split ![331, -69, -69, -69, 331, -69, -69, 131, -269]
            (.split coordinateRow171
              (.split coordinateRow172
                (.split coordinateRow95
                  (coverLeaf92)
                  (coverLeaf93))
                (.split coordinateRow173
                  (coverLeaf94)
                  (coverLeaf95)))
              (.split coordinateRow95
                (.split coordinateRow172
                  (.split coordinateRow174
                    (coverLeaf96)
                    (coverLeaf97))
                  (coverLeaf98))
                (.split coordinateRow174
                  (coverLeaf99)
                  (.split coordinateRow175
                    (coverLeaf100)
                    (coverLeaf101)))))
            (.split coordinateRow162
              (.split coordinateRow163
                (.split coordinateRow179
                  (coverLeaf102)
                  (.split coordinateRow180
                    (coverLeaf103)
                    (coverLeaf104)))
                (.split coordinateRow179
                  (.split coordinateRow164
                    (coverLeaf105)
                    (coverLeaf106))
                  (coverLeaf107)))
              (.split coordinateRow180
                (.split coordinateRow179
                  (.split coordinateRow165
                    (coverLeaf108)
                    (coverLeaf109))
                  (.split coordinateRow165
                    (coverLeaf110)
                    (coverLeaf111)))
                (.split coordinateRow165
                  (.split coordinateRow181
                    (coverLeaf112)
                    (coverLeaf113))
                  (.split coordinateRow181
                    (coverLeaf114)
                    (.split ![-331, -331, 469, 69, 69, 69, 69, -131, -131]
                      (coverLeaf115)
                      (coverLeaf116))))))
/-- Affine cut subtree 5 assigning points of row 197 to simplices in the 9-atom cover, part 53. -/
noncomputable def certificate197Cover05 : CubeRootPolytopeCutTree 8 := .split certificate197Cut05 certificate197Cover06 certificate197Cover07
/-- Affine cut subtree 3 assigning points of row 197 to simplices in the 9-atom cover, part 53. -/
noncomputable def certificate197Cover03 : CubeRootPolytopeCutTree 8 := .split certificate197Cut03 certificate197Cover04 certificate197Cover05
/-- Affine cut subtree 1 assigning points of row 197 to simplices in the 9-atom cover, part 53. -/
noncomputable def certificate197Cover01 : CubeRootPolytopeCutTree 8 := .split certificate197Cut01 certificate197Cover02 certificate197Cover03
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 197 in the 9-atom cover, part 53. -/
noncomputable def certificate197 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 197, [.subset 51, .subset 29, .subset 52, .subset 145, .gapLower 7, .subset 384, .gapLower 2, .subset 135, .subset 140, .gapLower 4, .gapLower 0, .gapLower 5],
    (simplexGroup01 ++
      simplexGroup02 ++
      simplexGroup03 ++
      simplexGroup04 ++
      simplexGroup05 ++
      simplexGroup06),
    certificate197Cover01⟩

end LeanGoldbach.CubeRootNinePolytopePart53
