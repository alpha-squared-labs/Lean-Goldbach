/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part09.Data02

namespace LeanGoldbach.CubeRootEightPolytopePart09

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- At leaf 87 of the 8-atom cover, part 9, these witnesses imply membership in simplex 116 from the active inequalities. -/
def coverLeaf87 : CubeRootPolytopeCutTree 7 :=
  .simplex 116 ![[(3, 300)], [(1, 200)], [(2, 400)], [(18, 300)], [(4, (mkRat 1100 3))], [(15, (mkRat 1300 3))], [(17, (mkRat 17 6))], [(0, (mkRat 1600 3))]]
/-- At leaf 88 of the 8-atom cover, part 9, these witnesses imply membership in simplex 37 from the active inequalities. -/
def coverLeaf88 : CubeRootPolytopeCutTree 7 :=
  .simplex 37 ![[(3, 300)], [(5, 200)], [(18, (mkRat 800 3))], [(2, 400)], [(16, (mkRat 1100 3))], [(14, (mkRat 13 6))], [(17, 2)], [(9, (mkRat 1600 3))]]
/-- At leaf 89 of the 8-atom cover, part 9, these witnesses imply membership in simplex 117 from the active inequalities. -/
def coverLeaf89 : CubeRootPolytopeCutTree 7 :=
  .simplex 117 ![[(3, 300)], [(1, 200)], [(2, 400)], [(18, 300)], [(4, (mkRat 1100 3))], [(14, (mkRat 13 6))], [(17, 2)], [(9, (mkRat 1600 3))]]
/-- At leaf 90 of the 8-atom cover, part 9, these witnesses imply membership in simplex 14 from the active inequalities. -/
def coverLeaf90 : CubeRootPolytopeCutTree 7 :=
  .simplex 14 ![[(3, 300)], [(5, 200)], [(16, (mkRat 800 3))], [(18, 400)], [(17, (mkRat 1100 3))], [(8, (mkRat 1100 3))], [(12, 300)], [(13, (mkRat 1400 3))]]
/-- At leaf 91 of the 8-atom cover, part 9, these witnesses imply membership in simplex 46 from the active inequalities. -/
def coverLeaf91 : CubeRootPolytopeCutTree 7 :=
  .simplex 46 ![[(3, 300)], [(5, 200)], [(19, (mkRat 800 3))], [(18, (mkRat 700 3))], [(14, (mkRat 1100 3))], [(8, (mkRat 1100 3))], [(12, 300)], [(13, (mkRat 1400 3))]]
/-- At leaf 92 of the 8-atom cover, part 9, these witnesses imply membership in simplex 132 from the active inequalities. -/
def coverLeaf92 : CubeRootPolytopeCutTree 7 :=
  .simplex 132 ![[(3, 300)], [(11, 200)], [(19, (mkRat 500 3))], [(16, (mkRat 700 3))], [(14, (mkRat 1100 3))], [(8, (mkRat 1100 3))], [(12, 300)], [(13, (mkRat 1400 3))]]
/-- At leaf 93 of the 8-atom cover, part 9, these witnesses imply membership in simplex 6 from the active inequalities. -/
def coverLeaf93 : CubeRootPolytopeCutTree 7 :=
  .simplex 6 ![[(3, 300)], [(5, 200)], [(16, (mkRat 800 3))], [(14, 400)], [(8, 400)], [(18, (mkRat 5 3))], [(19, (mkRat 3 2))], [(13, (mkRat 1400 3))]]
/-- At leaf 94 of the 8-atom cover, part 9, these witnesses imply membership in simplex 7 from the active inequalities. -/
def coverLeaf94 : CubeRootPolytopeCutTree 7 :=
  .simplex 7 ![[(3, 300)], [(5, 200)], [(16, (mkRat 800 3))], [(14, 400)], [(8, 400)], [(12, (mkRat 1000 3))], [(19, (mkRat 5 2))], [(0, (mkRat 1400 3))]]
/-- At leaf 95 of the 8-atom cover, part 9, these witnesses imply membership in simplex 8 from the active inequalities. -/
def coverLeaf95 : CubeRootPolytopeCutTree 7 :=
  .simplex 8 ![[(3, 300)], [(5, 200)], [(16, (mkRat 800 3))], [(14, 400)], [(17, 400)], [(18, (mkRat 11 6))], [(12, 300)], [(13, (mkRat 1400 3))]]
/-- At leaf 96 of the 8-atom cover, part 9, these witnesses imply membership in simplex 69 from the active inequalities. -/
def coverLeaf96 : CubeRootPolytopeCutTree 7 :=
  .simplex 69 ![[(3, 300)], [(10, 200)], [(16, (mkRat 1000 3))], [(19, 400)], [(17, (mkRat 1100 3))], [(8, (mkRat 1100 3))], [(12, 300)], [(13, (mkRat 1400 3))]]
/-- At leaf 97 of the 8-atom cover, part 9, these witnesses imply membership in simplex 89 from the active inequalities. -/
def coverLeaf97 : CubeRootPolytopeCutTree 7 :=
  .simplex 89 ![[(3, 300)], [(10, 200)], [(18, (mkRat 1000 3))], [(19, 300)], [(15, (mkRat 1100 3))], [(8, (mkRat 1100 3))], [(12, 300)], [(13, (mkRat 1400 3))]]
/-- At leaf 98 of the 8-atom cover, part 9, these witnesses imply membership in simplex 143 from the active inequalities. -/
def coverLeaf98 : CubeRootPolytopeCutTree 7 :=
  .simplex 143 ![[(3, 300)], [(11, 200)], [(18, (mkRat 500 3))], [(16, 300)], [(15, (mkRat 1100 3))], [(8, (mkRat 1100 3))], [(12, 300)], [(13, (mkRat 1400 3))]]
/-- At leaf 99 of the 8-atom cover, part 9, these witnesses imply membership in simplex 61 from the active inequalities. -/
def coverLeaf99 : CubeRootPolytopeCutTree 7 :=
  .simplex 61 ![[(3, 300)], [(10, 200)], [(16, (mkRat 1000 3))], [(15, 400)], [(8, 400)], [(18, (mkRat 5 3))], [(19, (mkRat 3 2))], [(13, (mkRat 1400 3))]]
/-- At leaf 100 of the 8-atom cover, part 9, these witnesses imply membership in simplex 62 from the active inequalities. -/
def coverLeaf100 : CubeRootPolytopeCutTree 7 :=
  .simplex 62 ![[(3, 300)], [(10, 200)], [(16, (mkRat 1000 3))], [(15, 400)], [(8, 400)], [(12, (mkRat 1000 3))], [(19, (mkRat 5 2))], [(0, (mkRat 1400 3))]]
/-- At leaf 101 of the 8-atom cover, part 9, these witnesses imply membership in simplex 63 from the active inequalities. -/
def coverLeaf101 : CubeRootPolytopeCutTree 7 :=
  .simplex 63 ![[(3, 300)], [(10, 200)], [(16, (mkRat 1000 3))], [(15, 400)], [(17, 400)], [(18, (mkRat 11 6))], [(12, 300)], [(13, (mkRat 1400 3))]]
/-- At leaf 102 of the 8-atom cover, part 9, these witnesses imply membership in simplex 75 from the active inequalities. -/
def coverLeaf102 : CubeRootPolytopeCutTree 7 :=
  .simplex 75 ![[(3, 300)], [(10, 200)], [(14, (mkRat 1000 3))], [(8, 400)], [(15, (mkRat 800 3))], [(18, (mkRat 5 3))], [(17, (mkRat 3 2))], [(13, (mkRat 1400 3))]]
