/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part22.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart22

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 87 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex87 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow161, coordinateRow129, coordinateRow154, coordinateRow133, coordinateRow148, coordinateRow134],
       ![coordinateRow135, coordinateRow136, coordinateRow162, coordinateRow163, ![0, 0, -300, 0, 300, 300, -300, -300, 300], ![0, 0, (mkRat 1000 3), 0, (mkRat (-2000) 3), 0, (mkRat 1000 3), (mkRat 1000 3), (mkRat (-1000) 3)], coordinateRow164, coordinateRow53, coordinateRow141], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 88 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex88 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow161, coordinateRow154, coordinateRow133, coordinateRow148, coordinateRow165, coordinateRow134],
       ![coordinateRow135, coordinateRow136, coordinateRow162, ![0, 0, 0, (mkRat 800 3), (mkRat 800 3), (mkRat 800 3), 0, (mkRat (-800) 3), 0], coordinateRow61, coordinateRow164, coordinateRow53, ![0, 0, 300, 0, -300, -300, 300, 300, -300], coordinateRow141], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 89 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex89 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow166, coordinateRow154, coordinateRow132, coordinateRow147, coordinateRow148, coordinateRow134],
       ![coordinateRow135, coordinateRow60, coordinateRow137, coordinateRow167, coordinateRow61, coordinateRow150, coordinateRow151, coordinateRow157, coordinateRow141], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 90 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex90 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow166, coordinateRow154, coordinateRow132, coordinateRow147, coordinateRow142, coordinateRow134],
       ![coordinateRow135, coordinateRow60, coordinateRow137, coordinateRow167, coordinateRow61, coordinateRow150, coordinateRow158, coordinateRow159, coordinateRow160], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 91 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex91 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow166, coordinateRow154, coordinateRow132, coordinateRow133, coordinateRow148, coordinateRow134],
       ![coordinateRow135, coordinateRow60, coordinateRow137, coordinateRow167, coordinateRow61, coordinateRow139, coordinateRow152, coordinateRow53, coordinateRow141], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 92 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex92 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow166, coordinateRow154, coordinateRow133, coordinateRow148, coordinateRow165, coordinateRow134],
       ![coordinateRow135, coordinateRow60, coordinateRow162, coordinateRow167, coordinateRow61, coordinateRow164, coordinateRow53, ![0, 0, 300, 300, 0, 0, 300, 0, -300], coordinateRow141], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 22, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(10, 300)], [(12, 300)], [(2, 300)], [(16, (mkRat 800 3))], [(17, 400)], [(15, (mkRat 1400 3))]]
