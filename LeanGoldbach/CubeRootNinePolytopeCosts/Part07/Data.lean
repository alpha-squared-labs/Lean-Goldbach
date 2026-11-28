/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part07.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart07

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- At leaf 26 of the 9-atom cover, part 7, these witnesses imply membership in simplex 51 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 51 ![[(11, 300)], [(2, (mkRat 700 3))], [(5, (mkRat 800 3))], [(12, 300)], [(8, (mkRat 800 3))], [(17, (mkRat 1400 3))], [(19, 3)], [(9, (mkRat 1900 3))], [(14, (mkRat 10 3))]]
/-- At leaf 27 of the 9-atom cover, part 7, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(11, 300)], [(10, (mkRat 700 3))], [(15, (mkRat 3 2))], [(19, (mkRat 800 3))], [(12, 300)], [(8, (mkRat 800 3))], [(17, 500)], [(13, (mkRat 19 6))], [(16, (mkRat 10 3))]]
/-- At leaf 28 of the 9-atom cover, part 7, these witnesses imply membership in simplex 42 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 42 ![[(11, 300)], [(2, (mkRat 700 3))], [(19, (mkRat 800 3))], [(18, (mkRat 3 2))], [(12, 300)], [(8, (mkRat 800 3))], [(17, 500)], [(13, (mkRat 19 6))], [(16, (mkRat 10 3))]]
/-- At leaf 29 of the 9-atom cover, part 7, these witnesses imply membership in simplex 46 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 46 ![[(11, 300)], [(2, (mkRat 700 3))], [(15, (mkRat 4 3))], [(12, 300)], [(8, (mkRat 800 3))], [(18, (mkRat 7 3))], [(19, (mkRat 5 2))], [(13, (mkRat 19 6))], [(16, (mkRat 10 3))]]
/-- At leaf 30 of the 9-atom cover, part 7, these witnesses imply membership in simplex 48 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 48 ![[(11, 300)], [(2, (mkRat 700 3))], [(15, (mkRat 4 3))], [(12, 300)], [(8, (mkRat 800 3))], [(17, (mkRat 1400 3))], [(19, 3)], [(9, (mkRat 1900 3))], [(16, (mkRat 10 3))]]
/-- At leaf 31 of the 9-atom cover, part 7, these witnesses imply membership in simplex 58 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 58 ![[(0, 300)], [(2, (mkRat 700 3))], [(15, (mkRat 4 3)), (16, (mkRat 4 3))], [(12, 300)], [(8, (mkRat 800 3))], [(16, (mkRat 13 6))], [(17, (mkRat 7 3))], [(18, 500)], [(3, (mkRat 1900 3))]]
/-- At leaf 32 of the 9-atom cover, part 7, these witnesses imply membership in simplex 59 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 59 ![[(0, 300)], [(2, (mkRat 700 3))], [(15, (mkRat 4 3)), (16, (mkRat 4 3))], [(12, 300)], [(8, (mkRat 800 3))], [(16, (mkRat 13 6))], [(14, (mkRat 7 3))], [(18, 600)], [(9, (mkRat 1900 3))]]
/-- At leaf 33 of the 9-atom cover, part 7, these witnesses imply membership in simplex 67 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 67 ![[(0, 300)], [(10, (mkRat 700 3))], [(15, (mkRat 3 2)), (16, (mkRat 3 2))], [(18, (mkRat 800 3))], [(12, 300)], [(8, (mkRat 800 3))], [(14, (mkRat 5 2))], [(16, (mkRat 7 3))], [(3, (mkRat 1900 3))]]
/-- At leaf 34 of the 9-atom cover, part 7, these witnesses imply membership in simplex 60 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 60 ![[(0, 300)], [(2, (mkRat 700 3))], [(15, (mkRat 2 3)), (17, (mkRat 2 3)), (18, (mkRat 400 3))], [(12, 300)], [(8, (mkRat 800 3))], [(19, (mkRat 1300 3))], [(14, (mkRat 5 2))], [(17, (mkRat 7 3))], [(3, (mkRat 1900 3))]]
/-- At leaf 35 of the 9-atom cover, part 7, these witnesses imply membership in simplex 63 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 63 ![[(0, 300)], [(2, (mkRat 700 3))], [(18, (mkRat 800 3))], [(19, 300)], [(12, 300)], [(8, (mkRat 800 3))], [(14, (mkRat 5 2))], [(16, (mkRat 7 3))], [(3, (mkRat 1900 3))]]
/-- At leaf 36 of the 9-atom cover, part 7, these witnesses imply membership in simplex 58 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 58 ![[(0, 300)], [(2, (mkRat 700 3))], [(16, (mkRat 800 3))], [(12, 300)], [(8, (mkRat 800 3))], [(15, (mkRat 13 6)), (16, (mkRat 1300 3))], [(17, (mkRat 7 3))], [(18, 500)], [(3, (mkRat 1900 3))]]
/-- At leaf 37 of the 9-atom cover, part 7, these witnesses imply membership in simplex 59 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 59 ![[(0, 300)], [(2, (mkRat 700 3))], [(16, (mkRat 800 3))], [(12, 300)], [(8, (mkRat 800 3))], [(15, (mkRat 13 6)), (16, (mkRat 1300 3))], [(14, (mkRat 7 3))], [(18, 600)], [(9, (mkRat 1900 3))]]
/-- At leaf 38 of the 9-atom cover, part 7, these witnesses imply membership in simplex 67 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 67 ![[(0, 300)], [(10, (mkRat 700 3))], [(16, 300)], [(18, (mkRat 800 3))], [(12, 300)], [(8, (mkRat 800 3))], [(14, (mkRat 5 2))], [(15, (mkRat 7 3)), (16, (mkRat 1400 3))], [(3, (mkRat 1900 3))]]
/-- At leaf 39 of the 9-atom cover, part 7, these witnesses imply membership in simplex 60 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 60 ![[(0, 300)], [(2, (mkRat 700 3))], [(16, (mkRat 800 3))], [(12, 300)], [(8, (mkRat 800 3))], [(19, (mkRat 1300 3))], [(14, (mkRat 5 2))], [(17, (mkRat 7 3))], [(3, (mkRat 1900 3))]]
/-- At leaf 40 of the 9-atom cover, part 7, these witnesses imply membership in simplex 63 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 63 ![[(0, 300)], [(2, (mkRat 700 3))], [(18, (mkRat 800 3))], [(19, 300)], [(12, 300)], [(8, (mkRat 800 3))], [(14, (mkRat 5 2))], [(15, (mkRat 7 6)), (17, (mkRat 7 6)), (18, (mkRat 700 3))], [(3, (mkRat 1900 3))]]
/-- At leaf 41 of the 9-atom cover, part 7, these witnesses imply membership in simplex 78 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 78 ![[(1, 300)], [(10, (mkRat 700 3))], [(19, (mkRat 800 3))], [(12, 300)], [(8, (mkRat 800 3))], [(5, 500)], [(13, (mkRat 7 3))], [(17, 500)], [(3, (mkRat 2000 3))]]
/-- At leaf 42 of the 9-atom cover, part 7, these witnesses imply membership in simplex 72 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 72 ![[(1, 300)], [(2, (mkRat 700 3))], [(12, 300)], [(8, (mkRat 800 3))], [(19, (mkRat 1300 3))], [(5, 500)], [(18, (mkRat 7 3))], [(17, 500)], [(3, (mkRat 2000 3))]]
/-- At leaf 43 of the 9-atom cover, part 7, these witnesses imply membership in simplex 74 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 74 ![[(1, 300)], [(2, (mkRat 700 3))], [(12, 300)], [(8, (mkRat 800 3))], [(13, (mkRat 13 6)), (18, (mkRat 13 6))], [(9, 500)], [(19, (mkRat 5 2))], [(18, (mkRat 8 3))], [(3, (mkRat 2000 3))]]
/-- At leaf 44 of the 9-atom cover, part 7, these witnesses imply membership in simplex 76 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 76 ![[(1, 300)], [(2, (mkRat 700 3))], [(12, 300)], [(8, (mkRat 800 3))], [(15, (mkRat 13 6))], [(19, (mkRat 7 3))], [(9, 500)], [(17, (mkRat 1600 3))], [(3, (mkRat 2000 3))]]
/-- At leaf 45 of the 9-atom cover, part 7, these witnesses imply membership in simplex 79 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 79 ![[(1, 300)], [(10, (mkRat 700 3))], [(19, (mkRat 800 3))], [(12, 300)], [(8, (mkRat 800 3))], [(5, 500)], [(15, (mkRat 7 3))], [(17, (mkRat 1900 3))], [(16, (mkRat 2000 3))]]
/-- At leaf 46 of the 9-atom cover, part 7, these witnesses imply membership in simplex 73 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 73 ![[(1, 300)], [(2, (mkRat 700 3))], [(12, 300)], [(8, (mkRat 800 3))], [(19, (mkRat 1300 3))], [(5, 500)], [(18, (mkRat 7 3))], [(17, (mkRat 1900 3))], [(16, (mkRat 2000 3))]]
/-- At leaf 47 of the 9-atom cover, part 7, these witnesses imply membership in simplex 75 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 75 ![[(1, 300)], [(2, (mkRat 700 3))], [(12, 300)], [(8, (mkRat 800 3))], [(15, (mkRat 13 6))], [(18, (mkRat 7 3))], [(19, 500)], [(17, (mkRat 1900 3))], [(16, (mkRat 2000 3))]]
/-- At leaf 48 of the 9-atom cover, part 7, these witnesses imply membership in simplex 77 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 77 ![[(1, 300)], [(2, (mkRat 700 3))], [(12, 300)], [(8, (mkRat 800 3))], [(15, (mkRat 13 6))], [(5, (mkRat 1400 3))], [(19, 600)], [(9, (mkRat 1900 3))], [(16, (mkRat 2000 3))]]
/-- At leaf 49 of the 9-atom cover, part 7, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(11, 300)], [(10, (mkRat 700 3))], [(5, 300)], [(15, (mkRat 800 3))], [(12, 300)], [(4, (mkRat 800 3))], [(16, (mkRat 5 3))], [(18, (mkRat 7 3))], [(13, (mkRat 17 6))]]
/-- At leaf 50 of the 9-atom cover, part 7, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(11, 300)], [(10, (mkRat 700 3))], [(5, 300)], [(15, (mkRat 800 3))], [(12, 300)], [(17, (mkRat 800 3))], [(18, (mkRat 11 6))], [(16, (mkRat 5 3))], [(3, (mkRat 1700 3))]]
/-- At leaf 51 of the 9-atom cover, part 7, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(11, 300)], [(10, (mkRat 700 3))], [(5, 300)], [(15, (mkRat 800 3))], [(18, 300)], [(17, 400)], [(4, (mkRat 1100 3))], [(16, (mkRat 5 3))], [(3, (mkRat 1700 3))]]
/-- At leaf 52 of the 9-atom cover, part 7, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(11, 300)], [(10, (mkRat 700 3))], [(6, 300)], [(15, (mkRat 800 3))], [(12, 400)], [(4, (mkRat 1100 3))], [(16, (mkRat 5 3))], [(18, 400)], [(3, (mkRat 1700 3))]]
/-- At leaf 53 of the 9-atom cover, part 7, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(11, 300)], [(10, (mkRat 700 3))], [(5, 300)], [(18, (mkRat 4 3))], [(16, (mkRat 3 2))], [(12, 300)], [(17, (mkRat 4 3)), (18, (mkRat 4 3))], [(14, (mkRat 1100 3))], [(3, (mkRat 1700 3))]]
/-- At leaf 54 of the 9-atom cover, part 7, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(11, 300)], [(10, (mkRat 700 3))], [(9, 300)], [(15, 300)], [(12, 300)], [(8, (mkRat 800 3))], [(19, (mkRat 5 3))], [(14, (mkRat 1300 3))], [(3, (mkRat 1700 3))]]
/-- At leaf 55 of the 9-atom cover, part 7, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(11, 300)], [(10, (mkRat 700 3))], [(9, 300)], [(15, 300)], [(12, 300)], [(17, (mkRat 4 3))], [(19, (mkRat 11 6))], [(18, (mkRat 13 6))], [(3, (mkRat 1700 3))]]
/-- At leaf 56 of the 9-atom cover, part 7, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(11, 300)], [(10, (mkRat 700 3))], [(5, 300)], [(17, (mkRat 4 3)), (19, (mkRat 800 3))], [(16, (mkRat 3 2))], [(12, 300)], [(19, (mkRat 800 3))], [(14, (mkRat 1100 3))], [(3, (mkRat 1700 3))]]
/-- At leaf 57 of the 9-atom cover, part 7, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(11, 300)], [(10, (mkRat 700 3))], [(5, 300)], [(20, (mkRat 4 3))], [(16, (mkRat 3 2))], [(18, 300)], [(19, 400)], [(8, (mkRat 1100 3))], [(3, (mkRat 1700 3))]]
/-- At leaf 58 of the 9-atom cover, part 7, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(11, 300)], [(10, (mkRat 700 3))], [(9, 300)], [(15, 300)], [(18, 300), (20, (mkRat 3 2))], [(17, 2)], [(8, (mkRat 1100 3))], [(20, (mkRat 13 6))], [(3, (mkRat 1700 3))]]
/-- At leaf 59 of the 9-atom cover, part 7, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(11, 300)], [(10, (mkRat 700 3))], [(9, 300)], [(15, 300)], [(19, (mkRat 3 2))], [(17, 2)], [(8, (mkRat 1100 3))], [(18, (mkRat 1300 3)), (19, (mkRat 13 6))], [(3, (mkRat 1700 3))]]
/-- At leaf 60 of the 9-atom cover, part 7, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(11, 300)], [(10, (mkRat 700 3))], [(6, 300)], [(15, (mkRat 800 3))], [(12, 400)], [(8, (mkRat 1100 3))], [(20, 2)], [(16, (mkRat 13 6))], [(3, (mkRat 1700 3))]]
/-- At leaf 61 of the 9-atom cover, part 7, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(11, 300)], [(10, (mkRat 700 3))], [(6, 300)], [(19, (mkRat 4 3))], [(20, (mkRat 3 2))], [(12, 400)], [(8, (mkRat 1100 3))], [(18, (mkRat 1300 3))], [(3, (mkRat 1700 3))]]
/-- At leaf 62 of the 9-atom cover, part 7, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(11, 300)], [(7, (mkRat 700 3))], [(15, (mkRat 800 3))], [(18, (mkRat 3 2))], [(12, 300)], [(4, (mkRat 800 3))], [(17, (mkRat 5 3))], [(19, (mkRat 7 3))], [(13, (mkRat 17 6))]]
/-- At leaf 63 of the 9-atom cover, part 7, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(11, 300)], [(7, (mkRat 700 3))], [(15, (mkRat 800 3))], [(18, (mkRat 3 2))], [(12, 300)], [(20, (mkRat 800 3))], [(19, (mkRat 11 6))], [(17, (mkRat 5 3))], [(3, (mkRat 1700 3))]]
/-- At leaf 64 of the 9-atom cover, part 7, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(11, 300)], [(7, (mkRat 700 3))], [(15, (mkRat 800 3))], [(18, (mkRat 3 2))], [(16, 300)], [(20, 400)], [(4, (mkRat 1100 3))], [(17, (mkRat 5 3))], [(3, (mkRat 1700 3))]]
/-- At leaf 65 of the 9-atom cover, part 7, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(11, 300)], [(7, (mkRat 700 3))], [(5, (mkRat 800 3))], [(12, 300)], [(4, (mkRat 800 3))], [(18, (mkRat 3 2))], [(9, (mkRat 1000 3))], [(19, (mkRat 7 3))], [(13, (mkRat 17 6))]]
/-- At leaf 66 of the 9-atom cover, part 7, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(11, 300)], [(7, (mkRat 700 3))], [(5, (mkRat 800 3))], [(12, 300)], [(20, (mkRat 800 3))], [(18, (mkRat 3 2))], [(19, (mkRat 11 6))], [(9, (mkRat 1000 3))], [(3, (mkRat 1700 3))]]
/-- At leaf 67 of the 9-atom cover, part 7, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(11, 300)], [(7, (mkRat 700 3))], [(5, (mkRat 800 3))], [(16, 300)], [(20, 400)], [(18, (mkRat 3 2))], [(4, (mkRat 1100 3))], [(9, (mkRat 1000 3))], [(3, (mkRat 1700 3))]]
/-- At leaf 68 of the 9-atom cover, part 7, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(11, 300)], [(7, (mkRat 700 3))], [(15, (mkRat 800 3))], [(9, 300)], [(12, 300)], [(8, (mkRat 800 3))], [(18, (mkRat 5 3))], [(14, (mkRat 1300 3))], [(3, (mkRat 1700 3))]]
/-- At leaf 69 of the 9-atom cover, part 7, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(11, 300)], [(7, (mkRat 700 3))], [(15, (mkRat 800 3))], [(9, 300)], [(12, 300)], [(19, (mkRat 4 3))], [(18, (mkRat 11 6))], [(17, (mkRat 13 6))], [(3, (mkRat 1700 3))]]
/-- At leaf 70 of the 9-atom cover, part 7, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(11, 300)], [(7, (mkRat 700 3))], [(15, (mkRat 800 3))], [(9, 300)], [(16, 300), (17, (mkRat 3 2))], [(19, 2)], [(8, (mkRat 1100 3))], [(17, (mkRat 13 6))], [(3, (mkRat 1700 3))]]
/-- At leaf 71 of the 9-atom cover, part 7, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(11, 300)], [(7, (mkRat 700 3))], [(15, (mkRat 800 3))], [(18, (mkRat 3 2))], [(12, 400)], [(4, (mkRat 1100 3))], [(19, (mkRat 5 3))], [(16, 400)], [(3, (mkRat 1700 3))]]
/-- At leaf 72 of the 9-atom cover, part 7, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(11, 300)], [(7, (mkRat 700 3))], [(15, (mkRat 800 3))], [(18, (mkRat 3 2))], [(12, 400)], [(8, (mkRat 1100 3))], [(17, 2)], [(19, (mkRat 13 6))], [(3, (mkRat 1700 3))]]
/-- At leaf 73 of the 9-atom cover, part 7, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(11, 300)], [(7, (mkRat 700 3))], [(6, (mkRat 800 3))], [(12, 400)], [(18, (mkRat 3 2))], [(4, (mkRat 1100 3))], [(19, (mkRat 1000 3))], [(16, 400)], [(3, (mkRat 1700 3))]]
/-- At leaf 74 of the 9-atom cover, part 7, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(11, 300)], [(7, (mkRat 700 3))], [(6, (mkRat 800 3))], [(12, 400)], [(18, (mkRat 3 2))], [(20, (mkRat 11 6))], [(9, 400)], [(19, (mkRat 1300 3))], [(3, (mkRat 1700 3))]]
/-- At leaf 75 of the 9-atom cover, part 7, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(11, 300)], [(7, (mkRat 700 3))], [(6, (mkRat 800 3))], [(12, 400)], [(8, 300)], [(20, (mkRat 11 6))], [(9, 400)], [(4, (mkRat 1300 3))], [(3, (mkRat 1700 3))]]
/-- At leaf 76 of the 9-atom cover, part 7, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(11, 300)], [(7, (mkRat 700 3))], [(15, (mkRat 800 3))], [(9, 300)], [(12, 300)], [(8, (mkRat 800 3))], [(18, (mkRat 5 3))], [(14, (mkRat 1300 3))], [(3, (mkRat 1700 3))]]
/-- At leaf 77 of the 9-atom cover, part 7, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf77 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(11, 300)], [(7, (mkRat 700 3))], [(15, (mkRat 800 3))], [(9, 300)], [(12, 300)], [(19, (mkRat 4 3))], [(18, (mkRat 11 6))], [(16, (mkRat 1300 3)), (17, (mkRat 13 6))], [(3, (mkRat 1700 3))]]
/-- At leaf 78 of the 9-atom cover, part 7, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf78 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(11, 300)], [(7, (mkRat 700 3))], [(15, (mkRat 800 3))], [(9, 300)], [(17, (mkRat 3 2))], [(19, 2)], [(8, (mkRat 1100 3))], [(16, (mkRat 1300 3)), (17, (mkRat 13 6))], [(3, (mkRat 1700 3))]]
/-- At leaf 79 of the 9-atom cover, part 7, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf79 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(11, 300)], [(10, (mkRat 700 3))], [(5, 300)], [(17, (mkRat 800 3))], [(12, 300)], [(4, (mkRat 800 3))], [(18, (mkRat 5 3))], [(14, (mkRat 1400 3)), (18, (mkRat 7 3))], [(13, (mkRat 17 6))]]
/-- At leaf 80 of the 9-atom cover, part 7, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf80 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(11, 300)], [(10, (mkRat 700 3))], [(5, 300)], [(19, (mkRat 4 3))], [(18, (mkRat 3 2))], [(12, 300)], [(8, (mkRat 800 3))], [(14, (mkRat 1400 3))], [(16, (mkRat 1700 3))]]
/-- At leaf 81 of the 9-atom cover, part 7, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf81 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(11, 300)], [(10, (mkRat 700 3))], [(9, 300)], [(17, 300)], [(12, 300)], [(8, (mkRat 800 3))], [(19, (mkRat 5 3))], [(14, (mkRat 1400 3))], [(16, (mkRat 1700 3))]]
/-- At leaf 82 of the 9-atom cover, part 7, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf82 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(11, 300)], [(7, (mkRat 700 3))], [(17, (mkRat 800 3))], [(19, (mkRat 3 2))], [(12, 300)], [(4, (mkRat 800 3))], [(18, (mkRat 5 3))], [(14, (mkRat 1400 3)), (18, (mkRat 7 3))], [(13, (mkRat 17 6))]]
/-- At leaf 83 of the 9-atom cover, part 7, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf83 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(11, 300)], [(7, (mkRat 700 3))], [(5, (mkRat 800 3))], [(12, 300)], [(4, (mkRat 800 3))], [(19, (mkRat 3 2))], [(9, (mkRat 1000 3))], [(9, (mkRat 1400 3)), (14, (mkRat 1400 3)), (19, (mkRat 7 3))], [(13, (mkRat 17 6))]]
/-- At leaf 84 of the 9-atom cover, part 7, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf84 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(11, 300)], [(7, (mkRat 700 3))], [(17, (mkRat 800 3))], [(9, 300)], [(12, 300)], [(8, (mkRat 800 3))], [(18, (mkRat 5 3))], [(14, (mkRat 1400 3))], [(16, (mkRat 1700 3))]]
/-- At leaf 85 of the 9-atom cover, part 7, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf85 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(11, 300)], [(10, (mkRat 700 3))], [(5, 300)], [(17, (mkRat 4 3))], [(13, (mkRat 3 2))], [(12, 300)], [(8, (mkRat 800 3))], [(15, (mkRat 1400 3))], [(16, (mkRat 2000 3))]]
/-- At leaf 86 of the 9-atom cover, part 7, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf86 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(11, 300)], [(10, (mkRat 700 3))], [(9, 300)], [(18, 300)], [(12, 300)], [(8, (mkRat 800 3))], [(17, (mkRat 5 3))], [(15, (mkRat 1400 3))], [(16, (mkRat 2000 3))]]
/-- At leaf 87 of the 9-atom cover, part 7, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf87 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(11, 300)], [(2, (mkRat 700 3))], [(18, (mkRat 800 3))], [(9, 300)], [(12, 300)], [(8, (mkRat 800 3))], [(13, (mkRat 5 3))], [(15, (mkRat 1400 3))], [(16, (mkRat 2000 3))]]
/-- At leaf 88 of the 9-atom cover, part 7, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf88 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(11, 300)], [(10, (mkRat 700 3))], [(9, 300)], [(16, 300)], [(12, 300)], [(8, (mkRat 800 3))], [(18, (mkRat 5 3))], [(15, (mkRat 1600 3))], [(3, (mkRat 2000 3))]]
/-- At leaf 89 of the 9-atom cover, part 7, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf89 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(11, 300)], [(10, (mkRat 700 3))], [(17, (mkRat 3 2))], [(16, (mkRat 800 3))], [(12, 300)], [(8, (mkRat 800 3))], [(19, (mkRat 5 2))], [(13, (mkRat 8 3))], [(3, (mkRat 2000 3))]]
/-- At leaf 90 of the 9-atom cover, part 7, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf90 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(11, 300)], [(10, (mkRat 700 3))], [(17, (mkRat 3 2))], [(18, (mkRat 4 3))], [(19, (mkRat 3 2))], [(12, 300)], [(8, (mkRat 800 3))], [(15, (mkRat 1600 3))], [(3, (mkRat 2000 3))]]
/-- At leaf 91 of the 9-atom cover, part 7, these witnesses imply membership in simplex 80 from the active inequalities. -/
noncomputable def coverLeaf91 : CubeRootPolytopeCutTree 8 :=
  .simplex 80 ![[(1, 300)], [(10, (mkRat 700 3))], [(16, (mkRat 800 3))], [(12, 300)], [(8, (mkRat 800 3))], [(18, 500)], [(17, (mkRat 5 2))], [(13, (mkRat 8 3))], [(3, (mkRat 2000 3))]]