/-- At leaf 103 of the 8-atom cover, part 9, these witnesses imply membership in simplex 77 from the active inequalities. -/
def coverLeaf103 : CubeRootPolytopeCutTree 7 :=
  .simplex 77 ![[(3, 300)], [(10, 200)], [(14, (mkRat 1000 3))], [(8, 400)], [(16, (mkRat 4 3))], [(18, (mkRat 7 6))], [(19, 300)], [(13, (mkRat 1400 3))]]
/-- At leaf 104 of the 8-atom cover, part 9, these witnesses imply membership in simplex 78 from the active inequalities. -/
def coverLeaf104 : CubeRootPolytopeCutTree 7 :=
  .simplex 78 ![[(3, 300)], [(10, 200)], [(14, (mkRat 1000 3))], [(8, 400)], [(16, (mkRat 4 3))], [(17, (mkRat 7 6))], [(19, 400)], [(4, (mkRat 1400 3))]]
/-- At leaf 105 of the 8-atom cover, part 9, these witnesses imply membership in simplex 76 from the active inequalities. -/
def coverLeaf105 : CubeRootPolytopeCutTree 7 :=
  .simplex 76 ![[(3, 300)], [(10, 200)], [(14, (mkRat 1000 3))], [(8, 400)], [(15, (mkRat 800 3))], [(19, (mkRat 1000 3))], [(17, (mkRat 5 2))], [(0, (mkRat 1400 3))]]
/-- At leaf 106 of the 8-atom cover, part 9, these witnesses imply membership in simplex 79 from the active inequalities. -/
def coverLeaf106 : CubeRootPolytopeCutTree 7 :=
  .simplex 79 ![[(3, 300)], [(10, 200)], [(14, (mkRat 1000 3))], [(8, 400)], [(12, (mkRat 800 3))], [(19, (mkRat 1300 3))], [(18, (mkRat 5 2))], [(0, (mkRat 1400 3))]]
/-- At leaf 107 of the 8-atom cover, part 9, these witnesses imply membership in simplex 80 from the active inequalities. -/
def coverLeaf107 : CubeRootPolytopeCutTree 7 :=
  .simplex 80 ![[(3, 300)], [(10, 200)], [(14, (mkRat 1000 3))], [(8, 400)], [(12, (mkRat 800 3))], [(17, (mkRat 13 6))], [(18, 2)], [(4, (mkRat 1400 3))]]
/-- At leaf 108 of the 8-atom cover, part 9, these witnesses imply membership in simplex 92 from the active inequalities. -/
def coverLeaf108 : CubeRootPolytopeCutTree 7 :=
  .simplex 92 ![[(3, 300)], [(10, 200)], [(19, (mkRat 1000 3))], [(18, 300)], [(8, (mkRat 1100 3))], [(15, (mkRat 700 3))], [(17, 300)], [(13, (mkRat 1400 3))]]
/-- At leaf 109 of the 8-atom cover, part 9, these witnesses imply membership in simplex 146 from the active inequalities. -/
def coverLeaf109 : CubeRootPolytopeCutTree 7 :=
  .simplex 146 ![[(3, 300)], [(11, 200)], [(19, (mkRat 500 3))], [(14, 300)], [(8, (mkRat 1100 3))], [(15, (mkRat 700 3))], [(17, 300)], [(13, (mkRat 1400 3))]]
/-- At leaf 110 of the 8-atom cover, part 9, these witnesses imply membership in simplex 81 from the active inequalities. -/
def coverLeaf110 : CubeRootPolytopeCutTree 7 :=
  .simplex 81 ![[(3, 300)], [(10, 200)], [(14, (mkRat 1000 3))], [(18, 400)], [(16, (mkRat 11 6))], [(15, (mkRat 700 3))], [(17, 300)], [(13, (mkRat 1400 3))]]
/-- At leaf 111 of the 8-atom cover, part 9, these witnesses imply membership in simplex 93 from the active inequalities. -/
def coverLeaf111 : CubeRootPolytopeCutTree 7 :=
  .simplex 93 ![[(3, 300)], [(10, 200)], [(19, (mkRat 1000 3))], [(18, 300)], [(8, (mkRat 1100 3))], [(12, (mkRat 700 3))], [(17, 400)], [(4, (mkRat 1400 3))]]
/-- At leaf 112 of the 8-atom cover, part 9, these witnesses imply membership in simplex 147 from the active inequalities. -/
def coverLeaf112 : CubeRootPolytopeCutTree 7 :=
  .simplex 147 ![[(3, 300)], [(11, 200)], [(19, (mkRat 500 3))], [(14, 300)], [(8, (mkRat 1100 3))], [(12, (mkRat 700 3))], [(17, 400)], [(4, (mkRat 1400 3))]]
/-- At leaf 113 of the 8-atom cover, part 9, these witnesses imply membership in simplex 82 from the active inequalities. -/
def coverLeaf113 : CubeRootPolytopeCutTree 7 :=
  .simplex 82 ![[(3, 300)], [(10, 200)], [(14, (mkRat 1000 3))], [(18, 400)], [(16, (mkRat 11 6))], [(12, (mkRat 700 3))], [(17, 400)], [(4, (mkRat 1400 3))]]
/-- At leaf 114 of the 8-atom cover, part 9, these witnesses imply membership in simplex 40 from the active inequalities. -/
def coverLeaf114 : CubeRootPolytopeCutTree 7 :=
  .simplex 40 ![[(3, 300)], [(5, 200)], [(16, (mkRat 800 3))], [(8, 400)], [(17, (mkRat 5 3))], [(18, (mkRat 3 2))], [(14, (mkRat 1000 3))], [(9, (mkRat 1400 3))]]
/-- At leaf 115 of the 8-atom cover, part 9, these witnesses imply membership in simplex 39 from the active inequalities. -/
def coverLeaf115 : CubeRootPolytopeCutTree 7 :=
  .simplex 39 ![[(3, 300)], [(5, 200)], [(16, (mkRat 800 3))], [(8, 400)], [(12, (mkRat 1000 3))], [(14, (mkRat 1100 3))], [(19, (mkRat 5 2))], [(0, (mkRat 1400 3))]]
/-- At leaf 116 of the 8-atom cover, part 9, these witnesses imply membership in simplex 38 from the active inequalities. -/
def coverLeaf116 : CubeRootPolytopeCutTree 7 :=
  .simplex 38 ![[(3, 300)], [(5, 200)], [(16, (mkRat 800 3))], [(8, 400)], [(12, (mkRat 1000 3))], [(18, (mkRat 11 6))], [(19, (mkRat 5 3))], [(9, (mkRat 1400 3))]]
/-- At leaf 117 of the 8-atom cover, part 9, these witnesses imply membership in simplex 54 from the active inequalities. -/
def coverLeaf117 : CubeRootPolytopeCutTree 7 :=
  .simplex 54 ![[(3, 300)], [(5, 200)], [(19, (mkRat 800 3))], [(18, (mkRat 700 3))], [(8, (mkRat 1100 3))], [(12, 300)], [(14, (mkRat 1000 3))], [(9, (mkRat 1400 3))]]
/-- At leaf 118 of the 8-atom cover, part 9, these witnesses imply membership in simplex 140 from the active inequalities. -/
def coverLeaf118 : CubeRootPolytopeCutTree 7 :=
  .simplex 140 ![[(3, 300)], [(11, 200)], [(19, (mkRat 500 3))], [(16, (mkRat 700 3))], [(8, (mkRat 1100 3))], [(12, 300)], [(14, (mkRat 1000 3))], [(9, (mkRat 1400 3))]]
