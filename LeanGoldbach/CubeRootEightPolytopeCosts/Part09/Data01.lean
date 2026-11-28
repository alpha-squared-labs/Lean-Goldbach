/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootEightPolytopePart09

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 0). -/
def coordinateRow0 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 150), (mkRat 23 120), (mkRat 31 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 1). -/
def coordinateRow1 : Fin 8 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 3 40), (mkRat 3 40), (mkRat 23 200), (mkRat 31 200), (mkRat 39 200), (mkRat 61 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 2). -/
def coordinateRow2 : Fin 8 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 59 800), (mkRat 31 400), (mkRat 93 800), (mkRat 31 200), (mkRat 31 160), (mkRat 49 160)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 3). -/
def coordinateRow3 : Fin 8 → ℚ := ![(mkRat 3 80), (mkRat 1 25), (mkRat 3 40), (mkRat 31 400), (mkRat 23 200), (mkRat 31 200), (mkRat 77 400), (mkRat 123 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 4). -/
def coordinateRow4 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 47 300), (mkRat 23 120), (mkRat 23 75)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 5). -/
def coordinateRow5 : Fin 8 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 31 200), (mkRat 19 100), (mkRat 49 160)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 6). -/
def coordinateRow6 : Fin 8 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 43 550), (mkRat 43 550), (mkRat 51 440), (mkRat 169 1100), (mkRat 421 2200), (mkRat 169 550)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 7). -/
def coordinateRow7 : Fin 8 → ℚ := ![(mkRat 59 1600), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 49 320), (mkRat 307 1600), (mkRat 493 1600)]
/-- Rational coefficient vector 8 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow8 : Fin 8 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow9 : Fin 8 → ℚ := ![131, 131, 131, -69, -69, -69, 131, -69]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow10 : Fin 8 → ℚ := ![0, (mkRat (-800) 3), (mkRat (-800) 3), 0, (mkRat 800 3), 0, 0, 0]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow11 : Fin 8 → ℚ := ![0, 400, 0, 400, -400, 0, 0, 0]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow12 : Fin 8 → ℚ := ![-300, -300, 0, -300, 0, 300, 0, 0]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow13 : Fin 8 → ℚ := ![(mkRat 800 3), (mkRat 800 3), 0, 0, (mkRat 800 3), 0, (mkRat (-800) 3), 0]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow14 : Fin 8 → ℚ := ![(mkRat 1441 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat 3641 6), (mkRat (-2959) 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2)]
/-- Rational coefficient vector 15 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow15 : Fin 8 → ℚ := ![(mkRat (-1600) 3), 0, 0, (mkRat (-1600) 3), (mkRat 1600 3), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 16). -/
def coordinateRow16 : Fin 8 → ℚ := ![(mkRat 97 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 303 2600), (mkRat 2 13), (mkRat 497 2600), (mkRat 4 13)]
/-- Rational coefficient vector 17 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow17 : Fin 8 → ℚ := ![(mkRat 1324 3), (mkRat 524 3), (mkRat 524 3), (mkRat 1324 3), -92, -92, -92, -92]
/-- Rational coefficient vector 18 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow18 : Fin 8 → ℚ := ![(mkRat (-1703) 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-4303) 6), (mkRat 3497 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2)]
/-- Rational coefficient vector 19 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow19 : Fin 8 → ℚ := ![-184, -184, (mkRat 1048 3), (mkRat 1048 3), -184, -184, (mkRat 1048 3), -184]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 20). -/
def coordinateRow20 : Fin 8 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 31 200), (mkRat 77 400), (mkRat 123 400)]
/-- Rational coefficient vector 21 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow21 : Fin 8 → ℚ := ![0, 0, 0, -300, 300, 300, -300, 0]
/-- Rational coefficient vector 22 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow22 : Fin 8 → ℚ := ![-400, -400, 0, 0, -400, 0, 400, 0]
/-- Rational coefficient vector 23 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow23 : Fin 8 → ℚ := ![(mkRat 3641 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat 3641 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 24). -/
def coordinateRow24 : Fin 8 → ℚ := ![(mkRat 5 136), (mkRat 131 3400), (mkRat 131 1700), (mkRat 131 1700), (mkRat 393 3400), (mkRat 131 850), (mkRat 131 680), (mkRat 131 425)]
/-- Rational coefficient vector 25 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow25 : Fin 8 → ℚ := ![262, -138, 262, 662, -538, -138, 262, -138]
/-- Rational coefficient vector 26 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow26 : Fin 8 → ℚ := ![(mkRat (-5627) 6), (mkRat (-2227) 6), (mkRat (-2227) 6), (mkRat (-5627) 6), (mkRat 391 2), (mkRat 391 2), (mkRat 391 2), (mkRat 391 2)]
/-- Rational coefficient vector 27 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow27 : Fin 8 → ℚ := ![(mkRat 1048 3), (mkRat 1048 3), (mkRat 1048 3), (mkRat 1048 3), (mkRat 1048 3), -184, -184, -184]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 28). -/
def coordinateRow28 : Fin 8 → ℚ := ![(mkRat 13 350), (mkRat 11 280), (mkRat 107 1400), (mkRat 107 1400), (mkRat 81 700), (mkRat 31 200), (mkRat 269 1400), (mkRat 431 1400)]
/-- Rational coefficient vector 29 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow29 : Fin 8 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 30 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow30 : Fin 8 → ℚ := ![(mkRat (-2317) 3), (mkRat (-917) 3), (mkRat (-917) 3), (mkRat (-2317) 3), 161, 161, 161, 161]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow31 : Fin 8 → ℚ := ![(mkRat 1300 3), (mkRat 1300 3), 0, 0, (mkRat 1300 3), 0, (mkRat (-1300) 3), 0]
/-- Rational coefficient vector 32 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow32 : Fin 8 → ℚ := ![(mkRat (-917) 3), 161, (mkRat (-917) 3), (mkRat (-2317) 3), (mkRat 1883 3), 161, (mkRat (-917) 3), 161]
/-- Rational coefficient vector 33 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow33 : Fin 8 → ℚ := ![(mkRat (-1700) 3), (mkRat (-1700) 3), 0, 0, (mkRat (-1700) 3), 0, (mkRat 1700 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 34). -/
def coordinateRow34 : Fin 8 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 79 1000), (mkRat 57 500), (mkRat 31 200), (mkRat 193 1000), (mkRat 307 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 35). -/
def coordinateRow35 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 2 25), (mkRat 23 200), (mkRat 23 150), (mkRat 23 120), (mkRat 23 75)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 36). -/
def coordinateRow36 : Fin 8 → ℚ := ![(mkRat 13 350), (mkRat 11 280), (mkRat 107 1400), (mkRat 11 140), (mkRat 81 700), (mkRat 107 700), (mkRat 269 1400), (mkRat 431 1400)]
/-- Rational coefficient vector 37 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow37 : Fin 8 → ℚ := ![0, 400, 0, 0, 0, 400, -400, 0]
/-- Rational coefficient vector 38 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow38 : Fin 8 → ℚ := ![-138, -138, 262, -138, 262, 262, -138, -138]
/-- Rational coefficient vector 39 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow39 : Fin 8 → ℚ := ![(mkRat (-655) 3), (mkRat (-655) 3), (mkRat (-655) 3), 115, (mkRat (-1655) 3), (mkRat (-655) 3), (mkRat 1345 3), 115]
/-- Rational coefficient vector 40 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow40 : Fin 8 → ℚ := ![(mkRat 993 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 41 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow41 : Fin 8 → ℚ := ![(mkRat (-1400) 3), 0, 0, 0, 0, (mkRat (-1400) 3), (mkRat 1400 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 42). -/
def coordinateRow42 : Fin 8 → ℚ := ![(mkRat 37 1000), (mkRat 39 1000), (mkRat 19 250), (mkRat 39 500), (mkRat 23 200), (mkRat 77 500), (mkRat 193 1000), (mkRat 77 250)]
/-- Rational coefficient vector 43 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow43 : Fin 8 → ℚ := ![(mkRat 1000 3), 0, 0, (mkRat 1000 3), (mkRat (-1000) 3), 0, 0, 0]
/-- Rational coefficient vector 44 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow44 : Fin 8 → ℚ := ![(mkRat (-1655) 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat 1345 2), (mkRat 345 2)]
/-- Rational coefficient vector 45 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow45 : Fin 8 → ℚ := ![(mkRat 917 3), (mkRat 917 3), (mkRat 917 3), (mkRat 917 3), (mkRat 917 3), -161, -161, -161]
/-- Rational coefficient vector 46 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow46 : Fin 8 → ℚ := ![(mkRat 1441 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-253) 2), (mkRat 3641 6), (mkRat 1441 6), (mkRat (-2959) 6), (mkRat (-253) 2)]
/-- Rational coefficient vector 47 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow47 : Fin 8 → ℚ := ![300, 0, 0, 300, -300, 0, 0, 0]
/-- Rational coefficient vector 48 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow48 : Fin 8 → ℚ := ![(mkRat 3641 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-2959) 6), (mkRat (-253) 2)]
/-- Rational coefficient vector 49 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow49 : Fin 8 → ℚ := ![0, 0, 0, (mkRat 1400 3), (mkRat (-1400) 3), (mkRat (-1400) 3), (mkRat 1400 3), 0]
/-- Rational coefficient vector 50 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow50 : Fin 8 → ℚ := ![262, -138, 262, 262, -138, 262, -138, -138]
/-- Rational coefficient vector 51 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow51 : Fin 8 → ℚ := ![(mkRat 2317 3), (mkRat 917 3), (mkRat 917 3), (mkRat 2317 3), -161, -161, -161, -161]
/-- Rational coefficient vector 52 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow52 : Fin 8 → ℚ := ![0, 0, 0, 500, -500, -500, 500, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 53). -/
def coordinateRow53 : Fin 8 → ℚ := ![(mkRat 83 2200), (mkRat 89 2200), (mkRat 83 1100), (mkRat 43 550), (mkRat 51 440), (mkRat 169 1100), (mkRat 421 2200), (mkRat 169 550)]
/-- Rational coefficient vector 54 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow54 : Fin 8 → ℚ := ![-400, 0, 0, 0, -400, 400, 0, 0]
/-- Rational coefficient vector 55 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow55 : Fin 8 → ℚ := ![(mkRat 1100 3), (mkRat 1100 3), 0, (mkRat 1100 3), 0, (mkRat (-1100) 3), 0, 0]
/-- Rational coefficient vector 56 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow56 : Fin 8 → ℚ := ![0, 0, 0, (mkRat (-800) 3), (mkRat 800 3), (mkRat 800 3), (mkRat (-800) 3), 0]
/-- Rational coefficient vector 57 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow57 : Fin 8 → ℚ := ![(mkRat 524 3), -92, (mkRat 524 3), (mkRat 524 3), -92, (mkRat 524 3), -92, -92]
/-- Rational coefficient vector 58 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow58 : Fin 8 → ℚ := ![(mkRat 1100 3), (mkRat 1100 3), 0, 0, (mkRat 1100 3), 0, (mkRat (-1100) 3), 0]
/-- Rational coefficient vector 59 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow59 : Fin 8 → ℚ := ![(mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2)]
/-- Rational coefficient vector 60 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow60 : Fin 8 → ℚ := ![(mkRat 1441 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2)]
/-- Rational coefficient vector 61 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow61 : Fin 8 → ℚ := ![0, (mkRat 1100 3), 0, 0, (mkRat 1100 3), (mkRat (-1100) 3), 0, 0]
/-- Rational coefficient vector 62 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow62 : Fin 8 → ℚ := ![(mkRat 800 3), 0, 0, 0, 0, (mkRat 800 3), (mkRat (-800) 3), 0]
/-- Rational coefficient vector 63 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow63 : Fin 8 → ℚ := ![(mkRat (-2959) 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2)]
/-- Rational coefficient vector 64 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow64 : Fin 8 → ℚ := ![-400, 400, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 65 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow65 : Fin 8 → ℚ := ![300, 0, 0, 0, 0, 300, -300, 0]
/-- Rational coefficient vector 66 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow66 : Fin 8 → ℚ := ![-538, -138, 262, -138, 262, -138, 262, -138]
/-- Rational coefficient vector 67 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow67 : Fin 8 → ℚ := ![115, (mkRat (-655) 3), (mkRat (-655) 3), 115, (mkRat (-1655) 3), 115, 115, 115]
/-- Rational coefficient vector 68 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow68 : Fin 8 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 69 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow69 : Fin 8 → ℚ := ![(mkRat (-253) 2), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-253) 2), (mkRat 3641 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2)]
/-- Rational coefficient vector 70 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow70 : Fin 8 → ℚ := ![0, -300, 0, 0, -300, 300, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 71). -/
def coordinateRow71 : Fin 8 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 19 250), (mkRat 117 1000), (mkRat 31 200), (mkRat 193 1000), (mkRat 307 1000)]
/-- Rational coefficient vector 72 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow72 : Fin 8 → ℚ := ![0, 0, (mkRat (-800) 3), (mkRat 800 3), 0, 0, 0, 0]
/-- Rational coefficient vector 73 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow73 : Fin 8 → ℚ := ![0, (mkRat (-1000) 3), 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 74). -/
def coordinateRow74 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 71 600), (mkRat 23 150), (mkRat 23 120), (mkRat 23 75)]
/-- Rational coefficient vector 75 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow75 : Fin 8 → ℚ := ![(mkRat (-1655) 3), (mkRat (-655) 3), (mkRat (-655) 3), (mkRat (-1655) 3), 115, 115, 115, 115]
/-- Rational coefficient vector 76 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow76 : Fin 8 → ℚ := ![(mkRat (-1703) 6), (mkRat 3497 6), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 77). -/
def coordinateRow77 : Fin 8 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 31 400), (mkRat 31 400), (mkRat 47 400), (mkRat 61 400), (mkRat 77 400), (mkRat 123 400)]
/-- Rational coefficient vector 78 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow78 : Fin 8 → ℚ := ![300, 300, 0, 0, 300, 0, -300, 0]
/-- Rational coefficient vector 79 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow79 : Fin 8 → ℚ := ![262, -538, 262, 262, -138, -138, 262, -138]
/-- Rational coefficient vector 80 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow80 : Fin 8 → ℚ := ![(mkRat (-1600) 3), (mkRat 1600 3), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 81). -/
def coordinateRow81 : Fin 8 → ℚ := ![(mkRat 97 2600), (mkRat 97 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 303 2600), (mkRat 2 13), (mkRat 503 2600), (mkRat 4 13)]
/-- Rational coefficient vector 82 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow82 : Fin 8 → ℚ := ![(mkRat (-655) 3), 115, (mkRat (-655) 3), (mkRat (-1655) 3), (mkRat 1345 3), 115, (mkRat (-655) 3), 115]
/-- Rational coefficient vector 83 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow83 : Fin 8 → ℚ := ![(mkRat (-5627) 6), (mkRat 391 2), (mkRat (-2227) 6), (mkRat (-2227) 6), (mkRat (-2227) 6), (mkRat 391 2), (mkRat 391 2), (mkRat 391 2)]
/-- Rational coefficient vector 84 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow84 : Fin 8 → ℚ := ![662, -138, 262, 262, 262, -138, -138, -138]
/-- Rational coefficient vector 85 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow85 : Fin 8 → ℚ := ![0, -300, 0, -300, 300, 0, 0, 0]
/-- Rational coefficient vector 86 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow86 : Fin 8 → ℚ := ![(mkRat (-393) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-993) 2), (mkRat 807 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 207 2)]
/-- Rational coefficient vector 87 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow87 : Fin 8 → ℚ := ![0, -400, 0, -400, 400, 0, 0, 0]
/-- Rational coefficient vector 88 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow88 : Fin 8 → ℚ := ![0, (mkRat (-1300) 3), 0, (mkRat (-1300) 3), (mkRat 1300 3), 0, 0, 0]
/-- Rational coefficient vector 89 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow89 : Fin 8 → ℚ := ![(mkRat (-4303) 6), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat (-4303) 6), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 90). -/
def coordinateRow90 : Fin 8 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 1100), (mkRat 43 550), (mkRat 51 440), (mkRat 169 1100), (mkRat 427 2200), (mkRat 169 550)]
/-- Rational coefficient vector 91 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow91 : Fin 8 → ℚ := ![0, 0, (mkRat (-800) 3), 0, (mkRat 800 3), (mkRat 800 3), (mkRat (-800) 3), 0]
/-- Rational coefficient vector 92 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow92 : Fin 8 → ℚ := ![0, (mkRat (-1100) 3), 0, 0, 0, (mkRat (-1100) 3), (mkRat 1100 3), 0]
/-- Rational coefficient vector 93 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow93 : Fin 8 → ℚ := ![(mkRat (-1655) 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2)]
/-- Rational coefficient vector 94 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow94 : Fin 8 → ℚ := ![0, 500, 0, 500, -500, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 95). -/
def coordinateRow95 : Fin 8 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 79 1000), (mkRat 117 1000), (mkRat 19 125), (mkRat 193 1000), (mkRat 307 1000)]
/-- Rational coefficient vector 96 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow96 : Fin 8 → ℚ := ![(mkRat (-3641) 6), (mkRat (-1441) 6), (mkRat (-1441) 6), (mkRat (-1441) 6), (mkRat (-1441) 6), (mkRat (-1441) 6), (mkRat 2959 6), (mkRat 253 2)]
/-- Rational coefficient vector 97 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow97 : Fin 8 → ℚ := ![(mkRat 1655 3), -115, (mkRat 655 3), (mkRat 655 3), (mkRat 655 3), -115, -115, -115]
/-- Rational coefficient vector 98 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow98 : Fin 8 → ℚ := ![0, (mkRat 1400 3), 0, (mkRat 1400 3), (mkRat (-1400) 3), 0, 0, 0]
/-- Rational coefficient vector 99 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow99 : Fin 8 → ℚ := ![(mkRat 1655 3), (mkRat 655 3), (mkRat 655 3), (mkRat 1655 3), -115, -115, -115, -115]
/-- Rational coefficient vector 100 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow100 : Fin 8 → ℚ := ![0, 0, 0, (mkRat 1100 3), (mkRat (-1100) 3), (mkRat (-1100) 3), (mkRat 1100 3), 0]
/-- Rational coefficient vector 101 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow101 : Fin 8 → ℚ := ![(mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 102 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow102 : Fin 8 → ℚ := ![0, (mkRat (-1000) 3), 0, 0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0]
/-- Rational coefficient vector 103 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow103 : Fin 8 → ℚ := ![0, 0, 0, (mkRat 1000 3), (mkRat (-1000) 3), (mkRat (-1000) 3), (mkRat 1000 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 104). -/
def coordinateRow104 : Fin 8 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 13 175), (mkRat 11 140), (mkRat 33 280), (mkRat 107 700), (mkRat 269 1400), (mkRat 107 350)]
/-- Rational coefficient vector 105 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow105 : Fin 8 → ℚ := ![(mkRat (-800) 3), (mkRat (-800) 3), (mkRat (-800) 3), 0, 0, (mkRat 800 3), 0, 0]
/-- Rational coefficient vector 106 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow106 : Fin 8 → ℚ := ![(mkRat 700 3), 0, 0, 0, (mkRat 700 3), (mkRat (-700) 3), 0, 0]
/-- Rational coefficient vector 107 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow107 : Fin 8 → ℚ := ![0, (mkRat 1100 3), 0, (mkRat 1100 3), (mkRat (-1100) 3), 0, 0, 0]
/-- Rational coefficient vector 108 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow108 : Fin 8 → ℚ := ![0, (mkRat 1100 3), 0, 0, 0, (mkRat 1100 3), (mkRat (-1100) 3), 0]
/-- Rational coefficient vector 109 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow109 : Fin 8 → ℚ := ![(mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 110 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow110 : Fin 8 → ℚ := ![(mkRat 700 3), (mkRat 700 3), 0, (mkRat 700 3), 0, (mkRat (-700) 3), 0, 0]
/-- Rational coefficient vector 111 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow111 : Fin 8 → ℚ := ![(mkRat 700 3), (mkRat 700 3), 0, 0, (mkRat 700 3), 0, (mkRat (-700) 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 112). -/
def coordinateRow112 : Fin 8 → ℚ := ![(mkRat 19 500), (mkRat 41 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 57 500), (mkRat 31 200), (mkRat 193 1000), (mkRat 307 1000)]
/-- Rational coefficient vector 113 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow113 : Fin 8 → ℚ := ![131, -69, -69, -69, 131, -69, 131, -69]
/-- Rational coefficient vector 114 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow114 : Fin 8 → ℚ := ![0, (mkRat 1000 3), (mkRat 1000 3), 0, (mkRat (-1000) 3), 0, 0, 0]
/-- Rational coefficient vector 115 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow115 : Fin 8 → ℚ := ![0, 0, -400, 400, 0, 0, 0, 0]
/-- Rational coefficient vector 116 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow116 : Fin 8 → ℚ := ![0, 0, -400, 0, 400, 400, -400, 0]
/-- Rational coefficient vector 117 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow117 : Fin 8 → ℚ := ![-400, -400, -400, 0, 0, 400, 0, 0]
/-- Rational coefficient vector 118 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow118 : Fin 8 → ℚ := ![-400, 0, -400, 0, 400, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 119). -/
def coordinateRow119 : Fin 8 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 9 80), (mkRat 31 200), (mkRat 31 160), (mkRat 49 160)]
/-- Rational coefficient vector 120 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow120 : Fin 8 → ℚ := ![0, (mkRat 1000 3), 0, 0, 0, (mkRat 1000 3), (mkRat (-1000) 3), 0]
/-- Rational coefficient vector 121 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow121 : Fin 8 → ℚ := ![0, 0, (mkRat 800 3), 0, (mkRat (-800) 3), (mkRat (-800) 3), (mkRat 800 3), 0]
/-- Rational coefficient vector 122 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow122 : Fin 8 → ℚ := ![(mkRat (-655) 3), (mkRat (-655) 3), (mkRat (-1655) 3), 115, (mkRat (-655) 3), 115, 115, 115]
/-- Rational coefficient vector 123 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow123 : Fin 8 → ℚ := ![(mkRat 1000 3), 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, (mkRat 1000 3), (mkRat (-1000) 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 124). -/
def coordinateRow124 : Fin 8 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 11 140), (mkRat 159 1400), (mkRat 107 700), (mkRat 269 1400), (mkRat 107 350)]
/-- Rational coefficient vector 125 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow125 : Fin 8 → ℚ := ![(mkRat (-524) 3), (mkRat (-524) 3), (mkRat (-524) 3), 92, (mkRat (-1324) 3), (mkRat (-524) 3), (mkRat 1076 3), 92]
/-- Rational coefficient vector 126 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow126 : Fin 8 → ℚ := ![(mkRat 917 6), (mkRat 917 6), (mkRat 2317 6), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2)]
/-- Rational coefficient vector 127 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow127 : Fin 8 → ℚ := ![300, 0, -300, 300, 0, 300, -300, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 128). -/
def coordinateRow128 : Fin 8 → ℚ := ![(mkRat 3 80), (mkRat 1 25), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 61 400), (mkRat 77 400), (mkRat 123 400)]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow129 : Fin 8 → ℚ := ![(mkRat 2317 6), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-1883) 6), (mkRat (-161) 2)]
/-- Rational coefficient vector 130 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow130 : Fin 8 → ℚ := ![-400, 0, 400, -400, 0, -400, 400, 0]
/-- Rational coefficient vector 131 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow131 : Fin 8 → ℚ := ![0, 0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 132). -/
def coordinateRow132 : Fin 8 → ℚ := ![(mkRat 97 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 297 2600), (mkRat 2 13), (mkRat 503 2600), (mkRat 4 13)]
/-- Rational coefficient vector 133 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow133 : Fin 8 → ℚ := ![(mkRat 800 3), 0, 0, (mkRat 800 3), (mkRat (-800) 3), 0, 0, 0]
/-- Rational coefficient vector 134 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow134 : Fin 8 → ℚ := ![(mkRat (-655) 2), (mkRat (-655) 2), (mkRat (-1655) 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2)]
/-- Rational coefficient vector 135 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow135 : Fin 8 → ℚ := ![(mkRat (-4303) 6), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 3497 6), (mkRat 299 2)]
/-- Rational coefficient vector 136 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow136 : Fin 8 → ℚ := ![262, 262, 662, -138, 262, -138, -138, -138]
/-- Rational coefficient vector 137 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow137 : Fin 8 → ℚ := ![0, 0, (mkRat 700 3), 0, (mkRat (-700) 3), (mkRat (-700) 3), (mkRat 700 3), 0]
/-- Rational coefficient vector 138 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow138 : Fin 8 → ℚ := ![(mkRat 700 3), 0, 0, (mkRat 700 3), (mkRat (-700) 3), 0, 0, 0]
/-- Rational coefficient vector 139 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow139 : Fin 8 → ℚ := ![0, 0, 400, 0, -400, -400, 400, 0]
/-- Rational coefficient vector 140 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow140 : Fin 8 → ℚ := ![0, 0, (mkRat 1300 3), 0, (mkRat (-1300) 3), (mkRat (-1300) 3), (mkRat 1300 3), 0]
/-- Rational coefficient vector 141 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow141 : Fin 8 → ℚ := ![(mkRat (-1655) 2), (mkRat (-655) 2), (mkRat (-1655) 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2)]
/-- Rational coefficient vector 142 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow142 : Fin 8 → ℚ := ![0, 0, -500, 500, 0, 0, 0, 0]
/-- Rational coefficient vector 143 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow143 : Fin 8 → ℚ := ![662, 262, 662, 262, -138, -138, -138, -138]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 144). -/
def coordinateRow144 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 1 24), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 150), (mkRat 23 120), (mkRat 23 75)]
/-- Rational coefficient vector 145 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow145 : Fin 8 → ℚ := ![(mkRat (-1000) 3), 0, 0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0]
/-- Rational coefficient vector 146 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow146 : Fin 8 → ℚ := ![300, 300, 300, 0, 0, -300, 0, 0]
/-- Rational coefficient vector 147 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow147 : Fin 8 → ℚ := ![0, 0, (mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0]
/-- Rational coefficient vector 148 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow148 : Fin 8 → ℚ := ![0, 0, (mkRat (-1100) 3), 0, (mkRat 1100 3), (mkRat 1100 3), (mkRat (-1100) 3), 0]
/-- Rational coefficient vector 149 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow149 : Fin 8 → ℚ := ![(mkRat (-1100) 3), 0, (mkRat (-1100) 3), 0, (mkRat 1100 3), 0, 0, 0]
/-- Rational coefficient vector 150 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow150 : Fin 8 → ℚ := ![0, 300, 0, 0, 300, -300, 0, 0]
/-- Rational coefficient vector 151 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow151 : Fin 8 → ℚ := ![(mkRat 700 3), 0, (mkRat 700 3), 0, (mkRat (-700) 3), 0, 0, 0]
/-- Rational coefficient vector 152 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow152 : Fin 8 → ℚ := ![0, 0, -300, 300, 0, 0, 0, 0]
/-- Rational coefficient vector 153 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow153 : Fin 8 → ℚ := ![(mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 154 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow154 : Fin 8 → ℚ := ![(mkRat 800 3), 0, (mkRat 800 3), 0, (mkRat (-800) 3), 0, 0, 0]
/-- Rational coefficient vector 155 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow155 : Fin 8 → ℚ := ![92, (mkRat (-524) 3), (mkRat (-524) 3), 92, (mkRat (-1324) 3), 92, 92, 92]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 156). -/
def coordinateRow156 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 150), (mkRat 39 200), (mkRat 23 75)]
/-- Rational coefficient vector 157 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow157 : Fin 8 → ℚ := ![131, 131, -69, -69, 131, 131, -69, -69]
/-- Rational coefficient vector 158 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow158 : Fin 8 → ℚ := ![-300, 0, 300, -300, 0, -300, 300, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 159). -/
def coordinateRow159 : Fin 8 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 121 800), (mkRat 31 160), (mkRat 49 160)]
/-- Rational coefficient vector 160 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow160 : Fin 8 → ℚ := ![(mkRat (-993) 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat 207 2)]
/-- Rational coefficient vector 161 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow161 : Fin 8 → ℚ := ![(mkRat 1000 3), (mkRat (-1000) 3), (mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0, 0]
/-- Rational coefficient vector 162 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow162 : Fin 8 → ℚ := ![(mkRat 1324 3), -92, (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, -92]
/-- Rational coefficient vector 163 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow163 : Fin 8 → ℚ := ![-400, 400, 400, -400, 0, 0, 0, 0]
/-- Rational coefficient vector 164 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow164 : Fin 8 → ℚ := ![0, -300, 0, 0, 0, -300, 300, 0]
/-- Rational coefficient vector 165 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow165 : Fin 8 → ℚ := ![(mkRat (-4303) 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2)]
/-- Rational coefficient vector 166 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow166 : Fin 8 → ℚ := ![(mkRat (-800) 3), 0, (mkRat 800 3), (mkRat (-800) 3), 0, (mkRat (-800) 3), (mkRat 800 3), 0]
/-- Rational coefficient vector 167 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow167 : Fin 8 → ℚ := ![0, (mkRat (-800) 3), 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3), 0]
/-- Rational coefficient vector 168 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow168 : Fin 8 → ℚ := ![0, 0, 300, 0, -300, -300, 300, 0]
/-- Rational coefficient vector 169 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow169 : Fin 8 → ℚ := ![0, (mkRat (-1100) 3), (mkRat (-1100) 3), 0, (mkRat 1100 3), 0, 0, 0]
/-- Rational coefficient vector 170 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow170 : Fin 8 → ℚ := ![(mkRat (-3641) 6), (mkRat (-1441) 6), (mkRat (-3641) 6), (mkRat (-1441) 6), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2)]
/-- Rational coefficient vector 171 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow171 : Fin 8 → ℚ := ![0, (mkRat 1300 3), (mkRat 1300 3), 0, (mkRat (-1300) 3), 0, 0, 0]
/-- Rational coefficient vector 172 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow172 : Fin 8 → ℚ := ![(mkRat 1324 3), (mkRat 524 3), (mkRat 1324 3), (mkRat 524 3), -92, -92, -92, -92]
/-- Rational coefficient vector 173 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow173 : Fin 8 → ℚ := ![0, (mkRat (-1000) 3), (mkRat (-1000) 3), 0, (mkRat 1000 3), 0, 0, 0]
/-- Rational coefficient vector 174 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow174 : Fin 8 → ℚ := ![0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0, 0]
/-- Rational coefficient vector 175 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow175 : Fin 8 → ℚ := ![0, 400, 400, 0, -400, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 176). -/
def coordinateRow176 : Fin 8 → ℚ := ![(mkRat 41 1000), (mkRat 41 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 117 1000), (mkRat 19 125), (mkRat 193 1000), (mkRat 38 125)]
/-- Rational coefficient vector 177 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow177 : Fin 8 → ℚ := ![-69, -69, -69, -69, -69, 131, 131, -69]
/-- Rational coefficient vector 178 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow178 : Fin 8 → ℚ := ![(mkRat 500 3), (mkRat 500 3), (mkRat 500 3), 0, 0, (mkRat (-500) 3), 0, 0]
/-- Rational coefficient vector 179 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow179 : Fin 8 → ℚ := ![0, (mkRat (-700) 3), (mkRat (-700) 3), 0, (mkRat 700 3), 0, 0, 0]
/-- Rational coefficient vector 180 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow180 : Fin 8 → ℚ := ![0, 0, (mkRat (-700) 3), (mkRat 700 3), 0, 0, 0, 0]
/-- Rational coefficient vector 181 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow181 : Fin 8 → ℚ := ![0, 0, (mkRat (-700) 3), 0, (mkRat 700 3), (mkRat 700 3), (mkRat (-700) 3), 0]
/-- Rational coefficient vector 182 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow182 : Fin 8 → ℚ := ![(mkRat 500 3), 0, 0, 0, (mkRat 500 3), (mkRat (-500) 3), 0, 0]
/-- Rational coefficient vector 183 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow183 : Fin 8 → ℚ := ![0, 300, 300, 0, -300, 0, 0, 0]
/-- Rational coefficient vector 184 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow184 : Fin 8 → ℚ := ![0, 300, 0, 0, 0, 300, -300, 0]
/-- Rational coefficient vector 185 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow185 : Fin 8 → ℚ := ![-300, 300, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 186 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow186 : Fin 8 → ℚ := ![(mkRat 500 3), (mkRat 500 3), 0, 0, (mkRat 500 3), 0, (mkRat (-500) 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 187). -/
def coordinateRow187 : Fin 8 → ℚ := ![(mkRat 39 1000), (mkRat 39 1000), (mkRat 19 250), (mkRat 39 500), (mkRat 23 200), (mkRat 77 500), (mkRat 191 1000), (mkRat 77 250)]
/-- Rational coefficient vector 188 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow188 : Fin 8 → ℚ := ![-207, -207, 93, -207, 93, -207, 93, 93]
/-- Rational coefficient vector 189 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow189 : Fin 8 → ℚ := ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 190 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow190 : Fin 8 → ℚ := ![-207, 93, 393, 93, 393, -207, 93, -207]
/-- Rational coefficient vector 191 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow191 : Fin 8 → ℚ := ![(mkRat 1345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 192). -/
def coordinateRow192 : Fin 8 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 121 1600), (mkRat 31 400), (mkRat 183 1600), (mkRat 31 200), (mkRat 307 1600), (mkRat 493 1600)]
/-- Rational coefficient vector 193 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow193 : Fin 8 → ℚ := ![368, (mkRat (-496) 3), (mkRat (-2096) 3), (mkRat (-496) 3), (mkRat (-2096) 3), 368, (mkRat (-496) 3), 368]
/-- Rational coefficient vector 194 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow194 : Fin 8 → ℚ := ![(mkRat 655 2), (mkRat 655 2), (mkRat 655 2), (mkRat 655 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2)]
/-- Rational coefficient vector 195 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow195 : Fin 8 → ℚ := ![(mkRat (-807) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 196). -/
def coordinateRow196 : Fin 8 → ℚ := ![(mkRat 103 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 297 2600), (mkRat 2 13), (mkRat 497 2600), (mkRat 4 13)]
/-- Rational coefficient vector 197 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow197 : Fin 8 → ℚ := ![(mkRat 3497 6), (mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 9 (vector 198). -/
def coordinateRow198 : Fin 8 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 107 1400), (mkRat 107 1400), (mkRat 159 1400), (mkRat 31 200), (mkRat 269 1400), (mkRat 431 1400)]
/-- Rational coefficient vector 199 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow199 : Fin 8 → ℚ := ![-92, -92, (mkRat 524 3), (mkRat 524 3), -92, -92, (mkRat 524 3), -92]
/-- Rational coefficient vector 200 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow200 : Fin 8 → ℚ := ![-92, (mkRat 524 3), (mkRat 524 3), -92, (mkRat 1324 3), -92, -92, -92]
/-- Rational coefficient vector 201 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow201 : Fin 8 → ℚ := ![(mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2)]
/-- Rational coefficient vector 202 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow202 : Fin 8 → ℚ := ![-115, -115, (mkRat 655 3), (mkRat 655 3), -115, -115, (mkRat 655 3), -115]
/-- Rational coefficient vector 203 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow203 : Fin 8 → ℚ := ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 204 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow204 : Fin 8 → ℚ := ![-92, -92, (mkRat 524 3), -92, (mkRat 524 3), (mkRat 524 3), -92, -92]
/-- Rational coefficient vector 205 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow205 : Fin 8 → ℚ := ![-1, -1, 0, 0, -1, 0, 1, 0]
/-- Rational coefficient vector 206 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow206 : Fin 8 → ℚ := ![-131, 69, -131, -331, 269, 69, -131, 69]
/-- Rational coefficient vector 207 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow207 : Fin 8 → ℚ := ![1, 1, 1, 0, 0, -1, 0, 0]
/-- Rational coefficient vector 208 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow208 : Fin 8 → ℚ := ![0, 0, 0, 1, -1, -1, 1, 0]
/-- Rational coefficient vector 209 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow209 : Fin 8 → ℚ := ![1, 1, 0, 1, 0, -1, 0, 0]
/-- Rational coefficient vector 210 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow210 : Fin 8 → ℚ := ![0, 1, 1, 0, -1, 0, 0, 0]
/-- Rational coefficient vector 211 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow211 : Fin 8 → ℚ := ![0, -1, 0, -1, 1, 0, 0, 0]
/-- Rational coefficient vector 212 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow212 : Fin 8 → ℚ := ![1, 0, 0, 0, 1, -1, 0, 0]
/-- Rational coefficient vector 213 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow213 : Fin 8 → ℚ := ![0, -1, 0, 0, 0, -1, 1, 0]
/-- Rational coefficient vector 214 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow214 : Fin 8 → ℚ := ![0, 0, 1, 0, -1, -1, 1, 0]
/-- Rational coefficient vector 215 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow215 : Fin 8 → ℚ := ![-331, -131, -131, -331, 69, 69, 69, 69]
/-- Rational coefficient vector 216 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow216 : Fin 8 → ℚ := ![131, -269, 131, 131, -69, -69, 131, -69]
/-- Rational coefficient vector 217 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow217 : Fin 8 → ℚ := ![331, -69, 131, 131, 131, -69, -69, -69]
/-- Rational coefficient vector 218 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow218 : Fin 8 → ℚ := ![-331, -131, -131, -131, -131, -131, 269, 69]
/-- Rational coefficient vector 219 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow219 : Fin 8 → ℚ := ![331, 131, 331, 131, -69, -69, -69, -69]
/-- Rational coefficient vector 220 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow220 : Fin 8 → ℚ := ![131, 131, 131, -69, 331, 131, -269, -69]
/-- Rational coefficient vector 221 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow221 : Fin 8 → ℚ := ![131, 131, 331, -69, 131, -69, -69, -69]
/-- Rational coefficient vector 222 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow222 : Fin 8 → ℚ := ![-1, 0, 1, -1, 0, -1, 1, 0]
/-- Rational coefficient vector 223 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow223 : Fin 8 → ℚ := ![-1, 1, 1, -1, 0, 0, 0, 0]
/-- Rational coefficient vector 224 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow224 : Fin 8 → ℚ := ![269, 69, -131, 69, -131, 69, -131, 69]
/-- Rational coefficient vector 225 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow225 : Fin 8 → ℚ := ![1, 0, 1, 0, -1, 0, 0, 0]
/-- Rational coefficient vector 226 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow226 : Fin 8 → ℚ := ![269, 69, 69, -131, -131, 69, -131, 69]
/-- Rational coefficient vector 227 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow227 : Fin 8 → ℚ := ![-69, 131, 131, -69, 331, -69, -69, -69]
/-- Rational coefficient vector 228 for linear forms on the atom exponents in the 8-atom cover, part 9. -/
def coordinateRow228 : Fin 8 → ℚ := ![69, -31, -131, -31, -131, 69, -31, 69]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 8-atom cover, part 9. -/
def quadratureSimplex0 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 8-atom cover, part 9. -/
def quadratureSimplex1 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow16, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow17, coordinateRow18, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 8-atom cover, part 9. -/
def quadratureSimplex2 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow20, coordinateRow6, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow21, coordinateRow22, coordinateRow23, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 8-atom cover, part 9. -/
def quadratureSimplex3 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow20, coordinateRow24, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow21, coordinateRow25, coordinateRow26, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 8-atom cover, part 9. -/
def quadratureSimplex4 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow28, coordinateRow16, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow29, coordinateRow30, coordinateRow31, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 8-atom cover, part 9. -/
def quadratureSimplex5 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow28, coordinateRow24, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow29, coordinateRow32, coordinateRow33, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 8-atom cover, part 9. -/
def quadratureSimplex6 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow20, coordinateRow34, coordinateRow35, coordinateRow36],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow37, coordinateRow38, coordinateRow39, coordinateRow40, coordinateRow41], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 8-atom cover, part 9. -/
def quadratureSimplex7 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow20, coordinateRow34, coordinateRow42, coordinateRow36],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow37, coordinateRow38, coordinateRow43, coordinateRow44, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 8-atom cover, part 9. -/
def quadratureSimplex8 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow20, coordinateRow6, coordinateRow35, coordinateRow36],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow37, coordinateRow22, coordinateRow46, coordinateRow47, coordinateRow41], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 8-atom cover, part 9. -/
def quadratureSimplex9 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow20, coordinateRow6, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow37, coordinateRow22, coordinateRow48, coordinateRow49, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 8-atom cover, part 9. -/
def quadratureSimplex10 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow20, coordinateRow42, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow37, coordinateRow50, coordinateRow44, coordinateRow51, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 8-atom cover, part 9. -/
def quadratureSimplex11 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow20, coordinateRow42, coordinateRow24, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow37, coordinateRow50, coordinateRow52, coordinateRow26, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 8-atom cover, part 9. -/
def quadratureSimplex12 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow53, coordinateRow5, coordinateRow6, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow14, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 8-atom cover, part 9. -/
def quadratureSimplex13 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow53, coordinateRow5, coordinateRow16, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow54, coordinateRow55, coordinateRow57, coordinateRow18, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 8-atom cover, part 9. -/
def quadratureSimplex14 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow53, coordinateRow6, coordinateRow35, coordinateRow36],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow54, coordinateRow58, coordinateRow59, coordinateRow47, coordinateRow41], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 8-atom cover, part 9. -/
def quadratureSimplex15 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow53, coordinateRow6, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow54, coordinateRow58, coordinateRow60, coordinateRow49, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 8-atom cover, part 9. -/
def quadratureSimplex16 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow53, coordinateRow5, coordinateRow6, coordinateRow35],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow54, coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow47], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 8-atom cover, part 9. -/
def quadratureSimplex17 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow20, coordinateRow34, coordinateRow35],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow64, coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow68], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 8-atom cover, part 9. -/
def quadratureSimplex18 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow20, coordinateRow6, coordinateRow35],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow64, coordinateRow65, coordinateRow22, coordinateRow69, coordinateRow47], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 8-atom cover, part 9. -/
def quadratureSimplex19 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow35],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow64, coordinateRow70, coordinateRow13, coordinateRow63, coordinateRow47], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 8-atom cover, part 9. -/
def quadratureSimplex20 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow71, coordinateRow28, coordinateRow16, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow72, coordinateRow29, coordinateRow73, ![(mkRat (-2317) 3), 161, (mkRat (-917) 3), (mkRat (-917) 3), (mkRat (-917) 3), 161, 161, 161], coordinateRow31, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 8-atom cover, part 9. -/
def quadratureSimplex21 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow71, coordinateRow28, coordinateRow24, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow72, coordinateRow29, coordinateRow73, ![(mkRat (-917) 3), (mkRat 1883 3), (mkRat (-917) 3), (mkRat (-917) 3), 161, 161, (mkRat (-917) 3), 161], coordinateRow33, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 8-atom cover, part 9. -/
def quadratureSimplex22 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow71, coordinateRow74, coordinateRow16, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow72, coordinateRow29, coordinateRow75, ![(mkRat 993 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)], coordinateRow76, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 8-atom cover, part 9. -/
def quadratureSimplex23 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow71, coordinateRow74, coordinateRow77, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow72, coordinateRow29, coordinateRow75, coordinateRow78, coordinateRow79, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 8-atom cover, part 9. -/
def quadratureSimplex24 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow71, coordinateRow81, coordinateRow24, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow72, coordinateRow29, coordinateRow82, ![(mkRat 1703 6), (mkRat (-3497) 6), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2)], coordinateRow83, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 8-atom cover, part 9. -/
def quadratureSimplex25 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow71, coordinateRow81, coordinateRow77, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow72, coordinateRow29, coordinateRow82, ![(mkRat (-1300) 3), (mkRat (-1300) 3), 0, 0, (mkRat (-1300) 3), 0, (mkRat 1300 3), 0], coordinateRow84, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 8-atom cover, part 9. -/
def quadratureSimplex26 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow74, coordinateRow16, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow72, coordinateRow12, coordinateRow17, coordinateRow85, coordinateRow76, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 8-atom cover, part 9. -/
def quadratureSimplex27 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow74, coordinateRow77, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow72, coordinateRow12, coordinateRow17, coordinateRow86, coordinateRow79, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 8-atom cover, part 9. -/
def quadratureSimplex28 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow77, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow72, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow87, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 8-atom cover, part 9. -/
def quadratureSimplex29 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow20, coordinateRow81, coordinateRow24, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow72, coordinateRow21, coordinateRow25, coordinateRow88, coordinateRow83, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 8-atom cover, part 9. -/
def quadratureSimplex30 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow20, coordinateRow81, coordinateRow77, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow72, coordinateRow21, coordinateRow25, coordinateRow89, coordinateRow84, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 8-atom cover, part 9. -/
def quadratureSimplex31 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow20, coordinateRow6, coordinateRow77, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow72, coordinateRow21, coordinateRow22, coordinateRow23, coordinateRow87, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 8-atom cover, part 9. -/
def quadratureSimplex32 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow20, coordinateRow90, coordinateRow42, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow91, coordinateRow50, coordinateRow92, coordinateRow93, coordinateRow51, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 8-atom cover, part 9. -/
def quadratureSimplex33 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow20, coordinateRow90, coordinateRow42, coordinateRow24, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow91, coordinateRow50, coordinateRow92, coordinateRow94, coordinateRow26, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 8-atom cover, part 9. -/
def quadratureSimplex34 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow20, coordinateRow90, coordinateRow95, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow91, coordinateRow50, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 8-atom cover, part 9. -/
def quadratureSimplex35 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow20, coordinateRow90, coordinateRow95, coordinateRow77, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow91, coordinateRow50, coordinateRow96, coordinateRow99, coordinateRow87, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 8-atom cover, part 9. -/
def quadratureSimplex36 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow20, coordinateRow90, coordinateRow81, coordinateRow24, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow91, coordinateRow50, coordinateRow100, coordinateRow88, coordinateRow83, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 8-atom cover, part 9. -/
def quadratureSimplex37 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow20, coordinateRow90, coordinateRow81, coordinateRow77, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow91, coordinateRow50, coordinateRow100, coordinateRow89, coordinateRow84, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 8-atom cover, part 9. -/
def quadratureSimplex38 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow20, coordinateRow34, coordinateRow90, coordinateRow95, coordinateRow36],
       ![coordinateRow8, coordinateRow9, coordinateRow91, coordinateRow38, coordinateRow43, coordinateRow96, coordinateRow97, coordinateRow101], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 8-atom cover, part 9. -/
