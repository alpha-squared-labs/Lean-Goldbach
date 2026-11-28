/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeValidity

namespace LeanGoldbach.CubeRootEightPolytopePart24

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 0). -/
def coordinateRow0 : Fin 8 → ℚ := ![(mkRat 7 200), (mkRat 41 600), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 83 600), (mkRat 31 150), (mkRat 29 120)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 1). -/
def coordinateRow1 : Fin 8 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 83 600), (mkRat 31 150), (mkRat 29 120)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 2). -/
def coordinateRow2 : Fin 8 → ℚ := ![(mkRat 3 50), (mkRat 3 50), (mkRat 19 200), (mkRat 19 200), (mkRat 19 200), (mkRat 31 200), (mkRat 19 100), (mkRat 1 4)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 3). -/
def coordinateRow3 : Fin 8 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 1 10), (mkRat 1 10), (mkRat 1 10), (mkRat 31 200), (mkRat 1 5), (mkRat 51 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 4). -/
def coordinateRow4 : Fin 8 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 79 700), (mkRat 207 1400), (mkRat 69 350), (mkRat 69 280)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 5). -/
def coordinateRow5 : Fin 8 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 37 350), (mkRat 37 350), (mkRat 207 1400), (mkRat 69 350), (mkRat 69 280)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 6). -/
def coordinateRow6 : Fin 8 → ℚ := ![(mkRat 19 400), (mkRat 19 400), (mkRat 19 200), (mkRat 81 800), (mkRat 81 800), (mkRat 31 200), (mkRat 81 400), (mkRat 1 4)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 7). -/
def coordinateRow7 : Fin 8 → ℚ := ![(mkRat 131 2600), (mkRat 131 2600), (mkRat 121 1300), (mkRat 131 1300), (mkRat 131 1300), (mkRat 393 2600), (mkRat 131 650), (mkRat 131 520)]
/-- Rational coefficient vector 8 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow8 : Fin 8 → ℚ := ![-30, 30, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow9 : Fin 8 → ℚ := ![(mkRat 393 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat (-207) 10)]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow10 : Fin 8 → ℚ := ![(mkRat 131 5), (mkRat 131 5), (mkRat 131 5), (mkRat (-69) 5), (mkRat (-69) 5), (mkRat 131 5), (mkRat (-69) 5), (mkRat (-69) 5)]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow11 : Fin 8 → ℚ := ![(mkRat (-69) 2), (mkRat (-69) 2), (mkRat 131 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat 131 2)]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow12 : Fin 8 → ℚ := ![0, 0, 0, -70, 70, 0, 0, 0]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow13 : Fin 8 → ℚ := ![0, 0, -130, 0, 0, -130, 0, 130]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 14). -/
def coordinateRow14 : Fin 8 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 19 200), (mkRat 31 300), (mkRat 31 300), (mkRat 11 75), (mkRat 119 600), (mkRat 1 4)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 15). -/
def coordinateRow15 : Fin 8 → ℚ := ![(mkRat 19 400), (mkRat 19 400), (mkRat 19 200), (mkRat 19 200), (mkRat 43 400), (mkRat 31 200), (mkRat 81 400), (mkRat 1 4)]
/-- Rational coefficient vector 16 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow16 : Fin 8 → ℚ := ![0, 0, 0, 70, 70, 0, -70, 0]
/-- Rational coefficient vector 17 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow17 : Fin 8 → ℚ := ![0, 0, 0, -160, 0, 0, 80, 0]
/-- Rational coefficient vector 18 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow18 : Fin 8 → ℚ := ![0, 0, 0, 160, 0, 160, 0, -160]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 19). -/
def coordinateRow19 : Fin 8 → ℚ := ![(mkRat 83 1800), (mkRat 83 1800), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 269 1800), (mkRat 44 225), (mkRat 91 360)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 20). -/
def coordinateRow20 : Fin 8 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 207 1400), (mkRat 69 350), (mkRat 73 280)]
/-- Rational coefficient vector 21 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow21 : Fin 8 → ℚ := ![(mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat 131 2), (mkRat 131 2), (mkRat (-69) 2)]
/-- Rational coefficient vector 22 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow22 : Fin 8 → ℚ := ![0, 0, -140, 140, 0, 0, 0, 0]
/-- Rational coefficient vector 23 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow23 : Fin 8 → ℚ := ![(mkRat (-69) 2), (mkRat (-69) 2), (mkRat 131 2), (mkRat 131 2), (mkRat (-69) 2), (mkRat 131 2), (mkRat (-69) 2), (mkRat (-69) 2)]
/-- Rational coefficient vector 24 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow24 : Fin 8 → ℚ := ![0, 0, 0, -70, 0, -70, 0, 70]
/-- Rational coefficient vector 25 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow25 : Fin 8 → ℚ := ![0, 0, -130, 130, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 26). -/
def coordinateRow26 : Fin 8 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 31 200), (mkRat 19 100), (mkRat 29 120)]
/-- Rational coefficient vector 27 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow27 : Fin 8 → ℚ := ![(mkRat 131 5), (mkRat 131 5), (mkRat (-69) 5), (mkRat (-69) 5), (mkRat (-69) 5), (mkRat (-69) 5), (mkRat (-69) 5), (mkRat 131 5)]
/-- Rational coefficient vector 28 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow28 : Fin 8 → ℚ := ![0, 0, 60, 0, 0, 60, 0, -60]
/-- Rational coefficient vector 29 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow29 : Fin 8 → ℚ := ![0, 0, -160, 160, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 30). -/
def coordinateRow30 : Fin 8 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 227 1400), (mkRat 69 350), (mkRat 69 280)]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow31 : Fin 8 → ℚ := ![0, 0, 0, -80, 80, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 32). -/
def coordinateRow32 : Fin 8 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 207 1400), (mkRat 37 175), (mkRat 69 280)]
/-- Rational coefficient vector 33 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow33 : Fin 8 → ℚ := ![(mkRat 393 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat 393 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10)]
/-- Rational coefficient vector 34 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow34 : Fin 8 → ℚ := ![0, 0, 0, -70, -70, 0, 70, 0]
/-- Rational coefficient vector 35 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow35 : Fin 8 → ℚ := ![0, 0, 1, 0, 0, -1, -1, 1]
/-- Rational coefficient vector 36 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow36 : Fin 8 → ℚ := ![0, 0, 0, -1, 0, -1, 0, 1]
/-- Rational coefficient vector 37 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow37 : Fin 8 → ℚ := ![0, 0, 0, -1, -1, 0, 1, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 38). -/
def coordinateRow38 : Fin 8 → ℚ := ![(mkRat 11 200), (mkRat 11 200), (mkRat 11 200), (mkRat 9 100), (mkRat 29 200), (mkRat 1 5), (mkRat 1 5), (mkRat 1 5)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 39). -/
def coordinateRow39 : Fin 8 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 227 1400), (mkRat 69 350), (mkRat 69 350), (mkRat 69 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 40). -/
def coordinateRow40 : Fin 8 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 31 200), (mkRat 19 100), (mkRat 19 100), (mkRat 31 150)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 41). -/
def coordinateRow41 : Fin 8 → ℚ := ![(mkRat 7 200), (mkRat 11 200), (mkRat 11 200), (mkRat 11 100), (mkRat 29 200), (mkRat 1 5), (mkRat 1 5), (mkRat 1 5)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 42). -/
def coordinateRow42 : Fin 8 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 207 1400), (mkRat 69 350), (mkRat 69 350), (mkRat 37 175)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 43). -/
def coordinateRow43 : Fin 8 → ℚ := ![(mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 43 400), (mkRat 57 400), (mkRat 81 400), (mkRat 81 400), (mkRat 81 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 44). -/
def coordinateRow44 : Fin 8 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 11 200), (mkRat 11 100), (mkRat 29 200), (mkRat 1 5), (mkRat 1 5), (mkRat 1 5)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 45). -/
def coordinateRow45 : Fin 8 → ℚ := ![(mkRat 83 1800), (mkRat 83 1800), (mkRat 103 1800), (mkRat 31 300), (mkRat 269 1800), (mkRat 44 225), (mkRat 181 900), (mkRat 181 900)]
/-- Rational coefficient vector 46 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow46 : Fin 8 → ℚ := ![(mkRat 131 4), (mkRat 131 4), (mkRat 131 4), (mkRat (-69) 4), (mkRat (-69) 4), (mkRat 131 4), (mkRat (-69) 4), (mkRat (-69) 4)]
/-- Rational coefficient vector 47 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow47 : Fin 8 → ℚ := ![(mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20)]
/-- Rational coefficient vector 48 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow48 : Fin 8 → ℚ := ![60, 60, 0, 60, 0, -60, 0, 0]
/-- Rational coefficient vector 49 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow49 : Fin 8 → ℚ := ![-50, 50, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 50 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow50 : Fin 8 → ℚ := ![-70, -70, 0, -70, 0, 70, -70, 70]
/-- Rational coefficient vector 51 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow51 : Fin 8 → ℚ := ![(mkRat 262 5), (mkRat 262 5), (mkRat (-538) 5), (mkRat 262 5), (mkRat (-138) 5), (mkRat (-538) 5), (mkRat 662 5), (mkRat (-138) 5)]
/-- Rational coefficient vector 52 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow52 : Fin 8 → ℚ := ![0, -100, 100, 0, 0, 200, -200, 0]
/-- Rational coefficient vector 53 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow53 : Fin 8 → ℚ := ![0, 0, 0, 0, 0, -180, 180, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 54). -/
def coordinateRow54 : Fin 8 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 207 1400), (mkRat 69 350), (mkRat 143 700), (mkRat 143 700)]
/-- Rational coefficient vector 55 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow55 : Fin 8 → ℚ := ![(mkRat 262 5), (mkRat (-138) 5), (mkRat (-138) 5), (mkRat 262 5), (mkRat (-138) 5), (mkRat 262 5), (mkRat (-138) 5), (mkRat (-138) 5)]
/-- Rational coefficient vector 56 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow56 : Fin 8 → ℚ := ![0, 70, -70, 0, 0, -140, 140, 0]
/-- Rational coefficient vector 57 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow57 : Fin 8 → ℚ := ![0, -90, 90, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 58). -/
def coordinateRow58 : Fin 8 → ℚ := ![(mkRat 83 1800), (mkRat 83 1800), (mkRat 103 1800), (mkRat 31 300), (mkRat 269 1800), (mkRat 44 225), (mkRat 44 225), (mkRat 31 150)]
/-- Rational coefficient vector 59 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow59 : Fin 8 → ℚ := ![(mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-1883) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat 917 20)]
/-- Rational coefficient vector 60 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow60 : Fin 8 → ℚ := ![(mkRat (-1179) 20), (mkRat (-1179) 20), (mkRat 2421 20), (mkRat (-1179) 20), (mkRat 621 20), (mkRat 2421 20), (mkRat (-2979) 20), (mkRat 621 20)]
/-- Rational coefficient vector 61 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow61 : Fin 8 → ℚ := ![(mkRat 131 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat 131 2), (mkRat (-69) 2), (mkRat 131 2), (mkRat (-69) 2), (mkRat (-69) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 62). -/
def coordinateRow62 : Fin 8 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 79 700), (mkRat 207 1400), (mkRat 69 350), (mkRat 69 350), (mkRat 69 350)]
/-- Rational coefficient vector 63 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow63 : Fin 8 → ℚ := ![0, 0, 0, 0, 0, 0, -60, 60]
/-- Rational coefficient vector 64 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow64 : Fin 8 → ℚ := ![70, 70, 0, 70, 0, -70, 70, -70]
/-- Rational coefficient vector 65 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow65 : Fin 8 → ℚ := ![(mkRat (-138) 5), (mkRat (-138) 5), (mkRat (-538) 5), (mkRat (-138) 5), (mkRat (-138) 5), (mkRat (-138) 5), (mkRat 262 5), (mkRat 262 5)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 66). -/
def coordinateRow66 : Fin 8 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 31 200), (mkRat 19 100), (mkRat 119 600), (mkRat 119 600)]
/-- Rational coefficient vector 67 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow67 : Fin 8 → ℚ := ![(mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20)]
/-- Rational coefficient vector 68 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow68 : Fin 8 → ℚ := ![(mkRat 207 10), (mkRat 807 10), (mkRat 207 10), (mkRat 207 10), (mkRat 207 10), (mkRat (-993) 10), (mkRat 807 10), (mkRat (-393) 10)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 69). -/
def coordinateRow69 : Fin 8 → ℚ := ![(mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 19 200), (mkRat 31 200), (mkRat 81 400), (mkRat 81 400), (mkRat 81 400)]
/-- Rational coefficient vector 70 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow70 : Fin 8 → ℚ := ![(mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20)]
/-- Rational coefficient vector 71 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow71 : Fin 8 → ℚ := ![-80, -80, 0, -80, 0, 80, 0, 0]
/-- Rational coefficient vector 72 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow72 : Fin 8 → ℚ := ![0, 0, 0, 0, 0, 0, -70, 70]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 73). -/
def coordinateRow73 : Fin 8 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 11 200), (mkRat 1 10), (mkRat 31 200), (mkRat 1 5), (mkRat 1 5), (mkRat 1 5)]
/-- Rational coefficient vector 74 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow74 : Fin 8 → ℚ := ![0, 0, 0, 0, 0, 0, -90, 90]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 75). -/
def coordinateRow75 : Fin 8 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 89 1400), (mkRat 69 700), (mkRat 207 1400), (mkRat 69 350), (mkRat 69 350), (mkRat 69 350)]
/-- Rational coefficient vector 76 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow76 : Fin 8 → ℚ := ![(mkRat 31 2), (mkRat 31 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat 31 2), (mkRat 31 2), (mkRat 31 2)]
/-- Rational coefficient vector 77 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow77 : Fin 8 → ℚ := ![(mkRat 483 20), (mkRat 483 20), (mkRat 1883 20), (mkRat 483 20), (mkRat 483 20), (mkRat 483 20), (mkRat (-917) 20), (mkRat (-917) 20)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 78). -/
def coordinateRow78 : Fin 8 → ℚ := ![(mkRat 117 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 117 1100), (mkRat 331 2200), (mkRat 107 550), (mkRat 107 550), (mkRat 107 550)]
/-- Rational coefficient vector 79 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow79 : Fin 8 → ℚ := ![0, -70, 70, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 80 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow80 : Fin 8 → ℚ := ![0, 0, 0, 0, 0, -120, 120, 0]
/-- Rational coefficient vector 81 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow81 : Fin 8 → ℚ := ![-1, -1, 0, -1, 0, 1, 0, 0]
/-- Rational coefficient vector 82 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow82 : Fin 8 → ℚ := ![-131, -131, 269, -131, 69, 269, -331, 69]
/-- Rational coefficient vector 83 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow83 : Fin 8 → ℚ := ![0, 1, -1, 0, 0, -2, 2, 0]
/-- Rational coefficient vector 84 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow84 : Fin 8 → ℚ := ![69, 69, 269, 69, 69, 69, -131, -131]
/-- Rational coefficient vector 85 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow85 : Fin 8 → ℚ := ![69, 269, 69, 69, 69, -331, 269, -131]
/-- Rational coefficient vector 86 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow86 : Fin 8 → ℚ := ![69, 269, 69, 69, 69, 69, -131, -131]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 87). -/
def coordinateRow87 : Fin 8 → ℚ := ![(mkRat 7 200), (mkRat 7 200), (mkRat 17 200), (mkRat 3 25), (mkRat 31 200), (mkRat 19 100), (mkRat 19 100), (mkRat 19 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 88). -/
def coordinateRow88 : Fin 8 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 159 1400), (mkRat 107 700), (mkRat 269 1400), (mkRat 269 1400), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 89). -/
def coordinateRow89 : Fin 8 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 13 175), (mkRat 159 1400), (mkRat 11 70), (mkRat 269 1400), (mkRat 269 1400), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 90). -/
def coordinateRow90 : Fin 8 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 3 40), (mkRat 23 200), (mkRat 31 200), (mkRat 19 100), (mkRat 19 100), (mkRat 39 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 91). -/
def coordinateRow91 : Fin 8 → ℚ := ![(mkRat 7 200), (mkRat 41 1000), (mkRat 19 250), (mkRat 117 1000), (mkRat 19 125), (mkRat 193 1000), (mkRat 193 1000), (mkRat 193 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 92). -/
def coordinateRow92 : Fin 8 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 13 175), (mkRat 33 280), (mkRat 107 700), (mkRat 269 1400), (mkRat 269 1400), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 93). -/
def coordinateRow93 : Fin 8 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 117 1000), (mkRat 19 125), (mkRat 193 1000), (mkRat 193 1000), (mkRat 193 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 94). -/
def coordinateRow94 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 200), (mkRat 23 150), (mkRat 23 120), (mkRat 29 150), (mkRat 29 150)]
/-- Rational coefficient vector 95 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow95 : Fin 8 → ℚ := ![-23, -23, (mkRat 131 3), (mkRat 131 3), (mkRat 131 3), -23, -23, -23]
/-- Rational coefficient vector 96 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow96 : Fin 8 → ℚ := ![(mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2)]
/-- Rational coefficient vector 97 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow97 : Fin 8 → ℚ := ![(mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2)]
/-- Rational coefficient vector 98 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow98 : Fin 8 → ℚ := ![0, 0, 0, 0, 0, 0, -200, 200]
/-- Rational coefficient vector 99 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow99 : Fin 8 → ℚ := ![(mkRat (-500) 3), (mkRat 500 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 100 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow100 : Fin 8 → ℚ := ![0, 0, 0, 0, 0, -600, 600, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 101). -/
def coordinateRow101 : Fin 8 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 3 40), (mkRat 23 200), (mkRat 31 200), (mkRat 19 100), (mkRat 77 400), (mkRat 77 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 102). -/
def coordinateRow102 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 200), (mkRat 23 150), (mkRat 23 120), (mkRat 23 120), (mkRat 39 200)]
/-- Rational coefficient vector 103 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow103 : Fin 8 → ℚ := ![(mkRat 655 3), -115, -115, (mkRat 655 3), -115, (mkRat 655 3), -115, -115]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 104). -/
def coordinateRow104 : Fin 8 → ℚ := ![(mkRat 89 2200), (mkRat 89 2200), (mkRat 83 1100), (mkRat 51 440), (mkRat 169 1100), (mkRat 421 2200), (mkRat 421 2200), (mkRat 421 2200)]
/-- Rational coefficient vector 105 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow105 : Fin 8 → ℚ := ![(mkRat 217 3), -161, (mkRat 217 3), -161, -161, (mkRat 217 3), (mkRat 217 3), (mkRat 217 3)]
/-- Rational coefficient vector 106 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow106 : Fin 8 → ℚ := ![-115, -115, -115, (mkRat 155 3), -115, (mkRat 155 3), (mkRat 155 3), (mkRat 155 3)]
/-- Rational coefficient vector 107 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow107 : Fin 8 → ℚ := ![(mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2)]
/-- Rational coefficient vector 108 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow108 : Fin 8 → ℚ := ![0, 0, 0, 0, 0, -400, 400, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 109). -/
def coordinateRow109 : Fin 8 → ℚ := ![(mkRat 11 280), (mkRat 11 140), (mkRat 11 140), (mkRat 159 1400), (mkRat 159 1400), (mkRat 269 1400), (mkRat 269 1400), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 110). -/
def coordinateRow110 : Fin 8 → ℚ := ![(mkRat 7 200), (mkRat 19 250), (mkRat 19 250), (mkRat 117 1000), (mkRat 117 1000), (mkRat 193 1000), (mkRat 193 1000), (mkRat 193 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 111). -/
def coordinateRow111 : Fin 8 → ℚ := ![(mkRat 41 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 57 500), (mkRat 57 500), (mkRat 193 1000), (mkRat 193 1000), (mkRat 193 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 112). -/
def coordinateRow112 : Fin 8 → ℚ := ![(mkRat 41 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 111 1000), (mkRat 117 1000), (mkRat 193 1000), (mkRat 193 1000), (mkRat 193 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 113). -/
def coordinateRow113 : Fin 8 → ℚ := ![(mkRat 1 25), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 19 100), (mkRat 77 400), (mkRat 77 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 114). -/
def coordinateRow114 : Fin 8 → ℚ := ![(mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 297 2600), (mkRat 297 2600), (mkRat 497 2600), (mkRat 503 2600), (mkRat 503 2600)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 115). -/
def coordinateRow115 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 120), (mkRat 23 120), (mkRat 39 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 116). -/
def coordinateRow116 : Fin 8 → ℚ := ![(mkRat 83 2200), (mkRat 83 1100), (mkRat 43 550), (mkRat 51 440), (mkRat 51 440), (mkRat 421 2200), (mkRat 421 2200), (mkRat 427 2200)]
/-- Rational coefficient vector 117 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow117 : Fin 8 → ℚ := ![(mkRat (-161) 2), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2)]
/-- Rational coefficient vector 118 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow118 : Fin 8 → ℚ := ![-115, (mkRat 155 3), -115, (mkRat 155 3), (mkRat 155 3), (mkRat 155 3), (mkRat 155 3), -115]
/-- Rational coefficient vector 119 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow119 : Fin 8 → ℚ := ![0, 0, 0, (mkRat (-500) 3), (mkRat 500 3), 0, 0, 0]
/-- Rational coefficient vector 120 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow120 : Fin 8 → ℚ := ![262, 262, -138, 262, 262, -138, -138, -138]
/-- Rational coefficient vector 121 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow121 : Fin 8 → ℚ := ![0, (mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 122). -/
def coordinateRow122 : Fin 8 → ℚ := ![(mkRat 131 3400), (mkRat 32 425), (mkRat 67 850), (mkRat 393 3400), (mkRat 393 3400), (mkRat 649 3400), (mkRat 131 680), (mkRat 131 680)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 123). -/
def coordinateRow123 : Fin 8 → ℚ := ![(mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 93 800), (mkRat 19 100), (mkRat 19 100), (mkRat 31 160)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 124). -/
def coordinateRow124 : Fin 8 → ℚ := ![(mkRat 11 280), (mkRat 107 1400), (mkRat 11 140), (mkRat 81 700), (mkRat 81 700), (mkRat 19 100), (mkRat 269 1400), (mkRat 269 1400)]
/-- Rational coefficient vector 125 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow125 : Fin 8 → ℚ := ![-262, 138, -262, -262, -262, -662, 538, 538]
/-- Rational coefficient vector 126 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow126 : Fin 8 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3)]
/-- Rational coefficient vector 127 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow127 : Fin 8 → ℚ := ![(mkRat (-2227) 6), (mkRat (-2227) 6), (mkRat 391 2), (mkRat (-2227) 6), (mkRat (-2227) 6), (mkRat (-2227) 6), (mkRat 391 2), (mkRat 4573 6)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 128). -/
def coordinateRow128 : Fin 8 → ℚ := ![(mkRat 11 280), (mkRat 13 175), (mkRat 11 140), (mkRat 159 1400), (mkRat 33 280), (mkRat 269 1400), (mkRat 269 1400), (mkRat 269 1400)]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow129 : Fin 8 → ℚ := ![(mkRat (-655) 6), (mkRat 115 2), (mkRat (-655) 6), (mkRat (-1655) 6), (mkRat 115 2), (mkRat (-1655) 6), (mkRat 1345 6), (mkRat 1345 6)]
/-- Rational coefficient vector 130 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow130 : Fin 8 → ℚ := ![(mkRat 917 6), (mkRat (-161) 2), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat 2317 6), (mkRat (-1883) 6), (mkRat (-1883) 6)]
/-- Rational coefficient vector 131 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow131 : Fin 8 → ℚ := ![(mkRat 917 3), (mkRat 917 3), -161, (mkRat 917 3), (mkRat 917 3), -161, (mkRat 917 3), (mkRat (-1883) 3)]
/-- Rational coefficient vector 132 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow132 : Fin 8 → ℚ := ![(mkRat 524 3), (mkRat 524 3), -92, (mkRat 524 3), (mkRat 524 3), -92, -92, -92]
/-- Rational coefficient vector 133 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow133 : Fin 8 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1700) 3), (mkRat 1700 3), 0]
/-- Rational coefficient vector 134 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow134 : Fin 8 → ℚ := ![(mkRat (-1441) 6), (mkRat (-1441) 6), (mkRat 253 2), (mkRat (-1441) 6), (mkRat (-1441) 6), (mkRat 253 2), (mkRat (-1441) 6), (mkRat 2959 6)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 135). -/
def coordinateRow135 : Fin 8 → ℚ := ![(mkRat 1 24), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 120), (mkRat 23 120), (mkRat 23 120)]
/-- Rational coefficient vector 136 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow136 : Fin 8 → ℚ := ![0, (mkRat (-1000) 3), 0, 0, (mkRat (-1000) 3), 0, 0, (mkRat 1000 3)]
/-- Rational coefficient vector 137 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow137 : Fin 8 → ℚ := ![0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 138). -/
def coordinateRow138 : Fin 8 → ℚ := ![(mkRat 89 2200), (mkRat 83 1100), (mkRat 43 550), (mkRat 51 440), (mkRat 51 440), (mkRat 421 2200), (mkRat 421 2200), (mkRat 421 2200)]
/-- Rational coefficient vector 139 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow139 : Fin 8 → ℚ := ![0, (mkRat (-1100) 3), (mkRat 1100 3), 0, 0, (mkRat 1100 3), (mkRat (-1100) 3), 0]
/-- Rational coefficient vector 140 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow140 : Fin 8 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1400) 3), (mkRat 1400 3), 0]
/-- Rational coefficient vector 141 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow141 : Fin 8 → ℚ := ![(mkRat 1441 6), (mkRat 1441 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-2959) 6)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 142). -/
def coordinateRow142 : Fin 8 → ℚ := ![(mkRat 11 280), (mkRat 13 175), (mkRat 11 140), (mkRat 81 700), (mkRat 81 700), (mkRat 269 1400), (mkRat 269 1400), (mkRat 269 1400)]
/-- Rational coefficient vector 143 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow143 : Fin 8 → ℚ := ![(mkRat 655 6), (mkRat (-115) 2), (mkRat (-1345) 6), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat 655 6), (mkRat 655 6)]
/-- Rational coefficient vector 144 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow144 : Fin 8 → ℚ := ![0, 0, 0, (mkRat (-700) 3), (mkRat 700 3), 0, 0, 0]
/-- Rational coefficient vector 145 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow145 : Fin 8 → ℚ := ![(mkRat 917 6), (mkRat (-161) 2), (mkRat 917 6), (mkRat 2317 6), (mkRat (-161) 2), (mkRat 2317 6), (mkRat (-1883) 6), (mkRat (-1883) 6)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 146). -/
def coordinateRow146 : Fin 8 → ℚ := ![(mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 303 2600), (mkRat 303 2600), (mkRat 497 2600), (mkRat 497 2600), (mkRat 497 2600)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 147). -/
def coordinateRow147 : Fin 8 → ℚ := ![(mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 93 800), (mkRat 19 100), (mkRat 307 1600), (mkRat 307 1600)]
/-- Rational coefficient vector 148 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow148 : Fin 8 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2)]
/-- Rational coefficient vector 149 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow149 : Fin 8 → ℚ := ![0, (mkRat 1600 3), (mkRat (-1600) 3), 0, 0, (mkRat (-1600) 3), (mkRat 1600 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 150). -/
def coordinateRow150 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 71 600), (mkRat 23 120), (mkRat 23 120), (mkRat 23 120)]
/-- Rational coefficient vector 151 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow151 : Fin 8 → ℚ := ![(mkRat (-393) 2), (mkRat 207 2), (mkRat 807 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2)]
/-- Rational coefficient vector 152 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow152 : Fin 8 → ℚ := ![(mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2)]
/-- Rational coefficient vector 153 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow153 : Fin 8 → ℚ := ![(mkRat 1703 6), (mkRat 1703 6), (mkRat (-3497) 6), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2)]
/-- Rational coefficient vector 154 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow154 : Fin 8 → ℚ := ![(mkRat (-917) 6), (mkRat (-917) 6), (mkRat 1883 6), (mkRat (-917) 6), (mkRat 161 2), (mkRat 161 2), (mkRat (-917) 6), (mkRat 161 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 155). -/
def coordinateRow155 : Fin 8 → ℚ := ![(mkRat 83 2200), (mkRat 43 550), (mkRat 43 550), (mkRat 51 440), (mkRat 51 440), (mkRat 421 2200), (mkRat 421 2200), (mkRat 421 2200)]
/-- Rational coefficient vector 156 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow156 : Fin 8 → ℚ := ![(mkRat 217 3), (mkRat 217 3), -161, -161, -161, (mkRat 217 3), (mkRat 217 3), (mkRat 217 3)]
/-- Rational coefficient vector 157 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow157 : Fin 8 → ℚ := ![(mkRat (-1441) 6), (mkRat 253 2), (mkRat 2959 6), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2), (mkRat (-1441) 6), (mkRat (-1441) 6)]
/-- Rational coefficient vector 158 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow158 : Fin 8 → ℚ := ![0, 0, 0, -300, 300, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 24 (vector 159). -/
def coordinateRow159 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 2 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 120), (mkRat 23 120), (mkRat 23 120)]
/-- Rational coefficient vector 160 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow160 : Fin 8 → ℚ := ![(mkRat (-393) 2), (mkRat 207 2), (mkRat 807 2), (mkRat 207 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2)]
/-- Rational coefficient vector 161 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow161 : Fin 8 → ℚ := ![(mkRat 917 3), -161, -161, (mkRat 917 3), -161, (mkRat 917 3), -161, -161]
/-- Rational coefficient vector 162 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow162 : Fin 8 → ℚ := ![131, -69, 131, 331, -69, 331, -269, -269]
/-- Rational coefficient vector 163 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow163 : Fin 8 → ℚ := ![-131, 69, 269, 69, 69, 69, -131, -131]
/-- Rational coefficient vector 164 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow164 : Fin 8 → ℚ := ![0, -1, 1, 0, 0, 1, -1, 0]
/-- Rational coefficient vector 165 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow165 : Fin 8 → ℚ := ![-131, 69, 269, -131, 269, 69, -131, -131]
/-- Rational coefficient vector 166 for linear forms on the atom exponents in the 8-atom cover, part 24. -/
def coordinateRow166 : Fin 8 → ℚ := ![-131, -131, 269, -131, 69, 69, -131, 69]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 8-atom cover, part 24. -/
def quadratureSimplex0 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, ![0, 0, 0, 140, 0, 0, -70, 0], ![0, 0, 0, 0, 0, 160, 80, -160], coordinateRow13], 2, [(0,2), (2,3), (0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 8-atom cover, part 24. -/
def quadratureSimplex1 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow14, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, ![0, 0, 0, 140, 0, 140, 0, -140], ![0, 0, 0, 0, 0, -240, -120, 240], ![0, 0, -130, 0, 0, 130, 130, -130]], 2, [(0,2), (2,3), (0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 8-atom cover, part 24. -/
def quadratureSimplex2 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow15, coordinateRow6, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow16, coordinateRow17, coordinateRow18, coordinateRow13], 2, [(0,2), (2,3), (0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 8-atom cover, part 24. -/
def quadratureSimplex3 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow20],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow21, coordinateRow12, coordinateRow22, ![0, 0, 180, 0, 0, 0, -90, 0], ![0, 0, -70, 0, 0, -70, 0, 70]], 2, [(0,2), (2,3), (0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 8-atom cover, part 24. -/
def quadratureSimplex4 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow20, coordinateRow14],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow21, coordinateRow12, ![0, 0, 140, 140, 0, 0, -140, 0], ![0, 0, 70, 0, 0, -70, -70, 70], ![0, 0, -240, 0, 0, 0, 120, 0]], 2, [(0,2), (2,3), (0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 8-atom cover, part 24. -/
def quadratureSimplex5 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow15, coordinateRow20, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow23, coordinateRow16, coordinateRow17, coordinateRow24, coordinateRow25], 2, [(0,2), (2,3), (0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 8-atom cover, part 24. -/
def quadratureSimplex6 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow20, coordinateRow14, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow23, coordinateRow12, coordinateRow24, ![0, 0, 0, 240, 0, 0, -120, 0], ![0, 0, -130, -130, 0, 0, 130, 0]], 2, [(0,2), (2,3), (0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 8-atom cover, part 24. -/
def quadratureSimplex7 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow26, coordinateRow4, coordinateRow15, coordinateRow6],
       ![coordinateRow8, coordinateRow9, coordinateRow27, coordinateRow11, coordinateRow28, ![0, 0, -70, 70, 70, -70, -70, 70], ![0, 0, 80, -160, 0, 80, 80, -80], coordinateRow29], 2, [(0,2), (2,3), (0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 8-atom cover, part 24. -/
def quadratureSimplex8 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow26, coordinateRow4, coordinateRow5, coordinateRow6],
       ![coordinateRow8, coordinateRow9, coordinateRow27, coordinateRow11, coordinateRow28, coordinateRow12, ![0, 0, -70, 140, 0, -70, -70, 70], ![0, 0, -80, 0, 0, 80, 80, -80]], 2, [(0,2), (2,3), (0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 8-atom cover, part 24. -/
def quadratureSimplex9 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow26, coordinateRow30, coordinateRow15, coordinateRow6],
       ![coordinateRow8, coordinateRow9, coordinateRow27, coordinateRow11, ![0, 0, 0, 60, 60, 0, -60, 0], ![0, 0, 70, -70, -70, 70, 70, -70], coordinateRow31, coordinateRow29], 2, [(0,2), (2,3), (0,5)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 8-atom cover, part 24. -/
def quadratureSimplex10 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow26, coordinateRow4, coordinateRow5, coordinateRow19],
       ![coordinateRow8, coordinateRow9, coordinateRow27, coordinateRow21, coordinateRow28, coordinateRow12, coordinateRow22, ![0, 0, 90, 0, 0, -90, -90, 90]], 2, [(0,2), (2,3), (0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 8-atom cover, part 24. -/
def quadratureSimplex11 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow32, coordinateRow2, coordinateRow3, coordinateRow15, coordinateRow20, coordinateRow7],
       ![coordinateRow8, coordinateRow33, coordinateRow34, coordinateRow10, coordinateRow23, coordinateRow31, coordinateRow24, coordinateRow25], 2, [(0,3), (3,4), (0,4)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 8-atom cover, part 24. -/
def quadratureSimplex12 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow32, coordinateRow2, coordinateRow3, coordinateRow15, coordinateRow6, coordinateRow7],
       ![coordinateRow8, coordinateRow33, coordinateRow34, coordinateRow10, coordinateRow11, coordinateRow31, coordinateRow18, coordinateRow13], 2, [(0,3), (3,4), (0,4)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 8-atom cover, part 24. -/
def quadratureSimplex13 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow32, coordinateRow2, coordinateRow3, coordinateRow30, coordinateRow15, coordinateRow6],
       ![coordinateRow8, coordinateRow33, coordinateRow34, coordinateRow27, coordinateRow11, ![0, 0, 70, 0, 0, 70, 0, -70], coordinateRow31, coordinateRow29], 2, [(0,3), (3,4), (0,5)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 8-atom cover, part 24. -/
def quadratureSimplex14 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow38, coordinateRow39, coordinateRow40, coordinateRow41, coordinateRow42, coordinateRow43, coordinateRow44, coordinateRow45],
       ![coordinateRow46, coordinateRow47, coordinateRow48, coordinateRow49, coordinateRow50, coordinateRow51, coordinateRow52, coordinateRow53], 1, [(0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 8-atom cover, part 24. -/
def quadratureSimplex15 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow38, coordinateRow39, coordinateRow40, coordinateRow41, coordinateRow42, coordinateRow43, coordinateRow54, coordinateRow45],
       ![coordinateRow46, coordinateRow47, coordinateRow48, coordinateRow49, coordinateRow50, coordinateRow55, coordinateRow56, coordinateRow57], 1, [(0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 8-atom cover, part 24. -/
def quadratureSimplex16 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow38, coordinateRow39, coordinateRow40, coordinateRow41, coordinateRow42, coordinateRow58, coordinateRow44, coordinateRow45],
       ![coordinateRow46, coordinateRow47, coordinateRow48, coordinateRow49, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow53], 1, [(0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 8-atom cover, part 24. -/
def quadratureSimplex17 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow38, coordinateRow39, coordinateRow40, coordinateRow41, coordinateRow62, coordinateRow43, coordinateRow44, coordinateRow45],
       ![coordinateRow46, coordinateRow47, coordinateRow63, coordinateRow49, coordinateRow64, coordinateRow65, coordinateRow52, coordinateRow53], 1, [(0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 8-atom cover, part 24. -/
def quadratureSimplex18 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow38, coordinateRow39, coordinateRow40, coordinateRow41, coordinateRow62, coordinateRow43, coordinateRow54, coordinateRow45],
       ![coordinateRow46, coordinateRow47, coordinateRow63, coordinateRow49, coordinateRow64, ![(mkRat (-138) 5), (mkRat (-538) 5), (mkRat (-138) 5), (mkRat (-138) 5), (mkRat (-138) 5), (mkRat 662 5), (mkRat (-538) 5), (mkRat 262 5)], coordinateRow56, coordinateRow57], 1, [(0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 8-atom cover, part 24. -/
def quadratureSimplex19 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow38, coordinateRow39, coordinateRow40, coordinateRow41, coordinateRow62, coordinateRow66, coordinateRow54, coordinateRow45],
       ![coordinateRow46, coordinateRow47, coordinateRow63, coordinateRow49, coordinateRow67, coordinateRow68, coordinateRow59, coordinateRow57], 1, [(0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 8-atom cover, part 24. -/
def quadratureSimplex20 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow38, coordinateRow39, coordinateRow69, coordinateRow41, coordinateRow42, coordinateRow43, coordinateRow44, coordinateRow45],
       ![coordinateRow46, coordinateRow70, coordinateRow71, coordinateRow49, coordinateRow72, coordinateRow51, coordinateRow52, coordinateRow53], 1, [(0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 8-atom cover, part 24. -/
def quadratureSimplex21 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow38, coordinateRow39, coordinateRow69, coordinateRow41, coordinateRow42, coordinateRow43, coordinateRow54, coordinateRow45],
       ![coordinateRow46, coordinateRow70, coordinateRow71, coordinateRow49, coordinateRow72, coordinateRow55, coordinateRow56, coordinateRow57], 1, [(0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 8-atom cover, part 24. -/
def quadratureSimplex22 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow38, coordinateRow39, coordinateRow69, coordinateRow41, coordinateRow42, coordinateRow58, coordinateRow44, coordinateRow45],
       ![coordinateRow46, coordinateRow70, coordinateRow71, coordinateRow49, ![(mkRat 917 20), (mkRat 917 20), (mkRat (-1883) 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-1883) 20), (mkRat 917 20), (mkRat 917 20)], coordinateRow60, coordinateRow61, coordinateRow53], 1, [(0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 8-atom cover, part 24. -/
def quadratureSimplex23 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow38, coordinateRow39, coordinateRow69, coordinateRow41, coordinateRow73, coordinateRow58, coordinateRow44, coordinateRow45],
       ![coordinateRow46, coordinateRow70, coordinateRow65, coordinateRow49, ![(mkRat (-131) 2), (mkRat (-131) 2), (mkRat 269 2), (mkRat (-131) 2), (mkRat 69 2), (mkRat 269 2), (mkRat (-131) 2), (mkRat (-131) 2)], coordinateRow74, coordinateRow61, coordinateRow53], 1, [(0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 8-atom cover, part 24. -/
def quadratureSimplex24 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow38, coordinateRow39, coordinateRow40, coordinateRow41, coordinateRow75, coordinateRow62, coordinateRow44, coordinateRow45],
       ![coordinateRow76, coordinateRow47, coordinateRow63, coordinateRow49, coordinateRow77, coordinateRow64, ![(mkRat (-69) 2), (mkRat (-269) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat 331 2), (mkRat (-269) 2), (mkRat 131 2)], coordinateRow53], 1, [(0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 8-atom cover, part 24. -/
def quadratureSimplex25 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow38, coordinateRow39, coordinateRow40, coordinateRow41, coordinateRow75, coordinateRow62, coordinateRow66, coordinateRow45],
       ![coordinateRow76, coordinateRow47, coordinateRow63, coordinateRow49, coordinateRow77, coordinateRow67, coordinateRow68, ![(mkRat (-621) 20), (mkRat (-2421) 20), (mkRat (-621) 20), (mkRat (-621) 20), (mkRat (-621) 20), (mkRat (-621) 20), (mkRat 1179 20), (mkRat 1179 20)]], 1, [(0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 8-atom cover, part 24. -/
def quadratureSimplex26 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow38, coordinateRow39, coordinateRow40, coordinateRow41, coordinateRow75, coordinateRow62, coordinateRow78, coordinateRow66],
       ![coordinateRow76, coordinateRow47, coordinateRow63, coordinateRow49, coordinateRow79, ![(mkRat 217 10), (mkRat (-1183) 10), (mkRat (-483) 10), (mkRat 217 10), (mkRat (-483) 10), (mkRat 217 10), (mkRat 217 10), (mkRat 217 10)], ![(mkRat 759 20), (mkRat 2959 20), (mkRat 759 20), (mkRat 759 20), (mkRat 759 20), (mkRat 759 20), (mkRat (-1441) 20), (mkRat (-1441) 20)], coordinateRow80], 1, [(0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 8-atom cover, part 24. -/
def quadratureSimplex27 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow38, coordinateRow39, coordinateRow40, coordinateRow41, ![(mkRat 83 1800), (mkRat 103 1800), (mkRat 103 1800), (mkRat 31 300), (mkRat 269 1800), (mkRat 44 225), (mkRat 44 225), (mkRat 44 225)], coordinateRow75, coordinateRow78, coordinateRow66],
       ![coordinateRow76, coordinateRow47, coordinateRow63, ![(mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat 31 2), (mkRat (-69) 2), (mkRat 31 2), (mkRat 31 2), (mkRat 31 2)], ![(mkRat (-279) 10), (mkRat 1521 10), (mkRat 621 10), (mkRat (-279) 10), (mkRat 621 10), (mkRat (-279) 10), (mkRat (-279) 10), (mkRat (-279) 10)], coordinateRow79, ![(mkRat 1441 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat 1441 20), (mkRat (-759) 20), (mkRat 1441 20), (mkRat (-759) 20), (mkRat (-759) 20)], coordinateRow80], 1, [(0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 8-atom cover, part 24. -/
def quadratureSimplex28 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow38, coordinateRow39, coordinateRow40, coordinateRow41, coordinateRow75, coordinateRow58, coordinateRow44, coordinateRow45],
       ![coordinateRow76, coordinateRow47, coordinateRow48, coordinateRow49, coordinateRow77, ![-90, -90, 0, -90, 0, 90, -90, 90], coordinateRow61, coordinateRow53], 1, [(0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 8-atom cover, part 24. -/
def quadratureSimplex29 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow38, coordinateRow39, coordinateRow41, coordinateRow75, coordinateRow73, coordinateRow58, coordinateRow44, coordinateRow45],
       ![coordinateRow76, coordinateRow70, coordinateRow49, coordinateRow77, ![-100, -100, 0, -100, 0, 100, 0, 0], coordinateRow74, coordinateRow61, coordinateRow53], 1, [(0,2)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 8-atom cover, part 24. -/
def quadratureSimplex30 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow92, coordinateRow93, coordinateRow94],
       ![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, ![(mkRat 700 3), (mkRat 700 3), 0, (mkRat 700 3), 0, (mkRat (-700) 3), (mkRat 700 3), (mkRat (-700) 3)], ![-115, (mkRat (-1345) 3), -115, -115, -115, (mkRat 1655 3), (mkRat (-1345) 3), (mkRat 655 3)], coordinateRow100], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 8-atom cover, part 24. -/
def quadratureSimplex31 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow92, coordinateRow101, coordinateRow94],
       ![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, ![(mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2)], coordinateRow85, ![(mkRat (-207) 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 8-atom cover, part 24. -/
def quadratureSimplex32 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow102, coordinateRow93, coordinateRow94],
       ![coordinateRow95, coordinateRow96, coordinateRow97, ![200, 200, 0, 200, 0, -200, 0, 0], coordinateRow99, ![-300, -300, 0, -300, 0, 300, -300, 300], coordinateRow103, coordinateRow100], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 8-atom cover, part 24. -/
def quadratureSimplex33 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow87, coordinateRow88, coordinateRow89, ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 57 500), (mkRat 31 200), (mkRat 193 1000), (mkRat 193 1000), (mkRat 193 1000)], coordinateRow91, coordinateRow102, coordinateRow93, coordinateRow94],
       ![coordinateRow95, coordinateRow96, ![(mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2)], ![(mkRat (-1000) 3), (mkRat (-1000) 3), 0, (mkRat (-1000) 3), 0, (mkRat 1000 3), 0, 0], coordinateRow99, ![0, 0, 0, 0, 0, 0, -300, 300], coordinateRow103, coordinateRow100], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 8-atom cover, part 24. -/
def quadratureSimplex34 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow90, coordinateRow91, ![(mkRat 23 600), (mkRat 1 24), (mkRat 23 300), (mkRat 23 200), (mkRat 23 150), (mkRat 23 120), (mkRat 23 120), (mkRat 23 120)], coordinateRow104, coordinateRow101],
       ![coordinateRow95, coordinateRow105, coordinateRow97, coordinateRow98, coordinateRow106, ![-93, 507, 207, -93, 207, -93, -93, -93], coordinateRow107, coordinateRow108], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 8-atom cover, part 24. -/
def quadratureSimplex35 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow92, coordinateRow104, coordinateRow101],
       ![coordinateRow95, coordinateRow105, coordinateRow97, coordinateRow98, coordinateRow99, ![(mkRat 217 3), (mkRat (-1183) 3), -161, (mkRat 217 3), -161, (mkRat 217 3), (mkRat 217 3), (mkRat 217 3)], ![(mkRat 253 2), (mkRat 2959 6), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2), (mkRat (-1441) 6), (mkRat (-1441) 6)], coordinateRow108], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 8-atom cover, part 24. -/
def quadratureSimplex36 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow112, coordinateRow113, coordinateRow114, coordinateRow115, coordinateRow116],
       ![coordinateRow117, coordinateRow118, coordinateRow103, coordinateRow119, coordinateRow120, ![(mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 3497 6), (mkRat 299 2)], ![0, 300, -300, 0, 0, 0, -300, 300], coordinateRow121], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 8-atom cover, part 24. -/
def quadratureSimplex37 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow112, coordinateRow113, coordinateRow114, coordinateRow122, coordinateRow116],
       ![coordinateRow117, coordinateRow118, coordinateRow103, coordinateRow119, coordinateRow120, ![(mkRat (-1703) 6), (mkRat (-403) 6), (mkRat (-403) 6), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 2197 6), (mkRat 2197 6)], ![0, (mkRat (-850) 3), (mkRat 850 3), 0, 0, 0, (mkRat 850 3), (mkRat (-850) 3)], ![0, 0, 0, 0, 0, 0, (mkRat (-1100) 3), (mkRat 1100 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 8-atom cover, part 24. -/
def quadratureSimplex38 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow112, coordinateRow113, coordinateRow123, coordinateRow124, coordinateRow122],
       ![coordinateRow117, coordinateRow118, coordinateRow103, coordinateRow119, coordinateRow125, coordinateRow126, ![(mkRat 1834 3), (mkRat 434 3), (mkRat 434 3), (mkRat 1834 3), (mkRat 1834 3), (mkRat 1834 3), -322, (mkRat (-3766) 3)], coordinateRow127], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 8-atom cover, part 24. -/
def quadratureSimplex39 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow112, coordinateRow113, coordinateRow123, coordinateRow122, coordinateRow116],
       ![coordinateRow117, coordinateRow118, coordinateRow103, coordinateRow119, coordinateRow125, ![(mkRat 1048 3), (mkRat 248 3), (mkRat 248 3), (mkRat 1048 3), (mkRat 1048 3), (mkRat 1048 3), (mkRat (-1352) 3), (mkRat (-1352) 3)], ![(mkRat 2227 6), (mkRat (-391) 2), (mkRat 2227 6), (mkRat 2227 6), (mkRat 2227 6), (mkRat 2227 6), (mkRat (-391) 2), (mkRat (-4573) 6)], ![(mkRat (-1441) 3), (mkRat (-341) 3), (mkRat (-341) 3), (mkRat (-1441) 3), (mkRat (-1441) 3), (mkRat (-1441) 3), 253, (mkRat 2959 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 8-atom cover, part 24. -/
def quadratureSimplex40 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow112, coordinateRow113, coordinateRow115, coordinateRow123, coordinateRow116],
       ![coordinateRow117, coordinateRow118, coordinateRow103, coordinateRow119, coordinateRow108, ![(mkRat (-393) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 807 2)], ![(mkRat 524 3), (mkRat 524 3), -92, (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat (-1076) 3), -92], coordinateRow121], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 8-atom cover, part 24. -/
def quadratureSimplex41 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow112, coordinateRow123, coordinateRow128, coordinateRow124, coordinateRow122],
       ![coordinateRow117, coordinateRow118, coordinateRow103, coordinateRow129, coordinateRow126, coordinateRow130, coordinateRow131, coordinateRow127], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 8-atom cover, part 24. -/
def quadratureSimplex42 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow112, coordinateRow123, coordinateRow128, coordinateRow122, coordinateRow116],
       ![coordinateRow117, coordinateRow118, coordinateRow103, coordinateRow129, coordinateRow132, coordinateRow130, coordinateRow133, coordinateRow134], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 8-atom cover, part 24. -/
def quadratureSimplex43 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow112, coordinateRow135, coordinateRow113, coordinateRow123, coordinateRow124],
       ![coordinateRow117, coordinateRow118, coordinateRow136, coordinateRow119, ![(mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-807) 2)], ![0, 400, -400, 0, 0, -400, 400, 0], coordinateRow126, coordinateRow137], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 8-atom cover, part 24. -/
def quadratureSimplex44 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow112, coordinateRow135, coordinateRow123, coordinateRow138, coordinateRow124],
       ![coordinateRow117, coordinateRow118, coordinateRow136, coordinateRow119, ![(mkRat 393 2), (mkRat 993 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-807) 2)], coordinateRow126, coordinateRow139, coordinateRow140], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 8-atom cover, part 24. -/
def quadratureSimplex45 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow112, coordinateRow123, coordinateRow128, coordinateRow138, coordinateRow124],
       ![coordinateRow117, coordinateRow118, coordinateRow136, ![(mkRat 655 6), (mkRat 1655 6), (mkRat (-1345) 6), (mkRat (-115) 2), (mkRat 1655 6), (mkRat (-115) 2), (mkRat 655 6), (mkRat (-1345) 6)], coordinateRow126, ![(mkRat (-917) 6), (mkRat (-2317) 6), (mkRat 1883 6), (mkRat (-917) 6), (mkRat (-917) 6), (mkRat 161 2), (mkRat (-917) 6), (mkRat 1883 6)], coordinateRow141, coordinateRow140], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 8-atom cover, part 24. -/
def quadratureSimplex46 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow123, coordinateRow142, coordinateRow128, coordinateRow138, coordinateRow124],
       ![coordinateRow117, coordinateRow118, coordinateRow143, coordinateRow126, ![(mkRat (-917) 6), (mkRat (-2317) 6), (mkRat 1883 6), (mkRat 161 2), (mkRat (-2317) 6), (mkRat 161 2), (mkRat (-917) 6), (mkRat 1883 6)], coordinateRow144, coordinateRow141, coordinateRow140], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 8-atom cover, part 24. -/
def quadratureSimplex47 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow123, coordinateRow142, coordinateRow128, coordinateRow124, coordinateRow122],
       ![coordinateRow117, coordinateRow118, coordinateRow143, coordinateRow126, coordinateRow145, coordinateRow144, coordinateRow131, coordinateRow127], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 8-atom cover, part 24. -/
def quadratureSimplex48 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow123, coordinateRow142, coordinateRow128, coordinateRow122, coordinateRow116],
       ![coordinateRow117, coordinateRow118, coordinateRow143, coordinateRow132, coordinateRow145, coordinateRow144, coordinateRow133, coordinateRow134], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 8-atom cover, part 24. -/
def quadratureSimplex49 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow109, coordinateRow110, coordinateRow112, coordinateRow135, coordinateRow123, coordinateRow146, coordinateRow147, coordinateRow124],
       ![coordinateRow117, coordinateRow106, coordinateRow119, coordinateRow148, coordinateRow126, ![0, 0, (mkRat 1300 3), 0, (mkRat 1300 3), (mkRat 1300 3), (mkRat (-1300) 3), (mkRat (-1300) 3)], coordinateRow149, coordinateRow137], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 8-atom cover, part 24. -/
def quadratureSimplex50 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow109, coordinateRow110, coordinateRow112, coordinateRow135, coordinateRow123, coordinateRow146, coordinateRow138, coordinateRow124],
       ![coordinateRow117, coordinateRow106, coordinateRow119, coordinateRow148, coordinateRow126, ![0, (mkRat 1300 3), 0, 0, (mkRat 1300 3), 0, 0, (mkRat (-1300) 3)], coordinateRow139, coordinateRow140], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 8-atom cover, part 24. -/
def quadratureSimplex51 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow109, coordinateRow110, coordinateRow112, coordinateRow135, coordinateRow113, coordinateRow123, coordinateRow147, coordinateRow124],
       ![coordinateRow117, coordinateRow106, coordinateRow119, ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)], ![0, 0, -400, 0, -400, -400, 400, 400], coordinateRow126, ![0, (mkRat 1600 3), 0, 0, (mkRat 1600 3), 0, 0, (mkRat (-1600) 3)], coordinateRow137], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 8-atom cover, part 24. -/
def quadratureSimplex52 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow109, coordinateRow110, coordinateRow112, coordinateRow123, coordinateRow150, coordinateRow146, coordinateRow147, coordinateRow124],
       ![coordinateRow117, coordinateRow106, coordinateRow143, coordinateRow126, coordinateRow151, coordinateRow152, coordinateRow149, coordinateRow137], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 8-atom cover, part 24. -/
def quadratureSimplex53 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow109, coordinateRow110, coordinateRow112, coordinateRow123, coordinateRow150, coordinateRow146, coordinateRow138, coordinateRow124],
       ![coordinateRow117, coordinateRow106, coordinateRow143, coordinateRow126, coordinateRow151, coordinateRow153, coordinateRow139, coordinateRow140], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 8-atom cover, part 24. -/
