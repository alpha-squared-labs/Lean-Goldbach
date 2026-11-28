/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part09.Data01

namespace LeanGoldbach.CubeRootEightPolytopePart09

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 8-atom cover, part 9. -/
def quadratureSimplex56 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow16, coordinateRow7],
       ![coordinateRow8, coordinateRow113, coordinateRow114, coordinateRow115, coordinateRow12, coordinateRow17, coordinateRow18, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 8-atom cover, part 9. -/
def quadratureSimplex57 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow3, coordinateRow4, coordinateRow20, coordinateRow6, coordinateRow7],
       ![coordinateRow8, coordinateRow113, coordinateRow114, coordinateRow115, coordinateRow21, coordinateRow22, coordinateRow23, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 8-atom cover, part 9. -/
def quadratureSimplex58 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow3, coordinateRow4, coordinateRow20, coordinateRow24, coordinateRow7],
       ![coordinateRow8, coordinateRow113, coordinateRow114, coordinateRow115, coordinateRow21, coordinateRow25, coordinateRow26, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 8-atom cover, part 9. -/
def quadratureSimplex59 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow3, coordinateRow4, coordinateRow28, coordinateRow16, coordinateRow7],
       ![coordinateRow8, coordinateRow113, coordinateRow114, coordinateRow115, coordinateRow29, coordinateRow30, coordinateRow31, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 8-atom cover, part 9. -/
def quadratureSimplex60 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow3, coordinateRow4, coordinateRow28, coordinateRow24, coordinateRow7],
       ![coordinateRow8, coordinateRow113, coordinateRow114, coordinateRow115, coordinateRow29, coordinateRow32, coordinateRow33, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 8-atom cover, part 9. -/
def quadratureSimplex61 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow3, coordinateRow20, coordinateRow34, coordinateRow35, coordinateRow36],
       ![coordinateRow8, coordinateRow113, coordinateRow114, coordinateRow116, coordinateRow38, coordinateRow39, coordinateRow40, coordinateRow41], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 8-atom cover, part 9. -/
def quadratureSimplex62 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow3, coordinateRow20, coordinateRow34, coordinateRow42, coordinateRow36],
       ![coordinateRow8, coordinateRow113, coordinateRow114, coordinateRow116, coordinateRow38, coordinateRow43, coordinateRow44, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 8-atom cover, part 9. -/
def quadratureSimplex63 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow3, coordinateRow20, coordinateRow6, coordinateRow35, coordinateRow36],
       ![coordinateRow8, coordinateRow113, coordinateRow114, coordinateRow116, coordinateRow22, coordinateRow46, coordinateRow47, coordinateRow41], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 8-atom cover, part 9. -/
def quadratureSimplex64 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow3, coordinateRow20, coordinateRow6, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow113, coordinateRow114, coordinateRow116, coordinateRow22, coordinateRow48, coordinateRow49, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 8-atom cover, part 9. -/
def quadratureSimplex65 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow3, coordinateRow20, coordinateRow42, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow113, coordinateRow114, coordinateRow116, coordinateRow50, coordinateRow44, coordinateRow51, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 8-atom cover, part 9. -/
def quadratureSimplex66 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow3, coordinateRow20, coordinateRow42, coordinateRow24, coordinateRow7],
       ![coordinateRow8, coordinateRow113, coordinateRow114, coordinateRow116, coordinateRow50, coordinateRow52, coordinateRow26, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 8-atom cover, part 9. -/
def quadratureSimplex67 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow3, coordinateRow53, coordinateRow5, coordinateRow6, coordinateRow7],
       ![coordinateRow8, coordinateRow113, coordinateRow114, coordinateRow117, coordinateRow55, coordinateRow56, coordinateRow14, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 8-atom cover, part 9. -/
def quadratureSimplex68 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow3, coordinateRow53, coordinateRow5, coordinateRow16, coordinateRow7],
       ![coordinateRow8, coordinateRow113, coordinateRow114, coordinateRow117, coordinateRow55, coordinateRow57, coordinateRow18, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 8-atom cover, part 9. -/
def quadratureSimplex69 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow3, coordinateRow53, coordinateRow6, coordinateRow35, coordinateRow36],
       ![coordinateRow8, coordinateRow113, coordinateRow114, coordinateRow117, coordinateRow58, coordinateRow59, coordinateRow47, coordinateRow41], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 8-atom cover, part 9. -/
def quadratureSimplex70 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow3, coordinateRow53, coordinateRow6, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow113, coordinateRow114, coordinateRow117, coordinateRow58, coordinateRow60, coordinateRow49, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 8-atom cover, part 9. -/
def quadratureSimplex71 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow3, coordinateRow53, coordinateRow5, coordinateRow6, coordinateRow35],
       ![coordinateRow8, coordinateRow113, coordinateRow114, coordinateRow117, coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow47], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 8-atom cover, part 9. -/
def quadratureSimplex72 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow3, coordinateRow4, coordinateRow20, coordinateRow34, coordinateRow35],
       ![coordinateRow8, coordinateRow113, coordinateRow114, coordinateRow118, coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow68], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 8-atom cover, part 9. -/
def quadratureSimplex73 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow3, coordinateRow4, coordinateRow20, coordinateRow6, coordinateRow35],
       ![coordinateRow8, coordinateRow113, coordinateRow114, coordinateRow118, coordinateRow65, coordinateRow22, coordinateRow69, coordinateRow47], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 8-atom cover, part 9. -/
def quadratureSimplex74 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow35],
       ![coordinateRow8, coordinateRow113, coordinateRow114, coordinateRow118, coordinateRow70, coordinateRow13, coordinateRow63, coordinateRow47], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 8-atom cover, part 9. -/
def quadratureSimplex75 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow20, coordinateRow119, coordinateRow34, coordinateRow35, coordinateRow36],
       ![coordinateRow8, coordinateRow113, coordinateRow120, coordinateRow38, coordinateRow121, coordinateRow122, coordinateRow40, coordinateRow41], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 8-atom cover, part 9. -/
def quadratureSimplex76 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow20, coordinateRow119, coordinateRow34, coordinateRow42, coordinateRow36],
       ![coordinateRow8, coordinateRow113, coordinateRow120, coordinateRow38, coordinateRow121, coordinateRow123, coordinateRow44, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 8-atom cover, part 9. -/
def quadratureSimplex77 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow20, coordinateRow119, coordinateRow124, coordinateRow35, coordinateRow36],
       ![coordinateRow8, coordinateRow113, coordinateRow120, coordinateRow38, coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow41], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 8-atom cover, part 9. -/
def quadratureSimplex78 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow20, coordinateRow119, coordinateRow124, coordinateRow128, coordinateRow36],
       ![coordinateRow8, coordinateRow113, coordinateRow120, coordinateRow38, coordinateRow125, coordinateRow129, coordinateRow130, coordinateRow131], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 8-atom cover, part 9. -/
def quadratureSimplex79 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow20, coordinateRow119, coordinateRow132, coordinateRow42, coordinateRow36],
       ![coordinateRow8, coordinateRow113, coordinateRow120, coordinateRow38, coordinateRow133, ![(mkRat (-1300) 3), 0, (mkRat 1300 3), (mkRat (-1300) 3), 0, (mkRat (-1300) 3), (mkRat 1300 3), 0], coordinateRow134, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 8-atom cover, part 9. -/
def quadratureSimplex80 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow20, coordinateRow119, coordinateRow132, coordinateRow128, coordinateRow36],
       ![coordinateRow8, coordinateRow113, coordinateRow120, coordinateRow38, coordinateRow133, coordinateRow135, coordinateRow136, coordinateRow131], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 8-atom cover, part 9. -/
def quadratureSimplex81 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow20, coordinateRow6, coordinateRow124, coordinateRow35, coordinateRow36],
       ![coordinateRow8, coordinateRow113, coordinateRow120, coordinateRow22, coordinateRow46, coordinateRow137, coordinateRow127, coordinateRow41], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 8-atom cover, part 9. -/
def quadratureSimplex82 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow20, coordinateRow6, coordinateRow124, coordinateRow128, coordinateRow36],
       ![coordinateRow8, coordinateRow113, coordinateRow120, coordinateRow22, coordinateRow46, coordinateRow138, coordinateRow130, coordinateRow131], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 8-atom cover, part 9. -/
def quadratureSimplex83 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow20, coordinateRow6, coordinateRow128, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow113, coordinateRow120, coordinateRow22, coordinateRow48, coordinateRow139, coordinateRow131, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 8-atom cover, part 9. -/
def quadratureSimplex84 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow20, coordinateRow132, coordinateRow42, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow113, coordinateRow120, coordinateRow50, coordinateRow140, coordinateRow141, coordinateRow51, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 8-atom cover, part 9. -/
def quadratureSimplex85 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow20, coordinateRow132, coordinateRow42, coordinateRow24, coordinateRow7],
       ![coordinateRow8, coordinateRow113, coordinateRow120, coordinateRow50, coordinateRow140, coordinateRow142, coordinateRow26, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 8-atom cover, part 9. -/
def quadratureSimplex86 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow20, coordinateRow132, coordinateRow128, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow113, coordinateRow120, coordinateRow50, coordinateRow135, coordinateRow143, coordinateRow131, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 87 in the 8-atom cover, part 9. -/
def quadratureSimplex87 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow144, coordinateRow53, coordinateRow5, coordinateRow6, coordinateRow7],
       ![coordinateRow8, coordinateRow113, coordinateRow145, coordinateRow146, coordinateRow147, coordinateRow56, coordinateRow14, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 88 in the 8-atom cover, part 9. -/
def quadratureSimplex88 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow144, coordinateRow53, coordinateRow5, coordinateRow16, coordinateRow7],
       ![coordinateRow8, coordinateRow113, coordinateRow145, coordinateRow146, coordinateRow147, coordinateRow57, coordinateRow18, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 89 in the 8-atom cover, part 9. -/
def quadratureSimplex89 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow144, coordinateRow53, coordinateRow6, coordinateRow35, coordinateRow36],
       ![coordinateRow8, coordinateRow113, coordinateRow145, coordinateRow146, coordinateRow148, coordinateRow59, coordinateRow47, coordinateRow41], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 90 in the 8-atom cover, part 9. -/