/-- At leaf 119 of the 8-atom cover, part 9, these witnesses imply membership in simplex 43 from the active inequalities. -/
def coverLeaf119 : CubeRootPolytopeCutTree 7 :=
  .simplex 43 ![[(3, 300)], [(5, 200)], [(16, (mkRat 800 3))], [(18, 400)], [(17, (mkRat 11 6))], [(12, 300)], [(14, (mkRat 1000 3))], [(9, (mkRat 1400 3))]]
/-- At leaf 120 of the 8-atom cover, part 9, these witnesses imply membership in simplex 108 from the active inequalities. -/
def coverLeaf120 : CubeRootPolytopeCutTree 7 :=
  .simplex 108 ![[(3, 300)], [(1, 200)], [(8, 400)], [(16, (mkRat 800 3))], [(17, (mkRat 5 3))], [(18, (mkRat 3 2))], [(14, (mkRat 1000 3))], [(9, (mkRat 1400 3))]]
/-- At leaf 121 of the 8-atom cover, part 9, these witnesses imply membership in simplex 107 from the active inequalities. -/
def coverLeaf121 : CubeRootPolytopeCutTree 7 :=
  .simplex 107 ![[(3, 300)], [(1, 200)], [(8, 400)], [(16, (mkRat 800 3))], [(15, (mkRat 1000 3))], [(14, (mkRat 1100 3))], [(19, (mkRat 5 2))], [(0, (mkRat 1400 3))]]
/-- At leaf 122 of the 8-atom cover, part 9, these witnesses imply membership in simplex 106 from the active inequalities. -/
def coverLeaf122 : CubeRootPolytopeCutTree 7 :=
  .simplex 106 ![[(3, 300)], [(1, 200)], [(8, 400)], [(16, (mkRat 800 3))], [(15, (mkRat 1000 3))], [(18, (mkRat 11 6))], [(19, (mkRat 5 3))], [(9, (mkRat 1400 3))]]
/-- At leaf 123 of the 8-atom cover, part 9, these witnesses imply membership in simplex 152 from the active inequalities. -/
def coverLeaf123 : CubeRootPolytopeCutTree 7 :=
  .simplex 152 ![[(3, 300)], [(11, 200)], [(18, (mkRat 500 3))], [(8, (mkRat 1100 3))], [(16, (mkRat 700 3))], [(15, 300)], [(14, (mkRat 1000 3))], [(9, (mkRat 1400 3))]]
/-- At leaf 124 of the 8-atom cover, part 9, these witnesses imply membership in simplex 111 from the active inequalities. -/
def coverLeaf124 : CubeRootPolytopeCutTree 7 :=
  .simplex 111 ![[(3, 300)], [(1, 200)], [(8, 400)], [(19, (mkRat 4 3))], [(17, (mkRat 7 6))], [(15, 300)], [(14, (mkRat 1000 3))], [(9, (mkRat 1400 3))]]
/-- At leaf 125 of the 8-atom cover, part 9, these witnesses imply membership in simplex 126 from the active inequalities. -/
def coverLeaf125 : CubeRootPolytopeCutTree 7 :=
  .simplex 126 ![[(3, 300)], [(1, 200)], [(18, 400)], [(19, (mkRat 11 6))], [(16, (mkRat 700 3))], [(15, 300)], [(14, (mkRat 1000 3))], [(9, (mkRat 1400 3))]]
/-- At leaf 126 of the 8-atom cover, part 9, these witnesses imply membership in simplex 150 from the active inequalities. -/
def coverLeaf126 : CubeRootPolytopeCutTree 7 :=
  .simplex 150 ![[(3, 300)], [(11, 200)], [(18, (mkRat 500 3))], [(8, (mkRat 1100 3))], [(12, (mkRat 700 3))], [(15, (mkRat 800 3))], [(17, (mkRat 1000 3))], [(9, (mkRat 1400 3))]]
/-- At leaf 127 of the 8-atom cover, part 9, these witnesses imply membership in simplex 109 from the active inequalities. -/
def coverLeaf127 : CubeRootPolytopeCutTree 7 :=
  .simplex 109 ![[(3, 300)], [(1, 200)], [(8, 400)], [(19, (mkRat 4 3))], [(16, (mkRat 7 6))], [(15, (mkRat 800 3))], [(17, (mkRat 1000 3))], [(9, (mkRat 1400 3))]]
/-- At leaf 128 of the 8-atom cover, part 9, these witnesses imply membership in simplex 124 from the active inequalities. -/
def coverLeaf128 : CubeRootPolytopeCutTree 7 :=
  .simplex 124 ![[(3, 300)], [(1, 200)], [(18, 400)], [(19, (mkRat 11 6))], [(12, (mkRat 700 3))], [(15, (mkRat 800 3))], [(17, (mkRat 1000 3))], [(9, (mkRat 1400 3))]]
/-- At leaf 129 of the 8-atom cover, part 9, these witnesses imply membership in simplex 151 from the active inequalities. -/
def coverLeaf129 : CubeRootPolytopeCutTree 7 :=
  .simplex 151 ![[(3, 300)], [(11, 200)], [(18, (mkRat 500 3))], [(8, (mkRat 1100 3))], [(12, (mkRat 700 3))], [(14, (mkRat 800 3))], [(17, 400)], [(4, (mkRat 1400 3))]]
/-- At leaf 130 of the 8-atom cover, part 9, these witnesses imply membership in simplex 110 from the active inequalities. -/
def coverLeaf130 : CubeRootPolytopeCutTree 7 :=
  .simplex 110 ![[(3, 300)], [(1, 200)], [(8, 400)], [(19, (mkRat 4 3))], [(16, (mkRat 7 6))], [(14, (mkRat 800 3))], [(17, 400)], [(4, (mkRat 1400 3))]]
/-- At leaf 131 of the 8-atom cover, part 9, these witnesses imply membership in simplex 125 from the active inequalities. -/
def coverLeaf131 : CubeRootPolytopeCutTree 7 :=
  .simplex 125 ![[(3, 300)], [(1, 200)], [(18, 400)], [(19, (mkRat 11 6))], [(12, (mkRat 700 3))], [(14, (mkRat 800 3))], [(17, 400)], [(4, (mkRat 1400 3))]]
/-- At leaf 132 of the 8-atom cover, part 9, these witnesses imply membership in simplex 101 from the active inequalities. -/
def coverLeaf132 : CubeRootPolytopeCutTree 7 :=
  .simplex 101 ![[(3, 300)], [(1, 200)], [(8, 400)], [(12, (mkRat 800 3))], [(15, 300)], [(19, (mkRat 1100 3))], [(17, (mkRat 5 2))], [(0, (mkRat 1400 3))]]
/-- At leaf 133 of the 8-atom cover, part 9, these witnesses imply membership in simplex 104 from the active inequalities. -/
def coverLeaf133 : CubeRootPolytopeCutTree 7 :=
  .simplex 104 ![[(3, 300)], [(1, 200)], [(8, 400)], [(12, (mkRat 800 3))], [(14, 300)], [(19, (mkRat 1300 3))], [(18, (mkRat 5 2))], [(0, (mkRat 1400 3))]]
/-- At leaf 134 of the 8-atom cover, part 9, these witnesses imply membership in simplex 105 from the active inequalities. -/
def coverLeaf134 : CubeRootPolytopeCutTree 7 :=
  .simplex 105 ![[(3, 300)], [(1, 200)], [(8, 400)], [(12, (mkRat 800 3))], [(14, 300)], [(17, (mkRat 13 6))], [(18, 2)], [(4, (mkRat 1400 3))]]