def quadratureSimplex54 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow109, coordinateRow110, coordinateRow112, coordinateRow123, coordinateRow150, coordinateRow128, coordinateRow138, coordinateRow124],
       ![coordinateRow117, coordinateRow106, coordinateRow143, coordinateRow126, ![0, 300, 0, 0, 300, 0, 0, -300], coordinateRow154, coordinateRow107, coordinateRow140], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 8-atom cover, part 24. -/
def quadratureSimplex55 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow109, coordinateRow110, coordinateRow123, coordinateRow155, coordinateRow150, coordinateRow146, coordinateRow147, coordinateRow124],
       ![coordinateRow156, coordinateRow106, coordinateRow126, coordinateRow157, coordinateRow158, coordinateRow152, coordinateRow149, coordinateRow137], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 8-atom cover, part 24. -/
def quadratureSimplex56 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow109, coordinateRow110, coordinateRow123, coordinateRow155, coordinateRow150, coordinateRow146, coordinateRow138, coordinateRow124],
       ![coordinateRow156, coordinateRow106, coordinateRow126, coordinateRow157, coordinateRow158, coordinateRow153, coordinateRow139, coordinateRow140], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 8-atom cover, part 24. -/
def quadratureSimplex57 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow109, coordinateRow110, coordinateRow123, coordinateRow155, coordinateRow150, coordinateRow128, coordinateRow138, coordinateRow124],
       ![coordinateRow156, coordinateRow106, coordinateRow126, coordinateRow157, ![(mkRat 393 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)], coordinateRow154, coordinateRow107, coordinateRow140], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 8-atom cover, part 24. -/
