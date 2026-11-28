/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part12.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart12

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 12. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow103, coordinateRow163, coordinateRow105, coordinateRow169, coordinateRow106, coordinateRow107, coordinateRow118],
       ![coordinateRow109, coordinateRow164, coordinateRow112, coordinateRow170, coordinateRow114, coordinateRow171, coordinateRow173, coordinateRow120, coordinateRow121], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 12. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow103, coordinateRow163, coordinateRow105, coordinateRow169, coordinateRow107, coordinateRow174, coordinateRow108],
       ![coordinateRow109, coordinateRow164, coordinateRow112, coordinateRow170, coordinateRow114, coordinateRow175, coordinateRow116, ![(mkRat 1242 13), (mkRat 4842 13), (mkRat 1242 13), (mkRat 1242 13), (mkRat (-2358) 13), (mkRat 1242 13), (mkRat (-2358) 13), (mkRat (-2358) 13), (mkRat 1242 13)], coordinateRow176], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 12. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow103, coordinateRow163, coordinateRow105, coordinateRow169, coordinateRow106, coordinateRow122, coordinateRow118],
       ![coordinateRow109, coordinateRow164, coordinateRow112, coordinateRow170, coordinateRow123, coordinateRow171, coordinateRow173, coordinateRow124, coordinateRow125], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 12. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow103, coordinateRow163, coordinateRow169, coordinateRow106, coordinateRow122, coordinateRow118, coordinateRow127],
       ![coordinateRow109, coordinateRow164, coordinateRow112, coordinateRow177, coordinateRow178, coordinateRow173, coordinateRow140, coordinateRow125, coordinateRow141], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 12. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow103, coordinateRow163, coordinateRow169, coordinateRow106, coordinateRow142, coordinateRow118, coordinateRow127],
       ![coordinateRow109, coordinateRow164, coordinateRow112, coordinateRow177, coordinateRow178, ![(mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), -104, (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13)], coordinateRow144, coordinateRow125, coordinateRow145], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 9-atom cover, part 12. -/
noncomputable def quadratureSimplex73 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow103, coordinateRow163, coordinateRow169, coordinateRow179, coordinateRow142, coordinateRow118, coordinateRow127],
       ![coordinateRow109, coordinateRow164, coordinateRow112, coordinateRow177, coordinateRow129, ![(mkRat (-2620) 13), (mkRat (-2620) 13), (mkRat 1380 13), (mkRat 1380 13), 260, (mkRat 1380 13), (mkRat (-2620) 13), (mkRat (-2620) 13), (mkRat 1380 13)], coordinateRow180, coordinateRow125, coordinateRow145], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 12. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow103, coordinateRow146, coordinateRow169, coordinateRow106, coordinateRow122, coordinateRow118, coordinateRow127],
       ![coordinateRow109, coordinateRow164, coordinateRow147, coordinateRow148, coordinateRow181, coordinateRow173, coordinateRow150, coordinateRow125, coordinateRow151], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 12. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow103, coordinateRow146, coordinateRow169, coordinateRow106, coordinateRow142, coordinateRow118, coordinateRow127],
       ![coordinateRow109, coordinateRow164, coordinateRow147, coordinateRow148, coordinateRow181, coordinateRow182, coordinateRow152, coordinateRow125, coordinateRow145], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 12. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow103, coordinateRow146, coordinateRow169, coordinateRow179, coordinateRow142, coordinateRow118, coordinateRow127],
       ![coordinateRow109, coordinateRow164, coordinateRow147, coordinateRow148, coordinateRow129, coordinateRow183, coordinateRow180, coordinateRow125, coordinateRow145], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 9-atom cover, part 12. -/
noncomputable def quadratureSimplex77 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow146, coordinateRow184, coordinateRow159, coordinateRow106, coordinateRow122, coordinateRow118, coordinateRow127],
       ![coordinateRow109, coordinateRow185, coordinateRow161, coordinateRow186, coordinateRow187, coordinateRow149, coordinateRow150, coordinateRow125, coordinateRow151], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 9-atom cover, part 12. -/
noncomputable def quadratureSimplex78 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow146, coordinateRow184, coordinateRow159, coordinateRow106, coordinateRow142, coordinateRow118, coordinateRow127],
       ![coordinateRow109, coordinateRow185, coordinateRow161, coordinateRow186, coordinateRow187, coordinateRow143, coordinateRow152, coordinateRow125, coordinateRow145], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 9-atom cover, part 12. -/
noncomputable def quadratureSimplex79 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow146, coordinateRow184, coordinateRow159, coordinateRow156, coordinateRow122, coordinateRow118, coordinateRow127],
       ![coordinateRow109, coordinateRow185, coordinateRow161, coordinateRow186, ![0, 0, 0, 0, 0, (mkRat (-1800) 13), (mkRat 1800 13), 0, 0], coordinateRow158, coordinateRow157, coordinateRow125, coordinateRow151], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 9-atom cover, part 12. -/
noncomputable def quadratureSimplex80 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow146, coordinateRow184, coordinateRow169, coordinateRow106, coordinateRow122, coordinateRow118, coordinateRow127],
       ![coordinateRow109, coordinateRow185, coordinateRow161, coordinateRow188, coordinateRow181, coordinateRow173, coordinateRow150, coordinateRow125, coordinateRow151], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 9-atom cover, part 12. -/
noncomputable def quadratureSimplex81 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow146, coordinateRow184, coordinateRow169, coordinateRow106, coordinateRow142, coordinateRow118, coordinateRow127],
       ![coordinateRow109, coordinateRow185, coordinateRow161, coordinateRow188, coordinateRow181, coordinateRow182, coordinateRow152, coordinateRow125, coordinateRow145], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 9-atom cover, part 12. -/
noncomputable def quadratureSimplex82 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow146, coordinateRow184, coordinateRow169, coordinateRow179, coordinateRow142, coordinateRow118, coordinateRow127],
       ![coordinateRow109, coordinateRow185, coordinateRow161, coordinateRow188, coordinateRow129, coordinateRow183, coordinateRow180, coordinateRow125, coordinateRow145], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 9-atom cover, part 12. -/
