/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootEightPolytopePart11

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 0). -/
def coordinateRow0 : Fin 8 → ℚ := ![(mkRat 7 200), (mkRat 17 300), (mkRat 11 120), (mkRat 11 120), (mkRat 19 150), (mkRat 19 150), (mkRat 131 600), (mkRat 19 75)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 1). -/
def coordinateRow1 : Fin 8 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 120), (mkRat 11 120), (mkRat 19 150), (mkRat 19 150), (mkRat 131 600), (mkRat 19 75)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 2). -/
def coordinateRow2 : Fin 8 → ℚ := ![(mkRat 97 2400), (mkRat 97 2400), (mkRat 69 800), (mkRat 69 800), (mkRat 317 2400), (mkRat 317 2400), (mkRat 131 600), (mkRat 317 1200)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 3). -/
def coordinateRow3 : Fin 8 → ℚ := ![(mkRat 6 125), (mkRat 6 125), (mkRat 83 1000), (mkRat 83 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 107 500), (mkRat 131 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 4). -/
def coordinateRow4 : Fin 8 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 93 700), (mkRat 93 700), (mkRat 297 1400), (mkRat 359 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 5). -/
def coordinateRow5 : Fin 8 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 151 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 320), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 6). -/
def coordinateRow6 : Fin 8 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 179 2000), (mkRat 179 2000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 107 500), (mkRat 131 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 7). -/
def coordinateRow7 : Fin 8 → ℚ := ![(mkRat 9 220), (mkRat 9 220), (mkRat 193 2200), (mkRat 193 2200), (mkRat 283 2200), (mkRat 37 275), (mkRat 119 550), (mkRat 579 2200)]
/-- Rational coefficient vector 8 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow8 : Fin 8 → ℚ := ![(mkRat (-600) 13), (mkRat 600 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow9 : Fin 8 → ℚ := ![(mkRat 786 13), (mkRat (-414) 13), (mkRat 786 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat 786 13), (mkRat (-414) 13)]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow10 : Fin 8 → ℚ := ![(mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13)]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow11 : Fin 8 → ℚ := ![(mkRat 655 13), (mkRat 655 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat 655 13)]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow12 : Fin 8 → ℚ := ![0, 0, 0, 0, (mkRat 1400 13), (mkRat 1400 13), 0, (mkRat (-1400) 13)]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow13 : Fin 8 → ℚ := ![0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0, 0]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow14 : Fin 8 → ℚ := ![0, 0, 0, 0, (mkRat (-2200) 13), (mkRat 2200 13), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 15). -/
def coordinateRow15 : Fin 8 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 225), (mkRat 11 120), (mkRat 19 150), (mkRat 241 1800), (mkRat 131 600), (mkRat 469 1800)]
/-- Rational coefficient vector 16 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow16 : Fin 8 → ℚ := ![0, 0, 0, (mkRat 1600 13), 0, (mkRat (-1600) 13), (mkRat (-1600) 13), (mkRat 1600 13)]
/-- Rational coefficient vector 17 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow17 : Fin 8 → ℚ := ![0, 0, (mkRat 2200 13), 0, (mkRat (-2200) 13), 0, (mkRat (-2200) 13), (mkRat 2200 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 18). -/
def coordinateRow18 : Fin 8 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 11 80), (mkRat 69 320), (mkRat 207 800)]
/-- Rational coefficient vector 19 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow19 : Fin 8 → ℚ := ![0, 0, 0, (mkRat 1400 13), (mkRat 1400 13), 0, (mkRat (-1400) 13), 0]
/-- Rational coefficient vector 20 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow20 : Fin 8 → ℚ := ![0, 0, 0, (mkRat (-1600) 13), 0, (mkRat 1600 13), (mkRat 1600 13), (mkRat (-1600) 13)]
/-- Rational coefficient vector 21 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow21 : Fin 8 → ℚ := ![0, 0, (mkRat (-1800) 13), (mkRat 1800 13), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 22). -/
def coordinateRow22 : Fin 8 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 320), (mkRat 427 1600)]
/-- Rational coefficient vector 23 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow23 : Fin 8 → ℚ := ![(mkRat 655 13), (mkRat 655 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat 655 13), (mkRat 655 13), (mkRat (-345) 13), (mkRat (-345) 13)]
/-- Rational coefficient vector 24 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow24 : Fin 8 → ℚ := ![0, 0, 0, 0, (mkRat (-1600) 13), (mkRat (-1600) 13), 0, (mkRat 1600 13)]
/-- Rational coefficient vector 25 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow25 : Fin 8 → ℚ := ![0, 0, 0, (mkRat 1600 13), (mkRat 1600 13), 0, (mkRat (-1600) 13), 0]
/-- Rational coefficient vector 26 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow26 : Fin 8 → ℚ := ![0, 0, (mkRat 2200 13), 0, 0, (mkRat 2200 13), (mkRat (-2200) 13), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 27). -/
def coordinateRow27 : Fin 8 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 225), (mkRat 19 225), (mkRat 241 1800), (mkRat 241 1800), (mkRat 131 600), (mkRat 469 1800)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 28). -/
def coordinateRow28 : Fin 8 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 83 1000), (mkRat 179 2000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 441 2000), (mkRat 131 500)]
/-- Rational coefficient vector 29 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow29 : Fin 8 → ℚ := ![(mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13)]
/-- Rational coefficient vector 30 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow30 : Fin 8 → ℚ := ![0, 0, 0, (mkRat (-1800) 13), (mkRat 1800 13), 0, (mkRat 1800 13), (mkRat (-1800) 13)]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow31 : Fin 8 → ℚ := ![0, 0, (mkRat (-2000) 13), (mkRat 2000 13), 0, 0, 0, 0]
/-- Rational coefficient vector 32 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow32 : Fin 8 → ℚ := ![0, 0, 0, (mkRat 1800 13), (mkRat (-1800) 13), 0, (mkRat (-1800) 13), (mkRat 1800 13)]
/-- Rational coefficient vector 33 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow33 : Fin 8 → ℚ := ![0, 0, (mkRat (-2000) 13), 0, (mkRat 2000 13), 0, (mkRat 2000 13), (mkRat (-2000) 13)]
/-- Rational coefficient vector 34 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow34 : Fin 8 → ℚ := ![0, 0, 0, 0, (mkRat (-1800) 13), (mkRat 1800 13), 0, 0]
/-- Rational coefficient vector 35 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow35 : Fin 8 → ℚ := ![(mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13)]
/-- Rational coefficient vector 36 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow36 : Fin 8 → ℚ := ![0, 0, (mkRat (-2000) 13), 0, 0, (mkRat (-2000) 13), (mkRat 2000 13), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 37). -/
def coordinateRow37 : Fin 8 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 173 1400), (mkRat 93 700), (mkRat 31 140), (mkRat 359 1400)]
/-- Rational coefficient vector 38 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow38 : Fin 8 → ℚ := ![(mkRat 786 13), (mkRat (-414) 13), (mkRat 786 13), (mkRat 786 13), (mkRat 786 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13)]
/-- Rational coefficient vector 39 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow39 : Fin 8 → ℚ := ![0, 0, 0, (mkRat (-1400) 13), (mkRat (-1400) 13), 0, (mkRat 1400 13), 0]
/-- Rational coefficient vector 40 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow40 : Fin 8 → ℚ := ![0, 0, 0, 0, (mkRat 1600 13), (mkRat 1600 13), 0, (mkRat (-1600) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 41). -/
def coordinateRow41 : Fin 8 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 179 800), (mkRat 207 800)]
/-- Rational coefficient vector 42 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow42 : Fin 8 → ℚ := ![0, 0, 0, 0, (mkRat (-1400) 13), (mkRat 1400 13), 0, 0]
/-- Rational coefficient vector 43 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow43 : Fin 8 → ℚ := ![0, 0, 0, (mkRat (-1600) 13), 0, (mkRat (-1600) 13), (mkRat 1600 13), 0]
/-- Rational coefficient vector 44 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow44 : Fin 8 → ℚ := ![0, 0, 0, 0, -1, -1, 0, 1]
/-- Rational coefficient vector 45 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow45 : Fin 8 → ℚ := ![0, 0, -1, 0, 1, 0, 1, -1]
/-- Rational coefficient vector 46 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow46 : Fin 8 → ℚ := ![0, 0, 0, 1, -1, 0, -1, 1]
/-- Rational coefficient vector 47 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow47 : Fin 8 → ℚ := ![0, 0, -1, 0, 0, -1, 1, 0]
/-- Rational coefficient vector 48 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow48 : Fin 8 → ℚ := ![0, 0, 0, -1, 0, -1, 1, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 49). -/
def coordinateRow49 : Fin 8 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 13 175), (mkRat 107 700), (mkRat 269 1400), (mkRat 81 350), (mkRat 81 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 50). -/
def coordinateRow50 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 150), (mkRat 39 200), (mkRat 23 100), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 51). -/
def coordinateRow51 : Fin 8 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 31 200), (mkRat 193 1000), (mkRat 231 1000), (mkRat 231 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 52). -/
def coordinateRow52 : Fin 8 → ℚ := ![(mkRat 7 200), (mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 107 700), (mkRat 269 1400), (mkRat 81 350), (mkRat 81 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 53). -/
def coordinateRow53 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 150), (mkRat 23 120), (mkRat 23 100), (mkRat 7 30)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 54). -/
def coordinateRow54 : Fin 8 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 200), (mkRat 19 100), (mkRat 183 800), (mkRat 93 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 55). -/
def coordinateRow55 : Fin 8 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 89 2200), (mkRat 43 550), (mkRat 169 1100), (mkRat 421 2200), (mkRat 63 275), (mkRat 51 220)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 56). -/
def coordinateRow56 : Fin 8 → ℚ := ![(mkRat 97 2600), (mkRat 97 2600), (mkRat 103 2600), (mkRat 103 1300), (mkRat 2 13), (mkRat 497 2600), (mkRat 3 13), (mkRat 3 13)]
/-- Rational coefficient vector 57 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow57 : Fin 8 → ℚ := ![(mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2)]
/-- Rational coefficient vector 58 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow58 : Fin 8 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 59 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow59 : Fin 8 → ℚ := ![(mkRat (-1000) 3), (mkRat (-1000) 3), 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0]
/-- Rational coefficient vector 60 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow60 : Fin 8 → ℚ := ![(mkRat (-700) 3), (mkRat 700 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 61 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow61 : Fin 8 → ℚ := ![0, -300, -300, 0, -300, 0, 0, 300]
/-- Rational coefficient vector 62 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow62 : Fin 8 → ℚ := ![(mkRat 524 3), (mkRat 1324 3), -92, (mkRat 524 3), (mkRat 524 3), -92, -92, -92]
/-- Rational coefficient vector 63 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow63 : Fin 8 → ℚ := ![(mkRat (-1441) 6), (mkRat (-1441) 6), (mkRat 2959 6), (mkRat (-1441) 6), (mkRat 253 2), (mkRat 253 2), (mkRat (-1441) 6), (mkRat 253 2)]
/-- Rational coefficient vector 64 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow64 : Fin 8 → ℚ := ![(mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 65). -/
def coordinateRow65 : Fin 8 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 79 1000), (mkRat 31 200), (mkRat 19 100), (mkRat 231 1000), (mkRat 231 1000)]
/-- Rational coefficient vector 66 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow66 : Fin 8 → ℚ := ![0, (mkRat 800 3), (mkRat 800 3), 0, (mkRat 800 3), 0, (mkRat (-800) 3), 0]
/-- Rational coefficient vector 67 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow67 : Fin 8 → ℚ := ![(mkRat 655 3), (mkRat 655 3), (mkRat (-1345) 3), (mkRat 655 3), -115, -115, (mkRat 655 3), -115]
/-- Rational coefficient vector 68 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow68 : Fin 8 → ℚ := ![0, (mkRat (-1300) 3), (mkRat 1300 3), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 69). -/
def coordinateRow69 : Fin 8 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 1 25), (mkRat 31 400), (mkRat 61 400), (mkRat 77 400), (mkRat 23 100), (mkRat 93 400)]
/-- Rational coefficient vector 70 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow70 : Fin 8 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 71 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow71 : Fin 8 → ℚ := ![-262, -662, 138, -262, -262, 138, 138, 138]
/-- Rational coefficient vector 72 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow72 : Fin 8 → ℚ := ![0, (mkRat 1100 3), (mkRat 1100 3), 0, (mkRat 1100 3), 0, (mkRat (-1100) 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 73). -/
def coordinateRow73 : Fin 8 → ℚ := ![(mkRat 13 350), (mkRat 13 350), (mkRat 11 280), (mkRat 11 140), (mkRat 107 700), (mkRat 269 1400), (mkRat 81 350), (mkRat 81 350)]
/-- Rational coefficient vector 74 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow74 : Fin 8 → ℚ := ![-262, -262, 538, -262, 138, 138, -262, 138]
/-- Rational coefficient vector 75 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow75 : Fin 8 → ℚ := ![0, (mkRat (-1400) 3), (mkRat (-1400) 3), 0, (mkRat (-1400) 3), 0, (mkRat 1400 3), 0]
/-- Rational coefficient vector 76 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow76 : Fin 8 → ℚ := ![(mkRat 1703 6), (mkRat 1703 6), (mkRat 1703 6), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 77). -/
def coordinateRow77 : Fin 8 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 43 550), (mkRat 169 1100), (mkRat 421 2200), (mkRat 51 220), (mkRat 51 220)]
/-- Rational coefficient vector 78 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow78 : Fin 8 → ℚ := ![0, 0, 0, 0, 0, 0, -300, 300]
/-- Rational coefficient vector 79 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow79 : Fin 8 → ℚ := ![0, (mkRat (-1100) 3), (mkRat (-1100) 3), 0, (mkRat (-1100) 3), 0, (mkRat 1100 3), 0]
/-- Rational coefficient vector 80 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow80 : Fin 8 → ℚ := ![(mkRat 655 3), (mkRat 1655 3), -115, (mkRat 655 3), (mkRat 655 3), -115, -115, -115]
/-- Rational coefficient vector 81 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow81 : Fin 8 → ℚ := ![(mkRat 1441 6), (mkRat 1441 6), (mkRat (-2959) 6), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2)]
/-- Rational coefficient vector 82 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow82 : Fin 8 → ℚ := ![(mkRat (-917) 3), (mkRat (-2317) 3), 161, (mkRat (-917) 3), (mkRat (-917) 3), 161, 161, 161]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 83). -/
def coordinateRow83 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 47 300), (mkRat 23 120), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 84 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow84 : Fin 8 → ℚ := ![(mkRat (-1000) 3), (mkRat (-2000) 3), (mkRat (-1000) 3), (mkRat (-1000) 3), 0, 0, 0, (mkRat 1000 3)]
/-- Rational coefficient vector 85 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow85 : Fin 8 → ℚ := ![0, 300, 300, 0, 300, 0, 0, -300]
/-- Rational coefficient vector 86 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow86 : Fin 8 → ℚ := ![(mkRat 524 3), (mkRat 524 3), (mkRat (-1076) 3), (mkRat 524 3), -92, -92, -92, (mkRat 524 3)]
/-- Rational coefficient vector 87 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow87 : Fin 8 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 88). -/
def coordinateRow88 : Fin 8 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 1 25), (mkRat 31 400), (mkRat 31 200), (mkRat 77 400), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 89 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow89 : Fin 8 → ℚ := ![-262, -262, 538, -262, 138, 138, 138, -262]
/-- Rational coefficient vector 90 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow90 : Fin 8 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-1100) 3), (mkRat 1100 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 91). -/
def coordinateRow91 : Fin 8 → ℚ := ![(mkRat 97 2600), (mkRat 97 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 2 13), (mkRat 503 2600), (mkRat 3 13), (mkRat 3 13)]
/-- Rational coefficient vector 92 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow92 : Fin 8 → ℚ := ![-115, -115, (mkRat (-1345) 3), -115, (mkRat 655 3), -115, -115, (mkRat 655 3)]
/-- Rational coefficient vector 93 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow93 : Fin 8 → ℚ := ![(mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 3497 6), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6)]
/-- Rational coefficient vector 94 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow94 : Fin 8 → ℚ := ![0, -400, -400, 0, -400, 0, 0, 400]
/-- Rational coefficient vector 95 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow95 : Fin 8 → ℚ := ![0, 0, 0, 0, 0, 0, -400, 400]
/-- Rational coefficient vector 96 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow96 : Fin 8 → ℚ := ![0, 400, 400, 0, 400, 0, 0, -400]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 97). -/
def coordinateRow97 : Fin 8 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 121 800), (mkRat 31 160), (mkRat 183 800), (mkRat 93 400)]
/-- Rational coefficient vector 98 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow98 : Fin 8 → ℚ := ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 99 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow99 : Fin 8 → ℚ := ![(mkRat 800 3), (mkRat 800 3), 0, (mkRat 800 3), (mkRat (-800) 3), 0, 0, 0]
/-- Rational coefficient vector 100 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow100 : Fin 8 → ℚ := ![-300, -600, -300, -300, 0, 0, 0, 300]
/-- Rational coefficient vector 101 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow101 : Fin 8 → ℚ := ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 102 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow102 : Fin 8 → ℚ := ![-300, -300, 0, -300, 300, 0, -300, 300]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 103). -/
def coordinateRow103 : Fin 8 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 107 700), (mkRat 269 1400), (mkRat 159 700), (mkRat 81 350)]
/-- Rational coefficient vector 104 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow104 : Fin 8 → ℚ := ![0, (mkRat (-800) 3), (mkRat (-800) 3), 0, (mkRat (-800) 3), 0, 0, (mkRat 800 3)]
/-- Rational coefficient vector 105 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow105 : Fin 8 → ℚ := ![(mkRat 700 3), (mkRat 1400 3), (mkRat 700 3), (mkRat 700 3), 0, 0, 0, (mkRat (-700) 3)]
/-- Rational coefficient vector 106 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow106 : Fin 8 → ℚ := ![-92, -92, (mkRat (-1076) 3), -92, (mkRat 524 3), -92, -92, (mkRat 524 3)]
/-- Rational coefficient vector 107 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow107 : Fin 8 → ℚ := ![(mkRat (-800) 3), (mkRat (-800) 3), 0, (mkRat (-800) 3), (mkRat 800 3), 0, (mkRat (-800) 3), (mkRat 800 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 108). -/
def coordinateRow108 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 2 25), (mkRat 23 150), (mkRat 23 120), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 109 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow109 : Fin 8 → ℚ := ![300, 300, 0, 300, -300, 0, 300, -300]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 110). -/
def coordinateRow110 : Fin 8 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 79 1000), (mkRat 19 125), (mkRat 193 1000), (mkRat 231 1000), (mkRat 231 1000)]
/-- Rational coefficient vector 111 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow111 : Fin 8 → ℚ := ![(mkRat 1000 3), (mkRat 1000 3), 0, (mkRat 1000 3), (mkRat (-1000) 3), 0, (mkRat 1000 3), (mkRat (-1000) 3)]
/-- Rational coefficient vector 112 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow112 : Fin 8 → ℚ := ![0, (mkRat (-1000) 3), (mkRat (-1000) 3), 0, (mkRat (-1000) 3), 0, (mkRat 1000 3), 0]
/-- Rational coefficient vector 113 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow113 : Fin 8 → ℚ := ![300, 600, 300, 300, 0, 0, 0, -300]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 114). -/
def coordinateRow114 : Fin 8 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 200), (mkRat 31 160), (mkRat 183 800), (mkRat 183 800)]
/-- Rational coefficient vector 115 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow115 : Fin 8 → ℚ := ![(mkRat (-207) 2), (mkRat (-807) 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 116 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow116 : Fin 8 → ℚ := ![(mkRat 800 3), (mkRat 1600 3), (mkRat 800 3), (mkRat 800 3), 0, 0, 0, (mkRat (-800) 3)]
/-- Rational coefficient vector 117 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow117 : Fin 8 → ℚ := ![-300, -300, 0, -300, 300, 0, 0, 0]
/-- Rational coefficient vector 118 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow118 : Fin 8 → ℚ := ![0, (mkRat 800 3), (mkRat 800 3), 0, (mkRat 800 3), 0, 0, (mkRat (-800) 3)]
/-- Rational coefficient vector 119 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow119 : Fin 8 → ℚ := ![(mkRat 700 3), (mkRat 700 3), 0, (mkRat 700 3), (mkRat (-700) 3), 0, 0, 0]
/-- Rational coefficient vector 120 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow120 : Fin 8 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-700) 3), (mkRat 700 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 121). -/
def coordinateRow121 : Fin 8 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 41 1000), (mkRat 19 250), (mkRat 19 125), (mkRat 193 1000), (mkRat 231 1000), (mkRat 231 1000)]
/-- Rational coefficient vector 122 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow122 : Fin 8 → ℚ := ![(mkRat 217 3), (mkRat 217 3), -161, -161, (mkRat 217 3), -161, (mkRat 217 3), (mkRat 217 3)]
/-- Rational coefficient vector 123 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow123 : Fin 8 → ℚ := ![115, 115, (mkRat 1345 3), 115, (mkRat (-655) 3), 115, 115, (mkRat (-655) 3)]
/-- Rational coefficient vector 124 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow124 : Fin 8 → ℚ := ![(mkRat (-299) 2), (mkRat (-3497) 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 125). -/
def coordinateRow125 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 1 24), (mkRat 23 300), (mkRat 23 150), (mkRat 23 120), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 126 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow126 : Fin 8 → ℚ := ![115, (mkRat (-655) 3), 115, 115, (mkRat (-1655) 3), 115, (mkRat 1345 3), (mkRat (-655) 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 127). -/
def coordinateRow127 : Fin 8 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 107 700), (mkRat 269 1400), (mkRat 321 1400), (mkRat 321 1400)]
/-- Rational coefficient vector 128 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow128 : Fin 8 → ℚ := ![93, -507, -207, 93, 93, -207, 93, 93]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow129 : Fin 8 → ℚ := ![161, (mkRat 1883 3), 161, 161, (mkRat (-917) 3), 161, 161, (mkRat (-917) 3)]
/-- Rational coefficient vector 130 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow130 : Fin 8 → ℚ := ![0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 131). -/
def coordinateRow131 : Fin 8 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 121 800), (mkRat 31 160), (mkRat 369 1600), (mkRat 369 1600)]
/-- Rational coefficient vector 132 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow132 : Fin 8 → ℚ := ![(mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 133). -/
def coordinateRow133 : Fin 8 → ℚ := ![(mkRat 97 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 197 1300), (mkRat 503 2600), (mkRat 3 13), (mkRat 3 13)]
/-- Rational coefficient vector 134 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow134 : Fin 8 → ℚ := ![-161, -161, -161, (mkRat 217 3), (mkRat 217 3), -161, (mkRat 217 3), (mkRat 217 3)]
/-- Rational coefficient vector 135 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow135 : Fin 8 → ℚ := ![(mkRat (-403) 3), (mkRat 2197 3), 299, (mkRat (-403) 3), (mkRat (-403) 3), 299, (mkRat (-403) 3), (mkRat (-403) 3)]
/-- Rational coefficient vector 136 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow136 : Fin 8 → ℚ := ![(mkRat 917 3), -161, -161, (mkRat 917 3), -161, -161, (mkRat 917 3), -161]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 137). -/
def coordinateRow137 : Fin 8 → ℚ := ![(mkRat 3 80), (mkRat 1 25), (mkRat 1 25), (mkRat 31 400), (mkRat 61 400), (mkRat 77 400), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 138 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow138 : Fin 8 → ℚ := ![0, -300, 300, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 139 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow139 : Fin 8 → ℚ := ![92, (mkRat (-524) 3), 92, 92, (mkRat (-1324) 3), 92, 92, 92]
/-- Rational coefficient vector 140 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow140 : Fin 8 → ℚ := ![(mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 2317 6), (mkRat (-161) 2), (mkRat (-1883) 6), (mkRat 917 6)]
/-- Rational coefficient vector 141 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow141 : Fin 8 → ℚ := ![(mkRat 207 2), (mkRat 207 2), (mkRat 807 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2)]
/-- Rational coefficient vector 142 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow142 : Fin 8 → ℚ := ![-124, 676, 276, -124, -124, 276, -124, -124]
/-- Rational coefficient vector 143 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow143 : Fin 8 → ℚ := ![(mkRat (-1100) 3), (mkRat (-1100) 3), 0, (mkRat (-1100) 3), (mkRat 1100 3), 0, (mkRat (-1100) 3), (mkRat 1100 3)]
/-- Rational coefficient vector 144 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow144 : Fin 8 → ℚ := ![(mkRat (-655) 3), (mkRat (-1655) 3), 115, (mkRat (-655) 3), (mkRat (-655) 3), 115, 115, 115]
/-- Rational coefficient vector 145 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow145 : Fin 8 → ℚ := ![0, -300, 0, 0, -300, 300, 0, 0]
/-- Rational coefficient vector 146 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow146 : Fin 8 → ℚ := ![-92, (mkRat 524 3), -92, -92, (mkRat 1324 3), -92, -92, -92]
/-- Rational coefficient vector 147 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow147 : Fin 8 → ℚ := ![-400, -400, 0, -400, 400, 0, 0, 0]
/-- Rational coefficient vector 148 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow148 : Fin 8 → ℚ := ![(mkRat (-1300) 3), (mkRat (-1300) 3), 0, (mkRat (-1300) 3), (mkRat 1300 3), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 149). -/
def coordinateRow149 : Fin 8 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 1 25), (mkRat 3 40), (mkRat 31 200), (mkRat 19 100), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 150 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow150 : Fin 8 → ℚ := ![(mkRat 217 3), -161, -161, -161, -161, (mkRat 217 3), (mkRat 217 3), (mkRat 217 3)]
/-- Rational coefficient vector 151 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow151 : Fin 8 → ℚ := ![69, 269, 269, 69, 69, -131, 69, -131]
/-- Rational coefficient vector 152 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow152 : Fin 8 → ℚ := ![(mkRat 524 3), (mkRat 524 3), -92, (mkRat 524 3), -92, (mkRat 524 3), -92, -92]
/-- Rational coefficient vector 153 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow153 : Fin 8 → ℚ := ![-92, -92, -92, -92, (mkRat 524 3), (mkRat 524 3), -92, -92]
/-- Rational coefficient vector 154 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow154 : Fin 8 → ℚ := ![0, 200, 0, 0, 200, -200, 0, 0]
/-- Rational coefficient vector 155 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow155 : Fin 8 → ℚ := ![1, 1, 0, 1, -1, 0, 0, 0]
/-- Rational coefficient vector 156 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow156 : Fin 8 → ℚ := ![0, 1, 1, 0, 1, 0, 0, -1]
/-- Rational coefficient vector 157 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow157 : Fin 8 → ℚ := ![0, -1, -1, 0, -1, 0, 1, 0]
/-- Rational coefficient vector 158 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow158 : Fin 8 → ℚ := ![-131, -331, 69, -131, -131, 69, 69, 69]
/-- Rational coefficient vector 159 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow159 : Fin 8 → ℚ := ![131, 131, -269, 131, -69, -69, 131, -69]
/-- Rational coefficient vector 160 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow160 : Fin 8 → ℚ := ![-131, -131, 269, -131, 69, 69, 69, -131]
/-- Rational coefficient vector 161 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow161 : Fin 8 → ℚ := ![1, 2, 1, 1, 0, 0, 0, -1]
/-- Rational coefficient vector 162 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow162 : Fin 8 → ℚ := ![1, 1, 0, 1, -1, 0, 1, -1]
/-- Rational coefficient vector 163 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow163 : Fin 8 → ℚ := ![0, 1, 0, 0, 1, -1, 0, 0]
/-- Rational coefficient vector 164 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow164 : Fin 8 → ℚ := ![-69, 131, -69, -69, 331, -69, -69, -69]
/-- Rational coefficient vector 165 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow165 : Fin 8 → ℚ := ![69, 269, 69, 69, -131, 69, 69, -131]
/-- Rational coefficient vector 166 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow166 : Fin 8 → ℚ := ![-31, 169, 69, -31, -31, 69, -31, -31]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 167). -/
def coordinateRow167 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 200), (mkRat 39 200), (mkRat 23 100), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 168). -/
def coordinateRow168 : Fin 8 → ℚ := ![(mkRat 7 200), (mkRat 1 25), (mkRat 1 25), (mkRat 23 200), (mkRat 23 200), (mkRat 39 200), (mkRat 23 100), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 169). -/
def coordinateRow169 : Fin 8 → ℚ := ![(mkRat 7 200), (mkRat 7 200), (mkRat 9 200), (mkRat 23 200), (mkRat 23 200), (mkRat 39 200), (mkRat 23 100), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 170). -/
def coordinateRow170 : Fin 8 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 159 1400), (mkRat 159 1400), (mkRat 269 1400), (mkRat 81 350), (mkRat 81 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 171). -/
def coordinateRow171 : Fin 8 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 51 440), (mkRat 51 440), (mkRat 421 2200), (mkRat 51 220), (mkRat 51 220)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 172). -/
def coordinateRow172 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 200), (mkRat 23 120), (mkRat 23 100), (mkRat 7 30)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 173). -/
def coordinateRow173 : Fin 8 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 93 800), (mkRat 93 800), (mkRat 19 100), (mkRat 183 800), (mkRat 93 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 174). -/
def coordinateRow174 : Fin 8 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 71 600), (mkRat 23 120), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 175 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow175 : Fin 8 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 176 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow176 : Fin 8 → ℚ := ![-200, 200, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 177 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow177 : Fin 8 → ℚ := ![0, -100, 100, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 178 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow178 : Fin 8 → ℚ := ![(mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2)]
/-- Rational coefficient vector 179 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow179 : Fin 8 → ℚ := ![0, 0, 0, -300, 300, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 180). -/
def coordinateRow180 : Fin 8 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 117 1000), (mkRat 117 1000), (mkRat 19 100), (mkRat 231 1000), (mkRat 231 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 11 (vector 181). -/
def coordinateRow181 : Fin 8 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 1 25), (mkRat 23 200), (mkRat 23 200), (mkRat 19 100), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 182 for linear forms on the atom exponents in the 8-atom cover, part 11. -/
def coordinateRow182 : Fin 8 → ℚ := ![-115, -115, -115, (mkRat 655 3), -115, -115, (mkRat 655 3), -115]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 8-atom cover, part 11. -/
def quadratureSimplex0 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, ![0, 0, (mkRat 2000 13), 0, 0, (mkRat (-2000) 13), (mkRat (-2000) 13), (mkRat 2000 13)], coordinateRow14], 1, [(0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 8-atom cover, part 11. -/
def quadratureSimplex1 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow15, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow16, ![0, 0, (mkRat (-1800) 13), 0, 0, (mkRat 1800 13), (mkRat 1800 13), (mkRat (-1800) 13)], coordinateRow17], 1, [(0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 8-atom cover, part 11. -/
def quadratureSimplex2 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow18, coordinateRow15, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow19, coordinateRow20, coordinateRow21, coordinateRow17], 1, [(0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 8-atom cover, part 11. -/
def quadratureSimplex3 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow22],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow23, coordinateRow13, ![0, 0, (mkRat 2000 13), 0, (mkRat 2000 13), 0, (mkRat (-2000) 13), 0], coordinateRow14, coordinateRow24], 1, [(0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 8-atom cover, part 11. -/
def quadratureSimplex4 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow15, coordinateRow7, coordinateRow22],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow23, coordinateRow25, ![0, 0, (mkRat (-1800) 13), 0, (mkRat (-1800) 13), 0, (mkRat 1800 13), 0], coordinateRow26, coordinateRow24], 1, [(0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 8-atom cover, part 11. -/
def quadratureSimplex5 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow18, coordinateRow27, coordinateRow28],
       ![coordinateRow8, coordinateRow9, coordinateRow29, coordinateRow11, coordinateRow19, ![0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0], coordinateRow30, coordinateRow31], 1, [(0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 8-atom cover, part 11. -/
def quadratureSimplex6 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow18, coordinateRow15, coordinateRow28],
       ![coordinateRow8, coordinateRow9, coordinateRow29, coordinateRow11, coordinateRow19, coordinateRow20, coordinateRow32, coordinateRow33], 1, [(0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 8-atom cover, part 11. -/
def quadratureSimplex7 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow15, coordinateRow28],
       ![coordinateRow8, coordinateRow9, coordinateRow29, coordinateRow11, coordinateRow12, coordinateRow16, coordinateRow34, coordinateRow33], 1, [(0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 8-atom cover, part 11. -/
def quadratureSimplex8 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow15, coordinateRow22, coordinateRow28],
       ![coordinateRow8, coordinateRow9, coordinateRow35, coordinateRow23, coordinateRow25, coordinateRow34, coordinateRow24, coordinateRow36], 1, [(0,3)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 8-atom cover, part 11. -/
def quadratureSimplex9 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow37, coordinateRow2, coordinateRow3, coordinateRow18, coordinateRow15, coordinateRow7],
       ![coordinateRow8, coordinateRow38, coordinateRow39, coordinateRow10, coordinateRow11, coordinateRow40, coordinateRow21, coordinateRow17], 1, [(0,4)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 8-atom cover, part 11. -/
def quadratureSimplex10 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow37, coordinateRow2, coordinateRow3, coordinateRow15, coordinateRow7, coordinateRow22],
       ![coordinateRow8, coordinateRow38, coordinateRow39, coordinateRow10, coordinateRow23, coordinateRow21, coordinateRow26, coordinateRow24], 1, [(0,4)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 8-atom cover, part 11. -/
def quadratureSimplex11 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow37, coordinateRow2, coordinateRow3, coordinateRow18, coordinateRow27, coordinateRow28],
       ![coordinateRow8, coordinateRow38, coordinateRow39, coordinateRow29, coordinateRow11, ![0, 0, 0, (mkRat 1600 13), 0, (mkRat 1600 13), (mkRat (-1600) 13), 0], coordinateRow30, coordinateRow31], 1, [(0,4)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 8-atom cover, part 11. -/
def quadratureSimplex12 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow37, coordinateRow2, coordinateRow3, coordinateRow18, coordinateRow15, coordinateRow28],
       ![coordinateRow8, coordinateRow38, coordinateRow39, coordinateRow29, coordinateRow11, coordinateRow40, coordinateRow32, coordinateRow33], 1, [(0,4)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 8-atom cover, part 11. -/
def quadratureSimplex13 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow37, coordinateRow2, coordinateRow3, coordinateRow15, coordinateRow22, coordinateRow28],
       ![coordinateRow8, coordinateRow38, coordinateRow39, coordinateRow35, coordinateRow23, ![0, 0, 0, (mkRat 1800 13), 0, (mkRat 1800 13), (mkRat (-1800) 13), 0], coordinateRow24, coordinateRow36], 1, [(0,4)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 8-atom cover, part 11. -/
def quadratureSimplex14 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow37, coordinateRow41, coordinateRow2, coordinateRow3, coordinateRow27, coordinateRow28],
       ![coordinateRow8, coordinateRow38, coordinateRow42, coordinateRow43, coordinateRow29, coordinateRow11, ![0, 0, 0, 0, (mkRat 1800 13), (mkRat 1800 13), 0, (mkRat (-1800) 13)], coordinateRow31], 1, [(0,5)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 8-atom cover, part 11. -/
def quadratureSimplex15 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow37, coordinateRow41, coordinateRow2, coordinateRow3, coordinateRow22, coordinateRow28],
       ![coordinateRow8, coordinateRow38, coordinateRow42, coordinateRow43, coordinateRow35, coordinateRow23, coordinateRow24, coordinateRow31], 1, [(0,5)]⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 8-atom cover, part 11. -/
def quadratureSimplex16 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow51, coordinateRow52, coordinateRow53, coordinateRow54, coordinateRow55, coordinateRow56],
       ![coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 8-atom cover, part 11. -/
def quadratureSimplex17 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow51, coordinateRow52, coordinateRow53, coordinateRow54, coordinateRow65, coordinateRow56],
       ![coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow66, coordinateRow67, coordinateRow68], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 8-atom cover, part 11. -/
def quadratureSimplex18 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow51, coordinateRow52, coordinateRow53, coordinateRow69, coordinateRow55, coordinateRow56],
       ![coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow70, coordinateRow71, coordinateRow72, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 8-atom cover, part 11. -/
def quadratureSimplex19 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow51, coordinateRow52, coordinateRow53, coordinateRow69, coordinateRow73, coordinateRow56],
       ![coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow70, coordinateRow74, coordinateRow75, coordinateRow76], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 8-atom cover, part 11. -/
def quadratureSimplex20 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow51, coordinateRow52, coordinateRow53, coordinateRow77, coordinateRow65, coordinateRow56],
       ![coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow78, coordinateRow79, coordinateRow80, coordinateRow68], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 8-atom cover, part 11. -/
def quadratureSimplex21 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow51, coordinateRow52, coordinateRow53, coordinateRow77, coordinateRow73, coordinateRow56],
       ![coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow78, coordinateRow81, coordinateRow82, coordinateRow76], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 8-atom cover, part 11. -/
def quadratureSimplex22 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow51, coordinateRow52, coordinateRow83, coordinateRow54, coordinateRow55, coordinateRow56],
       ![coordinateRow57, coordinateRow58, coordinateRow84, coordinateRow60, coordinateRow85, coordinateRow86, coordinateRow63, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 8-atom cover, part 11. -/
def quadratureSimplex23 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow51, coordinateRow52, coordinateRow83, coordinateRow54, coordinateRow65, coordinateRow56],
       ![coordinateRow57, coordinateRow58, coordinateRow84, coordinateRow60, coordinateRow85, coordinateRow87, coordinateRow67, coordinateRow68], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 8-atom cover, part 11. -/
def quadratureSimplex24 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow51, coordinateRow52, coordinateRow83, coordinateRow88, coordinateRow55, coordinateRow56],
       ![coordinateRow57, coordinateRow58, coordinateRow84, coordinateRow60, ![(mkRat 393 2), (mkRat 993 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)], coordinateRow89, coordinateRow90, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 8-atom cover, part 11. -/
def quadratureSimplex25 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow51, coordinateRow52, coordinateRow91, coordinateRow69, coordinateRow55, coordinateRow56],
       ![coordinateRow57, coordinateRow58, coordinateRow92, coordinateRow60, coordinateRow93, coordinateRow94, coordinateRow72, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 8-atom cover, part 11. -/
def quadratureSimplex26 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow51, coordinateRow52, coordinateRow91, coordinateRow69, coordinateRow73, coordinateRow56],
       ![coordinateRow57, coordinateRow58, coordinateRow92, coordinateRow60, coordinateRow93, coordinateRow95, coordinateRow75, coordinateRow76], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 8-atom cover, part 11. -/