def quadratureSimplex58 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow109, coordinateRow110, coordinateRow123, coordinateRow155, coordinateRow159, coordinateRow128, coordinateRow138, coordinateRow124],
       ![coordinateRow156, coordinateRow106, coordinateRow126, ![0, (mkRat 1100 3), 0, 0, (mkRat 1100 3), 0, 0, (mkRat (-1100) 3)], ![(mkRat (-393) 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 207 2)], coordinateRow144, coordinateRow107, coordinateRow140], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 8-atom cover, part 24. -/
def quadratureSimplex59 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow109, coordinateRow110, coordinateRow123, coordinateRow159, coordinateRow142, coordinateRow128, coordinateRow138, coordinateRow124],
       ![coordinateRow156, coordinateRow118, coordinateRow126, coordinateRow160, ![0, (mkRat (-1400) 3), 0, 0, (mkRat (-1400) 3), 0, 0, (mkRat 1400 3)], coordinateRow144, coordinateRow141, coordinateRow140], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 8-atom cover, part 24. -/
def quadratureSimplex60 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow109, coordinateRow110, coordinateRow123, coordinateRow159, coordinateRow142, coordinateRow128, coordinateRow124, coordinateRow122],
       ![coordinateRow156, coordinateRow118, coordinateRow126, coordinateRow160, coordinateRow161, coordinateRow144, coordinateRow131, coordinateRow127], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 8-atom cover, part 24. -/
