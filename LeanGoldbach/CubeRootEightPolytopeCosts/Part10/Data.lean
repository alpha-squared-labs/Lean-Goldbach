/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part10.Data01

namespace LeanGoldbach.CubeRootEightPolytopePart10

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 8-atom cover, part 10. -/
def quadratureSimplex65 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow59, coordinateRow96, coordinateRow60, coordinateRow61, coordinateRow127, coordinateRow90],
       ![coordinateRow62, coordinateRow133, coordinateRow95, coordinateRow106, coordinateRow107, coordinateRow69, coordinateRow129, coordinateRow131], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 8-atom cover, part 10. -/
def quadratureSimplex66 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow58, coordinateRow96, coordinateRow60, coordinateRow61, coordinateRow139],
       ![coordinateRow140, coordinateRow63, coordinateRow110, coordinateRow141, coordinateRow111, coordinateRow112, coordinateRow142, coordinateRow143], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 8-atom cover, part 10. -/
def quadratureSimplex67 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow58, coordinateRow96, coordinateRow60, coordinateRow144, coordinateRow139],
       ![coordinateRow140, coordinateRow63, coordinateRow110, coordinateRow141, coordinateRow111, ![(mkRat (-2152) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13)], coordinateRow145, coordinateRow146], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 8-atom cover, part 10. -/
def quadratureSimplex68 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow58, coordinateRow96, coordinateRow97, coordinateRow61, coordinateRow139],
       ![coordinateRow140, coordinateRow63, coordinateRow110, coordinateRow141, coordinateRow99, coordinateRow113, coordinateRow147, coordinateRow143], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 8-atom cover, part 10. -/
def quadratureSimplex69 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow58, coordinateRow96, coordinateRow97, coordinateRow148, coordinateRow139],
       ![coordinateRow140, coordinateRow63, coordinateRow110, coordinateRow141, coordinateRow99, ![(mkRat (-1883) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13)], coordinateRow149, coordinateRow150], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 8-atom cover, part 10. -/
def quadratureSimplex70 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow58, coordinateRow96, coordinateRow151, coordinateRow144, coordinateRow139],
       ![coordinateRow140, coordinateRow63, coordinateRow110, coordinateRow141, coordinateRow152, ![(mkRat 2959 13), (mkRat 759 13), (mkRat 759 13), (mkRat (-1441) 13), (mkRat (-1441) 13), (mkRat 759 13), (mkRat (-1441) 13), (mkRat 759 13)], ![0, 0, -200, 200, 200, -200, 0, 0], coordinateRow146], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 8-atom cover, part 10. -/
def quadratureSimplex71 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow58, coordinateRow96, coordinateRow151, coordinateRow148, coordinateRow139],
       ![coordinateRow140, coordinateRow63, coordinateRow110, coordinateRow141, coordinateRow152, ![(mkRat 2959 13), (mkRat 759 13), (mkRat (-1441) 13), (mkRat 759 13), (mkRat 759 13), (mkRat (-1441) 13), (mkRat (-1441) 13), (mkRat 759 13)], ![0, 0, (mkRat 2400 13), (mkRat (-2400) 13), (mkRat (-2400) 13), (mkRat 2400 13), 0, 0], coordinateRow150], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 8-atom cover, part 10. -/
def quadratureSimplex72 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow58, coordinateRow74, coordinateRow97, coordinateRow61, coordinateRow139],
       ![coordinateRow140, coordinateRow63, coordinateRow110, coordinateRow75, coordinateRow153, coordinateRow115, coordinateRow147, coordinateRow143], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 8-atom cover, part 10. -/
def quadratureSimplex73 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow58, coordinateRow74, coordinateRow97, coordinateRow148, coordinateRow139],
       ![coordinateRow140, coordinateRow63, coordinateRow110, coordinateRow75, coordinateRow153, ![(mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13)], coordinateRow149, coordinateRow150], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 8-atom cover, part 10. -/
def quadratureSimplex74 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow60, coordinateRow61, coordinateRow139],
       ![coordinateRow140, coordinateRow63, coordinateRow64, coordinateRow65, coordinateRow141, coordinateRow68, coordinateRow142, coordinateRow143], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 8-atom cover, part 10. -/
def quadratureSimplex75 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow60, coordinateRow144, coordinateRow139],
       ![coordinateRow140, coordinateRow63, coordinateRow64, coordinateRow65, coordinateRow141, coordinateRow154, coordinateRow145, coordinateRow146], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 8-atom cover, part 10. -/
def quadratureSimplex76 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow74, coordinateRow61, coordinateRow139],
       ![coordinateRow140, coordinateRow63, coordinateRow64, coordinateRow65, coordinateRow75, coordinateRow153, coordinateRow155, coordinateRow143], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 8-atom cover, part 10. -/
def quadratureSimplex77 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow116, coordinateRow57, coordinateRow58, coordinateRow60, coordinateRow61, coordinateRow139],
       ![coordinateRow140, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow141, coordinateRow68, coordinateRow142, coordinateRow143], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 8-atom cover, part 10. -/
def quadratureSimplex78 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow116, coordinateRow57, coordinateRow58, coordinateRow60, coordinateRow144, coordinateRow139],
       ![coordinateRow140, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow141, coordinateRow154, coordinateRow145, coordinateRow146], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 8-atom cover, part 10. -/
def quadratureSimplex79 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow116, coordinateRow57, coordinateRow58, coordinateRow74, coordinateRow61, coordinateRow139],
       ![coordinateRow140, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow75, coordinateRow153, coordinateRow155, coordinateRow143], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 8-atom cover, part 10. -/
def quadratureSimplex80 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow174, coordinateRow175],
       ![coordinateRow176, coordinateRow177, coordinateRow178, coordinateRow47, coordinateRow179, ![(mkRat 1441 6), (mkRat (-253) 2), (mkRat (-2959) 6), (mkRat 1441 6), (mkRat 3641 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2)], coordinateRow180, coordinateRow181], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 8-atom cover, part 10. -/
def quadratureSimplex81 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow175, coordinateRow182],
       ![coordinateRow176, coordinateRow177, coordinateRow178, coordinateRow47, coordinateRow179, ![0, 0, (mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0], coordinateRow183, coordinateRow184], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 8-atom cover, part 10. -/
def quadratureSimplex82 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow185, coordinateRow174, coordinateRow175],
       ![coordinateRow176, coordinateRow177, coordinateRow178, coordinateRow47, ![0, 0, -300, 0, 300, 0, 300, -300], ![(mkRat (-524) 3), 92, (mkRat 1076 3), (mkRat (-524) 3), (mkRat (-1324) 3), 92, 92, 92], coordinateRow30, coordinateRow181], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 8-atom cover, part 10. -/
def quadratureSimplex83 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow186, coordinateRow173, coordinateRow174, coordinateRow175],
       ![coordinateRow176, coordinateRow177, coordinateRow178, coordinateRow187, coordinateRow188, coordinateRow189, coordinateRow180, coordinateRow181], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 8-atom cover, part 10. -/
def quadratureSimplex84 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow186, coordinateRow173, coordinateRow175, coordinateRow182],
       ![coordinateRow176, coordinateRow177, coordinateRow178, coordinateRow187, coordinateRow188, coordinateRow190, coordinateRow183, coordinateRow184], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 8-atom cover, part 10. -/
def quadratureSimplex85 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow186, coordinateRow191, coordinateRow175, coordinateRow182],
       ![coordinateRow176, coordinateRow177, coordinateRow178, coordinateRow187, coordinateRow27, coordinateRow192, coordinateRow183, coordinateRow193], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 8-atom cover, part 10. -/
def quadratureSimplex86 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow194, coordinateRow186, coordinateRow173, coordinateRow174, coordinateRow175],
       ![coordinateRow176, coordinateRow177, coordinateRow195, coordinateRow196, coordinateRow197, coordinateRow189, coordinateRow180, coordinateRow181], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 87 in the 8-atom cover, part 10. -/
def quadratureSimplex87 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow194, coordinateRow186, coordinateRow173, coordinateRow175, coordinateRow182],
       ![coordinateRow176, coordinateRow177, coordinateRow195, coordinateRow196, coordinateRow197, coordinateRow190, coordinateRow183, coordinateRow184], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 88 in the 8-atom cover, part 10. -/
def quadratureSimplex88 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow194, coordinateRow186, coordinateRow191, coordinateRow175, coordinateRow182],
       ![coordinateRow176, coordinateRow177, coordinateRow195, coordinateRow196, coordinateRow198, coordinateRow192, coordinateRow183, coordinateRow193], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 89 in the 8-atom cover, part 10. -/
def quadratureSimplex89 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow186, coordinateRow191, coordinateRow199, coordinateRow200],
       ![coordinateRow176, coordinateRow201, coordinateRow178, coordinateRow187, coordinateRow27, coordinateRow202, coordinateRow203, coordinateRow14], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 90 in the 8-atom cover, part 10. -/