def quadratureSimplex27 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow51, coordinateRow52, coordinateRow91, coordinateRow88, coordinateRow55, coordinateRow56],
       ![coordinateRow57, coordinateRow58, coordinateRow92, coordinateRow60, ![(mkRat (-1703) 6), (mkRat (-4303) 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2)], coordinateRow96, coordinateRow90, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 8-atom cover, part 11. -/
def quadratureSimplex28 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow97, coordinateRow52, coordinateRow53, coordinateRow54, coordinateRow55, coordinateRow56],
       ![coordinateRow57, coordinateRow98, coordinateRow99, coordinateRow60, coordinateRow100, coordinateRow62, coordinateRow63, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 8-atom cover, part 11. -/
def quadratureSimplex29 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow97, coordinateRow52, coordinateRow53, coordinateRow54, coordinateRow65, coordinateRow56],
       ![coordinateRow57, coordinateRow98, coordinateRow99, coordinateRow60, coordinateRow100, coordinateRow66, coordinateRow67, coordinateRow68], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 8-atom cover, part 11. -/
def quadratureSimplex30 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow97, coordinateRow52, coordinateRow53, coordinateRow69, coordinateRow55, coordinateRow56],
       ![coordinateRow57, coordinateRow98, coordinateRow99, coordinateRow60, coordinateRow101, coordinateRow71, coordinateRow72, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 8-atom cover, part 11. -/
def quadratureSimplex31 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow97, coordinateRow52, coordinateRow53, coordinateRow69, coordinateRow73, coordinateRow56],
       ![coordinateRow57, coordinateRow98, coordinateRow99, coordinateRow60, coordinateRow101, coordinateRow74, coordinateRow75, coordinateRow76], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 8-atom cover, part 11. -/
