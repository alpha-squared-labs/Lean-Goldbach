/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootEightPolytopePart16

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 0). -/
def coordinateRow0 : Fin 8 → ℚ := ![(mkRat 7 200), (mkRat 41 1000), (mkRat 19 250), (mkRat 117 1000), (mkRat 117 1000), (mkRat 19 125), (mkRat 193 1000), (mkRat 269 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 1). -/
def coordinateRow1 : Fin 8 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 79 1000), (mkRat 57 500), (mkRat 57 500), (mkRat 31 200), (mkRat 193 1000), (mkRat 269 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 2). -/
def coordinateRow2 : Fin 8 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 3 40), (mkRat 23 200), (mkRat 23 200), (mkRat 31 200), (mkRat 19 100), (mkRat 27 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 3). -/
def coordinateRow3 : Fin 8 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 93 800), (mkRat 93 800), (mkRat 31 200), (mkRat 19 100), (mkRat 107 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 4). -/
def coordinateRow4 : Fin 8 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 159 1400), (mkRat 33 280), (mkRat 107 700), (mkRat 269 1400), (mkRat 373 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 5). -/
def coordinateRow5 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 200), (mkRat 71 600), (mkRat 23 150), (mkRat 23 120), (mkRat 161 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 6). -/
def coordinateRow6 : Fin 8 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 57 500), (mkRat 117 1000), (mkRat 31 200), (mkRat 193 1000), (mkRat 269 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 7). -/
def coordinateRow7 : Fin 8 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 1100), (mkRat 51 440), (mkRat 51 440), (mkRat 169 1100), (mkRat 427 2200), (mkRat 593 2200)]
/-- Rational coefficient vector 8 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow8 : Fin 8 → ℚ := ![(mkRat (-500) 3), (mkRat 500 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow9 : Fin 8 → ℚ := ![-115, -115, (mkRat 655 3), -115, -115, -115, -115, (mkRat 655 3)]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow10 : Fin 8 → ℚ := ![131, 131, -69, -69, -69, -69, -69, 131]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow11 : Fin 8 → ℚ := ![0, 0, 0, (mkRat 800 3), 0, (mkRat 800 3), 0, (mkRat (-800) 3)]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow12 : Fin 8 → ℚ := ![(mkRat 700 3), (mkRat 700 3), 0, 0, 0, 0, (mkRat 700 3), (mkRat (-700) 3)]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow13 : Fin 8 → ℚ := ![(mkRat (-655) 3), 115, (mkRat (-655) 3), (mkRat (-655) 3), 115, (mkRat 1345 3), 115, (mkRat (-655) 3)]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow14 : Fin 8 → ℚ := ![(mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 15). -/
def coordinateRow15 : Fin 8 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 117 1000), (mkRat 117 1000), (mkRat 19 125), (mkRat 193 1000), (mkRat 269 1000)]
/-- Rational coefficient vector 16 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow16 : Fin 8 → ℚ := ![-300, -300, 0, -300, 300, 0, -300, 300]
/-- Rational coefficient vector 17 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow17 : Fin 8 → ℚ := ![(mkRat 655 3), -115, (mkRat 655 3), (mkRat 655 3), -115, (mkRat (-1345) 3), -115, (mkRat 655 3)]
/-- Rational coefficient vector 18 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow18 : Fin 8 → ℚ := ![0, 0, (mkRat (-1100) 3), 0, 0, (mkRat 1100 3), (mkRat 1100 3), (mkRat (-1100) 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 19). -/
def coordinateRow19 : Fin 8 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 9 80), (mkRat 93 800), (mkRat 31 200), (mkRat 31 160), (mkRat 107 400)]
/-- Rational coefficient vector 20 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow20 : Fin 8 → ℚ := ![(mkRat 917 6), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-1883) 6), (mkRat (-161) 2), (mkRat 917 6)]
/-- Rational coefficient vector 21 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow21 : Fin 8 → ℚ := ![(mkRat (-1000) 3), (mkRat (-1000) 3), 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, (mkRat (-1000) 3), (mkRat 1000 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 22). -/
def coordinateRow22 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 39 200), (mkRat 161 600)]
/-- Rational coefficient vector 23 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow23 : Fin 8 → ℚ := ![300, 300, 0, 300, -300, 0, 300, -300]
/-- Rational coefficient vector 24 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow24 : Fin 8 → ℚ := ![(mkRat (-253) 2), (mkRat (-2959) 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 25). -/
def coordinateRow25 : Fin 8 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 93 800), (mkRat 93 800), (mkRat 121 800), (mkRat 31 160), (mkRat 107 400)]
/-- Rational coefficient vector 26 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow26 : Fin 8 → ℚ := ![0, 0, 0, (mkRat (-700) 3), (mkRat 700 3), 0, 0, 0]
/-- Rational coefficient vector 27 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow27 : Fin 8 → ℚ := ![-115, (mkRat (-1345) 3), -115, -115, (mkRat 655 3), -115, -115, (mkRat 655 3)]
/-- Rational coefficient vector 28 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow28 : Fin 8 → ℚ := ![0, 0, -300, 0, 0, 300, 300, -300]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 29). -/
def coordinateRow29 : Fin 8 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 81 700), (mkRat 81 700), (mkRat 107 700), (mkRat 269 1400), (mkRat 373 1400)]
/-- Rational coefficient vector 30 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow30 : Fin 8 → ℚ := ![-92, (mkRat (-1076) 3), -92, (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow31 : Fin 8 → ℚ := ![161, (mkRat 1883 3), 161, 161, (mkRat (-917) 3), 161, 161, (mkRat (-917) 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 32). -/
def coordinateRow32 : Fin 8 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 183 1600), (mkRat 183 1600), (mkRat 31 200), (mkRat 31 160), (mkRat 107 400)]
/-- Rational coefficient vector 33 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow33 : Fin 8 → ℚ := ![93, -507, -207, 93, 93, -207, 93, 93]
/-- Rational coefficient vector 34 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow34 : Fin 8 → ℚ := ![(mkRat 700 3), (mkRat 700 3), (mkRat 700 3), 0, 0, (mkRat (-700) 3), 0, 0]
/-- Rational coefficient vector 35 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow35 : Fin 8 → ℚ := ![(mkRat (-800) 3), (mkRat (-800) 3), (mkRat (-800) 3), (mkRat (-800) 3), (mkRat 800 3), (mkRat 800 3), 0, 0]
/-- Rational coefficient vector 36 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow36 : Fin 8 → ℚ := ![184, (mkRat 2152 3), 184, 184, (mkRat (-1048) 3), 184, 184, (mkRat (-1048) 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 37). -/
def coordinateRow37 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 47 300), (mkRat 23 120), (mkRat 161 600)]
/-- Rational coefficient vector 38 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow38 : Fin 8 → ℚ := ![(mkRat 524 3), -92, (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, -92]
/-- Rational coefficient vector 39 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow39 : Fin 8 → ℚ := ![(mkRat (-393) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat 207 2), (mkRat (-393) 2)]
/-- Rational coefficient vector 40 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow40 : Fin 8 → ℚ := ![0, 0, 0, (mkRat (-800) 3), (mkRat 800 3), 0, 0, 0]
/-- Rational coefficient vector 41 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow41 : Fin 8 → ℚ := ![-300, -300, -300, 0, 0, 300, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 42). -/
def coordinateRow42 : Fin 8 → ℚ := ![(mkRat 103 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 297 2600), (mkRat 297 2600), (mkRat 2 13), (mkRat 503 2600), (mkRat 697 2600)]
/-- Rational coefficient vector 43 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow43 : Fin 8 → ℚ := ![62, -138, -138, 62, 62, 62, -138, 62]
/-- Rational coefficient vector 44 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow44 : Fin 8 → ℚ := ![0, 0, 0, (mkRat 1400 3), 0, (mkRat 1400 3), 0, (mkRat (-1400) 3)]
/-- Rational coefficient vector 45 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow45 : Fin 8 → ℚ := ![(mkRat 299 2), (mkRat 3497 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 46). -/
def coordinateRow46 : Fin 8 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 61 400), (mkRat 77 400), (mkRat 107 400)]
/-- Rational coefficient vector 47 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow47 : Fin 8 → ℚ := ![(mkRat 248 3), (mkRat (-1352) 3), -184, (mkRat 248 3), (mkRat 248 3), -184, (mkRat 248 3), (mkRat 248 3)]
/-- Rational coefficient vector 48 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow48 : Fin 8 → ℚ := ![0, 0, (mkRat (-1300) 3), 0, 0, (mkRat 1300 3), (mkRat 1300 3), (mkRat (-1300) 3)]
/-- Rational coefficient vector 49 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow49 : Fin 8 → ℚ := ![(mkRat 917 6), (mkRat (-161) 2), (mkRat 917 6), (mkRat 2317 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2)]
/-- Rational coefficient vector 50 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow50 : Fin 8 → ℚ := ![(mkRat (-524) 3), 92, (mkRat (-524) 3), 92, 92, (mkRat 1876 3), 92, (mkRat (-1324) 3)]
/-- Rational coefficient vector 51 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow51 : Fin 8 → ℚ := ![(mkRat 917 6), (mkRat (-161) 2), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2)]
/-- Rational coefficient vector 52 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow52 : Fin 8 → ℚ := ![(mkRat (-524) 3), 92, (mkRat (-524) 3), (mkRat (-1324) 3), 92, 92, 92, 92]
/-- Rational coefficient vector 53 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow53 : Fin 8 → ℚ := ![0, 0, 0, (mkRat 1600 3), 0, (mkRat 1600 3), 0, (mkRat (-1600) 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 54). -/
def coordinateRow54 : Fin 8 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 159 1400), (mkRat 159 1400), (mkRat 107 700), (mkRat 269 1400), (mkRat 379 1400)]
/-- Rational coefficient vector 55 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow55 : Fin 8 → ℚ := ![-115, -115, (mkRat 655 3), (mkRat 655 3), -115, (mkRat 655 3), -115, -115]
/-- Rational coefficient vector 56 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow56 : Fin 8 → ℚ := ![131, 131, -69, 131, -69, 131, -69, -69]
/-- Rational coefficient vector 57 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow57 : Fin 8 → ℚ := ![0, 0, 0, (mkRat (-700) 3), 0, (mkRat (-700) 3), 0, (mkRat 700 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 58). -/
def coordinateRow58 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 120), (mkRat 163 600)]
/-- Rational coefficient vector 59 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow59 : Fin 8 → ℚ := ![(mkRat 700 3), (mkRat 700 3), 0, 0, (mkRat (-700) 3), (mkRat (-700) 3), (mkRat 700 3), 0]
/-- Rational coefficient vector 60 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow60 : Fin 8 → ℚ := ![0, 0, 0, -300, 0, -300, 0, 300]
/-- Rational coefficient vector 61 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow61 : Fin 8 → ℚ := ![(mkRat 655 3), -115, (mkRat 655 3), (mkRat 1655 3), -115, -115, -115, -115]
/-- Rational coefficient vector 62 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow62 : Fin 8 → ℚ := ![0, 0, (mkRat (-1100) 3), (mkRat (-1100) 3), 0, 0, (mkRat 1100 3), 0]
/-- Rational coefficient vector 63 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow63 : Fin 8 → ℚ := ![(mkRat 700 3), (mkRat 700 3), 0, (mkRat (-700) 3), 0, (mkRat (-700) 3), (mkRat 700 3), 0]
/-- Rational coefficient vector 64 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow64 : Fin 8 → ℚ := ![(mkRat (-655) 3), 115, (mkRat (-655) 3), (mkRat (-1655) 3), 115, 115, 115, 115]
/-- Rational coefficient vector 65 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow65 : Fin 8 → ℚ := ![(mkRat 299 2), (mkRat 3497 6), (mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6)]
/-- Rational coefficient vector 66 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow66 : Fin 8 → ℚ := ![0, 0, (mkRat (-1300) 3), (mkRat (-1300) 3), 0, 0, (mkRat 1300 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 67). -/
def coordinateRow67 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 2 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 120), (mkRat 161 600)]
/-- Rational coefficient vector 68 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow68 : Fin 8 → ℚ := ![-115, -115, -115, -115, -115, (mkRat 655 3), (mkRat 655 3), -115]
/-- Rational coefficient vector 69 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow69 : Fin 8 → ℚ := ![(mkRat 800 3), (mkRat 800 3), 0, (mkRat 800 3), (mkRat (-800) 3), 0, (mkRat 800 3), (mkRat (-800) 3)]
/-- Rational coefficient vector 70 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow70 : Fin 8 → ℚ := ![0, 0, 300, 0, 0, -300, -300, 300]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 71). -/
def coordinateRow71 : Fin 8 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 43 550), (mkRat 51 440), (mkRat 51 440), (mkRat 169 1100), (mkRat 421 2200), (mkRat 593 2200)]
/-- Rational coefficient vector 72 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow72 : Fin 8 → ℚ := ![(mkRat 655 3), -115, -115, (mkRat 655 3), -115, -115, (mkRat 655 3), -115]
/-- Rational coefficient vector 73 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow73 : Fin 8 → ℚ := ![300, 300, 300, 300, -300, -300, 0, 0]
/-- Rational coefficient vector 74 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow74 : Fin 8 → ℚ := ![-300, -300, -300, -300, 300, 300, 0, 0]
/-- Rational coefficient vector 75 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow75 : Fin 8 → ℚ := ![0, 0, (mkRat 1100 3), 0, 0, (mkRat (-1100) 3), (mkRat (-1100) 3), (mkRat 1100 3)]
/-- Rational coefficient vector 76 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow76 : Fin 8 → ℚ := ![0, 0, 300, 300, 0, 0, -300, 0]
/-- Rational coefficient vector 77 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow77 : Fin 8 → ℚ := ![0, 0, (mkRat 1100 3), (mkRat 1100 3), 0, 0, (mkRat (-1100) 3), 0]
/-- Rational coefficient vector 78 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow78 : Fin 8 → ℚ := ![0, 0, (mkRat 1400 3), (mkRat 1400 3), 0, 0, (mkRat (-1400) 3), 0]
/-- Rational coefficient vector 79 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow79 : Fin 8 → ℚ := ![0, 0, (mkRat 700 3), 0, 0, (mkRat (-700) 3), (mkRat (-700) 3), (mkRat 700 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 80). -/
def coordinateRow80 : Fin 8 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 31 200), (mkRat 77 400), (mkRat 27 100)]
/-- Rational coefficient vector 81 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow81 : Fin 8 → ℚ := ![(mkRat 655 3), (mkRat 655 3), (mkRat 655 3), -115, -115, -115, (mkRat 655 3), -115]
/-- Rational coefficient vector 82 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow82 : Fin 8 → ℚ := ![-400, -400, 0, 0, 0, 0, -400, 400]
/-- Rational coefficient vector 83 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow83 : Fin 8 → ℚ := ![0, 0, 0, -300, 300, 0, 0, 0]
/-- Rational coefficient vector 84 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow84 : Fin 8 → ℚ := ![-400, -400, -400, 0, 0, 400, 0, 0]
/-- Rational coefficient vector 85 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow85 : Fin 8 → ℚ := ![-400, -400, 0, 400, 0, 400, -400, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 86). -/
def coordinateRow86 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 1 24), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 120), (mkRat 161 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 87). -/
def coordinateRow87 : Fin 8 → ℚ := ![(mkRat 83 2200), (mkRat 89 2200), (mkRat 43 550), (mkRat 51 440), (mkRat 51 440), (mkRat 169 1100), (mkRat 421 2200), (mkRat 587 2200)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 88). -/
def coordinateRow88 : Fin 8 → ℚ := ![(mkRat 3 80), (mkRat 1 25), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 31 200), (mkRat 77 400), (mkRat 107 400)]
/-- Rational coefficient vector 89 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow89 : Fin 8 → ℚ := ![-115, -115, -115, (mkRat 155 3), (mkRat 155 3), -115, (mkRat 155 3), (mkRat 155 3)]
/-- Rational coefficient vector 90 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow90 : Fin 8 → ℚ := ![(mkRat 207 2), (mkRat 807 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2)]
/-- Rational coefficient vector 91 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow91 : Fin 8 → ℚ := ![-524, 276, -124, -524, 276, 676, -124, -124]
/-- Rational coefficient vector 92 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow92 : Fin 8 → ℚ := ![(mkRat 1048 3), -184, -184, (mkRat 1048 3), -184, -184, (mkRat 1048 3), -184]
/-- Rational coefficient vector 93 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow93 : Fin 8 → ℚ := ![(mkRat (-1441) 6), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2), (mkRat 2959 6), (mkRat (-1441) 6), (mkRat (-1441) 6)]
/-- Rational coefficient vector 94 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow94 : Fin 8 → ℚ := ![(mkRat 917 3), -161, (mkRat 217 3), (mkRat 917 3), -161, (mkRat (-1183) 3), (mkRat 217 3), (mkRat 217 3)]
/-- Rational coefficient vector 95 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow95 : Fin 8 → ℚ := ![0, 0, (mkRat (-800) 3), 0, 0, (mkRat 800 3), (mkRat 800 3), (mkRat (-800) 3)]
/-- Rational coefficient vector 96 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow96 : Fin 8 → ℚ := ![-93, 507, 207, -93, -93, 207, -93, -93]
/-- Rational coefficient vector 97 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow97 : Fin 8 → ℚ := ![(mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-3497) 6), (mkRat 1703 6), (mkRat 1703 6)]
/-- Rational coefficient vector 98 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow98 : Fin 8 → ℚ := ![(mkRat (-341) 3), (mkRat 1859 3), 253, (mkRat (-341) 3), (mkRat (-341) 3), 253, (mkRat (-341) 3), (mkRat (-341) 3)]
/-- Rational coefficient vector 99 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow99 : Fin 8 → ℚ := ![-124, 676, 276, -124, -124, 276, -124, -124]
/-- Rational coefficient vector 100 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow100 : Fin 8 → ℚ := ![(mkRat 917 3), -161, -161, (mkRat 917 3), -161, -161, (mkRat 917 3), -161]
/-- Rational coefficient vector 101 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow101 : Fin 8 → ℚ := ![0, 0, 0, -1, 0, -1, 0, 1]
/-- Rational coefficient vector 102 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow102 : Fin 8 → ℚ := ![-1, -1, 0, 0, 0, 0, -1, 1]
/-- Rational coefficient vector 103 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow103 : Fin 8 → ℚ := ![1, 1, 0, 1, -1, 0, 1, -1]
/-- Rational coefficient vector 104 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow104 : Fin 8 → ℚ := ![0, 0, 1, 0, 0, -1, -1, 1]
/-- Rational coefficient vector 105 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow105 : Fin 8 → ℚ := ![-1, -1, -1, -1, 1, 1, 0, 0]
/-- Rational coefficient vector 106 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow106 : Fin 8 → ℚ := ![-1, -1, -1, 0, 0, 1, 0, 0]
/-- Rational coefficient vector 107 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow107 : Fin 8 → ℚ := ![-131, 69, -131, -331, 69, 69, 69, 69]
/-- Rational coefficient vector 108 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow108 : Fin 8 → ℚ := ![0, 0, 1, 1, 0, 0, -1, 0]
/-- Rational coefficient vector 109 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow109 : Fin 8 → ℚ := ![-1, -1, 0, 1, 0, 1, -1, 0]
/-- Rational coefficient vector 110 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow110 : Fin 8 → ℚ := ![-31, 169, 69, -31, -31, 69, -31, -31]
/-- Rational coefficient vector 111 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow111 : Fin 8 → ℚ := ![69, 269, 69, -131, -131, -131, 69, 69]
/-- Rational coefficient vector 112 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow112 : Fin 8 → ℚ := ![-131, 69, -131, 69, 69, 469, 69, -331]
/-- Rational coefficient vector 113 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow113 : Fin 8 → ℚ := ![69, 269, -131, -131, -131, 69, 269, -131]
/-- Rational coefficient vector 114 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow114 : Fin 8 → ℚ := ![131, -69, 31, 131, -69, -169, 31, 31]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 115). -/
def coordinateRow115 : Fin 8 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 97 1200), (mkRat 69 400), (mkRat 69 400), (mkRat 131 600), (mkRat 131 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 116). -/
def coordinateRow116 : Fin 8 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 175), (mkRat 31 175), (mkRat 297 1400), (mkRat 297 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 117). -/
def coordinateRow117 : Fin 8 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 11 120), (mkRat 69 400), (mkRat 69 400), (mkRat 83 400), (mkRat 131 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 118). -/
def coordinateRow118 : Fin 8 → ℚ := ![(mkRat 7 200), (mkRat 11 240), (mkRat 11 240), (mkRat 11 120), (mkRat 69 400), (mkRat 69 400), (mkRat 131 600), (mkRat 131 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 119). -/
def coordinateRow119 : Fin 8 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 41 800), (mkRat 69 800), (mkRat 69 400), (mkRat 69 400), (mkRat 69 320), (mkRat 69 320)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 120). -/
def coordinateRow120 : Fin 8 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 151 1600), (mkRat 69 400), (mkRat 69 400), (mkRat 69 320), (mkRat 69 320)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 121). -/
def coordinateRow121 : Fin 8 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 11 120), (mkRat 38 225), (mkRat 317 1800), (mkRat 131 600), (mkRat 131 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 122). -/
def coordinateRow122 : Fin 8 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 47 280), (mkRat 31 175), (mkRat 607 2800), (mkRat 607 2800)]
/-- Rational coefficient vector 123 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow123 : Fin 8 → ℚ := ![(mkRat 372 13), (mkRat 372 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 372 13), (mkRat (-828) 13), (mkRat 372 13), (mkRat 372 13)]
/-- Rational coefficient vector 124 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow124 : Fin 8 → ℚ := ![(mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 125 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow125 : Fin 8 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-1200) 13), (mkRat 1200 13)]
/-- Rational coefficient vector 126 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow126 : Fin 8 → ℚ := ![(mkRat (-1200) 13), (mkRat 1200 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 127 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow127 : Fin 8 → ℚ := ![0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 128 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow128 : Fin 8 → ℚ := ![(mkRat 1600 13), (mkRat 1600 13), 0, (mkRat 1600 13), 0, (mkRat (-1600) 13), (mkRat 1600 13), (mkRat (-1600) 13)]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow129 : Fin 8 → ℚ := ![(mkRat 966 13), (mkRat 3766 13), (mkRat 966 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat 966 13), (mkRat (-1834) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 130). -/
def coordinateRow130 : Fin 8 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 11 120), (mkRat 69 400), (mkRat 69 400), (mkRat 511 2400), (mkRat 511 2400)]
/-- Rational coefficient vector 131 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow131 : Fin 8 → ℚ := ![0, 0, 0, 0, (mkRat (-1400) 13), (mkRat 1400 13), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 132). -/
def coordinateRow132 : Fin 8 → ℚ := ![(mkRat 97 2400), (mkRat 97 2400), (mkRat 11 240), (mkRat 11 120), (mkRat 69 400), (mkRat 69 400), (mkRat 131 600), (mkRat 131 600)]
/-- Rational coefficient vector 133 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow133 : Fin 8 → ℚ := ![(mkRat 552 13), (mkRat 552 13), (mkRat 2152 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat 552 13), (mkRat 552 13), (mkRat (-1048) 13)]
/-- Rational coefficient vector 134 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow134 : Fin 8 → ℚ := ![0, 0, 0, 0, (mkRat (-1800) 13), (mkRat 1800 13), 0, 0]
/-- Rational coefficient vector 135 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow135 : Fin 8 → ℚ := ![(mkRat (-828) 13), (mkRat (-3228) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 136). -/
def coordinateRow136 : Fin 8 → ℚ := ![(mkRat 83 2000), (mkRat 6 125), (mkRat 6 125), (mkRat 179 2000), (mkRat 69 400), (mkRat 69 400), (mkRat 107 500), (mkRat 107 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 137). -/
def coordinateRow137 : Fin 8 → ℚ := ![(mkRat 9 220), (mkRat 103 2200), (mkRat 103 2200), (mkRat 193 2200), (mkRat 373 2200), (mkRat 193 1100), (mkRat 119 550), (mkRat 119 550)]
/-- Rational coefficient vector 138 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow138 : Fin 8 → ℚ := ![(mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 372 13), (mkRat 372 13), (mkRat (-828) 13), (mkRat 372 13), (mkRat 372 13)]
/-- Rational coefficient vector 139 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow139 : Fin 8 → ℚ := ![(mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 140). -/
def coordinateRow140 : Fin 8 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 47 280), (mkRat 31 175), (mkRat 297 1400), (mkRat 31 140)]
/-- Rational coefficient vector 141 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow141 : Fin 8 → ℚ := ![(mkRat 1200 13), (mkRat 1200 13), 0, (mkRat 1200 13), 0, (mkRat (-1200) 13), 0, 0]
/-- Rational coefficient vector 142 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow142 : Fin 8 → ℚ := ![(mkRat (-1400) 13), (mkRat (-1400) 13), 0, (mkRat (-1400) 13), 0, (mkRat 1400 13), (mkRat (-1400) 13), (mkRat 1400 13)]
/-- Rational coefficient vector 143 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow143 : Fin 8 → ℚ := ![(mkRat 1800 13), (mkRat 1800 13), 0, (mkRat 1800 13), (mkRat (-1800) 13), 0, (mkRat 1800 13), (mkRat (-1800) 13)]
/-- Rational coefficient vector 144 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow144 : Fin 8 → ℚ := ![(mkRat 558 13), -234, (mkRat (-1242) 13), (mkRat 558 13), (mkRat 558 13), (mkRat (-1242) 13), (mkRat 558 13), (mkRat 558 13)]
/-- Rational coefficient vector 145 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow145 : Fin 8 → ℚ := ![(mkRat (-682) 13), 286, (mkRat 1518 13), (mkRat (-682) 13), (mkRat (-682) 13), (mkRat 1518 13), (mkRat (-682) 13), (mkRat (-682) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 146). -/
def coordinateRow146 : Fin 8 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 6 125), (mkRat 179 2000), (mkRat 69 400), (mkRat 69 400), (mkRat 107 500), (mkRat 441 2000)]
/-- Rational coefficient vector 147 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow147 : Fin 8 → ℚ := ![(mkRat (-2000) 13), (mkRat (-2000) 13), 0, (mkRat (-2000) 13), (mkRat 2000 13), 0, (mkRat (-2000) 13), (mkRat 2000 13)]
/-- Rational coefficient vector 148 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow148 : Fin 8 → ℚ := ![(mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 149). -/
def coordinateRow149 : Fin 8 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 400), (mkRat 289 1600), (mkRat 69 320), (mkRat 69 320)]
/-- Rational coefficient vector 150 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow150 : Fin 8 → ℚ := ![(mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 151 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow151 : Fin 8 → ℚ := ![(mkRat (-1600) 13), (mkRat (-1600) 13), 0, (mkRat (-1600) 13), 0, (mkRat 1600 13), 0, 0]
/-- Rational coefficient vector 152 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow152 : Fin 8 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-1400) 13), (mkRat 1400 13)]
/-- Rational coefficient vector 153 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow153 : Fin 8 → ℚ := ![(mkRat 1400 13), (mkRat 1400 13), 0, (mkRat 1400 13), (mkRat (-1400) 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 154). -/
def coordinateRow154 : Fin 8 → ℚ := ![(mkRat 9 220), (mkRat 9 220), (mkRat 103 2200), (mkRat 193 2200), (mkRat 193 1100), (mkRat 193 1100), (mkRat 119 550), (mkRat 119 550)]
/-- Rational coefficient vector 155 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow155 : Fin 8 → ℚ := ![0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0]
/-- Rational coefficient vector 156 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow156 : Fin 8 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-2000) 13), (mkRat 2000 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 157). -/
def coordinateRow157 : Fin 8 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 225), (mkRat 317 1800), (mkRat 317 1800), (mkRat 131 600), (mkRat 131 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 158). -/
def coordinateRow158 : Fin 8 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 400), (mkRat 69 400), (mkRat 69 320), (mkRat 179 800)]
/-- Rational coefficient vector 159 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow159 : Fin 8 → ℚ := ![(mkRat 786 13), (mkRat 786 13), (mkRat 786 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat 786 13), (mkRat (-414) 13)]
/-- Rational coefficient vector 160 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow160 : Fin 8 → ℚ := ![(mkRat (-1800) 13), (mkRat (-1800) 13), 0, (mkRat (-1800) 13), (mkRat 1800 13), 0, 0, 0]
/-- Rational coefficient vector 161 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow161 : Fin 8 → ℚ := ![(mkRat (-1310) 13), (mkRat (-1310) 13), (mkRat 2690 13), (mkRat (-1310) 13), (mkRat 690 13), (mkRat 690 13), (mkRat (-1310) 13), (mkRat 690 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 162). -/
def coordinateRow162 : Fin 8 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 83 2000), (mkRat 179 2000), (mkRat 69 400), (mkRat 69 400), (mkRat 441 2000), (mkRat 441 2000)]
/-- Rational coefficient vector 163 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow163 : Fin 8 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13)]
/-- Rational coefficient vector 164 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow164 : Fin 8 → ℚ := ![(mkRat 1310 13), (mkRat 1310 13), (mkRat (-2690) 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-690) 13)]
/-- Rational coefficient vector 165 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow165 : Fin 8 → ℚ := ![0, (mkRat (-2400) 13), (mkRat 2400 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 166 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow166 : Fin 8 → ℚ := ![(mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-2152) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13)]
/-- Rational coefficient vector 167 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow167 : Fin 8 → ℚ := ![(mkRat (-1600) 13), (mkRat (-1600) 13), 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, (mkRat (-1600) 13), (mkRat 1600 13)]
/-- Rational coefficient vector 168 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow168 : Fin 8 → ℚ := ![(mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-2690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13)]
/-- Rational coefficient vector 169 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow169 : Fin 8 → ℚ := ![-69, -269, -69, -69, 131, -69, -69, 131]
/-- Rational coefficient vector 170 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow170 : Fin 8 → ℚ := ![-69, -69, -269, -69, 131, -69, -69, 131]
/-- Rational coefficient vector 171 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow171 : Fin 8 → ℚ := ![-1, -1, 0, -1, 1, 0, -1, 1]
/-- Rational coefficient vector 172 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow172 : Fin 8 → ℚ := ![131, 131, -269, 131, -69, -69, 131, -69]
/-- Rational coefficient vector 173 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow173 : Fin 8 → ℚ := ![-1, -1, 0, -1, 1, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 174). -/
def coordinateRow174 : Fin 8 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 159 1400), (mkRat 107 700), (mkRat 107 700), (mkRat 81 350), (mkRat 81 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 175). -/
def coordinateRow175 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 71 600), (mkRat 23 150), (mkRat 23 150), (mkRat 23 100), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 176). -/
def coordinateRow176 : Fin 8 → ℚ := ![(mkRat 41 1000), (mkRat 41 1000), (mkRat 41 1000), (mkRat 117 1000), (mkRat 19 125), (mkRat 19 125), (mkRat 57 250), (mkRat 57 250)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 177). -/
def coordinateRow177 : Fin 8 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 1 25), (mkRat 23 200), (mkRat 3 20), (mkRat 31 200), (mkRat 23 100), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 178). -/
def coordinateRow178 : Fin 8 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 93 800), (mkRat 121 800), (mkRat 31 200), (mkRat 183 800), (mkRat 93 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 179). -/
def coordinateRow179 : Fin 8 → ℚ := ![(mkRat 7 200), (mkRat 1 25), (mkRat 1 25), (mkRat 23 200), (mkRat 31 200), (mkRat 31 200), (mkRat 23 100), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 180). -/
def coordinateRow180 : Fin 8 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 89 2200), (mkRat 51 440), (mkRat 169 1100), (mkRat 169 1100), (mkRat 63 275), (mkRat 51 220)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 181). -/
def coordinateRow181 : Fin 8 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 1 25), (mkRat 23 200), (mkRat 31 200), (mkRat 31 200), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 182 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow182 : Fin 8 → ℚ := ![(mkRat 217 3), (mkRat 217 3), -161, -161, (mkRat 217 3), -161, (mkRat 217 3), (mkRat 217 3)]
/-- Rational coefficient vector 183 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow183 : Fin 8 → ℚ := ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 184 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow184 : Fin 8 → ℚ := ![(mkRat 500 3), (mkRat 500 3), 0, 0, (mkRat 500 3), 0, (mkRat (-500) 3), 0]
/-- Rational coefficient vector 185 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow185 : Fin 8 → ℚ := ![-131, -131, 269, 69, -331, 69, 269, -131]
/-- Rational coefficient vector 186 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow186 : Fin 8 → ℚ := ![(mkRat 524 3), (mkRat 524 3), (mkRat (-1076) 3), -92, (mkRat 524 3), (mkRat 524 3), (mkRat (-1076) 3), (mkRat 524 3)]
/-- Rational coefficient vector 187 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow187 : Fin 8 → ℚ := ![-200, 200, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 188 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow188 : Fin 8 → ℚ := ![(mkRat (-1441) 6), (mkRat (-1441) 6), (mkRat 2959 6), (mkRat 253 2), (mkRat (-1441) 6), (mkRat (-1441) 6), (mkRat 253 2), (mkRat 253 2)]
/-- Rational coefficient vector 189 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow189 : Fin 8 → ℚ := ![262, -138, -138, -138, 262, 262, -138, -138]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 190). -/
def coordinateRow190 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 150), (mkRat 47 300), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 191 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow191 : Fin 8 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3)]
/-- Rational coefficient vector 192 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow192 : Fin 8 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 193 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow193 : Fin 8 → ℚ := ![0, -400, 400, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 194). -/
def coordinateRow194 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 1 24), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 195 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow195 : Fin 8 → ℚ := ![(mkRat (-393) 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat (-393) 2)]
/-- Rational coefficient vector 196 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow196 : Fin 8 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-1100) 3), (mkRat 1100 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 197). -/
def coordinateRow197 : Fin 8 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 33 280), (mkRat 107 700), (mkRat 107 700), (mkRat 159 700), (mkRat 81 350)]
/-- Rational coefficient vector 198 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow198 : Fin 8 → ℚ := ![(mkRat 115 2), (mkRat 115 2), (mkRat 1345 6), (mkRat 115 2), (mkRat (-655) 6), (mkRat 115 2), (mkRat 115 2), (mkRat (-655) 6)]
/-- Rational coefficient vector 199 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow199 : Fin 8 → ℚ := ![(mkRat 917 6), (mkRat 917 6), (mkRat (-1883) 6), (mkRat (-161) 2), (mkRat 2317 6), (mkRat (-161) 2), (mkRat (-1883) 6), (mkRat 917 6)]
/-- Rational coefficient vector 200 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow200 : Fin 8 → ℚ := ![0, 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 201). -/
def coordinateRow201 : Fin 8 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 93 800), (mkRat 31 200), (mkRat 31 200), (mkRat 183 800), (mkRat 183 800)]
/-- Rational coefficient vector 202 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow202 : Fin 8 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-700) 3), (mkRat 700 3)]
/-- Rational coefficient vector 203 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow203 : Fin 8 → ℚ := ![0, 0, 0, 0, -300, 300, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 204). -/
def coordinateRow204 : Fin 8 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 117 1000), (mkRat 19 125), (mkRat 31 200), (mkRat 231 1000), (mkRat 231 1000)]
/-- Rational coefficient vector 205 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow205 : Fin 8 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 206 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow206 : Fin 8 → ℚ := ![(mkRat (-1000) 3), (mkRat (-1000) 3), 0, 0, (mkRat (-1000) 3), 0, (mkRat 1000 3), 0]
/-- Rational coefficient vector 207 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow207 : Fin 8 → ℚ := ![69, 69, 269, 69, -131, 69, 69, -131]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 208). -/
def coordinateRow208 : Fin 8 → ℚ := ![(mkRat 97 2600), (mkRat 97 2600), (mkRat 103 2600), (mkRat 303 2600), (mkRat 2 13), (mkRat 2 13), (mkRat 3 13), (mkRat 3 13)]
/-- Rational coefficient vector 209 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow209 : Fin 8 → ℚ := ![0, 0, 0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 210). -/
def coordinateRow210 : Fin 8 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 51 440), (mkRat 169 1100), (mkRat 169 1100), (mkRat 51 220), (mkRat 51 220)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 211). -/
def coordinateRow211 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 23 100), (mkRat 7 30)]
/-- Rational coefficient vector 212 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow212 : Fin 8 → ℚ := ![(mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2)]
/-- Rational coefficient vector 213 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow213 : Fin 8 → ℚ := ![(mkRat (-1100) 3), (mkRat (-1100) 3), 0, 0, 0, (mkRat (-1100) 3), (mkRat 1100 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 214). -/
def coordinateRow214 : Fin 8 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 57 500), (mkRat 31 200), (mkRat 31 200), (mkRat 231 1000), (mkRat 231 1000)]
/-- Rational coefficient vector 215 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow215 : Fin 8 → ℚ := ![(mkRat 655 3), (mkRat 655 3), (mkRat (-1345) 3), -115, (mkRat 655 3), (mkRat 655 3), -115, -115]
/-- Rational coefficient vector 216 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow216 : Fin 8 → ℚ := ![(mkRat 800 3), (mkRat 800 3), 0, 0, 0, (mkRat 800 3), (mkRat (-800) 3), 0]
/-- Rational coefficient vector 217 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow217 : Fin 8 → ℚ := ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 218 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow218 : Fin 8 → ℚ := ![-300, -300, 0, 0, 0, -300, 0, 300]
/-- Rational coefficient vector 219 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow219 : Fin 8 → ℚ := ![300, 300, 0, 0, 0, 300, 0, -300]
/-- Rational coefficient vector 220 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow220 : Fin 8 → ℚ := ![-115, -115, (mkRat (-1345) 3), -115, (mkRat 655 3), -115, -115, (mkRat 655 3)]
/-- Rational coefficient vector 221 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow221 : Fin 8 → ℚ := ![(mkRat 700 3), (mkRat 700 3), 0, 0, (mkRat 700 3), 0, (mkRat (-700) 3), 0]
/-- Rational coefficient vector 222 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow222 : Fin 8 → ℚ := ![131, 131, -269, -69, 131, 131, -69, -69]
/-- Rational coefficient vector 223 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow223 : Fin 8 → ℚ := ![131, 131, -269, -69, 331, -69, -269, 131]
/-- Rational coefficient vector 224 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow224 : Fin 8 → ℚ := ![-131, -131, 269, 69, -131, -131, 269, -131]
/-- Rational coefficient vector 225 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow225 : Fin 8 → ℚ := ![1, 1, 0, 0, 0, 1, 0, -1]
/-- Rational coefficient vector 226 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow226 : Fin 8 → ℚ := ![-1, -1, 0, 0, 0, -1, 1, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 227). -/
def coordinateRow227 : Fin 8 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 289 1600), (mkRat 69 320), (mkRat 69 320)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 228). -/
def coordinateRow228 : Fin 8 → ℚ := ![(mkRat 7 200), (mkRat 6 125), (mkRat 6 125), (mkRat 131 1000), (mkRat 131 1000), (mkRat 179 1000), (mkRat 107 500), (mkRat 107 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 229). -/
def coordinateRow229 : Fin 8 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 19 150), (mkRat 19 150), (mkRat 69 400), (mkRat 131 600), (mkRat 131 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 230). -/
def coordinateRow230 : Fin 8 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 83 2000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 69 400), (mkRat 441 2000), (mkRat 441 2000)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 231). -/
def coordinateRow231 : Fin 8 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 241 1800), (mkRat 241 1800), (mkRat 38 225), (mkRat 131 600), (mkRat 131 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 232). -/
def coordinateRow232 : Fin 8 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 93 700), (mkRat 93 700), (mkRat 47 280), (mkRat 297 1400), (mkRat 31 140)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 233). -/
def coordinateRow233 : Fin 8 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 6 125), (mkRat 131 1000), (mkRat 131 1000), (mkRat 69 400), (mkRat 107 500), (mkRat 441 2000)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 234). -/
def coordinateRow234 : Fin 8 → ℚ := ![(mkRat 9 220), (mkRat 9 220), (mkRat 103 2200), (mkRat 283 2200), (mkRat 37 275), (mkRat 193 1100), (mkRat 119 550), (mkRat 119 550)]
/-- Rational coefficient vector 235 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow235 : Fin 8 → ℚ := ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 236 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow236 : Fin 8 → ℚ := ![(mkRat (-1000) 13), (mkRat 1000 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 237 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow237 : Fin 8 → ℚ := ![(mkRat (-2000) 13), 0, (mkRat (-2000) 13), (mkRat (-2000) 13), 0, 0, 0, (mkRat 2000 13)]
/-- Rational coefficient vector 238 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow238 : Fin 8 → ℚ := ![(mkRat 1179 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat 2979 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat (-2421) 13)]
/-- Rational coefficient vector 239 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow239 : Fin 8 → ℚ := ![0, (mkRat 1400 13), (mkRat (-1400) 13), (mkRat (-1400) 13), (mkRat 1400 13), 0, (mkRat (-1400) 13), (mkRat 1400 13)]
/-- Rational coefficient vector 240 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow240 : Fin 8 → ℚ := ![0, (mkRat (-2000) 13), (mkRat 2000 13), (mkRat 2000 13), (mkRat (-2000) 13), 0, 0, 0]
/-- Rational coefficient vector 241 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow241 : Fin 8 → ℚ := ![0, 0, 0, (mkRat (-2200) 13), (mkRat 2200 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 242). -/
def coordinateRow242 : Fin 8 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 207 1600), (mkRat 11 80), (mkRat 69 400), (mkRat 69 320), (mkRat 69 320)]
/-- Rational coefficient vector 243 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow243 : Fin 8 → ℚ := ![0, (mkRat 1600 13), (mkRat (-1600) 13), (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0]
/-- Rational coefficient vector 244 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow244 : Fin 8 → ℚ := ![0, (mkRat (-2200) 13), (mkRat 2200 13), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 245). -/
def coordinateRow245 : Fin 8 → ℚ := ![(mkRat 97 2400), (mkRat 97 2400), (mkRat 11 240), (mkRat 317 2400), (mkRat 317 2400), (mkRat 69 400), (mkRat 131 600), (mkRat 131 600)]
/-- Rational coefficient vector 246 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow246 : Fin 8 → ℚ := ![0, (mkRat (-2400) 13), (mkRat 2400 13), (mkRat 2400 13), (mkRat (-2400) 13), 0, (mkRat 2400 13), (mkRat (-2400) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 247). -/
def coordinateRow247 : Fin 8 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 69 320), (mkRat 179 800)]
/-- Rational coefficient vector 248 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow248 : Fin 8 → ℚ := ![(mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-690) 13)]
/-- Rational coefficient vector 249 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow249 : Fin 8 → ℚ := ![(mkRat (-1048) 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat (-2648) 13), (mkRat 552 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat 2152 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 250). -/
def coordinateRow250 : Fin 8 → ℚ := ![(mkRat 6 125), (mkRat 6 125), (mkRat 6 125), (mkRat 131 1000), (mkRat 131 1000), (mkRat 83 500), (mkRat 107 500), (mkRat 107 500)]
/-- Rational coefficient vector 251 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow251 : Fin 8 → ℚ := ![(mkRat (-414) 13), (mkRat 786 13), (mkRat (-414) 13), (mkRat (-1614) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat 786 13), (mkRat 786 13)]
/-- Rational coefficient vector 252 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow252 : Fin 8 → ℚ := ![(mkRat 1000 13), 0, (mkRat 1000 13), (mkRat 1000 13), 0, 0, 0, (mkRat (-1000) 13)]
/-- Rational coefficient vector 253 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow253 : Fin 8 → ℚ := ![(mkRat (-621) 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat (-621) 13)]
/-- Rational coefficient vector 254 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow254 : Fin 8 → ℚ := ![(mkRat (-621) 13), (mkRat 1179 13), (mkRat (-2421) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat 1179 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 255). -/
def coordinateRow255 : Fin 8 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 41 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 69 320), (mkRat 69 320)]
/-- Rational coefficient vector 256 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow256 : Fin 8 → ℚ := ![(mkRat 552 13), (mkRat (-1048) 13), (mkRat 2152 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat 552 13), (mkRat 552 13), (mkRat (-1048) 13)]
/-- Rational coefficient vector 257 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow257 : Fin 8 → ℚ := ![(mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 16 (vector 258). -/
def coordinateRow258 : Fin 8 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 93 700), (mkRat 93 700), (mkRat 31 175), (mkRat 297 1400), (mkRat 297 1400)]
/-- Rational coefficient vector 259 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow259 : Fin 8 → ℚ := ![(mkRat 496 13), (mkRat 496 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat 496 13), (mkRat 496 13)]
/-- Rational coefficient vector 260 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow260 : Fin 8 → ℚ := ![(mkRat 483 13), (mkRat (-917) 13), (mkRat 483 13), (mkRat 1883 13), (mkRat 483 13), (mkRat 483 13), (mkRat (-917) 13), (mkRat (-917) 13)]
/-- Rational coefficient vector 261 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow261 : Fin 8 → ℚ := ![(mkRat 655 13), (mkRat 655 13), (mkRat 655 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat 655 13), (mkRat (-345) 13)]
/-- Rational coefficient vector 262 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow262 : Fin 8 → ℚ := ![0, -1, 1, 1, -1, 0, 1, -1]
/-- Rational coefficient vector 263 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow263 : Fin 8 → ℚ := ![0, 1, -1, -1, 1, 0, 0, 0]
/-- Rational coefficient vector 264 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow264 : Fin 8 → ℚ := ![69, -131, 69, 269, 69, 69, -131, -131]
/-- Rational coefficient vector 265 for linear forms on the atom exponents in the 8-atom cover, part 16. -/
def coordinateRow265 : Fin 8 → ℚ := ![69, -131, 269, 69, -131, 69, 69, -131]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 8-atom cover, part 16. -/
def quadratureSimplex0 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, ![(mkRat (-207) 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-807) 2), (mkRat 993 2)], coordinateRow13, coordinateRow14], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 8-atom cover, part 16. -/
def quadratureSimplex1 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow15, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow16, coordinateRow17, coordinateRow18], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 8-atom cover, part 16. -/
def quadratureSimplex2 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow19, coordinateRow6, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow20, ![92, (mkRat 1076 3), (mkRat (-524) 3), 92, (mkRat (-524) 3), (mkRat 1076 3), (mkRat 1076 3), (mkRat (-1324) 3)], coordinateRow21, coordinateRow14], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 8-atom cover, part 16. -/
def quadratureSimplex3 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow19, coordinateRow22, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow20, ![(mkRat (-524) 3), 92, (mkRat (-524) 3), (mkRat (-524) 3), 92, (mkRat 1076 3), 92, (mkRat (-524) 3)], coordinateRow23, coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 8-atom cover, part 16. -/
def quadratureSimplex4 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow15, coordinateRow25, coordinateRow22],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow26, coordinateRow27, ![(mkRat 800 3), (mkRat 800 3), (mkRat 800 3), (mkRat 800 3), (mkRat (-800) 3), (mkRat (-800) 3), 0, 0], coordinateRow28], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 8-atom cover, part 16. -/
def quadratureSimplex5 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow15, coordinateRow22, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow26, coordinateRow17, coordinateRow23, ![(mkRat (-1100) 3), (mkRat (-1100) 3), (mkRat (-1100) 3), (mkRat (-1100) 3), (mkRat 1100 3), (mkRat 1100 3), 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 8-atom cover, part 16. -/
def quadratureSimplex6 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow29, coordinateRow25, coordinateRow22],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow30, coordinateRow26, coordinateRow31, ![(mkRat 248 3), (mkRat (-1352) 3), (mkRat 248 3), (mkRat 248 3), (mkRat 248 3), (mkRat (-1352) 3), -184, (mkRat 1048 3)], coordinateRow28], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 8-atom cover, part 16. -/
def quadratureSimplex7 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow29, coordinateRow22, coordinateRow32],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow30, coordinateRow26, ![(mkRat 700 3), (mkRat 700 3), (mkRat 700 3), (mkRat 700 3), (mkRat (-700) 3), (mkRat (-700) 3), 0, 0], coordinateRow33, ![(mkRat (-248) 3), (mkRat 1352 3), (mkRat (-248) 3), (mkRat (-248) 3), (mkRat (-248) 3), (mkRat 1352 3), 184, (mkRat (-1048) 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 8-atom cover, part 16. -/
def quadratureSimplex8 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow19, coordinateRow22, coordinateRow32],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow30, coordinateRow34, coordinateRow35, coordinateRow33, coordinateRow36], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 8-atom cover, part 16. -/
def quadratureSimplex9 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow37, coordinateRow19, coordinateRow6, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow38, coordinateRow39, ![(mkRat 800 3), (mkRat 800 3), 0, 0, 0, 0, (mkRat 800 3), (mkRat (-800) 3)], coordinateRow21, coordinateRow14], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 8-atom cover, part 16. -/
def quadratureSimplex10 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow37, coordinateRow19, coordinateRow22, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow38, coordinateRow39, coordinateRow40, coordinateRow23, coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 8-atom cover, part 16. -/
def quadratureSimplex11 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow37, coordinateRow19, coordinateRow22, coordinateRow32],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow38, coordinateRow41, coordinateRow40, coordinateRow33, coordinateRow36], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 8-atom cover, part 16. -/
def quadratureSimplex12 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow29, coordinateRow25, coordinateRow22, coordinateRow42],
       ![coordinateRow8, coordinateRow9, coordinateRow43, coordinateRow26, coordinateRow44, ![(mkRat 524 3), -92, (mkRat 524 3), -92, -92, (mkRat (-1876) 3), -92, (mkRat 1324 3)], ![(mkRat (-207) 2), (mkRat (-807) 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 993 2), (mkRat 393 2), (mkRat (-807) 2)], coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 8-atom cover, part 16. -/
def quadratureSimplex13 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow29, coordinateRow25, coordinateRow46, coordinateRow42],
       ![coordinateRow8, coordinateRow9, coordinateRow43, coordinateRow26, coordinateRow44, coordinateRow47, ![138, 538, 538, -262, -262, -662, -262, 538], coordinateRow48], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 8-atom cover, part 16. -/
