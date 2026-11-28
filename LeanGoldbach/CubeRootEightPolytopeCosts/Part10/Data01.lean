/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootEightPolytopePart10

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 0). -/
def coordinateRow0 : Fin 8 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 3 40), (mkRat 3 40), (mkRat 31 200), (mkRat 31 200), (mkRat 23 100), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 1). -/
def coordinateRow1 : Fin 8 → ℚ := ![(mkRat 7 200), (mkRat 7 200), (mkRat 31 400), (mkRat 31 400), (mkRat 31 200), (mkRat 31 200), (mkRat 93 400), (mkRat 93 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 2). -/
def coordinateRow2 : Fin 8 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 31 400), (mkRat 31 400), (mkRat 61 400), (mkRat 61 400), (mkRat 23 100), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 3). -/
def coordinateRow3 : Fin 8 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 13 175), (mkRat 11 140), (mkRat 107 700), (mkRat 107 700), (mkRat 81 350), (mkRat 81 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 4). -/
def coordinateRow4 : Fin 8 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 11 140), (mkRat 107 700), (mkRat 107 700), (mkRat 159 700), (mkRat 81 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 5). -/
def coordinateRow5 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 2 25), (mkRat 23 150), (mkRat 23 150), (mkRat 23 100), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 6). -/
def coordinateRow6 : Fin 8 → ℚ := ![(mkRat 83 2200), (mkRat 89 2200), (mkRat 43 550), (mkRat 43 550), (mkRat 169 1100), (mkRat 169 1100), (mkRat 63 275), (mkRat 63 275)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 7). -/
def coordinateRow7 : Fin 8 → ℚ := ![(mkRat 3 80), (mkRat 1 25), (mkRat 31 400), (mkRat 31 400), (mkRat 61 400), (mkRat 31 200), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 8 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow8 : Fin 8 → ℚ := ![131, -69, -69, -69, 131, 131, -69, -69]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow9 : Fin 8 → ℚ := ![-92, -92, (mkRat 124 3), -92, (mkRat 124 3), -92, (mkRat 124 3), (mkRat 124 3)]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow10 : Fin 8 → ℚ := ![262, -138, 262, -138, -138, -138, 262, -138]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow11 : Fin 8 → ℚ := ![(mkRat (-700) 3), (mkRat 700 3), (mkRat (-700) 3), 0, 0, (mkRat (-700) 3), 0, (mkRat 700 3)]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow12 : Fin 8 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-700) 3), (mkRat 700 3)]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow13 : Fin 8 → ℚ := ![(mkRat (-1100) 3), (mkRat 1100 3), 0, 0, (mkRat 1100 3), (mkRat (-1100) 3), 0, 0]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow14 : Fin 8 → ℚ := ![0, 0, 0, 0, -400, 400, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 15). -/
def coordinateRow15 : Fin 8 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 79 1000), (mkRat 19 125), (mkRat 31 200), (mkRat 231 1000), (mkRat 231 1000)]
/-- Rational coefficient vector 16 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow16 : Fin 8 → ℚ := ![(mkRat 1000 3), (mkRat (-1000) 3), 0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0]
/-- Rational coefficient vector 17 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow17 : Fin 8 → ℚ := ![-400, 400, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 18). -/
def coordinateRow18 : Fin 8 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 121 800), (mkRat 31 200), (mkRat 183 800), (mkRat 93 400)]
/-- Rational coefficient vector 19 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow19 : Fin 8 → ℚ := ![0, 0, 0, (mkRat 700 3), (mkRat 700 3), 0, (mkRat (-700) 3), 0]
/-- Rational coefficient vector 20 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow20 : Fin 8 → ℚ := ![0, 0, 0, (mkRat (-800) 3), (mkRat (-800) 3), 0, 0, (mkRat 800 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 21). -/
def coordinateRow21 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 1 24), (mkRat 23 300), (mkRat 23 300), (mkRat 23 150), (mkRat 23 150), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 22 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow22 : Fin 8 → ℚ := ![0, 0, (mkRat (-700) 3), (mkRat 700 3), 0, 0, 0, 0]
/-- Rational coefficient vector 23 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow23 : Fin 8 → ℚ := ![-300, 300, 0, -300, 0, -300, 0, 300]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 24). -/
def coordinateRow24 : Fin 8 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 11 140), (mkRat 107 700), (mkRat 107 700), (mkRat 321 1400), (mkRat 321 1400)]
/-- Rational coefficient vector 25 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow25 : Fin 8 → ℚ := ![-138, 262, -138, -138, -138, -538, 262, 262]
/-- Rational coefficient vector 26 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow26 : Fin 8 → ℚ := ![(mkRat 1400 3), (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, (mkRat 1400 3), 0, (mkRat (-1400) 3)]
/-- Rational coefficient vector 27 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow27 : Fin 8 → ℚ := ![0, 0, -300, 300, 0, 0, 0, 0]
/-- Rational coefficient vector 28 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow28 : Fin 8 → ℚ := ![-300, 300, -300, 300, 300, -300, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 29). -/
def coordinateRow29 : Fin 8 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 121 800), (mkRat 31 200), (mkRat 369 1600), (mkRat 369 1600)]
/-- Rational coefficient vector 30 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow30 : Fin 8 → ℚ := ![0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0, 0]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow31 : Fin 8 → ℚ := ![(mkRat 800 3), (mkRat (-800) 3), (mkRat 800 3), (mkRat (-800) 3), (mkRat (-800) 3), (mkRat 800 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 32). -/
def coordinateRow32 : Fin 8 → ℚ := ![(mkRat 103 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 197 1300), (mkRat 2 13), (mkRat 3 13), (mkRat 3 13)]
/-- Rational coefficient vector 33 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow33 : Fin 8 → ℚ := ![262, -138, 262, 262, 262, -138, -138, -138]
/-- Rational coefficient vector 34 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow34 : Fin 8 → ℚ := ![-300, 300, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 35 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow35 : Fin 8 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3)]
/-- Rational coefficient vector 36 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow36 : Fin 8 → ℚ := ![0, 0, 0, (mkRat (-1600) 3), (mkRat (-1600) 3), 0, (mkRat 1600 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 37). -/
def coordinateRow37 : Fin 8 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 107 1400), (mkRat 107 1400), (mkRat 107 700), (mkRat 107 700), (mkRat 81 350), (mkRat 81 350)]
/-- Rational coefficient vector 38 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow38 : Fin 8 → ℚ := ![-92, -92, (mkRat 124 3), (mkRat 124 3), (mkRat 124 3), (mkRat 124 3), (mkRat 124 3), -92]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 39). -/
def coordinateRow39 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 150), (mkRat 23 150), (mkRat 23 100), (mkRat 7 30)]
/-- Rational coefficient vector 40 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow40 : Fin 8 → ℚ := ![0, 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 41). -/
def coordinateRow41 : Fin 8 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 200), (mkRat 31 200), (mkRat 183 800), (mkRat 183 800)]
/-- Rational coefficient vector 42 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow42 : Fin 8 → ℚ := ![62, 62, -138, -138, 62, -138, 62, 62]
/-- Rational coefficient vector 43 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow43 : Fin 8 → ℚ := ![92, (mkRat (-524) 3), 92, 92, 92, (mkRat 1076 3), (mkRat (-524) 3), (mkRat (-524) 3)]
/-- Rational coefficient vector 44 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow44 : Fin 8 → ℚ := ![(mkRat 917 3), -161, (mkRat 917 3), -161, -161, -161, (mkRat 917 3), -161]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 45). -/
def coordinateRow45 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 150), (mkRat 47 300), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 46 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow46 : Fin 8 → ℚ := ![(mkRat 1048 3), -184, (mkRat 1048 3), -184, -184, -184, (mkRat 1048 3), -184]
/-- Rational coefficient vector 47 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow47 : Fin 8 → ℚ := ![(mkRat 917 6), (mkRat (-161) 2), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2)]
/-- Rational coefficient vector 48 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow48 : Fin 8 → ℚ := ![1, -1, 0, 0, -1, 1, 0, 0]
/-- Rational coefficient vector 49 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow49 : Fin 8 → ℚ := ![0, 0, 0, -1, -1, 0, 0, 1]
/-- Rational coefficient vector 50 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow50 : Fin 8 → ℚ := ![0, 0, 0, -1, 0, -1, 0, 1]
/-- Rational coefficient vector 51 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow51 : Fin 8 → ℚ := ![0, 0, 0, 2, 1, 1, -1, -1]
/-- Rational coefficient vector 52 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow52 : Fin 8 → ℚ := ![1, -1, 0, 2, 1, 1, -1, -1]
/-- Rational coefficient vector 53 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow53 : Fin 8 → ℚ := ![1, -1, 1, -1, -1, 1, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 54). -/
def coordinateRow54 : Fin 8 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 31 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 55). -/
def coordinateRow55 : Fin 8 → ℚ := ![(mkRat 6 125), (mkRat 6 125), (mkRat 83 1000), (mkRat 83 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 179 1000), (mkRat 297 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 56). -/
def coordinateRow56 : Fin 8 → ℚ := ![(mkRat 69 1600), (mkRat 41 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 483 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 57). -/
def coordinateRow57 : Fin 8 → ℚ := ![(mkRat 83 2000), (mkRat 6 125), (mkRat 83 1000), (mkRat 179 2000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 69 400), (mkRat 607 2000)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 58). -/
def coordinateRow58 : Fin 8 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 93 700), (mkRat 93 700), (mkRat 47 280), (mkRat 421 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 59). -/
def coordinateRow59 : Fin 8 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 179 2000), (mkRat 179 2000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 69 400), (mkRat 607 2000)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 60). -/
def coordinateRow60 : Fin 8 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 151 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 483 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 61). -/
def coordinateRow61 : Fin 8 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 225), (mkRat 11 120), (mkRat 19 150), (mkRat 241 1800), (mkRat 317 1800), (mkRat 109 360)]
/-- Rational coefficient vector 62 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow62 : Fin 8 → ℚ := ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13)]
/-- Rational coefficient vector 63 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow63 : Fin 8 → ℚ := ![(mkRat 655 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat 655 13), (mkRat (-345) 13), (mkRat 655 13), (mkRat (-345) 13)]
/-- Rational coefficient vector 64 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow64 : Fin 8 → ℚ := ![0, (mkRat 1600 13), (mkRat 1600 13), 0, (mkRat (-1600) 13), 0, 0, 0]
/-- Rational coefficient vector 65 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow65 : Fin 8 → ℚ := ![(mkRat (-2000) 13), 0, (mkRat (-2000) 13), 0, (mkRat 2000 13), 0, 0, 0]
/-- Rational coefficient vector 66 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow66 : Fin 8 → ℚ := ![(mkRat 1400 13), 0, 0, 0, 0, (mkRat 1400 13), (mkRat (-1400) 13), 0]
/-- Rational coefficient vector 67 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow67 : Fin 8 → ℚ := ![(mkRat (-2690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-690) 13)]
/-- Rational coefficient vector 68 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow68 : Fin 8 → ℚ := ![(mkRat 1600 13), 0, 0, (mkRat 1600 13), 0, (mkRat (-1600) 13), 0, 0]
/-- Rational coefficient vector 69 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow69 : Fin 8 → ℚ := ![0, 0, 0, 0, (mkRat (-1800) 13), (mkRat 1800 13), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 70). -/
def coordinateRow70 : Fin 8 → ℚ := ![(mkRat 9 220), (mkRat 9 220), (mkRat 193 2200), (mkRat 193 2200), (mkRat 283 2200), (mkRat 37 275), (mkRat 193 1100), (mkRat 669 2200)]
/-- Rational coefficient vector 71 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow71 : Fin 8 → ℚ := ![(mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat 1310 13), (mkRat 1310 13), (mkRat (-2690) 13), (mkRat 1310 13), (mkRat (-690) 13)]
/-- Rational coefficient vector 72 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow72 : Fin 8 → ℚ := ![(mkRat (-2200) 13), 0, 0, (mkRat (-2200) 13), 0, (mkRat 2200 13), 0, 0]
/-- Rational coefficient vector 73 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow73 : Fin 8 → ℚ := ![(mkRat 1800 13), 0, 0, (mkRat 1800 13), (mkRat (-1800) 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 74). -/
def coordinateRow74 : Fin 8 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 11 80), (mkRat 69 400), (mkRat 483 1600)]
/-- Rational coefficient vector 75 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow75 : Fin 8 → ℚ := ![(mkRat 917 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 76 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow76 : Fin 8 → ℚ := ![(mkRat 552 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat 2152 13), (mkRat (-1048) 13), (mkRat 552 13)]
/-- Rational coefficient vector 77 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow77 : Fin 8 → ℚ := ![(mkRat (-2959) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-759) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 78). -/
def coordinateRow78 : Fin 8 → ℚ := ![(mkRat 59 1500), (mkRat 131 3000), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 750), (mkRat 917 3000)]
/-- Rational coefficient vector 79 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow79 : Fin 8 → ℚ := ![0, 0, (mkRat (-2000) 13), (mkRat 2000 13), 0, 0, 0, 0]
/-- Rational coefficient vector 80 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow80 : Fin 8 → ℚ := ![(mkRat (-1048) 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat (-2648) 13), (mkRat 552 13), (mkRat 2152 13), (mkRat (-1048) 13), (mkRat 552 13)]
/-- Rational coefficient vector 81 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow81 : Fin 8 → ℚ := ![(mkRat 1441 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat 3641 13), (mkRat (-2959) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-759) 13)]
/-- Rational coefficient vector 82 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow82 : Fin 8 → ℚ := ![(mkRat (-3000) 13), 0, 0, (mkRat (-3000) 13), (mkRat 3000 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 83). -/
def coordinateRow83 : Fin 8 → ℚ := ![(mkRat 97 2400), (mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 317 2400), (mkRat 317 2400), (mkRat 69 400), (mkRat 731 2400)]
/-- Rational coefficient vector 84 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow84 : Fin 8 → ℚ := ![0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0]
/-- Rational coefficient vector 85 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow85 : Fin 8 → ℚ := ![(mkRat (-1572) 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat (-3972) 13), (mkRat 3228 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat 828 13)]
/-- Rational coefficient vector 86 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow86 : Fin 8 → ℚ := ![(mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat 1965 13), (mkRat 1965 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat 1965 13), (mkRat (-1035) 13)]
/-- Rational coefficient vector 87 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow87 : Fin 8 → ℚ := ![0, 0, 0, (mkRat (-1400) 13), (mkRat 1400 13), (mkRat 1400 13), (mkRat (-1400) 13), 0]
/-- Rational coefficient vector 88 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow88 : Fin 8 → ℚ := ![(mkRat 1310 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat 3310 13), (mkRat (-690) 13), (mkRat (-2690) 13), (mkRat 1310 13), (mkRat (-690) 13)]
/-- Rational coefficient vector 89 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow89 : Fin 8 → ℚ := ![0, 0, 0, 0, (mkRat (-2200) 13), (mkRat 2200 13), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 90). -/
def coordinateRow90 : Fin 8 → ℚ := ![(mkRat 1 25), (mkRat 9 200), (mkRat 17 200), (mkRat 9 100), (mkRat 13 100), (mkRat 13 100), (mkRat 7 40), (mkRat 61 200)]
/-- Rational coefficient vector 91 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow91 : Fin 8 → ℚ := ![0, 0, (mkRat (-2000) 13), 0, (mkRat 2000 13), (mkRat 2000 13), (mkRat (-2000) 13), 0]
/-- Rational coefficient vector 92 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow92 : Fin 8 → ℚ := ![(mkRat 1310 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat 1310 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13)]
/-- Rational coefficient vector 93 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow93 : Fin 8 → ℚ := ![-200, 0, 0, 0, 0, -200, 200, 0]
/-- Rational coefficient vector 94 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow94 : Fin 8 → ℚ := ![0, 0, 0, 200, -200, -200, 200, 0]
/-- Rational coefficient vector 95 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow95 : Fin 8 → ℚ := ![(mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 96). -/
def coordinateRow96 : Fin 8 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 120), (mkRat 11 120), (mkRat 19 150), (mkRat 19 150), (mkRat 69 400), (mkRat 359 1200)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 97). -/
def coordinateRow97 : Fin 8 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 173 1400), (mkRat 93 700), (mkRat 31 175), (mkRat 421 1400)]
/-- Rational coefficient vector 98 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow98 : Fin 8 → ℚ := ![0, (mkRat 1600 13), 0, 0, 0, (mkRat 1600 13), (mkRat (-1600) 13), 0]
/-- Rational coefficient vector 99 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow99 : Fin 8 → ℚ := ![(mkRat 1200 13), 0, 0, (mkRat 1200 13), 0, (mkRat (-1200) 13), 0, 0]
/-- Rational coefficient vector 100 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow100 : Fin 8 → ℚ := ![(mkRat (-1400) 13), 0, (mkRat 1400 13), (mkRat (-1400) 13), (mkRat (-1400) 13), 0, (mkRat 1400 13), 0]
/-- Rational coefficient vector 101 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow101 : Fin 8 → ℚ := ![(mkRat 1800 13), 0, (mkRat (-1800) 13), (mkRat 1800 13), 0, (mkRat 1800 13), (mkRat (-1800) 13), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 102). -/
def coordinateRow102 : Fin 8 → ℚ := ![(mkRat 9 220), (mkRat 103 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 193 1100), (mkRat 669 2200)]
/-- Rational coefficient vector 103 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow103 : Fin 8 → ℚ := ![0, 0, 0, 0, (mkRat (-1400) 13), (mkRat 1400 13), 0, 0]
/-- Rational coefficient vector 104 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow104 : Fin 8 → ℚ := ![(mkRat (-2200) 13), 0, (mkRat 2200 13), (mkRat (-2200) 13), 0, (mkRat (-2200) 13), (mkRat 2200 13), 0]
/-- Rational coefficient vector 105 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow105 : Fin 8 → ℚ := ![0, 0, -200, 200, 0, 0, 0, 0]
/-- Rational coefficient vector 106 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow106 : Fin 8 → ℚ := ![0, 0, (mkRat 1200 13), 0, (mkRat (-1200) 13), (mkRat (-1200) 13), (mkRat 1200 13), 0]
/-- Rational coefficient vector 107 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow107 : Fin 8 → ℚ := ![(mkRat 1600 13), 0, (mkRat (-1600) 13), (mkRat 1600 13), (mkRat 1600 13), 0, (mkRat (-1600) 13), 0]
/-- Rational coefficient vector 108 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow108 : Fin 8 → ℚ := ![0, 0, (mkRat 1400 13), 0, (mkRat (-1400) 13), (mkRat (-1400) 13), (mkRat 1400 13), 0]
/-- Rational coefficient vector 109 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow109 : Fin 8 → ℚ := ![(mkRat 1400 13), 0, 0, (mkRat 1400 13), (mkRat (-1400) 13), 0, 0, 0]
/-- Rational coefficient vector 110 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow110 : Fin 8 → ℚ := ![(mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 111 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow111 : Fin 8 → ℚ := ![(mkRat 1200 13), 0, (mkRat 1200 13), 0, (mkRat (-1200) 13), 0, 0, 0]
/-- Rational coefficient vector 112 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow112 : Fin 8 → ℚ := ![0, 0, (mkRat (-1600) 13), (mkRat 1600 13), (mkRat 1600 13), (mkRat (-1600) 13), 0, 0]
/-- Rational coefficient vector 113 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow113 : Fin 8 → ℚ := ![0, 0, (mkRat 1400 13), (mkRat (-1400) 13), (mkRat (-1400) 13), (mkRat 1400 13), 0, 0]
/-- Rational coefficient vector 114 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow114 : Fin 8 → ℚ := ![0, 0, (mkRat (-1800) 13), (mkRat 1800 13), 0, 0, 0, 0]
/-- Rational coefficient vector 115 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow115 : Fin 8 → ℚ := ![(mkRat 1400 13), 0, (mkRat 1400 13), 0, (mkRat (-1400) 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 116). -/
def coordinateRow116 : Fin 8 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 111 1400), (mkRat 31 350), (mkRat 93 700), (mkRat 93 700), (mkRat 31 175), (mkRat 421 1400)]
/-- Rational coefficient vector 117 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow117 : Fin 8 → ℚ := ![(mkRat 655 13), (mkRat 655 13), (mkRat 655 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat 655 13), (mkRat (-345) 13)]
/-- Rational coefficient vector 118 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow118 : Fin 8 → ℚ := ![0, (mkRat (-1400) 13), (mkRat (-1400) 13), 0, (mkRat 1400 13), 0, 0, 0]
/-- Rational coefficient vector 119 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow119 : Fin 8 → ℚ := ![(mkRat (-2000) 13), (mkRat 2000 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 120 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow120 : Fin 8 → ℚ := ![0, (mkRat 2000 13), 0, (mkRat 2000 13), (mkRat (-2000) 13), 0, 0, 0]
/-- Rational coefficient vector 121 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow121 : Fin 8 → ℚ := ![0, (mkRat 2000 13), 0, 0, 0, (mkRat 2000 13), (mkRat (-2000) 13), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 122). -/
def coordinateRow122 : Fin 8 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 225), (mkRat 19 225), (mkRat 241 1800), (mkRat 241 1800), (mkRat 317 1800), (mkRat 109 360)]
/-- Rational coefficient vector 123 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow123 : Fin 8 → ℚ := ![0, 0, (mkRat (-1400) 13), (mkRat 1400 13), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 124). -/
def coordinateRow124 : Fin 8 → ℚ := ![(mkRat 97 2400), (mkRat 97 2400), (mkRat 69 800), (mkRat 69 800), (mkRat 317 2400), (mkRat 317 2400), (mkRat 427 2400), (mkRat 731 2400)]
/-- Rational coefficient vector 125 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow125 : Fin 8 → ℚ := ![(mkRat (-3000) 13), (mkRat 3000 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 126 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow126 : Fin 8 → ℚ := ![0, (mkRat (-2400) 13), 0, (mkRat (-2400) 13), (mkRat 2400 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 127). -/
def coordinateRow127 : Fin 8 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 83 1000), (mkRat 179 2000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 179 1000), (mkRat 607 2000)]
/-- Rational coefficient vector 128 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow128 : Fin 8 → ℚ := ![0, 0, (mkRat (-1400) 13), 0, (mkRat 1400 13), (mkRat 1400 13), (mkRat (-1400) 13), 0]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow129 : Fin 8 → ℚ := ![0, (mkRat (-2000) 13), 0, 0, 0, (mkRat (-2000) 13), (mkRat 2000 13), 0]
/-- Rational coefficient vector 130 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow130 : Fin 8 → ℚ := ![0, 200, 0, 200, -200, 0, 0, 0]
/-- Rational coefficient vector 131 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow131 : Fin 8 → ℚ := ![-200, 200, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 132). -/
def coordinateRow132 : Fin 8 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 289 1600), (mkRat 483 1600)]
/-- Rational coefficient vector 133 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow133 : Fin 8 → ℚ := ![(mkRat 655 13), (mkRat 655 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat 655 13), (mkRat 655 13), (mkRat (-345) 13), (mkRat (-345) 13)]
/-- Rational coefficient vector 134 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow134 : Fin 8 → ℚ := ![(mkRat (-1600) 13), 0, (mkRat 1600 13), (mkRat (-1600) 13), 0, (mkRat (-1600) 13), (mkRat 1600 13), 0]
/-- Rational coefficient vector 135 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow135 : Fin 8 → ℚ := ![(mkRat 2000 13), (mkRat (-2000) 13), (mkRat (-2000) 13), (mkRat 2000 13), 0, 0, 0, 0]
/-- Rational coefficient vector 136 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow136 : Fin 8 → ℚ := ![0, (mkRat (-1600) 13), 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0]
/-- Rational coefficient vector 137 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow137 : Fin 8 → ℚ := ![(mkRat (-2200) 13), (mkRat 2200 13), (mkRat 2200 13), (mkRat (-2200) 13), 0, 0, 0, 0]
/-- Rational coefficient vector 138 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow138 : Fin 8 → ℚ := ![0, 0, (mkRat 1600 13), 0, (mkRat (-1600) 13), (mkRat (-1600) 13), (mkRat 1600 13), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 139). -/
def coordinateRow139 : Fin 8 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 47 560), (mkRat 31 350), (mkRat 359 2800), (mkRat 93 700), (mkRat 69 400), (mkRat 171 560)]
/-- Rational coefficient vector 140 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow140 : Fin 8 → ℚ := ![(mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat 496 13)]
/-- Rational coefficient vector 141 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow141 : Fin 8 → ℚ := ![(mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 142 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow142 : Fin 8 → ℚ := ![(mkRat (-2421) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat (-621) 13)]
/-- Rational coefficient vector 143 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow143 : Fin 8 → ℚ := ![(mkRat 3766 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 966 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 144). -/
def coordinateRow144 : Fin 8 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 9 100), (mkRat 13 100), (mkRat 13 100), (mkRat 17 100), (mkRat 61 200)]
/-- Rational coefficient vector 145 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow145 : Fin 8 → ℚ := ![269, 69, -131, 69, 69, -131, -131, 69]
/-- Rational coefficient vector 146 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow146 : Fin 8 → ℚ := ![0, 0, 0, 0, (mkRat (-2800) 13), (mkRat 2800 13), 0, 0]
/-- Rational coefficient vector 147 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow147 : Fin 8 → ℚ := ![(mkRat (-2421) 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat (-621) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 148). -/
def coordinateRow148 : Fin 8 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 19 150), (mkRat 317 2400), (mkRat 69 400), (mkRat 731 2400)]
/-- Rational coefficient vector 149 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow149 : Fin 8 → ℚ := ![(mkRat 3228 13), (mkRat 828 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat (-1572) 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat 828 13)]
/-- Rational coefficient vector 150 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow150 : Fin 8 → ℚ := ![0, 0, (mkRat (-2800) 13), (mkRat 2800 13), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 151). -/
def coordinateRow151 : Fin 8 → ℚ := ![(mkRat 103 2200), (mkRat 103 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 373 2200), (mkRat 669 2200)]
/-- Rational coefficient vector 152 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow152 : Fin 8 → ℚ := ![(mkRat (-414) 13), (mkRat (-414) 13), (mkRat 786 13), (mkRat 786 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat 786 13), (mkRat (-414) 13)]
/-- Rational coefficient vector 153 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow153 : Fin 8 → ℚ := ![(mkRat (-1600) 13), 0, 0, (mkRat (-1600) 13), 0, (mkRat 1600 13), 0, 0]
/-- Rational coefficient vector 154 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow154 : Fin 8 → ℚ := ![(mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 155 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow155 : Fin 8 → ℚ := ![(mkRat (-621) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat (-621) 13)]
/-- Rational coefficient vector 156 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow156 : Fin 8 → ℚ := ![-1, 0, 0, 0, 0, -1, 1, 0]
/-- Rational coefficient vector 157 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow157 : Fin 8 → ℚ := ![1, 0, 1, 0, -1, 0, 0, 0]
/-- Rational coefficient vector 158 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow158 : Fin 8 → ℚ := ![0, -1, -1, 0, 1, 0, 0, 0]
/-- Rational coefficient vector 159 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow159 : Fin 8 → ℚ := ![269, 69, -131, 69, -131, 69, -131, 69]
/-- Rational coefficient vector 160 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow160 : Fin 8 → ℚ := ![269, 69, 69, -131, -131, 69, -131, 69]
/-- Rational coefficient vector 161 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow161 : Fin 8 → ℚ := ![0, -1, 0, 0, 0, -1, 1, 0]
/-- Rational coefficient vector 162 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow162 : Fin 8 → ℚ := ![0, 0, 1, 0, -1, -1, 1, 0]
/-- Rational coefficient vector 163 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow163 : Fin 8 → ℚ := ![1, 0, -1, 1, 1, 0, -1, 0]
/-- Rational coefficient vector 164 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow164 : Fin 8 → ℚ := ![-1, 0, 1, -1, 0, -1, 1, 0]
/-- Rational coefficient vector 165 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow165 : Fin 8 → ℚ := ![-1, 1, 1, -1, 0, 0, 0, 0]
/-- Rational coefficient vector 166 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow166 : Fin 8 → ℚ := ![69, 69, -131, -131, -131, 269, -131, 69]
/-- Rational coefficient vector 167 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow167 : Fin 8 → ℚ := ![0, -1, 0, -1, 1, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 168). -/
def coordinateRow168 : Fin 8 → ℚ := ![(mkRat 7 200), (mkRat 17 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 200), (mkRat 31 200), (mkRat 19 100), (mkRat 107 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 169). -/
def coordinateRow169 : Fin 8 → ℚ := ![(mkRat 97 2600), (mkRat 97 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 2 13), (mkRat 2 13), (mkRat 503 2600), (mkRat 703 2600)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 170). -/
def coordinateRow170 : Fin 8 → ℚ := ![(mkRat 41 1000), (mkRat 41 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 19 125), (mkRat 19 125), (mkRat 193 1000), (mkRat 269 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 171). -/
def coordinateRow171 : Fin 8 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 11 140), (mkRat 107 700), (mkRat 107 700), (mkRat 269 1400), (mkRat 373 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 172). -/
def coordinateRow172 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 150), (mkRat 23 150), (mkRat 39 200), (mkRat 161 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 173). -/
def coordinateRow173 : Fin 8 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 1100), (mkRat 43 550), (mkRat 169 1100), (mkRat 169 1100), (mkRat 427 2200), (mkRat 593 2200)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 174). -/
def coordinateRow174 : Fin 8 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 79 1000), (mkRat 19 125), (mkRat 31 200), (mkRat 193 1000), (mkRat 269 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 175). -/
def coordinateRow175 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 150), (mkRat 47 300), (mkRat 23 120), (mkRat 161 600)]
/-- Rational coefficient vector 176 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow176 : Fin 8 → ℚ := ![(mkRat (-400) 3), (mkRat 400 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 177 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow177 : Fin 8 → ℚ := ![(mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6)]
/-- Rational coefficient vector 178 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow178 : Fin 8 → ℚ := ![(mkRat 655 6), (mkRat 655 6), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat 655 6)]
/-- Rational coefficient vector 179 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow179 : Fin 8 → ℚ := ![(mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 807 2), (mkRat (-393) 2)]
/-- Rational coefficient vector 180 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow180 : Fin 8 → ℚ := ![(mkRat (-655) 3), 115, 115, 115, (mkRat (-1655) 3), 115, 115, 115]
/-- Rational coefficient vector 181 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow181 : Fin 8 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 182). -/
def coordinateRow182 : Fin 8 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 19 250), (mkRat 31 200), (mkRat 31 200), (mkRat 193 1000), (mkRat 269 1000)]
/-- Rational coefficient vector 183 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow183 : Fin 8 → ℚ := ![0, 0, 0, 0, -300, 300, 0, 0]
/-- Rational coefficient vector 184 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow184 : Fin 8 → ℚ := ![(mkRat 655 3), -115, -115, -115, (mkRat 1655 3), -115, -115, -115]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 185). -/
def coordinateRow185 : Fin 8 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 121 800), (mkRat 31 200), (mkRat 31 160), (mkRat 107 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 186). -/
def coordinateRow186 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 2 25), (mkRat 23 150), (mkRat 23 150), (mkRat 23 120), (mkRat 161 600)]
/-- Rational coefficient vector 187 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow187 : Fin 8 → ℚ := ![0, 0, (mkRat 700 3), 0, 0, 0, (mkRat 700 3), (mkRat (-700) 3)]
/-- Rational coefficient vector 188 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow188 : Fin 8 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-807) 2), (mkRat 393 2)]
/-- Rational coefficient vector 189 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow189 : Fin 8 → ℚ := ![0, 0, (mkRat (-1100) 3), 0, (mkRat 1100 3), 0, (mkRat 1100 3), (mkRat (-1100) 3)]
/-- Rational coefficient vector 190 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow190 : Fin 8 → ℚ := ![(mkRat (-1441) 6), (mkRat 253 2), (mkRat (-1441) 6), (mkRat 253 2), (mkRat (-1441) 6), (mkRat 253 2), (mkRat 2959 6), (mkRat (-1441) 6)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 191). -/
def coordinateRow191 : Fin 8 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 200), (mkRat 31 200), (mkRat 19 100), (mkRat 107 400)]
/-- Rational coefficient vector 192 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow192 : Fin 8 → ℚ := ![(mkRat 524 3), -92, (mkRat 524 3), -92, (mkRat 524 3), -92, (mkRat (-1076) 3), (mkRat 524 3)]
/-- Rational coefficient vector 193 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow193 : Fin 8 → ℚ := ![0, 0, (mkRat (-1000) 3), 0, (mkRat 1000 3), 0, (mkRat 1000 3), (mkRat (-1000) 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 194). -/
def coordinateRow194 : Fin 8 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 13 175), (mkRat 11 140), (mkRat 107 700), (mkRat 107 700), (mkRat 269 1400), (mkRat 379 1400)]
/-- Rational coefficient vector 195 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow195 : Fin 8 → ℚ := ![(mkRat 655 6), (mkRat 655 6), (mkRat 655 6), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat 655 6), (mkRat (-115) 2)]
/-- Rational coefficient vector 196 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow196 : Fin 8 → ℚ := ![0, 0, (mkRat (-700) 3), 0, 0, 0, (mkRat (-700) 3), (mkRat 700 3)]
/-- Rational coefficient vector 197 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow197 : Fin 8 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 198 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow198 : Fin 8 → ℚ := ![0, 0, 0, 300, 0, 0, 300, -300]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 199). -/
def coordinateRow199 : Fin 8 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 43 550), (mkRat 43 550), (mkRat 169 1100), (mkRat 169 1100), (mkRat 421 2200), (mkRat 593 2200)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 200). -/
def coordinateRow200 : Fin 8 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 31 400), (mkRat 31 400), (mkRat 61 400), (mkRat 31 200), (mkRat 77 400), (mkRat 27 100)]
/-- Rational coefficient vector 201 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow201 : Fin 8 → ℚ := ![(mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2)]
/-- Rational coefficient vector 202 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow202 : Fin 8 → ℚ := ![(mkRat 524 3), -92, -92, -92, (mkRat 524 3), (mkRat 524 3), -92, -92]
/-- Rational coefficient vector 203 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow203 : Fin 8 → ℚ := ![0, 0, (mkRat 1100 3), 0, 0, (mkRat (-1100) 3), (mkRat (-1100) 3), (mkRat 1100 3)]
/-- Rational coefficient vector 204 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow204 : Fin 8 → ℚ := ![0, 0, -300, 0, 0, 300, 300, -300]
/-- Rational coefficient vector 205 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow205 : Fin 8 → ℚ := ![0, 0, 400, 0, -400, 0, -400, 400]
/-- Rational coefficient vector 206 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow206 : Fin 8 → ℚ := ![(mkRat (-655) 3), 115, (mkRat (-655) 3), 115, (mkRat (-655) 3), 115, (mkRat 1345 3), (mkRat (-655) 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 10 (vector 207). -/
def coordinateRow207 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 150), (mkRat 23 150), (mkRat 23 120), (mkRat 163 600)]
/-- Rational coefficient vector 208 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow208 : Fin 8 → ℚ := ![0, 0, 0, -300, 0, 0, -300, 300]
/-- Rational coefficient vector 209 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow209 : Fin 8 → ℚ := ![(mkRat 524 3), -92, (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, -92]
/-- Rational coefficient vector 210 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow210 : Fin 8 → ℚ := ![131, -69, -69, -69, 331, -69, -69, -69]
/-- Rational coefficient vector 211 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow211 : Fin 8 → ℚ := ![0, 0, 1, 0, -1, 0, -1, 1]
/-- Rational coefficient vector 212 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow212 : Fin 8 → ℚ := ![131, -69, 131, -69, 131, -69, -269, 131]
/-- Rational coefficient vector 213 for linear forms on the atom exponents in the 8-atom cover, part 10. -/
def coordinateRow213 : Fin 8 → ℚ := ![0, 0, -1, 0, 0, 1, 1, -1]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 8-atom cover, part 10. -/
def quadratureSimplex0 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, ![300, -300, 0, 300, 0, 300, 0, -300], coordinateRow13, coordinateRow14], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 8-atom cover, part 10. -/
def quadratureSimplex1 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow15, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, ![0, 0, 0, 300, 300, 0, 0, -300], coordinateRow16, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 8-atom cover, part 10. -/
def quadratureSimplex2 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow18, coordinateRow15, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow19, coordinateRow20, ![(mkRat 1000 3), (mkRat (-1000) 3), 0, (mkRat 1000 3), 0, (mkRat 1000 3), 0, (mkRat (-1000) 3)], coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 8-atom cover, part 10. -/
def quadratureSimplex3 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow21, coordinateRow4, coordinateRow18, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow22, coordinateRow23, coordinateRow19, coordinateRow20, ![0, 0, 0, 400, 0, 400, 0, -400]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 8-atom cover, part 10. -/
def quadratureSimplex4 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow21, coordinateRow4, coordinateRow6, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow22, coordinateRow23, coordinateRow12, ![0, 0, 0, (mkRat 1100 3), (mkRat 1100 3), 0, 0, (mkRat (-1100) 3)], coordinateRow14], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 8-atom cover, part 10. -/
def quadratureSimplex5 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow24, coordinateRow5, coordinateRow6, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow25, coordinateRow12, coordinateRow26, coordinateRow27, coordinateRow13, coordinateRow14], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 8-atom cover, part 10. -/
def quadratureSimplex6 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow24, coordinateRow5, coordinateRow15, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow25, coordinateRow12, coordinateRow26, coordinateRow28, coordinateRow16, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 8-atom cover, part 10. -/
def quadratureSimplex7 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow24, coordinateRow15, coordinateRow7, coordinateRow29],
       ![coordinateRow8, coordinateRow9, coordinateRow25, coordinateRow12, ![(mkRat 700 3), (mkRat (-700) 3), (mkRat 700 3), (mkRat 700 3), (mkRat 700 3), (mkRat 700 3), 0, (mkRat (-1400) 3)], coordinateRow30, coordinateRow17, coordinateRow31], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 8-atom cover, part 10. -/
