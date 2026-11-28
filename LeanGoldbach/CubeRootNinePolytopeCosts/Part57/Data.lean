/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part57.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart57

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- At leaf 6 of the 9-atom cover, part 57, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(10, 170)], [(9, 70)], [(8, 70)], [(6, 70)], [(2, 140)], [(13, (mkRat 11 20))], [(16, (mkRat 7 10))], [(15, (mkRat 3 5))], [(14, (mkRat 3 10))]]
/-- At leaf 7 of the 9-atom cover, part 57, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(10, 170)], [(9, 70)], [(8, 70)], [(6, 70)], [(2, 140)], [(12, (mkRat 11 20))], [(16, (mkRat 7 10))], [(4, 180)], [(14, (mkRat 3 10)), (16, (mkRat 3 10))]]
/-- At leaf 8 of the 9-atom cover, part 57, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(10, 170)], [(9, 70)], [(8, 70)], [(7, 70)], [(2, 140)], [(13, (mkRat 9 20))], [(11, 210)], [(15, (mkRat 13 20))], [(16, (mkRat 9 10))]]
/-- At leaf 9 of the 9-atom cover, part 57, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(10, 170)], [(9, 70)], [(8, 70)], [(7, 70)], [(2, 140)], [(1, 90)], [(11, 210)], [(14, (mkRat 13 20))], [(16, (mkRat 17 20))]]
/-- At leaf 10 of the 9-atom cover, part 57, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(10, 170)], [(9, 70)], [(8, 70)], [(7, 70)], [(2, 140)], [(13, (mkRat 9 20))], [(4, 210)], [(16, (mkRat 13 20))], [(14, (mkRat 9 10))]]
/-- At leaf 11 of the 9-atom cover, part 57, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(10, 170)], [(9, 70)], [(8, 70)], [(7, 70)], [(2, 140)], [(13, (mkRat 9 20))], [(12, (mkRat 7 20))], [(16, (mkRat 3 10))], [(15, (mkRat 3 10))]]
/-- At leaf 12 of the 9-atom cover, part 57, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(10, 170)], [(9, 70)], [(0, 70)], [(7, 70)], [(2, 140)], [(13, (mkRat 9 20))], [(4, 210)], [(15, (mkRat 13 20))], [(14, (mkRat 3 4))]]
/-- At leaf 13 of the 9-atom cover, part 57, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(10, 170)], [(9, 70)], [(0, 70)], [(7, 70)], [(2, 140)], [(1, 90)], [(15, (mkRat 11 20))], [(4, 210)], [(16, 150)]]
/-- At leaf 14 of the 9-atom cover, part 57, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(10, 170)], [(9, 70)], [(0, 70)], [(7, 70)], [(2, 140)], [(1, 90)], [(14, (mkRat 11 20))], [(11, 210)], [(16, 170)]]
/-- At leaf 15 of the 9-atom cover, part 57, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(10, 170)], [(9, 70)], [(8, 70)], [(6, 70)], [(14, (mkRat 7 20))], [(11, 140)], [(4, 160)], [(16, (mkRat 1 2))], [(1, 120)]]
/-- At leaf 16 of the 9-atom cover, part 57, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(10, 170)], [(9, 70)], [(8, 70)], [(6, 70)], [(14, (mkRat 7 20))], [(11, 140)], [(15, (mkRat 4 5))], [(16, (mkRat 9 10))], [(12, (mkRat 3 5))]]
/-- At leaf 17 of the 9-atom cover, part 57, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(10, 170)], [(9, 70)], [(8, 70)], [(6, 70)], [(14, (mkRat 7 20))], [(16, (mkRat 7 20))], [(4, 180)], [(15, (mkRat 9 20))], [(12, (mkRat 3 5))]]
/-- At leaf 18 of the 9-atom cover, part 57, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(10, 170)], [(9, 70)], [(8, 70)], [(7, 70)], [(14, (mkRat 7 20))], [(16, (mkRat 9 20))], [(4, 180)], [(11, 180)], [(12, (mkRat 3 5))]]
/-- At leaf 19 of the 9-atom cover, part 57, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(10, 170)], [(13, (mkRat 7 20))], [(8, 70)], [(6, 70)], [(14, (mkRat 1 2))], [(11, 140)], [(4, 160)], [(16, 100)], [(1, 120)]]
/-- At leaf 20 of the 9-atom cover, part 57, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(10, 170)], [(13, (mkRat 7 20))], [(8, 70)], [(6, 70)], [(14, (mkRat 1 2))], [(11, 140)], [(15, 160)], [(16, 180)], [(2, 240)]]
/-- At leaf 21 of the 9-atom cover, part 57, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(10, 170)], [(13, (mkRat 7 20))], [(8, 70)], [(6, 70)], [(14, (mkRat 1 2))], [(17, 70)], [(4, 180)], [(15, 90)], [(2, 240)]]
/-- At leaf 22 of the 9-atom cover, part 57, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(10, 170)], [(13, (mkRat 7 20))], [(8, 70)], [(6, 70)], [(16, (mkRat 1 2))], [(17, 120)], [(4, 180)], [(11, 180)], [(2, 240)]]
/-- At leaf 23 of the 9-atom cover, part 57, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(10, 170)], [(13, (mkRat 7 20))], [(8, 70)], [(7, 70)], [(16, (mkRat 9 20))], [(14, (mkRat 3 5))], [(4, 180)], [(11, 180)], [(2, 240)]]
/-- At leaf 24 of the 9-atom cover, part 57, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(5, (mkRat 170 3))], [(8, 70)], [(13, (mkRat 1 5))], [(6, 70)], [(9, 100)], [(11, 140), (13, (mkRat 7 30))], [(4, 160)], [(15, 100)], [(1, 120)]]
/-- At leaf 25 of the 9-atom cover, part 57, these witnesses imply membership in simplex 42 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 42 ![[(5, (mkRat 170 3))], [(8, 70)], [(13, (mkRat 1 5))], [(6, 70)], [(9, 100)], [(11, 140), (13, (mkRat 7 30))], [(16, 160)], [(15, 180)], [(2, 240)]]
/-- At leaf 26 of the 9-atom cover, part 57, these witnesses imply membership in simplex 43 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 43 ![[(5, (mkRat 170 3))], [(8, 70)], [(13, (mkRat 1 5))], [(6, 70)], [(9, 100)], [(14, (mkRat 7 30))], [(4, 180)], [(16, 90)], [(2, 240)]]
/-- At leaf 27 of the 9-atom cover, part 57, these witnesses imply membership in simplex 44 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 44 ![[(5, (mkRat 170 3))], [(8, 70)], [(13, (mkRat 1 5))], [(6, 70)], [(15, (mkRat 1 3))], [(14, (mkRat 2 5))], [(4, 180)], [(11, 180), (13, (mkRat 3 10))], [(2, 240)]]
/-- At leaf 28 of the 9-atom cover, part 57, these witnesses imply membership in simplex 45 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 45 ![[(5, (mkRat 170 3))], [(8, 70)], [(13, (mkRat 1 5))], [(16, (mkRat 7 30))], [(15, (mkRat 3 10))], [(9, 120)], [(4, 180)], [(11, 180), (13, (mkRat 3 10))], [(2, 240)]]
/-- At leaf 29 of the 9-atom cover, part 57, these witnesses imply membership in simplex 46 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 46 ![[(5, (mkRat 170 3))], [(8, 70)], [(7, 120)], [(16, (mkRat 7 15))], [(6, 90)], [(9, 120)], [(4, 180)], [(11, 180), (13, (mkRat 3 10))], [(2, 240)]]
/-- At leaf 30 of the 9-atom cover, part 57, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(3, 170)], [(9, 70)], [(8, 70)], [(7, 120)], [(13, (mkRat 9 20))], [(2, 140)], [(1, 90)], [(14, 130)], [(16, 170)]]
/-- At leaf 31 of the 9-atom cover, part 57, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(3, 170)], [(9, 70)], [(8, 70)], [(7, 120)], [(13, (mkRat 9 20))], [(2, 140)], [(6, 90)], [(15, 130)], [(16, 180)]]
/-- At leaf 32 of the 9-atom cover, part 57, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(3, 170)], [(9, 70)], [(8, 70)], [(7, 120)], [(13, (mkRat 9 20))], [(16, 70)], [(6, 90)], [(4, 180)], [(15, 120)]]
/-- At leaf 33 of the 9-atom cover, part 57, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(3, 170)], [(9, 70)], [(8, 70)], [(7, 120)], [(12, (mkRat 9 20))], [(16, 140)], [(6, 90)], [(4, 180)], [(2, 240)]]
/-- At leaf 34 of the 9-atom cover, part 57, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(3, 170)], [(9, 70)], [(8, 70)], [(7, 120)], [(16, (mkRat 9 20))], [(14, 130)], [(2, 140)], [(1, 90)], [(4, 170)]]
/-- At leaf 35 of the 9-atom cover, part 57, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(3, 170)], [(9, 70)], [(8, 70)], [(15, (mkRat 3 10))], [(16, (mkRat 7 40))], [(13, (mkRat 13 40)), (14, 65)], [(2, 140)], [(1, 90)], [(4, 170)]]
/-- At leaf 36 of the 9-atom cover, part 57, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(3, 170)], [(9, 70)], [(0, 70)], [(7, 70)], [(11, 130)], [(2, 140)], [(1, 90)], [(15, (mkRat 11 20))], [(4, 170)]]
/-- At leaf 37 of the 9-atom cover, part 57, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(3, 170)], [(9, 70)], [(8, 70)], [(11, 120)], [(6, 70)], [(2, 140)], [(16, (mkRat 4 5))], [(14, (mkRat 13 20))], [(1, 180)]]
/-- At leaf 38 of the 9-atom cover, part 57, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(3, 170)], [(9, 70)], [(8, 70)], [(11, 120)], [(13, (mkRat 7 20))], [(2, 140)], [(1, 90)], [(15, (mkRat 13 20))], [(17, (mkRat 17 20))]]
/-- At leaf 39 of the 9-atom cover, part 57, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(3, 170)], [(9, 70)], [(8, 70)], [(11, 120)], [(13, (mkRat 7 20))], [(2, 140)], [(16, (mkRat 9 20))], [(14, (mkRat 13 20))], [(17, (mkRat 9 10))]]
/-- At leaf 40 of the 9-atom cover, part 57, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(3, 170)], [(9, 70)], [(8, 70)], [(16, (mkRat 3 10))], [(13, (mkRat 7 20)), (15, (mkRat 7 40))], [(15, (mkRat 13 40))], [(2, 140)], [(1, 90)], [(4, 170)]]
/-- At leaf 41 of the 9-atom cover, part 57, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(3, 170)], [(9, 70)], [(0, 70)], [(7, 70)], [(11, 130)], [(2, 140)], [(1, 90)], [(16, (mkRat 11 20))], [(4, 170)]]
/-- At leaf 42 of the 9-atom cover, part 57, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(3, 170)], [(9, 70)], [(8, 70)], [(11, 120)], [(6, 70)], [(12, (mkRat 7 20))], [(4, 160)], [(15, (mkRat 1 2))], [(1, 120)]]
/-- At leaf 43 of the 9-atom cover, part 57, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(3, 170)], [(9, 70)], [(8, 70)], [(11, 120)], [(6, 70)], [(12, (mkRat 7 20))], [(16, (mkRat 4 5))], [(15, (mkRat 9 10))], [(14, (mkRat 3 5))]]
/-- At leaf 44 of the 9-atom cover, part 57, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(3, 170)], [(9, 70)], [(8, 70)], [(11, 120)], [(13, (mkRat 7 20))], [(12, (mkRat 7 20))], [(16, (mkRat 9 20))], [(4, 180)], [(14, (mkRat 3 5))]]
/-- At leaf 45 of the 9-atom cover, part 57, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(3, 170)], [(13, (mkRat 7 20))], [(8, 70)], [(11, 120)], [(6, 70)], [(12, (mkRat 1 2))], [(4, 160)], [(15, 100)], [(1, 120)]]
/-- At leaf 46 of the 9-atom cover, part 57, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(3, 170)], [(13, (mkRat 7 20))], [(8, 70)], [(11, 120)], [(6, 70)], [(12, (mkRat 1 2))], [(14, 160)], [(15, 180)], [(2, 240)]]
/-- At leaf 47 of the 9-atom cover, part 57, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(3, 170)], [(13, (mkRat 7 20))], [(8, 70)], [(7, 120)], [(15, (mkRat 7 10))], [(6, 90)], [(12, (mkRat 3 5))], [(4, 180)], [(2, 240)]]
/-- At leaf 48 of the 9-atom cover, part 57, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(3, 170)], [(13, (mkRat 7 20))], [(8, 70)], [(11, 120)], [(6, 70)], [(16, (mkRat 1 2))], [(14, 120)], [(4, 180)], [(2, 240)]]
/-- At leaf 49 of the 9-atom cover, part 57, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(3, 170)], [(13, (mkRat 7 20))], [(8, 70)], [(11, 120)], [(15, (mkRat 7 20))], [(16, (mkRat 9 20))], [(12, (mkRat 3 5))], [(4, 180)], [(2, 240)]]
/-- At leaf 50 of the 9-atom cover, part 57, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(5, (mkRat 170 3))], [(8, 70)], [(11, 120), (13, (mkRat 1 5))], [(6, 70)], [(9, 100)], [(13, (mkRat 7 30))], [(4, 160)], [(15, 100)], [(1, 120)]]
/-- At leaf 51 of the 9-atom cover, part 57, these witnesses imply membership in simplex 42 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 42 ![[(5, (mkRat 170 3))], [(8, 70)], [(11, 120), (13, (mkRat 1 5))], [(6, 70)], [(9, 100)], [(13, (mkRat 7 30))], [(16, 160)], [(15, 180)], [(2, 240)]]
/-- At leaf 52 of the 9-atom cover, part 57, these witnesses imply membership in simplex 43 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 43 ![[(5, (mkRat 170 3))], [(8, 70)], [(11, 120), (14, (mkRat 1 5)), (16, 60)], [(6, 70)], [(9, 100)], [(14, (mkRat 7 30))], [(4, 180)], [(16, 90)], [(2, 240)]]
/-- At leaf 53 of the 9-atom cover, part 57, these witnesses imply membership in simplex 44 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 44 ![[(5, (mkRat 170 3))], [(8, 70)], [(11, 120), (13, (mkRat 1 5))], [(6, 70)], [(15, (mkRat 1 3))], [(14, (mkRat 2 5))], [(4, 180)], [(13, (mkRat 3 10))], [(2, 240)]]
/-- At leaf 54 of the 9-atom cover, part 57, these witnesses imply membership in simplex 45 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 45 ![[(5, (mkRat 170 3))], [(8, 70)], [(11, 120), (13, (mkRat 1 5))], [(16, (mkRat 7 30))], [(15, (mkRat 3 10))], [(9, 120)], [(4, 180)], [(13, (mkRat 3 10))], [(2, 240)]]
/-- At leaf 55 of the 9-atom cover, part 57, these witnesses imply membership in simplex 46 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 46 ![[(5, (mkRat 170 3))], [(8, 70)], [(7, 120)], [(16, (mkRat 7 15))], [(6, 90)], [(9, 120)], [(4, 180)], [(13, (mkRat 3 10))], [(2, 240)]]
/-- At leaf 56 of the 9-atom cover, part 57, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, (mkRat 600 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2200 13))], [(6, (mkRat 1600 13))], [(5, (mkRat 3600 13))], [(4, (mkRat 3000 13))], [(11, (mkRat 22 13))], [(12, (mkRat 16 13))], [(0, (mkRat 2000 13))]]
/-- At leaf 57 of the 9-atom cover, part 57, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, (mkRat 600 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2200 13))], [(6, (mkRat 1600 13))], [(5, (mkRat 3600 13))], [(4, (mkRat 3000 13))], [(3, (mkRat 4400 13))], [(12, 2)], [(1, (mkRat 2000 13))]]
/-- At leaf 58 of the 9-atom cover, part 57, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, (mkRat 600 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2200 13))], [(6, (mkRat 1600 13))], [(5, (mkRat 3600 13))], [(10, (mkRat 30 13))], [(11, (mkRat 24 13))], [(3, (mkRat 3200 13))], [(0, (mkRat 2000 13))]]
/-- At leaf 59 of the 9-atom cover, part 57, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 600 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2200 13))], [(6, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(10, (mkRat 12 13))], [(4, (mkRat 2400 13))], [(3, (mkRat 3200 13))], [(0, (mkRat 2000 13))]]
/-- At leaf 60 of the 9-atom cover, part 57, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, (mkRat 600 13))], [(8, (mkRat 1600 13))], [(12, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(6, (mkRat 1600 13))], [(5, (mkRat 2400 13))], [(4, (mkRat 2400 13))], [(3, (mkRat 3200 13))], [(0, (mkRat 2000 13))]]
/-- At leaf 61 of the 9-atom cover, part 57, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(9, (mkRat 600 13))], [(2, (mkRat 1600 13))], [(12, (mkRat 1000 13))], [(7, (mkRat 1600 13))], [(6, (mkRat 1600 13))], [(5, (mkRat 2400 13))], [(4, (mkRat 2400 13))], [(3, (mkRat 3200 13))], [(0, (mkRat 2000 13))]]
/-- At leaf 62 of the 9-atom cover, part 57, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, (mkRat 400 3))], [(8, 800)], [(7, (mkRat 800 3))], [(6, 400)], [(5, (mkRat 1600 3))], [(11, (mkRat 19 6))], [(12, (mkRat 13 6))], [(1, (mkRat 1100 3))], [(0, 300)]]
/-- At leaf 63 of the 9-atom cover, part 57, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, (mkRat 400 3))], [(8, 800)], [(7, (mkRat 800 3))], [(6, 400)], [(5, (mkRat 1600 3))], [(4, (mkRat 1900 3))], [(12, (mkRat 14 3))], [(2, (mkRat 1100 3))], [(0, 300)]]
/-- At leaf 64 of the 9-atom cover, part 57, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, (mkRat 400 3))], [(8, 800)], [(7, (mkRat 800 3))], [(6, 400)], [(10, (mkRat 8 3))], [(11, (mkRat 5 3))], [(4, (mkRat 1300 3))], [(1, (mkRat 1100 3))], [(0, 300)]]
/-- At leaf 65 of the 9-atom cover, part 57, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 400 3))], [(8, 800)], [(7, (mkRat 800 3))], [(11, 4)], [(10, 3)], [(5, (mkRat 1000 3))], [(4, (mkRat 1300 3))], [(1, (mkRat 1100 3))], [(0, 300)]]
/-- At leaf 66 of the 9-atom cover, part 57, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, (mkRat 400 3))], [(8, 800)], [(12, (mkRat 8 3))], [(11, (mkRat 5 3))], [(6, 300)], [(5, (mkRat 1000 3))], [(4, (mkRat 1300 3))], [(1, (mkRat 1100 3))], [(0, 300)]]
/-- At leaf 67 of the 9-atom cover, part 57, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(9, (mkRat 400 3))], [(3, (mkRat 800 3))], [(12, (mkRat 5 3))], [(7, (mkRat 500 3))], [(6, 300)], [(5, (mkRat 1000 3))], [(4, (mkRat 1300 3))], [(1, (mkRat 1100 3))], [(0, 300)]]
/-- At leaf 68 of the 9-atom cover, part 57, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, (mkRat 2000 17))], [(8, (mkRat 500 17))], [(7, (mkRat 800 17))], [(2, (mkRat 1500 17))], [(5, (mkRat 1200 17))], [(4, (mkRat 2400 17))], [(3, (mkRat 1000 17))], [(11, (mkRat 8 17))], [(0, (mkRat 500 17))]]
/-- At leaf 69 of the 9-atom cover, part 57, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, (mkRat 2000 17))], [(8, (mkRat 500 17))], [(7, (mkRat 800 17))], [(2, (mkRat 1500 17))], [(5, (mkRat 1200 17))], [(4, (mkRat 2400 17))], [(12, (mkRat 10 17))], [(11, (mkRat 7 17))], [(1, (mkRat 1000 17))]]
/-- At leaf 70 of the 9-atom cover, part 57, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, (mkRat 2000 17))], [(8, (mkRat 500 17))], [(7, (mkRat 800 17))], [(2, (mkRat 1500 17))], [(5, (mkRat 1200 17))], [(10, (mkRat 8 17))], [(12, (mkRat 5 17))], [(3, (mkRat 700 17))], [(1, (mkRat 1000 17))]]
/-- At leaf 71 of the 9-atom cover, part 57, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 2000 17))], [(8, (mkRat 500 17))], [(7, (mkRat 800 17))], [(2, (mkRat 1500 17))], [(12, (mkRat 12 17))], [(10, (mkRat 9 17))], [(4, (mkRat 1500 17))], [(3, (mkRat 700 17))], [(1, (mkRat 1000 17))]]
/-- At leaf 72 of the 9-atom cover, part 57, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, (mkRat 2000 17))], [(8, (mkRat 500 17))], [(7, (mkRat 800 17))], [(11, (mkRat 15 34))], [(5, (mkRat 900 17))], [(4, (mkRat 1500 17))], [(3, (mkRat 700 17))], [(12, (mkRat 9 34))], [(1, (mkRat 1000 17))]]
/-- At leaf 73 of the 9-atom cover, part 57, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(9, (mkRat 2000 17))], [(8, (mkRat 500 17))], [(12, (mkRat 8 17))], [(11, (mkRat 5 17))], [(5, (mkRat 900 17))], [(4, (mkRat 1500 17))], [(3, (mkRat 700 17))], [(2, (mkRat 900 17))], [(1, (mkRat 1000 17))]]
/-- At leaf 74 of the 9-atom cover, part 57, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(6, (mkRat 2000 51))], [(12, (mkRat 11 51))], [(8, (mkRat 500 17))], [(7, (mkRat 500 17))], [(5, (mkRat 900 17))], [(4, (mkRat 1500 17))], [(3, (mkRat 700 17))], [(2, (mkRat 900 17))], [(1, (mkRat 1000 17))]]
/-- At leaf 75 of the 9-atom cover, part 57, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, (mkRat 400 3))], [(8, 400)], [(7, (mkRat 800 3))], [(6, 300)], [(5, (mkRat 500 3))], [(4, 500)], [(10, 600)], [(11, 500)], [(0, 300)]]
/-- At leaf 76 of the 9-atom cover, part 57, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, (mkRat 400 3))], [(8, 400)], [(7, (mkRat 800 3))], [(6, 300)], [(5, (mkRat 500 3))], [(4, 500)], [(3, 600)], [(11, 400)], [(1, 300)]]
/-- At leaf 77 of the 9-atom cover, part 57, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf77 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, (mkRat 400 3))], [(8, 400)], [(7, (mkRat 800 3))], [(6, 300)], [(5, (mkRat 500 3))], [(11, 500)], [(10, 400)], [(3, 500)], [(0, 300)]]
/-- At leaf 78 of the 9-atom cover, part 57, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf78 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 400 3))], [(2, 400)], [(11, 300)], [(7, (mkRat 800 3))], [(6, 300)], [(5, (mkRat 500 3))], [(4, 400)], [(3, 500)], [(0, 300)]]
/-- At leaf 79 of the 9-atom cover, part 57, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf79 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, 30)], [(4, 70)], [(8, 70)], [(3, 40)], [(2, 100)], [(11, (mkRat 4 5))], [(6, 150)], [(5, 110)], [(0, 190)]]
/-- At leaf 80 of the 9-atom cover, part 57, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf80 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, 30)], [(4, 70)], [(8, 70)], [(3, 40)], [(10, (mkRat 1 2))], [(6, 150)], [(5, 110)], [(11, (mkRat 13 20))], [(1, 190)]]
/-- At leaf 81 of the 9-atom cover, part 57, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf81 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, 30)], [(4, 70)], [(8, 70)], [(11, 40)], [(6, 150)], [(5, 110)], [(10, (mkRat 7 20))], [(2, 130)], [(1, 190)]]
/-- At leaf 82 of the 9-atom cover, part 57, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf82 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, 30)], [(7, 70)], [(8, 70)], [(6, 150)], [(5, 110)], [(11, 100)], [(3, 70)], [(2, 130)], [(1, 190)]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 9-atom cover, part 57. -/
noncomputable def simplexGroup01 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15]
/-- The list of simplices charged together as group 2 of the 9-atom cover, part 57. -/
noncomputable def simplexGroup02 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20, quadratureSimplex21, quadratureSimplex22, quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27, quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31]
/-- The list of simplices charged together as group 3 of the 9-atom cover, part 57. -/
noncomputable def simplexGroup03 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36, quadratureSimplex37, quadratureSimplex38, quadratureSimplex39, quadratureSimplex40, quadratureSimplex41, quadratureSimplex42, quadratureSimplex43, quadratureSimplex44, quadratureSimplex45, quadratureSimplex46]
/-- Affine form for split 1 of table row 229 in the 9-atom cover, part 57, with opposite signs on the two branches. -/
noncomputable def certificate229Cut01 : CubeRootCellForm 8 :=
  ![-1, 0, 1, 1, 0, 0, -1, 0, 0]