/-- At leaf 92 of the 9-atom cover, part 7, these witnesses imply membership in simplex 81 from the active inequalities. -/
noncomputable def coverLeaf92 : CubeRootPolytopeCutTree 8 :=
  .simplex 81 ![[(1, 300)], [(10, (mkRat 700 3))], [(9, (mkRat 800 3))], [(18, 300)], [(12, 300)], [(8, (mkRat 800 3))], [(17, (mkRat 5 2))], [(5, (mkRat 1600 3))], [(3, (mkRat 2000 3))]]
/-- At leaf 93 of the 9-atom cover, part 7, these witnesses imply membership in simplex 43 from the active inequalities. -/
noncomputable def coverLeaf93 : CubeRootPolytopeCutTree 8 :=
  .simplex 43 ![[(11, 300)], [(2, (mkRat 700 3))], [(16, (mkRat 800 3))], [(19, (mkRat 3 2))], [(12, 300)], [(8, (mkRat 800 3))], [(18, (mkRat 5 2))], [(13, (mkRat 8 3))], [(3, (mkRat 2000 3))]]
/-- At leaf 94 of the 9-atom cover, part 7, these witnesses imply membership in simplex 47 from the active inequalities. -/
noncomputable def coverLeaf94 : CubeRootPolytopeCutTree 8 :=
  .simplex 47 ![[(11, 300)], [(2, (mkRat 700 3))], [(17, (mkRat 4 3))], [(12, 300)], [(8, (mkRat 800 3))], [(19, (mkRat 7 3))], [(9, 500)], [(13, (mkRat 8 3))], [(3, (mkRat 2000 3))]]
