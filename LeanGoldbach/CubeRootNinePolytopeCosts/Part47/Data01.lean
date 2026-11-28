/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootNinePolytopePart47

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 0). -/
noncomputable def coordinateRow0 : Fin 9 → ℚ := ![(mkRat 83 1800), (mkRat 83 1800), (mkRat 83 1800), (mkRat 31 300), (mkRat 31 300), (mkRat 269 1800), (mkRat 269 1800), (mkRat 269 1800), (mkRat 31 150)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 1). -/
noncomputable def coordinateRow1 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 207 1400), (mkRat 207 1400), (mkRat 227 1400), (mkRat 69 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 2). -/
noncomputable def coordinateRow2 : Fin 9 → ℚ := ![(mkRat 11 200), (mkRat 11 200), (mkRat 11 200), (mkRat 9 100), (mkRat 11 100), (mkRat 29 200), (mkRat 29 200), (mkRat 29 200), (mkRat 1 5)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 3). -/
noncomputable def coordinateRow3 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 89 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 207 1400), (mkRat 207 1400), (mkRat 207 1400), (mkRat 69 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 4). -/
noncomputable def coordinateRow4 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 641 4200), (mkRat 641 4200), (mkRat 641 4200), (mkRat 69 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 5). -/
noncomputable def coordinateRow5 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 207 1400), (mkRat 31 200), (mkRat 31 200), (mkRat 69 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 6). -/
noncomputable def coordinateRow6 : Fin 9 → ℚ := ![(mkRat 83 1800), (mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 31 300), (mkRat 269 1800), (mkRat 269 1800), (mkRat 269 1800), (mkRat 44 225)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 7). -/
noncomputable def coordinateRow7 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 79 1400), (mkRat 79 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 207 1400), (mkRat 207 1400), (mkRat 207 1400), (mkRat 69 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 8). -/
noncomputable def coordinateRow8 : Fin 9 → ℚ := ![(mkRat 117 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 107 1100), (mkRat 107 1100), (mkRat 331 2200), (mkRat 331 2200), (mkRat 331 2200), (mkRat 107 550)]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow9 : Fin 9 → ℚ := ![(mkRat 1179 20), (mkRat (-621) 20), (mkRat (-621) 20), (mkRat 1179 20), (mkRat (-621) 20), (mkRat (-621) 20), (mkRat (-621) 20), (mkRat (-621) 20), (mkRat 1179 20)]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow10 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, -70, 70, 0]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow11 : Fin 9 → ℚ := ![0, 0, 0, -50, 50, 0, 0, 0, 0]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow12 : Fin 9 → ℚ := ![0, -70, 70, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow13 : Fin 9 → ℚ := ![-210, 0, 0, -210, 0, 210, 0, 0, 0]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow14 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -140, 140, 0, 0]
/-- Rational coefficient vector 15 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow15 : Fin 9 → ℚ := ![0, 0, 0, 90, 90, 0, 0, 0, -90]
/-- Rational coefficient vector 16 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow16 : Fin 9 → ℚ := ![-140, 140, 0, -70, -70, 0, 0, 0, 70]
/-- Rational coefficient vector 17 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow17 : Fin 9 → ℚ := ![(mkRat 5841 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat 3641 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 18). -/
noncomputable def coordinateRow18 : Fin 9 → ℚ := ![(mkRat 131 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 1300), (mkRat 131 1300), (mkRat 393 2600), (mkRat 393 2600), (mkRat 393 2600), (mkRat 63 325)]
/-- Rational coefficient vector 19 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow19 : Fin 9 → ℚ := ![-180, 180, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 20 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow20 : Fin 9 → ℚ := ![(mkRat 1441 20), (mkRat 3641 20), (mkRat (-759) 20), (mkRat 1441 20), (mkRat (-2959) 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat 1441 20)]
/-- Rational coefficient vector 21 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow21 : Fin 9 → ℚ := ![260, -260, 0, 130, 130, 0, 0, 0, -130]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 22). -/
noncomputable def coordinateRow22 : Fin 9 → ℚ := ![(mkRat 159 3400), (mkRat 179 3400), (mkRat 179 3400), (mkRat 169 1700), (mkRat 169 1700), (mkRat 497 3400), (mkRat 517 3400), (mkRat 517 3400), (mkRat 169 850)]
/-- Rational coefficient vector 23 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow23 : Fin 9 → ℚ := ![(mkRat 3717 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat 2317 10), (mkRat (-483) 10), (mkRat (-1883) 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat (-483) 10)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 24). -/
noncomputable def coordinateRow24 : Fin 9 → ℚ := ![(mkRat 173 3800), (mkRat 193 3800), (mkRat 193 3800), (mkRat 193 1900), (mkRat 193 1900), (mkRat 559 3800), (mkRat 579 3800), (mkRat 579 3800), (mkRat 94 475)]
/-- Rational coefficient vector 25 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow25 : Fin 9 → ℚ := ![(mkRat 2979 10), (mkRat 1179 10), (mkRat (-621) 10), (mkRat 2979 10), (mkRat (-621) 10), (mkRat (-621) 10), (mkRat (-621) 10), (mkRat (-621) 10), (mkRat (-621) 10)]
/-- Rational coefficient vector 26 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow26 : Fin 9 → ℚ := ![(mkRat 2227 20), (mkRat 5627 20), (mkRat (-1173) 20), (mkRat 2227 20), (mkRat (-4573) 20), (mkRat (-1173) 20), (mkRat (-1173) 20), (mkRat (-1173) 20), (mkRat 2227 20)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 27). -/
noncomputable def coordinateRow27 : Fin 9 → ℚ := ![(mkRat 97 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 107 1100), (mkRat 107 1100), (mkRat 331 2200), (mkRat 331 2200), (mkRat 331 2200), (mkRat 56 275)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 28). -/
noncomputable def coordinateRow28 : Fin 9 → ℚ := ![(mkRat 193 3800), (mkRat 193 3800), (mkRat 193 3800), (mkRat 183 1900), (mkRat 183 1900), (mkRat 579 3800), (mkRat 579 3800), (mkRat 579 3800), (mkRat 94 475)]
/-- Rational coefficient vector 29 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow29 : Fin 9 → ℚ := ![-210, 0, 0, 0, 210, 210, 0, 0, -210]
/-- Rational coefficient vector 30 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow30 : Fin 9 → ℚ := ![-140, 140, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow31 : Fin 9 → ℚ := ![0, 0, 0, -190, -190, 0, 0, 0, 190]
/-- Rational coefficient vector 32 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow32 : Fin 9 → ℚ := ![0, 0, 0, -110, -110, 0, 0, 0, 110]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 33). -/
noncomputable def coordinateRow33 : Fin 9 → ℚ := ![(mkRat 111 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 1300), (mkRat 131 1300), (mkRat 393 2600), (mkRat 393 2600), (mkRat 393 2600), (mkRat 131 650)]
/-- Rational coefficient vector 34 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow34 : Fin 9 → ℚ := ![(mkRat 2751 40), (mkRat (-1449) 40), (mkRat (-1449) 40), (mkRat (-1449) 40), (mkRat (-1449) 40), (mkRat 2751 40), (mkRat 2751 40), (mkRat (-1449) 40), (mkRat (-1449) 40)]
/-- Rational coefficient vector 35 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow35 : Fin 9 → ℚ := ![(mkRat (-6903) 40), (mkRat 897 40), (mkRat 897 40), (mkRat (-4303) 40), (mkRat 897 40), (mkRat 3497 40), (mkRat (-1703) 40), (mkRat 897 40), (mkRat 897 40)]
/-- Rational coefficient vector 36 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow36 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -170, 170, 0, 0]
/-- Rational coefficient vector 37 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow37 : Fin 9 → ℚ := ![(mkRat 1179 20), (mkRat 2979 20), (mkRat (-621) 20), (mkRat 2979 20), (mkRat (-621) 20), (mkRat 1179 20), (mkRat (-2421) 20), (mkRat (-621) 20), (mkRat (-621) 20)]
/-- Rational coefficient vector 38 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow38 : Fin 9 → ℚ := ![(mkRat 2751 20), (mkRat 2751 20), (mkRat (-1449) 20), (mkRat 2751 20), (mkRat (-1449) 20), (mkRat 2751 20), (mkRat (-1449) 20), (mkRat (-1449) 20), (mkRat (-1449) 20)]
/-- Rational coefficient vector 39 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow39 : Fin 9 → ℚ := ![(mkRat (-4303) 20), (mkRat (-1703) 20), (mkRat 897 20), (mkRat (-1703) 20), (mkRat 3497 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20), (mkRat (-1703) 20)]
/-- Rational coefficient vector 40 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow40 : Fin 9 → ℚ := ![(mkRat (-917) 10), (mkRat (-2317) 10), (mkRat 483 10), (mkRat (-2317) 10), (mkRat 483 10), (mkRat (-917) 10), (mkRat 1883 10), (mkRat 483 10), (mkRat 483 10)]
/-- Rational coefficient vector 41 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow41 : Fin 9 → ℚ := ![(mkRat (-4303) 20), (mkRat (-1703) 20), (mkRat 897 20), (mkRat (-4303) 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 42). -/
noncomputable def coordinateRow42 : Fin 9 → ℚ := ![(mkRat 159 3400), (mkRat 159 3400), (mkRat 179 3400), (mkRat 169 1700), (mkRat 169 1700), (mkRat 517 3400), (mkRat 517 3400), (mkRat 517 3400), (mkRat 169 850)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 43). -/
noncomputable def coordinateRow43 : Fin 9 → ℚ := ![(mkRat 83 1800), (mkRat 83 1800), (mkRat 103 1800), (mkRat 31 300), (mkRat 31 300), (mkRat 269 1800), (mkRat 269 1800), (mkRat 269 1800), (mkRat 44 225)]
/-- Rational coefficient vector 44 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow44 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-1883) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20)]
/-- Rational coefficient vector 45 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow45 : Fin 9 → ℚ := ![-130, 130, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 46 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow46 : Fin 9 → ℚ := ![(mkRat (-1179) 20), (mkRat (-2979) 20), (mkRat 621 20), (mkRat (-1179) 20), (mkRat 2421 20), (mkRat 621 20), (mkRat 621 20), (mkRat 621 20), (mkRat (-1179) 20)]
/-- Rational coefficient vector 47 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow47 : Fin 9 → ℚ := ![(mkRat 2489 20), (mkRat 6289 20), (mkRat (-1311) 20), (mkRat 6289 20), (mkRat (-1311) 20), (mkRat (-1311) 20), (mkRat (-1311) 20), (mkRat (-1311) 20), (mkRat (-1311) 20)]
/-- Rational coefficient vector 48 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow48 : Fin 9 → ℚ := ![(mkRat 6903 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat 4303 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat (-897) 20)]
/-- Rational coefficient vector 49 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow49 : Fin 9 → ℚ := ![(mkRat (-10089) 20), (mkRat 1311 20), (mkRat 1311 20), (mkRat (-6289) 20), (mkRat 1311 20), (mkRat 1311 20), (mkRat 1311 20), (mkRat 1311 20), (mkRat 1311 20)]
/-- Rational coefficient vector 50 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow50 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -190, 190, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 51). -/
noncomputable def coordinateRow51 : Fin 9 → ℚ := ![(mkRat 29 600), (mkRat 29 600), (mkRat 11 200), (mkRat 29 300), (mkRat 29 300), (mkRat 91 600), (mkRat 91 600), (mkRat 91 600), (mkRat 1 5)]
/-- Rational coefficient vector 52 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow52 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat 2317 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20)]
/-- Rational coefficient vector 53 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow53 : Fin 9 → ℚ := ![0, 0, 0, -150, -150, 0, 0, 0, 150]
/-- Rational coefficient vector 54 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow54 : Fin 9 → ℚ := ![(mkRat (-393) 4), (mkRat (-993) 4), (mkRat 207 4), (mkRat (-993) 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4)]
/-- Rational coefficient vector 55 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow55 : Fin 9 → ℚ := ![-110, 110, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 56 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow56 : Fin 9 → ℚ := ![(mkRat 6289 20), (mkRat 2489 20), (mkRat (-1311) 20), (mkRat 2489 20), (mkRat (-5111) 20), (mkRat (-1311) 20), (mkRat (-1311) 20), (mkRat (-1311) 20), (mkRat 2489 20)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 57). -/
noncomputable def coordinateRow57 : Fin 9 → ℚ := ![(mkRat 29 600), (mkRat 29 600), (mkRat 29 600), (mkRat 29 300), (mkRat 31 300), (mkRat 91 600), (mkRat 91 600), (mkRat 91 600), (mkRat 1 5)]
/-- Rational coefficient vector 58 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow58 : Fin 9 → ℚ := ![(mkRat 131 4), (mkRat 131 4), (mkRat 131 4), (mkRat (-69) 4), (mkRat (-69) 4), (mkRat (-69) 4), (mkRat (-69) 4), (mkRat (-69) 4), (mkRat 131 4)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 59). -/
noncomputable def coordinateRow59 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 79 700), (mkRat 207 1400), (mkRat 207 1400), (mkRat 207 1400), (mkRat 69 350)]
/-- Rational coefficient vector 60 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow60 : Fin 9 → ℚ := ![0, -90, 90, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 61 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow61 : Fin 9 → ℚ := ![(mkRat (-917) 20), (mkRat (-917) 20), (mkRat (-917) 20), (mkRat (-917) 20), (mkRat 1883 20), (mkRat 483 20), (mkRat 483 20), (mkRat 483 20), (mkRat (-917) 20)]
/-- Rational coefficient vector 62 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow62 : Fin 9 → ℚ := ![(mkRat 131 4), (mkRat 131 4), (mkRat 131 4), (mkRat 131 4), (mkRat 131 4), (mkRat (-69) 4), (mkRat (-69) 4), (mkRat (-69) 4), (mkRat (-69) 4)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 63). -/
noncomputable def coordinateRow63 : Fin 9 → ℚ := ![(mkRat 131 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 121 1300), (mkRat 131 1300), (mkRat 393 2600), (mkRat 393 2600), (mkRat 393 2600), (mkRat 131 650)]
/-- Rational coefficient vector 64 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow64 : Fin 9 → ℚ := ![0, -150, 150, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 65 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow65 : Fin 9 → ℚ := ![(mkRat (-1703) 20), (mkRat (-1703) 20), (mkRat (-1703) 20), (mkRat (-4303) 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 66). -/
noncomputable def coordinateRow66 : Fin 9 → ℚ := ![(mkRat 11 200), (mkRat 11 200), (mkRat 11 200), (mkRat 1 10), (mkRat 1 10), (mkRat 29 200), (mkRat 29 200), (mkRat 29 200), (mkRat 1 5)]
/-- Rational coefficient vector 67 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow67 : Fin 9 → ℚ := ![(mkRat (-621) 20), (mkRat (-621) 20), (mkRat (-621) 20), (mkRat (-621) 20), (mkRat (-621) 20), (mkRat 1179 20), (mkRat (-621) 20), (mkRat (-621) 20), (mkRat 1179 20)]
/-- Rational coefficient vector 68 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow68 : Fin 9 → ℚ := ![100, 0, 0, 100, 0, -100, 0, 0, 0]
/-- Rational coefficient vector 69 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow69 : Fin 9 → ℚ := ![(mkRat 917 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat 917 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat (-483) 10)]
/-- Rational coefficient vector 70 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow70 : Fin 9 → ℚ := ![(mkRat (-2227) 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat (-5627) 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat 1173 20)]
/-- Rational coefficient vector 71 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow71 : Fin 9 → ℚ := ![(mkRat (-621) 10), (mkRat 1179 10), (mkRat (-621) 10), (mkRat (-621) 10), (mkRat (-621) 10), (mkRat 2979 10), (mkRat (-621) 10), (mkRat (-621) 10), (mkRat (-621) 10)]
/-- Rational coefficient vector 72 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow72 : Fin 9 → ℚ := ![(mkRat (-1883) 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-1883) 20), (mkRat (-1883) 20), (mkRat 2317 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20)]
/-- Rational coefficient vector 73 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow73 : Fin 9 → ℚ := ![(mkRat 2421 20), (mkRat (-2979) 20), (mkRat 621 20), (mkRat 2421 20), (mkRat 2421 20), (mkRat (-2979) 20), (mkRat 621 20), (mkRat 621 20), (mkRat (-1179) 20)]
/-- Rational coefficient vector 74 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow74 : Fin 9 → ℚ := ![(mkRat 1703 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat 4303 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat (-897) 20)]
/-- Rational coefficient vector 75 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow75 : Fin 9 → ℚ := ![(mkRat (-2489) 20), (mkRat 1311 20), (mkRat 1311 20), (mkRat 1311 20), (mkRat 1311 20), (mkRat (-6289) 20), (mkRat 1311 20), (mkRat 1311 20), (mkRat 1311 20)]
/-- Rational coefficient vector 76 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow76 : Fin 9 → ℚ := ![(mkRat (-269) 4), (mkRat 131 4), (mkRat 131 4), (mkRat (-469) 4), (mkRat (-69) 4), (mkRat 331 4), (mkRat (-69) 4), (mkRat (-69) 4), (mkRat 131 4)]
/-- Rational coefficient vector 77 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow77 : Fin 9 → ℚ := ![(mkRat 1883 20), (mkRat (-917) 20), (mkRat (-917) 20), (mkRat 1883 20), (mkRat 1883 20), (mkRat (-2317) 20), (mkRat 483 20), (mkRat 483 20), (mkRat (-917) 20)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 78). -/
noncomputable def coordinateRow78 : Fin 9 → ℚ := ![(mkRat 29 600), (mkRat 29 600), (mkRat 29 600), (mkRat 31 300), (mkRat 31 300), (mkRat 29 200), (mkRat 91 600), (mkRat 91 600), (mkRat 1 5)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 79). -/
noncomputable def coordinateRow79 : Fin 9 → ℚ := ![(mkRat 131 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 1300), (mkRat 131 1300), (mkRat 373 2600), (mkRat 393 2600), (mkRat 393 2600), (mkRat 131 650)]
/-- Rational coefficient vector 80 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow80 : Fin 9 → ℚ := ![(mkRat 131 2), (mkRat 131 2), (mkRat (-69) 2), (mkRat 131 2), (mkRat (-69) 2), (mkRat 131 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2)]
/-- Rational coefficient vector 81 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow81 : Fin 9 → ℚ := ![-170, 170, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 82 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow82 : Fin 9 → ℚ := ![(mkRat 207 4), (mkRat (-393) 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4), (mkRat (-993) 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4)]
/-- Rational coefficient vector 83 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow83 : Fin 9 → ℚ := ![(mkRat (-1311) 20), (mkRat 2489 20), (mkRat (-1311) 20), (mkRat 2489 20), (mkRat 2489 20), (mkRat 6289 20), (mkRat (-1311) 20), (mkRat (-1311) 20), (mkRat (-5111) 20)]
/-- Rational coefficient vector 84 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow84 : Fin 9 → ℚ := ![-190, 190, 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 85). -/
noncomputable def coordinateRow85 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 37 350), (mkRat 37 350), (mkRat 207 1400), (mkRat 207 1400), (mkRat 207 1400), (mkRat 69 350)]
/-- Rational coefficient vector 86 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow86 : Fin 9 → ℚ := ![0, 0, 0, -70, 70, 0, 0, 0, 0]
/-- Rational coefficient vector 87 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow87 : Fin 9 → ℚ := ![(mkRat 1883 20), (mkRat (-917) 20), (mkRat (-917) 20), (mkRat 3283 20), (mkRat 483 20), (mkRat (-2317) 20), (mkRat 483 20), (mkRat 483 20), (mkRat (-917) 20)]
/-- Rational coefficient vector 88 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow88 : Fin 9 → ℚ := ![(mkRat (-621) 20), (mkRat (-621) 20), (mkRat (-621) 20), (mkRat 1179 20), (mkRat 1179 20), (mkRat 1179 20), (mkRat (-621) 20), (mkRat (-621) 20), (mkRat (-621) 20)]
/-- Rational coefficient vector 89 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow89 : Fin 9 → ℚ := ![100, 0, 0, 0, -100, -100, 0, 0, 100]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 90). -/
noncomputable def coordinateRow90 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 207 1400), (mkRat 207 1400), (mkRat 207 1400), (mkRat 37 175)]
/-- Rational coefficient vector 91 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow91 : Fin 9 → ℚ := ![(mkRat 483 20), (mkRat (-917) 20), (mkRat 483 20), (mkRat (-917) 20), (mkRat (-917) 20), (mkRat (-2317) 20), (mkRat 483 20), (mkRat 483 20), (mkRat 1883 20)]
/-- Rational coefficient vector 92 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow92 : Fin 9 → ℚ := ![-131, -331, 69, -131, 269, 69, 69, 69, -131]
/-- Rational coefficient vector 93 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow93 : Fin 9 → ℚ := ![-531, 69, 69, -331, 69, 69, 69, 69, 69]
/-- Rational coefficient vector 94 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow94 : Fin 9 → ℚ := ![2, -2, 0, 1, 1, 0, 0, 0, -1]
/-- Rational coefficient vector 95 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow95 : Fin 9 → ℚ := ![-531, 69, 69, -331, 69, 269, -131, 69, 69]
/-- Rational coefficient vector 96 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow96 : Fin 9 → ℚ := ![-331, -131, 69, -331, 69, 69, 69, 69, 69]
/-- Rational coefficient vector 97 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow97 : Fin 9 → ℚ := ![-131, -331, 69, -331, 69, -131, 269, 69, 69]
/-- Rational coefficient vector 98 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow98 : Fin 9 → ℚ := ![-131, -331, 69, -331, 69, 69, 69, 69, 69]
/-- Rational coefficient vector 99 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow99 : Fin 9 → ℚ := ![-131, 69, 69, 69, 69, -331, 69, 69, 69]
/-- Rational coefficient vector 100 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow100 : Fin 9 → ℚ := ![269, -331, 69, 269, 269, -331, 69, 69, -131]
/-- Rational coefficient vector 101 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow101 : Fin 9 → ℚ := ![69, -131, 69, 69, 69, -331, 69, 69, 69]
/-- Rational coefficient vector 102 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow102 : Fin 9 → ℚ := ![-69, 131, -69, 131, 131, 331, -69, -69, -269]
/-- Rational coefficient vector 103 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow103 : Fin 9 → ℚ := ![131, -69, -69, 131, 131, 331, -69, -69, -269]
/-- Rational coefficient vector 104 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow104 : Fin 9 → ℚ := ![269, -131, -131, 469, 69, -331, 69, 69, -131]
/-- Rational coefficient vector 105 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow105 : Fin 9 → ℚ := ![-331, -131, 69, -131, 269, 69, 69, 69, -131]
/-- Rational coefficient vector 106 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow106 : Fin 9 → ℚ := ![-131, -131, -131, -331, 69, 69, 69, 69, 69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 107). -/
noncomputable def coordinateRow107 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 83 2000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 441 2000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 108). -/
noncomputable def coordinateRow108 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 6 125), (mkRat 6 125), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 107 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 109). -/
noncomputable def coordinateRow109 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 11 80), (mkRat 69 320)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 110). -/
noncomputable def coordinateRow110 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 427 3200), (mkRat 427 3200), (mkRat 69 320)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 111). -/
noncomputable def coordinateRow111 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 6 125), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 107 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 112). -/
noncomputable def coordinateRow112 : Fin 9 → ℚ := ![(mkRat 131 3000), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 107 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 113). -/
noncomputable def coordinateRow113 : Fin 9 → ℚ := ![(mkRat 29 680), (mkRat 29 680), (mkRat 29 680), (mkRat 87 680), (mkRat 56 425), (mkRat 56 425), (mkRat 56 425), (mkRat 56 425), (mkRat 369 1700)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 114). -/
noncomputable def coordinateRow114 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 19 150), (mkRat 19 150), (mkRat 469 3600), (mkRat 469 3600), (mkRat 469 3600), (mkRat 131 600)]
/-- Rational coefficient vector 115 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow115 : Fin 9 → ℚ := ![(mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13)]
/-- Rational coefficient vector 116 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow116 : Fin 9 → ℚ := ![(mkRat (-1000) 13), (mkRat 1000 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 117 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow117 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0]
/-- Rational coefficient vector 118 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow118 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-3200) 13), (mkRat 3200 13), 0, 0]
/-- Rational coefficient vector 119 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow119 : Fin 9 → ℚ := ![0, (mkRat (-2000) 13), (mkRat 2000 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 120 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow120 : Fin 9 → ℚ := ![(mkRat 1965 13), (mkRat 1965 13), (mkRat (-1035) 13), (mkRat 1965 13), (mkRat 1965 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13)]
/-- Rational coefficient vector 121 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow121 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-3400) 13), (mkRat 3400 13), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 122). -/
noncomputable def coordinateRow122 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 1 8), (mkRat 13 100), (mkRat 13 100), (mkRat 13 100), (mkRat 13 100), (mkRat 11 50)]
/-- Rational coefficient vector 123 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow123 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-3600) 13), (mkRat 3600 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 124). -/
noncomputable def coordinateRow124 : Fin 9 → ℚ := ![(mkRat 103 2200), (mkRat 103 2200), (mkRat 103 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 119 550)]
/-- Rational coefficient vector 125 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow125 : Fin 9 → ℚ := ![0, 0, 0, -200, 200, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 126). -/
noncomputable def coordinateRow126 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 41 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 320)]
/-- Rational coefficient vector 127 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow127 : Fin 9 → ℚ := ![(mkRat 1441 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 128). -/
noncomputable def coordinateRow128 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 19 150), (mkRat 19 150), (mkRat 19 150), (mkRat 317 2400), (mkRat 317 2400), (mkRat 131 600)]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow129 : Fin 9 → ℚ := ![0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 130). -/
noncomputable def coordinateRow130 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 19 150), (mkRat 19 150), (mkRat 19 150), (mkRat 19 150), (mkRat 11 80), (mkRat 131 600)]
/-- Rational coefficient vector 131 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow131 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-2400) 13), (mkRat 2400 13), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 132). -/
noncomputable def coordinateRow132 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 151 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 133). -/
noncomputable def coordinateRow133 : Fin 9 → ℚ := ![(mkRat 6 125), (mkRat 6 125), (mkRat 83 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 83 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 134). -/
noncomputable def coordinateRow134 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 11 80), (mkRat 69 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 135). -/
noncomputable def coordinateRow135 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 6 125), (mkRat 83 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 179 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 136). -/
noncomputable def coordinateRow136 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 359 2800), (mkRat 359 2800), (mkRat 359 2800), (mkRat 93 700), (mkRat 93 700), (mkRat 69 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 137). -/
noncomputable def coordinateRow137 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 289 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 138). -/
noncomputable def coordinateRow138 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 9 100), (mkRat 1 8), (mkRat 13 100), (mkRat 13 100), (mkRat 13 100), (mkRat 13 100), (mkRat 7 40)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 139). -/
noncomputable def coordinateRow139 : Fin 9 → ℚ := ![(mkRat 179 4000), (mkRat 179 4000), (mkRat 179 2000), (mkRat 511 4000), (mkRat 511 4000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 69 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 140). -/
noncomputable def coordinateRow140 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 317 2400), (mkRat 317 2400), (mkRat 317 2400), (mkRat 69 400)]
/-- Rational coefficient vector 141 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow141 : Fin 9 → ℚ := ![(mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 142 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow142 : Fin 9 → ℚ := ![(mkRat 655 13), (mkRat 655 13), (mkRat (-345) 13), (mkRat 655 13), (mkRat 655 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat (-345) 13)]
/-- Rational coefficient vector 143 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow143 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-2800) 13), (mkRat 2800 13), 0, 0]
/-- Rational coefficient vector 144 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow144 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 145). -/
noncomputable def coordinateRow145 : Fin 9 → ℚ := ![(mkRat 29 680), (mkRat 29 680), (mkRat 29 340), (mkRat 87 680), (mkRat 56 425), (mkRat 56 425), (mkRat 56 425), (mkRat 56 425), (mkRat 593 3400)]
/-- Rational coefficient vector 146 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow146 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-4800) 13), (mkRat 4800 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 147). -/
noncomputable def coordinateRow147 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 9 100), (mkRat 51 400), (mkRat 51 400), (mkRat 13 100), (mkRat 13 100), (mkRat 13 100), (mkRat 7 40)]
/-- Rational coefficient vector 148 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow148 : Fin 9 → ℚ := ![(mkRat 496 13), -208, (mkRat (-1104) 13), (mkRat 496 13), (mkRat 496 13), (mkRat 496 13), (mkRat 496 13), (mkRat (-1104) 13), (mkRat 496 13)]
/-- Rational coefficient vector 149 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow149 : Fin 9 → ℚ := ![(mkRat (-1380) 13), (mkRat (-5380) 13), (mkRat (-1380) 13), (mkRat (-1380) 13), (mkRat (-1380) 13), (mkRat 6620 13), (mkRat 2620 13), (mkRat (-1380) 13), (mkRat (-1380) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 150). -/
noncomputable def coordinateRow150 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 83 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 179 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 151). -/
noncomputable def coordinateRow151 : Fin 9 → ℚ := ![(mkRat 179 4000), (mkRat 179 4000), (mkRat 179 2000), (mkRat 511 4000), (mkRat 511 4000), (mkRat 511 4000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 703 4000)]
/-- Rational coefficient vector 152 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow152 : Fin 9 → ℚ := ![(mkRat (-966) 13), (mkRat (-3766) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat 4634 13), (mkRat (-966) 13), (mkRat (-966) 13)]
/-- Rational coefficient vector 153 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow153 : Fin 9 → ℚ := ![0, 0, 0, 0, -400, 400, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 154). -/
noncomputable def coordinateRow154 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 427 3200), (mkRat 427 3200), (mkRat 69 400)]
/-- Rational coefficient vector 155 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow155 : Fin 9 → ℚ := ![(mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 156). -/
noncomputable def coordinateRow156 : Fin 9 → ℚ := ![(mkRat 29 680), (mkRat 79 1700), (mkRat 303 3400), (mkRat 87 680), (mkRat 87 680), (mkRat 87 680), (mkRat 56 425), (mkRat 56 425), (mkRat 593 3400)]
/-- Rational coefficient vector 157 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow157 : Fin 9 → ℚ := ![(mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 310 13), (mkRat 310 13), (mkRat 310 13), (mkRat 310 13), (mkRat (-690) 13), (mkRat 310 13)]
/-- Rational coefficient vector 158 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow158 : Fin 9 → ℚ := ![(mkRat 2620 13), (mkRat (-1380) 13), (mkRat (-1380) 13), (mkRat 2620 13), (mkRat 2620 13), (mkRat (-5380) 13), (mkRat (-1380) 13), (mkRat (-1380) 13), (mkRat 2620 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 159). -/
noncomputable def coordinateRow159 : Fin 9 → ℚ := ![(mkRat 1 23), (mkRat 213 4600), (mkRat 413 4600), (mkRat 587 4600), (mkRat 587 4600), (mkRat 3 23), (mkRat 3 23), (mkRat 3 23), (mkRat 4 23)]
/-- Rational coefficient vector 160 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow160 : Fin 9 → ℚ := ![262, -138, -138, 262, -138, -138, -138, -138, 262]
/-- Rational coefficient vector 161 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow161 : Fin 9 → ℚ := ![(mkRat (-3013) 13), (mkRat 1587 13), (mkRat 1587 13), (mkRat (-3013) 13), (mkRat (-3013) 13), (mkRat 6187 13), (mkRat 1587 13), (mkRat 1587 13), (mkRat (-3013) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 162). -/
noncomputable def coordinateRow162 : Fin 9 → ℚ := ![(mkRat 9 220), (mkRat 103 2200), (mkRat 193 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 37 275), (mkRat 193 1100)]
/-- Rational coefficient vector 163 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow163 : Fin 9 → ℚ := ![(mkRat (-552) 13), (mkRat (-2152) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 164 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow164 : Fin 9 → ℚ := ![(mkRat 759 13), (mkRat 2959 13), (mkRat 759 13), (mkRat 759 13), (mkRat 759 13), (mkRat (-1441) 13), (mkRat (-3641) 13), (mkRat 759 13), (mkRat 759 13)]
/-- Rational coefficient vector 165 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow165 : Fin 9 → ℚ := ![(mkRat (-2227) 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat (-2227) 13), (mkRat (-2227) 13), (mkRat 1173 13), (mkRat 4573 13), (mkRat 1173 13), (mkRat (-2227) 13)]
/-- Rational coefficient vector 166 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow166 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-3400) 13), (mkRat 3400 13), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 167). -/
noncomputable def coordinateRow167 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 359 2800), (mkRat 359 2800), (mkRat 359 2800), (mkRat 359 2800), (mkRat 93 700), (mkRat 31 175)]
/-- Rational coefficient vector 168 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow168 : Fin 9 → ℚ := ![(mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-3766) 13), (mkRat (-966) 13), (mkRat 1834 13)]
/-- Rational coefficient vector 169 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow169 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-4000) 13), (mkRat 4000 13), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 170). -/
noncomputable def coordinateRow170 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 41 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 400)]
/-- Rational coefficient vector 171 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow171 : Fin 9 → ℚ := ![(mkRat 310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 310 13), (mkRat 310 13), (mkRat 310 13), (mkRat 310 13), (mkRat 310 13), (mkRat (-690) 13)]
/-- Rational coefficient vector 172 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow172 : Fin 9 → ℚ := ![(mkRat 552 13), (mkRat 2152 13), (mkRat 552 13), (mkRat 552 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat 552 13)]
/-- Rational coefficient vector 173 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow173 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-2200) 13), (mkRat 2200 13), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 174). -/
noncomputable def coordinateRow174 : Fin 9 → ℚ := ![(mkRat 103 2200), (mkRat 103 2200), (mkRat 193 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 193 1100)]
/-- Rational coefficient vector 175 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow175 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-2800) 13), (mkRat 2800 13), 0]
/-- Rational coefficient vector 176 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow176 : Fin 9 → ℚ := ![69, 269, 69, 69, 69, -331, -131, 69, 69]
/-- Rational coefficient vector 177 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow177 : Fin 9 → ℚ := ![69, 269, 69, 69, 69, -131, -331, 69, 69]
/-- Rational coefficient vector 178 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow178 : Fin 9 → ℚ := ![69, 269, 69, 69, 69, -131, -131, -131, 69]
/-- Rational coefficient vector 179 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow179 : Fin 9 → ℚ := ![131, -69, -69, 131, 131, -69, -269, -69, 131]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 180). -/
noncomputable def coordinateRow180 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 2 25), (mkRat 2 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 181). -/
noncomputable def coordinateRow181 : Fin 9 → ℚ := ![(mkRat 83 1600), (mkRat 83 1600), (mkRat 83 1600), (mkRat 193 1600), (mkRat 193 1600), (mkRat 193 1600), (mkRat 193 1600), (mkRat 193 1600), (mkRat 193 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 182). -/
noncomputable def coordinateRow182 : Fin 9 → ℚ := ![(mkRat 23 400), (mkRat 23 400), (mkRat 2 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 183). -/
noncomputable def coordinateRow183 : Fin 9 → ℚ := ![(mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 11 80), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 184). -/
noncomputable def coordinateRow184 : Fin 9 → ℚ := ![(mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 101 800), (mkRat 101 800), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 185). -/
noncomputable def coordinateRow185 : Fin 9 → ℚ := ![(mkRat 13 200), (mkRat 13 200), (mkRat 13 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 186). -/
noncomputable def coordinateRow186 : Fin 9 → ℚ := ![(mkRat 29 520), (mkRat 29 520), (mkRat 29 520), (mkRat 29 260), (mkRat 317 2600), (mkRat 317 2600), (mkRat 317 2600), (mkRat 317 2600), (mkRat 607 2600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 187). -/
noncomputable def coordinateRow187 : Fin 9 → ℚ := ![(mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 200), (mkRat 23 200), (mkRat 49 400), (mkRat 49 400), (mkRat 49 400), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 188). -/
noncomputable def coordinateRow188 : Fin 9 → ℚ := ![(mkRat 193 3200), (mkRat 193 3200), (mkRat 193 3200), (mkRat 359 3200), (mkRat 359 3200), (mkRat 193 1600), (mkRat 193 1600), (mkRat 193 1600), (mkRat 149 640)]
/-- Rational coefficient vector 189 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow189 : Fin 9 → ℚ := ![(mkRat (-200) 9), (mkRat 200 9), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 190 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow190 : Fin 9 → ℚ := ![(mkRat (-184) 9), (mkRat (-184) 9), (mkRat (-184) 9), (mkRat 1048 27), (mkRat (-184) 9), (mkRat (-184) 9), (mkRat (-184) 9), (mkRat (-184) 9), (mkRat 1048 27)]
/-- Rational coefficient vector 191 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow191 : Fin 9 → ℚ := ![0, (mkRat (-400) 9), (mkRat 400 9), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 192 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow192 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-400) 9), (mkRat 400 9), 0]
/-- Rational coefficient vector 193 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow193 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-800) 9), (mkRat 800 9), 0, 0]
/-- Rational coefficient vector 194 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow194 : Fin 9 → ℚ := ![(mkRat 131 3), (mkRat 131 3), -23, (mkRat 131 3), (mkRat 131 3), -23, -23, -23, -23]
/-- Rational coefficient vector 195 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow195 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-2600) 27), (mkRat 2600 27), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 196). -/
noncomputable def coordinateRow196 : Fin 9 → ℚ := ![(mkRat 131 2200), (mkRat 131 2200), (mkRat 131 2200), (mkRat 47 440), (mkRat 131 1100), (mkRat 131 1100), (mkRat 131 1100), (mkRat 131 1100), (mkRat 131 550)]
/-- Rational coefficient vector 197 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow197 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-3200) 27), (mkRat 3200 27), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 198). -/
noncomputable def coordinateRow198 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 179 800), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 199). -/
noncomputable def coordinateRow199 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 41 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 179 800), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 200). -/
noncomputable def coordinateRow200 : Fin 9 → ℚ := ![(mkRat 41 800), (mkRat 41 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 83 400), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 201). -/
noncomputable def coordinateRow201 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 151 1600), (mkRat 69 320), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 202). -/
noncomputable def coordinateRow202 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 320), (mkRat 427 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 203). -/
noncomputable def coordinateRow203 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 17 200), (mkRat 17 200), (mkRat 9 100), (mkRat 9 100), (mkRat 43 200), (mkRat 13 50)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 204). -/
noncomputable def coordinateRow204 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 47 560), (mkRat 47 560), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 607 2800), (mkRat 731 2800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 205). -/
noncomputable def coordinateRow205 : Fin 9 → ℚ := ![(mkRat 29 680), (mkRat 29 680), (mkRat 29 340), (mkRat 29 340), (mkRat 303 3400), (mkRat 303 3400), (mkRat 303 3400), (mkRat 369 1700), (mkRat 883 3400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 206). -/
noncomputable def coordinateRow206 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 225), (mkRat 317 3600), (mkRat 317 3600), (mkRat 317 3600), (mkRat 317 3600), (mkRat 131 600), (mkRat 469 1800)]
/-- Rational coefficient vector 207 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow207 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 208 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow208 : Fin 9 → ℚ := ![(mkRat (-800) 13), (mkRat 800 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 209 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow209 : Fin 9 → ℚ := ![(mkRat 524 13), (mkRat 524 13), (mkRat 524 13), (mkRat 524 13), (mkRat 524 13), (mkRat (-276) 13), (mkRat (-276) 13), (mkRat (-276) 13), (mkRat (-276) 13)]
/-- Rational coefficient vector 210 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow210 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0]
/-- Rational coefficient vector 211 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow211 : Fin 9 → ℚ := ![(mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13)]
/-- Rational coefficient vector 212 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow212 : Fin 9 → ℚ := ![0, 0, 0, 0, -200, 200, 0, 0, 0]
/-- Rational coefficient vector 213 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow213 : Fin 9 → ℚ := ![0, 0, (mkRat (-3600) 13), (mkRat 3600 13), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 214). -/
noncomputable def coordinateRow214 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 289 3200), (mkRat 289 3200), (mkRat 69 320), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 215). -/
noncomputable def coordinateRow215 : Fin 9 → ℚ := ![(mkRat 9 220), (mkRat 9 220), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 119 550), (mkRat 579 2200)]
/-- Rational coefficient vector 216 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow216 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-3200) 13), (mkRat 3200 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 217). -/
noncomputable def coordinateRow217 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 9 80), (mkRat 31 200), (mkRat 31 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 218). -/
noncomputable def coordinateRow218 : Fin 9 → ℚ := ![(mkRat 41 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 117 1000), (mkRat 19 125), (mkRat 31 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 219). -/
noncomputable def coordinateRow219 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 2 25), (mkRat 23 200), (mkRat 23 150), (mkRat 23 75)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 220). -/
noncomputable def coordinateRow220 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 59 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 31 200), (mkRat 49 160)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 221). -/
noncomputable def coordinateRow221 : Fin 9 → ℚ := ![(mkRat 17 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 9 80), (mkRat 31 200), (mkRat 121 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 222). -/
noncomputable def coordinateRow222 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 121 800), (mkRat 49 160)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 223). -/
noncomputable def coordinateRow223 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 47 600), (mkRat 47 600), (mkRat 23 200), (mkRat 23 150), (mkRat 23 75)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 224). -/
noncomputable def coordinateRow224 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 121 1600), (mkRat 121 1600), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 31 200), (mkRat 49 160)]
/-- Rational coefficient vector 225 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow225 : Fin 9 → ℚ := ![-92, (mkRat 124 3), (mkRat 124 3), (mkRat 124 3), -92, -92, -92, (mkRat 124 3), (mkRat 124 3)]
/-- Rational coefficient vector 226 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow226 : Fin 9 → ℚ := ![(mkRat 655 6), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat 655 6)]
/-- Rational coefficient vector 227 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow227 : Fin 9 → ℚ := ![0, 0, 0, 0, -300, 300, 0, 0, 0]
/-- Rational coefficient vector 228 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow228 : Fin 9 → ℚ := ![0, (mkRat (-800) 3), (mkRat 800 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 229 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow229 : Fin 9 → ℚ := ![(mkRat 262 3), (mkRat 262 3), (mkRat 262 3), -46, -46, -46, -46, (mkRat 262 3), -46]
/-- Rational coefficient vector 230 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow230 : Fin 9 → ℚ := ![-92, (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, (mkRat 524 3), -92, -92]
/-- Rational coefficient vector 231 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow231 : Fin 9 → ℚ := ![0, 0, 0, -600, 600, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 232). -/
noncomputable def coordinateRow232 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 29 380), (mkRat 29 380), (mkRat 29 380), (mkRat 37 475), (mkRat 37 475), (mkRat 441 3800), (mkRat 293 1900), (mkRat 583 1900)]
/-- Rational coefficient vector 233 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow233 : Fin 9 → ℚ := ![0, 0, (mkRat (-1600) 3), (mkRat 1600 3), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 234). -/
noncomputable def coordinateRow234 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 71 600), (mkRat 23 150), (mkRat 23 75)]
/-- Rational coefficient vector 235 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow235 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1900) 3), (mkRat 1900 3), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 236). -/
noncomputable def coordinateRow236 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 61 800), (mkRat 61 800), (mkRat 61 800), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 31 200), (mkRat 49 160)]
/-- Rational coefficient vector 237 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow237 : Fin 9 → ℚ := ![(mkRat 262 3), (mkRat 262 3), (mkRat 262 3), (mkRat 262 3), (mkRat 262 3), -46, -46, -46, -46]
/-- Rational coefficient vector 238 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow238 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 239). -/
noncomputable def coordinateRow239 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 107 1400), (mkRat 107 1400), (mkRat 107 1400), (mkRat 107 1400), (mkRat 11 140), (mkRat 81 700), (mkRat 31 200), (mkRat 107 350)]
/-- Rational coefficient vector 240 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow240 : Fin 9 → ℚ := ![0, 0, 0, -800, 800, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 241). -/
noncomputable def coordinateRow241 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 9 80), (mkRat 93 400), (mkRat 93 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 242). -/
noncomputable def coordinateRow242 : Fin 9 → ℚ := ![(mkRat 41 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 117 1000), (mkRat 231 1000), (mkRat 231 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 243). -/
noncomputable def coordinateRow243 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 2 25), (mkRat 23 200), (mkRat 23 100), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 244). -/
noncomputable def coordinateRow244 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 183 800), (mkRat 183 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 245). -/
noncomputable def coordinateRow245 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 47 600), (mkRat 47 600), (mkRat 23 200), (mkRat 23 100), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 246). -/
noncomputable def coordinateRow246 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 39 500), (mkRat 39 500), (mkRat 39 500), (mkRat 23 200), (mkRat 23 100), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 247). -/
noncomputable def coordinateRow247 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 3 40), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 23 100), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 248). -/
noncomputable def coordinateRow248 : Fin 9 → ℚ := ![(mkRat 41 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 117 1000), (mkRat 57 250), (mkRat 117 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 249). -/
noncomputable def coordinateRow249 : Fin 9 → ℚ := ![(mkRat 103 2600), (mkRat 97 1300), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 303 2600), (mkRat 3 13), (mkRat 3 13)]
/-- Rational coefficient vector 250 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow250 : Fin 9 → ℚ := ![(mkRat 655 3), (mkRat 655 3), -115, -115, -115, -115, -115, (mkRat 655 3), -115]
/-- Rational coefficient vector 251 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow251 : Fin 9 → ℚ := ![0, 0, -500, 500, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 252 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow252 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-500) 3), (mkRat 500 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 253). -/
noncomputable def coordinateRow253 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 121 1600), (mkRat 121 1600), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 369 1600), (mkRat 369 1600)]
/-- Rational coefficient vector 254 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow254 : Fin 9 → ℚ := ![0, (mkRat (-1300) 3), (mkRat 1300 3), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 255). -/
noncomputable def coordinateRow255 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 29 380), (mkRat 29 380), (mkRat 29 380), (mkRat 37 475), (mkRat 37 475), (mkRat 441 3800), (mkRat 219 950), (mkRat 219 950)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 256). -/
noncomputable def coordinateRow256 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 350), (mkRat 73 280)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 257). -/
noncomputable def coordinateRow257 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 79 700), (mkRat 69 350), (mkRat 69 280)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 258). -/
noncomputable def coordinateRow258 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 37 175), (mkRat 69 280)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 259). -/
noncomputable def coordinateRow259 : Fin 9 → ℚ := ![(mkRat 111 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 1300), (mkRat 131 1300), (mkRat 131 1300), (mkRat 131 1300), (mkRat 131 650), (mkRat 131 520)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 260). -/
noncomputable def coordinateRow260 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 19 100), (mkRat 29 120)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 261). -/
noncomputable def coordinateRow261 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 37 350), (mkRat 37 350), (mkRat 69 350), (mkRat 69 280)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 262). -/
noncomputable def coordinateRow262 : Fin 9 → ℚ := ![(mkRat 83 1800), (mkRat 31 600), (mkRat 31 600), (mkRat 22 225), (mkRat 22 225), (mkRat 31 300), (mkRat 31 300), (mkRat 181 900), (mkRat 89 360)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 263). -/
noncomputable def coordinateRow263 : Fin 9 → ℚ := ![(mkRat 29 600), (mkRat 29 600), (mkRat 11 200), (mkRat 29 300), (mkRat 29 300), (mkRat 31 300), (mkRat 31 300), (mkRat 1 5), (mkRat 149 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 264). -/
noncomputable def coordinateRow264 : Fin 9 → ℚ := ![(mkRat 19 400), (mkRat 19 400), (mkRat 43 800), (mkRat 19 200), (mkRat 81 800), (mkRat 81 800), (mkRat 81 800), (mkRat 81 400), (mkRat 1 4)]
/-- Rational coefficient vector 265 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow265 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20)]
/-- Rational coefficient vector 266 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow266 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -70, 70, 0, 0]
/-- Rational coefficient vector 267 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow267 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-483) 20)]
/-- Rational coefficient vector 268 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow268 : Fin 9 → ℚ := ![-130, -130, 0, 130, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 269 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow269 : Fin 9 → ℚ := ![(mkRat 393 10), (mkRat 393 10), (mkRat 393 10), (mkRat 393 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10)]
/-- Rational coefficient vector 270 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow270 : Fin 9 → ℚ := ![0, -140, -140, 0, 0, 140, 0, 0, 0]
/-- Rational coefficient vector 271 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow271 : Fin 9 → ℚ := ![0, 360, 0, -180, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 272 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow272 : Fin 9 → ℚ := ![0, -150, 150, 150, -150, 0, 0, 0, 0]
/-- Rational coefficient vector 273 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow273 : Fin 9 → ℚ := ![0, 0, 0, -160, 160, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 274). -/
noncomputable def coordinateRow274 : Fin 9 → ℚ := ![(mkRat 173 3800), (mkRat 193 3800), (mkRat 193 3800), (mkRat 183 1900), (mkRat 193 1900), (mkRat 193 1900), (mkRat 193 1900), (mkRat 193 950), (mkRat 189 760)]
/-- Rational coefficient vector 275 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow275 : Fin 9 → ℚ := ![0, 190, -190, -190, 190, 0, 0, 0, 0]
/-- Rational coefficient vector 276 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow276 : Fin 9 → ℚ := ![0, -160, 160, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 277). -/
noncomputable def coordinateRow277 : Fin 9 → ℚ := ![(mkRat 29 600), (mkRat 29 600), (mkRat 29 600), (mkRat 29 300), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 1 5), (mkRat 149 600)]
/-- Rational coefficient vector 278 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow278 : Fin 9 → ℚ := ![0, 0, 0, 0, -140, 140, 0, 0, 0]
/-- Rational coefficient vector 279 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow279 : Fin 9 → ℚ := ![0, -150, -150, 0, 150, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 280). -/
noncomputable def coordinateRow280 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 89 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 350), (mkRat 69 280)]
/-- Rational coefficient vector 281 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow281 : Fin 9 → ℚ := ![(mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat 393 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10)]
/-- Rational coefficient vector 282 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow282 : Fin 9 → ℚ := ![0, 70, 70, 0, 0, -70, 0, 0, 0]
/-- Rational coefficient vector 283 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow283 : Fin 9 → ℚ := ![0, 0, 0, 0, -180, 180, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 284). -/
noncomputable def coordinateRow284 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 11 200), (mkRat 11 200), (mkRat 1 10), (mkRat 1 10), (mkRat 1 10), (mkRat 1 10), (mkRat 1 5), (mkRat 49 200)]
/-- Rational coefficient vector 285 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow285 : Fin 9 → ℚ := ![0, 0, 0, -190, 190, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 286). -/
noncomputable def coordinateRow286 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 11 200), (mkRat 1 10), (mkRat 1 10), (mkRat 1 10), (mkRat 1 10), (mkRat 1 5), (mkRat 51 200)]
/-- Rational coefficient vector 287 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow287 : Fin 9 → ℚ := ![0, -200, 0, 100, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 288). -/
noncomputable def coordinateRow288 : Fin 9 → ℚ := ![(mkRat 3 50), (mkRat 3 50), (mkRat 3 50), (mkRat 19 200), (mkRat 19 200), (mkRat 19 200), (mkRat 19 200), (mkRat 19 100), (mkRat 1 4)]
/-- Rational coefficient vector 289 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow289 : Fin 9 → ℚ := ![(mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20)]
/-- Rational coefficient vector 290 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow290 : Fin 9 → ℚ := ![40, 40, 0, -40, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 291 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow291 : Fin 9 → ℚ := ![(mkRat (-207) 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat 993 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10)]
/-- Rational coefficient vector 292 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow292 : Fin 9 → ℚ := ![140, 0, -140, -140, 0, 140, 0, 0, 0]
/-- Rational coefficient vector 293 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow293 : Fin 9 → ℚ := ![-180, 0, 180, 180, -180, 0, 0, 0, 0]
/-- Rational coefficient vector 294 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow294 : Fin 9 → ℚ := ![-70, 0, 70, 70, 0, -70, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 295). -/
noncomputable def coordinateRow295 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 19 200), (mkRat 19 200), (mkRat 31 300), (mkRat 31 300), (mkRat 119 600), (mkRat 1 4)]
/-- Rational coefficient vector 296 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow296 : Fin 9 → ℚ := ![(mkRat 131 5), (mkRat 131 5), (mkRat 131 5), (mkRat 131 5), (mkRat 131 5), (mkRat (-69) 5), (mkRat (-69) 5), (mkRat (-69) 5), (mkRat (-69) 5)]
/-- Rational coefficient vector 297 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow297 : Fin 9 → ℚ := ![(mkRat 917 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat 917 10), (mkRat 917 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10)]
/-- Rational coefficient vector 298 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow298 : Fin 9 → ℚ := ![(mkRat 207 5), (mkRat 207 5), (mkRat (-393) 5), (mkRat (-993) 5), (mkRat (-393) 5), (mkRat 207 5), (mkRat 207 5), (mkRat 207 5), (mkRat 207 5)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 47 (vector 299). -/
noncomputable def coordinateRow299 : Fin 9 → ℚ := ![(mkRat 131 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 121 1300), (mkRat 131 1300), (mkRat 131 1300), (mkRat 131 1300), (mkRat 131 650), (mkRat 131 520)]
/-- Rational coefficient vector 300 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow300 : Fin 9 → ℚ := ![0, -2, 0, 1, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 301 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow301 : Fin 9 → ℚ := ![0, 1, -1, -1, 1, 0, 0, 0, 0]
/-- Rational coefficient vector 302 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow302 : Fin 9 → ℚ := ![0, -1, -1, 0, 1, 0, 0, 0, 0]
/-- Rational coefficient vector 303 for linear forms on the atom exponents in the 9-atom cover, part 47. -/
noncomputable def coordinateRow303 : Fin 9 → ℚ := ![1, 0, -1, -1, 1, 0, 0, 0, 0]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex0 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow15, coordinateRow16, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex1 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow8, coordinateRow18],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow19, coordinateRow20, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex2 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow23, coordinateRow15, ![(mkRat 2317 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat 1617 10), (mkRat (-1183) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat 217 10)], ![(mkRat (-9027) 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat (-5627) 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat 1173 20)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex3 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow24, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow23, coordinateRow25, ![(mkRat (-6289) 10), (mkRat (-2489) 10), (mkRat 1311 10), (mkRat (-4389) 10), (mkRat 3211 10), (mkRat 1311 10), (mkRat 1311 10), (mkRat 1311 10), (mkRat (-589) 10)], coordinateRow26], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex4 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow7, coordinateRow27, coordinateRow28],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow29, coordinateRow14, ![(mkRat 917 20), (mkRat 2317 20), (mkRat (-483) 20), (mkRat 2317 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20)], ![(mkRat (-5841) 40), (mkRat 759 40), (mkRat 759 40), (mkRat (-3641) 40), (mkRat 759 40), (mkRat 759 40), (mkRat 759 40), (mkRat 759 40), (mkRat 759 40)], ![(mkRat 10089 40), (mkRat (-1311) 40), (mkRat (-1311) 40), (mkRat (-1311) 40), (mkRat (-8911) 40), (mkRat (-1311) 40), (mkRat (-1311) 40), (mkRat (-1311) 40), (mkRat 6289 40)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex5 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow7, coordinateRow28, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow29, coordinateRow14, coordinateRow30, coordinateRow31, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex6 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow7, coordinateRow27, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow29, ![(mkRat 3717 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-3283) 10), (mkRat (-1883) 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat 2317 10)], ![(mkRat 2317 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat 917 10), (mkRat (-1883) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat 917 10)], coordinateRow32, ![(mkRat (-9027) 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat 7973 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat (-5627) 20)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex7 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow33, coordinateRow6, coordinateRow7, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow34, coordinateRow35, coordinateRow15, ![(mkRat 917 20), (mkRat 2317 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-1883) 20), (mkRat 917 20), (mkRat (-1883) 20), (mkRat (-483) 20), (mkRat 917 20)], coordinateRow36], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex8 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow33, coordinateRow6, coordinateRow24, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow34, coordinateRow35, coordinateRow37, ![(mkRat (-2489) 20), (mkRat (-6289) 20), (mkRat 1311 20), (mkRat (-2489) 20), (mkRat 5111 20), (mkRat (-2489) 20), (mkRat 5111 20), (mkRat 1311 20), (mkRat (-2489) 20)], coordinateRow26], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex9 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow33, coordinateRow7, coordinateRow27, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow34, ![(mkRat (-6903) 40), (mkRat 897 40), (mkRat 897 40), (mkRat 897 40), (mkRat 6097 40), (mkRat 3497 40), (mkRat (-1703) 40), (mkRat 897 40), (mkRat (-4303) 40)], ![(mkRat 917 20), (mkRat 2317 20), (mkRat (-483) 20), (mkRat 2317 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-1883) 20), (mkRat (-483) 20), (mkRat (-483) 20)], coordinateRow32, coordinateRow36], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 9-atom cover, part 47. -/
noncomputable def quadratureSimplex10 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow33, coordinateRow5, coordinateRow27, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow38, coordinateRow39, coordinateRow40, coordinateRow32, ![(mkRat 2227 20), (mkRat 5627 20), (mkRat (-1173) 20), (mkRat 5627 20), (mkRat (-1173) 20), (mkRat (-1173) 20), (mkRat (-1173) 20), (mkRat (-1173) 20), (mkRat (-1173) 20)]], 0, []⟩

end LeanGoldbach.CubeRootNinePolytopePart47