def quadratureSimplex90 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow186, coordinateRow191, coordinateRow175, coordinateRow200],
       ![coordinateRow176, coordinateRow201, coordinateRow178, coordinateRow187, coordinateRow27, coordinateRow192, coordinateRow204, coordinateRow205], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 91 in the 8-atom cover, part 10. -/
def quadratureSimplex91 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow186, coordinateRow174, coordinateRow175, coordinateRow200],
       ![coordinateRow176, coordinateRow201, coordinateRow178, coordinateRow187, coordinateRow188, coordinateRow206, coordinateRow181, coordinateRow205], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 92 in the 8-atom cover, part 10. -/
def quadratureSimplex92 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow185, coordinateRow174, coordinateRow175, coordinateRow200],
       ![coordinateRow176, coordinateRow201, coordinateRow178, coordinateRow47, ![(mkRat (-524) 3), 92, 92, (mkRat (-524) 3), (mkRat (-524) 3), 92, (mkRat 1076 3), (mkRat (-524) 3)], coordinateRow30, coordinateRow181, coordinateRow205], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 93 in the 8-atom cover, part 10. -/
def quadratureSimplex93 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow194, coordinateRow186, coordinateRow191, coordinateRow199, coordinateRow200],
       ![coordinateRow176, coordinateRow201, coordinateRow195, coordinateRow196, coordinateRow198, coordinateRow202, coordinateRow203, coordinateRow14], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 94 in the 8-atom cover, part 10. -/
def quadratureSimplex94 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow194, coordinateRow186, coordinateRow191, coordinateRow175, coordinateRow200],
       ![coordinateRow176, coordinateRow201, coordinateRow195, coordinateRow196, coordinateRow198, coordinateRow192, coordinateRow204, coordinateRow205], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 95 in the 8-atom cover, part 10. -/
def quadratureSimplex95 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow194, coordinateRow186, coordinateRow174, coordinateRow175, coordinateRow200],
       ![coordinateRow176, coordinateRow201, coordinateRow195, coordinateRow196, coordinateRow197, coordinateRow206, coordinateRow181, coordinateRow205], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 96 in the 8-atom cover, part 10. -/
def quadratureSimplex96 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow194, coordinateRow191, coordinateRow199, coordinateRow200, coordinateRow207],
       ![coordinateRow176, coordinateRow201, coordinateRow195, coordinateRow22, coordinateRow202, ![0, 0, (mkRat 1100 3), (mkRat 1100 3), 0, (mkRat (-1100) 3), 0, 0], coordinateRow14, coordinateRow208], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 97 in the 8-atom cover, part 10. -/
def quadratureSimplex97 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow194, coordinateRow191, coordinateRow175, coordinateRow200, coordinateRow207],
       ![coordinateRow176, coordinateRow201, coordinateRow195, coordinateRow22, coordinateRow209, ![0, 0, -300, -300, 0, 300, 0, 0], ![0, 0, 400, 400, -400, 0, 0, 0], coordinateRow208], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 98 in the 8-atom cover, part 10. -/
