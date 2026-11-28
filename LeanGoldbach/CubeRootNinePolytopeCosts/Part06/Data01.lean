/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootNinePolytopePart06

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 0). -/
noncomputable def coordinateRow0 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 320), (mkRat 31 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 1). -/
noncomputable def coordinateRow1 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 179 800), (mkRat 483 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 2). -/
noncomputable def coordinateRow2 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 83 2000), (mkRat 83 2000), (mkRat 6 125), (mkRat 131 1000), (mkRat 131 1000), (mkRat 441 2000), (mkRat 607 2000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 3). -/
noncomputable def coordinateRow3 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 241 1800), (mkRat 241 1800), (mkRat 131 600), (mkRat 109 360)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 4). -/
noncomputable def coordinateRow4 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 83 2000), (mkRat 179 4000), (mkRat 179 4000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 441 2000), (mkRat 607 2000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 5). -/
noncomputable def coordinateRow5 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 151 3200), (mkRat 151 3200), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 320), (mkRat 483 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 6). -/
noncomputable def coordinateRow6 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 13 100), (mkRat 13 100), (mkRat 43 200), (mkRat 61 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 7). -/
noncomputable def coordinateRow7 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 469 3600), (mkRat 469 3600), (mkRat 773 3600), (mkRat 109 360)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 8). -/
noncomputable def coordinateRow8 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 179 4000), (mkRat 179 4000), (mkRat 179 4000), (mkRat 511 4000), (mkRat 537 4000), (mkRat 869 4000), (mkRat 607 2000)]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow9 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13)]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow10 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow11 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-2000) 13), (mkRat 2000 13), 0, 0, 0, 0]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow12 : Fin 9 → ℚ := ![(mkRat 1179 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat (-621) 13)]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow13 : Fin 9 → ℚ := ![(mkRat (-3310) 13), (mkRat (-3310) 13), (mkRat (-1310) 13), (mkRat 2690 13), (mkRat (-1310) 13), (mkRat 690 13), (mkRat (-1310) 13), (mkRat 690 13), (mkRat 690 13)]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow14 : Fin 9 → ℚ := ![(mkRat 2648 13), (mkRat 2648 13), (mkRat (-2152) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 15 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow15 : Fin 9 → ℚ := ![-200, 200, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 16 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow16 : Fin 9 → ℚ := ![0, (mkRat (-3600) 13), (mkRat 3600 13), 0, 0, (mkRat 1800 13), (mkRat (-1800) 13), 0, 0]
/-- Rational coefficient vector 17 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow17 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-2000) 13), (mkRat 2000 13), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 18). -/
noncomputable def coordinateRow18 : Fin 9 → ℚ := ![(mkRat 111 2800), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 359 2800), (mkRat 93 700), (mkRat 607 2800), (mkRat 171 560)]
/-- Rational coefficient vector 19 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow19 : Fin 9 → ℚ := ![-200, -200, 400, 0, 0, 200, -200, 0, 0]
/-- Rational coefficient vector 20 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow20 : Fin 9 → ℚ := ![0, (mkRat 5600 13), (mkRat (-5600) 13), 0, 0, (mkRat (-2800) 13), (mkRat 2800 13), 0, 0]
/-- Rational coefficient vector 21 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow21 : Fin 9 → ℚ := ![0, (mkRat (-4000) 13), (mkRat 4000 13), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 22). -/
noncomputable def coordinateRow22 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 11 240), (mkRat 11 240), (mkRat 19 150), (mkRat 241 1800), (mkRat 131 600), (mkRat 109 360)]
/-- Rational coefficient vector 23 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow23 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 24 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow24 : Fin 9 → ℚ := ![(mkRat 1800 13), (mkRat 1800 13), (mkRat (-3600) 13), 0, 0, (mkRat (-1800) 13), (mkRat 1800 13), 0, 0]
/-- Rational coefficient vector 25 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow25 : Fin 9 → ℚ := ![(mkRat (-2800) 13), (mkRat 2800 13), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 26). -/
noncomputable def coordinateRow26 : Fin 9 → ℚ := ![(mkRat 59 1500), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 600), (mkRat 917 3000)]
/-- Rational coefficient vector 27 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow27 : Fin 9 → ℚ := ![0, 0, (mkRat (-4000) 13), (mkRat 4000 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 28 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow28 : Fin 9 → ℚ := ![(mkRat (-4965) 13), (mkRat (-4965) 13), (mkRat 4035 13), (mkRat (-1965) 13), (mkRat (-1965) 13), (mkRat 1035 13), (mkRat (-1965) 13), (mkRat 1035 13), (mkRat 1035 13)]
/-- Rational coefficient vector 29 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow29 : Fin 9 → ℚ := ![131, 131, 131, 131, 131, 131, -69, -69, -69]
/-- Rational coefficient vector 30 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow30 : Fin 9 → ℚ := ![(mkRat (-3000) 13), (mkRat 3000 13), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 31). -/
noncomputable def coordinateRow31 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 93 700), (mkRat 93 700), (mkRat 297 1400), (mkRat 421 1400)]
/-- Rational coefficient vector 32 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow32 : Fin 9 → ℚ := ![(mkRat (-1800) 13), (mkRat (-1800) 13), (mkRat (-1800) 13), (mkRat 1800 13), (mkRat (-1800) 13), (mkRat 1800 13), 0, 0, 0]
/-- Rational coefficient vector 33 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow33 : Fin 9 → ℚ := ![(mkRat 2317 13), (mkRat 2317 13), (mkRat 917 13), (mkRat (-1883) 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 34 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow34 : Fin 9 → ℚ := ![0, 0, (mkRat (-3200) 13), (mkRat 3200 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 35 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow35 : Fin 9 → ℚ := ![(mkRat (-1600) 13), (mkRat (-1600) 13), 0, (mkRat 3200 13), 0, (mkRat 1600 13), (mkRat (-1600) 13), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 36). -/
noncomputable def coordinateRow36 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 207 1600), (mkRat 11 80), (mkRat 69 320), (mkRat 483 1600)]
/-- Rational coefficient vector 37 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow37 : Fin 9 → ℚ := ![(mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 38 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow38 : Fin 9 → ℚ := ![(mkRat 1600 13), (mkRat 1600 13), 0, (mkRat (-3200) 13), 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0]
/-- Rational coefficient vector 39 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow39 : Fin 9 → ℚ := ![0, 0, (mkRat (-3600) 13), (mkRat 3600 13), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 40). -/
noncomputable def coordinateRow40 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 41 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 320), (mkRat 483 1600)]
/-- Rational coefficient vector 41 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow41 : Fin 9 → ℚ := ![(mkRat (-2000) 13), (mkRat (-2000) 13), (mkRat (-2000) 13), 0, 0, (mkRat 2000 13), 0, 0, 0]
/-- Rational coefficient vector 42 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow42 : Fin 9 → ℚ := ![(mkRat 1600 13), (mkRat 1600 13), (mkRat 1600 13), (mkRat (-1600) 13), (mkRat 1600 13), (mkRat (-1600) 13), 0, 0, 0]
/-- Rational coefficient vector 43 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow43 : Fin 9 → ℚ := ![(mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 44 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow44 : Fin 9 → ℚ := ![(mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 2317 13), (mkRat (-483) 13), (mkRat 2317 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 45). -/
noncomputable def coordinateRow45 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 89 1800), (mkRat 19 150), (mkRat 241 1800), (mkRat 131 600), (mkRat 109 360)]
/-- Rational coefficient vector 46 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow46 : Fin 9 → ℚ := ![(mkRat 621 13), (mkRat 621 13), (mkRat 621 13), (mkRat (-2979) 13), (mkRat 621 13), (mkRat (-2979) 13), (mkRat 621 13), (mkRat 621 13), (mkRat 621 13)]
/-- Rational coefficient vector 47 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow47 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 48). -/
noncomputable def coordinateRow48 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 19 150), (mkRat 19 150), (mkRat 131 600), (mkRat 359 1200)]
/-- Rational coefficient vector 49 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow49 : Fin 9 → ℚ := ![(mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 50 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow50 : Fin 9 → ℚ := ![(mkRat 1200 13), (mkRat 1200 13), (mkRat 1200 13), 0, 0, (mkRat (-1200) 13), 0, 0, 0]
/-- Rational coefficient vector 51 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow51 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0, 0]
/-- Rational coefficient vector 52 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow52 : Fin 9 → ℚ := ![(mkRat 786 13), (mkRat 786 13), (mkRat 786 13), (mkRat 786 13), (mkRat 786 13), (mkRat 786 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13)]
/-- Rational coefficient vector 53 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow53 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1800) 13), (mkRat 1800 13), 0, 0, 0, 0]
/-- Rational coefficient vector 54 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow54 : Fin 9 → ℚ := ![331, 331, 131, -269, 131, -69, 131, -69, -69]
/-- Rational coefficient vector 55 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow55 : Fin 9 → ℚ := ![0, 2, -2, 0, 0, -1, 1, 0, 0]
/-- Rational coefficient vector 56 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow56 : Fin 9 → ℚ := ![1, 1, 1, -1, 1, -1, 0, 0, 0]
/-- Rational coefficient vector 57 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow57 : Fin 9 → ℚ := ![1, 1, 1, 0, 0, -1, 0, 0, 0]
/-- Rational coefficient vector 58 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow58 : Fin 9 → ℚ := ![1, 1, 0, -2, 0, -1, 1, 0, 0]
/-- Rational coefficient vector 59 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow59 : Fin 9 → ℚ := ![69, 69, 69, -331, 69, -331, 69, 69, 69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 60). -/
noncomputable def coordinateRow60 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 31 200), (mkRat 31 200), (mkRat 231 1000), (mkRat 269 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 61). -/
noncomputable def coordinateRow61 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 150), (mkRat 23 150), (mkRat 7 30), (mkRat 161 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 62). -/
noncomputable def coordinateRow62 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 89 2200), (mkRat 169 1100), (mkRat 169 1100), (mkRat 51 220), (mkRat 593 2200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 63). -/
noncomputable def coordinateRow63 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 150), (mkRat 23 150), (mkRat 23 100), (mkRat 163 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 64). -/
noncomputable def coordinateRow64 : Fin 9 → ℚ := ![(mkRat 5 136), (mkRat 131 3400), (mkRat 131 3400), (mkRat 131 3400), (mkRat 131 3400), (mkRat 131 850), (mkRat 131 850), (mkRat 393 1700), (mkRat 917 3400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 65). -/
noncomputable def coordinateRow65 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 123 800), (mkRat 123 800), (mkRat 37 160), (mkRat 27 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 66). -/
noncomputable def coordinateRow66 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 79 2000), (mkRat 79 2000), (mkRat 79 2000), (mkRat 307 2000), (mkRat 307 2000), (mkRat 459 2000), (mkRat 269 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 67). -/
noncomputable def coordinateRow67 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 1 25), (mkRat 1 25), (mkRat 23 150), (mkRat 23 150), (mkRat 23 100), (mkRat 161 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 68). -/
noncomputable def coordinateRow68 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 79 2000), (mkRat 79 2000), (mkRat 19 125), (mkRat 31 200), (mkRat 231 1000), (mkRat 269 1000)]
/-- Rational coefficient vector 69 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow69 : Fin 9 → ℚ := ![(mkRat 655 3), -115, -115, -115, -115, (mkRat 655 3), (mkRat 655 3), -115, -115]
/-- Rational coefficient vector 70 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow70 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 71 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow71 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0]
/-- Rational coefficient vector 72 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow72 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 73 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow73 : Fin 9 → ℚ := ![(mkRat (-1700) 3), (mkRat 1700 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 74 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow74 : Fin 9 → ℚ := ![-262, -1062, -262, 538, -262, 138, -262, 138, 138]
/-- Rational coefficient vector 75 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow75 : Fin 9 → ℚ := ![0, 0, -600, 600, 0, 300, -300, 0, 0]
/-- Rational coefficient vector 76 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow76 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 77). -/
noncomputable def coordinateRow77 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 43 1100), (mkRat 43 1100), (mkRat 43 1100), (mkRat 67 440), (mkRat 31 200), (mkRat 507 2200), (mkRat 593 2200)]
/-- Rational coefficient vector 78 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow78 : Fin 9 → ℚ := ![0, 0, (mkRat 2200 3), (mkRat (-2200) 3), 0, (mkRat (-1100) 3), (mkRat 1100 3), 0, 0]
/-- Rational coefficient vector 79 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow79 : Fin 9 → ℚ := ![0, 0, (mkRat (-2000) 3), (mkRat 2000 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 80 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow80 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 81). -/
noncomputable def coordinateRow81 : Fin 9 → ℚ := ![(mkRat 37 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 77 500), (mkRat 77 500), (mkRat 23 100), (mkRat 269 1000)]
/-- Rational coefficient vector 82 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow82 : Fin 9 → ℚ := ![(mkRat (-5627) 6), (mkRat (-5627) 6), (mkRat (-2227) 6), (mkRat 4573 6), (mkRat (-2227) 6), (mkRat 391 2), (mkRat (-2227) 6), (mkRat 391 2), (mkRat 391 2)]
/-- Rational coefficient vector 83 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow83 : Fin 9 → ℚ := ![(mkRat 655 2), (mkRat 2655 2), (mkRat 655 2), (mkRat (-1345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2)]
/-- Rational coefficient vector 84 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow84 : Fin 9 → ℚ := ![0, (mkRat (-2000) 3), (mkRat 2000 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 85 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow85 : Fin 9 → ℚ := ![0, (mkRat (-2000) 3), 0, (mkRat 2000 3), 0, (mkRat 1000 3), (mkRat (-1000) 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 86). -/
noncomputable def coordinateRow86 : Fin 9 → ℚ := ![(mkRat 59 1600), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 49 320), (mkRat 31 200), (mkRat 369 1600), (mkRat 431 1600)]
/-- Rational coefficient vector 87 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow87 : Fin 9 → ℚ := ![0, (mkRat 3200 3), 0, (mkRat (-3200) 3), 0, (mkRat (-1600) 3), (mkRat 1600 3), 0, 0]
/-- Rational coefficient vector 88 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow88 : Fin 9 → ℚ := ![0, (mkRat (-2200) 3), (mkRat 2200 3), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 89). -/
noncomputable def coordinateRow89 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 107 700), (mkRat 107 700), (mkRat 159 700), (mkRat 379 1400)]
/-- Rational coefficient vector 90 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow90 : Fin 9 → ℚ := ![-300, -300, -300, 300, -300, 0, -300, 0, 300]
/-- Rational coefficient vector 91 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow91 : Fin 9 → ℚ := ![(mkRat 2317 6), (mkRat 2317 6), (mkRat 917 6), (mkRat (-1883) 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2)]
/-- Rational coefficient vector 92 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow92 : Fin 9 → ℚ := ![-500, 500, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 93 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow93 : Fin 9 → ℚ := ![-500, -500, 0, 1000, 0, 500, -500, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 94). -/
noncomputable def coordinateRow94 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 121 800), (mkRat 31 200), (mkRat 183 800), (mkRat 217 800)]
/-- Rational coefficient vector 95 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow95 : Fin 9 → ℚ := ![(mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2)]
/-- Rational coefficient vector 96 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow96 : Fin 9 → ℚ := ![(mkRat 800 3), (mkRat 800 3), 0, (mkRat (-1600) 3), 0, (mkRat (-800) 3), (mkRat 800 3), 0, 0]
/-- Rational coefficient vector 97 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow97 : Fin 9 → ℚ := ![(mkRat (-1600) 3), (mkRat 1600 3), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 98). -/
noncomputable def coordinateRow98 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 1 24), (mkRat 23 150), (mkRat 23 150), (mkRat 23 100), (mkRat 161 600)]
/-- Rational coefficient vector 99 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow99 : Fin 9 → ℚ := ![(mkRat (-1100) 3), (mkRat (-1100) 3), (mkRat (-1100) 3), 0, 0, 0, (mkRat (-1100) 3), 0, (mkRat 1100 3)]
/-- Rational coefficient vector 100 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow100 : Fin 9 → ℚ := ![300, 300, 300, -300, 300, 0, 300, 0, -300]
/-- Rational coefficient vector 101 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow101 : Fin 9 → ℚ := ![(mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6)]
/-- Rational coefficient vector 102 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow102 : Fin 9 → ℚ := ![(mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 2317 6), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-1883) 6), (mkRat (-161) 2), (mkRat 917 6)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 103). -/
noncomputable def coordinateRow103 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 41 1000), (mkRat 19 125), (mkRat 31 200), (mkRat 231 1000), (mkRat 269 1000)]
/-- Rational coefficient vector 104 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow104 : Fin 9 → ℚ := ![115, 115, 115, (mkRat (-1655) 3), 115, (mkRat (-655) 3), (mkRat 1345 3), 115, (mkRat (-655) 3)]
/-- Rational coefficient vector 105 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow105 : Fin 9 → ℚ := ![(mkRat 524 3), (mkRat 524 3), -92, -92, -92, -92, -92, -92, (mkRat 524 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 106). -/
noncomputable def coordinateRow106 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 107 700), (mkRat 107 700), (mkRat 81 350), (mkRat 373 1400)]
/-- Rational coefficient vector 107 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow107 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat 393 2)]
/-- Rational coefficient vector 108 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow108 : Fin 9 → ℚ := ![(mkRat 700 3), (mkRat 700 3), (mkRat 700 3), 0, 0, 0, (mkRat 700 3), 0, (mkRat (-700) 3)]
/-- Rational coefficient vector 109 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow109 : Fin 9 → ℚ := ![0, 0, 0, -300, 300, 0, 0, 0, 0]
/-- Rational coefficient vector 110 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow110 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 111). -/
noncomputable def coordinateRow111 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 121 800), (mkRat 31 200), (mkRat 93 400), (mkRat 107 400)]
/-- Rational coefficient vector 112 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow112 : Fin 9 → ℚ := ![92, 92, 92, (mkRat (-524) 3), (mkRat (-524) 3), (mkRat (-524) 3), (mkRat 1076 3), 92, (mkRat (-524) 3)]
/-- Rational coefficient vector 113 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow113 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 114). -/
noncomputable def coordinateRow114 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 200), (mkRat 31 200), (mkRat 183 800), (mkRat 107 400)]
/-- Rational coefficient vector 115 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow115 : Fin 9 → ℚ := ![(mkRat 310 3), -230, -230, -230, -230, (mkRat 310 3), -230, (mkRat 310 3), (mkRat 310 3)]
/-- Rational coefficient vector 116 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow116 : Fin 9 → ℚ := ![92, 92, 92, 92, 92, 92, (mkRat 1076 3), (mkRat (-524) 3), (mkRat (-524) 3)]
/-- Rational coefficient vector 117 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow117 : Fin 9 → ℚ := ![(mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2)]
/-- Rational coefficient vector 118 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow118 : Fin 9 → ℚ := ![131, 531, 131, -269, 131, -69, 131, -69, -69]
/-- Rational coefficient vector 119 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow119 : Fin 9 → ℚ := ![1, 1, 1, 0, 0, 0, 1, 0, -1]
/-- Rational coefficient vector 120 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow120 : Fin 9 → ℚ := ![1, 1, 1, -1, 1, 0, 1, 0, -1]
/-- Rational coefficient vector 121 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow121 : Fin 9 → ℚ := ![69, 69, 69, 69, 69, 69, 269, -131, -131]
/-- Rational coefficient vector 122 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow122 : Fin 9 → ℚ := ![69, 69, 69, -331, 69, -131, 269, 69, -131]
/-- Rational coefficient vector 123 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow123 : Fin 9 → ℚ := ![69, 69, 69, -131, -131, -131, 269, 69, -131]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 124). -/
noncomputable def coordinateRow124 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 841 3200), (mkRat 841 3200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 125). -/
noncomputable def coordinateRow125 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 241 1800), (mkRat 241 1800), (mkRat 469 1800), (mkRat 469 1800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 126). -/
noncomputable def coordinateRow126 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 800), (mkRat 427 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 127). -/
noncomputable def coordinateRow127 : Fin 9 → ℚ := ![(mkRat 59 1500), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 500), (mkRat 131 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 128). -/
noncomputable def coordinateRow128 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 500), (mkRat 131 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 129). -/
noncomputable def coordinateRow129 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 83 2000), (mkRat 179 4000), (mkRat 179 4000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 500), (mkRat 131 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 130). -/
noncomputable def coordinateRow130 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 151 3200), (mkRat 151 3200), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 800), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 131). -/
noncomputable def coordinateRow131 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 41 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 800), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 132). -/
noncomputable def coordinateRow132 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 89 1800), (mkRat 19 150), (mkRat 241 1800), (mkRat 469 1800), (mkRat 469 1800)]
/-- Rational coefficient vector 133 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow133 : Fin 9 → ℚ := ![(mkRat 2096 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13)]
/-- Rational coefficient vector 134 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow134 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13)]
/-- Rational coefficient vector 135 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow135 : Fin 9 → ℚ := ![0, (mkRat (-6000) 13), (mkRat 6000 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 136 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow136 : Fin 9 → ℚ := ![(mkRat (-1310) 13), (mkRat (-1310) 13), (mkRat (-5310) 13), (mkRat 690 13), (mkRat 690 13), (mkRat 690 13), (mkRat (-1310) 13), (mkRat 690 13), (mkRat 690 13)]
/-- Rational coefficient vector 137 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow137 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), (mkRat 1600 13), (mkRat (-1600) 13), 0, 0]
/-- Rational coefficient vector 138 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow138 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1800) 13), (mkRat 1800 13), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 139). -/
noncomputable def coordinateRow139 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 11 240), (mkRat 11 240), (mkRat 19 150), (mkRat 241 1800), (mkRat 469 1800), (mkRat 469 1800)]
/-- Rational coefficient vector 140 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow140 : Fin 9 → ℚ := ![0, 0, 0, (mkRat 1800 13), (mkRat (-1800) 13), (mkRat (-1800) 13), (mkRat 1800 13), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 141). -/
noncomputable def coordinateRow141 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 800), (mkRat 207 800)]
/-- Rational coefficient vector 142 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow142 : Fin 9 → ℚ := ![(mkRat (-1310) 13), (mkRat (-7310) 13), (mkRat 690 13), (mkRat 690 13), (mkRat 690 13), (mkRat 690 13), (mkRat (-1310) 13), (mkRat 690 13), (mkRat 690 13)]
/-- Rational coefficient vector 143 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow143 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat 4248 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 144 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow144 : Fin 9 → ℚ := ![0, 0, (mkRat (-3200) 13), (mkRat 1600 13), (mkRat 1600 13), (mkRat 1600 13), (mkRat (-1600) 13), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 145). -/
noncomputable def coordinateRow145 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 241 5400), (mkRat 241 5400), (mkRat 241 5400), (mkRat 19 150), (mkRat 241 1800), (mkRat 469 1800), (mkRat 469 1800)]
/-- Rational coefficient vector 146 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow146 : Fin 9 → ℚ := ![0, 0, (mkRat 3600 13), (mkRat (-1800) 13), (mkRat (-1800) 13), (mkRat (-1800) 13), (mkRat 1800 13), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 147). -/
noncomputable def coordinateRow147 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 13 100), (mkRat 13 100), (mkRat 13 50), (mkRat 13 50)]
/-- Rational coefficient vector 148 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow148 : Fin 9 → ℚ := ![(mkRat (-4965) 13), (mkRat (-7965) 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat (-1965) 13), (mkRat 1035 13), (mkRat 1035 13)]
/-- Rational coefficient vector 149 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow149 : Fin 9 → ℚ := ![131, 731, -69, -69, -69, -69, 131, -69, -69]
/-- Rational coefficient vector 150 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow150 : Fin 9 → ℚ := ![0, (mkRat (-4800) 13), (mkRat 4800 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 151 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow151 : Fin 9 → ℚ := ![0, (mkRat (-4800) 13), (mkRat 1600 13), (mkRat 1600 13), (mkRat 1600 13), (mkRat 1600 13), (mkRat (-1600) 13), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 152). -/
noncomputable def coordinateRow152 : Fin 9 → ℚ := ![(mkRat 111 2800), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 359 2800), (mkRat 93 700), (mkRat 731 2800), (mkRat 731 2800)]
/-- Rational coefficient vector 153 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow153 : Fin 9 → ℚ := ![0, (mkRat 8400 13), (mkRat (-2800) 13), (mkRat (-2800) 13), (mkRat (-2800) 13), (mkRat (-2800) 13), (mkRat 2800 13), 0, 0]
/-- Rational coefficient vector 154 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow154 : Fin 9 → ℚ := ![0, (mkRat (-5400) 13), (mkRat 5400 13), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 155). -/
noncomputable def coordinateRow155 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 19 150), (mkRat 19 150), (mkRat 19 75), (mkRat 317 1200)]
/-- Rational coefficient vector 156 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow156 : Fin 9 → ℚ := ![(mkRat (-2648) 13), (mkRat (-4248) 13), (mkRat 552 13), (mkRat 552 13), (mkRat 552 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat 2152 13)]
/-- Rational coefficient vector 157 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow157 : Fin 9 → ℚ := ![(mkRat 1986 13), (mkRat 3186 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat 786 13), (mkRat (-414) 13), (mkRat (-414) 13)]
/-- Rational coefficient vector 158 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow158 : Fin 9 → ℚ := ![-200, -400, 200, 200, 200, 200, -200, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 159). -/
noncomputable def coordinateRow159 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 173 1400), (mkRat 93 700), (mkRat 359 1400), (mkRat 93 350)]
/-- Rational coefficient vector 160 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow160 : Fin 9 → ℚ := ![(mkRat 1400 13), (mkRat 2800 13), (mkRat (-1400) 13), (mkRat (-1400) 13), (mkRat (-1400) 13), (mkRat (-1400) 13), (mkRat 1400 13), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 161). -/
noncomputable def coordinateRow161 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 93 700), (mkRat 93 700), (mkRat 359 1400), (mkRat 359 1400)]
/-- Rational coefficient vector 162 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow162 : Fin 9 → ℚ := ![(mkRat (-1800) 13), (mkRat (-3600) 13), 0, 0, 0, (mkRat 1800 13), 0, (mkRat (-1800) 13), (mkRat 1800 13)]
/-- Rational coefficient vector 163 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow163 : Fin 9 → ℚ := ![(mkRat 2317 13), (mkRat 3717 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-1883) 13)]
/-- Rational coefficient vector 164 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow164 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-1200) 13), (mkRat 1200 13)]
/-- Rational coefficient vector 165 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow165 : Fin 9 → ℚ := ![(mkRat (-1200) 13), (mkRat (-2400) 13), (mkRat 1200 13), (mkRat 1200 13), (mkRat 1200 13), (mkRat 1200 13), (mkRat (-1200) 13), (mkRat (-1200) 13), (mkRat 1200 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 166). -/
noncomputable def coordinateRow166 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 207 1600), (mkRat 11 80), (mkRat 207 800), (mkRat 207 800)]
/-- Rational coefficient vector 167 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow167 : Fin 9 → ℚ := ![(mkRat 1600 13), (mkRat 3200 13), (mkRat (-1600) 13), (mkRat (-1600) 13), (mkRat (-1600) 13), (mkRat (-1600) 13), (mkRat 1600 13), (mkRat 1600 13), (mkRat (-1600) 13)]
/-- Rational coefficient vector 168 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow168 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-1400) 13), (mkRat 1400 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 6 (vector 169). -/
noncomputable def coordinateRow169 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 19 150), (mkRat 19 150), (mkRat 207 800), (mkRat 207 800)]
/-- Rational coefficient vector 170 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow170 : Fin 9 → ℚ := ![(mkRat 496 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat 496 13)]
/-- Rational coefficient vector 171 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow171 : Fin 9 → ℚ := ![(mkRat 1200 13), (mkRat 2400 13), 0, 0, 0, (mkRat (-1200) 13), 0, (mkRat 1200 13), (mkRat (-1200) 13)]
/-- Rational coefficient vector 172 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow172 : Fin 9 → ℚ := ![131, 131, 531, -69, -69, -69, 131, -69, -69]
/-- Rational coefficient vector 173 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow173 : Fin 9 → ℚ := ![331, 531, -69, -69, -69, -69, 131, 131, -269]
/-- Rational coefficient vector 174 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow174 : Fin 9 → ℚ := ![331, 531, -69, -69, -69, -69, 131, -69, -69]
/-- Rational coefficient vector 175 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow175 : Fin 9 → ℚ := ![1, 2, 0, 0, 0, -1, 0, 1, -1]
/-- Rational coefficient vector 176 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow176 : Fin 9 → ℚ := ![0, 3, -1, -1, -1, -1, 1, 0, 0]
/-- Rational coefficient vector 177 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow177 : Fin 9 → ℚ := ![1, 2, -1, -1, -1, -1, 1, 0, 0]
/-- Rational coefficient vector 178 for linear forms on the atom exponents in the 9-atom cover, part 6. -/
noncomputable def coordinateRow178 : Fin 9 → ℚ := ![1, 2, -1, -1, -1, -1, 1, 1, -1]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex0 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow15, coordinateRow16, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex1 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow19, coordinateRow20, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex2 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow22, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow23, coordinateRow24, coordinateRow25, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex3 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow26, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow27, coordinateRow28, ![131, 531, -269, 131, 131, -69, 131, -69, -69], coordinateRow16, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex4 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow26, coordinateRow6, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow27, coordinateRow28, coordinateRow29, coordinateRow20, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex5 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow26, ![(mkRat 9 220), (mkRat 9 220), (mkRat 193 4400), (mkRat 193 4400), (mkRat 193 4400), (mkRat 579 4400), (mkRat 579 4400), (mkRat 193 880), (mkRat 669 2200)], coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow27, coordinateRow30, ![(mkRat (-1441) 13), (mkRat (-5841) 13), (mkRat 2959 13), (mkRat (-1441) 13), (mkRat (-1441) 13), (mkRat 759 13), (mkRat (-1441) 13), (mkRat 759 13), (mkRat 759 13)], ![(mkRat 1179 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat (-621) 13)], coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex6 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow31, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow32, coordinateRow33, coordinateRow34, coordinateRow15, coordinateRow16, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex7 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow31, coordinateRow5, coordinateRow6, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow32, coordinateRow33, coordinateRow34, coordinateRow19, coordinateRow20, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex8 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow31, coordinateRow5, coordinateRow22, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow32, coordinateRow33, coordinateRow35, coordinateRow24, coordinateRow25, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex9 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow31, coordinateRow36, coordinateRow22, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow32, coordinateRow37, coordinateRow38, coordinateRow39, coordinateRow25, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex10 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow40, coordinateRow31, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow41, coordinateRow42, coordinateRow43, coordinateRow34, coordinateRow15, coordinateRow16, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex11 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow40, coordinateRow31, coordinateRow5, coordinateRow6, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow41, coordinateRow42, coordinateRow43, coordinateRow34, coordinateRow19, coordinateRow20, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex12 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow40, coordinateRow31, coordinateRow5, coordinateRow22, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow41, coordinateRow42, coordinateRow43, coordinateRow35, coordinateRow24, coordinateRow25, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex13 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow40, coordinateRow31, coordinateRow36, coordinateRow22, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow41, coordinateRow42, coordinateRow44, coordinateRow38, coordinateRow39, coordinateRow25, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex14 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow40, coordinateRow45, coordinateRow36, coordinateRow22, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow41, coordinateRow23, coordinateRow46, coordinateRow47, coordinateRow39, coordinateRow25, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex15 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow48, coordinateRow40, coordinateRow31, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow49, coordinateRow50, coordinateRow51, coordinateRow43, coordinateRow34, coordinateRow15, coordinateRow16, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex16 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow48, coordinateRow40, coordinateRow31, coordinateRow5, coordinateRow6, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow49, coordinateRow50, coordinateRow51, coordinateRow43, coordinateRow34, coordinateRow19, coordinateRow20, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex17 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow48, coordinateRow40, coordinateRow31, coordinateRow5, coordinateRow22, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow49, coordinateRow50, coordinateRow51, coordinateRow43, coordinateRow35, coordinateRow24, coordinateRow25, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex18 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow48, coordinateRow40, coordinateRow31, coordinateRow36, coordinateRow22, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow49, coordinateRow50, coordinateRow51, coordinateRow44, coordinateRow38, coordinateRow39, coordinateRow25, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex19 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow48, coordinateRow40, coordinateRow45, coordinateRow36, coordinateRow22, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow49, coordinateRow50, ![(mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 2648 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13)], coordinateRow46, coordinateRow47, coordinateRow39, coordinateRow25, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex20 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow48, ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 173 1400), (mkRat 93 700), (mkRat 31 140), (mkRat 421 1400)], coordinateRow45, coordinateRow36, coordinateRow22, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow49, coordinateRow52, ![(mkRat 483 13), (mkRat 483 13), (mkRat 483 13), (mkRat (-917) 13), (mkRat (-917) 13), (mkRat (-2317) 13), (mkRat 483 13), (mkRat 483 13), (mkRat 483 13)], coordinateRow53, coordinateRow47, coordinateRow39, coordinateRow25, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex21 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow68],
       ![coordinateRow69, coordinateRow70, coordinateRow71, coordinateRow72, coordinateRow73, coordinateRow74, ![(mkRat 655 3), (mkRat 655 3), 885, (mkRat (-1345) 3), (mkRat 655 3), -115, (mkRat 655 3), -115, -115], coordinateRow75, coordinateRow76], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex22 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow65, coordinateRow66, coordinateRow77, coordinateRow68],
       ![coordinateRow69, coordinateRow70, coordinateRow71, coordinateRow72, coordinateRow73, coordinateRow74, ![(mkRat 655 3), (mkRat 655 3), (mkRat 655 3), (mkRat 655 3), (mkRat 655 3), (mkRat 655 3), -115, -115, -115], coordinateRow78, coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex23 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow65, ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 43 1100), (mkRat 43 1100), (mkRat 169 1100), (mkRat 169 1100), (mkRat 51 220), (mkRat 593 2200)], coordinateRow67, coordinateRow68],
       ![coordinateRow69, coordinateRow70, coordinateRow71, coordinateRow72, coordinateRow73, ![0, -800, 800, 0, 0, 0, 0, 0, 0], ![(mkRat (-1441) 6), (mkRat (-1441) 6), (mkRat (-1947) 2), (mkRat 2959 6), (mkRat (-1441) 6), (mkRat 253 2), (mkRat (-1441) 6), (mkRat 253 2), (mkRat 253 2)], coordinateRow80, coordinateRow76], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex24 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow81, coordinateRow66, coordinateRow67, coordinateRow68],
       ![coordinateRow69, coordinateRow70, coordinateRow71, coordinateRow72, coordinateRow82, coordinateRow83, coordinateRow84, coordinateRow75, coordinateRow76], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex25 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow81, coordinateRow66, coordinateRow77, coordinateRow68],
       ![coordinateRow69, coordinateRow70, coordinateRow71, coordinateRow72, coordinateRow82, coordinateRow83, coordinateRow85, coordinateRow78, coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex26 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow81, coordinateRow86, coordinateRow77, coordinateRow68],
       ![coordinateRow69, coordinateRow70, coordinateRow71, coordinateRow72, coordinateRow82, ![(mkRat 655 2), (mkRat 655 2), (mkRat 655 2), (mkRat 655 2), (mkRat 655 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2)], coordinateRow87, coordinateRow88, coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex27 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow89, coordinateRow81, coordinateRow66, coordinateRow67, coordinateRow68],
       ![coordinateRow69, coordinateRow70, coordinateRow71, coordinateRow90, coordinateRow91, coordinateRow92, coordinateRow84, coordinateRow75, coordinateRow76], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex28 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow89, coordinateRow81, coordinateRow66, coordinateRow77, coordinateRow68],
       ![coordinateRow69, coordinateRow70, coordinateRow71, coordinateRow90, coordinateRow91, coordinateRow92, coordinateRow85, coordinateRow78, coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex29 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow89, coordinateRow81, coordinateRow86, coordinateRow77, coordinateRow68],
       ![coordinateRow69, coordinateRow70, coordinateRow71, coordinateRow90, coordinateRow91, coordinateRow93, coordinateRow87, coordinateRow88, coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex30 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow89, coordinateRow94, coordinateRow86, coordinateRow77, coordinateRow68],
       ![coordinateRow69, coordinateRow70, coordinateRow71, coordinateRow90, coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow88, coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex31 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow98, coordinateRow89, coordinateRow81, coordinateRow66, coordinateRow67, coordinateRow68],
       ![coordinateRow69, coordinateRow70, coordinateRow99, coordinateRow100, coordinateRow101, coordinateRow92, coordinateRow84, coordinateRow75, coordinateRow76], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex32 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow98, coordinateRow89, coordinateRow81, coordinateRow66, coordinateRow77, coordinateRow68],
       ![coordinateRow69, coordinateRow70, coordinateRow99, coordinateRow100, coordinateRow101, coordinateRow92, coordinateRow85, coordinateRow78, coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex33 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow98, coordinateRow89, coordinateRow81, coordinateRow86, coordinateRow77, coordinateRow68],
       ![coordinateRow69, coordinateRow70, coordinateRow99, coordinateRow100, coordinateRow101, coordinateRow93, coordinateRow87, coordinateRow88, coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex34 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow98, coordinateRow89, coordinateRow94, coordinateRow86, coordinateRow77, coordinateRow68],
       ![coordinateRow69, coordinateRow70, coordinateRow99, coordinateRow100, coordinateRow102, coordinateRow96, coordinateRow97, coordinateRow88, coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex35 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow98, coordinateRow103, coordinateRow94, coordinateRow86, coordinateRow77, coordinateRow68],
       ![coordinateRow69, coordinateRow70, coordinateRow99, coordinateRow80, coordinateRow104, coordinateRow105, coordinateRow97, coordinateRow88, coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex36 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow60, coordinateRow61, coordinateRow106, coordinateRow98, coordinateRow89, coordinateRow81, coordinateRow66, coordinateRow67, coordinateRow68],
       ![coordinateRow69, coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow101, coordinateRow92, coordinateRow84, coordinateRow75, coordinateRow76], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex37 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow60, coordinateRow61, coordinateRow106, coordinateRow98, coordinateRow89, coordinateRow81, coordinateRow66, coordinateRow77, coordinateRow68],
       ![coordinateRow69, coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow101, coordinateRow92, coordinateRow85, coordinateRow78, coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex38 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow60, coordinateRow61, coordinateRow106, coordinateRow98, coordinateRow89, coordinateRow81, coordinateRow86, coordinateRow77, coordinateRow68],
       ![coordinateRow69, coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow101, coordinateRow93, coordinateRow87, coordinateRow88, coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex39 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow60, coordinateRow61, coordinateRow106, coordinateRow98, coordinateRow89, coordinateRow94, coordinateRow86, coordinateRow77, coordinateRow68],
       ![coordinateRow69, coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow102, coordinateRow96, coordinateRow97, coordinateRow88, coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex40 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow60, coordinateRow61, coordinateRow106, coordinateRow98, coordinateRow103, coordinateRow94, coordinateRow86, coordinateRow77, coordinateRow68],
       ![coordinateRow69, coordinateRow107, coordinateRow108, coordinateRow110, coordinateRow104, coordinateRow105, coordinateRow97, coordinateRow88, coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex41 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow60, coordinateRow61, coordinateRow106, coordinateRow111, coordinateRow103, coordinateRow94, coordinateRow86, coordinateRow77, coordinateRow68],
       ![coordinateRow69, coordinateRow107, coordinateRow95, coordinateRow112, coordinateRow113, coordinateRow105, coordinateRow97, coordinateRow88, coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex42 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow60, coordinateRow114, coordinateRow106, coordinateRow98, coordinateRow89, coordinateRow81, coordinateRow66, coordinateRow67, coordinateRow68],
       ![coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow109, coordinateRow101, coordinateRow92, coordinateRow84, coordinateRow75, coordinateRow76], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex43 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow60, coordinateRow114, coordinateRow106, coordinateRow98, coordinateRow89, coordinateRow81, coordinateRow66, coordinateRow77, coordinateRow68],
       ![coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow109, coordinateRow101, coordinateRow92, coordinateRow85, coordinateRow78, coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex44 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow60, coordinateRow114, coordinateRow106, coordinateRow98, coordinateRow89, coordinateRow81, coordinateRow86, coordinateRow77, coordinateRow68],
       ![coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow109, coordinateRow101, coordinateRow93, coordinateRow87, coordinateRow88, coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex45 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow60, coordinateRow114, coordinateRow106, coordinateRow98, coordinateRow89, coordinateRow94, coordinateRow86, coordinateRow77, coordinateRow68],
       ![coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow109, coordinateRow102, coordinateRow96, coordinateRow97, coordinateRow88, coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex46 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow60, coordinateRow114, coordinateRow106, coordinateRow98, coordinateRow103, coordinateRow94, coordinateRow86, coordinateRow77, coordinateRow68],
       ![coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow110, coordinateRow104, coordinateRow105, coordinateRow97, coordinateRow88, coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex47 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow60, coordinateRow114, coordinateRow106, coordinateRow111, coordinateRow103, coordinateRow94, coordinateRow86, coordinateRow77, coordinateRow68],
       ![coordinateRow115, coordinateRow116, ![(mkRat 217 3), (mkRat 217 3), (mkRat 217 3), (mkRat 217 3), (mkRat 217 3), (mkRat 217 3), (mkRat (-1183) 3), (mkRat 217 3), (mkRat 217 3)], coordinateRow112, coordinateRow113, coordinateRow105, coordinateRow97, coordinateRow88, coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex48 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow60, coordinateRow114, ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 150), (mkRat 47 300), (mkRat 23 100), (mkRat 161 600)], coordinateRow111, coordinateRow103, coordinateRow94, coordinateRow86, coordinateRow77, coordinateRow68],
       ![coordinateRow115, ![(mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, -92], ![-93, -93, -93, -93, -93, -93, 507, -93, -93], ![(mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, -92, -92, (mkRat 524 3), -92], coordinateRow113, coordinateRow105, coordinateRow97, coordinateRow88, coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex49 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow124, coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow129, coordinateRow130, coordinateRow131, coordinateRow132],
       ![coordinateRow133, coordinateRow12, coordinateRow134, coordinateRow30, coordinateRow135, coordinateRow136, ![(mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 2648 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13)], coordinateRow137, coordinateRow138], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex50 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow124, coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow129, coordinateRow130, coordinateRow139, coordinateRow132],
       ![coordinateRow133, coordinateRow12, coordinateRow134, coordinateRow30, coordinateRow135, coordinateRow136, coordinateRow23, coordinateRow140, coordinateRow53], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex51 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow124, coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow129, ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 83 2000), (mkRat 83 2000), (mkRat 6 125), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 500), (mkRat 131 500)], coordinateRow131, coordinateRow132],
       ![coordinateRow133, coordinateRow12, coordinateRow134, coordinateRow30, coordinateRow135, coordinateRow27, ![(mkRat (-1310) 13), (mkRat (-1310) 13), (mkRat (-1310) 13), (mkRat (-3310) 13), (mkRat 690 13), (mkRat 690 13), (mkRat (-1310) 13), (mkRat 690 13), (mkRat 690 13)], coordinateRow23, coordinateRow138], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex52 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow124, coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow141, coordinateRow130, coordinateRow131, coordinateRow132],
       ![coordinateRow133, coordinateRow12, coordinateRow134, coordinateRow30, coordinateRow142, coordinateRow143, coordinateRow34, coordinateRow137, coordinateRow138], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex53 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow124, coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow141, coordinateRow130, coordinateRow139, coordinateRow132],
       ![coordinateRow133, coordinateRow12, coordinateRow134, coordinateRow30, coordinateRow142, coordinateRow143, coordinateRow144, coordinateRow140, coordinateRow53], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex54 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow124, coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow141, coordinateRow145, coordinateRow139, coordinateRow132],
       ![coordinateRow133, coordinateRow12, coordinateRow134, coordinateRow30, coordinateRow142, coordinateRow23, coordinateRow146, coordinateRow39, coordinateRow53], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex55 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow124, coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow147, coordinateRow141, coordinateRow130, coordinateRow131, coordinateRow132],
       ![coordinateRow133, coordinateRow12, coordinateRow134, coordinateRow148, coordinateRow149, coordinateRow150, coordinateRow34, coordinateRow137, coordinateRow138], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex56 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow124, coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow147, coordinateRow141, coordinateRow130, coordinateRow139, coordinateRow132],
       ![coordinateRow133, coordinateRow12, coordinateRow134, coordinateRow148, coordinateRow149, coordinateRow150, coordinateRow144, coordinateRow140, coordinateRow53], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex57 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow124, coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow147, coordinateRow141, coordinateRow145, coordinateRow139, coordinateRow132],
       ![coordinateRow133, coordinateRow12, coordinateRow134, coordinateRow148, coordinateRow149, coordinateRow151, coordinateRow146, coordinateRow39, coordinateRow53], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex58 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow124, coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow147, coordinateRow152, coordinateRow145, coordinateRow139, coordinateRow132],
       ![coordinateRow133, coordinateRow12, coordinateRow134, coordinateRow148, coordinateRow29, coordinateRow153, coordinateRow154, coordinateRow39, coordinateRow53], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex59 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow124, coordinateRow125, coordinateRow126, coordinateRow155, coordinateRow147, coordinateRow141, coordinateRow130, coordinateRow131, coordinateRow132],
       ![coordinateRow133, coordinateRow12, coordinateRow156, coordinateRow157, coordinateRow15, coordinateRow150, coordinateRow34, coordinateRow137, coordinateRow138], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex60 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow124, coordinateRow125, coordinateRow126, coordinateRow155, coordinateRow147, coordinateRow141, coordinateRow130, coordinateRow139, coordinateRow132],
       ![coordinateRow133, coordinateRow12, coordinateRow156, coordinateRow157, coordinateRow15, coordinateRow150, coordinateRow144, coordinateRow140, coordinateRow53], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex61 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow124, coordinateRow125, coordinateRow126, coordinateRow155, coordinateRow147, coordinateRow141, coordinateRow145, coordinateRow139, coordinateRow132],
       ![coordinateRow133, coordinateRow12, coordinateRow156, coordinateRow157, coordinateRow15, coordinateRow151, coordinateRow146, coordinateRow39, coordinateRow53], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex62 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow124, coordinateRow125, coordinateRow126, coordinateRow155, coordinateRow147, coordinateRow152, coordinateRow145, coordinateRow139, coordinateRow132],
       ![coordinateRow133, coordinateRow12, coordinateRow156, coordinateRow157, coordinateRow158, coordinateRow153, coordinateRow154, coordinateRow39, coordinateRow53], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex63 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow124, coordinateRow125, coordinateRow126, coordinateRow155, coordinateRow159, coordinateRow152, coordinateRow145, coordinateRow139, coordinateRow132],
       ![coordinateRow133, coordinateRow12, coordinateRow156, coordinateRow52, coordinateRow160, coordinateRow25, coordinateRow154, coordinateRow39, coordinateRow53], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex64 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow124, coordinateRow125, coordinateRow161, coordinateRow155, coordinateRow147, coordinateRow141, coordinateRow130, coordinateRow131, coordinateRow132],
       ![coordinateRow133, coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow15, coordinateRow150, coordinateRow34, coordinateRow137, coordinateRow138], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex65 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow124, coordinateRow125, coordinateRow161, coordinateRow155, coordinateRow147, coordinateRow141, coordinateRow130, coordinateRow139, coordinateRow132],
       ![coordinateRow133, coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow15, coordinateRow150, coordinateRow144, coordinateRow140, coordinateRow53], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex66 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow124, coordinateRow125, coordinateRow161, coordinateRow155, coordinateRow147, coordinateRow141, coordinateRow145, coordinateRow139, coordinateRow132],
       ![coordinateRow133, coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow15, coordinateRow151, coordinateRow146, coordinateRow39, coordinateRow53], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex67 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow124, coordinateRow125, coordinateRow161, coordinateRow155, coordinateRow147, coordinateRow152, coordinateRow145, coordinateRow139, coordinateRow132],
       ![coordinateRow133, coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow158, coordinateRow153, coordinateRow154, coordinateRow39, coordinateRow53], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow124, coordinateRow125, coordinateRow161, coordinateRow155, coordinateRow159, coordinateRow152, coordinateRow145, coordinateRow139, coordinateRow132],
       ![coordinateRow133, coordinateRow162, coordinateRow163, coordinateRow165, coordinateRow160, coordinateRow25, coordinateRow154, coordinateRow39, coordinateRow53], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow124, coordinateRow125, coordinateRow161, coordinateRow166, coordinateRow159, coordinateRow152, coordinateRow145, coordinateRow139, coordinateRow132],
       ![coordinateRow133, coordinateRow162, coordinateRow37, coordinateRow167, coordinateRow168, coordinateRow25, coordinateRow154, coordinateRow39, coordinateRow53], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow124, coordinateRow169, coordinateRow161, coordinateRow155, coordinateRow147, coordinateRow141, coordinateRow130, coordinateRow131, coordinateRow132],
       ![coordinateRow170, coordinateRow171, coordinateRow43, coordinateRow164, coordinateRow15, coordinateRow150, coordinateRow34, coordinateRow137, coordinateRow138], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow124, coordinateRow169, coordinateRow161, coordinateRow155, coordinateRow147, coordinateRow141, coordinateRow130, coordinateRow139, coordinateRow132],
       ![coordinateRow170, coordinateRow171, coordinateRow43, coordinateRow164, coordinateRow15, coordinateRow150, coordinateRow144, coordinateRow140, coordinateRow53], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow124, coordinateRow169, coordinateRow161, coordinateRow155, coordinateRow147, coordinateRow141, coordinateRow145, coordinateRow139, coordinateRow132],
       ![coordinateRow170, coordinateRow171, coordinateRow43, coordinateRow164, coordinateRow15, coordinateRow151, coordinateRow146, coordinateRow39, coordinateRow53], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex73 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow124, coordinateRow169, coordinateRow161, coordinateRow155, coordinateRow147, coordinateRow152, coordinateRow145, coordinateRow139, coordinateRow132],
       ![coordinateRow170, coordinateRow171, coordinateRow43, coordinateRow164, coordinateRow158, coordinateRow153, coordinateRow154, coordinateRow39, coordinateRow53], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow124, coordinateRow169, coordinateRow161, coordinateRow155, coordinateRow159, coordinateRow152, coordinateRow145, coordinateRow139, coordinateRow132],
       ![coordinateRow170, coordinateRow171, coordinateRow43, coordinateRow165, coordinateRow160, coordinateRow25, coordinateRow154, coordinateRow39, coordinateRow53], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow124, coordinateRow169, coordinateRow161, coordinateRow166, coordinateRow159, coordinateRow152, coordinateRow145, coordinateRow139, coordinateRow132],
       ![coordinateRow170, coordinateRow171, ![(mkRat (-483) 13), (mkRat (-1883) 13), (mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat 2317 13), (mkRat (-483) 13), (mkRat (-1883) 13), (mkRat 917 13)], coordinateRow167, coordinateRow168, coordinateRow25, coordinateRow154, coordinateRow39, coordinateRow53], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 6. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow124, coordinateRow169, ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 173 1400), (mkRat 93 700), (mkRat 731 2800), (mkRat 731 2800)], coordinateRow166, coordinateRow159, coordinateRow152, coordinateRow145, coordinateRow139, coordinateRow132],
       ![coordinateRow170, coordinateRow52, ![(mkRat 483 13), (mkRat 1883 13), (mkRat (-917) 13), (mkRat (-917) 13), (mkRat (-917) 13), (mkRat (-2317) 13), (mkRat 483 13), (mkRat 1883 13), (mkRat (-917) 13)], coordinateRow47, coordinateRow168, coordinateRow25, coordinateRow154, coordinateRow39, coordinateRow53], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 6, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2000 13))], [(6, (mkRat 1800 13))], [(11, (mkRat 10 13))], [(12, (mkRat 8 13))], [(2, 200)], [(13, (mkRat 1800 13))], [(0, (mkRat 2000 13))]]