/-- At leaf 95 of the 9-atom cover, part 7, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf95 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(11, 300)], [(2, (mkRat 700 3))], [(16, (mkRat 800 3))], [(9, 300)], [(12, 300)], [(8, (mkRat 800 3))], [(18, (mkRat 5 3))], [(15, (mkRat 1600 3))], [(3, (mkRat 2000 3))]]
/-- At leaf 96 of the 9-atom cover, part 7, these witnesses imply membership in simplex 74 from the active inequalities. -/
noncomputable def coverLeaf96 : CubeRootPolytopeCutTree 8 :=
  .simplex 74 ![[(1, 300)], [(2, (mkRat 700 3))], [(12, 300)], [(8, (mkRat 800 3))], [(16, (mkRat 1300 3))], [(9, 500)], [(18, (mkRat 5 2))], [(13, (mkRat 8 3)), (16, (mkRat 1600 3))], [(3, (mkRat 2000 3))]]
/-- At leaf 97 of the 9-atom cover, part 7, these witnesses imply membership in simplex 76 from the active inequalities. -/
noncomputable def coverLeaf97 : CubeRootPolytopeCutTree 8 :=
  .simplex 76 ![[(1, 300)], [(2, (mkRat 700 3))], [(12, 300)], [(8, (mkRat 800 3))], [(17, (mkRat 13 6))], [(18, (mkRat 7 3))], [(9, 500)], [(13, (mkRat 8 3)), (17, (mkRat 8 3))], [(3, (mkRat 2000 3))]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 9-atom cover, part 7. -/
noncomputable def simplexGroup01 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15]
/-- The list of simplices charged together as group 2 of the 9-atom cover, part 7. -/
noncomputable def simplexGroup02 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20, quadratureSimplex21, quadratureSimplex22, quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27, quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31]
/-- The list of simplices charged together as group 3 of the 9-atom cover, part 7. -/
noncomputable def simplexGroup03 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36, quadratureSimplex37, quadratureSimplex38, quadratureSimplex39, quadratureSimplex40, quadratureSimplex41, quadratureSimplex42, quadratureSimplex43, quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47]
/-- The list of simplices charged together as group 4 of the 9-atom cover, part 7. -/
noncomputable def simplexGroup04 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex48, quadratureSimplex49, quadratureSimplex50, quadratureSimplex51, quadratureSimplex52, quadratureSimplex53, quadratureSimplex54, quadratureSimplex55, quadratureSimplex56, quadratureSimplex57, quadratureSimplex58, quadratureSimplex59, quadratureSimplex60, quadratureSimplex61, quadratureSimplex62, quadratureSimplex63]
/-- The list of simplices charged together as group 5 of the 9-atom cover, part 7. -/
noncomputable def simplexGroup05 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex64, quadratureSimplex65, quadratureSimplex66, quadratureSimplex67, quadratureSimplex68, quadratureSimplex69, quadratureSimplex70, quadratureSimplex71, quadratureSimplex72, quadratureSimplex73, quadratureSimplex74, quadratureSimplex75, quadratureSimplex76, quadratureSimplex77, quadratureSimplex78, quadratureSimplex79]
/-- The list of simplices charged together as group 6 of the 9-atom cover, part 7. -/
noncomputable def simplexGroup06 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex80, quadratureSimplex81]
/-- Affine form for split 1 of table row 42 in the 9-atom cover, part 7, with opposite signs on the two branches. -/
noncomputable def certificate42Cut01 : CubeRootCellForm 8 :=
  ![-69, -269, -69, 131, -69, 131, -69, 131, -69]
