/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part16.Data01

namespace LeanGoldbach.CubeRootEightPolytopePart16

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 8-atom cover, part 16. -/
def quadratureSimplex34 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow15, coordinateRow71, coordinateRow58],
       ![coordinateRow8, coordinateRow68, coordinateRow56, coordinateRow34, coordinateRow74, coordinateRow72, coordinateRow77, coordinateRow60], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 8-atom cover, part 16. -/
def quadratureSimplex35 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow29, coordinateRow25, coordinateRow67, coordinateRow54],
       ![coordinateRow8, coordinateRow68, coordinateRow43, coordinateRow26, coordinateRow31, coordinateRow47, ![(mkRat (-207) 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-807) 2), (mkRat 393 2)], ![(mkRat 161 2), (mkRat 1883 6), (mkRat 161 2), (mkRat (-917) 6), (mkRat (-917) 6), (mkRat (-917) 6), (mkRat 161 2), (mkRat 161 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 8-atom cover, part 16. -/
def quadratureSimplex36 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow29, coordinateRow25, coordinateRow54, coordinateRow46],
       ![coordinateRow8, coordinateRow68, coordinateRow43, coordinateRow26, coordinateRow78, coordinateRow47, coordinateRow79, ![138, 538, -262, -262, -262, 138, 538, -262]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 8-atom cover, part 16. -/
def quadratureSimplex37 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow80, coordinateRow5, coordinateRow6, coordinateRow7],
       ![coordinateRow8, coordinateRow81, coordinateRow10, coordinateRow11, coordinateRow82, ![(mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 393 2)], coordinateRow13, coordinateRow14], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 8-atom cover, part 16. -/
def quadratureSimplex38 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow80, coordinateRow5, coordinateRow15, coordinateRow7],
       ![coordinateRow8, coordinateRow81, coordinateRow10, coordinateRow11, coordinateRow82, coordinateRow83, coordinateRow17, coordinateRow18], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 8-atom cover, part 16. -/
def quadratureSimplex39 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow80, coordinateRow5, coordinateRow15, coordinateRow71],
       ![coordinateRow8, coordinateRow81, coordinateRow10, coordinateRow11, coordinateRow84, coordinateRow83, coordinateRow72, coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 8-atom cover, part 16. -/
def quadratureSimplex40 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow37, coordinateRow80, coordinateRow6, coordinateRow7],
       ![coordinateRow8, coordinateRow81, coordinateRow10, coordinateRow38, coordinateRow39, coordinateRow82, ![0, 0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0], coordinateRow14], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 8-atom cover, part 16. -/
def quadratureSimplex41 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow80, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow58],
       ![coordinateRow8, coordinateRow81, coordinateRow56, coordinateRow85, ![(mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)], coordinateRow64, coordinateRow14, coordinateRow60], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 8-atom cover, part 16. -/
def quadratureSimplex42 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow80, coordinateRow5, coordinateRow15, coordinateRow7, coordinateRow58],
       ![coordinateRow8, coordinateRow81, coordinateRow56, coordinateRow85, coordinateRow83, coordinateRow61, coordinateRow62, coordinateRow60], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 8-atom cover, part 16. -/
def quadratureSimplex43 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow80, coordinateRow5, coordinateRow15, coordinateRow71, coordinateRow58],
       ![coordinateRow8, coordinateRow81, coordinateRow56, coordinateRow84, coordinateRow83, coordinateRow72, coordinateRow77, coordinateRow60], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 8-atom cover, part 16. -/
def quadratureSimplex44 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow32],
       ![coordinateRow89, coordinateRow9, coordinateRow43, coordinateRow26, coordinateRow90, ![(mkRat 1441 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat 3641 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2)], coordinateRow91, coordinateRow92], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 8-atom cover, part 16. -/
def quadratureSimplex45 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow86, coordinateRow87, coordinateRow29, coordinateRow32],
       ![coordinateRow89, coordinateRow9, coordinateRow43, coordinateRow26, coordinateRow90, coordinateRow93, coordinateRow94, coordinateRow95], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 8-atom cover, part 16. -/
def quadratureSimplex46 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow86, coordinateRow29, coordinateRow32, coordinateRow42],
       ![coordinateRow89, coordinateRow9, coordinateRow43, coordinateRow26, coordinateRow96, coordinateRow49, coordinateRow50, coordinateRow97], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 8-atom cover, part 16. -/
def quadratureSimplex47 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow86, coordinateRow29, coordinateRow46, coordinateRow42],
       ![coordinateRow89, coordinateRow9, coordinateRow43, coordinateRow26, coordinateRow96, coordinateRow44, ![262, -138, 262, -138, -138, -938, -138, 662], coordinateRow48], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 8-atom cover, part 16. -/
def quadratureSimplex48 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow19, coordinateRow86, coordinateRow88, coordinateRow32],
       ![coordinateRow89, coordinateRow9, coordinateRow43, coordinateRow51, coordinateRow52, coordinateRow90, ![-262, 138, 138, 138, 138, 538, -262, -262], coordinateRow92], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 8-atom cover, part 16. -/
def quadratureSimplex49 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow19, coordinateRow86, coordinateRow32, coordinateRow42],
       ![coordinateRow89, coordinateRow9, coordinateRow43, coordinateRow51, coordinateRow52, coordinateRow96, coordinateRow53, coordinateRow97], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 8-atom cover, part 16. -/
def quadratureSimplex50 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow87, coordinateRow88, coordinateRow32],
       ![coordinateRow89, coordinateRow9, coordinateRow10, coordinateRow30, coordinateRow26, ![(mkRat 1100 3), (mkRat 1100 3), (mkRat 1100 3), (mkRat 1100 3), (mkRat (-1100) 3), (mkRat (-1100) 3), 0, 0], coordinateRow91, coordinateRow92], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 8-atom cover, part 16. -/
def quadratureSimplex51 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow87, coordinateRow29, coordinateRow32],
       ![coordinateRow89, coordinateRow9, coordinateRow10, coordinateRow30, coordinateRow26, coordinateRow98, coordinateRow94, coordinateRow95], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 8-atom cover, part 16. -/
def quadratureSimplex52 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow19, coordinateRow88, coordinateRow32],
       ![coordinateRow89, coordinateRow9, coordinateRow10, coordinateRow30, coordinateRow34, coordinateRow35, coordinateRow99, coordinateRow92], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 8-atom cover, part 16. -/
def quadratureSimplex53 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow37, coordinateRow19, coordinateRow88, coordinateRow32],
       ![coordinateRow89, coordinateRow9, coordinateRow10, coordinateRow38, coordinateRow41, coordinateRow40, coordinateRow99, coordinateRow92], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 8-atom cover, part 16. -/
def quadratureSimplex54 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow86, coordinateRow29, coordinateRow67, coordinateRow54],
       ![coordinateRow89, coordinateRow68, coordinateRow43, coordinateRow26, coordinateRow96, coordinateRow100, ![(mkRat (-393) 2), (mkRat 207 2), (mkRat 807 2), (mkRat 207 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-993) 2), (mkRat 207 2)], ![(mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-1883) 6), (mkRat 917 6), (mkRat 917 6)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 8-atom cover, part 16. -/
def quadratureSimplex55 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow86, coordinateRow29, coordinateRow54, coordinateRow46],
       ![coordinateRow89, coordinateRow68, coordinateRow43, coordinateRow26, coordinateRow96, coordinateRow78, coordinateRow79, ![262, -138, -538, -138, -138, -138, 662, -138]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 8-atom cover, part 16. -/
def quadratureSimplex56 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow86, coordinateRow87, coordinateRow29, coordinateRow67],
       ![coordinateRow89, coordinateRow68, coordinateRow43, coordinateRow26, coordinateRow90, coordinateRow93, coordinateRow100, coordinateRow70], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 8-atom cover, part 16. -/
def quadratureSimplex57 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow87, coordinateRow29, coordinateRow67],
       ![coordinateRow89, coordinateRow68, coordinateRow10, coordinateRow30, coordinateRow26, coordinateRow98, coordinateRow100, coordinateRow70], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 8-atom cover, part 16. -/
def quadratureSimplex58 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow19, coordinateRow86, coordinateRow54, coordinateRow42],
       ![coordinateRow89, coordinateRow55, coordinateRow43, coordinateRow51, coordinateRow52, coordinateRow96, coordinateRow57, ![(mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 8-atom cover, part 16. -/
def quadratureSimplex59 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow86, coordinateRow54, coordinateRow46, coordinateRow42],
       ![coordinateRow89, coordinateRow55, coordinateRow43, coordinateRow26, coordinateRow96, coordinateRow57, ![262, -138, 262, 662, -138, -138, -138, -138], coordinateRow66], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 8-atom cover, part 16. -/
def quadratureSimplex60 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow121, coordinateRow122],
       ![coordinateRow123, coordinateRow124, coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow128, ![(mkRat (-1242) 13), (mkRat (-4842) 13), (mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat 558 13), (mkRat 558 13), (mkRat (-1242) 13), (mkRat 2358 13)], coordinateRow129], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 8-atom cover, part 16. -/
def quadratureSimplex61 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow130, coordinateRow122],
       ![coordinateRow123, coordinateRow124, coordinateRow125, coordinateRow126, coordinateRow127, ![(mkRat 496 13), -208, (mkRat (-1104) 13), (mkRat 496 13), (mkRat 496 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat 496 13)], ![(mkRat 828 13), (mkRat 3228 13), (mkRat 828 13), (mkRat 828 13), (mkRat (-372) 13), (mkRat (-372) 13), (mkRat 828 13), (mkRat (-1572) 13)], coordinateRow131], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 8-atom cover, part 16. -/
def quadratureSimplex62 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow121, coordinateRow132],
       ![coordinateRow123, coordinateRow124, coordinateRow125, coordinateRow126, coordinateRow133, coordinateRow128, coordinateRow134, coordinateRow135], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 8-atom cover, part 16. -/
def quadratureSimplex63 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow136, coordinateRow137, coordinateRow119, coordinateRow122],
       ![coordinateRow123, coordinateRow124, coordinateRow125, coordinateRow138, ![(mkRat 2000 13), (mkRat 2000 13), 0, (mkRat 2000 13), 0, (mkRat (-2000) 13), (mkRat 2000 13), (mkRat (-2000) 13)], ![(mkRat (-2882) 13), (mkRat 1518 13), (mkRat 1518 13), (mkRat (-2882) 13), (mkRat (-682) 13), 286, (mkRat (-2882) 13), (mkRat 1518 13)], coordinateRow127, coordinateRow139], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 8-atom cover, part 16. -/
def quadratureSimplex64 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow136, coordinateRow119, coordinateRow130, coordinateRow122],
       ![coordinateRow123, coordinateRow124, coordinateRow125, coordinateRow138, ![(mkRat (-620) 13), 260, (mkRat 1380 13), (mkRat (-620) 13), (mkRat (-620) 13), (mkRat 1380 13), (mkRat (-620) 13), (mkRat (-620) 13)], coordinateRow127, ![(mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat 372 13), -156, (mkRat 1572 13), (mkRat (-828) 13)], coordinateRow131], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 8-atom cover, part 16. -/
def quadratureSimplex65 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow140, coordinateRow118, coordinateRow119, coordinateRow121, coordinateRow132],
       ![coordinateRow123, coordinateRow124, coordinateRow141, coordinateRow142, coordinateRow126, coordinateRow133, coordinateRow143, coordinateRow135], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 8-atom cover, part 16. -/
def quadratureSimplex66 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow140, coordinateRow118, coordinateRow119, coordinateRow121, coordinateRow122],
       ![coordinateRow123, coordinateRow124, coordinateRow141, coordinateRow142, coordinateRow126, coordinateRow127, coordinateRow144, coordinateRow129], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 8-atom cover, part 16. -/
