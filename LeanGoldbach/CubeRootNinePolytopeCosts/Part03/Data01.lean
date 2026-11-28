/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootNinePolytopePart03

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 0). -/
noncomputable def coordinateRow0 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 41 1000), (mkRat 41 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 117 1000), (mkRat 269 1000), (mkRat 269 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 1). -/
noncomputable def coordinateRow1 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 107 400), (mkRat 107 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 2). -/
noncomputable def coordinateRow2 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 2 25), (mkRat 23 200), (mkRat 161 600), (mkRat 161 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 3). -/
noncomputable def coordinateRow3 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 1 24), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 161 600), (mkRat 161 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 4). -/
noncomputable def coordinateRow4 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 9 80), (mkRat 431 1600), (mkRat 431 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 5). -/
noncomputable def coordinateRow5 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 79 1000), (mkRat 79 1000), (mkRat 57 500), (mkRat 269 1000), (mkRat 269 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 6). -/
noncomputable def coordinateRow6 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 43 550), (mkRat 43 550), (mkRat 43 550), (mkRat 249 2200), (mkRat 593 2200), (mkRat 593 2200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 7). -/
noncomputable def coordinateRow7 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 9 80), (mkRat 107 400), (mkRat 217 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 8). -/
noncomputable def coordinateRow8 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 161 600), (mkRat 163 600)]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow9 : Fin 9 → ℚ := ![(mkRat (-500) 3), (mkRat 500 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow10 : Fin 9 → ℚ := ![(mkRat 524 3), (mkRat 524 3), -92, (mkRat 524 3), (mkRat 524 3), -92, (mkRat 524 3), -92, -92]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow11 : Fin 9 → ℚ := ![0, 0, 0, 0, -300, 300, 0, 0, 0]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow12 : Fin 9 → ℚ := ![0, -300, 300, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow13 : Fin 9 → ℚ := ![(mkRat 1048 3), (mkRat 1048 3), -184, -184, -184, -184, -184, (mkRat 1048 3), -184]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow14 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 15). -/
noncomputable def coordinateRow15 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 3 80), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 27 100), (mkRat 27 100)]
/-- Rational coefficient vector 16 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow16 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, -300, 300]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 17). -/
noncomputable def coordinateRow17 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 83 1100), (mkRat 43 550), (mkRat 43 550), (mkRat 51 440), (mkRat 593 2200), (mkRat 593 2200)]
/-- Rational coefficient vector 18 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow18 : Fin 9 → ℚ := ![-400, -400, 0, 400, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 19). -/
noncomputable def coordinateRow19 : Fin 9 → ℚ := ![(mkRat 131 3400), (mkRat 131 3400), (mkRat 131 3400), (mkRat 32 425), (mkRat 131 1700), (mkRat 131 1700), (mkRat 393 3400), (mkRat 917 3400), (mkRat 917 3400)]
/-- Rational coefficient vector 20 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow20 : Fin 9 → ℚ := ![-184, -184, -184, (mkRat 1048 3), -184, -184, -184, (mkRat 1048 3), -184]
/-- Rational coefficient vector 21 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow21 : Fin 9 → ℚ := ![(mkRat (-1000) 3), (mkRat (-1000) 3), 0, 0, (mkRat 1000 3), 0, 0, 0, 0]
/-- Rational coefficient vector 22 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow22 : Fin 9 → ℚ := ![(mkRat 1700 3), (mkRat 1700 3), 0, (mkRat (-1700) 3), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 23). -/
noncomputable def coordinateRow23 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 19 250), (mkRat 39 500), (mkRat 39 500), (mkRat 113 1000), (mkRat 269 1000), (mkRat 269 1000)]
/-- Rational coefficient vector 24 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow24 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3)]
/-- Rational coefficient vector 25 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow25 : Fin 9 → ℚ := ![(mkRat 527 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 527 6), (mkRat 527 6), (mkRat 527 6)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 26). -/
noncomputable def coordinateRow26 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 27 100), (mkRat 27 100)]
/-- Rational coefficient vector 27 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow27 : Fin 9 → ℚ := ![0, (mkRat 800 3), 0, 0, (mkRat 800 3), 0, (mkRat (-800) 3), 0, 0]
/-- Rational coefficient vector 28 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow28 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0]
/-- Rational coefficient vector 29 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow29 : Fin 9 → ℚ := ![(mkRat (-1100) 3), (mkRat (-1100) 3), 0, 0, (mkRat 1100 3), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 30). -/
noncomputable def coordinateRow30 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 41 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 117 1000), (mkRat 269 1000), (mkRat 269 1000)]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow31 : Fin 9 → ℚ := ![0, 0, 300, 0, 300, 0, -300, 0, 0]
/-- Rational coefficient vector 32 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow32 : Fin 9 → ℚ := ![0, (mkRat (-1000) 3), 0, 0, (mkRat (-1000) 3), 0, (mkRat 1000 3), 0, 0]
/-- Rational coefficient vector 33 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow33 : Fin 9 → ℚ := ![393, 393, -207, -207, -207, -207, -207, 393, -207]
/-- Rational coefficient vector 34 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow34 : Fin 9 → ℚ := ![-207, -207, -207, 393, -207, -207, -207, 393, -207]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 35). -/
noncomputable def coordinateRow35 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 107 1400), (mkRat 107 1400), (mkRat 11 140), (mkRat 159 1400), (mkRat 47 175), (mkRat 47 175)]
/-- Rational coefficient vector 36 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow36 : Fin 9 → ℚ := ![-300, -300, 0, 0, 0, 300, 0, 0, 0]
/-- Rational coefficient vector 37 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow37 : Fin 9 → ℚ := ![(mkRat 1400 3), (mkRat 1400 3), 0, 0, (mkRat (-1400) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 38 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow38 : Fin 9 → ℚ := ![(mkRat (-248) 3), 184, 184, (mkRat (-1048) 3), (mkRat 2152 3), 184, (mkRat (-248) 3), (mkRat (-1048) 3), 184]
/-- Rational coefficient vector 39 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow39 : Fin 9 → ℚ := ![93, -207, -207, 393, -807, -207, 93, 93, 93]
/-- Rational coefficient vector 40 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow40 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1700) 3), (mkRat 1700 3), 0, 0, 0, 0]
/-- Rational coefficient vector 41 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow41 : Fin 9 → ℚ := ![(mkRat (-155) 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 1345 2), (mkRat 345 2), (mkRat (-155) 2), (mkRat (-155) 2), (mkRat (-155) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 42). -/
noncomputable def coordinateRow42 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 121 1600), (mkRat 121 1600), (mkRat 31 400), (mkRat 93 800), (mkRat 431 1600), (mkRat 431 1600)]
/-- Rational coefficient vector 43 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow43 : Fin 9 → ℚ := ![(mkRat 248 3), -184, -184, (mkRat 1048 3), (mkRat (-2152) 3), -184, (mkRat 248 3), (mkRat 1048 3), -184]
/-- Rational coefficient vector 44 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow44 : Fin 9 → ℚ := ![(mkRat 800 3), (mkRat 1600 3), 0, 0, 0, 0, (mkRat (-800) 3), 0, 0]
/-- Rational coefficient vector 45 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow45 : Fin 9 → ℚ := ![-507, -807, -207, 393, -207, -207, 93, 393, -207]
/-- Rational coefficient vector 46 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow46 : Fin 9 → ℚ := ![(mkRat 1600 3), (mkRat 1600 3), 0, 0, (mkRat (-1600) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 47 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow47 : Fin 9 → ℚ := ![300, 300, 300, 0, 0, 0, -300, 0, 0]
/-- Rational coefficient vector 48 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow48 : Fin 9 → ℚ := ![(mkRat (-1000) 3), (mkRat (-2000) 3), 0, 0, 0, 0, (mkRat 1000 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 49). -/
noncomputable def coordinateRow49 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 19 250), (mkRat 79 1000), (mkRat 117 1000), (mkRat 269 1000), (mkRat 269 1000)]
/-- Rational coefficient vector 50 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow50 : Fin 9 → ℚ := ![0, 0, 300, 0, 0, 300, -300, 0, 0]
/-- Rational coefficient vector 51 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow51 : Fin 9 → ℚ := ![0, 0, (mkRat (-1000) 3), 0, (mkRat (-1000) 3), 0, (mkRat 1000 3), 0, 0]
/-- Rational coefficient vector 52 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow52 : Fin 9 → ℚ := ![0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 53). -/
noncomputable def coordinateRow53 : Fin 9 → ℚ := ![(mkRat 103 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 297 2600), (mkRat 697 2600), (mkRat 697 2600)]
/-- Rational coefficient vector 54 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow54 : Fin 9 → ℚ := ![-92, -92, -92, (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92]
/-- Rational coefficient vector 55 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow55 : Fin 9 → ℚ := ![(mkRat 1300 3), (mkRat 1300 3), 0, 0, 0, (mkRat (-1300) 3), 0, 0, 0]
/-- Rational coefficient vector 56 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow56 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 57). -/
noncomputable def coordinateRow57 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 117 1000), (mkRat 269 1000), (mkRat 269 1000)]
/-- Rational coefficient vector 58 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow58 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1600) 3), (mkRat 1600 3), 0, 0, 0]
/-- Rational coefficient vector 59 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow59 : Fin 9 → ℚ := ![500, 500, 0, 0, 0, -500, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 60). -/
noncomputable def coordinateRow60 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 71 600), (mkRat 161 600), (mkRat 161 600)]
/-- Rational coefficient vector 61 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow61 : Fin 9 → ℚ := ![(mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, -92]
/-- Rational coefficient vector 62 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow62 : Fin 9 → ℚ := ![0, 0, -300, 0, 0, -300, 300, 0, 0]
/-- Rational coefficient vector 63 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow63 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0]
/-- Rational coefficient vector 64 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow64 : Fin 9 → ℚ := ![1, 1, 0, 0, -1, 0, 0, 0, 0]
/-- Rational coefficient vector 65 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow65 : Fin 9 → ℚ := ![1, 1, 0, -1, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 66 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow66 : Fin 9 → ℚ := ![0, 0, -1, 0, -1, 0, 1, 0, 0]
/-- Rational coefficient vector 67 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow67 : Fin 9 → ℚ := ![0, -1, 0, 0, -1, 0, 1, 0, 0]
/-- Rational coefficient vector 68 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow68 : Fin 9 → ℚ := ![0, 0, -1, 0, 0, -1, 1, 0, 0]
/-- Rational coefficient vector 69 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow69 : Fin 9 → ℚ := ![-169, -269, -69, 131, -69, -69, 31, 131, -69]
/-- Rational coefficient vector 70 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow70 : Fin 9 → ℚ := ![1, 1, 0, 0, 0, -1, 0, 0, 0]
/-- Rational coefficient vector 71 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow71 : Fin 9 → ℚ := ![31, -69, -69, 131, -269, -69, 31, 131, -69]
/-- Rational coefficient vector 72 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow72 : Fin 9 → ℚ := ![-31, 69, 69, -131, 269, 69, -31, -31, -31]
/-- Rational coefficient vector 73 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow73 : Fin 9 → ℚ := ![-1, -1, -1, 0, 0, 0, 1, 0, 0]
/-- Rational coefficient vector 74 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow74 : Fin 9 → ℚ := ![-1, -2, 0, 0, 0, 0, 1, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 75). -/
noncomputable def coordinateRow75 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 320), (mkRat 31 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 76). -/
noncomputable def coordinateRow76 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 297 1400), (mkRat 421 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 77). -/
noncomputable def coordinateRow77 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 151 1600), (mkRat 69 320), (mkRat 483 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 78). -/
noncomputable def coordinateRow78 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 225), (mkRat 19 225), (mkRat 11 120), (mkRat 11 120), (mkRat 131 600), (mkRat 109 360)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 79). -/
noncomputable def coordinateRow79 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 179 800), (mkRat 483 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 80). -/
noncomputable def coordinateRow80 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 111 1400), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 31 140), (mkRat 421 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 81). -/
noncomputable def coordinateRow81 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 41 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 320), (mkRat 483 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 82). -/
noncomputable def coordinateRow82 : Fin 9 → ℚ := ![(mkRat 9 220), (mkRat 9 220), (mkRat 103 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 119 550), (mkRat 669 2200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 83). -/
noncomputable def coordinateRow83 : Fin 9 → ℚ := ![(mkRat 59 1500), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 600), (mkRat 917 3000)]
/-- Rational coefficient vector 84 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow84 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13)]
/-- Rational coefficient vector 85 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow85 : Fin 9 → ℚ := ![(mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 86 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow86 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0]
/-- Rational coefficient vector 87 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow87 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1800) 13), (mkRat 1800 13), 0, 0, 0]
/-- Rational coefficient vector 88 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow88 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 89 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow89 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1400) 13), (mkRat 1400 13), 0, 0, 0, 0]
/-- Rational coefficient vector 90 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow90 : Fin 9 → ℚ := ![(mkRat (-3000) 13), (mkRat 3000 13), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 91). -/
noncomputable def coordinateRow91 : Fin 9 → ℚ := ![(mkRat 97 2400), (mkRat 11 240), (mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 131 600), (mkRat 731 2400)]
/-- Rational coefficient vector 92 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow92 : Fin 9 → ℚ := ![0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 93). -/
noncomputable def coordinateRow93 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 83 2000), (mkRat 83 1000), (mkRat 179 2000), (mkRat 179 2000), (mkRat 179 2000), (mkRat 441 2000), (mkRat 607 2000)]
/-- Rational coefficient vector 94 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow94 : Fin 9 → ℚ := ![0, (mkRat (-2200) 13), (mkRat 2200 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 95 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow95 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-2000) 13), (mkRat 2000 13), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 96). -/
noncomputable def coordinateRow96 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 47 560), (mkRat 47 560), (mkRat 31 350), (mkRat 31 350), (mkRat 31 140), (mkRat 421 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 97). -/
noncomputable def coordinateRow97 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 11 240), (mkRat 11 240), (mkRat 19 225), (mkRat 19 225), (mkRat 317 3600), (mkRat 317 3600), (mkRat 131 600), (mkRat 109 360)]
/-- Rational coefficient vector 98 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow98 : Fin 9 → ℚ := ![(mkRat (-1800) 13), (mkRat (-1800) 13), 0, 0, 0, (mkRat 1800 13), 0, 0, 0]
/-- Rational coefficient vector 99 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow99 : Fin 9 → ℚ := ![(mkRat (-2152) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 100 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow100 : Fin 9 → ℚ := ![(mkRat (-3600) 13), (mkRat 3600 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 101 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow101 : Fin 9 → ℚ := ![(mkRat (-4800) 13), 0, 0, 0, (mkRat 2400 13), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 102). -/
noncomputable def coordinateRow102 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 17 200), (mkRat 17 200), (mkRat 9 100), (mkRat 11 50), (mkRat 3 10)]
/-- Rational coefficient vector 103 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow103 : Fin 9 → ℚ := ![(mkRat (-1600) 13), (mkRat (-1600) 13), 0, 0, 0, 0, (mkRat 1600 13), 0, 0]
/-- Rational coefficient vector 104 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow104 : Fin 9 → ℚ := ![200, 200, 0, 0, 0, -200, 0, 0, 0]
/-- Rational coefficient vector 105 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow105 : Fin 9 → ℚ := ![(mkRat 2800 13), (mkRat (-2800) 13), 0, 0, (mkRat (-2800) 13), (mkRat 2800 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 106). -/
noncomputable def coordinateRow106 : Fin 9 → ℚ := ![(mkRat 29 680), (mkRat 79 1700), (mkRat 79 1700), (mkRat 29 340), (mkRat 29 340), (mkRat 29 340), (mkRat 303 3400), (mkRat 369 1700), (mkRat 257 850)]
/-- Rational coefficient vector 107 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow107 : Fin 9 → ℚ := ![(mkRat (-3400) 13), (mkRat 3400 13), 0, 0, (mkRat 3400 13), (mkRat (-3400) 13), 0, 0, 0]
/-- Rational coefficient vector 108 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow108 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-3600) 13), (mkRat 3600 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 109). -/
noncomputable def coordinateRow109 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 131 600), (mkRat 359 1200)]
/-- Rational coefficient vector 110 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow110 : Fin 9 → ℚ := ![(mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 111 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow111 : Fin 9 → ℚ := ![(mkRat 2400 13), (mkRat 2400 13), 0, 0, 0, 0, (mkRat (-2400) 13), 0, 0]
/-- Rational coefficient vector 112 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow112 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -200, 200, 0, 0]
/-- Rational coefficient vector 113 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow113 : Fin 9 → ℚ := ![200, -200, 0, 0, -200, 0, 200, 0, 0]
/-- Rational coefficient vector 114 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow114 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-3400) 13), (mkRat 3400 13), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 115). -/
noncomputable def coordinateRow115 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 151 3200), (mkRat 151 3200), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 320), (mkRat 483 1600)]
/-- Rational coefficient vector 116 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow116 : Fin 9 → ℚ := ![(mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 117). -/
noncomputable def coordinateRow117 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 17 200), (mkRat 17 200), (mkRat 9 100), (mkRat 43 200), (mkRat 61 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 118). -/
noncomputable def coordinateRow118 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 47 560), (mkRat 47 560), (mkRat 31 350), (mkRat 31 350), (mkRat 607 2800), (mkRat 171 560)]
/-- Rational coefficient vector 119 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow119 : Fin 9 → ℚ := ![(mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat 496 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat 496 13)]
/-- Rational coefficient vector 120 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow120 : Fin 9 → ℚ := ![-69, -269, -69, 131, -69, -69, 131, 131, -69]
/-- Rational coefficient vector 121 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow121 : Fin 9 → ℚ := ![69, 269, 69, -131, 69, -131, 69, -131, 69]
/-- Rational coefficient vector 122 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow122 : Fin 9 → ℚ := ![269, 69, 69, -131, -131, 69, 69, -131, 69]
/-- Rational coefficient vector 123 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow123 : Fin 9 → ℚ := ![(mkRat (-966) 13), (mkRat (-3766) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13)]
/-- Rational coefficient vector 124 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow124 : Fin 9 → ℚ := ![(mkRat 3766 13), (mkRat 966 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 966 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 125). -/
noncomputable def coordinateRow125 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 511 2400), (mkRat 731 2400)]
/-- Rational coefficient vector 126 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow126 : Fin 9 → ℚ := ![(mkRat 828 13), (mkRat 3228 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat 828 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat (-1572) 13), (mkRat 828 13)]
/-- Rational coefficient vector 127 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow127 : Fin 9 → ℚ := ![131, -69, -69, 131, -69, -69, -69, 131, -69]
/-- Rational coefficient vector 128 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow128 : Fin 9 → ℚ := ![-2, 0, 0, 0, 1, 0, 0, 0, 0]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow129 : Fin 9 → ℚ := ![1, 1, 0, 0, 0, 0, -1, 0, 0]
/-- Rational coefficient vector 130 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow130 : Fin 9 → ℚ := ![-1, 1, 0, 0, 1, -1, 0, 0, 0]
/-- Rational coefficient vector 131 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow131 : Fin 9 → ℚ := ![-1, 1, 0, 0, 1, 0, -1, 0, 0]
/-- Rational coefficient vector 132 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow132 : Fin 9 → ℚ := ![69, 269, 69, -131, 69, 69, -131, -131, 69]
/-- Rational coefficient vector 133 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow133 : Fin 9 → ℚ := ![-69, -269, -69, 131, -69, 131, -69, 131, -69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 134). -/
noncomputable def coordinateRow134 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 41 800), (mkRat 41 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 800), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 135). -/
noncomputable def coordinateRow135 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 359 1400), (mkRat 359 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 136). -/
noncomputable def coordinateRow136 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 151 1600), (mkRat 207 800), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 137). -/
noncomputable def coordinateRow137 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 225), (mkRat 19 225), (mkRat 11 120), (mkRat 11 120), (mkRat 469 1800), (mkRat 469 1800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 138). -/
noncomputable def coordinateRow138 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 41 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 800), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 139). -/
noncomputable def coordinateRow139 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 841 3200), (mkRat 841 3200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 140). -/
noncomputable def coordinateRow140 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 83 2000), (mkRat 83 1000), (mkRat 179 2000), (mkRat 179 2000), (mkRat 179 2000), (mkRat 131 500), (mkRat 131 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 141). -/
noncomputable def coordinateRow141 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 800), (mkRat 427 1600)]
/-- Rational coefficient vector 142 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow142 : Fin 9 → ℚ := ![(mkRat (-800) 13), (mkRat 800 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 143 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow143 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 144). -/
noncomputable def coordinateRow144 : Fin 9 → ℚ := ![(mkRat 131 3000), (mkRat 131 3000), (mkRat 131 3000), (mkRat 83 1000), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 500), (mkRat 131 500)]
/-- Rational coefficient vector 145 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow145 : Fin 9 → ℚ := ![(mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 146). -/
noncomputable def coordinateRow146 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 47 560), (mkRat 47 560), (mkRat 31 350), (mkRat 31 350), (mkRat 731 2800), (mkRat 731 2800)]
/-- Rational coefficient vector 147 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow147 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-3000) 13), (mkRat 3000 13), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 148). -/
noncomputable def coordinateRow148 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 17 200), (mkRat 17 200), (mkRat 9 100), (mkRat 13 50), (mkRat 13 50)]
/-- Rational coefficient vector 149 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow149 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-2800) 13), (mkRat 2800 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 150). -/
noncomputable def coordinateRow150 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 150), (mkRat 23 150), (mkRat 23 120), (mkRat 31 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 151). -/
noncomputable def coordinateRow151 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 150), (mkRat 23 150), (mkRat 39 200), (mkRat 23 75)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 152). -/
noncomputable def coordinateRow152 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 89 2200), (mkRat 169 1100), (mkRat 169 1100), (mkRat 427 2200), (mkRat 169 550)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 153). -/
noncomputable def coordinateRow153 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 97 2600), (mkRat 97 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 2 13), (mkRat 2 13), (mkRat 503 2600), (mkRat 4 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 154). -/
noncomputable def coordinateRow154 : Fin 9 → ℚ := ![(mkRat 37 1000), (mkRat 37 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 77 500), (mkRat 77 500), (mkRat 193 1000), (mkRat 77 250)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 155). -/
noncomputable def coordinateRow155 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 97 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 2 13), (mkRat 2 13), (mkRat 497 2600), (mkRat 4 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 156). -/
noncomputable def coordinateRow156 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 200), (mkRat 31 200), (mkRat 19 100), (mkRat 49 160)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 157). -/
noncomputable def coordinateRow157 : Fin 9 → ℚ := ![(mkRat 37 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 77 500), (mkRat 77 500), (mkRat 191 1000), (mkRat 77 250)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 158). -/
noncomputable def coordinateRow158 : Fin 9 → ℚ := ![(mkRat 59 1600), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 49 320), (mkRat 31 200), (mkRat 307 1600), (mkRat 493 1600)]
/-- Rational coefficient vector 159 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow159 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 160 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow160 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 161 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow161 : Fin 9 → ℚ := ![0, 0, (mkRat (-1300) 3), (mkRat 1300 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 162 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow162 : Fin 9 → ℚ := ![-500, -500, 0, -500, -500, 500, 0, 0, 0]
/-- Rational coefficient vector 163 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow163 : Fin 9 → ℚ := ![(mkRat 1300 3), 0, (mkRat 1300 3), (mkRat 1300 3), (mkRat 1300 3), (mkRat (-1300) 3), 0, 0, 0]
/-- Rational coefficient vector 164 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow164 : Fin 9 → ℚ := ![(mkRat 524 3), -92, -92, -92, -92, (mkRat 524 3), (mkRat 524 3), -92, -92]
/-- Rational coefficient vector 165 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow165 : Fin 9 → ℚ := ![-500, 500, 0, 0, 0, 500, -500, 0, 0]
/-- Rational coefficient vector 166 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow166 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1600) 3), (mkRat 1600 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 167). -/
noncomputable def coordinateRow167 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 150), (mkRat 47 300), (mkRat 23 120), (mkRat 23 75)]
/-- Rational coefficient vector 168 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow168 : Fin 9 → ℚ := ![-92, (mkRat 524 3), -92, -92, -92, (mkRat 1324 3), -92, -92, -92]
/-- Rational coefficient vector 169 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow169 : Fin 9 → ℚ := ![300, -300, 0, 0, 0, -300, 300, 0, 0]
/-- Rational coefficient vector 170 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow170 : Fin 9 → ℚ := ![(mkRat (-1600) 3), (mkRat 1600 3), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 171). -/
noncomputable def coordinateRow171 : Fin 9 → ℚ := ![(mkRat 13 350), (mkRat 13 350), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 107 700), (mkRat 31 200), (mkRat 269 1400), (mkRat 431 1400)]
/-- Rational coefficient vector 172 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow172 : Fin 9 → ℚ := ![161, (mkRat (-917) 3), 161, 161, 161, (mkRat (-2317) 3), 161, 161, 161]
/-- Rational coefficient vector 173 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow173 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 174). -/
noncomputable def coordinateRow174 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 31 200), (mkRat 31 200), (mkRat 193 1000), (mkRat 307 1000)]
/-- Rational coefficient vector 175 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow175 : Fin 9 → ℚ := ![0, -500, 500, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 176 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow176 : Fin 9 → ℚ := ![(mkRat (-1000) 3), 0, (mkRat (-1000) 3), (mkRat (-1000) 3), (mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 177). -/
noncomputable def coordinateRow177 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 89 2200), (mkRat 89 2200), (mkRat 169 1100), (mkRat 169 1100), (mkRat 421 2200), (mkRat 169 550)]
/-- Rational coefficient vector 178 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow178 : Fin 9 → ℚ := ![(mkRat (-1300) 3), (mkRat (-1300) 3), (mkRat (-1300) 3), 0, (mkRat (-1300) 3), (mkRat 1300 3), 0, 0, 0]
/-- Rational coefficient vector 179 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow179 : Fin 9 → ℚ := ![(mkRat 1100 3), (mkRat 1100 3), 0, (mkRat 1100 3), (mkRat 1100 3), (mkRat (-1100) 3), 0, 0, 0]
/-- Rational coefficient vector 180 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow180 : Fin 9 → ℚ := ![0, (mkRat (-1300) 3), (mkRat 1300 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 181 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow181 : Fin 9 → ℚ := ![(mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 4303 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 182). -/
noncomputable def coordinateRow182 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 3 80), (mkRat 1 25), (mkRat 1 25), (mkRat 61 400), (mkRat 31 200), (mkRat 77 400), (mkRat 123 400)]
/-- Rational coefficient vector 183 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow183 : Fin 9 → ℚ := ![138, 138, -262, 138, 138, -662, 138, 138, 138]
/-- Rational coefficient vector 184 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow184 : Fin 9 → ℚ := ![0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 185). -/
noncomputable def coordinateRow185 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 1 24), (mkRat 23 150), (mkRat 23 150), (mkRat 23 120), (mkRat 23 75)]
/-- Rational coefficient vector 186 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow186 : Fin 9 → ℚ := ![(mkRat (-1100) 3), (mkRat (-1100) 3), (mkRat (-1100) 3), (mkRat (-1100) 3), 0, (mkRat 1100 3), 0, 0, 0]
/-- Rational coefficient vector 187 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow187 : Fin 9 → ℚ := ![300, 300, 300, 0, 300, -300, 0, 0, 0]
/-- Rational coefficient vector 188 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow188 : Fin 9 → ℚ := ![0, 0, (mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 189 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow189 : Fin 9 → ℚ := ![(mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat 3641 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 190). -/
noncomputable def coordinateRow190 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 41 1000), (mkRat 19 125), (mkRat 31 200), (mkRat 193 1000), (mkRat 307 1000)]
/-- Rational coefficient vector 191 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow191 : Fin 9 → ℚ := ![115, 115, 115, (mkRat (-655) 3), 115, (mkRat (-1655) 3), 115, 115, 115]
/-- Rational coefficient vector 192 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow192 : Fin 9 → ℚ := ![0, 0, -400, 400, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 193). -/
noncomputable def coordinateRow193 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 107 700), (mkRat 107 700), (mkRat 269 1400), (mkRat 107 350)]
/-- Rational coefficient vector 194 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow194 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 195 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow195 : Fin 9 → ℚ := ![(mkRat 700 3), (mkRat 700 3), (mkRat 700 3), (mkRat 700 3), 0, (mkRat (-700) 3), 0, 0, 0]
/-- Rational coefficient vector 196 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow196 : Fin 9 → ℚ := ![0, 0, 0, -300, 300, 0, 0, 0, 0]
/-- Rational coefficient vector 197 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow197 : Fin 9 → ℚ := ![1, 1, 0, 1, 1, -1, 0, 0, 0]
/-- Rational coefficient vector 198 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow198 : Fin 9 → ℚ := ![1, -1, 0, 0, 0, -1, 1, 0, 0]
/-- Rational coefficient vector 199 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow199 : Fin 9 → ℚ := ![1, 1, 1, 0, 1, -1, 0, 0, 0]
/-- Rational coefficient vector 200 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow200 : Fin 9 → ℚ := ![1, 1, 1, 1, 0, -1, 0, 0, 0]
/-- Rational coefficient vector 201 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow201 : Fin 9 → ℚ := ![69, 69, 69, -131, 69, -331, 69, 69, 69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 202). -/
noncomputable def coordinateRow202 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 280), (mkRat 31 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 203). -/
noncomputable def coordinateRow203 : Fin 9 → ℚ := ![(mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 43 400), (mkRat 43 400), (mkRat 1 4), (mkRat 119 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 204). -/
noncomputable def coordinateRow204 : Fin 9 → ℚ := ![(mkRat 83 1800), (mkRat 83 1800), (mkRat 83 1800), (mkRat 83 1800), (mkRat 103 1800), (mkRat 31 300), (mkRat 31 300), (mkRat 91 360), (mkRat 269 900)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 205). -/
noncomputable def coordinateRow205 : Fin 9 → ℚ := ![(mkRat 83 1800), (mkRat 83 1800), (mkRat 83 1800), (mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 31 300), (mkRat 91 360), (mkRat 269 900)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 206). -/
noncomputable def coordinateRow206 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 73 280), (mkRat 207 700)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 207). -/
noncomputable def coordinateRow207 : Fin 9 → ℚ := ![(mkRat 11 200), (mkRat 11 200), (mkRat 11 200), (mkRat 11 200), (mkRat 11 200), (mkRat 9 100), (mkRat 9 100), (mkRat 51 200), (mkRat 29 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 208). -/
noncomputable def coordinateRow208 : Fin 9 → ℚ := ![(mkRat 97 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 107 1100), (mkRat 107 1100), (mkRat 109 440), (mkRat 331 1100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 209). -/
noncomputable def coordinateRow209 : Fin 9 → ℚ := ![(mkRat 29 600), (mkRat 29 600), (mkRat 11 200), (mkRat 11 200), (mkRat 11 200), (mkRat 29 300), (mkRat 29 300), (mkRat 149 600), (mkRat 89 300)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 210). -/
noncomputable def coordinateRow210 : Fin 9 → ℚ := ![(mkRat 159 3400), (mkRat 159 3400), (mkRat 179 3400), (mkRat 179 3400), (mkRat 179 3400), (mkRat 159 1700), (mkRat 179 1700), (mkRat 171 680), (mkRat 507 1700)]
/-- Rational coefficient vector 211 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow211 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20)]
/-- Rational coefficient vector 212 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow212 : Fin 9 → ℚ := ![(mkRat 262 5), (mkRat 262 5), (mkRat 262 5), (mkRat (-138) 5), (mkRat (-138) 5), (mkRat 262 5), (mkRat 262 5), (mkRat (-138) 5), (mkRat (-138) 5)]
/-- Rational coefficient vector 213 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow213 : Fin 9 → ℚ := ![0, 0, 0, -90, 90, 0, 0, 0, 0]
/-- Rational coefficient vector 214 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow214 : Fin 9 → ℚ := ![0, 0, -180, 180, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 215 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow215 : Fin 9 → ℚ := ![-70, -70, 70, -70, -70, 0, -70, 70, 0]
/-- Rational coefficient vector 216 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow216 : Fin 9 → ℚ := ![(mkRat 331 4), (mkRat 331 4), (mkRat (-269) 4), (mkRat 131 4), (mkRat 131 4), (mkRat (-69) 4), (mkRat 131 4), (mkRat (-69) 4), (mkRat (-69) 4)]
/-- Rational coefficient vector 217 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow217 : Fin 9 → ℚ := ![-110, 110, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 218 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow218 : Fin 9 → ℚ := ![0, -150, 150, 0, 0, 75, -75, 0, 0]
/-- Rational coefficient vector 219 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow219 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -85, 85, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 220). -/
noncomputable def coordinateRow220 : Fin 9 → ℚ := ![(mkRat 13 300), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 19 200), (mkRat 31 300), (mkRat 1 4), (mkRat 181 600)]
/-- Rational coefficient vector 221 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow221 : Fin 9 → ℚ := ![-110, -110, 220, 0, 0, 110, -110, 0, 0]
/-- Rational coefficient vector 222 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow222 : Fin 9 → ℚ := ![0, 240, -240, 0, 0, -120, 120, 0, 0]
/-- Rational coefficient vector 223 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow223 : Fin 9 → ℚ := ![0, -170, 170, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 224). -/
noncomputable def coordinateRow224 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 13 150), (mkRat 31 300), (mkRat 31 120), (mkRat 22 75)]
/-- Rational coefficient vector 225 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow225 : Fin 9 → ℚ := ![60, 60, -120, 0, 0, -60, 60, 0, 0]
/-- Rational coefficient vector 226 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow226 : Fin 9 → ℚ := ![-120, 120, 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 227). -/
noncomputable def coordinateRow227 : Fin 9 → ℚ := ![(mkRat 111 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 1300), (mkRat 131 1300), (mkRat 131 520), (mkRat 393 1300)]
/-- Rational coefficient vector 228 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow228 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-483) 20)]
/-- Rational coefficient vector 229 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow229 : Fin 9 → ℚ := ![(mkRat (-4303) 20), (mkRat (-4303) 20), (mkRat 3497 20), (mkRat (-1703) 20), (mkRat (-1703) 20), (mkRat 897 20), (mkRat (-1703) 20), (mkRat 897 20), (mkRat 897 20)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 230). -/
noncomputable def coordinateRow230 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 79 1400), (mkRat 79 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 280), (mkRat 207 700)]
/-- Rational coefficient vector 231 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow231 : Fin 9 → ℚ := ![-90, -90, -90, 90, -90, 0, -90, 90, 0]
/-- Rational coefficient vector 232 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow232 : Fin 9 → ℚ := ![70, 70, -70, 70, 70, 0, 70, -70, 0]
/-- Rational coefficient vector 233 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow233 : Fin 9 → ℚ := ![(mkRat 131 4), (mkRat 131 4), (mkRat (-69) 4), (mkRat (-69) 4), (mkRat (-69) 4), (mkRat (-69) 4), (mkRat (-69) 4), (mkRat 131 4), (mkRat (-69) 4)]
/-- Rational coefficient vector 234 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow234 : Fin 9 → ℚ := ![(mkRat (-69) 4), (mkRat (-69) 4), (mkRat 331 4), (mkRat (-69) 4), (mkRat (-69) 4), (mkRat 131 4), (mkRat (-269) 4), (mkRat 131 4), (mkRat (-69) 4)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 235). -/
noncomputable def coordinateRow235 : Fin 9 → ℚ := ![(mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 43 800), (mkRat 43 800), (mkRat 19 200), (mkRat 43 400), (mkRat 1 4), (mkRat 119 400)]
/-- Rational coefficient vector 236 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow236 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20)]
/-- Rational coefficient vector 237 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow237 : Fin 9 → ℚ := ![(mkRat 138 5), (mkRat 138 5), (mkRat (-662) 5), (mkRat 138 5), (mkRat 138 5), (mkRat (-262) 5), (mkRat 538 5), (mkRat (-262) 5), (mkRat 138 5)]
/-- Rational coefficient vector 238 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow238 : Fin 9 → ℚ := ![(mkRat 393 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat (-207) 10)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 239). -/
noncomputable def coordinateRow239 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 89 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 280), (mkRat 207 700)]
/-- Rational coefficient vector 240 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow240 : Fin 9 → ℚ := ![-90, -90, -90, 0, 0, 0, -90, 90, 0]
/-- Rational coefficient vector 241 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow241 : Fin 9 → ℚ := ![70, 70, 70, -70, 70, 0, 70, -70, 0]
/-- Rational coefficient vector 242 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow242 : Fin 9 → ℚ := ![0, 0, -140, 140, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 243 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow243 : Fin 9 → ℚ := ![(mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 2317 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-1883) 20), (mkRat 917 20), (mkRat (-483) 20)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 244). -/
noncomputable def coordinateRow244 : Fin 9 → ℚ := ![(mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 3 50), (mkRat 19 200), (mkRat 43 400), (mkRat 1 4), (mkRat 119 400)]
/-- Rational coefficient vector 245 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow245 : Fin 9 → ℚ := ![(mkRat 138 5), (mkRat 138 5), (mkRat 138 5), (mkRat (-662) 5), (mkRat 138 5), (mkRat (-262) 5), (mkRat 538 5), (mkRat (-262) 5), (mkRat 138 5)]
/-- Rational coefficient vector 246 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow246 : Fin 9 → ℚ := ![0, 0, -160, 160, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 3 (vector 247). -/
noncomputable def coordinateRow247 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 31 300), (mkRat 29 120), (mkRat 22 75)]
/-- Rational coefficient vector 248 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow248 : Fin 9 → ℚ := ![(mkRat (-138) 5), (mkRat (-138) 5), (mkRat (-138) 5), (mkRat (-138) 5), (mkRat (-138) 5), (mkRat 262 5), (mkRat (-138) 5), (mkRat 262 5), (mkRat (-138) 5)]
/-- Rational coefficient vector 249 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow249 : Fin 9 → ℚ := ![60, 60, 60, 0, 0, 0, 60, -60, 0]
/-- Rational coefficient vector 250 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow250 : Fin 9 → ℚ := ![0, 0, 0, -70, 70, 0, 0, 0, 0]
/-- Rational coefficient vector 251 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow251 : Fin 9 → ℚ := ![1, 1, -1, 1, 1, 0, 1, -1, 0]
/-- Rational coefficient vector 252 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow252 : Fin 9 → ℚ := ![0, 2, -2, 0, 0, -1, 1, 0, 0]
/-- Rational coefficient vector 253 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow253 : Fin 9 → ℚ := ![1, 1, 1, -1, 1, 0, 1, -1, 0]
/-- Rational coefficient vector 254 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow254 : Fin 9 → ℚ := ![1, 1, 1, 0, 0, 0, 1, -1, 0]
/-- Rational coefficient vector 255 for linear forms on the atom exponents in the 9-atom cover, part 3. -/
noncomputable def coordinateRow255 : Fin 9 → ℚ := ![69, 69, 69, -331, 69, -131, 269, -131, 69]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex0 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, ![(mkRat (-1100) 3), (mkRat (-1100) 3), 0, (mkRat 1100 3), 0, 0, 0, 0, 0], ![(mkRat (-248) 3), 184, 184, 184, 184, 184, (mkRat (-248) 3), (mkRat (-1048) 3), 184], ![93, -207, -207, -207, -207, -207, 93, 93, 93]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex1 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow15, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, ![(mkRat (-1441) 3), (mkRat (-341) 3), 253, (mkRat 1859 3), 253, 253, (mkRat (-341) 3), (mkRat (-1441) 3), 253], ![124, -276, -276, -276, -276, -276, 124, 524, -276], coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex2 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow17, coordinateRow15, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, ![(mkRat (-1310) 3), (mkRat (-310) 3), 230, 230, (mkRat 1690 3), 230, (mkRat (-310) 3), (mkRat (-1310) 3), 230], ![(mkRat 1441 3), (mkRat 341 3), -253, (mkRat (-1859) 3), -253, -253, (mkRat 341 3), (mkRat 1441 3), -253], coordinateRow18, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex3 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow7, coordinateRow8, coordinateRow19],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow20, coordinateRow21, ![(mkRat 1352 3), (mkRat 2152 3), 184, (mkRat (-1048) 3), 184, 184, (mkRat (-248) 3), (mkRat (-1048) 3), 184], ![-507, -807, -207, 393, -207, -207, 93, 93, 93], coordinateRow22], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex4 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow7, coordinateRow23, coordinateRow19],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow20, coordinateRow21, coordinateRow24, ![(mkRat 845 2), (mkRat 1345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-155) 2), (mkRat (-155) 2), (mkRat (-155) 2)], coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex5 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow17, coordinateRow8, coordinateRow19],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow20, ![230, (mkRat 1690 3), 230, (mkRat (-1310) 3), (mkRat 1690 3), 230, (mkRat (-310) 3), (mkRat (-1310) 3), 230], ![(mkRat (-1859) 3), (mkRat (-2959) 3), -253, (mkRat 1441 3), -253, -253, (mkRat 341 3), (mkRat 1441 3), -253], coordinateRow16, coordinateRow22], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex6 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow26, coordinateRow17, coordinateRow15, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow27, ![393, 93, -207, -207, -507, -207, 93, 393, -207], coordinateRow28, coordinateRow18, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex7 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow26, coordinateRow17, coordinateRow8, coordinateRow19],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow27, ![-207, -507, -207, 393, -507, -207, 93, 393, -207], coordinateRow29, coordinateRow16, coordinateRow22], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex8 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow30, coordinateRow26, coordinateRow17, coordinateRow15, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow31, coordinateRow32, coordinateRow33, coordinateRow28, coordinateRow18, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex9 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow30, coordinateRow26, coordinateRow17, coordinateRow8, coordinateRow19],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow31, coordinateRow32, coordinateRow34, coordinateRow29, coordinateRow16, coordinateRow22], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex10 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow35, coordinateRow7, coordinateRow8, coordinateRow19],
       ![coordinateRow9, coordinateRow10, coordinateRow36, coordinateRow12, coordinateRow20, coordinateRow37, coordinateRow38, coordinateRow39, coordinateRow40], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex11 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow35, coordinateRow7, coordinateRow23, coordinateRow19],
       ![coordinateRow9, coordinateRow10, coordinateRow36, coordinateRow12, coordinateRow20, coordinateRow37, coordinateRow24, coordinateRow41, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex12 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow35, coordinateRow42, coordinateRow8, coordinateRow19],
       ![coordinateRow9, coordinateRow10, coordinateRow36, coordinateRow12, coordinateRow20, ![(mkRat 1183 3), (mkRat 1883 3), 161, (mkRat (-917) 3), 161, 161, (mkRat (-217) 3), (mkRat (-917) 3), 161], coordinateRow43, coordinateRow16, coordinateRow40], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex13 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow26, coordinateRow42, coordinateRow8, coordinateRow19],
       ![coordinateRow9, coordinateRow10, coordinateRow36, coordinateRow12, coordinateRow44, coordinateRow45, coordinateRow46, coordinateRow16, coordinateRow40], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex14 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow30, coordinateRow26, coordinateRow42, coordinateRow8, coordinateRow19],
       ![coordinateRow9, coordinateRow10, coordinateRow36, coordinateRow47, coordinateRow48, coordinateRow34, coordinateRow46, coordinateRow16, coordinateRow40], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex15 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow49, coordinateRow30, coordinateRow26, coordinateRow17, coordinateRow15, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow50, coordinateRow51, coordinateRow52, coordinateRow33, coordinateRow28, coordinateRow18, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex16 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow49, coordinateRow30, coordinateRow26, coordinateRow17, coordinateRow8, coordinateRow19],
       ![coordinateRow9, coordinateRow10, coordinateRow50, coordinateRow51, coordinateRow52, coordinateRow34, coordinateRow29, coordinateRow16, coordinateRow22], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex17 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow49, coordinateRow30, coordinateRow26, coordinateRow42, coordinateRow8, coordinateRow19],
       ![coordinateRow9, coordinateRow10, coordinateRow50, ![(mkRat (-1000) 3), (mkRat (-1000) 3), (mkRat (-1000) 3), 0, 0, 0, (mkRat 1000 3), 0, 0], coordinateRow52, coordinateRow34, coordinateRow46, coordinateRow16, coordinateRow40], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex18 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow53, coordinateRow35, coordinateRow7, coordinateRow8, coordinateRow19],
       ![coordinateRow9, coordinateRow54, coordinateRow12, coordinateRow20, coordinateRow55, coordinateRow56, coordinateRow38, coordinateRow39, coordinateRow40], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex19 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow53, coordinateRow35, coordinateRow7, coordinateRow23, coordinateRow19],
       ![coordinateRow9, coordinateRow54, coordinateRow12, coordinateRow20, coordinateRow55, coordinateRow56, coordinateRow24, coordinateRow41, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex20 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow53, coordinateRow35, coordinateRow42, coordinateRow8, coordinateRow19],
       ![coordinateRow9, coordinateRow54, coordinateRow12, coordinateRow20, coordinateRow55, ![(mkRat (-217) 3), 161, 161, (mkRat (-917) 3), 161, (mkRat 1883 3), (mkRat (-217) 3), (mkRat (-917) 3), 161], coordinateRow43, coordinateRow16, coordinateRow40], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex21 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow53, coordinateRow57, coordinateRow42, coordinateRow8, coordinateRow19],
       ![coordinateRow9, coordinateRow54, coordinateRow12, coordinateRow20, ![(mkRat 2197 6), (mkRat 3497 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2), (mkRat (-403) 6), (mkRat (-1703) 6), (mkRat 299 2)], ![(mkRat 155 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-1345) 2), (mkRat 155 2), (mkRat 655 2), (mkRat (-345) 2)], coordinateRow58, coordinateRow16, coordinateRow40], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex22 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow26, coordinateRow57, coordinateRow42, coordinateRow8, coordinateRow19],
       ![coordinateRow9, coordinateRow54, coordinateRow12, coordinateRow44, coordinateRow45, coordinateRow59, coordinateRow58, coordinateRow16, coordinateRow40], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex23 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow30, coordinateRow26, coordinateRow57, coordinateRow42, coordinateRow8, coordinateRow19],
       ![coordinateRow9, coordinateRow54, coordinateRow47, coordinateRow48, coordinateRow34, coordinateRow59, coordinateRow58, coordinateRow16, coordinateRow40], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex24 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow60, coordinateRow49, coordinateRow30, coordinateRow26, coordinateRow17, coordinateRow15, coordinateRow8],
       ![coordinateRow9, coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow52, coordinateRow33, coordinateRow28, coordinateRow18, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex25 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow60, coordinateRow49, coordinateRow30, coordinateRow26, coordinateRow17, coordinateRow8, coordinateRow19],
       ![coordinateRow9, coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow52, coordinateRow34, coordinateRow29, coordinateRow16, coordinateRow22], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex26 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow60, coordinateRow49, coordinateRow30, coordinateRow26, coordinateRow42, coordinateRow8, coordinateRow19],
       ![coordinateRow9, coordinateRow61, coordinateRow62, ![(mkRat (-1000) 3), (mkRat (-1000) 3), 0, 0, 0, (mkRat 1000 3), 0, 0, 0], coordinateRow52, coordinateRow34, coordinateRow46, coordinateRow16, coordinateRow40], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex27 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow60, coordinateRow30, coordinateRow26, coordinateRow57, coordinateRow42, coordinateRow8, coordinateRow19],
       ![coordinateRow9, coordinateRow61, ![-300, -300, -300, 0, 0, 0, 300, 0, 0], coordinateRow52, coordinateRow34, coordinateRow59, coordinateRow58, coordinateRow16, coordinateRow40], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex28 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow83],
       ![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, ![0, (mkRat 1600 13), (mkRat 1600 13), 0, (mkRat (-1600) 13), 0, 0, 0, 0], ![0, (mkRat (-4400) 13), 0, 0, (mkRat 2200 13), 0, 0, 0, 0], coordinateRow90], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex29 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow80, coordinateRow81, coordinateRow91, coordinateRow83],
       ![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow92, ![0, (mkRat 4800 13), 0, 0, (mkRat (-2400) 13), 0, 0, 0, 0], ![(mkRat (-3000) 13), (mkRat (-3000) 13), 0, 0, (mkRat 3000 13), 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex30 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow80, coordinateRow93, coordinateRow82, coordinateRow83],
       ![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, ![0, (mkRat 1400 13), (mkRat 1400 13), (mkRat (-1400) 13), 0, 0, 0, 0, 0], ![0, (mkRat (-2000) 13), (mkRat (-2000) 13), 0, (mkRat 2000 13), 0, 0, 0, 0], coordinateRow94, coordinateRow90], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex31 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow93, coordinateRow82, ![(mkRat 9 220), (mkRat 9 220), (mkRat 9 220), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 489 2200), (mkRat 669 2200)], coordinateRow83],
       ![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, ![(mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13)], coordinateRow95, coordinateRow94, ![0, (mkRat (-2200) 13), (mkRat (-2200) 13), (mkRat 2200 13), 0, 0, 0, 0, 0], coordinateRow90], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex32 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow80, coordinateRow96, coordinateRow81, coordinateRow97],
       ![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow98, coordinateRow99, coordinateRow89, ![(mkRat 5600 13), 0, 0, 0, (mkRat (-2800) 13), 0, 0, 0, 0], coordinateRow92, coordinateRow100], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex33 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow80, coordinateRow81, coordinateRow91, coordinateRow97],
       ![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow98, coordinateRow88, coordinateRow89, coordinateRow92, coordinateRow101, ![(mkRat 3600 13), (mkRat 3600 13), 0, 0, (mkRat (-3600) 13), 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex34 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow79, coordinateRow80, coordinateRow102, coordinateRow96, coordinateRow81, coordinateRow97],
       ![coordinateRow84, coordinateRow85, coordinateRow103, coordinateRow99, coordinateRow89, coordinateRow104, coordinateRow105, coordinateRow92, coordinateRow100], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex35 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow79, coordinateRow80, coordinateRow102, coordinateRow81, coordinateRow106, coordinateRow97],
       ![coordinateRow84, coordinateRow85, coordinateRow103, coordinateRow99, coordinateRow89, ![400, 0, 0, 0, -200, 0, 0, 0, 0], coordinateRow92, coordinateRow107, coordinateRow108], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex36 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow79, coordinateRow80, coordinateRow81, coordinateRow91, coordinateRow106, coordinateRow97],
       ![coordinateRow84, coordinateRow85, coordinateRow103, coordinateRow88, coordinateRow89, coordinateRow92, coordinateRow101, ![(mkRat 3400 13), (mkRat 3400 13), 0, 0, 0, (mkRat (-3400) 13), 0, 0, 0], coordinateRow108], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex37 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow75, coordinateRow76, coordinateRow109, coordinateRow79, coordinateRow80, coordinateRow102, coordinateRow96, coordinateRow81, coordinateRow97],
       ![coordinateRow84, coordinateRow110, coordinateRow111, coordinateRow99, coordinateRow89, coordinateRow112, coordinateRow105, coordinateRow92, coordinateRow100], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex38 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow75, coordinateRow76, coordinateRow109, coordinateRow79, coordinateRow80, coordinateRow102, coordinateRow81, coordinateRow106, coordinateRow97],
       ![coordinateRow84, coordinateRow110, coordinateRow111, coordinateRow99, coordinateRow89, coordinateRow113, coordinateRow92, coordinateRow107, coordinateRow108], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex39 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow75, coordinateRow76, coordinateRow109, coordinateRow79, coordinateRow80, coordinateRow81, coordinateRow91, coordinateRow106, coordinateRow97],
       ![coordinateRow84, coordinateRow110, coordinateRow111, ![(mkRat (-552) 13), (mkRat (-2152) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13)], coordinateRow89, coordinateRow92, ![(mkRat (-2400) 13), (mkRat 2400 13), 0, 0, (mkRat 2400 13), 0, (mkRat (-2400) 13), 0, 0], coordinateRow114, coordinateRow108], 0, []⟩

end LeanGoldbach.CubeRootNinePolytopePart03
