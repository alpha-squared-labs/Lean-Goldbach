/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part19.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart19

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- At leaf 19 of the 9-atom cover, part 19, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(1, 140)], [(10, 80)], [(7, 80)], [(9, 70)], [(12, (mkRat 13 20))], [(15, 120)], [(14, (mkRat 11 20))], [(5, 140)], [(4, 210)]]
/-- At leaf 20 of the 9-atom cover, part 19, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(1, 140)], [(10, 80)], [(7, 80)], [(15, (mkRat 7 20))], [(13, (mkRat 3 10))], [(12, (mkRat 3 5))], [(11, (mkRat 11 20))], [(5, 140)], [(4, 210)]]
/-- At leaf 21 of the 9-atom cover, part 19, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(1, 140)], [(10, 80)], [(14, 80)], [(15, (mkRat 7 20))], [(9, 60)], [(12, (mkRat 3 5))], [(11, (mkRat 11 20))], [(5, 140)], [(4, 210)]]
/-- At leaf 22 of the 9-atom cover, part 19, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(1, 140)], [(15, 80)], [(14, 70)], [(7, 70)], [(9, 60)], [(12, (mkRat 3 5))], [(11, (mkRat 11 20))], [(5, 140)], [(4, 210)]]
/-- At leaf 23 of the 9-atom cover, part 19, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(3, 70)], [(15, 60)], [(10, 70)], [(7, 70)], [(9, 60)], [(12, (mkRat 3 5))], [(11, (mkRat 11 20))], [(5, 140)], [(4, 210)]]
/-- At leaf 24 of the 9-atom cover, part 19, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(1, 140)], [(10, 80)], [(13, 80)], [(16, 70)], [(14, 60)], [(12, (mkRat 3 10))], [(6, 110)], [(5, 140)], [(4, 210)]]
/-- At leaf 25 of the 9-atom cover, part 19, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(1, 140)], [(10, 80)], [(15, 80)], [(16, 70)], [(9, 60)], [(12, (mkRat 3 10))], [(6, 110)], [(5, 140)], [(4, 210)]]
/-- At leaf 26 of the 9-atom cover, part 19, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(1, 140)], [(16, 80)], [(15, 70)], [(13, 70)], [(9, 60)], [(12, (mkRat 3 10))], [(6, 110)], [(5, 140)], [(4, 210)]]
/-- At leaf 27 of the 9-atom cover, part 19, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(3, 70)], [(16, 60)], [(10, 70)], [(13, 70)], [(9, 60)], [(12, (mkRat 3 10))], [(6, 110)], [(5, 140)], [(4, 210)]]
/-- At leaf 28 of the 9-atom cover, part 19, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(1, 140)], [(10, 80)], [(13, 80)], [(9, 70)], [(12, (mkRat 7 20))], [(6, 120)], [(5, 160)], [(16, (mkRat 2 5))], [(2, 70)]]
/-- At leaf 29 of the 9-atom cover, part 19, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(1, 140)], [(10, 80)], [(13, 80)], [(9, 70)], [(12, (mkRat 7 20))], [(6, 120)], [(15, (mkRat 2 5))], [(16, (mkRat 7 20))], [(4, 210)]]
/-- At leaf 30 of the 9-atom cover, part 19, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(1, 140)], [(10, 80)], [(13, 80)], [(9, 70)], [(12, (mkRat 7 20))], [(16, (mkRat 3 5))], [(15, (mkRat 11 20))], [(5, 140)], [(4, 210)]]
/-- At leaf 31 of the 9-atom cover, part 19, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(1, 140)], [(10, 80)], [(13, 80)], [(9, 70)], [(14, 70)], [(16, (mkRat 3 10))], [(6, 110)], [(5, 140)], [(4, 210)]]
/-- At leaf 32 of the 9-atom cover, part 19, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(8, 140)], [(10, 80)], [(9, 70)], [(7, 70)], [(6, 120)], [(5, 160)], [(15, (mkRat 2 5))], [(16, (mkRat 7 20))], [(13, 110)]]
/-- At leaf 33 of the 9-atom cover, part 19, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(8, 140)], [(10, 80)], [(9, 70)], [(7, 70)], [(6, 120)], [(5, 160)], [(4, 240)], [(16, (mkRat 13 40))], [(2, 55)]]
/-- At leaf 34 of the 9-atom cover, part 19, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(8, 140)], [(10, 80)], [(9, 70)], [(7, 70)], [(6, 120)], [(16, (mkRat 2 5))], [(15, (mkRat 7 20))], [(4, 210)], [(13, 110)]]
/-- At leaf 35 of the 9-atom cover, part 19, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(8, 140)], [(10, 80)], [(9, 70)], [(7, 70)], [(14, (mkRat 3 5))], [(16, (mkRat 11 20))], [(5, 140)], [(4, 210)], [(13, 110)]]
/-- At leaf 36 of the 9-atom cover, part 19, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(8, 140)], [(10, 80)], [(9, 70)], [(16, 70)], [(14, (mkRat 3 10))], [(6, 110)], [(5, 140)], [(4, 210)], [(13, 110)]]
/-- At leaf 37 of the 9-atom cover, part 19, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(8, 140)], [(10, 80)], [(15, 70)], [(16, 60)], [(7, 60)], [(6, 110)], [(5, 140)], [(4, 210)], [(13, 110)]]
/-- At leaf 38 of the 9-atom cover, part 19, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(8, 140)], [(16, 80)], [(15, 70)], [(9, 60)], [(7, 60)], [(6, 110)], [(5, 140)], [(4, 210)], [(13, 110)]]
/-- At leaf 39 of the 9-atom cover, part 19, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(3, 70)], [(16, 60)], [(10, 70)], [(9, 60)], [(7, 60)], [(6, 110)], [(5, 140)], [(4, 210)], [(13, 110)]]
/-- At leaf 40 of the 9-atom cover, part 19, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(10, (mkRat 1000 3))], [(8, (mkRat 700 3))], [(11, 300)], [(7, (mkRat 1000 3))], [(2, (mkRat 1000 3))], [(12, (mkRat 1300 3))], [(0, (mkRat 1700 3))], [(16, 2)], [(3, (mkRat 1100 3))]]
/-- At leaf 41 of the 9-atom cover, part 19, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(10, (mkRat 1000 3))], [(8, (mkRat 700 3))], [(11, 300)], [(7, (mkRat 1000 3))], [(2, (mkRat 1000 3))], [(12, (mkRat 1300 3))], [(15, (mkRat 17 6))], [(16, (mkRat 8 3))], [(14, (mkRat 2200 3))]]
/-- At leaf 42 of the 9-atom cover, part 19, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(10, (mkRat 1000 3))], [(8, (mkRat 700 3))], [(11, 300)], [(7, (mkRat 1000 3))], [(2, (mkRat 1000 3))], [(16, (mkRat 13 6))], [(15, 2)], [(0, (mkRat 1600 3))], [(14, (mkRat 2200 3))]]
/-- At leaf 43 of the 9-atom cover, part 19, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(10, (mkRat 1000 3))], [(8, (mkRat 700 3))], [(11, 300)], [(7, (mkRat 1000 3))], [(13, (mkRat 1000 3))], [(16, (mkRat 3 2))], [(12, 400)], [(0, (mkRat 1600 3))], [(14, (mkRat 2200 3))]]
/-- At leaf 44 of the 9-atom cover, part 19, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(10, (mkRat 1000 3))], [(8, (mkRat 700 3))], [(11, 300)], [(7, (mkRat 1000 3))], [(6, (mkRat 1000 3))], [(9, (mkRat 1300 3))], [(16, (mkRat 17 6))], [(17, (mkRat 8 3))], [(14, 500)]]
/-- At leaf 45 of the 9-atom cover, part 19, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(10, (mkRat 1000 3))], [(8, (mkRat 700 3))], [(11, 300)], [(7, (mkRat 1000 3))], [(6, (mkRat 1000 3))], [(9, (mkRat 1300 3))], [(15, (mkRat 1700 3))], [(17, (mkRat 8 3))], [(3, 500)]]
/-- At leaf 46 of the 9-atom cover, part 19, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(10, (mkRat 1000 3))], [(8, (mkRat 700 3))], [(11, 300)], [(7, (mkRat 1000 3))], [(6, (mkRat 1000 3))], [(17, (mkRat 13 6))], [(16, 2)], [(15, (mkRat 1600 3))], [(14, 500)]]
/-- At leaf 47 of the 9-atom cover, part 19, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(10, (mkRat 1000 3))], [(8, (mkRat 700 3))], [(11, 300)], [(7, (mkRat 1000 3))], [(13, (mkRat 1000 3))], [(17, (mkRat 3 2))], [(9, 400)], [(15, (mkRat 1600 3))], [(14, 500)]]
/-- At leaf 48 of the 9-atom cover, part 19, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(5, (mkRat 1000 3))], [(8, (mkRat 700 3))], [(11, 300)], [(7, (mkRat 1000 3))], [(6, (mkRat 1000 3))], [(15, 300)], [(9, (mkRat 1300 3))], [(17, (mkRat 8 3))], [(3, 500)]]
/-- At leaf 49 of the 9-atom cover, part 19, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(5, (mkRat 1000 3))], [(8, (mkRat 700 3))], [(11, 300)], [(7, (mkRat 1000 3))], [(6, (mkRat 1000 3))], [(15, 300)], [(16, (mkRat 13 6))], [(17, 2)], [(0, 500)]]
/-- At leaf 50 of the 9-atom cover, part 19, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(5, (mkRat 1000 3))], [(8, (mkRat 700 3))], [(11, 300)], [(7, (mkRat 1000 3))], [(6, (mkRat 1000 3))], [(17, (mkRat 3 2))], [(16, (mkRat 4 3))], [(9, 400)], [(0, 500)]]
/-- At leaf 51 of the 9-atom cover, part 19, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(5, (mkRat 1000 3))], [(8, (mkRat 700 3))], [(11, 300)], [(7, (mkRat 1000 3))], [(13, (mkRat 1000 3)), (15, (mkRat 1000 3))], [(17, (mkRat 3 2))], [(15, (mkRat 800 3))], [(9, 400)], [(0, 500)]]
/-- At leaf 52 of the 9-atom cover, part 19, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(10, (mkRat 1000 3))], [(8, (mkRat 700 3))], [(11, 300)], [(17, (mkRat 1000 3))], [(13, 300)], [(2, 300)], [(12, 400)], [(0, (mkRat 1600 3))], [(15, (mkRat 2200 3))]]
/-- At leaf 53 of the 9-atom cover, part 19, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(10, (mkRat 1000 3))], [(8, (mkRat 700 3))], [(16, 300)], [(17, (mkRat 800 3))], [(7, 300)], [(2, 300)], [(12, 400)], [(0, (mkRat 1600 3))], [(15, (mkRat 2200 3))]]
/-- At leaf 54 of the 9-atom cover, part 19, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(10, (mkRat 1000 3))], [(17, (mkRat 7 6))], [(16, 200)], [(11, (mkRat 800 3))], [(7, 300)], [(2, 300)], [(12, 400)], [(0, (mkRat 1600 3))], [(15, (mkRat 2200 3))]]
/-- At leaf 55 of the 9-atom cover, part 19, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(4, (mkRat 1000 3))], [(17, (mkRat 3 2))], [(8, 200)], [(11, (mkRat 800 3))], [(7, 300)], [(2, 300)], [(12, 400)], [(0, (mkRat 1600 3))], [(15, (mkRat 2200 3))]]
/-- At leaf 56 of the 9-atom cover, part 19, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(10, (mkRat 1000 3))], [(8, (mkRat 700 3))], [(11, 300)], [(17, (mkRat 1000 3))], [(13, 300)], [(6, 300)], [(9, 400)], [(14, (mkRat 1600 3))], [(15, 500)]]
/-- At leaf 57 of the 9-atom cover, part 19, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(10, (mkRat 1000 3))], [(8, (mkRat 700 3))], [(16, 300)], [(17, (mkRat 800 3))], [(7, 300)], [(6, 300)], [(9, 400)], [(14, (mkRat 1600 3))], [(15, 500)]]
/-- At leaf 58 of the 9-atom cover, part 19, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(10, (mkRat 1000 3))], [(17, (mkRat 7 6))], [(16, 200)], [(11, (mkRat 800 3))], [(7, 300)], [(6, 300)], [(9, 400)], [(14, (mkRat 1600 3))], [(15, 500)]]
/-- At leaf 59 of the 9-atom cover, part 19, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(4, (mkRat 1000 3))], [(17, (mkRat 3 2))], [(8, 200)], [(11, (mkRat 800 3))], [(7, 300)], [(6, 300)], [(9, 400)], [(14, (mkRat 1600 3))], [(15, 500)]]
/-- At leaf 60 of the 9-atom cover, part 19, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(5, (mkRat 1000 3))], [(8, (mkRat 700 3))], [(11, 300)], [(7, (mkRat 1000 3))], [(6, (mkRat 1000 3))], [(16, (mkRat 3 2))], [(6, (mkRat 800 3)), (13, (mkRat 800 3))], [(9, 400)], [(0, 500)]]
/-- At leaf 61 of the 9-atom cover, part 19, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(5, (mkRat 1000 3))], [(8, (mkRat 700 3))], [(11, 300)], [(7, (mkRat 1000 3))], [(17, (mkRat 1000 3))], [(16, (mkRat 3 2))], [(14, (mkRat 800 3))], [(9, 400)], [(0, 500)]]
/-- At leaf 62 of the 9-atom cover, part 19, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(5, (mkRat 1000 3))], [(8, (mkRat 700 3))], [(11, 300)], [(15, (mkRat 1000 3))], [(17, 300)], [(6, 300)], [(14, (mkRat 800 3))], [(9, 400)], [(0, 500)]]
/-- At leaf 63 of the 9-atom cover, part 19, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(5, (mkRat 1000 3))], [(8, (mkRat 700 3))], [(16, 300)], [(15, (mkRat 800 3))], [(7, 300)], [(6, 300)], [(14, (mkRat 800 3))], [(9, 400)], [(0, 500)]]
/-- At leaf 64 of the 9-atom cover, part 19, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(5, (mkRat 1000 3))], [(17, (mkRat 7 6))], [(16, 200)], [(11, (mkRat 800 3))], [(7, 300)], [(6, 300)], [(14, (mkRat 800 3))], [(9, 400)], [(0, 500)]]
/-- At leaf 65 of the 9-atom cover, part 19, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(4, (mkRat 1000 3))], [(17, (mkRat 3 2))], [(8, 200)], [(11, (mkRat 800 3))], [(7, 300)], [(6, 300)], [(14, (mkRat 800 3))], [(9, 400)], [(0, 500)]]
/-- At leaf 66 of the 9-atom cover, part 19, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(10, (mkRat 1000 3))], [(8, (mkRat 700 3))], [(11, 300)], [(13, (mkRat 1000 3))], [(2, (mkRat 1000 3))], [(0, (mkRat 1700 3))], [(9, 800)], [(16, (mkRat 7 4))], [(3, (mkRat 950 3))]]
/-- At leaf 67 of the 9-atom cover, part 19, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(10, (mkRat 1000 3))], [(8, (mkRat 700 3))], [(11, 300)], [(13, (mkRat 1000 3))], [(2, (mkRat 1000 3))], [(0, (mkRat 1700 3))], [(15, 2)], [(16, (mkRat 11 6))], [(12, (mkRat 1900 3))]]
/-- At leaf 68 of the 9-atom cover, part 19, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(10, (mkRat 1000 3))], [(8, (mkRat 700 3))], [(11, 300)], [(13, (mkRat 1000 3))], [(2, (mkRat 1000 3))], [(16, (mkRat 17 6))], [(15, (mkRat 8 3))], [(9, (mkRat 2200 3))], [(12, (mkRat 1900 3))]]
/-- At leaf 69 of the 9-atom cover, part 19, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(10, (mkRat 1000 3))], [(8, (mkRat 700 3))], [(11, 300)], [(13, (mkRat 1000 3))], [(14, (mkRat 1000 3))], [(16, (mkRat 3 2))], [(0, (mkRat 1600 3))], [(9, (mkRat 2200 3))], [(12, (mkRat 1900 3))]]
/-- At leaf 70 of the 9-atom cover, part 19, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(10, (mkRat 1000 3))], [(8, (mkRat 700 3))], [(11, 300)], [(16, (mkRat 1000 3))], [(14, 300)], [(2, 300)], [(0, (mkRat 1600 3))], [(9, (mkRat 2200 3))], [(12, (mkRat 1900 3))]]
/-- At leaf 71 of the 9-atom cover, part 19, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(10, (mkRat 1000 3))], [(8, (mkRat 700 3))], [(15, 300)], [(16, (mkRat 800 3))], [(13, 300)], [(2, 300)], [(0, (mkRat 1600 3))], [(9, (mkRat 2200 3))], [(12, (mkRat 1900 3))]]
/-- At leaf 72 of the 9-atom cover, part 19, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(10, (mkRat 1000 3))], [(16, (mkRat 7 6))], [(15, 200)], [(11, (mkRat 800 3))], [(13, 300)], [(2, 300)], [(0, (mkRat 1600 3))], [(9, (mkRat 2200 3))], [(12, (mkRat 1900 3))]]
/-- At leaf 73 of the 9-atom cover, part 19, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(4, (mkRat 1000 3))], [(16, (mkRat 3 2))], [(8, 200)], [(11, (mkRat 800 3))], [(13, 300)], [(2, 300)], [(0, (mkRat 1600 3))], [(9, (mkRat 2200 3))], [(12, (mkRat 1900 3))]]
/-- At leaf 74 of the 9-atom cover, part 19, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(10, (mkRat 1000 3))], [(1, (mkRat 700 3))], [(11, 300)], [(2, (mkRat 1000 3))], [(0, (mkRat 1700 3))], [(9, 800)], [(13, 600)], [(16, (mkRat 7 4))], [(3, (mkRat 950 3))]]
/-- At leaf 75 of the 9-atom cover, part 19, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(10, (mkRat 1000 3))], [(1, (mkRat 700 3))], [(11, 300)], [(2, (mkRat 1000 3))], [(0, (mkRat 1700 3))], [(9, 800)], [(15, (mkRat 3 2))], [(16, (mkRat 4 3))], [(7, (mkRat 1900 3))]]
/-- At leaf 76 of the 9-atom cover, part 19, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(10, (mkRat 1000 3))], [(1, (mkRat 700 3))], [(11, 300)], [(2, (mkRat 1000 3))], [(0, (mkRat 1700 3))], [(16, 2)], [(15, (mkRat 11 6))], [(13, (mkRat 1600 3))], [(7, (mkRat 1900 3))]]
/-- At leaf 77 of the 9-atom cover, part 19, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf77 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(10, (mkRat 1000 3))], [(1, (mkRat 700 3))], [(11, 300)], [(2, (mkRat 1000 3))], [(14, (mkRat 17 6))], [(16, (mkRat 8 3))], [(9, (mkRat 2200 3))], [(13, (mkRat 1600 3))], [(7, (mkRat 1900 3))]]
/-- At leaf 78 of the 9-atom cover, part 19, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf78 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(10, (mkRat 1000 3))], [(1, (mkRat 700 3))], [(11, 300)], [(16, (mkRat 1000 3))], [(14, (mkRat 3 2))], [(0, (mkRat 1600 3))], [(9, (mkRat 2200 3))], [(13, (mkRat 1600 3))], [(7, (mkRat 1900 3))]]
/-- At leaf 79 of the 9-atom cover, part 19, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf79 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(10, (mkRat 1000 3))], [(1, (mkRat 700 3))], [(15, 300)], [(16, (mkRat 800 3))], [(2, 300)], [(0, (mkRat 1600 3))], [(9, (mkRat 2200 3))], [(13, (mkRat 1600 3))], [(7, (mkRat 1900 3))]]
/-- At leaf 80 of the 9-atom cover, part 19, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf80 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(10, (mkRat 1000 3))], [(16, (mkRat 7 6))], [(15, 200)], [(11, (mkRat 800 3))], [(2, 300)], [(0, (mkRat 1600 3))], [(9, (mkRat 2200 3))], [(13, (mkRat 1600 3))], [(7, (mkRat 1900 3))]]
/-- At leaf 81 of the 9-atom cover, part 19, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf81 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(4, (mkRat 1000 3))], [(16, (mkRat 3 2))], [(1, 200)], [(11, (mkRat 800 3))], [(2, 300)], [(0, (mkRat 1600 3))], [(9, (mkRat 2200 3))], [(13, (mkRat 1600 3))], [(7, (mkRat 1900 3))]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 9-atom cover, part 19. -/
noncomputable def simplexGroup01 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15]
/-- The list of simplices charged together as group 2 of the 9-atom cover, part 19. -/
noncomputable def simplexGroup02 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20, quadratureSimplex21, quadratureSimplex22, quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27, quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31]
/-- The list of simplices charged together as group 3 of the 9-atom cover, part 19. -/
noncomputable def simplexGroup03 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36, quadratureSimplex37, quadratureSimplex38, quadratureSimplex39]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 75 in the 9-atom cover, part 19. -/
noncomputable def certificate75 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 75, [.subset 79, .subset 131, .subset 63, .subset 62, .gapLower 1, .gapLower 2, .gapLower 0, .subset 99, .subset 160, .gapLower 7, .gapLower 3],
    (simplexGroup01 ++
      simplexGroup02 ++
      simplexGroup03),
    .split ![131, 531, -69, -69, -69, -69, 131, -69, -69]
      (.split ![131, 531, -269, 131, -69, -69, 131, -69, -69]
        (.split coordinateRow70
          (.split coordinateRow71
            (.split ![131, 131, 131, 131, -469, -469, 531, -69, -69]
              (coverLeaf0)
              (coverLeaf1))
            (.split coordinateRow72
              (coverLeaf2)
              (coverLeaf3)))
          (.split coordinateRow73
            (.split coordinateRow74
              (coverLeaf4)
              (coverLeaf5))
            (.split coordinateRow75
              (coverLeaf6)
              (coverLeaf7))))
        (.split coordinateRow70
          (.split ![131, 331, -69, 131, -269, -269, 331, -69, -69]
            (.split coordinateRow72
              (coverLeaf8)
              (coverLeaf9))
            (.split coordinateRow71
              (coverLeaf10)
              (coverLeaf11)))
          (.split coordinateRow73
            (.split coordinateRow74
              (coverLeaf12)
              (coverLeaf13))
            (.split coordinateRow75
              (coverLeaf14)
              (coverLeaf15)))))
      (.split ![331, 331, -69, -69, -69, -69, 131, -69, -69]
        (.split coordinateRow70
          (.split coordinateRow72
            (.split coordinateRow71
              (coverLeaf16)
              (coverLeaf17))
            (.split coordinateRow76
              (coverLeaf18)
              (coverLeaf19)))
          (.split coordinateRow73
            (.split coordinateRow74
              (coverLeaf20)
              (coverLeaf21))
            (.split coordinateRow75
              (coverLeaf22)
              (coverLeaf23))))
        (.split ![1, 1, 0, 0, 0, -1, 0, 0, 0]
          (.split coordinateRow76
            (.split coordinateRow73
              (.split ![0, 1, 0, -1, 1, 1, -1, 1, -1]
                (coverLeaf24)
                (coverLeaf25))
              (.split coordinateRow75
                (coverLeaf26)
                (coverLeaf27)))
            (.split coordinateRow72
              (.split coordinateRow71
                (coverLeaf28)
                (coverLeaf29))
              (.split coordinateRow70
                (coverLeaf30)
                (coverLeaf31))))
          (.split ![-69, 131, -69, -269, 131, 531, -69, -69, -69]
            (.split ![-269, 331, -469, 131, 131, 531, -69, -69, -69]
              (.split ![269, 269, -131, -131, -131, -531, 69, 69, 69]
                (coverLeaf32)
                (coverLeaf33))
              (.split ![-269, 331, -69, -269, 131, 531, -69, -69, -69]
                (coverLeaf34)
                (coverLeaf35)))
            (.split ![-1, 0, 0, -1, 1, 2, -1, 1, -1]
              (.split ![-1, 0, 0, -1, 1, 2, -1, 0, 0]
                (coverLeaf36)
                (coverLeaf37))
              (.split ![-1, 0, 0, 0, 0, 2, -1, 1, -1]
                (coverLeaf38)
                (coverLeaf39))))))⟩