def quadratureSimplex32 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow97, coordinateRow52, coordinateRow53, coordinateRow77, coordinateRow65, coordinateRow56],
       ![coordinateRow57, coordinateRow98, coordinateRow99, coordinateRow60, coordinateRow102, coordinateRow79, coordinateRow80, coordinateRow68], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 8-atom cover, part 11. -/
def quadratureSimplex33 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow97, coordinateRow52, coordinateRow53, coordinateRow77, coordinateRow73, coordinateRow56],
       ![coordinateRow57, coordinateRow98, coordinateRow99, coordinateRow60, coordinateRow102, coordinateRow81, coordinateRow82, coordinateRow76], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 8-atom cover, part 11. -/
def quadratureSimplex34 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow97, coordinateRow103, coordinateRow52, coordinateRow54, coordinateRow55, coordinateRow56],
       ![coordinateRow57, coordinateRow98, coordinateRow104, coordinateRow105, coordinateRow60, coordinateRow106, coordinateRow63, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 8-atom cover, part 11. -/
def quadratureSimplex35 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow97, coordinateRow103, coordinateRow52, coordinateRow54, coordinateRow65, coordinateRow56],
       ![coordinateRow57, coordinateRow98, coordinateRow104, coordinateRow105, coordinateRow60, coordinateRow107, coordinateRow67, coordinateRow68], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 8-atom cover, part 11. -/