/-- At leaf 1 of the 9-atom cover, part 22, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(10, 300)], [(12, 300)], [(2, 300)], [(14, (mkRat 1600 3))], [(17, (mkRat 1000 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 2 of the 9-atom cover, part 22, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(10, 300)], [(12, 300)], [(17, (mkRat 3 2))], [(16, (mkRat 1300 3))], [(14, 800)], [(15, (mkRat 1400 3))]]
/-- At leaf 3 of the 9-atom cover, part 22, these witnesses imply membership in simplex 51 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 51 ![[(9, 300)], [(4, (mkRat 800 3))], [(6, (mkRat 800 3))], [(10, 300)], [(12, 300)], [(17, 2)], [(2, (mkRat 1300 3))], [(14, 800)], [(15, (mkRat 1400 3))]]
/-- At leaf 4 of the 9-atom cover, part 22, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(9, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(10, 300)], [(16, 600)], [(15, (mkRat 800 3))], [(13, (mkRat 3 2))], [(18, (mkRat 800 3))], [(3, 400)]]
/-- At leaf 5 of the 9-atom cover, part 22, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(9, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(10, 300)], [(16, 600)], [(15, (mkRat 800 3))], [(17, (mkRat 3 2))], [(18, (mkRat 1300 3))], [(14, 800)]]
/-- At leaf 6 of the 9-atom cover, part 22, these witnesses imply membership in simplex 49 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 49 ![[(9, 300)], [(4, (mkRat 800 3))], [(6, (mkRat 800 3))], [(10, 300)], [(16, 600)], [(15, (mkRat 800 3))], [(17, 2)], [(13, (mkRat 13 6))], [(14, 800)]]
/-- At leaf 7 of the 9-atom cover, part 22, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(9, 300)], [(11, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(12, (mkRat 400 3)), (15, (mkRat 400 3))], [(16, (mkRat 500 3))], [(13, (mkRat 3 2)), (16, 300)], [(18, (mkRat 800 3))], [(3, 400)]]
/-- At leaf 8 of the 9-atom cover, part 22, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(9, 300)], [(11, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(12, (mkRat 400 3)), (15, (mkRat 400 3))], [(16, (mkRat 500 3))], [(17, (mkRat 3 2))], [(18, (mkRat 1300 3))], [(5, 800)]]
/-- At leaf 9 of the 9-atom cover, part 22, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(9, 300)], [(11, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(12, (mkRat 400 3)), (15, (mkRat 400 3))], [(18, (mkRat 5 6))], [(17, (mkRat 3 2))], [(13, (mkRat 13 6)), (16, (mkRat 1300 3))], [(5, 800)]]
/-- At leaf 10 of the 9-atom cover, part 22, these witnesses imply membership in simplex 55 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 55 ![[(9, 300)], [(4, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(12, (mkRat 400 3)), (15, (mkRat 400 3))], [(18, 2)], [(16, 300)], [(13, (mkRat 13 6)), (16, (mkRat 1300 3))], [(5, 800)]]
/-- At leaf 11 of the 9-atom cover, part 22, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(10, 300)], [(12, 300)], [(15, (mkRat 3 2))], [(17, (mkRat 1300 3))], [(16, (mkRat 1400 3))], [(14, (mkRat 1700 3))]]
/-- At leaf 12 of the 9-atom cover, part 22, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(10, 300)], [(12, 300)], [(7, 300)], [(17, (mkRat 1000 3))], [(18, (mkRat 1400 3))], [(14, (mkRat 1700 3))]]
/-- At leaf 13 of the 9-atom cover, part 22, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(9, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(10, 300)], [(12, 300)], [(7, 300)], [(16, (mkRat 1000 3))], [(18, (mkRat 1300 3))], [(3, (mkRat 1700 3))]]
/-- At leaf 14 of the 9-atom cover, part 22, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(9, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(10, 300)], [(5, 600)], [(16, (mkRat 800 3))], [(15, (mkRat 3 2))], [(17, (mkRat 1300 3))], [(14, (mkRat 1700 3))]]
/-- At leaf 15 of the 9-atom cover, part 22, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(9, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(10, 300)], [(5, 600)], [(16, (mkRat 800 3))], [(18, (mkRat 3 2))], [(17, (mkRat 1300 3))], [(3, (mkRat 1700 3))]]
/-- At leaf 16 of the 9-atom cover, part 22, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(9, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(10, 300)], [(5, 600)], [(7, (mkRat 800 3))], [(18, 2)], [(15, (mkRat 13 6))], [(3, (mkRat 1700 3))]]
/-- At leaf 17 of the 9-atom cover, part 22, these witnesses imply membership in simplex 52 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 52 ![[(9, 300)], [(4, (mkRat 800 3))], [(6, (mkRat 800 3))], [(10, 300)], [(12, 300)], [(15, 2)], [(7, (mkRat 1300 3))], [(17, (mkRat 1400 3))], [(14, (mkRat 1700 3))]]
/-- At leaf 18 of the 9-atom cover, part 22, these witnesses imply membership in simplex 48 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 48 ![[(9, 300)], [(4, (mkRat 800 3))], [(6, (mkRat 800 3))], [(10, 300)], [(5, 600)], [(17, (mkRat 800 3))], [(15, 2)], [(16, (mkRat 13 6))], [(14, (mkRat 1700 3))]]
/-- At leaf 19 of the 9-atom cover, part 22, these witnesses imply membership in simplex 46 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 46 ![[(9, 300)], [(4, (mkRat 800 3))], [(6, (mkRat 800 3))], [(10, 300)], [(5, 600)], [(7, (mkRat 800 3))], [(17, 2)], [(3, 400)], [(18, (mkRat 19 6))]]
/-- At leaf 20 of the 9-atom cover, part 22, these witnesses imply membership in simplex 47 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 47 ![[(9, 300)], [(4, (mkRat 800 3))], [(6, (mkRat 800 3))], [(10, 300)], [(5, 600)], [(7, (mkRat 800 3))], [(16, 2)], [(15, 2)], [(18, (mkRat 17 6))]]
/-- At leaf 21 of the 9-atom cover, part 22, these witnesses imply membership in simplex 63 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 63 ![[(0, 300)], [(4, (mkRat 800 3))], [(6, (mkRat 800 3))], [(10, 300)], [(5, 600)], [(7, (mkRat 800 3))], [(3, 400)], [(17, (mkRat 8 3))], [(14, (mkRat 1900 3))]]
/-- At leaf 22 of the 9-atom cover, part 22, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(9, 300)], [(11, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(2, (mkRat 400 3)), (12, (mkRat 400 3)), (13, (mkRat 2 3))], [(13, (mkRat 5 6)), (15, (mkRat 5 6))], [(15, (mkRat 3 2))], [(17, (mkRat 800 3))], [(3, 400)]]
/-- At leaf 23 of the 9-atom cover, part 22, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(9, 300)], [(11, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(2, (mkRat 400 3)), (12, (mkRat 400 3)), (13, (mkRat 2 3))], [(13, (mkRat 5 6)), (15, (mkRat 5 6))], [(16, (mkRat 3 2))], [(17, (mkRat 1300 3))], [(5, 800)]]
/-- At leaf 24 of the 9-atom cover, part 22, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(9, 300)], [(11, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(2, (mkRat 400 3)), (12, (mkRat 400 3)), (13, (mkRat 2 3))], [(17, (mkRat 5 6))], [(16, (mkRat 3 2))], [(15, (mkRat 13 6))], [(5, 800)]]
/-- At leaf 25 of the 9-atom cover, part 22, these witnesses imply membership in simplex 55 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 55 ![[(9, 300)], [(4, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(2, (mkRat 400 3)), (12, (mkRat 400 3)), (13, (mkRat 2 3))], [(17, 2)], [(13, (mkRat 3 2)), (15, (mkRat 3 2))], [(15, (mkRat 13 6))], [(5, 800)]]
/-- At leaf 26 of the 9-atom cover, part 22, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(9, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(10, 300)], [(16, 600)], [(2, (mkRat 800 3))], [(14, (mkRat 8 3))], [(18, (mkRat 5 2))], [(3, (mkRat 1900 3))]]
/-- At leaf 27 of the 9-atom cover, part 22, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(9, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(10, 300)], [(16, 600)], [(2, (mkRat 800 3))], [(17, (mkRat 4 3))], [(13, (mkRat 19 6))], [(18, 2)]]
/-- At leaf 28 of the 9-atom cover, part 22, these witnesses imply membership in simplex 50 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 50 ![[(9, 300)], [(4, (mkRat 800 3))], [(6, (mkRat 800 3))], [(10, 300)], [(16, 600)], [(2, (mkRat 800 3))], [(17, 2)], [(13, (mkRat 19 6))], [(14, 4)]]
/-- At leaf 29 of the 9-atom cover, part 22, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(9, 300)], [(11, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(2, (mkRat 800 3))], [(16, (mkRat 500 3))], [(14, (mkRat 8 3))], [(18, (mkRat 5 2))], [(3, (mkRat 1900 3))]]
/-- At leaf 30 of the 9-atom cover, part 22, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(9, 300)], [(11, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(2, (mkRat 800 3))], [(16, (mkRat 500 3))], [(17, (mkRat 4 3))], [(15, (mkRat 19 6))], [(18, 2)]]
/-- At leaf 31 of the 9-atom cover, part 22, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(9, 300)], [(11, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(2, (mkRat 800 3))], [(18, (mkRat 5 6))], [(17, (mkRat 3 2))], [(15, (mkRat 19 6))], [(14, 4)]]
/-- At leaf 32 of the 9-atom cover, part 22, these witnesses imply membership in simplex 56 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 56 ![[(9, 300)], [(4, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(2, (mkRat 800 3))], [(18, 2)], [(16, 300)], [(15, (mkRat 19 6))], [(14, 4)]]
/-- At leaf 33 of the 9-atom cover, part 22, these witnesses imply membership in simplex 70 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 70 ![[(0, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(10, 300)], [(17, 600)], [(2, (mkRat 800 3))], [(15, (mkRat 5 2))], [(3, (mkRat 1900 3))], [(14, (mkRat 23 6))]]
/-- At leaf 34 of the 9-atom cover, part 22, these witnesses imply membership in simplex 69 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 69 ![[(0, 300)], [(11, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(2, (mkRat 800 3))], [(17, (mkRat 500 3))], [(16, (mkRat 5 2))], [(3, (mkRat 1900 3))], [(14, (mkRat 23 6))]]
/-- At leaf 35 of the 9-atom cover, part 22, these witnesses imply membership in simplex 67 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 67 ![[(0, 300)], [(11, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(2, (mkRat 800 3))], [(15, (mkRat 5 6))], [(16, (mkRat 3 2))], [(17, (mkRat 19 6))], [(14, (mkRat 23 6))]]
/-- At leaf 36 of the 9-atom cover, part 22, these witnesses imply membership in simplex 68 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 68 ![[(0, 300)], [(11, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(2, (mkRat 800 3))], [(15, (mkRat 5 6))], [(3, 300)], [(17, (mkRat 13 6))], [(5, (mkRat 2300 3))]]
/-- At leaf 37 of the 9-atom cover, part 22, these witnesses imply membership in simplex 61 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 61 ![[(0, 300)], [(4, (mkRat 800 3))], [(6, (mkRat 800 3))], [(10, 300)], [(16, 600)], [(2, (mkRat 800 3))], [(3, 400)], [(18, (mkRat 8 3))], [(17, (mkRat 2300 3))]]
/-- At leaf 38 of the 9-atom cover, part 22, these witnesses imply membership in simplex 62 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 62 ![[(0, 300)], [(4, (mkRat 800 3))], [(6, (mkRat 800 3))], [(10, 300)], [(16, 600)], [(2, (mkRat 800 3))], [(15, 2)], [(18, (mkRat 19 6))], [(14, (mkRat 23 6))]]
/-- At leaf 39 of the 9-atom cover, part 22, these witnesses imply membership in simplex 63 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 63 ![[(0, 300)], [(4, (mkRat 800 3))], [(6, (mkRat 800 3))], [(10, 300)], [(5, 600)], [(7, (mkRat 800 3))], [(3, 400)], [(14, (mkRat 8 3))], [(17, (mkRat 1900 3))]]
/-- At leaf 40 of the 9-atom cover, part 22, these witnesses imply membership in simplex 66 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 66 ![[(0, 300)], [(4, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(2, (mkRat 800 3))], [(3, 400)], [(17, (mkRat 8 3))], [(16, (mkRat 1300 3))], [(5, (mkRat 2300 3))]]
/-- At leaf 41 of the 9-atom cover, part 22, these witnesses imply membership in simplex 64 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 64 ![[(0, 300)], [(4, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(2, (mkRat 800 3))], [(15, 2)], [(16, 300)], [(18, (mkRat 19 6))], [(14, (mkRat 23 6))]]
/-- At leaf 42 of the 9-atom cover, part 22, these witnesses imply membership in simplex 65 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 65 ![[(0, 300)], [(4, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(2, (mkRat 800 3))], [(15, 2)], [(17, (mkRat 3 2))], [(18, (mkRat 13 6))], [(5, (mkRat 2300 3))]]
/-- At leaf 43 of the 9-atom cover, part 22, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(9, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(15, 300)], [(12, (mkRat 1000 3))], [(2, 300)], [(17, (mkRat 800 3))], [(18, 400)], [(13, (mkRat 2800 3)), (15, (mkRat 2800 3))]]
/-- At leaf 44 of the 9-atom cover, part 22, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(9, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(15, 300)], [(12, (mkRat 1000 3))], [(2, 300)], [(16, (mkRat 1600 3))], [(18, (mkRat 1000 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 45 of the 9-atom cover, part 22, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(9, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(15, 300)], [(12, (mkRat 1000 3))], [(14, (mkRat 3 2))], [(17, (mkRat 1300 3))], [(16, 800)], [(13, (mkRat 2800 3)), (15, (mkRat 2800 3))]]
/-- At leaf 46 of the 9-atom cover, part 22, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(9, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(15, 300)], [(12, (mkRat 1000 3))], [(14, (mkRat 3 2))], [(18, (mkRat 1300 3))], [(5, (mkRat 2800 3))], [(16, (mkRat 1700 3))]]
/-- At leaf 47 of the 9-atom cover, part 22, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(9, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(15, 300)], [(12, (mkRat 1000 3))], [(7, 300)], [(18, (mkRat 1000 3))], [(17, (mkRat 1400 3))], [(16, (mkRat 1700 3))]]
/-- At leaf 48 of the 9-atom cover, part 22, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(9, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(15, 300)], [(12, (mkRat 1000 3))], [(7, 300)], [(5, (mkRat 2000 3))], [(17, (mkRat 1300 3))], [(3, (mkRat 1700 3))]]
/-- At leaf 49 of the 9-atom cover, part 22, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(9, 300)], [(11, (mkRat 800 3))], [(8, (mkRat 800 3))], [(10, (mkRat 1000 3))], [(15, (mkRat 500 3))], [(2, 300)], [(17, (mkRat 800 3))], [(18, 400)], [(13, (mkRat 2800 3))]]
/-- At leaf 50 of the 9-atom cover, part 22, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(9, 300)], [(11, (mkRat 800 3))], [(8, (mkRat 800 3))], [(10, (mkRat 1000 3))], [(15, (mkRat 500 3))], [(2, 300)], [(16, (mkRat 1600 3))], [(18, (mkRat 1000 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 51 of the 9-atom cover, part 22, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(9, 300)], [(11, (mkRat 800 3))], [(8, (mkRat 800 3))], [(10, (mkRat 1000 3))], [(15, (mkRat 500 3))], [(14, (mkRat 3 2))], [(17, (mkRat 1300 3))], [(16, 800)], [(13, (mkRat 2800 3))]]
/-- At leaf 52 of the 9-atom cover, part 22, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(9, 300)], [(11, (mkRat 800 3))], [(8, (mkRat 800 3))], [(10, (mkRat 1000 3))], [(15, (mkRat 500 3))], [(14, (mkRat 3 2))], [(18, (mkRat 1300 3))], [(5, (mkRat 2800 3))], [(16, (mkRat 1700 3))]]
/-- At leaf 53 of the 9-atom cover, part 22, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(9, 300)], [(11, (mkRat 800 3))], [(8, (mkRat 800 3))], [(10, (mkRat 1000 3))], [(15, (mkRat 500 3))], [(17, (mkRat 3 2))], [(18, (mkRat 1000 3))], [(19, (mkRat 1400 3))], [(16, (mkRat 1700 3))]]
/-- At leaf 54 of the 9-atom cover, part 22, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(9, 300)], [(11, (mkRat 800 3))], [(8, (mkRat 800 3))], [(10, (mkRat 1000 3))], [(15, (mkRat 500 3))], [(17, (mkRat 3 2))], [(5, (mkRat 2000 3))], [(19, (mkRat 1300 3))], [(3, (mkRat 1700 3))]]
/-- At leaf 55 of the 9-atom cover, part 22, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(9, 300)], [(11, (mkRat 800 3))], [(8, (mkRat 800 3))], [(10, (mkRat 1000 3))], [(7, (mkRat 500 3))], [(17, (mkRat 3 2))], [(14, (mkRat 5 3))], [(18, (mkRat 7 3))], [(2, (mkRat 1700 3))]]
/-- At leaf 56 of the 9-atom cover, part 22, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(9, 300)], [(11, (mkRat 800 3))], [(8, (mkRat 800 3))], [(10, (mkRat 1000 3))], [(7, (mkRat 500 3))], [(17, (mkRat 3 2))], [(5, (mkRat 2000 3))], [(18, (mkRat 13 6))], [(3, (mkRat 1700 3))]]
/-- At leaf 57 of the 9-atom cover, part 22, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(9, 300)], [(11, (mkRat 800 3))], [(8, (mkRat 800 3))], [(10, (mkRat 1000 3))], [(16, (mkRat 5 6))], [(14, (mkRat 3 2))], [(2, (mkRat 1300 3))], [(18, 800)], [(13, (mkRat 2800 3))]]
/-- At leaf 58 of the 9-atom cover, part 22, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(9, 300)], [(11, (mkRat 800 3))], [(8, (mkRat 800 3))], [(10, (mkRat 1000 3))], [(16, (mkRat 5 6))], [(14, (mkRat 3 2))], [(17, (mkRat 13 6))], [(5, (mkRat 2800 3))], [(18, (mkRat 1700 3))]]
/-- At leaf 59 of the 9-atom cover, part 22, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(9, 300)], [(11, (mkRat 800 3))], [(8, (mkRat 800 3))], [(10, (mkRat 1000 3))], [(16, (mkRat 5 6))], [(18, 300)], [(17, (mkRat 13 6))], [(5, (mkRat 2800 3))], [(2, (mkRat 1700 3))]]
/-- At leaf 60 of the 9-atom cover, part 22, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(9, 300)], [(11, (mkRat 800 3))], [(8, (mkRat 800 3))], [(10, (mkRat 1000 3))], [(7, (mkRat 500 3))], [(18, 300)], [(14, (mkRat 13 6))], [(5, (mkRat 2800 3))], [(2, (mkRat 1700 3))]]
/-- At leaf 61 of the 9-atom cover, part 22, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(9, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(17, 300)], [(15, (mkRat 5 3))], [(14, (mkRat 7 3))], [(2, (mkRat 1300 3))], [(18, 800)], [(13, (mkRat 2800 3)), (17, (mkRat 2800 3))]]
/-- At leaf 62 of the 9-atom cover, part 22, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(9, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(17, 300)], [(15, (mkRat 5 3))], [(14, (mkRat 7 3))], [(7, (mkRat 1300 3))], [(5, (mkRat 2800 3))], [(18, (mkRat 1700 3))]]
/-- At leaf 63 of the 9-atom cover, part 22, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(9, 300)], [(11, (mkRat 800 3))], [(8, (mkRat 800 3))], [(15, (mkRat 5 3))], [(16, (mkRat 7 3))], [(17, 300)], [(2, (mkRat 1300 3))], [(18, 800)], [(13, (mkRat 2800 3))]]
/-- At leaf 64 of the 9-atom cover, part 22, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(9, 300)], [(11, (mkRat 800 3))], [(8, (mkRat 800 3))], [(15, (mkRat 5 3))], [(16, (mkRat 7 3))], [(17, 300)], [(19, (mkRat 13 6))], [(5, (mkRat 2800 3))], [(18, (mkRat 1700 3))]]
/-- At leaf 65 of the 9-atom cover, part 22, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(9, 300)], [(11, (mkRat 800 3))], [(8, (mkRat 800 3))], [(15, (mkRat 5 3))], [(16, (mkRat 7 3))], [(7, 300)], [(19, (mkRat 13 6))], [(5, (mkRat 2800 3))], [(2, (mkRat 1700 3))]]
/-- At leaf 66 of the 9-atom cover, part 22, these witnesses imply membership in simplex 53 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 53 ![[(9, 300)], [(4, (mkRat 800 3))], [(6, (mkRat 800 3))], [(16, 300)], [(15, 2)], [(12, (mkRat 1400 3))], [(2, (mkRat 1300 3))], [(17, 800)], [(13, (mkRat 2800 3)), (16, (mkRat 2800 3))]]
/-- At leaf 67 of the 9-atom cover, part 22, these witnesses imply membership in simplex 54 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 54 ![[(9, 300)], [(4, (mkRat 800 3))], [(6, (mkRat 800 3))], [(16, 300)], [(15, 2)], [(12, (mkRat 1400 3))], [(7, (mkRat 1300 3))], [(5, (mkRat 2800 3))], [(17, (mkRat 1700 3))]]
/-- At leaf 68 of the 9-atom cover, part 22, these witnesses imply membership in simplex 58 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 58 ![[(9, 300)], [(4, (mkRat 800 3))], [(8, (mkRat 800 3))], [(15, 2)], [(10, (mkRat 1400 3))], [(16, 300)], [(2, (mkRat 1300 3))], [(17, 800)], [(13, (mkRat 2800 3))]]
/-- At leaf 69 of the 9-atom cover, part 22, these witnesses imply membership in simplex 59 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 59 ![[(9, 300)], [(4, (mkRat 800 3))], [(8, (mkRat 800 3))], [(15, 2)], [(10, (mkRat 1400 3))], [(16, 300)], [(18, (mkRat 13 6))], [(5, (mkRat 2800 3))], [(17, (mkRat 1700 3))]]
/-- At leaf 70 of the 9-atom cover, part 22, these witnesses imply membership in simplex 60 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 60 ![[(9, 300)], [(4, (mkRat 800 3))], [(8, (mkRat 800 3))], [(15, 2)], [(10, (mkRat 1400 3))], [(7, 300)], [(18, (mkRat 13 6))], [(5, (mkRat 2800 3))], [(2, (mkRat 1700 3))]]
/-- At leaf 71 of the 9-atom cover, part 22, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(9, 300)], [(11, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(14, (mkRat 800 3))], [(12, (mkRat 500 3)), (14, (mkRat 500 3))], [(16, (mkRat 3 2))], [(18, (mkRat 800 3))], [(3, 400)]]
/-- At leaf 72 of the 9-atom cover, part 22, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(9, 300)], [(11, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(14, (mkRat 800 3))], [(12, (mkRat 500 3)), (14, (mkRat 500 3))], [(17, (mkRat 3 2))], [(18, (mkRat 1300 3))], [(5, 800)]]
/-- At leaf 73 of the 9-atom cover, part 22, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(9, 300)], [(11, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(14, (mkRat 800 3))], [(18, (mkRat 5 6))], [(17, (mkRat 3 2))], [(16, (mkRat 13 6))], [(5, 800)]]
/-- At leaf 74 of the 9-atom cover, part 22, these witnesses imply membership in simplex 55 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 55 ![[(9, 300)], [(4, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(14, (mkRat 800 3))], [(18, 2)], [(12, 300), (14, 300)], [(16, (mkRat 13 6))], [(5, 800)]]
/-- At leaf 75 of the 9-atom cover, part 22, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(9, 300)], [(11, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(2, (mkRat 800 3))], [(2, (mkRat 500 3)), (3, (mkRat 500 3)), (12, (mkRat 500 3)), (18, (mkRat 5 6))], [(15, (mkRat 8 3))], [(18, (mkRat 5 2))], [(3, (mkRat 1900 3))]]
/-- At leaf 76 of the 9-atom cover, part 22, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(9, 300)], [(11, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(2, (mkRat 800 3))], [(12, (mkRat 500 3)), (14, (mkRat 500 3))], [(17, (mkRat 4 3))], [(16, (mkRat 19 6))], [(18, 2)]]
/-- At leaf 77 of the 9-atom cover, part 22, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf77 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(9, 300)], [(11, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(2, (mkRat 800 3))], [(18, (mkRat 5 6))], [(17, (mkRat 3 2))], [(16, (mkRat 19 6))], [(15, 4)]]
/-- At leaf 78 of the 9-atom cover, part 22, these witnesses imply membership in simplex 56 from the active inequalities. -/
noncomputable def coverLeaf78 : CubeRootPolytopeCutTree 8 :=
  .simplex 56 ![[(9, 300)], [(4, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(2, (mkRat 800 3))], [(18, 2)], [(12, 300), (14, 300)], [(16, (mkRat 19 6))], [(15, 4)]]
/-- At leaf 79 of the 9-atom cover, part 22, these witnesses imply membership in simplex 69 from the active inequalities. -/
noncomputable def coverLeaf79 : CubeRootPolytopeCutTree 8 :=
  .simplex 69 ![[(0, 300)], [(11, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(2, (mkRat 800 3))], [(7, (mkRat 250 3)), (12, (mkRat 250 3)), (15, (mkRat 5 12))], [(17, (mkRat 5 2))], [(3, (mkRat 1900 3))], [(15, (mkRat 23 6))]]
/-- At leaf 80 of the 9-atom cover, part 22, these witnesses imply membership in simplex 67 from the active inequalities. -/
noncomputable def coverLeaf80 : CubeRootPolytopeCutTree 8 :=
  .simplex 67 ![[(0, 300)], [(11, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(2, (mkRat 800 3))], [(16, (mkRat 5 6))], [(17, (mkRat 3 2))], [(18, (mkRat 19 6))], [(15, (mkRat 23 6))]]
/-- At leaf 81 of the 9-atom cover, part 22, these witnesses imply membership in simplex 68 from the active inequalities. -/
noncomputable def coverLeaf81 : CubeRootPolytopeCutTree 8 :=
  .simplex 68 ![[(0, 300)], [(11, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(2, (mkRat 800 3))], [(16, (mkRat 5 6))], [(3, 300)], [(18, (mkRat 13 6))], [(5, (mkRat 2300 3))]]
/-- At leaf 82 of the 9-atom cover, part 22, these witnesses imply membership in simplex 64 from the active inequalities. -/
noncomputable def coverLeaf82 : CubeRootPolytopeCutTree 8 :=
  .simplex 64 ![[(0, 300)], [(4, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(2, (mkRat 800 3))], [(16, 2)], [(2, 300), (12, 300), (15, 3), (17, (mkRat 3 2))], [(17, (mkRat 19 6))], [(15, (mkRat 23 6))]]
/-- At leaf 83 of the 9-atom cover, part 22, these witnesses imply membership in simplex 65 from the active inequalities. -/
noncomputable def coverLeaf83 : CubeRootPolytopeCutTree 8 :=
  .simplex 65 ![[(0, 300)], [(4, (mkRat 800 3))], [(1, (mkRat 800 3))], [(10, 300)], [(2, (mkRat 800 3))], [(16, 2)], [(2, 300), (5, 600), (12, 300)], [(17, (mkRat 13 6))], [(5, (mkRat 2300 3))]]
/-- At leaf 84 of the 9-atom cover, part 22, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf84 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(9, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(13, 300), (17, 300)], [(12, (mkRat 1000 3))], [(2, 300)], [(18, (mkRat 800 3))], [(19, 400)], [(17, (mkRat 2800 3))]]
/-- At leaf 85 of the 9-atom cover, part 22, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf85 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(9, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(13, 300), (17, 300)], [(12, (mkRat 1000 3))], [(2, 300)], [(16, (mkRat 1600 3))], [(19, (mkRat 1000 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 86 of the 9-atom cover, part 22, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf86 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(9, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(13, 300), (17, 300)], [(12, (mkRat 1000 3))], [(15, (mkRat 3 2))], [(18, (mkRat 1300 3))], [(16, 800)], [(17, (mkRat 2800 3))]]
/-- At leaf 87 of the 9-atom cover, part 22, these witnesses imply membership in simplex 42 from the active inequalities. -/
noncomputable def coverLeaf87 : CubeRootPolytopeCutTree 8 :=
  .simplex 42 ![[(9, 300)], [(11, (mkRat 800 3))], [(1, (mkRat 800 3))], [(13, 300)], [(14, (mkRat 1000 3))], [(17, (mkRat 500 3))], [(2, 300)], [(18, (mkRat 800 3))], [(3, 400)]]
/-- At leaf 88 of the 9-atom cover, part 22, these witnesses imply membership in simplex 43 from the active inequalities. -/
noncomputable def coverLeaf88 : CubeRootPolytopeCutTree 8 :=
  .simplex 43 ![[(9, 300)], [(11, (mkRat 800 3))], [(1, (mkRat 800 3))], [(13, 300)], [(14, (mkRat 1000 3))], [(17, (mkRat 500 3))], [(15, (mkRat 3 2))], [(18, (mkRat 1300 3))], [(5, 800)]]
/-- At leaf 89 of the 9-atom cover, part 22, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf89 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(9, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(5, 300), (13, 300), (16, 300)], [(12, (mkRat 1000 3))], [(15, (mkRat 3 2))], [(18, (mkRat 1300 3))], [(5, (mkRat 2800 3))], [(16, (mkRat 1700 3))]]
/-- At leaf 90 of the 9-atom cover, part 22, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf90 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(9, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(5, 300), (13, 300), (16, 300)], [(12, (mkRat 1000 3))], [(7, 300)], [(18, (mkRat 1000 3))], [(17, (mkRat 1400 3))], [(16, (mkRat 1700 3))]]
/-- At leaf 91 of the 9-atom cover, part 22, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf91 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(9, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(5, 300), (13, 300), (16, 300)], [(12, (mkRat 1000 3))], [(7, 300)], [(5, (mkRat 2000 3))], [(17, (mkRat 1300 3))], [(3, (mkRat 1700 3))]]
/-- At leaf 92 of the 9-atom cover, part 22, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf92 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(9, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(13, 300), (17, 300)], [(16, (mkRat 5 3))], [(15, (mkRat 7 3))], [(2, (mkRat 1300 3))], [(18, 800)], [(17, (mkRat 2800 3))]]
/-- At leaf 93 of the 9-atom cover, part 22, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf93 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(9, 300)], [(11, (mkRat 800 3))], [(6, (mkRat 800 3))], [(13, 300), (17, 300)], [(16, (mkRat 5 3))], [(15, (mkRat 7 3))], [(7, (mkRat 1300 3))], [(5, (mkRat 2800 3))], [(18, (mkRat 1700 3))]]
/-- At leaf 94 of the 9-atom cover, part 22, these witnesses imply membership in simplex 44 from the active inequalities. -/
noncomputable def coverLeaf94 : CubeRootPolytopeCutTree 8 :=
  .simplex 44 ![[(9, 300)], [(11, (mkRat 800 3))], [(1, (mkRat 800 3))], [(13, 300)], [(14, (mkRat 1000 3))], [(18, (mkRat 5 6))], [(15, (mkRat 3 2))], [(2, (mkRat 1300 3))], [(5, 800)]]