noncomputable def quadratureSimplex83 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow103, coordinateRow163, coordinateRow105, coordinateRow169, coordinateRow189, coordinateRow190, coordinateRow108],
       ![coordinateRow191, coordinateRow164, coordinateRow112, coordinateRow170, coordinateRow114, coordinateRow175, coordinateRow192, ![(mkRat 2800 13), (mkRat (-2800) 13), 0, 0, 0, (mkRat (-2800) 13), (mkRat 2800 13), 0, 0], coordinateRow193], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 9-atom cover, part 12. -/
noncomputable def quadratureSimplex84 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow103, coordinateRow163, coordinateRow105, coordinateRow169, coordinateRow189, coordinateRow174, coordinateRow108],
       ![coordinateRow191, coordinateRow164, coordinateRow112, coordinateRow170, coordinateRow114, coordinateRow175, coordinateRow93, ![(mkRat (-3600) 13), (mkRat 3600 13), 0, 0, 0, (mkRat 3600 13), (mkRat (-3600) 13), 0, 0], coordinateRow176], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 9-atom cover, part 12. -/
noncomputable def quadratureSimplex85 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow103, coordinateRow163, coordinateRow105, coordinateRow169, coordinateRow106, coordinateRow190, coordinateRow108],
       ![coordinateRow191, coordinateRow164, coordinateRow112, coordinateRow170, coordinateRow114, coordinateRow171, coordinateRow172, coordinateRow194, coordinateRow193], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 9-atom cover, part 12. -/
noncomputable def quadratureSimplex86 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow103, coordinateRow163, coordinateRow104, coordinateRow105, coordinateRow106, coordinateRow190, coordinateRow108],
       ![coordinateRow191, coordinateRow164, coordinateRow112, coordinateRow165, coordinateRow166, coordinateRow114, coordinateRow115, coordinateRow194, coordinateRow193], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 87 in the 9-atom cover, part 12. -/
noncomputable def quadratureSimplex87 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow103, coordinateRow104, coordinateRow105, coordinateRow106, coordinateRow190, coordinateRow108],
       ![coordinateRow191, coordinateRow110, coordinateRow111, coordinateRow112, coordinateRow113, coordinateRow114, coordinateRow115, coordinateRow194, coordinateRow193], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 12, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, 300)], [(8, (mkRat 800 3))], [(7, 300)], [(6, (mkRat 1000 3))], [(5, (mkRat 1100 3))], [(4, (mkRat 1400 3))], [(2, 300)], [(11, 500)], [(12, (mkRat 1700 3))]]