/-- Affine form for split 2 of table row 42 in the 9-atom cover, part 7, with opposite signs on the two branches. -/
noncomputable def certificate42Cut02 : CubeRootCellForm 8 :=
  coordinateRow129
/-- Affine cut subtree 3 assigning points of row 42 to simplices in the 9-atom cover, part 7. -/
noncomputable def certificate42Cover03 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow130
          (.split coordinateRow131
            (.split coordinateRow132
              (.split coordinateRow133
                (coverLeaf0)
                (.split coordinateRow134
                  (coverLeaf1)
                  (coverLeaf2)))
              (.split coordinateRow133
                (coverLeaf3)
                (.split coordinateRow134
                  (coverLeaf4)
                  (coverLeaf5))))
            (.split coordinateRow135
              (.split coordinateRow132
                (coverLeaf6)
                (.split coordinateRow136
                  (coverLeaf7)
                  (coverLeaf8)))
              (.split coordinateRow132
                (coverLeaf9)
                (.split coordinateRow136
                  (coverLeaf10)
                  (coverLeaf11)))))
          (.split coordinateRow136
            (.split coordinateRow132
              (.split coordinateRow131
                (coverLeaf12)
                (.split coordinateRow134
                  (coverLeaf13)
                  (coverLeaf14)))
              (.split coordinateRow134
                (.split coordinateRow137
                  (coverLeaf15)
                  (coverLeaf16))
                (coverLeaf17)))
            (.split coordinateRow131
              (.split coordinateRow132
                (coverLeaf18)
                (.split coordinateRow137
                  (coverLeaf19)
                  (coverLeaf20)))
              (.split coordinateRow134
                (coverLeaf21)
                (.split coordinateRow137
                  (coverLeaf22)
                  (coverLeaf23)))))