def quadratureSimplex90 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow144, coordinateRow53, coordinateRow6, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow113, coordinateRow145, coordinateRow146, coordinateRow148, coordinateRow60, coordinateRow49, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 91 in the 8-atom cover, part 9. -/
def quadratureSimplex91 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow144, coordinateRow53, coordinateRow5, coordinateRow6, coordinateRow35],
       ![coordinateRow8, coordinateRow113, coordinateRow145, coordinateRow146, coordinateRow149, coordinateRow62, coordinateRow63, coordinateRow47], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 92 in the 8-atom cover, part 9. -/
def quadratureSimplex92 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow144, coordinateRow6, coordinateRow124, coordinateRow35, coordinateRow36],
       ![coordinateRow8, coordinateRow113, coordinateRow145, coordinateRow78, coordinateRow59, coordinateRow137, coordinateRow127, coordinateRow41], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 93 in the 8-atom cover, part 9. -/
def quadratureSimplex93 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow144, coordinateRow6, coordinateRow124, coordinateRow128, coordinateRow36],
       ![coordinateRow8, coordinateRow113, coordinateRow145, coordinateRow78, coordinateRow59, coordinateRow138, coordinateRow130, coordinateRow131], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 94 in the 8-atom cover, part 9. -/
def quadratureSimplex94 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow144, coordinateRow6, coordinateRow128, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow113, coordinateRow145, coordinateRow78, coordinateRow60, coordinateRow139, coordinateRow131, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 95 in the 8-atom cover, part 9. -/
def quadratureSimplex95 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow144, coordinateRow5, coordinateRow6, coordinateRow124, coordinateRow35],
       ![coordinateRow8, coordinateRow113, coordinateRow145, coordinateRow150, coordinateRow62, coordinateRow63, coordinateRow151, coordinateRow152], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 96 in the 8-atom cover, part 9. -/
def quadratureSimplex96 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow4, coordinateRow20, coordinateRow119, coordinateRow34, coordinateRow35],
       ![coordinateRow8, coordinateRow113, coordinateRow153, coordinateRow65, coordinateRow66, coordinateRow154, coordinateRow122, coordinateRow68], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 97 in the 8-atom cover, part 9. -/
def quadratureSimplex97 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow4, coordinateRow20, coordinateRow119, coordinateRow124, coordinateRow35],
       ![coordinateRow8, coordinateRow113, coordinateRow153, coordinateRow65, coordinateRow66, coordinateRow155, coordinateRow126, coordinateRow152], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 98 in the 8-atom cover, part 9. -/
def quadratureSimplex98 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow4, coordinateRow20, coordinateRow6, coordinateRow124, coordinateRow35],
       ![coordinateRow8, coordinateRow113, coordinateRow153, coordinateRow65, coordinateRow22, coordinateRow69, coordinateRow151, coordinateRow152], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 99 in the 8-atom cover, part 9. -/
def quadratureSimplex99 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow124, coordinateRow35],
       ![coordinateRow8, coordinateRow113, coordinateRow153, coordinateRow70, coordinateRow13, coordinateRow63, coordinateRow151, coordinateRow152], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 100 in the 8-atom cover, part 9. -/
def quadratureSimplex100 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow119, coordinateRow156, coordinateRow90, coordinateRow95, coordinateRow36],
       ![coordinateRow8, coordinateRow157, coordinateRow38, coordinateRow133, coordinateRow158, ![(mkRat (-1441) 6), (mkRat (-1441) 6), (mkRat (-3641) 6), (mkRat 253 2), (mkRat (-1441) 6), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2)], coordinateRow97, coordinateRow101], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 101 in the 8-atom cover, part 9. -/
def quadratureSimplex101 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow119, coordinateRow156, coordinateRow90, coordinateRow42, coordinateRow36],
       ![coordinateRow8, coordinateRow157, coordinateRow38, coordinateRow133, coordinateRow158, ![(mkRat 1100 3), (mkRat (-1100) 3), (mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0], coordinateRow93, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 102 in the 8-atom cover, part 9. -/
def quadratureSimplex102 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow119, coordinateRow156, coordinateRow159, coordinateRow95, coordinateRow36],
       ![coordinateRow8, coordinateRow157, coordinateRow38, coordinateRow133, coordinateRow160, ![(mkRat 524 3), (mkRat 524 3), (mkRat 1324 3), -92, (mkRat 524 3), -92, -92, -92], coordinateRow161, coordinateRow101], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 103 in the 8-atom cover, part 9. -/
def quadratureSimplex103 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow119, coordinateRow156, coordinateRow159, coordinateRow128, coordinateRow36],
       ![coordinateRow8, coordinateRow157, coordinateRow38, coordinateRow133, coordinateRow160, coordinateRow162, coordinateRow163, coordinateRow131], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 104 in the 8-atom cover, part 9. -/
def quadratureSimplex104 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow119, coordinateRow156, coordinateRow132, coordinateRow42, coordinateRow36],
       ![coordinateRow8, coordinateRow157, coordinateRow38, coordinateRow133, coordinateRow164, ![(mkRat (-1300) 3), (mkRat 1300 3), (mkRat 1300 3), (mkRat (-1300) 3), 0, 0, 0, 0], coordinateRow134, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 105 in the 8-atom cover, part 9. -/
def quadratureSimplex105 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow119, coordinateRow156, coordinateRow132, coordinateRow128, coordinateRow36],
       ![coordinateRow8, coordinateRow157, coordinateRow38, coordinateRow133, coordinateRow164, coordinateRow165, coordinateRow136, coordinateRow131], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 106 in the 8-atom cover, part 9. -/
def quadratureSimplex106 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow119, coordinateRow34, coordinateRow90, coordinateRow95, coordinateRow36],
       ![coordinateRow8, coordinateRow157, coordinateRow38, coordinateRow121, coordinateRow123, coordinateRow96, coordinateRow97, coordinateRow101], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 107 in the 8-atom cover, part 9. -/
def quadratureSimplex107 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow119, coordinateRow34, coordinateRow90, coordinateRow42, coordinateRow36],
       ![coordinateRow8, coordinateRow157, coordinateRow38, coordinateRow121, coordinateRow123, coordinateRow92, coordinateRow93, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 108 in the 8-atom cover, part 9. -/
def quadratureSimplex108 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow119, coordinateRow34, coordinateRow35, coordinateRow95, coordinateRow36],
       ![coordinateRow8, coordinateRow157, coordinateRow38, coordinateRow121, coordinateRow122, coordinateRow40, coordinateRow102, coordinateRow101], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 109 in the 8-atom cover, part 9. -/
def quadratureSimplex109 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow119, coordinateRow124, coordinateRow159, coordinateRow95, coordinateRow36],
       ![coordinateRow8, coordinateRow157, coordinateRow38, coordinateRow125, coordinateRow129, coordinateRow166, coordinateRow161, coordinateRow101], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 110 in the 8-atom cover, part 9. -/
def quadratureSimplex110 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow119, coordinateRow124, coordinateRow159, coordinateRow128, coordinateRow36],
       ![coordinateRow8, coordinateRow157, coordinateRow38, coordinateRow125, coordinateRow129, coordinateRow167, coordinateRow163, coordinateRow131], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 111 in the 8-atom cover, part 9. -/
def quadratureSimplex111 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow119, coordinateRow124, coordinateRow35, coordinateRow95, coordinateRow36],
       ![coordinateRow8, coordinateRow157, coordinateRow38, coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow102, coordinateRow101], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 112 in the 8-atom cover, part 9. -/