/-- At leaf 1 of the 9-atom cover, part 12, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, 300)], [(8, (mkRat 800 3))], [(7, 300)], [(6, (mkRat 1000 3))], [(5, (mkRat 1100 3))], [(10, (mkRat 1400 3))], [(12, 400)], [(2, 300)], [(1, 500)]]
/-- At leaf 2 of the 9-atom cover, part 12, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, 300)], [(8, (mkRat 800 3))], [(7, 300)], [(6, (mkRat 1000 3))], [(5, (mkRat 1100 3))], [(4, (mkRat 1400 3))], [(3, 300)], [(11, (mkRat 1100 3))], [(1, (mkRat 1700 3))]]
/-- At leaf 3 of the 9-atom cover, part 12, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, 300)], [(8, (mkRat 800 3))], [(7, 300)], [(6, (mkRat 1000 3))], [(12, (mkRat 1100 3))], [(10, 300)], [(4, 400)], [(2, 300)], [(1, 500)]]
/-- At leaf 4 of the 9-atom cover, part 12, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, 300)], [(8, (mkRat 800 3))], [(7, 300)], [(11, (mkRat 1000 3))], [(12, (mkRat 800 3))], [(5, 300)], [(4, 400)], [(2, 300)], [(1, 500)]]
/-- At leaf 5 of the 9-atom cover, part 12, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(9, 300)], [(8, (mkRat 800 3))], [(12, 300)], [(11, (mkRat 700 3))], [(6, (mkRat 800 3))], [(5, 300)], [(4, 400)], [(2, 300)], [(1, 500)]]
/-- At leaf 6 of the 9-atom cover, part 12, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(9, 300)], [(0, (mkRat 800 3))], [(12, 200)], [(7, (mkRat 700 3))], [(6, (mkRat 800 3))], [(5, 300)], [(4, 400)], [(2, 300)], [(1, 500)]]
/-- At leaf 7 of the 9-atom cover, part 12, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(5, 300)], [(10, 200)], [(8, 300)], [(11, (mkRat 800 3))], [(9, 300)], [(13, 400)], [(15, (mkRat 800 3))], [(17, (mkRat 11 6))], [(16, (mkRat 1700 3))]]
/-- At leaf 8 of the 9-atom cover, part 12, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(5, 300)], [(10, 200)], [(8, 300)], [(11, (mkRat 800 3))], [(9, 300)], [(13, 400)], [(7, (mkRat 800 3))], [(17, (mkRat 7 3))], [(1, (mkRat 1700 3))]]
/-- At leaf 9 of the 9-atom cover, part 12, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(5, 300)], [(10, 200)], [(8, 300)], [(11, (mkRat 800 3))], [(9, 300)], [(0, 400)], [(16, 300)], [(15, (mkRat 800 3)), (16, (mkRat 800 3))], [(17, (mkRat 11 6))]]
/-- At leaf 10 of the 9-atom cover, part 12, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(2, 300)], [(10, 200)], [(8, 300)], [(11, (mkRat 800 3))], [(9, 300)], [(0, 400)], [(1, 300)], [(14, (mkRat 4 3))], [(17, (mkRat 5 2))]]
/-- At leaf 11 of the 9-atom cover, part 12, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(5, 300)], [(10, 200)], [(8, 300)], [(11, (mkRat 800 3))], [(9, 300)], [(12, 400)], [(15, 300)], [(17, (mkRat 11 6))], [(16, (mkRat 1700 3))]]
/-- At leaf 12 of the 9-atom cover, part 12, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(5, 300)], [(10, 200)], [(8, 300)], [(11, (mkRat 800 3))], [(9, 300)], [(12, 400)], [(7, 300)], [(17, (mkRat 5 2))], [(14, (mkRat 17 6))]]
/-- At leaf 13 of the 9-atom cover, part 12, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(5, 300)], [(10, 200)], [(8, 300)], [(11, (mkRat 800 3))], [(9, 300)], [(0, 400)], [(15, 300), (16, 300)], [(16, (mkRat 800 3))], [(17, (mkRat 11 6))]]
/-- At leaf 14 of the 9-atom cover, part 12, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(2, 300)], [(10, 200)], [(8, 300)], [(11, (mkRat 800 3))], [(9, 300)], [(0, 400)], [(1, 300)], [(14, (mkRat 4 3))], [(17, (mkRat 5 2))]]
/-- At leaf 15 of the 9-atom cover, part 12, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(5, 300)], [(10, 200)], [(3, 300)], [(11, (mkRat 800 3))], [(9, 300)], [(12, 400)], [(7, 300)], [(16, (mkRat 5 2))], [(14, (mkRat 11 3))]]
/-- At leaf 16 of the 9-atom cover, part 12, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(2, 300)], [(10, 200)], [(3, 300)], [(11, (mkRat 800 3))], [(9, 300)], [(12, 400)], [(7, 300)], [(16, (mkRat 8 3))], [(15, (mkRat 2200 3))]]
/-- At leaf 17 of the 9-atom cover, part 12, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(2, 300)], [(10, 200)], [(3, 300)], [(11, (mkRat 800 3))], [(9, 300)], [(0, 400)], [(1, 300)], [(14, (mkRat 8 3))], [(15, 500)]]
/-- At leaf 18 of the 9-atom cover, part 12, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(5, 300)], [(10, 200)], [(8, 300)], [(11, (mkRat 800 3))], [(15, 300)], [(13, (mkRat 1100 3))], [(12, (mkRat 800 3))], [(14, (mkRat 11 6))], [(0, (mkRat 1700 3))]]
/-- At leaf 19 of the 9-atom cover, part 12, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(5, 300)], [(10, 200)], [(8, 300)], [(16, (mkRat 800 3))], [(15, (mkRat 1000 3))], [(9, (mkRat 1100 3))], [(12, (mkRat 800 3))], [(14, (mkRat 11 6))], [(0, (mkRat 1700 3))]]
/-- At leaf 20 of the 9-atom cover, part 12, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(5, 300)], [(4, 200)], [(8, 300)], [(11, (mkRat 1000 3))], [(16, (mkRat 800 3))], [(9, (mkRat 1100 3))], [(12, (mkRat 800 3))], [(14, (mkRat 11 6))], [(0, (mkRat 1700 3))]]
/-- At leaf 21 of the 9-atom cover, part 12, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(5, 300)], [(10, 200)], [(8, 300)], [(11, (mkRat 800 3))], [(15, 300)], [(13, (mkRat 1100 3))], [(7, (mkRat 800 3))], [(14, (mkRat 7 3))], [(1, (mkRat 1700 3))]]
/-- At leaf 22 of the 9-atom cover, part 12, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(5, 300)], [(10, 200)], [(8, 300)], [(16, (mkRat 800 3))], [(15, (mkRat 1000 3))], [(9, (mkRat 1100 3))], [(7, (mkRat 800 3))], [(14, (mkRat 7 3))], [(1, (mkRat 1700 3))]]
/-- At leaf 23 of the 9-atom cover, part 12, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(5, 300)], [(4, 200)], [(8, 300)], [(11, (mkRat 1000 3))], [(16, (mkRat 800 3))], [(9, (mkRat 1100 3))], [(7, (mkRat 800 3))], [(14, (mkRat 7 3))], [(1, (mkRat 1700 3))]]
/-- At leaf 24 of the 9-atom cover, part 12, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(5, 300)], [(10, 200)], [(8, 300)], [(11, (mkRat 800 3))], [(13, 300)], [(12, 400)], [(14, 300)], [(16, (mkRat 11 6))], [(0, (mkRat 1700 3))]]
/-- At leaf 25 of the 9-atom cover, part 12, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(5, 300)], [(10, 200)], [(8, 300)], [(11, (mkRat 800 3))], [(13, 300)], [(12, 400)], [(7, 300)], [(16, (mkRat 5 2))], [(15, (mkRat 17 6))]]
/-- At leaf 26 of the 9-atom cover, part 12, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(5, 300)], [(10, 200)], [(3, 300)], [(11, (mkRat 800 3))], [(13, 300)], [(16, 2)], [(17, (mkRat 19 6))], [(7, 300)], [(0, (mkRat 2200 3))]]
/-- At leaf 27 of the 9-atom cover, part 12, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(5, 300)], [(10, 200)], [(3, 300)], [(11, (mkRat 800 3))], [(13, 300)], [(12, 400)], [(7, 300)], [(17, (mkRat 5 2))], [(15, (mkRat 11 3))]]
/-- At leaf 28 of the 9-atom cover, part 12, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(2, 300)], [(10, 200)], [(3, 300)], [(11, (mkRat 800 3))], [(13, 300)], [(12, (mkRat 1900 3))], [(7, 300)], [(16, (mkRat 8 3))], [(0, (mkRat 2200 3))]]
/-- At leaf 29 of the 9-atom cover, part 12, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(5, 300)], [(10, 200)], [(8, 300)], [(11, (mkRat 800 3))], [(15, 300)], [(16, (mkRat 1100 3))], [(12, (mkRat 1400 3))], [(7, (mkRat 1100 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 30 of the 9-atom cover, part 12, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(5, 300)], [(10, 200)], [(8, 300)], [(11, (mkRat 800 3))], [(13, 300)], [(16, 400)], [(14, (mkRat 1400 3))], [(7, (mkRat 1100 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 31 of the 9-atom cover, part 12, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(5, 300)], [(10, 200)], [(8, 300)], [(16, (mkRat 800 3))], [(15, (mkRat 1000 3))], [(13, (mkRat 1100 3))], [(12, (mkRat 1400 3))], [(7, (mkRat 1100 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 32 of the 9-atom cover, part 12, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(5, 300)], [(4, 200)], [(8, 300)], [(11, (mkRat 1000 3))], [(16, (mkRat 800 3))], [(13, (mkRat 1100 3))], [(12, (mkRat 1400 3))], [(7, (mkRat 1100 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 33 of the 9-atom cover, part 12, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(5, 300)], [(6, 200)], [(8, 300)], [(16, (mkRat 800 3))], [(15, (mkRat 1000 3))], [(13, (mkRat 1100 3))], [(9, (mkRat 1400 3))], [(7, (mkRat 1100 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 34 of the 9-atom cover, part 12, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(5, 300)], [(4, 200)], [(8, 300)], [(11, (mkRat 1000 3))], [(16, (mkRat 800 3))], [(13, (mkRat 1100 3))], [(9, (mkRat 1400 3))], [(7, (mkRat 1100 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 35 of the 9-atom cover, part 12, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(5, 300)], [(6, 200)], [(8, 300)], [(11, (mkRat 800 3))], [(13, 300)], [(9, 400)], [(16, 300)], [(14, (mkRat 11 6))], [(0, (mkRat 1700 3))]]
/-- At leaf 36 of the 9-atom cover, part 12, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(5, 300)], [(6, 200)], [(8, 300)], [(11, (mkRat 800 3))], [(13, 300)], [(17, 400)], [(16, (mkRat 1400 3))], [(7, (mkRat 1100 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 37 of the 9-atom cover, part 12, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(5, 300)], [(6, 200)], [(8, 300)], [(11, (mkRat 800 3))], [(15, 300)], [(17, (mkRat 1100 3))], [(9, (mkRat 1400 3))], [(7, (mkRat 1100 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 38 of the 9-atom cover, part 12, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(5, 300)], [(6, 200)], [(3, 300)], [(11, (mkRat 800 3))], [(13, 300)], [(17, 2)], [(15, (mkRat 19 6))], [(7, 300)], [(0, (mkRat 2200 3))]]
/-- At leaf 39 of the 9-atom cover, part 12, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(5, 300)], [(6, 200)], [(3, 300)], [(11, (mkRat 800 3))], [(16, (mkRat 3 2))], [(17, (mkRat 8 3))], [(9, (mkRat 1900 3))], [(7, 300)], [(0, (mkRat 2200 3))]]
/-- At leaf 40 of the 9-atom cover, part 12, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(2, 300)], [(6, 200)], [(3, 300)], [(11, (mkRat 800 3))], [(13, (mkRat 1600 3))], [(9, (mkRat 1900 3))], [(7, 300)], [(16, (mkRat 8 3))], [(0, (mkRat 2200 3))]]
/-- At leaf 41 of the 9-atom cover, part 12, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(5, 300)], [(6, 200)], [(8, 300)], [(11, (mkRat 800 3))], [(13, 300)], [(9, 400)], [(7, 300)], [(14, (mkRat 5 2))], [(16, (mkRat 17 6))]]
/-- At leaf 42 of the 9-atom cover, part 12, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(5, 300)], [(6, 200)], [(3, 300)], [(11, (mkRat 800 3))], [(13, 300)], [(9, 400)], [(7, 300)], [(15, (mkRat 5 2))], [(16, (mkRat 11 3))]]
/-- At leaf 43 of the 9-atom cover, part 12, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3400 13))], [(3, (mkRat 1400 13))], [(1, (mkRat 1600 13))], [(16, 1)], [(17, (mkRat 19 13))]]
/-- At leaf 44 of the 9-atom cover, part 12, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3400 13))], [(3, (mkRat 1400 13))], [(14, (mkRat 1600 13))], [(15, 1)], [(17, (mkRat 15 13))]]
/-- At leaf 45 of the 9-atom cover, part 12, these witnesses imply membership in simplex 46 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 46 ![[(0, (mkRat 1600 13))], [(8, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3400 13))], [(3, (mkRat 1400 13))], [(1, (mkRat 1600 13))], [(16, (mkRat 14 13))], [(4, (mkRat 3800 13))]]
/-- At leaf 46 of the 9-atom cover, part 12, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3400 13))], [(16, (mkRat 1400 13))], [(14, (mkRat 1600 13))], [(15, (mkRat 9 13))], [(4, (mkRat 3000 13))]]
/-- At leaf 47 of the 9-atom cover, part 12, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(13, (mkRat 1700 13))], [(14, (mkRat 1600 13)), (16, (mkRat 800 13))], [(17, (mkRat 9 13))], [(4, (mkRat 3000 13))], [(16, (mkRat 2200 13))]]
/-- At leaf 48 of the 9-atom cover, part 12, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(13, (mkRat 1700 13))], [(6, (mkRat 1600 13))], [(17, (mkRat 21 13))], [(4, (mkRat 3000 13))], [(3, (mkRat 4400 13))]]
/-- At leaf 49 of the 9-atom cover, part 12, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(15, (mkRat 3400 13))], [(6, (mkRat 1400 13))], [(4, 200)], [(17, (mkRat 9 13))], [(1, (mkRat 2200 13))]]
/-- At leaf 50 of the 9-atom cover, part 12, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(15, (mkRat 3400 13))], [(6, (mkRat 1400 13))], [(16, 1)], [(17, (mkRat 15 13))], [(14, (mkRat 4400 13))]]
/-- At leaf 51 of the 9-atom cover, part 12, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(15, (mkRat 3400 13))], [(17, (mkRat 1400 13))], [(16, (mkRat 9 13))], [(4, (mkRat 3000 13))], [(14, (mkRat 4400 13))]]
/-- At leaf 52 of the 9-atom cover, part 12, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(13, (mkRat 1700 13))], [(17, (mkRat 800 13))], [(18, (mkRat 9 13))], [(4, (mkRat 3000 13))], [(14, (mkRat 4400 13)), (17, (mkRat 2200 13))]]
/-- At leaf 53 of the 9-atom cover, part 12, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(13, (mkRat 1700 13))], [(6, (mkRat 1600 13))], [(18, (mkRat 21 13))], [(4, (mkRat 3000 13))], [(3, (mkRat 4400 13))]]
/-- At leaf 54 of the 9-atom cover, part 12, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1200 13))], [(7, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(15, (mkRat 1600 13))], [(6, (mkRat 1400 13))], [(4, 200)], [(16, (mkRat 9 13))], [(1, (mkRat 2200 13))]]
/-- At leaf 55 of the 9-atom cover, part 12, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1200 13))], [(7, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(15, (mkRat 1600 13))], [(6, (mkRat 1400 13))], [(17, 1)], [(16, (mkRat 15 13))], [(2, (mkRat 4400 13))]]
/-- At leaf 56 of the 9-atom cover, part 12, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1200 13))], [(7, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(15, (mkRat 1600 13))], [(13, (mkRat 1400 13))], [(17, (mkRat 9 13))], [(4, (mkRat 3000 13))], [(2, (mkRat 4400 13))]]
/-- At leaf 57 of the 9-atom cover, part 12, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(13, (mkRat 2000 13))], [(14, (mkRat 1600 13))], [(15, (mkRat 9 13))], [(4, (mkRat 3000 13))], [(2, (mkRat 4400 13))]]
/-- At leaf 58 of the 9-atom cover, part 12, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1200 13))], [(17, (mkRat 1400 13))], [(11, (mkRat 2000 13))], [(16, (mkRat 1800 13))], [(14, (mkRat 1600 13))], [(15, (mkRat 9 13))], [(4, (mkRat 3000 13))], [(2, (mkRat 4400 13))]]
/-- At leaf 59 of the 9-atom cover, part 12, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(9, (mkRat 1600 13))], [(5, (mkRat 1200 13))], [(11, (mkRat 2000 13))], [(17, (mkRat 1600 13))], [(12, (mkRat 1800 13))], [(14, (mkRat 1600 13))], [(15, (mkRat 9 13))], [(4, (mkRat 3000 13))], [(2, (mkRat 4400 13))]]
/-- At leaf 60 of the 9-atom cover, part 12, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(13, (mkRat 2000 13))], [(6, (mkRat 1600 13))], [(15, (mkRat 21 13))], [(4, (mkRat 3000 13))], [(3, (mkRat 4400 13))]]
/-- At leaf 61 of the 9-atom cover, part 12, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1200 13))], [(17, (mkRat 1400 13))], [(11, (mkRat 2000 13))], [(16, (mkRat 1800 13))], [(6, (mkRat 1600 13))], [(15, (mkRat 21 13))], [(4, (mkRat 3000 13))], [(3, (mkRat 4400 13))]]
/-- At leaf 62 of the 9-atom cover, part 12, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(9, (mkRat 1600 13))], [(5, (mkRat 1200 13))], [(11, (mkRat 2000 13))], [(17, (mkRat 1600 13))], [(12, (mkRat 1800 13))], [(6, (mkRat 1600 13))], [(15, (mkRat 21 13))], [(4, (mkRat 3000 13))], [(3, (mkRat 4400 13))]]
/-- At leaf 63 of the 9-atom cover, part 12, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1200 13))], [(7, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(16, (mkRat 1600 13))], [(13, (mkRat 2000 13))], [(6, (mkRat 1800 13))], [(4, (mkRat 3000 13))], [(2, (mkRat 4400 13))]]
/-- At leaf 64 of the 9-atom cover, part 12, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1200 13))], [(7, (mkRat 1400 13))], [(15, (mkRat 1600 13))], [(16, (mkRat 2000 13))], [(14, (mkRat 2000 13))], [(6, (mkRat 1800 13))], [(4, (mkRat 3000 13))], [(2, (mkRat 4400 13))]]
/-- At leaf 65 of the 9-atom cover, part 12, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1200 13))], [(16, (mkRat 1400 13))], [(11, (mkRat 2000 13))], [(15, (mkRat 1800 13))], [(14, (mkRat 2000 13))], [(6, (mkRat 1800 13))], [(4, (mkRat 3000 13))], [(2, (mkRat 4400 13))]]
/-- At leaf 66 of the 9-atom cover, part 12, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(9, (mkRat 1600 13))], [(5, (mkRat 1200 13))], [(11, (mkRat 2000 13))], [(16, (mkRat 1600 13))], [(7, (mkRat 1800 13))], [(14, (mkRat 2000 13))], [(6, (mkRat 1800 13))], [(4, (mkRat 3000 13))], [(2, (mkRat 4400 13))]]
/-- At leaf 67 of the 9-atom cover, part 12, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(9, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(11, (mkRat 1600 13))], [(12, (mkRat 3200 13))], [(16, (mkRat 3400 13))], [(3, (mkRat 1400 13))], [(1, (mkRat 1600 13))], [(15, 1)], [(14, (mkRat 19 13))]]
/-- At leaf 68 of the 9-atom cover, part 12, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(9, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(3, (mkRat 1400 13))], [(16, (mkRat 1400 13))], [(17, (mkRat 8 13))], [(15, 1)], [(14, (mkRat 19 13))]]
/-- At leaf 69 of the 9-atom cover, part 12, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(9, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(3, (mkRat 1400 13))], [(1, (mkRat 1400 13))], [(15, 1)], [(17, (mkRat 18 13))], [(7, (mkRat 3800 13))]]
/-- At leaf 70 of the 9-atom cover, part 12, these witnesses imply membership in simplex 45 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 45 ![[(0, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(11, (mkRat 1600 13))], [(12, (mkRat 3200 13))], [(17, (mkRat 3400 13))], [(3, (mkRat 1400 13))], [(1, (mkRat 1600 13))], [(15, (mkRat 14 13))], [(4, (mkRat 3800 13))]]
/-- At leaf 71 of the 9-atom cover, part 12, these witnesses imply membership in simplex 44 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 44 ![[(0, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(3, (mkRat 1400 13))], [(17, (mkRat 1400 13))], [(16, (mkRat 8 13))], [(15, (mkRat 14 13))], [(4, (mkRat 3800 13))]]
/-- At leaf 72 of the 9-atom cover, part 12, these witnesses imply membership in simplex 42 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 42 ![[(0, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(3, (mkRat 1400 13))], [(1, (mkRat 1400 13))], [(16, 1)], [(17, (mkRat 2800 13))], [(4, (mkRat 3800 13))]]
/-- At leaf 73 of the 9-atom cover, part 12, these witnesses imply membership in simplex 43 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 43 ![[(0, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(3, (mkRat 1400 13))], [(1, (mkRat 1400 13))], [(15, 1)], [(17, (mkRat 3600 13))], [(7, (mkRat 3800 13))]]
/-- At leaf 74 of the 9-atom cover, part 12, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(9, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(11, (mkRat 1600 13))], [(12, (mkRat 3200 13))], [(17, (mkRat 3400 13))], [(3, (mkRat 1400 13))], [(15, (mkRat 1600 13))], [(16, 1)], [(14, (mkRat 15 13))]]
/-- At leaf 75 of the 9-atom cover, part 12, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(9, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(3, (mkRat 1400 13))], [(17, (mkRat 1400 13))], [(7, (mkRat 1600 13))], [(16, 1)], [(14, (mkRat 15 13))]]
/-- At leaf 76 of the 9-atom cover, part 12, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(9, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(11, (mkRat 1600 13))], [(12, (mkRat 3200 13))], [(17, (mkRat 3400 13))], [(13, (mkRat 1400 13))], [(15, (mkRat 1600 13))], [(16, (mkRat 9 13))], [(4, (mkRat 3000 13))]]
/-- At leaf 77 of the 9-atom cover, part 12, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf77 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(9, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(13, (mkRat 1400 13))], [(17, (mkRat 1400 13))], [(7, (mkRat 1600 13))], [(16, (mkRat 9 13))], [(4, (mkRat 3000 13))]]
/-- At leaf 78 of the 9-atom cover, part 12, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf78 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(9, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(11, (mkRat 1600 13))], [(12, (mkRat 3200 13))], [(7, (mkRat 3400 13))], [(6, (mkRat 1400 13))], [(4, 200)], [(16, (mkRat 9 13))], [(1, (mkRat 2200 13))]]
/-- At leaf 79 of the 9-atom cover, part 12, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf79 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(9, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(11, (mkRat 1600 13))], [(12, (mkRat 3200 13))], [(7, (mkRat 3400 13))], [(6, (mkRat 1400 13))], [(17, 1)], [(16, (mkRat 15 13))], [(15, (mkRat 4400 13))]]
/-- At leaf 80 of the 9-atom cover, part 12, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf80 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(9, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(11, (mkRat 1600 13))], [(12, (mkRat 3200 13))], [(7, (mkRat 3400 13))], [(13, (mkRat 1400 13)), (15, (mkRat 2800 13))], [(17, (mkRat 9 13))], [(4, (mkRat 3000 13))], [(15, (mkRat 4400 13))]]
/-- At leaf 81 of the 9-atom cover, part 12, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf81 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(9, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(11, (mkRat 1600 13))], [(12, (mkRat 3200 13))], [(7, (mkRat 3400 13))], [(6, (mkRat 1400 13))], [(4, 200)], [(16, (mkRat 9 13))], [(1, (mkRat 2200 13))]]
/-- At leaf 82 of the 9-atom cover, part 12, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf82 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(9, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(11, (mkRat 1600 13))], [(12, (mkRat 3200 13))], [(7, (mkRat 3400 13))], [(6, (mkRat 1400 13))], [(17, 1)], [(16, (mkRat 15 13))], [(3, (mkRat 4400 39)), (13, (mkRat 4400 39)), (17, (mkRat 22 39))]]
/-- At leaf 83 of the 9-atom cover, part 12, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf83 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(9, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(11, (mkRat 1600 13))], [(12, (mkRat 3200 13))], [(7, (mkRat 3400 13))], [(15, (mkRat 1400 13))], [(17, (mkRat 9 13))], [(4, (mkRat 3000 13))], [(13, (mkRat 2200 13)), (15, (mkRat 2200 13))]]
/-- At leaf 84 of the 9-atom cover, part 12, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf84 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(9, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(11, (mkRat 1600 13))], [(12, (mkRat 3200 13))], [(17, (mkRat 1700 13))], [(15, (mkRat 800 13))], [(16, (mkRat 9 13))], [(4, (mkRat 3000 13))], [(13, (mkRat 2200 13))]]
/-- At leaf 85 of the 9-atom cover, part 12, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf85 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(9, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 1600 13))], [(17, (mkRat 700 13))], [(7, (mkRat 1600 13))], [(16, (mkRat 9 13))], [(4, (mkRat 3000 13))], [(13, (mkRat 2200 13))]]
/-- At leaf 86 of the 9-atom cover, part 12, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf86 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(9, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(11, (mkRat 1600 13))], [(12, (mkRat 3200 13))], [(17, (mkRat 1700 13))], [(6, (mkRat 1600 13))], [(16, (mkRat 21 13))], [(4, (mkRat 3000 13))], [(3, (mkRat 4400 13))]]
/-- At leaf 87 of the 9-atom cover, part 12, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf87 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(9, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 1600 13))], [(17, (mkRat 700 13))], [(18, (mkRat 8 13))], [(16, (mkRat 21 13))], [(4, (mkRat 3000 13))], [(3, (mkRat 4400 13))]]
/-- At leaf 88 of the 9-atom cover, part 12, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf88 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(9, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 1600 13))], [(6, (mkRat 1400 13))], [(18, (mkRat 20 13))], [(7, (mkRat 4200 13))], [(4, (mkRat 3000 13))], [(3, (mkRat 4400 13))]]
/-- At leaf 89 of the 9-atom cover, part 12, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf89 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(9, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(15, (mkRat 1600 13))], [(14, (mkRat 2000 13))], [(12, (mkRat 1400 13))], [(7, (mkRat 1600 13))], [(16, (mkRat 9 13))], [(4, (mkRat 3000 13))], [(2, (mkRat 4400 13))]]
/-- At leaf 90 of the 9-atom cover, part 12, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf90 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(9, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(15, (mkRat 1600 13))], [(14, (mkRat 2000 13))], [(12, (mkRat 1400 13))], [(17, (mkRat 8 13))], [(16, (mkRat 21 13))], [(4, (mkRat 3000 13))], [(3, (mkRat 4400 13))]]
/-- At leaf 91 of the 9-atom cover, part 12, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf91 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(9, (mkRat 1600 13))], [(10, (mkRat 1200 13))], [(15, (mkRat 1600 13))], [(14, (mkRat 2000 13))], [(6, (mkRat 1400 13))], [(17, (mkRat 20 13))], [(7, (mkRat 4200 13))], [(4, (mkRat 3000 13))], [(3, (mkRat 4400 13))]]
/-- At leaf 92 of the 9-atom cover, part 12, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf92 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(9, (mkRat 1600 13))], [(5, (mkRat 1200 13))], [(11, (mkRat 2000 13))], [(15, (mkRat 1600 13))], [(12, (mkRat 1400 13))], [(7, (mkRat 1600 13))], [(16, (mkRat 9 13))], [(4, (mkRat 3000 13))], [(2, (mkRat 4400 13))]]
/-- At leaf 93 of the 9-atom cover, part 12, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf93 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(9, (mkRat 1600 13))], [(5, (mkRat 1200 13))], [(11, (mkRat 2000 13))], [(15, (mkRat 1600 13))], [(12, (mkRat 1400 13))], [(17, (mkRat 8 13))], [(16, (mkRat 21 13))], [(4, (mkRat 3000 13))], [(3, (mkRat 4400 13))]]
/-- At leaf 94 of the 9-atom cover, part 12, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf94 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(9, (mkRat 1600 13))], [(5, (mkRat 1200 13))], [(11, (mkRat 2000 13))], [(15, (mkRat 1600 13))], [(6, (mkRat 1400 13))], [(17, (mkRat 20 13))], [(7, (mkRat 4200 13))], [(4, (mkRat 3000 13))], [(3, (mkRat 4400 13))]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 9-atom cover, part 12. -/
noncomputable def simplexGroup01 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 49 in the 9-atom cover, part 12. -/
noncomputable def certificate49 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 49, [.subset 112, .gapLower 0, .subset 145, .subset 143, .gapLower 1, .gapLower 2, .gapLower 4, .gapLower 5, .subset 55, .subset 257],
    (simplexGroup01),
    .split ![1, 1, 0, 1, -1, 0, 0, 0, 0]
      (.split ![0, -1, -1, -1, 1, 0, 0, 0, 0]
        (.split ![1, 0, 1, 1, -1, 0, 0, 0, 0]
          (coverLeaf0)
          (coverLeaf1))
        (coverLeaf2))
      (.split ![1, 1, 1, 0, 0, -1, 0, 0, 0]
        (.split ![1, 1, 1, 0, -1, 0, 0, 0, 0]
          (coverLeaf3)
          (coverLeaf4))
        (.split ![1, 1, 1, 0, 0, 0, -1, 0, 0]
          (coverLeaf5)
          (coverLeaf6)))⟩