/-- Affine cut subtree 4 assigning points of row 42 to simplices in the 9-atom cover, part 7. -/
noncomputable def certificate42Cover04 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow138
          (.split coordinateRow132
            (.split coordinateRow139
              (.split coordinateRow135
                (coverLeaf24)
                (.split coordinateRow130
                  (coverLeaf25)
                  (coverLeaf26)))
              (.split coordinateRow140
                (.split coordinateRow135
                  (coverLeaf27)
                  (coverLeaf28))
                (.split coordinateRow130
                  (coverLeaf29)
                  (coverLeaf30))))
            (.split coordinateRow141
              (.split coordinateRow137
                (coverLeaf31)
                (coverLeaf32))
              (.split coordinateRow135
                (coverLeaf33)
                (.split coordinateRow142
                  (coverLeaf34)
                  (coverLeaf35)))))
          (.split ![0, 0, 0, 0, -1, 0, -1, 1, 0]
            (.split coordinateRow141
              (.split coordinateRow137
                (coverLeaf36)
                (coverLeaf37))
              (.split coordinateRow135
                (coverLeaf38)
                (.split coordinateRow142
                  (coverLeaf39)
                  (coverLeaf40))))
            (.split ![-1, 1, 0, 0, 1, 0, 1, -1, 0]
              (.split coordinateRow143
                (.split coordinateRow135
                  (coverLeaf41)
                  (coverLeaf42))
                (.split coordinateRow144
                  (coverLeaf43)
                  (coverLeaf44)))
              (.split coordinateRow144
                (.split coordinateRow135
                  (coverLeaf45)
                  (coverLeaf46))
                (.split ![-1, 1, 0, 0, 1, 1, 0, -1, 0]
                  (coverLeaf47)
                  (coverLeaf48)))))