def quadratureSimplex14 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow29, coordinateRow22, coordinateRow32, coordinateRow42],
       ![coordinateRow8, coordinateRow9, coordinateRow43, coordinateRow26, coordinateRow49, coordinateRow33, coordinateRow50, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 8-atom cover, part 16. -/
def quadratureSimplex15 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow19, coordinateRow22, coordinateRow32, coordinateRow42],
       ![coordinateRow8, coordinateRow9, coordinateRow43, coordinateRow51, coordinateRow52, coordinateRow33, coordinateRow53, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 8-atom cover, part 16. -/
def quadratureSimplex16 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow19, coordinateRow54, coordinateRow22, coordinateRow7],
       ![coordinateRow8, coordinateRow55, coordinateRow56, coordinateRow51, coordinateRow52, coordinateRow57, coordinateRow23, coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 8-atom cover, part 16. -/
def quadratureSimplex17 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow19, coordinateRow54, coordinateRow7, coordinateRow58],
       ![coordinateRow8, coordinateRow55, coordinateRow56, coordinateRow51, coordinateRow52, coordinateRow59, coordinateRow14, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 8-atom cover, part 16. -/
def quadratureSimplex18 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow19, coordinateRow6, coordinateRow7, coordinateRow58],
       ![coordinateRow8, coordinateRow55, coordinateRow56, coordinateRow51, ![92, (mkRat 1076 3), (mkRat (-524) 3), (mkRat (-1324) 3), (mkRat (-524) 3), (mkRat (-524) 3), (mkRat 1076 3), 92], ![(mkRat (-1000) 3), (mkRat (-1000) 3), 0, 0, (mkRat 1000 3), (mkRat 1000 3), (mkRat (-1000) 3), 0], coordinateRow14, coordinateRow60], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 8-atom cover, part 16. -/