def quadratureSimplex36 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow97, coordinateRow103, coordinateRow52, coordinateRow108, coordinateRow65, coordinateRow56],
       ![coordinateRow57, coordinateRow98, coordinateRow104, ![0, (mkRat 700 3), (mkRat 700 3), 0, (mkRat 700 3), 0, (mkRat (-700) 3), 0], coordinateRow60, coordinateRow109, coordinateRow92, coordinateRow68], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 8-atom cover, part 11. -/
def quadratureSimplex37 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow97, coordinateRow52, coordinateRow110, coordinateRow77, coordinateRow65, coordinateRow56],
       ![coordinateRow57, coordinateRow98, coordinateRow87, coordinateRow60, coordinateRow111, ![(mkRat (-1100) 3), (mkRat (-2200) 3), (mkRat (-1100) 3), (mkRat (-1100) 3), 0, 0, 0, (mkRat 1100 3)], coordinateRow80, coordinateRow68], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 8-atom cover, part 11. -/
def quadratureSimplex38 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow97, coordinateRow52, coordinateRow110, coordinateRow77, coordinateRow73, coordinateRow56],
       ![coordinateRow57, coordinateRow98, coordinateRow87, coordinateRow60, coordinateRow111, ![(mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-2959) 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6)], coordinateRow82, coordinateRow76], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 8-atom cover, part 11. -/