def quadratureSimplex61 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow109, coordinateRow110, coordinateRow123, coordinateRow159, coordinateRow142, coordinateRow128, coordinateRow122, coordinateRow116],
       ![coordinateRow156, coordinateRow118, coordinateRow132, coordinateRow160, coordinateRow161, coordinateRow144, coordinateRow133, coordinateRow134], 0, []⟩
/-- At leaf 0 of the 8-atom cover, part 24, these witnesses imply membership in simplex 0 from the active inequalities. -/
def coverLeaf0 : CubeRootPolytopeCutTree 7 :=
  .simplex 0 ![[(9, 30)], [(8, 60)], [(7, 40)], [(5, 100)], [(6, 70)], [(11, 70)], [(13, 80)], [(10, 130)]]
/-- At leaf 1 of the 8-atom cover, part 24, these witnesses imply membership in simplex 1 from the active inequalities. -/
def coverLeaf1 : CubeRootPolytopeCutTree 7 :=
  .simplex 1 ![[(9, 30)], [(8, 60)], [(7, 40)], [(5, 100)], [(6, 70)], [(14, 140)], [(13, 120)], [(12, 130)]]
/-- At leaf 2 of the 8-atom cover, part 24, these witnesses imply membership in simplex 6 from the active inequalities. -/
def coverLeaf2 : CubeRootPolytopeCutTree 7 :=
  .simplex 6 ![[(9, 30)], [(8, 60)], [(7, 40)], [(4, 100)], [(6, 70)], [(14, 70)], [(11, 120)], [(12, 130), (14, 130)]]