def quadratureSimplex39 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow20, coordinateRow34, coordinateRow90, coordinateRow42, coordinateRow36],
       ![coordinateRow8, coordinateRow9, coordinateRow91, coordinateRow38, coordinateRow43, coordinateRow92, coordinateRow93, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 8-atom cover, part 9. -/
def quadratureSimplex40 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow20, coordinateRow34, coordinateRow35, coordinateRow95, coordinateRow36],
       ![coordinateRow8, coordinateRow9, coordinateRow91, coordinateRow38, coordinateRow39, coordinateRow40, coordinateRow102, coordinateRow101], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 8-atom cover, part 9. -/
def quadratureSimplex41 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow20, coordinateRow6, coordinateRow95, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow91, coordinateRow22, coordinateRow48, coordinateRow102, coordinateRow98, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 8-atom cover, part 9. -/
def quadratureSimplex42 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow20, coordinateRow6, coordinateRow95, coordinateRow77, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow91, coordinateRow22, coordinateRow48, coordinateRow103, coordinateRow87, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 8-atom cover, part 9. -/
def quadratureSimplex43 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow20, coordinateRow6, coordinateRow35, coordinateRow95, coordinateRow36],
       ![coordinateRow8, coordinateRow9, coordinateRow91, coordinateRow22, coordinateRow46, coordinateRow47, coordinateRow102, coordinateRow101], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 8-atom cover, part 9. -/