def quadratureSimplex39 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow97, coordinateRow52, coordinateRow110, coordinateRow108, coordinateRow65, coordinateRow56],
       ![coordinateRow57, coordinateRow98, coordinateRow87, coordinateRow60, coordinateRow112, coordinateRow113, coordinateRow92, coordinateRow68], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 8-atom cover, part 11. -/
def quadratureSimplex40 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow114, coordinateRow52, coordinateRow83, coordinateRow54, coordinateRow55, coordinateRow56],
       ![coordinateRow57, coordinateRow115, coordinateRow116, coordinateRow60, coordinateRow117, coordinateRow86, coordinateRow63, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 8-atom cover, part 11. -/
def quadratureSimplex41 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow114, coordinateRow52, coordinateRow83, coordinateRow54, coordinateRow65, coordinateRow56],
       ![coordinateRow57, coordinateRow115, coordinateRow116, coordinateRow60, coordinateRow117, coordinateRow87, coordinateRow67, coordinateRow68], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 8-atom cover, part 11. -/
def quadratureSimplex42 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow114, coordinateRow52, coordinateRow83, coordinateRow88, coordinateRow55, coordinateRow56],
       ![coordinateRow57, coordinateRow115, coordinateRow116, coordinateRow60, coordinateRow101, coordinateRow89, coordinateRow90, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 8-atom cover, part 11. -/
def quadratureSimplex43 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow114, coordinateRow103, coordinateRow52, coordinateRow54, coordinateRow55, coordinateRow56],
       ![coordinateRow57, coordinateRow115, coordinateRow118, coordinateRow119, coordinateRow60, coordinateRow106, coordinateRow63, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 8-atom cover, part 11. -/
def quadratureSimplex44 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow114, coordinateRow103, coordinateRow52, coordinateRow54, coordinateRow65, coordinateRow56],
       ![coordinateRow57, coordinateRow115, coordinateRow118, coordinateRow119, coordinateRow60, coordinateRow107, coordinateRow67, coordinateRow68], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 8-atom cover, part 11. -/
