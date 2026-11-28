/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootNinePolytopePart14

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 0). -/
noncomputable def coordinateRow0 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 159 1400), (mkRat 107 700), (mkRat 107 700), (mkRat 269 1400), (mkRat 81 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 1). -/
noncomputable def coordinateRow1 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 1 24), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 23 120), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 2). -/
noncomputable def coordinateRow2 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 93 800), (mkRat 31 200), (mkRat 31 200), (mkRat 19 100), (mkRat 183 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 3). -/
noncomputable def coordinateRow3 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 33 280), (mkRat 107 700), (mkRat 107 700), (mkRat 269 1400), (mkRat 159 700)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 4). -/
noncomputable def coordinateRow4 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 93 800), (mkRat 121 800), (mkRat 31 200), (mkRat 31 160), (mkRat 183 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 5). -/
noncomputable def coordinateRow5 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 89 2200), (mkRat 89 2200), (mkRat 51 440), (mkRat 169 1100), (mkRat 169 1100), (mkRat 421 2200), (mkRat 63 275)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 6). -/
noncomputable def coordinateRow6 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 39 200), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 7). -/
noncomputable def coordinateRow7 : Fin 9 → ℚ := ![(mkRat 37 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 23 200), (mkRat 77 500), (mkRat 77 500), (mkRat 193 1000), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 8). -/
noncomputable def coordinateRow8 : Fin 9 → ℚ := ![(mkRat 5 136), (mkRat 131 3400), (mkRat 131 3400), (mkRat 131 3400), (mkRat 393 3400), (mkRat 131 850), (mkRat 131 850), (mkRat 131 680), (mkRat 393 1700)]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow9 : Fin 9 → ℚ := ![(mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6)]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow10 : Fin 9 → ℚ := ![0, 0, -300, 300, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow11 : Fin 9 → ℚ := ![(mkRat 524 3), -92, -92, -92, -92, (mkRat 524 3), (mkRat 524 3), -92, -92]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow12 : Fin 9 → ℚ := ![0, (mkRat 700 3), 0, 0, (mkRat 700 3), 0, (mkRat (-700) 3), 0, 0]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow13 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3), 0, 0]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow14 : Fin 9 → ℚ := ![0, (mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 15 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow15 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 16 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow16 : Fin 9 → ℚ := ![(mkRat (-655) 2), (mkRat 1345 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2)]
/-- Rational coefficient vector 17 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow17 : Fin 9 → ℚ := ![(mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 18). -/
noncomputable def coordinateRow18 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 51 440), (mkRat 169 1100), (mkRat 169 1100), (mkRat 427 2200), (mkRat 51 220)]
/-- Rational coefficient vector 19 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow19 : Fin 9 → ℚ := ![0, 0, 0, 0, -300, 300, 0, 300, -300]
/-- Rational coefficient vector 20 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow20 : Fin 9 → ℚ := ![(mkRat 1441 6), (mkRat (-2959) 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6)]
/-- Rational coefficient vector 21 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow21 : Fin 9 → ℚ := ![(mkRat (-1700) 3), (mkRat 1700 3), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 22). -/
noncomputable def coordinateRow22 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 97 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 303 2600), (mkRat 2 13), (mkRat 2 13), (mkRat 497 2600), (mkRat 3 13)]
/-- Rational coefficient vector 23 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow23 : Fin 9 → ℚ := ![0, (mkRat (-1100) 3), (mkRat 1100 3), 0, (mkRat (-1100) 3), (mkRat 1100 3), 0, (mkRat 1100 3), (mkRat (-1100) 3)]
/-- Rational coefficient vector 24 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow24 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat 1300 3), (mkRat (-1300) 3), 0, (mkRat (-1300) 3), (mkRat 1300 3)]
/-- Rational coefficient vector 25 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow25 : Fin 9 → ℚ := ![(mkRat 1441 6), (mkRat (-2959) 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 26). -/
noncomputable def coordinateRow26 : Fin 9 → ℚ := ![(mkRat 13 350), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 81 700), (mkRat 107 700), (mkRat 31 200), (mkRat 269 1400), (mkRat 321 1400)]
/-- Rational coefficient vector 27 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow27 : Fin 9 → ℚ := ![(mkRat 524 3), (mkRat (-1076) 3), -92, -92, -92, -92, (mkRat 524 3), (mkRat 524 3), -92]
/-- Rational coefficient vector 28 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow28 : Fin 9 → ℚ := ![(mkRat (-917) 3), (mkRat 1883 3), 161, 161, 161, (mkRat (-917) 3), 161, (mkRat (-917) 3), 161]
/-- Rational coefficient vector 29 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow29 : Fin 9 → ℚ := ![0, 0, 0, 0, -500, 500, 0, 500, -500]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 30). -/
noncomputable def coordinateRow30 : Fin 9 → ℚ := ![(mkRat 59 1600), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 93 800), (mkRat 49 320), (mkRat 31 200), (mkRat 307 1600), (mkRat 369 1600)]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow31 : Fin 9 → ℚ := ![(mkRat (-917) 3), (mkRat 1883 3), 161, 161, (mkRat (-917) 3), 161, 161, 161, (mkRat (-917) 3)]
/-- Rational coefficient vector 32 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow32 : Fin 9 → ℚ := ![(mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6), (mkRat (-391) 2), (mkRat 2227 6), (mkRat (-391) 2)]
/-- Rational coefficient vector 33 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow33 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat 1600 3), (mkRat (-1600) 3), 0, (mkRat (-1600) 3), (mkRat 1600 3)]
/-- Rational coefficient vector 34 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow34 : Fin 9 → ℚ := ![(mkRat (-1441) 6), (mkRat 253 2), (mkRat 2959 6), (mkRat 253 2), (mkRat (-1441) 6), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2), (mkRat (-1441) 6)]
/-- Rational coefficient vector 35 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow35 : Fin 9 → ℚ := ![(mkRat 1703 6), (mkRat (-3497) 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6)]
/-- Rational coefficient vector 36 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow36 : Fin 9 → ℚ := ![(mkRat (-1048) 3), (mkRat 2152 3), 184, 184, 184, (mkRat (-1048) 3), 184, (mkRat (-1048) 3), 184]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 37). -/
noncomputable def coordinateRow37 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 117 1000), (mkRat 19 125), (mkRat 31 200), (mkRat 193 1000), (mkRat 231 1000)]
/-- Rational coefficient vector 38 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow38 : Fin 9 → ℚ := ![0, (mkRat (-800) 3), (mkRat 800 3), 0, (mkRat (-800) 3), 0, (mkRat 800 3), (mkRat 800 3), (mkRat (-800) 3)]
/-- Rational coefficient vector 39 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow39 : Fin 9 → ℚ := ![0, (mkRat 1000 3), (mkRat (-1000) 3), 0, (mkRat 1000 3), (mkRat (-1000) 3), 0, (mkRat (-1000) 3), (mkRat 1000 3)]
/-- Rational coefficient vector 40 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow40 : Fin 9 → ℚ := ![0, (mkRat (-1300) 3), (mkRat 1300 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 41 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow41 : Fin 9 → ℚ := ![(mkRat 655 3), -115, (mkRat (-1345) 3), -115, (mkRat 655 3), -115, -115, -115, (mkRat 655 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 42). -/
noncomputable def coordinateRow42 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 303 2600), (mkRat 2 13), (mkRat 2 13), (mkRat 497 2600), (mkRat 297 1300)]
/-- Rational coefficient vector 43 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow43 : Fin 9 → ℚ := ![(mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2)]
/-- Rational coefficient vector 44 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow44 : Fin 9 → ℚ := ![(mkRat (-1703) 6), (mkRat 3497 6), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 299 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 45). -/
noncomputable def coordinateRow45 : Fin 9 → ℚ := ![(mkRat 37 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 117 1000), (mkRat 77 500), (mkRat 77 500), (mkRat 191 1000), (mkRat 23 100)]
/-- Rational coefficient vector 46 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow46 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1600) 3), (mkRat 1600 3), 0, 0]
/-- Rational coefficient vector 47 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow47 : Fin 9 → ℚ := ![(mkRat (-655) 2), (mkRat 1345 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat 345 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 48). -/
noncomputable def coordinateRow48 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 71 600), (mkRat 23 150), (mkRat 23 150), (mkRat 23 120), (mkRat 23 100)]
/-- Rational coefficient vector 49 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow49 : Fin 9 → ℚ := ![0, 0, (mkRat 700 3), 0, 0, 0, 0, (mkRat 700 3), (mkRat (-700) 3)]
/-- Rational coefficient vector 50 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow50 : Fin 9 → ℚ := ![0, 300, -300, 0, 300, 0, -300, -300, 300]
/-- Rational coefficient vector 51 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow51 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0]
/-- Rational coefficient vector 52 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow52 : Fin 9 → ℚ := ![(mkRat 655 3), (mkRat (-1345) 3), -115, -115, -115, -115, (mkRat 655 3), (mkRat 655 3), -115]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 53). -/
noncomputable def coordinateRow53 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 150), (mkRat 47 300), (mkRat 23 120), (mkRat 23 100)]
/-- Rational coefficient vector 54 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow54 : Fin 9 → ℚ := ![(mkRat 524 3), (mkRat 524 3), -92, -92, (mkRat 524 3), (mkRat 524 3), -92, -92, -92]
/-- Rational coefficient vector 55 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow55 : Fin 9 → ℚ := ![0, -300, 0, 0, -300, 0, 300, 0, 0]
/-- Rational coefficient vector 56 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow56 : Fin 9 → ℚ := ![0, (mkRat 800 3), 0, 0, (mkRat 800 3), (mkRat (-800) 3), 0, 0, 0]
/-- Rational coefficient vector 57 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow57 : Fin 9 → ℚ := ![(mkRat 524 3), -92, -92, -92, (mkRat 524 3), -92, -92, (mkRat 524 3), -92]
/-- Rational coefficient vector 58 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow58 : Fin 9 → ℚ := ![0, 0, (mkRat 800 3), 0, 0, 0, 0, (mkRat 800 3), (mkRat (-800) 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 59). -/
noncomputable def coordinateRow59 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 57 500), (mkRat 31 200), (mkRat 31 200), (mkRat 193 1000), (mkRat 231 1000)]
/-- Rational coefficient vector 60 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow60 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -300, 300, 0, 0]
/-- Rational coefficient vector 61 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow61 : Fin 9 → ℚ := ![0, (mkRat (-1000) 3), 0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0]
/-- Rational coefficient vector 62 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow62 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 63 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow63 : Fin 9 → ℚ := ![(mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 64). -/
noncomputable def coordinateRow64 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 89 2200), (mkRat 51 440), (mkRat 169 1100), (mkRat 169 1100), (mkRat 421 2200), (mkRat 51 220)]
/-- Rational coefficient vector 65 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow65 : Fin 9 → ℚ := ![0, 0, 0, 300, 0, 0, 0, 300, -300]
/-- Rational coefficient vector 66 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow66 : Fin 9 → ℚ := ![0, 0, (mkRat (-1100) 3), 0, 0, 0, 0, (mkRat (-1100) 3), (mkRat 1100 3)]
/-- Rational coefficient vector 67 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow67 : Fin 9 → ℚ := ![0, (mkRat 1000 3), 0, 0, (mkRat 1000 3), (mkRat (-1000) 3), 0, 0, 0]
/-- Rational coefficient vector 68 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow68 : Fin 9 → ℚ := ![(mkRat 655 3), -115, -115, -115, (mkRat 655 3), -115, -115, (mkRat 655 3), -115]
/-- Rational coefficient vector 69 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow69 : Fin 9 → ℚ := ![0, 300, 0, 0, 300, 0, -300, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 70). -/
noncomputable def coordinateRow70 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 23 120), (mkRat 7 30)]
/-- Rational coefficient vector 71 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow71 : Fin 9 → ℚ := ![(mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2)]
/-- Rational coefficient vector 72 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow72 : Fin 9 → ℚ := ![0, 0, 0, -300, 0, 0, 0, -300, 300]
/-- Rational coefficient vector 73 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow73 : Fin 9 → ℚ := ![0, 0, (mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 74 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow74 : Fin 9 → ℚ := ![0, -1, 0, 0, -1, 0, 1, 0, 0]
/-- Rational coefficient vector 75 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow75 : Fin 9 → ℚ := ![0, 1, -1, 0, 1, -1, 0, -1, 1]
/-- Rational coefficient vector 76 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow76 : Fin 9 → ℚ := ![131, -269, -69, -69, 131, -69, -69, -69, 131]
/-- Rational coefficient vector 77 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow77 : Fin 9 → ℚ := ![0, 0, 0, 0, 1, -1, 0, -1, 1]
/-- Rational coefficient vector 78 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow78 : Fin 9 → ℚ := ![0, 0, -1, 0, 0, 0, 0, -1, 1]
/-- Rational coefficient vector 79 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow79 : Fin 9 → ℚ := ![0, 1, -1, 0, 1, 0, -1, -1, 1]
/-- Rational coefficient vector 80 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow80 : Fin 9 → ℚ := ![0, 0, 0, -1, 0, 0, 0, -1, 1]
/-- Rational coefficient vector 81 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow81 : Fin 9 → ℚ := ![-131, 269, 69, 69, 69, 69, -131, -131, 69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 82). -/
noncomputable def coordinateRow82 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 19 150), (mkRat 19 150), (mkRat 19 150), (mkRat 69 400), (mkRat 317 1200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 83). -/
noncomputable def coordinateRow83 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 93 700), (mkRat 93 700), (mkRat 93 700), (mkRat 47 280), (mkRat 359 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 84). -/
noncomputable def coordinateRow84 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 11 80), (mkRat 69 400), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 85). -/
noncomputable def coordinateRow85 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 83 2000), (mkRat 83 2000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 179 1000), (mkRat 131 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 86). -/
noncomputable def coordinateRow86 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 151 3200), (mkRat 151 3200), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 87). -/
noncomputable def coordinateRow87 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 41 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 88). -/
noncomputable def coordinateRow88 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 173 1400), (mkRat 93 700), (mkRat 93 700), (mkRat 31 175), (mkRat 359 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 89). -/
noncomputable def coordinateRow89 : Fin 9 → ℚ := ![(mkRat 59 1500), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 750), (mkRat 131 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 90). -/
noncomputable def coordinateRow90 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 150), (mkRat 241 1800), (mkRat 241 1800), (mkRat 317 1800), (mkRat 469 1800)]
/-- Rational coefficient vector 91 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow91 : Fin 9 → ℚ := ![(mkRat 786 13), (mkRat 786 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat 786 13)]
/-- Rational coefficient vector 92 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow92 : Fin 9 → ℚ := ![(mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 93 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow93 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0]
/-- Rational coefficient vector 94 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow94 : Fin 9 → ℚ := ![(mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-690) 13)]
/-- Rational coefficient vector 95 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow95 : Fin 9 → ℚ := ![0, (mkRat (-3200) 13), (mkRat 3200 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 96 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow96 : Fin 9 → ℚ := ![0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 97 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow97 : Fin 9 → ℚ := ![(mkRat (-3000) 13), (mkRat 3000 13), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 98). -/
noncomputable def coordinateRow98 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 13 100), (mkRat 13 100), (mkRat 13 100), (mkRat 7 40), (mkRat 13 50)]
/-- Rational coefficient vector 99 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow99 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1400) 13), (mkRat 1400 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 100). -/
noncomputable def coordinateRow100 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 83 2000), (mkRat 6 125), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 69 400), (mkRat 131 500)]
/-- Rational coefficient vector 101 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow101 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1800) 13), (mkRat 1800 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 102). -/
noncomputable def coordinateRow102 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 179 4000), (mkRat 179 4000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 69 400), (mkRat 131 500)]
/-- Rational coefficient vector 103 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow103 : Fin 9 → ℚ := ![0, 0, (mkRat (-2000) 13), (mkRat 2000 13), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 104). -/
noncomputable def coordinateRow104 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 289 1600), (mkRat 207 800)]
/-- Rational coefficient vector 105 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow105 : Fin 9 → ℚ := ![-200, 200, 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 106). -/
noncomputable def coordinateRow106 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 359 2800), (mkRat 359 2800), (mkRat 93 700), (mkRat 31 175), (mkRat 359 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 107). -/
noncomputable def coordinateRow107 : Fin 9 → ℚ := ![(mkRat 159 3800), (mkRat 43 950), (mkRat 43 950), (mkRat 43 950), (mkRat 49 380), (mkRat 49 380), (mkRat 503 3800), (mkRat 331 1900), (mkRat 49 190)]
/-- Rational coefficient vector 108 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow108 : Fin 9 → ℚ := ![(mkRat (-552) 13), (mkRat (-2152) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13)]
/-- Rational coefficient vector 109 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow109 : Fin 9 → ℚ := ![(mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat 496 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat 496 13)]
/-- Rational coefficient vector 110 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow110 : Fin 9 → ℚ := ![(mkRat (-3800) 13), (mkRat 3800 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 111 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow111 : Fin 9 → ℚ := ![-269, -69, -69, -69, -69, 131, -69, -69, 131]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 112). -/
noncomputable def coordinateRow112 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 13 100), (mkRat 13 100), (mkRat 13 100), (mkRat 7 40), (mkRat 51 200)]
/-- Rational coefficient vector 113 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow113 : Fin 9 → ℚ := ![(mkRat 434 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 434 13), (mkRat 434 13), (mkRat 434 13), (mkRat (-966) 13), (mkRat 434 13)]
/-- Rational coefficient vector 114 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow114 : Fin 9 → ℚ := ![69, 269, 69, 69, 69, 69, -131, 69, -131]
/-- Rational coefficient vector 115 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow115 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-3800) 13), (mkRat 3800 13), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 116). -/
noncomputable def coordinateRow116 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 1 25), (mkRat 3 40), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 19 100), (mkRat 27 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 117). -/
noncomputable def coordinateRow117 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 9 80), (mkRat 93 800), (mkRat 93 800), (mkRat 31 160), (mkRat 107 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 118). -/
noncomputable def coordinateRow118 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 71 600), (mkRat 23 120), (mkRat 161 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 119). -/
noncomputable def coordinateRow119 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 93 800), (mkRat 93 800), (mkRat 93 800), (mkRat 19 100), (mkRat 107 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 120). -/
noncomputable def coordinateRow120 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 1 24), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 120), (mkRat 161 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 121). -/
noncomputable def coordinateRow121 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 1 25), (mkRat 1 25), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 77 400), (mkRat 107 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 122). -/
noncomputable def coordinateRow122 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 39 200), (mkRat 161 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 123). -/
noncomputable def coordinateRow123 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 83 1100), (mkRat 51 440), (mkRat 51 440), (mkRat 51 440), (mkRat 427 2200), (mkRat 593 2200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 124). -/
noncomputable def coordinateRow124 : Fin 9 → ℚ := ![(mkRat 5 136), (mkRat 131 3400), (mkRat 131 3400), (mkRat 131 1700), (mkRat 393 3400), (mkRat 393 3400), (mkRat 393 3400), (mkRat 131 680), (mkRat 917 3400)]
/-- Rational coefficient vector 125 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow125 : Fin 9 → ℚ := ![131, 131, -69, -69, -69, -69, -69, -69, 131]
/-- Rational coefficient vector 126 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow126 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3), 0, 0, 0]
/-- Rational coefficient vector 127 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow127 : Fin 9 → ℚ := ![(mkRat 524 3), -92, -92, (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, -92]
/-- Rational coefficient vector 128 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow128 : Fin 9 → ℚ := ![0, -300, 300, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow129 : Fin 9 → ℚ := ![-262, 538, 138, -262, 138, 138, 138, 138, -262]
/-- Rational coefficient vector 130 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow130 : Fin 9 → ℚ := ![(mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 131). -/
noncomputable def coordinateRow131 : Fin 9 → ℚ := ![(mkRat 37 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 39 500), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 193 1000), (mkRat 269 1000)]
/-- Rational coefficient vector 132 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow132 : Fin 9 → ℚ := ![(mkRat (-1700) 3), 0, 0, (mkRat (-1700) 3), 0, (mkRat 1700 3), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 133). -/
noncomputable def coordinateRow133 : Fin 9 → ℚ := ![(mkRat 13 350), (mkRat 11 280), (mkRat 11 280), (mkRat 107 1400), (mkRat 81 700), (mkRat 81 700), (mkRat 81 700), (mkRat 269 1400), (mkRat 47 175)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 134). -/
noncomputable def coordinateRow134 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 1 25), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 77 400), (mkRat 27 100)]
/-- Rational coefficient vector 135 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow135 : Fin 9 → ℚ := ![(mkRat (-393) 2), (mkRat 207 2), (mkRat 807 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2)]
/-- Rational coefficient vector 136 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow136 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 137 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow137 : Fin 9 → ℚ := ![0, (mkRat (-1100) 3), 0, (mkRat (-1100) 3), 0, (mkRat 1100 3), 0, 0, 0]
/-- Rational coefficient vector 138 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow138 : Fin 9 → ℚ := ![262, -538, -138, 262, -138, -138, -138, -138, 262]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 139). -/
noncomputable def coordinateRow139 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 39 500), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 193 1000), (mkRat 267 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 140). -/
noncomputable def coordinateRow140 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 2 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 120), (mkRat 161 600)]
/-- Rational coefficient vector 141 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow141 : Fin 9 → ℚ := ![-92, -92, -92, -92, (mkRat 524 3), (mkRat 1324 3), -92, -92, -92]
/-- Rational coefficient vector 142 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow142 : Fin 9 → ℚ := ![-400, 400, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 143 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow143 : Fin 9 → ℚ := ![-207, -207, -207, -207, 93, 93, -207, 93, 93]
/-- Rational coefficient vector 144 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow144 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 145 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow145 : Fin 9 → ℚ := ![300, 0, 0, 300, 0, -300, 0, 0, 0]
/-- Rational coefficient vector 146 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow146 : Fin 9 → ℚ := ![(mkRat (-1345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 147). -/
noncomputable def coordinateRow147 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 43 550), (mkRat 51 440), (mkRat 51 440), (mkRat 51 440), (mkRat 421 2200), (mkRat 593 2200)]
/-- Rational coefficient vector 148 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow148 : Fin 9 → ℚ := ![0, 0, (mkRat 800 3), 0, (mkRat 800 3), (mkRat 800 3), 0, 0, (mkRat (-800) 3)]
/-- Rational coefficient vector 149 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow149 : Fin 9 → ℚ := ![0, 300, 0, 300, 0, -300, 0, 0, 0]
/-- Rational coefficient vector 150 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow150 : Fin 9 → ℚ := ![0, -400, 400, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 151 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow151 : Fin 9 → ℚ := ![(mkRat 1441 6), (mkRat (-253) 2), (mkRat (-2959) 6), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 152). -/
noncomputable def coordinateRow152 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 183 1600), (mkRat 183 1600), (mkRat 93 800), (mkRat 31 160), (mkRat 107 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 153). -/
noncomputable def coordinateRow153 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 43 1100), (mkRat 43 1100), (mkRat 43 550), (mkRat 63 550), (mkRat 63 550), (mkRat 51 440), (mkRat 53 275), (mkRat 59 220)]
/-- Rational coefficient vector 154 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow154 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 155 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow155 : Fin 9 → ℚ := ![0, 400, 0, 0, 400, 400, 0, 0, -400]
/-- Rational coefficient vector 156 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow156 : Fin 9 → ℚ := ![(mkRat 2152 3), 184, 184, 184, 184, (mkRat (-1048) 3), 184, 184, (mkRat (-1048) 3)]
/-- Rational coefficient vector 157 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow157 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 158 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow158 : Fin 9 → ℚ := ![253, 253, 253, 253, (mkRat (-1441) 3), (mkRat (-3641) 3), 253, 253, 253]
/-- Rational coefficient vector 159 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow159 : Fin 9 → ℚ := ![0, 0, 300, 0, 300, 300, 0, 0, -300]
/-- Rational coefficient vector 160 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow160 : Fin 9 → ℚ := ![(mkRat (-1345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat 1655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 161). -/
noncomputable def coordinateRow161 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 29 760), (mkRat 151 3800), (mkRat 37 475), (mkRat 87 760), (mkRat 87 760), (mkRat 441 3800), (mkRat 731 3800), (mkRat 1021 3800)]
/-- Rational coefficient vector 162 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow162 : Fin 9 → ℚ := ![(mkRat (-2200) 3), (mkRat 2200 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 163 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow163 : Fin 9 → ℚ := ![(mkRat 5111 6), (mkRat (-2489) 6), (mkRat 437 2), (mkRat 437 2), (mkRat (-2489) 6), (mkRat (-6289) 6), (mkRat 437 2), (mkRat 437 2), (mkRat 437 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 164). -/
noncomputable def coordinateRow164 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 57 500), (mkRat 117 1000), (mkRat 117 1000), (mkRat 193 1000), (mkRat 269 1000)]
/-- Rational coefficient vector 165 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow165 : Fin 9 → ℚ := ![(mkRat 524 3), (mkRat 524 3), -92, (mkRat 524 3), -92, -92, -92, (mkRat 524 3), -92]
/-- Rational coefficient vector 166 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow166 : Fin 9 → ℚ := ![(mkRat (-655) 3), (mkRat (-655) 3), 115, (mkRat (-655) 3), (mkRat (-655) 3), (mkRat 1345 3), 115, (mkRat (-655) 3), 115]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 167). -/
noncomputable def coordinateRow167 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 120), (mkRat 163 600)]
/-- Rational coefficient vector 168 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow168 : Fin 9 → ℚ := ![131, 131, 131, -69, 131, 131, -69, -69, -69]
/-- Rational coefficient vector 169 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow169 : Fin 9 → ℚ := ![0, 0, -300, 0, -300, -300, 0, 0, 300]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 170). -/
noncomputable def coordinateRow170 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 183 1600), (mkRat 183 1600), (mkRat 93 800), (mkRat 307 1600), (mkRat 431 1600)]
/-- Rational coefficient vector 171 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow171 : Fin 9 → ℚ := ![0, (mkRat (-1900) 3), (mkRat 1900 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 172 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow172 : Fin 9 → ℚ := ![(mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2)]
/-- Rational coefficient vector 173 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow173 : Fin 9 → ℚ := ![-131, -131, 69, -131, -131, 269, 69, -131, 69]
/-- Rational coefficient vector 174 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow174 : Fin 9 → ℚ := ![0, 1, 0, 1, 0, -1, 0, 0, 0]
/-- Rational coefficient vector 175 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow175 : Fin 9 → ℚ := ![0, 0, -1, 0, -1, -1, 0, 0, 1]
/-- Rational coefficient vector 176 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow176 : Fin 9 → ℚ := ![-131, 269, 269, 69, 69, -131, 69, 69, -131]
/-- Rational coefficient vector 177 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow177 : Fin 9 → ℚ := ![-131, 269, 69, 69, -131, -331, 69, 69, 69]
/-- Rational coefficient vector 178 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow178 : Fin 9 → ℚ := ![0, -1, 0, 0, -1, -1, 0, 0, 1]
/-- Rational coefficient vector 179 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow179 : Fin 9 → ℚ := ![269, -131, 69, 69, -131, -331, 69, 69, 69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 180). -/
noncomputable def coordinateRow180 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 350), (mkRat 31 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 181). -/
noncomputable def coordinateRow181 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 19 100), (mkRat 22 75)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 182). -/
noncomputable def coordinateRow182 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 79 700), (mkRat 69 350), (mkRat 207 700)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 183). -/
noncomputable def coordinateRow183 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 89 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 350), (mkRat 207 700)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 184). -/
noncomputable def coordinateRow184 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 11 200), (mkRat 11 200), (mkRat 1 10), (mkRat 1 10), (mkRat 1 10), (mkRat 1 5), (mkRat 3 10)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 185). -/
noncomputable def coordinateRow185 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 37 175), (mkRat 207 700)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 186). -/
noncomputable def coordinateRow186 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 13 150), (mkRat 31 300), (mkRat 31 300), (mkRat 31 150), (mkRat 22 75)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 187). -/
noncomputable def coordinateRow187 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 19 200), (mkRat 19 200), (mkRat 31 300), (mkRat 31 150), (mkRat 22 75)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 188). -/
noncomputable def coordinateRow188 : Fin 9 → ℚ := ![(mkRat 221 4600), (mkRat 241 4600), (mkRat 241 4600), (mkRat 241 4600), (mkRat 221 2300), (mkRat 221 2300), (mkRat 241 2300), (mkRat 231 1150), (mkRat 683 2300)]
/-- Rational coefficient vector 189 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow189 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20)]
/-- Rational coefficient vector 190 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow190 : Fin 9 → ℚ := ![(mkRat 393 10), (mkRat 393 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10)]
/-- Rational coefficient vector 191 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow191 : Fin 9 → ℚ := ![0, -70, -70, 0, 0, 0, 70, 0, 0]
/-- Rational coefficient vector 192 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow192 : Fin 9 → ℚ := ![0, 0, -70, 70, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 193 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow193 : Fin 9 → ℚ := ![0, -100, 100, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 194 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow194 : Fin 9 → ℚ := ![(mkRat (-1883) 20), (mkRat 917 20), (mkRat (-1883) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-483) 20)]
/-- Rational coefficient vector 195 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow195 : Fin 9 → ℚ := ![0, 0, 0, 0, -60, 60, 0, 0, 0]
/-- Rational coefficient vector 196 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow196 : Fin 9 → ℚ := ![-230, 230, 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 197). -/
noncomputable def coordinateRow197 : Fin 9 → ℚ := ![(mkRat 111 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 1300), (mkRat 131 1300), (mkRat 131 1300), (mkRat 131 650), (mkRat 393 1300)]
/-- Rational coefficient vector 198 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow198 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-483) 20)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 199). -/
noncomputable def coordinateRow199 : Fin 9 → ℚ := ![(mkRat 29 600), (mkRat 29 600), (mkRat 11 200), (mkRat 11 200), (mkRat 29 300), (mkRat 29 300), (mkRat 31 300), (mkRat 1 5), (mkRat 89 300)]
/-- Rational coefficient vector 200 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow200 : Fin 9 → ℚ := ![(mkRat (-269) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat 131 2), (mkRat 131 2), (mkRat (-69) 2), (mkRat 131 2), (mkRat (-69) 2)]
/-- Rational coefficient vector 201 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow201 : Fin 9 → ℚ := ![(mkRat 393 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat 393 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat 393 5), (mkRat (-207) 5)]
/-- Rational coefficient vector 202 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow202 : Fin 9 → ℚ := ![(mkRat 807 4), (mkRat (-393) 4), (mkRat 807 4), (mkRat 207 4), (mkRat (-393) 4), (mkRat (-393) 4), (mkRat 207 4), (mkRat (-393) 4), (mkRat 207 4)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 203). -/
noncomputable def coordinateRow203 : Fin 9 → ℚ := ![(mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 19 200), (mkRat 43 400), (mkRat 43 400), (mkRat 81 400), (mkRat 119 400)]
/-- Rational coefficient vector 204 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow204 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -70, 70, 0, 0]
/-- Rational coefficient vector 205 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow205 : Fin 9 → ℚ := ![0, -80, -80, 0, 0, 80, 0, 0, 0]
/-- Rational coefficient vector 206 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow206 : Fin 9 → ℚ := ![-130, 130, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 207 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow207 : Fin 9 → ℚ := ![0, 0, 0, 0, -80, 80, 0, 0, 0]
/-- Rational coefficient vector 208 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow208 : Fin 9 → ℚ := ![0, -90, -90, 0, 90, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 209). -/
noncomputable def coordinateRow209 : Fin 9 → ℚ := ![(mkRat 117 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 107 1100), (mkRat 107 1100), (mkRat 107 1100), (mkRat 56 275), (mkRat 321 1100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 210). -/
noncomputable def coordinateRow210 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 79 1400), (mkRat 79 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 350), (mkRat 207 700)]
/-- Rational coefficient vector 211 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow211 : Fin 9 → ℚ := ![(mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat 393 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10)]
/-- Rational coefficient vector 212 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow212 : Fin 9 → ℚ := ![(mkRat 1441 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat 1441 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat 1441 20), (mkRat (-759) 20)]
/-- Rational coefficient vector 213 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow213 : Fin 9 → ℚ := ![300, -300, 0, 0, 0, -150, 150, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 214). -/
noncomputable def coordinateRow214 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 227 4200), (mkRat 227 4200), (mkRat 227 4200), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 350), (mkRat 207 700)]
/-- Rational coefficient vector 215 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow215 : Fin 9 → ℚ := ![-210, 210, 0, 0, 0, 105, -105, 0, 0]
/-- Rational coefficient vector 216 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow216 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -115, 115, 0, 0]
/-- Rational coefficient vector 217 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow217 : Fin 9 → ℚ := ![0, 110, 110, 0, 0, 0, -110, 0, 0]
/-- Rational coefficient vector 218 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow218 : Fin 9 → ℚ := ![(mkRat 393 5), (mkRat (-807) 5), (mkRat (-807) 5), (mkRat (-207) 5), (mkRat 393 5), (mkRat (-207) 5), (mkRat 393 5), (mkRat 393 5), (mkRat (-207) 5)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 219). -/
noncomputable def coordinateRow219 : Fin 9 → ℚ := ![(mkRat 117 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 107 1100), (mkRat 107 1100), (mkRat 107 1100), (mkRat 107 550), (mkRat 331 1100)]
/-- Rational coefficient vector 220 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow220 : Fin 9 → ℚ := ![(mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat 217 10), (mkRat 217 10), (mkRat (-483) 10), (mkRat 217 10), (mkRat 217 10)]
/-- Rational coefficient vector 221 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow221 : Fin 9 → ℚ := ![(mkRat 2959 20), (mkRat 759 20), (mkRat 759 20), (mkRat 759 20), (mkRat (-1441) 20), (mkRat (-1441) 20), (mkRat 759 20), (mkRat (-1441) 20), (mkRat 759 20)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 222). -/
noncomputable def coordinateRow222 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 19 200), (mkRat 19 200), (mkRat 31 300), (mkRat 119 600), (mkRat 181 600)]
/-- Rational coefficient vector 223 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow223 : Fin 9 → ℚ := ![0, -150, 150, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 224 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow224 : Fin 9 → ℚ := ![(mkRat 807 5), (mkRat 207 5), (mkRat 207 5), (mkRat 207 5), (mkRat (-393) 5), (mkRat (-393) 5), (mkRat 207 5), (mkRat (-393) 5), (mkRat 207 5)]
/-- Rational coefficient vector 225 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow225 : Fin 9 → ℚ := ![0, 1, 1, 0, 0, 0, -1, 0, 0]
/-- Rational coefficient vector 226 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow226 : Fin 9 → ℚ := ![0, -1, -1, 0, 0, 1, 0, 0, 0]
/-- Rational coefficient vector 227 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow227 : Fin 9 → ℚ := ![0, -1, -1, 0, 1, 0, 0, 0, 0]
/-- Rational coefficient vector 228 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow228 : Fin 9 → ℚ := ![131, -269, -269, -69, 131, -69, 131, 131, -69]
/-- Rational coefficient vector 229 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow229 : Fin 9 → ℚ := ![-2, 2, 0, 0, 0, 1, -1, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 230). -/
noncomputable def coordinateRow230 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 51 440), (mkRat 51 440), (mkRat 51 440), (mkRat 51 220), (mkRat 593 2200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 231). -/
noncomputable def coordinateRow231 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 57 500), (mkRat 117 1000), (mkRat 117 1000), (mkRat 231 1000), (mkRat 269 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 232). -/
noncomputable def coordinateRow232 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 93 800), (mkRat 93 800), (mkRat 93 800), (mkRat 183 800), (mkRat 107 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 233). -/
noncomputable def coordinateRow233 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 1 24), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 100), (mkRat 161 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 234). -/
noncomputable def coordinateRow234 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 1 25), (mkRat 1 25), (mkRat 1 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 100), (mkRat 27 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 235). -/
noncomputable def coordinateRow235 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 1 25), (mkRat 1 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 100), (mkRat 27 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 236). -/
noncomputable def coordinateRow236 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 159 1400), (mkRat 159 1400), (mkRat 33 280), (mkRat 81 350), (mkRat 373 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 237). -/
noncomputable def coordinateRow237 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 100), (mkRat 163 600)]
/-- Rational coefficient vector 238 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow238 : Fin 9 → ℚ := ![(mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2)]
/-- Rational coefficient vector 239 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow239 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0]
/-- Rational coefficient vector 240 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow240 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 241). -/
noncomputable def coordinateRow241 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 1 25), (mkRat 1 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 100), (mkRat 53 200)]
/-- Rational coefficient vector 242 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow242 : Fin 9 → ℚ := ![131, 131, 131, -69, -69, 131, -269, 131, -69]
/-- Rational coefficient vector 243 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow243 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-700) 3), (mkRat 700 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 244). -/
noncomputable def coordinateRow244 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 9 80), (mkRat 93 800), (mkRat 93 800), (mkRat 93 400), (mkRat 107 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 245). -/
noncomputable def coordinateRow245 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 29 120), (mkRat 29 120)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 246). -/
noncomputable def coordinateRow246 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 89 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 280), (mkRat 69 280)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 247). -/
noncomputable def coordinateRow247 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 71 280), (mkRat 71 280)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 248). -/
noncomputable def coordinateRow248 : Fin 9 → ℚ := ![(mkRat 117 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 107 1100), (mkRat 107 1100), (mkRat 107 1100), (mkRat 109 440), (mkRat 109 440)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 249). -/
noncomputable def coordinateRow249 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 11 200), (mkRat 11 200), (mkRat 11 200), (mkRat 1 10), (mkRat 1 10), (mkRat 1 10), (mkRat 49 200), (mkRat 49 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 250). -/
noncomputable def coordinateRow250 : Fin 9 → ℚ := ![(mkRat 97 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 107 1100), (mkRat 107 1100), (mkRat 117 1100), (mkRat 109 440), (mkRat 109 440)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 251). -/
noncomputable def coordinateRow251 : Fin 9 → ℚ := ![(mkRat 29 600), (mkRat 29 600), (mkRat 11 200), (mkRat 11 200), (mkRat 29 300), (mkRat 29 300), (mkRat 31 300), (mkRat 149 600), (mkRat 149 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 252). -/
noncomputable def coordinateRow252 : Fin 9 → ℚ := ![(mkRat 19 400), (mkRat 19 400), (mkRat 43 800), (mkRat 43 800), (mkRat 19 200), (mkRat 81 800), (mkRat 81 800), (mkRat 1 4), (mkRat 1 4)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 253). -/
noncomputable def coordinateRow253 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 280), (mkRat 73 280)]
/-- Rational coefficient vector 254 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow254 : Fin 9 → ℚ := ![(mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat 917 10), (mkRat (-483) 10)]
/-- Rational coefficient vector 255 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow255 : Fin 9 → ℚ := ![110, 110, 0, 0, -110, 0, 0, 0, 0]
/-- Rational coefficient vector 256 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow256 : Fin 9 → ℚ := ![-100, 0, 100, 0, 100, 0, -100, 0, 0]
/-- Rational coefficient vector 257 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow257 : Fin 9 → ℚ := ![0, -150, 150, 0, 150, -150, 0, 0, 0]
/-- Rational coefficient vector 258 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow258 : Fin 9 → ℚ := ![0, 0, 0, 0, -160, 160, 0, 0, 0]
/-- Rational coefficient vector 259 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow259 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, -70, 70]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 260). -/
noncomputable def coordinateRow260 : Fin 9 → ℚ := ![(mkRat 13 300), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 19 200), (mkRat 31 300), (mkRat 31 300), (mkRat 1 4), (mkRat 1 4)]
/-- Rational coefficient vector 261 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow261 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -110, 110, 0, 0]
/-- Rational coefficient vector 262 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow262 : Fin 9 → ℚ := ![0, 120, -120, 0, -120, 120, 0, 0, 0]
/-- Rational coefficient vector 263 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow263 : Fin 9 → ℚ := ![0, -160, 160, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 264). -/
noncomputable def coordinateRow264 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 79 1400), (mkRat 79 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 280), (mkRat 69 280)]
/-- Rational coefficient vector 265 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow265 : Fin 9 → ℚ := ![-100, 100, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 266 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow266 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -150, 150, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 267). -/
noncomputable def coordinateRow267 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 19 200), (mkRat 19 200), (mkRat 31 300), (mkRat 1 4), (mkRat 1 4)]
/-- Rational coefficient vector 268 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow268 : Fin 9 → ℚ := ![120, 0, -120, 0, -120, 0, 120, 0, 0]
/-- Rational coefficient vector 269 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow269 : Fin 9 → ℚ := ![-110, 110, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 270 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow270 : Fin 9 → ℚ := ![-110, 0, 110, 0, 110, -110, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 271). -/
noncomputable def coordinateRow271 : Fin 9 → ℚ := ![(mkRat 131 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 121 1300), (mkRat 131 1300), (mkRat 131 1300), (mkRat 131 520), (mkRat 131 520)]
/-- Rational coefficient vector 272 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow272 : Fin 9 → ℚ := ![-120, 120, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 273 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow273 : Fin 9 → ℚ := ![130, 0, -130, 0, -130, 130, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 274). -/
noncomputable def coordinateRow274 : Fin 9 → ℚ := ![(mkRat 159 3400), (mkRat 159 3400), (mkRat 179 3400), (mkRat 179 3400), (mkRat 169 1700), (mkRat 169 1700), (mkRat 169 1700), (mkRat 171 680), (mkRat 171 680)]
/-- Rational coefficient vector 275 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow275 : Fin 9 → ℚ := ![(mkRat 917 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat 917 10), (mkRat (-483) 10)]
/-- Rational coefficient vector 276 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow276 : Fin 9 → ℚ := ![0, 100, 100, 0, 0, 0, -100, 0, 0]
/-- Rational coefficient vector 277 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow277 : Fin 9 → ℚ := ![-120, 0, -120, 0, 0, 120, 0, 0, 0]
/-- Rational coefficient vector 278 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow278 : Fin 9 → ℚ := ![160, 0, 160, 0, -160, 0, 0, 0, 0]
/-- Rational coefficient vector 279 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow279 : Fin 9 → ℚ := ![-170, -170, 0, 0, 170, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 280). -/
noncomputable def coordinateRow280 : Fin 9 → ℚ := ![(mkRat 111 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 1300), (mkRat 131 1300), (mkRat 131 1300), (mkRat 131 520), (mkRat 131 520)]
/-- Rational coefficient vector 281 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow281 : Fin 9 → ℚ := ![0, 0, 0, 0, -120, 120, 0, 0, 0]
/-- Rational coefficient vector 282 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow282 : Fin 9 → ℚ := ![-130, 0, -130, 0, 130, 0, 0, 0, 0]
/-- Rational coefficient vector 283 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow283 : Fin 9 → ℚ := ![0, -170, 170, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 284 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow284 : Fin 9 → ℚ := ![150, 0, 150, 0, 0, -150, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 285). -/
noncomputable def coordinateRow285 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 79 700), (mkRat 69 280), (mkRat 69 280)]
/-- Rational coefficient vector 286 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow286 : Fin 9 → ℚ := ![0, 110, 110, 0, 0, -110, 0, 0, 0]
/-- Rational coefficient vector 287 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow287 : Fin 9 → ℚ := ![120, 120, 0, 0, -120, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 14 (vector 288). -/
noncomputable def coordinateRow288 : Fin 9 → ℚ := ![(mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 19 200), (mkRat 43 400), (mkRat 43 400), (mkRat 1 4), (mkRat 1 4)]
/-- Rational coefficient vector 289 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow289 : Fin 9 → ℚ := ![1, 0, -1, 0, -1, 0, 1, 0, 0]
/-- Rational coefficient vector 290 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow290 : Fin 9 → ℚ := ![0, -1, -1, 0, 0, 0, 1, 0, 0]
/-- Rational coefficient vector 291 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow291 : Fin 9 → ℚ := ![1, 0, -1, 0, -1, 1, 0, 0, 0]
/-- Rational coefficient vector 292 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow292 : Fin 9 → ℚ := ![1, 0, 1, 0, 0, -1, 0, 0, 0]
/-- Rational coefficient vector 293 for linear forms on the atom exponents in the 9-atom cover, part 14. -/
noncomputable def coordinateRow293 : Fin 9 → ℚ := ![-1, 0, -1, 0, 1, 0, 0, 0, 0]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex0 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow15, coordinateRow16, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex1 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow19, coordinateRow20, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex2 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow22, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow23, coordinateRow24, coordinateRow25, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex3 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow26, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow27, coordinateRow14, coordinateRow28, coordinateRow29, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex4 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow26, coordinateRow8, coordinateRow30],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow27, coordinateRow14, coordinateRow31, coordinateRow32, coordinateRow33], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex5 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow22, coordinateRow8, coordinateRow30],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow27, coordinateRow34, coordinateRow35, coordinateRow32, coordinateRow36], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex6 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow37, coordinateRow22, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow38, coordinateRow39, coordinateRow40, coordinateRow25, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex7 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow37, coordinateRow22, coordinateRow8, coordinateRow30],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow38, coordinateRow41, coordinateRow40, coordinateRow32, coordinateRow36], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex8 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow42, coordinateRow26, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow43, coordinateRow14, coordinateRow44, ![0, 0, 0, 0, 0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0], coordinateRow29, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex9 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow42, coordinateRow26, coordinateRow8, coordinateRow30],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow43, coordinateRow14, coordinateRow44, ![0, 0, 0, 0, (mkRat (-1400) 3), 0, (mkRat 1400 3), (mkRat 1400 3), (mkRat (-1400) 3)], coordinateRow32, coordinateRow33], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex10 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow42, coordinateRow8, coordinateRow45, coordinateRow30],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow43, coordinateRow14, ![(mkRat (-1703) 6), (mkRat 3497 6), (mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6)], coordinateRow32, ![0, 0, 0, 0, 500, 0, -500, -500, 500], coordinateRow46], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex11 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow22, coordinateRow8, coordinateRow45, coordinateRow30],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow43, coordinateRow34, coordinateRow35, coordinateRow32, coordinateRow47, coordinateRow46], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex12 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow48, coordinateRow37, coordinateRow22, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow49, coordinateRow50, coordinateRow51, coordinateRow40, coordinateRow25, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex13 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow48, coordinateRow37, coordinateRow22, coordinateRow8, coordinateRow30],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow49, coordinateRow50, coordinateRow52, coordinateRow40, coordinateRow32, coordinateRow36], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex14 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow48, coordinateRow22, coordinateRow8, coordinateRow45, coordinateRow30],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow49, ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)], coordinateRow40, coordinateRow32, coordinateRow47, coordinateRow46], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex15 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow53, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow14, coordinateRow15, coordinateRow16, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 9-atom cover, part 14. -/
noncomputable def quadratureSimplex16 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow53, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow14, coordinateRow19, coordinateRow20, coordinateRow21], 0, []⟩

end LeanGoldbach.CubeRootNinePolytopePart14