/-- Affine cut subtree 2 assigning points of row 42 to simplices in the 9-atom cover, part 7. -/
noncomputable def certificate42Cover02 : CubeRootPolytopeCutTree 8 := .split certificate42Cut02 certificate42Cover03 certificate42Cover04
/-- Affine form for split 5 of table row 42 in the 9-atom cover, part 7, with opposite signs on the two branches. -/
noncomputable def certificate42Cut05 : CubeRootCellForm 8 :=
  ![0, 2, 0, 0, -1, 0, 0, 0, 0]
/-- Affine cut subtree 6 assigning points of row 42 to simplices in the 9-atom cover, part 7. -/
noncomputable def certificate42Cover06 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow133
          (.split coordinateRow129
            (.split coordinateRow145
              (.split coordinateRow146
                (coverLeaf49)
                (coverLeaf50))
              (.split coordinateRow147
                (coverLeaf51)
                (coverLeaf52)))
            (.split ![-131, -331, 69, 69, 69, -331, 69, 69, 69]
              (.split coordinateRow143
                (coverLeaf53)
                (.split ![-131, -331, 69, -131, 269, -331, 69, 69, 69]
                  (coverLeaf54)
                  (coverLeaf55)))
              (.split coordinateRow147
                (.split coordinateRow145
                  (coverLeaf56)
                  (.split coordinateRow143
                    (coverLeaf57)
                    (coverLeaf58)))
                (.split ![-131, -131, -131, 69, 69, -331, 69, 69, 69]
                  (coverLeaf59)
                  (.split coordinateRow148
                    (coverLeaf60)
                    (coverLeaf61))))))
          (.split coordinateRow147
            (.split coordinateRow129
              (.split coordinateRow134
                (.split coordinateRow146
                  (coverLeaf62)
                  (.split coordinateRow145
                    (coverLeaf63)
                    (coverLeaf64)))
                (.split coordinateRow146
                  (coverLeaf65)
                  (.split coordinateRow145
                    (coverLeaf66)
                    (coverLeaf67))))
              (.split coordinateRow149
                (coverLeaf68)
                (.split coordinateRow150
                  (coverLeaf69)
                  (coverLeaf70))))
            (.split coordinateRow148
              (.split ![-131, -131, -131, 69, 269, 69, -131, -131, 69]
                (.split coordinateRow129
                  (coverLeaf71)
                  (coverLeaf72))
                (.split ![0, -1, -1, 1, 0, 1, -1, 0, 0]
                  (coverLeaf73)
                  (.split ![-131, -131, -131, 269, 69, 69, -131, -131, 69]
                    (coverLeaf74)
                    (coverLeaf75))))
              (.split coordinateRow149
                (coverLeaf76)
                (.split coordinateRow150
                  (coverLeaf77)
                  (coverLeaf78)))))