def quadratureSimplex112 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow156, coordinateRow90, coordinateRow42, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow157, coordinateRow50, coordinateRow168, coordinateRow169, coordinateRow93, coordinateRow51, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 113 in the 8-atom cover, part 9. -/
def quadratureSimplex113 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow156, coordinateRow90, coordinateRow42, coordinateRow24, coordinateRow7],
       ![coordinateRow8, coordinateRow157, coordinateRow50, coordinateRow168, coordinateRow169, coordinateRow94, coordinateRow26, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 114 in the 8-atom cover, part 9. -/
def quadratureSimplex114 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow156, coordinateRow90, coordinateRow95, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow157, coordinateRow50, coordinateRow168, coordinateRow170, coordinateRow97, coordinateRow98, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 115 in the 8-atom cover, part 9. -/
def quadratureSimplex115 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow156, coordinateRow90, coordinateRow95, coordinateRow77, coordinateRow7],
       ![coordinateRow8, coordinateRow157, coordinateRow50, coordinateRow168, coordinateRow170, coordinateRow99, coordinateRow87, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 116 in the 8-atom cover, part 9. -/
def quadratureSimplex116 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow156, coordinateRow90, coordinateRow81, coordinateRow24, coordinateRow7],
       ![coordinateRow8, coordinateRow157, coordinateRow50, coordinateRow168, coordinateRow147, coordinateRow88, coordinateRow83, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 117 in the 8-atom cover, part 9. -/
def quadratureSimplex117 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow156, coordinateRow90, coordinateRow81, coordinateRow77, coordinateRow7],
       ![coordinateRow8, coordinateRow157, coordinateRow50, coordinateRow168, coordinateRow147, coordinateRow89, coordinateRow84, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 118 in the 8-atom cover, part 9. -/
def quadratureSimplex118 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow156, coordinateRow132, coordinateRow42, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow157, coordinateRow50, coordinateRow164, coordinateRow171, coordinateRow141, coordinateRow51, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 119 in the 8-atom cover, part 9. -/
def quadratureSimplex119 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow156, coordinateRow132, coordinateRow42, coordinateRow24, coordinateRow7],
       ![coordinateRow8, coordinateRow157, coordinateRow50, coordinateRow164, coordinateRow171, coordinateRow142, coordinateRow26, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 120 in the 8-atom cover, part 9. -/
def quadratureSimplex120 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow156, coordinateRow132, coordinateRow128, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow157, coordinateRow50, coordinateRow164, coordinateRow165, coordinateRow143, coordinateRow131, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 121 in the 8-atom cover, part 9. -/
def quadratureSimplex121 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow156, coordinateRow159, coordinateRow95, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow157, coordinateRow50, coordinateRow160, coordinateRow172, coordinateRow173, coordinateRow98, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 122 in the 8-atom cover, part 9. -/
def quadratureSimplex122 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow156, coordinateRow159, coordinateRow95, coordinateRow77, coordinateRow7],
       ![coordinateRow8, coordinateRow157, coordinateRow50, coordinateRow160, coordinateRow172, coordinateRow174, coordinateRow87, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 123 in the 8-atom cover, part 9. -/
def quadratureSimplex123 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow156, coordinateRow159, coordinateRow128, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow157, coordinateRow50, coordinateRow160, coordinateRow162, coordinateRow175, coordinateRow131, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 124 in the 8-atom cover, part 9. -/
def quadratureSimplex124 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow6, coordinateRow124, coordinateRow159, coordinateRow95, coordinateRow36],
       ![coordinateRow8, coordinateRow157, coordinateRow22, coordinateRow46, coordinateRow138, coordinateRow166, coordinateRow161, coordinateRow101], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 125 in the 8-atom cover, part 9. -/
def quadratureSimplex125 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow6, coordinateRow124, coordinateRow159, coordinateRow128, coordinateRow36],
       ![coordinateRow8, coordinateRow157, coordinateRow22, coordinateRow46, coordinateRow138, coordinateRow167, coordinateRow163, coordinateRow131], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 126 in the 8-atom cover, part 9. -/
def quadratureSimplex126 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow6, coordinateRow124, coordinateRow35, coordinateRow95, coordinateRow36],
       ![coordinateRow8, coordinateRow157, coordinateRow22, coordinateRow46, coordinateRow137, coordinateRow127, coordinateRow102, coordinateRow101], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 127 in the 8-atom cover, part 9. -/
def quadratureSimplex127 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow6, coordinateRow159, coordinateRow95, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow157, coordinateRow22, coordinateRow48, coordinateRow121, coordinateRow173, coordinateRow98, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 128 in the 8-atom cover, part 9. -/
def quadratureSimplex128 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow6, coordinateRow159, coordinateRow95, coordinateRow77, coordinateRow7],
       ![coordinateRow8, coordinateRow157, coordinateRow22, coordinateRow48, coordinateRow121, coordinateRow174, coordinateRow87, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 129 in the 8-atom cover, part 9. -/
def quadratureSimplex129 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow20, coordinateRow6, coordinateRow159, coordinateRow128, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow157, coordinateRow22, coordinateRow48, coordinateRow167, coordinateRow175, coordinateRow131, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 130 in the 8-atom cover, part 9. -/
def quadratureSimplex130 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow104, coordinateRow53, coordinateRow5, coordinateRow6, coordinateRow7],
       ![coordinateRow8, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow107, coordinateRow56, coordinateRow14, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 131 in the 8-atom cover, part 9. -/
def quadratureSimplex131 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow104, coordinateRow53, coordinateRow5, coordinateRow16, coordinateRow7],
       ![coordinateRow8, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow107, coordinateRow57, coordinateRow18, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 132 in the 8-atom cover, part 9. -/
def quadratureSimplex132 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow104, coordinateRow53, coordinateRow6, coordinateRow35, coordinateRow36],
       ![coordinateRow8, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow108, coordinateRow59, coordinateRow47, coordinateRow41], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 133 in the 8-atom cover, part 9. -/
def quadratureSimplex133 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow104, coordinateRow53, coordinateRow6, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow108, coordinateRow60, coordinateRow49, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 134 in the 8-atom cover, part 9. -/
def quadratureSimplex134 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow104, coordinateRow53, coordinateRow5, coordinateRow6, coordinateRow35],
       ![coordinateRow8, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow109, coordinateRow62, coordinateRow63, coordinateRow47], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 135 in the 8-atom cover, part 9. -/
def quadratureSimplex135 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow104, coordinateRow5, coordinateRow74, coordinateRow16, coordinateRow7],
       ![coordinateRow8, coordinateRow177, coordinateRow178, coordinateRow180, coordinateRow57, coordinateRow85, coordinateRow76, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 136 in the 8-atom cover, part 9. -/
def quadratureSimplex136 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow104, coordinateRow5, coordinateRow74, coordinateRow77, coordinateRow7],
       ![coordinateRow8, coordinateRow177, coordinateRow178, coordinateRow180, coordinateRow57, coordinateRow86, coordinateRow79, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 137 in the 8-atom cover, part 9. -/
def quadratureSimplex137 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow104, coordinateRow5, coordinateRow6, coordinateRow77, coordinateRow7],
       ![coordinateRow8, coordinateRow177, coordinateRow178, coordinateRow180, coordinateRow56, coordinateRow14, coordinateRow87, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 138 in the 8-atom cover, part 9. -/
def quadratureSimplex138 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow104, coordinateRow6, coordinateRow95, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow177, coordinateRow178, coordinateRow181, coordinateRow60, coordinateRow102, coordinateRow98, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 139 in the 8-atom cover, part 9. -/
def quadratureSimplex139 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow104, coordinateRow6, coordinateRow95, coordinateRow77, coordinateRow7],
       ![coordinateRow8, coordinateRow177, coordinateRow178, coordinateRow181, coordinateRow60, coordinateRow103, coordinateRow87, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 140 in the 8-atom cover, part 9. -/
def quadratureSimplex140 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow104, coordinateRow6, coordinateRow35, coordinateRow95, coordinateRow36],
       ![coordinateRow8, coordinateRow177, coordinateRow178, coordinateRow181, coordinateRow59, coordinateRow47, coordinateRow102, coordinateRow101], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 141 in the 8-atom cover, part 9. -/
def quadratureSimplex141 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow144, coordinateRow53, coordinateRow5, coordinateRow6, coordinateRow7],
       ![coordinateRow8, coordinateRow177, coordinateRow182, coordinateRow183, coordinateRow147, coordinateRow56, coordinateRow14, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 142 in the 8-atom cover, part 9. -/
def quadratureSimplex142 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow144, coordinateRow53, coordinateRow5, coordinateRow16, coordinateRow7],
       ![coordinateRow8, coordinateRow177, coordinateRow182, coordinateRow183, coordinateRow147, coordinateRow57, coordinateRow18, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 143 in the 8-atom cover, part 9. -/
def quadratureSimplex143 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow144, coordinateRow53, coordinateRow6, coordinateRow35, coordinateRow36],
       ![coordinateRow8, coordinateRow177, coordinateRow182, coordinateRow183, coordinateRow148, coordinateRow59, coordinateRow47, coordinateRow41], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 144 in the 8-atom cover, part 9. -/
def quadratureSimplex144 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow144, coordinateRow53, coordinateRow6, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow177, coordinateRow182, coordinateRow183, coordinateRow148, coordinateRow60, coordinateRow49, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 145 in the 8-atom cover, part 9. -/
def quadratureSimplex145 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow144, coordinateRow53, coordinateRow5, coordinateRow6, coordinateRow35],
       ![coordinateRow8, coordinateRow177, coordinateRow182, coordinateRow183, coordinateRow149, coordinateRow62, coordinateRow63, coordinateRow47], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 146 in the 8-atom cover, part 9. -/
def quadratureSimplex146 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow144, coordinateRow6, coordinateRow124, coordinateRow35, coordinateRow36],
       ![coordinateRow8, coordinateRow177, coordinateRow182, coordinateRow184, coordinateRow59, coordinateRow137, coordinateRow127, coordinateRow41], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 147 in the 8-atom cover, part 9. -/
def quadratureSimplex147 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow144, coordinateRow6, coordinateRow124, coordinateRow128, coordinateRow36],
       ![coordinateRow8, coordinateRow177, coordinateRow182, coordinateRow184, coordinateRow59, coordinateRow138, coordinateRow130, coordinateRow131], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 148 in the 8-atom cover, part 9. -/
def quadratureSimplex148 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow144, coordinateRow6, coordinateRow128, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow177, coordinateRow182, coordinateRow184, coordinateRow60, coordinateRow139, coordinateRow131, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 149 in the 8-atom cover, part 9. -/
def quadratureSimplex149 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow144, coordinateRow5, coordinateRow6, coordinateRow124, coordinateRow35],
       ![coordinateRow8, coordinateRow177, coordinateRow182, coordinateRow185, coordinateRow62, coordinateRow63, coordinateRow151, coordinateRow152], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 150 in the 8-atom cover, part 9. -/
def quadratureSimplex150 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow6, coordinateRow124, coordinateRow159, coordinateRow95, coordinateRow36],
       ![coordinateRow8, coordinateRow177, coordinateRow186, coordinateRow59, coordinateRow138, coordinateRow166, coordinateRow161, coordinateRow101], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 151 in the 8-atom cover, part 9. -/