/-- The list of simplices charged together as group 2 of the 9-atom cover, part 12. -/
noncomputable def simplexGroup02 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15, quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20, quadratureSimplex21, quadratureSimplex22]
/-- The list of simplices charged together as group 3 of the 9-atom cover, part 12. -/
noncomputable def simplexGroup03 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27, quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31, quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36, quadratureSimplex37, quadratureSimplex38]
/-- The list of simplices charged together as group 4 of the 9-atom cover, part 12. -/
noncomputable def simplexGroup04 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex39, quadratureSimplex40]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 50 in the 9-atom cover, part 12. -/
noncomputable def certificate50 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 50, [.gapLower 0, .subset 152, .subset 79, .subset 112, .subset 143, .subset 257, .subset 55, .subset 57, .gapLower 5, .gapLower 1, .subset 147, .gapLower 4],
    (simplexGroup02 ++
      simplexGroup03 ++
      simplexGroup04),
    .split ![0, -1, 0, 0, 0, -1, 0, 1, 0]
      (.split coordinateRow90
        (.split coordinateRow91
          (.split coordinateRow92
            (.split ![1, 0, 0, 1, 0, -1, 0, 0, 0]
              (.split ![-131, 69, 69, -331, -131, 269, 69, -131, 69]
                (coverLeaf7)
                (coverLeaf8))
              (.split coordinateRow93
                (coverLeaf9)
                (coverLeaf10)))
            (.split coordinateRow94
              (.split ![-131, 69, 69, 69, -131, -531, 69, 269, 69]
                (coverLeaf11)
                (coverLeaf12))
              (.split coordinateRow93
                (coverLeaf13)
                (coverLeaf14))))
          (.split coordinateRow94
            (.split coordinateRow93
              (coverLeaf15)
              (coverLeaf16))
            (coverLeaf17)))
        (.split ![-131, 269, 69, -131, -131, 69, 69, -131, 69]
          (.split coordinateRow95
            (coverLeaf18)
            (.split coordinateRow96
              (coverLeaf19)
              (coverLeaf20)))
          (.split coordinateRow95
            (coverLeaf21)
            (.split coordinateRow96
              (coverLeaf22)
              (coverLeaf23)))))
      (.split ![0, 0, -1, 0, 0, -1, 0, 1, 0]
        (.split coordinateRow90
          (.split coordinateRow91
            (.split coordinateRow97
              (coverLeaf24)
              (coverLeaf25))
            (.split coordinateRow93
              (.split coordinateRow98
                (coverLeaf26)
                (coverLeaf27))
              (coverLeaf28)))
          (.split coordinateRow95
            (.split coordinateRow92
              (coverLeaf29)
              (coverLeaf30))
            (.split coordinateRow96
              (coverLeaf31)
              (coverLeaf32))))
        (.split coordinateRow97
          (.split coordinateRow92
            (.split coordinateRow99
              (coverLeaf33)
              (coverLeaf34))
            (.split coordinateRow90
              (coverLeaf35)
              (.split coordinateRow95
                (coverLeaf36)
                (coverLeaf37))))
          (.split coordinateRow98
            (.split coordinateRow93
              (.split ![269, 69, -131, 69, -131, -331, 69, 69, 69]
                (coverLeaf38)
                (coverLeaf39))
              (coverLeaf40))
            (.split coordinateRow91
              (coverLeaf41)
              (coverLeaf42)))))⟩
