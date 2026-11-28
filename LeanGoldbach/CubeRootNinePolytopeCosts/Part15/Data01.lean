/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootNinePolytopePart15

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 0). -/
noncomputable def coordinateRow0 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 200), (mkRat 31 200), (mkRat 183 800), (mkRat 183 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 1). -/
noncomputable def coordinateRow1 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 1 24), (mkRat 23 300), (mkRat 23 150), (mkRat 23 150), (mkRat 23 100), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 2). -/
noncomputable def coordinateRow2 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 13 175), (mkRat 107 700), (mkRat 107 700), (mkRat 81 350), (mkRat 81 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 3). -/
noncomputable def coordinateRow3 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 107 700), (mkRat 107 700), (mkRat 159 700), (mkRat 81 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 4). -/
noncomputable def coordinateRow4 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 97 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 2 13), (mkRat 2 13), (mkRat 3 13), (mkRat 3 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 5). -/
noncomputable def coordinateRow5 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 2 25), (mkRat 23 150), (mkRat 23 150), (mkRat 23 100), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 6). -/
noncomputable def coordinateRow6 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 79 2000), (mkRat 79 2000), (mkRat 79 2000), (mkRat 31 400), (mkRat 307 2000), (mkRat 307 2000), (mkRat 459 2000), (mkRat 459 2000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 7). -/
noncomputable def coordinateRow7 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 107 700), (mkRat 107 700), (mkRat 321 1400), (mkRat 321 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 8). -/
noncomputable def coordinateRow8 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 121 800), (mkRat 31 200), (mkRat 369 1600), (mkRat 369 1600)]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow9 : Fin 9 → ℚ := ![(mkRat 524 3), -92, -92, -92, -92, (mkRat 524 3), (mkRat 524 3), -92, -92]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow10 : Fin 9 → ℚ := ![0, 0, -300, 300, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow11 : Fin 9 → ℚ := ![(mkRat 217 3), (mkRat 217 3), -161, -161, -161, (mkRat 217 3), -161, (mkRat 217 3), (mkRat 217 3)]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow12 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-700) 3), (mkRat 700 3)]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow13 : Fin 9 → ℚ := ![0, (mkRat (-1300) 3), (mkRat 1300 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow14 : Fin 9 → ℚ := ![-207, 93, -507, -207, 93, 93, -207, 93, 93]
/-- Rational coefficient vector 15 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow15 : Fin 9 → ℚ := ![(mkRat (-2000) 3), (mkRat 2000 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 16 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow16 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 17). -/
noncomputable def coordinateRow17 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 43 1100), (mkRat 43 1100), (mkRat 43 1100), (mkRat 169 2200), (mkRat 67 440), (mkRat 31 200), (mkRat 507 2200), (mkRat 507 2200)]
/-- Rational coefficient vector 18 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow18 : Fin 9 → ℚ := ![(mkRat 2152 3), (mkRat (-1048) 3), (mkRat 2152 3), 184, 184, (mkRat (-1048) 3), 184, 184, (mkRat (-1048) 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 19). -/
noncomputable def coordinateRow19 : Fin 9 → ℚ := ![(mkRat 37 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 39 500), (mkRat 77 500), (mkRat 77 500), (mkRat 23 100), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 20). -/
noncomputable def coordinateRow20 : Fin 9 → ℚ := ![(mkRat 59 1600), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 49 320), (mkRat 31 200), (mkRat 369 1600), (mkRat 369 1600)]
/-- Rational coefficient vector 21 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow21 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 22 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow22 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1600) 3), (mkRat 1600 3), 0, 0]
/-- Rational coefficient vector 23 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow23 : Fin 9 → ℚ := ![(mkRat (-2152) 3), (mkRat 1048 3), (mkRat (-2152) 3), -184, -184, (mkRat 1048 3), -184, -184, (mkRat 1048 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 24). -/
noncomputable def coordinateRow24 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 79 1000), (mkRat 19 125), (mkRat 31 200), (mkRat 231 1000), (mkRat 231 1000)]
/-- Rational coefficient vector 25 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow25 : Fin 9 → ℚ := ![0, 300, 300, 0, 300, 0, -300, 300, -300]
/-- Rational coefficient vector 26 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow26 : Fin 9 → ℚ := ![(mkRat (-2200) 3), (mkRat 2200 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 27 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow27 : Fin 9 → ℚ := ![(mkRat 655 3), (mkRat (-1345) 3), (mkRat (-1345) 3), -115, -115, -115, (mkRat 655 3), -115, (mkRat 655 3)]
/-- Rational coefficient vector 28 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow28 : Fin 9 → ℚ := ![253, 253, (mkRat 2959 3), 253, 253, (mkRat (-1441) 3), 253, 253, (mkRat (-1441) 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 29). -/
noncomputable def coordinateRow29 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 29 760), (mkRat 151 3800), (mkRat 151 3800), (mkRat 29 380), (mkRat 29 190), (mkRat 293 1900), (mkRat 219 950), (mkRat 219 950)]
/-- Rational coefficient vector 30 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow30 : Fin 9 → ℚ := ![-299, -299, -299, -299, (mkRat 403 3), (mkRat 403 3), -299, (mkRat 403 3), (mkRat 403 3)]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow31 : Fin 9 → ℚ := ![437, (mkRat (-589) 3), (mkRat 3211 3), 437, (mkRat (-589) 3), (mkRat (-589) 3), 437, (mkRat (-589) 3), (mkRat (-589) 3)]
/-- Rational coefficient vector 32 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow32 : Fin 9 → ℚ := ![(mkRat 1048 3), -184, -184, -184, (mkRat 1048 3), -184, -184, (mkRat 1048 3), -184]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 33). -/
noncomputable def coordinateRow33 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 121 800), (mkRat 31 200), (mkRat 183 800), (mkRat 93 400)]
/-- Rational coefficient vector 34 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow34 : Fin 9 → ℚ := ![0, (mkRat 700 3), (mkRat 700 3), 0, (mkRat 700 3), 0, (mkRat (-700) 3), 0, 0]
/-- Rational coefficient vector 35 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow35 : Fin 9 → ℚ := ![0, (mkRat (-800) 3), (mkRat (-800) 3), 0, (mkRat (-800) 3), 0, (mkRat 800 3), (mkRat (-800) 3), (mkRat 800 3)]
/-- Rational coefficient vector 36 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow36 : Fin 9 → ℚ := ![-230, (mkRat 310 3), (mkRat (-1690) 3), -230, (mkRat 310 3), (mkRat 310 3), -230, (mkRat 310 3), (mkRat 310 3)]
/-- Rational coefficient vector 37 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow37 : Fin 9 → ℚ := ![(mkRat 655 3), -115, -115, -115, (mkRat 655 3), -115, -115, (mkRat 655 3), -115]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 38). -/
noncomputable def coordinateRow38 : Fin 9 → ℚ := ![(mkRat 5 136), (mkRat 131 3400), (mkRat 131 3400), (mkRat 131 3400), (mkRat 131 1700), (mkRat 131 850), (mkRat 131 850), (mkRat 393 1700), (mkRat 393 1700)]
/-- Rational coefficient vector 39 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow39 : Fin 9 → ℚ := ![(mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2)]
/-- Rational coefficient vector 40 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow40 : Fin 9 → ℚ := ![(mkRat (-1048) 3), (mkRat 2152 3), (mkRat 2152 3), 184, 184, (mkRat (-1048) 3), 184, 184, (mkRat (-1048) 3)]
/-- Rational coefficient vector 41 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow41 : Fin 9 → ℚ := ![(mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-4573) 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 42). -/
noncomputable def coordinateRow42 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 43 550), (mkRat 169 1100), (mkRat 169 1100), (mkRat 51 220), (mkRat 51 220)]
/-- Rational coefficient vector 43 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow43 : Fin 9 → ℚ := ![0, (mkRat 1000 3), (mkRat 1000 3), 0, (mkRat 1000 3), (mkRat (-1000) 3), 0, (mkRat 1000 3), (mkRat (-1000) 3)]
/-- Rational coefficient vector 44 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow44 : Fin 9 → ℚ := ![(mkRat 1441 6), (mkRat (-2959) 6), (mkRat (-2959) 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6)]
/-- Rational coefficient vector 45 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow45 : Fin 9 → ℚ := ![(mkRat (-1700) 3), (mkRat 1700 3), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 46). -/
noncomputable def coordinateRow46 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 150), (mkRat 23 150), (mkRat 23 100), (mkRat 7 30)]
/-- Rational coefficient vector 47 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow47 : Fin 9 → ℚ := ![0, -300, -300, 0, -300, 300, 0, -300, 300]
/-- Rational coefficient vector 48 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow48 : Fin 9 → ℚ := ![(mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 49). -/
noncomputable def coordinateRow49 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 150), (mkRat 47 300), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 50 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow50 : Fin 9 → ℚ := ![(mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, (mkRat 524 3), (mkRat 524 3), -92, -92, -92]
/-- Rational coefficient vector 51 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow51 : Fin 9 → ℚ := ![0, -300, -300, 0, -300, 0, 300, 0, 0]
/-- Rational coefficient vector 52 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow52 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3)]
/-- Rational coefficient vector 53 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow53 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, -300, 300]
/-- Rational coefficient vector 54 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow54 : Fin 9 → ℚ := ![-269, 131, -269, -69, -69, 131, -69, -69, 131]
/-- Rational coefficient vector 55 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow55 : Fin 9 → ℚ := ![69, -31, 169, 69, -31, -31, 69, -31, -31]
/-- Rational coefficient vector 56 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow56 : Fin 9 → ℚ := ![-69, -69, -269, -69, -69, 131, -69, -69, 131]
/-- Rational coefficient vector 57 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow57 : Fin 9 → ℚ := ![131, -269, -269, -69, -69, -69, 131, -69, 131]
/-- Rational coefficient vector 58 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow58 : Fin 9 → ℚ := ![131, -269, -269, -69, -69, 131, -69, -69, 131]
/-- Rational coefficient vector 59 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow59 : Fin 9 → ℚ := ![0, -1, -1, 0, -1, 0, 1, 0, 0]
/-- Rational coefficient vector 60 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow60 : Fin 9 → ℚ := ![0, -1, -1, 0, -1, 1, 0, -1, 1]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 61). -/
noncomputable def coordinateRow61 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 41 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 320), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 62). -/
noncomputable def coordinateRow62 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 11 120), (mkRat 19 150), (mkRat 19 150), (mkRat 131 600), (mkRat 19 75)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 63). -/
noncomputable def coordinateRow63 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 93 700), (mkRat 93 700), (mkRat 297 1400), (mkRat 359 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 64). -/
noncomputable def coordinateRow64 : Fin 9 → ℚ := ![(mkRat 9 220), (mkRat 103 2200), (mkRat 103 2200), (mkRat 103 2200), (mkRat 193 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 119 550), (mkRat 283 1100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 65). -/
noncomputable def coordinateRow65 : Fin 9 → ℚ := ![(mkRat 97 2400), (mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 69 800), (mkRat 19 150), (mkRat 317 2400), (mkRat 131 600), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 66). -/
noncomputable def coordinateRow66 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 320), (mkRat 427 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 67). -/
noncomputable def coordinateRow67 : Fin 9 → ℚ := ![(mkRat 59 1500), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 1500), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 600), (mkRat 131 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 68). -/
noncomputable def coordinateRow68 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 179 4000), (mkRat 179 4000), (mkRat 69 800), (mkRat 131 1000), (mkRat 131 1000), (mkRat 869 4000), (mkRat 131 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 69). -/
noncomputable def coordinateRow69 : Fin 9 → ℚ := ![(mkRat 159 3800), (mkRat 159 3800), (mkRat 43 950), (mkRat 43 950), (mkRat 331 3800), (mkRat 49 380), (mkRat 503 3800), (mkRat 821 3800), (mkRat 993 3800)]
/-- Rational coefficient vector 70 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow70 : Fin 9 → ℚ := ![0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 71 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow71 : Fin 9 → ℚ := ![(mkRat 786 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat 786 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat 786 13), (mkRat (-414) 13)]
/-- Rational coefficient vector 72 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow72 : Fin 9 → ℚ := ![(mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 73 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow73 : Fin 9 → ℚ := ![(mkRat (-1441) 13), (mkRat 759 13), (mkRat 2959 13), (mkRat 759 13), (mkRat 759 13), (mkRat 759 13), (mkRat (-1441) 13), (mkRat (-1441) 13), (mkRat 759 13)]
/-- Rational coefficient vector 74 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow74 : Fin 9 → ℚ := ![(mkRat 1572 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-3228) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat (-828) 13)]
/-- Rational coefficient vector 75 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow75 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13)]
/-- Rational coefficient vector 76 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow76 : Fin 9 → ℚ := ![(mkRat (-3000) 13), 0, (mkRat (-3000) 13), 0, (mkRat 3000 13), 0, 0, 0, 0]
/-- Rational coefficient vector 77 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow77 : Fin 9 → ℚ := ![(mkRat 2620 13), (mkRat (-1380) 13), (mkRat 2620 13), (mkRat (-1380) 13), (mkRat (-5380) 13), (mkRat 2620 13), (mkRat (-1380) 13), (mkRat 2620 13), (mkRat (-1380) 13)]
/-- Rational coefficient vector 78 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow78 : Fin 9 → ℚ := ![(mkRat (-2489) 13), (mkRat (-2489) 13), (mkRat 1311 13), (mkRat 1311 13), (mkRat 5111 13), (mkRat (-2489) 13), (mkRat 1311 13), (mkRat (-2489) 13), (mkRat 1311 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 79). -/
noncomputable def coordinateRow79 : Fin 9 → ℚ := ![(mkRat 111 2800), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 359 2800), (mkRat 93 700), (mkRat 607 2800), (mkRat 731 2800)]
/-- Rational coefficient vector 80 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow80 : Fin 9 → ℚ := ![(mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat 1965 13), (mkRat (-1035) 13), (mkRat 1965 13), (mkRat (-1035) 13)]
/-- Rational coefficient vector 81 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow81 : Fin 9 → ℚ := ![(mkRat (-1834) 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat 3766 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 966 13)]
/-- Rational coefficient vector 82 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow82 : Fin 9 → ℚ := ![0, (mkRat (-3800) 13), (mkRat 3800 13), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 83). -/
noncomputable def coordinateRow83 : Fin 9 → ℚ := ![(mkRat 29 680), (mkRat 29 680), (mkRat 79 1700), (mkRat 79 1700), (mkRat 29 340), (mkRat 87 680), (mkRat 56 425), (mkRat 369 1700), (mkRat 883 3400)]
/-- Rational coefficient vector 84 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow84 : Fin 9 → ℚ := ![(mkRat (-828) 13), (mkRat 1572 13), (mkRat (-3228) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat (-828) 13)]
/-- Rational coefficient vector 85 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow85 : Fin 9 → ℚ := ![(mkRat 3400 13), 0, (mkRat 3400 13), 0, (mkRat (-3400) 13), 0, 0, 0, 0]
/-- Rational coefficient vector 86 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow86 : Fin 9 → ℚ := ![(mkRat (-1380) 13), (mkRat (-1380) 13), (mkRat (-1380) 13), (mkRat (-1380) 13), (mkRat (-1380) 13), (mkRat 2620 13), (mkRat (-1380) 13), (mkRat 2620 13), (mkRat (-1380) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 87). -/
noncomputable def coordinateRow87 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 11 240), (mkRat 11 240), (mkRat 19 225), (mkRat 469 3600), (mkRat 469 3600), (mkRat 131 600), (mkRat 469 1800)]
/-- Rational coefficient vector 88 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow88 : Fin 9 → ℚ := ![(mkRat 1173 13), (mkRat (-2227) 13), (mkRat 4573 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat (-2227) 13), (mkRat 1173 13), (mkRat (-2227) 13), (mkRat 1173 13)]
/-- Rational coefficient vector 89 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow89 : Fin 9 → ℚ := ![(mkRat (-4000) 13), (mkRat (-4000) 13), 0, 0, (mkRat 4000 13), 0, 0, 0, 0]
/-- Rational coefficient vector 90 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow90 : Fin 9 → ℚ := ![(mkRat 2358 13), (mkRat 2358 13), (mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat (-4842) 13), (mkRat 2358 13), (mkRat (-1242) 13), (mkRat 2358 13), (mkRat (-1242) 13)]
/-- Rational coefficient vector 91 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow91 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-2400) 13), (mkRat 2400 13), 0, 0]
/-- Rational coefficient vector 92 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow92 : Fin 9 → ℚ := ![(mkRat (-1035) 13), (mkRat 1965 13), (mkRat (-4035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat 1965 13), (mkRat (-1035) 13), (mkRat 1965 13), (mkRat (-1035) 13)]
/-- Rational coefficient vector 93 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow93 : Fin 9 → ℚ := ![(mkRat (-2620) 13), (mkRat (-6620) 13), (mkRat 5380 13), (mkRat 1380 13), (mkRat 5380 13), (mkRat (-2620) 13), (mkRat 1380 13), (mkRat (-2620) 13), (mkRat 1380 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 94). -/
noncomputable def coordinateRow94 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 13 100), (mkRat 13 100), (mkRat 11 50), (mkRat 13 50)]
/-- Rational coefficient vector 95 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow95 : Fin 9 → ℚ := ![(mkRat (-3000) 13), (mkRat (-3000) 13), 0, 0, (mkRat 3000 13), 0, 0, 0, 0]
/-- Rational coefficient vector 96 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow96 : Fin 9 → ℚ := ![131, 331, -269, -69, -269, 131, -69, 131, -69]
/-- Rational coefficient vector 97 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow97 : Fin 9 → ℚ := ![0, (mkRat (-3600) 13), (mkRat 3600 13), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 98). -/
noncomputable def coordinateRow98 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 9 100), (mkRat 13 100), (mkRat 13 100), (mkRat 43 200), (mkRat 13 50)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 99). -/
noncomputable def coordinateRow99 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 11 240), (mkRat 11 240), (mkRat 317 3600), (mkRat 469 3600), (mkRat 469 3600), (mkRat 773 3600), (mkRat 469 1800)]
/-- Rational coefficient vector 100 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow100 : Fin 9 → ℚ := ![0, (mkRat 2200 13), (mkRat 2200 13), 0, (mkRat (-2200) 13), 0, 0, 0, 0]
/-- Rational coefficient vector 101 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow101 : Fin 9 → ℚ := ![-131, 69, -131, 69, 269, -131, 69, -131, 69]
/-- Rational coefficient vector 102 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow102 : Fin 9 → ℚ := ![0, (mkRat (-3600) 13), (mkRat 3600 13), 0, 0, (mkRat 3600 13), (mkRat (-3600) 13), 0, 0]
/-- Rational coefficient vector 103 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow103 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-3800) 13), (mkRat 3800 13), 0, 0]
/-- Rational coefficient vector 104 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow104 : Fin 9 → ℚ := ![-131, -131, 69, 69, 269, 69, -131, -131, 69]
/-- Rational coefficient vector 105 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow105 : Fin 9 → ℚ := ![0, (mkRat 2800 13), (mkRat (-2800) 13), 0, 0, (mkRat (-2800) 13), (mkRat 2800 13), 0, 0]
/-- Rational coefficient vector 106 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow106 : Fin 9 → ℚ := ![(mkRat (-2358) 13), (mkRat (-2358) 13), (mkRat 1242 13), (mkRat 1242 13), (mkRat 4842 13), (mkRat 1242 13), (mkRat (-2358) 13), (mkRat (-2358) 13), (mkRat 1242 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 107). -/
noncomputable def coordinateRow107 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 151 3200), (mkRat 151 3200), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 320), (mkRat 207 800)]
/-- Rational coefficient vector 108 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow108 : Fin 9 → ℚ := ![(mkRat (-2200) 13), (mkRat 2200 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 109 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow109 : Fin 9 → ℚ := ![(mkRat 1104 13), (mkRat (-2096) 13), (mkRat 4304 13), (mkRat 1104 13), (mkRat 1104 13), (mkRat 1104 13), (mkRat (-2096) 13), (mkRat (-2096) 13), (mkRat 1104 13)]
/-- Rational coefficient vector 110 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow110 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-3400) 13), (mkRat 3400 13), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 111). -/
noncomputable def coordinateRow111 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 207 1600), (mkRat 11 80), (mkRat 69 320), (mkRat 207 800)]
/-- Rational coefficient vector 112 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow112 : Fin 9 → ℚ := ![0, (mkRat 1400 13), (mkRat 1400 13), 0, 0, (mkRat 1400 13), 0, (mkRat (-1400) 13), 0]
/-- Rational coefficient vector 113 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow113 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat (-2152) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 114 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow114 : Fin 9 → ℚ := ![0, (mkRat 2400 13), (mkRat 2400 13), 0, (mkRat (-2400) 13), 0, 0, 0, 0]
/-- Rational coefficient vector 115 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow115 : Fin 9 → ℚ := ![(mkRat (-2400) 13), (mkRat 2400 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 116 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow116 : Fin 9 → ℚ := ![(mkRat (-1572) 13), (mkRat 828 13), (mkRat 3228 13), (mkRat 828 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat 828 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 117). -/
noncomputable def coordinateRow117 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 225), (mkRat 241 1800), (mkRat 241 1800), (mkRat 131 600), (mkRat 469 1800)]
/-- Rational coefficient vector 118 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow118 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0]
/-- Rational coefficient vector 119 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow119 : Fin 9 → ℚ := ![(mkRat (-3000) 13), (mkRat 3000 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 120 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow120 : Fin 9 → ℚ := ![0, (mkRat (-8000) 13), 0, 0, (mkRat 4000 13), 0, 0, 0, 0]
/-- Rational coefficient vector 121 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow121 : Fin 9 → ℚ := ![(mkRat 1179 13), (mkRat (-621) 13), (mkRat (-2421) 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat (-621) 13)]
/-- Rational coefficient vector 122 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow122 : Fin 9 → ℚ := ![0, (mkRat 3600 13), (mkRat 3600 13), 0, (mkRat (-3600) 13), 0, 0, 0, 0]
/-- Rational coefficient vector 123 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow123 : Fin 9 → ℚ := ![0, 400, 0, 0, -200, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 124). -/
noncomputable def coordinateRow124 : Fin 9 → ℚ := ![(mkRat 131 3000), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 3000), (mkRat 83 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 600), (mkRat 131 500)]
/-- Rational coefficient vector 125 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow125 : Fin 9 → ℚ := ![(mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13)]
/-- Rational coefficient vector 126 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow126 : Fin 9 → ℚ := ![(mkRat (-621) 13), (mkRat (-2421) 13), (mkRat (-2421) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat (-621) 13)]
/-- Rational coefficient vector 127 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow127 : Fin 9 → ℚ := ![-200, 200, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 128 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow128 : Fin 9 → ℚ := ![(mkRat 3000 13), (mkRat 3000 13), 0, 0, (mkRat (-3000) 13), 0, 0, 0, 0]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow129 : Fin 9 → ℚ := ![(mkRat (-552) 13), (mkRat (-2152) 13), (mkRat (-2152) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 130 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow130 : Fin 9 → ℚ := ![(mkRat 4573 13), (mkRat 1173 13), (mkRat 4573 13), (mkRat 1173 13), (mkRat (-2227) 13), (mkRat (-2227) 13), (mkRat 1173 13), (mkRat (-2227) 13), (mkRat 1173 13)]
/-- Rational coefficient vector 131 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow131 : Fin 9 → ℚ := ![(mkRat (-4842) 13), (mkRat (-4842) 13), (mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat 2358 13), (mkRat 2358 13), (mkRat (-1242) 13), (mkRat 2358 13), (mkRat (-1242) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 132). -/
noncomputable def coordinateRow132 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 47 560), (mkRat 359 2800), (mkRat 93 700), (mkRat 607 2800), (mkRat 731 2800)]
/-- Rational coefficient vector 133 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow133 : Fin 9 → ℚ := ![0, (mkRat (-3400) 13), (mkRat 3400 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 134 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow134 : Fin 9 → ℚ := ![(mkRat 3766 13), (mkRat 3766 13), (mkRat 966 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 966 13)]
/-- Rational coefficient vector 135 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow135 : Fin 9 → ℚ := ![(mkRat 828 13), (mkRat 3228 13), (mkRat 3228 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat (-1572) 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat 828 13)]
/-- Rational coefficient vector 136 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow136 : Fin 9 → ℚ := ![-269, -69, -269, -69, 131, 131, -69, 131, -69]
/-- Rational coefficient vector 137 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow137 : Fin 9 → ℚ := ![(mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 138 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow138 : Fin 9 → ℚ := ![(mkRat 759 13), (mkRat 2959 13), (mkRat 2959 13), (mkRat 759 13), (mkRat (-1441) 13), (mkRat 759 13), (mkRat (-1441) 13), (mkRat (-1441) 13), (mkRat 759 13)]
/-- Rational coefficient vector 139 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow139 : Fin 9 → ℚ := ![(mkRat (-3228) 13), (mkRat (-828) 13), (mkRat (-3228) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat (-828) 13)]
/-- Rational coefficient vector 140 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow140 : Fin 9 → ℚ := ![(mkRat 4304 13), (mkRat 1104 13), (mkRat 4304 13), (mkRat 1104 13), (mkRat (-2096) 13), (mkRat 1104 13), (mkRat (-2096) 13), (mkRat (-2096) 13), (mkRat 1104 13)]
/-- Rational coefficient vector 141 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow141 : Fin 9 → ℚ := ![269, 269, 69, 69, -131, 69, -131, -131, 69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 142). -/
noncomputable def coordinateRow142 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 173 1400), (mkRat 93 700), (mkRat 31 140), (mkRat 359 1400)]
/-- Rational coefficient vector 143 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow143 : Fin 9 → ℚ := ![(mkRat 786 13), (mkRat 786 13), (mkRat 786 13), (mkRat (-414) 13), (mkRat 786 13), (mkRat 786 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13)]
/-- Rational coefficient vector 144 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow144 : Fin 9 → ℚ := ![0, (mkRat (-1400) 13), (mkRat (-1400) 13), 0, 0, (mkRat (-1400) 13), 0, (mkRat 1400 13), 0]
/-- Rational coefficient vector 145 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow145 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 146 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow146 : Fin 9 → ℚ := ![0, (mkRat 1600 13), (mkRat 1600 13), 0, 0, 0, (mkRat 1600 13), (mkRat (-1600) 13), 0]
/-- Rational coefficient vector 147 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow147 : Fin 9 → ℚ := ![(mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 148). -/
noncomputable def coordinateRow148 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 83 2000), (mkRat 83 2000), (mkRat 179 2000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 441 2000), (mkRat 131 500)]
/-- Rational coefficient vector 149 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow149 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1400) 13), (mkRat (-1400) 13), 0, (mkRat 1400 13), 0]
/-- Rational coefficient vector 150 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow150 : Fin 9 → ℚ := ![0, (mkRat (-2000) 13), (mkRat (-2000) 13), 0, (mkRat 2000 13), 0, 0, 0, 0]
/-- Rational coefficient vector 151 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow151 : Fin 9 → ℚ := ![(mkRat (-1035) 13), (mkRat 1965 13), (mkRat 1965 13), (mkRat (-1035) 13), (mkRat (-4035) 13), (mkRat 1965 13), (mkRat (-1035) 13), (mkRat 1965 13), (mkRat (-1035) 13)]
/-- Rational coefficient vector 152 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow152 : Fin 9 → ℚ := ![0, (mkRat (-4000) 13), (mkRat 4000 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 153 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow153 : Fin 9 → ℚ := ![(mkRat 1179 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat (-2421) 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat (-621) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 154). -/
noncomputable def coordinateRow154 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 11 120), (mkRat 19 150), (mkRat 241 1800), (mkRat 131 600), (mkRat 469 1800)]
/-- Rational coefficient vector 155 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow155 : Fin 9 → ℚ := ![(mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-690) 13)]
/-- Rational coefficient vector 156 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow156 : Fin 9 → ℚ := ![(mkRat 621 13), (mkRat (-1179) 13), (mkRat (-1179) 13), (mkRat 621 13), (mkRat 2421 13), (mkRat (-1179) 13), (mkRat 621 13), (mkRat (-1179) 13), (mkRat 621 13)]
/-- Rational coefficient vector 157 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow157 : Fin 9 → ℚ := ![(mkRat (-2800) 13), (mkRat 2800 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 158 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow158 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1400) 13), (mkRat 1400 13), 0, 0]
/-- Rational coefficient vector 159 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow159 : Fin 9 → ℚ := ![0, (mkRat (-2000) 13), (mkRat (-2000) 13), 0, 0, 0, (mkRat (-2000) 13), (mkRat 2000 13), 0]
/-- Rational coefficient vector 160 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow160 : Fin 9 → ℚ := ![(mkRat 1179 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat (-621) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 161). -/
noncomputable def coordinateRow161 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 179 800), (mkRat 207 800)]
/-- Rational coefficient vector 162 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow162 : Fin 9 → ℚ := ![(mkRat 786 13), (mkRat 786 13), (mkRat 786 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat 786 13), (mkRat (-414) 13)]
/-- Rational coefficient vector 163 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow163 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat 1400 13), (mkRat 1400 13), 0, (mkRat (-1400) 13), 0]
/-- Rational coefficient vector 164 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow164 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-2152) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 165). -/
noncomputable def coordinateRow165 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 151 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 320), (mkRat 207 800)]
/-- Rational coefficient vector 166 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow166 : Fin 9 → ℚ := ![(mkRat 552 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat 552 13), (mkRat 2152 13), (mkRat (-1048) 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat 552 13)]
/-- Rational coefficient vector 167 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow167 : Fin 9 → ℚ := ![0, -1, -1, 0, 1, 0, 0, 0, 0]
/-- Rational coefficient vector 168 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow168 : Fin 9 → ℚ := ![131, -69, -269, -69, -69, -69, 131, 131, -69]
/-- Rational coefficient vector 169 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow169 : Fin 9 → ℚ := ![0, -1, -1, 0, 0, -1, 0, 1, 0]
/-- Rational coefficient vector 170 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow170 : Fin 9 → ℚ := ![0, 0, 0, 0, 1, 1, 0, -1, 0]
/-- Rational coefficient vector 171 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow171 : Fin 9 → ℚ := ![69, -131, 269, 69, 69, 69, -131, -131, 69]
/-- Rational coefficient vector 172 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow172 : Fin 9 → ℚ := ![69, -131, -131, 69, 269, -131, 69, -131, 69]
/-- Rational coefficient vector 173 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow173 : Fin 9 → ℚ := ![1, 1, 0, 0, -1, 0, 0, 0, 0]
/-- Rational coefficient vector 174 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow174 : Fin 9 → ℚ := ![-69, 131, -269, -69, -69, 131, -69, 131, -69]
/-- Rational coefficient vector 175 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow175 : Fin 9 → ℚ := ![131, -69, -269, -69, -69, 131, -69, 131, -69]
/-- Rational coefficient vector 176 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow176 : Fin 9 → ℚ := ![0, 2, 0, 0, -1, 0, 0, 0, 0]
/-- Rational coefficient vector 177 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow177 : Fin 9 → ℚ := ![269, 269, 69, 69, -131, -131, 69, -131, 69]
/-- Rational coefficient vector 178 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow178 : Fin 9 → ℚ := ![69, 269, 269, 69, -131, -131, 69, -131, 69]
/-- Rational coefficient vector 179 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow179 : Fin 9 → ℚ := ![269, 69, 269, 69, -131, 69, -131, -131, 69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 180). -/
noncomputable def coordinateRow180 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 200), (mkRat 47 300), (mkRat 23 100), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 181). -/
noncomputable def coordinateRow181 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 1 25), (mkRat 1 25), (mkRat 1 25), (mkRat 23 200), (mkRat 23 200), (mkRat 31 200), (mkRat 23 100), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 182). -/
noncomputable def coordinateRow182 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 159 1400), (mkRat 159 1400), (mkRat 107 700), (mkRat 81 350), (mkRat 81 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 183). -/
noncomputable def coordinateRow183 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 51 440), (mkRat 51 440), (mkRat 169 1100), (mkRat 51 220), (mkRat 51 220)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 184). -/
noncomputable def coordinateRow184 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 1 24), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 100), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 185). -/
noncomputable def coordinateRow185 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 1 25), (mkRat 1 25), (mkRat 23 200), (mkRat 23 200), (mkRat 31 200), (mkRat 23 100), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 186). -/
noncomputable def coordinateRow186 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 100), (mkRat 7 30)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 187). -/
noncomputable def coordinateRow187 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 93 800), (mkRat 93 800), (mkRat 121 800), (mkRat 183 800), (mkRat 93 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 188). -/
noncomputable def coordinateRow188 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 71 600), (mkRat 23 150), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 189 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow189 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 190 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow190 : Fin 9 → ℚ := ![(mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2)]
/-- Rational coefficient vector 191 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow191 : Fin 9 → ℚ := ![0, -400, 400, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 192 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow192 : Fin 9 → ℚ := ![0, 0, 0, 0, -300, 300, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 193). -/
noncomputable def coordinateRow193 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 117 1000), (mkRat 117 1000), (mkRat 19 125), (mkRat 231 1000), (mkRat 231 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 194). -/
noncomputable def coordinateRow194 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 1 25), (mkRat 1 25), (mkRat 23 200), (mkRat 23 200), (mkRat 3 20), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 195 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow195 : Fin 9 → ℚ := ![-115, -115, -115, -115, (mkRat 655 3), -115, -115, (mkRat 655 3), -115]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 196). -/
noncomputable def coordinateRow196 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 31 200), (mkRat 193 1000), (mkRat 193 1000), (mkRat 269 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 197). -/
noncomputable def coordinateRow197 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 107 700), (mkRat 269 1400), (mkRat 269 1400), (mkRat 379 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 198). -/
noncomputable def coordinateRow198 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 121 800), (mkRat 31 160), (mkRat 31 160), (mkRat 107 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 199). -/
noncomputable def coordinateRow199 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 150), (mkRat 23 120), (mkRat 39 200), (mkRat 161 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 200). -/
noncomputable def coordinateRow200 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 41 1000), (mkRat 19 125), (mkRat 193 1000), (mkRat 193 1000), (mkRat 269 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 201). -/
noncomputable def coordinateRow201 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 3 80), (mkRat 1 25), (mkRat 1 25), (mkRat 61 400), (mkRat 77 400), (mkRat 77 400), (mkRat 27 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 202). -/
noncomputable def coordinateRow202 : Fin 9 → ℚ := ![(mkRat 13 350), (mkRat 13 350), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 107 700), (mkRat 269 1400), (mkRat 269 1400), (mkRat 379 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 203). -/
noncomputable def coordinateRow203 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 97 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 2 13), (mkRat 497 2600), (mkRat 497 2600), (mkRat 703 2600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 204). -/
noncomputable def coordinateRow204 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 200), (mkRat 19 100), (mkRat 19 100), (mkRat 217 800)]
/-- Rational coefficient vector 205 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow205 : Fin 9 → ℚ := ![-115, -115, -115, -115, -115, (mkRat 655 3), (mkRat 655 3), -115, -115]
/-- Rational coefficient vector 206 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow206 : Fin 9 → ℚ := ![(mkRat (-700) 3), (mkRat 700 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 207 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow207 : Fin 9 → ℚ := ![(mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, (mkRat 524 3), -92, -92]
/-- Rational coefficient vector 208 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow208 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, -300, 300, 0]
/-- Rational coefficient vector 209 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow209 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0, 0]
/-- Rational coefficient vector 210 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow210 : Fin 9 → ℚ := ![0, 0, -400, 400, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 211 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow211 : Fin 9 → ℚ := ![(mkRat 524 3), (mkRat 524 3), -92, -92, -92, -92, -92, -92, (mkRat 524 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 212). -/
noncomputable def coordinateRow212 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 89 2200), (mkRat 89 2200), (mkRat 169 1100), (mkRat 421 2200), (mkRat 421 2200), (mkRat 593 2200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 213). -/
noncomputable def coordinateRow213 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 1 24), (mkRat 23 150), (mkRat 23 120), (mkRat 23 120), (mkRat 161 600)]
/-- Rational coefficient vector 214 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow214 : Fin 9 → ℚ := ![0, 0, (mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 215). -/
noncomputable def coordinateRow215 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 200), (mkRat 19 100), (mkRat 31 160), (mkRat 107 400)]
/-- Rational coefficient vector 216 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow216 : Fin 9 → ℚ := ![0, 0, 0, -300, 300, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 217). -/
noncomputable def coordinateRow217 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 107 700), (mkRat 269 1400), (mkRat 269 1400), (mkRat 373 1400)]
/-- Rational coefficient vector 218 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow218 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 219). -/
noncomputable def coordinateRow219 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 69 400), (mkRat 31 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 220). -/
noncomputable def coordinateRow220 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 173 1400), (mkRat 31 175), (mkRat 31 175), (mkRat 421 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 221). -/
noncomputable def coordinateRow221 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 289 1600), (mkRat 483 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 222). -/
noncomputable def coordinateRow222 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 89 1800), (mkRat 19 150), (mkRat 317 1800), (mkRat 317 1800), (mkRat 109 360)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 223). -/
noncomputable def coordinateRow223 : Fin 9 → ℚ := ![(mkRat 9 220), (mkRat 9 220), (mkRat 9 220), (mkRat 103 2200), (mkRat 103 2200), (mkRat 283 2200), (mkRat 193 1100), (mkRat 193 1100), (mkRat 669 2200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 224). -/
noncomputable def coordinateRow224 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 13 100), (mkRat 7 40), (mkRat 7 40), (mkRat 61 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 225). -/
noncomputable def coordinateRow225 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 241 1800), (mkRat 317 1800), (mkRat 317 1800), (mkRat 109 360)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 226). -/
noncomputable def coordinateRow226 : Fin 9 → ℚ := ![(mkRat 111 2800), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 93 700), (mkRat 69 400), (mkRat 69 400), (mkRat 171 560)]
/-- Rational coefficient vector 227 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow227 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13)]
/-- Rational coefficient vector 228 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow228 : Fin 9 → ℚ := ![(mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 229 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow229 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0]
/-- Rational coefficient vector 230 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow230 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1800) 13), (mkRat 1800 13), 0, 0, 0, 0]
/-- Rational coefficient vector 231 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow231 : Fin 9 → ℚ := ![0, 0, (mkRat (-2200) 13), (mkRat 2200 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 232 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow232 : Fin 9 → ℚ := ![0, -200, 200, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 233). -/
noncomputable def coordinateRow233 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 11 80), (mkRat 69 400), (mkRat 69 400), (mkRat 483 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 234). -/
noncomputable def coordinateRow234 : Fin 9 → ℚ := ![(mkRat 97 2400), (mkRat 97 2400), (mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 317 2400), (mkRat 69 400), (mkRat 69 400), (mkRat 731 2400)]
/-- Rational coefficient vector 235 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow235 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 236). -/
noncomputable def coordinateRow236 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 83 2000), (mkRat 6 125), (mkRat 6 125), (mkRat 131 1000), (mkRat 69 400), (mkRat 69 400), (mkRat 607 2000)]
/-- Rational coefficient vector 237 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow237 : Fin 9 → ℚ := ![0, (mkRat (-2400) 13), (mkRat 2400 13), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 238). -/
noncomputable def coordinateRow238 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 41 800), (mkRat 207 1600), (mkRat 69 400), (mkRat 69 400), (mkRat 483 1600)]
/-- Rational coefficient vector 239 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow239 : Fin 9 → ℚ := ![0, 0, (mkRat (-2000) 13), (mkRat 2000 13), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 15 (vector 240). -/
noncomputable def coordinateRow240 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 93 700), (mkRat 47 280), (mkRat 31 175), (mkRat 421 1400)]
/-- Rational coefficient vector 241 for linear forms on the atom exponents in the 9-atom cover, part 15. -/
noncomputable def coordinateRow241 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0, 0]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex0 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow15, ![(mkRat 1883 3), (mkRat (-917) 3), (mkRat 1883 3), 161, 161, (mkRat (-217) 3), (mkRat (-217) 3), 161, (mkRat (-917) 3)], coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex1 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, ![230, 230, (mkRat 2690 3), 230, 230, (mkRat (-310) 3), (mkRat (-310) 3), 230, (mkRat (-1310) 3)], ![(mkRat (-2959) 3), (mkRat 1441 3), (mkRat (-2959) 3), -253, -253, (mkRat 341 3), (mkRat 341 3), -253, (mkRat 1441 3)], coordinateRow18], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex2 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow19, coordinateRow20],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow21, ![230, 230, (mkRat 2690 3), 230, 230, (mkRat (-1310) 3), 230, 230, (mkRat (-1310) 3)], ![(mkRat (-1345) 2), (mkRat 655 2), (mkRat (-1345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 1655 2), (mkRat (-1345) 2), (mkRat (-345) 2), (mkRat 655 2)], coordinateRow22], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex3 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow17, coordinateRow20],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow21, ![(mkRat (-655) 3), (mkRat 1345 3), (mkRat 1345 3), 115, 115, 115, (mkRat (-655) 3), 115, (mkRat (-655) 3)], ![(mkRat 2959 6), (mkRat (-1441) 6), (mkRat 2959 6), (mkRat 253 2), (mkRat 253 2), (mkRat (-3641) 6), (mkRat 2959 6), (mkRat 253 2), (mkRat (-1441) 6)], coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex4 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow24, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow25, ![-230, -230, (mkRat (-2690) 3), -230, -230, (mkRat 310 3), (mkRat 310 3), -230, (mkRat 1310 3)], coordinateRow26, coordinateRow18], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex5 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow24, coordinateRow17, coordinateRow20],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow25, coordinateRow27, coordinateRow28, coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex6 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow7, ![(mkRat 23 600), (mkRat 23 600), (mkRat 1 25), (mkRat 1 25), (mkRat 23 300), (mkRat 23 150), (mkRat 23 150), (mkRat 23 100), (mkRat 23 100)], coordinateRow29],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow30, coordinateRow15, ![(mkRat 917 3), -161, -161, -161, (mkRat 917 3), -161, -161, (mkRat 917 3), -161], ![414, -186, 1014, 414, -186, 414, -186, -186, -186], ![0, 0, 0, 0, 0, (mkRat (-1900) 3), (mkRat 1900 3), 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex7 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow7, coordinateRow8, coordinateRow29],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow30, coordinateRow15, ![(mkRat 1400 3), (mkRat (-700) 3), (mkRat 700 3), 0, (mkRat 700 3), 0, (mkRat (-700) 3), (mkRat 700 3), (mkRat (-700) 3)], ![-184, (mkRat 248 3), (mkRat (-1352) 3), -184, (mkRat 248 3), -184, (mkRat 248 3), (mkRat 248 3), (mkRat 248 3)], coordinateRow31], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex8 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow17, coordinateRow8, coordinateRow29],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow30, ![0, (mkRat 1000 3), (mkRat 1000 3), 0, (mkRat 1000 3), 0, (mkRat (-1000) 3), (mkRat 1000 3), (mkRat (-1000) 3)], ![(mkRat (-2200) 3), (mkRat 1100 3), (mkRat (-1100) 3), 0, (mkRat (-1100) 3), 0, (mkRat 1100 3), (mkRat (-1100) 3), (mkRat 1100 3)], coordinateRow32, coordinateRow31], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex9 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow33, coordinateRow4, coordinateRow24, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow34, coordinateRow35, coordinateRow13, coordinateRow36, coordinateRow26, coordinateRow18], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex10 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow33, coordinateRow4, coordinateRow24, coordinateRow17, coordinateRow20],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow34, coordinateRow35, coordinateRow13, coordinateRow37, coordinateRow28, coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex11 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow33, coordinateRow4, coordinateRow17, coordinateRow8, coordinateRow29],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow34, coordinateRow35, coordinateRow30, coordinateRow26, coordinateRow32, coordinateRow31], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex12 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow33, coordinateRow4, coordinateRow24, coordinateRow20, coordinateRow38],
       ![coordinateRow9, coordinateRow10, coordinateRow39, coordinateRow34, coordinateRow35, coordinateRow13, coordinateRow37, coordinateRow40, coordinateRow41], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex13 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow33, coordinateRow4, coordinateRow24, coordinateRow42, coordinateRow38],
       ![coordinateRow9, coordinateRow10, coordinateRow39, coordinateRow34, coordinateRow35, coordinateRow13, coordinateRow43, coordinateRow44, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex14 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow33, coordinateRow4, coordinateRow46, coordinateRow42, coordinateRow38],
       ![coordinateRow9, coordinateRow10, coordinateRow39, coordinateRow34, coordinateRow16, coordinateRow13, coordinateRow47, coordinateRow48, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex15 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow24, coordinateRow20, coordinateRow38],
       ![coordinateRow9, coordinateRow10, coordinateRow39, coordinateRow12, coordinateRow13, coordinateRow25, coordinateRow27, coordinateRow40, coordinateRow41], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex16 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow24, coordinateRow42, coordinateRow38],
       ![coordinateRow9, coordinateRow10, coordinateRow39, coordinateRow12, coordinateRow13, coordinateRow25, ![0, 0, 0, 0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0], coordinateRow44, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex17 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow20, coordinateRow38],
       ![coordinateRow9, coordinateRow10, coordinateRow39, coordinateRow12, coordinateRow13, coordinateRow21, ![(mkRat (-655) 2), (mkRat 1345 2), (mkRat 1345 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat (-655) 2)], coordinateRow22, coordinateRow41], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex18 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow49, coordinateRow1, coordinateRow2, coordinateRow33, coordinateRow4, coordinateRow24, coordinateRow17, coordinateRow8],
       ![coordinateRow50, coordinateRow51, coordinateRow10, coordinateRow11, coordinateRow52, coordinateRow13, coordinateRow36, coordinateRow26, coordinateRow18], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex19 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow49, coordinateRow1, coordinateRow2, coordinateRow33, coordinateRow4, coordinateRow24, coordinateRow17, coordinateRow20],
       ![coordinateRow50, coordinateRow51, coordinateRow10, coordinateRow11, coordinateRow52, coordinateRow13, coordinateRow37, coordinateRow28, coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex20 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow49, coordinateRow1, coordinateRow2, coordinateRow33, coordinateRow4, coordinateRow17, coordinateRow8, coordinateRow29],
       ![coordinateRow50, coordinateRow51, coordinateRow10, coordinateRow11, coordinateRow52, coordinateRow30, coordinateRow26, coordinateRow32, coordinateRow31], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex21 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow49, coordinateRow1, coordinateRow2, coordinateRow33, coordinateRow4, coordinateRow24, coordinateRow20, coordinateRow38],
       ![coordinateRow50, coordinateRow51, coordinateRow10, coordinateRow39, coordinateRow52, coordinateRow13, coordinateRow37, coordinateRow40, coordinateRow41], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex22 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow49, coordinateRow1, coordinateRow2, coordinateRow33, coordinateRow4, coordinateRow24, coordinateRow42, coordinateRow38],
       ![coordinateRow50, coordinateRow51, coordinateRow10, coordinateRow39, coordinateRow52, coordinateRow13, coordinateRow43, coordinateRow44, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex23 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow49, coordinateRow1, coordinateRow2, coordinateRow33, coordinateRow4, coordinateRow46, coordinateRow42, coordinateRow38],
       ![coordinateRow50, coordinateRow51, coordinateRow10, coordinateRow39, ![0, (mkRat 800 3), (mkRat 800 3), 0, (mkRat 800 3), (mkRat (-800) 3), 0, 0, 0], coordinateRow13, coordinateRow47, coordinateRow48, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex24 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow49, coordinateRow1, coordinateRow2, ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 31 200), (mkRat 31 200), (mkRat 231 1000), (mkRat 231 1000)], coordinateRow4, coordinateRow46, coordinateRow42, coordinateRow38],
       ![coordinateRow50, ![0, 0, 0, 0, 0, -300, 300, 0, 0], coordinateRow10, coordinateRow39, ![0, (mkRat (-1000) 3), (mkRat (-1000) 3), 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0], coordinateRow13, coordinateRow53, coordinateRow48, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex25 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69],
       ![coordinateRow70, coordinateRow71, coordinateRow72, coordinateRow73, coordinateRow74, coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow78], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex26 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow79, coordinateRow69],
       ![coordinateRow70, coordinateRow71, coordinateRow72, coordinateRow73, coordinateRow74, coordinateRow75, coordinateRow80, coordinateRow81, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex27 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow65, coordinateRow83, coordinateRow66, coordinateRow68, coordinateRow69],
       ![coordinateRow70, coordinateRow71, coordinateRow72, coordinateRow73, coordinateRow84, coordinateRow85, coordinateRow75, coordinateRow86, coordinateRow78], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex28 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow65, coordinateRow83, coordinateRow66, coordinateRow68, coordinateRow87],
       ![coordinateRow70, coordinateRow71, coordinateRow72, coordinateRow73, coordinateRow84, coordinateRow88, coordinateRow75, coordinateRow89, coordinateRow90], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex29 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow87],
       ![coordinateRow70, coordinateRow71, coordinateRow72, coordinateRow73, coordinateRow91, coordinateRow75, coordinateRow92, coordinateRow93, coordinateRow90], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex30 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow94, coordinateRow87],
       ![coordinateRow70, coordinateRow71, coordinateRow72, coordinateRow73, coordinateRow91, coordinateRow75, coordinateRow95, coordinateRow96, coordinateRow97], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex31 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow66, coordinateRow67, coordinateRow98, coordinateRow99, coordinateRow69],
       ![coordinateRow70, coordinateRow71, coordinateRow72, coordinateRow100, coordinateRow75, coordinateRow80, coordinateRow101, coordinateRow102, coordinateRow103], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex32 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow66, coordinateRow67, coordinateRow98, coordinateRow79, coordinateRow69],
       ![coordinateRow70, coordinateRow71, coordinateRow72, coordinateRow100, coordinateRow75, coordinateRow80, coordinateRow104, coordinateRow105, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex33 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow99, coordinateRow69],
       ![coordinateRow70, coordinateRow71, coordinateRow72, coordinateRow100, coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow106, coordinateRow103], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex34 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow107, coordinateRow83, coordinateRow66, coordinateRow68, coordinateRow69],
       ![coordinateRow70, coordinateRow71, coordinateRow72, coordinateRow108, coordinateRow109, ![(mkRat 2227 13), (mkRat 2227 13), (mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat (-4573) 13), (mkRat (-1173) 13), (mkRat 2227 13), (mkRat 2227 13), (mkRat (-1173) 13)], coordinateRow75, coordinateRow86, coordinateRow78], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex35 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow107, coordinateRow83, coordinateRow66, coordinateRow68, coordinateRow87],
       ![coordinateRow70, coordinateRow71, coordinateRow72, coordinateRow108, coordinateRow109, coordinateRow110, coordinateRow75, coordinateRow89, coordinateRow90], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex36 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow107, coordinateRow66, coordinateRow68, coordinateRow99, coordinateRow69],
       ![coordinateRow70, coordinateRow71, coordinateRow72, coordinateRow108, ![(mkRat 3200 13), 0, (mkRat 3200 13), 0, (mkRat (-3200) 13), 0, 0, 0, 0], coordinateRow75, coordinateRow86, coordinateRow106, coordinateRow103], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex37 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow111, coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69],
       ![coordinateRow70, coordinateRow71, coordinateRow112, coordinateRow113, coordinateRow114, coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow78], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex38 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow111, coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow79, coordinateRow69],
       ![coordinateRow70, coordinateRow71, coordinateRow112, coordinateRow113, coordinateRow114, coordinateRow75, coordinateRow80, coordinateRow81, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex39 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow111, coordinateRow65, coordinateRow83, coordinateRow66, coordinateRow68, coordinateRow69],
       ![coordinateRow70, coordinateRow71, coordinateRow112, coordinateRow113, coordinateRow115, coordinateRow85, coordinateRow75, coordinateRow86, coordinateRow78], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex40 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow111, coordinateRow65, coordinateRow83, coordinateRow66, coordinateRow68, coordinateRow87],
       ![coordinateRow70, coordinateRow71, coordinateRow112, coordinateRow113, coordinateRow115, coordinateRow88, coordinateRow75, coordinateRow89, coordinateRow90], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex41 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow111, coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow87],
       ![coordinateRow70, coordinateRow71, coordinateRow112, coordinateRow113, coordinateRow116, coordinateRow75, coordinateRow92, coordinateRow93, coordinateRow90], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex42 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow111, coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow94, coordinateRow87],
       ![coordinateRow70, coordinateRow71, coordinateRow112, coordinateRow113, coordinateRow116, coordinateRow75, coordinateRow95, coordinateRow96, coordinateRow97], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex43 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow111, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow117, coordinateRow87],
       ![coordinateRow70, coordinateRow71, coordinateRow112, coordinateRow118, coordinateRow75, coordinateRow119, coordinateRow120, coordinateRow121, coordinateRow122], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex44 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow111, coordinateRow66, coordinateRow67, coordinateRow117, coordinateRow94, coordinateRow87],
       ![coordinateRow70, coordinateRow71, coordinateRow112, coordinateRow118, coordinateRow75, coordinateRow95, coordinateRow121, coordinateRow123, coordinateRow97], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex45 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow111, coordinateRow66, coordinateRow117, coordinateRow94, coordinateRow87, coordinateRow124],
       ![coordinateRow70, coordinateRow71, coordinateRow112, coordinateRow118, coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow97, coordinateRow128], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex46 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow111, coordinateRow65, coordinateRow83, coordinateRow66, coordinateRow87, coordinateRow124],
       ![coordinateRow70, coordinateRow71, coordinateRow112, coordinateRow129, coordinateRow115, coordinateRow130, coordinateRow125, coordinateRow131, coordinateRow128], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 9-atom cover, part 15. -/
noncomputable def quadratureSimplex47 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow111, coordinateRow65, coordinateRow83, coordinateRow66, coordinateRow132, coordinateRow124],
       ![coordinateRow70, coordinateRow71, coordinateRow112, coordinateRow129, coordinateRow115, coordinateRow133, coordinateRow125, coordinateRow134, coordinateRow80], 0, []⟩

end LeanGoldbach.CubeRootNinePolytopePart15