def quadratureSimplex67 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow140, coordinateRow118, coordinateRow137, coordinateRow119, coordinateRow122],
       ![coordinateRow123, coordinateRow124, coordinateRow141, coordinateRow142, coordinateRow138, coordinateRow145, coordinateRow127, coordinateRow139], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 8-atom cover, part 16. -/
def quadratureSimplex68 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow140, coordinateRow118, coordinateRow119, coordinateRow146, coordinateRow132],
       ![coordinateRow123, coordinateRow124, coordinateRow141, coordinateRow131, coordinateRow126, coordinateRow133, coordinateRow147, coordinateRow148], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 8-atom cover, part 16. -/
def quadratureSimplex69 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow115, coordinateRow116, coordinateRow149, coordinateRow140, coordinateRow118, coordinateRow119, coordinateRow121, coordinateRow132],
       ![coordinateRow123, coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow126, coordinateRow133, coordinateRow143, coordinateRow135], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 8-atom cover, part 16. -/
def quadratureSimplex70 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow115, coordinateRow116, coordinateRow149, coordinateRow140, coordinateRow118, coordinateRow119, coordinateRow121, coordinateRow122],
       ![coordinateRow123, coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow126, coordinateRow127, coordinateRow144, coordinateRow129], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 8-atom cover, part 16. -/
def quadratureSimplex71 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow115, coordinateRow116, coordinateRow149, coordinateRow140, coordinateRow118, coordinateRow137, coordinateRow119, coordinateRow122],
       ![coordinateRow123, coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow138, coordinateRow145, coordinateRow127, coordinateRow139], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 8-atom cover, part 16. -/
def quadratureSimplex72 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow115, coordinateRow116, coordinateRow149, coordinateRow140, coordinateRow118, coordinateRow119, coordinateRow146, coordinateRow132],
       ![coordinateRow123, coordinateRow150, coordinateRow151, coordinateRow153, coordinateRow126, coordinateRow133, coordinateRow147, coordinateRow148], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 8-atom cover, part 16. -/
def quadratureSimplex73 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow115, coordinateRow116, coordinateRow149, coordinateRow118, coordinateRow119, coordinateRow154, coordinateRow146, coordinateRow132],
       ![coordinateRow123, coordinateRow150, coordinateRow155, coordinateRow126, coordinateRow133, ![(mkRat (-2200) 13), (mkRat (-2200) 13), 0, (mkRat (-2200) 13), (mkRat 2200 13), 0, 0, 0], coordinateRow156, coordinateRow148], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 8-atom cover, part 16. -/
def quadratureSimplex74 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow115, coordinateRow116, coordinateRow149, coordinateRow157, coordinateRow118, coordinateRow158, coordinateRow146, coordinateRow132],
       ![coordinateRow159, coordinateRow150, coordinateRow155, coordinateRow160, coordinateRow126, ![(mkRat 1048 13), (mkRat 1048 13), (mkRat (-2152) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13)], coordinateRow161, coordinateRow148], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 8-atom cover, part 16. -/
def quadratureSimplex75 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow115, coordinateRow116, coordinateRow149, coordinateRow157, coordinateRow118, coordinateRow158, coordinateRow162, coordinateRow132],
       ![coordinateRow159, coordinateRow150, coordinateRow155, coordinateRow160, coordinateRow126, coordinateRow163, coordinateRow164, coordinateRow165], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 8-atom cover, part 16. -/
def quadratureSimplex76 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow115, coordinateRow116, coordinateRow149, coordinateRow157, coordinateRow118, coordinateRow154, coordinateRow146, coordinateRow132],
       ![coordinateRow159, coordinateRow150, coordinateRow155, ![(mkRat (-621) 13), (mkRat (-621) 13), (mkRat (-2421) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat 1179 13)], coordinateRow126, ![(mkRat (-1441) 13), (mkRat (-1441) 13), (mkRat 2959 13), (mkRat (-1441) 13), (mkRat 759 13), (mkRat 759 13), (mkRat 759 13), (mkRat (-1441) 13)], coordinateRow156, coordinateRow148], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 8-atom cover, part 16. -/
def quadratureSimplex77 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow115, coordinateRow116, coordinateRow149, coordinateRow140, coordinateRow118, coordinateRow158, coordinateRow146, coordinateRow132],
       ![coordinateRow159, coordinateRow150, coordinateRow151, coordinateRow153, coordinateRow126, coordinateRow166, coordinateRow161, coordinateRow148], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 8-atom cover, part 16. -/
def quadratureSimplex78 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow115, coordinateRow116, coordinateRow149, coordinateRow140, coordinateRow118, coordinateRow158, coordinateRow162, coordinateRow132],
       ![coordinateRow159, coordinateRow150, coordinateRow151, coordinateRow153, coordinateRow126, coordinateRow167, coordinateRow164, coordinateRow165], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 8-atom cover, part 16. -/
def quadratureSimplex79 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow115, coordinateRow116, coordinateRow149, coordinateRow140, coordinateRow118, coordinateRow121, coordinateRow162, coordinateRow132],
       ![coordinateRow159, coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow126, coordinateRow143, coordinateRow168, coordinateRow165], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 8-atom cover, part 16. -/
def quadratureSimplex80 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow140, coordinateRow118, coordinateRow158, coordinateRow146, coordinateRow132],
       ![coordinateRow159, coordinateRow124, coordinateRow141, coordinateRow131, coordinateRow126, coordinateRow166, coordinateRow161, coordinateRow148], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 8-atom cover, part 16. -/
def quadratureSimplex81 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow140, coordinateRow118, coordinateRow158, coordinateRow162, coordinateRow132],
       ![coordinateRow159, coordinateRow124, coordinateRow141, coordinateRow131, coordinateRow126, coordinateRow167, coordinateRow164, coordinateRow165], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 8-atom cover, part 16. -/
def quadratureSimplex82 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow140, coordinateRow118, coordinateRow121, coordinateRow162, coordinateRow132],
       ![coordinateRow159, coordinateRow124, coordinateRow141, coordinateRow142, coordinateRow126, coordinateRow143, coordinateRow168, coordinateRow165], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 8-atom cover, part 16. -/
def quadratureSimplex83 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow120, coordinateRow121, coordinateRow162, coordinateRow132],
       ![coordinateRow159, coordinateRow124, coordinateRow125, coordinateRow126, coordinateRow128, coordinateRow134, coordinateRow168, coordinateRow165], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 8-atom cover, part 16. -/
def quadratureSimplex84 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow176, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow181],
       ![coordinateRow182, coordinateRow183, coordinateRow184, coordinateRow185, coordinateRow186, coordinateRow187, coordinateRow188, coordinateRow189], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 8-atom cover, part 16. -/
def quadratureSimplex85 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow176, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow190, coordinateRow181],
       ![coordinateRow182, coordinateRow183, coordinateRow184, coordinateRow185, coordinateRow191, coordinateRow187, coordinateRow192, coordinateRow193], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 8-atom cover, part 16. -/
def quadratureSimplex86 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow176, coordinateRow177, coordinateRow179, coordinateRow194, coordinateRow180, coordinateRow181],
       ![coordinateRow182, coordinateRow183, coordinateRow184, ![0, 0, 0, 0, -200, 200, 0, 0], coordinateRow187, coordinateRow195, coordinateRow196, coordinateRow189], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 87 in the 8-atom cover, part 16. -/
def quadratureSimplex87 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow176, coordinateRow197, coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow181],
       ![coordinateRow182, coordinateRow183, coordinateRow198, coordinateRow199, coordinateRow200, coordinateRow187, coordinateRow188, coordinateRow189], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 88 in the 8-atom cover, part 16. -/
def quadratureSimplex88 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow176, coordinateRow197, coordinateRow178, coordinateRow179, coordinateRow190, coordinateRow181],
       ![coordinateRow182, coordinateRow183, coordinateRow198, coordinateRow199, ![(mkRat (-524) 3), (mkRat (-524) 3), (mkRat 1076 3), 92, (mkRat (-1324) 3), 92, 92, 92], coordinateRow187, coordinateRow192, coordinateRow193], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 89 in the 8-atom cover, part 16. -/
def quadratureSimplex89 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow176, coordinateRow197, coordinateRow179, coordinateRow201, coordinateRow190, coordinateRow181],
       ![coordinateRow182, coordinateRow183, coordinateRow198, coordinateRow202, coordinateRow187, ![(mkRat 524 3), (mkRat 524 3), (mkRat (-1076) 3), -92, (mkRat 1324 3), -92, -92, -92], coordinateRow203, coordinateRow193], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 90 in the 8-atom cover, part 16. -/
def quadratureSimplex90 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow204, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow181],
       ![coordinateRow182, coordinateRow205, coordinateRow206, coordinateRow207, coordinateRow186, coordinateRow187, coordinateRow188, coordinateRow189], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 91 in the 8-atom cover, part 16. -/
def quadratureSimplex91 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow204, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow190, coordinateRow181],
       ![coordinateRow182, coordinateRow205, coordinateRow206, coordinateRow207, coordinateRow191, coordinateRow187, coordinateRow192, coordinateRow193], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 92 in the 8-atom cover, part 16. -/
def quadratureSimplex92 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow204, coordinateRow177, coordinateRow179, coordinateRow194, coordinateRow180, coordinateRow181],
       ![coordinateRow182, coordinateRow205, coordinateRow206, ![200, 200, 0, 0, 0, 200, -200, 0], coordinateRow187, coordinateRow195, coordinateRow196, coordinateRow189], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 93 in the 8-atom cover, part 16. -/
def quadratureSimplex93 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow204, coordinateRow179, coordinateRow194, coordinateRow208, coordinateRow180, coordinateRow181],
       ![coordinateRow182, coordinateRow205, coordinateRow209, coordinateRow187, ![(mkRat 207 2), (mkRat 207 2), (mkRat 807 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2)], ![(mkRat (-1300) 3), (mkRat (-1300) 3), 0, 0, 0, (mkRat (-1300) 3), (mkRat 1300 3), 0], coordinateRow196, coordinateRow189], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 94 in the 8-atom cover, part 16. -/
def quadratureSimplex94 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow204, coordinateRow210, coordinateRow179, coordinateRow211, coordinateRow180, coordinateRow181],
       ![coordinateRow212, coordinateRow205, coordinateRow209, coordinateRow213, coordinateRow187, ![(mkRat 393 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat 393 2)], coordinateRow188, coordinateRow189], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 95 in the 8-atom cover, part 16. -/
def quadratureSimplex95 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow204, coordinateRow210, coordinateRow179, coordinateRow211, coordinateRow214, coordinateRow181],
       ![coordinateRow212, coordinateRow205, coordinateRow209, coordinateRow213, coordinateRow187, ![0, 0, 0, 0, 0, 0, -300, 300], coordinateRow215, coordinateRow193], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 96 in the 8-atom cover, part 16. -/
def quadratureSimplex96 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow204, coordinateRow210, coordinateRow179, coordinateRow208, coordinateRow180, coordinateRow181],
       ![coordinateRow212, coordinateRow205, coordinateRow209, ![(mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-2959) 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6)], coordinateRow187, ![(mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 3497 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 3497 6), (mkRat (-1703) 6)], coordinateRow196, coordinateRow189], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 97 in the 8-atom cover, part 16. -/
def quadratureSimplex97 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow204, coordinateRow178, coordinateRow179, coordinateRow211, coordinateRow180, coordinateRow181],
       ![coordinateRow212, coordinateRow205, coordinateRow206, coordinateRow216, coordinateRow187, coordinateRow217, coordinateRow188, coordinateRow189], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 98 in the 8-atom cover, part 16. -/