/-- At leaf 95 of the 9-atom cover, part 22, these witnesses imply membership in simplex 45 from the active inequalities. -/
noncomputable def coverLeaf95 : CubeRootPolytopeCutTree 8 :=
  .simplex 45 ![[(9, 300)], [(11, (mkRat 800 3))], [(1, (mkRat 800 3))], [(13, 300)], [(16, (mkRat 5 3))], [(18, (mkRat 7 3))], [(17, 300)], [(2, (mkRat 1300 3))], [(5, 800)]]
/-- At leaf 96 of the 9-atom cover, part 22, these witnesses imply membership in simplex 53 from the active inequalities. -/
noncomputable def coverLeaf96 : CubeRootPolytopeCutTree 8 :=
  .simplex 53 ![[(9, 300)], [(4, (mkRat 800 3))], [(6, (mkRat 800 3))], [(13, 300), (18, 300)], [(16, 2)], [(12, (mkRat 1400 3))], [(2, (mkRat 1300 3))], [(17, 800)], [(18, (mkRat 2800 3))]]
/-- At leaf 97 of the 9-atom cover, part 22, these witnesses imply membership in simplex 57 from the active inequalities. -/
noncomputable def coverLeaf97 : CubeRootPolytopeCutTree 8 :=
  .simplex 57 ![[(9, 300)], [(4, (mkRat 800 3))], [(1, (mkRat 800 3))], [(13, 300)], [(16, 2)], [(14, (mkRat 1400 3))], [(18, 300)], [(2, (mkRat 1300 3))], [(5, 800)]]