def quadratureSimplex45 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow114, coordinateRow103, coordinateRow52, coordinateRow108, coordinateRow65, coordinateRow56],
       ![coordinateRow57, coordinateRow115, coordinateRow118, coordinateRow120, coordinateRow60, coordinateRow109, coordinateRow92, coordinateRow68], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 8-atom cover, part 11. -/
def quadratureSimplex46 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow97, coordinateRow52, coordinateRow121, coordinateRow110, coordinateRow108, coordinateRow56],
       ![coordinateRow122, coordinateRow98, coordinateRow87, coordinateRow60, coordinateRow123, coordinateRow112, coordinateRow113, coordinateRow124], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 8-atom cover, part 11. -/
def quadratureSimplex47 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow97, coordinateRow52, coordinateRow121, coordinateRow110, coordinateRow73, coordinateRow56],
       ![coordinateRow122, coordinateRow98, coordinateRow87, coordinateRow60, coordinateRow123, coordinateRow111, ![(mkRat (-1400) 3), (mkRat (-2800) 3), (mkRat (-1400) 3), (mkRat (-1400) 3), 0, 0, 0, (mkRat 1400 3)], coordinateRow76], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 8-atom cover, part 11. -/
def quadratureSimplex48 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow97, coordinateRow52, coordinateRow121, coordinateRow125, coordinateRow108, coordinateRow56],
       ![coordinateRow122, coordinateRow98, coordinateRow87, coordinateRow60, coordinateRow126, ![0, 300, 300, 0, 300, 0, -300, 0], coordinateRow109, coordinateRow124], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 8-atom cover, part 11. -/
