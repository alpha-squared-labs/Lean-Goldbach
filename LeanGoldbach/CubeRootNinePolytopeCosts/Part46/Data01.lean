/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootNinePolytopePart46

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 0). -/
noncomputable def coordinateRow0 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 207 1400), (mkRat 207 1400), (mkRat 73 280)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 1). -/
noncomputable def coordinateRow1 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 207 1400), (mkRat 227 1400), (mkRat 69 280)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 2). -/
noncomputable def coordinateRow2 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 89 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 207 1400), (mkRat 207 1400), (mkRat 69 280)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 3). -/
noncomputable def coordinateRow3 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 79 700), (mkRat 207 1400), (mkRat 207 1400), (mkRat 69 280)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 4). -/
noncomputable def coordinateRow4 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 31 200), (mkRat 31 200), (mkRat 69 280)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 5). -/
noncomputable def coordinateRow5 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 37 350), (mkRat 37 350), (mkRat 207 1400), (mkRat 207 1400), (mkRat 69 280)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 6). -/
noncomputable def coordinateRow6 : Fin 9 → ℚ := ![(mkRat 11 200), (mkRat 11 200), (mkRat 11 200), (mkRat 1 10), (mkRat 1 10), (mkRat 1 10), (mkRat 29 200), (mkRat 29 200), (mkRat 49 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 7). -/
noncomputable def coordinateRow7 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 11 75), (mkRat 11 75), (mkRat 29 120)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 8). -/
noncomputable def coordinateRow8 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 11 200), (mkRat 11 200), (mkRat 1 10), (mkRat 1 10), (mkRat 1 10), (mkRat 3 20), (mkRat 3 20), (mkRat 49 200)]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow9 : Fin 9 → ℚ := ![(mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20)]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow10 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, -70, 70, 0]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow11 : Fin 9 → ℚ := ![0, -70, 70, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow12 : Fin 9 → ℚ := ![0, 0, 0, 0, -70, 70, 0, 0, 0]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow13 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 2317 20), (mkRat (-483) 20), (mkRat (-483) 20)]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow14 : Fin 9 → ℚ := ![0, 0, 0, -140, 140, 0, 0, 0, 0]
/-- Rational coefficient vector 15 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow15 : Fin 9 → ℚ := ![100, 100, 0, -100, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 16 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow16 : Fin 9 → ℚ := ![-100, 100, 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 17). -/
noncomputable def coordinateRow17 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 79 1400), (mkRat 79 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 207 1400), (mkRat 207 1400), (mkRat 69 280)]
/-- Rational coefficient vector 18 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow18 : Fin 9 → ℚ := ![(mkRat (-269) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat 731 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 19). -/
noncomputable def coordinateRow19 : Fin 9 → ℚ := ![(mkRat 97 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 107 1100), (mkRat 28 275), (mkRat 28 275), (mkRat 331 2200), (mkRat 331 2200), (mkRat 109 440)]
/-- Rational coefficient vector 20 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow20 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat 2317 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20)]
/-- Rational coefficient vector 21 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow21 : Fin 9 → ℚ := ![140, 140, 0, -140, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 22). -/
noncomputable def coordinateRow22 : Fin 9 → ℚ := ![(mkRat 19 400), (mkRat 43 800), (mkRat 43 800), (mkRat 19 200), (mkRat 81 800), (mkRat 81 800), (mkRat 119 800), (mkRat 119 800), (mkRat 1 4)]
/-- Rational coefficient vector 23 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow23 : Fin 9 → ℚ := ![-220, 0, 0, 110, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 24 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow24 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat 2317 20), (mkRat (-483) 20), (mkRat 2317 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20)]
/-- Rational coefficient vector 25 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow25 : Fin 9 → ℚ := ![(mkRat 538 5), (mkRat 138 5), (mkRat 138 5), (mkRat (-1462) 5), (mkRat 138 5), (mkRat 138 5), (mkRat 138 5), (mkRat 138 5), (mkRat 138 5)]
/-- Rational coefficient vector 26 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow26 : Fin 9 → ℚ := ![(mkRat (-1883) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 2317 20), (mkRat 2317 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20)]
/-- Rational coefficient vector 27 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow27 : Fin 9 → ℚ := ![200, 0, 0, -100, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 28). -/
noncomputable def coordinateRow28 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 19 200), (mkRat 31 300), (mkRat 31 300), (mkRat 11 75), (mkRat 11 75), (mkRat 1 4)]
/-- Rational coefficient vector 29 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow29 : Fin 9 → ℚ := ![-160, 160, 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 30). -/
noncomputable def coordinateRow30 : Fin 9 → ℚ := ![(mkRat 131 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 121 1300), (mkRat 131 1300), (mkRat 131 1300), (mkRat 393 2600), (mkRat 393 2600), (mkRat 131 520)]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow31 : Fin 9 → ℚ := ![(mkRat 917 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat (-483) 10)]
/-- Rational coefficient vector 32 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow32 : Fin 9 → ℚ := ![(mkRat 1324 5), (mkRat 2124 5), (mkRat (-276) 5), (mkRat 524 5), (mkRat (-276) 5), (mkRat (-276) 5), (mkRat (-276) 5), (mkRat (-276) 5), (mkRat (-276) 5)]
/-- Rational coefficient vector 33 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow33 : Fin 9 → ℚ := ![(mkRat (-1703) 20), (mkRat (-4303) 20), (mkRat 897 20), (mkRat (-4303) 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 34). -/
noncomputable def coordinateRow34 : Fin 9 → ℚ := ![(mkRat 173 3800), (mkRat 193 3800), (mkRat 193 3800), (mkRat 183 1900), (mkRat 193 1900), (mkRat 193 1900), (mkRat 579 3800), (mkRat 579 3800), (mkRat 189 760)]
/-- Rational coefficient vector 35 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow35 : Fin 9 → ℚ := ![130, 130, 0, -130, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 36 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow36 : Fin 9 → ℚ := ![(mkRat (-6289) 20), (mkRat (-10089) 20), (mkRat 1311 20), (mkRat (-2489) 20), (mkRat 1311 20), (mkRat 1311 20), (mkRat 1311 20), (mkRat 1311 20), (mkRat 1311 20)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 37). -/
noncomputable def coordinateRow37 : Fin 9 → ℚ := ![(mkRat 29 600), (mkRat 29 600), (mkRat 29 600), (mkRat 29 300), (mkRat 31 300), (mkRat 31 300), (mkRat 91 600), (mkRat 91 600), (mkRat 149 600)]
/-- Rational coefficient vector 38 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow38 : Fin 9 → ℚ := ![(mkRat 917 10), (mkRat 2317 10), (mkRat (-483) 10), (mkRat 917 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10)]
/-- Rational coefficient vector 39 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow39 : Fin 9 → ℚ := ![-190, 190, 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 40). -/
noncomputable def coordinateRow40 : Fin 9 → ℚ := ![(mkRat 117 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 107 1100), (mkRat 107 1100), (mkRat 107 1100), (mkRat 331 2200), (mkRat 331 2200), (mkRat 109 440)]
/-- Rational coefficient vector 41 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow41 : Fin 9 → ℚ := ![(mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat 917 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat (-483) 10)]
/-- Rational coefficient vector 42 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow42 : Fin 9 → ℚ := ![(mkRat 131 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat 131 2), (mkRat 331 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2)]
/-- Rational coefficient vector 43 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow43 : Fin 9 → ℚ := ![(mkRat 2959 20), (mkRat 759 20), (mkRat 759 20), (mkRat (-1441) 20), (mkRat (-5841) 20), (mkRat 759 20), (mkRat 759 20), (mkRat 759 20), (mkRat 759 20)]
/-- Rational coefficient vector 44 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow44 : Fin 9 → ℚ := ![0, 0, 0, -130, 130, 0, 0, 0, 0]
/-- Rational coefficient vector 45 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow45 : Fin 9 → ℚ := ![(mkRat (-1076) 5), (mkRat (-276) 5), (mkRat (-276) 5), (mkRat 524 5), (mkRat 2124 5), (mkRat (-276) 5), (mkRat (-276) 5), (mkRat (-276) 5), (mkRat (-276) 5)]
/-- Rational coefficient vector 46 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow46 : Fin 9 → ℚ := ![(mkRat 3497 20), (mkRat 897 20), (mkRat 897 20), (mkRat (-4303) 20), (mkRat (-4303) 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 47). -/
noncomputable def coordinateRow47 : Fin 9 → ℚ := ![(mkRat 97 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 107 1100), (mkRat 107 1100), (mkRat 117 1100), (mkRat 331 2200), (mkRat 331 2200), (mkRat 109 440)]
/-- Rational coefficient vector 48 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow48 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20)]
/-- Rational coefficient vector 49 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow49 : Fin 9 → ℚ := ![(mkRat (-1441) 20), (mkRat 759 20), (mkRat 759 20), (mkRat (-1441) 20), (mkRat (-3641) 20), (mkRat 759 20), (mkRat 759 20), (mkRat 759 20), (mkRat 759 20)]
/-- Rational coefficient vector 50 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow50 : Fin 9 → ℚ := ![0, 0, 0, -220, 220, 0, 0, 0, 0]
/-- Rational coefficient vector 51 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow51 : Fin 9 → ℚ := ![(mkRat 1441 10), (mkRat 3641 10), (mkRat (-759) 10), (mkRat 1441 10), (mkRat 1441 10), (mkRat (-759) 10), (mkRat (-759) 10), (mkRat (-759) 10), (mkRat (-759) 10)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 52). -/
noncomputable def coordinateRow52 : Fin 9 → ℚ := ![(mkRat 193 3800), (mkRat 193 3800), (mkRat 193 3800), (mkRat 183 1900), (mkRat 183 1900), (mkRat 193 1900), (mkRat 579 3800), (mkRat 579 3800), (mkRat 189 760)]
/-- Rational coefficient vector 53 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow53 : Fin 9 → ℚ := ![-110, 110, 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 54). -/
noncomputable def coordinateRow54 : Fin 9 → ℚ := ![(mkRat 29 600), (mkRat 29 600), (mkRat 11 200), (mkRat 29 300), (mkRat 29 300), (mkRat 31 300), (mkRat 91 600), (mkRat 91 600), (mkRat 149 600)]
/-- Rational coefficient vector 55 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow55 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 56). -/
noncomputable def coordinateRow56 : Fin 9 → ℚ := ![(mkRat 221 4600), (mkRat 221 4600), (mkRat 241 4600), (mkRat 221 2300), (mkRat 231 2300), (mkRat 231 2300), (mkRat 703 4600), (mkRat 703 4600), (mkRat 229 920)]
/-- Rational coefficient vector 57 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow57 : Fin 9 → ℚ := ![(mkRat 207 4), (mkRat (-393) 4), (mkRat 207 4), (mkRat (-393) 4), (mkRat (-993) 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4)]
/-- Rational coefficient vector 58 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow58 : Fin 9 → ℚ := ![(mkRat (-3013) 20), (mkRat (-7613) 20), (mkRat 1587 20), (mkRat (-3013) 20), (mkRat (-3013) 20), (mkRat 1587 20), (mkRat 1587 20), (mkRat 1587 20), (mkRat 1587 20)]
/-- Rational coefficient vector 59 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow59 : Fin 9 → ℚ := ![(mkRat (-1311) 20), (mkRat 2489 20), (mkRat (-1311) 20), (mkRat 2489 20), (mkRat 6289 20), (mkRat (-1311) 20), (mkRat (-1311) 20), (mkRat (-1311) 20), (mkRat (-1311) 20)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 60). -/
noncomputable def coordinateRow60 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 83 600), (mkRat 31 200), (mkRat 29 120)]
/-- Rational coefficient vector 61 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow61 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20)]
/-- Rational coefficient vector 62 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow62 : Fin 9 → ℚ := ![(mkRat (-393) 10), (mkRat 207 10), (mkRat 207 10), (mkRat 207 10), (mkRat 207 10), (mkRat 207 10), (mkRat (-993) 10), (mkRat 207 10), (mkRat 207 10)]
/-- Rational coefficient vector 63 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow63 : Fin 9 → ℚ := ![-69, -69, -69, 331, -69, -69, 131, -69, -69]
/-- Rational coefficient vector 64 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow64 : Fin 9 → ℚ := ![(mkRat 917 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat 217 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat (-483) 10)]
/-- Rational coefficient vector 65 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow65 : Fin 9 → ℚ := ![(mkRat 276 5), (mkRat 276 5), (mkRat 276 5), (mkRat (-1324) 5), (mkRat 276 5), (mkRat 276 5), (mkRat (-524) 5), (mkRat 276 5), (mkRat 276 5)]
/-- Rational coefficient vector 66 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow66 : Fin 9 → ℚ := ![(mkRat 917 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat 217 10), (mkRat 217 10), (mkRat 217 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat (-483) 10)]
/-- Rational coefficient vector 67 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow67 : Fin 9 → ℚ := ![(mkRat (-1441) 10), (mkRat 759 10), (mkRat 759 10), (mkRat (-341) 10), (mkRat (-1441) 10), (mkRat 759 10), (mkRat (-1441) 10), (mkRat 759 10), (mkRat 759 10)]
/-- Rational coefficient vector 68 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow68 : Fin 9 → ℚ := ![(mkRat (-759) 10), (mkRat (-759) 10), (mkRat (-759) 10), (mkRat 1441 10), (mkRat 1441 10), (mkRat (-759) 10), (mkRat 1441 10), (mkRat (-759) 10), (mkRat (-759) 10)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 69). -/
noncomputable def coordinateRow69 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 11 200), (mkRat 11 200), (mkRat 1 10), (mkRat 1 10), (mkRat 1 10), (mkRat 29 200), (mkRat 31 200), (mkRat 49 200)]
/-- Rational coefficient vector 70 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow70 : Fin 9 → ℚ := ![(mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat 393 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10)]
/-- Rational coefficient vector 71 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow71 : Fin 9 → ℚ := ![-131, 69, 69, -31, -31, -31, -131, 69, 69]
/-- Rational coefficient vector 72 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow72 : Fin 9 → ℚ := ![0, 0, 0, 0, -110, 110, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 73). -/
noncomputable def coordinateRow73 : Fin 9 → ℚ := ![(mkRat 83 1800), (mkRat 83 1800), (mkRat 83 1800), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 269 1800), (mkRat 269 1800), (mkRat 91 360)]
/-- Rational coefficient vector 74 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow74 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20)]
/-- Rational coefficient vector 75 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow75 : Fin 9 → ℚ := ![-90, -90, 0, 90, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 76 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow76 : Fin 9 → ℚ := ![(mkRat 2317 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 2317 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20)]
/-- Rational coefficient vector 77 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow77 : Fin 9 → ℚ := ![(mkRat 131 2), (mkRat 331 2), (mkRat (-69) 2), (mkRat 331 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2)]
/-- Rational coefficient vector 78 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow78 : Fin 9 → ℚ := ![(mkRat (-2489) 20), (mkRat (-6289) 20), (mkRat 1311 20), (mkRat (-6289) 20), (mkRat 1311 20), (mkRat 1311 20), (mkRat 1311 20), (mkRat 1311 20), (mkRat 1311 20)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 79). -/
noncomputable def coordinateRow79 : Fin 9 → ℚ := ![(mkRat 111 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 1300), (mkRat 131 1300), (mkRat 131 1300), (mkRat 393 2600), (mkRat 393 2600), (mkRat 131 520)]
/-- Rational coefficient vector 80 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow80 : Fin 9 → ℚ := ![(mkRat 1179 20), (mkRat (-621) 20), (mkRat (-621) 20), (mkRat 1179 20), (mkRat 2979 20), (mkRat (-621) 20), (mkRat (-621) 20), (mkRat (-621) 20), (mkRat (-621) 20)]
/-- Rational coefficient vector 81 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow81 : Fin 9 → ℚ := ![(mkRat (-4303) 20), (mkRat (-1703) 20), (mkRat 897 20), (mkRat 897 20), (mkRat (-4303) 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20)]
/-- Rational coefficient vector 82 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow82 : Fin 9 → ℚ := ![-130, -130, 0, 130, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 83). -/
noncomputable def coordinateRow83 : Fin 9 → ℚ := ![(mkRat 159 3400), (mkRat 159 3400), (mkRat 179 3400), (mkRat 169 1700), (mkRat 169 1700), (mkRat 169 1700), (mkRat 517 3400), (mkRat 517 3400), (mkRat 171 680)]
/-- Rational coefficient vector 84 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow84 : Fin 9 → ℚ := ![(mkRat (-2227) 20), (mkRat (-5627) 20), (mkRat 1173 20), (mkRat (-2227) 20), (mkRat (-2227) 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat 1173 20)]
/-- Rational coefficient vector 85 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow85 : Fin 9 → ℚ := ![0, 0, 0, -190, 190, 0, 0, 0, 0]
/-- Rational coefficient vector 86 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow86 : Fin 9 → ℚ := ![-170, -170, 0, 170, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 87 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow87 : Fin 9 → ℚ := ![131, 131, -69, 131, -69, -69, 131, -69, -69]
/-- Rational coefficient vector 88 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow88 : Fin 9 → ℚ := ![-1, -1, 0, 1, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 89 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow89 : Fin 9 → ℚ := ![-131, 69, 69, -131, -331, 69, 69, 69, 69]
/-- Rational coefficient vector 90 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow90 : Fin 9 → ℚ := ![-331, -131, 69, 69, -331, 69, 69, 69, 69]
/-- Rational coefficient vector 91 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow91 : Fin 9 → ℚ := ![269, 69, 69, -331, -331, 69, 69, 69, 69]
/-- Rational coefficient vector 92 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow92 : Fin 9 → ℚ := ![2, 0, 0, -1, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 93 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow93 : Fin 9 → ℚ := ![-269, -69, -69, 131, 531, -69, -69, -69, -69]
/-- Rational coefficient vector 94 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow94 : Fin 9 → ℚ := ![-69, -269, -69, 131, 531, -69, -69, -69, -69]
/-- Rational coefficient vector 95 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow95 : Fin 9 → ℚ := ![69, -131, 69, -131, -331, 69, 69, 69, 69]
/-- Rational coefficient vector 96 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow96 : Fin 9 → ℚ := ![69, 69, 69, -331, 69, 69, -131, 69, 69]
/-- Rational coefficient vector 97 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow97 : Fin 9 → ℚ := ![-331, -531, 69, -131, 69, 69, 69, 69, 69]
/-- Rational coefficient vector 98 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow98 : Fin 9 → ℚ := ![-131, -331, 69, -131, -131, 69, 69, 69, 69]
/-- Rational coefficient vector 99 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow99 : Fin 9 → ℚ := ![1, 1, 0, 0, -1, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 100). -/
noncomputable def coordinateRow100 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 3 40), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 31 200), (mkRat 31 200), (mkRat 19 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 101). -/
noncomputable def coordinateRow101 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 159 1400), (mkRat 159 1400), (mkRat 33 280), (mkRat 107 700), (mkRat 107 700), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 102). -/
noncomputable def coordinateRow102 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 89 2200), (mkRat 83 1100), (mkRat 51 440), (mkRat 51 440), (mkRat 51 440), (mkRat 169 1100), (mkRat 169 1100), (mkRat 421 2200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 103). -/
noncomputable def coordinateRow103 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 2 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 23 120)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 104). -/
noncomputable def coordinateRow104 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 39 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 105). -/
noncomputable def coordinateRow105 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 159 1400), (mkRat 81 700), (mkRat 81 700), (mkRat 107 700), (mkRat 107 700), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 106). -/
noncomputable def coordinateRow106 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 1 25), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 61 400), (mkRat 31 200), (mkRat 77 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 107). -/
noncomputable def coordinateRow107 : Fin 9 → ℚ := ![(mkRat 13 350), (mkRat 11 280), (mkRat 107 1400), (mkRat 81 700), (mkRat 81 700), (mkRat 81 700), (mkRat 107 700), (mkRat 31 200), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 108). -/
noncomputable def coordinateRow108 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 31 800), (mkRat 61 800), (mkRat 23 200), (mkRat 93 800), (mkRat 93 800), (mkRat 123 800), (mkRat 123 800), (mkRat 77 400)]
/-- Rational coefficient vector 109 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow109 : Fin 9 → ℚ := ![131, -69, -69, -69, -69, -69, 131, 131, -69]
/-- Rational coefficient vector 110 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow110 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-700) 3), (mkRat 700 3), 0, 0, 0]
/-- Rational coefficient vector 111 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow111 : Fin 9 → ℚ := ![0, (mkRat 1100 3), 0, (mkRat 1100 3), 0, 0, 0, (mkRat (-1100) 3), 0]
/-- Rational coefficient vector 112 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow112 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 113 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow113 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 114 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow114 : Fin 9 → ℚ := ![(mkRat 1400 3), 0, 0, 0, (mkRat 1400 3), 0, (mkRat (-1400) 3), 0, 0]
/-- Rational coefficient vector 115 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow115 : Fin 9 → ℚ := ![-662, 538, 138, -662, -262, -262, 538, 138, 138]
/-- Rational coefficient vector 116 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow116 : Fin 9 → ℚ := ![-800, 0, 0, -800, 0, 0, 800, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 117). -/
noncomputable def coordinateRow117 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 79 2000), (mkRat 31 400), (mkRat 57 500), (mkRat 231 2000), (mkRat 231 2000), (mkRat 307 2000), (mkRat 307 2000), (mkRat 193 1000)]
/-- Rational coefficient vector 118 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow118 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, -400, 400, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 119). -/
noncomputable def coordinateRow119 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 200), (mkRat 7 60), (mkRat 7 60), (mkRat 23 150), (mkRat 23 150), (mkRat 23 120)]
/-- Rational coefficient vector 120 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow120 : Fin 9 → ℚ := ![(mkRat 161 2), (mkRat 1883 6), (mkRat 161 2), (mkRat (-2317) 6), (mkRat 1883 6), (mkRat (-917) 6), (mkRat (-917) 6), (mkRat 161 2), (mkRat 161 2)]
/-- Rational coefficient vector 121 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow121 : Fin 9 → ℚ := ![(mkRat 993 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 993 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 122 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow122 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-1400) 3), (mkRat 1400 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 123). -/
noncomputable def coordinateRow123 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 29 760), (mkRat 29 380), (mkRat 441 3800), (mkRat 441 3800), (mkRat 441 3800), (mkRat 29 190), (mkRat 293 1900), (mkRat 731 3800)]
/-- Rational coefficient vector 124 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow124 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 125 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow125 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0, 0]
/-- Rational coefficient vector 126 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow126 : Fin 9 → ℚ := ![538, 538, 138, 538, -262, -262, -662, 138, 138]
/-- Rational coefficient vector 127 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow127 : Fin 9 → ℚ := ![(mkRat 1900 3), 0, 0, (mkRat 1900 3), 0, 0, (mkRat (-1900) 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 128). -/
noncomputable def coordinateRow128 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 39 1000), (mkRat 39 500), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 19 125), (mkRat 77 500), (mkRat 193 1000)]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow129 : Fin 9 → ℚ := ![-400, 0, 0, -400, 0, 0, 0, 400, 0]
/-- Rational coefficient vector 130 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow130 : Fin 9 → ℚ := ![(mkRat 1883 6), (mkRat 1883 6), (mkRat 161 2), (mkRat (-917) 6), (mkRat 1883 6), (mkRat (-917) 6), (mkRat (-2317) 6), (mkRat 161 2), (mkRat 161 2)]
/-- Rational coefficient vector 131 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow131 : Fin 9 → ℚ := ![(mkRat (-807) 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 993 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 132 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow132 : Fin 9 → ℚ := ![(mkRat (-1400) 3), 0, 0, (mkRat (-1400) 3), 0, 0, 0, (mkRat 1400 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 133). -/
noncomputable def coordinateRow133 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 1100), (mkRat 51 440), (mkRat 51 440), (mkRat 51 440), (mkRat 169 1100), (mkRat 169 1100), (mkRat 427 2200)]
/-- Rational coefficient vector 134 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow134 : Fin 9 → ℚ := ![300, 300, 0, -300, 300, -300, -300, 0, 300]
/-- Rational coefficient vector 135 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow135 : Fin 9 → ℚ := ![(mkRat (-253) 2), (mkRat (-2959) 6), (mkRat (-253) 2), (mkRat 3641 6), (mkRat (-2959) 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2)]
/-- Rational coefficient vector 136 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow136 : Fin 9 → ℚ := ![600, 0, 0, 0, 600, 0, -600, 0, 0]
/-- Rational coefficient vector 137 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow137 : Fin 9 → ℚ := ![(mkRat (-2959) 6), (mkRat (-2959) 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-2959) 6), (mkRat 1441 6), (mkRat 3641 6), (mkRat (-253) 2), (mkRat (-253) 2)]
/-- Rational coefficient vector 138 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow138 : Fin 9 → ℚ := ![0, 0, 0, -600, 600, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 139). -/
noncomputable def coordinateRow139 : Fin 9 → ℚ := ![(mkRat 5 136), (mkRat 131 3400), (mkRat 131 1700), (mkRat 393 3400), (mkRat 393 3400), (mkRat 393 3400), (mkRat 131 850), (mkRat 131 850), (mkRat 131 680)]
/-- Rational coefficient vector 140 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow140 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 141 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow141 : Fin 9 → ℚ := ![(mkRat (-1700) 3), 0, 0, 0, (mkRat (-1700) 3), 0, (mkRat 1700 3), 0, 0]
/-- Rational coefficient vector 142 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow142 : Fin 9 → ℚ := ![-262, 538, 138, -662, 138, -262, 138, 138, 138]
/-- Rational coefficient vector 143 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow143 : Fin 9 → ℚ := ![0, 0, 0, -800, 800, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 144). -/
noncomputable def coordinateRow144 : Fin 9 → ℚ := ![(mkRat 37 1000), (mkRat 39 1000), (mkRat 39 500), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 77 500), (mkRat 77 500), (mkRat 193 1000)]
/-- Rational coefficient vector 145 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow145 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-2000) 3), (mkRat 2000 3), 0, 0, 0, 0]
/-- Rational coefficient vector 146 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow146 : Fin 9 → ℚ := ![0, 300, 0, -300, 0, -300, 0, 0, 300]
/-- Rational coefficient vector 147 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow147 : Fin 9 → ℚ := ![(mkRat 1441 6), (mkRat (-2959) 6), (mkRat (-253) 2), (mkRat 3641 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 148). -/
noncomputable def coordinateRow148 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 43 550), (mkRat 51 440), (mkRat 51 440), (mkRat 51 440), (mkRat 169 1100), (mkRat 169 1100), (mkRat 421 2200)]
/-- Rational coefficient vector 149 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow149 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 150 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow150 : Fin 9 → ℚ := ![(mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6)]
/-- Rational coefficient vector 151 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow151 : Fin 9 → ℚ := ![(mkRat (-1700) 3), 0, 0, (mkRat (-1700) 3), 0, 0, (mkRat 1700 3), 0, 0]
/-- Rational coefficient vector 152 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow152 : Fin 9 → ℚ := ![0, (mkRat (-1100) 3), 0, (mkRat 2200 3), (mkRat (-1100) 3), (mkRat 1100 3), 0, 0, (mkRat (-1100) 3)]
/-- Rational coefficient vector 153 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow153 : Fin 9 → ℚ := ![(mkRat (-1700) 3), (mkRat (-1700) 3), 0, (mkRat 1700 3), (mkRat (-1700) 3), (mkRat 1700 3), (mkRat 1700 3), 0, (mkRat (-1700) 3)]
/-- Rational coefficient vector 154 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow154 : Fin 9 → ℚ := ![0, -600, 0, 600, 0, 600, 0, 0, -600]
/-- Rational coefficient vector 155 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow155 : Fin 9 → ℚ := ![0, 800, 0, -1600, 800, -800, 0, 0, 800]
/-- Rational coefficient vector 156 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow156 : Fin 9 → ℚ := ![(mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat 1441 6)]
/-- Rational coefficient vector 157 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow157 : Fin 9 → ℚ := ![(mkRat (-1100) 3), (mkRat (-1100) 3), 0, (mkRat 1100 3), (mkRat (-1100) 3), (mkRat 1100 3), (mkRat 1100 3), 0, (mkRat (-1100) 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 158). -/
noncomputable def coordinateRow158 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 61 400), (mkRat 61 400), (mkRat 77 400)]
/-- Rational coefficient vector 159 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow159 : Fin 9 → ℚ := ![(mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 160 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow160 : Fin 9 → ℚ := ![400, 0, 0, 400, 0, 0, 0, -400, 0]
/-- Rational coefficient vector 161 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow161 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-1900) 3), (mkRat 1900 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 162). -/
noncomputable def coordinateRow162 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 121 1600), (mkRat 93 800), (mkRat 93 800), (mkRat 93 800), (mkRat 49 320), (mkRat 49 320), (mkRat 307 1600)]
/-- Rational coefficient vector 163 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow163 : Fin 9 → ℚ := ![(mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 164). -/
noncomputable def coordinateRow164 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 1 24), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 23 120)]
/-- Rational coefficient vector 165 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow165 : Fin 9 → ℚ := ![(mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2)]
/-- Rational coefficient vector 166 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow166 : Fin 9 → ℚ := ![(mkRat 207 2), (mkRat 807 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 207 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 167). -/
noncomputable def coordinateRow167 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 71 600), (mkRat 23 150), (mkRat 23 150), (mkRat 23 120)]
/-- Rational coefficient vector 168 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow168 : Fin 9 → ℚ := ![(mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6)]
/-- Rational coefficient vector 169 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow169 : Fin 9 → ℚ := ![(mkRat (-393) 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2)]
/-- Rational coefficient vector 170 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow170 : Fin 9 → ℚ := ![(mkRat 1441 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat 3641 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2)]
/-- Rational coefficient vector 171 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow171 : Fin 9 → ℚ := ![(mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6), (mkRat 2227 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6), (mkRat (-391) 2), (mkRat (-391) 2)]
/-- Rational coefficient vector 172 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow172 : Fin 9 → ℚ := ![393, -207, 393, 393, 393, -207, -207, -207, -207]
/-- Rational coefficient vector 173 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow173 : Fin 9 → ℚ := ![-524, 276, -524, -1324, 276, 276, 276, 276, 276]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 174). -/
noncomputable def coordinateRow174 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 47 300), (mkRat 23 120)]
/-- Rational coefficient vector 175 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow175 : Fin 9 → ℚ := ![0, -300, 0, -300, 0, 0, 0, 300, 0]
/-- Rational coefficient vector 176 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow176 : Fin 9 → ℚ := ![0, 400, 0, 400, 0, 0, -400, 0, 0]
/-- Rational coefficient vector 177 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow177 : Fin 9 → ℚ := ![-138, -138, -138, 262, 262, 262, -138, -138, -138]
/-- Rational coefficient vector 178 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow178 : Fin 9 → ℚ := ![0, (mkRat 1400 3), 0, (mkRat 1400 3), 0, 0, (mkRat (-1400) 3), 0, 0]
/-- Rational coefficient vector 179 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow179 : Fin 9 → ℚ := ![(mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 180 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow180 : Fin 9 → ℚ := ![(mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6), (mkRat 2227 6), (mkRat 2227 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 181). -/
noncomputable def coordinateRow181 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 31 200), (mkRat 31 200), (mkRat 77 400)]
/-- Rational coefficient vector 182 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow182 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, -300, 300, 0]
/-- Rational coefficient vector 183 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow183 : Fin 9 → ℚ := ![0, -400, 0, -400, 0, 0, 400, 0, 0]
/-- Rational coefficient vector 184 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow184 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 993 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 185 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow185 : Fin 9 → ℚ := ![-800, 800, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 186 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow186 : Fin 9 → ℚ := ![(mkRat (-1700) 3), (mkRat 1700 3), 0, (mkRat 1700 3), (mkRat (-1700) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 187 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow187 : Fin 9 → ℚ := ![(mkRat (-1700) 3), (mkRat 1700 3), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 46 (vector 188). -/
noncomputable def coordinateRow188 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 29 760), (mkRat 29 380), (mkRat 87 760), (mkRat 441 3800), (mkRat 441 3800), (mkRat 293 1900), (mkRat 293 1900), (mkRat 731 3800)]
/-- Rational coefficient vector 189 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow189 : Fin 9 → ℚ := ![-138, -138, 262, 262, -138, -138, 262, -138, -138]
/-- Rational coefficient vector 190 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow190 : Fin 9 → ℚ := ![(mkRat 917 3), -161, (mkRat 917 3), (mkRat 917 3), (mkRat 917 3), -161, -161, -161, -161]
/-- Rational coefficient vector 191 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow191 : Fin 9 → ℚ := ![(mkRat 437 2), (mkRat (-2489) 6), (mkRat (-2489) 6), (mkRat (-6289) 6), (mkRat 437 2), (mkRat 437 2), (mkRat 437 2), (mkRat 437 2), (mkRat 437 2)]
/-- Rational coefficient vector 192 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow192 : Fin 9 → ℚ := ![1, 0, 0, 1, 0, 0, -1, 0, 0]
/-- Rational coefficient vector 193 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow193 : Fin 9 → ℚ := ![131, -269, -69, 331, -69, 131, -69, -69, -69]
/-- Rational coefficient vector 194 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow194 : Fin 9 → ℚ := ![-1, 0, 0, 0, -1, 0, 1, 0, 0]
/-- Rational coefficient vector 195 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow195 : Fin 9 → ℚ := ![331, -269, -69, 331, 131, 131, -269, -69, -69]
/-- Rational coefficient vector 196 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow196 : Fin 9 → ℚ := ![69, 269, 69, 69, -131, -131, 69, -131, 69]
/-- Rational coefficient vector 197 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow197 : Fin 9 → ℚ := ![-131, -131, -131, 69, -131, 269, 69, 69, -131]
/-- Rational coefficient vector 198 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow198 : Fin 9 → ℚ := ![-1, -1, 0, 1, -1, 1, 1, 0, -1]
/-- Rational coefficient vector 199 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow199 : Fin 9 → ℚ := ![-69, -269, -69, 331, -269, 131, 131, -69, -69]
/-- Rational coefficient vector 200 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow200 : Fin 9 → ℚ := ![0, -1, 0, 1, 0, 1, 0, 0, -1]
/-- Rational coefficient vector 201 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow201 : Fin 9 → ℚ := ![0, 1, 0, -2, 1, -1, 0, 0, 1]
/-- Rational coefficient vector 202 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow202 : Fin 9 → ℚ := ![-131, 69, -131, -331, 69, 69, 69, 69, 69]
/-- Rational coefficient vector 203 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow203 : Fin 9 → ℚ := ![-269, -269, -69, -269, 131, 131, 331, -69, -69]
/-- Rational coefficient vector 204 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow204 : Fin 9 → ℚ := ![-269, -269, -69, 131, -269, 131, 331, -69, -69]
/-- Rational coefficient vector 205 for linear forms on the atom exponents in the 9-atom cover, part 46. -/
noncomputable def coordinateRow205 : Fin 9 → ℚ := ![-69, -69, -69, 531, -269, 131, -69, -69, -69]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex0 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow15, ![(mkRat (-207) 10), (mkRat (-807) 10), (mkRat (-207) 10), (mkRat 2193 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10)], coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex1 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, ![(mkRat 131 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat 531 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2)], ![(mkRat 483 10), (mkRat 1883 10), (mkRat 483 10), (mkRat (-5117) 10), (mkRat 483 10), (mkRat 483 10), (mkRat 483 10), (mkRat 483 10), (mkRat 483 10)], coordinateRow18], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex2 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow20, ![(mkRat (-1441) 20), (mkRat 759 20), (mkRat 759 20), (mkRat (-5841) 20), (mkRat 759 20), (mkRat 759 20), (mkRat 759 20), (mkRat 759 20), (mkRat 759 20)], coordinateRow21, coordinateRow18], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex3 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow17, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow20, coordinateRow23, coordinateRow24, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex4 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow17, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow26, coordinateRow27, ![(mkRat (-4683) 20), (mkRat 2317 20), (mkRat (-483) 20), (mkRat 5117 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20)], coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex5 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow28, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow26, ![(mkRat 131 4), (mkRat 331 4), (mkRat (-69) 4), (mkRat 331 4), (mkRat (-69) 4), (mkRat (-69) 4), (mkRat (-69) 4), (mkRat (-69) 4), (mkRat (-69) 4)], ![(mkRat 2007 10), (mkRat (-993) 10), (mkRat 207 10), (mkRat (-2193) 10), (mkRat 207 10), (mkRat 207 10), (mkRat 207 10), (mkRat 207 10), (mkRat 207 10)], coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex6 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow22, coordinateRow30],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow31, coordinateRow20, ![(mkRat (-5841) 20), (mkRat (-3641) 20), (mkRat 759 20), (mkRat (-1441) 20), (mkRat 759 20), (mkRat 759 20), (mkRat 759 20), (mkRat 759 20), (mkRat 759 20)], coordinateRow32, coordinateRow33], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex7 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow30, coordinateRow34],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow31, coordinateRow20, ![(mkRat 1441 20), (mkRat 8041 20), (mkRat (-759) 20), (mkRat 1441 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20)], coordinateRow35, coordinateRow36], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex8 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow28, coordinateRow22, coordinateRow30],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow31, ![-140, -140, 0, 0, 140, 0, 0, 0, 0], ![(mkRat 1593 5), (mkRat 993 5), (mkRat (-207) 5), (mkRat 393 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat (-207) 5)], coordinateRow29, coordinateRow33], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex9 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow30, coordinateRow37, coordinateRow34],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow31, coordinateRow38, coordinateRow35, ![(mkRat (-393) 4), (mkRat (-2193) 4), (mkRat 207 4), (mkRat (-393) 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4)], coordinateRow39], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex10 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow17, coordinateRow40, coordinateRow30],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow41, coordinateRow42, ![-140, 140, 0, 0, 0, 0, 0, 0, 0], coordinateRow43, coordinateRow44], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex11 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow17, coordinateRow22, coordinateRow30],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow41, coordinateRow42, ![(mkRat 483 10), (mkRat 1883 10), (mkRat 483 10), (mkRat (-917) 10), (mkRat (-3717) 10), (mkRat 483 10), (mkRat 483 10), (mkRat 483 10), (mkRat 483 10)], coordinateRow45, coordinateRow46], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex12 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow28, coordinateRow22, coordinateRow30],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow41, ![100, 100, 0, 0, -100, 0, 0, 0, 0], ![(mkRat (-207) 5), (mkRat (-807) 5), (mkRat (-207) 5), (mkRat 393 5), (mkRat 1593 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat (-207) 5)], coordinateRow29, coordinateRow46], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex13 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow4, coordinateRow19, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow48, coordinateRow49, coordinateRow13, coordinateRow50, coordinateRow21, coordinateRow18], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex14 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow4, coordinateRow19, coordinateRow17, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow48, coordinateRow49, coordinateRow13, ![(mkRat (-2959) 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat 3641 20), (mkRat 3641 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20)], coordinateRow24, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex15 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow4, coordinateRow17, coordinateRow40, coordinateRow30],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow48, coordinateRow49, coordinateRow41, ![(mkRat (-483) 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat 917 10), (mkRat 2317 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10)], coordinateRow43, coordinateRow44], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex16 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow4, coordinateRow17, coordinateRow22, coordinateRow30],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow48, coordinateRow49, coordinateRow41, ![140, 140, 0, 0, -140, 0, 0, 0, 0], coordinateRow45, coordinateRow46], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex17 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow4, coordinateRow19, coordinateRow22, coordinateRow30],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow48, coordinateRow49, coordinateRow31, ![-220, -220, 0, 0, 220, 0, 0, 0, 0], coordinateRow32, coordinateRow33], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex18 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow4, coordinateRow19, coordinateRow30, coordinateRow34],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow48, coordinateRow49, coordinateRow31, coordinateRow51, coordinateRow35, coordinateRow36], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex19 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow4, coordinateRow40, coordinateRow30, coordinateRow52],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow48, coordinateRow53, coordinateRow41, ![(mkRat 1441 20), (mkRat 3641 20), (mkRat (-759) 20), (mkRat 1441 20), (mkRat 1441 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20)], coordinateRow44, ![(mkRat 1311 20), (mkRat (-2489) 20), (mkRat 1311 20), (mkRat (-2489) 20), (mkRat (-6289) 20), (mkRat 1311 20), (mkRat 1311 20), (mkRat 1311 20), (mkRat 1311 20)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex20 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow4, coordinateRow54, coordinateRow30, coordinateRow52],
       ![coordinateRow9, coordinateRow10, coordinateRow55, coordinateRow48, coordinateRow53, coordinateRow41, ![(mkRat (-393) 4), (mkRat (-993) 4), (mkRat 207 4), (mkRat (-393) 4), (mkRat (-393) 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4)], coordinateRow44, ![190, 190, 0, 0, -190, 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex21 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow4, coordinateRow54, coordinateRow30, coordinateRow56],
       ![coordinateRow9, coordinateRow10, coordinateRow55, coordinateRow48, coordinateRow53, coordinateRow31, coordinateRow57, coordinateRow35, ![-230, -230, 0, 0, 230, 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex22 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow4, coordinateRow30, coordinateRow56, coordinateRow34],
       ![coordinateRow9, coordinateRow10, coordinateRow55, coordinateRow48, coordinateRow49, coordinateRow31, coordinateRow35, coordinateRow58, coordinateRow59], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex23 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow30, coordinateRow37, coordinateRow56, coordinateRow34],
       ![coordinateRow9, coordinateRow10, coordinateRow55, coordinateRow12, coordinateRow31, coordinateRow35, ![(mkRat 393 4), (mkRat (-207) 4), (mkRat (-207) 4), (mkRat 393 4), (mkRat 993 4), (mkRat (-207) 4), (mkRat (-207) 4), (mkRat (-207) 4), (mkRat (-207) 4)], coordinateRow58, coordinateRow39], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex24 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow60, coordinateRow3, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow61, coordinateRow11, coordinateRow62, coordinateRow12, coordinateRow14, coordinateRow15, ![(mkRat 93 5), (mkRat (-507) 5), (mkRat (-207) 5), (mkRat 993 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat 393 5), (mkRat (-207) 5), (mkRat (-207) 5)], coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex25 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow60, coordinateRow3, coordinateRow5, coordinateRow6, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow61, coordinateRow11, coordinateRow62, coordinateRow12, coordinateRow14, ![131, -69, -69, 231, -69, -69, 131, -69, -69], ![(mkRat (-217) 5), (mkRat 1183 5), (mkRat 483 5), (mkRat (-2317) 5), (mkRat 483 5), (mkRat 483 5), (mkRat (-917) 5), (mkRat 483 5), (mkRat 483 5)], coordinateRow63], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex26 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow60, coordinateRow3, coordinateRow5, coordinateRow19, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow61, coordinateRow11, coordinateRow62, coordinateRow12, coordinateRow64, ![(mkRat (-1441) 10), (mkRat 759 10), (mkRat 759 10), (mkRat (-2541) 10), (mkRat 759 10), (mkRat 759 10), (mkRat (-1441) 10), (mkRat 759 10), (mkRat 759 10)], coordinateRow21, coordinateRow63], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex27 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow60, coordinateRow3, coordinateRow5, coordinateRow19, coordinateRow17, coordinateRow22],
       ![coordinateRow9, coordinateRow61, coordinateRow11, coordinateRow62, coordinateRow12, coordinateRow64, coordinateRow23, coordinateRow31, coordinateRow65], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex28 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow60, coordinateRow3, coordinateRow5, coordinateRow6, coordinateRow17, coordinateRow22],
       ![coordinateRow9, coordinateRow61, coordinateRow11, coordinateRow62, coordinateRow12, coordinateRow41, coordinateRow27, ![(mkRat (-1883) 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat 2317 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat (-483) 10)], coordinateRow65], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex29 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow60, coordinateRow3, coordinateRow5, coordinateRow6, coordinateRow28, coordinateRow22],
       ![coordinateRow9, coordinateRow61, coordinateRow11, coordinateRow62, coordinateRow12, coordinateRow41, ![(mkRat 131 2), (mkRat 131 2), (mkRat (-69) 2), (mkRat 131 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat 131 2), (mkRat (-69) 2), (mkRat (-69) 2)], ![(mkRat 807 5), (mkRat (-393) 5), (mkRat 207 5), (mkRat (-993) 5), (mkRat 207 5), (mkRat 207 5), (mkRat (-393) 5), (mkRat 207 5), (mkRat 207 5)], coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex30 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow60, coordinateRow3, coordinateRow47, coordinateRow19, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow61, coordinateRow11, coordinateRow62, coordinateRow66, coordinateRow67, coordinateRow50, coordinateRow21, coordinateRow63], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex31 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow60, coordinateRow3, coordinateRow47, coordinateRow19, coordinateRow17, coordinateRow22],
       ![coordinateRow9, coordinateRow61, coordinateRow11, coordinateRow62, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow31, coordinateRow65], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex32 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow60, coordinateRow69, coordinateRow47, coordinateRow19, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow61, coordinateRow11, coordinateRow70, coordinateRow71, coordinateRow72, coordinateRow50, coordinateRow21, coordinateRow63], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex33 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow60, coordinateRow69, coordinateRow47, coordinateRow19, coordinateRow17, coordinateRow22],
       ![coordinateRow9, coordinateRow61, coordinateRow11, coordinateRow70, coordinateRow71, coordinateRow72, coordinateRow68, coordinateRow31, coordinateRow65], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex34 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow73, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow8],
       ![coordinateRow74, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow75, coordinateRow13, coordinateRow76, ![(mkRat (-3641) 20), (mkRat (-1441) 20), (mkRat 759 20), (mkRat (-3641) 20), (mkRat 759 20), (mkRat 759 20), (mkRat 759 20), (mkRat 759 20), (mkRat 759 20)], coordinateRow77], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex35 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow73, coordinateRow4, coordinateRow5, coordinateRow7, coordinateRow8],
       ![coordinateRow74, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow75, coordinateRow13, coordinateRow14, ![(mkRat 993 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat 993 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10)], coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex36 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow73, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow34],
       ![coordinateRow74, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow75, coordinateRow31, coordinateRow76, ![(mkRat (-759) 20), (mkRat 5841 20), (mkRat (-759) 20), (mkRat 3641 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20)], coordinateRow78], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex37 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow73, coordinateRow4, coordinateRow5, coordinateRow37, coordinateRow34],
       ![coordinateRow74, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow75, coordinateRow31, coordinateRow38, ![(mkRat 207 4), (mkRat (-1593) 4), (mkRat 207 4), (mkRat (-993) 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4)], coordinateRow39], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex38 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow73, coordinateRow4, coordinateRow79, coordinateRow19, coordinateRow8],
       ![coordinateRow74, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow80, coordinateRow13, coordinateRow81, coordinateRow50, coordinateRow77], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex39 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow73, coordinateRow4, coordinateRow79, coordinateRow19, coordinateRow34],
       ![coordinateRow74, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow80, coordinateRow31, coordinateRow81, coordinateRow51, coordinateRow78], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex40 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow4, coordinateRow79, coordinateRow19, coordinateRow8],
       ![coordinateRow74, coordinateRow10, coordinateRow11, coordinateRow48, coordinateRow49, coordinateRow13, coordinateRow82, coordinateRow50, coordinateRow77], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex41 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow4, coordinateRow79, coordinateRow19, coordinateRow34],
       ![coordinateRow74, coordinateRow10, coordinateRow11, coordinateRow48, coordinateRow49, coordinateRow31, coordinateRow82, coordinateRow51, coordinateRow78], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex42 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow83, coordinateRow4, coordinateRow79, coordinateRow34],
       ![coordinateRow74, coordinateRow10, coordinateRow55, coordinateRow48, coordinateRow49, coordinateRow84, coordinateRow31, ![(mkRat (-897) 20), (mkRat 1703 20), (mkRat (-897) 20), (mkRat 4303 20), (mkRat 1703 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat (-897) 20)], coordinateRow85], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex43 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow83, coordinateRow4, coordinateRow56, coordinateRow34],
       ![coordinateRow74, coordinateRow10, coordinateRow55, coordinateRow48, coordinateRow49, coordinateRow86, coordinateRow31, ![(mkRat 1587 20), (mkRat (-3013) 20), (mkRat 1587 20), (mkRat (-7613) 20), (mkRat (-3013) 20), (mkRat 1587 20), (mkRat 1587 20), (mkRat 1587 20), (mkRat 1587 20)], coordinateRow59], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex44 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow83, coordinateRow4, coordinateRow54, coordinateRow56],
       ![coordinateRow74, coordinateRow10, coordinateRow55, coordinateRow48, coordinateRow53, coordinateRow86, coordinateRow31, coordinateRow57, ![0, 0, 0, -230, 230, 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex45 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow73, coordinateRow83, coordinateRow4, coordinateRow79, coordinateRow34],
       ![coordinateRow74, coordinateRow10, coordinateRow55, coordinateRow12, coordinateRow80, coordinateRow84, coordinateRow31, ![-130, 130, 0, 130, -130, 0, 0, 0, 0], coordinateRow85], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex46 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow73, coordinateRow83, coordinateRow4, coordinateRow56, coordinateRow34],
       ![coordinateRow74, coordinateRow10, coordinateRow55, coordinateRow12, coordinateRow80, ![(mkRat (-5627) 20), (mkRat (-2227) 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat (-5627) 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat 1173 20)], coordinateRow31, ![230, -230, 0, -230, 230, 0, 0, 0, 0], coordinateRow39], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex47 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow73, coordinateRow4, coordinateRow37, coordinateRow56, coordinateRow34],
       ![coordinateRow74, coordinateRow10, coordinateRow55, coordinateRow12, coordinateRow75, coordinateRow31, ![(mkRat 993 4), (mkRat 393 4), (mkRat (-207) 4), (mkRat (-207) 4), (mkRat 993 4), (mkRat (-207) 4), (mkRat (-207) 4), (mkRat (-207) 4), (mkRat (-207) 4)], coordinateRow58, coordinateRow39], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex48 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow60, coordinateRow3, coordinateRow73, coordinateRow5, coordinateRow19, coordinateRow8],
       ![coordinateRow74, coordinateRow61, coordinateRow11, coordinateRow62, coordinateRow12, coordinateRow75, ![(mkRat 1617 10), (mkRat 217 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat (-483) 10)], ![(mkRat (-2541) 10), (mkRat (-341) 10), (mkRat 759 10), (mkRat (-1441) 10), (mkRat 759 10), (mkRat 759 10), (mkRat (-1441) 10), (mkRat 759 10), (mkRat 759 10)], coordinateRow87], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex49 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow60, coordinateRow3, coordinateRow73, coordinateRow5, coordinateRow7, coordinateRow8],
       ![coordinateRow74, coordinateRow61, coordinateRow11, coordinateRow62, coordinateRow12, coordinateRow75, coordinateRow14, ![(mkRat 693 5), (mkRat 93 5), (mkRat (-207) 5), (mkRat 393 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat 393 5), (mkRat (-207) 5), (mkRat (-207) 5)], coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex50 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow60, coordinateRow3, coordinateRow73, coordinateRow79, coordinateRow19, coordinateRow8],
       ![coordinateRow74, coordinateRow61, coordinateRow11, coordinateRow62, coordinateRow12, ![(mkRat 1179 10), (mkRat (-621) 10), (mkRat (-621) 10), (mkRat 279 10), (mkRat 1179 10), (mkRat (-621) 10), (mkRat 1179 10), (mkRat (-621) 10), (mkRat (-621) 10)], ![(mkRat (-3003) 10), (mkRat (-403) 10), (mkRat 897 10), (mkRat 897 10), (mkRat (-1703) 10), (mkRat 897 10), (mkRat (-1703) 10), (mkRat 897 10), (mkRat 897 10)], coordinateRow50, coordinateRow87], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex51 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow60, coordinateRow3, coordinateRow47, coordinateRow79, coordinateRow19, coordinateRow8],
       ![coordinateRow74, coordinateRow61, coordinateRow11, coordinateRow62, coordinateRow66, coordinateRow67, coordinateRow82, coordinateRow50, coordinateRow87], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex52 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow60, coordinateRow69, coordinateRow47, coordinateRow79, coordinateRow19, coordinateRow8],
       ![coordinateRow74, coordinateRow61, coordinateRow11, coordinateRow70, coordinateRow71, coordinateRow72, coordinateRow82, coordinateRow50, coordinateRow87], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex53 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow103, coordinateRow104, coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow108],
       ![coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow112, coordinateRow113, coordinateRow114, coordinateRow115, ![(mkRat 2317 3), (mkRat (-1883) 3), -161, (mkRat 2317 3), (mkRat 917 3), (mkRat 917 3), (mkRat (-3283) 3), (mkRat 917 3), -161], coordinateRow116], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex54 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow103, coordinateRow104, coordinateRow105, coordinateRow106, coordinateRow108, coordinateRow117],
       ![coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow112, coordinateRow113, coordinateRow114, coordinateRow118, ![-138, -538, -138, -138, 262, 262, -138, 262, -138], ![(mkRat (-1655) 3), (mkRat 1345 3), 115, (mkRat (-1655) 3), (mkRat (-655) 3), (mkRat (-655) 3), (mkRat 2345 3), (mkRat (-655) 3), 115]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex55 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow103, coordinateRow104, coordinateRow105, coordinateRow119, coordinateRow107, coordinateRow108],
       ![coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow112, coordinateRow113, coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow116], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex56 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow103, coordinateRow104, coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow123],
       ![coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow112, coordinateRow124, coordinateRow125, coordinateRow126, ![(mkRat (-3283) 3), (mkRat (-1883) 3), -161, (mkRat (-3283) 3), (mkRat 917 3), (mkRat 917 3), (mkRat 2317 3), (mkRat 917 3), -161], coordinateRow127], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex57 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow103, coordinateRow104, coordinateRow105, coordinateRow106, coordinateRow128, coordinateRow123],
       ![coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow112, coordinateRow124, coordinateRow125, coordinateRow129, ![(mkRat 2345 4), (mkRat 1345 4), (mkRat 345 4), (mkRat 2345 4), (mkRat (-655) 4), (mkRat (-655) 4), (mkRat (-1655) 4), (mkRat (-655) 4), (mkRat 345 4)], ![(mkRat (-437) 4), (mkRat (-5111) 12), (mkRat (-437) 4), (mkRat (-437) 4), (mkRat 2489 12), (mkRat 2489 12), (mkRat (-437) 4), (mkRat 2489 12), (mkRat (-437) 4)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex58 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow103, coordinateRow104, coordinateRow105, coordinateRow119, coordinateRow107, coordinateRow123],
       ![coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow112, coordinateRow124, coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow127], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex59 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow103, coordinateRow104, coordinateRow133, coordinateRow119, coordinateRow107, coordinateRow108],
       ![coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow112, coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow122, coordinateRow116], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex60 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow103, coordinateRow104, coordinateRow133, coordinateRow119, coordinateRow107, coordinateRow123],
       ![coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow112, coordinateRow134, coordinateRow137, coordinateRow138, coordinateRow132, coordinateRow127], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex61 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow103, coordinateRow104, coordinateRow139, coordinateRow106, coordinateRow107, coordinateRow108],
       ![coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow140, coordinateRow113, coordinateRow141, coordinateRow142, ![(mkRat 917 3), (mkRat (-1883) 3), -161, (mkRat 2317 3), -161, (mkRat 917 3), (mkRat (-1883) 3), (mkRat 917 3), -161], coordinateRow143], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex62 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow103, coordinateRow104, coordinateRow139, coordinateRow106, coordinateRow108, coordinateRow117],
       ![coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow140, coordinateRow113, coordinateRow141, coordinateRow118, ![262, -538, -138, -138, 662, 262, -538, 262, -138], ![(mkRat (-655) 3), (mkRat 1345 3), 115, (mkRat (-1655) 3), 115, (mkRat (-655) 3), (mkRat 1345 3), (mkRat (-655) 3), 115]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex63 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow103, coordinateRow104, coordinateRow139, coordinateRow106, coordinateRow144, coordinateRow117],
       ![coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow140, coordinateRow113, ![(mkRat (-391) 2), (mkRat (-4573) 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6), (mkRat 2227 6), (mkRat (-391) 2), (mkRat 2227 6), (mkRat (-391) 2)], coordinateRow118, ![(mkRat (-655) 2), (mkRat 1345 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-1655) 2), (mkRat (-655) 2), (mkRat 1345 2), (mkRat (-655) 2), (mkRat 345 2)], coordinateRow145], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex64 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow103, coordinateRow104, coordinateRow133, coordinateRow139, coordinateRow107, coordinateRow108],
       ![coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow140, coordinateRow146, coordinateRow147, coordinateRow141, coordinateRow122, coordinateRow143], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex65 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow103, coordinateRow133, coordinateRow139, coordinateRow148, coordinateRow119, coordinateRow107],
       ![coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow149, coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow138, coordinateRow122], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex66 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow103, coordinateRow133, coordinateRow139, coordinateRow119, coordinateRow107, coordinateRow108],
       ![coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow149, coordinateRow150, coordinateRow153, coordinateRow154, coordinateRow122, coordinateRow155], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex67 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow103, coordinateRow133, coordinateRow148, coordinateRow119, coordinateRow107, coordinateRow123],
       ![coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow149, coordinateRow156, coordinateRow157, coordinateRow138, coordinateRow132, coordinateRow127], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow158, coordinateRow103, coordinateRow104, coordinateRow105, coordinateRow119, coordinateRow123],
       ![coordinateRow109, coordinateRow110, coordinateRow159, coordinateRow160, coordinateRow112, coordinateRow124, ![(mkRat (-917) 6), (mkRat 1883 6), (mkRat 161 2), (mkRat (-1239) 2), (mkRat 1883 6), (mkRat (-917) 6), (mkRat (-2317) 6), (mkRat 3283 6), (mkRat 161 2)], ![(mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 993 2), (mkRat (-1407) 2), (mkRat (-207) 2)], coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow158, coordinateRow103, coordinateRow104, coordinateRow105, coordinateRow128, coordinateRow123],
       ![coordinateRow109, coordinateRow110, coordinateRow159, coordinateRow160, coordinateRow112, coordinateRow124, coordinateRow125, ![(mkRat (-655) 4), (mkRat 1345 4), (mkRat 345 4), (mkRat (-655) 4), (mkRat (-655) 4), (mkRat (-655) 4), (mkRat (-1655) 4), (mkRat 2345 4), (mkRat 345 4)], ![(mkRat 2489 12), (mkRat (-5111) 12), (mkRat (-437) 4), (mkRat 2489 12), (mkRat 2489 12), (mkRat 2489 12), (mkRat (-437) 4), (mkRat (-437) 4), (mkRat (-437) 4)]], 0, []⟩

end LeanGoldbach.CubeRootNinePolytopePart46