/-- At leaf 98 of the 9-atom cover, part 22, these witnesses imply membership in simplex 54 from the active inequalities. -/
noncomputable def coverLeaf98 : CubeRootPolytopeCutTree 8 :=
  .simplex 54 ![[(9, 300)], [(4, (mkRat 800 3))], [(6, (mkRat 800 3))], [(5, 300), (13, 300), (17, 300)], [(16, 2)], [(12, (mkRat 1400 3))], [(7, (mkRat 1300 3))], [(5, (mkRat 2800 3))], [(17, (mkRat 1700 3))]]
/-- At leaf 99 of the 9-atom cover, part 22, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf99 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(5, (mkRat 500 3))], [(8, 300)], [(6, 600)], [(13, 400)], [(15, (mkRat 3 2))], [(11, (mkRat 17 6)), (13, (mkRat 1700 3))], [(16, (mkRat 7 2))]]
/-- At leaf 100 of the 9-atom cover, part 22, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf100 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(5, (mkRat 500 3))], [(8, 300)], [(6, 600)], [(14, 2)], [(15, (mkRat 3 2)), (16, (mkRat 3 2))], [(16, (mkRat 8 3))], [(1, (mkRat 1700 3))]]
/-- At leaf 101 of the 9-atom cover, part 22, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf101 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(5, (mkRat 500 3))], [(8, 300)], [(6, 600)], [(7, 400)], [(16, (mkRat 1900 3))], [(17, (mkRat 8 3))], [(1, (mkRat 1700 3))]]
/-- At leaf 102 of the 9-atom cover, part 22, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf102 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(5, (mkRat 500 3))], [(8, 300)], [(6, 600)], [(7, 400)], [(15, (mkRat 19 12))], [(7, (mkRat 1700 3)), (11, (mkRat 17 6))], [(17, (mkRat 7 4))]]
/-- At leaf 103 of the 9-atom cover, part 22, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf103 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(5, (mkRat 500 3))], [(8, 300)], [(6, 600)], [(14, 2)], [(16, 300)], [(15, (mkRat 8 3)), (16, (mkRat 1600 3))], [(1, (mkRat 1700 3))]]
/-- At leaf 104 of the 9-atom cover, part 22, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf104 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(5, (mkRat 500 3))], [(8, 300)], [(2, 600)], [(7, 300)], [(1, (mkRat 1600 3))], [(15, 5)], [(0, (mkRat 1600 3))]]
/-- At leaf 105 of the 9-atom cover, part 22, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf105 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(5, (mkRat 500 3))], [(8, 300)], [(2, 600)], [(7, 300)], [(14, (mkRat 8 3))], [(13, (mkRat 1600 3)), (14, (mkRat 16 3))], [(15, (mkRat 17 3))]]
/-- At leaf 106 of the 9-atom cover, part 22, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf106 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(5, (mkRat 500 3))], [(8, 300)], [(12, 300)], [(7, 300)], [(11, (mkRat 8 3))], [(15, (mkRat 10 3))], [(0, 700)]]
/-- At leaf 107 of the 9-atom cover, part 22, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf107 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(5, (mkRat 500 3))], [(8, 300)], [(12, 300)], [(7, 300)], [(13, (mkRat 800 3))], [(15, (mkRat 17 6))], [(14, (mkRat 7 2))]]
/-- At leaf 108 of the 9-atom cover, part 22, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf108 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(5, (mkRat 500 3))], [(8, 300)], [(2, 600)], [(7, 300)], [(1, (mkRat 1600 3))], [(15, 5)], [(0, (mkRat 1600 3))]]
/-- At leaf 109 of the 9-atom cover, part 22, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf109 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(5, (mkRat 500 3))], [(8, 300)], [(2, 600)], [(7, 300)], [(13, (mkRat 800 3)), (14, (mkRat 8 3))], [(14, (mkRat 16 3))], [(15, (mkRat 17 3))]]
/-- At leaf 110 of the 9-atom cover, part 22, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf110 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(5, (mkRat 500 3))], [(13, 300)], [(12, (mkRat 1000 3))], [(7, 300)], [(11, (mkRat 8 3))], [(14, (mkRat 10 3))], [(0, 700)]]
/-- At leaf 111 of the 9-atom cover, part 22, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf111 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(5, (mkRat 500 3))], [(13, 300)], [(12, (mkRat 1000 3))], [(7, 300)], [(6, (mkRat 1600 3))], [(14, (mkRat 17 6))], [(2, 700)]]
/-- At leaf 112 of the 9-atom cover, part 22, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf112 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(10, (mkRat 400 3))], [(4, (mkRat 800 3))], [(5, (mkRat 500 3))], [(13, 300)], [(8, (mkRat 1000 3))], [(7, 300)], [(11, (mkRat 8 3))], [(14, (mkRat 10 3))], [(0, 700)]]
/-- At leaf 113 of the 9-atom cover, part 22, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf113 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(10, (mkRat 400 3))], [(4, (mkRat 800 3))], [(5, (mkRat 500 3))], [(13, 300)], [(8, (mkRat 1000 3))], [(7, 300)], [(6, (mkRat 1600 3))], [(14, (mkRat 17 6))], [(2, 700)]]
/-- At leaf 114 of the 9-atom cover, part 22, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf114 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(5, (mkRat 500 3))], [(8, 300)], [(6, 600)], [(15, 400)], [(12, 300)], [(13, (mkRat 13 6))], [(0, 700)]]
/-- At leaf 115 of the 9-atom cover, part 22, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf115 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(5, (mkRat 500 3))], [(8, 300)], [(14, 300)], [(12, 300)], [(11, (mkRat 13 6))], [(15, (mkRat 1000 3))], [(0, 700)]]
/-- At leaf 116 of the 9-atom cover, part 22, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf116 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(5, (mkRat 500 3))], [(15, 300)], [(14, (mkRat 1000 3))], [(12, 300)], [(11, (mkRat 13 6))], [(6, (mkRat 2000 3))], [(0, 700)]]
/-- At leaf 117 of the 9-atom cover, part 22, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf117 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(10, (mkRat 400 3))], [(4, (mkRat 800 3))], [(5, (mkRat 500 3))], [(15, 300)], [(8, (mkRat 1000 3))], [(12, 300)], [(11, (mkRat 13 6))], [(6, (mkRat 2000 3))], [(0, 700)]]
/-- At leaf 118 of the 9-atom cover, part 22, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf118 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(5, (mkRat 500 3))], [(8, 300)], [(6, 600)], [(11, 2), (13, 2)], [(14, (mkRat 3 2))], [(13, (mkRat 17 6))], [(15, (mkRat 7 2))]]
/-- At leaf 119 of the 9-atom cover, part 22, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf119 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(5, (mkRat 500 3))], [(8, 300)], [(6, 600)], [(0, 400), (11, 2)], [(14, (mkRat 3 2)), (15, (mkRat 3 2))], [(15, (mkRat 8 3))], [(1, (mkRat 1700 3))]]
/-- At leaf 120 of the 9-atom cover, part 22, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf120 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(5, (mkRat 500 3))], [(8, 300)], [(6, 600)], [(7, 400)], [(15, (mkRat 1900 3))], [(16, (mkRat 8 3))], [(1, (mkRat 1700 3))]]
/-- At leaf 121 of the 9-atom cover, part 22, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf121 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(5, (mkRat 500 3))], [(8, 300)], [(6, 600)], [(7, 400)], [(14, (mkRat 19 12))], [(12, (mkRat 1700 3))], [(16, (mkRat 7 4))]]
/-- At leaf 122 of the 9-atom cover, part 22, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf122 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(5, (mkRat 500 3))], [(8, 300)], [(6, 600)], [(0, 400), (11, 2)], [(15, 300)], [(14, (mkRat 8 3)), (15, (mkRat 1600 3))], [(1, (mkRat 1700 3))]]
/-- At leaf 123 of the 9-atom cover, part 22, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf123 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(3, (mkRat 500 3))], [(12, (mkRat 800 3))], [(8, 300)], [(6, 600)], [(15, 400)], [(14, (mkRat 13 6))], [(0, 700)]]
/-- At leaf 124 of the 9-atom cover, part 22, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf124 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(3, (mkRat 500 3))], [(12, (mkRat 800 3))], [(8, 300)], [(13, 300)], [(7, (mkRat 1300 3))], [(15, (mkRat 1000 3))], [(0, 700)]]
/-- At leaf 125 of the 9-atom cover, part 22, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf125 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(3, (mkRat 500 3))], [(12, (mkRat 800 3))], [(8, 300)], [(6, 600)], [(7, 400)], [(14, (mkRat 19 12))], [(1, 350)]]
/-- At leaf 126 of the 9-atom cover, part 22, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf126 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(3, (mkRat 500 3))], [(12, (mkRat 800 3))], [(15, 300)], [(13, (mkRat 1000 3))], [(7, (mkRat 1300 3))], [(6, (mkRat 2000 3))], [(0, 700)]]
/-- At leaf 127 of the 9-atom cover, part 22, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf127 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(10, (mkRat 400 3))], [(9, (mkRat 800 3))], [(3, (mkRat 500 3))], [(14, (mkRat 800 3))], [(8, (mkRat 1000 3))], [(7, (mkRat 1300 3))], [(6, (mkRat 2000 3))], [(15, 300)], [(0, 700)]]
/-- At leaf 128 of the 9-atom cover, part 22, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf128 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(10, (mkRat 400 3))], [(4, (mkRat 800 3))], [(3, (mkRat 500 3))], [(14, 300)], [(8, (mkRat 1000 3))], [(7, (mkRat 1300 3))], [(6, (mkRat 2000 3))], [(12, 300)], [(0, 700)]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 9-atom cover, part 22. -/
noncomputable def simplexGroup01 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15]
/-- The list of simplices charged together as group 2 of the 9-atom cover, part 22. -/
noncomputable def simplexGroup02 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20, quadratureSimplex21, quadratureSimplex22, quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27, quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31]
/-- The list of simplices charged together as group 3 of the 9-atom cover, part 22. -/
noncomputable def simplexGroup03 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36, quadratureSimplex37, quadratureSimplex38, quadratureSimplex39, quadratureSimplex40, quadratureSimplex41, quadratureSimplex42, quadratureSimplex43, quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47]
/-- The list of simplices charged together as group 4 of the 9-atom cover, part 22. -/
noncomputable def simplexGroup04 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex48, quadratureSimplex49, quadratureSimplex50, quadratureSimplex51, quadratureSimplex52, quadratureSimplex53, quadratureSimplex54, quadratureSimplex55, quadratureSimplex56, quadratureSimplex57, quadratureSimplex58, quadratureSimplex59, quadratureSimplex60, quadratureSimplex61, quadratureSimplex62, quadratureSimplex63]
/-- The list of simplices charged together as group 5 of the 9-atom cover, part 22. -/
noncomputable def simplexGroup05 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex64, quadratureSimplex65, quadratureSimplex66, quadratureSimplex67, quadratureSimplex68, quadratureSimplex69, quadratureSimplex70]
/-- Affine form for split 1 of table row 85 in the 9-atom cover, part 22, with opposite signs on the two branches. -/
noncomputable def certificate85Cut01 : CubeRootCellForm 8 :=
  ![0, 1, 0, 0, -2, 0, 1, 0, 0]