/-- Affine cut subtree 2 assigning points of row 229 to simplices in the 9-atom cover, part 57. -/
noncomputable def certificate229Cover02 : CubeRootPolytopeCutTree 8 :=
  .split ![-69, -69, 331, 531, -69, 331, -669, -69, -69]
        (.split coordinateRow77
          (.split ![-131, 69, -531, 69, 69, 69, 69, 69, 69]
            (.split ![-131, 69, -131, -331, 69, -331, 469, 69, 69]
              (.split ![0, 0, -1, 1, 0, 1, -1, 0, 0]
                (coverLeaf0)
                (coverLeaf1))
              (.split ![131, -69, 331, 131, -69, 131, -269, -69, -69]
                (coverLeaf2)
                (coverLeaf3)))
            (.split ![131, -69, 231, 231, -69, -69, -69, -69, -69]
              (.split coordinateRow78
                (coverLeaf4)
                (coverLeaf5))
              (.split ![131, -69, 231, 231, -69, 231, -369, -69, -69]
                (coverLeaf6)
                (coverLeaf7))))
          (.split coordinateRow78
            (.split coordinateRow79
              (.split coordinateRow80
                (coverLeaf8)
                (coverLeaf9))
              (.split ![-69, -69, 331, 531, -69, -269, -69, -69, -69]
                (coverLeaf10)
                (coverLeaf11)))
            (.split coordinateRow80
              (coverLeaf12)
              (.split ![-1, 0, 1, 1, 0, -1, 0, 0, 0]
                (coverLeaf13)
                (coverLeaf14)))))
        (.split ![-69, -69, 331, 531, -69, 331, -269, -269, -269]
          (.split ![-69, -69, 331, 531, -69, 331, -269, -469, -69]
            (.split ![69, 69, -531, -331, 69, -131, 469, 69, 69]
              (.split ![69, 69, -531, -331, 69, -331, 669, 69, 69]
                (coverLeaf15)
                (coverLeaf16))
              (.split coordinateRow77
                (coverLeaf17)
                (coverLeaf18)))
            (.split coordinateRow81
              (.split coordinateRow82
                (coverLeaf19)
                (coverLeaf20))
              (.split coordinateRow77
                (.split ![-2, 0, 1, 3, 0, 1, -1, -2, 0]
                  (coverLeaf21)
                  (coverLeaf22))
                (coverLeaf23))))
          (.split coordinateRow83
            (.split coordinateRow82
              (coverLeaf24)
              (.split coordinateRow81
                (coverLeaf25)
                (coverLeaf26)))
            (.split coordinateRow84
              (coverLeaf27)
              (.split coordinateRow85
                (coverLeaf28)
                (coverLeaf29)))))
