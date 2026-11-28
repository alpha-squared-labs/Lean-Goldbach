/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part50.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart50

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- At leaf 21 of the 9-atom cover, part 50, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(2, (mkRat 2200 13))], [(1, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(18, (mkRat 1400 13))], [(16, (mkRat 15 26))], [(17, (mkRat 1 2))], [(8, (mkRat 3600 13))]]
/-- At leaf 22 of the 9-atom cover, part 50, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(2, (mkRat 2200 13))], [(14, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(16, (mkRat 15 26))], [(18, (mkRat 2800 13))], [(15, 1), (16, (mkRat 1 2))], [(8, (mkRat 3600 13))]]
/-- At leaf 23 of the 9-atom cover, part 50, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(9, (mkRat 4400 13))], [(1, (mkRat 2200 13))], [(12, (mkRat 4000 13))], [(14, (mkRat 3600 13)), (19, (mkRat 18 13))], [(18, (mkRat 3000 13))], [(19, (mkRat 12 13))], [(0, (mkRat 3600 13))]]
/-- At leaf 24 of the 9-atom cover, part 50, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(9, (mkRat 4400 13))], [(1, (mkRat 2200 13))], [(12, (mkRat 4000 13))], [(20, (mkRat 18 13))], [(21, (mkRat 15 13))], [(19, (mkRat 21 13))], [(17, (mkRat 3600 13))]]
/-- At leaf 25 of the 9-atom cover, part 50, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(9, (mkRat 4400 13))], [(1, (mkRat 2200 13))], [(16, (mkRat 20 13))], [(20, (mkRat 18 13)), (21, (mkRat 18 13))], [(21, (mkRat 8 13))], [(18, (mkRat 4200 13))], [(17, (mkRat 3600 13))]]
/-- At leaf 26 of the 9-atom cover, part 50, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(9, (mkRat 4400 13))], [(1, (mkRat 2200 13))], [(15, (mkRat 20 13))], [(21, (mkRat 3000 13))], [(20, (mkRat 8 13))], [(14, (mkRat 4200 13))], [(17, (mkRat 3600 13))]]
/-- At leaf 27 of the 9-atom cover, part 50, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(9, (mkRat 4400 13))], [(1, (mkRat 2200 13))], [(16, (mkRat 20 13))], [(21, (mkRat 3600 13))], [(20, (mkRat 8 13)), (21, (mkRat 1600 13))], [(18, (mkRat 4200 13))], [(17, (mkRat 3600 13))]]
/-- At leaf 28 of the 9-atom cover, part 50, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(9, (mkRat 4400 13))], [(1, (mkRat 2200 13))], [(12, (mkRat 4000 13))], [(14, (mkRat 3600 13)), (19, (mkRat 18 13))], [(19, (mkRat 12 13))], [(18, (mkRat 3000 13))], [(0, (mkRat 3600 13))]]
/-- At leaf 29 of the 9-atom cover, part 50, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(9, (mkRat 4400 13))], [(1, (mkRat 2200 13))], [(16, (mkRat 20 13))], [(14, (mkRat 3600 13))], [(19, (mkRat 8 13))], [(18, (mkRat 3000 13))], [(8, (mkRat 3600 13))]]
/-- At leaf 30 of the 9-atom cover, part 50, these witnesses imply membership in simplex 51 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 51 ![[(4, (mkRat 1600 13))], [(6, (mkRat 1000 13))], [(17, (mkRat 1600 13))], [(9, (mkRat 4400 13))], [(1, (mkRat 2200 13))], [(12, (mkRat 4000 13))], [(18, (mkRat 18 13))], [(19, (mkRat 15 13))], [(0, (mkRat 4200 13))]]
/-- At leaf 31 of the 9-atom cover, part 50, these witnesses imply membership in simplex 52 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 52 ![[(4, (mkRat 1600 13))], [(6, (mkRat 1000 13))], [(17, (mkRat 1600 13))], [(9, (mkRat 4400 13))], [(1, (mkRat 2200 13))], [(16, (mkRat 20 13))], [(18, (mkRat 18 13)), (19, (mkRat 18 13))], [(19, (mkRat 8 13))], [(8, (mkRat 4200 13))]]
/-- At leaf 32 of the 9-atom cover, part 50, these witnesses imply membership in simplex 53 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 53 ![[(4, (mkRat 1600 13))], [(6, (mkRat 1000 13))], [(17, (mkRat 1600 13))], [(9, (mkRat 4400 13))], [(1, (mkRat 2200 13))], [(15, (mkRat 20 13))], [(19, (mkRat 3000 13))], [(18, (mkRat 8 13))], [(5, (mkRat 4200 13))]]
/-- At leaf 33 of the 9-atom cover, part 50, these witnesses imply membership in simplex 52 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 52 ![[(4, (mkRat 1600 13))], [(6, (mkRat 1000 13))], [(17, (mkRat 1600 13))], [(9, (mkRat 4400 13))], [(1, (mkRat 2200 13))], [(16, (mkRat 20 13))], [(19, (mkRat 3600 13))], [(18, (mkRat 8 13)), (19, (mkRat 1600 13))], [(8, (mkRat 4200 13))]]
/-- At leaf 34 of the 9-atom cover, part 50, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(9, (mkRat 4400 13))], [(17, (mkRat 11 13))], [(15, (mkRat 18 13))], [(12, (mkRat 1600 13))], [(16, (mkRat 17 13))], [(18, (mkRat 4200 13))], [(19, (mkRat 3600 13))]]
/-- At leaf 35 of the 9-atom cover, part 50, these witnesses imply membership in simplex 54 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 54 ![[(4, (mkRat 1600 13))], [(6, (mkRat 1000 13))], [(19, (mkRat 1600 13))], [(9, (mkRat 4400 13))], [(17, (mkRat 11 13))], [(15, (mkRat 18 13))], [(12, (mkRat 1600 13))], [(16, (mkRat 17 13))], [(8, (mkRat 4200 13))]]
/-- At leaf 36 of the 9-atom cover, part 50, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(9, (mkRat 4400 13))], [(17, (mkRat 11 13))], [(15, (mkRat 18 13))], [(12, (mkRat 1600 13))], [(19, (mkRat 17 13))], [(18, (mkRat 2800 13))], [(8, (mkRat 3600 13))]]
/-- At leaf 37 of the 9-atom cover, part 50, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(9, (mkRat 4400 13))], [(17, (mkRat 11 13))], [(14, (mkRat 3600 13))], [(12, (mkRat 1600 13))], [(19, (mkRat 15 13))], [(16, (mkRat 14 13))], [(8, (mkRat 3600 13))]]
/-- At leaf 38 of the 9-atom cover, part 50, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(11, (mkRat 2200 13))], [(15, (mkRat 18 13)), (17, (mkRat 9 13))], [(12, (mkRat 1600 13))], [(1, (mkRat 3400 13))], [(8, (mkRat 4200 13))], [(18, (mkRat 8 13))], [(19, 200)]]
/-- At leaf 39 of the 9-atom cover, part 50, these witnesses imply membership in simplex 58 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 58 ![[(4, (mkRat 1600 13))], [(6, (mkRat 1000 13))], [(19, (mkRat 1600 13))], [(11, (mkRat 2200 13))], [(15, (mkRat 18 13)), (17, (mkRat 9 13))], [(12, (mkRat 1600 13))], [(1, (mkRat 3400 13))], [(8, (mkRat 4200 13))], [(17, (mkRat 8 13))]]
/-- At leaf 40 of the 9-atom cover, part 50, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(11, (mkRat 2200 13))], [(15, (mkRat 18 13)), (17, (mkRat 9 13))], [(12, (mkRat 1600 13))], [(1, (mkRat 3400 13))], [(19, (mkRat 21 26))], [(17, (mkRat 1 2))], [(18, (mkRat 9 13))]]
/-- At leaf 41 of the 9-atom cover, part 50, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(11, (mkRat 2200 13))], [(15, (mkRat 18 13)), (17, (mkRat 9 13))], [(12, (mkRat 1600 13))], [(20, (mkRat 17 26))], [(19, (mkRat 7 13))], [(17, (mkRat 1 2))], [(8, (mkRat 3600 13))]]
/-- At leaf 42 of the 9-atom cover, part 50, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(11, (mkRat 2200 13))], [(14, (mkRat 3600 13))], [(12, (mkRat 1600 13))], [(20, (mkRat 15 26))], [(1, (mkRat 2800 13))], [(17, (mkRat 1 2))], [(8, (mkRat 3600 13))]]
/-- At leaf 43 of the 9-atom cover, part 50, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(13, (mkRat 4400 13))], [(1, (mkRat 2200 13))], [(8, (mkRat 3000 13))], [(19, (mkRat 10 13))], [(12, (mkRat 1600 13))], [(14, (mkRat 3200 13))], [(17, 200)]]
/-- At leaf 44 of the 9-atom cover, part 50, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(13, (mkRat 4400 13))], [(1, (mkRat 2200 13))], [(18, (mkRat 15 13))], [(12, (mkRat 1600 13))], [(19, (mkRat 21 13))], [(16, (mkRat 16 13))], [(17, 200)]]
/-- At leaf 45 of the 9-atom cover, part 50, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(13, (mkRat 4400 13))], [(19, (mkRat 11 13))], [(12, (mkRat 1600 13))], [(18, (mkRat 17 13))], [(8, (mkRat 4200 13))], [(16, (mkRat 16 13))], [(17, 200)]]
/-- At leaf 46 of the 9-atom cover, part 50, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(11, (mkRat 2200 13))], [(19, (mkRat 9 13))], [(12, (mkRat 1600 13))], [(1, (mkRat 3400 13))], [(8, (mkRat 4200 13))], [(16, (mkRat 16 13)), (19, (mkRat 8 13))], [(17, 200)]]
/-- At leaf 47 of the 9-atom cover, part 50, these witnesses imply membership in simplex 55 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 55 ![[(4, (mkRat 1600 13))], [(6, (mkRat 1000 13))], [(17, (mkRat 1600 13))], [(13, (mkRat 4400 13))], [(1, (mkRat 2200 13))], [(8, (mkRat 3000 13))], [(19, (mkRat 10 13))], [(12, (mkRat 1600 13))], [(5, (mkRat 3200 13))]]
/-- At leaf 48 of the 9-atom cover, part 50, these witnesses imply membership in simplex 56 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 56 ![[(4, (mkRat 1600 13))], [(6, (mkRat 1000 13))], [(17, (mkRat 1600 13))], [(13, (mkRat 4400 13))], [(1, (mkRat 2200 13))], [(18, (mkRat 15 13))], [(12, (mkRat 1600 13))], [(19, (mkRat 21 13))], [(15, (mkRat 16 13))]]
/-- At leaf 49 of the 9-atom cover, part 50, these witnesses imply membership in simplex 57 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 57 ![[(4, (mkRat 1600 13))], [(6, (mkRat 1000 13))], [(17, (mkRat 1600 13))], [(13, (mkRat 4400 13))], [(19, (mkRat 11 13))], [(12, (mkRat 1600 13))], [(18, (mkRat 17 13))], [(8, (mkRat 4200 13))], [(15, (mkRat 16 13))]]
/-- At leaf 50 of the 9-atom cover, part 50, these witnesses imply membership in simplex 58 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 58 ![[(4, (mkRat 1600 13))], [(6, (mkRat 1000 13))], [(17, (mkRat 1600 13))], [(11, (mkRat 2200 13))], [(19, (mkRat 9 13))], [(12, (mkRat 1600 13))], [(1, (mkRat 3400 13))], [(8, (mkRat 4200 13))], [(15, (mkRat 16 13)), (19, (mkRat 8 13))]]
/-- At leaf 51 of the 9-atom cover, part 50, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(13, (mkRat 4400 13))], [(1, (mkRat 2200 13))], [(19, (mkRat 15 13))], [(12, (mkRat 1600 13))], [(14, (mkRat 4200 13))], [(15, 1)], [(16, (mkRat 18 13))]]
/-- At leaf 52 of the 9-atom cover, part 50, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(13, (mkRat 4400 13))], [(17, (mkRat 11 13))], [(12, (mkRat 1600 13))], [(19, (mkRat 17 13))], [(18, (mkRat 21 13))], [(15, 1)], [(16, (mkRat 18 13))]]
/-- At leaf 53 of the 9-atom cover, part 50, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(13, (mkRat 4400 13))], [(17, (mkRat 11 13))], [(12, (mkRat 1600 13))], [(14, (mkRat 3400 13))], [(18, (mkRat 14 13))], [(15, 1)], [(8, (mkRat 3600 13))]]
/-- At leaf 54 of the 9-atom cover, part 50, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(11, (mkRat 2200 13))], [(17, (mkRat 9 13))], [(12, (mkRat 1600 13))], [(1, (mkRat 3400 13))], [(8, (mkRat 4200 13))], [(18, (mkRat 8 13))], [(15, 1), (16, 1)]]
/-- At leaf 55 of the 9-atom cover, part 50, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(11, (mkRat 2200 13))], [(17, (mkRat 9 13))], [(12, (mkRat 1600 13))], [(1, (mkRat 3400 13))], [(19, (mkRat 21 26))], [(15, 1), (17, (mkRat 1 2))], [(18, (mkRat 9 13))]]
/-- At leaf 56 of the 9-atom cover, part 50, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(11, (mkRat 2200 13))], [(17, (mkRat 9 13))], [(12, (mkRat 1600 13))], [(20, (mkRat 17 26))], [(19, (mkRat 7 13))], [(15, 1), (17, (mkRat 1 2))], [(8, (mkRat 3600 13))]]
/-- At leaf 57 of the 9-atom cover, part 50, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(11, (mkRat 2200 13))], [(14, (mkRat 3600 13))], [(12, (mkRat 1600 13))], [(20, (mkRat 15 26))], [(1, (mkRat 2800 13))], [(15, 1), (17, (mkRat 1 2))], [(8, (mkRat 3600 13))]]
/-- At leaf 58 of the 9-atom cover, part 50, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(4, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(1, (mkRat 2200 13))], [(14, (mkRat 3000 13))], [(15, (mkRat 10 13))], [(12, (mkRat 1600 13))], [(18, (mkRat 1400 13))], [(13, (mkRat 1600 13))], [(5, 200)]]
/-- At leaf 59 of the 9-atom cover, part 50, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(4, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(1, (mkRat 2200 13))], [(14, (mkRat 3000 13))], [(17, (mkRat 10 13))], [(12, (mkRat 1600 13))], [(13, (mkRat 1600 13))], [(18, (mkRat 3200 13))], [(16, 200)]]
/-- At leaf 60 of the 9-atom cover, part 50, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(4, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(1, (mkRat 2200 13))], [(18, (mkRat 15 13))], [(12, (mkRat 1600 13))], [(13, (mkRat 1600 13))], [(17, (mkRat 21 13))], [(15, (mkRat 16 13))], [(16, 200)]]
/-- At leaf 61 of the 9-atom cover, part 50, these witnesses imply membership in simplex 44 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 44 ![[(4, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(11, (mkRat 2200 13))], [(12, (mkRat 1600 13))], [(13, (mkRat 1600 13))], [(18, (mkRat 17 13))], [(14, (mkRat 4200 13))], [(15, (mkRat 16 13))], [(16, 200)]]
/-- At leaf 62 of the 9-atom cover, part 50, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(4, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(1, (mkRat 2200 13))], [(14, (mkRat 3000 13))], [(18, (mkRat 10 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 1600 13))], [(16, (mkRat 2200 13))], [(5, (mkRat 3200 13))]]
/-- At leaf 63 of the 9-atom cover, part 50, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(4, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(1, (mkRat 2200 13))], [(19, (mkRat 15 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 1600 13))], [(16, (mkRat 2200 13))], [(18, (mkRat 21 13))], [(9, (mkRat 3200 13))]]
/-- At leaf 64 of the 9-atom cover, part 50, these witnesses imply membership in simplex 47 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 47 ![[(4, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(11, (mkRat 2200 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 1600 13))], [(16, (mkRat 2200 13))], [(19, (mkRat 17 13))], [(14, (mkRat 4200 13))], [(9, (mkRat 3200 13))]]
/-- At leaf 65 of the 9-atom cover, part 50, these witnesses imply membership in simplex 59 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 59 ![[(4, (mkRat 1600 13))], [(6, (mkRat 1000 13))], [(17, (mkRat 1600 13))], [(1, (mkRat 2200 13))], [(14, (mkRat 3000 13))], [(18, (mkRat 10 13))], [(12, (mkRat 1600 13))], [(13, (mkRat 2200 13))], [(5, (mkRat 3200 13))]]
/-- At leaf 66 of the 9-atom cover, part 50, these witnesses imply membership in simplex 60 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 60 ![[(4, (mkRat 1600 13))], [(6, (mkRat 1000 13))], [(17, (mkRat 1600 13))], [(1, (mkRat 2200 13))], [(19, (mkRat 15 13))], [(12, (mkRat 1600 13))], [(13, (mkRat 2200 13))], [(18, (mkRat 21 13))], [(9, (mkRat 3200 13))]]
/-- At leaf 67 of the 9-atom cover, part 50, these witnesses imply membership in simplex 61 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 61 ![[(4, (mkRat 1600 13))], [(6, (mkRat 1000 13))], [(17, (mkRat 1600 13))], [(11, (mkRat 2200 13))], [(12, (mkRat 1600 13))], [(13, (mkRat 2200 13))], [(19, (mkRat 17 13))], [(14, (mkRat 4200 13))], [(9, (mkRat 3200 13))]]
/-- At leaf 68 of the 9-atom cover, part 50, these witnesses imply membership in simplex 42 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 42 ![[(4, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(1, (mkRat 2200 13))], [(16, (mkRat 15 13))], [(12, (mkRat 1600 13))], [(9, (mkRat 1400 13))], [(13, (mkRat 1600 13))], [(18, (mkRat 12 13))], [(5, (mkRat 3600 13))]]
/-- At leaf 69 of the 9-atom cover, part 50, these witnesses imply membership in simplex 43 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 43 ![[(4, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(1, (mkRat 2200 13))], [(16, (mkRat 15 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 1400 13))], [(13, (mkRat 1600 13))], [(18, 1)], [(15, (mkRat 18 13))]]
/-- At leaf 70 of the 9-atom cover, part 50, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(4, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(1, (mkRat 2200 13))], [(18, (mkRat 15 13))], [(12, (mkRat 1600 13))], [(13, (mkRat 1600 13))], [(17, (mkRat 4200 13))], [(9, 200)], [(15, (mkRat 18 13))]]
/-- At leaf 71 of the 9-atom cover, part 50, these witnesses imply membership in simplex 45 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 45 ![[(4, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(11, (mkRat 2200 13))], [(12, (mkRat 1600 13))], [(13, (mkRat 1600 13))], [(18, (mkRat 17 13))], [(16, (mkRat 21 13))], [(9, 200)], [(15, (mkRat 18 13))]]
/-- At leaf 72 of the 9-atom cover, part 50, these witnesses imply membership in simplex 48 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 48 ![[(4, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(2, (mkRat 2200 13))], [(16, (mkRat 8 13))], [(12, (mkRat 1600 13))], [(9, (mkRat 1400 13))], [(13, (mkRat 1600 13))], [(18, (mkRat 2400 13))], [(5, (mkRat 3600 13))]]
/-- At leaf 73 of the 9-atom cover, part 50, these witnesses imply membership in simplex 49 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 49 ![[(4, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(2, (mkRat 2200 13))], [(16, (mkRat 8 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 7 13))], [(13, (mkRat 1600 13))], [(18, 200)], [(14, (mkRat 3600 13))]]
/-- At leaf 74 of the 9-atom cover, part 50, these witnesses imply membership in simplex 50 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 50 ![[(4, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(2, (mkRat 2200 13))], [(18, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(13, (mkRat 1600 13))], [(17, (mkRat 14 13))], [(9, 200)], [(14, (mkRat 3600 13))]]
/-- At leaf 75 of the 9-atom cover, part 50, these witnesses imply membership in simplex 46 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 46 ![[(4, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(11, (mkRat 2200 13))], [(12, (mkRat 1600 13))], [(13, (mkRat 1600 13))], [(18, (mkRat 3400 13))], [(16, (mkRat 14 13))], [(9, 200)], [(14, (mkRat 3600 13))]]
/-- At leaf 76 of the 9-atom cover, part 50, these witnesses imply membership in simplex 73 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 73 ![[(7, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(1, (mkRat 2200 13))], [(18, (mkRat 10 13))], [(12, (mkRat 1600 13))], [(16, (mkRat 1400 13))], [(14, (mkRat 2200 13))], [(8, (mkRat 1600 13))], [(5, 200)]]
/-- At leaf 77 of the 9-atom cover, part 50, these witnesses imply membership in simplex 76 from the active inequalities. -/
noncomputable def coverLeaf77 : CubeRootPolytopeCutTree 8 :=
  .simplex 76 ![[(7, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(2, (mkRat 2200 13))], [(18, (mkRat 8 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 7 13))], [(14, (mkRat 2200 13))], [(8, (mkRat 1600 13))], [(5, 200)]]
/-- At leaf 78 of the 9-atom cover, part 50, these witnesses imply membership in simplex 75 from the active inequalities. -/
noncomputable def coverLeaf78 : CubeRootPolytopeCutTree 8 :=
  .simplex 75 ![[(7, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(2, (mkRat 2200 13))], [(16, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(14, (mkRat 2200 13))], [(8, (mkRat 1600 13))], [(17, (mkRat 14 13))], [(18, 1)]]
/-- At leaf 79 of the 9-atom cover, part 50, these witnesses imply membership in simplex 74 from the active inequalities. -/
noncomputable def coverLeaf79 : CubeRootPolytopeCutTree 8 :=
  .simplex 74 ![[(7, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(2, (mkRat 2200 13))], [(16, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(8, (mkRat 1600 13))], [(18, (mkRat 12 13))], [(5, (mkRat 2800 13))]]
/-- At leaf 80 of the 9-atom cover, part 50, these witnesses imply membership in simplex 71 from the active inequalities. -/
noncomputable def coverLeaf80 : CubeRootPolytopeCutTree 8 :=
  .simplex 71 ![[(7, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(1, (mkRat 2200 13))], [(18, (mkRat 10 13))], [(12, (mkRat 1600 13))], [(14, (mkRat 2200 13))], [(8, (mkRat 1600 13))], [(16, (mkRat 3200 13))], [(15, 200)]]
/-- At leaf 81 of the 9-atom cover, part 50, these witnesses imply membership in simplex 62 from the active inequalities. -/
noncomputable def coverLeaf81 : CubeRootPolytopeCutTree 8 :=
  .simplex 62 ![[(7, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(11, (mkRat 2200 13))], [(12, (mkRat 1600 13))], [(14, (mkRat 2200 13))], [(8, (mkRat 1600 13))], [(18, (mkRat 17 13))], [(17, (mkRat 16 13))], [(15, 200)]]
/-- At leaf 82 of the 9-atom cover, part 50, these witnesses imply membership in simplex 63 from the active inequalities. -/
noncomputable def coverLeaf82 : CubeRootPolytopeCutTree 8 :=
  .simplex 63 ![[(7, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(11, (mkRat 2200 13))], [(12, (mkRat 1600 13))], [(14, (mkRat 2200 13))], [(8, (mkRat 1600 13))], [(16, (mkRat 3400 13))], [(17, (mkRat 14 13))], [(18, 1)]]
/-- At leaf 83 of the 9-atom cover, part 50, these witnesses imply membership in simplex 65 from the active inequalities. -/
noncomputable def coverLeaf83 : CubeRootPolytopeCutTree 8 :=
  .simplex 65 ![[(7, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(11, (mkRat 2200 13))], [(12, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(8, (mkRat 1600 13))], [(18, (mkRat 12 13))], [(16, (mkRat 3400 13))], [(15, (mkRat 2800 13))]]
/-- At leaf 84 of the 9-atom cover, part 50, these witnesses imply membership in simplex 70 from the active inequalities. -/
noncomputable def coverLeaf84 : CubeRootPolytopeCutTree 8 :=
  .simplex 70 ![[(7, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(1, (mkRat 2200 13))], [(17, (mkRat 10 13))], [(12, (mkRat 1600 13))], [(14, (mkRat 2200 13))], [(19, (mkRat 1600 13))], [(15, (mkRat 2200 13))], [(5, (mkRat 3200 13))]]
/-- At leaf 85 of the 9-atom cover, part 50, these witnesses imply membership in simplex 72 from the active inequalities. -/
noncomputable def coverLeaf85 : CubeRootPolytopeCutTree 8 :=
  .simplex 72 ![[(7, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(1, (mkRat 2200 13))], [(17, (mkRat 10 13))], [(12, (mkRat 1600 13))], [(18, (mkRat 2200 13))], [(8, (mkRat 2200 13))], [(5, (mkRat 3200 13))], [(19, (mkRat 2800 13))]]
/-- At leaf 86 of the 9-atom cover, part 50, these witnesses imply membership in simplex 79 from the active inequalities. -/
noncomputable def coverLeaf86 : CubeRootPolytopeCutTree 8 :=
  .simplex 79 ![[(7, (mkRat 1600 13))], [(6, (mkRat 1000 13))], [(18, (mkRat 1600 13))], [(1, (mkRat 2200 13))], [(17, (mkRat 10 13))], [(12, (mkRat 1600 13))], [(8, (mkRat 2200 13))], [(5, (mkRat 3200 13))], [(14, (mkRat 2800 13))]]
/-- At leaf 87 of the 9-atom cover, part 50, these witnesses imply membership in simplex 64 from the active inequalities. -/
noncomputable def coverLeaf87 : CubeRootPolytopeCutTree 8 :=
  .simplex 64 ![[(7, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(11, (mkRat 2200 13))], [(12, (mkRat 1600 13))], [(14, (mkRat 2200 13))], [(19, (mkRat 1600 13))], [(15, (mkRat 2200 13))], [(17, (mkRat 17 13))], [(16, (mkRat 16 13))]]
/-- At leaf 88 of the 9-atom cover, part 50, these witnesses imply membership in simplex 68 from the active inequalities. -/
noncomputable def coverLeaf88 : CubeRootPolytopeCutTree 8 :=
  .simplex 68 ![[(7, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(11, (mkRat 2200 13))], [(12, (mkRat 1600 13))], [(18, (mkRat 2200 13))], [(8, (mkRat 2200 13))], [(17, (mkRat 17 13))], [(16, (mkRat 16 13))], [(19, (mkRat 2800 13))]]
/-- At leaf 89 of the 9-atom cover, part 50, these witnesses imply membership in simplex 77 from the active inequalities. -/
noncomputable def coverLeaf89 : CubeRootPolytopeCutTree 8 :=
  .simplex 77 ![[(7, (mkRat 1600 13))], [(6, (mkRat 1000 13))], [(18, (mkRat 1600 13))], [(11, (mkRat 2200 13))], [(12, (mkRat 1600 13))], [(8, (mkRat 2200 13))], [(17, (mkRat 17 13))], [(16, (mkRat 16 13))], [(14, (mkRat 2800 13))]]
/-- At leaf 90 of the 9-atom cover, part 50, these witnesses imply membership in simplex 67 from the active inequalities. -/
noncomputable def coverLeaf90 : CubeRootPolytopeCutTree 8 :=
  .simplex 67 ![[(7, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(11, (mkRat 2200 13))], [(12, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(17, (mkRat 8 13))], [(18, (mkRat 11 13))], [(5, (mkRat 3400 13))], [(16, (mkRat 15 13))]]
/-- At leaf 91 of the 9-atom cover, part 50, these witnesses imply membership in simplex 66 from the active inequalities. -/
noncomputable def coverLeaf91 : CubeRootPolytopeCutTree 8 :=
  .simplex 66 ![[(7, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(11, (mkRat 2200 13))], [(12, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(8, (mkRat 1600 13))], [(18, (mkRat 12 13))], [(5, (mkRat 3400 13))], [(15, (mkRat 3000 13))]]
/-- At leaf 92 of the 9-atom cover, part 50, these witnesses imply membership in simplex 69 from the active inequalities. -/
noncomputable def coverLeaf92 : CubeRootPolytopeCutTree 8 :=
  .simplex 69 ![[(7, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(11, (mkRat 2200 13))], [(12, (mkRat 1600 13))], [(18, (mkRat 2200 13))], [(8, (mkRat 2200 13))], [(5, (mkRat 3400 13))], [(17, (mkRat 14 13))], [(16, (mkRat 15 13))]]
/-- At leaf 93 of the 9-atom cover, part 50, these witnesses imply membership in simplex 78 from the active inequalities. -/
noncomputable def coverLeaf93 : CubeRootPolytopeCutTree 8 :=
  .simplex 78 ![[(7, (mkRat 1600 13))], [(6, (mkRat 1000 13))], [(18, (mkRat 1600 13))], [(11, (mkRat 2200 13))], [(12, (mkRat 1600 13))], [(8, (mkRat 2200 13))], [(5, (mkRat 3400 13))], [(9, (mkRat 2800 13))], [(16, (mkRat 15 13))]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 9-atom cover, part 50. -/
noncomputable def simplexGroup01 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15]
/-- The list of simplices charged together as group 2 of the 9-atom cover, part 50. -/
noncomputable def simplexGroup02 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20, quadratureSimplex21, quadratureSimplex22, quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27, quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31]
/-- The list of simplices charged together as group 3 of the 9-atom cover, part 50. -/
noncomputable def simplexGroup03 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36, quadratureSimplex37, quadratureSimplex38, quadratureSimplex39, quadratureSimplex40, quadratureSimplex41, quadratureSimplex42, quadratureSimplex43, quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47]
/-- The list of simplices charged together as group 4 of the 9-atom cover, part 50. -/
noncomputable def simplexGroup04 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex48, quadratureSimplex49, quadratureSimplex50, quadratureSimplex51, quadratureSimplex52, quadratureSimplex53, quadratureSimplex54, quadratureSimplex55, quadratureSimplex56, quadratureSimplex57, quadratureSimplex58, quadratureSimplex59, quadratureSimplex60, quadratureSimplex61, quadratureSimplex62, quadratureSimplex63]
/-- The list of simplices charged together as group 5 of the 9-atom cover, part 50. -/
noncomputable def simplexGroup05 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex64, quadratureSimplex65, quadratureSimplex66, quadratureSimplex67, quadratureSimplex68, quadratureSimplex69, quadratureSimplex70, quadratureSimplex71, quadratureSimplex72, quadratureSimplex73, quadratureSimplex74, quadratureSimplex75, quadratureSimplex76, quadratureSimplex77, quadratureSimplex78, quadratureSimplex79]
/-- Affine form for split 1 of table row 192 in the 9-atom cover, part 50, with opposite signs on the two branches. -/
noncomputable def certificate192Cut01 : CubeRootCellForm 8 :=
  ![0, 1, 1, 0, 0, -1, 0, 0, 0]
/-- Affine form for split 2 of table row 192 in the 9-atom cover, part 50, with opposite signs on the two branches. -/
noncomputable def certificate192Cut02 : CubeRootCellForm 8 :=
  coordinateRow135
/-- Affine cut subtree 3 assigning points of row 192 to simplices in the 9-atom cover, part 50. -/
noncomputable def certificate192Cover03 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow70
          (.split ![331, -69, 131, 131, -69, 131, 131, -269, -69]
            (.split coordinateRow136
              (.split coordinateRow137
                (coverLeaf0)
                (coverLeaf1))
              (.split ![331, -69, 131, -69, 131, 131, 131, -269, -69]
                (coverLeaf2)
                (.split ![-1, 1, 0, 1, 0, -1, -1, 1, 0]
                  (coverLeaf3)
                  (coverLeaf4))))
            (.split ![331, -69, 131, 131, -69, 331, -69, -269, -69]
              (.split coordinateRow138
                (.split coordinateRow139
                  (coverLeaf5)
                  (coverLeaf6))
                (coverLeaf7))
              (.split coordinateRow140
                (.split coordinateRow139
                  (coverLeaf8)
                  (coverLeaf9))
                (.split coordinateRow141
                  (coverLeaf10)
                  (.split coordinateRow142
                    (coverLeaf11)
                    (coverLeaf12))))))
          (.split ![69, -331, -531, -131, 69, 469, 69, -131, 69]
            (.split coordinateRow143
              (.split coordinateRow144
                (.split coordinateRow145
                  (coverLeaf13)
                  (coverLeaf14))
                (coverLeaf15))
              (.split coordinateRow146
                (coverLeaf16)
                (.split coordinateRow147
                  (coverLeaf17)
                  (coverLeaf18))))
            (.split coordinateRow141
              (.split coordinateRow140
                (coverLeaf19)
                (coverLeaf20))
              (.split coordinateRow142
                (coverLeaf21)
                (coverLeaf22))))
/-- Affine cut subtree 4 assigning points of row 192 to simplices in the 9-atom cover, part 50. -/
noncomputable def certificate192Cover04 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow70
          (.split coordinateRow138
            (.split coordinateRow148
              (.split coordinateRow136
                (.split ![131, 131, 331, 131, 131, -269, -269, 131, -69]
                  (coverLeaf23)
                  (.split coordinateRow137
                    (.split coordinateRow149
                      (coverLeaf24)
                      (coverLeaf25))
                    (.split coordinateRow146
                      (coverLeaf26)
                      (coverLeaf27))))
                (.split coordinateRow149
                  (coverLeaf28)
                  (coverLeaf29)))
              (.split coordinateRow137
                (.split coordinateRow149
                  (coverLeaf30)
                  (coverLeaf31))
                (.split coordinateRow146
                  (coverLeaf32)
                  (coverLeaf33))))
            (.split ![331, -69, 131, 331, -69, 131, -269, -69, -69]
              (.split coordinateRow136
                (.split coordinateRow148
                  (coverLeaf34)
                  (coverLeaf35))
                (.split coordinateRow144
                  (coverLeaf36)
                  (coverLeaf37)))
              (.split coordinateRow150
                (.split coordinateRow148
                  (coverLeaf38)
                  (coverLeaf39))
                (.split coordinateRow151
                  (coverLeaf40)
                  (.split coordinateRow152
                    (coverLeaf41)
                    (coverLeaf42))))))
          (.split coordinateRow145
            (.split coordinateRow148
              (.split coordinateRow147
                (.split coordinateRow153
                  (coverLeaf43)
                  (coverLeaf44))
                (.split coordinateRow154
                  (coverLeaf45)
                  (coverLeaf46)))
              (.split coordinateRow147
                (.split coordinateRow153
                  (coverLeaf47)
                  (coverLeaf48))
                (.split coordinateRow154
                  (coverLeaf49)
                  (coverLeaf50))))
            (.split coordinateRow154
              (.split coordinateRow143
                (.split coordinateRow147
                  (coverLeaf51)
                  (coverLeaf52))
                (coverLeaf53))
              (.split coordinateRow150
                (coverLeaf54)
                (.split coordinateRow151
                  (coverLeaf55)
                  (.split coordinateRow152
                    (coverLeaf56)
                    (coverLeaf57))))))
/-- Affine cut subtree 2 assigning points of row 192 to simplices in the 9-atom cover, part 50. -/
noncomputable def certificate192Cover02 : CubeRootPolytopeCutTree 8 := .split certificate192Cut02 certificate192Cover03 certificate192Cover04
/-- Affine cut subtree 5 assigning points of row 192 to simplices in the 9-atom cover, part 50. -/
noncomputable def certificate192Cover05 : CubeRootPolytopeCutTree 8 :=
  .split ![1, 0, 1, 0, 0, -1, 0, 0, 0]
        (.split ![-131, 69, -331, -131, 69, 69, 269, -131, 69]
          (.split coordinateRow148
            (.split coordinateRow155
              (.split coordinateRow135
                (coverLeaf58)
                (coverLeaf59))
              (.split coordinateRow156
                (coverLeaf60)
                (coverLeaf61)))
            (.split coordinateRow157
              (.split coordinateRow155
                (coverLeaf62)
                (.split coordinateRow156
                  (coverLeaf63)
                  (coverLeaf64)))
              (.split coordinateRow155
                (coverLeaf65)
                (.split coordinateRow156
                  (coverLeaf66)
                  (coverLeaf67)))))
          (.split coordinateRow158
            (.split coordinateRow135
              (.split coordinateRow102
                (coverLeaf68)
                (coverLeaf69))
              (.split coordinateRow156
                (coverLeaf70)
                (coverLeaf71)))
            (.split coordinateRow156
              (.split ![1, 0, 0, 1, 0, -1, 0, 0, 0]
                (coverLeaf72)
                (coverLeaf73))
              (.split coordinateRow135
                (coverLeaf74)
                (coverLeaf75)))))
        (.split coordinateRow148
          (.split coordinateRow135
            (.split coordinateRow156
              (.split coordinateRow158
                (coverLeaf76)
                (coverLeaf77))
              (.split coordinateRow159
                (coverLeaf78)
                (coverLeaf79)))
            (.split coordinateRow158
              (.split coordinateRow156
                (coverLeaf80)
                (coverLeaf81))
              (.split coordinateRow159
                (coverLeaf82)
                (coverLeaf83))))
          (.split coordinateRow159
            (.split coordinateRow156
              (.split coordinateRow157
                (.split coordinateRow160
                  (coverLeaf84)
                  (coverLeaf85))
                (coverLeaf86))
              (.split coordinateRow157
                (.split coordinateRow160
                  (coverLeaf87)
                  (coverLeaf88))
                (coverLeaf89)))
            (.split ![131, -269, 131, 131, -69, 131, -269, 131, -69]
              (.split coordinateRow158
                (coverLeaf90)
                (coverLeaf91))
              (.split coordinateRow157
                (coverLeaf92)
                (coverLeaf93)))))
/-- Affine cut subtree 1 assigning points of row 192 to simplices in the 9-atom cover, part 50. -/
noncomputable def certificate192Cover01 : CubeRootPolytopeCutTree 8 := .split certificate192Cut01 certificate192Cover02 certificate192Cover05
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 192 in the 9-atom cover, part 50. -/
noncomputable def certificate192 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 192, [.subset 31, .gapLower 5, .subset 140, .subset 135, .subset 261, .gapLower 2, .subset 99, .subset 288, .gapLower 0, .subset 45, .subset 161, .subset 100, .gapLower 3],
    (simplexGroup01 ++
      simplexGroup02 ++
      simplexGroup03 ++
      simplexGroup04 ++
      simplexGroup05),
    certificate192Cover01⟩

end LeanGoldbach.CubeRootNinePolytopePart50