/-- Affine cut subtree 2 assigning points of row 85 to simplices in the 9-atom cover, part 22. -/
noncomputable def certificate85Cover02 : CubeRootPolytopeCutTree 8 :=
  .split ![469, 269, -131, -131, 69, 69, -131, -131, 69]
        (.split coordinateRow106
          (.split ![2, 1, 0, 0, 0, 0, -1, 0, 0]
            (.split ![-1, 0, 0, 2, 0, 0, -1, 0, 0]
              (.split ![-1, -2, 0, 0, 0, 0, 1, 0, 0]
                (coverLeaf0)
                (coverLeaf1))
              (.split coordinateRow107
                (coverLeaf2)
                (coverLeaf3)))
            (.split coordinateRow108
              (.split coordinateRow107
                (.split ![-3, -1, 0, 2, 0, 0, 0, 0, 0]
                  (coverLeaf4)
                  (coverLeaf5))
                (coverLeaf6))
              (.split coordinateRow109
                (.split coordinateRow110
                  (coverLeaf7)
                  (coverLeaf8))
                (.split coordinateRow107
                  (coverLeaf9)
                  (coverLeaf10)))))
          (.split coordinateRow107
            (.split coordinateRow111
              (.split ![0, -1, 0, -1, 0, 0, 1, 0, 0]
                (coverLeaf11)
                (.split coordinateRow112
                  (coverLeaf12)
                  (coverLeaf13)))
              (.split coordinateRow112
                (coverLeaf14)
                (.split coordinateRow113
                  (coverLeaf15)
                  (coverLeaf16))))
            (.split coordinateRow113
              (.split coordinateRow111
                (coverLeaf17)
                (coverLeaf18))
              (.split coordinateRow114
                (.split coordinateRow115
                  (coverLeaf19)
                  (coverLeaf20))
                (coverLeaf21)))))
        (.split coordinateRow114
          (.split coordinateRow116
            (.split coordinateRow109
              (.split coordinateRow110
                (coverLeaf22)
                (coverLeaf23))
              (.split coordinateRow107
                (coverLeaf24)
                (coverLeaf25)))
            (.split coordinateRow108
              (.split coordinateRow107
                (.split ![-669, -69, 131, 131, -69, -69, 131, 131, -69]
                  (coverLeaf26)
                  (coverLeaf27))
                (coverLeaf28))
              (.split coordinateRow109
                (.split coordinateRow117
                  (coverLeaf29)
                  (coverLeaf30))
                (.split coordinateRow107
                  (coverLeaf31)
                  (coverLeaf32)))))
          (.split coordinateRow107
            (.split coordinateRow109
              (.split coordinateRow108
                (coverLeaf33)
                (coverLeaf34))
              (.split coordinateRow118
                (coverLeaf35)
                (coverLeaf36)))
            (.split coordinateRow108
              (.split coordinateRow106
                (.split coordinateRow115
                  (coverLeaf37)
                  (coverLeaf38))
                (coverLeaf39))
              (.split coordinateRow115
                (coverLeaf40)
                (.split coordinateRow118
                  (coverLeaf41)
                  (coverLeaf42))))))
