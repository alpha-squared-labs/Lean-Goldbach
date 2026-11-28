/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part14.Data01

namespace LeanGoldbach.CubeRootEightPolytopePart14

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- At leaf 8 of the 8-atom cover, part 14, these witnesses imply membership in simplex 4 from the active inequalities. -/
def coverLeaf8 : CubeRootPolytopeCutTree 7 :=
  .simplex 4 ![[(7, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1200 13))], [(8, (mkRat 1800 13))], [(6, (mkRat 3000 13))], [(16, (mkRat 24 13))], [(17, (mkRat 11 13))], [(14, 200)]]
/-- At leaf 9 of the 8-atom cover, part 14, these witnesses imply membership in simplex 5 from the active inequalities. -/
def coverLeaf9 : CubeRootPolytopeCutTree 7 :=
  .simplex 5 ![[(7, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1200 13))], [(8, (mkRat 1800 13))], [(6, (mkRat 3000 13))], [(12, (mkRat 12 13))], [(17, (mkRat 14 13))], [(3, 200)]]
/-- At leaf 10 of the 8-atom cover, part 14, these witnesses imply membership in simplex 7 from the active inequalities. -/
def coverLeaf10 : CubeRootPolytopeCutTree 7 :=
  .simplex 7 ![[(7, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1200 13))], [(17, (mkRat 9 13))], [(15, (mkRat 8 13))], [(6, (mkRat 2800 13))], [(12, (mkRat 11 13))], [(14, 200)]]
/-- At leaf 11 of the 8-atom cover, part 14, these witnesses imply membership in simplex 13 from the active inequalities. -/
def coverLeaf11 : CubeRootPolytopeCutTree 7 :=
  .simplex 13 ![[(7, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(16, (mkRat 1200 13))], [(17, (mkRat 5 13))], [(8, (mkRat 1600 13))], [(6, (mkRat 2800 13))], [(12, (mkRat 11 13))], [(14, 200)]]
/-- At leaf 12 of the 8-atom cover, part 14, these witnesses imply membership in simplex 36 from the active inequalities. -/
def coverLeaf12 : CubeRootPolytopeCutTree 7 :=
  .simplex 36 ![[(7, (mkRat 1400 13))], [(17, (mkRat 8 13))], [(16, (mkRat 1400 13))], [(9, (mkRat 1000 13))], [(8, (mkRat 1600 13))], [(6, (mkRat 2800 13))], [(12, (mkRat 11 13))], [(14, 200)]]
/-- At leaf 13 of the 8-atom cover, part 14, these witnesses imply membership in simplex 85 from the active inequalities. -/
def coverLeaf13 : CubeRootPolytopeCutTree 7 :=
  .simplex 85 ![[(4, (mkRat 1400 13))], [(17, (mkRat 6 13))], [(10, (mkRat 1400 13))], [(9, (mkRat 1000 13))], [(8, (mkRat 1600 13))], [(6, (mkRat 2800 13))], [(12, (mkRat 11 13))], [(14, 200)]]
/-- At leaf 14 of the 8-atom cover, part 14, these witnesses imply membership in simplex 25 from the active inequalities. -/
def coverLeaf14 : CubeRootPolytopeCutTree 7 :=
  .simplex 25 ![[(7, (mkRat 1400 13))], [(14, (mkRat 1600 13))], [(13, (mkRat 9 13))], [(9, (mkRat 1200 13))], [(8, (mkRat 1800 13))], [(2, (mkRat 3000 13))], [(16, 2)], [(3, (mkRat 2400 13))]]
/-- At leaf 15 of the 8-atom cover, part 14, these witnesses imply membership in simplex 24 from the active inequalities. -/
def coverLeaf15 : CubeRootPolytopeCutTree 7 :=
  .simplex 24 ![[(7, (mkRat 1400 13))], [(14, (mkRat 1600 13))], [(13, (mkRat 9 13))], [(9, (mkRat 1200 13))], [(8, (mkRat 1800 13))], [(17, (mkRat 15 13))], [(16, (mkRat 28 13))], [(12, (mkRat 12 13))]]
/-- At leaf 16 of the 8-atom cover, part 14, these witnesses imply membership in simplex 23 from the active inequalities. -/
def coverLeaf16 : CubeRootPolytopeCutTree 7 :=
  .simplex 23 ![[(7, (mkRat 1400 13))], [(14, (mkRat 1600 13))], [(13, (mkRat 9 13))], [(9, (mkRat 1200 13))], [(15, (mkRat 9 13))], [(17, (mkRat 8 13))], [(2, (mkRat 2800 13))], [(12, (mkRat 12 13))]]
/-- At leaf 17 of the 8-atom cover, part 14, these witnesses imply membership in simplex 30 from the active inequalities. -/
def coverLeaf17 : CubeRootPolytopeCutTree 7 :=
  .simplex 30 ![[(7, (mkRat 1400 13))], [(14, (mkRat 1600 13))], [(13, (mkRat 9 13))], [(17, (mkRat 1200 13))], [(15, (mkRat 5 13))], [(8, (mkRat 1600 13))], [(2, (mkRat 2800 13))], [(12, (mkRat 12 13))]]
/-- At leaf 18 of the 8-atom cover, part 14, these witnesses imply membership in simplex 33 from the active inequalities. -/
def coverLeaf18 : CubeRootPolytopeCutTree 7 :=
  .simplex 33 ![[(7, (mkRat 1400 13))], [(14, (mkRat 1600 13))], [(16, (mkRat 9 13))], [(17, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(8, (mkRat 1600 13))], [(2, (mkRat 2800 13))], [(12, (mkRat 12 13))]]
/-- At leaf 19 of the 8-atom cover, part 14, these witnesses imply membership in simplex 40 from the active inequalities. -/
def coverLeaf19 : CubeRootPolytopeCutTree 7 :=
  .simplex 40 ![[(7, (mkRat 1400 13))], [(17, (mkRat 8 13))], [(16, (mkRat 7 13))], [(13, (mkRat 8 13))], [(9, (mkRat 1000 13))], [(8, (mkRat 1600 13))], [(2, (mkRat 2800 13))], [(12, (mkRat 12 13))]]
/-- At leaf 20 of the 8-atom cover, part 14, these witnesses imply membership in simplex 89 from the active inequalities. -/
def coverLeaf20 : CubeRootPolytopeCutTree 7 :=
  .simplex 89 ![[(4, (mkRat 1400 13))], [(17, (mkRat 6 13))], [(14, (mkRat 1400 13))], [(13, (mkRat 8 13))], [(9, (mkRat 1000 13))], [(8, (mkRat 1600 13))], [(2, (mkRat 2800 13))], [(12, (mkRat 12 13))]]
/-- At leaf 21 of the 8-atom cover, part 14, these witnesses imply membership in simplex 47 from the active inequalities. -/
def coverLeaf21 : CubeRootPolytopeCutTree 7 :=
  .simplex 47 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(9, (mkRat 1200 13))], [(8, (mkRat 1800 13))], [(14, (mkRat 1600 13))], [(2, (mkRat 3000 13))], [(16, 2)], [(3, (mkRat 2400 13))]]
/-- At leaf 22 of the 8-atom cover, part 14, these witnesses imply membership in simplex 46 from the active inequalities. -/
def coverLeaf22 : CubeRootPolytopeCutTree 7 :=
  .simplex 46 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(9, (mkRat 1200 13))], [(8, (mkRat 1800 13))], [(14, (mkRat 1600 13))], [(17, (mkRat 15 13))], [(16, (mkRat 28 13))], [(12, (mkRat 12 13))]]
/-- At leaf 23 of the 8-atom cover, part 14, these witnesses imply membership in simplex 45 from the active inequalities. -/
def coverLeaf23 : CubeRootPolytopeCutTree 7 :=
  .simplex 45 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(9, (mkRat 1200 13))], [(8, (mkRat 1800 13))], [(15, (mkRat 8 13))], [(17, (mkRat 7 13))], [(2, (mkRat 2800 13))], [(12, (mkRat 12 13))]]