/-- Affine cut subtree 3 assigning points of row 229 to simplices in the 9-atom cover, part 57. -/
noncomputable def certificate229Cover03 : CubeRootPolytopeCutTree 8 :=
  .split ![531, -69, -269, -69, -69, 331, 331, -469, -69]
        (.split coordinateRow86
          (.split ![-1, 1, 1, -1, 0, 1, -1, 0, 0]
            (.split ![1, -1, -1, 1, 0, 1, -1, 0, 0]
              (.split ![1, -1, -1, 1, 0, 0, 0, 0, 0]
                (coverLeaf30)
                (coverLeaf31))
              (.split ![1, -1, -1, 1, 0, 1, 1, -2, 0]
                (coverLeaf32)
                (coverLeaf33)))
            (.split coordinateRow78
              (.split ![131, 331, 131, -469, -69, 331, -69, -69, -69]
                (coverLeaf34)
                (coverLeaf35))
              (coverLeaf36)))
          (.split coordinateRow79
            (.split ![-531, 69, 269, 69, 69, 69, -331, 69, 69]
              (.split coordinateRow87
                (coverLeaf37)
                (.split ![531, -69, -269, -69, -69, 131, 131, -69, -69]
                  (coverLeaf38)
                  (coverLeaf39)))
              (.split coordinateRow78
                (coverLeaf40)
                (coverLeaf41)))
            (.split ![-531, 69, 69, 269, 69, -331, 69, 69, 69]
              (coverLeaf42)
              (.split coordinateRow87
                (coverLeaf43)
                (coverLeaf44)))))
        (.split ![531, -69, -269, -69, -69, 331, 331, -269, -269]
          (.split coordinateRow81
            (.split coordinateRow82
              (coverLeaf45)
              (coverLeaf46))
            (.split coordinateRow86
              (coverLeaf47)
              (.split coordinateRow87
                (coverLeaf48)
                (coverLeaf49))))
          (.split coordinateRow83
            (.split coordinateRow82
              (coverLeaf50)
              (.split coordinateRow81
                (coverLeaf51)
                (coverLeaf52)))
            (.split coordinateRow84
              (coverLeaf53)
              (.split coordinateRow85
                (coverLeaf54)
                (coverLeaf55)))))