def quadratureSimplex49 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow97, coordinateRow52, coordinateRow121, coordinateRow125, coordinateRow108, coordinateRow127],
       ![coordinateRow122, coordinateRow98, coordinateRow87, coordinateRow60, coordinateRow126, ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 993 2), (mkRat (-207) 2), (mkRat (-807) 2), (mkRat 393 2)], coordinateRow128, coordinateRow129], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 8-atom cover, part 11. -/
def quadratureSimplex50 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow97, coordinateRow52, coordinateRow121, coordinateRow110, coordinateRow108, coordinateRow127],
       ![coordinateRow122, coordinateRow98, coordinateRow87, coordinateRow60, coordinateRow130, ![115, 115, (mkRat (-655) 3), 115, (mkRat (-1655) 3), 115, (mkRat 1345 3), (mkRat (-655) 3)], ![(mkRat (-21) 2), (mkRat (-1221) 2), (mkRat (-21) 2), (mkRat (-21) 2), (mkRat 1179 2), (mkRat (-621) 2), (mkRat (-621) 2), (mkRat 579 2)], coordinateRow129], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 8-atom cover, part 11. -/
def quadratureSimplex51 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow97, coordinateRow52, coordinateRow121, coordinateRow110, coordinateRow131, coordinateRow127],
       ![coordinateRow122, coordinateRow98, coordinateRow87, coordinateRow60, coordinateRow130, ![(mkRat 310 3), (mkRat (-1690) 3), -230, (mkRat 310 3), (mkRat 310 3), -230, (mkRat 310 3), (mkRat 310 3)], ![(mkRat 28 3), (mkRat 1628 3), (mkRat 28 3), (mkRat 28 3), -524, 276, 276, (mkRat (-772) 3)], coordinateRow132], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 8-atom cover, part 11. -/
def quadratureSimplex52 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow97, coordinateRow52, coordinateRow133, coordinateRow121, coordinateRow125, coordinateRow127],
       ![coordinateRow122, coordinateRow98, coordinateRow87, coordinateRow134, coordinateRow135, ![(mkRat 655 3), (mkRat (-2345) 3), -115, (mkRat 655 3), (mkRat (-1345) 3), -115, (mkRat 1655 3), -115], ![(mkRat (-393) 2), (mkRat 807 2), (mkRat 807 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat 207 2), (mkRat (-993) 2), (mkRat 207 2)], coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 8-atom cover, part 11. -/
def quadratureSimplex53 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow97, coordinateRow52, coordinateRow133, coordinateRow121, coordinateRow131, coordinateRow127],
       ![coordinateRow122, coordinateRow98, coordinateRow87, coordinateRow134, coordinateRow135, coordinateRow130, ![(mkRat 524 3), (mkRat (-1076) 3), (mkRat (-1076) 3), (mkRat 524 3), (mkRat (-1076) 3), -92, (mkRat 1324 3), -92], coordinateRow132], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 8-atom cover, part 11. -/
def quadratureSimplex54 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow97, coordinateRow52, coordinateRow133, coordinateRow137, coordinateRow125, coordinateRow127],
       ![coordinateRow122, coordinateRow98, coordinateRow87, coordinateRow134, ![(mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2), (mkRat (-4303) 6), (mkRat 299 2), (mkRat 3497 6), (mkRat (-1703) 6)], ![-262, 938, 138, -262, 538, 138, -662, 138], coordinateRow138, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 8-atom cover, part 11. -/
def quadratureSimplex55 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow97, coordinateRow103, coordinateRow52, coordinateRow125, coordinateRow108, coordinateRow56],
       ![coordinateRow122, coordinateRow98, coordinateRow139, coordinateRow140, coordinateRow60, coordinateRow141, coordinateRow109, coordinateRow124], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 8-atom cover, part 11. -/
def quadratureSimplex56 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow97, coordinateRow103, coordinateRow52, coordinateRow125, coordinateRow108, coordinateRow127],
       ![coordinateRow122, coordinateRow98, coordinateRow139, coordinateRow140, coordinateRow60, coordinateRow138, coordinateRow128, coordinateRow129], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 8-atom cover, part 11. -/
def quadratureSimplex57 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow97, coordinateRow103, coordinateRow52, coordinateRow137, coordinateRow125, coordinateRow127],
       ![coordinateRow122, coordinateRow98, coordinateRow139, coordinateRow140, coordinateRow134, coordinateRow142, coordinateRow138, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 8-atom cover, part 11. -/
def quadratureSimplex58 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow97, coordinateRow103, coordinateRow52, coordinateRow125, coordinateRow55, coordinateRow56],
       ![coordinateRow122, coordinateRow98, coordinateRow139, ![(mkRat 917 6), (mkRat 2317 6), (mkRat (-161) 2), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2)], coordinateRow60, coordinateRow141, coordinateRow143, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 8-atom cover, part 11. -/
def quadratureSimplex59 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow97, coordinateRow52, coordinateRow121, coordinateRow69, coordinateRow55, coordinateRow56],
       ![coordinateRow122, coordinateRow98, coordinateRow99, coordinateRow60, coordinateRow123, ![-400, -800, -400, -400, 0, 0, 0, 400], coordinateRow72, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 8-atom cover, part 11. -/
def quadratureSimplex60 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow97, coordinateRow52, coordinateRow121, coordinateRow69, coordinateRow73, coordinateRow56],
       ![coordinateRow122, coordinateRow98, coordinateRow99, coordinateRow60, coordinateRow123, ![-400, -400, 0, -400, 400, 0, -400, 400], coordinateRow75, coordinateRow76], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 8-atom cover, part 11. -/
def quadratureSimplex61 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow97, coordinateRow52, coordinateRow121, coordinateRow125, coordinateRow55, coordinateRow56],
       ![coordinateRow122, coordinateRow98, coordinateRow99, coordinateRow60, coordinateRow144, coordinateRow113, coordinateRow143, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 8-atom cover, part 11. -/
def quadratureSimplex62 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow114, coordinateRow103, coordinateRow52, coordinateRow125, coordinateRow108, coordinateRow56],
       ![coordinateRow122, coordinateRow145, coordinateRow146, coordinateRow120, coordinateRow60, coordinateRow141, coordinateRow109, coordinateRow124], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 8-atom cover, part 11. -/
