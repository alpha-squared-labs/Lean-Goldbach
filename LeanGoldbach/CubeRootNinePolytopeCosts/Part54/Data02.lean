/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part54.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart54

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Rational coefficient vector 323 for linear forms on the atom exponents in the 9-atom cover, part 54. -/
noncomputable def coordinateRow323 : Fin 9 → ℚ := ![(mkRat 524 13), (mkRat 524 13), (mkRat 524 13), (mkRat (-276) 13), (mkRat (-276) 13), (mkRat (-276) 13), (mkRat 524 13), (mkRat (-276) 13), (mkRat (-276) 13)]
/-- Rational coefficient vector 324 for linear forms on the atom exponents in the 9-atom cover, part 54. -/
noncomputable def coordinateRow324 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0]
/-- Rational coefficient vector 325 for linear forms on the atom exponents in the 9-atom cover, part 54. -/
noncomputable def coordinateRow325 : Fin 9 → ℚ := ![(mkRat (-759) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat (-759) 13)]
/-- Rational coefficient vector 326 for linear forms on the atom exponents in the 9-atom cover, part 54. -/
noncomputable def coordinateRow326 : Fin 9 → ℚ := ![0, 0, (mkRat (-3000) 13), (mkRat 3000 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 327 for linear forms on the atom exponents in the 9-atom cover, part 54. -/
noncomputable def coordinateRow327 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 54 (vector 328). -/
noncomputable def coordinateRow328 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 47 560), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 69 400), (mkRat 69 400), (mkRat 607 2800)]
/-- Rational coefficient vector 329 for linear forms on the atom exponents in the 9-atom cover, part 54. -/
noncomputable def coordinateRow329 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-3200) 13), (mkRat 3200 13), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 54 (vector 330). -/
noncomputable def coordinateRow330 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 179 2000), (mkRat 179 2000), (mkRat 179 2000), (mkRat 179 2000), (mkRat 69 400), (mkRat 69 400), (mkRat 107 500)]
/-- Rational coefficient vector 331 for linear forms on the atom exponents in the 9-atom cover, part 54. -/
noncomputable def coordinateRow331 : Fin 9 → ℚ := ![0, 0, (mkRat (-2800) 13), (mkRat 2800 13), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 54 (vector 332). -/
noncomputable def coordinateRow332 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 17 200), (mkRat 17 200), (mkRat 9 100), (mkRat 7 40), (mkRat 7 40), (mkRat 43 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 54 (vector 333). -/
noncomputable def coordinateRow333 : Fin 9 → ℚ := ![(mkRat 193 4400), (mkRat 193 4400), (mkRat 373 4400), (mkRat 373 4400), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 1100), (mkRat 193 1100), (mkRat 119 550)]
/-- Rational coefficient vector 334 for linear forms on the atom exponents in the 9-atom cover, part 54. -/
noncomputable def coordinateRow334 : Fin 9 → ℚ := ![(mkRat 524 13), (mkRat 524 13), (mkRat 524 13), (mkRat 524 13), (mkRat 524 13), (mkRat (-276) 13), (mkRat (-276) 13), (mkRat (-276) 13), (mkRat (-276) 13)]
/-- Rational coefficient vector 335 for linear forms on the atom exponents in the 9-atom cover, part 54. -/
noncomputable def coordinateRow335 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-4400) 13), (mkRat 4400 13), 0, 0, 0, 0]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex0 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, ![(mkRat (-393) 4), (mkRat (-393) 4), (mkRat (-393) 4), (mkRat (-993) 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4)], coordinateRow15, ![(mkRat 393 5), (mkRat 393 5), (mkRat 393 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat 393 5), (mkRat (-207) 5)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex1 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow16, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, ![(mkRat (-393) 4), (mkRat (-393) 4), (mkRat (-393) 4), (mkRat (-393) 4), (mkRat 807 4), (mkRat 207 4), (mkRat 207 4), (mkRat (-393) 4), (mkRat 207 4)], coordinateRow17, ![(mkRat 393 5), (mkRat 393 5), (mkRat 393 5), (mkRat 393 5), (mkRat 393 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat (-207) 5)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex2 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow7, coordinateRow18, coordinateRow19],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow20, coordinateRow21, coordinateRow22, ![(mkRat 131 2), (mkRat 131 2), (mkRat 131 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat 131 2), (mkRat (-69) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex3 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow7, coordinateRow19, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow20, coordinateRow15, ![(mkRat 131 2), (mkRat 131 2), (mkRat 131 2), (mkRat 331 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2)], coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex4 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow16, coordinateRow19, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow24, coordinateRow17, ![(mkRat 131 2), (mkRat 131 2), (mkRat 131 2), (mkRat 131 2), (mkRat (-269) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat 131 2), (mkRat (-69) 2)], coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex5 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow26, coordinateRow7, coordinateRow18, coordinateRow19],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow27, coordinateRow13, coordinateRow28, coordinateRow21, coordinateRow22, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex6 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow26, coordinateRow7, coordinateRow19, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow27, coordinateRow13, coordinateRow28, coordinateRow15, coordinateRow30, coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex7 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow26, coordinateRow7, coordinateRow31, coordinateRow18],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow27, coordinateRow13, coordinateRow32, coordinateRow21, ![90, -90, 0, 180, 0, 0, 0, -90, 0], coordinateRow33], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex8 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow26, coordinateRow16, coordinateRow19, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow34, coordinateRow13, coordinateRow35, coordinateRow17, coordinateRow30, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex9 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow26, coordinateRow16, coordinateRow19, coordinateRow36],
       ![coordinateRow9, coordinateRow10, coordinateRow37, coordinateRow34, coordinateRow13, coordinateRow35, coordinateRow38, ![-100, 100, 0, 0, 200, 0, 0, -100, 0], coordinateRow39], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex10 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow26, coordinateRow16, coordinateRow40, coordinateRow36],
       ![coordinateRow9, coordinateRow10, coordinateRow37, coordinateRow34, coordinateRow13, coordinateRow41, coordinateRow38, ![150, -150, 0, 0, -300, 0, 0, 150, 0], coordinateRow42], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex11 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow16, coordinateRow19, coordinateRow36],
       ![coordinateRow9, coordinateRow10, coordinateRow37, coordinateRow12, coordinateRow13, coordinateRow24, coordinateRow38, coordinateRow43, coordinateRow39], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex12 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow26, coordinateRow7, coordinateRow18, coordinateRow19, coordinateRow44],
       ![coordinateRow9, coordinateRow45, coordinateRow11, coordinateRow13, coordinateRow46, coordinateRow21, coordinateRow22, coordinateRow29, coordinateRow47], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex13 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow26, coordinateRow7, coordinateRow18, coordinateRow48, coordinateRow44],
       ![coordinateRow9, coordinateRow45, coordinateRow11, coordinateRow13, coordinateRow46, coordinateRow21, coordinateRow33, ![150, -150, 0, 300, 0, 0, 0, -150, 0], coordinateRow49], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex14 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow26, coordinateRow7, coordinateRow19, coordinateRow8, coordinateRow44],
       ![coordinateRow9, coordinateRow45, coordinateRow11, coordinateRow13, coordinateRow46, coordinateRow15, coordinateRow30, coordinateRow23, coordinateRow47], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex15 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow26, coordinateRow7, coordinateRow31, coordinateRow18, coordinateRow48],
       ![coordinateRow9, coordinateRow45, coordinateRow11, coordinateRow13, coordinateRow32, coordinateRow21, coordinateRow50, coordinateRow33, ![(mkRat 993 4), (mkRat 393 4), (mkRat (-207) 4), (mkRat 993 4), (mkRat (-207) 4), (mkRat (-207) 4), (mkRat (-207) 4), (mkRat (-207) 4), (mkRat (-207) 4)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex16 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow51, coordinateRow4, coordinateRow26, coordinateRow16, coordinateRow19, coordinateRow36],
       ![coordinateRow9, coordinateRow52, coordinateRow53, coordinateRow54, coordinateRow13, coordinateRow46, coordinateRow38, ![(mkRat 131 2), (mkRat 331 2), (mkRat (-69) 2), (mkRat 131 2), (mkRat 131 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2)], ![(mkRat (-2979) 10), (mkRat (-1179) 10), (mkRat 621 10), (mkRat (-1179) 10), (mkRat (-1179) 10), (mkRat 621 10), (mkRat 621 10), (mkRat 621 10), (mkRat 621 10)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex17 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow51, coordinateRow4, coordinateRow26, coordinateRow16, coordinateRow40, coordinateRow36],
       ![coordinateRow9, coordinateRow52, coordinateRow53, coordinateRow54, coordinateRow13, coordinateRow41, coordinateRow38, coordinateRow55, coordinateRow42], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex18 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow51, coordinateRow4, coordinateRow26, coordinateRow16, coordinateRow19, coordinateRow8],
       ![coordinateRow9, coordinateRow52, coordinateRow11, coordinateRow54, coordinateRow13, coordinateRow46, ![(mkRat (-4303) 20), (mkRat (-1703) 20), (mkRat 897 20), (mkRat (-4303) 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20)], coordinateRow30, ![(mkRat 993 5), (mkRat 393 5), (mkRat (-207) 5), (mkRat 393 5), (mkRat 393 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat (-207) 5)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex19 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow51, coordinateRow4, coordinateRow26, coordinateRow19, coordinateRow8, coordinateRow44],
       ![coordinateRow9, coordinateRow52, coordinateRow11, coordinateRow56, coordinateRow13, coordinateRow46, coordinateRow30, coordinateRow57, coordinateRow47], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex20 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow51, coordinateRow3, coordinateRow4, coordinateRow26, coordinateRow16, coordinateRow19, coordinateRow36],
       ![coordinateRow9, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow13, ![(mkRat 2317 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20)], coordinateRow38, ![-100, 100, 0, 0, 100, -100, 0, 0, 0], coordinateRow61], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex21 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow51, coordinateRow3, coordinateRow4, coordinateRow26, coordinateRow16, coordinateRow40, coordinateRow36],
       ![coordinateRow9, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow13, coordinateRow41, coordinateRow38, ![150, -150, 0, 0, -150, 150, 0, 0, 0], coordinateRow42], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex22 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow51, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow16, coordinateRow19, coordinateRow36],
       ![coordinateRow9, coordinateRow58, coordinateRow59, coordinateRow12, coordinateRow13, ![(mkRat (-4303) 20), (mkRat 897 20), (mkRat (-1703) 20), (mkRat (-1703) 20), (mkRat 897 20), (mkRat (-1703) 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20)], coordinateRow38, coordinateRow43, coordinateRow61], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex23 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow51, coordinateRow4, coordinateRow26, coordinateRow16, coordinateRow62, coordinateRow19, coordinateRow8],
       ![coordinateRow63, coordinateRow11, coordinateRow64, coordinateRow13, coordinateRow46, coordinateRow65, coordinateRow66, coordinateRow67, ![(mkRat 393 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat 393 5), (mkRat 993 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat (-207) 5)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex24 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow51, coordinateRow4, coordinateRow26, coordinateRow16, coordinateRow62, coordinateRow68, coordinateRow8],
       ![coordinateRow63, coordinateRow11, coordinateRow64, coordinateRow13, coordinateRow46, coordinateRow65, coordinateRow69, coordinateRow70, ![(mkRat (-807) 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat 393 5), (mkRat 1593 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat (-207) 5)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex25 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow51, coordinateRow4, coordinateRow26, coordinateRow16, coordinateRow62, coordinateRow71, coordinateRow68],
       ![coordinateRow63, coordinateRow11, coordinateRow64, coordinateRow13, coordinateRow46, ![-260, 0, 0, -130, 260, 0, 0, 0, 0], coordinateRow69, ![(mkRat 4573 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat (-2227) 20), (mkRat (-9027) 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat 1173 20)], coordinateRow72], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex26 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow51, coordinateRow4, coordinateRow26, coordinateRow73, coordinateRow62, coordinateRow71, coordinateRow68],
       ![coordinateRow63, coordinateRow11, coordinateRow64, ![-140, 0, 0, -70, 140, 0, 0, -70, 70], coordinateRow46, ![220, 0, 0, 110, -220, 0, 0, 0, 0], coordinateRow69, coordinateRow74, coordinateRow72], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex27 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow51, coordinateRow4, coordinateRow26, coordinateRow62, coordinateRow68, coordinateRow8, coordinateRow44],
       ![coordinateRow63, coordinateRow11, coordinateRow56, coordinateRow13, coordinateRow46, coordinateRow69, coordinateRow70, coordinateRow75, coordinateRow76], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex28 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow51, coordinateRow4, coordinateRow26, coordinateRow62, coordinateRow68, coordinateRow44, coordinateRow77],
       ![coordinateRow63, coordinateRow11, coordinateRow56, coordinateRow13, coordinateRow46, coordinateRow69, coordinateRow78, ![(mkRat (-897) 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat 3003 20), (mkRat 4303 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat (-897) 20)], coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex29 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow51, coordinateRow4, coordinateRow26, coordinateRow62, coordinateRow19, coordinateRow8, coordinateRow44],
       ![coordinateRow63, coordinateRow11, coordinateRow56, coordinateRow13, coordinateRow46, coordinateRow66, coordinateRow67, coordinateRow57, coordinateRow76], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex30 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow51, coordinateRow4, coordinateRow26, coordinateRow73, coordinateRow62, coordinateRow68, coordinateRow77],
       ![coordinateRow63, coordinateRow11, coordinateRow56, ![(mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat 1617 10), (mkRat 2317 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-1183) 10), (mkRat 217 10)], coordinateRow46, ![(mkRat 759 10), (mkRat 759 10), (mkRat 759 10), (mkRat (-2541) 10), (mkRat (-3641) 10), (mkRat 759 10), (mkRat 759 10), (mkRat 759 10), (mkRat 759 10)], coordinateRow69, coordinateRow78, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex31 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow51, coordinateRow26, coordinateRow73, coordinateRow62, coordinateRow81, coordinateRow71, coordinateRow68],
       ![coordinateRow63, coordinateRow11, coordinateRow82, coordinateRow46, coordinateRow83, coordinateRow69, ![220, 0, 0, 110, -220, 0, 0, 110, -110], coordinateRow74, coordinateRow72], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex32 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow51, coordinateRow26, coordinateRow73, coordinateRow62, coordinateRow81, coordinateRow68, coordinateRow77],
       ![coordinateRow63, coordinateRow11, coordinateRow82, coordinateRow46, coordinateRow83, coordinateRow69, ![(mkRat 759 10), (mkRat 759 10), (mkRat 759 10), (mkRat (-2541) 10), (mkRat (-3641) 10), (mkRat 759 10), (mkRat 759 10), (mkRat 1859 10), (mkRat (-341) 10)], coordinateRow78, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex33 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow51, coordinateRow4, coordinateRow26, coordinateRow16, coordinateRow62, coordinateRow19, coordinateRow36],
       ![coordinateRow63, coordinateRow84, coordinateRow64, coordinateRow13, coordinateRow46, coordinateRow38, coordinateRow66, ![(mkRat (-269) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat 131 2), (mkRat 531 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2)], ![(mkRat (-1179) 10), (mkRat 621 10), (mkRat 621 10), (mkRat (-1179) 10), (mkRat (-2979) 10), (mkRat 621 10), (mkRat 621 10), (mkRat 621 10), (mkRat 621 10)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex34 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow51, coordinateRow4, coordinateRow26, coordinateRow16, coordinateRow62, coordinateRow85, coordinateRow36],
       ![coordinateRow63, coordinateRow84, coordinateRow64, coordinateRow13, coordinateRow46, coordinateRow38, ![(mkRat 917 20), (mkRat 2317 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20)], ![(mkRat 807 10), (mkRat 207 10), (mkRat 207 10), (mkRat (-393) 10), (mkRat (-1593) 10), (mkRat 207 10), (mkRat 207 10), (mkRat 207 10), (mkRat 207 10)], ![(mkRat (-4779) 20), (mkRat 621 20), (mkRat 621 20), (mkRat (-1179) 20), (mkRat (-1179) 20), (mkRat 621 20), (mkRat 621 20), (mkRat 621 20), (mkRat 621 20)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex35 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow51, coordinateRow4, coordinateRow26, coordinateRow16, coordinateRow62, coordinateRow85, coordinateRow71],
       ![coordinateRow63, coordinateRow84, coordinateRow64, coordinateRow13, coordinateRow46, ![(mkRat (-6903) 20), (mkRat 897 20), (mkRat 897 20), (mkRat (-4303) 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20)], coordinateRow69, coordinateRow86, ![(mkRat 9027 20), (mkRat (-1173) 20), (mkRat (-1173) 20), (mkRat 2227 20), (mkRat 2227 20), (mkRat (-1173) 20), (mkRat (-1173) 20), (mkRat (-1173) 20), (mkRat (-1173) 20)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex36 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow51, coordinateRow4, coordinateRow26, coordinateRow16, coordinateRow85, coordinateRow40, coordinateRow36],
       ![coordinateRow63, coordinateRow84, coordinateRow64, coordinateRow13, coordinateRow41, coordinateRow38, ![120, 120, 0, 0, -120, 0, 0, 0, 0], coordinateRow55, coordinateRow42], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex37 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow51, coordinateRow4, coordinateRow26, coordinateRow73, coordinateRow62, coordinateRow85, coordinateRow71],
       ![coordinateRow63, coordinateRow84, coordinateRow64, ![(mkRat (-3717) 20), (mkRat 483 20), (mkRat 483 20), (mkRat (-2317) 20), (mkRat 483 20), (mkRat 483 20), (mkRat 483 20), (mkRat (-917) 20), (mkRat 1883 20)], coordinateRow46, ![(mkRat 5841 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat 3641 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20)], coordinateRow69, coordinateRow86, coordinateRow87], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex38 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow51, coordinateRow26, coordinateRow73, coordinateRow62, coordinateRow85, coordinateRow81, coordinateRow71],
       ![coordinateRow63, coordinateRow84, ![(mkRat (-1883) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat 917 20)], coordinateRow46, coordinateRow83, coordinateRow69, coordinateRow86, ![(mkRat 5841 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat 3641 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat 1441 20), (mkRat (-2959) 20)], coordinateRow87], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex39 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow26, coordinateRow73, coordinateRow62, coordinateRow85, coordinateRow81, coordinateRow71, coordinateRow68],
       ![coordinateRow63, coordinateRow88, coordinateRow46, coordinateRow83, coordinateRow69, coordinateRow89, ![(mkRat 1441 10), (mkRat (-759) 10), (mkRat (-759) 10), (mkRat 1441 10), (mkRat (-759) 10), (mkRat (-759) 10), (mkRat (-759) 10), (mkRat 1441 10), (mkRat (-759) 10)], ![(mkRat (-4573) 20), (mkRat (-1173) 20), (mkRat (-1173) 20), (mkRat (-4573) 20), (mkRat 2227 20), (mkRat (-1173) 20), (mkRat (-1173) 20), (mkRat 2227 20), (mkRat 2227 20)], ![(mkRat 1076 5), (mkRat 276 5), (mkRat 276 5), (mkRat 276 5), (mkRat 276 5), (mkRat 276 5), (mkRat 276 5), (mkRat (-524) 5), (mkRat (-524) 5)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex40 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow26, coordinateRow73, coordinateRow62, coordinateRow85, coordinateRow81, coordinateRow68, coordinateRow77],
       ![coordinateRow63, coordinateRow88, coordinateRow46, coordinateRow83, coordinateRow69, coordinateRow89, ![(mkRat (-759) 5), (mkRat (-759) 5), (mkRat (-759) 5), (mkRat (-759) 5), (mkRat 341 5), (mkRat (-759) 5), (mkRat (-759) 5), (mkRat 1441 5), (mkRat 341 5)], coordinateRow78, ![(mkRat 5649 20), (mkRat 1449 20), (mkRat 1449 20), (mkRat 5649 20), (mkRat (-2751) 20), (mkRat 1449 20), (mkRat 1449 20), (mkRat (-2751) 20), (mkRat (-2751) 20)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex41 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow26, coordinateRow73, coordinateRow62, coordinateRow85, coordinateRow90, coordinateRow68, coordinateRow77],
       ![coordinateRow63, coordinateRow88, coordinateRow46, coordinateRow83, coordinateRow69, ![0, 0, 0, -120, -120, 0, 0, 120, 0], ![(mkRat 759 10), (mkRat 759 10), (mkRat 759 10), (mkRat 759 10), (mkRat (-341) 10), (mkRat 759 10), (mkRat 759 10), (mkRat (-1441) 10), (mkRat (-341) 10)], coordinateRow78, coordinateRow91], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex42 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow92, coordinateRow2, coordinateRow4, coordinateRow26, coordinateRow62, coordinateRow68, coordinateRow8, coordinateRow44],
       ![coordinateRow93, coordinateRow94, coordinateRow11, coordinateRow13, coordinateRow46, coordinateRow69, coordinateRow70, coordinateRow75, coordinateRow95], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex43 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow92, coordinateRow2, coordinateRow4, coordinateRow26, coordinateRow62, coordinateRow68, coordinateRow44, coordinateRow77],
       ![coordinateRow93, coordinateRow94, coordinateRow11, coordinateRow13, coordinateRow46, coordinateRow69, coordinateRow78, ![(mkRat (-897) 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat 403 20), (mkRat 1703 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat 1703 20), (mkRat (-897) 20)], coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex44 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow92, coordinateRow2, coordinateRow4, coordinateRow26, coordinateRow62, coordinateRow19, coordinateRow8, coordinateRow44],
       ![coordinateRow93, coordinateRow94, coordinateRow11, coordinateRow13, coordinateRow46, coordinateRow66, coordinateRow67, coordinateRow57, coordinateRow95], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex45 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow92, coordinateRow2, coordinateRow4, coordinateRow26, coordinateRow73, coordinateRow62, coordinateRow68, coordinateRow77],
       ![coordinateRow93, coordinateRow94, coordinateRow11, coordinateRow82, coordinateRow46, ![(mkRat 759 10), (mkRat 759 10), (mkRat 759 10), (mkRat (-341) 10), (mkRat (-1441) 10), (mkRat 759 10), (mkRat 759 10), (mkRat (-1441) 10), (mkRat 759 10)], coordinateRow69, coordinateRow78, coordinateRow91], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex46 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow92, coordinateRow2, coordinateRow26, coordinateRow73, coordinateRow62, coordinateRow90, coordinateRow68, coordinateRow77],
       ![coordinateRow93, coordinateRow94, coordinateRow88, coordinateRow46, coordinateRow83, coordinateRow69, ![(mkRat 759 10), (mkRat 759 10), (mkRat 759 10), (mkRat (-341) 10), (mkRat (-1441) 10), (mkRat 759 10), (mkRat 759 10), (mkRat (-341) 10), (mkRat (-341) 10)], coordinateRow78, coordinateRow91], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex47 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow92, coordinateRow2, coordinateRow4, coordinateRow26, coordinateRow7, coordinateRow18, coordinateRow19, coordinateRow44],
       ![coordinateRow93, coordinateRow96, coordinateRow11, coordinateRow13, coordinateRow46, coordinateRow21, ![-120, -120, 0, 120, 0, 0, 0, 0, 0], ![0, 200, 0, -100, 0, 0, 0, 0, 0], coordinateRow95], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex48 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow92, coordinateRow2, coordinateRow4, coordinateRow26, coordinateRow7, coordinateRow18, coordinateRow48, coordinateRow44],
       ![coordinateRow93, coordinateRow96, coordinateRow11, coordinateRow13, coordinateRow46, coordinateRow21, coordinateRow33, ![0, -300, 0, 150, 0, 0, 0, 0, 0], coordinateRow49], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex49 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow92, coordinateRow2, coordinateRow4, coordinateRow26, coordinateRow7, coordinateRow19, coordinateRow8, coordinateRow44],
       ![coordinateRow93, coordinateRow96, coordinateRow11, coordinateRow13, coordinateRow46, ![-140, -140, 0, 0, 140, 0, 0, 0, 0], coordinateRow30, ![120, 120, 0, -120, 0, 0, 0, 0, 0], coordinateRow95], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex50 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow92, coordinateRow2, coordinateRow4, coordinateRow26, coordinateRow7, coordinateRow31, coordinateRow18, coordinateRow48],
       ![coordinateRow93, coordinateRow96, coordinateRow11, coordinateRow13, coordinateRow32, coordinateRow21, coordinateRow50, coordinateRow33, ![(mkRat 393 4), (mkRat (-207) 4), (mkRat (-207) 4), (mkRat 393 4), (mkRat (-207) 4), (mkRat (-207) 4), (mkRat (-207) 4), (mkRat 393 4), (mkRat (-207) 4)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex51 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow113, coordinateRow114, coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow121],
       ![coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow128, ![161, 161, 161, (mkRat (-2317) 3), 161, (mkRat (-917) 3), 161, 161, 161], coordinateRow129], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex52 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow113, coordinateRow114, coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow121, coordinateRow130],
       ![coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow125, coordinateRow126, coordinateRow127, ![(mkRat 299 2), (mkRat 299 2), (mkRat 299 2), (mkRat (-4303) 6), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2)], coordinateRow131, ![-207, -207, -207, 993, -207, 393, -207, -207, -207]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex53 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow113, coordinateRow114, coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow132, coordinateRow121, coordinateRow130],
       ![coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow125, coordinateRow126, ![(mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-993) 2), (mkRat (-993) 2), (mkRat 207 2), (mkRat 207 2), (mkRat 807 2), (mkRat 207 2)], ![-161, -161, -161, (mkRat 2317 3), (mkRat 917 3), -161, -161, -161, -161], coordinateRow131, coordinateRow133], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex54 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow113, coordinateRow114, coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow119, coordinateRow134, coordinateRow120, coordinateRow121],
       ![coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow125, coordinateRow135, coordinateRow128, ![(mkRat 1700 3), 0, 0, 0, (mkRat 1700 3), 0, 0, (mkRat (-1700) 3), 0], ![(mkRat (-917) 3), 161, 161, (mkRat (-2317) 3), (mkRat (-917) 3), (mkRat (-917) 3), 161, (mkRat 1883 3), 161], coordinateRow129], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex55 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow113, coordinateRow114, coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow119, coordinateRow134, coordinateRow121, coordinateRow136],
       ![coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow125, coordinateRow135, coordinateRow128, ![(mkRat 4573 12), (mkRat 391 4), (mkRat 391 4), (mkRat (-5627) 12), (mkRat 4573 12), (mkRat (-2227) 12), (mkRat 391 4), (mkRat (-2227) 12), (mkRat 391 4)], coordinateRow137, ![(mkRat 1179 4), (mkRat (-621) 4), (mkRat (-621) 4), (mkRat 2979 4), (mkRat 1179 4), (mkRat 1179 4), (mkRat (-621) 4), (mkRat (-2421) 4), (mkRat (-621) 4)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex56 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow113, coordinateRow114, coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow119, coordinateRow121, coordinateRow130, coordinateRow136],
       ![coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow125, coordinateRow135, ![(mkRat 3497 6), (mkRat 299 2), (mkRat 299 2), (mkRat (-4303) 6), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2)], coordinateRow137, ![-807, -207, -207, 993, -807, 393, -207, 393, -207], ![900, 0, 0, 0, 900, 0, 0, -900, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex57 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow113, coordinateRow114, coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow132, coordinateRow121, coordinateRow130, coordinateRow136],
       ![coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow125, coordinateRow138, ![(mkRat (-1883) 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 2317 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2)], ![(mkRat (-2489) 12), (mkRat 437 4), (mkRat 437 4), (mkRat (-13889) 12), (mkRat 437 4), (mkRat 437 4), (mkRat 437 4), (mkRat 5111 12), (mkRat 437 4)], coordinateRow133, ![(mkRat 1179 4), (mkRat (-621) 4), (mkRat (-621) 4), (mkRat 2979 4), (mkRat 2979 4), (mkRat (-621) 4), (mkRat (-621) 4), (mkRat (-2421) 4), (mkRat (-621) 4)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex58 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow113, coordinateRow114, coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow132, coordinateRow130, coordinateRow139, coordinateRow136],
       ![coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow125, coordinateRow138, coordinateRow140, coordinateRow133, ![(mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 8041 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-2959) 6), (mkRat (-253) 2)], coordinateRow141], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex59 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow113, coordinateRow114, coordinateRow115, coordinateRow116, coordinateRow132, coordinateRow121, coordinateRow142, coordinateRow130, coordinateRow136],
       ![coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow143, ![-161, (mkRat 917 3), -161, (mkRat 917 3), -161, -161, -161, (mkRat 917 3), -161], ![(mkRat (-2489) 6), (mkRat (-2489) 6), (mkRat 437 2), (mkRat (-6289) 6), (mkRat 437 2), (mkRat 437 2), (mkRat 437 2), (mkRat 437 2), (mkRat 437 2)], coordinateRow144, coordinateRow133, ![(mkRat 1179 2), (mkRat 1179 2), (mkRat (-621) 2), (mkRat 1179 2), (mkRat 1179 2), (mkRat (-621) 2), (mkRat (-621) 2), (mkRat (-621) 2), (mkRat (-621) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex60 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow113, coordinateRow114, coordinateRow115, coordinateRow116, coordinateRow132, coordinateRow142, coordinateRow130, coordinateRow139, coordinateRow136],
       ![coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow143, coordinateRow140, coordinateRow144, coordinateRow133, ![(mkRat 1441 3), (mkRat 1441 3), -253, (mkRat 3641 3), -253, -253, -253, -253, -253], coordinateRow141], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex61 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow113, coordinateRow114, coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow145, coordinateRow119, coordinateRow134, coordinateRow136],
       ![coordinateRow122, coordinateRow146, coordinateRow124, coordinateRow125, coordinateRow135, coordinateRow147, coordinateRow128, ![(mkRat 391 4), (mkRat 391 4), (mkRat 391 4), (mkRat (-3009) 4), (mkRat 4573 12), (mkRat (-2227) 12), (mkRat 391 4), (mkRat 391 4), (mkRat 391 4)], ![(mkRat (-621) 4), (mkRat (-621) 4), (mkRat (-621) 4), (mkRat 1179 4), (mkRat 1179 4), (mkRat 1179 4), (mkRat (-621) 4), (mkRat (-621) 4), (mkRat (-621) 4)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex62 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow113, coordinateRow114, coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow145, coordinateRow119, coordinateRow130, coordinateRow136],
       ![coordinateRow122, coordinateRow146, coordinateRow124, coordinateRow125, coordinateRow135, coordinateRow147, ![(mkRat 299 2), (mkRat 299 2), (mkRat 299 2), (mkRat (-2301) 2), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2)], ![-207, -207, -207, 1593, -807, 393, -207, -207, -207], coordinateRow141], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex63 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow113, coordinateRow114, coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow145, coordinateRow130, coordinateRow148, coordinateRow136],
       ![coordinateRow122, coordinateRow146, coordinateRow124, coordinateRow125, coordinateRow135, ![(mkRat 807 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-993) 2), (mkRat 207 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 207 2)], coordinateRow133, ![-161, -161, -161, 1239, -161, -161, -161, -161, -161], coordinateRow141], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex64 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow113, coordinateRow114, coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow130, coordinateRow148, coordinateRow139, coordinateRow136],
       ![coordinateRow122, coordinateRow146, coordinateRow124, coordinateRow125, coordinateRow138, coordinateRow133, coordinateRow149, ![(mkRat (-2959) 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 3641 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2)], coordinateRow141], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex65 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow113, coordinateRow114, coordinateRow115, coordinateRow116, coordinateRow142, coordinateRow130, coordinateRow148, coordinateRow139, coordinateRow136],
       ![coordinateRow122, coordinateRow146, coordinateRow124, coordinateRow143, coordinateRow144, coordinateRow133, coordinateRow149, ![-253, (mkRat 1441 3), -253, (mkRat 1441 3), -253, -253, -253, (mkRat 1441 3), -253], coordinateRow141], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex66 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow153, coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow157, coordinateRow158, coordinateRow159, coordinateRow160, coordinateRow161],
       ![coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow165, coordinateRow166, coordinateRow167, ![(mkRat (-2200) 27), 0, 0, (mkRat 2200 27), (mkRat 2200 27), 0, 0, (mkRat (-2200) 27), 0], coordinateRow168, ![(mkRat (-131) 3), 23, 23, (mkRat (-331) 3), (mkRat (-331) 3), 23, 23, (mkRat 269 3), 23]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex67 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow153, coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow157, coordinateRow158, coordinateRow159, coordinateRow160, coordinateRow169],
       ![coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow165, coordinateRow166, coordinateRow167, coordinateRow170, coordinateRow171, ![(mkRat 1048 27), (mkRat (-184) 9), (mkRat (-184) 9), (mkRat 2648 27), (mkRat 2648 27), (mkRat (-184) 9), (mkRat (-184) 9), (mkRat (-2152) 27), (mkRat (-184) 9)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow153, coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow157, coordinateRow158, coordinateRow172, coordinateRow160, coordinateRow161],
       ![coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow165, coordinateRow166, ![(mkRat (-800) 9), 0, 0, (mkRat 800 9), 0, (mkRat 800 9), 0, (mkRat (-800) 9), 0], ![(mkRat 2000 27), 0, 0, (mkRat (-2000) 27), (mkRat (-2000) 27), 0, 0, (mkRat 2000 27), 0], coordinateRow168, coordinateRow173], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow153, coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow157, coordinateRow158, coordinateRow160, coordinateRow174, coordinateRow175],
       ![coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow165, coordinateRow176, coordinateRow167, coordinateRow177, ![(mkRat 413 3), (mkRat (-161) 9), (mkRat (-161) 9), (mkRat (-161) 9), (mkRat (-161) 9), (mkRat (-161) 9), (mkRat (-161) 9), (mkRat 917 27), (mkRat (-161) 9)], ![(mkRat 131 3), -23, -23, (mkRat 331 3), (mkRat 331 3), -23, -23, (mkRat (-269) 3), -23]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow153, coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow157, coordinateRow158, coordinateRow160, coordinateRow175, coordinateRow169],
       ![coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow165, coordinateRow176, coordinateRow167, coordinateRow171, coordinateRow178, ![(mkRat (-472) 3), (mkRat 184 9), (mkRat 184 9), (mkRat 184 9), (mkRat 184 9), (mkRat 184 9), (mkRat 184 9), (mkRat (-1048) 27), (mkRat 184 9)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow153, coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow157, coordinateRow158, coordinateRow172, coordinateRow160, coordinateRow174],
       ![coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow165, coordinateRow176, ![(mkRat 524 9), (mkRat (-92) 3), (mkRat (-92) 3), (mkRat 1324 9), (mkRat 524 9), (mkRat 524 9), (mkRat (-92) 3), (mkRat (-1076) 9), (mkRat (-92) 3)], ![(mkRat (-1310) 27), (mkRat 230 9), (mkRat 230 9), (mkRat (-3310) 27), (mkRat (-3310) 27), (mkRat 230 9), (mkRat 230 9), (mkRat 2690 27), (mkRat 230 9)], coordinateRow177, coordinateRow179], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow153, coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow157, coordinateRow172, coordinateRow160, coordinateRow161, coordinateRow180],
       ![coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow165, coordinateRow181, coordinateRow182, coordinateRow168, coordinateRow173, ![(mkRat 2200 27), 0, 0, (mkRat (-2200) 27), 0, (mkRat (-2200) 27), 0, (mkRat 2200 27), 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex73 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow153, coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow157, coordinateRow172, coordinateRow160, coordinateRow174, coordinateRow180],
       ![coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow165, coordinateRow181, coordinateRow182, coordinateRow177, coordinateRow179, ![(mkRat (-1441) 27), (mkRat 253 9), (mkRat 253 9), (mkRat (-3641) 27), (mkRat (-1441) 27), (mkRat (-1441) 27), (mkRat 253 9), (mkRat 2959 27), (mkRat 253 9)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow153, coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow157, coordinateRow183, coordinateRow158, coordinateRow159, coordinateRow169],
       ![coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow184, coordinateRow166, coordinateRow185, coordinateRow167, coordinateRow170, ![(mkRat 2096 27), (mkRat 2096 27), (mkRat (-368) 9), (mkRat 2096 27), (mkRat 2096 27), (mkRat (-368) 9), (mkRat (-368) 9), (mkRat (-368) 9), (mkRat (-368) 9)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow153, coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow157, coordinateRow183, coordinateRow158, coordinateRow175, coordinateRow169],
       ![coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow184, coordinateRow176, coordinateRow185, coordinateRow167, coordinateRow178, coordinateRow186], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow153, coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow158, coordinateRow187, coordinateRow160, coordinateRow174, coordinateRow175],
       ![coordinateRow162, coordinateRow163, coordinateRow188, coordinateRow165, coordinateRow167, coordinateRow189, coordinateRow177, ![(mkRat 1400 27), 0, 0, (mkRat (-2800) 27), 0, 0, 0, (mkRat 1400 27), 0], ![(mkRat (-200) 3), 0, 0, 0, (mkRat 400 3), 0, 0, (mkRat (-200) 3), 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex77 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow153, coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow158, coordinateRow187, coordinateRow160, coordinateRow175, coordinateRow169],
       ![coordinateRow162, coordinateRow163, coordinateRow188, coordinateRow165, coordinateRow167, coordinateRow189, ![(mkRat (-400) 9), (mkRat 800 9), 0, (mkRat (-800) 9), 0, 0, 0, (mkRat 400 9), 0], coordinateRow190, ![(mkRat (-1600) 27), 0, 0, (mkRat 3200 27), 0, 0, 0, (mkRat (-1600) 27), 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex78 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow153, coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow158, coordinateRow187, coordinateRow191, coordinateRow175, coordinateRow169],
       ![coordinateRow162, coordinateRow163, coordinateRow188, coordinateRow165, coordinateRow167, coordinateRow192, ![(mkRat 2200 27), (mkRat (-4400) 27), 0, (mkRat 4400 27), 0, 0, 0, (mkRat (-2200) 27), 0], coordinateRow190, coordinateRow186], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex79 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow153, coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow158, coordinateRow187, coordinateRow172, coordinateRow160, coordinateRow174],
       ![coordinateRow162, coordinateRow163, coordinateRow188, coordinateRow165, ![(mkRat (-800) 9), 0, 0, 0, (mkRat 800 9), (mkRat 800 9), 0, (mkRat (-800) 9), 0], coordinateRow189, ![(mkRat 2000 27), 0, 0, 0, (mkRat (-4000) 27), 0, 0, (mkRat 2000 27), 0], coordinateRow177, coordinateRow193], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex80 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow153, coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow183, coordinateRow158, coordinateRow191, coordinateRow175, coordinateRow169],
       ![coordinateRow162, coordinateRow163, coordinateRow188, coordinateRow184, coordinateRow185, coordinateRow167, ![(mkRat 3641 27), (mkRat (-253) 9), (mkRat (-253) 9), (mkRat 3641 27), (mkRat (-253) 9), (mkRat (-253) 9), (mkRat (-253) 9), (mkRat (-253) 9), (mkRat (-253) 9)], coordinateRow190, coordinateRow186], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex81 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow153, coordinateRow154, coordinateRow156, coordinateRow158, coordinateRow187, coordinateRow160, coordinateRow194, coordinateRow174, coordinateRow175],
       ![coordinateRow195, coordinateRow163, coordinateRow165, coordinateRow167, coordinateRow196, coordinateRow177, coordinateRow197, ![(mkRat 161 18), (mkRat 161 18), (mkRat 161 18), (mkRat (-2639) 18), (mkRat 161 18), (mkRat 161 18), (mkRat 161 18), (mkRat 1883 54), (mkRat 1883 54)], ![(mkRat (-23) 2), (mkRat (-23) 2), (mkRat (-23) 2), (mkRat 331 6), (mkRat 731 6), (mkRat (-23) 2), (mkRat (-23) 2), (mkRat (-269) 6), (mkRat (-269) 6)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex82 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow153, coordinateRow154, coordinateRow156, coordinateRow158, coordinateRow187, coordinateRow160, coordinateRow194, coordinateRow198, coordinateRow175],
       ![coordinateRow195, coordinateRow163, coordinateRow165, coordinateRow167, coordinateRow196, coordinateRow177, ![118, (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat 662 9), (mkRat (-538) 9)], ![(mkRat (-92) 9), (mkRat (-92) 9), (mkRat (-92) 9), (mkRat 1508 9), (mkRat (-92) 9), (mkRat (-92) 9), (mkRat (-92) 9), (mkRat (-1076) 27), (mkRat (-1076) 27)], coordinateRow190], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex83 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow153, coordinateRow154, coordinateRow156, coordinateRow158, coordinateRow187, coordinateRow160, coordinateRow198, coordinateRow175, coordinateRow169],
       ![coordinateRow195, coordinateRow163, coordinateRow165, coordinateRow167, coordinateRow196, ![(mkRat 262 9), (mkRat 662 9), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat 662 9), (mkRat (-538) 9)], coordinateRow199, coordinateRow190, ![(mkRat (-472) 3), (mkRat 184 9), (mkRat 184 9), (mkRat 184 9), (mkRat 184 9), (mkRat 184 9), (mkRat 184 9), (mkRat (-2648) 27), (mkRat 2152 27)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex84 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow153, coordinateRow154, coordinateRow156, coordinateRow158, coordinateRow187, coordinateRow198, coordinateRow191, coordinateRow175, coordinateRow169],
       ![coordinateRow195, coordinateRow163, coordinateRow165, coordinateRow167, coordinateRow192, coordinateRow199, ![(mkRat (-1441) 27), (mkRat (-3641) 27), (mkRat 253 9), (mkRat 253 9), (mkRat 253 9), (mkRat 253 9), (mkRat 253 9), (mkRat (-3641) 27), (mkRat 2959 27)], coordinateRow190, coordinateRow186], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex85 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow153, coordinateRow154, coordinateRow156, coordinateRow158, coordinateRow187, coordinateRow172, coordinateRow160, coordinateRow194, coordinateRow174],
       ![coordinateRow195, coordinateRow163, coordinateRow165, ![(mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat 662 9), (mkRat 662 9), (mkRat 662 9), (mkRat (-46) 3), (mkRat (-538) 9), (mkRat (-538) 9)], coordinateRow196, ![(mkRat 115 9), (mkRat 115 9), (mkRat 115 9), (mkRat (-1655) 27), (mkRat (-3655) 27), (mkRat 115 9), (mkRat 115 9), (mkRat 1345 27), (mkRat 1345 27)], coordinateRow177, coordinateRow197, coordinateRow193], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex86 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow153, coordinateRow154, coordinateRow156, coordinateRow183, coordinateRow158, coordinateRow198, coordinateRow191, coordinateRow175, coordinateRow169],
       ![coordinateRow195, coordinateRow163, coordinateRow184, coordinateRow185, coordinateRow167, coordinateRow199, ![0, 0, 0, 0, 0, 0, 0, (mkRat (-2200) 27), (mkRat 2200 27)], coordinateRow190, coordinateRow186], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 87 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex87 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow153, coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow172, coordinateRow160, coordinateRow194, coordinateRow174, coordinateRow180],
       ![coordinateRow200, coordinateRow163, coordinateRow164, coordinateRow165, coordinateRow182, coordinateRow177, coordinateRow201, ![(mkRat (-322) 9), (mkRat (-322) 9), (mkRat (-322) 9), (mkRat 1834 27), (mkRat 826 3), (mkRat 4634 27), (mkRat (-322) 9), (mkRat (-6566) 27), (mkRat (-322) 9)], ![(mkRat 253 9), (mkRat 253 9), (mkRat 253 9), (mkRat (-3641) 27), (mkRat (-3641) 27), (mkRat (-3641) 27), (mkRat 253 9), (mkRat 5159 27), (mkRat 253 9)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 88 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex88 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow153, coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow172, coordinateRow160, coordinateRow194, coordinateRow202, coordinateRow180],
       ![coordinateRow200, coordinateRow163, coordinateRow164, coordinateRow165, coordinateRow182, coordinateRow177, ![(mkRat 331 3), -23, -23, (mkRat 131 3), (mkRat 131 3), -23, -23, -23, -23], ![(mkRat 46 3), (mkRat 46 3), (mkRat 46 3), (mkRat (-262) 9), -118, (mkRat (-662) 9), (mkRat 46 3), (mkRat 938 9), (mkRat 46 3)], coordinateRow203], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 89 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex89 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow153, coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow172, coordinateRow160, coordinateRow161, coordinateRow202, coordinateRow180],
       ![coordinateRow200, coordinateRow163, coordinateRow164, coordinateRow165, coordinateRow182, coordinateRow168, coordinateRow173, ![(mkRat 800 9), 0, 0, 0, (mkRat (-800) 9), (mkRat (-800) 9), 0, (mkRat 800 9), 0], coordinateRow203], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 90 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex90 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow153, coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow187, coordinateRow172, coordinateRow160, coordinateRow194, coordinateRow174],
       ![coordinateRow200, coordinateRow163, ![(mkRat 46 3), (mkRat 46 3), (mkRat 46 3), (mkRat (-662) 9), (mkRat (-662) 9), (mkRat (-662) 9), (mkRat 46 3), (mkRat 538 9), (mkRat 538 9)], coordinateRow165, ![-23, -23, -23, (mkRat 331 3), (mkRat 331 3), (mkRat 331 3), -23, (mkRat (-469) 3), -23], coordinateRow182, coordinateRow177, coordinateRow201, coordinateRow193], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 91 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex91 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow208, coordinateRow209, coordinateRow210, coordinateRow211, coordinateRow212, coordinateRow213, coordinateRow214, ![(mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 2 25), (mkRat 23 150), (mkRat 23 150), (mkRat 23 100)], coordinateRow215],
       ![coordinateRow216, coordinateRow217, coordinateRow218, coordinateRow219, coordinateRow220, coordinateRow221, coordinateRow222, ![-93, -93, 207, 207, -93, 507, -93, -93, -93], ![(mkRat 310 3), (mkRat 310 3), -230, -230, -230, -230, (mkRat 310 3), (mkRat 310 3), (mkRat 310 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 92 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex92 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow208, coordinateRow209, coordinateRow210, coordinateRow211, coordinateRow212, coordinateRow213, coordinateRow214, coordinateRow223, coordinateRow215],
       ![coordinateRow216, coordinateRow217, coordinateRow218, coordinateRow219, coordinateRow220, coordinateRow221, ![(mkRat (-217) 3), (mkRat (-217) 3), 161, (mkRat (-917) 3), (mkRat 1183 3), (mkRat 1183 3), (mkRat (-217) 3), (mkRat (-217) 3), (mkRat (-217) 3)], ![(mkRat 248 3), (mkRat 248 3), -184, -184, (mkRat 248 3), (mkRat (-1352) 3), (mkRat 248 3), (mkRat 248 3), (mkRat 248 3)], coordinateRow224], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 93 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex93 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow208, coordinateRow209, coordinateRow210, coordinateRow211, coordinateRow212, coordinateRow213, coordinateRow225, coordinateRow223, coordinateRow215],
       ![coordinateRow216, coordinateRow217, coordinateRow218, coordinateRow219, coordinateRow220, ![(mkRat (-341) 3), (mkRat (-341) 3), (mkRat (-341) 3), (mkRat (-341) 3), (mkRat 1859 3), (mkRat 1859 3), (mkRat (-341) 3), (mkRat (-341) 3), (mkRat (-341) 3)], ![124, 124, -276, 524, -676, -676, 124, 124, 124], coordinateRow226, coordinateRow224], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 94 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex94 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow208, coordinateRow209, coordinateRow210, coordinateRow211, coordinateRow212, coordinateRow227, coordinateRow225, coordinateRow223, coordinateRow215],
       ![coordinateRow216, coordinateRow217, ![(mkRat 124 3), (mkRat 124 3), (mkRat 124 3), (mkRat 124 3), (mkRat 124 3), (mkRat 124 3), (mkRat 124 3), (mkRat (-676) 3), (mkRat 124 3)], coordinateRow219, coordinateRow220, ![(mkRat 155 3), (mkRat 155 3), (mkRat 155 3), (mkRat 155 3), (mkRat (-845) 3), (mkRat (-845) 3), (mkRat 155 3), (mkRat 155 3), (mkRat 155 3)], coordinateRow228, coordinateRow226, coordinateRow224], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 95 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex95 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow208, coordinateRow209, coordinateRow211, coordinateRow212, ![(mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 125), (mkRat 79 500), (mkRat 117 500)], coordinateRow227, coordinateRow225, coordinateRow223, coordinateRow215],
       ![coordinateRow216, ![(mkRat 124 3), (mkRat 124 3), (mkRat 124 3), (mkRat 124 3), (mkRat 124 3), (mkRat 124 3), -92, -92, (mkRat 124 3)], coordinateRow219, coordinateRow220, ![(mkRat (-155) 3), (mkRat (-155) 3), (mkRat (-155) 3), (mkRat (-155) 3), (mkRat (-155) 3), (mkRat (-155) 3), (mkRat (-155) 3), (mkRat 845 3), (mkRat (-155) 3)], ![(mkRat 310 3), (mkRat 310 3), (mkRat 310 3), (mkRat 310 3), -230, -230, (mkRat 310 3), -230, (mkRat 310 3)], coordinateRow228, coordinateRow226, coordinateRow224], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 96 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex96 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow229, coordinateRow230, coordinateRow231, coordinateRow232, coordinateRow233, coordinateRow234, coordinateRow235, coordinateRow236, coordinateRow237],
       ![coordinateRow238, coordinateRow239, coordinateRow240, coordinateRow241, coordinateRow242, coordinateRow243, coordinateRow244, coordinateRow245, ![(mkRat 655 6), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat 1655 6), (mkRat (-115) 2), (mkRat (-115) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 97 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex97 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow229, coordinateRow230, coordinateRow231, coordinateRow232, coordinateRow233, coordinateRow234, coordinateRow235, coordinateRow246, coordinateRow237],
       ![coordinateRow238, coordinateRow239, coordinateRow240, coordinateRow241, coordinateRow242, coordinateRow243, coordinateRow247, coordinateRow248, coordinateRow249], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 98 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex98 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow229, coordinateRow230, coordinateRow231, coordinateRow232, coordinateRow233, coordinateRow234, coordinateRow246, coordinateRow237, coordinateRow250],
       ![coordinateRow238, coordinateRow239, coordinateRow240, coordinateRow241, coordinateRow242, ![(mkRat 655 4), (mkRat 655 4), (mkRat 655 4), (mkRat 1655 4), (mkRat (-345) 4), (mkRat (-345) 4), (mkRat (-345) 4), (mkRat (-345) 4), (mkRat (-345) 4)], coordinateRow251, coordinateRow249, ![(mkRat (-2227) 12), (mkRat (-2227) 12), (mkRat (-3009) 4), (mkRat 391 4), (mkRat 391 4), (mkRat 391 4), (mkRat 391 4), (mkRat 391 4), (mkRat 391 4)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 99 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex99 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow229, coordinateRow230, coordinateRow231, coordinateRow232, coordinateRow233, ![(mkRat 89 2200), (mkRat 83 1100), (mkRat 83 1100), (mkRat 83 1100), (mkRat 43 550), (mkRat 43 550), (mkRat 169 1100), (mkRat 169 1100), (mkRat 593 2200)], coordinateRow246, coordinateRow237, coordinateRow250],
       ![coordinateRow238, coordinateRow239, coordinateRow240, coordinateRow241, ![(mkRat 655 3), (mkRat 655 3), (mkRat 655 3), (mkRat 655 3), (mkRat 655 3), -115, -115, -115, -115], ![(mkRat (-1441) 6), (mkRat (-1441) 6), (mkRat (-1441) 6), (mkRat (-3641) 6), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2)], coordinateRow251, coordinateRow249, ![0, 0, (mkRat (-1700) 3), (mkRat 1700 3), 0, 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 100 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex100 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow229, coordinateRow230, coordinateRow231, coordinateRow232, ![(mkRat 17 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 59 400), (mkRat 31 200), (mkRat 107 400)], coordinateRow233, coordinateRow234, coordinateRow235, coordinateRow236],
       ![coordinateRow238, coordinateRow239, coordinateRow240, ![(mkRat 655 6), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat 655 6), (mkRat 655 6), (mkRat (-115) 2)], ![(mkRat (-262) 3), 46, 46, 46, 46, 46, (mkRat (-662) 3), 46, 46], coordinateRow242, coordinateRow243, coordinateRow244, ![(mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, -92, (mkRat 524 3), -92, -92]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 101 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex101 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow259, coordinateRow260, coordinateRow261, coordinateRow262, coordinateRow263, coordinateRow264],
       ![coordinateRow265, coordinateRow266, coordinateRow267, coordinateRow268, coordinateRow269, coordinateRow270, ![(mkRat 262 17), (mkRat 662 17), (mkRat 662 17), (mkRat (-138) 17), (mkRat (-138) 17), (mkRat (-138) 17), (mkRat (-138) 17), (mkRat (-138) 17), (mkRat (-138) 17)], coordinateRow271, ![(mkRat 655 34), (mkRat (-345) 34), (mkRat (-345) 34), (mkRat (-345) 34), (mkRat (-345) 34), (mkRat (-345) 34), (mkRat 1655 34), (mkRat (-345) 34), (mkRat (-345) 34)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 102 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex102 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow259, coordinateRow260, coordinateRow261, coordinateRow263, coordinateRow272, coordinateRow264],
       ![coordinateRow265, coordinateRow266, coordinateRow267, coordinateRow268, coordinateRow269, ![(mkRat 786 17), (mkRat 786 17), (mkRat 3186 17), (mkRat (-414) 17), (mkRat (-414) 17), (mkRat (-414) 17), (mkRat (-414) 17), (mkRat (-414) 17), (mkRat (-414) 17)], coordinateRow271, ![(mkRat (-1703) 34), (mkRat (-4303) 34), (mkRat (-4303) 34), (mkRat 897 34), (mkRat 897 34), (mkRat 897 34), (mkRat 897 34), (mkRat 897 34), (mkRat 897 34)], coordinateRow273], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 103 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex103 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow259, coordinateRow260, coordinateRow263, coordinateRow272, coordinateRow264, coordinateRow274],
       ![coordinateRow265, coordinateRow266, coordinateRow267, coordinateRow268, ![(mkRat 1965 68), (mkRat 1965 68), (mkRat 1965 68), (mkRat 4965 68), (mkRat (-1035) 68), (mkRat (-1035) 68), (mkRat (-1035) 68), (mkRat (-1035) 68), (mkRat (-1035) 68)], coordinateRow271, coordinateRow275, coordinateRow273, ![(mkRat (-131) 4), (mkRat (-131) 4), (mkRat (-531) 4), (mkRat 69 4), (mkRat 69 4), (mkRat 69 4), (mkRat 69 4), (mkRat 69 4), (mkRat 69 4)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 104 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex104 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow259, ![(mkRat 29 440), (mkRat 29 440), (mkRat 29 440), (mkRat 29 440), (mkRat 179 2200), (mkRat 179 2200), (mkRat 81 550), (mkRat 81 550), (mkRat 307 1100)], coordinateRow263, coordinateRow272, coordinateRow264, coordinateRow274],
       ![coordinateRow265, coordinateRow266, coordinateRow267, ![(mkRat 655 17), (mkRat 655 17), (mkRat 655 17), (mkRat 655 17), (mkRat 655 17), (mkRat (-345) 17), (mkRat (-345) 17), (mkRat (-345) 17), (mkRat (-345) 17)], ![(mkRat (-1441) 34), (mkRat (-1441) 34), (mkRat (-1441) 34), (mkRat (-3641) 34), (mkRat 759 34), (mkRat 759 34), (mkRat 759 34), (mkRat 759 34), (mkRat 759 34)], coordinateRow271, coordinateRow275, coordinateRow273, coordinateRow276], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 105 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex105 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow256, coordinateRow257, coordinateRow258, ![(mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 9 80), (mkRat 31 200), (mkRat 107 400)], coordinateRow259, coordinateRow260, coordinateRow261, coordinateRow262, coordinateRow263],
       ![coordinateRow265, coordinateRow266, ![(mkRat 655 34), (mkRat (-345) 34), (mkRat (-345) 34), (mkRat (-345) 34), (mkRat (-345) 34), (mkRat (-345) 34), (mkRat 655 34), (mkRat 655 34), (mkRat (-345) 34)], ![(mkRat (-262) 17), (mkRat 138 17), (mkRat 138 17), (mkRat 138 17), (mkRat 138 17), (mkRat 138 17), (mkRat (-662) 17), (mkRat 138 17), (mkRat 138 17)], coordinateRow268, coordinateRow269, coordinateRow270, ![(mkRat 524 17), (mkRat 524 17), (mkRat 524 17), (mkRat (-276) 17), (mkRat (-276) 17), (mkRat (-276) 17), (mkRat 524 17), (mkRat (-276) 17), (mkRat (-276) 17)], coordinateRow271], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 106 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex106 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow277, coordinateRow278, coordinateRow279, coordinateRow280, coordinateRow281, coordinateRow282, coordinateRow283, ![(mkRat 39 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 39 500), (mkRat 39 500), (mkRat 77 500), (mkRat 193 1000), (mkRat 23 100)], coordinateRow284],
       ![coordinateRow285, coordinateRow286, coordinateRow287, coordinateRow288, coordinateRow289, coordinateRow251, ![0, 0, -700, 700, 0, 0, 0, 0, 0], ![(mkRat (-655) 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat (-1655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2)], ![(mkRat 917 3), (mkRat 917 3), (mkRat 917 3), (mkRat 917 3), (mkRat 917 3), -161, -161, -161, -161]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 107 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex107 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow277, coordinateRow278, coordinateRow279, coordinateRow280, coordinateRow281, coordinateRow282, coordinateRow283, coordinateRow290, coordinateRow284],
       ![coordinateRow285, coordinateRow286, coordinateRow287, coordinateRow288, coordinateRow289, coordinateRow251, ![(mkRat (-917) 4), (mkRat (-917) 4), (mkRat (-3717) 4), (mkRat 483 4), (mkRat 483 4), (mkRat 483 4), (mkRat 483 4), (mkRat 483 4), (mkRat 483 4)], ![(mkRat 2489 12), (mkRat 2489 12), (mkRat 2489 12), (mkRat 6289 12), (mkRat (-437) 4), (mkRat (-437) 4), (mkRat (-437) 4), (mkRat (-437) 4), (mkRat (-437) 4)], coordinateRow222], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 108 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex108 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow277, coordinateRow278, coordinateRow279, coordinateRow280, coordinateRow281, coordinateRow282, coordinateRow291, coordinateRow290, coordinateRow284],
       ![coordinateRow285, coordinateRow286, coordinateRow287, coordinateRow288, coordinateRow289, coordinateRow248, coordinateRow247, coordinateRow292, coordinateRow222], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 109 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex109 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow277, coordinateRow278, coordinateRow279, coordinateRow280, coordinateRow293, coordinateRow281, coordinateRow291, coordinateRow290, coordinateRow284],
       ![coordinateRow285, coordinateRow286, coordinateRow287, ![0, (mkRat (-500) 3), (mkRat (-500) 3), 0, 0, 0, (mkRat 500 3), 0, 0], coordinateRow245, coordinateRow289, coordinateRow244, coordinateRow292, coordinateRow222], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 110 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex110 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow277, coordinateRow278, ![(mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 121 800), (mkRat 31 160), (mkRat 183 800)], coordinateRow279, coordinateRow293, coordinateRow281, coordinateRow291, coordinateRow290, coordinateRow284],
       ![coordinateRow285, ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2)], ![0, (mkRat 800 3), (mkRat 800 3), 0, 0, 0, (mkRat (-800) 3), 0, 0], coordinateRow287, ![(mkRat 262 3), (mkRat 262 3), (mkRat 262 3), -46, -46, -46, (mkRat 262 3), -46, -46], coordinateRow289, coordinateRow244, coordinateRow292, coordinateRow222], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 111 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex111 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow294, coordinateRow295, coordinateRow296, coordinateRow297, coordinateRow298, coordinateRow299, coordinateRow300, ![(mkRat 19 300), (mkRat 19 300), (mkRat 131 1800), (mkRat 131 1800), (mkRat 131 1800), (mkRat 131 1800), (mkRat 131 900), (mkRat 131 600), (mkRat 131 600)], coordinateRow301],
       ![coordinateRow302, coordinateRow266, coordinateRow303, coordinateRow304, coordinateRow271, coordinateRow305, coordinateRow276, ![(mkRat (-1179) 34), (mkRat (-4779) 34), (mkRat 2421 34), (mkRat (-1179) 34), (mkRat (-1179) 34), (mkRat 621 34), (mkRat 621 34), (mkRat 621 34), (mkRat 621 34)], ![(mkRat 524 17), (mkRat 524 17), (mkRat 524 17), (mkRat 524 17), (mkRat 524 17), (mkRat (-276) 17), (mkRat (-276) 17), (mkRat (-276) 17), (mkRat (-276) 17)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 112 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex112 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow294, coordinateRow295, coordinateRow296, coordinateRow297, coordinateRow298, coordinateRow299, coordinateRow300, coordinateRow306, coordinateRow301],
       ![coordinateRow302, coordinateRow266, coordinateRow303, coordinateRow304, coordinateRow271, coordinateRow305, ![(mkRat (-131) 4), (mkRat (-531) 4), (mkRat (-131) 4), (mkRat 269 4), (mkRat (-131) 4), (mkRat 69 4), (mkRat 69 4), (mkRat 69 4), (mkRat 69 4)], ![(mkRat 1965 68), (mkRat 7965 68), (mkRat (-4035) 68), (mkRat 1965 68), (mkRat 1965 68), (mkRat (-1035) 68), (mkRat (-1035) 68), (mkRat (-1035) 68), (mkRat (-1035) 68)], coordinateRow307], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 113 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex113 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow294, coordinateRow295, coordinateRow296, coordinateRow297, coordinateRow298, coordinateRow299, coordinateRow308, coordinateRow306, coordinateRow301],
       ![coordinateRow302, coordinateRow266, coordinateRow303, coordinateRow304, coordinateRow271, ![(mkRat (-1441) 34), (mkRat (-5841) 34), (mkRat (-1441) 34), (mkRat 759 34), (mkRat 759 34), (mkRat 759 34), (mkRat 759 34), (mkRat 759 34), (mkRat 759 34)], ![(mkRat 655 17), (mkRat 2655 17), (mkRat 655 17), (mkRat (-1345) 17), (mkRat 655 17), (mkRat (-345) 17), (mkRat (-345) 17), (mkRat (-345) 17), (mkRat (-345) 17)], coordinateRow269, coordinateRow307], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 114 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex114 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow294, coordinateRow295, coordinateRow296, coordinateRow297, coordinateRow298, coordinateRow309, coordinateRow308, coordinateRow306, coordinateRow301],
       ![coordinateRow302, coordinateRow266, coordinateRow303, coordinateRow304, ![(mkRat (-2979) 34), (mkRat (-2979) 34), (mkRat (-1179) 34), (mkRat 621 34), (mkRat 621 34), (mkRat 621 34), (mkRat 621 34), (mkRat 621 34), (mkRat 621 34)], ![(mkRat 524 17), (mkRat 2124 17), (mkRat 524 17), (mkRat (-276) 17), (mkRat (-276) 17), (mkRat (-276) 17), (mkRat (-276) 17), (mkRat (-276) 17), (mkRat (-276) 17)], coordinateRow268, coordinateRow269, coordinateRow307], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 115 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex115 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow294, coordinateRow295, coordinateRow296, coordinateRow310, coordinateRow297, coordinateRow309, coordinateRow308, coordinateRow306, coordinateRow301],
       ![coordinateRow302, coordinateRow266, ![(mkRat (-500) 17), (mkRat (-500) 17), 0, 0, 0, 0, (mkRat 500 17), 0, 0], ![(mkRat 662 17), (mkRat 662 17), (mkRat 262 17), (mkRat (-138) 17), (mkRat (-138) 17), (mkRat (-138) 17), (mkRat (-138) 17), (mkRat (-138) 17), (mkRat (-138) 17)], coordinateRow304, coordinateRow311, coordinateRow268, coordinateRow269, coordinateRow307], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 116 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex116 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow294, coordinateRow295, coordinateRow310, coordinateRow297, coordinateRow309, coordinateRow308, coordinateRow306, coordinateRow301, ![(mkRat 131 1800), (mkRat 131 1800), (mkRat 131 1800), (mkRat 131 1800), (mkRat 131 1800), (mkRat 131 1800), (mkRat 19 150), (mkRat 131 600), (mkRat 131 600)]],
       ![![(mkRat (-345) 17), (mkRat (-345) 17), (mkRat (-345) 17), (mkRat (-345) 17), (mkRat (-345) 17), (mkRat (-345) 17), (mkRat 655 17), (mkRat 655 17), (mkRat (-345) 17)], coordinateRow266, ![(mkRat 262 17), (mkRat 262 17), (mkRat 262 17), (mkRat (-138) 17), (mkRat (-138) 17), (mkRat (-138) 17), (mkRat 262 17), (mkRat (-138) 17), (mkRat (-138) 17)], coordinateRow304, coordinateRow311, coordinateRow268, coordinateRow269, coordinateRow307, ![(mkRat 900 17), (mkRat 900 17), 0, 0, 0, 0, (mkRat (-900) 17), 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 117 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex117 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow312, coordinateRow313, coordinateRow314, coordinateRow315, coordinateRow316, coordinateRow317, coordinateRow318, coordinateRow319, coordinateRow320],
       ![coordinateRow321, coordinateRow322, coordinateRow323, coordinateRow324, coordinateRow325, coordinateRow326, coordinateRow327, ![0, 0, 0, (mkRat (-6800) 13), 0, 0, (mkRat 3400 13), 0, 0], ![0, 0, 0, (mkRat 3200 13), (mkRat 3200 13), 0, (mkRat (-3200) 13), 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 118 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex118 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow312, coordinateRow313, coordinateRow314, coordinateRow315, coordinateRow316, coordinateRow317, coordinateRow318, coordinateRow320, coordinateRow328],
       ![coordinateRow321, coordinateRow322, coordinateRow323, coordinateRow324, coordinateRow325, ![0, 0, (mkRat (-3000) 13), (mkRat (-3000) 13), 0, 0, (mkRat 3000 13), 0, 0], coordinateRow327, coordinateRow329, ![0, 0, 0, (mkRat 5600 13), 0, 0, (mkRat (-2800) 13), 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 119 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex119 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow312, coordinateRow313, coordinateRow314, coordinateRow315, coordinateRow316, coordinateRow330, coordinateRow318, coordinateRow320, coordinateRow328],
       ![coordinateRow321, coordinateRow322, coordinateRow323, coordinateRow324, ![(mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat 3641 13), (mkRat (-759) 13), (mkRat (-759) 13)], ![0, 0, (mkRat 2000 13), (mkRat 2000 13), 0, 0, (mkRat (-2000) 13), 0, 0], coordinateRow327, coordinateRow329, coordinateRow331], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 120 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex120 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow312, coordinateRow313, coordinateRow314, coordinateRow315, coordinateRow330, coordinateRow318, ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 47 280), (mkRat 31 175), (mkRat 297 1400)], coordinateRow320, coordinateRow328],
       ![coordinateRow321, coordinateRow322, coordinateRow323, ![(mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13)], ![(mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13)], coordinateRow327, ![(mkRat 483 13), (mkRat 483 13), (mkRat 483 13), (mkRat 483 13), (mkRat 483 13), (mkRat 483 13), (mkRat (-2317) 13), (mkRat 483 13), (mkRat 483 13)], coordinateRow329, coordinateRow331], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 121 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex121 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow312, coordinateRow313, coordinateRow314, coordinateRow315, coordinateRow316, coordinateRow317, coordinateRow318, coordinateRow332, coordinateRow333],
       ![coordinateRow321, coordinateRow322, coordinateRow334, coordinateRow324, coordinateRow325, coordinateRow326, ![0, 0, 0, 0, (mkRat 1600 13), (mkRat 1600 13), (mkRat (-1600) 13), 0, 0], ![0, 0, 0, 0, -400, 0, 200, 0, 0], coordinateRow335], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 122 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex122 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow312, coordinateRow313, coordinateRow314, coordinateRow315, coordinateRow316, coordinateRow317, coordinateRow318, coordinateRow319, coordinateRow333],
       ![coordinateRow321, coordinateRow322, coordinateRow334, coordinateRow324, coordinateRow325, coordinateRow326, coordinateRow327, ![0, 0, 0, 0, (mkRat 6800 13), 0, (mkRat (-3400) 13), 0, 0], ![0, 0, 0, (mkRat (-4400) 13), (mkRat (-4400) 13), 0, (mkRat 4400 13), 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 123 in the 9-atom cover, part 54. -/
noncomputable def quadratureSimplex123 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow312, coordinateRow313, coordinateRow314, coordinateRow315, coordinateRow316, coordinateRow317, ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 113 640), (mkRat 113 640), (mkRat 69 320)], coordinateRow332, coordinateRow333],
       ![coordinateRow321, coordinateRow322, coordinateRow334, coordinateRow324, ![(mkRat (-759) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13)], coordinateRow326, ![0, 0, 0, 0, (mkRat (-3200) 13), (mkRat (-3200) 13), (mkRat 3200 13), 0, 0], ![0, 0, 0, 0, -200, 200, 0, 0, 0], coordinateRow335], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 54, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(4, 70)], [(3, 160)], [(7, 70)], [(10, 100)], [(12, 70)], [(9, 130)], [(17, (mkRat 3 4))], [(14, 140)], [(0, 120)]]