/-- Affine form for split 3 of table row 85 in the 9-atom cover, part 22, with opposite signs on the two branches. -/
noncomputable def certificate85Cut03 : CubeRootCellForm 8 :=
  ![1, 0, 0, 0, 0, 1, -1, 0, 0]
/-- Affine cut subtree 4 assigning points of row 85 to simplices in the 9-atom cover, part 22. -/
noncomputable def certificate85Cover04 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow119
          (.split coordinateRow120
            (.split coordinateRow106
              (.split coordinateRow110
                (.split coordinateRow121
                  (coverLeaf43)
                  (coverLeaf44))
                (coverLeaf45))
              (.split coordinateRow112
                (.split coordinateRow122
                  (coverLeaf46)
                  (coverLeaf47))
                (coverLeaf48)))
            (.split coordinateRow123
              (.split coordinateRow110
                (.split ![-1, -1, 0, 0, 0, -2, 2, 0, 0]
                  (coverLeaf49)
                  (coverLeaf50))
                (coverLeaf51))
              (.split coordinateRow124
                (.split coordinateRow125
                  (coverLeaf52)
                  (.split ![0, -1, 0, 1, -1, -1, 1, 0, 0]
                    (coverLeaf53)
                    (coverLeaf54)))
                (.split ![131, -269, 131, 131, -69, -69, -69, 131, -69]
                  (coverLeaf55)
                  (coverLeaf56)))))
          (.split coordinateRow107
            (.split ![-131, 69, -131, 269, -131, 269, -131, -131, 69]
              (.split coordinateRow124
                (.split coordinateRow123
                  (coverLeaf57)
                  (coverLeaf58))
                (.split coordinateRow125
                  (coverLeaf59)
                  (coverLeaf60)))
              (.split coordinateRow120
                (.split coordinateRow106
                  (coverLeaf61)
                  (coverLeaf62))
                (.split coordinateRow123
                  (coverLeaf63)
                  (.split coordinateRow124
                    (coverLeaf64)
                    (coverLeaf65)))))
            (.split coordinateRow120
              (.split coordinateRow106
                (coverLeaf66)
                (coverLeaf67))
              (.split coordinateRow123
                (coverLeaf68)
                (.split coordinateRow124
                  (coverLeaf69)
                  (coverLeaf70)))))