def quadratureSimplex8 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow18, coordinateRow15, coordinateRow7, coordinateRow29],
       ![coordinateRow8, coordinateRow9, coordinateRow25, ![(mkRat 700 3), (mkRat (-700) 3), (mkRat 700 3), (mkRat 700 3), (mkRat 700 3), (mkRat 700 3), (mkRat (-700) 3), (mkRat (-700) 3)], ![(mkRat (-800) 3), (mkRat 800 3), (mkRat (-800) 3), (mkRat (-800) 3), (mkRat (-800) 3), (mkRat (-800) 3), 0, (mkRat 1600 3)], coordinateRow30, coordinateRow17, ![(mkRat 1600 3), (mkRat (-1600) 3), (mkRat 1600 3), 0, 0, (mkRat 1600 3), 0, (mkRat (-1600) 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 8-atom cover, part 10. -/
def quadratureSimplex9 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow21, coordinateRow32, coordinateRow18, coordinateRow29],
       ![coordinateRow8, coordinateRow9, coordinateRow33, coordinateRow22, coordinateRow34, ![0, 0, 0, (mkRat (-2600) 3), (mkRat (-1300) 3), (mkRat (-1300) 3), (mkRat 1300 3), (mkRat 1300 3)], coordinateRow35, ![0, 0, 0, (mkRat 1600 3), 0, (mkRat 1600 3), 0, (mkRat (-1600) 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 8-atom cover, part 10. -/
def quadratureSimplex10 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow21, coordinateRow18, coordinateRow7, coordinateRow29],
       ![coordinateRow8, coordinateRow9, coordinateRow33, coordinateRow22, ![-300, 300, 0, -600, -300, -300, 300, 300], coordinateRow35, ![0, 0, 0, 800, 400, 400, -400, -400], coordinateRow36], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 8-atom cover, part 10. -/
def quadratureSimplex11 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow18, coordinateRow15, coordinateRow7, coordinateRow29],
       ![coordinateRow8, coordinateRow9, coordinateRow33, ![(mkRat (-700) 3), (mkRat 700 3), (mkRat (-700) 3), (mkRat (-700) 3), (mkRat (-700) 3), (mkRat (-700) 3), (mkRat 700 3), (mkRat 700 3)], coordinateRow35, ![(mkRat 1000 3), (mkRat (-1000) 3), 0, (mkRat 2000 3), (mkRat 1000 3), (mkRat 1000 3), (mkRat (-1000) 3), (mkRat (-1000) 3)], coordinateRow17, coordinateRow36], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 8-atom cover, part 10. -/
def quadratureSimplex12 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow37, coordinateRow3, coordinateRow21, coordinateRow32, coordinateRow18],
       ![coordinateRow8, coordinateRow38, coordinateRow33, ![0, 0, 0, (mkRat (-1400) 3), 0, (mkRat (-1400) 3), 0, (mkRat 1400 3)], coordinateRow22, coordinateRow34, ![0, 0, 0, 0, (mkRat (-1300) 3), (mkRat 1300 3), (mkRat 1300 3), (mkRat (-1300) 3)], coordinateRow35], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 8-atom cover, part 10. -/
def quadratureSimplex13 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow37, coordinateRow3, coordinateRow21, coordinateRow39, coordinateRow18],
       ![coordinateRow8, coordinateRow38, coordinateRow33, ![0, 0, 0, (mkRat (-1400) 3), (mkRat (-1400) 3), 0, (mkRat 1400 3), 0], coordinateRow22, coordinateRow34, ![0, 0, 0, 0, 300, -300, -300, 300], coordinateRow40], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 8-atom cover, part 10. -/
def quadratureSimplex14 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow21, coordinateRow39, coordinateRow4, coordinateRow18],
       ![coordinateRow8, coordinateRow38, coordinateRow10, coordinateRow22, coordinateRow34, ![0, 0, 0, -300, 0, -300, 0, 300], coordinateRow19, coordinateRow40], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 8-atom cover, part 10. -/