/-- At leaf 1 of the 9-atom cover, part 6, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2000 13))], [(6, (mkRat 1800 13))], [(11, (mkRat 10 13))], [(12, (mkRat 8 13))], [(10, 200)], [(13, (mkRat 2800 13))], [(1, (mkRat 4000 13))]]
/-- At leaf 2 of the 9-atom cover, part 6, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2000 13))], [(6, (mkRat 1800 13))], [(5, (mkRat 4000 13))], [(12, (mkRat 15 13))], [(14, 1)], [(13, (mkRat 1800 13))], [(0, (mkRat 2000 13))]]
/-- At leaf 3 of the 9-atom cover, part 6, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2000 13))], [(6, (mkRat 1800 13))], [(5, (mkRat 4000 13))], [(2, (mkRat 3000 13))], [(14, (mkRat 11 13))], [(3, (mkRat 1800 13))], [(0, (mkRat 2000 13))]]
/-- At leaf 4 of the 9-atom cover, part 6, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2000 13))], [(6, (mkRat 1800 13))], [(5, (mkRat 4000 13))], [(12, (mkRat 15 13))], [(3, 200)], [(13, (mkRat 2800 13))], [(1, (mkRat 4000 13))]]
/-- At leaf 5 of the 9-atom cover, part 6, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2000 13))], [(13, (mkRat 1800 13))], [(11, (mkRat 7 13))], [(5, (mkRat 3200 13))], [(2, 200)], [(12, (mkRat 1800 13))], [(0, (mkRat 2000 13))]]
/-- At leaf 6 of the 9-atom cover, part 6, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1600 13))], [(14, (mkRat 2000 13))], [(13, (mkRat 1600 13))], [(6, (mkRat 1400 13))], [(5, (mkRat 3200 13))], [(2, 200)], [(12, (mkRat 1800 13))], [(0, (mkRat 2000 13))]]
/-- At leaf 7 of the 9-atom cover, part 6, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(9, (mkRat 1600 13))], [(4, (mkRat 1600 13))], [(14, (mkRat 1200 13))], [(7, (mkRat 1600 13))], [(6, (mkRat 1400 13))], [(5, (mkRat 3200 13))], [(2, 200)], [(12, (mkRat 1800 13))], [(0, (mkRat 2000 13))]]
/-- At leaf 8 of the 9-atom cover, part 6, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2000 13))], [(13, (mkRat 1800 13))], [(11, (mkRat 7 13))], [(5, (mkRat 3200 13))], [(10, 200)], [(12, (mkRat 2800 13))], [(1, (mkRat 4000 13))]]
/-- At leaf 9 of the 9-atom cover, part 6, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1600 13))], [(14, (mkRat 2000 13))], [(13, (mkRat 1600 13))], [(6, (mkRat 1400 13))], [(5, (mkRat 3200 13))], [(10, 200)], [(12, (mkRat 2800 13))], [(1, (mkRat 4000 13))]]
/-- At leaf 10 of the 9-atom cover, part 6, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(9, (mkRat 1600 13))], [(4, (mkRat 1600 13))], [(14, (mkRat 1200 13))], [(7, (mkRat 1600 13))], [(6, (mkRat 1400 13))], [(5, (mkRat 3200 13))], [(10, 200)], [(12, (mkRat 2800 13))], [(1, (mkRat 4000 13))]]
/-- At leaf 11 of the 9-atom cover, part 6, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, (mkRat 1600 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2000 13))], [(6, (mkRat 1800 13))], [(13, (mkRat 10 13))], [(3, (mkRat 1600 13))], [(10, (mkRat 1800 13))], [(2, (mkRat 2800 13))], [(1, (mkRat 4000 13))]]

end LeanGoldbach.CubeRootNinePolytopePart06