/-- At leaf 3 of the 8-atom cover, part 24, these witnesses imply membership in simplex 3 from the active inequalities. -/
def coverLeaf3 : CubeRootPolytopeCutTree 7 :=
  .simplex 3 ![[(9, 30)], [(8, 60)], [(7, 40)], [(2, 100)], [(6, 70)], [(0, 140)], [(13, 90)], [(10, 70)]]
/-- At leaf 4 of the 8-atom cover, part 24, these witnesses imply membership in simplex 4 from the active inequalities. -/
def coverLeaf4 : CubeRootPolytopeCutTree 7 :=
  .simplex 4 ![[(9, 30)], [(8, 60)], [(7, 40)], [(2, 100)], [(6, 70)], [(14, 140)], [(12, 70)], [(13, 120)]]
/-- At leaf 5 of the 8-atom cover, part 24, these witnesses imply membership in simplex 6 from the active inequalities. -/
def coverLeaf5 : CubeRootPolytopeCutTree 7 :=
  .simplex 6 ![[(9, 30)], [(8, 60)], [(7, 40)], [(4, 100)], [(6, 70)], [(12, 70), (14, 70)], [(11, 120)], [(14, 130)]]
/-- At leaf 6 of the 8-atom cover, part 24, these witnesses imply membership in simplex 2 from the active inequalities. -/
def coverLeaf6 : CubeRootPolytopeCutTree 7 :=
  .simplex 2 ![[(9, 30)], [(8, 60)], [(7, 40)], [(5, 100)], [(13, 70)], [(11, 80)], [(12, 160)], [(10, 130)]]