def quadratureSimplex151 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow6, coordinateRow124, coordinateRow159, coordinateRow128, coordinateRow36],
       ![coordinateRow8, coordinateRow177, coordinateRow186, coordinateRow59, coordinateRow138, coordinateRow167, coordinateRow163, coordinateRow131], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 152 in the 8-atom cover, part 9. -/
def quadratureSimplex152 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow6, coordinateRow124, coordinateRow35, coordinateRow95, coordinateRow36],
       ![coordinateRow8, coordinateRow177, coordinateRow186, coordinateRow59, coordinateRow137, coordinateRow127, coordinateRow102, coordinateRow101], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 153 in the 8-atom cover, part 9. -/
def quadratureSimplex153 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow6, coordinateRow159, coordinateRow95, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow177, coordinateRow186, coordinateRow60, coordinateRow121, coordinateRow173, coordinateRow98, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 154 in the 8-atom cover, part 9. -/
def quadratureSimplex154 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow6, coordinateRow159, coordinateRow95, coordinateRow77, coordinateRow7],
       ![coordinateRow8, coordinateRow177, coordinateRow186, coordinateRow60, coordinateRow121, coordinateRow174, coordinateRow87, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 155 in the 8-atom cover, part 9. -/
def quadratureSimplex155 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow6, coordinateRow159, coordinateRow128, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow177, coordinateRow186, coordinateRow60, coordinateRow167, coordinateRow175, coordinateRow131, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 156 in the 8-atom cover, part 9. -/
def quadratureSimplex156 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow4, coordinateRow119, coordinateRow34, coordinateRow35, coordinateRow187],
       ![coordinateRow188, coordinateRow113, coordinateRow153, coordinateRow189, coordinateRow154, coordinateRow122, coordinateRow190, coordinateRow191], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 157 in the 8-atom cover, part 9. -/
def quadratureSimplex157 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow4, coordinateRow119, coordinateRow34, coordinateRow192, coordinateRow187],
       ![coordinateRow188, coordinateRow113, coordinateRow153, coordinateRow189, coordinateRow154, ![(mkRat (-1345) 3), -115, -115, (mkRat 655 3), (mkRat 655 3), -115, (mkRat 655 3), -115], coordinateRow193, coordinateRow194], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 158 in the 8-atom cover, part 9. -/
def quadratureSimplex158 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow4, coordinateRow119, coordinateRow124, coordinateRow35, coordinateRow187],
       ![coordinateRow188, coordinateRow113, coordinateRow153, coordinateRow189, coordinateRow155, coordinateRow126, coordinateRow195, coordinateRow191], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 159 in the 8-atom cover, part 9. -/
def quadratureSimplex159 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow4, coordinateRow119, coordinateRow124, coordinateRow196, coordinateRow187],
       ![coordinateRow188, coordinateRow113, coordinateRow153, coordinateRow189, coordinateRow155, ![-161, (mkRat 217 3), (mkRat 917 3), (mkRat 217 3), (mkRat 917 3), -161, (mkRat 217 3), -161], coordinateRow197, coordinateRow142], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 160 in the 8-atom cover, part 9. -/
def quadratureSimplex160 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow4, coordinateRow119, coordinateRow198, coordinateRow192, coordinateRow187],
       ![coordinateRow188, coordinateRow113, coordinateRow153, coordinateRow189, coordinateRow199, ![(mkRat 1883 3), 161, 161, (mkRat (-917) 3), (mkRat (-917) 3), 161, (mkRat (-917) 3), 161], ![(mkRat (-1048) 3), (mkRat (-1048) 3), (mkRat (-2648) 3), 184, (mkRat (-1048) 3), 184, 184, 184], coordinateRow194], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 161 in the 8-atom cover, part 9. -/
def quadratureSimplex161 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow4, coordinateRow119, coordinateRow198, coordinateRow196, coordinateRow187],
       ![coordinateRow188, coordinateRow113, coordinateRow153, coordinateRow189, coordinateRow199, ![322, (mkRat (-434) 3), (mkRat (-1834) 3), (mkRat (-434) 3), (mkRat (-1834) 3), 322, (mkRat (-434) 3), 322], ![(mkRat 1703 6), (mkRat 1703 6), (mkRat 4303 6), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2)], coordinateRow142], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 162 in the 8-atom cover, part 9. -/
def quadratureSimplex162 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow4, coordinateRow5, coordinateRow124, coordinateRow35, coordinateRow187],
       ![coordinateRow188, coordinateRow113, coordinateRow153, coordinateRow70, coordinateRow200, coordinateRow151, coordinateRow195, coordinateRow191], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 163 in the 8-atom cover, part 9. -/
def quadratureSimplex163 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow4, coordinateRow5, coordinateRow124, coordinateRow196, coordinateRow187],
       ![coordinateRow188, coordinateRow113, coordinateRow153, coordinateRow70, coordinateRow200, coordinateRow201, coordinateRow197, coordinateRow142], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 164 in the 8-atom cover, part 9. -/
def quadratureSimplex164 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow3, coordinateRow4, coordinateRow34, coordinateRow35, coordinateRow187],
       ![coordinateRow188, coordinateRow113, coordinateRow114, coordinateRow118, coordinateRow189, coordinateRow67, coordinateRow190, coordinateRow191], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 165 in the 8-atom cover, part 9. -/
def quadratureSimplex165 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow3, coordinateRow4, coordinateRow34, coordinateRow192, coordinateRow187],
       ![coordinateRow188, coordinateRow113, coordinateRow114, coordinateRow118, coordinateRow189, coordinateRow202, coordinateRow193, coordinateRow194], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 166 in the 8-atom cover, part 9. -/
def quadratureSimplex166 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow35, coordinateRow187],
       ![coordinateRow188, coordinateRow113, coordinateRow114, coordinateRow118, coordinateRow70, coordinateRow200, coordinateRow203, coordinateRow191], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 167 in the 8-atom cover, part 9. -/
def quadratureSimplex167 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow3, coordinateRow53, coordinateRow5, coordinateRow35, coordinateRow187],
       ![coordinateRow188, coordinateRow113, coordinateRow114, coordinateRow117, coordinateRow61, coordinateRow204, coordinateRow203, coordinateRow191], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 168 in the 8-atom cover, part 9. -/
def quadratureSimplex168 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow144, coordinateRow5, coordinateRow124, coordinateRow35, coordinateRow187],
       ![coordinateRow188, coordinateRow113, coordinateRow145, coordinateRow150, coordinateRow204, coordinateRow151, coordinateRow195, coordinateRow191], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 169 in the 8-atom cover, part 9. -/
def quadratureSimplex169 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow144, coordinateRow5, coordinateRow124, coordinateRow196, coordinateRow187],
       ![coordinateRow188, coordinateRow113, coordinateRow145, coordinateRow150, coordinateRow204, coordinateRow201, coordinateRow197, coordinateRow142], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 170 in the 8-atom cover, part 9. -/
def quadratureSimplex170 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow144, coordinateRow53, coordinateRow5, coordinateRow35, coordinateRow187],
       ![coordinateRow188, coordinateRow113, coordinateRow145, coordinateRow146, coordinateRow149, coordinateRow204, coordinateRow203, coordinateRow191], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 171 in the 8-atom cover, part 9. -/
def quadratureSimplex171 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow34, coordinateRow35, coordinateRow187],
       ![coordinateRow188, coordinateRow9, coordinateRow10, coordinateRow64, coordinateRow189, coordinateRow67, coordinateRow190, coordinateRow191], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 172 in the 8-atom cover, part 9. -/
def quadratureSimplex172 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow34, coordinateRow192, coordinateRow187],
       ![coordinateRow188, coordinateRow9, coordinateRow10, coordinateRow64, coordinateRow189, coordinateRow202, coordinateRow193, coordinateRow194], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 173 in the 8-atom cover, part 9. -/
def quadratureSimplex173 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow35, coordinateRow187],
       ![coordinateRow188, coordinateRow9, coordinateRow10, coordinateRow64, coordinateRow70, coordinateRow200, coordinateRow203, coordinateRow191], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 174 in the 8-atom cover, part 9. -/
def quadratureSimplex174 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow53, coordinateRow5, coordinateRow35, coordinateRow187],
       ![coordinateRow188, coordinateRow9, coordinateRow10, coordinateRow54, coordinateRow61, coordinateRow204, coordinateRow203, coordinateRow191], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 175 in the 8-atom cover, part 9. -/
def quadratureSimplex175 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow104, coordinateRow53, coordinateRow5, coordinateRow35, coordinateRow187],
       ![coordinateRow188, coordinateRow9, coordinateRow105, coordinateRow106, coordinateRow109, coordinateRow204, coordinateRow203, coordinateRow191], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 176 in the 8-atom cover, part 9. -/
def quadratureSimplex176 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow144, coordinateRow5, coordinateRow124, coordinateRow35, coordinateRow187],
       ![coordinateRow188, coordinateRow177, coordinateRow182, coordinateRow185, coordinateRow204, coordinateRow151, coordinateRow195, coordinateRow191], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 177 in the 8-atom cover, part 9. -/
def quadratureSimplex177 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow144, coordinateRow5, coordinateRow124, coordinateRow196, coordinateRow187],
       ![coordinateRow188, coordinateRow177, coordinateRow182, coordinateRow185, coordinateRow204, coordinateRow201, coordinateRow197, coordinateRow142], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 178 in the 8-atom cover, part 9. -/
def quadratureSimplex178 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow144, coordinateRow53, coordinateRow5, coordinateRow35, coordinateRow187],
       ![coordinateRow188, coordinateRow177, coordinateRow182, coordinateRow183, coordinateRow149, coordinateRow204, coordinateRow203, coordinateRow191], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 179 in the 8-atom cover, part 9. -/
