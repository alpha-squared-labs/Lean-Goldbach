/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part06.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart06

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- At leaf 12 of the 9-atom cover, part 6, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2000 13))], [(12, (mkRat 1800 13))], [(13, (mkRat 7 13))], [(11, (mkRat 1600 13))], [(10, (mkRat 1800 13))], [(2, (mkRat 2800 13))], [(1, (mkRat 4000 13))]]
/-- At leaf 13 of the 9-atom cover, part 6, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1600 13))], [(13, (mkRat 2000 13))], [(12, (mkRat 1600 13))], [(6, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(10, (mkRat 1800 13))], [(2, (mkRat 2800 13))], [(1, (mkRat 4000 13))]]
/-- At leaf 14 of the 9-atom cover, part 6, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(9, (mkRat 1600 13))], [(4, (mkRat 1600 13))], [(13, (mkRat 1200 13))], [(7, (mkRat 1600 13))], [(6, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(10, (mkRat 1800 13))], [(2, (mkRat 2800 13))], [(1, (mkRat 4000 13))]]
/-- At leaf 15 of the 9-atom cover, part 6, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2000 13))], [(13, (mkRat 1800 13))], [(3, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(5, (mkRat 3600 13))], [(2, (mkRat 2800 13))], [(1, (mkRat 4000 13))]]
/-- At leaf 16 of the 9-atom cover, part 6, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1600 13))], [(12, (mkRat 2000 13))], [(13, (mkRat 1600 13))], [(14, (mkRat 7 13))], [(11, (mkRat 1600 13))], [(5, (mkRat 3600 13))], [(2, (mkRat 2800 13))], [(1, (mkRat 4000 13))]]
/-- At leaf 17 of the 9-atom cover, part 6, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1600 13))], [(12, (mkRat 2000 13))], [(3, (mkRat 1600 13))], [(14, (mkRat 9 13))], [(6, (mkRat 1600 13))], [(5, (mkRat 3600 13))], [(2, (mkRat 2800 13))], [(1, (mkRat 4000 13))]]
/-- At leaf 18 of the 9-atom cover, part 6, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(9, (mkRat 1600 13))], [(4, (mkRat 1600 13))], [(12, (mkRat 1200 13))], [(7, (mkRat 1600 13))], [(13, (mkRat 7 13))], [(11, (mkRat 1600 13))], [(5, (mkRat 3600 13))], [(2, (mkRat 2800 13))], [(1, (mkRat 4000 13))]]
/-- At leaf 19 of the 9-atom cover, part 6, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(9, (mkRat 1600 13))], [(4, (mkRat 1600 13))], [(12, (mkRat 1200 13))], [(14, (mkRat 8 13))], [(13, (mkRat 9 13))], [(6, (mkRat 1600 13))], [(5, (mkRat 3600 13))], [(2, (mkRat 2800 13))], [(1, (mkRat 4000 13))]]
/-- At leaf 20 of the 9-atom cover, part 6, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(9, (mkRat 1600 13))], [(4, (mkRat 1600 13))], [(3, (mkRat 1200 13))], [(14, (mkRat 7 13))], [(7, (mkRat 1800 13))], [(6, (mkRat 1600 13))], [(5, (mkRat 3600 13))], [(2, (mkRat 2800 13))], [(1, (mkRat 4000 13))]]
/-- At leaf 21 of the 9-atom cover, part 6, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, (mkRat 1000 3))], [(8, 300)], [(7, (mkRat 1100 3))], [(4, 300)], [(3, (mkRat 1700 3))], [(13, 2)], [(14, (mkRat 5 3))], [(11, 300)], [(0, (mkRat 1000 3))]]
/-- At leaf 22 of the 9-atom cover, part 6, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, (mkRat 1000 3))], [(8, 300)], [(7, (mkRat 1100 3))], [(4, 300)], [(3, (mkRat 1700 3))], [(2, 800)], [(14, (mkRat 11 6))], [(5, 300)], [(0, (mkRat 1000 3))]]
/-- At leaf 23 of the 9-atom cover, part 6, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 1000 3))], [(8, 300)], [(7, (mkRat 1100 3))], [(4, 300)], [(12, (mkRat 17 6))], [(13, (mkRat 5 2))], [(2, (mkRat 2000 3))], [(11, 300)], [(0, (mkRat 1000 3))]]
/-- At leaf 24 of the 9-atom cover, part 6, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(9, (mkRat 1000 3))], [(8, 300)], [(7, (mkRat 1100 3))], [(14, 300)], [(12, (mkRat 7 6))], [(3, 500)], [(2, (mkRat 2000 3))], [(11, 300)], [(0, (mkRat 1000 3))]]
/-- At leaf 25 of the 9-atom cover, part 6, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(9, (mkRat 1000 3))], [(8, 300)], [(13, (mkRat 1100 3))], [(14, 300)], [(4, (mkRat 700 3))], [(3, 500)], [(2, (mkRat 2000 3))], [(11, 300)], [(0, (mkRat 1000 3))]]
/-- At leaf 26 of the 9-atom cover, part 6, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(9, (mkRat 1000 3))], [(14, (mkRat 3 2))], [(13, (mkRat 700 3))], [(7, 300)], [(4, (mkRat 700 3))], [(3, 500)], [(2, (mkRat 2000 3))], [(11, 300)], [(0, (mkRat 1000 3))]]
/-- At leaf 27 of the 9-atom cover, part 6, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(6, (mkRat 1000 3))], [(14, (mkRat 4 3))], [(8, (mkRat 700 3))], [(7, 300)], [(4, (mkRat 700 3))], [(3, 500)], [(2, (mkRat 2000 3))], [(11, 300)], [(0, (mkRat 1000 3))]]
/-- At leaf 28 of the 9-atom cover, part 6, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, (mkRat 1000 3))], [(8, 300)], [(7, (mkRat 1100 3))], [(4, 300)], [(3, (mkRat 1700 3))], [(13, 2)], [(5, (mkRat 1000 3))], [(11, (mkRat 1100 3))], [(1, (mkRat 2000 3))]]
/-- At leaf 29 of the 9-atom cover, part 6, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, (mkRat 1000 3))], [(8, 300)], [(7, (mkRat 1100 3))], [(4, 300)], [(14, (mkRat 17 6))], [(13, (mkRat 5 2))], [(10, (mkRat 1000 3))], [(11, (mkRat 1100 3))], [(1, (mkRat 2000 3))]]
/-- At leaf 30 of the 9-atom cover, part 6, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(9, (mkRat 1000 3))], [(8, 300)], [(7, (mkRat 1100 3))], [(12, 300)], [(14, (mkRat 7 6))], [(3, 500)], [(10, (mkRat 1000 3))], [(11, (mkRat 1100 3))], [(1, (mkRat 2000 3))]]
/-- At leaf 31 of the 9-atom cover, part 6, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(9, (mkRat 1000 3))], [(8, 300)], [(13, (mkRat 1100 3))], [(12, 300)], [(4, (mkRat 700 3))], [(3, 500)], [(10, (mkRat 1000 3))], [(11, (mkRat 1100 3))], [(1, (mkRat 2000 3))]]
/-- At leaf 32 of the 9-atom cover, part 6, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(9, (mkRat 1000 3))], [(14, (mkRat 3 2))], [(13, (mkRat 700 3))], [(7, 300)], [(4, (mkRat 700 3))], [(3, 500)], [(10, (mkRat 1000 3))], [(11, (mkRat 1100 3))], [(1, (mkRat 2000 3))]]
/-- At leaf 33 of the 9-atom cover, part 6, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(6, (mkRat 1000 3))], [(14, (mkRat 4 3))], [(8, (mkRat 700 3))], [(7, 300)], [(4, (mkRat 700 3))], [(3, 500)], [(10, (mkRat 1000 3))], [(11, (mkRat 1100 3))], [(1, (mkRat 2000 3))]]
/-- At leaf 34 of the 9-atom cover, part 6, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(9, (mkRat 1000 3))], [(8, 300)], [(7, (mkRat 1100 3))], [(4, 300)], [(13, (mkRat 17 6))], [(5, 500)], [(10, (mkRat 1600 3))], [(2, (mkRat 2200 3))], [(1, (mkRat 2000 3))]]
/-- At leaf 35 of the 9-atom cover, part 6, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(9, (mkRat 1000 3))], [(8, 300)], [(7, (mkRat 1100 3))], [(12, 300)], [(13, (mkRat 7 6))], [(14, 500)], [(10, (mkRat 1600 3))], [(2, (mkRat 2200 3))], [(1, (mkRat 2000 3))]]
/-- At leaf 36 of the 9-atom cover, part 6, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(9, (mkRat 1000 3))], [(8, 300)], [(7, (mkRat 1100 3))], [(12, 300)], [(5, (mkRat 700 3))], [(14, (mkRat 800 3))], [(3, (mkRat 1600 3))], [(2, (mkRat 2200 3))], [(1, (mkRat 2000 3))]]
/-- At leaf 37 of the 9-atom cover, part 6, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(9, (mkRat 1000 3))], [(8, 300)], [(11, (mkRat 1100 3))], [(12, 300)], [(4, (mkRat 700 3))], [(13, 500)], [(10, (mkRat 1600 3))], [(2, (mkRat 2200 3))], [(1, (mkRat 2000 3))]]
/-- At leaf 38 of the 9-atom cover, part 6, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(9, (mkRat 1000 3))], [(8, 300)], [(11, (mkRat 1100 3))], [(12, 300)], [(14, (mkRat 7 6))], [(13, (mkRat 800 3))], [(3, (mkRat 1600 3))], [(2, (mkRat 2200 3))], [(1, (mkRat 2000 3))]]
/-- At leaf 39 of the 9-atom cover, part 6, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(9, (mkRat 1000 3))], [(8, 300)], [(11, (mkRat 1100 3))], [(5, 300)], [(14, (mkRat 5 3))], [(4, (mkRat 800 3))], [(3, (mkRat 1600 3))], [(2, (mkRat 2200 3))], [(1, (mkRat 2000 3))]]
/-- At leaf 40 of the 9-atom cover, part 6, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(9, (mkRat 1000 3))], [(14, (mkRat 3 2))], [(11, (mkRat 700 3))], [(7, 300)], [(4, (mkRat 700 3))], [(13, 500)], [(10, (mkRat 1600 3))], [(2, (mkRat 2200 3))], [(1, (mkRat 2000 3))]]
/-- At leaf 41 of the 9-atom cover, part 6, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(6, (mkRat 1000 3))], [(14, (mkRat 4 3))], [(8, (mkRat 700 3))], [(7, 300)], [(4, (mkRat 700 3))], [(13, 500)], [(10, (mkRat 1600 3))], [(2, (mkRat 2200 3))], [(1, (mkRat 2000 3))]]
/-- At leaf 42 of the 9-atom cover, part 6, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(9, (mkRat 1000 3))], [(14, (mkRat 3 2))], [(11, (mkRat 700 3))], [(7, 300)], [(12, (mkRat 7 6))], [(13, (mkRat 800 3))], [(3, (mkRat 1600 3))], [(2, (mkRat 2200 3))], [(1, (mkRat 2000 3))]]
/-- At leaf 43 of the 9-atom cover, part 6, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(6, (mkRat 1000 3))], [(14, (mkRat 4 3))], [(8, (mkRat 700 3))], [(7, 300)], [(12, (mkRat 7 6))], [(13, (mkRat 800 3))], [(3, (mkRat 1600 3))], [(2, (mkRat 2200 3))], [(1, (mkRat 2000 3))]]
/-- At leaf 44 of the 9-atom cover, part 6, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(9, (mkRat 1000 3))], [(13, (mkRat 3 2))], [(11, (mkRat 700 3))], [(14, (mkRat 3 2))], [(12, (mkRat 5 3))], [(4, (mkRat 800 3))], [(3, (mkRat 1600 3))], [(2, (mkRat 2200 3))], [(1, (mkRat 2000 3))]]
/-- At leaf 45 of the 9-atom cover, part 6, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(9, (mkRat 1000 3))], [(13, (mkRat 3 2))], [(5, (mkRat 700 3))], [(14, (mkRat 4 3))], [(7, (mkRat 1000 3))], [(4, (mkRat 800 3))], [(3, (mkRat 1600 3))], [(2, (mkRat 2200 3))], [(1, (mkRat 2000 3))]]
/-- At leaf 46 of the 9-atom cover, part 6, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(6, (mkRat 1000 3))], [(13, (mkRat 4 3))], [(8, (mkRat 700 3))], [(14, (mkRat 3 2))], [(12, (mkRat 5 3))], [(4, (mkRat 800 3))], [(3, (mkRat 1600 3))], [(2, (mkRat 2200 3))], [(1, (mkRat 2000 3))]]
/-- At leaf 47 of the 9-atom cover, part 6, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(6, (mkRat 1000 3))], [(13, (mkRat 4 3))], [(15, (mkRat 7 3))], [(14, (mkRat 4 3))], [(7, (mkRat 1000 3))], [(4, (mkRat 800 3))], [(3, (mkRat 1600 3))], [(2, (mkRat 2200 3))], [(1, (mkRat 2000 3))]]
/-- At leaf 48 of the 9-atom cover, part 6, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(6, (mkRat 1000 3))], [(5, (mkRat 800 3))], [(15, 3)], [(8, (mkRat 800 3))], [(7, (mkRat 1000 3))], [(4, (mkRat 800 3))], [(3, (mkRat 1600 3))], [(2, (mkRat 2200 3))], [(1, (mkRat 2000 3))]]
/-- At leaf 49 of the 9-atom cover, part 6, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, (mkRat 3200 13))], [(6, (mkRat 1800 13))], [(5, (mkRat 1600 13))], [(4, (mkRat 3000 13))], [(3, (mkRat 6000 13))], [(13, (mkRat 10 13))], [(14, (mkRat 8 13))], [(11, (mkRat 1600 13))], [(0, (mkRat 1800 13))]]
/-- At leaf 50 of the 9-atom cover, part 6, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, (mkRat 3200 13))], [(6, (mkRat 1800 13))], [(5, (mkRat 1600 13))], [(4, (mkRat 3000 13))], [(3, (mkRat 6000 13))], [(2, (mkRat 4000 13))], [(14, (mkRat 10 13))], [(7, (mkRat 1600 13))], [(0, (mkRat 1800 13))]]
/-- At leaf 51 of the 9-atom cover, part 6, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 3200 13))], [(6, (mkRat 1800 13))], [(5, (mkRat 1600 13))], [(4, (mkRat 3000 13))], [(12, (mkRat 10 13))], [(13, (mkRat 8 13))], [(2, (mkRat 3200 13))], [(11, (mkRat 1600 13))], [(0, (mkRat 1800 13))]]
/-- At leaf 52 of the 9-atom cover, part 6, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(9, (mkRat 3200 13))], [(6, (mkRat 1800 13))], [(5, (mkRat 1600 13))], [(14, (mkRat 15 13))], [(12, 1)], [(3, (mkRat 4800 13))], [(2, (mkRat 3200 13))], [(11, (mkRat 1600 13))], [(0, (mkRat 1800 13))]]
/-- At leaf 53 of the 9-atom cover, part 6, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(9, (mkRat 3200 13))], [(6, (mkRat 1800 13))], [(13, (mkRat 8 13))], [(14, (mkRat 6 13))], [(4, 200)], [(3, (mkRat 4800 13))], [(2, (mkRat 3200 13))], [(11, (mkRat 1600 13))], [(0, (mkRat 1800 13))]]
/-- At leaf 54 of the 9-atom cover, part 6, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(9, (mkRat 3200 13))], [(14, (mkRat 1800 13))], [(13, (mkRat 7 13))], [(5, (mkRat 1200 13))], [(4, 200)], [(3, (mkRat 4800 13))], [(2, (mkRat 3200 13))], [(11, (mkRat 1600 13))], [(0, (mkRat 1800 13))]]
/-- At leaf 55 of the 9-atom cover, part 6, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(8, (mkRat 1600 13))], [(14, (mkRat 1200 13))], [(6, (mkRat 1400 13))], [(5, (mkRat 1200 13))], [(4, 200)], [(3, (mkRat 4800 13))], [(2, (mkRat 3200 13))], [(11, (mkRat 1600 13))], [(0, (mkRat 1800 13))]]
/-- At leaf 56 of the 9-atom cover, part 6, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, (mkRat 3200 13))], [(6, (mkRat 1800 13))], [(5, (mkRat 1600 13))], [(4, (mkRat 3000 13))], [(3, (mkRat 6000 13))], [(13, (mkRat 10 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(1, (mkRat 1800 13))]]
/-- At leaf 57 of the 9-atom cover, part 6, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, (mkRat 3200 13))], [(6, (mkRat 1800 13))], [(5, (mkRat 1600 13))], [(4, (mkRat 3000 13))], [(14, (mkRat 10 13))], [(13, (mkRat 8 13))], [(10, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(1, (mkRat 1800 13))]]
/-- At leaf 58 of the 9-atom cover, part 6, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(9, (mkRat 3200 13))], [(6, (mkRat 1800 13))], [(5, (mkRat 1600 13))], [(12, (mkRat 15 13))], [(14, 1)], [(3, (mkRat 4800 13))], [(10, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(1, (mkRat 1800 13))]]
/-- At leaf 59 of the 9-atom cover, part 6, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(9, (mkRat 3200 13))], [(6, (mkRat 1800 13))], [(13, (mkRat 8 13))], [(12, (mkRat 6 13))], [(4, 200)], [(3, (mkRat 4800 13))], [(10, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(1, (mkRat 1800 13))]]
/-- At leaf 60 of the 9-atom cover, part 6, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(9, (mkRat 3200 13))], [(14, (mkRat 1800 13))], [(13, (mkRat 7 13))], [(5, (mkRat 1200 13))], [(4, 200)], [(3, (mkRat 4800 13))], [(10, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(1, (mkRat 1800 13))]]
/-- At leaf 61 of the 9-atom cover, part 6, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(8, (mkRat 1600 13))], [(14, (mkRat 1200 13))], [(6, (mkRat 1400 13))], [(5, (mkRat 1200 13))], [(4, 200)], [(3, (mkRat 4800 13))], [(10, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(1, (mkRat 1800 13))]]
/-- At leaf 62 of the 9-atom cover, part 6, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(9, (mkRat 3200 13))], [(6, (mkRat 1800 13))], [(5, (mkRat 1600 13))], [(4, (mkRat 3000 13))], [(13, (mkRat 10 13))], [(7, (mkRat 1600 13))], [(10, (mkRat 1800 13))], [(2, (mkRat 3600 13))], [(1, (mkRat 1800 13))]]
/-- At leaf 63 of the 9-atom cover, part 6, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(9, (mkRat 3200 13))], [(6, (mkRat 1800 13))], [(5, (mkRat 1600 13))], [(12, (mkRat 15 13))], [(13, 1)], [(14, (mkRat 1600 13))], [(10, (mkRat 1800 13))], [(2, (mkRat 3600 13))], [(1, (mkRat 1800 13))]]
/-- At leaf 64 of the 9-atom cover, part 6, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(9, (mkRat 3200 13))], [(6, (mkRat 1800 13))], [(5, (mkRat 1600 13))], [(12, (mkRat 15 13))], [(7, 200)], [(14, (mkRat 2800 13))], [(3, (mkRat 5400 13))], [(2, (mkRat 3600 13))], [(1, (mkRat 1800 13))]]
/-- At leaf 65 of the 9-atom cover, part 6, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(9, (mkRat 3200 13))], [(6, (mkRat 1800 13))], [(11, (mkRat 8 13))], [(12, (mkRat 6 13))], [(4, 200)], [(13, (mkRat 1600 13))], [(10, (mkRat 1800 13))], [(2, (mkRat 3600 13))], [(1, (mkRat 1800 13))]]
/-- At leaf 66 of the 9-atom cover, part 6, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(9, (mkRat 3200 13))], [(6, (mkRat 1800 13))], [(11, (mkRat 8 13))], [(12, (mkRat 6 13))], [(14, 200)], [(13, (mkRat 2800 13))], [(3, (mkRat 5400 13))], [(2, (mkRat 3600 13))], [(1, (mkRat 1800 13))]]
/-- At leaf 67 of the 9-atom cover, part 6, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(9, (mkRat 3200 13))], [(6, (mkRat 1800 13))], [(11, (mkRat 8 13))], [(7, (mkRat 1200 13))], [(14, (mkRat 1400 13))], [(4, (mkRat 2800 13))], [(3, (mkRat 5400 13))], [(2, (mkRat 3600 13))], [(1, (mkRat 1800 13))]]
/-- At leaf 68 of the 9-atom cover, part 6, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(9, (mkRat 3200 13))], [(14, (mkRat 1800 13))], [(11, (mkRat 7 13))], [(5, (mkRat 1200 13))], [(4, 200)], [(13, (mkRat 1600 13))], [(10, (mkRat 1800 13))], [(2, (mkRat 3600 13))], [(1, (mkRat 1800 13))]]
/-- At leaf 69 of the 9-atom cover, part 6, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(8, (mkRat 1600 13))], [(14, (mkRat 1200 13))], [(6, (mkRat 1400 13))], [(5, (mkRat 1200 13))], [(4, 200)], [(13, (mkRat 1600 13))], [(10, (mkRat 1800 13))], [(2, (mkRat 3600 13))], [(1, (mkRat 1800 13))]]
/-- At leaf 70 of the 9-atom cover, part 6, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(9, (mkRat 3200 13))], [(14, (mkRat 1800 13))], [(11, (mkRat 7 13))], [(5, (mkRat 1200 13))], [(12, 200)], [(13, (mkRat 2800 13))], [(3, (mkRat 5400 13))], [(2, (mkRat 3600 13))], [(1, (mkRat 1800 13))]]
/-- At leaf 71 of the 9-atom cover, part 6, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(8, (mkRat 1600 13))], [(14, (mkRat 1200 13))], [(6, (mkRat 1400 13))], [(5, (mkRat 1200 13))], [(12, 200)], [(13, (mkRat 2800 13))], [(3, (mkRat 5400 13))], [(2, (mkRat 3600 13))], [(1, (mkRat 1800 13))]]
/-- At leaf 72 of the 9-atom cover, part 6, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(9, (mkRat 3200 13))], [(13, (mkRat 1800 13))], [(11, (mkRat 7 13))], [(14, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(4, (mkRat 2800 13))], [(3, (mkRat 5400 13))], [(2, (mkRat 3600 13))], [(1, (mkRat 1800 13))]]
/-- At leaf 73 of the 9-atom cover, part 6, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(9, (mkRat 3200 13))], [(13, (mkRat 1800 13))], [(7, (mkRat 1400 13))], [(14, (mkRat 1600 13))], [(5, (mkRat 1400 13))], [(4, (mkRat 2800 13))], [(3, (mkRat 5400 13))], [(2, (mkRat 3600 13))], [(1, (mkRat 1800 13))]]
/-- At leaf 74 of the 9-atom cover, part 6, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(8, (mkRat 1600 13))], [(13, (mkRat 1200 13))], [(6, (mkRat 1400 13))], [(14, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(4, (mkRat 2800 13))], [(3, (mkRat 5400 13))], [(2, (mkRat 3600 13))], [(1, (mkRat 1800 13))]]
/-- At leaf 75 of the 9-atom cover, part 6, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(8, (mkRat 1600 13))], [(13, (mkRat 1200 13))], [(15, (mkRat 7 13))], [(14, (mkRat 1600 13))], [(5, (mkRat 1400 13))], [(4, (mkRat 2800 13))], [(3, (mkRat 5400 13))], [(2, (mkRat 3600 13))], [(1, (mkRat 1800 13))]]
/-- At leaf 76 of the 9-atom cover, part 6, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(8, (mkRat 1600 13))], [(7, (mkRat 1200 13))], [(15, (mkRat 7 13))], [(6, (mkRat 1600 13))], [(5, (mkRat 1400 13))], [(4, (mkRat 2800 13))], [(3, (mkRat 5400 13))], [(2, (mkRat 3600 13))], [(1, (mkRat 1800 13))]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 9-atom cover, part 6. -/
noncomputable def simplexGroup01 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15]
/-- The list of simplices charged together as group 2 of the 9-atom cover, part 6. -/
noncomputable def simplexGroup02 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 39 in the 9-atom cover, part 6. -/
noncomputable def certificate39 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 39, [.gapLower 5, .gapLower 1, .gapLower 0, .subset 63, .subset 160, .gapLower 2, .subset 99, .gapLower 3, .subset 135, .subset 257],
    (simplexGroup01 ++
      simplexGroup02),
    .split ![1, 1, -2, 0, 0, -1, 1, 0, 0]
      (.split coordinateRow54
        (.split ![-331, -331, 269, -131, -131, 69, -131, 69, 69]
          (.split coordinateRow55
            (coverLeaf0)
            (coverLeaf1))
          (.split coordinateRow55
            (.split ![-131, -531, 269, -131, -131, 69, -131, 69, 69]
              (coverLeaf2)
              (coverLeaf3))
            (coverLeaf4)))
        (.split coordinateRow55
          (.split coordinateRow56
            (coverLeaf5)
            (.split coordinateRow57
              (coverLeaf6)
              (coverLeaf7)))
          (.split coordinateRow56
            (coverLeaf8)
            (.split coordinateRow57
              (coverLeaf9)
              (coverLeaf10)))))
      (.split coordinateRow58
        (.split coordinateRow56
          (.split coordinateRow54
            (coverLeaf11)
            (coverLeaf12))
          (.split coordinateRow57
            (coverLeaf13)
            (coverLeaf14)))
        (.split coordinateRow57
          (.split coordinateRow56
            (coverLeaf15)
            (.split coordinateRow59
              (coverLeaf16)
              (coverLeaf17)))
          (.split coordinateRow59
            (coverLeaf18)
            (.split ![69, 69, 69, -131, -131, -331, 69, 69, 69]
              (coverLeaf19)
              (coverLeaf20)))))⟩