/-- Affine cut subtree 7 assigning points of row 42 to simplices in the 9-atom cover, part 7. -/
noncomputable def certificate42Cover07 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow139
          (.split coordinateRow131
            (.split coordinateRow133
              (.split coordinateRow129
                (coverLeaf79)
                (.split coordinateRow143
                  (coverLeaf80)
                  (coverLeaf81)))
              (.split coordinateRow129
                (.split coordinateRow134
                  (coverLeaf82)
                  (coverLeaf83))
                (coverLeaf84)))
            (.split coordinateRow143
              (coverLeaf85)
              (.split coordinateRow135
                (coverLeaf86)
                (coverLeaf87))))
          (.split coordinateRow135
            (.split coordinateRow138
              (.split ![269, 69, 69, -131, -131, -331, 69, 69, 69]
                (coverLeaf88)
                (.split coordinateRow151
                  (coverLeaf89)
                  (coverLeaf90)))
              (.split ![-1, -1, 0, 0, 0, 0, -1, 1, 0]
                (coverLeaf91)
                (coverLeaf92)))
            (.split coordinateRow138
              (.split coordinateRow151
                (.split coordinateRow140
                  (coverLeaf93)
                  (coverLeaf94))
                (coverLeaf95))
              (.split coordinateRow144
                (coverLeaf96)
                (coverLeaf97))))
/-- Affine cut subtree 5 assigning points of row 42 to simplices in the 9-atom cover, part 7. -/
noncomputable def certificate42Cover05 : CubeRootPolytopeCutTree 8 := .split certificate42Cut05 certificate42Cover06 certificate42Cover07
/-- Affine cut subtree 1 assigning points of row 42 to simplices in the 9-atom cover, part 7. -/
noncomputable def certificate42Cover01 : CubeRootPolytopeCutTree 8 := .split certificate42Cut01 certificate42Cover02 certificate42Cover05
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 42 in the 9-atom cover, part 7. -/
noncomputable def certificate42 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 42, [.subset 87, .subset 135, .subset 152, .gapLower 0, .subset 161, .subset 105, .subset 103, .subset 139, .gapLower 3, .gapLower 5, .subset 59, .subset 257, .gapLower 1],
    (simplexGroup01 ++
      simplexGroup02 ++
      simplexGroup03 ++
      simplexGroup04 ++
      simplexGroup05 ++
      simplexGroup06),
    certificate42Cover01⟩

end LeanGoldbach.CubeRootNinePolytopePart07
