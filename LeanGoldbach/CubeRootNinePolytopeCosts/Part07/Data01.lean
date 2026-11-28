/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootNinePolytopePart07

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 0). -/
noncomputable def coordinateRow0 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 120), (mkRat 31 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 1). -/
noncomputable def coordinateRow1 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 11 140), (mkRat 159 1400), (mkRat 159 1400), (mkRat 269 1400), (mkRat 107 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 2). -/
noncomputable def coordinateRow2 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 71 600), (mkRat 23 120), (mkRat 23 75)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 3). -/
noncomputable def coordinateRow3 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 9 80), (mkRat 93 800), (mkRat 31 160), (mkRat 49 160)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 4). -/
noncomputable def coordinateRow4 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 1 24), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 120), (mkRat 23 75)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 5). -/
noncomputable def coordinateRow5 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 59 800), (mkRat 31 400), (mkRat 93 800), (mkRat 93 800), (mkRat 31 160), (mkRat 49 160)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 6). -/
noncomputable def coordinateRow6 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 79 1000), (mkRat 57 500), (mkRat 117 1000), (mkRat 193 1000), (mkRat 307 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 7). -/
noncomputable def coordinateRow7 : Fin 9 → ℚ := ![(mkRat 13 350), (mkRat 11 280), (mkRat 11 280), (mkRat 107 1400), (mkRat 107 1400), (mkRat 81 700), (mkRat 81 700), (mkRat 269 1400), (mkRat 431 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 8). -/
noncomputable def coordinateRow8 : Fin 9 → ℚ := ![(mkRat 53 1400), (mkRat 11 280), (mkRat 11 280), (mkRat 53 700), (mkRat 27 350), (mkRat 23 200), (mkRat 163 1400), (mkRat 269 1400), (mkRat 43 140)]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow9 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow10 : Fin 9 → ℚ := ![(mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2)]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow11 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow12 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-800) 3), (mkRat (-800) 3), 0, (mkRat 800 3), 0]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow13 : Fin 9 → ℚ := ![0, -300, 300, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow14 : Fin 9 → ℚ := ![(mkRat 524 3), -92, -92, -92, -92, (mkRat 524 3), -92, (mkRat 524 3), -92]
/-- Rational coefficient vector 15 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow15 : Fin 9 → ℚ := ![(mkRat (-1000) 3), (mkRat (-1000) 3), 0, 0, (mkRat 1000 3), 0, 0, 0, 0]
/-- Rational coefficient vector 16 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow16 : Fin 9 → ℚ := ![(mkRat (-1883) 3), -161, -161, (mkRat 917 3), -161, (mkRat 917 3), -161, (mkRat 917 3), -161]
/-- Rational coefficient vector 17 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow17 : Fin 9 → ℚ := ![(mkRat 483 2), (mkRat 1883 2), (mkRat 483 2), (mkRat (-917) 2), (mkRat 483 2), (mkRat (-917) 2), (mkRat 483 2), (mkRat (-917) 2), (mkRat 483 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 18). -/
noncomputable def coordinateRow18 : Fin 9 → ℚ := ![(mkRat 5 136), (mkRat 131 3400), (mkRat 131 3400), (mkRat 131 1700), (mkRat 131 1700), (mkRat 393 3400), (mkRat 393 3400), (mkRat 131 680), (mkRat 131 425)]
/-- Rational coefficient vector 19 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow19 : Fin 9 → ℚ := ![(mkRat (-655) 3), 115, 115, (mkRat (-655) 3), (mkRat 1345 3), (mkRat (-655) 3), 115, (mkRat (-655) 3), 115]
/-- Rational coefficient vector 20 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow20 : Fin 9 → ℚ := ![(mkRat (-917) 3), (mkRat 3283 3), 161, (mkRat (-917) 3), 161, (mkRat (-917) 3), 161, (mkRat (-917) 3), 161]
/-- Rational coefficient vector 21 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow21 : Fin 9 → ℚ := ![(mkRat (-391) 2), (mkRat (-4573) 6), (mkRat (-391) 2), (mkRat 2227 6), (mkRat (-391) 2), (mkRat 2227 6), (mkRat (-391) 2), (mkRat 2227 6), (mkRat (-391) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 22). -/
noncomputable def coordinateRow22 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 83 1100), (mkRat 43 550), (mkRat 51 440), (mkRat 51 440), (mkRat 427 2200), (mkRat 169 550)]
/-- Rational coefficient vector 23 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow23 : Fin 9 → ℚ := ![0, (mkRat 1600 3), 0, (mkRat (-800) 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 24 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow24 : Fin 9 → ℚ := ![(mkRat 1441 6), (mkRat (-5159) 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2)]
/-- Rational coefficient vector 25 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow25 : Fin 9 → ℚ := ![(mkRat (-1700) 3), (mkRat 1700 3), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 26). -/
noncomputable def coordinateRow26 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 1 25), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 77 400), (mkRat 123 400)]
/-- Rational coefficient vector 27 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow27 : Fin 9 → ℚ := ![0, 300, 300, -300, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 28 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow28 : Fin 9 → ℚ := ![0, -800, 0, 400, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 29 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow29 : Fin 9 → ℚ := ![(mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 30). -/
noncomputable def coordinateRow30 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 39 200), (mkRat 23 75)]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow31 : Fin 9 → ℚ := ![(mkRat (-524) 3), 92, 92, (mkRat (-524) 3), 92, (mkRat (-1324) 3), 92, 92, 92]
/-- Rational coefficient vector 32 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow32 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 33 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow33 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-800) 3), (mkRat 800 3), 0, 0, 0, 0]
/-- Rational coefficient vector 34 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow34 : Fin 9 → ℚ := ![0, (mkRat 2800 3), 0, 0, (mkRat (-1400) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 35 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow35 : Fin 9 → ℚ := ![(mkRat (-1700) 3), (mkRat (-1700) 3), 0, 0, (mkRat 1700 3), 0, 0, 0, 0]
/-- Rational coefficient vector 36 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow36 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 37). -/
noncomputable def coordinateRow37 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 79 2000), (mkRat 79 2000), (mkRat 19 250), (mkRat 19 250), (mkRat 231 2000), (mkRat 231 2000), (mkRat 193 1000), (mkRat 307 1000)]
/-- Rational coefficient vector 38 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow38 : Fin 9 → ℚ := ![(mkRat (-2800) 3), 0, 0, 0, (mkRat 1400 3), 0, 0, 0, 0]
/-- Rational coefficient vector 39 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow39 : Fin 9 → ℚ := ![(mkRat 2000 3), (mkRat 2000 3), 0, 0, (mkRat (-2000) 3), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 40). -/
noncomputable def coordinateRow40 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 151 3800), (mkRat 151 3800), (mkRat 29 380), (mkRat 29 380), (mkRat 87 760), (mkRat 441 3800), (mkRat 731 3800), (mkRat 583 1900)]
/-- Rational coefficient vector 41 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow41 : Fin 9 → ℚ := ![(mkRat (-800) 3), (mkRat (-800) 3), 0, 0, 0, (mkRat (-800) 3), 0, (mkRat 800 3), 0]
/-- Rational coefficient vector 42 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow42 : Fin 9 → ℚ := ![(mkRat 1900 3), (mkRat 1900 3), 0, 0, (mkRat (-1900) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 43 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow43 : Fin 9 → ℚ := ![(mkRat (-917) 2), (mkRat 483 2), (mkRat 483 2), (mkRat (-917) 2), (mkRat 1883 2), (mkRat (-917) 2), (mkRat 483 2), (mkRat (-917) 2), (mkRat 483 2)]
/-- Rational coefficient vector 44 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow44 : Fin 9 → ℚ := ![(mkRat 437 2), (mkRat 5111 6), (mkRat 437 2), (mkRat (-2489) 6), (mkRat 437 2), (mkRat (-2489) 6), (mkRat 437 2), (mkRat (-2489) 6), (mkRat 437 2)]
/-- Rational coefficient vector 45 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow45 : Fin 9 → ℚ := ![(mkRat 1310 3), -230, -230, (mkRat 1310 3), (mkRat (-2690) 3), (mkRat 1310 3), -230, (mkRat 1310 3), -230]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 46). -/
noncomputable def coordinateRow46 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 19 250), (mkRat 117 1000), (mkRat 117 1000), (mkRat 193 1000), (mkRat 307 1000)]
/-- Rational coefficient vector 47 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow47 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -300, 300, 0, 0]
/-- Rational coefficient vector 48 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow48 : Fin 9 → ℚ := ![0, 0, 0, 0, -300, -300, 0, 300, 0]
/-- Rational coefficient vector 49 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow49 : Fin 9 → ℚ := ![(mkRat 655 3), -115, -115, (mkRat 655 3), -115, (mkRat 1655 3), -115, -115, -115]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 50). -/
noncomputable def coordinateRow50 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 97 2600), (mkRat 97 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 303 2600), (mkRat 303 2600), (mkRat 503 2600), (mkRat 4 13)]
/-- Rational coefficient vector 51 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow51 : Fin 9 → ℚ := ![0, (mkRat (-2600) 3), 0, 0, (mkRat 1300 3), 0, 0, 0, 0]
/-- Rational coefficient vector 52 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow52 : Fin 9 → ℚ := ![(mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat 4303 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2)]
/-- Rational coefficient vector 53 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow53 : Fin 9 → ℚ := ![-300, -300, 0, 0, 0, -300, 0, 300, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 54). -/
noncomputable def coordinateRow54 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 121 1600), (mkRat 121 1600), (mkRat 93 800), (mkRat 93 800), (mkRat 31 160), (mkRat 49 160)]
/-- Rational coefficient vector 55 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow55 : Fin 9 → ℚ := ![(mkRat 3200 3), 0, 0, 0, (mkRat (-1600) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 56 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow56 : Fin 9 → ℚ := ![(mkRat (-2000) 3), (mkRat 2000 3), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 57). -/
noncomputable def coordinateRow57 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 23 200), (mkRat 117 1000), (mkRat 193 1000), (mkRat 153 500)]
/-- Rational coefficient vector 58 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow58 : Fin 9 → ℚ := ![(mkRat (-807) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 59 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow59 : Fin 9 → ℚ := ![1000, 0, 0, 0, -500, 0, 0, 0, 0]
/-- Rational coefficient vector 60 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow60 : Fin 9 → ℚ := ![(mkRat (-2690) 3), -230, -230, (mkRat 1310 3), -230, (mkRat 1310 3), -230, (mkRat 1310 3), -230]
/-- Rational coefficient vector 61 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow61 : Fin 9 → ℚ := ![(mkRat 2345 2), (mkRat 1345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2)]
/-- Rational coefficient vector 62 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow62 : Fin 9 → ℚ := ![-184, (mkRat (-2152) 3), -184, (mkRat 1048 3), -184, (mkRat 1048 3), -184, (mkRat 1048 3), -184]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 63). -/
noncomputable def coordinateRow63 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 3 80), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 47 400), (mkRat 77 400), (mkRat 123 400)]
/-- Rational coefficient vector 64 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow64 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 65 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow65 : Fin 9 → ℚ := ![0, -400, 400, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 66 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow66 : Fin 9 → ℚ := ![0, -400, -400, 400, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 67 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow67 : Fin 9 → ℚ := ![-262, -262, -262, 138, 538, -262, 138, -262, 138]
/-- Rational coefficient vector 68 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow68 : Fin 9 → ℚ := ![(mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-3497) 6), (mkRat 1703 6), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2)]
/-- Rational coefficient vector 69 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow69 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 70). -/
noncomputable def coordinateRow70 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 93 800), (mkRat 19 100), (mkRat 49 160)]
/-- Rational coefficient vector 71 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow71 : Fin 9 → ℚ := ![(mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2)]
/-- Rational coefficient vector 72 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow72 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat 800 3), (mkRat 800 3), 0, (mkRat (-800) 3), 0]
/-- Rational coefficient vector 73 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow73 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 74 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow74 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 75). -/
noncomputable def coordinateRow75 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 2 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 120), (mkRat 23 75)]
/-- Rational coefficient vector 76 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow76 : Fin 9 → ℚ := ![(mkRat 524 3), -92, -92, (mkRat 524 3), -92, (mkRat 524 3), (mkRat 524 3), -92, -92]
/-- Rational coefficient vector 77 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow77 : Fin 9 → ℚ := ![(mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2)]
/-- Rational coefficient vector 78 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow78 : Fin 9 → ℚ := ![-115, (mkRat (-1345) 3), -115, (mkRat 655 3), -115, -115, (mkRat 655 3), (mkRat 655 3), -115]
/-- Rational coefficient vector 79 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow79 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 80). -/
noncomputable def coordinateRow80 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 79 2000), (mkRat 79 2000), (mkRat 19 250), (mkRat 31 400), (mkRat 231 2000), (mkRat 231 2000), (mkRat 383 2000), (mkRat 307 1000)]
/-- Rational coefficient vector 81 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow81 : Fin 9 → ℚ := ![-300, -300, 0, 0, 300, 0, 0, 0, 0]
/-- Rational coefficient vector 82 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow82 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -700, 700, 0, 0]
/-- Rational coefficient vector 83 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow83 : Fin 9 → ℚ := ![(mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, (mkRat 524 3), (mkRat 524 3), -92, -92]
/-- Rational coefficient vector 84 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow84 : Fin 9 → ℚ := ![(mkRat (-393) 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 807 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2)]
/-- Rational coefficient vector 85 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow85 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -400, 400, 0, 0]
/-- Rational coefficient vector 86 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow86 : Fin 9 → ℚ := ![(mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2)]
/-- Rational coefficient vector 87 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow87 : Fin 9 → ℚ := ![(mkRat 800 3), (mkRat 800 3), 0, 0, 0, (mkRat 800 3), 0, (mkRat (-800) 3), 0]
/-- Rational coefficient vector 88 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow88 : Fin 9 → ℚ := ![(mkRat (-1407) 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 89 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow89 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 90). -/
noncomputable def coordinateRow90 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 107 1400), (mkRat 107 1400), (mkRat 81 700), (mkRat 81 700), (mkRat 269 1400), (mkRat 107 350)]
/-- Rational coefficient vector 91 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow91 : Fin 9 → ℚ := ![(mkRat (-1076) 3), -92, -92, (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92]
/-- Rational coefficient vector 92 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow92 : Fin 9 → ℚ := ![(mkRat 3283 3), (mkRat 1883 3), 161, (mkRat (-917) 3), (mkRat (-917) 3), 161, (mkRat (-917) 3), (mkRat (-917) 3), 161]
/-- Rational coefficient vector 93 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow93 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -500, 500, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 94). -/
noncomputable def coordinateRow94 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 1 25), (mkRat 1 25), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 120), (mkRat 23 75)]
/-- Rational coefficient vector 95 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow95 : Fin 9 → ℚ := ![207, 807, 207, -393, 207, 207, -393, -393, 207]
/-- Rational coefficient vector 96 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow96 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1900) 3), (mkRat 1900 3), 0, 0]
/-- Rational coefficient vector 97 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow97 : Fin 9 → ℚ := ![(mkRat 2489 6), (mkRat (-437) 2), (mkRat (-437) 2), (mkRat 2489 6), (mkRat (-5111) 6), (mkRat (-437) 2), (mkRat 2489 6), (mkRat 2489 6), (mkRat (-437) 2)]
/-- Rational coefficient vector 98 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow98 : Fin 9 → ℚ := ![(mkRat (-1310) 3), 230, 230, (mkRat (-1310) 3), (mkRat 2690 3), 230, (mkRat (-1310) 3), (mkRat (-1310) 3), 230]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 99). -/
noncomputable def coordinateRow99 : Fin 9 → ℚ := ![(mkRat 103 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 297 2600), (mkRat 297 2600), (mkRat 497 2600), (mkRat 4 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 100). -/
noncomputable def coordinateRow100 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 107 1400), (mkRat 107 1400), (mkRat 159 1400), (mkRat 81 700), (mkRat 269 1400), (mkRat 431 1400)]
/-- Rational coefficient vector 101 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow101 : Fin 9 → ℚ := ![-207, -207, -207, 93, -207, 93, -207, 93, 93]
/-- Rational coefficient vector 102 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow102 : Fin 9 → ℚ := ![(mkRat 299 2), (mkRat 3497 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 299 2)]
/-- Rational coefficient vector 103 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow103 : Fin 9 → ℚ := ![(mkRat (-437) 2), (mkRat 2489 6), (mkRat (-437) 2), (mkRat 2489 6), (mkRat (-5111) 6), (mkRat 2489 6), (mkRat (-437) 2), (mkRat 2489 6), (mkRat (-437) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 104). -/
noncomputable def coordinateRow104 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 121 1600), (mkRat 31 400), (mkRat 183 1600), (mkRat 93 800), (mkRat 307 1600), (mkRat 493 1600)]
/-- Rational coefficient vector 105 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow105 : Fin 9 → ℚ := ![184, (mkRat (-1048) 3), 184, (mkRat (-1048) 3), (mkRat 2152 3), (mkRat (-1048) 3), 184, (mkRat (-1048) 3), 184]
/-- Rational coefficient vector 106 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow106 : Fin 9 → ℚ := ![-700, 700, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 107 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow107 : Fin 9 → ℚ := ![(mkRat 3497 6), (mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2)]
/-- Rational coefficient vector 108 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow108 : Fin 9 → ℚ := ![-600, 600, 0, 0, 0, 600, -600, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 109). -/
noncomputable def coordinateRow109 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 19 250), (mkRat 39 500), (mkRat 23 200), (mkRat 23 200), (mkRat 191 1000), (mkRat 77 250)]
/-- Rational coefficient vector 110 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow110 : Fin 9 → ℚ := ![(mkRat 1300 3), (mkRat 1300 3), 0, 0, (mkRat (-1300) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 111 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow111 : Fin 9 → ℚ := ![(mkRat 1600 3), (mkRat (-1600) 3), 0, 0, 0, (mkRat (-1600) 3), (mkRat 1600 3), 0, 0]
/-- Rational coefficient vector 112 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow112 : Fin 9 → ℚ := ![(mkRat (-2000) 3), (mkRat 2000 3), 0, 0, 0, (mkRat 2000 3), (mkRat (-2000) 3), 0, 0]
/-- Rational coefficient vector 113 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow113 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat 800 3), 0, (mkRat 800 3), (mkRat (-800) 3), 0]
/-- Rational coefficient vector 114 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow114 : Fin 9 → ℚ := ![(mkRat (-1900) 3), (mkRat 1900 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 115 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow115 : Fin 9 → ℚ := ![(mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-1345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2)]
/-- Rational coefficient vector 116 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow116 : Fin 9 → ℚ := ![(mkRat 1883 3), 161, 161, (mkRat (-917) 3), 161, (mkRat (-917) 3), 161, (mkRat (-917) 3), 161]
/-- Rational coefficient vector 117 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow117 : Fin 9 → ℚ := ![(mkRat 1400 3), (mkRat 1400 3), 0, 0, (mkRat (-1400) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 118 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow118 : Fin 9 → ℚ := ![(mkRat 2152 3), 184, 184, (mkRat (-1048) 3), 184, (mkRat (-1048) 3), 184, (mkRat (-1048) 3), 184]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 7 (vector 119). -/
noncomputable def coordinateRow119 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 23 200), (mkRat 23 200), (mkRat 193 1000), (mkRat 77 250)]
/-- Rational coefficient vector 120 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow120 : Fin 9 → ℚ := ![-207, -207, -207, 93, 93, 93, 93, -207, 93]
/-- Rational coefficient vector 121 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow121 : Fin 9 → ℚ := ![(mkRat 1300 3), (mkRat 1300 3), 0, 0, 0, (mkRat 1300 3), 0, (mkRat (-1300) 3), 0]
/-- Rational coefficient vector 122 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow122 : Fin 9 → ℚ := ![(mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2)]
/-- Rational coefficient vector 123 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow123 : Fin 9 → ℚ := ![500, -500, 0, 0, -500, 0, -500, 500, 0]
/-- Rational coefficient vector 124 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow124 : Fin 9 → ℚ := ![(mkRat (-1900) 3), (mkRat 1900 3), 0, 0, (mkRat 1900 3), 0, (mkRat 1900 3), (mkRat (-1900) 3), 0]
/-- Rational coefficient vector 125 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow125 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-2000) 3), 0, (mkRat (-2000) 3), (mkRat 2000 3), 0]
/-- Rational coefficient vector 126 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow126 : Fin 9 → ℚ := ![(mkRat 3497 6), (mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2)]
/-- Rational coefficient vector 127 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow127 : Fin 9 → ℚ := ![-161, (mkRat 917 3), -161, (mkRat 917 3), (mkRat 917 3), (mkRat 2317 3), (mkRat 917 3), (mkRat (-1883) 3), -161]
/-- Rational coefficient vector 128 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow128 : Fin 9 → ℚ := ![(mkRat 1345 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat 345 2)]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow129 : Fin 9 → ℚ := ![131, -69, -69, 131, -269, 131, -69, 131, -69]
/-- Rational coefficient vector 130 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow130 : Fin 9 → ℚ := ![69, 269, 69, -131, 69, 69, -131, -131, 69]
/-- Rational coefficient vector 131 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow131 : Fin 9 → ℚ := ![1, 1, 0, 0, -1, 0, 0, 0, 0]
/-- Rational coefficient vector 132 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow132 : Fin 9 → ℚ := ![269, 69, 69, -131, 69, -131, 69, -131, 69]
/-- Rational coefficient vector 133 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow133 : Fin 9 → ℚ := ![0, 0, 0, 0, 1, 1, 0, -1, 0]
/-- Rational coefficient vector 134 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow134 : Fin 9 → ℚ := ![-131, 69, 69, -131, 269, 69, -131, -131, 69]
/-- Rational coefficient vector 135 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow135 : Fin 9 → ℚ := ![1, 1, 0, 0, 0, 1, 0, -1, 0]
/-- Rational coefficient vector 136 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow136 : Fin 9 → ℚ := ![69, -131, 69, -131, 269, -131, 69, -131, 69]
/-- Rational coefficient vector 137 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow137 : Fin 9 → ℚ := ![-1, 1, 0, 0, 0, 1, -1, 0, 0]
/-- Rational coefficient vector 138 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow138 : Fin 9 → ℚ := ![269, 69, 69, -131, -131, -131, -131, 69, 69]
/-- Rational coefficient vector 139 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow139 : Fin 9 → ℚ := ![2, 0, 0, 0, -1, 0, 0, 0, 0]
/-- Rational coefficient vector 140 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow140 : Fin 9 → ℚ := ![469, 269, 69, -131, -131, 69, -131, -131, 69]
/-- Rational coefficient vector 141 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow141 : Fin 9 → ℚ := ![69, -131, 69, -131, 269, -331, 269, -131, 69]
/-- Rational coefficient vector 142 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow142 : Fin 9 → ℚ := ![-1, -1, 0, 0, 1, -1, 1, 0, 0]
/-- Rational coefficient vector 143 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow143 : Fin 9 → ℚ := ![131, -69, -69, 131, -69, 331, -69, -69, -69]
/-- Rational coefficient vector 144 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow144 : Fin 9 → ℚ := ![-69, 131, -69, 131, 131, 331, 131, -269, -69]
/-- Rational coefficient vector 145 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow145 : Fin 9 → ℚ := ![0, -2, 0, 1, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 146 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow146 : Fin 9 → ℚ := ![131, -469, -69, 131, -69, 131, -69, 131, -69]
/-- Rational coefficient vector 147 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow147 : Fin 9 → ℚ := ![0, -1, -1, 1, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 148 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow148 : Fin 9 → ℚ := ![131, 131, 131, -69, -269, 131, -69, 131, -69]
/-- Rational coefficient vector 149 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow149 : Fin 9 → ℚ := ![-131, -331, 69, -131, 469, -131, 69, -131, 69]
/-- Rational coefficient vector 150 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow150 : Fin 9 → ℚ := ![-131, -331, 69, 69, 269, -131, 69, -131, 69]
/-- Rational coefficient vector 151 for linear forms on the atom exponents in the 9-atom cover, part 7. -/
noncomputable def coordinateRow151 : Fin 9 → ℚ := ![-469, -269, -69, 131, 131, 131, -69, 131, -69]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex0 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow15, coordinateRow16, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex1 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow18],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow19, coordinateRow20, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex2 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow22, coordinateRow6, coordinateRow18],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow23, coordinateRow24, coordinateRow19, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex3 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow26, coordinateRow22, coordinateRow6, coordinateRow18],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow27, coordinateRow28, coordinateRow29, coordinateRow19, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex4 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow30, coordinateRow4, coordinateRow5, coordinateRow22, coordinateRow18],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow31, coordinateRow32, coordinateRow13, coordinateRow23, ![0, (mkRat (-2200) 3), 0, 0, (mkRat 1100 3), 0, 0, 0, 0], coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex5 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow30, coordinateRow4, coordinateRow5, coordinateRow7, coordinateRow18],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow31, coordinateRow32, coordinateRow13, coordinateRow33, coordinateRow34, coordinateRow35], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex6 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow30, coordinateRow4, coordinateRow26, coordinateRow22, coordinateRow18],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow31, coordinateRow32, coordinateRow27, coordinateRow28, coordinateRow36, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex7 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow30, coordinateRow4, coordinateRow5, coordinateRow7, coordinateRow37],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow31, ![(mkRat (-207) 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)], coordinateRow13, coordinateRow33, coordinateRow38, coordinateRow39], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex8 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow7, coordinateRow40, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow41, coordinateRow13, coordinateRow14, coordinateRow16, coordinateRow42, coordinateRow43], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex9 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow7, coordinateRow40, coordinateRow37],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow41, coordinateRow13, coordinateRow33, coordinateRow38, coordinateRow44, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex10 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow30, coordinateRow4, coordinateRow5, coordinateRow46, coordinateRow7, coordinateRow18],
       ![coordinateRow9, coordinateRow10, coordinateRow47, coordinateRow48, coordinateRow13, coordinateRow33, coordinateRow49, coordinateRow34, coordinateRow35], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex11 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow30, coordinateRow4, coordinateRow5, coordinateRow46, coordinateRow50, coordinateRow18],
       ![coordinateRow9, coordinateRow10, coordinateRow47, coordinateRow48, coordinateRow13, coordinateRow33, ![(mkRat 655 3), (mkRat 1655 3), -115, (mkRat 655 3), (mkRat (-1345) 3), (mkRat 1655 3), -115, -115, -115], coordinateRow51, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex12 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow30, coordinateRow4, coordinateRow5, coordinateRow22, coordinateRow50, coordinateRow18],
       ![coordinateRow9, coordinateRow10, coordinateRow47, coordinateRow48, coordinateRow13, ![(mkRat 524 3), (mkRat 1324 3), -92, -92, -92, (mkRat 1324 3), -92, -92, -92], ![(mkRat (-1441) 6), (mkRat (-3641) 6), (mkRat 253 2), (mkRat (-1441) 6), (mkRat 2959 6), (mkRat (-3641) 6), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2)], coordinateRow52, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex13 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow30, coordinateRow4, coordinateRow26, coordinateRow22, coordinateRow50, coordinateRow18],
       ![coordinateRow9, coordinateRow10, coordinateRow47, coordinateRow48, ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 993 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)], ![-262, -662, 138, 138, 138, -662, 138, 138, 138], coordinateRow36, coordinateRow52, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex14 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow30, coordinateRow4, coordinateRow5, coordinateRow46, coordinateRow7, coordinateRow37],
       ![coordinateRow9, coordinateRow10, coordinateRow47, coordinateRow53, coordinateRow13, coordinateRow33, coordinateRow49, coordinateRow38, coordinateRow39], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex15 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow30, coordinateRow4, coordinateRow5, coordinateRow46, coordinateRow54, coordinateRow37],
       ![coordinateRow9, coordinateRow10, coordinateRow47, coordinateRow53, coordinateRow13, coordinateRow33, ![(mkRat (-1345) 3), -115, -115, (mkRat 655 3), (mkRat 655 3), (mkRat 1655 3), -115, -115, -115], coordinateRow55, coordinateRow56], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex16 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow57, coordinateRow40, coordinateRow37],
       ![coordinateRow9, coordinateRow10, coordinateRow58, coordinateRow41, coordinateRow13, coordinateRow33, coordinateRow59, coordinateRow44, coordinateRow60], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex17 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow57, coordinateRow54, coordinateRow37],
       ![coordinateRow9, coordinateRow10, coordinateRow58, coordinateRow41, coordinateRow13, coordinateRow33, coordinateRow61, coordinateRow62, coordinateRow56], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex18 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow30, coordinateRow4, coordinateRow5, coordinateRow54, coordinateRow37],
       ![coordinateRow9, coordinateRow10, coordinateRow58, ![(mkRat 1076 3), 92, 92, (mkRat (-524) 3), (mkRat (-524) 3), (mkRat (-1324) 3), 92, 92, 92], ![(mkRat (-1407) 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)], coordinateRow13, coordinateRow33, coordinateRow55, coordinateRow56], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex19 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow26, coordinateRow22, coordinateRow6, coordinateRow63, coordinateRow18],
       ![coordinateRow9, coordinateRow10, coordinateRow64, coordinateRow12, coordinateRow65, coordinateRow29, coordinateRow19, coordinateRow66, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex20 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow26, coordinateRow22, coordinateRow63, coordinateRow50, coordinateRow18],
       ![coordinateRow9, coordinateRow10, coordinateRow64, coordinateRow12, coordinateRow65, coordinateRow36, coordinateRow67, coordinateRow68, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex21 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow30, coordinateRow26, coordinateRow22, coordinateRow50, coordinateRow18],
       ![coordinateRow9, coordinateRow10, coordinateRow64, ![(mkRat (-524) 3), (mkRat (-524) 3), (mkRat (-524) 3), 92, 92, (mkRat (-1324) 3), 92, 92, 92], coordinateRow69, coordinateRow65, coordinateRow36, ![0, (mkRat (-1300) 3), (mkRat (-1300) 3), (mkRat 1300 3), 0, 0, 0, 0, 0], coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex22 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow71, coordinateRow72, coordinateRow73, coordinateRow13, coordinateRow14, coordinateRow15, coordinateRow16, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex23 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow18],
       ![coordinateRow9, coordinateRow71, coordinateRow72, coordinateRow73, coordinateRow13, coordinateRow14, coordinateRow19, coordinateRow20, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex24 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow22, coordinateRow6, coordinateRow18],
       ![coordinateRow9, coordinateRow71, coordinateRow72, coordinateRow73, coordinateRow13, coordinateRow23, coordinateRow24, coordinateRow19, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex25 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow2, coordinateRow4, coordinateRow26, coordinateRow22, coordinateRow6, coordinateRow18],
       ![coordinateRow9, coordinateRow71, coordinateRow72, coordinateRow73, coordinateRow27, coordinateRow28, coordinateRow29, coordinateRow19, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex26 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow46, coordinateRow7, coordinateRow18],
       ![coordinateRow9, coordinateRow71, coordinateRow72, coordinateRow47, coordinateRow13, coordinateRow33, ![(mkRat 655 3), -115, -115, (mkRat 655 3), (mkRat (-1345) 3), (mkRat 655 3), -115, (mkRat 655 3), -115], coordinateRow34, coordinateRow35], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex27 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow46, coordinateRow50, coordinateRow18],
       ![coordinateRow9, coordinateRow71, coordinateRow72, coordinateRow47, coordinateRow13, coordinateRow33, ![(mkRat 655 3), (mkRat 1655 3), -115, (mkRat 655 3), (mkRat (-2345) 3), (mkRat 655 3), -115, (mkRat 655 3), -115], coordinateRow51, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex28 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow22, coordinateRow50, coordinateRow18],
       ![coordinateRow9, coordinateRow71, coordinateRow72, coordinateRow47, coordinateRow13, ![(mkRat 524 3), (mkRat 1324 3), -92, -92, (mkRat (-1076) 3), (mkRat 524 3), -92, (mkRat 524 3), -92], ![(mkRat (-1441) 6), (mkRat (-3641) 6), (mkRat 253 2), (mkRat (-1441) 6), (mkRat 5159 6), (mkRat (-1441) 6), (mkRat 253 2), (mkRat (-1441) 6), (mkRat 253 2)], coordinateRow68, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex29 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow2, coordinateRow4, coordinateRow26, coordinateRow22, coordinateRow50, coordinateRow18],
       ![coordinateRow9, coordinateRow71, coordinateRow72, coordinateRow47, coordinateRow69, ![-262, -662, 138, 138, 538, -262, 138, -262, 138], coordinateRow36, coordinateRow68, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex30 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow2, coordinateRow26, coordinateRow22, coordinateRow6, coordinateRow63, coordinateRow18],
       ![coordinateRow9, coordinateRow71, coordinateRow72, coordinateRow74, coordinateRow65, coordinateRow29, coordinateRow19, coordinateRow66, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex31 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow2, coordinateRow26, coordinateRow22, coordinateRow63, coordinateRow50, coordinateRow18],
       ![coordinateRow9, coordinateRow71, coordinateRow72, coordinateRow74, coordinateRow65, coordinateRow36, coordinateRow67, coordinateRow68, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex32 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow4, coordinateRow5, coordinateRow75, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow71, coordinateRow76, coordinateRow13, coordinateRow14, coordinateRow77, coordinateRow78, coordinateRow16, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex33 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow4, coordinateRow5, coordinateRow75, coordinateRow6, coordinateRow7, coordinateRow18],
       ![coordinateRow9, coordinateRow71, coordinateRow76, coordinateRow13, coordinateRow14, coordinateRow77, coordinateRow79, coordinateRow20, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex34 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow4, coordinateRow5, coordinateRow75, coordinateRow7, coordinateRow80, coordinateRow8],
       ![coordinateRow9, coordinateRow71, coordinateRow76, coordinateRow13, coordinateRow14, coordinateRow81, coordinateRow16, ![230, (mkRat 2690 3), 230, (mkRat (-1310) 3), 230, 230, (mkRat (-1310) 3), (mkRat (-1310) 3), 230], coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex35 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow4, coordinateRow5, coordinateRow75, coordinateRow22, coordinateRow6, coordinateRow18],
       ![coordinateRow9, coordinateRow71, coordinateRow76, coordinateRow13, coordinateRow23, coordinateRow77, coordinateRow24, coordinateRow79, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex36 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow4, coordinateRow26, coordinateRow75, coordinateRow22, coordinateRow6, coordinateRow18],
       ![coordinateRow9, coordinateRow71, coordinateRow76, coordinateRow27, coordinateRow28, coordinateRow77, coordinateRow29, coordinateRow79, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex37 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow26, coordinateRow75, coordinateRow22, coordinateRow6, coordinateRow63, coordinateRow18],
       ![coordinateRow9, coordinateRow71, coordinateRow83, coordinateRow65, coordinateRow84, coordinateRow29, ![0, (mkRat 1000 3), (mkRat 1000 3), (mkRat (-1000) 3), 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0], coordinateRow66, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex38 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow26, coordinateRow75, coordinateRow22, coordinateRow63, coordinateRow50, coordinateRow18],
       ![coordinateRow9, coordinateRow71, coordinateRow83, coordinateRow65, coordinateRow84, ![(mkRat 1441 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-2959) 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-253) 2)], coordinateRow85, ![0, (mkRat (-1300) 3), (mkRat (-1300) 3), (mkRat 1300 3), 0, (mkRat 1300 3), (mkRat (-1300) 3), 0, 0], coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex39 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow26, coordinateRow75, ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 43 550), (mkRat 43 550), (mkRat 51 440), (mkRat 51 440), (mkRat 421 2200), (mkRat 169 550)], coordinateRow63, coordinateRow50, coordinateRow18],
       ![coordinateRow9, coordinateRow71, coordinateRow83, coordinateRow65, ![0, 0, 0, -300, 300, 0, 0, 0, 0], ![(mkRat (-1441) 6), (mkRat (-1441) 6), (mkRat (-1441) 6), (mkRat 2959 6), (mkRat 253 2), (mkRat 253 2), (mkRat (-1441) 6), (mkRat (-1441) 6), (mkRat 253 2)], coordinateRow85, ![(mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2)], coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex40 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow46, coordinateRow7, coordinateRow37],
       ![coordinateRow9, coordinateRow86, coordinateRow87, coordinateRow47, coordinateRow13, coordinateRow33, ![-115, (mkRat (-1345) 3), -115, (mkRat 655 3), -115, (mkRat 655 3), -115, (mkRat 655 3), -115], coordinateRow38, coordinateRow39], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex41 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow46, coordinateRow54, coordinateRow37],
       ![coordinateRow9, coordinateRow86, coordinateRow87, coordinateRow47, coordinateRow13, coordinateRow33, ![(mkRat (-2345) 3), (mkRat (-1345) 3), -115, (mkRat 655 3), (mkRat 655 3), (mkRat 655 3), -115, (mkRat 655 3), -115], coordinateRow55, coordinateRow56], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex42 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow57, coordinateRow40, coordinateRow37],
       ![coordinateRow9, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow13, coordinateRow33, coordinateRow59, coordinateRow44, coordinateRow60], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex43 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow57, coordinateRow54, coordinateRow37],
       ![coordinateRow9, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow13, coordinateRow33, coordinateRow61, coordinateRow62, coordinateRow56], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex44 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow7, coordinateRow40, coordinateRow8],
       ![coordinateRow9, coordinateRow86, coordinateRow87, coordinateRow89, coordinateRow13, coordinateRow14, coordinateRow16, coordinateRow42, coordinateRow43], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex45 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow7, coordinateRow40, coordinateRow37],
       ![coordinateRow9, coordinateRow86, coordinateRow87, coordinateRow89, coordinateRow13, coordinateRow33, coordinateRow38, coordinateRow44, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex46 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow4, coordinateRow5, coordinateRow90, coordinateRow57, coordinateRow40, coordinateRow37],
       ![coordinateRow9, coordinateRow86, coordinateRow91, coordinateRow13, coordinateRow33, coordinateRow92, ![(mkRat (-345) 2), (mkRat (-1345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat 655 2), (mkRat (-345) 2)], coordinateRow44, coordinateRow60], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex47 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow4, coordinateRow5, coordinateRow90, coordinateRow57, coordinateRow54, coordinateRow37],
       ![coordinateRow9, coordinateRow86, coordinateRow91, coordinateRow13, coordinateRow33, coordinateRow92, coordinateRow93, coordinateRow62, coordinateRow56], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex48 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow4, coordinateRow5, coordinateRow90, coordinateRow94, coordinateRow40, coordinateRow37],
       ![coordinateRow9, coordinateRow86, coordinateRow91, coordinateRow13, coordinateRow33, ![(mkRat 2800 3), 0, 0, 0, (mkRat (-1400) 3), 0, 0, 0, 0], coordinateRow95, coordinateRow96, coordinateRow60], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex49 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow4, coordinateRow5, coordinateRow7, coordinateRow94, coordinateRow40, coordinateRow8],
       ![coordinateRow9, coordinateRow86, coordinateRow76, coordinateRow13, coordinateRow14, coordinateRow16, coordinateRow95, coordinateRow97, coordinateRow43], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex50 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow4, coordinateRow5, coordinateRow7, coordinateRow94, coordinateRow80, coordinateRow8],
       ![coordinateRow9, coordinateRow86, coordinateRow76, coordinateRow13, coordinateRow14, coordinateRow16, ![600, 600, 0, 0, -600, 0, 0, 0, 0], coordinateRow98, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex51 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow4, coordinateRow5, coordinateRow7, coordinateRow94, coordinateRow40, coordinateRow37],
       ![coordinateRow9, coordinateRow86, coordinateRow76, coordinateRow13, coordinateRow33, coordinateRow38, coordinateRow95, coordinateRow96, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex52 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow4, coordinateRow5, coordinateRow99, coordinateRow100, coordinateRow40, coordinateRow8],
       ![coordinateRow101, coordinateRow86, coordinateRow76, coordinateRow13, coordinateRow14, coordinateRow102, ![(mkRat 1400 3), (mkRat (-1400) 3), 0, 0, 0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0], coordinateRow103, coordinateRow43], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex53 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow4, coordinateRow5, coordinateRow99, coordinateRow100, coordinateRow104, coordinateRow8],
       ![coordinateRow101, coordinateRow86, coordinateRow76, coordinateRow13, coordinateRow14, coordinateRow102, ![(mkRat 917 3), -161, -161, (mkRat 917 3), (mkRat (-1883) 3), -161, (mkRat 917 3), (mkRat 917 3), -161], coordinateRow105, coordinateRow106], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex54 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow4, coordinateRow5, coordinateRow99, coordinateRow94, coordinateRow40, coordinateRow8],
       ![coordinateRow101, coordinateRow86, coordinateRow76, coordinateRow13, coordinateRow14, coordinateRow107, coordinateRow108, coordinateRow97, coordinateRow43], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex55 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow4, coordinateRow5, coordinateRow99, coordinateRow94, coordinateRow80, coordinateRow8],
       ![coordinateRow101, coordinateRow86, coordinateRow76, coordinateRow13, coordinateRow14, coordinateRow107, ![-207, 393, -207, 393, -807, 393, -207, 393, -207], coordinateRow98, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex56 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow4, coordinateRow5, coordinateRow99, coordinateRow109, coordinateRow104, coordinateRow8],
       ![coordinateRow101, coordinateRow86, coordinateRow76, coordinateRow13, coordinateRow14, coordinateRow110, ![(mkRat (-655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 1345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat 345 2)], coordinateRow111, coordinateRow106], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex57 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow4, coordinateRow5, coordinateRow99, coordinateRow109, coordinateRow80, coordinateRow8],
       ![coordinateRow101, coordinateRow86, coordinateRow76, coordinateRow13, coordinateRow14, coordinateRow110, ![(mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 1345 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2)], coordinateRow112, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex58 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow4, coordinateRow5, coordinateRow99, coordinateRow90, coordinateRow57, coordinateRow40],
       ![coordinateRow101, coordinateRow86, coordinateRow113, coordinateRow13, coordinateRow33, coordinateRow107, ![-161, (mkRat 917 3), -161, (mkRat 917 3), (mkRat (-1883) 3), (mkRat 2317 3), (mkRat (-1883) 3), (mkRat 917 3), -161], ![500, -500, 0, 0, 0, -500, 500, 0, 0], coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex59 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow4, coordinateRow5, coordinateRow99, coordinateRow90, coordinateRow94, coordinateRow40],
       ![coordinateRow101, coordinateRow86, coordinateRow113, coordinateRow13, coordinateRow33, coordinateRow107, ![(mkRat 917 3), -161, -161, (mkRat 917 3), (mkRat (-1883) 3), (mkRat 917 3), -161, (mkRat 917 3), -161], coordinateRow108, coordinateRow96], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex60 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow4, coordinateRow5, coordinateRow99, coordinateRow57, coordinateRow100, coordinateRow40],
       ![coordinateRow101, coordinateRow86, coordinateRow113, coordinateRow13, coordinateRow33, ![(mkRat 1300 3), (mkRat 1300 3), 0, 0, (mkRat (-1300) 3), (mkRat 1300 3), (mkRat (-1300) 3), 0, 0], coordinateRow115, ![161, (mkRat (-917) 3), 161, (mkRat (-917) 3), (mkRat 1883 3), (mkRat (-2317) 3), (mkRat 1883 3), (mkRat (-917) 3), 161], coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex61 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow100, coordinateRow40, coordinateRow8],
       ![coordinateRow101, coordinateRow86, coordinateRow87, coordinateRow89, coordinateRow13, coordinateRow14, coordinateRow116, coordinateRow103, coordinateRow43], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex62 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow100, coordinateRow104, coordinateRow8],
       ![coordinateRow101, coordinateRow86, coordinateRow87, coordinateRow89, coordinateRow13, coordinateRow14, coordinateRow117, coordinateRow105, coordinateRow106], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex63 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow57, coordinateRow100, coordinateRow40],
       ![coordinateRow101, coordinateRow86, coordinateRow87, ![-300, -300, 0, 0, 300, -300, 300, 0, 0], coordinateRow13, coordinateRow33, coordinateRow115, coordinateRow116, coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex64 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow100, coordinateRow40, coordinateRow8],
       ![coordinateRow101, coordinateRow10, coordinateRow11, coordinateRow41, coordinateRow13, coordinateRow14, coordinateRow116, coordinateRow103, coordinateRow43], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex65 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow100, coordinateRow104, coordinateRow8],
       ![coordinateRow101, coordinateRow10, coordinateRow11, coordinateRow41, coordinateRow13, coordinateRow14, coordinateRow117, coordinateRow105, coordinateRow106], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex66 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow104, coordinateRow8],
       ![coordinateRow101, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow15, coordinateRow118, coordinateRow106], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex67 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow57, coordinateRow100, coordinateRow40],
       ![coordinateRow101, coordinateRow10, ![0, 0, 0, 0, 300, 0, 300, -300, 0], coordinateRow41, coordinateRow13, coordinateRow33, coordinateRow115, coordinateRow116, coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow4, coordinateRow5, coordinateRow75, coordinateRow109, coordinateRow104, coordinateRow8],
       ![coordinateRow101, coordinateRow71, coordinateRow76, coordinateRow13, coordinateRow14, coordinateRow81, ![(mkRat 345 2), (mkRat 1345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat 345 2)], coordinateRow111, coordinateRow106], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow4, coordinateRow5, coordinateRow75, coordinateRow109, coordinateRow80, coordinateRow8],
       ![coordinateRow101, coordinateRow71, coordinateRow76, coordinateRow13, coordinateRow14, coordinateRow81, ![(mkRat 1345 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2)], coordinateRow112, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow4, coordinateRow5, coordinateRow75, coordinateRow6, coordinateRow104, coordinateRow8],
       ![coordinateRow101, coordinateRow71, coordinateRow76, coordinateRow13, coordinateRow14, coordinateRow77, coordinateRow78, coordinateRow118, coordinateRow106], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow70, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow104, coordinateRow8],
       ![coordinateRow101, coordinateRow71, coordinateRow72, coordinateRow73, coordinateRow13, coordinateRow14, coordinateRow15, coordinateRow118, coordinateRow106], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow5, coordinateRow99, coordinateRow57, coordinateRow100, coordinateRow119, coordinateRow37],
       ![coordinateRow120, coordinateRow86, coordinateRow13, coordinateRow33, coordinateRow121, coordinateRow122, ![(mkRat (-917) 3), 161, 161, (mkRat (-917) 3), 161, (mkRat (-2317) 3), 161, 161, 161], coordinateRow123, coordinateRow56], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex73 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow5, coordinateRow99, coordinateRow57, coordinateRow100, coordinateRow40, coordinateRow37],
       ![coordinateRow120, coordinateRow86, coordinateRow13, coordinateRow33, coordinateRow121, coordinateRow122, ![161, (mkRat (-917) 3), 161, (mkRat (-917) 3), (mkRat (-917) 3), (mkRat (-2317) 3), (mkRat (-917) 3), (mkRat 1883 3), 161], coordinateRow124, coordinateRow125], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow5, coordinateRow99, coordinateRow57, coordinateRow119, coordinateRow54, coordinateRow37],
       ![coordinateRow120, coordinateRow86, coordinateRow13, coordinateRow33, coordinateRow121, coordinateRow93, ![(mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat (-1655) 2), (mkRat (-655) 2), (mkRat 1345 2), (mkRat 345 2)], ![(mkRat 1048 3), -184, -184, (mkRat 1048 3), -184, (mkRat 2648 3), -184, -184, -184], coordinateRow56], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow5, coordinateRow99, coordinateRow90, coordinateRow57, coordinateRow40, coordinateRow37],
       ![coordinateRow120, coordinateRow86, coordinateRow13, coordinateRow33, coordinateRow126, coordinateRow127, ![500, -500, 0, 0, -500, -500, 0, 500, 0], coordinateRow124, coordinateRow125], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow5, coordinateRow99, coordinateRow90, coordinateRow57, coordinateRow54, coordinateRow37],
       ![coordinateRow120, coordinateRow86, coordinateRow13, coordinateRow33, coordinateRow126, coordinateRow127, coordinateRow93, ![(mkRat 1600 3), (mkRat (-1600) 3), 0, 0, (mkRat (-1600) 3), 0, (mkRat (-1600) 3), (mkRat 1600 3), 0], coordinateRow56], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex77 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow5, coordinateRow99, coordinateRow90, coordinateRow94, coordinateRow40, coordinateRow37],
       ![coordinateRow120, coordinateRow86, coordinateRow13, coordinateRow33, coordinateRow126, ![(mkRat 917 3), -161, -161, (mkRat 917 3), -161, (mkRat 917 3), (mkRat 917 3), -161, -161], ![-600, 600, 0, 0, 600, 600, 0, -600, 0], coordinateRow96, coordinateRow125], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex78 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow57, coordinateRow100, coordinateRow119, coordinateRow37],
       ![coordinateRow120, coordinateRow10, coordinateRow41, coordinateRow13, coordinateRow33, coordinateRow122, ![161, (mkRat 1883 3), 161, (mkRat (-917) 3), 161, (mkRat (-917) 3), 161, (mkRat (-917) 3), 161], coordinateRow123, coordinateRow56], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex79 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow57, coordinateRow100, coordinateRow40, coordinateRow37],
       ![coordinateRow120, coordinateRow10, coordinateRow41, coordinateRow13, coordinateRow33, coordinateRow122, ![(mkRat 1883 3), 161, 161, (mkRat (-917) 3), (mkRat (-917) 3), (mkRat (-917) 3), (mkRat (-917) 3), 161, 161], coordinateRow124, coordinateRow125], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex80 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow57, coordinateRow119, coordinateRow54, coordinateRow37],
       ![coordinateRow120, coordinateRow10, coordinateRow41, coordinateRow13, coordinateRow33, ![500, 500, 0, 0, 0, 0, 500, -500, 0], coordinateRow128, coordinateRow62, coordinateRow56], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 9-atom cover, part 7. -/