/-- At leaf 24 of the 8-atom cover, part 14, these witnesses imply membership in simplex 52 from the active inequalities. -/
def coverLeaf24 : CubeRootPolytopeCutTree 7 :=
  .simplex 52 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(9, (mkRat 1200 13))], [(17, (mkRat 9 13))], [(15, (mkRat 8 13))], [(14, (mkRat 1400 13))], [(2, (mkRat 2800 13))], [(12, (mkRat 12 13))]]
/-- At leaf 25 of the 8-atom cover, part 14, these witnesses imply membership in simplex 59 from the active inequalities. -/
def coverLeaf25 : CubeRootPolytopeCutTree 7 :=
  .simplex 59 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(16, (mkRat 1200 13))], [(17, (mkRat 5 13))], [(8, (mkRat 1600 13))], [(14, (mkRat 1400 13))], [(2, (mkRat 2800 13))], [(12, (mkRat 12 13))]]
/-- At leaf 26 of the 8-atom cover, part 14, these witnesses imply membership in simplex 63 from the active inequalities. -/
def coverLeaf26 : CubeRootPolytopeCutTree 7 :=
  .simplex 63 ![[(1, (mkRat 1400 13))], [(17, (mkRat 9 13))], [(16, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(8, (mkRat 1600 13))], [(14, (mkRat 1400 13))], [(2, (mkRat 2800 13))], [(12, (mkRat 12 13))]]
/-- At leaf 27 of the 8-atom cover, part 14, these witnesses imply membership in simplex 92 from the active inequalities. -/
def coverLeaf27 : CubeRootPolytopeCutTree 7 :=
  .simplex 92 ![[(4, (mkRat 1400 13))], [(17, (mkRat 6 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(8, (mkRat 1600 13))], [(14, (mkRat 1400 13))], [(2, (mkRat 2800 13))], [(12, (mkRat 12 13))]]
/-- At leaf 28 of the 8-atom cover, part 14, these witnesses imply membership in simplex 9 from the active inequalities. -/
def coverLeaf28 : CubeRootPolytopeCutTree 7 :=
  .simplex 9 ![[(7, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1200 13))], [(11, (mkRat 9 13))], [(12, (mkRat 11 13))], [(16, (mkRat 15 13))], [(17, (mkRat 28 13))], [(14, 1)]]
/-- At leaf 29 of the 8-atom cover, part 14, these witnesses imply membership in simplex 10 from the active inequalities. -/
def coverLeaf29 : CubeRootPolytopeCutTree 7 :=
  .simplex 10 ![[(7, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1200 13))], [(11, (mkRat 9 13))], [(12, (mkRat 11 13))], [(6, (mkRat 3000 13))], [(17, (mkRat 28 13))], [(3, 200)]]
/-- At leaf 30 of the 8-atom cover, part 14, these witnesses imply membership in simplex 8 from the active inequalities. -/
def coverLeaf30 : CubeRootPolytopeCutTree 7 :=
  .simplex 8 ![[(7, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1200 13))], [(15, (mkRat 9 13))], [(17, (mkRat 1600 13))], [(12, (mkRat 10 13))], [(6, (mkRat 2800 13))], [(14, 1)]]
/-- At leaf 31 of the 8-atom cover, part 14, these witnesses imply membership in simplex 11 from the active inequalities. -/
def coverLeaf31 : CubeRootPolytopeCutTree 7 :=
  .simplex 11 ![[(7, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1200 13))], [(11, (mkRat 9 13))], [(17, (mkRat 2200 13))], [(16, (mkRat 10 13))], [(6, (mkRat 2800 13))], [(14, 1)]]