def quadratureSimplex98 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow204, coordinateRow178, coordinateRow179, coordinateRow211, coordinateRow214, coordinateRow181],
       ![coordinateRow212, coordinateRow205, coordinateRow206, coordinateRow216, coordinateRow187, coordinateRow218, coordinateRow215, coordinateRow193], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 99 in the 8-atom cover, part 16. -/
def quadratureSimplex99 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow204, coordinateRow178, coordinateRow179, coordinateRow190, coordinateRow214, coordinateRow181],
       ![coordinateRow212, coordinateRow205, coordinateRow206, coordinateRow191, coordinateRow187, coordinateRow219, coordinateRow220, coordinateRow193], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 100 in the 8-atom cover, part 16. -/
def quadratureSimplex100 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow197, coordinateRow178, coordinateRow179, coordinateRow211, coordinateRow180, coordinateRow181],
       ![coordinateRow212, coordinateRow183, coordinateRow221, coordinateRow200, coordinateRow187, coordinateRow217, coordinateRow188, coordinateRow189], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 101 in the 8-atom cover, part 16. -/
def quadratureSimplex101 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow197, coordinateRow178, coordinateRow179, coordinateRow211, coordinateRow214, coordinateRow181],
       ![coordinateRow212, coordinateRow183, coordinateRow221, coordinateRow200, coordinateRow187, coordinateRow218, coordinateRow215, coordinateRow193], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 102 in the 8-atom cover, part 16. -/
def quadratureSimplex102 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow197, coordinateRow178, coordinateRow179, coordinateRow190, coordinateRow214, coordinateRow181],
       ![coordinateRow212, coordinateRow183, coordinateRow221, ![(mkRat (-800) 3), (mkRat (-800) 3), 0, 0, (mkRat (-800) 3), 0, 0, (mkRat 800 3)], coordinateRow187, coordinateRow219, coordinateRow220, coordinateRow193], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 103 in the 8-atom cover, part 16. -/
def quadratureSimplex103 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow197, coordinateRow179, coordinateRow201, coordinateRow190, coordinateRow214, coordinateRow181],
       ![coordinateRow212, coordinateRow183, coordinateRow202, coordinateRow187, ![(mkRat 800 3), (mkRat 800 3), 0, 0, (mkRat 800 3), 0, 0, (mkRat (-800) 3)], coordinateRow203, coordinateRow220, coordinateRow193], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 104 in the 8-atom cover, part 16. -/
def quadratureSimplex104 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow227, coordinateRow228, coordinateRow229, coordinateRow230, coordinateRow231, coordinateRow232, coordinateRow233, coordinateRow234],
       ![coordinateRow235, coordinateRow236, coordinateRow159, coordinateRow237, coordinateRow238, coordinateRow239, coordinateRow240, coordinateRow241], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 105 in the 8-atom cover, part 16. -/
def quadratureSimplex105 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow227, coordinateRow228, coordinateRow229, coordinateRow230, coordinateRow231, coordinateRow232, coordinateRow242, coordinateRow234],
       ![coordinateRow235, coordinateRow236, coordinateRow159, coordinateRow237, coordinateRow238, coordinateRow152, coordinateRow243, coordinateRow244], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 106 in the 8-atom cover, part 16. -/
def quadratureSimplex106 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow227, coordinateRow228, coordinateRow229, coordinateRow230, coordinateRow231, coordinateRow245, coordinateRow233, coordinateRow234],
       ![coordinateRow235, coordinateRow236, coordinateRow159, coordinateRow237, ![(mkRat 1179 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat (-621) 13)], coordinateRow246, coordinateRow156, coordinateRow241], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 107 in the 8-atom cover, part 16. -/
def quadratureSimplex107 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow227, coordinateRow228, coordinateRow229, coordinateRow230, coordinateRow247, coordinateRow232, coordinateRow233, coordinateRow234],
       ![coordinateRow235, coordinateRow236, coordinateRow159, coordinateRow248, coordinateRow249, coordinateRow150, coordinateRow240, coordinateRow241], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 108 in the 8-atom cover, part 16. -/
def quadratureSimplex108 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow227, coordinateRow228, coordinateRow229, coordinateRow230, coordinateRow247, coordinateRow232, coordinateRow242, coordinateRow234],
       ![coordinateRow235, coordinateRow236, coordinateRow159, coordinateRow248, coordinateRow249, ![(mkRat 917 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 2317 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13)], coordinateRow243, coordinateRow244], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 109 in the 8-atom cover, part 16. -/
def quadratureSimplex109 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow227, coordinateRow228, coordinateRow229, coordinateRow230, coordinateRow247, ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 150), (mkRat 241 1800), (mkRat 317 1800), (mkRat 131 600), (mkRat 131 600)], coordinateRow242, coordinateRow234],
       ![coordinateRow235, coordinateRow236, coordinateRow159, coordinateRow248, coordinateRow163, ![(mkRat (-1179) 13), (mkRat 621 13), (mkRat (-1179) 13), (mkRat (-2979) 13), (mkRat 621 13), (mkRat 621 13), (mkRat 621 13), (mkRat 621 13)], ![(mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13)], coordinateRow244], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 110 in the 8-atom cover, part 16. -/
def quadratureSimplex110 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow227, coordinateRow228, coordinateRow229, coordinateRow250, coordinateRow231, coordinateRow232, coordinateRow233, coordinateRow234],
       ![coordinateRow235, coordinateRow236, coordinateRow251, coordinateRow252, coordinateRow253, coordinateRow239, coordinateRow240, coordinateRow241], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 111 in the 8-atom cover, part 16. -/
def quadratureSimplex111 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow227, coordinateRow228, coordinateRow229, coordinateRow250, coordinateRow231, coordinateRow232, coordinateRow242, coordinateRow234],
       ![coordinateRow235, coordinateRow236, coordinateRow251, coordinateRow252, coordinateRow253, coordinateRow152, coordinateRow243, coordinateRow244], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 112 in the 8-atom cover, part 16. -/
def quadratureSimplex112 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow227, coordinateRow228, coordinateRow229, coordinateRow250, coordinateRow231, coordinateRow245, coordinateRow233, coordinateRow234],
       ![coordinateRow235, coordinateRow236, coordinateRow251, coordinateRow252, coordinateRow254, coordinateRow246, coordinateRow156, coordinateRow241], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 113 in the 8-atom cover, part 16. -/
def quadratureSimplex113 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow227, coordinateRow228, coordinateRow229, coordinateRow250, coordinateRow255, coordinateRow245, coordinateRow233, coordinateRow234],
       ![coordinateRow235, coordinateRow236, coordinateRow251, ![(mkRat 655 13), (mkRat 655 13), (mkRat (-345) 13), (mkRat 655 13), (mkRat 655 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat (-345) 13)], coordinateRow256, coordinateRow257, coordinateRow156, coordinateRow241], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 114 in the 8-atom cover, part 16. -/
def quadratureSimplex114 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow227, coordinateRow228, coordinateRow258, coordinateRow250, coordinateRow231, coordinateRow232, coordinateRow233, coordinateRow234],
       ![coordinateRow259, coordinateRow236, coordinateRow260, coordinateRow261, coordinateRow253, coordinateRow239, coordinateRow240, coordinateRow241], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 115 in the 8-atom cover, part 16. -/
def quadratureSimplex115 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow227, coordinateRow228, coordinateRow258, coordinateRow250, coordinateRow231, coordinateRow232, coordinateRow242, coordinateRow234],
       ![coordinateRow259, coordinateRow236, coordinateRow260, coordinateRow261, coordinateRow253, coordinateRow152, coordinateRow243, coordinateRow244], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 116 in the 8-atom cover, part 16. -/
def quadratureSimplex116 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow227, coordinateRow228, coordinateRow258, coordinateRow250, coordinateRow231, coordinateRow245, coordinateRow233, coordinateRow234],
       ![coordinateRow259, coordinateRow236, coordinateRow260, coordinateRow261, coordinateRow254, coordinateRow246, coordinateRow156, coordinateRow241], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 117 in the 8-atom cover, part 16. -/
def quadratureSimplex117 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow227, coordinateRow228, coordinateRow258, coordinateRow250, coordinateRow255, coordinateRow245, coordinateRow233, coordinateRow234],
       ![coordinateRow259, coordinateRow236, coordinateRow260, ![(mkRat 310 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 310 13), (mkRat (-690) 13), (mkRat 310 13), (mkRat 310 13)], coordinateRow256, coordinateRow257, coordinateRow156, coordinateRow241], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 118 in the 8-atom cover, part 16. -/
def quadratureSimplex118 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow227, coordinateRow228, coordinateRow258, ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 6 125), (mkRat 131 1000), (mkRat 131 1000), (mkRat 179 1000), (mkRat 107 500), (mkRat 107 500)], coordinateRow255, coordinateRow245, coordinateRow233, coordinateRow234],
       ![coordinateRow259, coordinateRow236, coordinateRow150, ![(mkRat (-620) 13), (mkRat (-2620) 13), (mkRat 1380 13), (mkRat 1380 13), (mkRat (-620) 13), (mkRat 1380 13), (mkRat (-620) 13), (mkRat (-620) 13)], ![(mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13)], coordinateRow257, coordinateRow156, coordinateRow241], 0, []⟩
/-- At leaf 0 of the 8-atom cover, part 16, these witnesses imply membership in simplex 0 from the active inequalities. -/
def coverLeaf0 : CubeRootPolytopeCutTree 7 :=
  .simplex 0 ![[(10, (mkRat 500 3))], [(9, (mkRat 1000 3))], [(3, 200)], [(13, (mkRat 800 3))], [(17, (mkRat 700 3))], [(16, (mkRat 3 2))], [(14, (mkRat 5 3))], [(0, (mkRat 1100 3))]]
/-- At leaf 1 of the 8-atom cover, part 16, these witnesses imply membership in simplex 37 from the active inequalities. -/
def coverLeaf1 : CubeRootPolytopeCutTree 7 :=
  .simplex 37 ![[(10, (mkRat 500 3))], [(1, (mkRat 1000 3))], [(3, 200)], [(13, (mkRat 800 3))], [(17, 400)], [(15, (mkRat 3 2))], [(14, (mkRat 5 3))], [(0, (mkRat 1100 3))]]
/-- At leaf 2 of the 8-atom cover, part 16, these witnesses imply membership in simplex 2 from the active inequalities. -/
def coverLeaf2 : CubeRootPolytopeCutTree 7 :=
  .simplex 2 ![[(10, (mkRat 500 3))], [(9, (mkRat 1000 3))], [(3, 200)], [(13, (mkRat 800 3))], [(15, (mkRat 7 6))], [(16, (mkRat 4 3))], [(17, (mkRat 1000 3))], [(0, (mkRat 1100 3))]]
/-- At leaf 3 of the 8-atom cover, part 16, these witnesses imply membership in simplex 3 from the active inequalities. -/
def coverLeaf3 : CubeRootPolytopeCutTree 7 :=
  .simplex 3 ![[(10, (mkRat 500 3))], [(9, (mkRat 1000 3))], [(3, 200)], [(13, (mkRat 800 3))], [(15, (mkRat 7 6))], [(14, (mkRat 4 3))], [(17, 300)], [(12, (mkRat 11 6))]]
/-- At leaf 4 of the 8-atom cover, part 16, these witnesses imply membership in simplex 9 from the active inequalities. -/
def coverLeaf4 : CubeRootPolytopeCutTree 7 :=
  .simplex 9 ![[(10, (mkRat 500 3))], [(9, (mkRat 1000 3))], [(3, 200)], [(5, (mkRat 800 3))], [(15, (mkRat 3 2))], [(16, (mkRat 800 3))], [(17, (mkRat 1000 3))], [(0, (mkRat 1100 3))]]