/-- Affine cut subtree 1 assigning points of row 229 to simplices in the 9-atom cover, part 57. -/
noncomputable def certificate229Cover01 : CubeRootPolytopeCutTree 8 := .split certificate229Cut01 certificate229Cover02 certificate229Cover03
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 229 in the 9-atom cover, part 57. -/
noncomputable def certificate229 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 229, [.subset 29, .gapLower 2, .gapLower 6, .subset 97, .gapLower 5, .subset 27, .gapLower 0, .subset 39, .gapLower 3, .gapLower 7, .subset 44],
    (simplexGroup01 ++
      simplexGroup02 ++
      simplexGroup03),
    certificate229Cover01⟩
/-- The list of simplices charged together as group 4 of the 9-atom cover, part 57. -/
noncomputable def simplexGroup04 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex47, quadratureSimplex48, quadratureSimplex49, quadratureSimplex50, quadratureSimplex51, quadratureSimplex52]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 230 in the 9-atom cover, part 57. -/
noncomputable def certificate230 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 230, [.gapLower 1, .subset 15, .subset 23, .gapLower 5, .gapLower 4, .subset 50, .gapLower 2, .gapLower 6, .subset 273, .subset 262],
    (simplexGroup04),
    .split ![-69, 31, -169, -69, 131, 131, -169, 31, 31]
      (.split ![-69, 31, -169, -69, 31, 231, -169, 31, 31]
        (.split coordinateRow110
          (coverLeaf56)
          (coverLeaf57))
        (coverLeaf58))
      (.split ![0, -1, -1, 0, 0, 0, -1, 1, 1]
        (coverLeaf59)
        (.split ![0, -1, -1, 0, 0, 0, 0, 0, 1]
          (coverLeaf60)
          (coverLeaf61)))⟩