/-- The list of simplices charged together as group 4 of the 9-atom cover, part 19. -/
noncomputable def simplexGroup04 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex40, quadratureSimplex41, quadratureSimplex42, quadratureSimplex43, quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47, quadratureSimplex48, quadratureSimplex49, quadratureSimplex50, quadratureSimplex51, quadratureSimplex52, quadratureSimplex53, quadratureSimplex54, quadratureSimplex55]
/-- The list of simplices charged together as group 5 of the 9-atom cover, part 19. -/
noncomputable def simplexGroup05 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex56, quadratureSimplex57, quadratureSimplex58, quadratureSimplex59, quadratureSimplex60, quadratureSimplex61, quadratureSimplex62, quadratureSimplex63, quadratureSimplex64, quadratureSimplex65, quadratureSimplex66, quadratureSimplex67, quadratureSimplex68, quadratureSimplex69, quadratureSimplex70, quadratureSimplex71]
/-- The list of simplices charged together as group 6 of the 9-atom cover, part 19. -/
noncomputable def simplexGroup06 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex72, quadratureSimplex73, quadratureSimplex74, quadratureSimplex75, quadratureSimplex76, quadratureSimplex77, quadratureSimplex78, quadratureSimplex79]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 76 in the 9-atom cover, part 19. -/
noncomputable def certificate76 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 76, [.gapLower 0, .subset 79, .subset 83, .subset 63, .subset 62, .subset 160, .subset 145, .gapLower 2, .subset 135, .gapLower 1, .subset 97, .gapLower 7],
    (simplexGroup04 ++
      simplexGroup05 ++
      simplexGroup06),
    .split ![0, 0, -1, 0, 0, 0, -1, 1, 0]
      (.split ![1, 1, 0, 1, 0, 1, 0, -1, 0]
        (.split coordinateRow152
          (.split coordinateRow153
            (.split coordinateRow154
              (coverLeaf40)
              (coverLeaf41))
            (.split ![331, 331, -69, 131, 131, 131, 131, -269, -69]
              (coverLeaf42)
              (coverLeaf43)))
          (.split coordinateRow155
            (.split coordinateRow156
              (.split ![-131, 69, -131, -131, -131, -131, 269, -131, 69]
                (coverLeaf44)
                (coverLeaf45))
              (.split coordinateRow157
                (coverLeaf46)
                (coverLeaf47)))
            (.split coordinateRow157
              (.split coordinateRow156
                (coverLeaf48)
                (coverLeaf49))
              (.split coordinateRow158
                (coverLeaf50)
                (coverLeaf51)))))
        (.split coordinateRow155
          (.split coordinateRow152
            (.split coordinateRow159
              (.split coordinateRow160
                (coverLeaf52)
                (coverLeaf53))
              (.split coordinateRow161
                (coverLeaf54)
                (coverLeaf55)))
            (.split coordinateRow159
              (.split coordinateRow160
                (coverLeaf56)
                (coverLeaf57))
              (.split coordinateRow161
                (coverLeaf58)
                (coverLeaf59))))
          (.split ![0, 1, 1, 0, 0, 1, -1, 0, 0]
            (.split coordinateRow158
              (coverLeaf60)
              (.split ![0, 1, 0, 1, 0, 1, -1, 0, 0]
                (coverLeaf61)
                (coverLeaf62)))
            (.split ![0, 1, 1, 0, 0, 1, -1, 1, -1]
              (coverLeaf63)
              (.split ![-131, 69, 69, 69, 69, 269, -131, 69, -131]
                (coverLeaf64)
                (coverLeaf65))))))
      (.split ![0, 0, 0, -1, 0, 0, -1, 1, 0]
        (.split coordinateRow162
          (.split coordinateRow154
            (.split coordinateRow163
              (coverLeaf66)
              (coverLeaf67))
            (.split coordinateRow153
              (coverLeaf68)
              (coverLeaf69)))
          (.split coordinateRow159
            (.split coordinateRow160
              (coverLeaf70)
              (coverLeaf71))
            (.split coordinateRow161
              (coverLeaf72)
              (coverLeaf73))))
        (.split coordinateRow153
          (.split coordinateRow163
            (.split ![131, 131, 531, -269, 131, 131, -69, -69, -69]
              (coverLeaf74)
              (coverLeaf75))
            (.split coordinateRow154
              (coverLeaf76)
              (coverLeaf77)))
          (.split ![1, 1, 1, 1, 0, 1, 1, -1, -1]
            (.split coordinateRow162
              (coverLeaf78)
              (coverLeaf79))
            (.split coordinateRow161
              (coverLeaf80)
              (coverLeaf81)))))⟩

end LeanGoldbach.CubeRootNinePolytopePart19