/-- At leaf 7 of the 8-atom cover, part 24, these witnesses imply membership in simplex 12 from the active inequalities. -/
def coverLeaf7 : CubeRootPolytopeCutTree 7 :=
  .simplex 12 ![[(9, 30)], [(3, 60)], [(13, 70)], [(7, 40)], [(5, 100)], [(6, 80)], [(12, 160)], [(10, 130)]]
/-- At leaf 8 of the 8-atom cover, part 24, these witnesses imply membership in simplex 5 from the active inequalities. -/
def coverLeaf8 : CubeRootPolytopeCutTree 7 :=
  .simplex 5 ![[(9, 30)], [(8, 60)], [(7, 40)], [(4, 100)], [(13, 70)], [(11, 80)], [(12, 70)], [(0, 130)]]
/-- At leaf 9 of the 8-atom cover, part 24, these witnesses imply membership in simplex 11 from the active inequalities. -/
def coverLeaf9 : CubeRootPolytopeCutTree 7 :=
  .simplex 11 ![[(9, 30)], [(3, 60)], [(13, 70)], [(7, 40)], [(4, 100)], [(6, 80)], [(12, 70)], [(0, 130)]]
/-- At leaf 10 of the 8-atom cover, part 24, these witnesses imply membership in simplex 7 from the active inequalities. -/
def coverLeaf10 : CubeRootPolytopeCutTree 7 :=
  .simplex 7 ![[(9, 30)], [(8, 60)], [(1, 40)], [(5, 100)], [(10, 60)], [(11, 70)], [(13, 80)], [(0, 160)]]