/-- The list of simplices charged together as group 5 of the 9-atom cover, part 57. -/
noncomputable def simplexGroup05 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex53, quadratureSimplex54, quadratureSimplex55, quadratureSimplex56, quadratureSimplex57, quadratureSimplex58]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 231 in the 9-atom cover, part 57. -/
noncomputable def certificate231 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 231, [.gapLower 2, .gapLower 1, .subset 15, .subset 23, .gapLower 0, .gapLower 6, .gapLower 4, .gapLower 7, .subset 81, .subset 56],
    (simplexGroup05),
    .split ![131, -169, -169, -69, 31, 31, 231, -169, 31]
      (.split ![131, -169, -169, -69, 31, 31, 31, 31, 31]
        (.split coordinateRow110
          (coverLeaf62)
          (coverLeaf63))
        (coverLeaf64))
      (.split ![131, -169, -169, -69, 131, -69, 231, -169, 31]
        (coverLeaf65)
        (.split ![131, -169, -169, -69, 131, -69, 231, -69, -69]
          (coverLeaf66)
          (coverLeaf67)))⟩
/-- The list of simplices charged together as group 6 of the 9-atom cover, part 57. -/
noncomputable def simplexGroup06 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex59, quadratureSimplex60, quadratureSimplex61, quadratureSimplex62, quadratureSimplex63, quadratureSimplex64, quadratureSimplex65]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 232 in the 9-atom cover, part 57. -/
noncomputable def certificate232 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 232, [.subset 15, .gapLower 6, .gapLower 0, .gapLower 1, .gapLower 5, .gapLower 4, .subset 23, .gapLower 7, .gapLower 2, .subset 49],
    (simplexGroup06),
    .split ![-69, 31, -169, -69, 31, 331, -69, -169, 31]
      (.split ![-69, -69, -69, -69, 31, 31, 231, -169, 31]
        (coverLeaf68)
        (.split ![-69, 31, -169, -69, 31, 31, 231, -169, 31]
          (coverLeaf69)
          (coverLeaf70)))
      (.split ![131, -169, -169, -69, 131, 231, -69, -169, 31]
        (.split ![-69, 31, -169, -69, 131, 231, -69, -169, 31]
          (coverLeaf71)
          (coverLeaf72))
        (.split ![131, -169, -169, -69, 131, 231, -69, -69, -69]
          (coverLeaf73)
          (coverLeaf74)))⟩