def quadratureSimplex15 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow41, coordinateRow24, coordinateRow5, coordinateRow6, coordinateRow7],
       ![coordinateRow42, coordinateRow9, coordinateRow12, coordinateRow43, coordinateRow44, coordinateRow27, coordinateRow13, coordinateRow14], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 8-atom cover, part 10. -/
def quadratureSimplex16 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow41, coordinateRow24, coordinateRow5, coordinateRow15, coordinateRow7],
       ![coordinateRow42, coordinateRow9, coordinateRow12, coordinateRow43, coordinateRow44, coordinateRow28, coordinateRow16, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 8-atom cover, part 10. -/
def quadratureSimplex17 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow41, coordinateRow24, coordinateRow15, coordinateRow7, coordinateRow29],
       ![coordinateRow42, coordinateRow9, coordinateRow12, coordinateRow43, ![(mkRat 217 3), (mkRat 217 3), (mkRat 217 3), (mkRat 217 3), (mkRat 217 3), (mkRat (-1183) 3), (mkRat 917 3), -161], coordinateRow30, coordinateRow17, coordinateRow31], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 8-atom cover, part 10. -/
def quadratureSimplex18 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow41, coordinateRow45, coordinateRow15, coordinateRow7, coordinateRow29],
       ![coordinateRow42, coordinateRow9, coordinateRow12, ![(mkRat 524 3), -92, (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, (mkRat 524 3), (mkRat (-1076) 3)], ![-93, -93, -93, -93, -93, 507, -393, 207], coordinateRow30, coordinateRow17, coordinateRow46], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 8-atom cover, part 10. -/
def quadratureSimplex19 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow18, coordinateRow45, coordinateRow15, coordinateRow7, coordinateRow29],
       ![coordinateRow42, coordinateRow9, coordinateRow47, ![(mkRat (-524) 3), 92, (mkRat (-524) 3), (mkRat (-524) 3), (mkRat (-524) 3), 92, (mkRat (-524) 3), (mkRat 1076 3)], ![(mkRat 207 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2), (mkRat 207 2), (mkRat 807 2), (mkRat (-393) 2), (mkRat (-393) 2)], coordinateRow30, coordinateRow17, coordinateRow46], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 8-atom cover, part 10. -/