/-- At leaf 11 of the 8-atom cover, part 24, these witnesses imply membership in simplex 8 from the active inequalities. -/
def coverLeaf11 : CubeRootPolytopeCutTree 7 :=
  .simplex 8 ![[(9, 30)], [(8, 60)], [(1, 40)], [(5, 100)], [(10, 60)], [(6, 70)], [(13, 70)], [(12, 80)]]
/-- At leaf 12 of the 8-atom cover, part 24, these witnesses imply membership in simplex 10 from the active inequalities. -/
def coverLeaf12 : CubeRootPolytopeCutTree 7 :=
  .simplex 10 ![[(9, 30)], [(8, 60)], [(1, 40)], [(2, 100)], [(10, 60)], [(6, 70)], [(0, 140)], [(12, 90)]]
/-- At leaf 13 of the 8-atom cover, part 24, these witnesses imply membership in simplex 9 from the active inequalities. -/
def coverLeaf13 : CubeRootPolytopeCutTree 7 :=
  .simplex 9 ![[(9, 30)], [(8, 60)], [(1, 40)], [(5, 100)], [(12, 60)], [(11, 70)], [(6, 80)], [(0, 160)]]
/-- At leaf 14 of the 8-atom cover, part 24, these witnesses imply membership in simplex 13 from the active inequalities. -/
def coverLeaf14 : CubeRootPolytopeCutTree 7 :=
  .simplex 13 ![[(9, 30)], [(3, 60)], [(12, 70)], [(1, 40)], [(5, 100)], [(10, 70)], [(6, 80)], [(0, 160)]]
/-- At leaf 15 of the 8-atom cover, part 24, these witnesses imply membership in simplex 0 from the active inequalities. -/
def coverLeaf15 : CubeRootPolytopeCutTree 7 :=
  .simplex 0 ![[(6, 50)], [(8, 70)], [(11, 60)], [(9, 50)], [(10, 70)], [(12, (mkRat 2 5))], [(13, 100)], [(0, 180)]]
/-- At leaf 16 of the 8-atom cover, part 24, these witnesses imply membership in simplex 1 from the active inequalities. -/
def coverLeaf16 : CubeRootPolytopeCutTree 7 :=
  .simplex 1 ![[(6, 50)], [(8, 70)], [(11, 60)], [(9, 50)], [(10, 70)], [(5, 80)], [(13, 70)], [(2, 90)]]
/-- At leaf 17 of the 8-atom cover, part 24, these witnesses imply membership in simplex 2 from the active inequalities. -/
def coverLeaf17 : CubeRootPolytopeCutTree 7 :=
  .simplex 2 ![[(6, 50)], [(8, 70)], [(11, 60)], [(9, 50)], [(13, (mkRat 7 20))], [(12, (mkRat 9 20))], [(5, 100)], [(0, 180)]]
