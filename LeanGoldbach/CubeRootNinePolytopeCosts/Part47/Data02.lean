/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part47.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart47

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex11 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow33, coordinateRow5, coordinateRow24, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow38, coordinateRow41, coordinateRow40, ![0, 0, 0, 190, 190, 0, 0, 0, -190], coordinateRow26], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex12 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow33, coordinateRow42, coordinateRow5, coordinateRow43],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow44, coordinateRow38, coordinateRow45, ![(mkRat (-2227) 20), (mkRat (-5627) 20), (mkRat 1173 20), (mkRat (-5627) 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat 1173 20)], coordinateRow14, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex13 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow33, coordinateRow5, coordinateRow43, coordinateRow24],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow44, coordinateRow38, coordinateRow41, coordinateRow40, coordinateRow46, coordinateRow47], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex14 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow43, coordinateRow6, coordinateRow18],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow44, coordinateRow13, coordinateRow14, coordinateRow46, coordinateRow19, coordinateRow48], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex15 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow43, coordinateRow6, coordinateRow24],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow44, coordinateRow13, coordinateRow23, coordinateRow46, coordinateRow25, coordinateRow49], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex16 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow33, coordinateRow43, coordinateRow6, coordinateRow24],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow44, coordinateRow34, coordinateRow35, coordinateRow46, coordinateRow37, coordinateRow50], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex17 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow33, coordinateRow42, coordinateRow5, coordinateRow51],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow52, coordinateRow38, coordinateRow45, ![(mkRat (-2227) 20), (mkRat (-5627) 20), (mkRat 1173 20), (mkRat (-2227) 20), (mkRat 4573 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat (-2227) 20)], coordinateRow14, coordinateRow53], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex18 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow33, coordinateRow5, coordinateRow27, coordinateRow51],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow52, coordinateRow38, coordinateRow39, coordinateRow14, coordinateRow20, coordinateRow54], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex19 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow27, coordinateRow28, coordinateRow51],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow52, coordinateRow29, coordinateRow14, coordinateRow55, coordinateRow56, coordinateRow54], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex20 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow33, coordinateRow57, coordinateRow42, coordinateRow5, coordinateRow43],
       ![coordinateRow9, coordinateRow10, coordinateRow58, coordinateRow38, coordinateRow45, ![(mkRat (-393) 4), (mkRat (-393) 4), (mkRat (-393) 4), (mkRat (-393) 4), (mkRat 807 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4), (mkRat (-393) 4)], ![0, -170, 170, -170, -170, 0, 0, 0, 170], coordinateRow14, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex21 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow33, coordinateRow57, coordinateRow5, coordinateRow59, coordinateRow43],
       ![coordinateRow9, coordinateRow10, coordinateRow58, coordinateRow38, coordinateRow45, coordinateRow54, coordinateRow14, ![0, 70, -70, 70, 70, 0, 0, 0, -70], coordinateRow60], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex22 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow33, coordinateRow5, coordinateRow59, coordinateRow43, coordinateRow24],
       ![coordinateRow9, coordinateRow10, coordinateRow58, coordinateRow38, coordinateRow41, coordinateRow40, coordinateRow61, coordinateRow60, coordinateRow47], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex23 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow59, coordinateRow43, coordinateRow6, coordinateRow18],
       ![coordinateRow9, coordinateRow10, coordinateRow58, coordinateRow13, coordinateRow14, coordinateRow61, coordinateRow60, coordinateRow19, coordinateRow48], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex24 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow59, coordinateRow43, coordinateRow6, coordinateRow24],
       ![coordinateRow9, coordinateRow10, coordinateRow58, coordinateRow13, coordinateRow23, coordinateRow61, coordinateRow60, coordinateRow25, coordinateRow49], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex25 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow33, coordinateRow59, coordinateRow43, coordinateRow6, coordinateRow24],
       ![coordinateRow9, coordinateRow10, coordinateRow58, coordinateRow34, coordinateRow35, coordinateRow61, coordinateRow60, coordinateRow37, coordinateRow50], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex26 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow33, coordinateRow57, coordinateRow42, coordinateRow5, coordinateRow51],
       ![coordinateRow9, coordinateRow10, coordinateRow62, coordinateRow38, coordinateRow45, ![(mkRat (-393) 4), (mkRat (-393) 4), (mkRat (-393) 4), (mkRat (-993) 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4)], ![0, -170, 170, 170, 170, 0, 0, 0, -170], coordinateRow14, coordinateRow53], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex27 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow33, coordinateRow57, coordinateRow5, coordinateRow63, coordinateRow51],
       ![coordinateRow9, coordinateRow10, coordinateRow62, coordinateRow38, coordinateRow45, ![(mkRat (-393) 4), (mkRat (-993) 4), (mkRat 207 4), (mkRat (-393) 4), (mkRat 807 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4), (mkRat (-393) 4)], coordinateRow14, ![0, 130, -130, -130, -130, 0, 0, 0, 130], coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex28 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow33, coordinateRow5, coordinateRow27, coordinateRow63, coordinateRow51],
       ![coordinateRow9, coordinateRow10, coordinateRow62, coordinateRow38, coordinateRow39, coordinateRow14, coordinateRow20, coordinateRow65, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex29 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow27, coordinateRow28, coordinateRow63, coordinateRow51],
       ![coordinateRow9, coordinateRow10, coordinateRow62, coordinateRow29, coordinateRow14, coordinateRow55, coordinateRow56, coordinateRow65, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex30 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow66, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow67, coordinateRow10, coordinateRow68, coordinateRow11, coordinateRow12, coordinateRow14, coordinateRow15, coordinateRow16, ![(mkRat 1441 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat 3641 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex31 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow66, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow6, coordinateRow8, coordinateRow18],
       ![coordinateRow67, coordinateRow10, coordinateRow68, coordinateRow11, coordinateRow12, coordinateRow14, coordinateRow19, ![(mkRat (-2959) 20), (mkRat 3641 20), (mkRat (-759) 20), (mkRat (-2959) 20), (mkRat (-2959) 20), (mkRat 3641 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat 1441 20)], coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex32 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow66, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow22],
       ![coordinateRow67, coordinateRow10, coordinateRow68, coordinateRow11, coordinateRow12, coordinateRow69, coordinateRow15, ![(mkRat (-483) 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat (-1183) 10), (mkRat (-1183) 10), (mkRat 2317 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat 217 10)], coordinateRow70], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex33 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow66, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow6, coordinateRow24, coordinateRow22],
       ![coordinateRow67, coordinateRow10, coordinateRow68, coordinateRow11, coordinateRow12, coordinateRow69, coordinateRow71, ![(mkRat 1311 10), (mkRat (-2489) 10), (mkRat 1311 10), (mkRat 3211 10), (mkRat 3211 10), (mkRat (-6289) 10), (mkRat 1311 10), (mkRat 1311 10), (mkRat (-589) 10)], ![(mkRat (-4573) 20), (mkRat 5627 20), (mkRat (-1173) 20), (mkRat (-4573) 20), (mkRat (-4573) 20), (mkRat 5627 20), (mkRat (-1173) 20), (mkRat (-1173) 20), (mkRat 2227 20)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex34 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow66, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow43, coordinateRow6, coordinateRow18],
       ![coordinateRow67, coordinateRow10, coordinateRow68, coordinateRow11, coordinateRow72, coordinateRow14, coordinateRow73, coordinateRow19, coordinateRow74], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex35 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow66, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow43, coordinateRow6, coordinateRow24],
       ![coordinateRow67, coordinateRow10, coordinateRow68, coordinateRow11, coordinateRow72, coordinateRow69, coordinateRow73, coordinateRow71, coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex36 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow66, coordinateRow2, coordinateRow5, coordinateRow59, coordinateRow43, coordinateRow6, coordinateRow18],
       ![coordinateRow67, coordinateRow10, coordinateRow68, coordinateRow76, coordinateRow14, coordinateRow77, coordinateRow60, coordinateRow19, coordinateRow74], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex37 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow66, coordinateRow2, coordinateRow5, coordinateRow59, coordinateRow43, coordinateRow6, coordinateRow24],
       ![coordinateRow67, coordinateRow10, coordinateRow68, coordinateRow76, coordinateRow69, coordinateRow77, coordinateRow60, coordinateRow71, coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex38 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow66, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow78, coordinateRow79, coordinateRow22],
       ![coordinateRow67, coordinateRow10, coordinateRow80, coordinateRow11, coordinateRow12, coordinateRow69, ![0, 0, 0, 150, 150, 0, 0, 0, -150], ![(mkRat 897 20), (mkRat (-1703) 20), (mkRat 897 20), (mkRat (-1703) 20), (mkRat (-1703) 20), (mkRat (-4303) 20), (mkRat 897 20), (mkRat 897 20), (mkRat 3497 20)], coordinateRow81], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex39 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow66, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow78, coordinateRow24, coordinateRow22],
       ![coordinateRow67, coordinateRow10, coordinateRow80, coordinateRow11, coordinateRow12, coordinateRow69, coordinateRow82, coordinateRow83, ![(mkRat (-2227) 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat (-2227) 20), (mkRat (-2227) 20), (mkRat (-5627) 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat 4573 20)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex40 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow66, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow43, coordinateRow78, coordinateRow24],
       ![coordinateRow67, coordinateRow10, coordinateRow80, coordinateRow11, ![(mkRat (-917) 20), (mkRat (-917) 20), (mkRat 1883 20), (mkRat (-917) 20), (mkRat (-917) 20), (mkRat (-2317) 20), (mkRat 483 20), (mkRat 483 20), (mkRat 1883 20)], coordinateRow69, ![(mkRat 1179 20), (mkRat (-621) 20), (mkRat (-621) 20), (mkRat 1179 20), (mkRat 1179 20), (mkRat 2979 20), (mkRat (-621) 20), (mkRat (-621) 20), (mkRat (-2421) 20)], coordinateRow82, coordinateRow84], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex41 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow66, coordinateRow2, coordinateRow5, coordinateRow59, coordinateRow43, coordinateRow78, coordinateRow24],
       ![coordinateRow67, coordinateRow10, coordinateRow80, ![(mkRat (-131) 4), (mkRat (-131) 4), (mkRat 269 4), (mkRat (-331) 4), (mkRat 69 4), (mkRat (-331) 4), (mkRat 69 4), (mkRat 69 4), (mkRat 269 4)], coordinateRow69, ![(mkRat 917 20), (mkRat 917 20), (mkRat (-1883) 20), (mkRat 917 20), (mkRat 917 20), (mkRat 2317 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-1883) 20)], coordinateRow60, coordinateRow82, coordinateRow84], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex42 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow66, coordinateRow5, coordinateRow59, coordinateRow43, coordinateRow85, coordinateRow6, coordinateRow24],
       ![coordinateRow67, coordinateRow10, coordinateRow58, coordinateRow69, coordinateRow86, coordinateRow60, coordinateRow87, coordinateRow71, coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex43 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow66, coordinateRow5, coordinateRow59, coordinateRow43, coordinateRow85, coordinateRow78, coordinateRow24],
       ![coordinateRow67, coordinateRow10, coordinateRow58, coordinateRow69, coordinateRow86, coordinateRow60, ![(mkRat 917 20), (mkRat 917 20), (mkRat (-1883) 20), (mkRat 2317 20), (mkRat (-483) 20), (mkRat 2317 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-1883) 20)], coordinateRow82, coordinateRow84], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex44 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow66, coordinateRow5, coordinateRow59, coordinateRow43, coordinateRow85, coordinateRow6, coordinateRow18],
       ![coordinateRow67, coordinateRow10, coordinateRow58, coordinateRow14, coordinateRow86, coordinateRow60, coordinateRow87, coordinateRow19, coordinateRow74], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex45 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow66, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow7, coordinateRow27, coordinateRow28],
       ![coordinateRow88, coordinateRow10, coordinateRow89, coordinateRow11, coordinateRow12, coordinateRow14, ![(mkRat (-1883) 20), (mkRat 2317 20), (mkRat (-483) 20), (mkRat 2317 20), (mkRat 2317 20), (mkRat 2317 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-3283) 20)], ![(mkRat (-1441) 40), (mkRat 759 40), (mkRat 759 40), (mkRat (-3641) 40), (mkRat (-3641) 40), (mkRat (-3641) 40), (mkRat 759 40), (mkRat 759 40), (mkRat 5159 40)], ![(mkRat 2489 40), (mkRat (-1311) 40), (mkRat (-1311) 40), (mkRat (-1311) 40), (mkRat (-1311) 40), (mkRat 6289 40), (mkRat (-1311) 40), (mkRat (-1311) 40), (mkRat (-1311) 40)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex46 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow66, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow7, coordinateRow28, coordinateRow8],
       ![coordinateRow88, coordinateRow10, coordinateRow89, coordinateRow11, coordinateRow12, coordinateRow14, coordinateRow30, coordinateRow31, ![(mkRat 1441 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat 3641 20), (mkRat 3641 20), (mkRat 3641 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-5159) 20)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex47 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow66, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow7, coordinateRow27, coordinateRow22],
       ![coordinateRow88, coordinateRow10, coordinateRow89, coordinateRow11, coordinateRow12, coordinateRow69, ![(mkRat (-483) 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat 917 10), (mkRat 917 10), (mkRat 2317 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-1883) 10)], coordinateRow32, coordinateRow70], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex48 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow66, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow27, coordinateRow28, coordinateRow51],
       ![coordinateRow88, coordinateRow10, coordinateRow89, coordinateRow11, ![(mkRat (-1883) 20), (mkRat 917 20), (mkRat 917 20), (mkRat 2317 20), (mkRat 2317 20), (mkRat 2317 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-3283) 20)], coordinateRow14, coordinateRow55, coordinateRow83, ![(mkRat 807 4), (mkRat (-993) 4), (mkRat 207 4), (mkRat (-993) 4), (mkRat (-993) 4), (mkRat (-993) 4), (mkRat 207 4), (mkRat 207 4), (mkRat 1407 4)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex49 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow66, coordinateRow2, coordinateRow5, coordinateRow27, coordinateRow28, coordinateRow63, coordinateRow51],
       ![coordinateRow88, coordinateRow10, coordinateRow89, ![(mkRat (-269) 4), (mkRat 131 4), (mkRat 131 4), (mkRat 131 4), (mkRat 531 4), (mkRat 331 4), (mkRat (-69) 4), (mkRat (-69) 4), (mkRat (-469) 4)], coordinateRow14, coordinateRow55, coordinateRow83, ![(mkRat 3497 20), (mkRat (-1703) 20), (mkRat (-1703) 20), (mkRat (-4303) 20), (mkRat (-4303) 20), (mkRat (-4303) 20), (mkRat 897 20), (mkRat 897 20), (mkRat 6097 20)], coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex50 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow66, coordinateRow90, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow27, coordinateRow51],
       ![coordinateRow88, coordinateRow10, coordinateRow80, coordinateRow91, coordinateRow11, ![(mkRat (-917) 20), (mkRat (-917) 20), (mkRat 1883 20), (mkRat 483 20), (mkRat 483 20), (mkRat (-2317) 20), (mkRat 483 20), (mkRat 483 20), (mkRat 483 20)], coordinateRow14, coordinateRow55, ![(mkRat 393 4), (mkRat (-207) 4), (mkRat (-207) 4), (mkRat (-207) 4), (mkRat (-207) 4), (mkRat 993 4), (mkRat (-207) 4), (mkRat (-207) 4), (mkRat (-207) 4)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex51 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow66, coordinateRow90, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow27, coordinateRow22],
       ![coordinateRow88, coordinateRow10, coordinateRow80, coordinateRow91, coordinateRow11, coordinateRow12, coordinateRow69, ![(mkRat (-759) 20), (mkRat 1441 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat 3641 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20)], coordinateRow70], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex52 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow66, coordinateRow90, coordinateRow2, coordinateRow5, coordinateRow27, coordinateRow63, coordinateRow51],
       ![coordinateRow88, coordinateRow10, coordinateRow80, coordinateRow91, ![(mkRat (-131) 4), (mkRat (-131) 4), (mkRat 269 4), (mkRat (-131) 4), (mkRat 269 4), (mkRat (-331) 4), (mkRat 69 4), (mkRat 69 4), (mkRat 69 4)], coordinateRow14, coordinateRow55, ![(mkRat 1703 20), (mkRat 1703 20), (mkRat (-3497) 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat 4303 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat (-897) 20)], coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex53 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow66, coordinateRow90, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow79, coordinateRow22],
       ![coordinateRow88, coordinateRow10, coordinateRow80, ![0, 0, 0, -70, -70, 0, 0, 0, 70], coordinateRow11, coordinateRow12, coordinateRow69, ![(mkRat 897 20), (mkRat (-1703) 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20), (mkRat (-4303) 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20)], coordinateRow81], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex54 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow66, coordinateRow90, coordinateRow5, coordinateRow27, coordinateRow28, coordinateRow63, coordinateRow51],
       ![coordinateRow88, coordinateRow10, coordinateRow62, ![(mkRat 1883 40), (mkRat (-917) 40), (mkRat (-917) 40), (mkRat (-917) 40), (mkRat (-3717) 40), (mkRat (-2317) 40), (mkRat 483 40), (mkRat 483 40), (mkRat 3283 40)], coordinateRow14, coordinateRow55, ![(mkRat 2489 40), (mkRat 2489 40), (mkRat (-5111) 40), (mkRat 2489 40), (mkRat (-5111) 40), (mkRat 6289 40), (mkRat (-1311) 40), (mkRat (-1311) 40), (mkRat (-1311) 40)], ![0, 0, 0, -130, 130, 0, 0, 0, 0], coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex55 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow112, coordinateRow113, ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 317 2400), (mkRat 317 2400), (mkRat 317 2400), (mkRat 69 320)], coordinateRow114],
       ![coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow121, ![(mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat 552 13), (mkRat (-4248) 13), (mkRat 5352 13), (mkRat 552 13), (mkRat 552 13), (mkRat (-1048) 13)], ![(mkRat 786 13), (mkRat 786 13), (mkRat 786 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat 786 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex56 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow112, coordinateRow113, coordinateRow122, coordinateRow114],
       ![coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, ![(mkRat (-2227) 26), (mkRat (-2227) 26), (mkRat (-2227) 26), (mkRat (-5627) 26), (mkRat (-2227) 26), (mkRat 11373 26), (mkRat 1173 26), (mkRat 1173 26), (mkRat (-2227) 26)], ![(mkRat 131 2), (mkRat 131 2), (mkRat 131 2), (mkRat (-69) 2), (mkRat 531 2), (mkRat (-669) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat 131 2)], coordinateRow123], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex57 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow112, coordinateRow124, coordinateRow122, coordinateRow114],
       ![coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow119, ![(mkRat 1965 26), (mkRat 1965 26), (mkRat (-4035) 26), (mkRat (-1035) 26), (mkRat 1965 26), (mkRat 7965 26), (mkRat (-1035) 26), (mkRat (-1035) 26), (mkRat (-4035) 26)], ![(mkRat 1441 26), (mkRat 1441 26), (mkRat 1441 26), (mkRat 3641 26), (mkRat 1441 26), (mkRat (-7359) 26), (mkRat (-759) 26), (mkRat (-759) 26), (mkRat 1441 26)], coordinateRow125, coordinateRow123], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex58 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow126, coordinateRow124, coordinateRow122, coordinateRow114],
       ![coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow118, ![(mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat 5310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-2690) 13)], ![(mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat 2152 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat (-4248) 13), (mkRat 552 13), (mkRat 552 13), (mkRat 2152 13)], coordinateRow127, coordinateRow125, coordinateRow123], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex59 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow110, coordinateRow128, coordinateRow126, coordinateRow124, coordinateRow122, coordinateRow114],
       ![coordinateRow115, coordinateRow116, coordinateRow117, ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 2648 13), (mkRat (-552) 13), (mkRat (-2152) 13)], ![(mkRat (-786) 13), (mkRat 414 13), (mkRat 414 13), (mkRat 414 13), (mkRat (-786) 13), (mkRat (-3186) 13), (mkRat 414 13), (mkRat 414 13), (mkRat 1614 13)], coordinateRow129, coordinateRow127, coordinateRow125, coordinateRow123], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex60 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow130, coordinateRow128, coordinateRow126, coordinateRow124, coordinateRow122, coordinateRow114],
       ![coordinateRow115, coordinateRow116, ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-2152) 13)], ![(mkRat (-786) 13), (mkRat 414 13), (mkRat 414 13), (mkRat 414 13), (mkRat (-786) 13), (mkRat (-786) 13), (mkRat (-1986) 13), (mkRat 414 13), (mkRat 1614 13)], coordinateRow131, coordinateRow129, coordinateRow127, coordinateRow125, coordinateRow123], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex61 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow107, coordinateRow108, ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 179 800)], coordinateRow130, coordinateRow128, coordinateRow126, coordinateRow124, coordinateRow122, coordinateRow114],
       ![![(mkRat 620 13), (mkRat (-1380) 13), (mkRat (-1380) 13), (mkRat 620 13), (mkRat 620 13), (mkRat 620 13), (mkRat 620 13), (mkRat 620 13), (mkRat (-1380) 13)], coordinateRow116, ![(mkRat (-1048) 13), (mkRat 552 13), (mkRat 552 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat 2152 13)], ![0, 0, 0, 0, 0, 0, (mkRat (-1200) 13), (mkRat 1200 13), 0], coordinateRow131, coordinateRow129, coordinateRow127, coordinateRow125, coordinateRow123], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex62 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow132, coordinateRow133, coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow138, coordinateRow139, coordinateRow140],
       ![coordinateRow141, coordinateRow142, coordinateRow117, coordinateRow116, coordinateRow143, coordinateRow144, coordinateRow125, ![(mkRat 690 13), (mkRat 2690 13), (mkRat 690 13), (mkRat 690 13), (mkRat (-5310) 13), (mkRat 2690 13), (mkRat (-1310) 13), (mkRat 690 13), (mkRat 690 13)], ![(mkRat (-828) 13), (mkRat (-3228) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex63 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow132, coordinateRow133, coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow138, coordinateRow145, coordinateRow140],
       ![coordinateRow141, coordinateRow142, coordinateRow117, coordinateRow116, coordinateRow143, coordinateRow144, ![(mkRat 69 2), (mkRat 269 2), (mkRat 69 2), (mkRat (-331) 2), (mkRat (-131) 2), (mkRat 269 2), (mkRat (-131) 2), (mkRat 69 2), (mkRat 69 2)], ![(mkRat (-1173) 26), (mkRat (-4573) 26), (mkRat (-1173) 26), (mkRat (-1173) 26), (mkRat 9027 26), (mkRat (-4573) 26), (mkRat 2227 26), (mkRat (-1173) 26), (mkRat (-1173) 26)], coordinateRow146], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex64 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow132, coordinateRow133, coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow138, coordinateRow147, coordinateRow139],
       ![coordinateRow141, coordinateRow142, coordinateRow117, coordinateRow116, coordinateRow143, coordinateRow148, coordinateRow125, ![138, 538, 138, 138, -262, -262, -262, 138, 138], coordinateRow149], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex65 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow132, coordinateRow133, coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow150, coordinateRow145, coordinateRow140],
       ![coordinateRow141, coordinateRow142, coordinateRow117, coordinateRow116, coordinateRow143, ![(mkRat 1600 13), (mkRat 1600 13), 0, (mkRat (-1600) 13), (mkRat (-1600) 13), (mkRat 1600 13), (mkRat (-1600) 13), 0, (mkRat 1600 13)], ![(mkRat (-690) 13), (mkRat (-2690) 13), (mkRat (-690) 13), (mkRat 3310 13), (mkRat 1310 13), (mkRat (-2690) 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13)], coordinateRow121, coordinateRow146], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex66 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow132, coordinateRow133, coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow138, coordinateRow147, coordinateRow151],
       ![coordinateRow141, coordinateRow142, coordinateRow117, coordinateRow116, coordinateRow152, coordinateRow148, coordinateRow125, coordinateRow153, ![(mkRat 1380 13), (mkRat 5380 13), (mkRat 1380 13), (mkRat 1380 13), (mkRat 1380 13), (mkRat (-6620) 13), (mkRat (-2620) 13), (mkRat 1380 13), (mkRat 1380 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex67 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow132, coordinateRow133, coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow154, coordinateRow150, coordinateRow145, coordinateRow140],
       ![coordinateRow141, coordinateRow142, coordinateRow117, coordinateRow116, ![(mkRat 2800 13), (mkRat 2800 13), 0, (mkRat (-2800) 13), (mkRat (-2800) 13), 0, 0, 0, (mkRat 2800 13)], ![(mkRat (-3200) 13), (mkRat (-3200) 13), 0, (mkRat 3200 13), (mkRat 3200 13), (mkRat (-3200) 13), (mkRat 3200 13), 0, (mkRat (-3200) 13)], coordinateRow155, coordinateRow121, coordinateRow146], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow132, coordinateRow133, coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow156, coordinateRow138, coordinateRow147, coordinateRow151],
       ![coordinateRow141, coordinateRow142, coordinateRow117, coordinateRow157, coordinateRow152, ![(mkRat (-1054) 13), 442, (mkRat 2346 13), (mkRat (-1054) 13), (mkRat (-1054) 13), (mkRat (-1054) 13), (mkRat (-1054) 13), (mkRat 2346 13), (mkRat (-1054) 13)], coordinateRow125, coordinateRow153, coordinateRow158], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow132, coordinateRow133, coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow156, coordinateRow138, coordinateRow147, coordinateRow159],
       ![coordinateRow141, coordinateRow142, coordinateRow117, coordinateRow157, coordinateRow152, ![(mkRat 1173 13), (mkRat 4573 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat (-5627) 13), (mkRat (-2227) 13), (mkRat 1173 13), (mkRat 1173 13)], coordinateRow125, coordinateRow160, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow132, coordinateRow133, coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow138, coordinateRow147, coordinateRow139, coordinateRow159],
       ![coordinateRow141, coordinateRow142, coordinateRow117, coordinateRow157, coordinateRow143, coordinateRow125, coordinateRow160, coordinateRow149, ![(mkRat (-1426) 13), 598, (mkRat 3174 13), (mkRat (-1426) 13), (mkRat (-1426) 13), (mkRat (-1426) 13), (mkRat (-1426) 13), (mkRat 3174 13), (mkRat (-1426) 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow132, coordinateRow133, coordinateRow134, coordinateRow135, coordinateRow162, coordinateRow156, coordinateRow138, coordinateRow147, coordinateRow151],
       ![coordinateRow141, coordinateRow142, coordinateRow163, coordinateRow157, coordinateRow164, coordinateRow165, coordinateRow125, coordinateRow153, coordinateRow158], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow132, coordinateRow133, coordinateRow134, coordinateRow135, coordinateRow162, coordinateRow156, coordinateRow138, coordinateRow147, coordinateRow159],
       ![coordinateRow141, coordinateRow142, coordinateRow163, coordinateRow157, coordinateRow164, coordinateRow166, coordinateRow125, coordinateRow160, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex73 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow132, coordinateRow133, coordinateRow134, coordinateRow135, coordinateRow162, coordinateRow167, coordinateRow138, coordinateRow147, coordinateRow151],
       ![coordinateRow141, coordinateRow142, coordinateRow163, coordinateRow157, ![(mkRat (-682) 13), 286, (mkRat 1518 13), (mkRat (-682) 13), (mkRat (-682) 13), (mkRat (-682) 13), (mkRat (-682) 13), (mkRat 1518 13), (mkRat (-682) 13)], coordinateRow168, coordinateRow125, coordinateRow153, coordinateRow169], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow132, coordinateRow133, coordinateRow134, coordinateRow135, coordinateRow137, coordinateRow167, coordinateRow138, coordinateRow147, coordinateRow151],
       ![coordinateRow141, coordinateRow142, coordinateRow163, coordinateRow116, coordinateRow148, ![(mkRat 966 13), (mkRat 3766 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat (-4634) 13), (mkRat 966 13), (mkRat 966 13)], coordinateRow125, coordinateRow153, coordinateRow169], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow132, coordinateRow133, coordinateRow135, coordinateRow170, coordinateRow162, coordinateRow156, coordinateRow138, coordinateRow147, coordinateRow151],
       ![coordinateRow141, coordinateRow171, coordinateRow157, coordinateRow172, coordinateRow173, coordinateRow165, coordinateRow125, coordinateRow153, coordinateRow158], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow132, coordinateRow133, coordinateRow135, coordinateRow170, coordinateRow162, coordinateRow156, coordinateRow138, coordinateRow147, coordinateRow159],
       ![coordinateRow141, coordinateRow171, coordinateRow157, coordinateRow172, coordinateRow173, coordinateRow166, coordinateRow125, coordinateRow160, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex77 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow132, coordinateRow133, coordinateRow135, coordinateRow170, coordinateRow162, coordinateRow167, coordinateRow138, coordinateRow147, coordinateRow151],
       ![coordinateRow141, coordinateRow171, coordinateRow157, coordinateRow172, ![(mkRat (-1441) 13), (mkRat 759 13), (mkRat 759 13), (mkRat (-1441) 13), (mkRat (-1441) 13), (mkRat 759 13), (mkRat 759 13), (mkRat 2959 13), (mkRat (-1441) 13)], coordinateRow168, coordinateRow125, coordinateRow153, coordinateRow169], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex78 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow132, coordinateRow133, coordinateRow135, coordinateRow170, coordinateRow174, coordinateRow167, coordinateRow138, coordinateRow147, coordinateRow151],
       ![coordinateRow141, coordinateRow171, coordinateRow157, ![(mkRat (-496) 13), 208, (mkRat 1104 13), (mkRat (-496) 13), (mkRat (-496) 13), (mkRat (-496) 13), (mkRat (-496) 13), (mkRat 1104 13), (mkRat (-496) 13)], ![(mkRat 1441 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-2959) 13), (mkRat 1441 13)], coordinateRow175, coordinateRow125, coordinateRow153, coordinateRow169], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex79 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow132, coordinateRow133, coordinateRow135, coordinateRow137, coordinateRow174, coordinateRow167, coordinateRow138, coordinateRow147, coordinateRow151],
       ![coordinateRow141, coordinateRow171, coordinateRow116, coordinateRow148, ![(mkRat 759 13), (mkRat 2959 13), (mkRat 759 13), (mkRat 759 13), (mkRat 759 13), (mkRat (-1441) 13), (mkRat (-1441) 13), (mkRat (-1441) 13), (mkRat 759 13)], coordinateRow175, coordinateRow125, coordinateRow153, coordinateRow169], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex80 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow132, coordinateRow133, coordinateRow134, ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 179 2000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 69 400)], coordinateRow135, coordinateRow154, coordinateRow150, coordinateRow145, coordinateRow140],
       ![![(mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13)], coordinateRow142, coordinateRow117, ![(mkRat (-2000) 13), (mkRat (-2000) 13), 0, (mkRat 2000 13), (mkRat 2000 13), 0, 0, 0, (mkRat (-2000) 13)], coordinateRow116, coordinateRow118, coordinateRow155, coordinateRow121, coordinateRow146], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex81 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow180, coordinateRow181, coordinateRow182, coordinateRow183, coordinateRow184, coordinateRow185, coordinateRow186, coordinateRow187, coordinateRow188],
       ![coordinateRow189, coordinateRow190, coordinateRow191, coordinateRow192, coordinateRow193, coordinateRow194, coordinateRow195, ![0, 0, 0, (mkRat 400 3), 0, (mkRat 400 3), 0, 0, (mkRat (-400) 3)], ![0, 0, 0, (mkRat (-3200) 27), (mkRat (-3200) 27), 0, 0, 0, (mkRat 3200 27)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex82 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow180, coordinateRow181, coordinateRow182, coordinateRow183, coordinateRow184, coordinateRow185, coordinateRow186, coordinateRow196, coordinateRow188],
       ![coordinateRow189, coordinateRow190, coordinateRow191, coordinateRow192, coordinateRow193, coordinateRow194, ![0, 0, 0, 0, (mkRat 2600 27), (mkRat 2600 27), 0, 0, (mkRat (-2600) 27)], ![0, 0, 0, (mkRat (-2200) 27), 0, (mkRat (-2200) 27), 0, 0, (mkRat 2200 27)], coordinateRow197], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex83 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow180, coordinateRow181, coordinateRow182, coordinateRow183, coordinateRow184, coordinateRow185, ![(mkRat 131 2200), (mkRat 131 2200), (mkRat 131 2200), (mkRat 131 1100), (mkRat 131 1100), (mkRat 131 1100), (mkRat 131 1100), (mkRat 131 1100), (mkRat 497 2200)], coordinateRow186, coordinateRow187],
       ![coordinateRow189, coordinateRow190, coordinateRow191, coordinateRow192, coordinateRow193, ![(mkRat 131 3), (mkRat 131 3), -23, -23, -23, -23, -23, -23, (mkRat 131 3)], ![0, 0, 0, (mkRat 2200 27), (mkRat 2200 27), 0, 0, 0, (mkRat (-2200) 27)], coordinateRow195, ![0, 0, 0, 0, (mkRat (-400) 3), (mkRat 400 3), 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex84 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow180, coordinateRow181, coordinateRow182, coordinateRow183, coordinateRow184, coordinateRow185, ![(mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 101 400)], coordinateRow196, coordinateRow188],
       ![coordinateRow189, ![(mkRat (-184) 9), (mkRat (-184) 9), (mkRat (-184) 9), (mkRat 1048 27), (mkRat 1048 27), (mkRat 1048 27), (mkRat (-184) 9), (mkRat (-184) 9), (mkRat (-184) 9)], coordinateRow191, coordinateRow192, coordinateRow193, coordinateRow194, ![0, 0, 0, 0, (mkRat (-400) 9), (mkRat (-400) 9), 0, 0, (mkRat 400 9)], ![0, 0, 0, (mkRat (-2200) 27), (mkRat 2200 27), 0, 0, 0, 0], coordinateRow197], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex85 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow198, coordinateRow199, coordinateRow200, coordinateRow201, coordinateRow202, coordinateRow203, coordinateRow204, coordinateRow205, coordinateRow206],
       ![coordinateRow207, coordinateRow208, coordinateRow209, coordinateRow210, coordinateRow211, coordinateRow212, ![(mkRat 966 13), (mkRat 966 13), (mkRat (-4634) 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13)], ![(mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat 5627 13), (mkRat (-1173) 13), (mkRat 2227 13), (mkRat 2227 13), (mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat (-1173) 13)], coordinateRow213], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex86 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow198, coordinateRow199, coordinateRow200, coordinateRow201, coordinateRow202, coordinateRow203, coordinateRow204, ![(mkRat 131 3000), (mkRat 131 3000), (mkRat 83 1000), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 600), (mkRat 131 500)], coordinateRow206],
       ![coordinateRow207, coordinateRow208, coordinateRow209, coordinateRow210, coordinateRow211, coordinateRow212, ![0, 0, 0, (mkRat (-2800) 13), (mkRat 2800 13), 0, 0, 0, 0], ![(mkRat 1035 13), (mkRat 1035 13), (mkRat (-4965) 13), (mkRat 1035 13), (mkRat (-1965) 13), (mkRat (-1965) 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13)], ![(mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat 2358 13), (mkRat 2358 13), (mkRat 2358 13), (mkRat 2358 13), (mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat (-1242) 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 87 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex87 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow198, coordinateRow199, coordinateRow200, coordinateRow201, coordinateRow202, coordinateRow203, coordinateRow214, coordinateRow205, coordinateRow206],
       ![coordinateRow207, coordinateRow208, coordinateRow209, coordinateRow210, coordinateRow211, ![69, 69, -331, -131, -131, 69, 69, 69, 69], ![(mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 5296 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13)], coordinateRow121, coordinateRow213], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 88 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex88 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow198, coordinateRow199, coordinateRow200, coordinateRow201, coordinateRow202, coordinateRow215, coordinateRow214, coordinateRow205, coordinateRow206],
       ![coordinateRow207, coordinateRow208, coordinateRow209, coordinateRow210, ![0, 0, (mkRat (-1600) 13), (mkRat (-1600) 13), (mkRat (-1600) 13), 0, 0, 0, (mkRat 1600 13)], ![(mkRat (-759) 13), (mkRat (-759) 13), (mkRat 3641 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13)], coordinateRow216, coordinateRow121, coordinateRow213], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 89 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex89 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow198, coordinateRow199, coordinateRow200, coordinateRow201, coordinateRow215, coordinateRow214, coordinateRow205, ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 297 1400), (mkRat 359 1400)], coordinateRow206],
       ![coordinateRow207, coordinateRow208, ![(mkRat 524 13), (mkRat 524 13), (mkRat (-276) 13), (mkRat (-276) 13), (mkRat (-276) 13), (mkRat (-276) 13), (mkRat (-276) 13), (mkRat (-276) 13), (mkRat 524 13)], coordinateRow210, ![(mkRat (-759) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat 1441 13)], coordinateRow216, coordinateRow121, ![0, 0, (mkRat 1400 13), (mkRat 1400 13), (mkRat 1400 13), 0, 0, 0, (mkRat (-1400) 13)], coordinateRow213], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 90 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex90 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow217, coordinateRow218, coordinateRow219, coordinateRow220, coordinateRow221, coordinateRow222, coordinateRow223, ![(mkRat 39 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 39 500), (mkRat 39 500), (mkRat 39 500), (mkRat 23 200), (mkRat 77 500), (mkRat 153 500)], coordinateRow224],
       ![coordinateRow225, coordinateRow226, coordinateRow227, coordinateRow228, coordinateRow229, coordinateRow230, coordinateRow231, ![(mkRat 345 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat 1345 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat 345 2)], ![-184, (mkRat 1048 3), -184, -184, -184, -184, (mkRat 1048 3), (mkRat 1048 3), -184]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 91 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex91 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow217, coordinateRow218, coordinateRow219, coordinateRow220, coordinateRow221, coordinateRow222, coordinateRow223, coordinateRow224, coordinateRow232],
       ![coordinateRow225, coordinateRow226, coordinateRow227, coordinateRow228, coordinateRow229, coordinateRow230, ![207, -393, -393, 207, 807, 207, -393, -393, 207], coordinateRow233, ![(mkRat (-437) 2), (mkRat 2489 6), (mkRat 2489 6), (mkRat (-5111) 6), (mkRat (-437) 2), (mkRat (-437) 2), (mkRat 2489 6), (mkRat 2489 6), (mkRat (-437) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 92 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex92 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow217, coordinateRow218, coordinateRow219, coordinateRow220, coordinateRow221, coordinateRow222, coordinateRow224, coordinateRow232, coordinateRow234],
       ![coordinateRow225, coordinateRow226, coordinateRow227, coordinateRow228, coordinateRow229, ![0, 0, 0, (mkRat 800 3), (mkRat 800 3), 0, 0, (mkRat (-800) 3), 0], coordinateRow233, coordinateRow235, ![(mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 93 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex93 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow217, coordinateRow218, coordinateRow219, coordinateRow220, coordinateRow221, coordinateRow224, coordinateRow232, coordinateRow236, coordinateRow234],
       ![coordinateRow225, coordinateRow226, coordinateRow227, coordinateRow228, coordinateRow237, coordinateRow233, ![0, 0, 0, 0, (mkRat 3800 3), 0, 0, (mkRat (-1900) 3), 0], ![0, 0, 0, -800, -800, 0, 0, 800, 0], coordinateRow238], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 94 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex94 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow217, coordinateRow218, coordinateRow219, coordinateRow220, coordinateRow221, coordinateRow239, coordinateRow224, coordinateRow236, coordinateRow234],
       ![coordinateRow225, coordinateRow226, ![0, 0, 0, 0, 300, 300, 0, -300, 0], coordinateRow228, coordinateRow237, ![0, 0, 0, 0, (mkRat (-2800) 3), 0, 0, (mkRat 1400 3), 0], coordinateRow233, coordinateRow240, coordinateRow238], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 95 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex95 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow217, coordinateRow218, coordinateRow220, coordinateRow221, ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 47 300), (mkRat 23 75)], coordinateRow239, coordinateRow224, coordinateRow236, coordinateRow234],
       ![![-92, (mkRat 124 3), (mkRat 124 3), (mkRat 124 3), (mkRat 124 3), (mkRat 124 3), -92, -92, (mkRat 124 3)], coordinateRow226, coordinateRow228, coordinateRow237, ![0, 0, 0, 0, -300, -300, 0, 300, 0], ![0, 0, 0, 0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0], coordinateRow233, coordinateRow240, coordinateRow238], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 96 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex96 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow241, coordinateRow242, coordinateRow243, coordinateRow244, coordinateRow245, coordinateRow246, coordinateRow247, coordinateRow248, coordinateRow249],
       ![coordinateRow225, coordinateRow250, coordinateRow227, coordinateRow230, coordinateRow231, coordinateRow251, ![400, 0, 400, 0, 0, 0, -400, 0, 0], coordinateRow252, ![(mkRat (-1300) 3), (mkRat (-1300) 3), 0, 0, 0, 0, (mkRat 1300 3), 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 97 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex97 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow241, coordinateRow242, coordinateRow243, coordinateRow244, coordinateRow245, coordinateRow246, coordinateRow248, coordinateRow253, coordinateRow249],
       ![coordinateRow225, coordinateRow250, coordinateRow227, coordinateRow230, coordinateRow231, ![500, 0, 0, 500, 0, 0, -500, 0, 0], coordinateRow252, ![(mkRat (-1600) 3), 0, (mkRat (-1600) 3), 0, 0, 0, (mkRat 1600 3), 0, 0], coordinateRow254], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 98 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex98 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow241, coordinateRow242, coordinateRow243, coordinateRow244, coordinateRow245, coordinateRow248, coordinateRow255, coordinateRow253, coordinateRow249],
       ![coordinateRow225, coordinateRow250, coordinateRow227, coordinateRow230, ![600, 0, 0, 0, 600, 0, -600, 0, 0], coordinateRow252, ![(mkRat (-1900) 3), 0, 0, (mkRat (-1900) 3), 0, 0, (mkRat 1900 3), 0, 0], coordinateRow233, coordinateRow254], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 99 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex99 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow241, coordinateRow242, coordinateRow243, coordinateRow244, ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 71 600), (mkRat 23 100), (mkRat 23 100)], coordinateRow248, coordinateRow255, coordinateRow253, coordinateRow249],
       ![coordinateRow225, coordinateRow250, coordinateRow227, ![(mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, -92, -92], ![-300, 0, 0, 0, -300, 0, 300, 0, 0], coordinateRow252, coordinateRow235, coordinateRow233, coordinateRow254], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 100 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex100 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow241, coordinateRow242, coordinateRow243, coordinateRow244, coordinateRow245, coordinateRow246, coordinateRow247, coordinateRow248, ![(mkRat 1 24), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 100), (mkRat 23 100)]],
       ![coordinateRow225, ![-115, -115, -115, -115, -115, -115, (mkRat 655 3), (mkRat 655 3), -115], coordinateRow227, coordinateRow230, coordinateRow231, coordinateRow251, ![0, -400, 400, 0, 0, 0, 0, 0, 0], coordinateRow252, ![300, 300, 0, 0, 0, 0, -300, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 101 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex101 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow259, coordinateRow260, coordinateRow261, coordinateRow262, coordinateRow263, coordinateRow264],
       ![coordinateRow265, coordinateRow266, coordinateRow267, coordinateRow268, coordinateRow269, coordinateRow270, coordinateRow271, coordinateRow272, coordinateRow273], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 102 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex102 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow259, coordinateRow260, coordinateRow261, coordinateRow262, coordinateRow274, coordinateRow264],
       ![coordinateRow265, coordinateRow266, coordinateRow267, coordinateRow268, coordinateRow269, coordinateRow270, ![0, 180, 180, 0, -180, 0, 0, 0, 0], coordinateRow275, coordinateRow276], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 103 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex103 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow259, coordinateRow260, coordinateRow261, coordinateRow277, coordinateRow274, coordinateRow264],
       ![coordinateRow265, coordinateRow266, coordinateRow267, coordinateRow268, coordinateRow269, coordinateRow278, coordinateRow279, ![0, 380, 0, -190, 0, 0, 0, 0, 0], coordinateRow276], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 104 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex104 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow259, coordinateRow260, coordinateRow280, coordinateRow262, coordinateRow263, coordinateRow264],
       ![coordinateRow265, coordinateRow266, coordinateRow267, coordinateRow268, coordinateRow281, coordinateRow282, coordinateRow271, ![0, -300, 0, 150, -150, 150, 0, 0, 0], coordinateRow273], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 105 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex105 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow259, coordinateRow260, coordinateRow280, coordinateRow262, coordinateRow274, coordinateRow264],
       ![coordinateRow265, coordinateRow266, coordinateRow267, coordinateRow268, coordinateRow281, coordinateRow282, coordinateRow283, ![0, 380, 0, -190, 190, -190, 0, 0, 0], ![0, -320, 0, 0, 0, 160, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 106 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex106 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow259, coordinateRow260, coordinateRow280, coordinateRow262, coordinateRow284, coordinateRow274],
       ![coordinateRow265, coordinateRow266, coordinateRow267, coordinateRow268, coordinateRow281, coordinateRow12, coordinateRow283, ![0, 200, 0, 0, 0, -100, 0, 0, 0], coordinateRow285], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 107 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex107 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow259, coordinateRow286, coordinateRow260, coordinateRow261, coordinateRow263, coordinateRow264],
       ![coordinateRow265, coordinateRow266, coordinateRow267, coordinateRow45, coordinateRow287, coordinateRow269, coordinateRow270, ![0, 150, 150, 0, -150, 0, 0, 0, 0], coordinateRow273], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 108 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex108 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow259, coordinateRow286, coordinateRow260, coordinateRow261, coordinateRow277, coordinateRow264],
       ![coordinateRow265, coordinateRow266, coordinateRow267, coordinateRow45, coordinateRow287, coordinateRow269, coordinateRow278, coordinateRow279, ![0, 160, 160, -160, 0, 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 109 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex109 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow259, coordinateRow286, coordinateRow260, coordinateRow280, coordinateRow263, coordinateRow264],
       ![coordinateRow265, coordinateRow266, coordinateRow267, coordinateRow45, coordinateRow287, coordinateRow281, coordinateRow282, ![0, 0, 0, 0, -150, 150, 0, 0, 0], coordinateRow273], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 110 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex110 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow256, coordinateRow257, coordinateRow258, ![(mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 81 800), (mkRat 81 800), (mkRat 81 800), (mkRat 81 800), (mkRat 81 400), (mkRat 1 4)], coordinateRow259, coordinateRow286, coordinateRow260, coordinateRow261, coordinateRow277],
       ![coordinateRow265, coordinateRow266, ![(mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-483) 20)], ![0, -160, -160, 160, 0, 0, 0, 0, 0], coordinateRow45, ![0, -100, 100, 0, 0, 0, 0, 0, 0], coordinateRow269, coordinateRow278, ![0, 0, 0, -150, 150, 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 111 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex111 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow288, coordinateRow260, coordinateRow261, coordinateRow262, coordinateRow263, coordinateRow264],
       ![coordinateRow289, coordinateRow266, coordinateRow267, coordinateRow290, coordinateRow291, coordinateRow292, coordinateRow19, coordinateRow272, coordinateRow273], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 112 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex112 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow288, coordinateRow260, coordinateRow261, coordinateRow262, coordinateRow274, coordinateRow264],
       ![coordinateRow289, coordinateRow266, coordinateRow267, coordinateRow290, coordinateRow291, coordinateRow292, coordinateRow293, coordinateRow275, coordinateRow276], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 113 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex113 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow288, coordinateRow260, coordinateRow261, coordinateRow277, coordinateRow274, coordinateRow264],
       ![coordinateRow289, coordinateRow266, coordinateRow267, coordinateRow290, coordinateRow291, coordinateRow278, ![150, 0, -150, -150, 150, 0, 0, 0, 0], coordinateRow84, coordinateRow276], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 114 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex114 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow288, coordinateRow260, coordinateRow280, coordinateRow262, coordinateRow263, coordinateRow264],
       ![coordinateRow289, coordinateRow266, coordinateRow267, coordinateRow290, coordinateRow281, coordinateRow294, coordinateRow19, ![150, -150, 0, 0, -150, 150, 0, 0, 0], coordinateRow273], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 115 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex115 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow288, coordinateRow260, coordinateRow280, coordinateRow262, coordinateRow274, coordinateRow264],
       ![coordinateRow289, coordinateRow266, coordinateRow267, coordinateRow290, coordinateRow281, coordinateRow294, coordinateRow283, ![-190, 190, 0, 0, 190, -190, 0, 0, 0], ![160, -160, 0, -160, 0, 160, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 116 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex116 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow288, coordinateRow260, coordinateRow280, coordinateRow262, coordinateRow284, coordinateRow274],
       ![coordinateRow289, coordinateRow266, coordinateRow267, coordinateRow290, coordinateRow281, coordinateRow12, coordinateRow283, ![-100, 100, 0, 100, 0, -100, 0, 0, 0], coordinateRow285], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 117 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex117 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow288, coordinateRow261, coordinateRow295, coordinateRow262, coordinateRow263, coordinateRow264],
       ![coordinateRow289, coordinateRow266, coordinateRow267, coordinateRow296, coordinateRow297, coordinateRow298, coordinateRow19, coordinateRow272, coordinateRow273], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 118 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex118 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow288, coordinateRow261, coordinateRow295, coordinateRow262, coordinateRow274, coordinateRow264],
       ![coordinateRow289, coordinateRow266, coordinateRow267, coordinateRow296, coordinateRow297, coordinateRow298, coordinateRow293, coordinateRow275, coordinateRow276], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 119 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex119 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow288, coordinateRow261, coordinateRow295, coordinateRow299, coordinateRow274, coordinateRow264],
       ![coordinateRow289, coordinateRow266, coordinateRow267, coordinateRow296, coordinateRow297, ![(mkRat (-393) 5), (mkRat 207 5), (mkRat 207 5), (mkRat (-393) 5), (mkRat (-993) 5), (mkRat 207 5), (mkRat 207 5), (mkRat 207 5), (mkRat 207 5)], ![130, 0, -130, -130, 130, 0, 0, 0, 0], coordinateRow84, coordinateRow276], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 120 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex120 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow288, coordinateRow261, coordinateRow277, coordinateRow299, coordinateRow274, coordinateRow264],
       ![coordinateRow289, coordinateRow266, coordinateRow267, coordinateRow296, coordinateRow278, ![(mkRat 393 4), (mkRat (-207) 4), (mkRat (-207) 4), (mkRat 393 4), (mkRat 993 4), (mkRat (-207) 4), (mkRat (-207) 4), (mkRat (-207) 4), (mkRat (-207) 4)], ![(mkRat 897 20), (mkRat 897 20), (mkRat (-1703) 20), (mkRat (-4303) 20), (mkRat (-1703) 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20)], coordinateRow84, coordinateRow276], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 47, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(7, 90)], [(11, 70)], [(10, 50)], [(9, 70)], [(13, 210)], [(1, 140)], [(12, 90)], [(17, 70)], [(16, (mkRat 11 20))]]