def quadratureSimplex20 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow61],
       ![coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 8-atom cover, part 10. -/
def quadratureSimplex21 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow70, coordinateRow61],
       ![coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow65, coordinateRow66, coordinateRow71, coordinateRow72, coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 8-atom cover, part 10. -/
def quadratureSimplex22 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow74, coordinateRow70, coordinateRow61],
       ![coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow65, coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 8-atom cover, part 10. -/
def quadratureSimplex23 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow74, coordinateRow70, coordinateRow78],
       ![coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow79, coordinateRow75, coordinateRow80, coordinateRow81, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 8-atom cover, part 10. -/
def quadratureSimplex24 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow74, coordinateRow83, coordinateRow78],
       ![coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow79, coordinateRow75, coordinateRow84, coordinateRow85, coordinateRow86], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 8-atom cover, part 10. -/
def quadratureSimplex25 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow70, coordinateRow78],
       ![coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow79, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 8-atom cover, part 10. -/
def quadratureSimplex26 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow57, coordinateRow59, coordinateRow70, coordinateRow61, coordinateRow90],
       ![coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow91, coordinateRow92, coordinateRow72, coordinateRow73, coordinateRow93], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 8-atom cover, part 10. -/
def quadratureSimplex27 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow57, coordinateRow59, coordinateRow70, coordinateRow90, coordinateRow78],
       ![coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow91, coordinateRow92, coordinateRow89, coordinateRow94, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 8-atom cover, part 10. -/
def quadratureSimplex28 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow57, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow90],
       ![coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow91, coordinateRow95, coordinateRow68, coordinateRow69, coordinateRow93], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 8-atom cover, part 10. -/