/-- At leaf 18 of the 8-atom cover, part 24, these witnesses imply membership in simplex 14 from the active inequalities. -/
def coverLeaf18 : CubeRootPolytopeCutTree 7 :=
  .simplex 14 ![[(3, 50)], [(8, 70)], [(11, 60)], [(9, 50)], [(13, (mkRat 7 20))], [(10, 90)], [(5, 100)], [(0, 180)]]
/-- At leaf 19 of the 8-atom cover, part 24, these witnesses imply membership in simplex 6 from the active inequalities. -/
def coverLeaf19 : CubeRootPolytopeCutTree 7 :=
  .simplex 6 ![[(6, 50)], [(4, 70)], [(11, 80)], [(9, 50)], [(7, 70)], [(12, (mkRat 2 5))], [(13, 100)], [(0, 180)]]
/-- At leaf 20 of the 8-atom cover, part 24, these witnesses imply membership in simplex 7 from the active inequalities. -/
def coverLeaf20 : CubeRootPolytopeCutTree 7 :=
  .simplex 7 ![[(6, 50)], [(4, 70)], [(11, 80)], [(9, 50)], [(7, 70)], [(5, 80)], [(13, 70)], [(2, 90)]]
/-- At leaf 21 of the 8-atom cover, part 24, these witnesses imply membership in simplex 8 from the active inequalities. -/
def coverLeaf21 : CubeRootPolytopeCutTree 7 :=
  .simplex 8 ![[(6, 50)], [(4, 70)], [(11, 80)], [(9, 50)], [(14, (mkRat 7 20))], [(12, (mkRat 9 20))], [(5, 100)], [(0, 180)]]
/-- At leaf 22 of the 8-atom cover, part 24, these witnesses imply membership in simplex 9 from the active inequalities. -/
def coverLeaf22 : CubeRootPolytopeCutTree 7 :=
  .simplex 9 ![[(6, 50)], [(4, 70)], [(13, (mkRat 2 5))], [(9, 50)], [(14, (mkRat 1 2))], [(7, 90)], [(5, 100)], [(0, 180)]]
/-- At leaf 23 of the 8-atom cover, part 24, these witnesses imply membership in simplex 15 from the active inequalities. -/
def coverLeaf23 : CubeRootPolytopeCutTree 7 :=
  .simplex 15 ![[(3, 50)], [(4, 70)], [(9, 50)], [(13, (mkRat 7 20))], [(11, 100)], [(7, 90)], [(5, 100)], [(0, 180)]]
/-- At leaf 24 of the 8-atom cover, part 24, these witnesses imply membership in simplex 3 from the active inequalities. -/
def coverLeaf24 : CubeRootPolytopeCutTree 7 :=
  .simplex 3 ![[(6, 50)], [(8, 70)], [(7, 60)], [(9, 50)], [(10, 70)], [(11, (mkRat 2 5))], [(12, 100)], [(0, 180)]]
/-- At leaf 25 of the 8-atom cover, part 24, these witnesses imply membership in simplex 4 from the active inequalities. -/
def coverLeaf25 : CubeRootPolytopeCutTree 7 :=
  .simplex 4 ![[(6, 50)], [(8, 70)], [(7, 60)], [(9, 50)], [(10, 70)], [(13, (mkRat 2 5))], [(12, 70)], [(2, 90)]]
/-- At leaf 26 of the 8-atom cover, part 24, these witnesses imply membership in simplex 5 from the active inequalities. -/
def coverLeaf26 : CubeRootPolytopeCutTree 7 :=
  .simplex 5 ![[(6, 50)], [(8, 70)], [(7, 60)], [(9, 50)], [(5, 70)], [(13, (mkRat 3 10))], [(11, (mkRat 7 20))], [(2, 90)]]
/-- At leaf 27 of the 8-atom cover, part 24, these witnesses imply membership in simplex 10 from the active inequalities. -/
def coverLeaf27 : CubeRootPolytopeCutTree 7 :=
  .simplex 10 ![[(3, 50)], [(8, 70)], [(7, 60)], [(9, 50)], [(11, (mkRat 7 20))], [(10, 70)], [(13, (mkRat 1 2))], [(0, 180)]]
/-- At leaf 28 of the 8-atom cover, part 24, these witnesses imply membership in simplex 11 from the active inequalities. -/
def coverLeaf28 : CubeRootPolytopeCutTree 7 :=
  .simplex 11 ![[(3, 50)], [(8, 70)], [(7, 60)], [(9, 50)], [(11, (mkRat 7 20))], [(5, 70)], [(13, (mkRat 3 10))], [(12, (mkRat 9 20))]]
/-- At leaf 29 of the 8-atom cover, part 24, these witnesses imply membership in simplex 12 from the active inequalities. -/
def coverLeaf29 : CubeRootPolytopeCutTree 7 :=
  .simplex 12 ![[(3, 50)], [(8, 70)], [(7, 60)], [(9, 50)], [(2, 70)], [(13, (mkRat 7 10))], [(12, (mkRat 11 20))], [(0, 120)]]
/-- At leaf 30 of the 8-atom cover, part 24, these witnesses imply membership in simplex 13 from the active inequalities. -/
def coverLeaf30 : CubeRootPolytopeCutTree 7 :=
  .simplex 13 ![[(3, 50)], [(8, 70)], [(7, 60)], [(1, 50)], [(13, (mkRat 9 10))], [(2, 70)], [(5, 110)], [(0, 120)]]
/-- At leaf 31 of the 8-atom cover, part 24, these witnesses imply membership in simplex 0 from the active inequalities. -/
def coverLeaf31 : CubeRootPolytopeCutTree 7 :=
  .simplex 0 ![[(9, (mkRat 200 3))], [(5, (mkRat 700 3))], [(8, (mkRat 700 3))], [(7, 200)], [(6, (mkRat 500 3))], [(11, (mkRat 700 3))], [(10, (mkRat 5 3))], [(0, 600)]]
/-- At leaf 32 of the 8-atom cover, part 24, these witnesses imply membership in simplex 2 from the active inequalities. -/
def coverLeaf32 : CubeRootPolytopeCutTree 7 :=
  .simplex 2 ![[(9, (mkRat 200 3))], [(5, (mkRat 700 3))], [(8, (mkRat 700 3))], [(12, 200)], [(6, (mkRat 500 3))], [(11, 300)], [(4, (mkRat 1000 3))], [(0, 600)]]
/-- At leaf 33 of the 8-atom cover, part 24, these witnesses imply membership in simplex 3 from the active inequalities. -/
def coverLeaf33 : CubeRootPolytopeCutTree 7 :=
  .simplex 3 ![[(9, (mkRat 200 3))], [(5, (mkRat 700 3))], [(3, (mkRat 700 3))], [(12, (mkRat 1000 3))], [(6, (mkRat 500 3))], [(7, 300)], [(4, (mkRat 1000 3))], [(0, 600)]]
/-- At leaf 34 of the 8-atom cover, part 24, these witnesses imply membership in simplex 1 from the active inequalities. -/
def coverLeaf34 : CubeRootPolytopeCutTree 7 :=
  .simplex 1 ![[(9, (mkRat 200 3))], [(5, (mkRat 700 3))], [(8, (mkRat 700 3))], [(7, 200)], [(6, (mkRat 500 3))], [(4, (mkRat 700 3))], [(10, 1)], [(11, (mkRat 3 2))]]
/-- At leaf 35 of the 8-atom cover, part 24, these witnesses imply membership in simplex 4 from the active inequalities. -/
def coverLeaf35 : CubeRootPolytopeCutTree 7 :=
  .simplex 4 ![[(9, (mkRat 200 3))], [(2, (mkRat 700 3))], [(8, (mkRat 700 3))], [(7, 200)], [(1, (mkRat 500 3))], [(12, 3)], [(4, (mkRat 1100 3))], [(0, 400)]]
/-- At leaf 36 of the 8-atom cover, part 24, these witnesses imply membership in simplex 5 from the active inequalities. -/
def coverLeaf36 : CubeRootPolytopeCutTree 7 :=
  .simplex 5 ![[(9, (mkRat 200 3))], [(2, (mkRat 700 3))], [(8, (mkRat 700 3))], [(7, 200)], [(6, (mkRat 500 3))], [(12, (mkRat 7 3))], [(11, (mkRat 11 6))], [(0, 400)]]
/-- At leaf 37 of the 8-atom cover, part 24, these witnesses imply membership in simplex 0 from the active inequalities. -/
def coverLeaf37 : CubeRootPolytopeCutTree 7 :=
  .simplex 0 ![[(7, (mkRat 700 3))], [(8, (mkRat 500 3))], [(5, (mkRat 1000 3))], [(6, (mkRat 500 3))], [(4, 400)], [(13, (mkRat 13 6))], [(14, 300)], [(0, (mkRat 1100 3))]]
/-- At leaf 38 of the 8-atom cover, part 24, these witnesses imply membership in simplex 1 from the active inequalities. -/
def coverLeaf38 : CubeRootPolytopeCutTree 7 :=
  .simplex 1 ![[(7, (mkRat 700 3))], [(8, (mkRat 500 3))], [(5, (mkRat 1000 3))], [(6, (mkRat 500 3))], [(4, 400)], [(12, (mkRat 13 6))], [(14, (mkRat 850 3))], [(2, (mkRat 1100 3))]]

end LeanGoldbach.CubeRootEightPolytopePart24