/-- At leaf 32 of the 8-atom cover, part 14, these witnesses imply membership in simplex 14 from the active inequalities. -/
def coverLeaf32 : CubeRootPolytopeCutTree 7 :=
  .simplex 14 ![[(7, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(16, (mkRat 1200 13))], [(15, (mkRat 5 13))], [(11, (mkRat 8 13))], [(12, (mkRat 10 13))], [(6, (mkRat 2800 13))], [(14, 1)]]
/-- At leaf 33 of the 8-atom cover, part 14, these witnesses imply membership in simplex 37 from the active inequalities. -/
def coverLeaf33 : CubeRootPolytopeCutTree 7 :=
  .simplex 37 ![[(7, (mkRat 1400 13))], [(17, (mkRat 8 13))], [(16, (mkRat 1400 13))], [(9, (mkRat 1000 13))], [(11, (mkRat 8 13))], [(12, (mkRat 10 13))], [(6, (mkRat 2800 13))], [(14, 1)]]
/-- At leaf 34 of the 8-atom cover, part 14, these witnesses imply membership in simplex 86 from the active inequalities. -/
def coverLeaf34 : CubeRootPolytopeCutTree 7 :=
  .simplex 86 ![[(4, (mkRat 1400 13))], [(17, (mkRat 6 13))], [(10, (mkRat 1400 13))], [(9, (mkRat 1000 13))], [(11, (mkRat 8 13))], [(12, (mkRat 10 13))], [(6, (mkRat 2800 13))], [(14, 1)]]
/-- At leaf 35 of the 8-atom cover, part 14, these witnesses imply membership in simplex 20 from the active inequalities. -/
def coverLeaf35 : CubeRootPolytopeCutTree 7 :=
  .simplex 20 ![[(7, (mkRat 1400 13))], [(13, (mkRat 1600 13))], [(14, (mkRat 9 13))], [(9, (mkRat 1200 13))], [(11, (mkRat 9 13))], [(12, (mkRat 11 13))], [(16, (mkRat 15 13))], [(3, (mkRat 2800 13))]]
/-- At leaf 36 of the 8-atom cover, part 14, these witnesses imply membership in simplex 22 from the active inequalities. -/
def coverLeaf36 : CubeRootPolytopeCutTree 7 :=
  .simplex 22 ![[(7, (mkRat 1400 13))], [(13, (mkRat 1600 13))], [(14, (mkRat 9 13))], [(9, (mkRat 1200 13))], [(15, (mkRat 9 13))], [(17, (mkRat 1600 13))], [(12, (mkRat 10 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 37 of the 8-atom cover, part 14, these witnesses imply membership in simplex 21 from the active inequalities. -/
def coverLeaf37 : CubeRootPolytopeCutTree 7 :=
  .simplex 21 ![[(7, (mkRat 1400 13))], [(13, (mkRat 1600 13))], [(14, (mkRat 9 13))], [(9, (mkRat 1200 13))], [(11, (mkRat 9 13))], [(17, (mkRat 2200 13))], [(16, (mkRat 10 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 38 of the 8-atom cover, part 14, these witnesses imply membership in simplex 29 from the active inequalities. -/
def coverLeaf38 : CubeRootPolytopeCutTree 7 :=
  .simplex 29 ![[(7, (mkRat 1400 13))], [(13, (mkRat 1600 13))], [(14, (mkRat 9 13))], [(17, (mkRat 1200 13))], [(15, (mkRat 5 13))], [(11, (mkRat 8 13))], [(12, (mkRat 10 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 39 of the 8-atom cover, part 14, these witnesses imply membership in simplex 32 from the active inequalities. -/
def coverLeaf39 : CubeRootPolytopeCutTree 7 :=
  .simplex 32 ![[(7, (mkRat 1400 13))], [(13, (mkRat 1600 13))], [(16, (mkRat 9 13))], [(17, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(11, (mkRat 8 13))], [(12, (mkRat 10 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 40 of the 8-atom cover, part 14, these witnesses imply membership in simplex 39 from the active inequalities. -/
def coverLeaf40 : CubeRootPolytopeCutTree 7 :=
  .simplex 39 ![[(7, (mkRat 1400 13))], [(17, (mkRat 8 13))], [(16, (mkRat 7 13))], [(14, (mkRat 8 13))], [(9, (mkRat 1000 13))], [(11, (mkRat 8 13))], [(12, (mkRat 10 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 41 of the 8-atom cover, part 14, these witnesses imply membership in simplex 88 from the active inequalities. -/
def coverLeaf41 : CubeRootPolytopeCutTree 7 :=
  .simplex 88 ![[(4, (mkRat 1400 13))], [(17, (mkRat 6 13))], [(13, (mkRat 1400 13))], [(14, (mkRat 8 13))], [(9, (mkRat 1000 13))], [(11, (mkRat 8 13))], [(12, (mkRat 10 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 42 of the 8-atom cover, part 14, these witnesses imply membership in simplex 42 from the active inequalities. -/
def coverLeaf42 : CubeRootPolytopeCutTree 7 :=
  .simplex 42 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(9, (mkRat 1200 13))], [(8, (mkRat 1800 13))], [(14, (mkRat 8 13))], [(12, (mkRat 10 13))], [(16, (mkRat 15 13))], [(3, (mkRat 2800 13))]]
/-- At leaf 43 of the 8-atom cover, part 14, these witnesses imply membership in simplex 44 from the active inequalities. -/
def coverLeaf43 : CubeRootPolytopeCutTree 7 :=
  .simplex 44 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(9, (mkRat 1200 13))], [(8, (mkRat 1800 13))], [(15, (mkRat 8 13))], [(17, (mkRat 1400 13))], [(12, (mkRat 9 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 44 of the 8-atom cover, part 14, these witnesses imply membership in simplex 43 from the active inequalities. -/
def coverLeaf44 : CubeRootPolytopeCutTree 7 :=
  .simplex 43 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(9, (mkRat 1200 13))], [(8, (mkRat 1800 13))], [(14, (mkRat 8 13))], [(17, (mkRat 2000 13))], [(16, (mkRat 9 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 45 of the 8-atom cover, part 14, these witnesses imply membership in simplex 51 from the active inequalities. -/
def coverLeaf45 : CubeRootPolytopeCutTree 7 :=
  .simplex 51 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(9, (mkRat 1200 13))], [(17, (mkRat 9 13))], [(15, (mkRat 8 13))], [(14, (mkRat 7 13))], [(12, (mkRat 9 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 46 of the 8-atom cover, part 14, these witnesses imply membership in simplex 58 from the active inequalities. -/
def coverLeaf46 : CubeRootPolytopeCutTree 7 :=
  .simplex 58 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(16, (mkRat 1200 13))], [(17, (mkRat 5 13))], [(8, (mkRat 1600 13))], [(14, (mkRat 7 13))], [(12, (mkRat 9 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 47 of the 8-atom cover, part 14, these witnesses imply membership in simplex 62 from the active inequalities. -/
def coverLeaf47 : CubeRootPolytopeCutTree 7 :=
  .simplex 62 ![[(1, (mkRat 1400 13))], [(17, (mkRat 9 13))], [(16, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(8, (mkRat 1600 13))], [(14, (mkRat 7 13))], [(12, (mkRat 9 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 48 of the 8-atom cover, part 14, these witnesses imply membership in simplex 91 from the active inequalities. -/
def coverLeaf48 : CubeRootPolytopeCutTree 7 :=
  .simplex 91 ![[(4, (mkRat 1400 13))], [(17, (mkRat 6 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(8, (mkRat 1600 13))], [(14, (mkRat 7 13))], [(12, (mkRat 9 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 49 of the 8-atom cover, part 14, these witnesses imply membership in simplex 53 from the active inequalities. -/
def coverLeaf49 : CubeRootPolytopeCutTree 7 :=
  .simplex 53 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(9, (mkRat 1200 13))], [(17, (mkRat 9 13))], [(15, (mkRat 1600 13))], [(14, (mkRat 10 13))], [(13, (mkRat 1800 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 50 of the 8-atom cover, part 14, these witnesses imply membership in simplex 60 from the active inequalities. -/
def coverLeaf50 : CubeRootPolytopeCutTree 7 :=
  .simplex 60 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(16, (mkRat 1200 13))], [(17, (mkRat 5 13))], [(11, (mkRat 8 13)), (13, (mkRat 1600 13))], [(14, (mkRat 10 13))], [(13, (mkRat 1800 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 51 of the 8-atom cover, part 14, these witnesses imply membership in simplex 64 from the active inequalities. -/
def coverLeaf51 : CubeRootPolytopeCutTree 7 :=
  .simplex 64 ![[(1, (mkRat 1400 13))], [(17, (mkRat 9 13))], [(16, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(11, (mkRat 8 13)), (13, (mkRat 1600 13))], [(14, (mkRat 10 13))], [(13, (mkRat 1800 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 52 of the 8-atom cover, part 14, these witnesses imply membership in simplex 93 from the active inequalities. -/
def coverLeaf52 : CubeRootPolytopeCutTree 7 :=
  .simplex 93 ![[(4, (mkRat 1400 13))], [(17, (mkRat 6 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(11, (mkRat 8 13)), (13, (mkRat 1600 13))], [(14, (mkRat 10 13))], [(13, (mkRat 1800 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 53 of the 8-atom cover, part 14, these witnesses imply membership in simplex 48 from the active inequalities. -/
def coverLeaf53 : CubeRootPolytopeCutTree 7 :=
  .simplex 48 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(9, (mkRat 1200 13))], [(11, (mkRat 9 13)), (13, (mkRat 1800 13))], [(14, (mkRat 11 13))], [(13, (mkRat 2000 13))], [(16, (mkRat 15 13))], [(3, (mkRat 2800 13))]]
/-- At leaf 54 of the 8-atom cover, part 14, these witnesses imply membership in simplex 49 from the active inequalities. -/
def coverLeaf54 : CubeRootPolytopeCutTree 7 :=
  .simplex 49 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(9, (mkRat 1200 13))], [(11, (mkRat 9 13)), (13, (mkRat 1800 13))], [(14, (mkRat 11 13))], [(17, (mkRat 10 13))], [(16, (mkRat 9 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 55 of the 8-atom cover, part 14, these witnesses imply membership in simplex 50 from the active inequalities. -/
def coverLeaf55 : CubeRootPolytopeCutTree 7 :=
  .simplex 50 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(9, (mkRat 1200 13))], [(11, (mkRat 9 13)), (13, (mkRat 1800 13))], [(15, (mkRat 2200 13))], [(17, (mkRat 10 13))], [(13, (mkRat 1800 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 56 of the 8-atom cover, part 14, these witnesses imply membership in simplex 44 from the active inequalities. -/
def coverLeaf56 : CubeRootPolytopeCutTree 7 :=
  .simplex 44 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(9, (mkRat 1200 13))], [(8, (mkRat 1800 13))], [(17, (mkRat 8 13))], [(12, (mkRat 1400 13))], [(8, (mkRat 1800 13)), (11, (mkRat 9 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 57 of the 8-atom cover, part 14, these witnesses imply membership in simplex 51 from the active inequalities. -/
def coverLeaf57 : CubeRootPolytopeCutTree 7 :=
  .simplex 51 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(9, (mkRat 1200 13))], [(16, (mkRat 9 13))], [(17, (mkRat 8 13))], [(15, (mkRat 7 13))], [(8, (mkRat 1800 13)), (11, (mkRat 9 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 58 of the 8-atom cover, part 14, these witnesses imply membership in simplex 58 from the active inequalities. -/
def coverLeaf58 : CubeRootPolytopeCutTree 7 :=
  .simplex 58 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(17, (mkRat 1200 13))], [(16, (mkRat 5 13))], [(8, (mkRat 1600 13))], [(15, (mkRat 7 13))], [(8, (mkRat 1800 13)), (11, (mkRat 9 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 59 of the 8-atom cover, part 14, these witnesses imply membership in simplex 62 from the active inequalities. -/
def coverLeaf59 : CubeRootPolytopeCutTree 7 :=
  .simplex 62 ![[(1, (mkRat 1400 13))], [(13, (mkRat 9 13))], [(17, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(8, (mkRat 1600 13))], [(15, (mkRat 7 13))], [(8, (mkRat 1800 13)), (11, (mkRat 9 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 60 of the 8-atom cover, part 14, these witnesses imply membership in simplex 53 from the active inequalities. -/
def coverLeaf60 : CubeRootPolytopeCutTree 7 :=
  .simplex 53 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(9, (mkRat 1200 13))], [(16, (mkRat 9 13))], [(12, (mkRat 1600 13))], [(15, (mkRat 10 13))], [(11, (mkRat 9 13)), (12, (mkRat 1800 13)), (16, (mkRat 9 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 61 of the 8-atom cover, part 14, these witnesses imply membership in simplex 60 from the active inequalities. -/
def coverLeaf61 : CubeRootPolytopeCutTree 7 :=
  .simplex 60 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(17, (mkRat 1200 13))], [(16, (mkRat 5 13))], [(14, (mkRat 8 13))], [(15, (mkRat 10 13))], [(11, (mkRat 9 13)), (14, (mkRat 9 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 62 of the 8-atom cover, part 14, these witnesses imply membership in simplex 64 from the active inequalities. -/
def coverLeaf62 : CubeRootPolytopeCutTree 7 :=
  .simplex 64 ![[(1, (mkRat 1400 13))], [(13, (mkRat 9 13))], [(17, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(14, (mkRat 8 13))], [(15, (mkRat 10 13))], [(11, (mkRat 9 13)), (14, (mkRat 9 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 63 of the 8-atom cover, part 14, these witnesses imply membership in simplex 15 from the active inequalities. -/
def coverLeaf63 : CubeRootPolytopeCutTree 7 :=
  .simplex 15 ![[(7, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(15, (mkRat 1200 13))], [(12, (mkRat 1000 13))], [(11, (mkRat 7 13))], [(8, (mkRat 2000 13))], [(6, (mkRat 2800 13))], [(16, 1)]]
/-- At leaf 64 of the 8-atom cover, part 14, these witnesses imply membership in simplex 31 from the active inequalities. -/
def coverLeaf64 : CubeRootPolytopeCutTree 7 :=
  .simplex 31 ![[(7, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(16, (mkRat 9 13))], [(15, (mkRat 1200 13))], [(12, (mkRat 1000 13))], [(11, (mkRat 7 13))], [(8, (mkRat 2000 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 65 of the 8-atom cover, part 14, these witnesses imply membership in simplex 61 from the active inequalities. -/
def coverLeaf65 : CubeRootPolytopeCutTree 7 :=
  .simplex 61 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(15, (mkRat 1200 13)), (17, (mkRat 1200 13))], [(12, (mkRat 1000 13))], [(14, (mkRat 7 13))], [(8, (mkRat 2000 13))], [(17, (mkRat 1800 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 66 of the 8-atom cover, part 14, these witnesses imply membership in simplex 61 from the active inequalities. -/
def coverLeaf66 : CubeRootPolytopeCutTree 7 :=
  .simplex 61 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(16, (mkRat 1200 13))], [(12, (mkRat 1000 13))], [(14, (mkRat 7 13))], [(8, (mkRat 2000 13))], [(15, (mkRat 1800 13)), (16, (mkRat 1800 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 67 of the 8-atom cover, part 14, these witnesses imply membership in simplex 34 from the active inequalities. -/
def coverLeaf67 : CubeRootPolytopeCutTree 7 :=
  .simplex 34 ![[(7, (mkRat 1400 13))], [(18, (mkRat 1600 13))], [(13, (mkRat 9 13))], [(15, (mkRat 1600 13))], [(17, (mkRat 1000 13))], [(11, (mkRat 7 13))], [(8, (mkRat 2000 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 68 of the 8-atom cover, part 14, these witnesses imply membership in simplex 65 from the active inequalities. -/
def coverLeaf68 : CubeRootPolytopeCutTree 7 :=
  .simplex 65 ![[(1, (mkRat 1400 13))], [(13, (mkRat 9 13))], [(16, (mkRat 1600 13))], [(17, (mkRat 1000 13)), (18, (mkRat 1000 13))], [(14, (mkRat 7 13))], [(8, (mkRat 2000 13))], [(18, (mkRat 1800 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 69 of the 8-atom cover, part 14, these witnesses imply membership in simplex 65 from the active inequalities. -/
def coverLeaf69 : CubeRootPolytopeCutTree 7 :=
  .simplex 65 ![[(1, (mkRat 1400 13))], [(13, (mkRat 9 13))], [(16, (mkRat 1600 13))], [(18, (mkRat 1000 13))], [(14, (mkRat 7 13))], [(8, (mkRat 2000 13))], [(17, (mkRat 1800 13)), (18, (mkRat 1800 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 70 of the 8-atom cover, part 14, these witnesses imply membership in simplex 80 from the active inequalities. -/
def coverLeaf70 : CubeRootPolytopeCutTree 7 :=
  .simplex 80 ![[(5, (mkRat 1400 13))], [(18, (mkRat 1600 13))], [(13, (mkRat 9 13))], [(12, (mkRat 1600 13))], [(9, (mkRat 1400 13))], [(8, (mkRat 2000 13))], [(17, (mkRat 1800 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 71 of the 8-atom cover, part 14, these witnesses imply membership in simplex 15 from the active inequalities. -/
def coverLeaf71 : CubeRootPolytopeCutTree 7 :=
  .simplex 15 ![[(7, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(16, (mkRat 1200 13))], [(12, (mkRat 1000 13))], [(11, (mkRat 7 13))], [(8, (mkRat 2000 13))], [(6, (mkRat 2800 13))], [(14, 1)]]
/-- At leaf 72 of the 8-atom cover, part 14, these witnesses imply membership in simplex 38 from the active inequalities. -/
def coverLeaf72 : CubeRootPolytopeCutTree 7 :=
  .simplex 38 ![[(7, (mkRat 1400 13))], [(17, (mkRat 8 13))], [(16, (mkRat 1400 13))], [(15, (mkRat 1000 13))], [(11, (mkRat 7 13))], [(8, (mkRat 2000 13))], [(6, (mkRat 2800 13))], [(14, 1)]]
/-- At leaf 73 of the 8-atom cover, part 14, these witnesses imply membership in simplex 87 from the active inequalities. -/
def coverLeaf73 : CubeRootPolytopeCutTree 7 :=
  .simplex 87 ![[(4, (mkRat 1400 13))], [(17, (mkRat 6 13))], [(10, (mkRat 1400 13))], [(15, (mkRat 1000 13))], [(11, (mkRat 7 13))], [(8, (mkRat 2000 13))], [(6, (mkRat 2800 13))], [(14, 1)]]
/-- At leaf 74 of the 8-atom cover, part 14, these witnesses imply membership in simplex 82 from the active inequalities. -/
def coverLeaf74 : CubeRootPolytopeCutTree 7 :=
  .simplex 82 ![[(5, (mkRat 1400 13))], [(16, (mkRat 8 13))], [(12, (mkRat 1400 13))], [(15, (mkRat 1600 13))], [(9, (mkRat 1400 13))], [(8, (mkRat 2000 13))], [(6, (mkRat 2800 13))], [(14, 1)]]
/-- At leaf 75 of the 8-atom cover, part 14, these witnesses imply membership in simplex 96 from the active inequalities. -/
def coverLeaf75 : CubeRootPolytopeCutTree 7 :=
  .simplex 96 ![[(4, (mkRat 1400 13))], [(16, (mkRat 6 13))], [(10, (mkRat 1400 13))], [(15, (mkRat 1600 13))], [(9, (mkRat 1400 13))], [(8, (mkRat 2000 13))], [(6, (mkRat 2800 13))], [(14, 1)]]
/-- At leaf 76 of the 8-atom cover, part 14, these witnesses imply membership in simplex 41 from the active inequalities. -/
def coverLeaf76 : CubeRootPolytopeCutTree 7 :=
  .simplex 41 ![[(7, (mkRat 1400 13))], [(17, (mkRat 8 13))], [(13, (mkRat 7 13))], [(14, (mkRat 8 13))], [(15, (mkRat 1000 13)), (16, (mkRat 1000 13))], [(11, (mkRat 7 13))], [(8, (mkRat 2000 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 77 of the 8-atom cover, part 14, these witnesses imply membership in simplex 90 from the active inequalities. -/
def coverLeaf77 : CubeRootPolytopeCutTree 7 :=
  .simplex 90 ![[(4, (mkRat 1400 13))], [(17, (mkRat 6 13))], [(16, (mkRat 1400 13))], [(14, (mkRat 8 13))], [(15, (mkRat 1000 13)), (16, (mkRat 1000 13))], [(11, (mkRat 7 13))], [(8, (mkRat 2000 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 78 of the 8-atom cover, part 14, these witnesses imply membership in simplex 91 from the active inequalities. -/
def coverLeaf78 : CubeRootPolytopeCutTree 7 :=
  .simplex 91 ![[(4, (mkRat 1400 13))], [(13, (mkRat 6 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(8, (mkRat 1600 13))], [(17, (mkRat 7 13))], [(8, (mkRat 1800 13)), (11, (mkRat 9 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 79 of the 8-atom cover, part 14, these witnesses imply membership in simplex 93 from the active inequalities. -/
def coverLeaf79 : CubeRootPolytopeCutTree 7 :=
  .simplex 93 ![[(4, (mkRat 1400 13))], [(13, (mkRat 6 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(18, (mkRat 8 13))], [(17, (mkRat 10 13))], [(16, (mkRat 1800 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 80 of the 8-atom cover, part 14, these witnesses imply membership in simplex 94 from the active inequalities. -/
def coverLeaf80 : CubeRootPolytopeCutTree 7 :=
  .simplex 94 ![[(4, (mkRat 1400 13))], [(13, (mkRat 6 13))], [(10, (mkRat 1600 13))], [(15, (mkRat 1000 13))], [(18, (mkRat 7 13))], [(8, (mkRat 2000 13))], [(16, (mkRat 1800 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 81 of the 8-atom cover, part 14, these witnesses imply membership in simplex 41 from the active inequalities. -/
def coverLeaf81 : CubeRootPolytopeCutTree 7 :=
  .simplex 41 ![[(7, (mkRat 1400 13))], [(17, (mkRat 8 13))], [(13, (mkRat 7 13))], [(14, (mkRat 8 13))], [(16, (mkRat 1000 13))], [(11, (mkRat 7 13))], [(8, (mkRat 2000 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 82 of the 8-atom cover, part 14, these witnesses imply membership in simplex 90 from the active inequalities. -/
def coverLeaf82 : CubeRootPolytopeCutTree 7 :=
  .simplex 90 ![[(4, (mkRat 1400 13))], [(17, (mkRat 6 13))], [(15, (mkRat 1400 13)), (16, (mkRat 1400 13))], [(14, (mkRat 8 13))], [(16, (mkRat 1000 13))], [(11, (mkRat 7 13))], [(8, (mkRat 2000 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 83 of the 8-atom cover, part 14, these witnesses imply membership in simplex 81 from the active inequalities. -/
def coverLeaf83 : CubeRootPolytopeCutTree 7 :=
  .simplex 81 ![[(5, (mkRat 1400 13))], [(18, (mkRat 8 13))], [(12, (mkRat 1400 13))], [(17, (mkRat 8 13))], [(9, (mkRat 1400 13))], [(8, (mkRat 2000 13))], [(14, (mkRat 9 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 84 of the 8-atom cover, part 14, these witnesses imply membership in simplex 95 from the active inequalities. -/
def coverLeaf84 : CubeRootPolytopeCutTree 7 :=
  .simplex 95 ![[(4, (mkRat 1400 13))], [(18, (mkRat 6 13))], [(10, (mkRat 1400 13))], [(17, (mkRat 8 13))], [(9, (mkRat 1400 13))], [(8, (mkRat 2000 13))], [(14, (mkRat 9 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 85 of the 8-atom cover, part 14, these witnesses imply membership in simplex 83 from the active inequalities. -/
def coverLeaf85 : CubeRootPolytopeCutTree 7 :=
  .simplex 83 ![[(5, (mkRat 1400 13))], [(18, (mkRat 8 13))], [(13, (mkRat 7 13))], [(17, (mkRat 8 13))], [(9, (mkRat 1400 13))], [(8, (mkRat 2000 13))], [(16, (mkRat 1800 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 86 of the 8-atom cover, part 14, these witnesses imply membership in simplex 97 from the active inequalities. -/
def coverLeaf86 : CubeRootPolytopeCutTree 7 :=
  .simplex 97 ![[(4, (mkRat 1400 13))], [(18, (mkRat 6 13))], [(15, (mkRat 1400 13))], [(17, (mkRat 8 13))], [(9, (mkRat 1400 13))], [(8, (mkRat 2000 13))], [(16, (mkRat 1800 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 87 of the 8-atom cover, part 14, these witnesses imply membership in simplex 16 from the active inequalities. -/
def coverLeaf87 : CubeRootPolytopeCutTree 7 :=
  .simplex 16 ![[(7, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(16, (mkRat 1200 13))], [(11, (mkRat 8 13))], [(8, (mkRat 2200 13))], [(13, (mkRat 15 13))], [(15, (mkRat 28 13))], [(14, 1)]]
/-- At leaf 88 of the 8-atom cover, part 14, these witnesses imply membership in simplex 70 from the active inequalities. -/
def coverLeaf88 : CubeRootPolytopeCutTree 7 :=
  .simplex 70 ![[(5, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(16, (mkRat 1800 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 2200 13))], [(13, (mkRat 15 13))], [(15, (mkRat 28 13))], [(14, 1)]]
/-- At leaf 89 of the 8-atom cover, part 14, these witnesses imply membership in simplex 17 from the active inequalities. -/
def coverLeaf89 : CubeRootPolytopeCutTree 7 :=
  .simplex 17 ![[(7, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(16, (mkRat 1200 13))], [(11, (mkRat 8 13))], [(8, (mkRat 2200 13))], [(6, (mkRat 3000 13))], [(15, (mkRat 28 13))], [(3, 200)]]
/-- At leaf 90 of the 8-atom cover, part 14, these witnesses imply membership in simplex 71 from the active inequalities. -/
def coverLeaf90 : CubeRootPolytopeCutTree 7 :=
  .simplex 71 ![[(5, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(16, (mkRat 1800 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 2200 13))], [(6, (mkRat 3000 13))], [(15, (mkRat 28 13))], [(3, 200)]]
/-- At leaf 91 of the 8-atom cover, part 14, these witnesses imply membership in simplex 42 from the active inequalities. -/
def coverLeaf91 : CubeRootPolytopeCutTree 7 :=
  .simplex 42 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(9, (mkRat 1200 13))], [(8, (mkRat 1800 13))], [(16, (mkRat 8 13))], [(8, (mkRat 2000 13)), (11, (mkRat 10 13))], [(13, (mkRat 15 13))], [(3, (mkRat 2800 13))]]
/-- At leaf 92 of the 8-atom cover, part 14, these witnesses imply membership in simplex 48 from the active inequalities. -/
def coverLeaf92 : CubeRootPolytopeCutTree 7 :=
  .simplex 48 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(9, (mkRat 1200 13))], [(15, (mkRat 9 13))], [(16, (mkRat 11 13))], [(11, (mkRat 10 13)), (15, (mkRat 10 13))], [(13, (mkRat 15 13))], [(3, (mkRat 2800 13))]]
/-- At leaf 93 of the 8-atom cover, part 14, these witnesses imply membership in simplex 66 from the active inequalities. -/
def coverLeaf93 : CubeRootPolytopeCutTree 7 :=
  .simplex 66 ![[(5, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(16, (mkRat 9 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 2200 13))], [(14, (mkRat 10 13))], [(13, (mkRat 15 13))], [(3, (mkRat 2800 13))]]
/-- At leaf 94 of the 8-atom cover, part 14, these witnesses imply membership in simplex 26 from the active inequalities. -/
def coverLeaf94 : CubeRootPolytopeCutTree 7 :=
  .simplex 26 ![[(7, (mkRat 1400 13))], [(18, (mkRat 1600 13))], [(14, (mkRat 9 13))], [(17, (mkRat 1200 13))], [(11, (mkRat 8 13))], [(8, (mkRat 2200 13))], [(13, (mkRat 15 13))], [(3, (mkRat 2800 13))]]
/-- At leaf 95 of the 8-atom cover, part 14, these witnesses imply membership in simplex 54 from the active inequalities. -/
def coverLeaf95 : CubeRootPolytopeCutTree 7 :=
  .simplex 54 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(17, (mkRat 1200 13)), (18, (mkRat 1200 13))], [(15, (mkRat 8 13))], [(8, (mkRat 2200 13))], [(18, (mkRat 2000 13))], [(13, (mkRat 15 13))], [(3, (mkRat 2800 13))]]
/-- At leaf 96 of the 8-atom cover, part 14, these witnesses imply membership in simplex 54 from the active inequalities. -/
def coverLeaf96 : CubeRootPolytopeCutTree 7 :=
  .simplex 54 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(18, (mkRat 1200 13))], [(15, (mkRat 8 13))], [(8, (mkRat 2200 13))], [(17, (mkRat 2000 13)), (18, (mkRat 2000 13))], [(13, (mkRat 15 13))], [(3, (mkRat 2800 13))]]
/-- At leaf 97 of the 8-atom cover, part 14, these witnesses imply membership in simplex 76 from the active inequalities. -/
def coverLeaf97 : CubeRootPolytopeCutTree 7 :=
  .simplex 76 ![[(5, (mkRat 1400 13))], [(18, (mkRat 1600 13))], [(16, (mkRat 9 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 2200 13))], [(17, (mkRat 2000 13))], [(13, (mkRat 15 13))], [(3, (mkRat 2800 13))]]
/-- At leaf 98 of the 8-atom cover, part 14, these witnesses imply membership in simplex 18 from the active inequalities. -/
def coverLeaf98 : CubeRootPolytopeCutTree 7 :=
  .simplex 18 ![[(7, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(17, (mkRat 1200 13))], [(11, (mkRat 8 13))], [(16, (mkRat 11 13))], [(13, (mkRat 10 13))], [(6, (mkRat 2800 13))], [(15, 1)]]
/-- At leaf 99 of the 8-atom cover, part 14, these witnesses imply membership in simplex 72 from the active inequalities. -/
def coverLeaf99 : CubeRootPolytopeCutTree 7 :=
  .simplex 72 ![[(5, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(17, (mkRat 1800 13))], [(9, (mkRat 1600 13))], [(16, (mkRat 11 13))], [(13, (mkRat 10 13))], [(6, (mkRat 2800 13))], [(15, 1)]]
/-- At leaf 100 of the 8-atom cover, part 14, these witnesses imply membership in simplex 19 from the active inequalities. -/
def coverLeaf100 : CubeRootPolytopeCutTree 7 :=
  .simplex 19 ![[(7, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(18, (mkRat 1200 13))], [(12, (mkRat 1600 13))], [(16, (mkRat 7 13))], [(8, (mkRat 2000 13))], [(6, (mkRat 2800 13))], [(15, 1)]]
/-- At leaf 101 of the 8-atom cover, part 14, these witnesses imply membership in simplex 73 from the active inequalities. -/
def coverLeaf101 : CubeRootPolytopeCutTree 7 :=
  .simplex 73 ![[(5, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(18, (mkRat 1800 13))], [(17, (mkRat 1600 13))], [(16, (mkRat 7 13))], [(8, (mkRat 2000 13))], [(6, (mkRat 2800 13))], [(15, 1)]]
/-- At leaf 102 of the 8-atom cover, part 14, these witnesses imply membership in simplex 75 from the active inequalities. -/
def coverLeaf102 : CubeRootPolytopeCutTree 7 :=
  .simplex 75 ![[(5, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(12, (mkRat 1800 13))], [(17, (mkRat 1600 13))], [(9, (mkRat 1400 13))], [(8, (mkRat 2000 13))], [(6, (mkRat 2800 13))], [(15, 1)]]
/-- At leaf 103 of the 8-atom cover, part 14, these witnesses imply membership in simplex 67 from the active inequalities. -/
def coverLeaf103 : CubeRootPolytopeCutTree 7 :=
  .simplex 67 ![[(5, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(14, (mkRat 9 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 2200 13))], [(17, (mkRat 2000 13))], [(13, (mkRat 9 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 104 of the 8-atom cover, part 14, these witnesses imply membership in simplex 68 from the active inequalities. -/
def coverLeaf104 : CubeRootPolytopeCutTree 7 :=
  .simplex 68 ![[(5, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(14, (mkRat 9 13))], [(9, (mkRat 1600 13))], [(16, (mkRat 2200 13))], [(17, (mkRat 2000 13))], [(15, (mkRat 9 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 105 of the 8-atom cover, part 14, these witnesses imply membership in simplex 69 from the active inequalities. -/
def coverLeaf105 : CubeRootPolytopeCutTree 7 :=
  .simplex 69 ![[(5, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(14, (mkRat 9 13))], [(17, (mkRat 8 13))], [(16, (mkRat 1400 13))], [(8, (mkRat 2000 13))], [(15, (mkRat 9 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 106 of the 8-atom cover, part 14, these witnesses imply membership in simplex 74 from the active inequalities. -/
def coverLeaf106 : CubeRootPolytopeCutTree 7 :=
  .simplex 74 ![[(5, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(12, (mkRat 1800 13))], [(17, (mkRat 8 13))], [(9, (mkRat 1400 13))], [(8, (mkRat 2000 13))], [(15, (mkRat 9 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 107 of the 8-atom cover, part 14, these witnesses imply membership in simplex 18 from the active inequalities. -/
def coverLeaf107 : CubeRootPolytopeCutTree 7 :=
  .simplex 18 ![[(7, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(16, (mkRat 1200 13))], [(11, (mkRat 8 13))], [(18, (mkRat 11 13))], [(13, (mkRat 10 13))], [(6, (mkRat 2800 13))], [(17, 1)]]
/-- At leaf 108 of the 8-atom cover, part 14, these witnesses imply membership in simplex 19 from the active inequalities. -/
def coverLeaf108 : CubeRootPolytopeCutTree 7 :=
  .simplex 19 ![[(7, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(16, (mkRat 1200 13))], [(12, (mkRat 1600 13))], [(18, (mkRat 7 13))], [(8, (mkRat 2000 13))], [(6, (mkRat 2800 13))], [(17, 1)]]
/-- At leaf 109 of the 8-atom cover, part 14, these witnesses imply membership in simplex 27 from the active inequalities. -/
def coverLeaf109 : CubeRootPolytopeCutTree 7 :=
  .simplex 27 ![[(7, (mkRat 1400 13))], [(15, (mkRat 1600 13))], [(17, (mkRat 9 13))], [(16, (mkRat 1200 13))], [(11, (mkRat 8 13))], [(18, (mkRat 11 13))], [(13, (mkRat 10 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 110 of the 8-atom cover, part 14, these witnesses imply membership in simplex 28 from the active inequalities. -/
def coverLeaf110 : CubeRootPolytopeCutTree 7 :=
  .simplex 28 ![[(7, (mkRat 1400 13))], [(15, (mkRat 1600 13))], [(17, (mkRat 9 13))], [(16, (mkRat 1200 13))], [(12, (mkRat 1600 13))], [(18, (mkRat 7 13))], [(8, (mkRat 2000 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 111 of the 8-atom cover, part 14, these witnesses imply membership in simplex 77 from the active inequalities. -/
def coverLeaf111 : CubeRootPolytopeCutTree 7 :=
  .simplex 77 ![[(5, (mkRat 1400 13))], [(15, (mkRat 1600 13)), (16, (mkRat 1600 13))], [(14, (mkRat 9 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 2200 13))], [(17, (mkRat 10 13))], [(13, (mkRat 9 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 112 of the 8-atom cover, part 14, these witnesses imply membership in simplex 78 from the active inequalities. -/
def coverLeaf112 : CubeRootPolytopeCutTree 7 :=
  .simplex 78 ![[(5, (mkRat 1400 13))], [(15, (mkRat 1600 13)), (16, (mkRat 1600 13))], [(14, (mkRat 9 13))], [(9, (mkRat 1600 13))], [(18, (mkRat 11 13))], [(17, (mkRat 10 13))], [(16, (mkRat 1800 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 113 of the 8-atom cover, part 14, these witnesses imply membership in simplex 79 from the active inequalities. -/
def coverLeaf113 : CubeRootPolytopeCutTree 7 :=
  .simplex 79 ![[(5, (mkRat 1400 13))], [(15, (mkRat 1600 13)), (16, (mkRat 1600 13))], [(14, (mkRat 9 13))], [(12, (mkRat 1600 13))], [(18, (mkRat 7 13))], [(8, (mkRat 2000 13))], [(16, (mkRat 1800 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 114 of the 8-atom cover, part 14, these witnesses imply membership in simplex 43 from the active inequalities. -/
def coverLeaf114 : CubeRootPolytopeCutTree 7 :=
  .simplex 43 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(9, (mkRat 1200 13))], [(8, (mkRat 1800 13))], [(17, (mkRat 8 13))], [(12, (mkRat 2000 13))], [(13, (mkRat 9 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 115 of the 8-atom cover, part 14, these witnesses imply membership in simplex 49 from the active inequalities. -/
def coverLeaf115 : CubeRootPolytopeCutTree 7 :=
  .simplex 49 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(9, (mkRat 1200 13))], [(16, (mkRat 9 13))], [(17, (mkRat 11 13))], [(18, (mkRat 10 13))], [(13, (mkRat 9 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 116 of the 8-atom cover, part 14, these witnesses imply membership in simplex 50 from the active inequalities. -/
def coverLeaf116 : CubeRootPolytopeCutTree 7 :=
  .simplex 50 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(9, (mkRat 1200 13))], [(16, (mkRat 9 13))], [(12, (mkRat 2200 13))], [(18, (mkRat 10 13))], [(15, (mkRat 1800 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 117 of the 8-atom cover, part 14, these witnesses imply membership in simplex 55 from the active inequalities. -/
def coverLeaf117 : CubeRootPolytopeCutTree 7 :=
  .simplex 55 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(17, (mkRat 1200 13))], [(16, (mkRat 8 13))], [(8, (mkRat 2200 13))], [(18, (mkRat 10 13))], [(13, (mkRat 9 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 118 of the 8-atom cover, part 14, these witnesses imply membership in simplex 56 from the active inequalities. -/
def coverLeaf118 : CubeRootPolytopeCutTree 7 :=
  .simplex 56 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(17, (mkRat 1200 13))], [(16, (mkRat 8 13))], [(19, (mkRat 11 13))], [(18, (mkRat 10 13))], [(15, (mkRat 1800 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 119 of the 8-atom cover, part 14, these witnesses imply membership in simplex 57 from the active inequalities. -/
def coverLeaf119 : CubeRootPolytopeCutTree 7 :=
  .simplex 57 ![[(1, (mkRat 1400 13))], [(10, (mkRat 1800 13))], [(17, (mkRat 1200 13))], [(12, (mkRat 1600 13))], [(19, (mkRat 7 13))], [(8, (mkRat 2000 13))], [(15, (mkRat 1800 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 120 of the 8-atom cover, part 14, these witnesses imply membership in simplex 77 from the active inequalities. -/
def coverLeaf120 : CubeRootPolytopeCutTree 7 :=
  .simplex 77 ![[(5, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(14, (mkRat 9 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 2200 13))], [(18, (mkRat 10 13))], [(13, (mkRat 9 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 121 of the 8-atom cover, part 14, these witnesses imply membership in simplex 78 from the active inequalities. -/
def coverLeaf121 : CubeRootPolytopeCutTree 7 :=
  .simplex 78 ![[(5, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(14, (mkRat 9 13))], [(9, (mkRat 1600 13))], [(19, (mkRat 11 13))], [(18, (mkRat 10 13))], [(15, (mkRat 1800 13)), (17, (mkRat 1800 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 122 of the 8-atom cover, part 14, these witnesses imply membership in simplex 79 from the active inequalities. -/
def coverLeaf122 : CubeRootPolytopeCutTree 7 :=
  .simplex 79 ![[(5, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(14, (mkRat 9 13))], [(12, (mkRat 1600 13))], [(19, (mkRat 7 13))], [(8, (mkRat 2000 13))], [(15, (mkRat 1800 13)), (17, (mkRat 1800 13))], [(0, (mkRat 2800 13))]]
/-- Retrieves a row of the 8-atom mark table by its bounded index. -/
def rowAt (i : Fin 227) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 8)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 8-atom cover, part 14. -/
def simplexGroup01 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15]
/-- The list of simplices charged together as group 2 of the 8-atom cover, part 14. -/
def simplexGroup02 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20, quadratureSimplex21, quadratureSimplex22, quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27, quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31]
/-- The list of simplices charged together as group 3 of the 8-atom cover, part 14. -/
def simplexGroup03 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36, quadratureSimplex37, quadratureSimplex38, quadratureSimplex39, quadratureSimplex40, quadratureSimplex41, quadratureSimplex42, quadratureSimplex43, quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47]
/-- The list of simplices charged together as group 4 of the 8-atom cover, part 14. -/
def simplexGroup04 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex48, quadratureSimplex49, quadratureSimplex50, quadratureSimplex51, quadratureSimplex52, quadratureSimplex53, quadratureSimplex54, quadratureSimplex55, quadratureSimplex56, quadratureSimplex57, quadratureSimplex58, quadratureSimplex59, quadratureSimplex60, quadratureSimplex61, quadratureSimplex62, quadratureSimplex63]
/-- The list of simplices charged together as group 5 of the 8-atom cover, part 14. -/
def simplexGroup05 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex64, quadratureSimplex65, quadratureSimplex66, quadratureSimplex67, quadratureSimplex68, quadratureSimplex69, quadratureSimplex70, quadratureSimplex71, quadratureSimplex72, quadratureSimplex73, quadratureSimplex74, quadratureSimplex75, quadratureSimplex76, quadratureSimplex77, quadratureSimplex78, quadratureSimplex79]
/-- The list of simplices charged together as group 6 of the 8-atom cover, part 14. -/
def simplexGroup06 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex80, quadratureSimplex81, quadratureSimplex82, quadratureSimplex83, quadratureSimplex84, quadratureSimplex85, quadratureSimplex86, quadratureSimplex87, quadratureSimplex88, quadratureSimplex89, quadratureSimplex90, quadratureSimplex91, quadratureSimplex92, quadratureSimplex93, quadratureSimplex94, quadratureSimplex95]
/-- The list of simplices charged together as group 7 of the 8-atom cover, part 14. -/
def simplexGroup07 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex96, quadratureSimplex97]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of the 8-atom cover, part 14. -/
def certificate : CubeRootPolytopeSimplexCertificate 7 :=
  ⟨rowAt 94, [.gapLower 0, .subset 43, .subset 136, .subset 31, .subset 30, .subset 71, .subset 80, .subset 73, .gapLower 1, .subset 131, .subset 49],
    (simplexGroup01 ++
      simplexGroup02 ++
      simplexGroup03 ++
      simplexGroup04 ++
      simplexGroup05 ++
      simplexGroup06 ++
      simplexGroup07),
    .split ![131, -69, -269, 131, -69, -69, -69, 131]
      (.split ![131, -269, -69, 131, -69, -69, -69, 131]
        (.split coordinateRow128
          (.split ![0, 0, 0, 1, -1, 0, -1, 1]
            (.split coordinateRow129
              (.split coordinateRow130
                (.split coordinateRow15
                  (coverLeaf0)
                  (coverLeaf1))
                (coverLeaf2))
              (.split coordinateRow131
                (.split coordinateRow132
                  (coverLeaf3)
                  (coverLeaf4))
                (.split coordinateRow133
                  (coverLeaf5)
                  (coverLeaf6))))
            (.split coordinateRow129
              (.split coordinateRow134
                (coverLeaf7)
                (.split ![-131, -131, -131, 69, -331, 69, -131, 269]
                  (coverLeaf8)
                  (coverLeaf9)))
              (.split coordinateRow131
                (.split coordinateRow132
                  (coverLeaf10)
                  (coverLeaf11))
                (.split coordinateRow133
                  (coverLeaf12)
                  (coverLeaf13)))))
          (.split coordinateRow135
            (.split coordinateRow132
              (.split coordinateRow130
                (coverLeaf14)
                (.split coordinateRow129
                  (coverLeaf15)
                  (coverLeaf16)))
              (.split coordinateRow136
                (.split coordinateRow131
                  (coverLeaf17)
                  (coverLeaf18))
                (.split coordinateRow133
                  (coverLeaf19)
                  (coverLeaf20))))
            (.split coordinateRow137
              (.split coordinateRow130
                (coverLeaf21)
                (.split coordinateRow129
                  (coverLeaf22)
                  (coverLeaf23)))
              (.split coordinateRow138
                (.split coordinateRow139
                  (coverLeaf24)
                  (coverLeaf25))
                (.split coordinateRow136
                  (coverLeaf26)
                  (coverLeaf27))))))
        (.split coordinateRow135
          (.split coordinateRow128
            (.split coordinateRow132
              (.split coordinateRow129
                (.split coordinateRow134
                  (coverLeaf28)
                  (coverLeaf29))
                (.split coordinateRow140
                  (coverLeaf30)
                  (coverLeaf31)))
              (.split coordinateRow131
                (coverLeaf32)
                (.split coordinateRow133
                  (coverLeaf33)
                  (coverLeaf34))))
            (.split coordinateRow132
              (.split coordinateRow129
                (coverLeaf35)
                (.split coordinateRow140
                  (coverLeaf36)
                  (coverLeaf37)))
              (.split coordinateRow136
                (.split coordinateRow131
                  (coverLeaf38)
                  (coverLeaf39))
                (.split coordinateRow133
                  (coverLeaf40)
                  (coverLeaf41)))))
          (.split coordinateRow141
            (.split coordinateRow137
              (.split coordinateRow129
                (coverLeaf42)
                (.split coordinateRow140
                  (coverLeaf43)
                  (coverLeaf44)))
              (.split coordinateRow138
                (.split coordinateRow139
                  (coverLeaf45)
                  (coverLeaf46))
                (.split coordinateRow136
                  (coverLeaf47)
                  (coverLeaf48))))
            (.split coordinateRow140
              (.split coordinateRow138
                (.split coordinateRow139
                  (coverLeaf49)
                  (coverLeaf50))
                (.split coordinateRow136
                  (coverLeaf51)
                  (coverLeaf52)))
              (.split coordinateRow129
                (coverLeaf53)
                (.split coordinateRow137
                  (coverLeaf54)
                  (coverLeaf55)))))))
      (.split coordinateRow140
        (.split coordinateRow136
          (.split coordinateRow142
            (.split coordinateRow141
              (.split coordinateRow139
                (.split coordinateRow137
                  (coverLeaf56)
                  (coverLeaf57))
                (.split coordinateRow138
                  (coverLeaf58)
                  (coverLeaf59)))
              (.split coordinateRow139
                (coverLeaf60)
                (.split coordinateRow138
                  (coverLeaf61)
                  (coverLeaf62))))
            (.split coordinateRow131
              (.split coordinateRow128
                (coverLeaf63)
                (.split coordinateRow135
                  (coverLeaf64)
                  (coverLeaf65)))
              (.split coordinateRow138
                (coverLeaf66)
                (.split coordinateRow143
                  (.split coordinateRow135
                    (coverLeaf67)
                    (coverLeaf68))
                  (.split coordinateRow144
                    (coverLeaf69)
                    (coverLeaf70))))))
          (.split coordinateRow128
            (.split coordinateRow143
              (.split coordinateRow131
                (coverLeaf71)
                (.split coordinateRow133
                  (coverLeaf72)
                  (coverLeaf73)))
              (.split coordinateRow145
                (coverLeaf74)
                (coverLeaf75)))
            (.split coordinateRow144
              (.split coordinateRow135
                (.split coordinateRow133
                  (coverLeaf76)
                  (coverLeaf77))
                (.split coordinateRow141
                  (coverLeaf78)
                  (.split coordinateRow142
                    (coverLeaf79)
                    (coverLeaf80))))
              (.split coordinateRow143
                (.split coordinateRow133
                  (coverLeaf81)
                  (coverLeaf82))
                (.split coordinateRow146
                  (.split coordinateRow145
                    (coverLeaf83)
                    (coverLeaf84))
                  (.split coordinateRow145
                    (coverLeaf85)
                    (coverLeaf86)))))))
        (.split coordinateRow129
          (.split coordinateRow128
            (.split coordinateRow134
              (.split coordinateRow143
                (coverLeaf87)
                (coverLeaf88))
              (.split coordinateRow143
                (coverLeaf89)
                (coverLeaf90)))
            (.split coordinateRow142
              (.split coordinateRow141
                (coverLeaf91)
                (coverLeaf92))
              (.split coordinateRow146
                (coverLeaf93)
                (.split coordinateRow143
                  (.split coordinateRow135
                    (coverLeaf94)
                    (coverLeaf95))
                  (.split coordinateRow144
                    (coverLeaf96)
                    (coverLeaf97))))))
          (.split coordinateRow146
            (.split coordinateRow128
              (.split coordinateRow132
                (.split coordinateRow143
                  (coverLeaf98)
                  (coverLeaf99))
                (.split coordinateRow131
                  (.split coordinateRow143
                    (coverLeaf100)
                    (coverLeaf101))
                  (coverLeaf102)))
              (.split ![1, 2, 0, 1, 0, 0, -1, 0]
                (.split ![1, 1, 1, 1, 0, 0, -1, 0]
                  (coverLeaf103)
                  (coverLeaf104))
                (.split coordinateRow136
                  (coverLeaf105)
                  (coverLeaf106))))
            (.split coordinateRow135
              (.split coordinateRow143
                (.split coordinateRow128
                  (.split coordinateRow132
                    (coverLeaf107)
                    (coverLeaf108))
                  (.split coordinateRow132
                    (coverLeaf109)
                    (coverLeaf110)))
                (.split coordinateRow147
                  (coverLeaf111)
                  (.split coordinateRow148
                    (coverLeaf112)
                    (coverLeaf113))))
              (.split coordinateRow142
                (.split coordinateRow141
                  (coverLeaf114)
                  (.split coordinateRow137
                    (coverLeaf115)
                    (coverLeaf116)))
                (.split coordinateRow144
                  (.split coordinateRow137
                    (coverLeaf117)
                    (.split coordinateRow139
                      (coverLeaf118)
                      (coverLeaf119)))
                  (.split coordinateRow147
                    (coverLeaf120)
                    (.split coordinateRow148
                      (coverLeaf121)
                      (coverLeaf122)))))))))⟩

end LeanGoldbach.CubeRootEightPolytopePart14