def quadratureSimplex29 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow59, coordinateRow96, coordinateRow97, coordinateRow61, coordinateRow90],
       ![coordinateRow62, coordinateRow63, coordinateRow98, coordinateRow95, coordinateRow99, coordinateRow100, coordinateRow101, coordinateRow93], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 8-atom cover, part 10. -/
def quadratureSimplex30 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow59, coordinateRow96, coordinateRow97, coordinateRow102, coordinateRow90],
       ![coordinateRow62, coordinateRow63, coordinateRow98, coordinateRow95, coordinateRow99, coordinateRow103, coordinateRow104, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 8-atom cover, part 10. -/
def quadratureSimplex31 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow59, coordinateRow96, coordinateRow60, coordinateRow61, coordinateRow90],
       ![coordinateRow62, coordinateRow63, coordinateRow98, coordinateRow95, coordinateRow106, coordinateRow107, coordinateRow69, coordinateRow93], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 8-atom cover, part 10. -/
def quadratureSimplex32 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow59, coordinateRow70, coordinateRow97, coordinateRow61, coordinateRow90],
       ![coordinateRow62, coordinateRow63, coordinateRow98, coordinateRow92, coordinateRow72, coordinateRow108, coordinateRow101, coordinateRow93], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 8-atom cover, part 10. -/