def quadratureSimplex63 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow114, coordinateRow103, coordinateRow52, coordinateRow125, coordinateRow108, coordinateRow127],
       ![coordinateRow122, coordinateRow145, coordinateRow146, coordinateRow120, coordinateRow60, coordinateRow138, coordinateRow128, coordinateRow129], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 8-atom cover, part 11. -/
def quadratureSimplex64 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow114, coordinateRow103, coordinateRow52, coordinateRow137, coordinateRow125, coordinateRow127],
       ![coordinateRow122, coordinateRow145, coordinateRow146, coordinateRow120, coordinateRow134, coordinateRow142, coordinateRow138, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 8-atom cover, part 11. -/
def quadratureSimplex65 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow114, coordinateRow103, coordinateRow52, coordinateRow125, coordinateRow55, coordinateRow56],
       ![coordinateRow122, coordinateRow145, coordinateRow146, coordinateRow119, coordinateRow60, coordinateRow141, coordinateRow143, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 8-atom cover, part 11. -/
def quadratureSimplex66 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow114, coordinateRow52, coordinateRow125, coordinateRow88, coordinateRow55, coordinateRow56],
       ![coordinateRow122, coordinateRow145, coordinateRow62, coordinateRow60, coordinateRow141, coordinateRow147, coordinateRow90, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 8-atom cover, part 11. -/
def quadratureSimplex67 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow52, coordinateRow121, coordinateRow91, coordinateRow69, coordinateRow55, coordinateRow56],
       ![coordinateRow122, coordinateRow58, coordinateRow60, coordinateRow123, coordinateRow148, coordinateRow94, coordinateRow72, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 8-atom cover, part 11. -/
def quadratureSimplex68 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow52, coordinateRow121, coordinateRow91, coordinateRow69, coordinateRow73, coordinateRow56],
       ![coordinateRow122, coordinateRow58, coordinateRow60, coordinateRow123, coordinateRow148, coordinateRow95, coordinateRow75, coordinateRow76], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 8-atom cover, part 11. -/
def quadratureSimplex69 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow52, coordinateRow121, coordinateRow91, coordinateRow88, coordinateRow55, coordinateRow56],
       ![coordinateRow122, coordinateRow58, coordinateRow60, coordinateRow123, ![(mkRat (-1300) 3), (mkRat (-2600) 3), (mkRat (-1300) 3), (mkRat (-1300) 3), 0, 0, 0, (mkRat 1300 3)], coordinateRow96, coordinateRow90, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 8-atom cover, part 11. -/
def quadratureSimplex70 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow50, coordinateRow52, coordinateRow121, coordinateRow125, coordinateRow88, coordinateRow55, coordinateRow56],
       ![coordinateRow122, coordinateRow58, coordinateRow60, coordinateRow144, coordinateRow113, coordinateRow147, coordinateRow90, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 8-atom cover, part 11. -/
def quadratureSimplex71 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow149, coordinateRow114, coordinateRow52, coordinateRow83, coordinateRow54, coordinateRow55, coordinateRow56],
       ![coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow60, coordinateRow117, coordinateRow86, coordinateRow63, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 8-atom cover, part 11. -/
def quadratureSimplex72 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow149, coordinateRow114, coordinateRow52, coordinateRow83, coordinateRow54, coordinateRow65, coordinateRow56],
       ![coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow60, coordinateRow117, coordinateRow87, coordinateRow67, coordinateRow68], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 8-atom cover, part 11. -/
def quadratureSimplex73 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow149, coordinateRow114, coordinateRow52, coordinateRow83, coordinateRow88, coordinateRow55, coordinateRow56],
       ![coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow60, coordinateRow101, coordinateRow89, coordinateRow90, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 8-atom cover, part 11. -/
def quadratureSimplex74 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow149, coordinateRow114, coordinateRow103, coordinateRow52, coordinateRow54, coordinateRow55, coordinateRow56],
       ![coordinateRow150, coordinateRow151, coordinateRow153, coordinateRow119, coordinateRow60, coordinateRow106, coordinateRow63, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 8-atom cover, part 11. -/
def quadratureSimplex75 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow149, coordinateRow114, coordinateRow103, coordinateRow52, coordinateRow54, coordinateRow65, coordinateRow56],
       ![coordinateRow150, coordinateRow151, coordinateRow153, coordinateRow119, coordinateRow60, coordinateRow107, coordinateRow67, coordinateRow68], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 8-atom cover, part 11. -/
def quadratureSimplex76 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow149, coordinateRow114, coordinateRow103, coordinateRow52, coordinateRow108, coordinateRow65, coordinateRow56],
       ![coordinateRow150, coordinateRow151, coordinateRow153, coordinateRow120, coordinateRow60, coordinateRow109, coordinateRow92, coordinateRow68], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 8-atom cover, part 11. -/
def quadratureSimplex77 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow149, coordinateRow114, coordinateRow103, coordinateRow52, coordinateRow125, coordinateRow108, coordinateRow56],
       ![coordinateRow150, coordinateRow154, coordinateRow153, coordinateRow120, coordinateRow60, coordinateRow141, coordinateRow109, coordinateRow124], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 8-atom cover, part 11. -/
def quadratureSimplex78 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow149, coordinateRow114, coordinateRow103, coordinateRow52, coordinateRow125, coordinateRow108, coordinateRow127],
       ![coordinateRow150, coordinateRow154, coordinateRow153, coordinateRow120, coordinateRow60, coordinateRow138, coordinateRow128, coordinateRow129], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 8-atom cover, part 11. -/
def quadratureSimplex79 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow149, coordinateRow114, coordinateRow103, coordinateRow52, coordinateRow137, coordinateRow125, coordinateRow127],
       ![coordinateRow150, coordinateRow154, coordinateRow153, coordinateRow120, coordinateRow134, coordinateRow142, coordinateRow138, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 8-atom cover, part 11. -/
def quadratureSimplex80 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow149, coordinateRow114, coordinateRow103, coordinateRow52, coordinateRow125, coordinateRow55, coordinateRow56],
       ![coordinateRow150, coordinateRow154, coordinateRow153, coordinateRow119, coordinateRow60, coordinateRow141, coordinateRow143, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 8-atom cover, part 11. -/
def quadratureSimplex81 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow49, coordinateRow149, coordinateRow114, coordinateRow52, coordinateRow125, coordinateRow88, coordinateRow55, coordinateRow56],
       ![coordinateRow150, coordinateRow154, coordinateRow152, coordinateRow60, coordinateRow141, coordinateRow147, coordinateRow90, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 8-atom cover, part 11. -/
def quadratureSimplex82 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow167, coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow174],
       ![coordinateRow175, coordinateRow176, coordinateRow177, coordinateRow57, coordinateRow178, ![(mkRat (-393) 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat (-993) 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 807 2)], ![(mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 1324 3), -92, -92, -92, -92], coordinateRow179], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 8-atom cover, part 11. -/
def quadratureSimplex83 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow167, coordinateRow168, coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 57 500), (mkRat 117 1000), (mkRat 193 1000), (mkRat 231 1000), (mkRat 231 1000)], coordinateRow174],
       ![coordinateRow175, coordinateRow176, coordinateRow177, coordinateRow57, coordinateRow178, coordinateRow78, ![(mkRat (-655) 3), (mkRat (-655) 3), (mkRat (-655) 3), (mkRat (-1655) 3), 115, 115, 115, 115], ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)]], 0, []⟩

end LeanGoldbach.CubeRootEightPolytopePart11