/-- The list of simplices charged together as group 5 of the 9-atom cover, part 12. -/
noncomputable def simplexGroup05 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex41, quadratureSimplex42, quadratureSimplex43, quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47, quadratureSimplex48, quadratureSimplex49, quadratureSimplex50, quadratureSimplex51, quadratureSimplex52, quadratureSimplex53, quadratureSimplex54, quadratureSimplex55, quadratureSimplex56]
/-- The list of simplices charged together as group 6 of the 9-atom cover, part 12. -/
noncomputable def simplexGroup06 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex57, quadratureSimplex58, quadratureSimplex59, quadratureSimplex60, quadratureSimplex61, quadratureSimplex62, quadratureSimplex63, quadratureSimplex64, quadratureSimplex65, quadratureSimplex66, quadratureSimplex67, quadratureSimplex68, quadratureSimplex69, quadratureSimplex70, quadratureSimplex71, quadratureSimplex72]
/-- The list of simplices charged together as group 7 of the 9-atom cover, part 12. -/
noncomputable def simplexGroup07 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex73, quadratureSimplex74, quadratureSimplex75, quadratureSimplex76, quadratureSimplex77, quadratureSimplex78, quadratureSimplex79, quadratureSimplex80, quadratureSimplex81, quadratureSimplex82, quadratureSimplex83, quadratureSimplex84, quadratureSimplex85, quadratureSimplex86, quadratureSimplex87]
/-- Affine form for split 1 of table row 51 in the 9-atom cover, part 12, with opposite signs on the two branches. -/
noncomputable def certificate51Cut01 : CubeRootCellForm 8 :=
  ![0, 0, 1, 0, 0, 1, 0, -1, 0]