def quadratureSimplex179 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow176, coordinateRow104, coordinateRow53, coordinateRow5, coordinateRow35, coordinateRow187],
       ![coordinateRow188, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow109, coordinateRow204, coordinateRow203, coordinateRow191], 0, []⟩
/-- At leaf 0 of the 8-atom cover, part 9, these witnesses imply membership in simplex 0 from the active inequalities. -/
def coverLeaf0 : CubeRootPolytopeCutTree 7 :=
  .simplex 0 ![[(3, 300)], [(5, 200)], [(18, (mkRat 800 3))], [(19, 400)], [(17, 300)], [(13, (mkRat 800 3))], [(14, (mkRat 11 6))], [(12, (mkRat 1600 3))]]
/-- At leaf 1 of the 8-atom cover, part 9, these witnesses imply membership in simplex 28 from the active inequalities. -/
def coverLeaf1 : CubeRootPolytopeCutTree 7 :=
  .simplex 28 ![[(3, 300)], [(5, 200)], [(4, (mkRat 800 3))], [(17, 300)], [(13, (mkRat 800 3))], [(14, (mkRat 11 6))], [(19, 400)], [(9, (mkRat 1600 3))]]
/-- At leaf 2 of the 8-atom cover, part 9, these witnesses imply membership in simplex 55 from the active inequalities. -/
def coverLeaf2 : CubeRootPolytopeCutTree 7 :=
  .simplex 55 ![[(3, 300)], [(10, 200)], [(18, (mkRat 1000 3))], [(4, 400)], [(17, 300)], [(13, (mkRat 800 3))], [(14, (mkRat 11 6))], [(12, (mkRat 1600 3))]]
/-- At leaf 3 of the 8-atom cover, part 9, these witnesses imply membership in simplex 12 from the active inequalities. -/
def coverLeaf3 : CubeRootPolytopeCutTree 7 :=
  .simplex 12 ![[(3, 300)], [(5, 200)], [(19, (mkRat 800 3))], [(18, 400)], [(17, (mkRat 1100 3))], [(16, (mkRat 800 3))], [(14, (mkRat 11 6))], [(12, (mkRat 1600 3))]]
/-- At leaf 4 of the 8-atom cover, part 9, these witnesses imply membership in simplex 67 from the active inequalities. -/
def coverLeaf4 : CubeRootPolytopeCutTree 7 :=
  .simplex 67 ![[(3, 300)], [(10, 200)], [(19, (mkRat 1000 3))], [(15, 400)], [(17, (mkRat 1100 3))], [(16, (mkRat 800 3))], [(14, (mkRat 11 6))], [(12, (mkRat 1600 3))]]
/-- At leaf 5 of the 8-atom cover, part 9, these witnesses imply membership in simplex 44 from the active inequalities. -/
def coverLeaf5 : CubeRootPolytopeCutTree 7 :=
  .simplex 44 ![[(3, 300)], [(5, 200)], [(15, (mkRat 800 3))], [(18, (mkRat 700 3))], [(19, (mkRat 1100 3))], [(16, (mkRat 800 3))], [(14, (mkRat 11 6))], [(12, (mkRat 1600 3))]]
/-- At leaf 6 of the 8-atom cover, part 9, these witnesses imply membership in simplex 51 from the active inequalities. -/
def coverLeaf6 : CubeRootPolytopeCutTree 7 :=
  .simplex 51 ![[(3, 300)], [(5, 200)], [(15, (mkRat 800 3))], [(17, (mkRat 700 3))], [(16, (mkRat 800 3))], [(14, (mkRat 11 6))], [(19, 400)], [(9, (mkRat 1600 3))]]