/-- At leaf 135 of the 8-atom cover, part 9, these witnesses imply membership in simplex 100 from the active inequalities. -/
def coverLeaf135 : CubeRootPolytopeCutTree 7 :=
  .simplex 100 ![[(3, 300)], [(1, 200)], [(8, 400)], [(12, (mkRat 800 3))], [(15, 300)], [(18, (mkRat 11 6))], [(17, (mkRat 5 3))], [(9, (mkRat 1400 3))]]
/-- At leaf 136 of the 8-atom cover, part 9, these witnesses imply membership in simplex 102 from the active inequalities. -/
def coverLeaf136 : CubeRootPolytopeCutTree 7 :=
  .simplex 102 ![[(3, 300)], [(1, 200)], [(8, 400)], [(12, (mkRat 800 3))], [(16, (mkRat 3 2))], [(18, (mkRat 4 3))], [(19, (mkRat 1000 3))], [(9, (mkRat 1400 3))]]
/-- At leaf 137 of the 8-atom cover, part 9, these witnesses imply membership in simplex 103 from the active inequalities. -/
def coverLeaf137 : CubeRootPolytopeCutTree 7 :=
  .simplex 103 ![[(3, 300)], [(1, 200)], [(8, 400)], [(12, (mkRat 800 3))], [(16, (mkRat 3 2))], [(17, (mkRat 4 3))], [(19, 400)], [(4, (mkRat 1400 3))]]
/-- At leaf 138 of the 8-atom cover, part 9, these witnesses imply membership in simplex 16 from the active inequalities. -/
def coverLeaf138 : CubeRootPolytopeCutTree 7 :=
  .simplex 16 ![[(3, 300)], [(5, 200)], [(18, (mkRat 800 3))], [(15, 400)], [(14, (mkRat 1100 3))], [(13, (mkRat 800 3))], [(16, (mkRat 11 6))], [(12, 300)]]
/-- At leaf 139 of the 8-atom cover, part 9, these witnesses imply membership in simplex 71 from the active inequalities. -/
def coverLeaf139 : CubeRootPolytopeCutTree 7 :=
  .simplex 71 ![[(3, 300)], [(10, 200)], [(18, (mkRat 1000 3))], [(17, 400)], [(14, (mkRat 1100 3))], [(13, (mkRat 800 3))], [(16, (mkRat 11 6))], [(12, 300)]]
/-- At leaf 140 of the 8-atom cover, part 9, these witnesses imply membership in simplex 91 from the active inequalities. -/
def coverLeaf140 : CubeRootPolytopeCutTree 7 :=
  .simplex 91 ![[(3, 300)], [(10, 200)], [(15, (mkRat 1000 3))], [(17, 300)], [(18, (mkRat 1100 3))], [(13, (mkRat 800 3))], [(16, (mkRat 11 6))], [(12, 300)]]
/-- At leaf 141 of the 8-atom cover, part 9, these witnesses imply membership in simplex 95 from the active inequalities. -/
def coverLeaf141 : CubeRootPolytopeCutTree 7 :=
  .simplex 95 ![[(3, 300)], [(10, 200)], [(15, (mkRat 1000 3))], [(14, 300)], [(13, (mkRat 800 3))], [(16, (mkRat 11 6))], [(18, (mkRat 700 3))], [(4, 300)]]
/-- At leaf 142 of the 8-atom cover, part 9, these witnesses imply membership in simplex 174 from the active inequalities. -/
def coverLeaf142 : CubeRootPolytopeCutTree 7 :=
  .simplex 174 ![[(6, 300)], [(5, 200)], [(18, (mkRat 800 3))], [(15, 400)], [(14, (mkRat 1100 3))], [(8, (mkRat 800 3))], [(7, 300)], [(16, (mkRat 5 2))]]
/-- At leaf 143 of the 8-atom cover, part 9, these witnesses imply membership in simplex 167 from the active inequalities. -/
def coverLeaf143 : CubeRootPolytopeCutTree 7 :=
  .simplex 167 ![[(6, 300)], [(10, 200)], [(18, (mkRat 1000 3))], [(17, 400)], [(14, (mkRat 1100 3))], [(8, (mkRat 800 3))], [(7, 300)], [(16, (mkRat 5 2))]]
/-- At leaf 144 of the 8-atom cover, part 9, these witnesses imply membership in simplex 170 from the active inequalities. -/
def coverLeaf144 : CubeRootPolytopeCutTree 7 :=
  .simplex 170 ![[(6, 300)], [(10, 200)], [(15, (mkRat 1000 3))], [(17, 300)], [(18, (mkRat 1100 3))], [(8, (mkRat 800 3))], [(7, 300)], [(16, (mkRat 5 2))]]
/-- At leaf 145 of the 8-atom cover, part 9, these witnesses imply membership in simplex 168 from the active inequalities. -/
def coverLeaf145 : CubeRootPolytopeCutTree 7 :=
  .simplex 168 ![[(6, 300)], [(10, 200)], [(15, (mkRat 1000 3))], [(14, 300)], [(8, (mkRat 800 3))], [(18, (mkRat 700 3))], [(19, (mkRat 3 2))], [(16, (mkRat 5 2))]]
/-- At leaf 146 of the 8-atom cover, part 9, these witnesses imply membership in simplex 169 from the active inequalities. -/
def coverLeaf146 : CubeRootPolytopeCutTree 7 :=
  .simplex 169 ![[(6, 300)], [(10, 200)], [(15, (mkRat 1000 3))], [(14, 300)], [(8, (mkRat 800 3))], [(7, (mkRat 700 3))], [(19, (mkRat 13 6))], [(4, 500)]]
/-- At leaf 147 of the 8-atom cover, part 9, these witnesses imply membership in simplex 48 from the active inequalities. -/
def coverLeaf147 : CubeRootPolytopeCutTree 7 :=
  .simplex 48 ![[(3, 300)], [(5, 200)], [(18, (mkRat 800 3))], [(15, (mkRat 700 3))], [(9, (mkRat 1100 3))], [(13, (mkRat 800 3))], [(17, (mkRat 11 6))], [(12, 300)]]
/-- At leaf 148 of the 8-atom cover, part 9, these witnesses imply membership in simplex 134 from the active inequalities. -/
def coverLeaf148 : CubeRootPolytopeCutTree 7 :=
  .simplex 134 ![[(3, 300)], [(11, 200)], [(18, (mkRat 500 3))], [(16, (mkRat 700 3))], [(9, (mkRat 1100 3))], [(13, (mkRat 800 3))], [(17, (mkRat 11 6))], [(12, 300)]]
/-- At leaf 149 of the 8-atom cover, part 9, these witnesses imply membership in simplex 175 from the active inequalities. -/
def coverLeaf149 : CubeRootPolytopeCutTree 7 :=
  .simplex 175 ![[(6, 300)], [(5, 200)], [(18, (mkRat 800 3))], [(15, (mkRat 700 3))], [(9, (mkRat 1100 3))], [(8, (mkRat 800 3))], [(7, 300)], [(17, (mkRat 5 2))]]
/-- At leaf 150 of the 8-atom cover, part 9, these witnesses imply membership in simplex 179 from the active inequalities. -/
def coverLeaf150 : CubeRootPolytopeCutTree 7 :=
  .simplex 179 ![[(6, 300)], [(11, 200)], [(18, (mkRat 500 3))], [(16, (mkRat 700 3))], [(9, (mkRat 1100 3))], [(8, (mkRat 800 3))], [(7, 300)], [(17, (mkRat 5 2))]]