/-- The list of simplices charged together as group 7 of the 9-atom cover, part 57. -/
noncomputable def simplexGroup07 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex66, quadratureSimplex67, quadratureSimplex68, quadratureSimplex69]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 234 in the 9-atom cover, part 57. -/
noncomputable def certificate234 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 234, [.subset 259, .subset 384, .subset 23, .gapLower 1, .gapLower 0, .subset 112, .gapLower 2, .gapLower 4, .subset 145, .gapLower 5],
    (simplexGroup07),
    .split ![-1, 0, -1, 0, 0, 0, 0, 1, 0]
      (.split ![1, 1, 0, 0, 0, 0, 0, -1, 0]
        (coverLeaf75)
        (coverLeaf76))
      (.split ![0, -1, -1, 0, 0, 0, 0, 1, 0]
        (coverLeaf77)
        (coverLeaf78))⟩
/-- The list of simplices charged together as group 8 of the 9-atom cover, part 57. -/
noncomputable def simplexGroup08 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex70, quadratureSimplex71, quadratureSimplex72, quadratureSimplex73]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 246 in the 9-atom cover, part 57. -/
noncomputable def certificate246 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 246, [.subset 15, .gapLower 2, .gapLower 1, .subset 259, .subset 134, .gapLower 4, .gapLower 3, .subset 384, .gapLower 5, .subset 193],
    (simplexGroup08),
    .split ![131, 331, 131, -69, -69, -69, -69, -69, -69]
      (.split ![131, 131, 331, -69, -69, -69, -69, -69, -69]
        (coverLeaf79)
        (coverLeaf80))
      (.split ![0, 1, 1, 0, 0, 0, 0, 0, -1]
        (coverLeaf81)
        (coverLeaf82))⟩

end LeanGoldbach.CubeRootNinePolytopePart57