/-- At leaf 5 of the 8-atom cover, part 16, these witnesses imply membership in simplex 10 from the active inequalities. -/
def coverLeaf5 : CubeRootPolytopeCutTree 7 :=
  .simplex 10 ![[(10, (mkRat 500 3))], [(9, (mkRat 1000 3))], [(3, 200)], [(5, (mkRat 800 3))], [(15, (mkRat 3 2))], [(11, (mkRat 800 3))], [(17, 300)], [(12, (mkRat 11 6))]]
/-- At leaf 6 of the 8-atom cover, part 16, these witnesses imply membership in simplex 40 from the active inequalities. -/
def coverLeaf6 : CubeRootPolytopeCutTree 7 :=
  .simplex 40 ![[(10, (mkRat 500 3))], [(1, (mkRat 1000 3))], [(3, 200)], [(5, (mkRat 800 3))], [(15, (mkRat 3 2))], [(16, 400)], [(11, (mkRat 1000 3))], [(0, (mkRat 1100 3))]]
/-- At leaf 7 of the 8-atom cover, part 16, these witnesses imply membership in simplex 1 from the active inequalities. -/
def coverLeaf7 : CubeRootPolytopeCutTree 7 :=
  .simplex 1 ![[(10, (mkRat 500 3))], [(9, (mkRat 1000 3))], [(3, 200)], [(13, (mkRat 800 3))], [(17, (mkRat 700 3))], [(16, 300)], [(14, (mkRat 5 3))], [(15, (mkRat 1100 3))]]
/-- At leaf 8 of the 8-atom cover, part 16, these witnesses imply membership in simplex 38 from the active inequalities. -/
def coverLeaf8 : CubeRootPolytopeCutTree 7 :=
  .simplex 38 ![[(10, (mkRat 500 3))], [(1, (mkRat 1000 3))], [(3, 200)], [(13, (mkRat 800 3))], [(17, 400)], [(11, 300)], [(14, (mkRat 5 3))], [(15, (mkRat 1100 3))]]
/-- At leaf 9 of the 8-atom cover, part 16, these witnesses imply membership in simplex 4 from the active inequalities. -/
def coverLeaf9 : CubeRootPolytopeCutTree 7 :=
  .simplex 4 ![[(10, (mkRat 500 3))], [(9, (mkRat 1000 3))], [(3, 200)], [(13, (mkRat 800 3))], [(11, (mkRat 700 3))], [(12, (mkRat 5 3))], [(17, (mkRat 800 3))], [(15, 300)]]
/-- At leaf 10 of the 8-atom cover, part 16, these witnesses imply membership in simplex 5 from the active inequalities. -/
def coverLeaf10 : CubeRootPolytopeCutTree 7 :=
  .simplex 5 ![[(10, (mkRat 500 3))], [(9, (mkRat 1000 3))], [(3, 200)], [(13, (mkRat 800 3))], [(11, (mkRat 700 3))], [(14, (mkRat 5 3))], [(16, 300)], [(17, (mkRat 1100 3))]]
/-- At leaf 11 of the 8-atom cover, part 16, these witnesses imply membership in simplex 28 from the active inequalities. -/
def coverLeaf11 : CubeRootPolytopeCutTree 7 :=
  .simplex 28 ![[(10, (mkRat 500 3))], [(4, (mkRat 1000 3))], [(3, 200)], [(13, (mkRat 800 3))], [(11, (mkRat 700 3))], [(0, (mkRat 1000 3))], [(16, 300)], [(17, (mkRat 1100 3))]]
/-- At leaf 12 of the 8-atom cover, part 16, these witnesses imply membership in simplex 27 from the active inequalities. -/
def coverLeaf12 : CubeRootPolytopeCutTree 7 :=
  .simplex 27 ![[(10, (mkRat 500 3))], [(4, (mkRat 1000 3))], [(3, 200)], [(13, (mkRat 800 3))], [(11, (mkRat 700 3))], [(12, (mkRat 5 3))], [(17, (mkRat 800 3))], [(15, 300)]]
/-- At leaf 13 of the 8-atom cover, part 16, these witnesses imply membership in simplex 29 from the active inequalities. -/
def coverLeaf13 : CubeRootPolytopeCutTree 7 :=
  .simplex 29 ![[(10, (mkRat 500 3))], [(4, (mkRat 1000 3))], [(3, 200)], [(13, (mkRat 800 3))], [(17, (mkRat 700 3))], [(16, 300)], [(0, (mkRat 1000 3))], [(15, (mkRat 1100 3))]]
/-- At leaf 14 of the 8-atom cover, part 16, these witnesses imply membership in simplex 39 from the active inequalities. -/
def coverLeaf14 : CubeRootPolytopeCutTree 7 :=
  .simplex 39 ![[(10, (mkRat 500 3))], [(1, (mkRat 1000 3))], [(3, 200)], [(13, (mkRat 800 3))], [(17, 400)], [(11, 300)], [(0, (mkRat 1000 3))], [(15, (mkRat 1100 3))]]
/-- At leaf 15 of the 8-atom cover, part 16, these witnesses imply membership in simplex 20 from the active inequalities. -/
def coverLeaf15 : CubeRootPolytopeCutTree 7 :=
  .simplex 20 ![[(10, (mkRat 500 3))], [(6, (mkRat 1000 3))], [(2, 200)], [(11, (mkRat 700 3))], [(16, (mkRat 5 3))], [(14, (mkRat 700 3))], [(17, (mkRat 1100 3))], [(15, 300)]]
/-- At leaf 16 of the 8-atom cover, part 16, these witnesses imply membership in simplex 32 from the active inequalities. -/
def coverLeaf16 : CubeRootPolytopeCutTree 7 :=
  .simplex 32 ![[(10, (mkRat 500 3))], [(4, (mkRat 1000 3))], [(2, 200)], [(11, (mkRat 700 3))], [(0, (mkRat 1000 3))], [(17, 300)], [(14, (mkRat 700 3))], [(15, 300)]]
/-- At leaf 17 of the 8-atom cover, part 16, these witnesses imply membership in simplex 17 from the active inequalities. -/
def coverLeaf17 : CubeRootPolytopeCutTree 7 :=
  .simplex 17 ![[(10, (mkRat 500 3))], [(6, (mkRat 1000 3))], [(2, 200)], [(5, (mkRat 700 3))], [(16, (mkRat 4 3))], [(14, (mkRat 700 3))], [(0, (mkRat 1100 3))], [(15, 300)]]
/-- At leaf 18 of the 8-atom cover, part 16, these witnesses imply membership in simplex 19 from the active inequalities. -/
def coverLeaf18 : CubeRootPolytopeCutTree 7 :=
  .simplex 19 ![[(10, (mkRat 500 3))], [(6, (mkRat 1000 3))], [(2, 200)], [(11, (mkRat 700 3))], [(17, (mkRat 5 3))], [(13, (mkRat 700 3))], [(15, 300)], [(16, (mkRat 1100 3))]]
/-- At leaf 19 of the 8-atom cover, part 16, these witnesses imply membership in simplex 16 from the active inequalities. -/
def coverLeaf19 : CubeRootPolytopeCutTree 7 :=
  .simplex 16 ![[(10, (mkRat 500 3))], [(6, (mkRat 1000 3))], [(2, 200)], [(5, (mkRat 700 3))], [(17, (mkRat 4 3))], [(13, (mkRat 700 3))], [(15, 300)], [(12, (mkRat 11 6))]]
/-- At leaf 20 of the 8-atom cover, part 16, these witnesses imply membership in simplex 21 from the active inequalities. -/
def coverLeaf20 : CubeRootPolytopeCutTree 7 :=
  .simplex 21 ![[(10, (mkRat 500 3))], [(6, (mkRat 1000 3))], [(2, 200)], [(11, (mkRat 700 3))], [(12, (mkRat 5 3))], [(16, (mkRat 800 3))], [(13, (mkRat 700 3))], [(17, 300)]]
/-- At leaf 21 of the 8-atom cover, part 16, these witnesses imply membership in simplex 33 from the active inequalities. -/
def coverLeaf21 : CubeRootPolytopeCutTree 7 :=
  .simplex 33 ![[(10, (mkRat 500 3))], [(4, (mkRat 1000 3))], [(2, 200)], [(11, (mkRat 700 3))], [(12, (mkRat 5 3))], [(15, (mkRat 800 3))], [(17, 300)], [(13, (mkRat 700 3))]]
/-- At leaf 22 of the 8-atom cover, part 16, these witnesses imply membership in simplex 23 from the active inequalities. -/
def coverLeaf22 : CubeRootPolytopeCutTree 7 :=
  .simplex 23 ![[(10, (mkRat 500 3))], [(6, (mkRat 1000 3))], [(2, 200)], [(17, (mkRat 700 3))], [(14, 300)], [(15, (mkRat 5 3))], [(16, (mkRat 1100 3))], [(13, 300)]]
/-- At leaf 23 of the 8-atom cover, part 16, these witnesses imply membership in simplex 42 from the active inequalities. -/
def coverLeaf23 : CubeRootPolytopeCutTree 7 :=
  .simplex 42 ![[(10, (mkRat 500 3))], [(1, (mkRat 1000 3))], [(2, 200)], [(17, 400)], [(11, 300)], [(15, (mkRat 5 3))], [(16, (mkRat 1100 3))], [(13, 300)]]
/-- At leaf 24 of the 8-atom cover, part 16, these witnesses imply membership in simplex 31 from the active inequalities. -/
def coverLeaf24 : CubeRootPolytopeCutTree 7 :=
  .simplex 31 ![[(10, (mkRat 500 3))], [(4, (mkRat 1000 3))], [(2, 200)], [(11, (mkRat 700 3))], [(0, (mkRat 1000 3))], [(17, 300)], [(14, (mkRat 1100 3))], [(13, 300)]]
/-- At leaf 25 of the 8-atom cover, part 16, these witnesses imply membership in simplex 34 from the active inequalities. -/
def coverLeaf25 : CubeRootPolytopeCutTree 7 :=
  .simplex 34 ![[(10, (mkRat 500 3))], [(4, (mkRat 1000 3))], [(2, 200)], [(18, (mkRat 700 3))], [(17, 300)], [(0, (mkRat 1000 3))], [(16, (mkRat 1100 3))], [(13, 300)]]
/-- At leaf 26 of the 8-atom cover, part 16, these witnesses imply membership in simplex 43 from the active inequalities. -/
def coverLeaf26 : CubeRootPolytopeCutTree 7 :=
  .simplex 43 ![[(10, (mkRat 500 3))], [(1, (mkRat 1000 3))], [(2, 200)], [(18, 400)], [(11, 300)], [(0, (mkRat 1000 3))], [(16, (mkRat 1100 3))], [(13, 300)]]
/-- At leaf 27 of the 8-atom cover, part 16, these witnesses imply membership in simplex 18 from the active inequalities. -/
def coverLeaf27 : CubeRootPolytopeCutTree 7 :=
  .simplex 18 ![[(10, (mkRat 500 3))], [(6, (mkRat 1000 3))], [(2, 200)], [(5, (mkRat 700 3))], [(16, (mkRat 4 3))], [(14, (mkRat 1000 3))], [(0, (mkRat 1100 3))], [(13, 300)]]
/-- At leaf 28 of the 8-atom cover, part 16, these witnesses imply membership in simplex 22 from the active inequalities. -/
def coverLeaf28 : CubeRootPolytopeCutTree 7 :=
  .simplex 22 ![[(10, (mkRat 500 3))], [(6, (mkRat 1000 3))], [(2, 200)], [(17, (mkRat 700 3))], [(16, (mkRat 3 2))], [(15, (mkRat 5 3))], [(0, (mkRat 1100 3))], [(13, 300)]]