/-- Affine cut subtree 5 assigning points of row 85 to simplices in the 9-atom cover, part 22. -/
noncomputable def certificate85Cover05 : CubeRootPolytopeCutTree 8 :=
  .split ![-1, 0, 0, 0, -1, 0, 1, 0, 0]
          (.split coordinateRow114
            (.split coordinateRow116
              (.split coordinateRow109
                (.split coordinateRow110
                  (coverLeaf71)
                  (coverLeaf72))
                (.split coordinateRow107
                  (coverLeaf73)
                  (coverLeaf74)))
              (.split coordinateRow109
                (.split coordinateRow117
                  (coverLeaf75)
                  (coverLeaf76))
                (.split coordinateRow107
                  (coverLeaf77)
                  (coverLeaf78))))
            (.split coordinateRow107
              (.split coordinateRow109
                (coverLeaf79)
                (.split coordinateRow118
                  (coverLeaf80)
                  (coverLeaf81)))
              (.split coordinateRow118
                (coverLeaf82)
                (coverLeaf83))))
          (.split coordinateRow119
            (.split coordinateRow106
              (.split coordinateRow108
                (.split coordinateRow110
                  (.split coordinateRow121
                    (coverLeaf84)
                    (coverLeaf85))
                  (coverLeaf86))
                (.split coordinateRow110
                  (coverLeaf87)
                  (coverLeaf88)))
              (.split coordinateRow112
                (.split coordinateRow122
                  (coverLeaf89)
                  (coverLeaf90))
                (coverLeaf91)))
            (.split coordinateRow107
              (.split coordinateRow108
                (.split coordinateRow106
                  (coverLeaf92)
                  (coverLeaf93))
                (.split ![-331, 69, -131, 269, -131, 69, 69, -131, 69]
                  (coverLeaf94)
                  (coverLeaf95)))
              (.split coordinateRow106
                (.split coordinateRow108
                  (coverLeaf96)
                  (coverLeaf97))
                (coverLeaf98))))