def quadratureSimplex33 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow59, coordinateRow70, coordinateRow97, coordinateRow102, coordinateRow90],
       ![coordinateRow62, coordinateRow63, coordinateRow98, coordinateRow92, coordinateRow72, coordinateRow109, coordinateRow104, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 8-atom cover, part 10. -/
def quadratureSimplex34 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow59, coordinateRow70, coordinateRow102, coordinateRow90, coordinateRow78],
       ![coordinateRow62, coordinateRow63, coordinateRow98, coordinateRow92, coordinateRow89, ![0, 0, (mkRat 2200 13), 0, (mkRat (-2200) 13), (mkRat (-2200) 13), (mkRat 2200 13), 0], coordinateRow105, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 8-atom cover, part 10. -/
def quadratureSimplex35 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow58, coordinateRow59, coordinateRow96, coordinateRow60, coordinateRow61],
       ![coordinateRow62, coordinateRow63, coordinateRow110, coordinateRow66, coordinateRow67, coordinateRow111, coordinateRow112, coordinateRow69], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 8-atom cover, part 10. -/
def quadratureSimplex36 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow58, coordinateRow59, coordinateRow96, coordinateRow97, coordinateRow61],
       ![coordinateRow62, coordinateRow63, coordinateRow110, coordinateRow66, coordinateRow67, coordinateRow99, coordinateRow113, coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 8-atom cover, part 10. -/
def quadratureSimplex37 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow58, coordinateRow59, coordinateRow70, coordinateRow97, coordinateRow61],
       ![coordinateRow62, coordinateRow63, coordinateRow110, coordinateRow66, coordinateRow71, coordinateRow72, coordinateRow115, coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 8-atom cover, part 10. -/
def quadratureSimplex38 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow58, coordinateRow74, coordinateRow70, coordinateRow97, coordinateRow61],
       ![coordinateRow62, coordinateRow63, coordinateRow110, coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow115, coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 8-atom cover, part 10. -/
def quadratureSimplex39 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow116, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow61],
       ![coordinateRow62, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 8-atom cover, part 10. -/
def quadratureSimplex40 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow116, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow70, coordinateRow61],
       ![coordinateRow62, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow66, coordinateRow71, coordinateRow72, coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 8-atom cover, part 10. -/
def quadratureSimplex41 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow116, coordinateRow57, coordinateRow58, coordinateRow74, coordinateRow70, coordinateRow61],
       ![coordinateRow62, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 8-atom cover, part 10. -/
def quadratureSimplex42 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow116, coordinateRow57, coordinateRow58, coordinateRow74, coordinateRow70, coordinateRow78],
       ![coordinateRow62, coordinateRow117, coordinateRow118, coordinateRow120, coordinateRow75, coordinateRow80, coordinateRow81, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 8-atom cover, part 10. -/
def quadratureSimplex43 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow116, coordinateRow57, coordinateRow58, coordinateRow74, coordinateRow83, coordinateRow78],
       ![coordinateRow62, coordinateRow117, coordinateRow118, coordinateRow120, coordinateRow75, coordinateRow84, coordinateRow85, coordinateRow86], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 8-atom cover, part 10. -/