def quadratureSimplex98 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow194, coordinateRow191, coordinateRow175, coordinateRow182, coordinateRow207],
       ![coordinateRow176, ![(mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2)], coordinateRow195, coordinateRow22, coordinateRow209, coordinateRow183, ![0, 0, (mkRat (-1000) 3), (mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0], coordinateRow208], 0, []⟩
/-- At leaf 0 of the 8-atom cover, part 10, these witnesses imply membership in simplex 0 from the active inequalities. -/
def coverLeaf0 : CubeRootPolytopeCutTree 7 :=
  .simplex 0 ![[(5, 200)], [(9, (mkRat 400 3))], [(2, 400)], [(10, (mkRat 700 3))], [(7, (mkRat 700 3))], [(12, 300)], [(13, (mkRat 1100 3))], [(1, 400)]]
/-- At leaf 1 of the 8-atom cover, part 10, these witnesses imply membership in simplex 1 from the active inequalities. -/
def coverLeaf1 : CubeRootPolytopeCutTree 7 :=
  .simplex 1 ![[(5, 200)], [(9, (mkRat 400 3))], [(2, 400)], [(10, (mkRat 700 3))], [(7, (mkRat 700 3))], [(14, 300)], [(13, (mkRat 1000 3))], [(3, 400)]]
/-- At leaf 2 of the 8-atom cover, part 10, these witnesses imply membership in simplex 2 from the active inequalities. -/
def coverLeaf2 : CubeRootPolytopeCutTree 7 :=
  .simplex 2 ![[(5, 200)], [(9, (mkRat 400 3))], [(2, 400)], [(10, (mkRat 700 3))], [(11, (mkRat 700 3))], [(14, (mkRat 800 3))], [(12, (mkRat 1000 3))], [(3, 400)]]
/-- At leaf 3 of the 8-atom cover, part 10, these witnesses imply membership in simplex 4 from the active inequalities. -/
def coverLeaf3 : CubeRootPolytopeCutTree 7 :=
  .simplex 4 ![[(5, 200)], [(9, (mkRat 400 3))], [(2, 400)], [(4, (mkRat 700 3))], [(12, 300)], [(7, (mkRat 700 3))], [(13, (mkRat 1100 3))], [(1, 400)]]
/-- At leaf 4 of the 8-atom cover, part 10, these witnesses imply membership in simplex 3 from the active inequalities. -/
def coverLeaf4 : CubeRootPolytopeCutTree 7 :=
  .simplex 3 ![[(5, 200)], [(9, (mkRat 400 3))], [(2, 400)], [(4, (mkRat 700 3))], [(12, 300)], [(11, (mkRat 700 3))], [(13, (mkRat 800 3))], [(14, 400)]]
/-- At leaf 5 of the 8-atom cover, part 10, these witnesses imply membership in simplex 14 from the active inequalities. -/
def coverLeaf5 : CubeRootPolytopeCutTree 7 :=
  .simplex 14 ![[(5, 200)], [(0, (mkRat 400 3))], [(2, 400)], [(4, (mkRat 700 3))], [(3, 300)], [(14, 300)], [(11, (mkRat 700 3))], [(1, (mkRat 800 3))]]
/-- At leaf 6 of the 8-atom cover, part 10, these witnesses imply membership in simplex 9 from the active inequalities. -/
def coverLeaf6 : CubeRootPolytopeCutTree 7 :=
  .simplex 9 ![[(5, 200)], [(9, (mkRat 400 3))], [(6, 400)], [(4, (mkRat 700 3))], [(3, 300)], [(13, (mkRat 1300 3))], [(7, (mkRat 800 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 7 of the 8-atom cover, part 10, these witnesses imply membership in simplex 10 from the active inequalities. -/
def coverLeaf7 : CubeRootPolytopeCutTree 7 :=
  .simplex 10 ![[(5, 200)], [(9, (mkRat 400 3))], [(6, 400)], [(4, (mkRat 700 3))], [(14, 300)], [(7, (mkRat 800 3))], [(13, 400)], [(11, (mkRat 1600 3))]]
/-- At leaf 8 of the 8-atom cover, part 10, these witnesses imply membership in simplex 11 from the active inequalities. -/
def coverLeaf8 : CubeRootPolytopeCutTree 7 :=
  .simplex 11 ![[(5, 200)], [(9, (mkRat 400 3))], [(6, 400)], [(10, (mkRat 700 3)), (11, (mkRat 700 3))], [(7, (mkRat 800 3))], [(14, (mkRat 1000 3))], [(3, 400)], [(11, (mkRat 1600 3))]]
/-- At leaf 9 of the 8-atom cover, part 10, these witnesses imply membership in simplex 12 from the active inequalities. -/
def coverLeaf9 : CubeRootPolytopeCutTree 7 :=
  .simplex 12 ![[(5, 200)], [(0, (mkRat 400 3))], [(6, 400)], [(12, (mkRat 1400 3))], [(4, (mkRat 700 3))], [(3, 300)], [(13, (mkRat 1300 3))], [(7, (mkRat 800 3))]]
/-- At leaf 10 of the 8-atom cover, part 10, these witnesses imply membership in simplex 13 from the active inequalities. -/
def coverLeaf10 : CubeRootPolytopeCutTree 7 :=
  .simplex 13 ![[(5, 200)], [(0, (mkRat 400 3))], [(6, 400)], [(11, (mkRat 1400 3))], [(4, (mkRat 700 3))], [(3, 300)], [(13, 300)], [(1, (mkRat 800 3))]]
/-- At leaf 11 of the 8-atom cover, part 10, these witnesses imply membership in simplex 5 from the active inequalities. -/
def coverLeaf11 : CubeRootPolytopeCutTree 7 :=
  .simplex 5 ![[(5, 200)], [(9, (mkRat 400 3))], [(11, 2)], [(7, (mkRat 700 3))], [(10, (mkRat 1400 3))], [(4, 300)], [(13, (mkRat 1100 3))], [(1, 400)]]
/-- At leaf 12 of the 8-atom cover, part 10, these witnesses imply membership in simplex 6 from the active inequalities. -/
def coverLeaf12 : CubeRootPolytopeCutTree 7 :=
  .simplex 6 ![[(5, 200)], [(9, (mkRat 400 3))], [(11, 2)], [(7, (mkRat 700 3))], [(10, (mkRat 1400 3))], [(14, 300)], [(13, (mkRat 1000 3))], [(3, 400)]]
/-- At leaf 13 of the 8-atom cover, part 10, these witnesses imply membership in simplex 7 from the active inequalities. -/
def coverLeaf13 : CubeRootPolytopeCutTree 7 :=
  .simplex 7 ![[(5, 200)], [(9, (mkRat 400 3))], [(11, 2)], [(7, (mkRat 700 3))], [(12, (mkRat 700 3))], [(4, (mkRat 1000 3))], [(3, 400)], [(14, (mkRat 800 3))]]
/-- At leaf 14 of the 8-atom cover, part 10, these witnesses imply membership in simplex 9 from the active inequalities. -/
def coverLeaf14 : CubeRootPolytopeCutTree 7 :=
  .simplex 9 ![[(5, 200)], [(9, (mkRat 400 3))], [(6, 400)], [(4, (mkRat 700 3))], [(3, 300)], [(14, (mkRat 1300 3))], [(7, (mkRat 800 3))], [(3, (mkRat 1600 3)), (4, (mkRat 1600 3)), (10, (mkRat 1600 3))]]
/-- At leaf 15 of the 8-atom cover, part 10, these witnesses imply membership in simplex 10 from the active inequalities. -/
def coverLeaf15 : CubeRootPolytopeCutTree 7 :=
  .simplex 10 ![[(5, 200)], [(9, (mkRat 400 3))], [(6, 400)], [(4, (mkRat 700 3))], [(13, 300)], [(7, (mkRat 800 3))], [(14, 400)], [(4, (mkRat 1600 3)), (10, (mkRat 1600 3)), (13, (mkRat 1600 3))]]
/-- At leaf 16 of the 8-atom cover, part 10, these witnesses imply membership in simplex 8 from the active inequalities. -/
def coverLeaf16 : CubeRootPolytopeCutTree 7 :=
  .simplex 8 ![[(5, 200)], [(9, (mkRat 400 3))], [(11, 2)], [(14, (mkRat 700 3))], [(12, (mkRat 800 3))], [(4, (mkRat 1000 3))], [(3, 400)], [(10, (mkRat 1600 3))]]
/-- At leaf 17 of the 8-atom cover, part 10, these witnesses imply membership in simplex 11 from the active inequalities. -/
def coverLeaf17 : CubeRootPolytopeCutTree 7 :=
  .simplex 11 ![[(5, 200)], [(9, (mkRat 400 3))], [(6, 400)], [(14, (mkRat 700 3))], [(7, (mkRat 800 3))], [(13, (mkRat 1000 3))], [(3, 400)], [(10, (mkRat 1600 3)), (14, (mkRat 1600 3))]]
/-- At leaf 18 of the 8-atom cover, part 10, these witnesses imply membership in simplex 15 from the active inequalities. -/
def coverLeaf18 : CubeRootPolytopeCutTree 7 :=
  .simplex 15 ![[(8, 200)], [(9, (mkRat 400 3))], [(7, (mkRat 700 3))], [(11, (mkRat 4 3))], [(2, (mkRat 1400 3))], [(4, 300)], [(13, (mkRat 1100 3))], [(1, 400)]]
/-- At leaf 19 of the 8-atom cover, part 10, these witnesses imply membership in simplex 16 from the active inequalities. -/
def coverLeaf19 : CubeRootPolytopeCutTree 7 :=
  .simplex 16 ![[(8, 200)], [(9, (mkRat 400 3))], [(7, (mkRat 700 3))], [(11, (mkRat 4 3))], [(2, (mkRat 1400 3))], [(12, 300)], [(13, (mkRat 1000 3))], [(3, 400)]]
/-- At leaf 20 of the 8-atom cover, part 10, these witnesses imply membership in simplex 17 from the active inequalities. -/
def coverLeaf20 : CubeRootPolytopeCutTree 7 :=
  .simplex 17 ![[(8, 200)], [(9, (mkRat 400 3))], [(7, (mkRat 700 3))], [(11, (mkRat 4 3))], [(13, (mkRat 7 3))], [(4, (mkRat 1000 3))], [(3, 400)], [(12, (mkRat 800 3))]]
/-- At leaf 21 of the 8-atom cover, part 10, these witnesses imply membership in simplex 18 from the active inequalities. -/
def coverLeaf21 : CubeRootPolytopeCutTree 7 :=
  .simplex 18 ![[(8, 200)], [(9, (mkRat 400 3))], [(7, (mkRat 700 3))], [(14, (mkRat 4 3))], [(13, 3)], [(4, (mkRat 1000 3))], [(3, 400)], [(2, (mkRat 1600 3))]]
/-- At leaf 22 of the 8-atom cover, part 10, these witnesses imply membership in simplex 19 from the active inequalities. -/
def coverLeaf22 : CubeRootPolytopeCutTree 7 :=
  .simplex 19 ![[(8, 200)], [(9, (mkRat 400 3))], [(6, (mkRat 700 3))], [(14, (mkRat 4 3))], [(11, (mkRat 3 2))], [(4, (mkRat 1000 3))], [(3, 400)], [(2, (mkRat 1600 3))]]
/-- At leaf 23 of the 8-atom cover, part 10, these witnesses imply membership in simplex 0 from the active inequalities. -/
def coverLeaf23 : CubeRootPolytopeCutTree 7 :=
  .simplex 0 ![[(6, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(14, (mkRat 1600 13))], [(13, (mkRat 2000 13))], [(12, (mkRat 1400 13))], [(15, (mkRat 10 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1800 13))]]
/-- At leaf 24 of the 8-atom cover, part 10, these witnesses imply membership in simplex 54 from the active inequalities. -/
def coverLeaf24 : CubeRootPolytopeCutTree 7 :=
  .simplex 54 ![[(0, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(14, (mkRat 1600 13))], [(13, (mkRat 2000 13))], [(2, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(16, (mkRat 9 13))], [(15, (mkRat 14 13))]]
/-- At leaf 25 of the 8-atom cover, part 10, these witnesses imply membership in simplex 55 from the active inequalities. -/
def coverLeaf25 : CubeRootPolytopeCutTree 7 :=
  .simplex 55 ![[(0, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(14, (mkRat 1600 13))], [(13, (mkRat 2000 13))], [(2, (mkRat 1400 13))], [(1, (mkRat 1600 13))], [(16, 1)], [(7, (mkRat 2800 13))]]
/-- At leaf 26 of the 8-atom cover, part 10, these witnesses imply membership in simplex 19 from the active inequalities. -/
def coverLeaf26 : CubeRootPolytopeCutTree 7 :=
  .simplex 19 ![[(6, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(14, (mkRat 1400 13))], [(3, (mkRat 2000 13))], [(12, (mkRat 1400 13))], [(15, (mkRat 10 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1800 13))]]
/-- At leaf 27 of the 8-atom cover, part 10, these witnesses imply membership in simplex 57 from the active inequalities. -/
def coverLeaf27 : CubeRootPolytopeCutTree 7 :=
  .simplex 57 ![[(0, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(14, (mkRat 1400 13))], [(3, (mkRat 2000 13))], [(2, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(16, (mkRat 9 13))], [(15, (mkRat 14 13))]]
/-- At leaf 28 of the 8-atom cover, part 10, these witnesses imply membership in simplex 58 from the active inequalities. -/
def coverLeaf28 : CubeRootPolytopeCutTree 7 :=
  .simplex 58 ![[(0, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(14, (mkRat 1400 13))], [(3, (mkRat 2000 13))], [(2, (mkRat 1400 13))], [(1, (mkRat 1600 13))], [(16, 1)], [(7, (mkRat 2800 13))]]
/-- At leaf 29 of the 8-atom cover, part 10, these witnesses imply membership in simplex 15 from the active inequalities. -/
def coverLeaf29 : CubeRootPolytopeCutTree 7 :=
  .simplex 15 ![[(6, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(3, (mkRat 1600 13))], [(12, (mkRat 1400 13))], [(16, (mkRat 10 13))], [(13, (mkRat 1200 13))], [(14, (mkRat 1600 13))], [(7, (mkRat 1800 13))]]
/-- At leaf 30 of the 8-atom cover, part 10, these witnesses imply membership in simplex 46 from the active inequalities. -/
def coverLeaf30 : CubeRootPolytopeCutTree 7 :=
  .simplex 46 ![[(0, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(3, (mkRat 1600 13))], [(2, (mkRat 1400 13))], [(13, (mkRat 1200 13))], [(14, (mkRat 1600 13))], [(15, (mkRat 9 13))], [(16, (mkRat 14 13))]]
/-- At leaf 31 of the 8-atom cover, part 10, these witnesses imply membership in simplex 47 from the active inequalities. -/
def coverLeaf31 : CubeRootPolytopeCutTree 7 :=
  .simplex 47 ![[(0, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(3, (mkRat 1600 13))], [(2, (mkRat 1400 13))], [(13, (mkRat 1200 13))], [(16, (mkRat 8 13))], [(15, 1)], [(7, (mkRat 2800 13))]]
/-- At leaf 32 of the 8-atom cover, part 10, these witnesses imply membership in simplex 50 from the active inequalities. -/
def coverLeaf32 : CubeRootPolytopeCutTree 7 :=
  .simplex 50 ![[(0, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(3, (mkRat 1600 13))], [(2, (mkRat 1400 13))], [(1, (mkRat 1200 13))], [(16, (mkRat 11 13))], [(14, 200)], [(7, (mkRat 2800 13))]]
/-- At leaf 33 of the 8-atom cover, part 10, these witnesses imply membership in simplex 16 from the active inequalities. -/
def coverLeaf33 : CubeRootPolytopeCutTree 7 :=
  .simplex 16 ![[(6, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(3, (mkRat 1600 13))], [(12, (mkRat 1400 13))], [(16, (mkRat 10 13))], [(11, (mkRat 1200 13))], [(14, (mkRat 1400 13))], [(8, (mkRat 1800 13))]]
/-- At leaf 34 of the 8-atom cover, part 10, these witnesses imply membership in simplex 48 from the active inequalities. -/
def coverLeaf34 : CubeRootPolytopeCutTree 7 :=
  .simplex 48 ![[(0, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(3, (mkRat 1600 13))], [(2, (mkRat 1400 13))], [(11, (mkRat 1200 13))], [(14, (mkRat 1400 13))], [(15, (mkRat 9 13))], [(16, (mkRat 14 13))]]
/-- At leaf 35 of the 8-atom cover, part 10, these witnesses imply membership in simplex 49 from the active inequalities. -/
def coverLeaf35 : CubeRootPolytopeCutTree 7 :=
  .simplex 49 ![[(0, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(3, (mkRat 1600 13))], [(2, (mkRat 1400 13))], [(11, (mkRat 1200 13))], [(16, (mkRat 7 13))], [(15, (mkRat 12 13))], [(8, (mkRat 2800 13))]]
/-- At leaf 36 of the 8-atom cover, part 10, these witnesses imply membership in simplex 51 from the active inequalities. -/
def coverLeaf36 : CubeRootPolytopeCutTree 7 :=
  .simplex 51 ![[(0, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(3, (mkRat 1600 13))], [(2, (mkRat 1400 13))], [(1, (mkRat 1200 13))], [(16, (mkRat 11 13))], [(14, (mkRat 2400 13))], [(8, (mkRat 2800 13))]]
/-- At leaf 37 of the 8-atom cover, part 10, these witnesses imply membership in simplex 8 from the active inequalities. -/
def coverLeaf37 : CubeRootPolytopeCutTree 7 :=
  .simplex 8 ![[(6, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(15, (mkRat 1600 13))], [(14, (mkRat 2000 13))], [(2, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1800 13))], [(12, 200)]]
/-- At leaf 38 of the 8-atom cover, part 10, these witnesses imply membership in simplex 27 from the active inequalities. -/
def coverLeaf38 : CubeRootPolytopeCutTree 7 :=
  .simplex 27 ![[(6, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(15, (mkRat 1400 13))], [(13, (mkRat 2000 13))], [(2, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1800 13))], [(12, 200)]]
/-- At leaf 39 of the 8-atom cover, part 10, these witnesses imply membership in simplex 9 from the active inequalities. -/
def coverLeaf39 : CubeRootPolytopeCutTree 7 :=
  .simplex 9 ![[(6, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(13, (mkRat 1600 13))], [(2, (mkRat 2000 13))], [(11, (mkRat 1200 13))], [(15, (mkRat 1400 13))], [(16, (mkRat 1800 13))], [(12, 200)]]
/-- At leaf 40 of the 8-atom cover, part 10, these witnesses imply membership in simplex 10 from the active inequalities. -/
def coverLeaf40 : CubeRootPolytopeCutTree 7 :=
  .simplex 10 ![[(6, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(13, (mkRat 1600 13))], [(2, (mkRat 2000 13))], [(11, (mkRat 1200 13))], [(7, (mkRat 1400 13))], [(16, (mkRat 2200 13))], [(8, 200)]]
/-- At leaf 41 of the 8-atom cover, part 10, these witnesses imply membership in simplex 11 from the active inequalities. -/
def coverLeaf41 : CubeRootPolytopeCutTree 7 :=
  .simplex 11 ![[(6, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(13, (mkRat 1600 13))], [(2, (mkRat 2000 13))], [(14, (mkRat 1200 13))], [(15, (mkRat 1600 13))], [(7, (mkRat 1800 13))], [(12, 200)]]
/-- At leaf 42 of the 8-atom cover, part 10, these witnesses imply membership in simplex 44 from the active inequalities. -/
def coverLeaf42 : CubeRootPolytopeCutTree 7 :=
  .simplex 44 ![[(6, (mkRat 1600 13))], [(5, (mkRat 1000 13))], [(2, (mkRat 2000 13))], [(11, (mkRat 1200 13))], [(14, (mkRat 1400 13))], [(15, (mkRat 1800 13))], [(13, (mkRat 2000 13))], [(3, 200)]]
/-- At leaf 43 of the 8-atom cover, part 10, these witnesses imply membership in simplex 42 from the active inequalities. -/
def coverLeaf43 : CubeRootPolytopeCutTree 7 :=
  .simplex 42 ![[(6, (mkRat 1600 13))], [(5, (mkRat 1000 13))], [(2, (mkRat 2000 13))], [(11, (mkRat 1200 13))], [(7, (mkRat 1400 13))], [(15, (mkRat 1600 13))], [(16, (mkRat 2000 13))], [(3, 200)]]
/-- At leaf 44 of the 8-atom cover, part 10, these witnesses imply membership in simplex 43 from the active inequalities. -/
def coverLeaf44 : CubeRootPolytopeCutTree 7 :=
  .simplex 43 ![[(6, (mkRat 1600 13))], [(5, (mkRat 1000 13))], [(2, (mkRat 2000 13))], [(11, (mkRat 1200 13))], [(7, (mkRat 1400 13))], [(13, (mkRat 1600 13))], [(16, (mkRat 2200 13))], [(8, 200)]]
/-- At leaf 45 of the 8-atom cover, part 10, these witnesses imply membership in simplex 35 from the active inequalities. -/
def coverLeaf45 : CubeRootPolytopeCutTree 7 :=
  .simplex 35 ![[(6, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(15, (mkRat 1400 13))], [(2, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1800 13))], [(13, (mkRat 2000 13))], [(3, 200)]]
/-- At leaf 46 of the 8-atom cover, part 10, these witnesses imply membership in simplex 45 from the active inequalities. -/
def coverLeaf46 : CubeRootPolytopeCutTree 7 :=
  .simplex 45 ![[(6, (mkRat 1600 13))], [(5, (mkRat 1000 13))], [(2, (mkRat 2000 13))], [(15, (mkRat 1200 13))], [(14, (mkRat 1600 13))], [(7, (mkRat 1800 13))], [(13, (mkRat 2000 13))], [(3, 200)]]
/-- At leaf 47 of the 8-atom cover, part 10, these witnesses imply membership in simplex 1 from the active inequalities. -/
def coverLeaf47 : CubeRootPolytopeCutTree 7 :=
  .simplex 1 ![[(6, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(15, (mkRat 1600 13))], [(14, (mkRat 2000 13))], [(13, (mkRat 1400 13))], [(17, (mkRat 10 13))], [(11, (mkRat 2200 13))], [(12, (mkRat 1800 13))]]
/-- At leaf 48 of the 8-atom cover, part 10, these witnesses imply membership in simplex 2 from the active inequalities. -/
def coverLeaf48 : CubeRootPolytopeCutTree 7 :=
  .simplex 2 ![[(6, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(15, (mkRat 1600 13))], [(14, (mkRat 2000 13))], [(10, (mkRat 1400 13))], [(17, (mkRat 8 13))], [(16, (mkRat 11 13))], [(12, (mkRat 1800 13))]]
/-- At leaf 49 of the 8-atom cover, part 10, these witnesses imply membership in simplex 56 from the active inequalities. -/
def coverLeaf49 : CubeRootPolytopeCutTree 7 :=
  .simplex 56 ![[(0, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(15, (mkRat 1600 13))], [(14, (mkRat 2000 13))], [(10, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 1800 13))], [(16, (mkRat 14 13))]]
/-- At leaf 50 of the 8-atom cover, part 10, these witnesses imply membership in simplex 20 from the active inequalities. -/
def coverLeaf50 : CubeRootPolytopeCutTree 7 :=
  .simplex 20 ![[(6, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(15, (mkRat 1400 13))], [(3, (mkRat 2000 13))], [(13, (mkRat 1400 13))], [(17, (mkRat 10 13))], [(11, (mkRat 2200 13))], [(12, (mkRat 1800 13))]]
/-- At leaf 51 of the 8-atom cover, part 10, these witnesses imply membership in simplex 21 from the active inequalities. -/
def coverLeaf51 : CubeRootPolytopeCutTree 7 :=
  .simplex 21 ![[(6, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(15, (mkRat 1400 13))], [(3, (mkRat 2000 13))], [(10, (mkRat 1400 13))], [(17, (mkRat 8 13))], [(16, (mkRat 11 13))], [(12, (mkRat 1800 13))]]
/-- At leaf 52 of the 8-atom cover, part 10, these witnesses imply membership in simplex 59 from the active inequalities. -/
def coverLeaf52 : CubeRootPolytopeCutTree 7 :=
  .simplex 59 ![[(0, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(15, (mkRat 1400 13))], [(3, (mkRat 2000 13))], [(10, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 1800 13))], [(16, (mkRat 14 13))]]
/-- At leaf 53 of the 8-atom cover, part 10, these witnesses imply membership in simplex 17 from the active inequalities. -/
def coverLeaf53 : CubeRootPolytopeCutTree 7 :=
  .simplex 17 ![[(6, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(3, (mkRat 1600 13))], [(13, (mkRat 1400 13))], [(16, (mkRat 10 13))], [(11, (mkRat 2200 13))], [(14, (mkRat 1400 13))], [(8, (mkRat 1800 13))]]
/-- At leaf 54 of the 8-atom cover, part 10, these witnesses imply membership in simplex 18 from the active inequalities. -/
def coverLeaf54 : CubeRootPolytopeCutTree 7 :=
  .simplex 18 ![[(6, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(3, (mkRat 1600 13))], [(10, (mkRat 1400 13))], [(16, (mkRat 8 13))], [(15, (mkRat 11 13))], [(14, (mkRat 1400 13))], [(8, (mkRat 1800 13))]]
/-- At leaf 55 of the 8-atom cover, part 10, these witnesses imply membership in simplex 52 from the active inequalities. -/
def coverLeaf55 : CubeRootPolytopeCutTree 7 :=
  .simplex 52 ![[(0, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(3, (mkRat 1600 13))], [(10, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 1400 13))], [(16, (mkRat 9 13))], [(15, (mkRat 14 13))]]
/-- At leaf 56 of the 8-atom cover, part 10, these witnesses imply membership in simplex 53 from the active inequalities. -/
def coverLeaf56 : CubeRootPolytopeCutTree 7 :=
  .simplex 53 ![[(0, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(3, (mkRat 1600 13))], [(10, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 1400 13))], [(16, (mkRat 12 13))], [(8, (mkRat 2800 13))]]
/-- At leaf 57 of the 8-atom cover, part 10, these witnesses imply membership in simplex 6 from the active inequalities. -/
def coverLeaf57 : CubeRootPolytopeCutTree 7 :=
  .simplex 6 ![[(6, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(16, (mkRat 1600 13))], [(15, (mkRat 2000 13))], [(10, (mkRat 2000 13))], [(11, (mkRat 2200 13))], [(12, (mkRat 1800 13))], [(13, 200)]]
/-- At leaf 58 of the 8-atom cover, part 10, these witnesses imply membership in simplex 25 from the active inequalities. -/
def coverLeaf58 : CubeRootPolytopeCutTree 7 :=
  .simplex 25 ![[(6, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(16, (mkRat 1400 13))], [(14, (mkRat 2000 13))], [(10, (mkRat 2000 13))], [(11, (mkRat 2200 13))], [(12, (mkRat 1800 13))], [(13, 200)]]
/-- At leaf 59 of the 8-atom cover, part 10, these witnesses imply membership in simplex 12 from the active inequalities. -/
def coverLeaf59 : CubeRootPolytopeCutTree 7 :=
  .simplex 12 ![[(6, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(14, (mkRat 1600 13))], [(10, (mkRat 2000 13))], [(11, (mkRat 2200 13))], [(15, (mkRat 1400 13))], [(16, (mkRat 1800 13))], [(13, 200)]]
/-- At leaf 60 of the 8-atom cover, part 10, these witnesses imply membership in simplex 13 from the active inequalities. -/
def coverLeaf60 : CubeRootPolytopeCutTree 7 :=
  .simplex 13 ![[(6, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(14, (mkRat 1600 13))], [(10, (mkRat 2000 13))], [(11, (mkRat 2200 13))], [(12, (mkRat 1400 13))], [(16, (mkRat 2200 13))], [(8, 200)]]
/-- At leaf 61 of the 8-atom cover, part 10, these witnesses imply membership in simplex 34 from the active inequalities. -/
def coverLeaf61 : CubeRootPolytopeCutTree 7 :=
  .simplex 34 ![[(6, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(16, (mkRat 1400 13))], [(10, (mkRat 2000 13))], [(11, (mkRat 2200 13))], [(12, (mkRat 1800 13))], [(14, (mkRat 2000 13))], [(3, 200)]]
/-- At leaf 62 of the 8-atom cover, part 10, these witnesses imply membership in simplex 38 from the active inequalities. -/
def coverLeaf62 : CubeRootPolytopeCutTree 7 :=
  .simplex 38 ![[(6, (mkRat 1600 13))], [(5, (mkRat 1000 13))], [(10, (mkRat 2000 13))], [(11, (mkRat 2200 13))], [(16, (mkRat 1400 13))], [(15, (mkRat 1800 13))], [(14, (mkRat 2000 13))], [(3, 200)]]
/-- At leaf 63 of the 8-atom cover, part 10, these witnesses imply membership in simplex 36 from the active inequalities. -/
def coverLeaf63 : CubeRootPolytopeCutTree 7 :=
  .simplex 36 ![[(6, (mkRat 1600 13))], [(5, (mkRat 1000 13))], [(10, (mkRat 2000 13))], [(11, (mkRat 2200 13))], [(12, (mkRat 1400 13))], [(15, (mkRat 1600 13))], [(16, (mkRat 2000 13))], [(3, 200)]]
/-- At leaf 64 of the 8-atom cover, part 10, these witnesses imply membership in simplex 37 from the active inequalities. -/
def coverLeaf64 : CubeRootPolytopeCutTree 7 :=
  .simplex 37 ![[(6, (mkRat 1600 13))], [(5, (mkRat 1000 13))], [(10, (mkRat 2000 13))], [(11, (mkRat 2200 13))], [(12, (mkRat 1400 13))], [(14, (mkRat 1600 13))], [(16, (mkRat 2200 13))], [(8, 200)]]
/-- At leaf 65 of the 8-atom cover, part 10, these witnesses imply membership in simplex 3 from the active inequalities. -/
def coverLeaf65 : CubeRootPolytopeCutTree 7 :=
  .simplex 3 ![[(6, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(16, (mkRat 1600 13))], [(8, (mkRat 2000 13))], [(10, (mkRat 1400 13))], [(15, (mkRat 8 13))], [(14, (mkRat 11 13))], [(12, (mkRat 3000 13))]]
/-- At leaf 66 of the 8-atom cover, part 10, these witnesses imply membership in simplex 22 from the active inequalities. -/
def coverLeaf66 : CubeRootPolytopeCutTree 7 :=
  .simplex 22 ![[(6, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(16, (mkRat 1400 13))], [(17, (mkRat 2000 13))], [(10, (mkRat 1400 13))], [(15, (mkRat 8 13))], [(14, (mkRat 11 13))], [(12, (mkRat 3000 13))]]
/-- At leaf 67 of the 8-atom cover, part 10, these witnesses imply membership in simplex 30 from the active inequalities. -/
def coverLeaf67 : CubeRootPolytopeCutTree 7 :=
  .simplex 30 ![[(6, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(8, (mkRat 1400 13))], [(10, (mkRat 1400 13))], [(15, (mkRat 8 13))], [(14, (mkRat 11 13))], [(17, (mkRat 2400 13))], [(3, (mkRat 3000 13))]]
/-- At leaf 68 of the 8-atom cover, part 10, these witnesses imply membership in simplex 5 from the active inequalities. -/
def coverLeaf68 : CubeRootPolytopeCutTree 7 :=
  .simplex 5 ![[(6, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(16, (mkRat 1600 13))], [(8, (mkRat 2000 13))], [(13, (mkRat 1400 13))], [(15, (mkRat 10 13))], [(7, (mkRat 2200 13))], [(12, (mkRat 3000 13))]]
/-- At leaf 69 of the 8-atom cover, part 10, these witnesses imply membership in simplex 24 from the active inequalities. -/
def coverLeaf69 : CubeRootPolytopeCutTree 7 :=
  .simplex 24 ![[(6, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(16, (mkRat 1400 13))], [(17, (mkRat 2000 13))], [(13, (mkRat 1400 13))], [(15, (mkRat 10 13))], [(7, (mkRat 2200 13))], [(12, (mkRat 3000 13))]]
/-- At leaf 70 of the 8-atom cover, part 10, these witnesses imply membership in simplex 31 from the active inequalities. -/
def coverLeaf70 : CubeRootPolytopeCutTree 7 :=
  .simplex 31 ![[(6, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(8, (mkRat 1400 13))], [(13, (mkRat 1400 13))], [(15, (mkRat 10 13))], [(7, (mkRat 2200 13))], [(17, (mkRat 2400 13))], [(3, (mkRat 3000 13))]]
/-- At leaf 71 of the 8-atom cover, part 10, these witnesses imply membership in simplex 4 from the active inequalities. -/
def coverLeaf71 : CubeRootPolytopeCutTree 7 :=
  .simplex 4 ![[(6, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(16, (mkRat 1600 13))], [(8, (mkRat 2000 13))], [(10, (mkRat 1400 13))], [(7, (mkRat 1600 13))], [(14, (mkRat 12 13))], [(1, (mkRat 3000 13))]]
/-- At leaf 72 of the 8-atom cover, part 10, these witnesses imply membership in simplex 23 from the active inequalities. -/
def coverLeaf72 : CubeRootPolytopeCutTree 7 :=
  .simplex 23 ![[(6, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(16, (mkRat 1400 13))], [(15, (mkRat 2000 13))], [(10, (mkRat 1400 13))], [(7, (mkRat 1600 13))], [(14, (mkRat 12 13))], [(1, (mkRat 3000 13))]]
/-- At leaf 73 of the 8-atom cover, part 10, these witnesses imply membership in simplex 28 from the active inequalities. -/
def coverLeaf73 : CubeRootPolytopeCutTree 7 :=
  .simplex 28 ![[(6, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(8, (mkRat 1400 13))], [(10, (mkRat 1400 13))], [(7, (mkRat 1600 13))], [(15, (mkRat 1800 13))], [(16, (mkRat 12 13))], [(1, (mkRat 3000 13))]]
/-- At leaf 74 of the 8-atom cover, part 10, these witnesses imply membership in simplex 29 from the active inequalities. -/
def coverLeaf74 : CubeRootPolytopeCutTree 7 :=
  .simplex 29 ![[(6, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(8, (mkRat 1400 13))], [(10, (mkRat 1400 13))], [(7, (mkRat 1600 13))], [(14, (mkRat 9 13))], [(16, (mkRat 12 13))], [(3, (mkRat 3000 13))]]
/-- At leaf 75 of the 8-atom cover, part 10, these witnesses imply membership in simplex 7 from the active inequalities. -/
def coverLeaf75 : CubeRootPolytopeCutTree 7 :=
  .simplex 7 ![[(6, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(16, (mkRat 1600 13))], [(14, (mkRat 2000 13))], [(10, (mkRat 2000 13))], [(7, (mkRat 2200 13))], [(13, 200)], [(12, (mkRat 3000 13))]]
/-- At leaf 76 of the 8-atom cover, part 10, these witnesses imply membership in simplex 26 from the active inequalities. -/
def coverLeaf76 : CubeRootPolytopeCutTree 7 :=
  .simplex 26 ![[(6, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(16, (mkRat 1400 13))], [(15, (mkRat 2000 13))], [(10, (mkRat 2000 13))], [(7, (mkRat 2200 13))], [(13, 200)], [(12, (mkRat 3000 13))]]
/-- At leaf 77 of the 8-atom cover, part 10, these witnesses imply membership in simplex 32 from the active inequalities. -/
def coverLeaf77 : CubeRootPolytopeCutTree 7 :=
  .simplex 32 ![[(6, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(14, (mkRat 1400 13))], [(10, (mkRat 2000 13))], [(7, (mkRat 2200 13))], [(15, (mkRat 2000 13))], [(16, 200)], [(12, (mkRat 3000 13))]]
/-- At leaf 78 of the 8-atom cover, part 10, these witnesses imply membership in simplex 33 from the active inequalities. -/
def coverLeaf78 : CubeRootPolytopeCutTree 7 :=
  .simplex 33 ![[(6, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(14, (mkRat 1400 13))], [(10, (mkRat 2000 13))], [(7, (mkRat 2200 13))], [(13, (mkRat 2000 13))], [(16, (mkRat 2400 13))], [(3, (mkRat 3000 13))]]
/-- At leaf 79 of the 8-atom cover, part 10, these witnesses imply membership in simplex 14 from the active inequalities. -/
def coverLeaf79 : CubeRootPolytopeCutTree 7 :=
  .simplex 14 ![[(6, (mkRat 1600 13))], [(4, (mkRat 1000 13))], [(16, (mkRat 1600 13))], [(10, (mkRat 2000 13))], [(7, (mkRat 2200 13))], [(14, (mkRat 2200 13))], [(8, 200)], [(12, (mkRat 3000 13))]]
/-- At leaf 80 of the 8-atom cover, part 10, these witnesses imply membership in simplex 41 from the active inequalities. -/
def coverLeaf80 : CubeRootPolytopeCutTree 7 :=
  .simplex 41 ![[(6, (mkRat 1600 13))], [(5, (mkRat 1000 13))], [(10, (mkRat 2000 13))], [(7, (mkRat 2200 13))], [(16, (mkRat 1600 13))], [(15, (mkRat 2200 13))], [(8, 200)], [(12, (mkRat 3000 13))]]
/-- At leaf 81 of the 8-atom cover, part 10, these witnesses imply membership in simplex 39 from the active inequalities. -/
def coverLeaf81 : CubeRootPolytopeCutTree 7 :=
  .simplex 39 ![[(6, (mkRat 1600 13))], [(5, (mkRat 1000 13))], [(10, (mkRat 2000 13))], [(7, (mkRat 2200 13))], [(14, (mkRat 1600 13))], [(15, (mkRat 2000 13))], [(16, 200)], [(12, (mkRat 3000 13))]]
/-- At leaf 82 of the 8-atom cover, part 10, these witnesses imply membership in simplex 40 from the active inequalities. -/
def coverLeaf82 : CubeRootPolytopeCutTree 7 :=
  .simplex 40 ![[(6, (mkRat 1600 13))], [(5, (mkRat 1000 13))], [(10, (mkRat 2000 13))], [(7, (mkRat 2200 13))], [(14, (mkRat 1600 13))], [(8, (mkRat 2000 13))], [(16, (mkRat 2400 13))], [(3, (mkRat 3000 13))]]
/-- At leaf 83 of the 8-atom cover, part 10, these witnesses imply membership in simplex 0 from the active inequalities. -/
def coverLeaf83 : CubeRootPolytopeCutTree 7 :=
  .simplex 0 ![[(9, (mkRat 400 3))], [(0, (mkRat 1300 3))], [(1, (mkRat 500 3))], [(6, (mkRat 700 3))], [(11, (mkRat 3 2))], [(12, (mkRat 11 6))], [(13, (mkRat 5 3))], [(2, 300)]]
/-- At leaf 84 of the 8-atom cover, part 10, these witnesses imply membership in simplex 1 from the active inequalities. -/
def coverLeaf84 : CubeRootPolytopeCutTree 7 :=
  .simplex 1 ![[(9, (mkRat 400 3))], [(0, (mkRat 1300 3))], [(1, (mkRat 500 3))], [(6, (mkRat 700 3))], [(11, (mkRat 3 2))], [(7, (mkRat 1100 3))], [(4, 300)], [(13, (mkRat 5 3))]]
/-- At leaf 85 of the 8-atom cover, part 10, these witnesses imply membership in simplex 2 from the active inequalities. -/
def coverLeaf85 : CubeRootPolytopeCutTree 7 :=
  .simplex 2 ![[(9, (mkRat 400 3))], [(0, (mkRat 1300 3))], [(1, (mkRat 500 3))], [(6, (mkRat 700 3))], [(13, 300)], [(12, (mkRat 4 3))], [(7, (mkRat 1000 3))], [(2, 300)]]
/-- At leaf 86 of the 8-atom cover, part 10, these witnesses imply membership in simplex 12 from the active inequalities. -/
def coverLeaf86 : CubeRootPolytopeCutTree 7 :=
  .simplex 12 ![[(9, (mkRat 400 3))], [(3, (mkRat 1300 3))], [(1, (mkRat 500 3))], [(6, (mkRat 700 3))], [(11, (mkRat 4 3))], [(7, (mkRat 1000 3))], [(2, 300)], [(13, 400)]]
/-- At leaf 87 of the 8-atom cover, part 10, these witnesses imply membership in simplex 3 from the active inequalities. -/
def coverLeaf87 : CubeRootPolytopeCutTree 7 :=
  .simplex 3 ![[(9, (mkRat 400 3))], [(0, (mkRat 1300 3))], [(1, (mkRat 500 3))], [(10, (mkRat 700 3))], [(11, (mkRat 3 2))], [(12, (mkRat 1100 3))], [(13, (mkRat 5 3))], [(2, 300)]]
/-- At leaf 88 of the 8-atom cover, part 10, these witnesses imply membership in simplex 4 from the active inequalities. -/
def coverLeaf88 : CubeRootPolytopeCutTree 7 :=
  .simplex 4 ![[(9, (mkRat 400 3))], [(0, (mkRat 1300 3))], [(1, (mkRat 500 3))], [(10, (mkRat 700 3))], [(11, (mkRat 3 2))], [(14, (mkRat 11 6))], [(4, 300)], [(13, (mkRat 5 3))]]
/-- At leaf 89 of the 8-atom cover, part 10, these witnesses imply membership in simplex 5 from the active inequalities. -/
def coverLeaf89 : CubeRootPolytopeCutTree 7 :=
  .simplex 5 ![[(9, (mkRat 400 3))], [(0, (mkRat 1300 3))], [(1, (mkRat 500 3))], [(10, (mkRat 700 3))], [(7, 300)], [(14, (mkRat 4 3))], [(4, 300)], [(12, (mkRat 1000 3))]]
/-- At leaf 90 of the 8-atom cover, part 10, these witnesses imply membership in simplex 11 from the active inequalities. -/
def coverLeaf90 : CubeRootPolytopeCutTree 7 :=
  .simplex 11 ![[(9, (mkRat 400 3))], [(3, (mkRat 1300 3))], [(1, (mkRat 500 3))], [(10, (mkRat 700 3))], [(11, (mkRat 3 2))], [(13, (mkRat 5 3))], [(2, 300)], [(12, 400)]]
/-- At leaf 91 of the 8-atom cover, part 10, these witnesses imply membership in simplex 9 from the active inequalities. -/
def coverLeaf91 : CubeRootPolytopeCutTree 7 :=
  .simplex 9 ![[(9, (mkRat 400 3))], [(3, (mkRat 1300 3))], [(1, (mkRat 500 3))], [(10, (mkRat 700 3))], [(7, 300)], [(2, (mkRat 800 3))], [(14, (mkRat 1100 3))], [(4, 400)]]
/-- At leaf 92 of the 8-atom cover, part 10, these witnesses imply membership in simplex 10 from the active inequalities. -/
def coverLeaf92 : CubeRootPolytopeCutTree 7 :=
  .simplex 10 ![[(9, (mkRat 400 3))], [(3, (mkRat 1300 3))], [(1, (mkRat 500 3))], [(10, (mkRat 700 3))], [(7, 300)], [(13, (mkRat 4 3))], [(14, 300)], [(12, 400)]]
/-- At leaf 93 of the 8-atom cover, part 10, these witnesses imply membership in simplex 6 from the active inequalities. -/
def coverLeaf93 : CubeRootPolytopeCutTree 7 :=
  .simplex 6 ![[(9, (mkRat 400 3))], [(0, (mkRat 1300 3))], [(8, (mkRat 500 3))], [(10, (mkRat 700 3))], [(6, 300)], [(13, (mkRat 1100 3))], [(12, (mkRat 5 3))], [(2, 300)]]
/-- At leaf 94 of the 8-atom cover, part 10, these witnesses imply membership in simplex 15 from the active inequalities. -/
def coverLeaf94 : CubeRootPolytopeCutTree 7 :=
  .simplex 15 ![[(9, (mkRat 400 3))], [(3, (mkRat 1300 3))], [(8, (mkRat 500 3))], [(10, (mkRat 700 3))], [(6, 300)], [(11, (mkRat 5 3))], [(2, 300)], [(13, 400)]]
/-- At leaf 95 of the 8-atom cover, part 10, these witnesses imply membership in simplex 7 from the active inequalities. -/
def coverLeaf95 : CubeRootPolytopeCutTree 7 :=
  .simplex 7 ![[(9, (mkRat 400 3))], [(0, (mkRat 1300 3))], [(8, (mkRat 500 3))], [(10, (mkRat 700 3))], [(6, 300)], [(11, (mkRat 11 6))], [(4, 300)], [(12, (mkRat 5 3))]]
/-- At leaf 96 of the 8-atom cover, part 10, these witnesses imply membership in simplex 8 from the active inequalities. -/
def coverLeaf96 : CubeRootPolytopeCutTree 7 :=
  .simplex 8 ![[(9, (mkRat 400 3))], [(0, (mkRat 1300 3))], [(8, (mkRat 500 3))], [(10, (mkRat 700 3))], [(12, 300)], [(11, (mkRat 4 3))], [(4, 300)], [(13, (mkRat 1000 3))]]
/-- At leaf 97 of the 8-atom cover, part 10, these witnesses imply membership in simplex 13 from the active inequalities. -/
def coverLeaf97 : CubeRootPolytopeCutTree 7 :=
  .simplex 13 ![[(9, (mkRat 400 3))], [(3, (mkRat 1300 3))], [(8, (mkRat 500 3))], [(10, (mkRat 700 3))], [(12, 300)], [(2, (mkRat 800 3))], [(14, (mkRat 1100 3))], [(4, 400)]]
/-- At leaf 98 of the 8-atom cover, part 10, these witnesses imply membership in simplex 14 from the active inequalities. -/
def coverLeaf98 : CubeRootPolytopeCutTree 7 :=
  .simplex 14 ![[(9, (mkRat 400 3))], [(3, (mkRat 1300 3))], [(8, (mkRat 500 3))], [(10, (mkRat 700 3))], [(12, 300)], [(11, (mkRat 4 3))], [(14, 300)], [(13, 400)]]
/-- At leaf 99 of the 8-atom cover, part 10, these witnesses imply membership in simplex 16 from the active inequalities. -/
def coverLeaf99 : CubeRootPolytopeCutTree 7 :=
  .simplex 16 ![[(9, (mkRat 400 3))], [(3, (mkRat 1300 3))], [(8, (mkRat 500 3))], [(7, (mkRat 700 3))], [(2, (mkRat 800 3))], [(13, (mkRat 1100 3))], [(4, 400)], [(12, 300)]]
/-- At leaf 100 of the 8-atom cover, part 10, these witnesses imply membership in simplex 17 from the active inequalities. -/
def coverLeaf100 : CubeRootPolytopeCutTree 7 :=
  .simplex 17 ![[(9, (mkRat 400 3))], [(3, (mkRat 1300 3))], [(8, (mkRat 500 3))], [(7, (mkRat 700 3))], [(6, (mkRat 800 3))], [(13, 300)], [(14, 400)], [(12, 300)]]
/-- At leaf 101 of the 8-atom cover, part 10, these witnesses imply membership in simplex 18 from the active inequalities. -/
def coverLeaf101 : CubeRootPolytopeCutTree 7 :=
  .simplex 18 ![[(9, (mkRat 400 3))], [(5, (mkRat 1300 3))], [(8, (mkRat 500 3))], [(7, (mkRat 700 3))], [(6, (mkRat 800 3))], [(4, 300)], [(14, (mkRat 1000 3))], [(12, 300)]]
/-- Retrieves a row of the 8-atom mark table by its bounded index. -/
def rowAt (i : Fin 227) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 8)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 8-atom cover, part 10. -/
def simplexGroup01 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15]
/-- The list of simplices charged together as group 2 of the 8-atom cover, part 10. -/
def simplexGroup02 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 86 in the 8-atom cover, part 10. -/
def certificate86 : CubeRootPolytopeSimplexCertificate 7 :=
  ⟨rowAt 86, [.subset 131, .gapLower 4, .subset 69, .gapLower 0, .gapLower 2, .subset 49, .subset 29, .gapLower 6, .subset 44, .subset 43],
    (simplexGroup01 ++
      simplexGroup02),
    .split ![1, -1, 1, 0, 0, 1, 0, -1]
      (.split ![0, 0, 0, -1, -1, 0, 1, 0]
        (.split ![-1, 1, 0, -1, 0, -1, 0, 1]
          (.split coordinateRow48
            (coverLeaf0)
            (.split coordinateRow49
              (coverLeaf1)
              (coverLeaf2)))
          (.split coordinateRow49
            (coverLeaf3)
            (.split coordinateRow50
              (coverLeaf4)
              (coverLeaf5))))
        (.split coordinateRow50
          (.split coordinateRow51
            (coverLeaf6)
            (.split coordinateRow52
              (coverLeaf7)
              (coverLeaf8)))
          (.split ![0, 0, 0, 0, 1, -1, -1, 1]
            (coverLeaf9)
            (coverLeaf10))))
      (.split ![69, -131, 69, 69, 69, 269, -131, -131]
        (.split ![-1, 1, -1, -1, -1, -1, 0, 2]
          (.split coordinateRow48
            (coverLeaf11)
            (.split coordinateRow53
              (coverLeaf12)
              (coverLeaf13)))
          (.split coordinateRow52
            (.split coordinateRow51
              (coverLeaf14)
              (coverLeaf15))
            (.split ![-1, 1, -1, -1, -1, -1, 1, 1]
              (coverLeaf16)
              (coverLeaf17))))
        (.split coordinateRow53
          (.split coordinateRow48
            (coverLeaf18)
            (coverLeaf19))
          (.split ![-31, -31, -31, -31, -31, 169, -131, 69]
            (coverLeaf20)
            (.split ![-131, 69, -131, -131, -131, 69, -131, 269]
              (coverLeaf21)
              (coverLeaf22)))))⟩
/-- The list of simplices charged together as group 3 of the 8-atom cover, part 10. -/
def simplexGroup03 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex20, quadratureSimplex21, quadratureSimplex22, quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27, quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31, quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35]
/-- The list of simplices charged together as group 4 of the 8-atom cover, part 10. -/
def simplexGroup04 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex36, quadratureSimplex37, quadratureSimplex38, quadratureSimplex39, quadratureSimplex40, quadratureSimplex41, quadratureSimplex42, quadratureSimplex43, quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47, quadratureSimplex48, quadratureSimplex49, quadratureSimplex50, quadratureSimplex51]
/-- The list of simplices charged together as group 5 of the 8-atom cover, part 10. -/
def simplexGroup05 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex52, quadratureSimplex53, quadratureSimplex54, quadratureSimplex55, quadratureSimplex56, quadratureSimplex57, quadratureSimplex58, quadratureSimplex59, quadratureSimplex60, quadratureSimplex61, quadratureSimplex62, quadratureSimplex63, quadratureSimplex64, quadratureSimplex65, quadratureSimplex66, quadratureSimplex67]
/-- The list of simplices charged together as group 6 of the 8-atom cover, part 10. -/
def simplexGroup06 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex68, quadratureSimplex69, quadratureSimplex70, quadratureSimplex71, quadratureSimplex72, quadratureSimplex73, quadratureSimplex74, quadratureSimplex75, quadratureSimplex76, quadratureSimplex77, quadratureSimplex78, quadratureSimplex79]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 87 in the 8-atom cover, part 10. -/
def certificate87 : CubeRootPolytopeSimplexCertificate 7 :=
  ⟨rowAt 87, [.subset 43, .subset 76, .subset 52, .gapLower 0, .subset 81, .subset 51, .subset 129, .gapLower 4, .gapLower 2, .subset 71, .subset 29],
    (simplexGroup03 ++
      simplexGroup04 ++
      simplexGroup05 ++
      simplexGroup06),
    .split ![-1, 0, 0, -1, 0, 1, 0, 0]
      (.split coordinateRow156
        (.split coordinateRow157
          (.split coordinateRow158
            (.split coordinateRow159
              (coverLeaf23)
              (.split coordinateRow145
                (coverLeaf24)
                (coverLeaf25)))
            (.split coordinateRow159
              (coverLeaf26)
              (.split coordinateRow145
                (coverLeaf27)
                (coverLeaf28))))
          (.split ![0, 0, 1, -1, -1, 1, 0, 0]
            (.split coordinateRow145
              (.split coordinateRow159
                (coverLeaf29)
                (coverLeaf30))
              (.split coordinateRow160
                (coverLeaf31)
                (coverLeaf32)))
            (.split coordinateRow160
              (.split coordinateRow159
                (coverLeaf33)
                (coverLeaf34))
              (.split coordinateRow145
                (coverLeaf35)
                (coverLeaf36)))))
        (.split coordinateRow161
          (.split coordinateRow162
            (.split coordinateRow158
              (coverLeaf37)
              (coverLeaf38))
            (.split coordinateRow163
              (.split coordinateRow164
                (coverLeaf39)
                (coverLeaf40))
              (coverLeaf41)))
          (.split coordinateRow163
            (.split coordinateRow164
              (coverLeaf42)
              (.split coordinateRow165
                (coverLeaf43)
                (coverLeaf44)))
            (.split coordinateRow162
              (coverLeaf45)
              (coverLeaf46)))))
      (.split ![-1, 0, 0, -1, 1, 0, 0, 0]
        (.split coordinateRow156
          (.split coordinateRow157
            (.split coordinateRow158
              (.split coordinateRow159
                (.split coordinateRow166
                  (coverLeaf47)
                  (coverLeaf48))
                (coverLeaf49))
              (.split coordinateRow159
                (.split coordinateRow166
                  (coverLeaf50)
                  (coverLeaf51))
                (coverLeaf52)))
            (.split coordinateRow159
              (.split coordinateRow166
                (coverLeaf53)
                (coverLeaf54))
              (.split coordinateRow160
                (coverLeaf55)
                (coverLeaf56))))
          (.split coordinateRow161
            (.split coordinateRow162
              (.split coordinateRow158
                (coverLeaf57)
                (coverLeaf58))
              (.split coordinateRow164
                (coverLeaf59)
                (coverLeaf60)))
            (.split coordinateRow164
              (.split coordinateRow162
                (coverLeaf61)
                (coverLeaf62))
              (.split coordinateRow165
                (coverLeaf63)
                (coverLeaf64)))))
        (.split ![0, 0, 0, 1, -1, -1, 1, 0]
          (.split ![-131, 69, -131, -331, 269, 69, -131, 69]
            (.split ![131, -69, 131, 331, -69, -269, 131, -69]
              (.split coordinateRow158
                (coverLeaf65)
                (.split coordinateRow167
                  (coverLeaf66)
                  (coverLeaf67)))
              (.split coordinateRow158
                (coverLeaf68)
                (.split coordinateRow167
                  (coverLeaf69)
                  (coverLeaf70))))
            (.split coordinateRow167
              (.split coordinateRow158
                (coverLeaf71)
                (coverLeaf72))
              (.split ![131, -269, 131, 131, -69, -69, 131, -69]
                (coverLeaf73)
                (coverLeaf74))))
          (.split coordinateRow162
            (.split coordinateRow161
              (.split coordinateRow158
                (coverLeaf75)
                (coverLeaf76))
              (.split coordinateRow167
                (coverLeaf77)
                (coverLeaf78)))
            (.split coordinateRow158
              (.split coordinateRow161
                (coverLeaf79)
                (coverLeaf80))
              (.split coordinateRow167
                (coverLeaf81)
                (coverLeaf82))))))⟩
/-- The list of simplices charged together as group 7 of the 8-atom cover, part 10. -/
def simplexGroup07 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex80, quadratureSimplex81, quadratureSimplex82, quadratureSimplex83, quadratureSimplex84, quadratureSimplex85, quadratureSimplex86, quadratureSimplex87, quadratureSimplex88, quadratureSimplex89, quadratureSimplex90, quadratureSimplex91, quadratureSimplex92, quadratureSimplex93, quadratureSimplex94, quadratureSimplex95]
/-- The list of simplices charged together as group 8 of the 8-atom cover, part 10. -/
def simplexGroup08 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex96, quadratureSimplex97, quadratureSimplex98]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 88 in the 8-atom cover, part 10. -/
def certificate88 : CubeRootPolytopeSimplexCertificate 7 :=
  ⟨rowAt 88, [.subset 132, .subset 131, .subset 49, .subset 80, .gapLower 4, .subset 76, .subset 29, .gapLower 2, .subset 71, .gapLower 0],
    (simplexGroup07 ++
      simplexGroup08),
    .split ![0, 0, -1, 0, 0, 0, -1, 1]
      (.split ![131, -69, -69, 131, 131, -69, -269, 131]
        (.split ![-131, 69, 269, -131, -331, 69, 69, 69]
          (.split coordinateRow210
            (coverLeaf83)
            (coverLeaf84))
          (.split coordinateRow211
            (coverLeaf85)
            (coverLeaf86)))
        (.split coordinateRow211
          (.split coordinateRow210
            (coverLeaf87)
            (.split coordinateRow212
              (coverLeaf88)
              (coverLeaf89)))
          (.split coordinateRow212
            (coverLeaf90)
            (.split coordinateRow213
              (coverLeaf91)
              (coverLeaf92)))))
      (.split coordinateRow212
        (.split coordinateRow210
          (.split coordinateRow211
            (coverLeaf93)
            (coverLeaf94))
          (coverLeaf95))
        (.split ![0, 0, 0, -1, 0, 0, -1, 1]
          (.split coordinateRow211
            (coverLeaf96)
            (.split coordinateRow213
              (coverLeaf97)
              (coverLeaf98)))
          (.split ![0, 0, -1, -1, 0, 1, 0, 0]
            (coverLeaf99)
            (.split ![0, 0, -1, -1, 1, 0, 0, 0]
              (coverLeaf100)
              (coverLeaf101)))))⟩

end LeanGoldbach.CubeRootEightPolytopePart10
