/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part14.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart14

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex17 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow53, coordinateRow4, coordinateRow5, coordinateRow22, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow23, coordinateRow24, coordinateRow25, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex18 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow53, coordinateRow4, coordinateRow5, coordinateRow26, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow54, coordinateRow55, coordinateRow57, coordinateRow14, coordinateRow28, coordinateRow29, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex19 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow53, coordinateRow4, coordinateRow5, coordinateRow26, coordinateRow8, coordinateRow30],
       ![coordinateRow9, coordinateRow10, coordinateRow54, coordinateRow55, coordinateRow57, coordinateRow14, coordinateRow31, coordinateRow32, coordinateRow33], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex20 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow53, coordinateRow4, coordinateRow5, coordinateRow22, coordinateRow8, coordinateRow30],
       ![coordinateRow9, coordinateRow10, coordinateRow54, coordinateRow55, coordinateRow57, coordinateRow34, coordinateRow35, coordinateRow32, coordinateRow36], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex21 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow53, coordinateRow4, coordinateRow37, coordinateRow22, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow54, coordinateRow55, coordinateRow58, coordinateRow39, coordinateRow40, coordinateRow25, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex22 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow53, coordinateRow4, coordinateRow37, coordinateRow22, coordinateRow8, coordinateRow30],
       ![coordinateRow9, coordinateRow10, coordinateRow54, coordinateRow55, coordinateRow58, coordinateRow41, coordinateRow40, coordinateRow32, coordinateRow36], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex23 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow53, coordinateRow59, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow54, coordinateRow60, coordinateRow61, coordinateRow14, coordinateRow62, coordinateRow16, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex24 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow53, coordinateRow59, coordinateRow5, coordinateRow6, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow54, coordinateRow60, coordinateRow61, coordinateRow14, ![0, 300, 0, 0, 0, 0, 0, 300, -300], coordinateRow20, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex25 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow53, coordinateRow59, coordinateRow5, coordinateRow22, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow54, coordinateRow60, coordinateRow61, ![0, 0, (mkRat 1100 3), 0, 0, 0, 0, (mkRat 1100 3), (mkRat (-1100) 3)], ![0, (mkRat (-1300) 3), 0, 0, 0, 0, 0, (mkRat (-1300) 3), (mkRat 1300 3)], coordinateRow63, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex26 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow53, coordinateRow64, coordinateRow37, coordinateRow22, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow65, coordinateRow54, coordinateRow55, coordinateRow66, coordinateRow67, coordinateRow40, coordinateRow25, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex27 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow53, coordinateRow64, coordinateRow37, coordinateRow22, coordinateRow8, coordinateRow30],
       ![coordinateRow9, coordinateRow65, coordinateRow54, coordinateRow55, coordinateRow66, coordinateRow68, coordinateRow40, coordinateRow32, coordinateRow36], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex28 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow53, coordinateRow59, coordinateRow64, coordinateRow22, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow65, coordinateRow54, coordinateRow60, coordinateRow61, coordinateRow66, coordinateRow40, coordinateRow63, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex29 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow64, coordinateRow48, coordinateRow37, coordinateRow22, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow65, coordinateRow11, coordinateRow66, coordinateRow69, coordinateRow51, coordinateRow40, coordinateRow25, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex30 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow64, coordinateRow48, coordinateRow37, coordinateRow22, coordinateRow8, coordinateRow30],
       ![coordinateRow9, coordinateRow65, coordinateRow11, coordinateRow66, coordinateRow69, coordinateRow52, coordinateRow40, coordinateRow32, coordinateRow36], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex31 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow64, coordinateRow48, coordinateRow22, coordinateRow8, coordinateRow45, coordinateRow30],
       ![coordinateRow9, coordinateRow65, coordinateRow11, coordinateRow66, coordinateRow62, coordinateRow40, coordinateRow32, coordinateRow47, coordinateRow46], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex32 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow53, coordinateRow70, coordinateRow64, coordinateRow37, coordinateRow22, coordinateRow18, coordinateRow8],
       ![coordinateRow71, coordinateRow54, coordinateRow55, coordinateRow72, coordinateRow73, coordinateRow67, coordinateRow40, coordinateRow25, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex33 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow53, coordinateRow70, coordinateRow64, coordinateRow37, coordinateRow22, coordinateRow8, coordinateRow30],
       ![coordinateRow71, coordinateRow54, coordinateRow55, coordinateRow72, coordinateRow73, coordinateRow68, coordinateRow40, coordinateRow32, coordinateRow36], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex34 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow53, coordinateRow59, coordinateRow70, coordinateRow64, coordinateRow22, coordinateRow18, coordinateRow8],
       ![coordinateRow71, coordinateRow54, coordinateRow60, coordinateRow61, coordinateRow72, coordinateRow73, coordinateRow40, coordinateRow63, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex35 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow70, coordinateRow64, coordinateRow48, coordinateRow37, coordinateRow22, coordinateRow18, coordinateRow8],
       ![coordinateRow71, coordinateRow11, coordinateRow72, coordinateRow73, coordinateRow69, coordinateRow51, coordinateRow40, coordinateRow25, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex36 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow70, coordinateRow64, coordinateRow48, coordinateRow37, coordinateRow22, coordinateRow8, coordinateRow30],
       ![coordinateRow71, coordinateRow11, coordinateRow72, coordinateRow73, coordinateRow69, coordinateRow52, coordinateRow40, coordinateRow32, coordinateRow36], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex37 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow70, coordinateRow64, coordinateRow48, coordinateRow22, coordinateRow8, coordinateRow45, coordinateRow30],
       ![coordinateRow71, coordinateRow11, coordinateRow72, coordinateRow73, coordinateRow62, coordinateRow40, coordinateRow32, coordinateRow47, coordinateRow46], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex38 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow82, coordinateRow83, coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow90],
       ![coordinateRow91, coordinateRow92, coordinateRow93, coordinateRow94, coordinateRow95, coordinateRow96, ![0, (mkRat 2800 13), 0, 0, 0, 0, 0, (mkRat 1400 13), (mkRat (-1400) 13)], coordinateRow97, ![0, (mkRat (-3600) 13), 0, 0, (mkRat (-1800) 13), (mkRat 1800 13), 0, (mkRat (-1800) 13), (mkRat 1800 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex39 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow82, coordinateRow83, coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow98],
       ![coordinateRow91, coordinateRow92, coordinateRow93, coordinateRow94, coordinateRow95, coordinateRow96, coordinateRow99, ![(mkRat (-3000) 13), (mkRat (-3000) 13), 0, 0, (mkRat (-3000) 13), (mkRat 3000 13), 0, (mkRat (-3000) 13), (mkRat 3000 13)], ![0, 400, 0, 0, 200, -200, 0, 200, -200]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex40 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow82, coordinateRow83, coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow89, coordinateRow90, coordinateRow100],
       ![coordinateRow91, coordinateRow92, coordinateRow93, coordinateRow94, coordinateRow95, ![0, (mkRat 3200 13), (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0, (mkRat 1600 13), (mkRat (-1600) 13)], coordinateRow97, coordinateRow101, ![0, (mkRat (-4000) 13), 0, 0, 0, 0, 0, (mkRat (-2000) 13), (mkRat 2000 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex41 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow82, coordinateRow83, coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow89, coordinateRow90, coordinateRow102, coordinateRow100],
       ![coordinateRow91, coordinateRow92, coordinateRow93, coordinateRow94, ![0, 0, (mkRat 1600 13), (mkRat 1600 13), 0, 0, 0, (mkRat 1600 13), (mkRat (-1600) 13)], coordinateRow97, coordinateRow101, ![0, (mkRat (-4000) 13), (mkRat 2000 13), (mkRat (-2000) 13), 0, 0, 0, (mkRat (-2000) 13), (mkRat 2000 13)], coordinateRow103], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex42 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow82, coordinateRow83, coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow104, coordinateRow87, coordinateRow88, coordinateRow98],
       ![coordinateRow91, coordinateRow92, coordinateRow93, ![(mkRat (-690) 13), (mkRat (-2690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13)], coordinateRow95, ![(mkRat 1600 13), (mkRat 1600 13), 0, 0, (mkRat 1600 13), (mkRat (-1600) 13), 0, (mkRat 1600 13), (mkRat (-1600) 13)], coordinateRow96, coordinateRow99, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex43 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow82, coordinateRow83, coordinateRow84, coordinateRow86, coordinateRow104, coordinateRow87, coordinateRow88, coordinateRow106, coordinateRow107],
       ![coordinateRow91, coordinateRow92, coordinateRow108, coordinateRow95, coordinateRow109, coordinateRow96, coordinateRow99, ![(mkRat 3766 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat 966 13), (mkRat (-1834) 13)], coordinateRow110], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex44 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow82, coordinateRow83, coordinateRow84, coordinateRow86, coordinateRow104, coordinateRow87, coordinateRow88, coordinateRow98, coordinateRow107],
       ![coordinateRow91, coordinateRow92, coordinateRow108, coordinateRow95, ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13)], coordinateRow96, coordinateRow99, coordinateRow111, ![(mkRat 1311 13), (mkRat 5111 13), (mkRat 1311 13), (mkRat 1311 13), (mkRat 1311 13), (mkRat (-2489) 13), (mkRat 1311 13), (mkRat 1311 13), (mkRat (-2489) 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex45 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow82, coordinateRow83, coordinateRow112, coordinateRow86, coordinateRow104, coordinateRow87, coordinateRow88, coordinateRow106, coordinateRow107],
       ![coordinateRow91, coordinateRow113, coordinateRow114, coordinateRow95, coordinateRow109, coordinateRow96, coordinateRow99, ![(mkRat 2800 13), (mkRat (-2800) 13), 0, 0, 0, (mkRat (-2800) 13), (mkRat 2800 13), 0, 0], coordinateRow110], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex46 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow82, coordinateRow83, coordinateRow112, coordinateRow86, coordinateRow104, coordinateRow87, coordinateRow88, coordinateRow98, coordinateRow107],
       ![coordinateRow91, coordinateRow113, coordinateRow114, coordinateRow95, ![(mkRat 496 13), -208, (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat 496 13), (mkRat 496 13)], coordinateRow96, coordinateRow99, ![-200, 200, 0, 0, 0, 200, -200, 0, 0], coordinateRow115], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex47 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow82, coordinateRow83, coordinateRow112, coordinateRow86, coordinateRow87, coordinateRow88, ![(mkRat 19 450), (mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 469 3600), (mkRat 469 3600), (mkRat 469 3600), (mkRat 69 400), (mkRat 37 144)], coordinateRow98, coordinateRow107],
       ![coordinateRow91, coordinateRow113, ![131, -69, -69, -69, 131, -69, -69, 131, -69], coordinateRow95, coordinateRow96, coordinateRow99, ![(mkRat (-1116) 13), 468, (mkRat 2484 13), (mkRat 2484 13), (mkRat (-1116) 13), (mkRat 2484 13), (mkRat (-1116) 13), (mkRat (-1116) 13), (mkRat (-1116) 13)], ![-138, -138, -138, -138, 62, 62, -138, 62, 62], coordinateRow115], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex48 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow82, coordinateRow83, coordinateRow84, coordinateRow85, ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 427 1600)], coordinateRow89, coordinateRow90, coordinateRow102, coordinateRow100],
       ![![(mkRat 786 13), (mkRat 786 13), (mkRat 786 13), (mkRat 786 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat 786 13), (mkRat (-414) 13)], coordinateRow92, coordinateRow93, coordinateRow94, ![0, 0, (mkRat (-1600) 13), (mkRat (-1600) 13), 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13)], coordinateRow97, coordinateRow101, ![0, (mkRat (-4000) 13), (mkRat 4000 13), 0, 0, 0, 0, 0, 0], coordinateRow103], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex49 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow124],
       ![coordinateRow125, coordinateRow126, coordinateRow60, coordinateRow127, coordinateRow128, coordinateRow129, ![393, -207, -207, 393, 93, -507, -207, 93, 93], ![(mkRat (-1441) 6), (mkRat 253 2), (mkRat 253 2), (mkRat (-3641) 6), (mkRat 253 2), (mkRat 2959 6), (mkRat 253 2), (mkRat 253 2), (mkRat (-1441) 6)], coordinateRow130], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex50 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow124, coordinateRow131],
       ![coordinateRow125, coordinateRow126, coordinateRow60, coordinateRow127, coordinateRow128, coordinateRow129, coordinateRow62, coordinateRow132, ![(mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 1655 2), (mkRat (-345) 2), (mkRat (-1345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex51 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow121, coordinateRow123, coordinateRow133, coordinateRow124],
       ![coordinateRow125, coordinateRow126, coordinateRow60, coordinateRow127, coordinateRow128, ![262, 262, -138, 262, 262, -538, -138, 262, -138], coordinateRow63, ![(mkRat (-1834) 3), 322, 322, (mkRat (-1834) 3), (mkRat (-434) 3), (mkRat 2366 3), 322, (mkRat (-434) 3), (mkRat (-434) 3)], coordinateRow130], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex52 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow134],
       ![coordinateRow125, coordinateRow126, coordinateRow60, coordinateRow127, coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow21, coordinateRow138], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex53 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow122, coordinateRow124, coordinateRow134, coordinateRow131],
       ![coordinateRow125, coordinateRow126, coordinateRow60, coordinateRow127, coordinateRow135, coordinateRow62, coordinateRow132, coordinateRow138, ![0, 500, 0, 500, 0, -500, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex54 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow139, coordinateRow140],
       ![coordinateRow125, coordinateRow126, coordinateRow60, coordinateRow141, coordinateRow128, coordinateRow142, coordinateRow143, ![(mkRat 1345 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2)], coordinateRow144], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex55 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow140, coordinateRow131],
       ![coordinateRow125, coordinateRow126, coordinateRow60, coordinateRow141, coordinateRow128, ![138, 538, 138, 138, 138, -262, 138, 138, -262], coordinateRow62, coordinateRow145, coordinateRow146], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex56 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow122, coordinateRow140, coordinateRow134, coordinateRow131],
       ![coordinateRow125, coordinateRow126, coordinateRow60, coordinateRow141, ![(mkRat 207 2), (mkRat 207 2), (mkRat 807 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2)], coordinateRow62, coordinateRow145, ![-138, -538, -138, -138, -138, 262, -138, -138, 262], ![-500, 500, 0, 0, 0, 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex57 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow122, coordinateRow140, coordinateRow124, coordinateRow147, coordinateRow134],
       ![coordinateRow125, coordinateRow126, coordinateRow60, coordinateRow148, coordinateRow62, coordinateRow149, coordinateRow21, ![(mkRat 1441 6), (mkRat (-2959) 6), (mkRat (-2959) 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6)], coordinateRow150], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex58 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow122, coordinateRow140, coordinateRow124, coordinateRow134, coordinateRow131],
       ![coordinateRow125, coordinateRow126, coordinateRow60, coordinateRow148, coordinateRow62, ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)], ![(mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-4573) 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6)], coordinateRow150, ![(mkRat (-655) 2), (mkRat 1345 2), (mkRat 1345 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex59 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow147, coordinateRow134],
       ![coordinateRow125, coordinateRow126, coordinateRow60, coordinateRow148, coordinateRow136, coordinateRow137, coordinateRow21, coordinateRow151, coordinateRow150], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex60 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow152, coordinateRow140, coordinateRow153],
       ![coordinateRow125, coordinateRow126, coordinateRow154, coordinateRow128, coordinateRow155, coordinateRow143, coordinateRow156, coordinateRow157, ![(mkRat (-2200) 3), 0, 0, 0, (mkRat (-2200) 3), (mkRat (-2200) 3), 0, 0, (mkRat 2200 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex61 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow140, coordinateRow153, coordinateRow131],
       ![coordinateRow125, coordinateRow126, coordinateRow154, coordinateRow128, coordinateRow155, coordinateRow62, coordinateRow157, coordinateRow158, coordinateRow146], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex62 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow152, coordinateRow139, coordinateRow140],
       ![coordinateRow125, coordinateRow126, coordinateRow154, coordinateRow128, coordinateRow142, coordinateRow143, ![184, 184, 184, 184, (mkRat (-1048) 3), (mkRat (-2648) 3), 184, 184, 184], ![500, 0, 0, 0, 500, 500, 0, 0, -500], coordinateRow144], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex63 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow120, coordinateRow122, coordinateRow140, coordinateRow134, coordinateRow153, coordinateRow131],
       ![coordinateRow125, coordinateRow126, coordinateRow154, coordinateRow159, coordinateRow62, coordinateRow157, ![0, -400, 0, 0, -400, -400, 0, 0, 400], coordinateRow158, coordinateRow160], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex64 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow120, coordinateRow122, coordinateRow140, coordinateRow134, coordinateRow153, coordinateRow161],
       ![coordinateRow125, coordinateRow126, coordinateRow154, coordinateRow159, coordinateRow62, coordinateRow157, ![-538, -138, -138, -138, -138, 262, -138, -138, 262], coordinateRow162, coordinateRow163], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex65 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow120, coordinateRow122, coordinateRow152, coordinateRow140, coordinateRow153, coordinateRow161],
       ![coordinateRow125, coordinateRow126, coordinateRow154, coordinateRow159, coordinateRow143, coordinateRow156, coordinateRow157, coordinateRow162, ![0, (mkRat (-1900) 3), 0, 0, (mkRat (-1900) 3), (mkRat (-1900) 3), 0, 0, (mkRat 1900 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex66 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow123, coordinateRow164, coordinateRow133, coordinateRow124],
       ![coordinateRow125, coordinateRow165, coordinateRow60, coordinateRow127, coordinateRow128, coordinateRow63, coordinateRow166, ![(mkRat (-917) 3), (mkRat 1883 3), 161, (mkRat (-917) 3), 161, 161, 161, 161, (mkRat (-917) 3)], coordinateRow130], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex67 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow123, coordinateRow164, coordinateRow124, coordinateRow134],
       ![coordinateRow125, coordinateRow165, coordinateRow60, coordinateRow127, coordinateRow135, coordinateRow63, coordinateRow166, coordinateRow21, coordinateRow138], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow123, coordinateRow164, coordinateRow124, coordinateRow147, coordinateRow134],
       ![coordinateRow125, coordinateRow165, coordinateRow60, coordinateRow148, coordinateRow63, coordinateRow166, coordinateRow21, coordinateRow151, coordinateRow150], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow122, coordinateRow140, coordinateRow167, coordinateRow134, coordinateRow153, coordinateRow131],
       ![coordinateRow168, coordinateRow126, coordinateRow154, coordinateRow62, coordinateRow157, coordinateRow169, coordinateRow150, coordinateRow158, coordinateRow160], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow122, coordinateRow140, coordinateRow167, coordinateRow134, coordinateRow153, coordinateRow161],
       ![coordinateRow168, coordinateRow126, coordinateRow154, coordinateRow62, coordinateRow157, coordinateRow169, ![-538, -138, 262, -138, 262, 662, -138, -138, -138], coordinateRow162, coordinateRow163], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow122, coordinateRow140, coordinateRow167, coordinateRow153, coordinateRow161, coordinateRow170],
       ![coordinateRow168, coordinateRow126, coordinateRow154, coordinateRow62, coordinateRow157, ![(mkRat (-807) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)], coordinateRow162, coordinateRow171, ![(mkRat 2152 3), 184, (mkRat (-1048) 3), 184, (mkRat (-1048) 3), (mkRat (-2648) 3), 184, 184, 184]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow122, coordinateRow152, coordinateRow140, coordinateRow153, coordinateRow161, coordinateRow170],
       ![coordinateRow168, coordinateRow126, coordinateRow154, coordinateRow143, coordinateRow156, coordinateRow157, coordinateRow162, coordinateRow171, ![0, 0, (mkRat (-1600) 3), 0, (mkRat (-1600) 3), (mkRat (-1600) 3), 0, 0, (mkRat 1600 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex73 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow122, coordinateRow140, coordinateRow167, coordinateRow124, coordinateRow147, coordinateRow134],
       ![coordinateRow168, coordinateRow126, coordinateRow60, coordinateRow62, coordinateRow149, coordinateRow169, coordinateRow21, ![(mkRat 1441 6), (mkRat (-2959) 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat 3641 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2)], coordinateRow150], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow122, coordinateRow140, coordinateRow167, coordinateRow124, coordinateRow134, coordinateRow131],
       ![coordinateRow168, coordinateRow126, coordinateRow60, coordinateRow62, coordinateRow157, coordinateRow169, ![(mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6), (mkRat 5627 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2)], coordinateRow150, ![(mkRat (-655) 2), (mkRat 1345 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-1655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow122, coordinateRow123, coordinateRow167, coordinateRow124, coordinateRow147, coordinateRow134],
       ![coordinateRow168, coordinateRow126, coordinateRow60, coordinateRow136, coordinateRow137, coordinateRow169, coordinateRow21, coordinateRow172, coordinateRow150], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow123, coordinateRow164, coordinateRow167, coordinateRow124, coordinateRow147, coordinateRow134],
       ![coordinateRow168, coordinateRow165, coordinateRow60, coordinateRow63, coordinateRow166, coordinateRow169, coordinateRow21, coordinateRow172, coordinateRow150], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex77 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow180, coordinateRow181, coordinateRow182, coordinateRow183, coordinateRow184, coordinateRow185, coordinateRow186, coordinateRow187, coordinateRow188],
       ![coordinateRow189, coordinateRow190, coordinateRow191, coordinateRow192, coordinateRow193, coordinateRow194, coordinateRow195, ![240, -120, 120, 0, 0, -120, 0, 0, 0], coordinateRow196], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex78 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow180, coordinateRow181, coordinateRow182, coordinateRow183, coordinateRow184, coordinateRow185, coordinateRow186, coordinateRow197, coordinateRow188],
       ![coordinateRow189, coordinateRow190, coordinateRow191, coordinateRow192, coordinateRow193, coordinateRow198, coordinateRow195, ![-130, 65, -65, 0, 0, 65, 0, 0, 0], ![0, 115, 115, 0, 0, -115, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex79 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow180, coordinateRow181, coordinateRow182, coordinateRow183, coordinateRow184, coordinateRow186, coordinateRow187, coordinateRow199, coordinateRow188],
       ![coordinateRow189, coordinateRow190, coordinateRow191, coordinateRow192, coordinateRow200, coordinateRow195, coordinateRow201, coordinateRow202, coordinateRow196], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex80 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow180, coordinateRow181, coordinateRow182, coordinateRow183, coordinateRow184, coordinateRow185, coordinateRow186, coordinateRow203, coordinateRow197],
       ![coordinateRow189, coordinateRow190, coordinateRow204, coordinateRow192, coordinateRow193, coordinateRow198, ![0, 60, 60, 0, -60, 0, 0, 0, 0], coordinateRow205, coordinateRow206], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex81 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow180, coordinateRow181, coordinateRow182, coordinateRow183, coordinateRow184, coordinateRow185, coordinateRow203, ![(mkRat 83 1800), (mkRat 83 1800), (mkRat 83 1800), (mkRat 83 1800), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 31 150), (mkRat 269 900)], coordinateRow197],
       ![coordinateRow189, coordinateRow190, coordinateRow204, coordinateRow192, coordinateRow193, ![(mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-483) 20)], coordinateRow207, coordinateRow208, coordinateRow206], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex82 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow180, coordinateRow181, coordinateRow183, coordinateRow184, coordinateRow209, coordinateRow186, coordinateRow210, coordinateRow199, coordinateRow188],
       ![coordinateRow189, coordinateRow211, coordinateRow192, coordinateRow200, coordinateRow212, coordinateRow195, ![(mkRat (-917) 10), (mkRat 1883 10), (mkRat 1883 10), (mkRat 483 10), (mkRat (-917) 10), (mkRat 483 10), (mkRat (-917) 10), (mkRat (-917) 10), (mkRat 483 10)], coordinateRow213, coordinateRow196], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex83 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow180, coordinateRow181, coordinateRow183, coordinateRow184, coordinateRow209, coordinateRow186, coordinateRow210, coordinateRow214, coordinateRow188],
       ![coordinateRow189, coordinateRow211, coordinateRow192, coordinateRow200, coordinateRow212, coordinateRow195, ![(mkRat 1883 10), (mkRat (-917) 10), (mkRat 1883 10), (mkRat 483 10), (mkRat (-917) 10), (mkRat (-917) 10), (mkRat 483 10), (mkRat (-917) 10), (mkRat 483 10)], coordinateRow215, coordinateRow216], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex84 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow180, coordinateRow181, coordinateRow183, coordinateRow184, coordinateRow209, coordinateRow186, coordinateRow187, coordinateRow199, coordinateRow188],
       ![coordinateRow189, coordinateRow211, coordinateRow192, coordinateRow200, coordinateRow217, coordinateRow195, coordinateRow218, coordinateRow202, coordinateRow196], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex85 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow180, coordinateRow181, coordinateRow183, coordinateRow184, coordinateRow209, coordinateRow185, coordinateRow186, coordinateRow187, coordinateRow188],
       ![coordinateRow189, coordinateRow211, coordinateRow192, coordinateRow193, coordinateRow217, coordinateRow194, coordinateRow195, ![240, -240, 0, 0, 0, -120, 120, 0, 0], coordinateRow196], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex86 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow180, coordinateRow181, coordinateRow183, coordinateRow184, coordinateRow209, coordinateRow185, coordinateRow186, coordinateRow197, coordinateRow188],
       ![coordinateRow189, coordinateRow211, coordinateRow192, coordinateRow193, coordinateRow217, ![(mkRat 917 20), (mkRat (-1883) 20), (mkRat (-1883) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20)], coordinateRow195, ![-130, 130, 0, 0, 0, 65, -65, 0, 0], coordinateRow216], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 87 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex87 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow180, coordinateRow181, coordinateRow183, coordinateRow184, coordinateRow209, coordinateRow186, coordinateRow197, coordinateRow214, coordinateRow188],
       ![coordinateRow189, coordinateRow211, coordinateRow192, coordinateRow193, coordinateRow212, coordinateRow195, ![(mkRat (-3497) 40), (mkRat 1703 40), (mkRat (-3497) 40), (mkRat (-897) 40), (mkRat 1703 40), (mkRat 1703 40), (mkRat (-897) 40), (mkRat 1703 40), (mkRat (-897) 40)], ![(mkRat (-2751) 40), (mkRat 5649 40), (mkRat 5649 40), (mkRat 1449 40), (mkRat (-2751) 40), (mkRat 1449 40), (mkRat (-2751) 40), (mkRat (-2751) 40), (mkRat 1449 40)], coordinateRow216], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 88 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex88 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow180, coordinateRow181, coordinateRow183, coordinateRow209, coordinateRow186, coordinateRow219, coordinateRow210, coordinateRow199, coordinateRow188],
       ![coordinateRow220, coordinateRow211, coordinateRow192, coordinateRow212, coordinateRow195, coordinateRow221, ![-280, 140, 140, 0, 0, 140, -140, 0, 0], coordinateRow213, coordinateRow196], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 89 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex89 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow180, coordinateRow181, coordinateRow183, coordinateRow209, coordinateRow186, coordinateRow219, coordinateRow210, coordinateRow214, coordinateRow188],
       ![coordinateRow220, coordinateRow211, coordinateRow192, coordinateRow212, coordinateRow195, coordinateRow221, ![0, -140, 140, 0, 0, 0, 0, 0, 0], coordinateRow215, coordinateRow216], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 90 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex90 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow180, coordinateRow181, coordinateRow183, coordinateRow209, coordinateRow186, coordinateRow219, coordinateRow222, coordinateRow199, coordinateRow188],
       ![coordinateRow220, coordinateRow211, coordinateRow192, coordinateRow212, coordinateRow195, ![(mkRat (-1441) 20), (mkRat 2959 20), (mkRat 2959 20), (mkRat 759 20), (mkRat (-1441) 20), (mkRat 759 20), (mkRat (-1441) 20), (mkRat (-1441) 20), (mkRat 759 20)], ![240, -120, -120, 0, 0, -120, 120, 0, 0], coordinateRow223, coordinateRow196], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 91 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex91 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow180, coordinateRow181, coordinateRow183, coordinateRow209, coordinateRow186, coordinateRow187, coordinateRow222, coordinateRow199, coordinateRow188],
       ![coordinateRow220, coordinateRow211, coordinateRow192, coordinateRow217, coordinateRow195, coordinateRow218, coordinateRow224, coordinateRow223, coordinateRow196], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 92 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex92 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow180, coordinateRow181, coordinateRow182, coordinateRow183, coordinateRow186, coordinateRow187, coordinateRow222, coordinateRow199, coordinateRow188],
       ![coordinateRow220, coordinateRow190, coordinateRow191, coordinateRow192, coordinateRow195, coordinateRow201, coordinateRow224, coordinateRow223, coordinateRow196], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 93 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex93 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow230, coordinateRow231, coordinateRow232, ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 200), (mkRat 71 600), (mkRat 23 100), (mkRat 161 600)], coordinateRow233, coordinateRow234, coordinateRow235, coordinateRow236, coordinateRow237],
       ![coordinateRow238, coordinateRow239, ![(mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, (mkRat 524 3), (mkRat 524 3), -92, -92, -92], ![(mkRat (-393) 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat (-393) 2), (mkRat 207 2)], coordinateRow10, coordinateRow105, coordinateRow150, ![(mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2)], coordinateRow240], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 94 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex94 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow230, coordinateRow231, coordinateRow232, coordinateRow233, coordinateRow234, coordinateRow235, coordinateRow241, coordinateRow236, coordinateRow237],
       ![coordinateRow238, coordinateRow239, ![0, 0, 0, 0, (mkRat 800 3), 0, (mkRat 800 3), (mkRat (-800) 3), 0], coordinateRow10, coordinateRow105, coordinateRow150, coordinateRow242, coordinateRow243, coordinateRow240], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 95 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex95 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow230, coordinateRow231, coordinateRow233, coordinateRow234, coordinateRow235, coordinateRow244, coordinateRow241, coordinateRow236, coordinateRow237],
       ![coordinateRow238, ![0, 0, 0, 0, 0, (mkRat 1000 3), (mkRat 1000 3), (mkRat (-1000) 3), 0], coordinateRow10, coordinateRow105, coordinateRow150, ![0, 0, 0, 0, (mkRat (-800) 3), 0, (mkRat (-800) 3), (mkRat 800 3), 0], coordinateRow168, coordinateRow243, coordinateRow240], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 96 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex96 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow230, coordinateRow233, coordinateRow234, coordinateRow235, ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 7 30), (mkRat 161 600)], coordinateRow244, coordinateRow241, coordinateRow236, coordinateRow237],
       ![![(mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2)], coordinateRow10, coordinateRow105, coordinateRow150, ![0, 0, 0, 0, 0, -300, -300, 300, 0], coordinateRow126, coordinateRow168, coordinateRow243, coordinateRow240], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 97 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex97 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow245, coordinateRow246, coordinateRow247, coordinateRow248, coordinateRow249, coordinateRow250, coordinateRow251, coordinateRow252, coordinateRow253],
       ![coordinateRow211, coordinateRow192, coordinateRow254, coordinateRow255, coordinateRow256, ![0, 110, -110, 0, -110, 0, 110, 0, 0], coordinateRow257, coordinateRow258, coordinateRow259], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 98 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex98 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow245, coordinateRow246, coordinateRow247, coordinateRow248, coordinateRow249, coordinateRow250, coordinateRow260, coordinateRow252, coordinateRow253],
       ![coordinateRow211, coordinateRow192, coordinateRow254, coordinateRow255, coordinateRow256, coordinateRow261, coordinateRow262, coordinateRow263, coordinateRow259], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 99 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex99 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow245, coordinateRow246, coordinateRow247, coordinateRow248, coordinateRow249, coordinateRow264, coordinateRow251, coordinateRow252, coordinateRow253],
       ![coordinateRow211, coordinateRow192, coordinateRow254, coordinateRow255, coordinateRow265, ![0, -140, 140, 0, 140, 0, -140, 0, 0], coordinateRow266, coordinateRow258, coordinateRow259], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 100 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex100 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow245, coordinateRow246, coordinateRow247, coordinateRow248, coordinateRow267, coordinateRow250, coordinateRow251, coordinateRow252, coordinateRow253],
       ![coordinateRow211, coordinateRow192, coordinateRow254, coordinateRow217, coordinateRow268, coordinateRow269, coordinateRow257, coordinateRow258, coordinateRow259], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 101 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex101 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow245, coordinateRow246, coordinateRow247, coordinateRow248, coordinateRow267, coordinateRow250, coordinateRow260, coordinateRow252, coordinateRow253],
       ![coordinateRow211, coordinateRow192, coordinateRow254, coordinateRow217, coordinateRow268, coordinateRow270, coordinateRow262, coordinateRow263, coordinateRow259], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 102 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex102 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow245, coordinateRow246, coordinateRow247, coordinateRow248, coordinateRow267, coordinateRow260, coordinateRow252, coordinateRow253, coordinateRow271],
       ![coordinateRow211, coordinateRow192, coordinateRow254, coordinateRow217, ![0, 0, 0, 0, 0, -120, 120, 0, 0], coordinateRow272, coordinateRow263, coordinateRow259, coordinateRow273], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 103 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex103 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow245, coordinateRow246, coordinateRow247, coordinateRow249, coordinateRow250, coordinateRow260, coordinateRow252, coordinateRow253, coordinateRow274],
       ![coordinateRow211, coordinateRow192, coordinateRow275, coordinateRow276, coordinateRow261, coordinateRow277, coordinateRow278, coordinateRow259, coordinateRow279], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 104 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex104 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow245, coordinateRow246, coordinateRow247, coordinateRow249, coordinateRow250, coordinateRow260, coordinateRow253, coordinateRow280, coordinateRow274],
       ![coordinateRow211, coordinateRow192, coordinateRow275, coordinateRow276, coordinateRow261, coordinateRow281, coordinateRow259, coordinateRow282, coordinateRow283], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 105 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex105 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow245, coordinateRow246, coordinateRow247, coordinateRow249, coordinateRow250, coordinateRow251, coordinateRow252, coordinateRow253, coordinateRow274],
       ![coordinateRow211, coordinateRow192, coordinateRow275, coordinateRow276, ![-110, 0, -110, 0, 0, 0, 110, 0, 0], coordinateRow284, coordinateRow258, coordinateRow259, coordinateRow279], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 106 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex106 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow245, coordinateRow246, coordinateRow247, coordinateRow249, coordinateRow264, coordinateRow251, coordinateRow252, coordinateRow253, coordinateRow274],
       ![coordinateRow211, coordinateRow192, coordinateRow275, coordinateRow265, ![140, 0, 140, 0, 0, 0, -140, 0, 0], coordinateRow266, coordinateRow258, coordinateRow259, coordinateRow279], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 107 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex107 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow245, coordinateRow285, coordinateRow246, coordinateRow247, coordinateRow250, coordinateRow260, coordinateRow252, coordinateRow253, coordinateRow274],
       ![coordinateRow190, coordinateRow191, coordinateRow192, coordinateRow275, coordinateRow286, coordinateRow277, coordinateRow278, coordinateRow259, coordinateRow279], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 108 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex108 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow245, coordinateRow285, coordinateRow246, coordinateRow247, coordinateRow250, coordinateRow260, coordinateRow253, coordinateRow280, coordinateRow274],
       ![coordinateRow190, coordinateRow191, coordinateRow192, coordinateRow275, coordinateRow286, coordinateRow281, coordinateRow259, coordinateRow282, coordinateRow283], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 109 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex109 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow245, coordinateRow285, coordinateRow246, coordinateRow247, coordinateRow250, coordinateRow251, coordinateRow252, coordinateRow253, coordinateRow274],
       ![coordinateRow190, coordinateRow191, coordinateRow192, coordinateRow275, coordinateRow269, coordinateRow284, coordinateRow258, coordinateRow259, coordinateRow279], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 110 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex110 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow245, coordinateRow285, coordinateRow246, coordinateRow247, coordinateRow267, coordinateRow250, coordinateRow251, coordinateRow252, coordinateRow253],
       ![coordinateRow190, coordinateRow191, coordinateRow192, coordinateRow254, coordinateRow287, coordinateRow269, coordinateRow257, coordinateRow258, coordinateRow259], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 111 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex111 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow245, coordinateRow285, coordinateRow246, coordinateRow247, coordinateRow267, coordinateRow250, coordinateRow260, coordinateRow252, coordinateRow253],
       ![coordinateRow190, coordinateRow191, coordinateRow192, coordinateRow254, coordinateRow287, coordinateRow270, coordinateRow262, coordinateRow263, coordinateRow259], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 112 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex112 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow245, coordinateRow285, coordinateRow246, coordinateRow247, coordinateRow267, coordinateRow260, coordinateRow252, coordinateRow253, coordinateRow271],
       ![coordinateRow190, coordinateRow191, coordinateRow192, coordinateRow254, ![0, 120, 120, 0, 0, -120, 0, 0, 0], coordinateRow272, coordinateRow263, coordinateRow259, coordinateRow273], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 113 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex113 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow245, coordinateRow285, coordinateRow246, coordinateRow247, coordinateRow288, coordinateRow260, coordinateRow252, coordinateRow253, coordinateRow274],
       ![coordinateRow190, coordinateRow204, coordinateRow192, coordinateRow275, coordinateRow205, coordinateRow272, coordinateRow278, coordinateRow259, coordinateRow279], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 114 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex114 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow245, coordinateRow285, coordinateRow246, coordinateRow247, coordinateRow288, coordinateRow260, coordinateRow253, coordinateRow280, coordinateRow274],
       ![coordinateRow190, coordinateRow204, coordinateRow192, coordinateRow275, coordinateRow205, ![0, 120, 120, 0, -120, 0, 0, 0, 0], coordinateRow259, coordinateRow282, coordinateRow283], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 115 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex115 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow245, coordinateRow285, coordinateRow246, coordinateRow247, coordinateRow288, ![(mkRat 83 1800), (mkRat 83 1800), (mkRat 83 1800), (mkRat 83 1800), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 91 360), (mkRat 91 360)], coordinateRow253, coordinateRow280, coordinateRow274],
       ![coordinateRow190, coordinateRow204, coordinateRow192, coordinateRow275, coordinateRow207, coordinateRow208, coordinateRow259, coordinateRow206, coordinateRow283], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 116 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex116 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow245, coordinateRow285, coordinateRow246, coordinateRow247, coordinateRow288, coordinateRow260, coordinateRow252, coordinateRow253, coordinateRow271],
       ![coordinateRow190, coordinateRow204, coordinateRow192, coordinateRow254, coordinateRow205, coordinateRow272, coordinateRow263, coordinateRow259, ![130, 130, 0, 0, -130, 0, 0, 0, 0]], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 14, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, (mkRat 700 3))], [(8, 300)], [(10, (mkRat 800 3))], [(12, (mkRat 700 3))], [(2, (mkRat 800 3))], [(6, (mkRat 1100 3))], [(11, (mkRat 3 2))], [(14, (mkRat 5 2))], [(0, (mkRat 1700 3))]]