def quadratureSimplex19 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow15, coordinateRow54, coordinateRow22, coordinateRow7],
       ![coordinateRow8, coordinateRow55, coordinateRow56, coordinateRow26, coordinateRow61, coordinateRow57, coordinateRow23, ![(mkRat (-1100) 3), (mkRat (-1100) 3), (mkRat (-1100) 3), (mkRat (-2200) 3), (mkRat 1100 3), 0, 0, (mkRat 1100 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 8-atom cover, part 16. -/
def quadratureSimplex20 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow15, coordinateRow54, coordinateRow7, coordinateRow58],
       ![coordinateRow8, coordinateRow55, coordinateRow56, coordinateRow26, coordinateRow61, coordinateRow59, coordinateRow62, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 8-atom cover, part 16. -/
def quadratureSimplex21 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow15, coordinateRow25, coordinateRow54, coordinateRow22],
       ![coordinateRow8, coordinateRow55, coordinateRow56, coordinateRow26, coordinateRow27, ![(mkRat 800 3), (mkRat 800 3), (mkRat 800 3), (mkRat 1600 3), (mkRat (-800) 3), 0, 0, (mkRat (-800) 3)], coordinateRow57, ![0, 0, -300, -300, 0, 0, 300, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 8-atom cover, part 16. -/
def quadratureSimplex22 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow58],
       ![coordinateRow8, coordinateRow55, coordinateRow56, coordinateRow63, ![(mkRat (-207) 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat 993 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2)], coordinateRow64, coordinateRow14, coordinateRow60], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 8-atom cover, part 16. -/
def quadratureSimplex23 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow15, coordinateRow7, coordinateRow58],
       ![coordinateRow8, coordinateRow55, coordinateRow56, coordinateRow63, ![-300, -300, 0, 0, 300, 300, -300, 0], coordinateRow61, coordinateRow62, coordinateRow60], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 8-atom cover, part 16. -/
def quadratureSimplex24 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow25, coordinateRow54, coordinateRow22, coordinateRow42],
       ![coordinateRow8, coordinateRow55, coordinateRow43, coordinateRow26, ![(mkRat 524 3), -92, (mkRat 524 3), (mkRat 1324 3), -92, -92, -92, -92], coordinateRow57, ![(mkRat (-207) 2), (mkRat (-807) 2), (mkRat (-807) 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2)], coordinateRow65], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 8-atom cover, part 16. -/
def quadratureSimplex25 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow25, coordinateRow54, coordinateRow46, coordinateRow42],
       ![coordinateRow8, coordinateRow55, coordinateRow43, coordinateRow26, coordinateRow47, coordinateRow57, ![138, 538, 538, 538, -262, 138, -262, -262], coordinateRow66], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 8-atom cover, part 16. -/