/-- At leaf 29 of the 8-atom cover, part 16, these witnesses imply membership in simplex 41 from the active inequalities. -/
def coverLeaf29 : CubeRootPolytopeCutTree 7 :=
  .simplex 41 ![[(10, (mkRat 500 3))], [(1, (mkRat 1000 3))], [(2, 200)], [(17, 400)], [(5, 300)], [(15, (mkRat 5 3))], [(0, (mkRat 1100 3))], [(13, 300)]]
/-- At leaf 30 of the 8-atom cover, part 16, these witnesses imply membership in simplex 6 from the active inequalities. -/
def coverLeaf30 : CubeRootPolytopeCutTree 7 :=
  .simplex 6 ![[(10, (mkRat 500 3))], [(9, (mkRat 1000 3))], [(3, 200)], [(14, (mkRat 4 3))], [(11, (mkRat 700 3))], [(12, (mkRat 7 3))], [(17, (mkRat 8 3))], [(16, 300)]]
/-- At leaf 31 of the 8-atom cover, part 16, these witnesses imply membership in simplex 7 from the active inequalities. -/
def coverLeaf31 : CubeRootPolytopeCutTree 7 :=
  .simplex 7 ![[(10, (mkRat 500 3))], [(9, (mkRat 1000 3))], [(3, 200)], [(14, (mkRat 4 3))], [(11, (mkRat 700 3))], [(15, (mkRat 700 3))], [(13, 3)], [(17, (mkRat 8 3))]]
/-- At leaf 32 of the 8-atom cover, part 16, these witnesses imply membership in simplex 30 from the active inequalities. -/
def coverLeaf32 : CubeRootPolytopeCutTree 7 :=
  .simplex 30 ![[(10, (mkRat 500 3))], [(4, (mkRat 1000 3))], [(3, 200)], [(14, (mkRat 4 3))], [(11, (mkRat 700 3))], [(12, (mkRat 7 3))], [(13, (mkRat 8 3))], [(16, 300)]]
/-- At leaf 33 of the 8-atom cover, part 16, these witnesses imply membership in simplex 8 from the active inequalities. -/
def coverLeaf33 : CubeRootPolytopeCutTree 7 :=
  .simplex 8 ![[(10, (mkRat 500 3))], [(9, (mkRat 1000 3))], [(3, 200)], [(14, (mkRat 4 3))], [(16, (mkRat 700 3))], [(15, (mkRat 800 3))], [(13, 3)], [(12, (mkRat 8 3))]]
/-- At leaf 34 of the 8-atom cover, part 16, these witnesses imply membership in simplex 11 from the active inequalities. -/
def coverLeaf34 : CubeRootPolytopeCutTree 7 :=
  .simplex 11 ![[(10, (mkRat 500 3))], [(9, (mkRat 1000 3))], [(3, 200)], [(5, (mkRat 800 3))], [(16, 300)], [(11, (mkRat 800 3))], [(13, 3)], [(12, (mkRat 8 3))]]
/-- At leaf 35 of the 8-atom cover, part 16, these witnesses imply membership in simplex 12 from the active inequalities. -/
def coverLeaf35 : CubeRootPolytopeCutTree 7 :=
  .simplex 12 ![[(10, (mkRat 500 3))], [(9, (mkRat 1000 3))], [(8, 200)], [(11, (mkRat 700 3))], [(15, (mkRat 1400 3))], [(17, (mkRat 4 3))], [(16, (mkRat 3 2))], [(14, (mkRat 13 6))]]
/-- At leaf 36 of the 8-atom cover, part 16, these witnesses imply membership in simplex 14 from the active inequalities. -/
def coverLeaf36 : CubeRootPolytopeCutTree 7 :=
  .simplex 14 ![[(10, (mkRat 500 3))], [(9, (mkRat 1000 3))], [(8, 200)], [(11, (mkRat 700 3))], [(18, (mkRat 7 6))], [(13, 3)], [(17, (mkRat 4 3))], [(14, (mkRat 13 6))]]
/-- At leaf 37 of the 8-atom cover, part 16, these witnesses imply membership in simplex 15 from the active inequalities. -/
def coverLeaf37 : CubeRootPolytopeCutTree 7 :=
  .simplex 15 ![[(10, (mkRat 500 3))], [(9, (mkRat 1000 3))], [(8, 200)], [(5, (mkRat 700 3))], [(18, (mkRat 4 3))], [(13, 3)], [(15, (mkRat 1600 3))], [(14, (mkRat 13 6))]]
/-- At leaf 38 of the 8-atom cover, part 16, these witnesses imply membership in simplex 13 from the active inequalities. -/
def coverLeaf38 : CubeRootPolytopeCutTree 7 :=
  .simplex 13 ![[(10, (mkRat 500 3))], [(9, (mkRat 1000 3))], [(8, 200)], [(11, (mkRat 700 3))], [(15, (mkRat 1400 3))], [(13, (mkRat 8 3))], [(16, 2)], [(17, (mkRat 1300 3))]]
/-- At leaf 39 of the 8-atom cover, part 16, these witnesses imply membership in simplex 35 from the active inequalities. -/
def coverLeaf39 : CubeRootPolytopeCutTree 7 :=
  .simplex 35 ![[(10, (mkRat 500 3))], [(4, (mkRat 1000 3))], [(8, 200)], [(11, (mkRat 700 3))], [(12, (mkRat 7 3))], [(13, (mkRat 8 3))], [(18, (mkRat 3 2))], [(14, (mkRat 7 6))]]
/-- At leaf 40 of the 8-atom cover, part 16, these witnesses imply membership in simplex 36 from the active inequalities. -/
def coverLeaf40 : CubeRootPolytopeCutTree 7 :=
  .simplex 36 ![[(10, (mkRat 500 3))], [(4, (mkRat 1000 3))], [(8, 200)], [(11, (mkRat 700 3))], [(15, (mkRat 1400 3)), (17, (mkRat 1400 3))], [(13, (mkRat 8 3))], [(17, (mkRat 700 3))], [(18, 2)]]
/-- At leaf 41 of the 8-atom cover, part 16, these witnesses imply membership in simplex 24 from the active inequalities. -/
def coverLeaf41 : CubeRootPolytopeCutTree 7 :=
  .simplex 24 ![[(10, (mkRat 500 3))], [(6, (mkRat 1000 3))], [(8, 200)], [(11, (mkRat 700 3))], [(17, (mkRat 4 3))], [(15, (mkRat 700 3))], [(18, (mkRat 3 2))], [(12, (mkRat 13 6))]]
/-- At leaf 42 of the 8-atom cover, part 16, these witnesses imply membership in simplex 25 from the active inequalities. -/
def coverLeaf42 : CubeRootPolytopeCutTree 7 :=
  .simplex 25 ![[(10, (mkRat 500 3))], [(6, (mkRat 1000 3))], [(8, 200)], [(11, (mkRat 700 3))], [(13, (mkRat 8 3))], [(15, (mkRat 700 3))], [(18, 2)], [(16, (mkRat 1300 3))]]
/-- At leaf 43 of the 8-atom cover, part 16, these witnesses imply membership in simplex 26 from the active inequalities. -/
def coverLeaf43 : CubeRootPolytopeCutTree 7 :=
  .simplex 26 ![[(10, (mkRat 500 3))], [(6, (mkRat 1000 3))], [(8, 200)], [(5, (mkRat 700 3))], [(17, (mkRat 4 3))], [(15, (mkRat 700 3))], [(13, 3)], [(12, (mkRat 13 6))]]
/-- At leaf 44 of the 8-atom cover, part 16, these witnesses imply membership in simplex 35 from the active inequalities. -/
def coverLeaf44 : CubeRootPolytopeCutTree 7 :=
  .simplex 35 ![[(10, (mkRat 500 3))], [(4, (mkRat 1000 3))], [(8, 200)], [(11, (mkRat 700 3))], [(12, (mkRat 7 3))], [(13, (mkRat 8 3))], [(17, (mkRat 3 2))], [(14, (mkRat 7 6))]]
/-- At leaf 45 of the 8-atom cover, part 16, these witnesses imply membership in simplex 36 from the active inequalities. -/
def coverLeaf45 : CubeRootPolytopeCutTree 7 :=
  .simplex 36 ![[(10, (mkRat 500 3))], [(4, (mkRat 1000 3))], [(8, 200)], [(11, (mkRat 700 3))], [(16, (mkRat 1400 3))], [(13, (mkRat 8 3))], [(15, (mkRat 700 3)), (16, (mkRat 700 3))], [(17, 2)]]
/-- At leaf 46 of the 8-atom cover, part 16, these witnesses imply membership in simplex 50 from the active inequalities. -/
def coverLeaf46 : CubeRootPolytopeCutTree 7 :=
  .simplex 50 ![[(7, (mkRat 500 3))], [(9, (mkRat 1000 3))], [(3, 200)], [(15, (mkRat 4 3))], [(11, (mkRat 700 3))], [(16, (mkRat 1100 3))], [(18, 4)], [(0, (mkRat 1600 3))]]
/-- At leaf 47 of the 8-atom cover, part 16, these witnesses imply membership in simplex 51 from the active inequalities. -/
def coverLeaf47 : CubeRootPolytopeCutTree 7 :=
  .simplex 51 ![[(7, (mkRat 500 3))], [(9, (mkRat 1000 3))], [(3, 200)], [(15, (mkRat 4 3))], [(11, (mkRat 700 3))], [(13, (mkRat 11 3))], [(18, (mkRat 7 3))], [(17, (mkRat 800 3))]]
/-- At leaf 48 of the 8-atom cover, part 16, these witnesses imply membership in simplex 57 from the active inequalities. -/
def coverLeaf48 : CubeRootPolytopeCutTree 7 :=
  .simplex 57 ![[(7, (mkRat 500 3))], [(4, (mkRat 1000 3))], [(3, 200)], [(15, (mkRat 4 3))], [(11, (mkRat 700 3))], [(13, (mkRat 11 3))], [(0, (mkRat 1400 3))], [(17, 300)]]
/-- At leaf 49 of the 8-atom cover, part 16, these witnesses imply membership in simplex 52 from the active inequalities. -/
def coverLeaf49 : CubeRootPolytopeCutTree 7 :=
  .simplex 52 ![[(7, (mkRat 500 3))], [(9, (mkRat 1000 3))], [(3, 200)], [(15, (mkRat 4 3))], [(17, (mkRat 700 3))], [(16, (mkRat 800 3))], [(13, 4)], [(0, (mkRat 1600 3))]]
/-- At leaf 50 of the 8-atom cover, part 16, these witnesses imply membership in simplex 53 from the active inequalities. -/
def coverLeaf50 : CubeRootPolytopeCutTree 7 :=
  .simplex 53 ![[(7, (mkRat 500 3))], [(9, (mkRat 1000 3))], [(3, 200)], [(5, (mkRat 800 3))], [(17, 300)], [(11, (mkRat 800 3))], [(13, 4)], [(0, (mkRat 1600 3))]]
/-- At leaf 51 of the 8-atom cover, part 16, these witnesses imply membership in simplex 44 from the active inequalities. -/
def coverLeaf51 : CubeRootPolytopeCutTree 7 :=
  .simplex 44 ![[(7, (mkRat 500 3))], [(9, (mkRat 1000 3))], [(8, 200)], [(11, (mkRat 700 3))], [(15, (mkRat 3 2))], [(17, (mkRat 11 6))], [(16, 4)], [(0, (mkRat 1600 3))]]
/-- At leaf 52 of the 8-atom cover, part 16, these witnesses imply membership in simplex 48 from the active inequalities. -/
def coverLeaf52 : CubeRootPolytopeCutTree 7 :=
  .simplex 48 ![[(7, (mkRat 500 3))], [(9, (mkRat 1000 3))], [(8, 200)], [(5, (mkRat 700 3))], [(17, (mkRat 4 3))], [(15, (mkRat 3 2))], [(14, 2)], [(0, (mkRat 1600 3))]]