/-- At leaf 1 of the 9-atom cover, part 14, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, (mkRat 700 3))], [(8, 300)], [(10, (mkRat 800 3))], [(12, (mkRat 700 3))], [(2, (mkRat 800 3))], [(6, (mkRat 1100 3))], [(15, 300)], [(14, (mkRat 11 6))], [(1, (mkRat 1700 3))]]
/-- At leaf 2 of the 9-atom cover, part 14, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, (mkRat 700 3))], [(8, 300)], [(10, (mkRat 800 3))], [(12, (mkRat 700 3))], [(2, (mkRat 800 3))], [(13, (mkRat 1100 3))], [(15, (mkRat 1300 3))], [(11, (mkRat 11 6))], [(1, (mkRat 1700 3))]]
/-- At leaf 3 of the 9-atom cover, part 14, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(9, (mkRat 700 3))], [(8, 300)], [(10, (mkRat 800 3))], [(12, (mkRat 700 3))], [(15, (mkRat 800 3))], [(13, (mkRat 1000 3))], [(6, (mkRat 1300 3))], [(11, (mkRat 11 6))], [(1, (mkRat 1700 3))]]
/-- At leaf 4 of the 9-atom cover, part 14, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(9, (mkRat 700 3))], [(8, 300)], [(10, (mkRat 800 3))], [(14, (mkRat 700 3))], [(15, 300)], [(2, (mkRat 1000 3))], [(6, (mkRat 1300 3))], [(11, (mkRat 11 6))], [(1, (mkRat 1700 3))]]
/-- At leaf 5 of the 9-atom cover, part 14, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(9, (mkRat 700 3))], [(15, 300)], [(10, (mkRat 800 3))], [(14, (mkRat 1100 3))], [(12, 300)], [(2, (mkRat 1000 3))], [(6, (mkRat 1300 3))], [(11, (mkRat 11 6))], [(1, (mkRat 1700 3))]]
/-- At leaf 6 of the 9-atom cover, part 14, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(7, (mkRat 700 3))], [(10, (mkRat 800 3))], [(15, 300)], [(8, (mkRat 1100 3))], [(12, 300)], [(2, (mkRat 1000 3))], [(6, (mkRat 1300 3))], [(11, (mkRat 11 6))], [(1, (mkRat 1700 3))]]
/-- At leaf 7 of the 9-atom cover, part 14, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(9, (mkRat 700 3))], [(8, 300)], [(3, (mkRat 800 3))], [(12, 300)], [(13, (mkRat 800 3))], [(6, (mkRat 1100 3))], [(11, (mkRat 3 2))], [(15, (mkRat 5 2))], [(0, (mkRat 1700 3))]]
/-- At leaf 8 of the 9-atom cover, part 14, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(9, (mkRat 700 3))], [(8, 300)], [(3, (mkRat 800 3))], [(12, 300)], [(13, (mkRat 800 3))], [(6, (mkRat 1100 3))], [(16, 300)], [(15, (mkRat 11 6))], [(1, (mkRat 1700 3))]]
/-- At leaf 9 of the 9-atom cover, part 14, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(9, (mkRat 700 3))], [(8, 300)], [(3, (mkRat 800 3))], [(12, 300)], [(13, (mkRat 800 3))], [(14, (mkRat 1100 3))], [(16, (mkRat 1300 3))], [(11, (mkRat 11 6))], [(1, (mkRat 1700 3))]]
/-- At leaf 10 of the 9-atom cover, part 14, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(9, (mkRat 700 3))], [(8, 300)], [(3, (mkRat 800 3))], [(12, 300)], [(15, (mkRat 800 3))], [(14, (mkRat 1000 3))], [(6, (mkRat 1300 3))], [(11, (mkRat 11 6))], [(1, (mkRat 1700 3))]]
/-- At leaf 11 of the 9-atom cover, part 14, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(9, (mkRat 700 3))], [(16, 300)], [(3, (mkRat 800 3))], [(12, 300)], [(15, (mkRat 1100 3))], [(13, (mkRat 1000 3))], [(6, (mkRat 1300 3))], [(11, (mkRat 11 6))], [(1, (mkRat 1700 3))]]
/-- At leaf 12 of the 9-atom cover, part 14, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(7, (mkRat 700 3))], [(3, (mkRat 800 3))], [(12, 300)], [(16, 300)], [(8, (mkRat 1100 3))], [(13, (mkRat 1000 3))], [(6, (mkRat 1300 3))], [(11, (mkRat 11 6))], [(1, (mkRat 1700 3))]]
/-- At leaf 13 of the 9-atom cover, part 14, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(9, (mkRat 700 3))], [(8, 300)], [(3, (mkRat 800 3))], [(2, 300)], [(13, (mkRat 1000 3))], [(6, (mkRat 1100 3))], [(5, 300)], [(15, (mkRat 5 2))], [(0, (mkRat 1700 3))]]
/-- At leaf 14 of the 9-atom cover, part 14, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(9, (mkRat 700 3))], [(8, 300)], [(3, (mkRat 800 3))], [(2, 300)], [(13, (mkRat 1000 3))], [(6, (mkRat 1100 3))], [(16, 300)], [(15, (mkRat 11 6))], [(1, (mkRat 1700 3))]]
/-- At leaf 15 of the 9-atom cover, part 14, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(9, (mkRat 700 3))], [(8, 300)], [(3, (mkRat 800 3))], [(2, 300)], [(13, (mkRat 1000 3))], [(14, (mkRat 1100 3))], [(16, (mkRat 1300 3))], [(5, (mkRat 1100 3))], [(1, (mkRat 1700 3))]]
/-- At leaf 16 of the 9-atom cover, part 14, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(9, (mkRat 700 3))], [(15, 300)], [(3, (mkRat 800 3))], [(2, 300)], [(13, (mkRat 1000 3))], [(14, (mkRat 1100 3))], [(6, (mkRat 1300 3))], [(5, (mkRat 1100 3))], [(1, (mkRat 1700 3))]]
/-- At leaf 17 of the 9-atom cover, part 14, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(7, (mkRat 700 3))], [(3, (mkRat 800 3))], [(2, 300)], [(13, (mkRat 1000 3))], [(15, 300)], [(8, (mkRat 1100 3))], [(6, (mkRat 1300 3))], [(5, (mkRat 1100 3))], [(1, (mkRat 1700 3))]]
/-- At leaf 18 of the 9-atom cover, part 14, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 700 3))], [(8, 300)], [(10, (mkRat 800 3))], [(14, (mkRat 700 3))], [(13, (mkRat 4 3))], [(6, (mkRat 1100 3))], [(11, (mkRat 7 3))], [(16, 500)], [(0, (mkRat 1700 3))]]
/-- At leaf 19 of the 9-atom cover, part 14, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, (mkRat 700 3))], [(8, 300)], [(10, (mkRat 800 3))], [(14, (mkRat 700 3))], [(13, (mkRat 4 3))], [(6, (mkRat 1100 3))], [(15, (mkRat 7 3))], [(4, (mkRat 1700 3))], [(16, (mkRat 1600 3))]]
/-- At leaf 20 of the 9-atom cover, part 14, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(9, (mkRat 700 3))], [(8, 300)], [(10, (mkRat 800 3))], [(14, (mkRat 700 3))], [(13, (mkRat 4 3))], [(12, (mkRat 11 6))], [(15, (mkRat 13 6))], [(4, (mkRat 1700 3))], [(11, (mkRat 8 3))]]
/-- At leaf 21 of the 9-atom cover, part 14, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(9, (mkRat 700 3))], [(8, 300)], [(3, (mkRat 800 3))], [(14, 300)], [(5, (mkRat 800 3))], [(6, (mkRat 1100 3))], [(11, (mkRat 7 3))], [(16, 500)], [(0, (mkRat 1700 3))]]
/-- At leaf 22 of the 9-atom cover, part 14, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(9, (mkRat 700 3))], [(8, 300)], [(3, (mkRat 800 3))], [(14, 300)], [(5, (mkRat 800 3))], [(6, (mkRat 1100 3))], [(15, (mkRat 7 3))], [(4, (mkRat 1700 3))], [(16, (mkRat 1600 3))]]
/-- At leaf 23 of the 9-atom cover, part 14, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(9, (mkRat 700 3))], [(8, 300)], [(3, (mkRat 800 3))], [(14, 300)], [(5, (mkRat 800 3))], [(12, (mkRat 11 6))], [(15, (mkRat 13 6))], [(4, (mkRat 1700 3))], [(11, (mkRat 8 3))]]
/-- At leaf 24 of the 9-atom cover, part 14, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(9, (mkRat 700 3))], [(8, 300)], [(10, (mkRat 800 3))], [(5, (mkRat 700 3))], [(6, (mkRat 1100 3))], [(13, (mkRat 13 6))], [(2, (mkRat 1400 3))], [(15, 500)], [(0, (mkRat 1700 3))]]
/-- At leaf 25 of the 9-atom cover, part 14, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(9, (mkRat 700 3))], [(8, 300)], [(10, (mkRat 800 3))], [(5, (mkRat 700 3))], [(6, (mkRat 1100 3))], [(13, (mkRat 13 6))], [(14, (mkRat 1400 3))], [(4, (mkRat 1700 3))], [(15, (mkRat 1600 3))]]
/-- At leaf 26 of the 9-atom cover, part 14, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(9, (mkRat 700 3))], [(8, 300)], [(10, (mkRat 800 3))], [(5, (mkRat 700 3))], [(6, (mkRat 1100 3))], [(15, (mkRat 13 6))], [(4, (mkRat 1700 3))], [(14, 500)], [(2, (mkRat 1600 3))]]
/-- At leaf 27 of the 9-atom cover, part 14, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(9, (mkRat 700 3))], [(8, 300)], [(10, (mkRat 800 3))], [(5, (mkRat 700 3))], [(12, (mkRat 11 6))], [(15, (mkRat 13 6))], [(4, (mkRat 1700 3))], [(13, (mkRat 5 2))], [(2, (mkRat 1600 3))]]
/-- At leaf 28 of the 9-atom cover, part 14, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(9, (mkRat 700 3))], [(8, 300)], [(10, (mkRat 800 3))], [(15, (mkRat 700 3))], [(14, (mkRat 800 3))], [(12, (mkRat 5 3))], [(6, (mkRat 1300 3))], [(4, (mkRat 1700 3))], [(11, (mkRat 8 3))]]
/-- At leaf 29 of the 9-atom cover, part 14, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(9, (mkRat 700 3))], [(8, 300)], [(3, (mkRat 800 3))], [(15, 300)], [(13, (mkRat 800 3))], [(12, (mkRat 5 3))], [(6, (mkRat 1300 3))], [(4, (mkRat 1700 3))], [(11, (mkRat 8 3))]]
/-- At leaf 30 of the 9-atom cover, part 14, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(9, (mkRat 700 3))], [(8, 300)], [(10, (mkRat 800 3))], [(13, (mkRat 700 3))], [(14, 300)], [(15, (mkRat 5 3))], [(6, (mkRat 1300 3))], [(4, (mkRat 1700 3))], [(11, (mkRat 8 3))]]
/-- At leaf 31 of the 9-atom cover, part 14, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(9, (mkRat 700 3))], [(8, 300)], [(10, (mkRat 800 3))], [(13, (mkRat 700 3))], [(12, (mkRat 3 2))], [(6, (mkRat 1300 3))], [(4, (mkRat 1700 3))], [(15, (mkRat 5 2))], [(2, (mkRat 1600 3))]]
/-- At leaf 32 of the 9-atom cover, part 14, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(9, (mkRat 700 3))], [(14, 300)], [(10, (mkRat 800 3))], [(13, (mkRat 1100 3))], [(15, 300)], [(16, (mkRat 5 3))], [(6, (mkRat 1300 3))], [(4, (mkRat 1700 3))], [(11, (mkRat 8 3))]]
/-- At leaf 33 of the 9-atom cover, part 14, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(9, (mkRat 700 3))], [(14, 300)], [(10, (mkRat 800 3))], [(13, (mkRat 1100 3))], [(5, 300)], [(6, (mkRat 1300 3))], [(4, (mkRat 1700 3))], [(16, (mkRat 5 2))], [(2, (mkRat 1600 3))]]
/-- At leaf 34 of the 9-atom cover, part 14, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(9, (mkRat 700 3))], [(14, 300)], [(3, (mkRat 800 3))], [(15, 300)], [(13, (mkRat 1100 3))], [(5, (mkRat 1000 3))], [(6, (mkRat 1300 3))], [(4, (mkRat 1700 3))], [(11, (mkRat 8 3))]]
/-- At leaf 35 of the 9-atom cover, part 14, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(7, (mkRat 700 3))], [(10, (mkRat 800 3))], [(14, 300)], [(8, (mkRat 1100 3))], [(15, 300)], [(16, (mkRat 5 3))], [(6, (mkRat 1300 3))], [(4, (mkRat 1700 3))], [(11, (mkRat 8 3))]]
/-- At leaf 36 of the 9-atom cover, part 14, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(7, (mkRat 700 3))], [(10, (mkRat 800 3))], [(14, 300)], [(8, (mkRat 1100 3))], [(5, 300)], [(6, (mkRat 1300 3))], [(4, (mkRat 1700 3))], [(16, (mkRat 5 2))], [(2, (mkRat 1600 3))]]
/-- At leaf 37 of the 9-atom cover, part 14, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(7, (mkRat 700 3))], [(3, (mkRat 800 3))], [(15, 300)], [(14, 300)], [(8, (mkRat 1100 3))], [(5, (mkRat 1000 3))], [(6, (mkRat 1300 3))], [(4, (mkRat 1700 3))], [(11, (mkRat 8 3))]]
/-- At leaf 38 of the 9-atom cover, part 14, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, (mkRat 1200 13))], [(4, (mkRat 1400 13))], [(2, (mkRat 1600 13))], [(10, (mkRat 2000 13))], [(7, (mkRat 3200 13))], [(6, (mkRat 1600 13))], [(12, (mkRat 1400 13))], [(0, (mkRat 3000 13))], [(13, (mkRat 1800 13))]]
/-- At leaf 39 of the 9-atom cover, part 14, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, (mkRat 1200 13))], [(4, (mkRat 1400 13))], [(2, (mkRat 1600 13))], [(10, (mkRat 2000 13))], [(7, (mkRat 3200 13))], [(6, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(11, (mkRat 3000 13))], [(13, 200)]]
/-- At leaf 40 of the 9-atom cover, part 14, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, (mkRat 1200 13))], [(4, (mkRat 1400 13))], [(2, (mkRat 1600 13))], [(10, (mkRat 2000 13))], [(7, (mkRat 3200 13))], [(13, (mkRat 1600 13))], [(0, (mkRat 3000 13))], [(8, (mkRat 1800 13))], [(12, (mkRat 2000 13))]]
/-- At leaf 41 of the 9-atom cover, part 14, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 1200 13))], [(4, (mkRat 1400 13))], [(2, (mkRat 1600 13))], [(10, (mkRat 2000 13))], [(14, (mkRat 1600 13))], [(0, (mkRat 3000 13))], [(8, (mkRat 1800 13))], [(13, (mkRat 2000 13))], [(6, (mkRat 2000 13))]]
/-- At leaf 42 of the 9-atom cover, part 14, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(1, (mkRat 1200 13))], [(4, (mkRat 1400 13))], [(2, (mkRat 1600 13))], [(10, (mkRat 2000 13))], [(14, (mkRat 1600 13))], [(0, (mkRat 3000 13))], [(8, (mkRat 1800 13))], [(7, (mkRat 4000 13))], [(6, (mkRat 2000 13))]]
/-- At leaf 43 of the 9-atom cover, part 14, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, (mkRat 1200 13))], [(4, (mkRat 1400 13))], [(2, (mkRat 1600 13))], [(13, (mkRat 10 13))], [(7, (mkRat 3200 13))], [(11, (mkRat 1600 13))], [(6, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(0, 200)]]
/-- At leaf 44 of the 9-atom cover, part 14, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(9, (mkRat 1200 13))], [(4, (mkRat 1400 13))], [(12, (mkRat 8 13))], [(7, (mkRat 3200 13))], [(3, (mkRat 1600 13))], [(6, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(14, (mkRat 14 13))], [(0, (mkRat 3800 13))]]
/-- At leaf 45 of the 9-atom cover, part 14, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(9, (mkRat 1200 13))], [(4, (mkRat 1400 13))], [(12, (mkRat 8 13))], [(7, (mkRat 3200 13))], [(10, (mkRat 1600 13))], [(6, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(14, 1)], [(13, (mkRat 19 13))]]
/-- At leaf 46 of the 9-atom cover, part 14, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(9, (mkRat 1200 13))], [(5, (mkRat 1400 13))], [(12, 1)], [(7, (mkRat 3200 13))], [(3, (mkRat 1600 13))], [(6, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(13, (mkRat 2800 13))], [(0, (mkRat 3800 13))]]
/-- At leaf 47 of the 9-atom cover, part 14, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(9, (mkRat 1200 13))], [(5, (mkRat 1400 13))], [(12, 1)], [(7, (mkRat 3200 13))], [(14, (mkRat 16 13))], [(6, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(13, 200)], [(2, (mkRat 3800 13))]]
/-- At leaf 48 of the 9-atom cover, part 14, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(9, (mkRat 1200 13))], [(5, (mkRat 1400 13))], [(10, 200)], [(7, (mkRat 3200 13))], [(6, (mkRat 1600 13))], [(8, (mkRat 1400 13))], [(14, (mkRat 36 13))], [(3, 200)], [(2, (mkRat 3800 13))]]
/-- At leaf 49 of the 9-atom cover, part 14, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(3, 200)], [(11, (mkRat 800 3))], [(2, 300)], [(8, (mkRat 800 3))], [(4, 300)], [(14, 2)], [(15, 3)], [(16, (mkRat 11 6))], [(0, (mkRat 1700 3))]]
/-- At leaf 50 of the 9-atom cover, part 14, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(3, 200)], [(11, (mkRat 800 3))], [(2, 300)], [(8, (mkRat 800 3))], [(4, 300)], [(14, 2)], [(10, 300)], [(12, (mkRat 1700 3))], [(16, (mkRat 5 2))]]
/-- At leaf 51 of the 9-atom cover, part 14, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(3, 200)], [(11, (mkRat 800 3))], [(2, 300)], [(8, (mkRat 800 3))], [(4, 300)], [(16, 2)], [(10, (mkRat 1100 3))], [(15, (mkRat 14 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 52 of the 9-atom cover, part 14, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(3, 200)], [(1, (mkRat 800 3))], [(2, 300)], [(8, (mkRat 800 3))], [(4, 300)], [(10, (mkRat 1100 3))], [(16, (mkRat 5 3))], [(14, (mkRat 7 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 53 of the 9-atom cover, part 14, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(3, 200)], [(11, (mkRat 800 3))], [(2, 300)], [(8, (mkRat 800 3))], [(13, (mkRat 3 2))], [(15, (mkRat 3 2))], [(16, (mkRat 1100 3))], [(5, (mkRat 1700 3))], [(14, 2)]]
/-- At leaf 54 of the 9-atom cover, part 14, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(3, 200)], [(11, (mkRat 800 3))], [(2, 300)], [(8, (mkRat 800 3))], [(13, (mkRat 3 2))], [(10, 300)], [(12, (mkRat 1700 3))], [(14, 2)], [(16, 500)]]
/-- At leaf 55 of the 9-atom cover, part 14, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(3, 200)], [(1, (mkRat 800 3))], [(2, 300)], [(8, (mkRat 800 3))], [(13, (mkRat 3 2))], [(10, (mkRat 1100 3))], [(15, (mkRat 5 3))], [(5, (mkRat 1700 3))], [(14, 2)]]
/-- At leaf 56 of the 9-atom cover, part 14, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(3, 200)], [(11, (mkRat 800 3))], [(2, 300)], [(16, (mkRat 800 3))], [(15, (mkRat 3 2))], [(14, (mkRat 1100 3))], [(5, (mkRat 1700 3))], [(13, (mkRat 11 6))], [(4, 400)]]
/-- At leaf 57 of the 9-atom cover, part 14, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(9, 200)], [(11, (mkRat 800 3))], [(2, 300)], [(15, (mkRat 3 2))], [(14, (mkRat 1100 3))], [(16, 300)], [(5, (mkRat 1700 3))], [(8, (mkRat 1100 3))], [(4, 400)]]
/-- At leaf 58 of the 9-atom cover, part 14, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(3, 200)], [(1, (mkRat 800 3))], [(2, 300)], [(16, (mkRat 800 3))], [(10, (mkRat 1100 3))], [(15, (mkRat 5 3))], [(5, (mkRat 1700 3))], [(13, (mkRat 11 6))], [(4, 400)]]
/-- At leaf 59 of the 9-atom cover, part 14, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(9, 200)], [(1, (mkRat 800 3))], [(2, 300)], [(10, (mkRat 1100 3))], [(15, (mkRat 5 3))], [(16, 300)], [(5, (mkRat 1700 3))], [(8, (mkRat 1100 3))], [(4, 400)]]
/-- At leaf 60 of the 9-atom cover, part 14, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(3, 200)], [(11, (mkRat 800 3))], [(2, 300)], [(15, (mkRat 800 3))], [(10, 300)], [(14, 300)], [(5, (mkRat 1700 3))], [(16, (mkRat 11 6))], [(4, 400)]]
/-- At leaf 61 of the 9-atom cover, part 14, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(3, 200)], [(11, (mkRat 800 3))], [(2, 300)], [(15, (mkRat 800 3))], [(10, 300)], [(13, (mkRat 3 2))], [(12, (mkRat 1700 3)), (13, (mkRat 17 6))], [(4, 400)], [(16, (mkRat 5 2))]]
/-- At leaf 62 of the 9-atom cover, part 14, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(9, 200)], [(11, (mkRat 800 3))], [(2, 300)], [(10, 300)], [(14, 300)], [(15, 300)], [(5, (mkRat 1700 3))], [(16, (mkRat 11 6))], [(4, 400)]]
/-- At leaf 63 of the 9-atom cover, part 14, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(9, 200)], [(11, (mkRat 800 3))], [(2, 300)], [(10, 300)], [(8, 300)], [(15, 300)], [(8, (mkRat 1700 3)), (12, (mkRat 1700 3))], [(4, 400)], [(16, (mkRat 5 2))]]
/-- At leaf 64 of the 9-atom cover, part 14, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(3, 200)], [(11, (mkRat 800 3))], [(2, 300)], [(13, (mkRat 4 3))], [(4, 300)], [(5, 400)], [(6, 300)], [(15, (mkRat 5 2))], [(0, 300)]]
/-- At leaf 65 of the 9-atom cover, part 14, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(3, 200)], [(11, (mkRat 800 3))], [(2, 300)], [(13, (mkRat 4 3))], [(4, 300)], [(16, 2)], [(10, 300)], [(12, 300)], [(15, (mkRat 5 2))]]
/-- At leaf 66 of the 9-atom cover, part 14, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(3, 200)], [(11, (mkRat 800 3))], [(2, 300)], [(13, (mkRat 4 3))], [(14, (mkRat 3 2))], [(10, 300)], [(12, 300)], [(16, 2)], [(5, 500)]]
/-- At leaf 67 of the 9-atom cover, part 14, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(3, 200)], [(11, (mkRat 800 3))], [(2, 300)], [(15, (mkRat 800 3))], [(10, 300)], [(5, 300), (12, 300)], [(5, (mkRat 1700 3))], [(16, (mkRat 11 6))], [(4, 400)]]
/-- At leaf 68 of the 9-atom cover, part 14, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(3, 200)], [(11, (mkRat 800 3))], [(2, 300)], [(15, (mkRat 800 3))], [(10, 300)], [(12, 300), (14, (mkRat 3 2))], [(14, (mkRat 17 6))], [(4, 400)], [(16, (mkRat 5 2))]]
/-- At leaf 69 of the 9-atom cover, part 14, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(9, 200)], [(11, (mkRat 800 3))], [(2, 300)], [(10, 300)], [(5, 300), (12, 300)], [(15, 300)], [(5, (mkRat 1700 3))], [(16, (mkRat 11 6))], [(4, 400)]]
/-- At leaf 70 of the 9-atom cover, part 14, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(9, 200)], [(11, (mkRat 800 3))], [(2, 300)], [(10, 300)], [(8, 300)], [(15, 300)], [(13, (mkRat 17 6))], [(4, 400)], [(16, (mkRat 5 2))]]
/-- At leaf 71 of the 9-atom cover, part 14, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(3, 200)], [(11, (mkRat 800 3))], [(7, 300)], [(4, 300)], [(15, 400)], [(6, 300)], [(14, (mkRat 8 3))], [(8, 300)], [(16, (mkRat 2200 3))]]
/-- At leaf 72 of the 9-atom cover, part 14, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(3, 200)], [(11, (mkRat 800 3))], [(7, 300)], [(4, 300)], [(5, 400)], [(6, 300)], [(13, (mkRat 8 3))], [(16, 500)], [(0, 300)]]
/-- At leaf 73 of the 9-atom cover, part 14, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(3, 200)], [(11, (mkRat 800 3))], [(7, 300)], [(16, 300)], [(6, 300)], [(14, (mkRat 8 3))], [(8, 300)], [(5, (mkRat 2200 3))], [(15, (mkRat 1900 3))]]
/-- At leaf 74 of the 9-atom cover, part 14, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(9, 200)], [(11, (mkRat 800 3))], [(7, 300)], [(6, 300)], [(14, (mkRat 8 3))], [(8, 300)], [(5, (mkRat 2200 3))], [(4, (mkRat 1900 3))], [(16, (mkRat 1600 3))]]
/-- At leaf 75 of the 9-atom cover, part 14, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(3, 200)], [(11, (mkRat 800 3))], [(7, 300)], [(4, 300)], [(16, 400)], [(10, 300)], [(8, 300)], [(13, (mkRat 11 3))], [(14, (mkRat 5 2))]]
/-- At leaf 76 of the 9-atom cover, part 14, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(3, 200)], [(11, (mkRat 800 3))], [(7, 300)], [(15, 300)], [(10, 300)], [(8, 300)], [(16, 400)], [(13, (mkRat 11 3))], [(17, (mkRat 5 2))]]
/-- At leaf 77 of the 9-atom cover, part 14, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf77 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(3, 200)], [(11, (mkRat 800 3))], [(7, 300)], [(15, 300)], [(10, 300)], [(8, 300)], [(14, 2)], [(5, (mkRat 2200 3))], [(17, (mkRat 19 6))]]
/-- At leaf 78 of the 9-atom cover, part 14, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf78 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(9, 200)], [(11, (mkRat 800 3))], [(7, 300)], [(10, 300)], [(8, 300)], [(15, 300)], [(4, 400)], [(13, (mkRat 11 3))], [(16, (mkRat 5 2))]]
/-- At leaf 79 of the 9-atom cover, part 14, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf79 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(9, 200)], [(11, (mkRat 800 3))], [(7, 300)], [(10, 300)], [(8, 300)], [(15, 300)], [(17, 2)], [(5, (mkRat 2200 3))], [(16, (mkRat 19 6))]]
/-- At leaf 80 of the 9-atom cover, part 14, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf80 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(9, 200)], [(11, (mkRat 800 3))], [(7, 300)], [(10, 300)], [(8, 300)], [(14, (mkRat 3 2))], [(5, (mkRat 2200 3))], [(4, (mkRat 1900 3))], [(17, (mkRat 8 3))]]
/-- At leaf 81 of the 9-atom cover, part 14, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf81 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, 70)], [(3, 60)], [(12, 70)], [(10, 70)], [(7, 100)], [(11, (mkRat 7 20))], [(8, 60)], [(14, 120)], [(0, 230)]]
/-- At leaf 82 of the 9-atom cover, part 14, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf82 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, 70)], [(3, 60)], [(12, 70)], [(10, 70)], [(7, 100)], [(6, 70)], [(8, 60)], [(14, 65)], [(13, 115)]]
/-- At leaf 83 of the 9-atom cover, part 14, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf83 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, 70)], [(3, 60)], [(2, 70)], [(10, 70)], [(7, 100)], [(6, 70)], [(14, 60)], [(13, 80)], [(0, 130)]]
/-- At leaf 84 of the 9-atom cover, part 14, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf84 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, 70)], [(3, 60)], [(2, 70)], [(10, 70)], [(7, 100)], [(1, 70)], [(8, 80)], [(14, 90)], [(0, 130)]]
/-- At leaf 85 of the 9-atom cover, part 14, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf85 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(9, 70)], [(5, 60)], [(10, 70)], [(7, 100)], [(6, 110)], [(8, 60)], [(11, (mkRat 13 40))], [(13, (mkRat 21 40))], [(2, 115)]]
/-- At leaf 86 of the 9-atom cover, part 14, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf86 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(9, 70)], [(5, 60)], [(10, 70)], [(7, 100)], [(12, 110)], [(11, (mkRat 7 20))], [(8, 60)], [(14, 120)], [(0, 230)]]
/-- At leaf 87 of the 9-atom cover, part 14, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf87 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(9, 70)], [(5, 60)], [(10, 70)], [(7, 100)], [(12, 110)], [(13, (mkRat 7 20))], [(8, 60)], [(14, 65)], [(2, 115)]]
/-- At leaf 88 of the 9-atom cover, part 14, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf88 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(9, 70)], [(5, 60)], [(10, 70)], [(12, (mkRat 1 2))], [(6, 110)], [(8, 60)], [(13, (mkRat 7 10))], [(14, 150)], [(0, 230)]]
/-- At leaf 89 of the 9-atom cover, part 14, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf89 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(9, 70)], [(5, 60)], [(10, 70)], [(12, (mkRat 1 2))], [(6, 110)], [(8, 60)], [(11, (mkRat 7 10))], [(14, 105)], [(2, 115)]]
/-- At leaf 90 of the 9-atom cover, part 14, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf90 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, 70)], [(3, 60)], [(14, 70)], [(10, 70)], [(12, (mkRat 1 2))], [(8, 60)], [(6, 120)], [(11, (mkRat 3 4))], [(0, 230)]]
/-- At leaf 91 of the 9-atom cover, part 14, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf91 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(9, 70)], [(5, 60)], [(10, 70)], [(12, (mkRat 1 2))], [(14, 110)], [(8, 60)], [(13, (mkRat 3 5))], [(11, (mkRat 3 4))], [(0, 230)]]
/-- At leaf 92 of the 9-atom cover, part 14, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf92 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(4, 70)], [(5, 60)], [(10, 70)], [(6, 110)], [(8, 60)], [(12, (mkRat 11 20))], [(15, 140)], [(14, 150)], [(0, 230)]]
/-- At leaf 93 of the 9-atom cover, part 14, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf93 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(4, 70)], [(5, 60)], [(10, 70)], [(6, 110)], [(8, 60)], [(13, (mkRat 11 20))], [(15, 120)], [(7, 150)], [(0, 230)]]
/-- At leaf 94 of the 9-atom cover, part 14, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf94 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(4, 70)], [(5, 60)], [(10, 70)], [(6, 110)], [(8, 60)], [(12, (mkRat 11 20))], [(7, 140)], [(14, 105)], [(2, 115)]]
/-- At leaf 95 of the 9-atom cover, part 14, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf95 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(4, 70)], [(3, 60)], [(14, 70)], [(10, 70)], [(8, 60)], [(6, 120)], [(12, (mkRat 3 5))], [(7, 150)], [(0, 230)]]
/-- At leaf 96 of the 9-atom cover, part 14, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf96 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(4, 70)], [(5, 60)], [(10, 70)], [(14, 110)], [(8, 60)], [(13, (mkRat 3 5))], [(12, (mkRat 3 5))], [(7, 150)], [(0, 230)]]
/-- At leaf 97 of the 9-atom cover, part 14, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf97 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(5, (mkRat 1100 3))], [(4, (mkRat 1000 3))], [(3, (mkRat 800 3))], [(11, (mkRat 3 2))], [(8, 300)], [(7, 200)], [(6, 400)], [(1, (mkRat 700 3))], [(0, 300)]]
/-- At leaf 98 of the 9-atom cover, part 14, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf98 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(5, (mkRat 1100 3))], [(4, (mkRat 1000 3))], [(10, (mkRat 800 3))], [(8, 300)], [(7, 200)], [(6, 400)], [(11, 1)], [(2, (mkRat 700 3))], [(0, 300)]]
/-- At leaf 99 of the 9-atom cover, part 14, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf99 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(5, (mkRat 1100 3))], [(11, (mkRat 1000 3))], [(8, 300)], [(7, 200)], [(6, 400)], [(10, (mkRat 800 3))], [(3, 200)], [(2, (mkRat 700 3))], [(0, 300)]]
/-- At leaf 100 of the 9-atom cover, part 14, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf100 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 1100 3))], [(8, 300)], [(7, 200)], [(6, 400)], [(11, 300)], [(4, (mkRat 800 3))], [(3, 200)], [(2, (mkRat 700 3))], [(0, 300)]]
/-- At leaf 101 of the 9-atom cover, part 14, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf101 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(6, 60)], [(9, 70)], [(2, 140)], [(10, 110)], [(12, 100)], [(13, 110)], [(11, 150)], [(0, 160)], [(5, 70)]]
/-- At leaf 102 of the 9-atom cover, part 14, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf102 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(6, 60)], [(9, 70)], [(2, 140)], [(10, 110)], [(4, 100)], [(13, 140)], [(7, 150)], [(0, 160)], [(5, 70)]]
/-- At leaf 103 of the 9-atom cover, part 14, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf103 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(6, 60)], [(9, 70)], [(2, 140)], [(13, 110)], [(12, 120)], [(4, 110)], [(11, 150)], [(0, 160)], [(5, 70)]]
/-- At leaf 104 of the 9-atom cover, part 14, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf104 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(8, 60)], [(13, 70)], [(9, 70)], [(2, 140)], [(10, 120)], [(4, 110)], [(11, 150)], [(0, 160)], [(5, 70)]]
/-- At leaf 105 of the 9-atom cover, part 14, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf105 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(6, 60)], [(9, 70)], [(2, 140)], [(10, 110)], [(13, 100)], [(7, 110)], [(11, 120)], [(3, 160)], [(5, 70)]]
/-- At leaf 106 of the 9-atom cover, part 14, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf106 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(6, 60)], [(9, 70)], [(2, 140)], [(12, 110)], [(13, 120)], [(14, 110)], [(11, 120)], [(3, 160)], [(5, 70)]]
/-- At leaf 107 of the 9-atom cover, part 14, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf107 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(6, 60)], [(9, 70)], [(2, 140)], [(12, 110)], [(7, 120)], [(4, 120)], [(3, 160)], [(5, 70)], [(14, 130)]]
/-- At leaf 108 of the 9-atom cover, part 14, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf108 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(8, 60)], [(12, 70)], [(9, 70)], [(2, 140)], [(10, 120)], [(13, 110)], [(11, 120)], [(3, 160)], [(5, 70)]]
/-- At leaf 109 of the 9-atom cover, part 14, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf109 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(8, 60)], [(12, 70)], [(9, 70)], [(2, 140)], [(14, 120)], [(4, 120)], [(3, 160)], [(5, 70)], [(13, 130)]]
/-- At leaf 110 of the 9-atom cover, part 14, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf110 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(8, 60)], [(7, 70)], [(9, 70)], [(2, 140)], [(14, 80)], [(4, 120)], [(3, 160)], [(5, 70)], [(10, 130)]]
/-- At leaf 111 of the 9-atom cover, part 14, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf111 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(6, 60)], [(9, 70)], [(1, 140)], [(11, 100)], [(7, 110)], [(12, 120)], [(13, 160)], [(5, 70)], [(10, 170)]]
/-- At leaf 112 of the 9-atom cover, part 14, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf112 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(6, 60)], [(9, 70)], [(1, 140)], [(11, 100)], [(7, 110)], [(0, 120)], [(5, 70)], [(13, 130)], [(3, 170)]]
/-- At leaf 113 of the 9-atom cover, part 14, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf113 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(6, 60)], [(9, 70)], [(1, 140)], [(11, 100)], [(13, 110)], [(12, 150)], [(0, 160)], [(5, 70)], [(10, 170)]]
/-- At leaf 114 of the 9-atom cover, part 14, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf114 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(6, 60)], [(9, 70)], [(1, 140)], [(4, 100)], [(13, 140)], [(7, 150)], [(0, 160)], [(5, 70)], [(10, 170)]]
/-- At leaf 115 of the 9-atom cover, part 14, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf115 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(8, 60)], [(11, 70)], [(9, 70)], [(1, 140)], [(14, 110)], [(13, 120)], [(12, 160)], [(5, 70)], [(10, 170)]]
/-- At leaf 116 of the 9-atom cover, part 14, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf116 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(8, 60)], [(7, 70)], [(9, 70)], [(1, 140)], [(14, 80)], [(4, 120)], [(12, 160)], [(5, 70)], [(10, 170)]]

end LeanGoldbach.CubeRootNinePolytopePart14