/-- Affine cut subtree 2 assigning points of row 51 to simplices in the 9-atom cover, part 12. -/
noncomputable def certificate51Cover02 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow195
        (.split coordinateRow196
          (.split coordinateRow197
            (.split coordinateRow93
              (.split coordinateRow198
                (coverLeaf43)
                (coverLeaf44))
              (coverLeaf45))
            (.split coordinateRow199
              (coverLeaf46)
              (.split coordinateRow200
                (coverLeaf47)
                (coverLeaf48))))
          (.split coordinateRow201
            (.split coordinateRow202
              (.split coordinateRow203
                (coverLeaf49)
                (coverLeaf50))
              (.split coordinateRow204
                (coverLeaf51)
                (.split coordinateRow200
                  (coverLeaf52)
                  (coverLeaf53))))
            (.split ![-69, 331, -469, -69, 131, 131, 131, -69, -69]
              (coverLeaf54)
              (.split ![131, 131, -469, -69, 131, 131, 131, -69, -69]
                (coverLeaf55)
                (coverLeaf56)))))
        (.split coordinateRow201
          (.split coordinateRow205
            (.split coordinateRow96
              (coverLeaf57)
              (.split coordinateRow99
                (coverLeaf58)
                (coverLeaf59)))
            (.split coordinateRow96
              (coverLeaf60)
              (.split coordinateRow99
                (coverLeaf61)
                (coverLeaf62))))
          (.split ![0, 0, 0, -1, 1, 0, 1, -1, 0]
            (.split ![0, 0, -1, 0, 1, 0, 1, -1, 0]
              (coverLeaf63)
              (coverLeaf64))
            (.split coordinateRow99
              (coverLeaf65)
              (coverLeaf66))))