/-- At leaf 53 of the 8-atom cover, part 16, these witnesses imply membership in simplex 45 from the active inequalities. -/
def coverLeaf53 : CubeRootPolytopeCutTree 7 :=
  .simplex 45 ![[(7, (mkRat 500 3))], [(9, (mkRat 1000 3))], [(8, 200)], [(11, (mkRat 700 3))], [(15, (mkRat 3 2))], [(14, (mkRat 11 6))], [(16, (mkRat 7 3))], [(17, (mkRat 800 3))]]
/-- At leaf 54 of the 8-atom cover, part 16, these witnesses imply membership in simplex 56 from the active inequalities. -/
def coverLeaf54 : CubeRootPolytopeCutTree 7 :=
  .simplex 56 ![[(7, (mkRat 500 3))], [(4, (mkRat 1000 3))], [(8, 200)], [(11, (mkRat 700 3))], [(15, (mkRat 3 2))], [(14, (mkRat 11 6))], [(0, (mkRat 1400 3))], [(17, 300)]]
/-- At leaf 55 of the 8-atom cover, part 16, these witnesses imply membership in simplex 47 from the active inequalities. -/
def coverLeaf55 : CubeRootPolytopeCutTree 7 :=
  .simplex 47 ![[(7, (mkRat 500 3))], [(9, (mkRat 1000 3))], [(8, 200)], [(11, (mkRat 700 3))], [(13, 3)], [(17, (mkRat 1400 3))], [(18, 2)], [(16, (mkRat 1300 3))]]
/-- At leaf 56 of the 8-atom cover, part 16, these witnesses imply membership in simplex 46 from the active inequalities. -/
def coverLeaf56 : CubeRootPolytopeCutTree 7 :=
  .simplex 46 ![[(7, (mkRat 500 3))], [(9, (mkRat 1000 3))], [(8, 200)], [(11, (mkRat 700 3))], [(13, 3)], [(15, (mkRat 7 6))], [(18, (mkRat 4 3))], [(14, (mkRat 13 6))]]
/-- At leaf 57 of the 8-atom cover, part 16, these witnesses imply membership in simplex 59 from the active inequalities. -/
def coverLeaf57 : CubeRootPolytopeCutTree 7 :=
  .simplex 59 ![[(7, (mkRat 500 3))], [(6, (mkRat 1000 3))], [(8, 200)], [(11, (mkRat 700 3))], [(13, 3)], [(17, (mkRat 700 3))], [(15, 2)], [(16, (mkRat 1300 3)), (17, (mkRat 1300 3))]]
/-- At leaf 58 of the 8-atom cover, part 16, these witnesses imply membership in simplex 59 from the active inequalities. -/
def coverLeaf58 : CubeRootPolytopeCutTree 7 :=
  .simplex 59 ![[(7, (mkRat 500 3))], [(6, (mkRat 1000 3))], [(8, 200)], [(11, (mkRat 700 3))], [(13, 3)], [(16, (mkRat 700 3)), (17, (mkRat 700 3))], [(15, 2)], [(17, (mkRat 1300 3))]]
/-- At leaf 59 of the 8-atom cover, part 16, these witnesses imply membership in simplex 54 from the active inequalities. -/
def coverLeaf59 : CubeRootPolytopeCutTree 7 :=
  .simplex 54 ![[(7, (mkRat 500 3))], [(4, (mkRat 1000 3))], [(8, 200)], [(11, (mkRat 700 3))], [(13, 3)], [(0, (mkRat 1400 3))], [(18, (mkRat 3 2))], [(14, (mkRat 7 6))]]
/-- At leaf 60 of the 8-atom cover, part 16, these witnesses imply membership in simplex 55 from the active inequalities. -/
def coverLeaf60 : CubeRootPolytopeCutTree 7 :=
  .simplex 55 ![[(7, (mkRat 500 3))], [(4, (mkRat 1000 3))], [(8, 200)], [(11, (mkRat 700 3))], [(13, 3)], [(17, (mkRat 1400 3))], [(16, (mkRat 700 3))], [(18, 2)]]
/-- At leaf 61 of the 8-atom cover, part 16, these witnesses imply membership in simplex 49 from the active inequalities. -/
def coverLeaf61 : CubeRootPolytopeCutTree 7 :=
  .simplex 49 ![[(7, (mkRat 500 3))], [(9, (mkRat 1000 3))], [(8, 200)], [(5, (mkRat 700 3))], [(15, (mkRat 4 3))], [(13, 3)], [(16, (mkRat 1600 3))], [(14, (mkRat 13 6))]]
/-- At leaf 62 of the 8-atom cover, part 16, these witnesses imply membership in simplex 58 from the active inequalities. -/
def coverLeaf62 : CubeRootPolytopeCutTree 7 :=
  .simplex 58 ![[(7, (mkRat 500 3))], [(6, (mkRat 1000 3))], [(8, 200)], [(5, (mkRat 700 3))], [(15, (mkRat 4 3))], [(13, 3)], [(16, (mkRat 700 3))], [(0, (mkRat 1300 3))]]
/-- At leaf 63 of the 8-atom cover, part 16, these witnesses imply membership in simplex 0 from the active inequalities. -/
def coverLeaf63 : CubeRootPolytopeCutTree 7 :=
  .simplex 0 ![[(6, (mkRat 1200 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1200 13))], [(9, (mkRat 1200 13))], [(5, (mkRat 1600 13))], [(11, (mkRat 1600 13))], [(12, (mkRat 18 13))], [(13, (mkRat 14 13))]]
/-- At leaf 64 of the 8-atom cover, part 16, these witnesses imply membership in simplex 2 from the active inequalities. -/
def coverLeaf64 : CubeRootPolytopeCutTree 7 :=
  .simplex 2 ![[(6, (mkRat 1200 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1200 13))], [(9, (mkRat 1200 13))], [(14, (mkRat 8 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 1800 13))], [(13, (mkRat 12 13))]]
/-- At leaf 65 of the 8-atom cover, part 16, these witnesses imply membership in simplex 23 from the active inequalities. -/
def coverLeaf65 : CubeRootPolytopeCutTree 7 :=
  .simplex 23 ![[(1, (mkRat 1200 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1200 13))], [(9, (mkRat 1200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 1800 13))], [(14, (mkRat 10 13))], [(5, (mkRat 2400 13))]]
/-- At leaf 66 of the 8-atom cover, part 16, these witnesses imply membership in simplex 1 from the active inequalities. -/
def coverLeaf66 : CubeRootPolytopeCutTree 7 :=
  .simplex 1 ![[(6, (mkRat 1200 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1200 13))], [(9, (mkRat 1200 13))], [(5, (mkRat 1600 13))], [(13, (mkRat 16 13))], [(12, (mkRat 12 13))], [(2, (mkRat 1400 13))]]