def quadratureSimplex26 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow19, coordinateRow54, coordinateRow22, coordinateRow42],
       ![coordinateRow8, coordinateRow55, coordinateRow43, coordinateRow51, coordinateRow52, coordinateRow57, coordinateRow33, coordinateRow65], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 8-atom cover, part 16. -/
def quadratureSimplex27 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow15, coordinateRow25, coordinateRow67],
       ![coordinateRow8, coordinateRow68, coordinateRow10, coordinateRow11, coordinateRow26, coordinateRow27, coordinateRow69, coordinateRow70], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 8-atom cover, part 16. -/
def quadratureSimplex28 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow15, coordinateRow67, coordinateRow71],
       ![coordinateRow8, coordinateRow68, coordinateRow10, coordinateRow11, coordinateRow26, coordinateRow72, coordinateRow73, ![(mkRat (-1100) 3), (mkRat (-1100) 3), 0, (mkRat (-1100) 3), (mkRat 1100 3), 0, (mkRat (-1100) 3), (mkRat 1100 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 8-atom cover, part 16. -/
def quadratureSimplex29 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow15, coordinateRow71],
       ![coordinateRow8, coordinateRow68, coordinateRow10, coordinateRow11, coordinateRow34, coordinateRow74, coordinateRow72, coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 8-atom cover, part 16. -/
def quadratureSimplex30 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow29, coordinateRow25, coordinateRow67],
       ![coordinateRow8, coordinateRow68, coordinateRow10, coordinateRow30, coordinateRow26, coordinateRow31, coordinateRow47, coordinateRow70], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 8-atom cover, part 16. -/
def quadratureSimplex31 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow15, coordinateRow67, coordinateRow71, coordinateRow58],
       ![coordinateRow8, coordinateRow68, coordinateRow56, coordinateRow26, coordinateRow72, coordinateRow73, ![(mkRat (-1100) 3), (mkRat (-1100) 3), 0, 0, (mkRat 1100 3), (mkRat 1100 3), (mkRat (-1100) 3), 0], coordinateRow60], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 8-atom cover, part 16. -/
def quadratureSimplex32 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow15, coordinateRow67, coordinateRow54, coordinateRow58],
       ![coordinateRow8, coordinateRow68, coordinateRow56, coordinateRow26, coordinateRow72, coordinateRow76, coordinateRow59, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 8-atom cover, part 16. -/
def quadratureSimplex33 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow15, coordinateRow25, coordinateRow67, coordinateRow54],
       ![coordinateRow8, coordinateRow68, coordinateRow56, coordinateRow26, coordinateRow27, coordinateRow69, coordinateRow76, coordinateRow57], 0, []⟩

end LeanGoldbach.CubeRootEightPolytopePart16