/-- The list of simplices charged together as group 3 of the 9-atom cover, part 6. -/
noncomputable def simplexGroup03 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex21, quadratureSimplex22, quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27, quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31, quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36]
/-- The list of simplices charged together as group 4 of the 9-atom cover, part 6. -/
noncomputable def simplexGroup04 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex37, quadratureSimplex38, quadratureSimplex39, quadratureSimplex40, quadratureSimplex41, quadratureSimplex42, quadratureSimplex43, quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47, quadratureSimplex48]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 40 in the 9-atom cover, part 6. -/
noncomputable def certificate40 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 40, [.gapLower 5, .gapLower 2, .gapLower 1, .gapLower 0, .subset 259, .subset 63, .subset 94, .gapLower 3, .subset 135, .subset 97],
    (simplexGroup03 ++
      simplexGroup04),
    .split ![0, 2, 0, -2, 0, -1, 1, 0, 0]
      (.split ![0, 0, 2, -2, 0, -1, 1, 0, 0]
        (.split coordinateRow54
          (.split coordinateRow118
            (.split ![-131, -131, -531, 269, -131, 69, -131, 69, 69]
              (coverLeaf21)
              (coverLeaf22))
            (coverLeaf23))
          (.split coordinateRow119
            (.split coordinateRow120
              (coverLeaf24)
              (coverLeaf25))
            (.split coordinateRow121
              (coverLeaf26)
              (coverLeaf27))))
        (.split coordinateRow120
          (.split coordinateRow118
            (coverLeaf28)
            (.split coordinateRow54
              (coverLeaf29)
              (coverLeaf30)))
          (.split coordinateRow119
            (coverLeaf31)
            (.split coordinateRow121
              (coverLeaf32)
              (coverLeaf33)))))
      (.split coordinateRow119
        (.split coordinateRow120
          (.split coordinateRow54
            (coverLeaf34)
            (.split coordinateRow58
              (coverLeaf35)
              (coverLeaf36)))
          (.split coordinateRow58
            (coverLeaf37)
            (.split coordinateRow122
              (coverLeaf38)
              (coverLeaf39))))
        (.split coordinateRow122
          (.split coordinateRow58
            (.split coordinateRow121
              (coverLeaf40)
              (coverLeaf41))
            (.split coordinateRow121
              (coverLeaf42)
              (coverLeaf43)))
          (.split coordinateRow121
            (.split coordinateRow123
              (coverLeaf44)
              (coverLeaf45))
            (.split coordinateRow123
              (coverLeaf46)
              (.split ![-31, -31, -31, -31, -31, -31, 169, -31, -31]
                (coverLeaf47)
                (coverLeaf48))))))⟩