/-- At leaf 151 of the 8-atom cover, part 9, these witnesses imply membership in simplex 145 from the active inequalities. -/
def coverLeaf151 : CubeRootPolytopeCutTree 7 :=
  .simplex 145 ![[(3, 300)], [(11, 200)], [(15, (mkRat 500 3))], [(16, 300)], [(18, (mkRat 1100 3))], [(13, (mkRat 800 3))], [(17, (mkRat 11 6))], [(12, 300)]]
/-- At leaf 152 of the 8-atom cover, part 9, these witnesses imply membership in simplex 149 from the active inequalities. -/
def coverLeaf152 : CubeRootPolytopeCutTree 7 :=
  .simplex 149 ![[(3, 300)], [(11, 200)], [(15, (mkRat 500 3))], [(9, 300)], [(13, (mkRat 800 3))], [(17, (mkRat 11 6))], [(18, (mkRat 700 3))], [(4, 300)]]
/-- At leaf 153 of the 8-atom cover, part 9, these witnesses imply membership in simplex 178 from the active inequalities. -/
def coverLeaf153 : CubeRootPolytopeCutTree 7 :=
  .simplex 178 ![[(6, 300)], [(11, 200)], [(15, (mkRat 500 3))], [(16, 300)], [(18, (mkRat 1100 3))], [(8, (mkRat 800 3))], [(7, 300)], [(17, (mkRat 5 2))]]
/-- At leaf 154 of the 8-atom cover, part 9, these witnesses imply membership in simplex 176 from the active inequalities. -/
def coverLeaf154 : CubeRootPolytopeCutTree 7 :=
  .simplex 176 ![[(6, 300)], [(11, 200)], [(15, (mkRat 500 3))], [(9, 300)], [(8, (mkRat 800 3))], [(18, (mkRat 700 3))], [(19, (mkRat 3 2))], [(17, (mkRat 5 2))]]
/-- At leaf 155 of the 8-atom cover, part 9, these witnesses imply membership in simplex 177 from the active inequalities. -/
def coverLeaf155 : CubeRootPolytopeCutTree 7 :=
  .simplex 177 ![[(6, 300)], [(11, 200)], [(15, (mkRat 500 3))], [(9, 300)], [(8, (mkRat 800 3))], [(7, (mkRat 700 3))], [(19, (mkRat 13 6))], [(4, 500)]]
/-- At leaf 156 of the 8-atom cover, part 9, these witnesses imply membership in simplex 19 from the active inequalities. -/
def coverLeaf156 : CubeRootPolytopeCutTree 7 :=
  .simplex 19 ![[(3, 300)], [(5, 200)], [(16, (mkRat 800 3))], [(9, 400)], [(14, 300)], [(18, (mkRat 800 3))], [(17, (mkRat 11 6))], [(12, 300)]]
/-- At leaf 157 of the 8-atom cover, part 9, these witnesses imply membership in simplex 17 from the active inequalities. -/
def coverLeaf157 : CubeRootPolytopeCutTree 7 :=
  .simplex 17 ![[(3, 300)], [(5, 200)], [(16, (mkRat 800 3))], [(9, 400)], [(13, 300)], [(17, 2)], [(19, (mkRat 5 3))], [(0, 300)]]
/-- At leaf 158 of the 8-atom cover, part 9, these witnesses imply membership in simplex 18 from the active inequalities. -/
def coverLeaf158 : CubeRootPolytopeCutTree 7 :=
  .simplex 18 ![[(3, 300)], [(5, 200)], [(16, (mkRat 800 3))], [(9, 400)], [(13, 300)], [(18, 400)], [(19, (mkRat 11 6))], [(12, 300)]]
/-- At leaf 159 of the 8-atom cover, part 9, these witnesses imply membership in simplex 171 from the active inequalities. -/
def coverLeaf159 : CubeRootPolytopeCutTree 7 :=
  .simplex 171 ![[(6, 300)], [(5, 200)], [(16, (mkRat 800 3))], [(9, 400)], [(8, 300)], [(18, (mkRat 5 3))], [(19, 3)], [(17, (mkRat 5 2))]]
/-- At leaf 160 of the 8-atom cover, part 9, these witnesses imply membership in simplex 172 from the active inequalities. -/
def coverLeaf160 : CubeRootPolytopeCutTree 7 :=
  .simplex 172 ![[(6, 300)], [(5, 200)], [(16, (mkRat 800 3))], [(9, 400)], [(8, 300)], [(7, (mkRat 1000 3))], [(19, (mkRat 16 3))], [(0, 500)]]
/-- At leaf 161 of the 8-atom cover, part 9, these witnesses imply membership in simplex 173 from the active inequalities. -/
def coverLeaf161 : CubeRootPolytopeCutTree 7 :=
  .simplex 173 ![[(6, 300)], [(5, 200)], [(16, (mkRat 800 3))], [(9, 400)], [(14, 300)], [(18, (mkRat 4 3))], [(7, 300)], [(17, (mkRat 5 2))]]
/-- At leaf 162 of the 8-atom cover, part 9, these witnesses imply membership in simplex 74 from the active inequalities. -/
def coverLeaf162 : CubeRootPolytopeCutTree 7 :=
  .simplex 74 ![[(3, 300)], [(10, 200)], [(16, (mkRat 1000 3))], [(15, 400)], [(14, 300)], [(18, (mkRat 800 3))], [(17, (mkRat 11 6))], [(12, 300)]]
/-- At leaf 163 of the 8-atom cover, part 9, these witnesses imply membership in simplex 72 from the active inequalities. -/
def coverLeaf163 : CubeRootPolytopeCutTree 7 :=
  .simplex 72 ![[(3, 300)], [(10, 200)], [(16, (mkRat 1000 3))], [(15, 400)], [(13, 300)], [(17, 2)], [(19, (mkRat 5 3))], [(0, 300)]]
/-- At leaf 164 of the 8-atom cover, part 9, these witnesses imply membership in simplex 73 from the active inequalities. -/
def coverLeaf164 : CubeRootPolytopeCutTree 7 :=
  .simplex 73 ![[(3, 300)], [(10, 200)], [(16, (mkRat 1000 3))], [(15, 400)], [(13, 300)], [(18, 400)], [(19, (mkRat 11 6))], [(12, 300)]]
/-- At leaf 165 of the 8-atom cover, part 9, these witnesses imply membership in simplex 164 from the active inequalities. -/
def coverLeaf165 : CubeRootPolytopeCutTree 7 :=
  .simplex 164 ![[(6, 300)], [(10, 200)], [(16, (mkRat 1000 3))], [(15, 400)], [(8, 300)], [(18, (mkRat 5 3))], [(19, 3)], [(17, (mkRat 5 2))]]
/-- At leaf 166 of the 8-atom cover, part 9, these witnesses imply membership in simplex 165 from the active inequalities. -/
def coverLeaf166 : CubeRootPolytopeCutTree 7 :=
  .simplex 165 ![[(6, 300)], [(10, 200)], [(16, (mkRat 1000 3))], [(15, 400)], [(8, 300)], [(7, (mkRat 1000 3))], [(19, (mkRat 16 3))], [(0, 500)]]