def quadratureSimplex44 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow104, coordinateRow53, coordinateRow5, coordinateRow6, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow56, coordinateRow14, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 8-atom cover, part 9. -/
def quadratureSimplex45 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow104, coordinateRow53, coordinateRow5, coordinateRow16, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow57, coordinateRow18, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 8-atom cover, part 9. -/
def quadratureSimplex46 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow104, coordinateRow53, coordinateRow6, coordinateRow35, coordinateRow36],
       ![coordinateRow8, coordinateRow9, coordinateRow105, coordinateRow106, coordinateRow108, coordinateRow59, coordinateRow47, coordinateRow41], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 8-atom cover, part 9. -/
def quadratureSimplex47 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow104, coordinateRow53, coordinateRow6, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow105, coordinateRow106, coordinateRow108, coordinateRow60, coordinateRow49, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 8-atom cover, part 9. -/
def quadratureSimplex48 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow104, coordinateRow53, coordinateRow5, coordinateRow6, coordinateRow35],
       ![coordinateRow8, coordinateRow9, coordinateRow105, coordinateRow106, coordinateRow109, coordinateRow62, coordinateRow63, coordinateRow47], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 8-atom cover, part 9. -/
def quadratureSimplex49 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow104, coordinateRow5, coordinateRow74, coordinateRow16, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow105, coordinateRow110, coordinateRow57, coordinateRow85, coordinateRow76, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 8-atom cover, part 9. -/
def quadratureSimplex50 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow104, coordinateRow5, coordinateRow74, coordinateRow77, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow105, coordinateRow110, coordinateRow57, coordinateRow86, coordinateRow79, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 8-atom cover, part 9. -/
def quadratureSimplex51 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow104, coordinateRow5, coordinateRow6, coordinateRow77, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow105, coordinateRow110, coordinateRow56, coordinateRow14, coordinateRow87, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 8-atom cover, part 9. -/
def quadratureSimplex52 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow104, coordinateRow6, coordinateRow95, coordinateRow36, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow105, coordinateRow111, coordinateRow60, coordinateRow102, coordinateRow98, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 8-atom cover, part 9. -/
def quadratureSimplex53 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow104, coordinateRow6, coordinateRow95, coordinateRow77, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow105, coordinateRow111, coordinateRow60, coordinateRow103, coordinateRow87, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 8-atom cover, part 9. -/
def quadratureSimplex54 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow104, coordinateRow6, coordinateRow35, coordinateRow95, coordinateRow36],
       ![coordinateRow8, coordinateRow9, coordinateRow105, coordinateRow111, coordinateRow59, coordinateRow47, coordinateRow102, coordinateRow101], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 8-atom cover, part 9. -/
def quadratureSimplex55 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow112, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7],
       ![coordinateRow8, coordinateRow113, coordinateRow114, coordinateRow115, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow15], 0, []⟩

end LeanGoldbach.CubeRootEightPolytopePart09