def quadratureSimplex44 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow116, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow70, coordinateRow78],
       ![coordinateRow62, coordinateRow117, coordinateRow118, coordinateRow120, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 8-atom cover, part 10. -/
def quadratureSimplex45 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow116, coordinateRow57, coordinateRow59, coordinateRow70, coordinateRow61, coordinateRow90],
       ![coordinateRow62, coordinateRow117, coordinateRow118, coordinateRow121, coordinateRow92, coordinateRow72, coordinateRow73, coordinateRow93], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 8-atom cover, part 10. -/
def quadratureSimplex46 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow116, coordinateRow57, coordinateRow59, coordinateRow70, coordinateRow90, coordinateRow78],
       ![coordinateRow62, coordinateRow117, coordinateRow118, coordinateRow121, coordinateRow92, coordinateRow89, coordinateRow94, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 8-atom cover, part 10. -/
def quadratureSimplex47 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow116, coordinateRow57, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow90],
       ![coordinateRow62, coordinateRow117, coordinateRow118, coordinateRow121, coordinateRow95, coordinateRow68, coordinateRow69, coordinateRow93], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 8-atom cover, part 10. -/
def quadratureSimplex48 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow116, coordinateRow58, coordinateRow74, coordinateRow122, coordinateRow83, coordinateRow78],
       ![coordinateRow62, coordinateRow117, coordinateRow123, coordinateRow75, coordinateRow84, ![0, (mkRat (-1800) 13), 0, (mkRat (-1800) 13), (mkRat 1800 13), 0, 0, 0], ![(mkRat (-1572) 13), (mkRat 3228 13), (mkRat (-1572) 13), (mkRat (-1572) 13), (mkRat 828 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat 828 13)], coordinateRow86], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 8-atom cover, part 10. -/