/-- Affine cut subtree 3 assigning points of row 85 to simplices in the 9-atom cover, part 22. -/
noncomputable def certificate85Cover03 : CubeRootPolytopeCutTree 8 := .split certificate85Cut03 certificate85Cover04 certificate85Cover05
/-- Affine cut subtree 1 assigning points of row 85 to simplices in the 9-atom cover, part 22. -/
noncomputable def certificate85Cover01 : CubeRootPolytopeCutTree 8 := .split certificate85Cut01 certificate85Cover02 certificate85Cover03
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 85 in the 9-atom cover, part 22. -/
noncomputable def certificate85 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 85, [.subset 59, .subset 92, .subset 140, .gapLower 0, .subset 193, .gapLower 3, .subset 79, .subset 135, .subset 61, .subset 257, .gapLower 4, .gapLower 2],
    (simplexGroup01 ++
      simplexGroup02 ++
      simplexGroup03 ++
      simplexGroup04 ++
      simplexGroup05),
    certificate85Cover01⟩
/-- The list of simplices charged together as group 6 of the 9-atom cover, part 22. -/
noncomputable def simplexGroup06 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex71, quadratureSimplex72, quadratureSimplex73, quadratureSimplex74, quadratureSimplex75, quadratureSimplex76, quadratureSimplex77, quadratureSimplex78, quadratureSimplex79, quadratureSimplex80, quadratureSimplex81, quadratureSimplex82, quadratureSimplex83, quadratureSimplex84, quadratureSimplex85, quadratureSimplex86]
/-- The list of simplices charged together as group 7 of the 9-atom cover, part 22. -/
noncomputable def simplexGroup07 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex87, quadratureSimplex88, quadratureSimplex89, quadratureSimplex90, quadratureSimplex91, quadratureSimplex92]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 86 in the 9-atom cover, part 22. -/
noncomputable def certificate86 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 86, [.gapLower 2, .subset 192, .subset 92, .subset 259, .subset 61, .subset 79, .gapLower 3, .subset 260, .gapLower 4, .subset 133, .gapLower 0],
    (simplexGroup06 ++
      simplexGroup07),
    .split ![-69, -69, 331, 131, -69, -69, 131, -69, -69]
      (.split coordinateRow168
        (.split coordinateRow169
          (.split ![69, 69, -131, -331, 69, 69, -131, 69, 69]
            (.split coordinateRow170
              (.split coordinateRow171
                (coverLeaf99)
                (coverLeaf100))
              (.split coordinateRow172
                (.split coordinateRow173
                  (coverLeaf101)
                  (coverLeaf102))
                (coverLeaf103)))
            (.split coordinateRow174
              (coverLeaf104)
              (coverLeaf105)))
          (.split ![69, 69, -131, -31, 69, 69, -131, -31, 69]
            (.split ![69, 69, -331, 169, 69, 69, -131, -31, 69]
              (coverLeaf106)
              (coverLeaf107))
            (.split coordinateRow174
              (coverLeaf108)
              (coverLeaf109))))
        (.split coordinateRow175
          (.split coordinateRow176
            (coverLeaf110)
            (coverLeaf111))
          (.split coordinateRow176
            (coverLeaf112)
            (coverLeaf113))))
      (.split ![0, 0, 1, 1, 0, 0, 1, 0, -1]
        (.split coordinateRow177
          (.split coordinateRow168
            (.split coordinateRow169
              (coverLeaf114)
              (coverLeaf115))
            (.split coordinateRow175
              (coverLeaf116)
              (coverLeaf117)))
          (.split coordinateRow170
            (.split coordinateRow171
              (coverLeaf118)
              (coverLeaf119))
            (.split coordinateRow172
              (.split coordinateRow173
                (coverLeaf120)
                (coverLeaf121))
              (coverLeaf122))))
        (.split ![0, 0, 1, 0, -2, 0, 1, 1, -1]
          (.split coordinateRow177
            (.split ![0, 0, 1, -2, 0, 0, 1, 1, -1]
              (coverLeaf123)
              (coverLeaf124))
            (coverLeaf125))
          (.split coordinateRow175
            (.split ![0, 0, 1, 0, -1, -1, 1, 1, -1]
              (coverLeaf126)
              (coverLeaf127))
            (coverLeaf128))))⟩

end LeanGoldbach.CubeRootNinePolytopePart22