noncomputable def quadratureSimplex81 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow30, coordinateRow4, coordinateRow5, coordinateRow119, coordinateRow54, coordinateRow37],
       ![coordinateRow120, coordinateRow10, ![0, 0, 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3), 0, 0], ![-300, -300, 0, 0, 0, 0, -300, 300, 0], coordinateRow13, coordinateRow33, coordinateRow128, ![(mkRat 1048 3), -184, -184, (mkRat 1048 3), -184, (mkRat 1048 3), (mkRat 1048 3), -184, -184], coordinateRow56], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 7, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(11, 300)], [(10, (mkRat 700 3))], [(5, 300)], [(18, (mkRat 800 3))], [(12, 300)], [(4, (mkRat 800 3))], [(16, (mkRat 1000 3))], [(17, (mkRat 7 3))], [(13, (mkRat 7 2))]]
/-- At leaf 1 of the 9-atom cover, part 7, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(11, 300)], [(7, (mkRat 700 3))], [(18, (mkRat 800 3))], [(19, (mkRat 3 2))], [(12, 300)], [(4, (mkRat 800 3))], [(16, (mkRat 1000 3))], [(17, (mkRat 7 3))], [(13, (mkRat 7 2))]]
/-- At leaf 2 of the 9-atom cover, part 7, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(11, 300)], [(7, (mkRat 700 3))], [(5, (mkRat 800 3))], [(12, 300)], [(4, (mkRat 800 3))], [(19, (mkRat 3 2))], [(15, (mkRat 5 3))], [(17, (mkRat 7 3))], [(13, (mkRat 7 2))]]
/-- At leaf 3 of the 9-atom cover, part 7, these witnesses imply membership in simplex 66 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 66 ![[(0, 300)], [(10, (mkRat 700 3))], [(5, 300)], [(18, (mkRat 800 3))], [(12, 300)], [(4, (mkRat 800 3))], [(16, (mkRat 1000 3))], [(17, (mkRat 8 3))], [(3, 700)]]
/-- At leaf 4 of the 9-atom cover, part 7, these witnesses imply membership in simplex 71 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 71 ![[(0, 300)], [(7, (mkRat 700 3))], [(18, (mkRat 800 3))], [(19, (mkRat 3 2))], [(12, 300)], [(4, (mkRat 800 3))], [(16, (mkRat 1000 3))], [(17, (mkRat 8 3))], [(3, 700)]]
/-- At leaf 5 of the 9-atom cover, part 7, these witnesses imply membership in simplex 70 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 70 ![[(0, 300)], [(7, (mkRat 700 3))], [(5, (mkRat 800 3))], [(12, 300)], [(4, (mkRat 800 3))], [(19, (mkRat 3 2))], [(15, (mkRat 5 3))], [(17, (mkRat 8 3))], [(3, 700)]]
/-- At leaf 6 of the 9-atom cover, part 7, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(11, 300)], [(10, (mkRat 700 3))], [(5, 300)], [(17, (mkRat 800 3))], [(12, 300)], [(4, (mkRat 800 3))], [(18, (mkRat 7 3))], [(16, (mkRat 1900 3))], [(14, (mkRat 7 2))]]
/-- At leaf 7 of the 9-atom cover, part 7, these witnesses imply membership in simplex 64 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 64 ![[(0, 300)], [(10, (mkRat 700 3))], [(5, 300)], [(17, (mkRat 800 3))], [(12, 300)], [(4, (mkRat 800 3))], [(18, (mkRat 7 3))], [(19, (mkRat 19 6))], [(14, (mkRat 7 2))]]
/-- At leaf 8 of the 9-atom cover, part 7, these witnesses imply membership in simplex 65 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 65 ![[(0, 300)], [(10, (mkRat 700 3))], [(5, 300)], [(17, (mkRat 800 3))], [(12, 300)], [(4, (mkRat 800 3))], [(16, (mkRat 1400 3))], [(19, (mkRat 8 3))], [(3, 700)]]
/-- At leaf 9 of the 9-atom cover, part 7, these witnesses imply membership in simplex 44 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 44 ![[(11, 300)], [(2, (mkRat 700 3))], [(17, (mkRat 800 3))], [(15, (mkRat 3 2))], [(12, 300)], [(4, (mkRat 800 3))], [(18, (mkRat 7 3))], [(16, (mkRat 1900 3))], [(14, (mkRat 7 2))]]
/-- At leaf 10 of the 9-atom cover, part 7, these witnesses imply membership in simplex 61 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 61 ![[(0, 300)], [(2, (mkRat 700 3))], [(17, (mkRat 800 3))], [(15, (mkRat 3 2))], [(12, 300)], [(4, (mkRat 800 3))], [(18, (mkRat 7 3))], [(19, (mkRat 19 6))], [(14, (mkRat 7 2))]]
/-- At leaf 11 of the 9-atom cover, part 7, these witnesses imply membership in simplex 62 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 62 ![[(0, 300)], [(2, (mkRat 700 3))], [(17, (mkRat 800 3))], [(15, (mkRat 3 2))], [(12, 300)], [(4, (mkRat 800 3))], [(16, (mkRat 1400 3))], [(19, (mkRat 8 3))], [(3, 700)]]
/-- At leaf 12 of the 9-atom cover, part 7, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(11, 300)], [(7, (mkRat 700 3))], [(5, (mkRat 800 3))], [(12, 300)], [(4, (mkRat 800 3))], [(18, 300)], [(17, (mkRat 7 3))], [(15, (mkRat 10 3))], [(9, 700)]]
/-- At leaf 13 of the 9-atom cover, part 7, these witnesses imply membership in simplex 49 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 49 ![[(11, 300)], [(2, (mkRat 700 3))], [(5, (mkRat 800 3))], [(12, 300)], [(4, (mkRat 800 3))], [(17, (mkRat 7 3))], [(15, 3)], [(19, (mkRat 19 6))], [(14, (mkRat 7 2))]]
/-- At leaf 14 of the 9-atom cover, part 7, these witnesses imply membership in simplex 50 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 50 ![[(11, 300)], [(2, (mkRat 700 3))], [(5, (mkRat 800 3))], [(12, 300)], [(4, (mkRat 800 3))], [(17, (mkRat 7 3))], [(18, 600)], [(19, (mkRat 10 3))], [(9, 700)]]
/-- At leaf 15 of the 9-atom cover, part 7, these witnesses imply membership in simplex 52 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 52 ![[(0, 300)], [(2, (mkRat 700 3))], [(5, (mkRat 800 3))], [(12, 300)], [(4, (mkRat 800 3))], [(15, (mkRat 13 6))], [(19, (mkRat 1400 3))], [(16, (mkRat 19 6))], [(14, (mkRat 7 2))]]
/-- At leaf 16 of the 9-atom cover, part 7, these witnesses imply membership in simplex 54 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 54 ![[(0, 300)], [(2, (mkRat 700 3))], [(5, (mkRat 800 3))], [(12, 300)], [(4, (mkRat 800 3))], [(17, (mkRat 13 6))], [(19, 600)], [(18, (mkRat 19 6))], [(14, (mkRat 7 2))]]
/-- At leaf 17 of the 9-atom cover, part 7, these witnesses imply membership in simplex 55 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 55 ![[(0, 300)], [(2, (mkRat 700 3))], [(5, (mkRat 800 3))], [(12, 300)], [(4, (mkRat 800 3))], [(17, (mkRat 13 6))], [(16, 3)], [(18, (mkRat 10 3))], [(9, 700)]]
/-- At leaf 18 of the 9-atom cover, part 7, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(11, 300)], [(7, (mkRat 700 3))], [(5, (mkRat 800 3))], [(12, 300)], [(4, (mkRat 800 3))], [(17, 300)], [(18, (mkRat 7 3))], [(15, (mkRat 10 3))], [(9, 700)]]
/-- At leaf 19 of the 9-atom cover, part 7, these witnesses imply membership in simplex 68 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 68 ![[(0, 300)], [(7, (mkRat 700 3))], [(5, (mkRat 800 3))], [(12, 300)], [(4, (mkRat 800 3))], [(17, 300)], [(15, (mkRat 5 2))], [(19, (mkRat 1600 3))], [(3, 700)]]
/-- At leaf 20 of the 9-atom cover, part 7, these witnesses imply membership in simplex 69 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 69 ![[(0, 300)], [(7, (mkRat 700 3))], [(5, (mkRat 800 3))], [(12, 300)], [(4, (mkRat 800 3))], [(17, 300)], [(18, (mkRat 5 2))], [(19, (mkRat 2000 3))], [(9, 700)]]
/-- At leaf 21 of the 9-atom cover, part 7, these witnesses imply membership in simplex 53 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 53 ![[(0, 300)], [(2, (mkRat 700 3))], [(5, (mkRat 800 3))], [(12, 300)], [(4, (mkRat 800 3))], [(15, (mkRat 13 6))], [(18, (mkRat 7 3))], [(16, (mkRat 8 3))], [(3, 700)]]
/-- At leaf 22 of the 9-atom cover, part 7, these witnesses imply membership in simplex 56 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 56 ![[(0, 300)], [(2, (mkRat 700 3))], [(5, (mkRat 800 3))], [(12, 300)], [(4, (mkRat 800 3))], [(17, (mkRat 1300 3))], [(18, (mkRat 5 2))], [(19, (mkRat 1600 3))], [(3, 700)]]
/-- At leaf 23 of the 9-atom cover, part 7, these witnesses imply membership in simplex 57 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 57 ![[(0, 300)], [(2, (mkRat 700 3))], [(5, (mkRat 800 3))], [(12, 300)], [(4, (mkRat 800 3))], [(17, (mkRat 1300 3))], [(16, (mkRat 5 2))], [(19, (mkRat 2000 3))], [(9, 700)]]
/-- At leaf 24 of the 9-atom cover, part 7, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(11, 300)], [(10, (mkRat 700 3))], [(5, 300)], [(18, (mkRat 800 3))], [(12, 300)], [(8, (mkRat 800 3))], [(17, (mkRat 1400 3))], [(13, (mkRat 19 6))], [(14, (mkRat 10 3))]]
/-- At leaf 25 of the 9-atom cover, part 7, these witnesses imply membership in simplex 45 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 45 ![[(11, 300)], [(2, (mkRat 700 3))], [(18, (mkRat 800 3))], [(19, (mkRat 3 2))], [(12, 300)], [(8, (mkRat 800 3))], [(17, (mkRat 1400 3))], [(13, (mkRat 19 6))], [(14, (mkRat 10 3))]]

end LeanGoldbach.CubeRootNinePolytopePart07
