/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Data02

namespace LeanGoldbach.CubeRootNinePolytopePart51

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 138 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex138 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow48, coordinateRow21, coordinateRow7, coordinateRow8],
       ![coordinateRow165, coordinateRow166, coordinateRow97, coordinateRow12, coordinateRow98, coordinateRow99, coordinateRow51, coordinateRow170, coordinateRow168], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 139 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex139 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow48, coordinateRow21, coordinateRow8, coordinateRow25],
       ![coordinateRow165, coordinateRow166, coordinateRow97, coordinateRow12, coordinateRow98, coordinateRow99, coordinateRow180, coordinateRow27, coordinateRow172], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 140 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex140 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow48, coordinateRow41, coordinateRow35, coordinateRow8],
       ![coordinateRow165, coordinateRow166, coordinateRow97, coordinateRow12, coordinateRow98, coordinateRow192, coordinateRow54, coordinateRow176, coordinateRow39], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 141 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex141 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow48, coordinateRow41, coordinateRow8, coordinateRow25],
       ![coordinateRow165, coordinateRow166, coordinateRow97, coordinateRow12, coordinateRow98, coordinateRow192, coordinateRow182, coordinateRow177, coordinateRow178], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 142 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex142 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow48, coordinateRow21, coordinateRow41, coordinateRow25],
       ![coordinateRow165, coordinateRow166, coordinateRow97, coordinateRow12, coordinateRow98, coordinateRow100, coordinateRow183, coordinateRow58, coordinateRow184], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 143 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex143 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow21, coordinateRow82, coordinateRow41, coordinateRow75],
       ![coordinateRow165, coordinateRow166, coordinateRow97, coordinateRow12, coordinateRow101, coordinateRow73, coordinateRow196, coordinateRow187, coordinateRow190], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 144 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex144 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow21, coordinateRow82, coordinateRow41, coordinateRow25],
       ![coordinateRow165, coordinateRow166, coordinateRow97, coordinateRow12, coordinateRow101, coordinateRow200, coordinateRow90, coordinateRow88, coordinateRow193], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 145 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex145 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow48, coordinateRow21, coordinateRow41, coordinateRow75],
       ![coordinateRow165, coordinateRow166, coordinateRow97, coordinateRow12, ![(mkRat (-2000) 3), (mkRat (-2000) 3), (mkRat (-1000) 3), 0, (mkRat 1000 3), (mkRat 1000 3), 0, 0, 0], ![0, 0, 150, 300, -150, -150, 0, 0, 0], coordinateRow73, coordinateRow187, ![(mkRat 2300 3), 0, (mkRat (-1150) 3), 0, (mkRat 1150 3), (mkRat (-1150) 3), 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 146 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex146 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow48, coordinateRow21, coordinateRow65, coordinateRow41, coordinateRow75],
       ![coordinateRow165, coordinateRow166, coordinateRow97, ![-600, -600, -300, 0, 300, 300, 0, -300, 300], coordinateRow56, coordinateRow73, ![1000, 1000, 500, 0, -500, -500, 0, 0, 0], coordinateRow187, coordinateRow102], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 147 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex147 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow64, coordinateRow33, coordinateRow41, coordinateRow75],
       ![coordinateRow165, coordinateRow166, coordinateRow154, coordinateRow201, coordinateRow67, coordinateRow105, coordinateRow106, ![(mkRat (-3200) 3), 0, 0, (mkRat 1600 3), (mkRat (-1600) 3), (mkRat 1600 3), 0, (mkRat (-1600) 3), (mkRat 1600 3)], coordinateRow202], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 148 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex148 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow64, coordinateRow33, coordinateRow79, coordinateRow75],
       ![coordinateRow165, coordinateRow166, coordinateRow154, coordinateRow201, coordinateRow67, coordinateRow105, coordinateRow191, ![(mkRat 1900 3), 0, 0, (mkRat (-950) 3), (mkRat 950 3), (mkRat (-950) 3), 0, (mkRat 950 3), (mkRat (-950) 3)], coordinateRow81], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 149 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex149 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow64, coordinateRow65, coordinateRow41, coordinateRow75],
       ![coordinateRow165, coordinateRow166, coordinateRow154, coordinateRow201, coordinateRow67, coordinateRow68, coordinateRow108, coordinateRow187, coordinateRow202], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 150 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex150 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow21, coordinateRow65, coordinateRow41, coordinateRow75],
       ![coordinateRow165, coordinateRow166, coordinateRow154, coordinateRow201, coordinateRow63, coordinateRow71, coordinateRow109, coordinateRow187, coordinateRow202], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 151 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex151 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow2, coordinateRow4, coordinateRow48, coordinateRow21, coordinateRow65, coordinateRow41, coordinateRow75],
       ![coordinateRow165, coordinateRow166, coordinateRow154, ![(mkRat 700 3), (mkRat 700 3), (mkRat 350 3), 0, (mkRat (-350) 3), (mkRat (-350) 3), 0, (mkRat 350 3), (mkRat (-350) 3)], coordinateRow56, coordinateRow73, coordinateRow109, coordinateRow187, coordinateRow202], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 152 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex152 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow203, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow165, coordinateRow204, coordinateRow11, coordinateRow12, coordinateRow205, coordinateRow206, coordinateRow207, coordinateRow167, coordinateRow168], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 153 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex153 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow203, coordinateRow5, coordinateRow6, coordinateRow17, coordinateRow8],
       ![coordinateRow165, coordinateRow204, coordinateRow11, coordinateRow12, coordinateRow205, coordinateRow206, ![0, 0, 400, 800, -400, -400, 0, 0, 0], coordinateRow169, coordinateRow20], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 154 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex154 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow203, coordinateRow5, coordinateRow21, coordinateRow7, coordinateRow8],
       ![coordinateRow165, coordinateRow204, coordinateRow11, coordinateRow12, coordinateRow205, coordinateRow208, coordinateRow209, coordinateRow210, coordinateRow168], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 155 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex155 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow203, coordinateRow5, coordinateRow21, coordinateRow8, coordinateRow25],
       ![coordinateRow165, coordinateRow204, coordinateRow11, coordinateRow12, coordinateRow205, coordinateRow208, coordinateRow171, coordinateRow211, coordinateRow212], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 156 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex156 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow203, coordinateRow5, coordinateRow17, coordinateRow8, coordinateRow25],
       ![coordinateRow165, coordinateRow204, coordinateRow11, coordinateRow12, coordinateRow205, coordinateRow192, coordinateRow169, ![0, 0, 0, 2400, -800, -800, 0, 0, 0], coordinateRow212], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 157 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex157 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow203, coordinateRow5, coordinateRow17, coordinateRow30, coordinateRow25],
       ![coordinateRow165, coordinateRow204, coordinateRow11, coordinateRow12, coordinateRow205, coordinateRow192, coordinateRow213, ![0, 0, 0, -1900, (mkRat 1900 3), (mkRat 1900 3), 0, 0, 0], coordinateRow32], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 158 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex158 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow203, coordinateRow5, coordinateRow21, coordinateRow214, coordinateRow25],
       ![coordinateRow165, coordinateRow204, coordinateRow11, coordinateRow12, coordinateRow215, coordinateRow208, coordinateRow171, coordinateRow216, coordinateRow217], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 159 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex159 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow203, coordinateRow5, coordinateRow214, coordinateRow30, coordinateRow25],
       ![coordinateRow165, coordinateRow204, coordinateRow11, coordinateRow12, coordinateRow215, coordinateRow192, coordinateRow216, coordinateRow218, coordinateRow32], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 160 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex160 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow203, coordinateRow21, coordinateRow7, coordinateRow8],
       ![coordinateRow165, coordinateRow204, coordinateRow97, coordinateRow12, coordinateRow98, coordinateRow205, coordinateRow219, coordinateRow210, coordinateRow168], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 161 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex161 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow203, coordinateRow21, coordinateRow8, coordinateRow25],
       ![coordinateRow165, coordinateRow204, coordinateRow97, coordinateRow12, coordinateRow98, coordinateRow205, coordinateRow200, coordinateRow211, coordinateRow212], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 162 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex162 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow203, coordinateRow21, coordinateRow214, coordinateRow25],
       ![coordinateRow165, coordinateRow204, coordinateRow97, coordinateRow12, coordinateRow98, coordinateRow215, coordinateRow200, coordinateRow216, coordinateRow217], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 163 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex163 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow21, coordinateRow214, coordinateRow82, coordinateRow25],
       ![coordinateRow165, coordinateRow204, coordinateRow97, coordinateRow12, coordinateRow101, coordinateRow200, coordinateRow220, coordinateRow90, coordinateRow217], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 164 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex164 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow214, coordinateRow74, coordinateRow82, coordinateRow25],
       ![coordinateRow165, coordinateRow204, coordinateRow76, coordinateRow12, coordinateRow192, coordinateRow220, coordinateRow194, coordinateRow195, coordinateRow217], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 165 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex165 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow214, coordinateRow74, coordinateRow30, coordinateRow25],
       ![coordinateRow165, coordinateRow204, coordinateRow76, coordinateRow12, coordinateRow192, coordinateRow220, coordinateRow85, coordinateRow218, coordinateRow32], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 166 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex166 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow21, coordinateRow214, coordinateRow82, coordinateRow25],
       ![coordinateRow165, coordinateRow204, coordinateRow76, coordinateRow12, coordinateRow63, coordinateRow197, coordinateRow220, coordinateRow90, coordinateRow217], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 167 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex167 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow48, coordinateRow7, coordinateRow8],
       ![coordinateRow165, coordinateRow222, coordinateRow223, coordinateRow11, coordinateRow12, coordinateRow49, coordinateRow50, coordinateRow224, coordinateRow168], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 168 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex168 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow48, coordinateRow35, coordinateRow8],
       ![coordinateRow165, coordinateRow222, coordinateRow223, coordinateRow11, coordinateRow12, coordinateRow49, coordinateRow181, coordinateRow225, coordinateRow39], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 169 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex169 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow165, coordinateRow222, coordinateRow223, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow226, coordinateRow167, coordinateRow168], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 170 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex170 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow17, coordinateRow8],
       ![coordinateRow165, coordinateRow222, coordinateRow223, coordinateRow11, coordinateRow12, coordinateRow13, ![-400, 400, 0, 0, 400, -400, 0, 0, 0], coordinateRow169, coordinateRow20], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 171 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex171 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow34, coordinateRow35, coordinateRow8],
       ![coordinateRow165, coordinateRow222, coordinateRow223, coordinateRow11, coordinateRow12, coordinateRow174, ![0, 0, (mkRat 1700 3), (mkRat (-1700) 3), (mkRat (-1700) 3), (mkRat 1700 3), 0, 0, 0], coordinateRow38, coordinateRow39], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 172 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex172 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow34, coordinateRow17, coordinateRow8],
       ![coordinateRow165, coordinateRow222, coordinateRow223, coordinateRow11, coordinateRow12, coordinateRow174, ![(mkRat 1700 3), (mkRat (-1700) 3), 0, 0, (mkRat (-1700) 3), (mkRat 1700 3), 0, 0, 0], coordinateRow40, coordinateRow20], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 173 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex173 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow48, coordinateRow7, coordinateRow8],
       ![coordinateRow165, coordinateRow222, coordinateRow223, coordinateRow97, coordinateRow12, coordinateRow98, coordinateRow99, coordinateRow224, coordinateRow168], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 174 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex174 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow48, coordinateRow35, coordinateRow8],
       ![coordinateRow165, coordinateRow222, coordinateRow223, coordinateRow97, coordinateRow12, coordinateRow98, coordinateRow192, coordinateRow225, coordinateRow39], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 175 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex175 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow203, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow165, coordinateRow222, coordinateRow227, coordinateRow11, coordinateRow12, coordinateRow205, coordinateRow228, coordinateRow167, coordinateRow168], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 176 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex176 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow203, coordinateRow6, coordinateRow17, coordinateRow8],
       ![coordinateRow165, coordinateRow222, coordinateRow227, coordinateRow11, coordinateRow12, coordinateRow205, ![0, 400, 0, 400, 0, -400, 0, 0, 0], coordinateRow169, coordinateRow20], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 177 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex177 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow164, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow203, coordinateRow7, coordinateRow8],
       ![coordinateRow165, coordinateRow222, coordinateRow227, coordinateRow97, coordinateRow12, coordinateRow98, coordinateRow205, ![0, (mkRat 1400 3), 0, (mkRat 1400 3), 0, (mkRat (-1400) 3), 0, 0, 0], coordinateRow168], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 178 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex178 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow21, coordinateRow7, coordinateRow110],
       ![coordinateRow230, coordinateRow111, coordinateRow231, coordinateRow232, coordinateRow12, coordinateRow113, coordinateRow233, coordinateRow234, coordinateRow115], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 179 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex179 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow21, coordinateRow116, coordinateRow110],
       ![coordinateRow230, coordinateRow111, coordinateRow231, coordinateRow232, coordinateRow12, coordinateRow113, coordinateRow117, coordinateRow235, coordinateRow236], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 180 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex180 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow110],
       ![coordinateRow230, coordinateRow111, coordinateRow231, coordinateRow232, coordinateRow12, coordinateRow206, coordinateRow237, coordinateRow119, coordinateRow115], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 181 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex181 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow6, coordinateRow110, coordinateRow120],
       ![coordinateRow230, coordinateRow111, coordinateRow231, coordinateRow232, coordinateRow12, coordinateRow206, coordinateRow238, coordinateRow121, coordinateRow122], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 182 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex182 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow123, coordinateRow116, coordinateRow110],
       ![coordinateRow230, coordinateRow111, coordinateRow231, coordinateRow232, coordinateRow12, coordinateRow67, coordinateRow124, coordinateRow239, coordinateRow236], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 183 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex183 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow123, coordinateRow110, coordinateRow120],
       ![coordinateRow230, coordinateRow111, coordinateRow231, coordinateRow232, coordinateRow12, coordinateRow67, coordinateRow240, coordinateRow121, coordinateRow241], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 184 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex184 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow74, coordinateRow82, coordinateRow116],
       ![coordinateRow230, coordinateRow111, coordinateRow231, coordinateRow242, coordinateRow12, coordinateRow67, coordinateRow243, coordinateRow244, coordinateRow245], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 185 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex185 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow74, coordinateRow123, coordinateRow116],
       ![coordinateRow230, coordinateRow111, coordinateRow231, coordinateRow242, coordinateRow12, coordinateRow67, coordinateRow141, coordinateRow124, coordinateRow70], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 186 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex186 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow21, coordinateRow82, coordinateRow116],
       ![coordinateRow230, coordinateRow111, coordinateRow231, coordinateRow242, coordinateRow12, ![0, 300, 0, -600, 300, 0, 0, 0, 0], coordinateRow246, coordinateRow143, coordinateRow245], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 187 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex187 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow21, coordinateRow7, coordinateRow110],
       ![coordinateRow230, coordinateRow111, coordinateRow231, coordinateRow97, coordinateRow12, coordinateRow247, coordinateRow219, coordinateRow234, coordinateRow115], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 188 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex188 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow21, coordinateRow116, coordinateRow110],
       ![coordinateRow230, coordinateRow111, coordinateRow231, coordinateRow97, coordinateRow12, coordinateRow247, coordinateRow73, coordinateRow235, coordinateRow236], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 189 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex189 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow21, coordinateRow82, coordinateRow116],
       ![coordinateRow230, coordinateRow111, coordinateRow231, coordinateRow97, coordinateRow12, ![0, (mkRat (-2000) 3), 0, (mkRat 4000 3), (mkRat (-2000) 3), 0, 0, 0, 0], coordinateRow73, coordinateRow143, coordinateRow245], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 190 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex190 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow248, coordinateRow5, coordinateRow21, coordinateRow7, coordinateRow110],
       ![coordinateRow230, coordinateRow111, coordinateRow249, coordinateRow12, coordinateRow250, coordinateRow251, coordinateRow233, coordinateRow234, coordinateRow115], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 191 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex191 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow248, coordinateRow5, coordinateRow21, coordinateRow116, coordinateRow110],
       ![coordinateRow230, coordinateRow111, coordinateRow249, coordinateRow12, coordinateRow250, coordinateRow251, coordinateRow117, coordinateRow235, coordinateRow236], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 192 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex192 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow248, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow110],
       ![coordinateRow230, coordinateRow111, coordinateRow249, coordinateRow12, coordinateRow250, coordinateRow252, coordinateRow237, coordinateRow119, coordinateRow115], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 193 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex193 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow248, coordinateRow5, coordinateRow6, coordinateRow110, coordinateRow120],
       ![coordinateRow230, coordinateRow111, coordinateRow249, coordinateRow12, coordinateRow250, coordinateRow252, coordinateRow238, coordinateRow121, coordinateRow122], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 194 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex194 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow248, coordinateRow5, coordinateRow123, coordinateRow116, coordinateRow110],
       ![coordinateRow230, coordinateRow111, coordinateRow249, coordinateRow12, coordinateRow250, coordinateRow253, coordinateRow124, coordinateRow239, coordinateRow236], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 195 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex195 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow248, coordinateRow5, coordinateRow123, coordinateRow110, coordinateRow120],
       ![coordinateRow230, coordinateRow111, coordinateRow249, coordinateRow12, coordinateRow250, coordinateRow253, coordinateRow240, coordinateRow121, coordinateRow241], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 196 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex196 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow248, coordinateRow254, coordinateRow6, coordinateRow7, coordinateRow110],
       ![coordinateRow230, coordinateRow111, coordinateRow249, coordinateRow12, coordinateRow255, coordinateRow256, coordinateRow257, coordinateRow119, coordinateRow115], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 197 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex197 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow248, coordinateRow254, coordinateRow6, coordinateRow110, coordinateRow120],
       ![coordinateRow230, coordinateRow111, coordinateRow249, coordinateRow12, coordinateRow255, coordinateRow256, ![-138, 262, -138, 262, -538, -138, 262, 262, -138], coordinateRow121, coordinateRow122], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 198 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex198 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow248, coordinateRow254, coordinateRow258, coordinateRow110, coordinateRow120],
       ![coordinateRow230, coordinateRow111, coordinateRow249, coordinateRow12, coordinateRow255, ![(mkRat (-1600) 3), 0, (mkRat 1600 3), (mkRat 1600 3), (mkRat (-1600) 3), 0, 0, 0, 0], ![(mkRat 483 2), (mkRat (-917) 2), (mkRat 483 2), (mkRat (-917) 2), (mkRat 1883 2), (mkRat 483 2), (mkRat (-917) 2), (mkRat (-917) 2), (mkRat 483 2)], coordinateRow121, coordinateRow259], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 199 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex199 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow248, coordinateRow260, coordinateRow123, coordinateRow116, coordinateRow110],
       ![coordinateRow230, coordinateRow111, coordinateRow249, coordinateRow12, coordinateRow261, coordinateRow262, ![(mkRat 917 3), (mkRat 917 3), (mkRat 917 3), -161, -161, -161, -161, (mkRat 917 3), -161], coordinateRow239, coordinateRow236], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 200 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex200 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow248, coordinateRow260, coordinateRow123, coordinateRow110, coordinateRow120],
       ![coordinateRow230, coordinateRow111, coordinateRow249, coordinateRow12, coordinateRow261, coordinateRow262, ![(mkRat 917 3), (mkRat 917 3), (mkRat (-1883) 3), -161, -161, -161, (mkRat 917 3), (mkRat 917 3), -161], coordinateRow121, coordinateRow241], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 201 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex201 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow248, coordinateRow260, coordinateRow258, coordinateRow110, coordinateRow120],
       ![coordinateRow230, coordinateRow111, coordinateRow249, coordinateRow12, coordinateRow261, ![600, 0, -600, -600, 600, 0, 0, 0, 0], ![(mkRat (-917) 2), (mkRat (-917) 2), (mkRat 1883 2), (mkRat 483 2), (mkRat 483 2), (mkRat 483 2), (mkRat (-917) 2), (mkRat (-917) 2), (mkRat 483 2)], coordinateRow121, coordinateRow259], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 202 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex202 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow2, coordinateRow3, coordinateRow203, coordinateRow5, coordinateRow6, coordinateRow7],
       ![coordinateRow230, coordinateRow111, coordinateRow263, coordinateRow232, coordinateRow12, coordinateRow264, coordinateRow206, coordinateRow237, coordinateRow265], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 203 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex203 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow2, coordinateRow3, coordinateRow203, coordinateRow5, coordinateRow21, coordinateRow7],
       ![coordinateRow230, coordinateRow111, coordinateRow263, coordinateRow232, coordinateRow12, coordinateRow264, coordinateRow113, coordinateRow233, coordinateRow266], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 204 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex204 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow2, coordinateRow3, coordinateRow203, coordinateRow5, coordinateRow21, coordinateRow214],
       ![coordinateRow230, coordinateRow111, coordinateRow263, coordinateRow232, coordinateRow12, coordinateRow215, coordinateRow113, coordinateRow134, coordinateRow267], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 205 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex205 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow203, coordinateRow21, coordinateRow7],
       ![coordinateRow230, coordinateRow111, coordinateRow263, coordinateRow97, coordinateRow12, coordinateRow247, coordinateRow264, coordinateRow219, coordinateRow266], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 206 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex206 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow203, coordinateRow21, coordinateRow214],
       ![coordinateRow230, coordinateRow111, coordinateRow263, coordinateRow97, coordinateRow12, coordinateRow247, coordinateRow215, coordinateRow52, coordinateRow267], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 207 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex207 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow21, coordinateRow214, coordinateRow82],
       ![coordinateRow230, coordinateRow111, coordinateRow263, coordinateRow97, coordinateRow12, ![(mkRat (-2000) 3), (mkRat (-2000) 3), 0, (mkRat 4000 3), (mkRat (-4000) 3), 0, (mkRat 2000 3), 0, 0], coordinateRow52, coordinateRow80, coordinateRow90], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 208 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex208 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow21, coordinateRow214, coordinateRow82],
       ![coordinateRow230, coordinateRow111, coordinateRow263, coordinateRow268, coordinateRow12, ![300, 300, 0, -600, 600, 0, -300, 0, 0], coordinateRow246, coordinateRow80, coordinateRow90], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 209 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex209 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow214, coordinateRow74, coordinateRow82],
       ![coordinateRow230, coordinateRow111, coordinateRow263, coordinateRow268, coordinateRow12, coordinateRow29, coordinateRow80, coordinateRow243, coordinateRow269], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 210 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex210 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow248, coordinateRow5, coordinateRow74, coordinateRow82, coordinateRow116],
       ![coordinateRow230, coordinateRow111, coordinateRow270, coordinateRow12, coordinateRow271, coordinateRow272, coordinateRow243, coordinateRow244, coordinateRow245], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 211 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex211 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow248, coordinateRow5, coordinateRow74, coordinateRow123, coordinateRow116],
       ![coordinateRow230, coordinateRow111, coordinateRow270, coordinateRow12, coordinateRow271, coordinateRow272, coordinateRow141, coordinateRow124, coordinateRow70], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 212 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex212 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow248, coordinateRow5, coordinateRow21, coordinateRow82, coordinateRow116],
       ![coordinateRow230, coordinateRow111, coordinateRow270, coordinateRow12, coordinateRow271, coordinateRow251, coordinateRow246, coordinateRow143, coordinateRow245], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 213 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex213 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow248, coordinateRow260, coordinateRow74, coordinateRow82, coordinateRow116],
       ![coordinateRow230, coordinateRow111, coordinateRow270, coordinateRow12, coordinateRow261, coordinateRow273, coordinateRow274, ![(mkRat (-2227) 6), (mkRat (-2227) 6), (mkRat (-5627) 6), (mkRat (-2227) 6), (mkRat 391 2), (mkRat 391 2), (mkRat 4573 6), (mkRat (-2227) 6), (mkRat 391 2)], ![(mkRat 1048 3), (mkRat 1048 3), (mkRat 1048 3), (mkRat 2648 3), -184, -184, (mkRat (-2152) 3), (mkRat 1048 3), -184]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 214 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex214 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow248, coordinateRow260, coordinateRow74, coordinateRow123, coordinateRow116],
       ![coordinateRow230, coordinateRow111, coordinateRow270, coordinateRow12, coordinateRow261, coordinateRow273, coordinateRow141, ![(mkRat 917 3), (mkRat 917 3), (mkRat 2317 3), (mkRat 917 3), -161, -161, (mkRat (-1883) 3), (mkRat 917 3), -161], coordinateRow70], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 215 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex215 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow248, coordinateRow260, coordinateRow275, coordinateRow74, coordinateRow82],
       ![coordinateRow230, coordinateRow111, coordinateRow270, coordinateRow12, coordinateRow261, coordinateRow138, ![(mkRat (-2489) 6), (mkRat (-2489) 6), (mkRat (-2489) 6), (mkRat (-6289) 6), (mkRat 437 2), (mkRat 437 2), (mkRat 5111 6), (mkRat (-2489) 6), (mkRat 437 2)], coordinateRow274, coordinateRow269], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 216 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex216 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow248, coordinateRow5, coordinateRow21, coordinateRow214, coordinateRow82],
       ![coordinateRow230, coordinateRow111, coordinateRow270, coordinateRow12, coordinateRow276, coordinateRow251, coordinateRow246, coordinateRow80, coordinateRow90], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 217 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex217 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow248, coordinateRow5, coordinateRow214, coordinateRow74, coordinateRow82],
       ![coordinateRow230, coordinateRow111, coordinateRow270, coordinateRow12, coordinateRow276, coordinateRow272, coordinateRow80, coordinateRow243, coordinateRow269], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 218 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex218 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow248, coordinateRow214, coordinateRow275, coordinateRow74, coordinateRow82],
       ![coordinateRow230, coordinateRow111, coordinateRow270, coordinateRow12, ![0, (mkRat 1300 3), 0, 0, (mkRat 1300 3), 0, (mkRat (-1300) 3), 0, 0], coordinateRow80, coordinateRow277, coordinateRow274, coordinateRow269], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 219 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex219 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow203, coordinateRow248, coordinateRow5, coordinateRow6, coordinateRow7],
       ![coordinateRow230, coordinateRow111, coordinateRow278, coordinateRow12, coordinateRow264, coordinateRow250, coordinateRow252, coordinateRow237, coordinateRow265], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 220 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex220 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow203, coordinateRow248, coordinateRow5, coordinateRow21, coordinateRow7],
       ![coordinateRow230, coordinateRow111, coordinateRow278, coordinateRow12, coordinateRow264, coordinateRow250, coordinateRow251, coordinateRow233, coordinateRow266], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 221 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex221 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow203, coordinateRow248, coordinateRow254, coordinateRow6, coordinateRow7],
       ![coordinateRow230, coordinateRow111, coordinateRow278, coordinateRow12, coordinateRow264, coordinateRow255, coordinateRow256, coordinateRow257, coordinateRow265], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 222 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex222 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow203, coordinateRow248, coordinateRow5, coordinateRow21, coordinateRow214],
       ![coordinateRow230, coordinateRow111, coordinateRow278, coordinateRow12, coordinateRow215, coordinateRow250, coordinateRow251, coordinateRow134, coordinateRow267], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 223 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex223 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow203, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow230, coordinateRow279, coordinateRow11, coordinateRow12, coordinateRow205, coordinateRow206, coordinateRow207, ![0, 0, (mkRat (-1400) 3), 0, (mkRat 2800 3), 0, (mkRat (-1400) 3), 0, 0], coordinateRow280], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 224 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex224 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow203, coordinateRow5, coordinateRow6, coordinateRow17, coordinateRow8],
       ![coordinateRow230, coordinateRow279, coordinateRow11, coordinateRow12, coordinateRow205, coordinateRow206, coordinateRow281, coordinateRow282, coordinateRow20], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 225 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex225 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow203, coordinateRow5, coordinateRow21, coordinateRow7, coordinateRow8],
       ![coordinateRow230, coordinateRow279, coordinateRow11, coordinateRow12, coordinateRow205, coordinateRow208, coordinateRow209, coordinateRow266, coordinateRow280], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 226 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex226 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow203, coordinateRow5, coordinateRow21, coordinateRow8, coordinateRow25],
       ![coordinateRow230, coordinateRow279, coordinateRow11, coordinateRow12, coordinateRow205, coordinateRow208, coordinateRow283, coordinateRow211, coordinateRow284], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 227 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex227 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow203, coordinateRow5, coordinateRow17, coordinateRow8, coordinateRow25],
       ![coordinateRow230, coordinateRow279, coordinateRow11, coordinateRow12, coordinateRow205, coordinateRow29, coordinateRow282, ![0, 0, 0, 1600, 0, 0, -800, 0, 0], coordinateRow284], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 228 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex228 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow203, coordinateRow5, coordinateRow17, coordinateRow30, coordinateRow25],
       ![coordinateRow230, coordinateRow279, coordinateRow11, coordinateRow12, coordinateRow205, coordinateRow29, coordinateRow213, ![0, 0, 0, (mkRat (-3800) 3), 0, 0, (mkRat 1900 3), 0, 0], coordinateRow32], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 229 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex229 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow203, coordinateRow5, coordinateRow21, coordinateRow214, coordinateRow25],
       ![coordinateRow230, coordinateRow279, coordinateRow11, coordinateRow12, coordinateRow215, coordinateRow208, coordinateRow283, coordinateRow216, coordinateRow285], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 230 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex230 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow203, coordinateRow5, coordinateRow214, coordinateRow30, coordinateRow25],
       ![coordinateRow230, coordinateRow279, coordinateRow11, coordinateRow12, coordinateRow215, coordinateRow29, coordinateRow216, coordinateRow286, coordinateRow32], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 231 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex231 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow203, coordinateRow21, coordinateRow7, coordinateRow8],
       ![coordinateRow230, coordinateRow279, coordinateRow97, coordinateRow12, coordinateRow98, coordinateRow205, coordinateRow219, coordinateRow266, coordinateRow280], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 232 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex232 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow203, coordinateRow21, coordinateRow8, coordinateRow25],
       ![coordinateRow230, coordinateRow279, coordinateRow97, coordinateRow12, coordinateRow98, coordinateRow205, coordinateRow52, coordinateRow211, coordinateRow284], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 233 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex233 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow203, coordinateRow21, coordinateRow214, coordinateRow25],
       ![coordinateRow230, coordinateRow279, coordinateRow97, coordinateRow12, coordinateRow98, coordinateRow215, coordinateRow52, coordinateRow216, coordinateRow285], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 234 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex234 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow21, coordinateRow214, coordinateRow82, coordinateRow25],
       ![coordinateRow230, coordinateRow279, coordinateRow97, coordinateRow12, coordinateRow101, coordinateRow52, coordinateRow220, coordinateRow90, coordinateRow285], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 235 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex235 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow214, coordinateRow74, coordinateRow82, coordinateRow25],
       ![coordinateRow230, coordinateRow279, coordinateRow76, coordinateRow12, coordinateRow29, coordinateRow220, ![500, 0, 0, -500, -500, 0, 500, 0, 0], ![0, 0, (mkRat (-1700) 3), 0, (mkRat 3400 3), 0, (mkRat (-1700) 3), 0, 0], coordinateRow285], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 236 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex236 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow214, coordinateRow74, coordinateRow30, coordinateRow25],
       ![coordinateRow230, coordinateRow279, coordinateRow76, coordinateRow12, coordinateRow29, coordinateRow220, coordinateRow85, coordinateRow286, coordinateRow32], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 237 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex237 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow21, coordinateRow214, coordinateRow82, coordinateRow25],
       ![coordinateRow230, coordinateRow279, coordinateRow76, coordinateRow12, coordinateRow63, ![(mkRat (-1100) 3), 0, 0, (mkRat 1100 3), (mkRat 1100 3), 0, (mkRat (-1100) 3), 0, 0], coordinateRow220, coordinateRow90, coordinateRow285], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 238 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex238 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow33, coordinateRow34, coordinateRow35, coordinateRow8],
       ![coordinateRow287, coordinateRow288, coordinateRow289, coordinateRow11, coordinateRow12, coordinateRow37, ![(mkRat (-1700) 3), 0, (mkRat 3400 3), 0, (mkRat (-1700) 3), 0, 0, 0, 0], coordinateRow38, coordinateRow39], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 239 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex239 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow33, coordinateRow34, coordinateRow17, coordinateRow8],
       ![coordinateRow287, coordinateRow288, coordinateRow289, coordinateRow11, coordinateRow12, coordinateRow37, ![0, (mkRat (-1700) 3), (mkRat 1700 3), (mkRat 1700 3), (mkRat (-1700) 3), 0, 0, 0, 0], coordinateRow40, coordinateRow20], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 240 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex240 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow33, coordinateRow41, coordinateRow35, coordinateRow8],
       ![coordinateRow287, coordinateRow288, coordinateRow289, coordinateRow11, coordinateRow12, coordinateRow290, ![(mkRat 1600 3), 0, (mkRat (-3200) 3), 0, (mkRat 1600 3), 0, 0, 0, 0], coordinateRow291, coordinateRow39], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 241 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex241 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow33, coordinateRow41, coordinateRow8, coordinateRow25],
       ![coordinateRow287, coordinateRow288, coordinateRow289, coordinateRow11, coordinateRow12, coordinateRow290, coordinateRow44, coordinateRow292, coordinateRow293], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 242 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex242 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow33, coordinateRow17, coordinateRow8, coordinateRow25],
       ![coordinateRow287, coordinateRow288, coordinateRow289, coordinateRow11, coordinateRow12, coordinateRow87, coordinateRow40, coordinateRow294, coordinateRow293], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 243 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex243 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow33, coordinateRow17, coordinateRow30, coordinateRow25],
       ![coordinateRow287, coordinateRow288, coordinateRow289, coordinateRow11, coordinateRow12, coordinateRow87, ![(mkRat (-2200) 3), 0, (mkRat 2200 3), (mkRat 2200 3), (mkRat (-2200) 3), 0, 0, 0, 0], coordinateRow295, coordinateRow32], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 244 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex244 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow41, coordinateRow35, coordinateRow8],
       ![coordinateRow287, coordinateRow288, coordinateRow289, coordinateRow97, coordinateRow12, coordinateRow98, coordinateRow54, coordinateRow291, coordinateRow39], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 245 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex245 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow41, coordinateRow8, coordinateRow25],
       ![coordinateRow287, coordinateRow288, coordinateRow289, coordinateRow97, coordinateRow12, coordinateRow98, coordinateRow88, coordinateRow292, coordinateRow293], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 246 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex246 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow82, coordinateRow41, coordinateRow25],
       ![coordinateRow287, coordinateRow288, coordinateRow289, coordinateRow97, coordinateRow12, coordinateRow101, coordinateRow90, coordinateRow88, coordinateRow296], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 247 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex247 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow74, coordinateRow33, coordinateRow41, coordinateRow25],
       ![coordinateRow287, coordinateRow288, coordinateRow289, coordinateRow76, coordinateRow12, coordinateRow85, coordinateRow290, coordinateRow44, coordinateRow296], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 248 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex248 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow74, coordinateRow33, coordinateRow30, coordinateRow25],
       ![coordinateRow287, coordinateRow288, coordinateRow289, coordinateRow76, coordinateRow12, coordinateRow85, coordinateRow87, ![(mkRat (-1900) 3), (mkRat 1900 3), (mkRat 1900 3), (mkRat (-1900) 3), 0, 0, 0, 0, 0], coordinateRow32], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 249 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex249 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow74, coordinateRow82, coordinateRow41, coordinateRow25],
       ![coordinateRow287, coordinateRow288, coordinateRow289, coordinateRow76, coordinateRow12, coordinateRow297, coordinateRow298, coordinateRow88, coordinateRow296], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 250 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex250 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow203, coordinateRow214, coordinateRow25],
       ![coordinateRow287, coordinateRow288, coordinateRow299, coordinateRow97, coordinateRow12, coordinateRow98, coordinateRow215, coordinateRow216, coordinateRow300], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 251 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex251 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow203, coordinateRow8, coordinateRow25],
       ![coordinateRow287, coordinateRow288, coordinateRow299, coordinateRow97, coordinateRow12, coordinateRow98, coordinateRow205, coordinateRow211, coordinateRow293], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 252 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex252 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow214, coordinateRow82, coordinateRow25],
       ![coordinateRow287, coordinateRow288, coordinateRow299, coordinateRow97, coordinateRow12, coordinateRow101, coordinateRow220, coordinateRow90, coordinateRow300], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 253 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex253 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow203, coordinateRow17, coordinateRow8, coordinateRow25],
       ![coordinateRow287, coordinateRow288, coordinateRow299, coordinateRow11, coordinateRow12, coordinateRow205, coordinateRow301, coordinateRow294, coordinateRow293], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 254 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex254 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow203, coordinateRow17, coordinateRow30, coordinateRow25],
       ![coordinateRow287, coordinateRow288, coordinateRow299, coordinateRow11, coordinateRow12, coordinateRow205, coordinateRow213, coordinateRow295, coordinateRow32], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 255 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex255 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow203, coordinateRow214, coordinateRow30, coordinateRow25],
       ![coordinateRow287, coordinateRow288, coordinateRow299, coordinateRow11, coordinateRow12, coordinateRow215, coordinateRow216, coordinateRow302, coordinateRow32], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 256 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex256 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow214, coordinateRow74, coordinateRow82, coordinateRow25],
       ![coordinateRow287, coordinateRow288, coordinateRow299, coordinateRow76, coordinateRow12, coordinateRow220, coordinateRow297, coordinateRow298, coordinateRow300], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 257 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex257 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow214, coordinateRow74, coordinateRow30, coordinateRow25],
       ![coordinateRow287, coordinateRow288, coordinateRow299, coordinateRow76, coordinateRow12, coordinateRow220, coordinateRow85, coordinateRow302, coordinateRow32], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 258 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex258 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow164, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow34, coordinateRow35, coordinateRow8],
       ![coordinateRow287, coordinateRow288, coordinateRow303, coordinateRow223, coordinateRow11, coordinateRow12, ![0, (mkRat 1700 3), (mkRat 1700 3), 0, (mkRat (-1700) 3), 0, 0, 0, 0], coordinateRow38, coordinateRow39], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 259 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex259 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow164, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow34, coordinateRow17, coordinateRow8],
       ![coordinateRow287, coordinateRow288, coordinateRow303, coordinateRow223, coordinateRow11, coordinateRow12, ![(mkRat 1700 3), 0, 0, (mkRat 1700 3), (mkRat (-1700) 3), 0, 0, 0, 0], coordinateRow40, coordinateRow20], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 260 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex260 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow164, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow35, coordinateRow8],
       ![coordinateRow287, coordinateRow288, coordinateRow303, coordinateRow223, coordinateRow97, coordinateRow12, coordinateRow98, ![(mkRat 1900 3), 0, 0, (mkRat 1900 3), (mkRat (-1900) 3), 0, 0, 0, 0], coordinateRow39], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 261 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex261 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow164, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow203, coordinateRow8],
       ![coordinateRow287, coordinateRow288, coordinateRow303, coordinateRow227, coordinateRow97, coordinateRow12, coordinateRow98, coordinateRow205, ![0, 800, 0, 800, -800, 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 262 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex262 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow164, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow203, coordinateRow17, coordinateRow8],
       ![coordinateRow287, coordinateRow288, coordinateRow303, coordinateRow227, coordinateRow11, coordinateRow12, coordinateRow205, coordinateRow301, coordinateRow20], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 263 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex263 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow203, coordinateRow214],
       ![coordinateRow287, coordinateRow111, coordinateRow304, coordinateRow299, coordinateRow97, coordinateRow12, coordinateRow305, coordinateRow215, ![0, (mkRat 1400 3), (mkRat (-1400) 3), (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 264 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex264 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow214, coordinateRow82],
       ![coordinateRow287, coordinateRow111, coordinateRow304, coordinateRow299, coordinateRow97, coordinateRow12, ![(mkRat (-2000) 3), 0, 0, (mkRat 4000 3), (mkRat (-2000) 3), 0, 0, 0, 0], coordinateRow306, coordinateRow90], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 265 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex265 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow164, coordinateRow2, coordinateRow3, coordinateRow214, coordinateRow74, coordinateRow82],
       ![coordinateRow287, coordinateRow111, coordinateRow304, coordinateRow299, ![-207, 393, 393, 993, -807, -207, -207, 393, -207], coordinateRow12, coordinateRow306, coordinateRow243, coordinateRow269], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 266 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex266 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow164, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow203],
       ![coordinateRow287, coordinateRow111, coordinateRow304, coordinateRow303, coordinateRow227, coordinateRow97, coordinateRow12, coordinateRow305, ![(mkRat (-1700) 3), (mkRat 1700 3), 0, 0, 0, 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 267 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex267 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow164, coordinateRow3, coordinateRow214, coordinateRow275, coordinateRow74, coordinateRow82],
       ![coordinateRow287, coordinateRow111, coordinateRow270, coordinateRow299, coordinateRow12, coordinateRow306, coordinateRow277, coordinateRow274, coordinateRow269], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 268 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex268 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow4, coordinateRow48, coordinateRow254, coordinateRow7, coordinateRow110],
       ![coordinateRow307, coordinateRow111, coordinateRow249, coordinateRow12, coordinateRow163, coordinateRow308, coordinateRow256, coordinateRow309, coordinateRow115], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 269 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex269 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow4, coordinateRow48, coordinateRow254, coordinateRow258, coordinateRow110],
       ![coordinateRow307, coordinateRow111, coordinateRow249, coordinateRow12, coordinateRow163, coordinateRow308, coordinateRow310, coordinateRow311, ![(mkRat 2489 6), (mkRat 6289 6), (mkRat (-5111) 6), (mkRat (-437) 2), (mkRat 2489 6), (mkRat (-437) 2), (mkRat (-437) 2), (mkRat 2489 6), (mkRat (-437) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 270 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex270 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow4, coordinateRow48, coordinateRow312, coordinateRow254, coordinateRow258],
       ![coordinateRow307, coordinateRow111, coordinateRow249, coordinateRow12, coordinateRow163, coordinateRow313, ![(mkRat (-1441) 6), (mkRat (-3641) 6), (mkRat 2959 6), (mkRat 253 2), (mkRat (-1441) 6), (mkRat 253 2), (mkRat 253 2), (mkRat (-1441) 6), (mkRat 253 2)], coordinateRow310, ![700, 0, 0, 0, 700, 0, -700, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 271 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex271 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow4, coordinateRow254, coordinateRow6, coordinateRow7, coordinateRow110],
       ![coordinateRow307, coordinateRow111, coordinateRow249, coordinateRow12, coordinateRow314, coordinateRow256, ![262, 662, -138, -538, 262, -138, -138, 262, -138], coordinateRow119, coordinateRow115], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 272 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex272 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow4, coordinateRow254, coordinateRow6, coordinateRow110, coordinateRow120],
       ![coordinateRow307, coordinateRow111, coordinateRow249, coordinateRow12, coordinateRow314, coordinateRow256, ![-138, 662, -538, -138, -138, -138, 262, 262, -138], coordinateRow121, coordinateRow122], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 273 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex273 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow3, coordinateRow4, coordinateRow254, coordinateRow258, coordinateRow110, coordinateRow120],
       ![coordinateRow307, coordinateRow111, coordinateRow249, coordinateRow12, coordinateRow314, coordinateRow310, coordinateRow311, coordinateRow121, ![(mkRat 2227 6), (mkRat 5627 6), (mkRat (-391) 2), (mkRat (-4573) 6), (mkRat 2227 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6), (mkRat (-391) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 274 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex274 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow48, coordinateRow7],
       ![coordinateRow307, coordinateRow111, coordinateRow315, coordinateRow316, coordinateRow317, coordinateRow12, coordinateRow318, coordinateRow50, coordinateRow306], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 275 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex275 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow7],
       ![coordinateRow307, coordinateRow111, coordinateRow315, coordinateRow316, coordinateRow317, coordinateRow12, coordinateRow319, coordinateRow226, coordinateRow265], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 276 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex276 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow48, coordinateRow7],
       ![coordinateRow307, coordinateRow111, coordinateRow315, coordinateRow316, coordinateRow97, coordinateRow12, coordinateRow320, ![300, -300, 300, 300, 0, 0, -300, 0, 0], coordinateRow306], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 277 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex277 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow203, coordinateRow7],
       ![coordinateRow307, coordinateRow111, coordinateRow315, coordinateRow227, coordinateRow97, coordinateRow12, coordinateRow320, coordinateRow321, coordinateRow266], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 278 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex278 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow203, coordinateRow6, coordinateRow7],
       ![coordinateRow307, coordinateRow111, coordinateRow315, coordinateRow227, coordinateRow317, coordinateRow12, coordinateRow321, coordinateRow237, coordinateRow265], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 279 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex279 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow221, coordinateRow3, coordinateRow4, coordinateRow48, coordinateRow312, coordinateRow254],
       ![coordinateRow307, coordinateRow111, coordinateRow278, coordinateRow316, coordinateRow12, coordinateRow163, coordinateRow313, ![(mkRat 253 2), (mkRat (-3641) 6), (mkRat 2959 6), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2), (mkRat (-1441) 6), (mkRat (-1441) 6), (mkRat 253 2)], coordinateRow310], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 280 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex280 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow221, coordinateRow3, coordinateRow4, coordinateRow48, coordinateRow254, coordinateRow7],
       ![coordinateRow307, coordinateRow111, coordinateRow278, coordinateRow316, coordinateRow12, coordinateRow163, ![(mkRat 207 2), (mkRat (-993) 2), (mkRat 207 2), (mkRat 807 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2)], coordinateRow256, coordinateRow309], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 281 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex281 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow221, coordinateRow3, coordinateRow4, coordinateRow254, coordinateRow6, coordinateRow7],
       ![coordinateRow307, coordinateRow111, coordinateRow278, coordinateRow316, coordinateRow12, coordinateRow319, coordinateRow256, ![-138, 662, -138, -538, -138, -138, 262, 262, -138], coordinateRow265], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 282 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex282 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow221, coordinateRow3, coordinateRow203, coordinateRow254, coordinateRow6, coordinateRow7],
       ![coordinateRow307, coordinateRow111, coordinateRow278, coordinateRow227, coordinateRow12, coordinateRow321, coordinateRow256, coordinateRow257, coordinateRow265], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 283 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex283 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow7, coordinateRow110],
       ![coordinateRow307, coordinateRow111, coordinateRow322, coordinateRow317, coordinateRow12, coordinateRow314, ![0, 400, 400, -400, 400, 0, -400, 0, 0], coordinateRow119, coordinateRow115], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 284 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex284 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow110, coordinateRow120],
       ![coordinateRow307, coordinateRow111, coordinateRow322, coordinateRow317, coordinateRow12, coordinateRow314, ![-400, 400, 0, 0, 0, 0, 0, 0, 0], coordinateRow121, coordinateRow122], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 285 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex285 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow48, coordinateRow7, coordinateRow110],
       ![coordinateRow307, coordinateRow111, coordinateRow322, coordinateRow317, coordinateRow12, coordinateRow318, coordinateRow131, coordinateRow306, coordinateRow115], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 286 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex286 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow229, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow48, coordinateRow7, coordinateRow110],
       ![coordinateRow307, coordinateRow111, coordinateRow322, coordinateRow97, coordinateRow12, coordinateRow320, ![0, -300, 300, 300, -300, 0, 0, 0, 0], coordinateRow306, coordinateRow115], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 287 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex287 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow48, coordinateRow7, coordinateRow8],
       ![coordinateRow307, coordinateRow323, coordinateRow223, coordinateRow11, coordinateRow12, coordinateRow49, coordinateRow50, coordinateRow24, coordinateRow324], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 288 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex288 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow48, coordinateRow35, coordinateRow8],
       ![coordinateRow307, coordinateRow323, coordinateRow223, coordinateRow11, coordinateRow12, coordinateRow49, ![0, -300, 0, 300, 300, 0, -300, 0, 0], coordinateRow325, coordinateRow39], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 289 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex289 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow307, coordinateRow323, coordinateRow223, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow226, coordinateRow326, coordinateRow324], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 290 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex290 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow17, coordinateRow8],
       ![coordinateRow307, coordinateRow323, coordinateRow223, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow18, coordinateRow327, coordinateRow20], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 291 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex291 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow34, coordinateRow35, coordinateRow8],
       ![coordinateRow307, coordinateRow323, coordinateRow223, coordinateRow11, coordinateRow12, coordinateRow127, ![0, (mkRat 1700 3), 0, (mkRat (-1700) 3), (mkRat (-1700) 3), 0, (mkRat 1700 3), 0, 0], coordinateRow38, coordinateRow39], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 292 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex292 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow34, coordinateRow17, coordinateRow8],
       ![coordinateRow307, coordinateRow323, coordinateRow223, coordinateRow11, coordinateRow12, coordinateRow127, ![(mkRat 1700 3), 0, (mkRat (-1700) 3), 0, (mkRat (-1700) 3), 0, (mkRat 1700 3), 0, 0], coordinateRow40, coordinateRow20], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 293 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex293 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow48, coordinateRow7, coordinateRow8],
       ![coordinateRow307, coordinateRow323, coordinateRow223, coordinateRow97, coordinateRow12, coordinateRow98, coordinateRow99, coordinateRow24, coordinateRow324], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 294 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex294 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow48, coordinateRow35, coordinateRow8],
       ![coordinateRow307, coordinateRow323, coordinateRow223, coordinateRow97, coordinateRow12, coordinateRow98, coordinateRow148, coordinateRow325, coordinateRow39], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 295 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex295 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow203, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow307, coordinateRow323, coordinateRow227, coordinateRow11, coordinateRow12, coordinateRow205, coordinateRow228, coordinateRow326, coordinateRow324], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 296 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex296 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow203, coordinateRow6, coordinateRow17, coordinateRow8],
       ![coordinateRow307, coordinateRow323, coordinateRow227, coordinateRow11, coordinateRow12, coordinateRow205, coordinateRow281, coordinateRow327, coordinateRow20], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 297 in the 9-atom cover, part 51. -/