/-- At leaf 167 of the 8-atom cover, part 9, these witnesses imply membership in simplex 166 from the active inequalities. -/
def coverLeaf167 : CubeRootPolytopeCutTree 7 :=
  .simplex 166 ![[(6, 300)], [(10, 200)], [(16, (mkRat 1000 3))], [(15, 400)], [(14, 300)], [(18, (mkRat 4 3))], [(7, 300)], [(17, (mkRat 5 2))]]
/-- At leaf 168 of the 8-atom cover, part 9, these witnesses imply membership in simplex 96 from the active inequalities. -/
def coverLeaf168 : CubeRootPolytopeCutTree 7 :=
  .simplex 96 ![[(3, 300)], [(10, 200)], [(9, (mkRat 1000 3))], [(13, 300)], [(16, 2)], [(15, (mkRat 800 3))], [(18, (mkRat 5 3))], [(0, 300)]]
/-- At leaf 169 of the 8-atom cover, part 9, these witnesses imply membership in simplex 97 from the active inequalities. -/
def coverLeaf169 : CubeRootPolytopeCutTree 7 :=
  .simplex 97 ![[(3, 300)], [(10, 200)], [(9, (mkRat 1000 3))], [(13, 300)], [(16, 2)], [(17, (mkRat 4 3))], [(18, (mkRat 7 6))], [(4, 300)]]
/-- At leaf 170 of the 8-atom cover, part 9, these witnesses imply membership in simplex 99 from the active inequalities. -/
def coverLeaf170 : CubeRootPolytopeCutTree 7 :=
  .simplex 99 ![[(3, 300)], [(10, 200)], [(9, (mkRat 1000 3))], [(14, 300)], [(18, (mkRat 800 3))], [(16, (mkRat 11 6))], [(15, (mkRat 700 3))], [(4, 300)]]
/-- At leaf 171 of the 8-atom cover, part 9, these witnesses imply membership in simplex 98 from the active inequalities. -/
def coverLeaf171 : CubeRootPolytopeCutTree 7 :=
  .simplex 98 ![[(3, 300)], [(10, 200)], [(9, (mkRat 1000 3))], [(13, 300)], [(18, 400)], [(17, (mkRat 11 6))], [(15, (mkRat 700 3))], [(4, 300)]]
/-- At leaf 172 of the 8-atom cover, part 9, these witnesses imply membership in simplex 156 from the active inequalities. -/
def coverLeaf172 : CubeRootPolytopeCutTree 7 :=
  .simplex 156 ![[(6, 300)], [(10, 200)], [(9, (mkRat 1000 3))], [(8, 300)], [(15, (mkRat 800 3))], [(18, (mkRat 5 3))], [(19, 3)], [(16, (mkRat 5 2))]]
/-- At leaf 173 of the 8-atom cover, part 9, these witnesses imply membership in simplex 157 from the active inequalities. -/
def coverLeaf173 : CubeRootPolytopeCutTree 7 :=
  .simplex 157 ![[(6, 300)], [(10, 200)], [(9, (mkRat 1000 3))], [(8, 300)], [(15, (mkRat 800 3))], [(17, (mkRat 5 3))], [(19, (mkRat 16 3))], [(0, 500)]]
/-- At leaf 174 of the 8-atom cover, part 9, these witnesses imply membership in simplex 158 from the active inequalities. -/
def coverLeaf174 : CubeRootPolytopeCutTree 7 :=
  .simplex 158 ![[(6, 300)], [(10, 200)], [(9, (mkRat 1000 3))], [(8, 300)], [(19, (mkRat 4 3))], [(18, (mkRat 7 6))], [(17, (mkRat 3 2))], [(16, (mkRat 5 2))]]
/-- At leaf 175 of the 8-atom cover, part 9, these witnesses imply membership in simplex 162 from the active inequalities. -/
def coverLeaf175 : CubeRootPolytopeCutTree 7 :=
  .simplex 162 ![[(6, 300)], [(10, 200)], [(9, (mkRat 1000 3))], [(14, 300)], [(19, (mkRat 4 3))], [(15, (mkRat 700 3))], [(17, (mkRat 3 2))], [(16, (mkRat 5 2))]]
/-- At leaf 176 of the 8-atom cover, part 9, these witnesses imply membership in simplex 159 from the active inequalities. -/
def coverLeaf176 : CubeRootPolytopeCutTree 7 :=
  .simplex 159 ![[(6, 300)], [(10, 200)], [(9, (mkRat 1000 3))], [(8, 300)], [(19, (mkRat 4 3))], [(18, (mkRat 7 3))], [(17, (mkRat 13 6))], [(4, 500)]]
/-- At leaf 177 of the 8-atom cover, part 9, these witnesses imply membership in simplex 163 from the active inequalities. -/
def coverLeaf177 : CubeRootPolytopeCutTree 7 :=
  .simplex 163 ![[(6, 300)], [(10, 200)], [(9, (mkRat 1000 3))], [(14, 300)], [(19, (mkRat 4 3))], [(7, (mkRat 700 3))], [(17, (mkRat 13 6))], [(4, 500)]]
/-- At leaf 178 of the 8-atom cover, part 9, these witnesses imply membership in simplex 160 from the active inequalities. -/
def coverLeaf178 : CubeRootPolytopeCutTree 7 :=
  .simplex 160 ![[(6, 300)], [(10, 200)], [(9, (mkRat 1000 3))], [(8, 300)], [(7, (mkRat 800 3))], [(17, (mkRat 7 3))], [(19, (mkRat 8 3))], [(0, 500)]]
/-- At leaf 179 of the 8-atom cover, part 9, these witnesses imply membership in simplex 161 from the active inequalities. -/
def coverLeaf179 : CubeRootPolytopeCutTree 7 :=
  .simplex 161 ![[(6, 300)], [(10, 200)], [(9, (mkRat 1000 3))], [(8, 300)], [(7, (mkRat 800 3))], [(18, (mkRat 14 3))], [(19, (mkRat 13 6))], [(4, 500)]]