/-- At leaf 67 of the 8-atom cover, part 16, these witnesses imply membership in simplex 3 from the active inequalities. -/
def coverLeaf67 : CubeRootPolytopeCutTree 7 :=
  .simplex 3 ![[(6, (mkRat 1200 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1200 13))], [(4, (mkRat 1200 13))], [(11, (mkRat 2000 13))], [(14, (mkRat 22 13))], [(5, (mkRat 1600 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 68 of the 8-atom cover, part 16, these witnesses imply membership in simplex 4 from the active inequalities. -/
def coverLeaf68 : CubeRootPolytopeCutTree 7 :=
  .simplex 4 ![[(6, (mkRat 1200 13))], [(8, (mkRat 1400 13))], [(7, (mkRat 1200 13))], [(4, (mkRat 1200 13))], [(13, (mkRat 20 13))], [(5, (mkRat 1600 13))], [(14, (mkRat 12 13))], [(2, (mkRat 1400 13))]]
/-- At leaf 69 of the 8-atom cover, part 16, these witnesses imply membership in simplex 6 from the active inequalities. -/
def coverLeaf69 : CubeRootPolytopeCutTree 7 :=
  .simplex 6 ![[(6, (mkRat 1200 13))], [(8, (mkRat 1400 13))], [(10, (mkRat 1200 13))], [(11, (mkRat 1400 13))], [(9, (mkRat 1200 13))], [(5, (mkRat 1600 13))], [(14, (mkRat 18 13))], [(13, (mkRat 14 13))]]
/-- At leaf 70 of the 8-atom cover, part 16, these witnesses imply membership in simplex 7 from the active inequalities. -/
def coverLeaf70 : CubeRootPolytopeCutTree 7 :=
  .simplex 7 ![[(6, (mkRat 1200 13))], [(8, (mkRat 1400 13))], [(10, (mkRat 1200 13))], [(11, (mkRat 1400 13))], [(4, (mkRat 1200 13))], [(14, (mkRat 22 13))], [(5, (mkRat 1600 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 71 of the 8-atom cover, part 16, these witnesses imply membership in simplex 5 from the active inequalities. -/
def coverLeaf71 : CubeRootPolytopeCutTree 7 :=
  .simplex 5 ![[(6, (mkRat 1200 13))], [(8, (mkRat 1400 13))], [(10, (mkRat 1200 13))], [(11, (mkRat 1400 13))], [(9, (mkRat 1200 13))], [(12, (mkRat 8 13))], [(14, (mkRat 1800 13))], [(13, (mkRat 12 13))]]
/-- At leaf 72 of the 8-atom cover, part 16, these witnesses imply membership in simplex 8 from the active inequalities. -/
def coverLeaf72 : CubeRootPolytopeCutTree 7 :=
  .simplex 8 ![[(6, (mkRat 1200 13))], [(8, (mkRat 1400 13))], [(10, (mkRat 1200 13))], [(2, (mkRat 1400 13))], [(9, (mkRat 1200 13))], [(12, (mkRat 8 13))], [(14, (mkRat 2000 13))], [(0, (mkRat 2400 13))]]
/-- At leaf 73 of the 8-atom cover, part 16, these witnesses imply membership in simplex 22 from the active inequalities. -/
def coverLeaf73 : CubeRootPolytopeCutTree 7 :=
  .simplex 22 ![[(1, (mkRat 1200 13))], [(8, (mkRat 1400 13))], [(10, (mkRat 1200 13))], [(11, (mkRat 1400 13))], [(9, (mkRat 1200 13))], [(13, (mkRat 1800 13))], [(12, (mkRat 10 13))], [(5, (mkRat 2400 13))]]
/-- At leaf 74 of the 8-atom cover, part 16, these witnesses imply membership in simplex 20 from the active inequalities. -/
def coverLeaf74 : CubeRootPolytopeCutTree 7 :=
  .simplex 20 ![[(1, (mkRat 1200 13))], [(8, (mkRat 1400 13))], [(10, (mkRat 1200 13))], [(2, (mkRat 1400 13))], [(9, (mkRat 1200 13))], [(12, (mkRat 8 13))], [(14, (mkRat 10 13))], [(0, (mkRat 2400 13))]]
/-- At leaf 75 of the 8-atom cover, part 16, these witnesses imply membership in simplex 21 from the active inequalities. -/
def coverLeaf75 : CubeRootPolytopeCutTree 7 :=
  .simplex 21 ![[(1, (mkRat 1200 13))], [(8, (mkRat 1400 13))], [(10, (mkRat 1200 13))], [(2, (mkRat 1400 13))], [(9, (mkRat 1200 13))], [(13, (mkRat 1600 13))], [(14, (mkRat 10 13))], [(5, (mkRat 2400 13))]]
/-- At leaf 76 of the 8-atom cover, part 16, these witnesses imply membership in simplex 10 from the active inequalities. -/
def coverLeaf76 : CubeRootPolytopeCutTree 7 :=
  .simplex 10 ![[(6, (mkRat 1200 13))], [(3, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(7, (mkRat 1400 13))], [(9, (mkRat 1200 13))], [(5, (mkRat 1600 13))], [(13, (mkRat 18 13))], [(12, (mkRat 14 13))]]
/-- At leaf 77 of the 8-atom cover, part 16, these witnesses imply membership in simplex 11 from the active inequalities. -/
def coverLeaf77 : CubeRootPolytopeCutTree 7 :=
  .simplex 11 ![[(6, (mkRat 1200 13))], [(3, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(7, (mkRat 1400 13))], [(4, (mkRat 1200 13))], [(13, (mkRat 22 13))], [(5, (mkRat 1600 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 78 of the 8-atom cover, part 16, these witnesses imply membership in simplex 9 from the active inequalities. -/
def coverLeaf78 : CubeRootPolytopeCutTree 7 :=
  .simplex 9 ![[(6, (mkRat 1200 13))], [(3, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(7, (mkRat 1400 13))], [(9, (mkRat 1200 13))], [(11, (mkRat 8 13))], [(13, (mkRat 1800 13))], [(12, (mkRat 12 13))]]
/-- At leaf 79 of the 8-atom cover, part 16, these witnesses imply membership in simplex 12 from the active inequalities. -/
def coverLeaf79 : CubeRootPolytopeCutTree 7 :=
  .simplex 12 ![[(6, (mkRat 1200 13))], [(3, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(14, (mkRat 1400 13))], [(9, (mkRat 1200 13))], [(11, (mkRat 8 13))], [(13, (mkRat 2000 13))], [(0, (mkRat 2400 13))]]
/-- At leaf 80 of the 8-atom cover, part 16, these witnesses imply membership in simplex 13 from the active inequalities. -/
def coverLeaf80 : CubeRootPolytopeCutTree 7 :=
  .simplex 13 ![[(6, (mkRat 1200 13))], [(3, (mkRat 1400 13))], [(2, (mkRat 1600 13))], [(9, (mkRat 1200 13))], [(11, (mkRat 8 13))], [(14, (mkRat 2200 13))], [(7, (mkRat 2000 13))], [(0, (mkRat 2400 13))]]
/-- At leaf 81 of the 8-atom cover, part 16, these witnesses imply membership in simplex 19 from the active inequalities. -/
def coverLeaf81 : CubeRootPolytopeCutTree 7 :=
  .simplex 19 ![[(1, (mkRat 1200 13))], [(3, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(7, (mkRat 1400 13))], [(9, (mkRat 1200 13))], [(13, (mkRat 1800 13))], [(11, (mkRat 10 13))], [(5, (mkRat 2400 13))]]
/-- At leaf 82 of the 8-atom cover, part 16, these witnesses imply membership in simplex 17 from the active inequalities. -/
def coverLeaf82 : CubeRootPolytopeCutTree 7 :=
  .simplex 17 ![[(1, (mkRat 1200 13))], [(3, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(12, (mkRat 1400 13))], [(9, (mkRat 1200 13))], [(11, (mkRat 8 13))], [(14, (mkRat 10 13))], [(0, (mkRat 2400 13))]]
/-- At leaf 83 of the 8-atom cover, part 16, these witnesses imply membership in simplex 18 from the active inequalities. -/
def coverLeaf83 : CubeRootPolytopeCutTree 7 :=
  .simplex 18 ![[(1, (mkRat 1200 13))], [(3, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(12, (mkRat 1400 13))], [(9, (mkRat 1200 13))], [(13, (mkRat 1600 13))], [(14, (mkRat 10 13))], [(5, (mkRat 2400 13))]]
/-- At leaf 84 of the 8-atom cover, part 16, these witnesses imply membership in simplex 14 from the active inequalities. -/
def coverLeaf84 : CubeRootPolytopeCutTree 7 :=
  .simplex 14 ![[(1, (mkRat 1200 13))], [(3, (mkRat 1400 13))], [(2, (mkRat 1600 13))], [(12, (mkRat 1800 13))], [(9, (mkRat 1200 13))], [(13, (mkRat 8 13))], [(14, (mkRat 10 13))], [(0, (mkRat 2400 13))]]
/-- At leaf 85 of the 8-atom cover, part 16, these witnesses imply membership in simplex 15 from the active inequalities. -/
def coverLeaf85 : CubeRootPolytopeCutTree 7 :=
  .simplex 15 ![[(1, (mkRat 1200 13))], [(3, (mkRat 1400 13))], [(2, (mkRat 1600 13))], [(12, (mkRat 1800 13))], [(9, (mkRat 1200 13))], [(7, (mkRat 1600 13))], [(14, (mkRat 10 13))], [(5, (mkRat 2400 13))]]
/-- At leaf 86 of the 8-atom cover, part 16, these witnesses imply membership in simplex 16 from the active inequalities. -/
def coverLeaf86 : CubeRootPolytopeCutTree 7 :=
  .simplex 16 ![[(1, (mkRat 1200 13))], [(3, (mkRat 1400 13))], [(2, (mkRat 1600 13))], [(11, (mkRat 9 13))], [(9, (mkRat 1200 13))], [(13, (mkRat 11 13))], [(7, (mkRat 2000 13))], [(0, (mkRat 2400 13))]]
/-- At leaf 87 of the 8-atom cover, part 16, these witnesses imply membership in simplex 0 from the active inequalities. -/
def coverLeaf87 : CubeRootPolytopeCutTree 7 :=
  .simplex 0 ![[(2, (mkRat 700 3))], [(6, 300)], [(9, (mkRat 500 3))], [(11, 1)], [(12, (mkRat 4 3))], [(8, 200)], [(10, (mkRat 11 6))], [(0, 400)]]
/-- At leaf 88 of the 8-atom cover, part 16, these witnesses imply membership in simplex 2 from the active inequalities. -/
def coverLeaf88 : CubeRootPolytopeCutTree 7 :=
  .simplex 2 ![[(2, (mkRat 700 3))], [(6, 300)], [(9, (mkRat 500 3))], [(3, 200)], [(8, 200)], [(12, (mkRat 3 2))], [(5, (mkRat 1100 3))], [(0, 400)]]
/-- At leaf 89 of the 8-atom cover, part 16, these witnesses imply membership in simplex 3 from the active inequalities. -/
def coverLeaf89 : CubeRootPolytopeCutTree 7 :=
  .simplex 3 ![[(2, (mkRat 700 3))], [(6, 300)], [(12, (mkRat 5 6))], [(11, (mkRat 7 6))], [(3, (mkRat 800 3))], [(8, 200)], [(10, (mkRat 11 6))], [(0, 400)]]
/-- At leaf 90 of the 8-atom cover, part 16, these witnesses imply membership in simplex 16 from the active inequalities. -/
def coverLeaf90 : CubeRootPolytopeCutTree 7 :=
  .simplex 16 ![[(7, (mkRat 700 3))], [(6, 300)], [(9, (mkRat 700 3))], [(3, (mkRat 800 3))], [(8, 200)], [(12, (mkRat 3 2))], [(10, (mkRat 11 6))], [(0, 400)]]
/-- At leaf 91 of the 8-atom cover, part 16, these witnesses imply membership in simplex 1 from the active inequalities. -/
def coverLeaf91 : CubeRootPolytopeCutTree 7 :=
  .simplex 1 ![[(2, (mkRat 700 3))], [(6, 300)], [(9, (mkRat 500 3))], [(12, 1)], [(5, (mkRat 800 3))], [(8, 200)], [(10, (mkRat 3 2))], [(1, 400)]]
/-- At leaf 92 of the 8-atom cover, part 16, these witnesses imply membership in simplex 4 from the active inequalities. -/
def coverLeaf92 : CubeRootPolytopeCutTree 7 :=
  .simplex 4 ![[(2, (mkRat 700 3))], [(6, 300)], [(11, (mkRat 5 6))], [(12, (mkRat 7 6))], [(13, (mkRat 4 3))], [(8, 200)], [(10, (mkRat 3 2))], [(1, 400)]]
/-- At leaf 93 of the 8-atom cover, part 16, these witnesses imply membership in simplex 5 from the active inequalities. -/
def coverLeaf93 : CubeRootPolytopeCutTree 7 :=
  .simplex 5 ![[(2, (mkRat 700 3))], [(6, 300)], [(11, (mkRat 5 6))], [(5, (mkRat 700 3))], [(8, 200)], [(13, (mkRat 4 3))], [(3, 300)], [(1, 400)]]
/-- At leaf 94 of the 8-atom cover, part 16, these witnesses imply membership in simplex 17 from the active inequalities. -/
def coverLeaf94 : CubeRootPolytopeCutTree 7 :=
  .simplex 17 ![[(7, (mkRat 700 3))], [(6, 300)], [(9, (mkRat 700 3))], [(3, (mkRat 800 3))], [(8, 200)], [(12, 300)], [(10, (mkRat 5 3))], [(1, 400)]]
/-- At leaf 95 of the 8-atom cover, part 16, these witnesses imply membership in simplex 18 from the active inequalities. -/
def coverLeaf95 : CubeRootPolytopeCutTree 7 :=
  .simplex 18 ![[(7, (mkRat 700 3))], [(6, 300)], [(9, (mkRat 700 3))], [(13, (mkRat 800 3))], [(8, 200)], [(12, 300)], [(11, (mkRat 5 3))], [(1, 400)]]
/-- At leaf 96 of the 8-atom cover, part 16, these witnesses imply membership in simplex 19 from the active inequalities. -/
def coverLeaf96 : CubeRootPolytopeCutTree 7 :=
  .simplex 19 ![[(7, (mkRat 700 3))], [(6, 300)], [(5, (mkRat 700 3))], [(8, 200)], [(13, (mkRat 800 3))], [(3, 300)], [(11, (mkRat 5 3))], [(1, 400)]]
/-- At leaf 97 of the 8-atom cover, part 16, these witnesses imply membership in simplex 6 from the active inequalities. -/
def coverLeaf97 : CubeRootPolytopeCutTree 7 :=
  .simplex 6 ![[(2, (mkRat 700 3))], [(4, 300)], [(9, (mkRat 1000 3))], [(12, 1)], [(11, (mkRat 4 3))], [(8, 200)], [(10, (mkRat 11 6))], [(0, 400)]]
/-- At leaf 98 of the 8-atom cover, part 16, these witnesses imply membership in simplex 13 from the active inequalities. -/
def coverLeaf98 : CubeRootPolytopeCutTree 7 :=
  .simplex 13 ![[(7, (mkRat 700 3))], [(4, 300)], [(9, (mkRat 1000 3))], [(13, (mkRat 800 3))], [(8, 200)], [(12, (mkRat 3 2))], [(10, (mkRat 11 6))], [(0, 400)]]
/-- At leaf 99 of the 8-atom cover, part 16, these witnesses imply membership in simplex 10 from the active inequalities. -/
def coverLeaf99 : CubeRootPolytopeCutTree 7 :=
  .simplex 10 ![[(7, (mkRat 700 3))], [(4, 300)], [(3, (mkRat 1000 3))], [(13, (mkRat 1100 3))], [(8, 200)], [(11, (mkRat 3 2))], [(10, (mkRat 11 6))], [(0, 400)]]
/-- At leaf 100 of the 8-atom cover, part 16, these witnesses imply membership in simplex 8 from the active inequalities. -/
def coverLeaf100 : CubeRootPolytopeCutTree 7 :=
  .simplex 8 ![[(2, (mkRat 700 3))], [(4, 300)], [(9, (mkRat 1000 3))], [(13, 200)], [(8, 200)], [(11, (mkRat 3 2))], [(5, (mkRat 1100 3))], [(0, 400)]]
/-- At leaf 101 of the 8-atom cover, part 16, these witnesses imply membership in simplex 9 from the active inequalities. -/
def coverLeaf101 : CubeRootPolytopeCutTree 7 :=
  .simplex 9 ![[(2, (mkRat 700 3))], [(4, 300)], [(3, (mkRat 1000 3))], [(8, 200)], [(12, (mkRat 3 2))], [(13, (mkRat 1300 3))], [(5, (mkRat 1100 3))], [(0, 400)]]
/-- At leaf 102 of the 8-atom cover, part 16, these witnesses imply membership in simplex 12 from the active inequalities. -/
def coverLeaf102 : CubeRootPolytopeCutTree 7 :=
  .simplex 12 ![[(7, (mkRat 700 3))], [(4, 300)], [(3, (mkRat 1000 3))], [(12, (mkRat 11 6))], [(8, 200)], [(11, (mkRat 13 6))], [(5, (mkRat 1100 3))], [(0, 400)]]
/-- At leaf 103 of the 8-atom cover, part 16, these witnesses imply membership in simplex 14 from the active inequalities. -/
def coverLeaf103 : CubeRootPolytopeCutTree 7 :=
  .simplex 14 ![[(7, (mkRat 700 3))], [(4, 300)], [(9, (mkRat 1000 3))], [(12, (mkRat 800 3))], [(8, 200)], [(11, 300)], [(10, (mkRat 5 3))], [(1, 400)]]
/-- At leaf 104 of the 8-atom cover, part 16, these witnesses imply membership in simplex 11 from the active inequalities. -/
def coverLeaf104 : CubeRootPolytopeCutTree 7 :=
  .simplex 11 ![[(7, (mkRat 700 3))], [(4, 300)], [(3, (mkRat 1000 3))], [(12, (mkRat 1100 3))], [(8, 200)], [(5, 300)], [(10, (mkRat 5 3))], [(1, 400)]]
/-- At leaf 105 of the 8-atom cover, part 16, these witnesses imply membership in simplex 7 from the active inequalities. -/
def coverLeaf105 : CubeRootPolytopeCutTree 7 :=
  .simplex 7 ![[(2, (mkRat 700 3))], [(4, 300)], [(9, (mkRat 1000 3))], [(12, 1)], [(5, (mkRat 800 3))], [(8, 200)], [(10, (mkRat 3 2))], [(1, 400)]]
/-- At leaf 106 of the 8-atom cover, part 16, these witnesses imply membership in simplex 15 from the active inequalities. -/
def coverLeaf106 : CubeRootPolytopeCutTree 7 :=
  .simplex 15 ![[(7, (mkRat 700 3))], [(4, 300)], [(9, (mkRat 1000 3))], [(5, (mkRat 800 3))], [(8, 200)], [(11, 300)], [(12, (mkRat 5 3))], [(1, 400)]]
/-- At leaf 107 of the 8-atom cover, part 16, these witnesses imply membership in simplex 0 from the active inequalities. -/
def coverLeaf107 : CubeRootPolytopeCutTree 7 :=
  .simplex 0 ![[(7, (mkRat 1600 13))], [(8, (mkRat 1000 13))], [(6, (mkRat 1200 13))], [(9, (mkRat 2000 13))], [(10, (mkRat 9 13))], [(11, (mkRat 1400 13))], [(12, (mkRat 2000 13))], [(0, (mkRat 2200 13))]]
/-- At leaf 108 of the 8-atom cover, part 16, these witnesses imply membership in simplex 1 from the active inequalities. -/
def coverLeaf108 : CubeRootPolytopeCutTree 7 :=
  .simplex 1 ![[(7, (mkRat 1600 13))], [(8, (mkRat 1000 13))], [(6, (mkRat 1200 13))], [(9, (mkRat 2000 13))], [(10, (mkRat 9 13))], [(4, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(1, (mkRat 2200 13))]]
/-- At leaf 109 of the 8-atom cover, part 16, these witnesses imply membership in simplex 2 from the active inequalities. -/
def coverLeaf109 : CubeRootPolytopeCutTree 7 :=
  .simplex 2 ![[(7, (mkRat 1600 13))], [(8, (mkRat 1000 13))], [(6, (mkRat 1200 13))], [(9, (mkRat 2000 13))], [(2, (mkRat 1800 13))], [(11, (mkRat 2400 13))], [(4, (mkRat 2000 13))], [(0, (mkRat 2200 13))]]
/-- At leaf 110 of the 8-atom cover, part 16, these witnesses imply membership in simplex 3 from the active inequalities. -/
def coverLeaf110 : CubeRootPolytopeCutTree 7 :=
  .simplex 3 ![[(7, (mkRat 1600 13))], [(8, (mkRat 1000 13))], [(6, (mkRat 1200 13))], [(5, (mkRat 2000 13))], [(10, (mkRat 8 13))], [(2, (mkRat 1400 13))], [(11, (mkRat 2000 13))], [(0, (mkRat 2200 13))]]
/-- At leaf 111 of the 8-atom cover, part 16, these witnesses imply membership in simplex 4 from the active inequalities. -/
def coverLeaf111 : CubeRootPolytopeCutTree 7 :=
  .simplex 4 ![[(7, (mkRat 1600 13))], [(8, (mkRat 1000 13))], [(6, (mkRat 1200 13))], [(5, (mkRat 2000 13))], [(10, (mkRat 8 13))], [(12, (mkRat 7 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 2200 13))]]
/-- At leaf 112 of the 8-atom cover, part 16, these witnesses imply membership in simplex 5 from the active inequalities. -/
def coverLeaf112 : CubeRootPolytopeCutTree 7 :=
  .simplex 5 ![[(7, (mkRat 1600 13))], [(8, (mkRat 1000 13))], [(6, (mkRat 1200 13))], [(5, (mkRat 2000 13))], [(4, (mkRat 1600 13))], [(12, (mkRat 9 13))], [(2, (mkRat 1600 13))], [(1, (mkRat 2200 13))]]
/-- At leaf 113 of the 8-atom cover, part 16, these witnesses imply membership in simplex 6 from the active inequalities. -/
def coverLeaf113 : CubeRootPolytopeCutTree 7 :=
  .simplex 6 ![[(7, (mkRat 1600 13))], [(8, (mkRat 1000 13))], [(12, (mkRat 6 13))], [(9, (mkRat 1000 13))], [(5, (mkRat 1800 13))], [(10, (mkRat 1400 13))], [(11, (mkRat 2000 13))], [(0, (mkRat 2200 13))]]
/-- At leaf 114 of the 8-atom cover, part 16, these witnesses imply membership in simplex 10 from the active inequalities. -/
def coverLeaf114 : CubeRootPolytopeCutTree 7 :=
  .simplex 10 ![[(3, (mkRat 1600 13))], [(8, (mkRat 1000 13))], [(12, (mkRat 7 13))], [(6, (mkRat 1000 13))], [(5, (mkRat 1800 13))], [(10, (mkRat 1400 13))], [(11, (mkRat 2000 13))], [(0, (mkRat 2200 13))]]
/-- At leaf 115 of the 8-atom cover, part 16, these witnesses imply membership in simplex 7 from the active inequalities. -/
def coverLeaf115 : CubeRootPolytopeCutTree 7 :=
  .simplex 7 ![[(7, (mkRat 1600 13))], [(8, (mkRat 1000 13))], [(12, (mkRat 6 13))], [(9, (mkRat 1000 13))], [(5, (mkRat 1800 13))], [(4, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 2200 13))]]
/-- At leaf 116 of the 8-atom cover, part 16, these witnesses imply membership in simplex 11 from the active inequalities. -/
def coverLeaf116 : CubeRootPolytopeCutTree 7 :=
  .simplex 11 ![[(3, (mkRat 1600 13))], [(8, (mkRat 1000 13))], [(12, (mkRat 7 13))], [(6, (mkRat 1000 13))], [(5, (mkRat 1800 13))], [(4, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(1, (mkRat 2200 13))]]
/-- At leaf 117 of the 8-atom cover, part 16, these witnesses imply membership in simplex 8 from the active inequalities. -/
def coverLeaf117 : CubeRootPolytopeCutTree 7 :=
  .simplex 8 ![[(7, (mkRat 1600 13))], [(8, (mkRat 1000 13))], [(11, (mkRat 6 13))], [(9, (mkRat 1000 13))], [(12, (mkRat 9 13))], [(10, (mkRat 2400 13))], [(4, (mkRat 2000 13))], [(0, (mkRat 2200 13))]]
/-- At leaf 118 of the 8-atom cover, part 16, these witnesses imply membership in simplex 9 from the active inequalities. -/
def coverLeaf118 : CubeRootPolytopeCutTree 7 :=
  .simplex 9 ![[(7, (mkRat 1600 13))], [(8, (mkRat 1000 13))], [(11, (mkRat 6 13))], [(2, (mkRat 1000 13))], [(12, (mkRat 8 13))], [(5, (mkRat 2400 13))], [(4, (mkRat 2000 13))], [(0, (mkRat 2200 13))]]
/-- At leaf 119 of the 8-atom cover, part 16, these witnesses imply membership in simplex 12 from the active inequalities. -/
def coverLeaf119 : CubeRootPolytopeCutTree 7 :=
  .simplex 12 ![[(3, (mkRat 1600 13))], [(8, (mkRat 1000 13))], [(11, (mkRat 7 13))], [(6, (mkRat 1000 13))], [(12, (mkRat 9 13))], [(10, (mkRat 2400 13))], [(4, (mkRat 2000 13))], [(0, (mkRat 2200 13))]]
/-- At leaf 120 of the 8-atom cover, part 16, these witnesses imply membership in simplex 13 from the active inequalities. -/
def coverLeaf120 : CubeRootPolytopeCutTree 7 :=
  .simplex 13 ![[(3, (mkRat 1600 13))], [(8, (mkRat 1000 13))], [(11, (mkRat 7 13))], [(13, (mkRat 10 13))], [(12, (mkRat 8 13))], [(5, (mkRat 2400 13))], [(4, (mkRat 2000 13))], [(0, (mkRat 2200 13))]]
/-- At leaf 121 of the 8-atom cover, part 16, these witnesses imply membership in simplex 14 from the active inequalities. -/
def coverLeaf121 : CubeRootPolytopeCutTree 7 :=
  .simplex 14 ![[(3, (mkRat 1600 13))], [(8, (mkRat 1000 13))], [(2, (mkRat 1400 13))], [(13, (mkRat 20 13))], [(6, (mkRat 1600 13))], [(5, (mkRat 2400 13))], [(4, (mkRat 2000 13))], [(0, (mkRat 2200 13))]]
/-- Retrieves a row of the 8-atom mark table by its bounded index. -/
def rowAt (i : Fin 227) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 8)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 8-atom cover, part 16. -/
def simplexGroup01 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15]
/-- The list of simplices charged together as group 2 of the 8-atom cover, part 16. -/
def simplexGroup02 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20, quadratureSimplex21, quadratureSimplex22, quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27, quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31]
/-- The list of simplices charged together as group 3 of the 8-atom cover, part 16. -/
def simplexGroup03 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36, quadratureSimplex37, quadratureSimplex38, quadratureSimplex39, quadratureSimplex40, quadratureSimplex41, quadratureSimplex42, quadratureSimplex43, quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47]
/-- The list of simplices charged together as group 4 of the 8-atom cover, part 16. -/
def simplexGroup04 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex48, quadratureSimplex49, quadratureSimplex50, quadratureSimplex51, quadratureSimplex52, quadratureSimplex53, quadratureSimplex54, quadratureSimplex55, quadratureSimplex56, quadratureSimplex57, quadratureSimplex58, quadratureSimplex59]

end LeanGoldbach.CubeRootEightPolytopePart16