noncomputable def quadratureSimplex297 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow221, coordinateRow2, coordinateRow3, coordinateRow96, coordinateRow203, coordinateRow7, coordinateRow8],
       ![coordinateRow307, coordinateRow323, coordinateRow227, coordinateRow97, coordinateRow12, coordinateRow98, coordinateRow205, coordinateRow266, coordinateRow324], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 51, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(12, (mkRat 800 3))], [(18, 300)], [(2, 600)], [(13, 300)], [(15, (mkRat 700 3))], [(16, 300)], [(21, 400)], [(19, (mkRat 1400 3))], [(20, 800)]]
/-- At leaf 1 of the 9-atom cover, part 51, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(12, (mkRat 800 3))], [(18, 300)], [(2, 600)], [(13, 300)], [(15, (mkRat 700 3))], [(17, 300)], [(21, (mkRat 1100 3))], [(22, (mkRat 1400 3))], [(20, 800)]]
/-- At leaf 2 of the 9-atom cover, part 51, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(12, (mkRat 800 3))], [(18, 300)], [(2, 600)], [(13, 300)], [(15, (mkRat 700 3))], [(17, 300)], [(19, (mkRat 1100 3))], [(14, 800)], [(22, 700)]]
/-- At leaf 3 of the 9-atom cover, part 51, these witnesses imply membership in simplex 50 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 50 ![[(12, (mkRat 800 3))], [(9, 300)], [(8, 600)], [(13, 300)], [(15, (mkRat 700 3))], [(17, 300), (20, 300)], [(21, (mkRat 1100 3))], [(14, (mkRat 1400 3))], [(20, (mkRat 1900 3))]]
/-- At leaf 4 of the 9-atom cover, part 51, these witnesses imply membership in simplex 52 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 52 ![[(12, (mkRat 800 3))], [(9, 300)], [(8, 600)], [(13, 300)], [(15, (mkRat 700 3))], [(16, 300)], [(21, 400)], [(22, (mkRat 1400 3))], [(20, (mkRat 1900 3))]]
/-- At leaf 5 of the 9-atom cover, part 51, these witnesses imply membership in simplex 53 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 53 ![[(12, (mkRat 800 3))], [(9, 300)], [(8, 600)], [(13, 300)], [(15, (mkRat 700 3))], [(16, 300)], [(14, 400)], [(6, (mkRat 1900 3))], [(22, (mkRat 1700 3))]]
/-- At leaf 6 of the 9-atom cover, part 51, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(12, (mkRat 800 3))], [(18, 300)], [(2, 600)], [(13, 300)], [(15, (mkRat 700 3))], [(16, 300)], [(21, 400)], [(19, (mkRat 2200 3))], [(6, 800)]]
/-- At leaf 7 of the 9-atom cover, part 51, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(12, (mkRat 800 3))], [(18, 300)], [(2, 600)], [(13, 300)], [(15, (mkRat 700 3))], [(20, 300)], [(19, (mkRat 2200 3))], [(22, 800)], [(21, 700)]]
/-- At leaf 8 of the 9-atom cover, part 51, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(12, (mkRat 800 3))], [(18, 300)], [(2, 600)], [(13, 300)], [(15, (mkRat 700 3))], [(20, 300)], [(14, (mkRat 2200 3))], [(22, (mkRat 1900 3))], [(6, 700)]]
/-- At leaf 9 of the 9-atom cover, part 51, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(12, (mkRat 800 3))], [(18, 300)], [(2, 600)], [(13, 300)], [(21, (mkRat 700 3))], [(16, (mkRat 1400 3))], [(22, (mkRat 1700 3))], [(17, (mkRat 2200 3))], [(6, 800)]]
/-- At leaf 10 of the 9-atom cover, part 51, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(12, (mkRat 800 3))], [(18, 300)], [(2, 600)], [(13, 300)], [(21, (mkRat 700 3))], [(20, (mkRat 1400 3))], [(17, (mkRat 2200 3))], [(23, 800)], [(22, 700)]]
/-- At leaf 11 of the 9-atom cover, part 51, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(12, (mkRat 800 3))], [(18, 300)], [(2, 600)], [(13, 300)], [(21, (mkRat 700 3))], [(20, (mkRat 1400 3))], [(14, (mkRat 2200 3)), (20, (mkRat 2200 3))], [(23, (mkRat 1900 3))], [(6, 700)]]
/-- At leaf 12 of the 9-atom cover, part 51, these witnesses imply membership in simplex 243 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 243 ![[(1, (mkRat 800 3))], [(18, 300), (21, 300)], [(21, 300)], [(2, 600)], [(13, 300)], [(15, (mkRat 1400 3))], [(14, (mkRat 2200 3)), (15, (mkRat 2200 3))], [(23, (mkRat 1900 3))], [(6, 700)]]
/-- At leaf 13 of the 9-atom cover, part 51, these witnesses imply membership in simplex 242 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 242 ![[(1, (mkRat 800 3))], [(18, 300), (21, 300)], [(21, 300)], [(2, 600)], [(13, 300)], [(15, (mkRat 1400 3))], [(17, (mkRat 2200 3))], [(23, 800)], [(22, 700)]]
/-- At leaf 14 of the 9-atom cover, part 51, these witnesses imply membership in simplex 239 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 239 ![[(1, (mkRat 800 3))], [(18, 300), (21, 300)], [(21, 300)], [(2, 600)], [(13, 300)], [(16, (mkRat 1400 3))], [(22, (mkRat 1700 3))], [(17, (mkRat 2200 3))], [(6, 800)]]
/-- At leaf 15 of the 9-atom cover, part 51, these witnesses imply membership in simplex 102 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 102 ![[(3, (mkRat 800 3))], [(18, 300)], [(2, 600)], [(13, 300)], [(15, (mkRat 700 3))], [(16, 300)], [(21, 400)], [(20, (mkRat 1400 3))], [(9, 800)]]
/-- At leaf 16 of the 9-atom cover, part 51, these witnesses imply membership in simplex 104 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 104 ![[(3, (mkRat 800 3))], [(18, 300)], [(2, 600)], [(13, 300)], [(15, (mkRat 700 3))], [(17, 300)], [(21, (mkRat 1100 3))], [(22, (mkRat 1400 3))], [(9, 800)]]
/-- At leaf 17 of the 9-atom cover, part 51, these witnesses imply membership in simplex 105 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 105 ![[(3, (mkRat 800 3))], [(18, 300)], [(2, 600)], [(13, 300)], [(15, (mkRat 700 3))], [(17, 300)], [(20, (mkRat 1100 3))], [(14, 800)], [(22, 700)]]
/-- At leaf 18 of the 9-atom cover, part 51, these witnesses imply membership in simplex 103 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 103 ![[(3, (mkRat 800 3))], [(18, 300)], [(2, 600)], [(13, 300)], [(15, (mkRat 700 3))], [(16, 300)], [(21, 400)], [(20, (mkRat 2200 3))], [(6, 800)]]
/-- At leaf 19 of the 9-atom cover, part 51, these witnesses imply membership in simplex 106 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 106 ![[(3, (mkRat 800 3))], [(18, 300)], [(2, 600)], [(13, 300)], [(15, (mkRat 700 3))], [(19, 300)], [(20, (mkRat 2200 3))], [(22, 800)], [(21, 700)]]
/-- At leaf 20 of the 9-atom cover, part 51, these witnesses imply membership in simplex 107 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 107 ![[(3, (mkRat 800 3))], [(18, 300)], [(2, 600)], [(13, 300)], [(15, (mkRat 700 3))], [(19, 300)], [(14, (mkRat 2200 3))], [(22, (mkRat 1900 3))], [(6, 700)]]
/-- At leaf 21 of the 9-atom cover, part 51, these witnesses imply membership in simplex 109 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 109 ![[(3, (mkRat 800 3))], [(18, 300)], [(2, 600)], [(13, 300)], [(20, (mkRat 700 3))], [(16, (mkRat 1400 3))], [(21, (mkRat 1700 3))], [(17, (mkRat 2200 3))], [(6, 800)]]
/-- At leaf 22 of the 9-atom cover, part 51, these witnesses imply membership in simplex 112 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 112 ![[(3, (mkRat 800 3))], [(18, 300)], [(2, 600)], [(13, 300)], [(20, (mkRat 700 3))], [(19, (mkRat 1400 3))], [(17, (mkRat 2200 3))], [(22, 800)], [(21, 700)]]
/-- At leaf 23 of the 9-atom cover, part 51, these witnesses imply membership in simplex 113 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 113 ![[(3, (mkRat 800 3))], [(18, 300)], [(2, 600)], [(13, 300)], [(20, (mkRat 700 3))], [(19, (mkRat 1400 3))], [(14, (mkRat 2200 3)), (19, (mkRat 2200 3))], [(22, (mkRat 1900 3))], [(6, 700)]]
/-- At leaf 24 of the 9-atom cover, part 51, these witnesses imply membership in simplex 243 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 243 ![[(1, (mkRat 800 3))], [(20, 300)], [(18, 300), (20, 300)], [(2, 600)], [(13, 300)], [(15, (mkRat 1400 3))], [(14, (mkRat 2200 3)), (15, (mkRat 2200 3))], [(22, (mkRat 1900 3))], [(6, 700)]]
/-- At leaf 25 of the 9-atom cover, part 51, these witnesses imply membership in simplex 242 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 242 ![[(1, (mkRat 800 3))], [(20, 300)], [(18, 300), (20, 300)], [(2, 600)], [(13, 300)], [(15, (mkRat 1400 3))], [(17, (mkRat 2200 3))], [(22, 800)], [(21, 700)]]
/-- At leaf 26 of the 9-atom cover, part 51, these witnesses imply membership in simplex 239 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 239 ![[(1, (mkRat 800 3))], [(20, 300)], [(18, 300), (20, 300)], [(2, 600)], [(13, 300)], [(16, (mkRat 1400 3))], [(21, (mkRat 1700 3))], [(17, (mkRat 2200 3))], [(6, 800)]]
/-- At leaf 27 of the 9-atom cover, part 51, these witnesses imply membership in simplex 50 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 50 ![[(12, (mkRat 800 3))], [(9, 300)], [(8, 600)], [(13, 300)], [(15, (mkRat 700 3))], [(21, 300)], [(22, (mkRat 1100 3))], [(14, (mkRat 1400 3))], [(17, (mkRat 1900 3)), (21, (mkRat 1900 3))]]
/-- At leaf 28 of the 9-atom cover, part 51, these witnesses imply membership in simplex 52 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 52 ![[(12, (mkRat 800 3))], [(9, 300)], [(8, 600)], [(13, 300)], [(15, (mkRat 700 3))], [(16, 300)], [(22, 400)], [(23, (mkRat 1400 3))], [(17, (mkRat 1900 3)), (21, (mkRat 1900 3))]]
/-- At leaf 29 of the 9-atom cover, part 51, these witnesses imply membership in simplex 53 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 53 ![[(12, (mkRat 800 3))], [(9, 300)], [(8, 600)], [(13, 300)], [(15, (mkRat 700 3))], [(16, 300)], [(14, 400)], [(6, (mkRat 1900 3))], [(23, (mkRat 1700 3))]]
/-- At leaf 30 of the 9-atom cover, part 51, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(12, (mkRat 800 3))], [(22, 300)], [(2, 600)], [(13, 300)], [(18, (mkRat 700 3))], [(17, 300)], [(16, (mkRat 1100 3))], [(20, (mkRat 1400 3))], [(23, 800)]]
/-- At leaf 31 of the 9-atom cover, part 51, these witnesses imply membership in simplex 59 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 59 ![[(12, (mkRat 800 3))], [(9, 300)], [(8, 600)], [(13, 300)], [(18, (mkRat 700 3)), (23, (mkRat 700 3))], [(21, 300)], [(16, (mkRat 1100 3))], [(14, (mkRat 1400 3))], [(23, (mkRat 1900 3))]]
/-- At leaf 32 of the 9-atom cover, part 51, these witnesses imply membership in simplex 114 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 114 ![[(3, (mkRat 800 3))], [(22, 300)], [(2, 600)], [(13, 300)], [(18, (mkRat 700 3))], [(17, 300)], [(16, (mkRat 1100 3))], [(20, (mkRat 1400 3)), (22, (mkRat 1400 3))], [(9, 800)]]
/-- At leaf 33 of the 9-atom cover, part 51, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(12, (mkRat 800 3))], [(21, 300)], [(2, 600)], [(13, 300)], [(18, (mkRat 700 3))], [(17, 300)], [(22, (mkRat 1100 3))], [(14, 800)], [(20, 700)]]
/-- At leaf 34 of the 9-atom cover, part 51, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(12, (mkRat 800 3))], [(21, 300)], [(2, 600)], [(13, 300)], [(18, (mkRat 700 3))], [(19, 300)], [(16, (mkRat 1600 3))], [(23, (mkRat 1900 3))], [(10, 800)]]
/-- At leaf 35 of the 9-atom cover, part 51, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(12, (mkRat 800 3))], [(21, 300)], [(2, 600)], [(13, 300)], [(18, (mkRat 700 3))], [(19, 300)], [(22, (mkRat 1600 3))], [(14, 800), (22, 800)], [(23, 700)]]
/-- At leaf 36 of the 9-atom cover, part 51, these witnesses imply membership in simplex 114 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 114 ![[(3, (mkRat 800 3))], [(21, 300)], [(2, 600)], [(13, 300)], [(18, (mkRat 700 3))], [(17, 300)], [(16, (mkRat 1100 3))], [(23, (mkRat 1400 3))], [(9, 800)]]
/-- At leaf 37 of the 9-atom cover, part 51, these witnesses imply membership in simplex 115 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 115 ![[(3, (mkRat 800 3))], [(21, 300)], [(2, 600)], [(13, 300)], [(18, (mkRat 700 3))], [(17, 300)], [(22, (mkRat 1100 3))], [(14, 800)], [(23, 700)]]
/-- At leaf 38 of the 9-atom cover, part 51, these witnesses imply membership in simplex 116 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 116 ![[(3, (mkRat 800 3))], [(21, 300)], [(2, 600)], [(13, 300)], [(18, (mkRat 700 3))], [(19, 300), (21, 300)], [(16, (mkRat 1600 3))], [(23, (mkRat 1900 3))], [(10, 800)]]
/-- At leaf 39 of the 9-atom cover, part 51, these witnesses imply membership in simplex 117 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 117 ![[(3, (mkRat 800 3))], [(21, 300)], [(2, 600)], [(13, 300)], [(18, (mkRat 700 3))], [(19, 300), (21, 300)], [(22, (mkRat 1600 3))], [(14, 800), (22, 800)], [(23, 700)]]
/-- At leaf 40 of the 9-atom cover, part 51, these witnesses imply membership in simplex 114 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 114 ![[(3, (mkRat 800 3))], [(17, 300), (19, 300), (21, 300)], [(2, 600)], [(13, 300)], [(18, (mkRat 700 3))], [(17, 300)], [(16, (mkRat 1100 3))], [(22, (mkRat 1400 3))], [(9, 800)]]
/-- At leaf 41 of the 9-atom cover, part 51, these witnesses imply membership in simplex 115 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 115 ![[(3, (mkRat 800 3))], [(17, 300), (19, 300), (21, 300)], [(2, 600)], [(13, 300)], [(18, (mkRat 700 3))], [(17, 300)], [(21, (mkRat 1100 3))], [(14, 800)], [(22, 700)]]

end LeanGoldbach.CubeRootNinePolytopePart51