/-- Retrieves a row of the 8-atom mark table by its bounded index. -/
def rowAt (i : Fin 227) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 8)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 8-atom cover, part 9. -/
def simplexGroup01 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15]
/-- The list of simplices charged together as group 2 of the 8-atom cover, part 9. -/
def simplexGroup02 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20, quadratureSimplex21, quadratureSimplex22, quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27, quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31]
/-- The list of simplices charged together as group 3 of the 8-atom cover, part 9. -/
def simplexGroup03 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36, quadratureSimplex37, quadratureSimplex38, quadratureSimplex39, quadratureSimplex40, quadratureSimplex41, quadratureSimplex42, quadratureSimplex43, quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47]
/-- The list of simplices charged together as group 4 of the 8-atom cover, part 9. -/
def simplexGroup04 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex48, quadratureSimplex49, quadratureSimplex50, quadratureSimplex51, quadratureSimplex52, quadratureSimplex53, quadratureSimplex54, quadratureSimplex55, quadratureSimplex56, quadratureSimplex57, quadratureSimplex58, quadratureSimplex59, quadratureSimplex60, quadratureSimplex61, quadratureSimplex62, quadratureSimplex63]
/-- The list of simplices charged together as group 5 of the 8-atom cover, part 9. -/
def simplexGroup05 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex64, quadratureSimplex65, quadratureSimplex66, quadratureSimplex67, quadratureSimplex68, quadratureSimplex69, quadratureSimplex70, quadratureSimplex71, quadratureSimplex72, quadratureSimplex73, quadratureSimplex74, quadratureSimplex75, quadratureSimplex76, quadratureSimplex77, quadratureSimplex78, quadratureSimplex79]
/-- The list of simplices charged together as group 6 of the 8-atom cover, part 9. -/
def simplexGroup06 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex80, quadratureSimplex81, quadratureSimplex82, quadratureSimplex83, quadratureSimplex84, quadratureSimplex85, quadratureSimplex86, quadratureSimplex87, quadratureSimplex88, quadratureSimplex89, quadratureSimplex90, quadratureSimplex91, quadratureSimplex92, quadratureSimplex93, quadratureSimplex94, quadratureSimplex95]
/-- The list of simplices charged together as group 7 of the 8-atom cover, part 9. -/
def simplexGroup07 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex96, quadratureSimplex97, quadratureSimplex98, quadratureSimplex99, quadratureSimplex100, quadratureSimplex101, quadratureSimplex102, quadratureSimplex103, quadratureSimplex104, quadratureSimplex105, quadratureSimplex106, quadratureSimplex107, quadratureSimplex108, quadratureSimplex109, quadratureSimplex110, quadratureSimplex111]
/-- The list of simplices charged together as group 8 of the 8-atom cover, part 9. -/
def simplexGroup08 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex112, quadratureSimplex113, quadratureSimplex114, quadratureSimplex115, quadratureSimplex116, quadratureSimplex117, quadratureSimplex118, quadratureSimplex119, quadratureSimplex120, quadratureSimplex121, quadratureSimplex122, quadratureSimplex123, quadratureSimplex124, quadratureSimplex125, quadratureSimplex126, quadratureSimplex127]
/-- The list of simplices charged together as group 9 of the 8-atom cover, part 9. -/
def simplexGroup09 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex128, quadratureSimplex129, quadratureSimplex130, quadratureSimplex131, quadratureSimplex132, quadratureSimplex133, quadratureSimplex134, quadratureSimplex135, quadratureSimplex136, quadratureSimplex137, quadratureSimplex138, quadratureSimplex139, quadratureSimplex140, quadratureSimplex141, quadratureSimplex142, quadratureSimplex143]
/-- The list of simplices charged together as group 10 of the 8-atom cover, part 9. -/
def simplexGroup10 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex144, quadratureSimplex145, quadratureSimplex146, quadratureSimplex147, quadratureSimplex148, quadratureSimplex149, quadratureSimplex150, quadratureSimplex151, quadratureSimplex152, quadratureSimplex153, quadratureSimplex154, quadratureSimplex155, quadratureSimplex156, quadratureSimplex157, quadratureSimplex158, quadratureSimplex159]
/-- The list of simplices charged together as group 11 of the 8-atom cover, part 9. -/
def simplexGroup11 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex160, quadratureSimplex161, quadratureSimplex162, quadratureSimplex163, quadratureSimplex164, quadratureSimplex165, quadratureSimplex166, quadratureSimplex167, quadratureSimplex168, quadratureSimplex169, quadratureSimplex170, quadratureSimplex171, quadratureSimplex172, quadratureSimplex173, quadratureSimplex174, quadratureSimplex175]
/-- The list of simplices charged together as group 12 of the 8-atom cover, part 9. -/
def simplexGroup12 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex176, quadratureSimplex177, quadratureSimplex178, quadratureSimplex179]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of the 8-atom cover, part 9. -/
def certificate : CubeRootPolytopeSimplexCertificate 7 :=
  ⟨rowAt 85, [.subset 31, .subset 51, .subset 45, .subset 129, .gapLower 2, .subset 71, .subset 43, .subset 76, .subset 52, .gapLower 0, .subset 81, .subset 96],
    (simplexGroup01 ++
      simplexGroup02 ++
      simplexGroup03 ++
      simplexGroup04 ++
      simplexGroup05 ++
      simplexGroup06 ++
      simplexGroup07 ++
      simplexGroup08 ++
      simplexGroup09 ++
      simplexGroup10 ++
      simplexGroup11 ++
      simplexGroup12),
    .split ![1, 0, 0, 1, -1, 0, 0, 0]
      (.split coordinateRow205
        (.split coordinateRow206
          (.split coordinateRow207
            (.split coordinateRow208
              (.split coordinateRow209
                (.split coordinateRow210
                  (.split coordinateRow211
                    (coverLeaf0)
                    (coverLeaf1))
                  (coverLeaf2))
                (.split coordinateRow212
                  (.split coordinateRow210
                    (coverLeaf3)
                    (coverLeaf4))
                  (.split coordinateRow211
                    (coverLeaf5)
                    (coverLeaf6))))
              (.split coordinateRow213
                (.split coordinateRow210
                  (.split coordinateRow212
                    (coverLeaf7)
                    (coverLeaf8))
                  (coverLeaf9))
                (.split coordinateRow211
                  (coverLeaf10)
                  (coverLeaf11))))
            (.split coordinateRow210
              (.split coordinateRow211
                (.split coordinateRow213
                  (.split coordinateRow208
                    (coverLeaf12)
                    (coverLeaf13))
                  (.split coordinateRow214
                    (coverLeaf14)
                    (coverLeaf15)))
                (.split coordinateRow208
                  (coverLeaf16)
                  (.split coordinateRow214
                    (coverLeaf17)
                    (coverLeaf18))))
              (.split coordinateRow212
                (.split coordinateRow208
                  (coverLeaf19)
                  (.split coordinateRow214
                    (coverLeaf20)
                    (coverLeaf21)))
                (.split coordinateRow214
                  (.split coordinateRow208
                    (coverLeaf22)
                    (coverLeaf23))
                  (.split coordinateRow213
                    (coverLeaf24)
                    (coverLeaf25))))))
          (.split coordinateRow211
            (.split coordinateRow210
              (.split coordinateRow209
                (.split coordinateRow215
                  (coverLeaf26)
                  (coverLeaf27))
                (.split coordinateRow212
                  (coverLeaf28)
                  (.split coordinateRow207
                    (coverLeaf29)
                    (coverLeaf30))))
              (.split coordinateRow209
                (.split coordinateRow215
                  (coverLeaf31)
                  (coverLeaf32))
                (.split coordinateRow212
                  (.split coordinateRow207
                    (coverLeaf33)
                    (coverLeaf34))
                  (coverLeaf35))))
            (.split coordinateRow209
              (.split coordinateRow215
                (.split coordinateRow216
                  (coverLeaf36)
                  (coverLeaf37))
                (.split coordinateRow217
                  (coverLeaf38)
                  (.split coordinateRow216
                    (coverLeaf39)
                    (coverLeaf40))))
              (.split coordinateRow216
                (.split coordinateRow207
                  (coverLeaf41)
                  (coverLeaf42))
                (.split coordinateRow207
                  (coverLeaf43)
                  (coverLeaf44))))))
        (.split coordinateRow215
          (.split coordinateRow214
            (.split coordinateRow218
              (.split coordinateRow208
                (.split coordinateRow210
                  (.split coordinateRow211
                    (coverLeaf45)
                    (coverLeaf46))
                  (coverLeaf47))
                (.split coordinateRow213
                  (.split coordinateRow210
                    (coverLeaf48)
                    (coverLeaf49))
                  (.split coordinateRow211
                    (coverLeaf50)
                    (coverLeaf51))))
              (.split coordinateRow213
                (.split coordinateRow210
                  (coverLeaf52)
                  (coverLeaf53))
                (.split coordinateRow211
                  (.split coordinateRow217
                    (coverLeaf54)
                    (coverLeaf55))
                  (coverLeaf56))))
            (.split coordinateRow210
              (.split coordinateRow211
                (.split coordinateRow219
                  (.split coordinateRow217
                    (coverLeaf57)
                    (coverLeaf58))
                  (.split coordinateRow218
                    (coverLeaf59)
                    (coverLeaf60)))
                (.split coordinateRow218
                  (coverLeaf61)
                  (.split coordinateRow219
                    (coverLeaf62)
                    (coverLeaf63))))
              (.split coordinateRow213
                (.split coordinateRow218
                  (coverLeaf64)
                  (.split coordinateRow219
                    (coverLeaf65)
                    (coverLeaf66)))
                (.split coordinateRow217
                  (.split coordinateRow219
                    (coverLeaf67)
                    (coverLeaf68))
                  (.split coordinateRow218
                    (coverLeaf69)
                    (coverLeaf70))))))
          (.split coordinateRow211
            (.split coordinateRow210
              (.split coordinateRow208
                (.split coordinateRow206
                  (coverLeaf71)
                  (coverLeaf72))
                (.split coordinateRow213
                  (coverLeaf73)
                  (.split coordinateRow214
                    (coverLeaf74)
                    (coverLeaf75))))
              (.split coordinateRow208
                (.split coordinateRow206
                  (coverLeaf76)
                  (coverLeaf77))
                (.split coordinateRow213
                  (.split coordinateRow214
                    (coverLeaf78)
                    (coverLeaf79))
                  (coverLeaf80))))
            (.split coordinateRow208
              (.split coordinateRow206
                (.split coordinateRow217
                  (coverLeaf81)
                  (coverLeaf82))
                (.split coordinateRow217
                  (.split coordinateRow216
                    (coverLeaf83)
                    (coverLeaf84))
                  (coverLeaf85)))
              (.split coordinateRow217
                (.split coordinateRow214
                  (coverLeaf86)
                  (coverLeaf87))
                (.split coordinateRow214
                  (coverLeaf88)
                  (coverLeaf89)))))))
      (.split ![1, 0, 0, 0, 0, 1, -1, 0]
        (.split coordinateRow213
          (.split coordinateRow214
            (.split coordinateRow210
              (.split coordinateRow205
                (.split coordinateRow212
                  (coverLeaf90)
                  (.split coordinateRow207
                    (coverLeaf91)
                    (coverLeaf92)))
                (.split coordinateRow220
                  (.split coordinateRow218
                    (coverLeaf93)
                    (coverLeaf94))
                  (coverLeaf95)))
              (.split coordinateRow205
                (.split coordinateRow212
                  (.split coordinateRow207
                    (coverLeaf96)
                    (coverLeaf97))
                  (coverLeaf98))
                (.split coordinateRow220
                  (.split coordinateRow218
                    (coverLeaf99)
                    (coverLeaf100))
                  (coverLeaf101))))
            (.split coordinateRow220
              (.split coordinateRow218
                (.split coordinateRow221
                  (coverLeaf102)
                  (.split coordinateRow222
                    (coverLeaf103)
                    (coverLeaf104)))
                (.split coordinateRow221
                  (.split coordinateRow222
                    (coverLeaf105)
                    (coverLeaf106))
                  (coverLeaf107)))
              (.split coordinateRow222
                (.split coordinateRow205
                  (.split coordinateRow212
                    (coverLeaf108)
                    (coverLeaf109))
                  (coverLeaf110))
                (.split coordinateRow205
                  (.split coordinateRow212
                    (coverLeaf111)
                    (coverLeaf112))
                  (coverLeaf113)))))
          (.split coordinateRow222
            (.split coordinateRow214
              (.split coordinateRow220
                (.split coordinateRow218
                  (coverLeaf114)
                  (.split coordinateRow217
                    (coverLeaf115)
                    (coverLeaf116)))
                (.split coordinateRow205
                  (.split coordinateRow207
                    (coverLeaf117)
                    (coverLeaf118))
                  (coverLeaf119)))
              (.split coordinateRow221
                (.split coordinateRow218
                  (coverLeaf120)
                  (.split coordinateRow217
                    (coverLeaf121)
                    (coverLeaf122)))
                (.split coordinateRow205
                  (coverLeaf123)
                  (.split coordinateRow220
                    (coverLeaf124)
                    (coverLeaf125)))))
            (.split coordinateRow218
              (.split coordinateRow223
                (.split coordinateRow205
                  (coverLeaf126)
                  (.split coordinateRow220
                    (coverLeaf127)
                    (coverLeaf128)))
                (.split coordinateRow205
                  (coverLeaf129)
                  (.split coordinateRow220
                    (coverLeaf130)
                    (coverLeaf131))))
              (.split coordinateRow217
                (.split coordinateRow221
                  (.split coordinateRow223
                    (coverLeaf132)
                    (coverLeaf133))
                  (coverLeaf134))
                (.split coordinateRow221
                  (coverLeaf135)
                  (.split coordinateRow223
                    (coverLeaf136)
                    (coverLeaf137)))))))
        (.split ![0, -1, 0, 0, -1, 1, 0, 0]
          (.split coordinateRow212
            (.split coordinateRow224
              (.split coordinateRow207
                (.split coordinateRow210
                  (coverLeaf138)
                  (coverLeaf139))
                (.split coordinateRow225
                  (coverLeaf140)
                  (coverLeaf141)))
              (.split coordinateRow207
                (.split coordinateRow210
                  (coverLeaf142)
                  (coverLeaf143))
                (.split coordinateRow225
                  (coverLeaf144)
                  (.split coordinateRow226
                    (coverLeaf145)
                    (coverLeaf146)))))
            (.split coordinateRow210
              (.split coordinateRow224
                (.split coordinateRow207
                  (coverLeaf147)
                  (coverLeaf148))
                (.split coordinateRow207
                  (coverLeaf149)
                  (coverLeaf150)))
              (.split coordinateRow224
                (.split coordinateRow225
                  (coverLeaf151)
                  (coverLeaf152))
                (.split coordinateRow225
                  (coverLeaf153)
                  (.split coordinateRow226
                    (coverLeaf154)
                    (coverLeaf155))))))
          (.split coordinateRow225
            (.split coordinateRow210
              (.split coordinateRow224
                (.split coordinateRow205
                  (coverLeaf156)
                  (.split coordinateRow227
                    (coverLeaf157)
                    (coverLeaf158)))
                (.split coordinateRow227
                  (.split coordinateRow228
                    (coverLeaf159)
                    (coverLeaf160))
                  (coverLeaf161)))
              (.split coordinateRow224
                (.split coordinateRow205
                  (coverLeaf162)
                  (.split coordinateRow227
                    (coverLeaf163)
                    (coverLeaf164)))
                (.split coordinateRow227
                  (.split coordinateRow228
                    (coverLeaf165)
                    (coverLeaf166))
                  (coverLeaf167))))
            (.split coordinateRow224
              (.split coordinateRow227
                (.split coordinateRow221
                  (coverLeaf168)
                  (coverLeaf169))
                (.split coordinateRow205
                  (coverLeaf170)
                  (coverLeaf171)))
              (.split coordinateRow226
                (.split coordinateRow221
                  (.split coordinateRow228
                    (coverLeaf172)
                    (coverLeaf173))
                  (.split coordinateRow227
                    (coverLeaf174)
                    (coverLeaf175)))
                (.split coordinateRow228
                  (.split coordinateRow227
                    (coverLeaf176)
                    (coverLeaf177))
                  (.split coordinateRow221
                    (coverLeaf178)
                    (coverLeaf179))))))))⟩

end LeanGoldbach.CubeRootEightPolytopePart09