/-- Affine cut subtree 3 assigning points of row 51 to simplices in the 9-atom cover, part 12. -/
noncomputable def certificate51Cover03 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow199
        (.split coordinateRow198
          (.split coordinateRow93
            (.split coordinateRow206
              (coverLeaf67)
              (.split coordinateRow192
                (coverLeaf68)
                (coverLeaf69)))
            (.split coordinateRow192
              (.split coordinateRow206
                (coverLeaf70)
                (coverLeaf71))
              (.split ![-1, 1, 0, 0, 0, 1, -1, 0, 0]
                (coverLeaf72)
                (coverLeaf73))))
          (.split coordinateRow196
            (.split coordinateRow197
              (.split coordinateRow206
                (coverLeaf74)
                (coverLeaf75))
              (.split coordinateRow206
                (coverLeaf76)
                (coverLeaf77)))
            (.split coordinateRow203
              (coverLeaf78)
              (.split coordinateRow202
                (coverLeaf79)
                (coverLeaf80)))))
        (.split coordinateRow195
          (.split coordinateRow204
            (.split coordinateRow203
              (coverLeaf81)
              (.split coordinateRow202
                (coverLeaf82)
                (coverLeaf83)))
            (.split coordinateRow200
              (.split coordinateRow207
                (coverLeaf84)
                (coverLeaf85))
              (.split coordinateRow207
                (coverLeaf86)
                (.split ![-131, -131, 69, 69, 169, 69, -131, -131, 69]
                  (coverLeaf87)
                  (coverLeaf88)))))
          (.split coordinateRow96
            (.split coordinateRow205
              (coverLeaf89)
              (.split coordinateRow208
                (coverLeaf90)
                (coverLeaf91)))
            (.split coordinateRow205
              (coverLeaf92)
              (.split coordinateRow208
                (coverLeaf93)
                (coverLeaf94)))))
/-- Affine cut subtree 1 assigning points of row 51 to simplices in the 9-atom cover, part 12. -/
noncomputable def certificate51Cover01 : CubeRootPolytopeCutTree 8 := .split certificate51Cut01 certificate51Cover02 certificate51Cover03
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 51 in the 9-atom cover, part 12. -/
noncomputable def certificate51 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 51, [.subset 79, .subset 112, .gapLower 1, .subset 161, .gapLower 0, .subset 143, .subset 99, .gapLower 5, .subset 55, .subset 257, .subset 147, .gapLower 2],
    (simplexGroup05 ++
      simplexGroup06 ++
      simplexGroup07),
    certificate51Cover01⟩

end LeanGoldbach.CubeRootNinePolytopePart12