/-- At leaf 1 of the 9-atom cover, part 47, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(7, 90)], [(11, 70)], [(10, 50)], [(9, 70)], [(13, 210)], [(1, 140)], [(2, 180)], [(14, (mkRat 11 20))], [(17, 130)]]
/-- At leaf 2 of the 9-atom cover, part 47, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(7, 90)], [(11, 70)], [(10, 50)], [(9, 70)], [(13, 210)], [(17, (mkRat 7 10))], [(12, 90)], [(15, (mkRat 7 10))], [(16, (mkRat 17 20))]]
/-- At leaf 3 of the 9-atom cover, part 47, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(7, 90)], [(11, 70)], [(10, 50)], [(9, 70)], [(5, 105)], [(17, (mkRat 13 40))], [(12, 90)], [(15, (mkRat 7 10)), (17, (mkRat 7 20))], [(1, 170)]]
/-- At leaf 4 of the 9-atom cover, part 47, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(7, 90)], [(11, 70)], [(10, 50)], [(9, 70)], [(5, 105)], [(15, (mkRat 13 20)), (16, (mkRat 13 40))], [(12, 90)], [(16, (mkRat 7 20))], [(1, 170)]]
/-- At leaf 5 of the 9-atom cover, part 47, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(7, 90)], [(11, 70)], [(10, 50)], [(9, 70)], [(13, 210)], [(17, (mkRat 7 10))], [(18, (mkRat 9 10))], [(15, (mkRat 19 10))], [(14, (mkRat 17 20))]]
/-- At leaf 6 of the 9-atom cover, part 47, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(7, 90)], [(11, 70)], [(10, 50)], [(9, 70)], [(6, 210)], [(18, (mkRat 13 20))], [(17, (mkRat 7 10)), (18, (mkRat 7 5))], [(12, 190)], [(14, (mkRat 17 20))]]
/-- At leaf 7 of the 9-atom cover, part 47, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(7, 90)], [(11, 70)], [(10, 50)], [(9, 70)], [(5, 105)], [(17, (mkRat 13 40))], [(18, (mkRat 9 20))], [(16, (mkRat 19 20))], [(14, (mkRat 17 20))]]
/-- At leaf 8 of the 9-atom cover, part 47, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(7, 90)], [(11, 70)], [(10, 50)], [(9, 70)], [(6, 210)], [(17, (mkRat 13 40)), (18, (mkRat 13 40))], [(18, (mkRat 7 10))], [(12, 190)], [(14, (mkRat 17 20))]]
/-- At leaf 9 of the 9-atom cover, part 47, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(7, 90)], [(11, 70)], [(10, 50)], [(15, (mkRat 7 20))], [(13, 210)], [(1, 140)], [(14, (mkRat 9 20))], [(2, 180)], [(17, (mkRat 13 20))]]
/-- At leaf 10 of the 9-atom cover, part 47, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(7, 90)], [(11, 70)], [(10, 50)], [(15, (mkRat 7 20))], [(13, 210)], [(18, (mkRat 7 10))], [(14, (mkRat 9 20))], [(16, (mkRat 9 10))], [(17, (mkRat 19 20))]]
/-- At leaf 11 of the 9-atom cover, part 47, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(7, 90)], [(11, 70)], [(10, 50)], [(15, (mkRat 7 20))], [(5, 105)], [(18, (mkRat 13 40))], [(14, (mkRat 9 20))], [(16, (mkRat 9 10)), (18, (mkRat 9 20))], [(1, 190)]]
/-- At leaf 12 of the 9-atom cover, part 47, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(7, 90)], [(11, 70)], [(10, 50)], [(15, (mkRat 7 20))], [(5, 105)], [(16, (mkRat 13 20)), (18, (mkRat 13 40))], [(14, (mkRat 9 20))], [(18, (mkRat 9 20))], [(1, 190)]]
/-- At leaf 13 of the 9-atom cover, part 47, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(7, 90)], [(11, 70)], [(10, 50)], [(15, (mkRat 7 20))], [(6, 210)], [(16, (mkRat 13 20))], [(18, (mkRat 7 10))], [(14, (mkRat 9 20))], [(17, (mkRat 19 20))]]
/-- At leaf 14 of the 9-atom cover, part 47, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(7, 90)], [(11, 70)], [(10, 50)], [(15, (mkRat 7 20))], [(6, 210)], [(2, 130)], [(17, (mkRat 17 20))], [(1, 140)], [(12, 90)]]
/-- At leaf 15 of the 9-atom cover, part 47, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(7, 90)], [(11, 70)], [(3, 50)], [(13, 210)], [(1, 140)], [(15, (mkRat 7 20))], [(9, 90)], [(2, 180)], [(17, (mkRat 13 20))]]
/-- At leaf 16 of the 9-atom cover, part 47, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(7, 90)], [(11, 70)], [(3, 50)], [(13, 210)], [(18, (mkRat 7 10))], [(15, (mkRat 7 20))], [(9, 90)], [(19, (mkRat 9 10))], [(17, (mkRat 19 20))]]
/-- At leaf 17 of the 9-atom cover, part 47, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(7, 90)], [(11, 70)], [(3, 50)], [(6, 210)], [(19, (mkRat 13 20))], [(18, (mkRat 7 10)), (19, (mkRat 7 5))], [(15, (mkRat 7 20))], [(9, 90)], [(16, (mkRat 19 20))]]
/-- At leaf 18 of the 9-atom cover, part 47, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(7, 90)], [(11, 70)], [(3, 50)], [(5, 105)], [(18, (mkRat 13 40))], [(15, (mkRat 7 20))], [(9, 90)], [(19, (mkRat 9 20))], [(1, 190)]]
/-- At leaf 19 of the 9-atom cover, part 47, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(7, 90)], [(11, 70)], [(3, 50)], [(6, 210)], [(18, (mkRat 13 40)), (19, (mkRat 13 40))], [(19, (mkRat 7 10))], [(15, (mkRat 7 20))], [(9, 90)], [(16, (mkRat 19 20))]]
/-- At leaf 20 of the 9-atom cover, part 47, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(7, 90)], [(11, 70)], [(3, 50)], [(6, 210)], [(2, 130)], [(15, (mkRat 3 4))], [(17, 170)], [(1, 140)], [(12, 90)]]
/-- At leaf 21 of the 9-atom cover, part 47, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(7, 90)], [(11, 70)], [(3, 50)], [(6, 210)], [(2, 130)], [(16, (mkRat 3 4))], [(1, 140)], [(17, 70)], [(9, 90)]]
/-- At leaf 22 of the 9-atom cover, part 47, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(8, 90)], [(11, 70)], [(13, 100)], [(10, 50)], [(9, 70)], [(1, 140)], [(12, 90)], [(16, 70)], [(15, (mkRat 11 20))]]
/-- At leaf 23 of the 9-atom cover, part 47, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(8, 90)], [(11, 70)], [(13, 100)], [(10, 50)], [(9, 70)], [(1, 140)], [(2, 180)], [(17, (mkRat 11 20))], [(16, 130)]]
/-- At leaf 24 of the 9-atom cover, part 47, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(8, 90)], [(11, 70)], [(13, 100)], [(10, 50)], [(14, (mkRat 7 20))], [(1, 140)], [(17, (mkRat 9 20))], [(2, 180)], [(15, (mkRat 13 20))]]
/-- At leaf 25 of the 9-atom cover, part 47, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(8, 90)], [(11, 70)], [(13, 100)], [(10, 50)], [(9, 70)], [(5, 140)], [(12, 90)], [(18, (mkRat 7 10))], [(15, (mkRat 17 20))]]
/-- At leaf 26 of the 9-atom cover, part 47, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(8, 90)], [(11, 70)], [(13, 100)], [(10, 50)], [(9, 70)], [(5, 140)], [(16, (mkRat 9 10))], [(18, (mkRat 19 10))], [(17, (mkRat 17 20))]]
/-- At leaf 27 of the 9-atom cover, part 47, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(8, 90)], [(11, 70)], [(13, 100)], [(10, 50)], [(14, (mkRat 7 20))], [(5, 140)], [(17, (mkRat 9 20))], [(16, (mkRat 9 10))], [(15, (mkRat 19 20))]]
/-- At leaf 28 of the 9-atom cover, part 47, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(8, 90)], [(11, 70)], [(6, 100)], [(10, 50)], [(9, 70)], [(5, 140)], [(12, 150)], [(17, (mkRat 13 20))], [(2, 170)]]
/-- At leaf 29 of the 9-atom cover, part 47, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(8, 90)], [(11, 70)], [(6, 100)], [(10, 50)], [(9, 70)], [(5, 140)], [(16, (mkRat 3 4))], [(17, (mkRat 19 20))], [(18, (mkRat 17 20))]]
/-- At leaf 30 of the 9-atom cover, part 47, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(8, 90)], [(11, 70)], [(6, 100)], [(10, 50)], [(14, (mkRat 7 20)), (16, (mkRat 7 10))], [(5, 140)], [(18, (mkRat 9 20))], [(16, (mkRat 3 4))], [(2, 190)]]
/-- At leaf 31 of the 9-atom cover, part 47, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(8, 90)], [(11, 70)], [(13, 100)], [(17, (mkRat 1 4))], [(1, 140)], [(14, (mkRat 7 20))], [(9, 90)], [(2, 180)], [(16, (mkRat 13 20))]]
/-- At leaf 32 of the 9-atom cover, part 47, these witnesses imply membership in simplex 44 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 44 ![[(8, 90)], [(11, 70)], [(3, 50)], [(1, 140)], [(10, 70)], [(9, 90)], [(17, (mkRat 7 20))], [(2, 180)], [(16, (mkRat 13 20))]]
/-- At leaf 33 of the 9-atom cover, part 47, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(8, 90)], [(11, 70)], [(13, 100)], [(17, (mkRat 1 4))], [(5, 140)], [(14, (mkRat 7 20))], [(9, 90)], [(15, (mkRat 9 10))], [(16, (mkRat 19 20))]]
/-- At leaf 34 of the 9-atom cover, part 47, these witnesses imply membership in simplex 42 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 42 ![[(8, 90)], [(11, 70)], [(3, 50)], [(5, 140)], [(10, 70)], [(9, 90)], [(17, (mkRat 7 20))], [(15, (mkRat 9 10))], [(16, (mkRat 19 20))]]
/-- At leaf 35 of the 9-atom cover, part 47, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(8, 90)], [(11, 70)], [(6, 100)], [(10, 50)], [(9, 70)], [(5, 140)], [(12, 150)], [(17, (mkRat 13 20))], [(2, 170)]]
/-- At leaf 36 of the 9-atom cover, part 47, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(8, 90)], [(11, 70)], [(6, 100)], [(10, 50)], [(9, 70)], [(5, 140)], [(15, (mkRat 3 4))], [(17, (mkRat 19 20))], [(16, (mkRat 17 20))]]
/-- At leaf 37 of the 9-atom cover, part 47, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(8, 90)], [(11, 70)], [(6, 100)], [(10, 50)], [(17, (mkRat 7 20))], [(5, 140)], [(16, (mkRat 9 20))], [(15, (mkRat 3 4))], [(2, 190)]]
/-- At leaf 38 of the 9-atom cover, part 47, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(8, 90)], [(11, 70)], [(6, 100)], [(18, (mkRat 1 4))], [(5, 140)], [(17, (mkRat 7 20))], [(9, 90)], [(15, (mkRat 3 4))], [(2, 190)]]
/-- At leaf 39 of the 9-atom cover, part 47, these witnesses imply membership in simplex 43 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 43 ![[(8, 90)], [(11, 70)], [(3, 50)], [(5, 140)], [(10, 70)], [(9, 90)], [(18, (mkRat 7 20))], [(15, (mkRat 3 4))], [(2, 190)]]
/-- At leaf 40 of the 9-atom cover, part 47, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(7, 90)], [(11, 70)], [(10, 50)], [(9, 70)], [(13, 210)], [(1, 140)], [(2, 140)], [(12, 190)], [(16, (mkRat 11 20))]]
/-- At leaf 41 of the 9-atom cover, part 47, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(7, 90)], [(11, 70)], [(10, 50)], [(9, 70)], [(13, 210)], [(1, 140)], [(14, (mkRat 7 20))], [(16, (mkRat 11 40))], [(15, (mkRat 19 40))]]
/-- At leaf 42 of the 9-atom cover, part 47, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(7, 90)], [(11, 70)], [(10, 50)], [(9, 70)], [(13, 210)], [(16, (mkRat 7 10))], [(17, (mkRat 7 10))], [(12, 110)], [(15, (mkRat 17 20))]]
/-- At leaf 43 of the 9-atom cover, part 47, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(7, 90)], [(11, 70)], [(10, 50)], [(9, 70)], [(6, 210)], [(17, (mkRat 13 20))], [(16, (mkRat 7 10)), (17, (mkRat 7 5))], [(12, 110)], [(14, (mkRat 17 20))]]
/-- At leaf 44 of the 9-atom cover, part 47, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(7, 90)], [(11, 70)], [(10, 50)], [(9, 70)], [(5, 105)], [(16, (mkRat 13 40))], [(17, (mkRat 7 20))], [(12, 110)], [(1, 170)]]
/-- At leaf 45 of the 9-atom cover, part 47, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(7, 90)], [(11, 70)], [(10, 50)], [(9, 70)], [(6, 210)], [(16, (mkRat 13 40)), (17, (mkRat 13 40))], [(17, (mkRat 7 10))], [(12, 110)], [(14, (mkRat 17 20))]]
/-- At leaf 46 of the 9-atom cover, part 47, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(7, 90)], [(11, 70)], [(10, 50)], [(17, (mkRat 7 20))], [(13, 210)], [(1, 140)], [(2, 110)], [(16, (mkRat 19 20))], [(14, (mkRat 3 4))]]
/-- At leaf 47 of the 9-atom cover, part 47, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(7, 90)], [(11, 70)], [(0, 50)], [(13, 210)], [(1, 140)], [(2, 110)], [(16, (mkRat 19 20))], [(17, (mkRat 13 20))], [(9, 150)]]
/-- At leaf 48 of the 9-atom cover, part 47, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(7, 90)], [(11, 70)], [(10, 50)], [(17, (mkRat 7 20))], [(6, 210)], [(16, (mkRat 13 20))], [(1, 140)], [(15, (mkRat 11 20))], [(14, (mkRat 3 4))]]
/-- At leaf 49 of the 9-atom cover, part 47, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(7, 90)], [(11, 70)], [(0, 50)], [(6, 210)], [(16, (mkRat 13 20))], [(1, 140)], [(15, (mkRat 11 20))], [(17, (mkRat 13 20))], [(9, 150)]]
/-- At leaf 50 of the 9-atom cover, part 47, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(7, 90)], [(11, 70)], [(10, 50)], [(16, (mkRat 7 20))], [(6, 210)], [(2, 130)], [(15, (mkRat 17 20))], [(1, 140)], [(12, 150)]]
/-- At leaf 51 of the 9-atom cover, part 47, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(7, 90)], [(11, 70)], [(0, 50)], [(6, 210)], [(2, 130)], [(16, (mkRat 3 4))], [(17, 170)], [(1, 140)], [(12, 150)]]
/-- At leaf 52 of the 9-atom cover, part 47, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(7, 90)], [(11, 70)], [(0, 50)], [(6, 210)], [(2, 130)], [(15, (mkRat 3 4))], [(1, 140)], [(17, 130)], [(9, 150)]]
/-- At leaf 53 of the 9-atom cover, part 47, these witnesses imply membership in simplex 50 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 50 ![[(4, 90)], [(11, 70)], [(6, 100)], [(14, (mkRat 7 20))], [(10, 50)], [(16, (mkRat 7 20))], [(1, 140)], [(2, 110)], [(15, (mkRat 3 4))]]
/-- At leaf 54 of the 9-atom cover, part 47, these witnesses imply membership in simplex 52 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 52 ![[(4, 90)], [(11, 70)], [(6, 100)], [(14, (mkRat 7 20))], [(17, (mkRat 1 4))], [(1, 140)], [(2, 110)], [(16, (mkRat 13 20))], [(9, 150)]]
/-- At leaf 55 of the 9-atom cover, part 47, these witnesses imply membership in simplex 54 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 54 ![[(4, 90)], [(11, 70)], [(0, 50)], [(14, (mkRat 7 20)), (17, (mkRat 7 40))], [(1, 140)], [(2, 110)], [(17, (mkRat 19 40))], [(10, 130)], [(9, 150)]]
/-- At leaf 56 of the 9-atom cover, part 47, these witnesses imply membership in simplex 51 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 51 ![[(4, 90)], [(11, 70)], [(6, 100)], [(14, (mkRat 7 20))], [(10, 50)], [(9, 70)], [(5, 140)], [(16, (mkRat 11 20))], [(15, (mkRat 17 20))]]
/-- At leaf 57 of the 9-atom cover, part 47, these witnesses imply membership in simplex 53 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 53 ![[(4, 90)], [(11, 70)], [(6, 100)], [(12, 70)], [(10, 50)], [(9, 70)], [(5, 140)], [(16, (mkRat 13 20))], [(2, 170)]]
/-- At leaf 58 of the 9-atom cover, part 47, these witnesses imply membership in simplex 45 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 45 ![[(4, 90)], [(11, 70)], [(13, 100)], [(10, 50)], [(9, 70)], [(1, 140)], [(15, (mkRat 7 20))], [(17, (mkRat 11 40))], [(16, (mkRat 19 40))]]
/-- At leaf 59 of the 9-atom cover, part 47, these witnesses imply membership in simplex 46 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 46 ![[(4, 90)], [(11, 70)], [(13, 100)], [(10, 50)], [(9, 70)], [(1, 140)], [(2, 140)], [(12, 190)], [(17, (mkRat 11 20))]]
/-- At leaf 60 of the 9-atom cover, part 47, these witnesses imply membership in simplex 47 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 47 ![[(4, 90)], [(11, 70)], [(13, 100)], [(10, 50)], [(9, 70)], [(5, 140)], [(14, (mkRat 7 10))], [(12, 110)], [(16, (mkRat 17 20))]]
/-- At leaf 61 of the 9-atom cover, part 47, these witnesses imply membership in simplex 48 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 48 ![[(4, 90)], [(11, 70)], [(13, 100)], [(10, 50)], [(16, (mkRat 7 20))], [(1, 140)], [(2, 110)], [(14, (mkRat 19 20))], [(15, (mkRat 3 4))]]
/-- At leaf 62 of the 9-atom cover, part 47, these witnesses imply membership in simplex 49 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 49 ![[(4, 90)], [(11, 70)], [(13, 100)], [(17, (mkRat 1 4))], [(1, 140)], [(2, 110)], [(14, (mkRat 19 20))], [(16, (mkRat 13 20))], [(9, 150)]]
/-- At leaf 63 of the 9-atom cover, part 47, these witnesses imply membership in simplex 54 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 54 ![[(4, 90)], [(11, 70)], [(0, 50)], [(17, (mkRat 7 40))], [(1, 140)], [(2, 110)], [(14, (mkRat 19 20)), (17, (mkRat 19 40))], [(10, 130)], [(9, 150)]]
/-- At leaf 64 of the 9-atom cover, part 47, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(8, (mkRat 2000 13))], [(9, (mkRat 1000 13))], [(7, (mkRat 1600 13))], [(6, (mkRat 3200 13))], [(5, (mkRat 2000 13))], [(3, (mkRat 3000 13))], [(2, (mkRat 3400 13))], [(11, (mkRat 8 13))], [(0, (mkRat 1200 13))]]
/-- At leaf 65 of the 9-atom cover, part 47, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(8, (mkRat 2000 13))], [(9, (mkRat 1000 13))], [(7, (mkRat 1600 13))], [(6, (mkRat 3200 13))], [(5, (mkRat 2000 13))], [(3, (mkRat 3000 13))], [(12, (mkRat 17 26))], [(11, (mkRat 1 2))], [(1, (mkRat 3600 13))]]
/-- At leaf 66 of the 9-atom cover, part 47, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(8, (mkRat 2000 13))], [(9, (mkRat 1000 13))], [(7, (mkRat 1600 13))], [(6, (mkRat 3200 13))], [(5, (mkRat 2000 13))], [(10, (mkRat 15 26))], [(12, (mkRat 11 26))], [(2, 200)], [(1, (mkRat 3600 13))]]
/-- At leaf 67 of the 9-atom cover, part 47, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(8, (mkRat 2000 13))], [(9, (mkRat 1000 13))], [(7, (mkRat 1600 13))], [(6, (mkRat 3200 13))], [(12, (mkRat 10 13))], [(10, (mkRat 8 13))], [(3, (mkRat 2200 13))], [(2, 200)], [(1, (mkRat 3600 13))]]
/-- At leaf 68 of the 9-atom cover, part 47, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(8, (mkRat 2000 13))], [(9, (mkRat 1000 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 8 13))], [(12, (mkRat 6 13))], [(5, (mkRat 1600 13))], [(3, (mkRat 2200 13))], [(2, 200)], [(1, (mkRat 3600 13))]]
/-- At leaf 69 of the 9-atom cover, part 47, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(8, (mkRat 2000 13))], [(9, (mkRat 1000 13))], [(12, (mkRat 8 13))], [(11, (mkRat 6 13))], [(6, (mkRat 2400 13))], [(5, (mkRat 1600 13))], [(3, (mkRat 2200 13))], [(2, 200)], [(1, (mkRat 3600 13))]]
/-- At leaf 70 of the 9-atom cover, part 47, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(4, (mkRat 2000 13))], [(9, (mkRat 1000 13))], [(12, (mkRat 8 13))], [(7, (mkRat 1200 13))], [(6, (mkRat 2400 13))], [(5, (mkRat 1600 13))], [(3, (mkRat 2200 13))], [(2, 200)], [(1, (mkRat 3600 13))]]
/-- At leaf 71 of the 9-atom cover, part 47, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(8, (mkRat 1600 13))], [(6, (mkRat 1000 13))], [(7, (mkRat 2800 13))], [(4, (mkRat 1600 13))], [(3, 200)], [(12, (mkRat 10 13))], [(14, (mkRat 12 13))]]
/-- At leaf 72 of the 9-atom cover, part 47, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(8, (mkRat 1600 13))], [(6, (mkRat 1000 13))], [(7, (mkRat 2800 13))], [(11, (mkRat 16 13))], [(3, 200)], [(14, 2)], [(13, (mkRat 20 13))]]
/-- At leaf 73 of the 9-atom cover, part 47, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(8, (mkRat 1600 13))], [(6, (mkRat 1000 13))], [(14, (mkRat 14 13))], [(11, (mkRat 16 13))], [(3, 200)], [(2, 400)], [(13, (mkRat 20 13))]]
/-- At leaf 74 of the 9-atom cover, part 47, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(15, (mkRat 8 13))], [(6, (mkRat 1000 13))], [(11, (mkRat 16 13))], [(14, (mkRat 14 13))], [(3, 200)], [(2, 400)], [(7, (mkRat 4000 13))]]
/-- At leaf 75 of the 9-atom cover, part 47, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(10, (mkRat 1600 13))], [(0, (mkRat 1000 13))], [(6, (mkRat 1000 13))], [(11, (mkRat 16 13))], [(15, (mkRat 11 13))], [(8, (mkRat 2800 13))], [(3, 200)], [(2, 400)], [(7, (mkRat 4000 13))]]
/-- At leaf 76 of the 9-atom cover, part 47, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(8, (mkRat 1600 13))], [(6, (mkRat 1000 13))], [(7, (mkRat 2800 13))], [(4, (mkRat 1600 13))], [(14, (mkRat 1 2))], [(12, (mkRat 17 26))], [(2, (mkRat 4800 13))]]
/-- At leaf 77 of the 9-atom cover, part 47, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf77 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(8, (mkRat 1600 13))], [(6, (mkRat 1000 13))], [(7, (mkRat 2800 13))], [(13, (mkRat 1600 13))], [(14, (mkRat 10 13))], [(3, (mkRat 3400 13))], [(2, (mkRat 4800 13))]]
/-- At leaf 78 of the 9-atom cover, part 47, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf78 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(8, (mkRat 1600 13))], [(6, (mkRat 1000 13))], [(14, (mkRat 2800 13))], [(13, (mkRat 3200 13))], [(4, (mkRat 2000 13))], [(3, (mkRat 3400 13))], [(2, (mkRat 4800 13))]]
/-- At leaf 79 of the 9-atom cover, part 47, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf79 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(5, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(8, (mkRat 1600 13))], [(14, (mkRat 2000 13))], [(6, (mkRat 1000 13))], [(7, (mkRat 3200 13))], [(4, (mkRat 2000 13))], [(3, (mkRat 3400 13))], [(2, (mkRat 4800 13))]]
/-- At leaf 80 of the 9-atom cover, part 47, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf80 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(8, (mkRat 1600 13))], [(1, (mkRat 1000 13))], [(14, (mkRat 14 13))], [(11, (mkRat 34 13))], [(3, 200)], [(2, 400)], [(12, (mkRat 20 13))]]
/-- At leaf 81 of the 9-atom cover, part 47, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf81 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(13, (mkRat 8 13))], [(1, (mkRat 1000 13))], [(14, (mkRat 11 13))], [(15, (mkRat 17 13))], [(3, 200)], [(2, 400)], [(12, (mkRat 20 13))]]
/-- At leaf 82 of the 9-atom cover, part 47, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf82 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(13, (mkRat 8 13))], [(1, (mkRat 1000 13))], [(11, (mkRat 22 13))], [(15, (mkRat 14 13))], [(3, 200)], [(2, 400)], [(7, (mkRat 4000 13))]]
/-- At leaf 83 of the 9-atom cover, part 47, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf83 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(10, (mkRat 1600 13))], [(0, (mkRat 1000 13))], [(1, (mkRat 1000 13))], [(13, (mkRat 8 13))], [(8, (mkRat 2200 13))], [(14, (mkRat 17 13))], [(3, 200)], [(2, 400)], [(12, (mkRat 20 13))]]
/-- At leaf 84 of the 9-atom cover, part 47, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf84 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(10, (mkRat 1600 13))], [(0, (mkRat 1000 13))], [(1, (mkRat 1000 13))], [(13, (mkRat 8 13))], [(15, (mkRat 11 13))], [(14, (mkRat 14 13))], [(3, 200)], [(2, 400)], [(7, (mkRat 4000 13))]]
/-- At leaf 85 of the 9-atom cover, part 47, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf85 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(10, (mkRat 1600 13))], [(0, (mkRat 1000 13))], [(1, (mkRat 1000 13))], [(11, (mkRat 16 13))], [(15, (mkRat 11 13))], [(8, (mkRat 2800 13))], [(3, 200)], [(2, 400)], [(7, (mkRat 4000 13))]]
/-- At leaf 86 of the 9-atom cover, part 47, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf86 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(8, (mkRat 1600 13))], [(1, (mkRat 1000 13))], [(7, (mkRat 2800 13))], [(3, 200)], [(4, 400)], [(14, (mkRat 20 13))], [(11, (mkRat 46 13))]]
/-- At leaf 87 of the 9-atom cover, part 47, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf87 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(8, (mkRat 1600 13))], [(1, (mkRat 1000 13))], [(13, (mkRat 14 13))], [(14, (mkRat 17 13))], [(3, 200)], [(4, 400)], [(12, (mkRat 23 13))]]
/-- At leaf 88 of the 9-atom cover, part 47, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf88 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1000 13))], [(14, (mkRat 8 13))], [(1, (mkRat 1000 13))], [(13, (mkRat 11 13))], [(7, (mkRat 3400 13))], [(3, 200)], [(4, 400)], [(12, (mkRat 23 13))]]
/-- At leaf 89 of the 9-atom cover, part 47, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf89 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(10, (mkRat 1600 13))], [(0, (mkRat 1000 13))], [(1, (mkRat 1000 13))], [(14, (mkRat 8 13))], [(8, (mkRat 2200 13))], [(7, (mkRat 3400 13))], [(3, 200)], [(4, 400)], [(12, (mkRat 23 13))]]
/-- At leaf 90 of the 9-atom cover, part 47, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf90 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, (mkRat 200 9))], [(5, (mkRat 1600 27))], [(8, (mkRat 400 9))], [(7, (mkRat 400 9))], [(6, (mkRat 800 9))], [(4, (mkRat 200 3))], [(2, (mkRat 2600 27))], [(10, (mkRat 400 3))], [(11, (mkRat 3200 27))]]
/-- At leaf 91 of the 9-atom cover, part 47, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf91 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, (mkRat 200 9))], [(5, (mkRat 1600 27))], [(8, (mkRat 400 9))], [(7, (mkRat 400 9))], [(6, (mkRat 800 9))], [(0, (mkRat 200 3))], [(11, (mkRat 2200 27))], [(2, (mkRat 2600 27))], [(1, (mkRat 400 3))]]
/-- At leaf 92 of the 9-atom cover, part 47, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf92 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, (mkRat 200 9))], [(5, (mkRat 1600 27))], [(8, (mkRat 400 9))], [(7, (mkRat 400 9))], [(6, (mkRat 800 9))], [(4, (mkRat 200 3))], [(11, (mkRat 2600 27))], [(10, (mkRat 2200 27))], [(1, (mkRat 3200 27))]]
/-- At leaf 93 of the 9-atom cover, part 47, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf93 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 200 9))], [(3, (mkRat 1600 27))], [(8, (mkRat 400 9))], [(7, (mkRat 400 9))], [(6, (mkRat 800 9))], [(4, (mkRat 200 3))], [(11, (mkRat 400 9))], [(2, (mkRat 2200 27))], [(1, (mkRat 3200 27))]]
/-- At leaf 94 of the 9-atom cover, part 47, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf94 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, (mkRat 1600 13))], [(8, (mkRat 800 13))], [(3, (mkRat 800 13))], [(7, (mkRat 1600 13))], [(6, (mkRat 1600 13))], [(5, 200)], [(10, (mkRat 14 13))], [(11, (mkRat 17 13))], [(0, (mkRat 3600 13))]]
/-- At leaf 95 of the 9-atom cover, part 47, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf95 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, (mkRat 1600 13))], [(8, (mkRat 800 13))], [(3, (mkRat 800 13))], [(7, (mkRat 1600 13))], [(6, (mkRat 1600 13))], [(5, 200)], [(4, (mkRat 2800 13))], [(11, (mkRat 15 13))], [(1, (mkRat 3600 13))]]
/-- At leaf 96 of the 9-atom cover, part 47, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf96 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, (mkRat 1600 13))], [(8, (mkRat 800 13))], [(3, (mkRat 800 13))], [(7, (mkRat 1600 13))], [(6, (mkRat 1600 13))], [(11, 1)], [(10, (mkRat 16 13))], [(4, (mkRat 3400 13))], [(0, (mkRat 3600 13))]]
/-- At leaf 97 of the 9-atom cover, part 47, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf97 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 1600 13))], [(8, (mkRat 800 13))], [(3, (mkRat 800 13))], [(7, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(11, (mkRat 11 13))], [(5, (mkRat 3200 13))], [(4, (mkRat 3400 13))], [(0, (mkRat 3600 13))]]
/-- At leaf 98 of the 9-atom cover, part 47, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf98 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, (mkRat 1600 13))], [(8, (mkRat 800 13))], [(2, (mkRat 800 13))], [(7, (mkRat 1600 13))], [(6, (mkRat 2200 13))], [(5, (mkRat 3200 13))], [(4, (mkRat 3400 13))], [(12, (mkRat 1400 13))], [(0, (mkRat 3600 13))]]
/-- At leaf 99 of the 9-atom cover, part 47, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf99 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(8, (mkRat 400 3))], [(10, (mkRat 500 3))], [(7, 300)], [(9, (mkRat 800 3))], [(3, (mkRat 400 3))], [(1, (mkRat 800 3))], [(2, 600)], [(12, (mkRat 5 2))], [(0, (mkRat 1600 3))]]
/-- At leaf 100 of the 9-atom cover, part 47, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf100 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(8, (mkRat 400 3))], [(10, (mkRat 500 3))], [(7, 300)], [(9, (mkRat 800 3))], [(3, (mkRat 400 3))], [(1, (mkRat 800 3))], [(13, 3)], [(5, (mkRat 1600 3))], [(12, (mkRat 19 6))]]
/-- At leaf 101 of the 9-atom cover, part 47, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf101 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(8, (mkRat 400 3))], [(10, (mkRat 500 3))], [(7, 300)], [(9, (mkRat 800 3))], [(3, (mkRat 400 3))], [(11, (mkRat 800 3))], [(5, (mkRat 1600 3))], [(2, (mkRat 1900 3))], [(13, (mkRat 3 2))]]
/-- At leaf 102 of the 9-atom cover, part 47, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf102 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(8, (mkRat 400 3))], [(10, (mkRat 500 3))], [(7, 300)], [(9, (mkRat 800 3))], [(6, (mkRat 400 3))], [(5, (mkRat 1600 3))], [(12, (mkRat 1900 3))], [(11, 800)], [(1, 300)]]
/-- At leaf 103 of the 9-atom cover, part 47, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf103 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(8, (mkRat 400 3))], [(10, (mkRat 500 3))], [(13, 300)], [(9, (mkRat 800 3))], [(6, (mkRat 400 3))], [(12, (mkRat 1400 3))], [(5, (mkRat 1600 3))], [(2, 800)], [(1, 300)]]
/-- At leaf 104 of the 9-atom cover, part 47, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf104 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(4, (mkRat 400 3))], [(10, (mkRat 500 3))], [(9, (mkRat 800 3))], [(6, (mkRat 400 3))], [(13, 300)], [(7, (mkRat 1400 3))], [(5, (mkRat 1600 3))], [(2, 800)], [(1, 300)]]

end LeanGoldbach.CubeRootNinePolytopePart47