/-- At leaf 7 of the 8-atom cover, part 9, these witnesses imply membership in simplex 15 from the active inequalities. -/
def coverLeaf7 : CubeRootPolytopeCutTree 7 :=
  .simplex 15 ![[(3, 300)], [(5, 200)], [(18, (mkRat 800 3))], [(19, 400)], [(13, (mkRat 1100 3))], [(2, (mkRat 1100 3))], [(16, (mkRat 1400 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 8 of the 8-atom cover, part 9, these witnesses imply membership in simplex 47 from the active inequalities. -/
def coverLeaf8 : CubeRootPolytopeCutTree 7 :=
  .simplex 47 ![[(3, 300)], [(5, 200)], [(15, (mkRat 800 3))], [(19, (mkRat 700 3))], [(17, (mkRat 1100 3))], [(2, (mkRat 1100 3))], [(16, (mkRat 1400 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 9 of the 8-atom cover, part 9, these witnesses imply membership in simplex 70 from the active inequalities. -/
def coverLeaf9 : CubeRootPolytopeCutTree 7 :=
  .simplex 70 ![[(3, 300)], [(10, 200)], [(18, (mkRat 1000 3))], [(15, 400)], [(13, (mkRat 1100 3))], [(2, (mkRat 1100 3))], [(16, (mkRat 1400 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 10 of the 8-atom cover, part 9, these witnesses imply membership in simplex 52 from the active inequalities. -/
def coverLeaf10 : CubeRootPolytopeCutTree 7 :=
  .simplex 52 ![[(3, 300)], [(5, 200)], [(15, (mkRat 800 3))], [(13, (mkRat 700 3))], [(2, (mkRat 1100 3))], [(17, (mkRat 1000 3))], [(18, (mkRat 1400 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 11 of the 8-atom cover, part 9, these witnesses imply membership in simplex 53 from the active inequalities. -/
def coverLeaf11 : CubeRootPolytopeCutTree 7 :=
  .simplex 53 ![[(3, 300)], [(5, 200)], [(15, (mkRat 800 3))], [(13, (mkRat 700 3))], [(2, (mkRat 1100 3))], [(16, (mkRat 1000 3))], [(18, 400)], [(9, (mkRat 1600 3))]]
/-- At leaf 12 of the 8-atom cover, part 9, these witnesses imply membership in simplex 130 from the active inequalities. -/
def coverLeaf12 : CubeRootPolytopeCutTree 7 :=
  .simplex 130 ![[(3, 300)], [(11, 200)], [(15, (mkRat 500 3))], [(16, (mkRat 700 3))], [(17, (mkRat 1100 3))], [(19, (mkRat 800 3))], [(14, (mkRat 11 6))], [(12, (mkRat 1600 3))]]
/-- At leaf 13 of the 8-atom cover, part 9, these witnesses imply membership in simplex 133 from the active inequalities. -/
def coverLeaf13 : CubeRootPolytopeCutTree 7 :=
  .simplex 133 ![[(3, 300)], [(11, 200)], [(15, (mkRat 500 3))], [(16, (mkRat 700 3))], [(18, (mkRat 1100 3))], [(2, (mkRat 1100 3))], [(19, (mkRat 1400 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 14 of the 8-atom cover, part 9, these witnesses imply membership in simplex 138 from the active inequalities. -/
def coverLeaf14 : CubeRootPolytopeCutTree 7 :=
  .simplex 138 ![[(3, 300)], [(11, 200)], [(15, (mkRat 500 3))], [(19, (mkRat 700 3))], [(2, (mkRat 1100 3))], [(18, (mkRat 1000 3))], [(17, (mkRat 1400 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 15 of the 8-atom cover, part 9, these witnesses imply membership in simplex 153 from the active inequalities. -/
def coverLeaf15 : CubeRootPolytopeCutTree 7 :=
  .simplex 153 ![[(3, 300)], [(11, 200)], [(13, (mkRat 500 3))], [(2, (mkRat 1100 3))], [(19, (mkRat 800 3))], [(16, (mkRat 1000 3))], [(17, (mkRat 1400 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 16 of the 8-atom cover, part 9, these witnesses imply membership in simplex 137 from the active inequalities. -/
def coverLeaf16 : CubeRootPolytopeCutTree 7 :=
  .simplex 137 ![[(3, 300)], [(11, 200)], [(15, (mkRat 500 3))], [(4, (mkRat 700 3))], [(18, (mkRat 800 3))], [(14, (mkRat 11 6))], [(17, 400)], [(9, (mkRat 1600 3))]]
/-- At leaf 17 of the 8-atom cover, part 9, these witnesses imply membership in simplex 139 from the active inequalities. -/
def coverLeaf17 : CubeRootPolytopeCutTree 7 :=
  .simplex 139 ![[(3, 300)], [(11, 200)], [(15, (mkRat 500 3))], [(19, (mkRat 700 3))], [(2, (mkRat 1100 3))], [(18, (mkRat 1000 3))], [(17, 400)], [(9, (mkRat 1600 3))]]
/-- At leaf 18 of the 8-atom cover, part 9, these witnesses imply membership in simplex 154 from the active inequalities. -/
def coverLeaf18 : CubeRootPolytopeCutTree 7 :=
  .simplex 154 ![[(3, 300)], [(11, 200)], [(13, (mkRat 500 3))], [(2, (mkRat 1100 3))], [(19, (mkRat 800 3))], [(4, (mkRat 1000 3))], [(17, 400)], [(9, (mkRat 1600 3))]]
/-- At leaf 19 of the 8-atom cover, part 9, these witnesses imply membership in simplex 87 from the active inequalities. -/
def coverLeaf19 : CubeRootPolytopeCutTree 7 :=
  .simplex 87 ![[(3, 300)], [(10, 200)], [(17, (mkRat 1000 3))], [(15, 300)], [(4, (mkRat 1100 3))], [(18, (mkRat 800 3))], [(14, (mkRat 11 6))], [(12, (mkRat 1600 3))]]
/-- At leaf 20 of the 8-atom cover, part 9, these witnesses imply membership in simplex 90 from the active inequalities. -/
def coverLeaf20 : CubeRootPolytopeCutTree 7 :=
  .simplex 90 ![[(3, 300)], [(10, 200)], [(17, (mkRat 1000 3))], [(15, 300)], [(19, (mkRat 1100 3))], [(2, (mkRat 1100 3))], [(18, (mkRat 1400 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 21 of the 8-atom cover, part 9, these witnesses imply membership in simplex 94 from the active inequalities. -/
def coverLeaf21 : CubeRootPolytopeCutTree 7 :=
  .simplex 94 ![[(3, 300)], [(10, 200)], [(17, (mkRat 1000 3))], [(13, 300)], [(2, (mkRat 1100 3))], [(19, 400)], [(4, (mkRat 1400 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 22 of the 8-atom cover, part 9, these witnesses imply membership in simplex 141 from the active inequalities. -/
def coverLeaf22 : CubeRootPolytopeCutTree 7 :=
  .simplex 141 ![[(3, 300)], [(11, 200)], [(17, (mkRat 500 3))], [(16, 300)], [(4, (mkRat 1100 3))], [(19, (mkRat 800 3))], [(14, (mkRat 11 6))], [(12, (mkRat 1600 3))]]
/-- At leaf 23 of the 8-atom cover, part 9, these witnesses imply membership in simplex 144 from the active inequalities. -/
def coverLeaf23 : CubeRootPolytopeCutTree 7 :=
  .simplex 144 ![[(3, 300)], [(11, 200)], [(17, (mkRat 500 3))], [(16, 300)], [(18, (mkRat 1100 3))], [(2, (mkRat 1100 3))], [(19, (mkRat 1400 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 24 of the 8-atom cover, part 9, these witnesses imply membership in simplex 148 from the active inequalities. -/
def coverLeaf24 : CubeRootPolytopeCutTree 7 :=
  .simplex 148 ![[(3, 300)], [(11, 200)], [(17, (mkRat 500 3))], [(19, 300)], [(2, (mkRat 1100 3))], [(18, 400)], [(4, (mkRat 1400 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 25 of the 8-atom cover, part 9, these witnesses imply membership in simplex 155 from the active inequalities. -/
def coverLeaf25 : CubeRootPolytopeCutTree 7 :=
  .simplex 155 ![[(3, 300)], [(11, 200)], [(13, (mkRat 500 3))], [(2, (mkRat 1100 3))], [(19, (mkRat 800 3))], [(16, 400)], [(4, (mkRat 1400 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 26 of the 8-atom cover, part 9, these witnesses imply membership in simplex 1 from the active inequalities. -/
def coverLeaf26 : CubeRootPolytopeCutTree 7 :=
  .simplex 1 ![[(3, 300)], [(5, 200)], [(16, (mkRat 800 3))], [(15, 400)], [(17, 300)], [(18, (mkRat 4 3))], [(14, (mkRat 13 6))], [(7, (mkRat 1600 3))]]
/-- At leaf 27 of the 8-atom cover, part 9, these witnesses imply membership in simplex 4 from the active inequalities. -/
def coverLeaf27 : CubeRootPolytopeCutTree 7 :=
  .simplex 4 ![[(3, 300)], [(5, 200)], [(16, (mkRat 800 3))], [(15, 400)], [(2, 300)], [(18, (mkRat 7 3))], [(13, (mkRat 1300 3))], [(7, (mkRat 1600 3))]]
/-- At leaf 28 of the 8-atom cover, part 9, these witnesses imply membership in simplex 13 from the active inequalities. -/
def coverLeaf28 : CubeRootPolytopeCutTree 7 :=
  .simplex 13 ![[(3, 300)], [(5, 200)], [(16, (mkRat 800 3))], [(18, 400)], [(17, (mkRat 1100 3))], [(2, (mkRat 800 3))], [(14, (mkRat 13 6))], [(7, (mkRat 1600 3))]]
/-- At leaf 29 of the 8-atom cover, part 9, these witnesses imply membership in simplex 45 from the active inequalities. -/
def coverLeaf29 : CubeRootPolytopeCutTree 7 :=
  .simplex 45 ![[(3, 300)], [(5, 200)], [(19, (mkRat 800 3))], [(18, (mkRat 700 3))], [(15, (mkRat 1100 3))], [(2, (mkRat 800 3))], [(14, (mkRat 13 6))], [(7, (mkRat 1600 3))]]
/-- At leaf 30 of the 8-atom cover, part 9, these witnesses imply membership in simplex 131 from the active inequalities. -/
def coverLeaf30 : CubeRootPolytopeCutTree 7 :=
  .simplex 131 ![[(3, 300)], [(11, 200)], [(19, (mkRat 500 3))], [(16, (mkRat 700 3))], [(15, (mkRat 1100 3))], [(2, (mkRat 800 3))], [(14, (mkRat 13 6))], [(7, (mkRat 1600 3))]]
/-- At leaf 31 of the 8-atom cover, part 9, these witnesses imply membership in simplex 56 from the active inequalities. -/
def coverLeaf31 : CubeRootPolytopeCutTree 7 :=
  .simplex 56 ![[(3, 300)], [(10, 200)], [(16, (mkRat 1000 3))], [(4, 400)], [(17, 300)], [(18, (mkRat 4 3))], [(14, (mkRat 13 6))], [(7, (mkRat 1600 3))]]
/-- At leaf 32 of the 8-atom cover, part 9, these witnesses imply membership in simplex 59 from the active inequalities. -/
def coverLeaf32 : CubeRootPolytopeCutTree 7 :=
  .simplex 59 ![[(3, 300)], [(10, 200)], [(16, (mkRat 1000 3))], [(4, 400)], [(2, 300)], [(18, (mkRat 7 3))], [(13, (mkRat 1300 3))], [(7, (mkRat 1600 3))]]
/-- At leaf 33 of the 8-atom cover, part 9, these witnesses imply membership in simplex 68 from the active inequalities. -/
def coverLeaf33 : CubeRootPolytopeCutTree 7 :=
  .simplex 68 ![[(3, 300)], [(10, 200)], [(16, (mkRat 1000 3))], [(19, 400)], [(17, (mkRat 1100 3))], [(2, (mkRat 800 3))], [(14, (mkRat 13 6))], [(7, (mkRat 1600 3))]]
/-- At leaf 34 of the 8-atom cover, part 9, these witnesses imply membership in simplex 88 from the active inequalities. -/
def coverLeaf34 : CubeRootPolytopeCutTree 7 :=
  .simplex 88 ![[(3, 300)], [(10, 200)], [(18, (mkRat 1000 3))], [(19, 300)], [(4, (mkRat 1100 3))], [(2, (mkRat 800 3))], [(14, (mkRat 13 6))], [(7, (mkRat 1600 3))]]
/-- At leaf 35 of the 8-atom cover, part 9, these witnesses imply membership in simplex 142 from the active inequalities. -/
def coverLeaf35 : CubeRootPolytopeCutTree 7 :=
  .simplex 142 ![[(3, 300)], [(11, 200)], [(18, (mkRat 500 3))], [(16, 300)], [(4, (mkRat 1100 3))], [(2, (mkRat 800 3))], [(14, (mkRat 13 6))], [(7, (mkRat 1600 3))]]
/-- At leaf 36 of the 8-atom cover, part 9, these witnesses imply membership in simplex 26 from the active inequalities. -/
def coverLeaf36 : CubeRootPolytopeCutTree 7 :=
  .simplex 26 ![[(3, 300)], [(5, 200)], [(4, (mkRat 800 3))], [(16, 300)], [(17, (mkRat 4 3))], [(15, 300)], [(18, (mkRat 13 6))], [(7, (mkRat 1600 3))]]
/-- At leaf 37 of the 8-atom cover, part 9, these witnesses imply membership in simplex 27 from the active inequalities. -/
def coverLeaf37 : CubeRootPolytopeCutTree 7 :=
  .simplex 27 ![[(3, 300)], [(5, 200)], [(4, (mkRat 800 3))], [(16, 300)], [(17, (mkRat 4 3))], [(14, (mkRat 3 2))], [(18, 2)], [(9, (mkRat 1600 3))]]
/-- At leaf 38 of the 8-atom cover, part 9, these witnesses imply membership in simplex 20 from the active inequalities. -/
def coverLeaf38 : CubeRootPolytopeCutTree 7 :=
  .simplex 20 ![[(3, 300)], [(5, 200)], [(4, (mkRat 800 3))], [(2, 300)], [(15, (mkRat 1000 3))], [(18, (mkRat 7 3))], [(13, (mkRat 1300 3))], [(7, (mkRat 1600 3))]]
/-- At leaf 39 of the 8-atom cover, part 9, these witnesses imply membership in simplex 22 from the active inequalities. -/
def coverLeaf39 : CubeRootPolytopeCutTree 7 :=
  .simplex 22 ![[(3, 300)], [(5, 200)], [(4, (mkRat 800 3))], [(2, 300)], [(17, (mkRat 5 3))], [(18, (mkRat 3 2))], [(19, (mkRat 13 6))], [(7, (mkRat 1600 3))]]
/-- At leaf 40 of the 8-atom cover, part 9, these witnesses imply membership in simplex 23 from the active inequalities. -/
def coverLeaf40 : CubeRootPolytopeCutTree 7 :=
  .simplex 23 ![[(3, 300)], [(5, 200)], [(4, (mkRat 800 3))], [(2, 300)], [(17, (mkRat 5 3))], [(13, 300)], [(19, 2)], [(9, (mkRat 1600 3))]]
/-- At leaf 41 of the 8-atom cover, part 9, these witnesses imply membership in simplex 49 from the active inequalities. -/
def coverLeaf41 : CubeRootPolytopeCutTree 7 :=
  .simplex 49 ![[(3, 300)], [(5, 200)], [(18, (mkRat 800 3))], [(16, (mkRat 700 3))], [(2, (mkRat 800 3))], [(15, 300)], [(17, (mkRat 13 6))], [(7, (mkRat 1600 3))]]
/-- At leaf 42 of the 8-atom cover, part 9, these witnesses imply membership in simplex 135 from the active inequalities. -/
def coverLeaf42 : CubeRootPolytopeCutTree 7 :=
  .simplex 135 ![[(3, 300)], [(11, 200)], [(18, (mkRat 500 3))], [(4, (mkRat 700 3))], [(2, (mkRat 800 3))], [(15, 300)], [(17, (mkRat 13 6))], [(7, (mkRat 1600 3))]]
/-- At leaf 43 of the 8-atom cover, part 9, these witnesses imply membership in simplex 50 from the active inequalities. -/
def coverLeaf43 : CubeRootPolytopeCutTree 7 :=
  .simplex 50 ![[(3, 300)], [(5, 200)], [(18, (mkRat 800 3))], [(16, (mkRat 700 3))], [(2, (mkRat 800 3))], [(14, (mkRat 3 2))], [(17, 2)], [(9, (mkRat 1600 3))]]
/-- At leaf 44 of the 8-atom cover, part 9, these witnesses imply membership in simplex 136 from the active inequalities. -/
def coverLeaf44 : CubeRootPolytopeCutTree 7 :=
  .simplex 136 ![[(3, 300)], [(11, 200)], [(18, (mkRat 500 3))], [(4, (mkRat 700 3))], [(2, (mkRat 800 3))], [(14, (mkRat 3 2))], [(17, 2)], [(9, (mkRat 1600 3))]]
/-- At leaf 45 of the 8-atom cover, part 9, these witnesses imply membership in simplex 2 from the active inequalities. -/
def coverLeaf45 : CubeRootPolytopeCutTree 7 :=
  .simplex 2 ![[(3, 300)], [(5, 200)], [(18, (mkRat 800 3))], [(19, 400)], [(17, 300)], [(13, 400)], [(14, (mkRat 11 6))], [(12, (mkRat 1600 3))]]
/-- At leaf 46 of the 8-atom cover, part 9, these witnesses imply membership in simplex 31 from the active inequalities. -/
def coverLeaf46 : CubeRootPolytopeCutTree 7 :=
  .simplex 31 ![[(3, 300)], [(5, 200)], [(4, (mkRat 800 3))], [(17, 300)], [(13, 400)], [(14, (mkRat 11 6))], [(19, 400)], [(9, (mkRat 1600 3))]]
/-- At leaf 47 of the 8-atom cover, part 9, these witnesses imply membership in simplex 57 from the active inequalities. -/
def coverLeaf47 : CubeRootPolytopeCutTree 7 :=
  .simplex 57 ![[(3, 300)], [(10, 200)], [(18, (mkRat 1000 3))], [(4, 400)], [(17, 300)], [(13, 400)], [(14, (mkRat 11 6))], [(12, (mkRat 1600 3))]]
/-- At leaf 48 of the 8-atom cover, part 9, these witnesses imply membership in simplex 9 from the active inequalities. -/
def coverLeaf48 : CubeRootPolytopeCutTree 7 :=
  .simplex 9 ![[(3, 300)], [(5, 200)], [(19, (mkRat 800 3))], [(18, 400)], [(13, 400)], [(16, (mkRat 11 6))], [(17, (mkRat 1400 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 49 of the 8-atom cover, part 9, these witnesses imply membership in simplex 64 from the active inequalities. -/
def coverLeaf49 : CubeRootPolytopeCutTree 7 :=
  .simplex 64 ![[(3, 300)], [(10, 200)], [(19, (mkRat 1000 3))], [(15, 400)], [(13, 400)], [(16, (mkRat 11 6))], [(17, (mkRat 1400 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 50 of the 8-atom cover, part 9, these witnesses imply membership in simplex 41 from the active inequalities. -/
def coverLeaf50 : CubeRootPolytopeCutTree 7 :=
  .simplex 41 ![[(3, 300)], [(5, 200)], [(15, (mkRat 800 3))], [(13, 400)], [(16, (mkRat 11 6))], [(18, (mkRat 1000 3))], [(19, (mkRat 1400 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 51 of the 8-atom cover, part 9, these witnesses imply membership in simplex 42 from the active inequalities. -/
def coverLeaf51 : CubeRootPolytopeCutTree 7 :=
  .simplex 42 ![[(3, 300)], [(5, 200)], [(15, (mkRat 800 3))], [(13, 400)], [(16, (mkRat 11 6))], [(17, (mkRat 1000 3))], [(19, 400)], [(9, (mkRat 1600 3))]]
/-- At leaf 52 of the 8-atom cover, part 9, these witnesses imply membership in simplex 10 from the active inequalities. -/
def coverLeaf52 : CubeRootPolytopeCutTree 7 :=
  .simplex 10 ![[(3, 300)], [(5, 200)], [(18, (mkRat 800 3))], [(17, 400)], [(2, 400)], [(16, (mkRat 5 2))], [(14, (mkRat 7 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 53 of the 8-atom cover, part 9, these witnesses imply membership in simplex 65 from the active inequalities. -/
def coverLeaf53 : CubeRootPolytopeCutTree 7 :=
  .simplex 65 ![[(3, 300)], [(10, 200)], [(18, (mkRat 1000 3))], [(15, 400)], [(2, 400)], [(16, (mkRat 5 2))], [(14, (mkRat 7 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 54 of the 8-atom cover, part 9, these witnesses imply membership in simplex 32 from the active inequalities. -/
def coverLeaf54 : CubeRootPolytopeCutTree 7 :=
  .simplex 32 ![[(3, 300)], [(5, 200)], [(15, (mkRat 800 3))], [(2, 400)], [(17, (mkRat 1100 3))], [(19, (mkRat 5 2))], [(14, (mkRat 7 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 55 of the 8-atom cover, part 9, these witnesses imply membership in simplex 34 from the active inequalities. -/
def coverLeaf55 : CubeRootPolytopeCutTree 7 :=
  .simplex 34 ![[(3, 300)], [(5, 200)], [(15, (mkRat 800 3))], [(2, 400)], [(16, (mkRat 11 6))], [(19, (mkRat 5 3))], [(18, (mkRat 1400 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 56 of the 8-atom cover, part 9, these witnesses imply membership in simplex 35 from the active inequalities. -/
def coverLeaf56 : CubeRootPolytopeCutTree 7 :=
  .simplex 35 ![[(3, 300)], [(5, 200)], [(15, (mkRat 800 3))], [(2, 400)], [(16, (mkRat 11 6))], [(14, (mkRat 5 3))], [(18, 400)], [(9, (mkRat 1600 3))]]
/-- At leaf 57 of the 8-atom cover, part 9, these witnesses imply membership in simplex 112 from the active inequalities. -/
def coverLeaf57 : CubeRootPolytopeCutTree 7 :=
  .simplex 112 ![[(3, 300)], [(1, 200)], [(2, 400)], [(15, 300)], [(16, (mkRat 1100 3))], [(19, (mkRat 5 2))], [(14, (mkRat 7 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 58 of the 8-atom cover, part 9, these witnesses imply membership in simplex 114 from the active inequalities. -/
def coverLeaf58 : CubeRootPolytopeCutTree 7 :=
  .simplex 114 ![[(3, 300)], [(1, 200)], [(2, 400)], [(15, 300)], [(18, (mkRat 11 6))], [(19, (mkRat 5 3))], [(17, (mkRat 1400 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 59 of the 8-atom cover, part 9, these witnesses imply membership in simplex 127 from the active inequalities. -/
def coverLeaf59 : CubeRootPolytopeCutTree 7 :=
  .simplex 127 ![[(3, 300)], [(1, 200)], [(13, 400)], [(19, (mkRat 11 6))], [(15, (mkRat 800 3))], [(16, (mkRat 1000 3))], [(17, (mkRat 1400 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 60 of the 8-atom cover, part 9, these witnesses imply membership in simplex 121 from the active inequalities. -/
def coverLeaf60 : CubeRootPolytopeCutTree 7 :=
  .simplex 121 ![[(3, 300)], [(1, 200)], [(2, 400)], [(19, (mkRat 3 2))], [(18, (mkRat 4 3))], [(16, (mkRat 1000 3))], [(17, (mkRat 1400 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 61 of the 8-atom cover, part 9, these witnesses imply membership in simplex 128 from the active inequalities. -/
def coverLeaf61 : CubeRootPolytopeCutTree 7 :=
  .simplex 128 ![[(3, 300)], [(1, 200)], [(13, 400)], [(18, (mkRat 11 6))], [(15, (mkRat 800 3))], [(4, (mkRat 1000 3))], [(17, 400)], [(9, (mkRat 1600 3))]]
/-- At leaf 62 of the 8-atom cover, part 9, these witnesses imply membership in simplex 115 from the active inequalities. -/
def coverLeaf62 : CubeRootPolytopeCutTree 7 :=
  .simplex 115 ![[(3, 300)], [(1, 200)], [(2, 400)], [(15, 300)], [(19, (mkRat 11 6))], [(14, (mkRat 5 3))], [(17, 400)], [(9, (mkRat 1600 3))]]
/-- At leaf 63 of the 8-atom cover, part 9, these witnesses imply membership in simplex 122 from the active inequalities. -/
def coverLeaf63 : CubeRootPolytopeCutTree 7 :=
  .simplex 122 ![[(3, 300)], [(1, 200)], [(2, 400)], [(18, (mkRat 3 2))], [(19, (mkRat 4 3))], [(4, (mkRat 1000 3))], [(17, 400)], [(9, (mkRat 1600 3))]]
/-- At leaf 64 of the 8-atom cover, part 9, these witnesses imply membership in simplex 83 from the active inequalities. -/
def coverLeaf64 : CubeRootPolytopeCutTree 7 :=
  .simplex 83 ![[(3, 300)], [(10, 200)], [(17, (mkRat 1000 3))], [(13, 400)], [(18, (mkRat 11 6))], [(15, 400)], [(4, (mkRat 1400 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 65 of the 8-atom cover, part 9, these witnesses imply membership in simplex 84 from the active inequalities. -/
def coverLeaf65 : CubeRootPolytopeCutTree 7 :=
  .simplex 84 ![[(3, 300)], [(10, 200)], [(17, (mkRat 1000 3))], [(2, 400)], [(15, (mkRat 1300 3))], [(19, (mkRat 5 2))], [(14, (mkRat 7 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 66 of the 8-atom cover, part 9, these witnesses imply membership in simplex 86 from the active inequalities. -/
def coverLeaf66 : CubeRootPolytopeCutTree 7 :=
  .simplex 86 ![[(3, 300)], [(10, 200)], [(17, (mkRat 1000 3))], [(2, 400)], [(18, (mkRat 13 6))], [(19, 2)], [(4, (mkRat 1400 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 67 of the 8-atom cover, part 9, these witnesses imply membership in simplex 118 from the active inequalities. -/
def coverLeaf67 : CubeRootPolytopeCutTree 7 :=
  .simplex 118 ![[(3, 300)], [(1, 200)], [(2, 400)], [(17, 300)], [(16, (mkRat 1300 3))], [(19, (mkRat 5 2))], [(14, (mkRat 7 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 68 of the 8-atom cover, part 9, these witnesses imply membership in simplex 120 from the active inequalities. -/
def coverLeaf68 : CubeRootPolytopeCutTree 7 :=
  .simplex 120 ![[(3, 300)], [(1, 200)], [(2, 400)], [(17, 300)], [(18, (mkRat 13 6))], [(19, 2)], [(4, (mkRat 1400 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 69 of the 8-atom cover, part 9, these witnesses imply membership in simplex 129 from the active inequalities. -/
def coverLeaf69 : CubeRootPolytopeCutTree 7 :=
  .simplex 129 ![[(3, 300)], [(1, 200)], [(13, 400)], [(19, (mkRat 11 6))], [(17, (mkRat 800 3))], [(16, 400)], [(4, (mkRat 1400 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 70 of the 8-atom cover, part 9, these witnesses imply membership in simplex 123 from the active inequalities. -/
def coverLeaf70 : CubeRootPolytopeCutTree 7 :=
  .simplex 123 ![[(3, 300)], [(1, 200)], [(2, 400)], [(19, (mkRat 3 2))], [(18, (mkRat 4 3))], [(16, 400)], [(4, (mkRat 1400 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 71 of the 8-atom cover, part 9, these witnesses imply membership in simplex 3 from the active inequalities. -/
def coverLeaf71 : CubeRootPolytopeCutTree 7 :=
  .simplex 3 ![[(3, 300)], [(5, 200)], [(16, (mkRat 800 3))], [(15, 400)], [(17, 300)], [(18, 2)], [(14, (mkRat 17 6))], [(0, (mkRat 1600 3))]]
/-- At leaf 72 of the 8-atom cover, part 9, these witnesses imply membership in simplex 5 from the active inequalities. -/
def coverLeaf72 : CubeRootPolytopeCutTree 7 :=
  .simplex 5 ![[(3, 300)], [(5, 200)], [(16, (mkRat 800 3))], [(15, 400)], [(2, 300)], [(18, (mkRat 7 3))], [(13, (mkRat 1700 3))], [(0, (mkRat 1600 3))]]
/-- At leaf 73 of the 8-atom cover, part 9, these witnesses imply membership in simplex 11 from the active inequalities. -/
def coverLeaf73 : CubeRootPolytopeCutTree 7 :=
  .simplex 11 ![[(3, 300)], [(5, 200)], [(16, (mkRat 800 3))], [(18, 400)], [(2, 400)], [(17, 500)], [(14, (mkRat 17 6))], [(0, (mkRat 1600 3))]]
/-- At leaf 74 of the 8-atom cover, part 9, these witnesses imply membership in simplex 33 from the active inequalities. -/
def coverLeaf74 : CubeRootPolytopeCutTree 7 :=
  .simplex 33 ![[(3, 300)], [(5, 200)], [(19, (mkRat 800 3))], [(2, 400)], [(18, (mkRat 1100 3))], [(15, 500)], [(14, (mkRat 17 6))], [(0, (mkRat 1600 3))]]
/-- At leaf 75 of the 8-atom cover, part 9, these witnesses imply membership in simplex 113 from the active inequalities. -/
def coverLeaf75 : CubeRootPolytopeCutTree 7 :=
  .simplex 113 ![[(3, 300)], [(1, 200)], [(2, 400)], [(19, 300)], [(16, (mkRat 1100 3))], [(15, 500)], [(14, (mkRat 17 6))], [(0, (mkRat 1600 3))]]
/-- At leaf 76 of the 8-atom cover, part 9, these witnesses imply membership in simplex 58 from the active inequalities. -/
def coverLeaf76 : CubeRootPolytopeCutTree 7 :=
  .simplex 58 ![[(3, 300)], [(10, 200)], [(16, (mkRat 1000 3))], [(4, 400)], [(17, 300)], [(18, 2)], [(14, (mkRat 17 6))], [(0, (mkRat 1600 3))]]
/-- At leaf 77 of the 8-atom cover, part 9, these witnesses imply membership in simplex 60 from the active inequalities. -/
def coverLeaf77 : CubeRootPolytopeCutTree 7 :=
  .simplex 60 ![[(3, 300)], [(10, 200)], [(16, (mkRat 1000 3))], [(4, 400)], [(2, 300)], [(18, (mkRat 7 3))], [(13, (mkRat 1700 3))], [(0, (mkRat 1600 3))]]
/-- At leaf 78 of the 8-atom cover, part 9, these witnesses imply membership in simplex 66 from the active inequalities. -/
def coverLeaf78 : CubeRootPolytopeCutTree 7 :=
  .simplex 66 ![[(3, 300)], [(10, 200)], [(16, (mkRat 1000 3))], [(19, 400)], [(2, 400)], [(17, 500)], [(14, (mkRat 17 6))], [(0, (mkRat 1600 3))]]
/-- At leaf 79 of the 8-atom cover, part 9, these witnesses imply membership in simplex 85 from the active inequalities. -/
def coverLeaf79 : CubeRootPolytopeCutTree 7 :=
  .simplex 85 ![[(3, 300)], [(10, 200)], [(18, (mkRat 1000 3))], [(2, 400)], [(19, (mkRat 1300 3))], [(4, 500)], [(14, (mkRat 17 6))], [(0, (mkRat 1600 3))]]
/-- At leaf 80 of the 8-atom cover, part 9, these witnesses imply membership in simplex 119 from the active inequalities. -/
def coverLeaf80 : CubeRootPolytopeCutTree 7 :=
  .simplex 119 ![[(3, 300)], [(1, 200)], [(2, 400)], [(18, 300)], [(16, (mkRat 1300 3))], [(4, 500)], [(14, (mkRat 17 6))], [(0, (mkRat 1600 3))]]
/-- At leaf 81 of the 8-atom cover, part 9, these witnesses imply membership in simplex 29 from the active inequalities. -/
def coverLeaf81 : CubeRootPolytopeCutTree 7 :=
  .simplex 29 ![[(3, 300)], [(5, 200)], [(4, (mkRat 800 3))], [(16, 300)], [(17, 2)], [(15, (mkRat 1300 3))], [(18, (mkRat 17 6))], [(0, (mkRat 1600 3))]]
/-- At leaf 82 of the 8-atom cover, part 9, these witnesses imply membership in simplex 30 from the active inequalities. -/
def coverLeaf82 : CubeRootPolytopeCutTree 7 :=
  .simplex 30 ![[(3, 300)], [(5, 200)], [(4, (mkRat 800 3))], [(16, 300)], [(17, 2)], [(14, (mkRat 13 6))], [(18, 2)], [(9, (mkRat 1600 3))]]
/-- At leaf 83 of the 8-atom cover, part 9, these witnesses imply membership in simplex 21 from the active inequalities. -/
def coverLeaf83 : CubeRootPolytopeCutTree 7 :=
  .simplex 21 ![[(3, 300)], [(5, 200)], [(4, (mkRat 800 3))], [(2, 300)], [(15, (mkRat 1000 3))], [(19, (mkRat 7 3))], [(13, (mkRat 1700 3))], [(0, (mkRat 1600 3))]]
/-- At leaf 84 of the 8-atom cover, part 9, these witnesses imply membership in simplex 24 from the active inequalities. -/
def coverLeaf84 : CubeRootPolytopeCutTree 7 :=
  .simplex 24 ![[(3, 300)], [(5, 200)], [(4, (mkRat 800 3))], [(2, 300)], [(17, (mkRat 5 3))], [(19, (mkRat 13 6))], [(18, (mkRat 17 6))], [(0, (mkRat 1600 3))]]
/-- At leaf 85 of the 8-atom cover, part 9, these witnesses imply membership in simplex 25 from the active inequalities. -/
def coverLeaf85 : CubeRootPolytopeCutTree 7 :=
  .simplex 25 ![[(3, 300)], [(5, 200)], [(4, (mkRat 800 3))], [(2, 300)], [(17, (mkRat 5 3))], [(13, (mkRat 1300 3))], [(18, 2)], [(9, (mkRat 1600 3))]]
/-- At leaf 86 of the 8-atom cover, part 9, these witnesses imply membership in simplex 36 from the active inequalities. -/
def coverLeaf86 : CubeRootPolytopeCutTree 7 :=
  .simplex 36 ![[(3, 300)], [(5, 200)], [(18, (mkRat 800 3))], [(2, 400)], [(16, (mkRat 1100 3))], [(15, (mkRat 1300 3))], [(17, (mkRat 17 6))], [(0, (mkRat 1600 3))]]

end LeanGoldbach.CubeRootEightPolytopePart09