/-- The list of simplices charged together as group 5 of the 9-atom cover, part 6. -/
noncomputable def simplexGroup05 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex49, quadratureSimplex50, quadratureSimplex51, quadratureSimplex52, quadratureSimplex53, quadratureSimplex54, quadratureSimplex55, quadratureSimplex56, quadratureSimplex57, quadratureSimplex58, quadratureSimplex59, quadratureSimplex60, quadratureSimplex61, quadratureSimplex62, quadratureSimplex63, quadratureSimplex64]
/-- The list of simplices charged together as group 6 of the 9-atom cover, part 6. -/
noncomputable def simplexGroup06 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex65, quadratureSimplex66, quadratureSimplex67, quadratureSimplex68, quadratureSimplex69, quadratureSimplex70, quadratureSimplex71, quadratureSimplex72, quadratureSimplex73, quadratureSimplex74, quadratureSimplex75, quadratureSimplex76]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 41 in the 9-atom cover, part 6. -/
noncomputable def certificate41 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 41, [.gapLower 5, .gapLower 3, .gapLower 2, .gapLower 1, .gapLower 0, .gapLower 7, .subset 99, .subset 63, .subset 94, .subset 131],
    (simplexGroup05 ++
      simplexGroup06),
    .split ![0, 0, 2, -1, -1, -1, 1, 0, 0]
      (.split ![0, 0, 0, 1, -1, -1, 1, 0, 0]
        (.split coordinateRow149
          (.split coordinateRow172
            (.split ![-131, -131, -131, -331, 69, 69, -131, 69, 69]
              (coverLeaf49)
              (coverLeaf50))
            (coverLeaf51))
          (.split coordinateRow173
            (.split coordinateRow174
              (coverLeaf52)
              (coverLeaf53))
            (.split coordinateRow175
              (coverLeaf54)
              (coverLeaf55))))
        (.split coordinateRow174
          (.split coordinateRow172
            (coverLeaf56)
            (.split coordinateRow149
              (coverLeaf57)
              (coverLeaf58)))
          (.split coordinateRow173
            (coverLeaf59)
            (.split coordinateRow175
              (coverLeaf60)
              (coverLeaf61)))))
      (.split coordinateRow173
        (.split coordinateRow174
          (.split coordinateRow149
            (coverLeaf62)
            (.split coordinateRow176
              (coverLeaf63)
              (coverLeaf64)))
          (.split coordinateRow176
            (coverLeaf65)
            (.split coordinateRow177
              (coverLeaf66)
              (coverLeaf67))))
        (.split coordinateRow177
          (.split coordinateRow176
            (.split coordinateRow175
              (coverLeaf68)
              (coverLeaf69))
            (.split coordinateRow175
              (coverLeaf70)
              (coverLeaf71)))
          (.split coordinateRow175
            (.split coordinateRow178
              (coverLeaf72)
              (coverLeaf73))
            (.split coordinateRow178
              (coverLeaf74)
              (.split ![69, 269, -131, -131, -131, -331, 69, 269, -131]
                (coverLeaf75)
                (coverLeaf76))))))⟩

end LeanGoldbach.CubeRootNinePolytopePart06