/-- At leaf 1 of the 9-atom cover, part 54, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(4, 70)], [(3, 160)], [(7, 70)], [(10, 100)], [(12, 70)], [(16, (mkRat 13 20))], [(6, 140)], [(18, 120)], [(0, 100)]]
/-- At leaf 2 of the 9-atom cover, part 54, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(4, 70)], [(3, 160)], [(7, 70)], [(10, 100)], [(12, 70)], [(16, (mkRat 13 20))], [(14, 140)], [(17, (mkRat 1 2))], [(18, 120)]]
/-- At leaf 3 of the 9-atom cover, part 54, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(4, 70)], [(3, 160)], [(7, 70)], [(15, (mkRat 1 2))], [(12, 70)], [(16, (mkRat 7 20))], [(6, 140)], [(17, 120)], [(18, 100)]]
/-- At leaf 4 of the 9-atom cover, part 54, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(4, 70)], [(3, 160)], [(7, 70)], [(15, (mkRat 1 2))], [(12, 70)], [(0, 70)], [(6, 140)], [(18, 90)], [(9, 120)]]
/-- At leaf 5 of the 9-atom cover, part 54, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(4, 70)], [(3, 160)], [(7, 70)], [(15, (mkRat 1 2))], [(12, 70)], [(16, (mkRat 7 20))], [(14, 140)], [(9, 100)], [(17, 120)]]
/-- At leaf 6 of the 9-atom cover, part 54, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(4, 70)], [(16, 160)], [(7, 70)], [(12, 70)], [(10, 70)], [(6, 140)], [(18, 120)], [(17, 100)], [(15, (mkRat 13 20))]]
/-- At leaf 7 of the 9-atom cover, part 54, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(4, 70)], [(16, 160)], [(7, 70)], [(12, 70)], [(10, 70)], [(14, 140)], [(9, 100)], [(18, 120)], [(15, (mkRat 13 20))]]
/-- At leaf 8 of the 9-atom cover, part 54, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(4, 70)], [(16, 160)], [(7, 70)], [(12, 70)], [(10, 70)], [(6, 140)], [(9, 120)], [(17, 150)], [(18, (mkRat 13 20))]]
/-- At leaf 9 of the 9-atom cover, part 54, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(4, 70)], [(16, 160)], [(7, 70)], [(12, 70)], [(0, 70)], [(6, 140)], [(18, (mkRat 9 20))], [(9, 120)], [(15, (mkRat 3 4))]]
/-- At leaf 10 of the 9-atom cover, part 54, these witnesses imply membership in simplex 47 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 47 ![[(8, 70)], [(16, 60)], [(7, 70)], [(12, 70)], [(10, 70)], [(6, 140)], [(18, 120)], [(17, 100)], [(3, 130)]]
/-- At leaf 11 of the 9-atom cover, part 54, these witnesses imply membership in simplex 49 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 49 ![[(8, 70)], [(16, 60)], [(7, 70)], [(12, 70)], [(10, 70)], [(13, 140)], [(9, 100)], [(18, 120)], [(3, 130)]]
/-- At leaf 12 of the 9-atom cover, part 54, these witnesses imply membership in simplex 48 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 48 ![[(8, 70)], [(16, 60)], [(7, 70)], [(12, 70)], [(10, 70)], [(6, 140)], [(9, 120)], [(17, 150)], [(18, (mkRat 13 20))]]
/-- At leaf 13 of the 9-atom cover, part 54, these witnesses imply membership in simplex 50 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 50 ![[(8, 70)], [(16, 60)], [(7, 70)], [(12, 70)], [(0, 70)], [(6, 140)], [(18, (mkRat 9 20))], [(9, 120)], [(3, 150)]]
/-- At leaf 14 of the 9-atom cover, part 54, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(4, 70)], [(3, 160)], [(7, 70)], [(10, 100)], [(12, 70)], [(9, 130)], [(17, (mkRat 3 4))], [(14, 130)], [(1, 120)]]
/-- At leaf 15 of the 9-atom cover, part 54, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(4, 70)], [(3, 160)], [(7, 70)], [(10, 100)], [(12, 70)], [(18, (mkRat 13 20))], [(14, 130)], [(17, (mkRat 1 2))], [(16, 120)]]
/-- At leaf 16 of the 9-atom cover, part 54, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(4, 70)], [(3, 160)], [(7, 70)], [(15, (mkRat 1 2))], [(12, 70)], [(18, (mkRat 7 20))], [(14, 130)], [(9, 100)], [(16, 120)]]
/-- At leaf 17 of the 9-atom cover, part 54, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(4, 70)], [(3, 160)], [(17, 70)], [(10, 100)], [(12, 70)], [(18, (mkRat 13 20))], [(6, 130)], [(1, 100)], [(16, 180)]]
/-- At leaf 18 of the 9-atom cover, part 54, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(4, 70)], [(3, 160)], [(17, 70)], [(15, (mkRat 1 2))], [(12, 70)], [(18, (mkRat 7 20))], [(6, 130)], [(19, 100)], [(16, 180)]]
/-- At leaf 19 of the 9-atom cover, part 54, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(4, 70)], [(3, 160)], [(17, 70)], [(15, (mkRat 1 2))], [(12, 70)], [(1, 70)], [(6, 130)], [(19, 150)], [(9, 180)]]
/-- At leaf 20 of the 9-atom cover, part 54, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(4, 70)], [(2, 160)], [(17, 140)], [(15, (mkRat 1 2)), (17, 100)], [(12, 70)], [(18, (mkRat 7 20))], [(6, 130)], [(19, 100)], [(7, 180)]]
/-- At leaf 21 of the 9-atom cover, part 54, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(4, 70)], [(2, 160)], [(17, 140)], [(15, (mkRat 1 2)), (17, 100)], [(12, 70)], [(1, 70)], [(6, 130)], [(19, 150)], [(9, 180)]]
/-- At leaf 22 of the 9-atom cover, part 54, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(4, 70)], [(2, 160)], [(17, 140)], [(10, 100)], [(12, 70)], [(18, (mkRat 13 20))], [(6, 130)], [(1, 100)], [(7, 180)]]
/-- At leaf 23 of the 9-atom cover, part 54, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(4, 70)], [(13, 160)], [(16, (mkRat 7 20))], [(15, (mkRat 7 10))], [(12, 70)], [(10, 70)], [(6, 130)], [(18, (mkRat 1 2))], [(17, (mkRat 9 10))]]
/-- At leaf 24 of the 9-atom cover, part 54, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(4, 70)], [(13, 160)], [(16, (mkRat 7 20))], [(15, (mkRat 7 10))], [(12, 70)], [(1, 70)], [(6, 130)], [(18, (mkRat 3 4))], [(9, 180)]]
/-- At leaf 25 of the 9-atom cover, part 54, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(4, 70)], [(13, 160)], [(7, 70)], [(15, (mkRat 7 10))], [(12, 70)], [(10, 70)], [(18, (mkRat 13 20))], [(9, 100)], [(17, (mkRat 3 5))]]
/-- At leaf 26 of the 9-atom cover, part 54, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(4, 70)], [(13, 160)], [(7, 70)], [(14, 140)], [(12, 70)], [(10, 70)], [(9, 100)], [(6, 120)], [(18, (mkRat 13 20))]]
/-- At leaf 27 of the 9-atom cover, part 54, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(4, 70)], [(2, 160)], [(15, (mkRat 7 10)), (16, (mkRat 7 10))], [(16, (mkRat 1 2))], [(12, 70)], [(17, (mkRat 7 20))], [(6, 130)], [(18, 100)], [(7, 180)]]
/-- At leaf 28 of the 9-atom cover, part 54, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(4, 70)], [(2, 160)], [(15, (mkRat 7 10)), (16, (mkRat 7 10))], [(16, (mkRat 1 2))], [(12, 70)], [(1, 70)], [(6, 130)], [(18, 150)], [(9, 180)]]
/-- At leaf 29 of the 9-atom cover, part 54, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(4, 70)], [(2, 160)], [(15, (mkRat 7 10)), (16, (mkRat 7 10))], [(10, 100)], [(12, 70)], [(17, (mkRat 13 20))], [(6, 130)], [(1, 100)], [(7, 180)]]
/-- At leaf 30 of the 9-atom cover, part 54, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(11, 70)], [(7, 70)], [(3, 140)], [(12, 70)], [(10, 70)], [(14, (mkRat 13 20))], [(13, 140)], [(17, 100)], [(16, (mkRat 3 5))]]
/-- At leaf 31 of the 9-atom cover, part 54, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(11, 70)], [(7, 70)], [(3, 140)], [(12, 70)], [(10, 70)], [(14, (mkRat 13 20))], [(9, 140)], [(17, 160)], [(18, (mkRat 3 5))]]
/-- At leaf 32 of the 9-atom cover, part 54, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(11, 70)], [(7, 70)], [(3, 140)], [(12, 70)], [(10, 70)], [(15, (mkRat 13 20)), (16, (mkRat 13 20))], [(9, 140)], [(18, (mkRat 17 20))], [(16, (mkRat 4 5))]]
/-- At leaf 33 of the 9-atom cover, part 54, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(11, 70)], [(2, 70)], [(3, 140)], [(12, 70)], [(10, 70)], [(6, 130)], [(13, 140)], [(18, (mkRat 1 2))], [(16, (mkRat 9 10))]]
/-- At leaf 34 of the 9-atom cover, part 54, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(11, 70)], [(2, 70)], [(3, 140)], [(12, 70)], [(10, 70)], [(6, 130)], [(17, (mkRat 7 20))], [(18, (mkRat 3 10))], [(19, (mkRat 9 20))]]
/-- At leaf 35 of the 9-atom cover, part 54, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(11, 70)], [(2, 70)], [(3, 140)], [(12, 70)], [(10, 70)], [(15, (mkRat 13 20))], [(9, 140)], [(16, (mkRat 3 5))], [(19, (mkRat 17 20))]]
/-- At leaf 36 of the 9-atom cover, part 54, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(11, 70)], [(2, 70)], [(3, 140)], [(12, 70)], [(1, 70)], [(6, 130)], [(13, 120)], [(17, (mkRat 3 4))], [(9, 180)]]
/-- At leaf 37 of the 9-atom cover, part 54, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(11, 70)], [(7, 70)], [(3, 140)], [(12, 70)], [(10, 70)], [(14, (mkRat 13 20))], [(9, 140)], [(14, (mkRat 4 5)), (15, (mkRat 4 5))], [(18, (mkRat 3 5))]]
/-- At leaf 38 of the 9-atom cover, part 54, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(11, 70)], [(7, 70)], [(3, 140)], [(12, 70)], [(10, 70)], [(17, 130)], [(9, 140)], [(18, (mkRat 17 20))], [(15, (mkRat 4 5)), (17, 160)]]
/-- At leaf 39 of the 9-atom cover, part 54, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(11, 70)], [(7, 70)], [(3, 140)], [(16, 70)], [(10, 70)], [(17, 110)], [(9, 140)], [(14, (mkRat 17 20))], [(18, (mkRat 4 5))]]
/-- At leaf 40 of the 9-atom cover, part 54, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(11, 70)], [(2, 70)], [(3, 140)], [(16, 70), (18, (mkRat 7 20))], [(10, 70)], [(15, (mkRat 11 20))], [(9, 140)], [(18, (mkRat 3 5))], [(6, 170)]]
/-- At leaf 41 of the 9-atom cover, part 54, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(11, 70)], [(2, 70)], [(3, 140)], [(18, (mkRat 7 20))], [(10, 70)], [(15, (mkRat 11 20))], [(9, 140)], [(16, 120), (18, (mkRat 3 5))], [(6, 170)]]
/-- At leaf 42 of the 9-atom cover, part 54, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(11, 70)], [(7, 70)], [(20, (mkRat 7 10))], [(10, 70)], [(12, 110)], [(9, 140)], [(16, 110)], [(14, (mkRat 17 20))], [(19, (mkRat 4 5))]]
/-- At leaf 43 of the 9-atom cover, part 54, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(11, 70)], [(5, 70)], [(10, 70)], [(12, 110)], [(9, 140)], [(20, (mkRat 6 5))], [(3, 220)], [(17, (mkRat 17 20))], [(19, (mkRat 4 5)), (20, (mkRat 8 5))]]
/-- At leaf 44 of the 9-atom cover, part 54, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(11, 70)], [(2, 70)], [(20, (mkRat 7 20))], [(10, 70)], [(12, 110)], [(9, 140)], [(19, (mkRat 3 5))], [(18, (mkRat 11 20))], [(6, 170)]]
/-- At leaf 45 of the 9-atom cover, part 54, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(11, 70)], [(5, 70)], [(10, 70)], [(12, 110)], [(9, 140)], [(19, (mkRat 3 5)), (20, (mkRat 3 5))], [(3, 220)], [(17, (mkRat 17 20))], [(20, (mkRat 4 5))]]
/-- At leaf 46 of the 9-atom cover, part 54, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(11, 70)], [(5, 70)], [(10, 70)], [(12, 110)], [(9, 140)], [(14, (mkRat 3 5)), (17, (mkRat 3 5))], [(18, (mkRat 11 5))], [(6, 160)], [(17, (mkRat 21 20))]]
/-- At leaf 47 of the 9-atom cover, part 54, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(11, 70)], [(5, 70)], [(10, 70)], [(12, 110)], [(9, 140)], [(3, 120), (14, (mkRat 3 5))], [(18, (mkRat 11 10))], [(6, 160)], [(3, 210)]]
/-- At leaf 48 of the 9-atom cover, part 54, these witnesses imply membership in simplex 44 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 44 ![[(8, 70)], [(15, 60)], [(7, 70)], [(12, 70)], [(10, 70)], [(13, 140)], [(17, 100)], [(6, 120)], [(3, 130)]]
/-- At leaf 49 of the 9-atom cover, part 54, these witnesses imply membership in simplex 42 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 42 ![[(8, 70)], [(15, 60)], [(7, 70)], [(12, 70)], [(10, 70)], [(9, 140)], [(17, 160)], [(16, 120)], [(3, 130)]]
/-- At leaf 50 of the 9-atom cover, part 54, these witnesses imply membership in simplex 43 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 43 ![[(8, 70)], [(15, 60)], [(7, 70)], [(12, 70)], [(10, 70)], [(9, 140)], [(6, 160)], [(18, (mkRat 13 20))], [(16, 105)]]
/-- At leaf 51 of the 9-atom cover, part 54, these witnesses imply membership in simplex 45 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 45 ![[(8, 70)], [(15, 60)], [(7, 70)], [(17, (mkRat 7 10))], [(10, 70)], [(18, (mkRat 11 10))], [(9, 140)], [(6, 160)], [(3, 210)]]
/-- At leaf 52 of the 9-atom cover, part 54, these witnesses imply membership in simplex 46 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 46 ![[(8, 70)], [(15, 60)], [(5, 70)], [(10, 70)], [(12, 110)], [(9, 140)], [(17, (mkRat 11 10))], [(6, 160)], [(3, 210)]]
/-- At leaf 53 of the 9-atom cover, part 54, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(11, 70)], [(7, 70)], [(15, 140)], [(12, 70)], [(10, 70)], [(13, 140)], [(17, 100)], [(6, 120)], [(14, (mkRat 13 20))]]
/-- At leaf 54 of the 9-atom cover, part 54, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(11, 70)], [(7, 70)], [(15, 140)], [(12, 70)], [(10, 70)], [(9, 140)], [(17, 160)], [(18, 120)], [(14, (mkRat 13 20))]]
/-- At leaf 55 of the 9-atom cover, part 54, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(11, 70)], [(7, 70)], [(15, 140)], [(12, 70)], [(10, 70)], [(9, 140)], [(6, 160)], [(16, (mkRat 13 20))], [(18, 105)]]
/-- At leaf 56 of the 9-atom cover, part 54, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(11, 70)], [(7, 70)], [(15, 140)], [(18, (mkRat 7 10))], [(10, 70)], [(16, (mkRat 11 10))], [(9, 140)], [(6, 160)], [(14, (mkRat 21 20))]]
/-- At leaf 57 of the 9-atom cover, part 54, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(11, 70)], [(7, 70)], [(17, (mkRat 7 10))], [(10, 70)], [(12, 110)], [(9, 140)], [(18, (mkRat 11 10))], [(6, 160)], [(14, (mkRat 21 20))]]
/-- At leaf 58 of the 9-atom cover, part 54, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(11, 70)], [(5, 70)], [(10, 70)], [(12, 110)], [(9, 140)], [(17, (mkRat 6 5))], [(18, (mkRat 11 5))], [(6, 160)], [(14, (mkRat 21 20)), (17, (mkRat 21 10))]]
/-- At leaf 59 of the 9-atom cover, part 54, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(11, 70)], [(5, 70)], [(10, 70)], [(12, 110)], [(9, 140)], [(15, 120)], [(18, (mkRat 11 10))], [(6, 160)], [(3, 210)]]
/-- At leaf 60 of the 9-atom cover, part 54, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(10, 100)], [(4, 200)], [(9, 300)], [(6, 200)], [(1, 400)], [(13, 300)], [(5, (mkRat 1300 3))], [(14, (mkRat 7 3))], [(0, (mkRat 1900 3))]]
/-- At leaf 61 of the 9-atom cover, part 54, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(10, 100)], [(4, 200)], [(9, 300)], [(6, 200)], [(1, 400)], [(13, 300)], [(11, (mkRat 13 6)), (13, (mkRat 1300 3))], [(2, (mkRat 1900 3))], [(14, 3)]]
/-- At leaf 62 of the 9-atom cover, part 54, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(10, 100)], [(4, 200)], [(9, 300)], [(6, 200)], [(3, 400)], [(5, (mkRat 1300 3))], [(13, (mkRat 1700 3))], [(14, (mkRat 7 3))], [(0, (mkRat 1900 3))]]
/-- At leaf 63 of the 9-atom cover, part 54, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(10, 100)], [(4, 200)], [(9, 300)], [(6, 200)], [(3, 400)], [(5, (mkRat 1300 3))], [(15, (mkRat 17 12))], [(12, (mkRat 1900 3))], [(14, (mkRat 9 4))]]
/-- At leaf 64 of the 9-atom cover, part 54, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(10, 100)], [(4, 200)], [(9, 300)], [(6, 200)], [(3, 400)], [(11, (mkRat 13 6))], [(12, (mkRat 1900 3))], [(15, 3)], [(13, 900)]]
/-- At leaf 65 of the 9-atom cover, part 54, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(10, 100)], [(7, 200)], [(9, 300)], [(6, 200)], [(3, 400)], [(12, 300)], [(5, (mkRat 1300 3))], [(13, (mkRat 17 12))], [(0, 450)]]
/-- At leaf 66 of the 9-atom cover, part 54, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(10, 100)], [(7, 200)], [(9, 300)], [(6, 200)], [(3, 400)], [(12, 300)], [(14, (mkRat 13 2))], [(13, 3)], [(2, 900)]]
/-- At leaf 67 of the 9-atom cover, part 54, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(10, 100)], [(7, 200)], [(9, 300)], [(6, 200)], [(3, 400)], [(11, (mkRat 3 2))], [(5, 600)], [(14, 7)], [(2, 900)]]
/-- At leaf 68 of the 9-atom cover, part 54, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(10, 100)], [(4, 200)], [(9, 300)], [(6, 200)], [(1, 400)], [(5, 300), (11, (mkRat 3 2)), (14, (mkRat 3 2))], [(5, (mkRat 1300 3))], [(14, (mkRat 7 3))], [(0, (mkRat 1900 3))]]
/-- At leaf 69 of the 9-atom cover, part 54, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(10, 100)], [(4, 200)], [(9, 300)], [(6, 200)], [(1, 400)], [(11, (mkRat 3 2)), (13, (mkRat 3 2))], [(13, (mkRat 13 6))], [(2, (mkRat 1900 3))], [(14, 3)]]
/-- At leaf 70 of the 9-atom cover, part 54, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(10, 100)], [(4, 200)], [(9, 300)], [(6, 200)], [(1, 400)], [(14, (mkRat 3 2))], [(13, (mkRat 7 3))], [(2, (mkRat 1900 3))], [(5, 600)]]
/-- At leaf 71 of the 9-atom cover, part 54, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(10, 100)], [(4, 200)], [(9, 300)], [(6, 200)], [(15, 1)], [(11, (mkRat 7 6))], [(12, (mkRat 19 12))], [(5, 600)], [(14, (mkRat 9 4))]]
/-- At leaf 72 of the 9-atom cover, part 54, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(10, 100)], [(4, 200)], [(9, 300)], [(8, 200)], [(3, (mkRat 1400 3))], [(12, (mkRat 19 12)), (15, (mkRat 19 12))], [(15, (mkRat 11 6))], [(5, 600)], [(1, 900)]]
/-- At leaf 73 of the 9-atom cover, part 54, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(10, 100)], [(4, 200)], [(9, 300)], [(6, 200)], [(14, 1)], [(13, (mkRat 1400 3))], [(5, 600)], [(12, (mkRat 11 6))], [(2, 900)]]
/-- At leaf 74 of the 9-atom cover, part 54, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(10, 100)], [(4, 200)], [(9, 300)], [(8, 200)], [(3, (mkRat 1400 3))], [(15, (mkRat 19 6))], [(14, (mkRat 11 6))], [(5, 600)], [(1, 900)]]
/-- At leaf 75 of the 9-atom cover, part 54, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(10, 100)], [(4, 200)], [(9, 300)], [(8, 200)], [(13, (mkRat 1400 3))], [(14, (mkRat 11 6))], [(5, 600)], [(15, (mkRat 11 3))], [(2, 900)]]
/-- At leaf 76 of the 9-atom cover, part 54, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(10, 100)], [(7, 200)], [(9, 300)], [(6, 200)], [(14, 1)], [(5, 600)], [(13, (mkRat 1400 3))], [(11, (mkRat 11 6))], [(2, 900)]]

end LeanGoldbach.CubeRootNinePolytopePart54