def quadratureSimplex49 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow116, coordinateRow58, coordinateRow74, coordinateRow122, coordinateRow124, coordinateRow78],
       ![coordinateRow62, coordinateRow117, coordinateRow123, coordinateRow75, coordinateRow84, ![(mkRat (-1179) 13), (mkRat 621 13), (mkRat (-1179) 13), (mkRat (-2979) 13), (mkRat 2421 13), (mkRat 621 13), (mkRat (-1179) 13), (mkRat 621 13)], ![(mkRat 1572 13), (mkRat (-3228) 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13)], coordinateRow125], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 8-atom cover, part 10. -/
def quadratureSimplex50 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow116, coordinateRow58, coordinateRow74, coordinateRow70, coordinateRow124, coordinateRow78],
       ![coordinateRow62, coordinateRow117, coordinateRow123, coordinateRow75, coordinateRow80, coordinateRow81, coordinateRow126, coordinateRow125], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 8-atom cover, part 10. -/
def quadratureSimplex51 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow116, coordinateRow58, coordinateRow59, coordinateRow70, coordinateRow124, coordinateRow78],
       ![coordinateRow62, coordinateRow117, coordinateRow123, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow126, coordinateRow125], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 8-atom cover, part 10. -/
def quadratureSimplex52 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow116, coordinateRow59, coordinateRow70, coordinateRow127, coordinateRow90, coordinateRow78],
       ![coordinateRow62, coordinateRow117, coordinateRow128, coordinateRow92, coordinateRow89, coordinateRow129, coordinateRow130, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 8-atom cover, part 10. -/
def quadratureSimplex53 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow116, coordinateRow59, coordinateRow70, coordinateRow127, coordinateRow124, coordinateRow78],
       ![coordinateRow62, coordinateRow117, coordinateRow128, coordinateRow92, coordinateRow89, ![0, 0, 0, (mkRat 2000 13), (mkRat (-2000) 13), (mkRat (-2000) 13), (mkRat 2000 13), 0], coordinateRow126, coordinateRow125], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 8-atom cover, part 10. -/
def quadratureSimplex54 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow116, coordinateRow59, coordinateRow70, coordinateRow61, coordinateRow127, coordinateRow90],
       ![coordinateRow62, coordinateRow117, coordinateRow128, coordinateRow92, coordinateRow72, coordinateRow73, coordinateRow129, coordinateRow131], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 8-atom cover, part 10. -/
def quadratureSimplex55 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow116, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow127, coordinateRow90],
       ![coordinateRow62, coordinateRow117, coordinateRow128, coordinateRow95, coordinateRow68, coordinateRow69, coordinateRow129, coordinateRow131], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 8-atom cover, part 10. -/
def quadratureSimplex56 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow59, coordinateRow70, coordinateRow97, coordinateRow132, coordinateRow127, coordinateRow90],
       ![coordinateRow62, coordinateRow133, coordinateRow92, coordinateRow72, coordinateRow109, coordinateRow134, coordinateRow135, coordinateRow131], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 8-atom cover, part 10. -/
def quadratureSimplex57 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow59, coordinateRow70, coordinateRow97, coordinateRow132, coordinateRow102, coordinateRow90],
       ![coordinateRow62, coordinateRow133, coordinateRow92, coordinateRow72, coordinateRow109, coordinateRow136, coordinateRow137, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 8-atom cover, part 10. -/
def quadratureSimplex58 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow59, coordinateRow70, coordinateRow97, coordinateRow61, coordinateRow127, coordinateRow90],
       ![coordinateRow62, coordinateRow133, coordinateRow92, coordinateRow72, coordinateRow108, coordinateRow101, coordinateRow129, coordinateRow131], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 8-atom cover, part 10. -/
def quadratureSimplex59 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow59, coordinateRow70, coordinateRow132, coordinateRow127, coordinateRow90, coordinateRow78],
       ![coordinateRow62, coordinateRow133, coordinateRow92, coordinateRow89, coordinateRow138, ![0, (mkRat (-2000) 13), (mkRat (-2000) 13), 0, (mkRat 2000 13), 0, 0, 0], coordinateRow130, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 8-atom cover, part 10. -/
def quadratureSimplex60 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow59, coordinateRow70, coordinateRow132, coordinateRow127, coordinateRow124, coordinateRow78],
       ![coordinateRow62, coordinateRow133, coordinateRow92, coordinateRow89, coordinateRow138, coordinateRow79, coordinateRow126, coordinateRow125], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 8-atom cover, part 10. -/
def quadratureSimplex61 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow59, coordinateRow70, coordinateRow132, coordinateRow102, coordinateRow90, coordinateRow78],
       ![coordinateRow62, coordinateRow133, coordinateRow92, coordinateRow89, coordinateRow136, ![0, (mkRat 2200 13), (mkRat 2200 13), 0, (mkRat (-2200) 13), 0, 0, 0], coordinateRow105, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 8-atom cover, part 10. -/
def quadratureSimplex62 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow59, coordinateRow96, coordinateRow97, coordinateRow132, coordinateRow127, coordinateRow90],
       ![coordinateRow62, coordinateRow133, coordinateRow95, coordinateRow99, coordinateRow103, coordinateRow134, coordinateRow135, coordinateRow131], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 8-atom cover, part 10. -/
def quadratureSimplex63 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow59, coordinateRow96, coordinateRow97, coordinateRow132, coordinateRow102, coordinateRow90],
       ![coordinateRow62, coordinateRow133, coordinateRow95, coordinateRow99, coordinateRow103, coordinateRow136, coordinateRow137, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 8-atom cover, part 10. -/
def quadratureSimplex64 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow54, coordinateRow55, coordinateRow59, coordinateRow96, coordinateRow97, coordinateRow61, coordinateRow127, coordinateRow90],
       ![coordinateRow62, coordinateRow133, coordinateRow95, coordinateRow99, coordinateRow100, coordinateRow101, coordinateRow129, coordinateRow131], 0, []⟩

end LeanGoldbach.CubeRootEightPolytopePart10
