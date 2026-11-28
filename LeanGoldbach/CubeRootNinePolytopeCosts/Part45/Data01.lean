/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootNinePolytopePart45

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 0). -/
noncomputable def coordinateRow0 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 17 300), (mkRat 11 120), (mkRat 11 120), (mkRat 19 150), (mkRat 19 150), (mkRat 19 150), (mkRat 19 150), (mkRat 131 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 1). -/
noncomputable def coordinateRow1 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 120), (mkRat 11 120), (mkRat 19 150), (mkRat 19 150), (mkRat 19 150), (mkRat 19 150), (mkRat 131 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 2). -/
noncomputable def coordinateRow2 : Fin 9 → ℚ := ![(mkRat 6 125), (mkRat 6 125), (mkRat 83 1000), (mkRat 83 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 107 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 3). -/
noncomputable def coordinateRow3 : Fin 9 → ℚ := ![(mkRat 97 2400), (mkRat 97 2400), (mkRat 69 800), (mkRat 69 800), (mkRat 317 2400), (mkRat 317 2400), (mkRat 317 2400), (mkRat 317 2400), (mkRat 131 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 4). -/
noncomputable def coordinateRow4 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 11 80), (mkRat 69 320)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 5). -/
noncomputable def coordinateRow5 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 427 3200), (mkRat 427 3200), (mkRat 69 320)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 6). -/
noncomputable def coordinateRow6 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 151 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 320)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 7). -/
noncomputable def coordinateRow7 : Fin 9 → ℚ := ![(mkRat 159 3800), (mkRat 159 3800), (mkRat 331 3800), (mkRat 331 3800), (mkRat 49 380), (mkRat 503 3800), (mkRat 503 3800), (mkRat 503 3800), (mkRat 821 3800)]
/-- Rational coefficient vector 8 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow8 : Fin 9 → ℚ := ![(mkRat (-600) 13), (mkRat 600 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow9 : Fin 9 → ℚ := ![(mkRat 786 13), (mkRat (-414) 13), (mkRat 786 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat 786 13)]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow10 : Fin 9 → ℚ := ![(mkRat 655 13), (mkRat 655 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat 655 13), (mkRat 655 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat (-345) 13)]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow11 : Fin 9 → ℚ := ![(mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13)]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow12 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow13 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-3200) 13), (mkRat 3200 13), 0, 0]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow14 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-3800) 13), (mkRat 3800 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 15). -/
noncomputable def coordinateRow15 : Fin 9 → ℚ := ![(mkRat 29 680), (mkRat 29 680), (mkRat 29 340), (mkRat 303 3400), (mkRat 87 680), (mkRat 56 425), (mkRat 56 425), (mkRat 56 425), (mkRat 369 1700)]
/-- Rational coefficient vector 16 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow16 : Fin 9 → ℚ := ![0, 0, 0, (mkRat 1600 13), (mkRat 1600 13), 0, 0, 0, (mkRat (-1600) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 17). -/
noncomputable def coordinateRow17 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 83 1000), (mkRat 179 2000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 441 2000)]
/-- Rational coefficient vector 18 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow18 : Fin 9 → ℚ := ![(mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13)]
/-- Rational coefficient vector 19 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow19 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-3400) 13), (mkRat 3400 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 20). -/
noncomputable def coordinateRow20 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 179 800)]
/-- Rational coefficient vector 21 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow21 : Fin 9 → ℚ := ![(mkRat 786 13), (mkRat (-414) 13), (mkRat 786 13), (mkRat 786 13), (mkRat 786 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13)]
/-- Rational coefficient vector 22 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow22 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1600) 13), (mkRat (-1600) 13), 0, 0, 0, (mkRat 1600 13)]
/-- Rational coefficient vector 23 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow23 : Fin 9 → ℚ := ![0, 0, (mkRat (-3400) 13), (mkRat 3400 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 24 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow24 : Fin 9 → ℚ := ![0, 0, 0, -1, -1, 0, 0, 0, 1]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 25). -/
noncomputable def coordinateRow25 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 39 200), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 26). -/
noncomputable def coordinateRow26 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 1 25), (mkRat 1 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 39 200), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 27). -/
noncomputable def coordinateRow27 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 7 200), (mkRat 9 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 39 200), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 28). -/
noncomputable def coordinateRow28 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 1 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 19 100), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 29). -/
noncomputable def coordinateRow29 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 51 440), (mkRat 51 440), (mkRat 51 440), (mkRat 51 440), (mkRat 421 2200), (mkRat 51 220)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 30). -/
noncomputable def coordinateRow30 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 71 600), (mkRat 23 120), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 31). -/
noncomputable def coordinateRow31 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 200), (mkRat 7 60), (mkRat 7 60), (mkRat 23 120), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 32). -/
noncomputable def coordinateRow32 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 183 1600), (mkRat 183 1600), (mkRat 93 800), (mkRat 93 800), (mkRat 307 1600), (mkRat 369 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 33). -/
noncomputable def coordinateRow33 : Fin 9 → ℚ := ![(mkRat 131 3400), (mkRat 131 3400), (mkRat 131 3400), (mkRat 387 3400), (mkRat 393 3400), (mkRat 393 3400), (mkRat 393 3400), (mkRat 131 680), (mkRat 393 1700)]
/-- Rational coefficient vector 34 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow34 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 35 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow35 : Fin 9 → ℚ := ![-200, 200, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 36 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow36 : Fin 9 → ℚ := ![0, -100, 100, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 37 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow37 : Fin 9 → ℚ := ![131, 131, 131, 131, 131, -69, -69, -69, -69]
/-- Rational coefficient vector 38 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow38 : Fin 9 → ℚ := ![(mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6)]
/-- Rational coefficient vector 39 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow39 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -300, 300, 0, 0]
/-- Rational coefficient vector 40 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow40 : Fin 9 → ℚ := ![0, 0, 0, 0, 600, 600, 0, 0, -600]
/-- Rational coefficient vector 41 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow41 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-3200) 3), 0, 0, 0, (mkRat 1600 3)]
/-- Rational coefficient vector 42 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow42 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1700) 3), (mkRat 1700 3), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 43). -/
noncomputable def coordinateRow43 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 29 760), (mkRat 29 760), (mkRat 87 760), (mkRat 441 3800), (mkRat 441 3800), (mkRat 441 3800), (mkRat 731 3800), (mkRat 219 950)]
/-- Rational coefficient vector 44 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow44 : Fin 9 → ℚ := ![0, 0, 0, 0, -600, 600, 0, 0, 0]
/-- Rational coefficient vector 45 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow45 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat 3800 3), 0, 0, 0, (mkRat (-1900) 3)]
/-- Rational coefficient vector 46 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow46 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1700) 3), (mkRat (-1700) 3), 0, 0, 0, (mkRat 1700 3)]
/-- Rational coefficient vector 47 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow47 : Fin 9 → ℚ := ![(mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2)]
/-- Rational coefficient vector 48 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow48 : Fin 9 → ℚ := ![0, 0, 0, 0, -300, -300, 0, 0, 300]
/-- Rational coefficient vector 49 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow49 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1600) 3), (mkRat 1600 3), 0, 0, 0]
/-- Rational coefficient vector 50 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow50 : Fin 9 → ℚ := ![131, 131, 131, -69, -69, -69, -69, -69, 131]
/-- Rational coefficient vector 51 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow51 : Fin 9 → ℚ := ![0, 0, 0, (mkRat 800 3), (mkRat 800 3), 0, 0, 0, (mkRat (-800) 3)]
/-- Rational coefficient vector 52 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow52 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1900) 3), (mkRat 1900 3), 0, 0, 0, 0]
/-- Rational coefficient vector 53 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow53 : Fin 9 → ℚ := ![0, 0, 0, 0, 2, 0, 0, 0, -1]
/-- Rational coefficient vector 54 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow54 : Fin 9 → ℚ := ![0, 0, 0, 0, -1, -1, 0, 0, 1]
/-- Rational coefficient vector 55 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow55 : Fin 9 → ℚ := ![0, 0, 0, 1, 1, 0, 0, 0, -1]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 56). -/
noncomputable def coordinateRow56 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 207 1400), (mkRat 31 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 57). -/
noncomputable def coordinateRow57 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 13 150), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 31 200), (mkRat 22 75)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 58). -/
noncomputable def coordinateRow58 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 227 1400), (mkRat 207 700)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 59). -/
noncomputable def coordinateRow59 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 79 700), (mkRat 207 1400), (mkRat 207 700)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 60). -/
noncomputable def coordinateRow60 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 19 200), (mkRat 19 200), (mkRat 31 300), (mkRat 31 300), (mkRat 31 200), (mkRat 22 75)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 61). -/
noncomputable def coordinateRow61 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 89 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 207 1400), (mkRat 207 700)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 62). -/
noncomputable def coordinateRow62 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 83 600), (mkRat 22 75)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 63). -/
noncomputable def coordinateRow63 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 11 200), (mkRat 11 200), (mkRat 1 10), (mkRat 1 10), (mkRat 1 10), (mkRat 1 10), (mkRat 29 200), (mkRat 3 10)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 64). -/
noncomputable def coordinateRow64 : Fin 9 → ℚ := ![(mkRat 83 1800), (mkRat 31 600), (mkRat 31 600), (mkRat 22 225), (mkRat 22 225), (mkRat 31 300), (mkRat 31 300), (mkRat 269 1800), (mkRat 269 900)]
/-- Rational coefficient vector 65 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow65 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20)]
/-- Rational coefficient vector 66 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow66 : Fin 9 → ℚ := ![0, 0, 0, -60, 60, 0, 0, 0, 0]
/-- Rational coefficient vector 67 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow67 : Fin 9 → ℚ := ![(mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-483) 20)]
/-- Rational coefficient vector 68 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow68 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -70, 70, 0, 0]
/-- Rational coefficient vector 69 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow69 : Fin 9 → ℚ := ![120, 120, 0, 0, -120, 0, 0, 0, 0]
/-- Rational coefficient vector 70 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow70 : Fin 9 → ℚ := ![0, -70, 70, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 71 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow71 : Fin 9 → ℚ := ![(mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat 393 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10)]
/-- Rational coefficient vector 72 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow72 : Fin 9 → ℚ := ![0, 200, 0, 0, 0, -100, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 73). -/
noncomputable def coordinateRow73 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 37 350), (mkRat 37 350), (mkRat 207 1400), (mkRat 207 700)]
/-- Rational coefficient vector 74 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow74 : Fin 9 → ℚ := ![(mkRat 393 10), (mkRat 993 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10)]
/-- Rational coefficient vector 75 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow75 : Fin 9 → ℚ := ![-180, 180, 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 76). -/
noncomputable def coordinateRow76 : Fin 9 → ℚ := ![(mkRat 29 600), (mkRat 29 600), (mkRat 11 200), (mkRat 29 300), (mkRat 29 300), (mkRat 31 300), (mkRat 31 300), (mkRat 91 600), (mkRat 89 300)]
/-- Rational coefficient vector 77 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow77 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20)]
/-- Rational coefficient vector 78 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow78 : Fin 9 → ℚ := ![(mkRat 917 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat 917 10), (mkRat 917 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 79). -/
noncomputable def coordinateRow79 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 79 1400), (mkRat 79 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 207 1400), (mkRat 207 700)]
/-- Rational coefficient vector 80 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow80 : Fin 9 → ℚ := ![0, 0, 0, 0, -120, 120, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 81). -/
noncomputable def coordinateRow81 : Fin 9 → ℚ := ![(mkRat 11 200), (mkRat 11 200), (mkRat 11 200), (mkRat 1 10), (mkRat 1 10), (mkRat 1 10), (mkRat 1 10), (mkRat 29 200), (mkRat 29 100)]
/-- Rational coefficient vector 82 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow82 : Fin 9 → ℚ := ![-140, 140, 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 83). -/
noncomputable def coordinateRow83 : Fin 9 → ℚ := ![(mkRat 117 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 107 1100), (mkRat 107 1100), (mkRat 107 1100), (mkRat 117 1100), (mkRat 331 2200), (mkRat 321 1100)]
/-- Rational coefficient vector 84 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow84 : Fin 9 → ℚ := ![(mkRat 131 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat 131 2), (mkRat 131 2), (mkRat 131 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 85). -/
noncomputable def coordinateRow85 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 11 200), (mkRat 1 10), (mkRat 1 10), (mkRat 1 10), (mkRat 1 10), (mkRat 31 200), (mkRat 3 10)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 86). -/
noncomputable def coordinateRow86 : Fin 9 → ℚ := ![(mkRat 83 1800), (mkRat 83 1800), (mkRat 83 1800), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 269 1800), (mkRat 269 900)]
/-- Rational coefficient vector 87 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow87 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-483) 20)]
/-- Rational coefficient vector 88 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow88 : Fin 9 → ℚ := ![(mkRat (-131) 2), (mkRat (-331) 2), (mkRat 69 2), (mkRat (-131) 2), (mkRat (-131) 2), (mkRat 69 2), (mkRat 69 2), (mkRat 69 2), (mkRat 69 2)]
/-- Rational coefficient vector 89 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow89 : Fin 9 → ℚ := ![140, -140, 0, 0, -140, 140, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 90). -/
noncomputable def coordinateRow90 : Fin 9 → ℚ := ![(mkRat 111 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 1300), (mkRat 131 1300), (mkRat 131 1300), (mkRat 131 1300), (mkRat 393 2600), (mkRat 393 1300)]
/-- Rational coefficient vector 91 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow91 : Fin 9 → ℚ := ![0, 0, 0, 0, -180, 180, 0, 0, 0]
/-- Rational coefficient vector 92 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow92 : Fin 9 → ℚ := ![-130, 130, 0, 0, 130, -130, 0, 0, 0]
/-- Rational coefficient vector 93 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow93 : Fin 9 → ℚ := ![0, -2, 0, 0, 0, 1, 0, 0, 0]
/-- Rational coefficient vector 94 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow94 : Fin 9 → ℚ := ![-131, -331, 69, -131, -131, 69, 69, 69, 69]
/-- Rational coefficient vector 95 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow95 : Fin 9 → ℚ := ![-1, 1, 0, 0, 1, -1, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 96). -/
noncomputable def coordinateRow96 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 93 800), (mkRat 93 800), (mkRat 93 800), (mkRat 93 800), (mkRat 121 800), (mkRat 107 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 97). -/
noncomputable def coordinateRow97 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 9 80), (mkRat 93 800), (mkRat 93 800), (mkRat 93 800), (mkRat 31 200), (mkRat 107 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 98). -/
noncomputable def coordinateRow98 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 1 25), (mkRat 1 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 31 200), (mkRat 27 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 99). -/
noncomputable def coordinateRow99 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 71 600), (mkRat 23 150), (mkRat 161 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 100). -/
noncomputable def coordinateRow100 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 1 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 31 200), (mkRat 53 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 101). -/
noncomputable def coordinateRow101 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 47 300), (mkRat 161 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 102). -/
noncomputable def coordinateRow102 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 1 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 31 200), (mkRat 27 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 103). -/
noncomputable def coordinateRow103 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 29 760), (mkRat 151 3800), (mkRat 87 760), (mkRat 87 760), (mkRat 441 3800), (mkRat 441 3800), (mkRat 293 1900), (mkRat 1021 3800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 104). -/
noncomputable def coordinateRow104 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 183 1600), (mkRat 183 1600), (mkRat 93 800), (mkRat 93 800), (mkRat 49 320), (mkRat 431 1600)]
/-- Rational coefficient vector 105 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow105 : Fin 9 → ℚ := ![-92, -92, -92, (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, -92]
/-- Rational coefficient vector 106 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow106 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-800) 3), (mkRat 800 3), 0, 0, 0, 0]
/-- Rational coefficient vector 107 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow107 : Fin 9 → ℚ := ![200, 200, 200, 0, 0, -200, 0, 0, 0]
/-- Rational coefficient vector 108 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow108 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 109 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow109 : Fin 9 → ℚ := ![262, -138, 262, -138, 262, -538, -138, -138, 262]
/-- Rational coefficient vector 110 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow110 : Fin 9 → ℚ := ![(mkRat (-2489) 6), (mkRat (-2489) 6), (mkRat 437 2), (mkRat 437 2), (mkRat (-2489) 6), (mkRat 5111 6), (mkRat 437 2), (mkRat 437 2), (mkRat (-2489) 6)]
/-- Rational coefficient vector 111 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow111 : Fin 9 → ℚ := ![(mkRat 1048 3), (mkRat 1048 3), -184, -184, -184, -184, -184, -184, (mkRat 1048 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 112). -/
noncomputable def coordinateRow112 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 163 600)]
/-- Rational coefficient vector 113 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow113 : Fin 9 → ℚ := ![0, -400, 400, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 114 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow114 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 115). -/
noncomputable def coordinateRow115 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 183 1600), (mkRat 183 1600), (mkRat 93 800), (mkRat 93 800), (mkRat 31 200), (mkRat 107 400)]
/-- Rational coefficient vector 116 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow116 : Fin 9 → ℚ := ![93, -207, -207, 93, 93, -207, -207, 93, 93]
/-- Rational coefficient vector 117 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow117 : Fin 9 → ℚ := ![(mkRat (-1048) 3), 184, (mkRat (-1048) 3), 184, (mkRat (-1048) 3), (mkRat 2152 3), 184, 184, (mkRat (-1048) 3)]
/-- Rational coefficient vector 118 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow118 : Fin 9 → ℚ := ![0, (mkRat (-1900) 3), (mkRat 1900 3), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 119). -/
noncomputable def coordinateRow119 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 1 24), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 161 600)]
/-- Rational coefficient vector 120 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow120 : Fin 9 → ℚ := ![131, 131, -69, 131, -69, -69, -69, 131, -69]
/-- Rational coefficient vector 121 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow121 : Fin 9 → ℚ := ![(mkRat 207 2), (mkRat 207 2), (mkRat 807 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 207 2)]
/-- Rational coefficient vector 122 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow122 : Fin 9 → ℚ := ![0, -300, 300, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 123 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow123 : Fin 9 → ℚ := ![69, 269, 69, -131, 69, -131, 69, -131, 69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 124). -/
noncomputable def coordinateRow124 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 51 440), (mkRat 51 440), (mkRat 51 440), (mkRat 51 440), (mkRat 169 1100), (mkRat 593 2200)]
/-- Rational coefficient vector 125 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow125 : Fin 9 → ℚ := ![(mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, -92, -92]
/-- Rational coefficient vector 126 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow126 : Fin 9 → ℚ := ![(mkRat (-1100) 3), (mkRat (-1100) 3), (mkRat (-1100) 3), 0, 0, (mkRat 1100 3), 0, 0, 0]
/-- Rational coefficient vector 127 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow127 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 128 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow128 : Fin 9 → ℚ := ![-131, 69, -131, 69, -131, 269, 69, 69, -131]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow129 : Fin 9 → ℚ := ![131, 131, -69, -69, 131, -269, -69, -69, 131]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 130). -/
noncomputable def coordinateRow130 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 7 200), (mkRat 2 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 4 25), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 131). -/
noncomputable def coordinateRow131 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 9 200), (mkRat 2 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 3 20), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 132). -/
noncomputable def coordinateRow132 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 2 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 3 20), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 133). -/
noncomputable def coordinateRow133 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 3 40), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 31 200), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 134). -/
noncomputable def coordinateRow134 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 71 600), (mkRat 23 150), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 135). -/
noncomputable def coordinateRow135 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 1100), (mkRat 51 440), (mkRat 51 440), (mkRat 51 440), (mkRat 51 440), (mkRat 169 1100), (mkRat 51 220)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 136). -/
noncomputable def coordinateRow136 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 7 60), (mkRat 7 60), (mkRat 23 150), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 137). -/
noncomputable def coordinateRow137 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 183 1600), (mkRat 183 1600), (mkRat 93 800), (mkRat 93 800), (mkRat 49 320), (mkRat 369 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 138). -/
noncomputable def coordinateRow138 : Fin 9 → ℚ := ![(mkRat 131 3400), (mkRat 131 3400), (mkRat 131 1700), (mkRat 387 3400), (mkRat 393 3400), (mkRat 393 3400), (mkRat 393 3400), (mkRat 131 850), (mkRat 393 1700)]
/-- Rational coefficient vector 139 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow139 : Fin 9 → ℚ := ![(mkRat (-69) 2), (mkRat (-69) 2), (mkRat 131 2), (mkRat 131 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat 131 2), (mkRat (-69) 2)]
/-- Rational coefficient vector 140 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow140 : Fin 9 → ℚ := ![-100, 100, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 141 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow141 : Fin 9 → ℚ := ![131, -69, 131, 131, 131, -69, -69, -69, -69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 142). -/
noncomputable def coordinateRow142 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 29 760), (mkRat 29 380), (mkRat 87 760), (mkRat 441 3800), (mkRat 441 3800), (mkRat 441 3800), (mkRat 293 1900), (mkRat 219 950)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 143). -/
noncomputable def coordinateRow143 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 289 1600), (mkRat 69 320)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 144). -/
noncomputable def coordinateRow144 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 83 2000), (mkRat 179 2000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 69 400), (mkRat 441 2000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 145). -/
noncomputable def coordinateRow145 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 11 80), (mkRat 69 400), (mkRat 69 320)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 146). -/
noncomputable def coordinateRow146 : Fin 9 → ℚ := ![(mkRat 6 125), (mkRat 6 125), (mkRat 6 125), (mkRat 83 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 83 500), (mkRat 107 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 147). -/
noncomputable def coordinateRow147 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 11 120), (mkRat 19 150), (mkRat 19 150), (mkRat 19 150), (mkRat 69 400), (mkRat 131 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 148). -/
noncomputable def coordinateRow148 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 41 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 69 320)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 149). -/
noncomputable def coordinateRow149 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 6 125), (mkRat 179 2000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 69 400), (mkRat 107 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 150). -/
noncomputable def coordinateRow150 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 9 200), (mkRat 9 200), (mkRat 9 100), (mkRat 13 100), (mkRat 13 100), (mkRat 13 100), (mkRat 7 40), (mkRat 43 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 151). -/
noncomputable def coordinateRow151 : Fin 9 → ℚ := ![(mkRat 9 220), (mkRat 193 4400), (mkRat 193 4400), (mkRat 193 2200), (mkRat 283 2200), (mkRat 579 4400), (mkRat 579 4400), (mkRat 193 1100), (mkRat 119 550)]
/-- Rational coefficient vector 152 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow152 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 153 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow153 : Fin 9 → ℚ := ![(mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13)]
/-- Rational coefficient vector 154 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow154 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0]
/-- Rational coefficient vector 155 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow155 : Fin 9 → ℚ := ![(mkRat 1200 13), 0, 0, (mkRat 1200 13), (mkRat (-1200) 13), 0, 0, 0, 0]
/-- Rational coefficient vector 156 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow156 : Fin 9 → ℚ := ![(mkRat (-1600) 13), 0, (mkRat 1600 13), (mkRat (-1600) 13), 0, (mkRat (-1600) 13), 0, 0, (mkRat 1600 13)]
/-- Rational coefficient vector 157 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow157 : Fin 9 → ℚ := ![-200, 200, 0, 0, 200, -200, 0, 0, 0]
/-- Rational coefficient vector 158 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow158 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-4400) 13), (mkRat 4400 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 159). -/
noncomputable def coordinateRow159 : Fin 9 → ℚ := ![(mkRat 159 3800), (mkRat 159 3800), (mkRat 43 950), (mkRat 331 3800), (mkRat 49 380), (mkRat 503 3800), (mkRat 503 3800), (mkRat 331 1900), (mkRat 821 3800)]
/-- Rational coefficient vector 160 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow160 : Fin 9 → ℚ := ![0, 0, 0, (mkRat 2000 13), (mkRat 2000 13), 0, 0, 0, (mkRat (-2000) 13)]
/-- Rational coefficient vector 161 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow161 : Fin 9 → ℚ := ![(mkRat 3800 13), (mkRat (-3800) 13), 0, 0, (mkRat (-3800) 13), (mkRat 3800 13), 0, 0, 0]
/-- Rational coefficient vector 162 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow162 : Fin 9 → ℚ := ![(mkRat (-4400) 13), (mkRat 4400 13), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 163). -/
noncomputable def coordinateRow163 : Fin 9 → ℚ := ![(mkRat 9 220), (mkRat 103 2200), (mkRat 103 2200), (mkRat 193 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 193 1100), (mkRat 119 550)]
/-- Rational coefficient vector 164 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow164 : Fin 9 → ℚ := ![0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 165 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow165 : Fin 9 → ℚ := ![0, 0, 0, 200, 200, 0, 0, 0, -200]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 166). -/
noncomputable def coordinateRow166 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 179 4000), (mkRat 179 4000), (mkRat 69 800), (mkRat 511 4000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 703 4000), (mkRat 869 4000)]
/-- Rational coefficient vector 167 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow167 : Fin 9 → ℚ := ![(mkRat (-2200) 13), (mkRat 2200 13), 0, 0, (mkRat 2200 13), (mkRat (-2200) 13), 0, 0, 0]
/-- Rational coefficient vector 168 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow168 : Fin 9 → ℚ := ![0, 0, 0, (mkRat 4400 13), 0, (mkRat 4400 13), 0, 0, (mkRat (-4400) 13)]
/-- Rational coefficient vector 169 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow169 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-4000) 13), (mkRat (-4000) 13), 0, 0, 0, (mkRat 4000 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 170). -/
noncomputable def coordinateRow170 : Fin 9 → ℚ := ![(mkRat 29 680), (mkRat 29 680), (mkRat 79 1700), (mkRat 29 340), (mkRat 87 680), (mkRat 56 425), (mkRat 56 425), (mkRat 593 3400), (mkRat 369 1700)]
/-- Rational coefficient vector 171 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow171 : Fin 9 → ℚ := ![(mkRat (-1600) 13), 0, (mkRat 1600 13), 0, (mkRat 1600 13), (mkRat (-1600) 13), 0, 0, 0]
/-- Rational coefficient vector 172 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow172 : Fin 9 → ℚ := ![0, 0, 0, (mkRat 3800 13), 0, (mkRat 3800 13), 0, 0, (mkRat (-3800) 13)]
/-- Rational coefficient vector 173 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow173 : Fin 9 → ℚ := ![(mkRat (-4000) 13), (mkRat 4000 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 174 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow174 : Fin 9 → ℚ := ![(mkRat (-4400) 13), (mkRat 4400 13), 0, (mkRat 4400 13), (mkRat 4400 13), 0, 0, 0, (mkRat (-4400) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 175). -/
noncomputable def coordinateRow175 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 151 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 69 320)]
/-- Rational coefficient vector 176 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow176 : Fin 9 → ℚ := ![0, 0, (mkRat 1200 13), 0, (mkRat (-1200) 13), (mkRat (-1200) 13), 0, 0, (mkRat 1200 13)]
/-- Rational coefficient vector 177 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow177 : Fin 9 → ℚ := ![(mkRat 1600 13), 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, (mkRat 1600 13), 0, 0, (mkRat (-1600) 13)]
/-- Rational coefficient vector 178 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow178 : Fin 9 → ℚ := ![0, (mkRat (-2000) 13), (mkRat 2000 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 179 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow179 : Fin 9 → ℚ := ![(mkRat (-2000) 13), 0, (mkRat 2000 13), 0, (mkRat 2000 13), (mkRat (-2000) 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 180). -/
noncomputable def coordinateRow180 : Fin 9 → ℚ := ![(mkRat 29 680), (mkRat 29 680), (mkRat 29 680), (mkRat 303 3400), (mkRat 87 680), (mkRat 56 425), (mkRat 56 425), (mkRat 593 3400), (mkRat 369 1700)]
/-- Rational coefficient vector 181 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow181 : Fin 9 → ℚ := ![0, (mkRat (-3800) 13), (mkRat 3800 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 182 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow182 : Fin 9 → ℚ := ![(mkRat 3400 13), 0, (mkRat (-3400) 13), 0, (mkRat (-3400) 13), (mkRat 3400 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 183). -/
noncomputable def coordinateRow183 : Fin 9 → ℚ := ![(mkRat 131 3000), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 1500), (mkRat 19 150), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 750), (mkRat 131 600)]
/-- Rational coefficient vector 184 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow184 : Fin 9 → ℚ := ![0, 0, (mkRat 1200 13), (mkRat 1200 13), 0, (mkRat (-1200) 13), 0, 0, 0]
/-- Rational coefficient vector 185 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow185 : Fin 9 → ℚ := ![(mkRat 3000 13), (mkRat (-3000) 13), 0, (mkRat (-3000) 13), (mkRat (-3000) 13), 0, 0, 0, (mkRat 3000 13)]
/-- Rational coefficient vector 186 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow186 : Fin 9 → ℚ := ![(mkRat 3000 13), 0, (mkRat (-3000) 13), 0, (mkRat (-3000) 13), (mkRat 3000 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 187). -/
noncomputable def coordinateRow187 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 93 700), (mkRat 93 700), (mkRat 93 700), (mkRat 47 280), (mkRat 297 1400)]
/-- Rational coefficient vector 188 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow188 : Fin 9 → ℚ := ![(mkRat 655 13), (mkRat 655 13), (mkRat 655 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat 655 13)]
/-- Rational coefficient vector 189 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow189 : Fin 9 → ℚ := ![(mkRat 1600 13), 0, 0, (mkRat 1600 13), (mkRat (-1600) 13), 0, 0, 0, 0]
/-- Rational coefficient vector 190 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow190 : Fin 9 → ℚ := ![0, 0, (mkRat (-1400) 13), 0, (mkRat 1400 13), (mkRat 1400 13), 0, 0, (mkRat (-1400) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 191). -/
noncomputable def coordinateRow191 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 207 1600), (mkRat 427 3200), (mkRat 427 3200), (mkRat 69 400), (mkRat 69 320)]
/-- Rational coefficient vector 192 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow192 : Fin 9 → ℚ := ![(mkRat 655 13), (mkRat 655 13), (mkRat 655 13), (mkRat 655 13), (mkRat 655 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat (-345) 13)]
/-- Rational coefficient vector 193 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow193 : Fin 9 → ℚ := ![0, 0, (mkRat (-3200) 13), (mkRat (-3200) 13), 0, (mkRat 3200 13), 0, 0, 0]
/-- Rational coefficient vector 194 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow194 : Fin 9 → ℚ := ![0, 0, (mkRat 3800 13), (mkRat 7600 13), 0, 0, 0, 0, (mkRat (-3800) 13)]
/-- Rational coefficient vector 195 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow195 : Fin 9 → ℚ := ![0, (mkRat (-3400) 13), 0, (mkRat (-6800) 13), 0, 0, 0, 0, (mkRat 3400 13)]
/-- Rational coefficient vector 196 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow196 : Fin 9 → ℚ := ![(mkRat 3000 13), 0, 0, (mkRat 3000 13), (mkRat (-3000) 13), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 197). -/
noncomputable def coordinateRow197 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 47 560), (mkRat 359 2800), (mkRat 93 700), (mkRat 93 700), (mkRat 69 400), (mkRat 607 2800)]
/-- Rational coefficient vector 198 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow198 : Fin 9 → ℚ := ![0, 0, 0, (mkRat 3200 13), 0, (mkRat 3200 13), 0, 0, (mkRat (-3200) 13)]
/-- Rational coefficient vector 199 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow199 : Fin 9 → ℚ := ![0, 0, (mkRat (-2800) 13), (mkRat (-5600) 13), 0, 0, 0, 0, (mkRat 2800 13)]
/-- Rational coefficient vector 200 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow200 : Fin 9 → ℚ := ![0, (mkRat (-3400) 13), (mkRat 3400 13), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 201). -/
noncomputable def coordinateRow201 : Fin 9 → ℚ := ![(mkRat 59 1500), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 1500), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 750), (mkRat 131 600)]
/-- Rational coefficient vector 202 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow202 : Fin 9 → ℚ := ![(mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13)]
/-- Rational coefficient vector 203 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow203 : Fin 9 → ℚ := ![(mkRat (-3000) 13), 0, 0, (mkRat (-3000) 13), (mkRat 3000 13), 0, 0, 0, 0]
/-- Rational coefficient vector 204 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow204 : Fin 9 → ℚ := ![0, (mkRat 2200 13), 0, (mkRat 2200 13), 0, (mkRat (-2200) 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 205). -/
noncomputable def coordinateRow205 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 13 100), (mkRat 13 100), (mkRat 13 100), (mkRat 7 40), (mkRat 11 50)]
/-- Rational coefficient vector 206 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow206 : Fin 9 → ℚ := ![(mkRat (-3000) 13), 0, 0, 0, (mkRat 3000 13), (mkRat 3000 13), 0, 0, (mkRat (-3000) 13)]
/-- Rational coefficient vector 207 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow207 : Fin 9 → ℚ := ![0, 0, 0, -200, 0, -200, 0, 0, 200]
/-- Rational coefficient vector 208 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow208 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-4000) 13), (mkRat 4000 13), 0, 0, 0]
/-- Rational coefficient vector 209 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow209 : Fin 9 → ℚ := ![0, 0, (mkRat 1600 13), (mkRat 1600 13), 0, (mkRat (-1600) 13), 0, 0, 0]
/-- Rational coefficient vector 210 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow210 : Fin 9 → ℚ := ![0, (mkRat 4000 13), 0, (mkRat 4000 13), (mkRat (-4000) 13), 0, 0, 0, 0]
/-- Rational coefficient vector 211 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow211 : Fin 9 → ℚ := ![0, (mkRat (-3800) 13), 0, (mkRat (-3800) 13), 0, (mkRat 3800 13), 0, 0, 0]
/-- Rational coefficient vector 212 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow212 : Fin 9 → ℚ := ![0, (mkRat 4400 13), 0, (mkRat 8800 13), 0, 0, 0, 0, (mkRat (-4400) 13)]
/-- Rational coefficient vector 213 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow213 : Fin 9 → ℚ := ![0, (mkRat (-3400) 13), 0, (mkRat (-3400) 13), 0, (mkRat 3400 13), 0, 0, 0]
/-- Rational coefficient vector 214 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow214 : Fin 9 → ℚ := ![0, 0, (mkRat 1600 13), 0, (mkRat (-1600) 13), (mkRat (-1600) 13), 0, 0, (mkRat 1600 13)]
/-- Rational coefficient vector 215 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow215 : Fin 9 → ℚ := ![0, 200, 0, 200, 0, -200, 0, 0, 0]
/-- Rational coefficient vector 216 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow216 : Fin 9 → ℚ := ![0, (mkRat 4400 13), 0, (mkRat 4400 13), (mkRat (-4400) 13), 0, 0, 0, 0]
/-- Rational coefficient vector 217 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow217 : Fin 9 → ℚ := ![0, 0, (mkRat (-2800) 13), (mkRat (-2800) 13), 0, (mkRat 2800 13), 0, 0, 0]
/-- Rational coefficient vector 218 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow218 : Fin 9 → ℚ := ![0, 0, 0, (mkRat 1400 13), (mkRat 1400 13), 0, 0, 0, (mkRat (-1400) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 219). -/
noncomputable def coordinateRow219 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 179 800)]
/-- Rational coefficient vector 220 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow220 : Fin 9 → ℚ := ![(mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat 1310 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13)]
/-- Rational coefficient vector 221 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow221 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1600) 13), 0, (mkRat (-1600) 13), 0, 0, (mkRat 1600 13)]
/-- Rational coefficient vector 222 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow222 : Fin 9 → ℚ := ![(mkRat 1600 13), 0, 0, 0, (mkRat (-1600) 13), (mkRat (-1600) 13), 0, 0, (mkRat 1600 13)]
/-- Rational coefficient vector 223 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow223 : Fin 9 → ℚ := ![-200, 0, 0, -200, 200, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 224). -/
noncomputable def coordinateRow224 : Fin 9 → ℚ := ![(mkRat 29 680), (mkRat 29 680), (mkRat 29 680), (mkRat 29 340), (mkRat 56 425), (mkRat 56 425), (mkRat 56 425), (mkRat 593 3400), (mkRat 369 1700)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 225). -/
noncomputable def coordinateRow225 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 179 4000), (mkRat 69 800), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 703 4000), (mkRat 869 4000)]
/-- Rational coefficient vector 226 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow226 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 227 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow227 : Fin 9 → ℚ := ![0, 0, (mkRat (-3400) 13), (mkRat (-3400) 13), 0, (mkRat 3400 13), 0, 0, 0]
/-- Rational coefficient vector 228 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow228 : Fin 9 → ℚ := ![(mkRat (-3000) 13), (mkRat 3000 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 229 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow229 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-3400) 13), (mkRat (-3400) 13), 0, 0, 0, (mkRat 3400 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 230). -/
noncomputable def coordinateRow230 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 11 240), (mkRat 19 225), (mkRat 469 3600), (mkRat 469 3600), (mkRat 469 3600), (mkRat 317 1800), (mkRat 131 600)]
/-- Rational coefficient vector 231 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow231 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-3600) 13), 0, (mkRat (-3600) 13), 0, 0, (mkRat 3600 13)]
/-- Rational coefficient vector 232 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow232 : Fin 9 → ℚ := ![0, (mkRat (-3600) 13), (mkRat 3600 13), 0, (mkRat 3600 13), (mkRat (-3600) 13), 0, 0, 0]
/-- Rational coefficient vector 233 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow233 : Fin 9 → ℚ := ![0, (mkRat (-3400) 13), 0, (mkRat (-3400) 13), (mkRat 3400 13), 0, 0, 0, 0]
/-- Rational coefficient vector 234 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow234 : Fin 9 → ℚ := ![0, (mkRat 3200 13), (mkRat (-3200) 13), 0, (mkRat (-3200) 13), (mkRat 3200 13), 0, 0, 0]
/-- Rational coefficient vector 235 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow235 : Fin 9 → ℚ := ![0, (mkRat 2800 13), (mkRat (-2800) 13), 0, (mkRat (-2800) 13), (mkRat 2800 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 236). -/
noncomputable def coordinateRow236 : Fin 9 → ℚ := ![(mkRat 131 3000), (mkRat 131 3000), (mkRat 131 3000), (mkRat 83 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 750), (mkRat 131 600)]
/-- Rational coefficient vector 237 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow237 : Fin 9 → ℚ := ![(mkRat (-3400) 13), 0, 0, 0, (mkRat 3400 13), (mkRat 3400 13), 0, 0, (mkRat (-3400) 13)]
/-- Rational coefficient vector 238 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow238 : Fin 9 → ℚ := ![0, (mkRat (-4000) 13), 0, (mkRat (-4000) 13), (mkRat 4000 13), 0, 0, 0, 0]
/-- Rational coefficient vector 239 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow239 : Fin 9 → ℚ := ![0, (mkRat (-3600) 13), 0, (mkRat (-3600) 13), (mkRat 3600 13), 0, 0, 0, 0]
/-- Rational coefficient vector 240 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow240 : Fin 9 → ℚ := ![1, 0, -1, 1, 0, 1, 0, 0, -1]
/-- Rational coefficient vector 241 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow241 : Fin 9 → ℚ := ![0, 0, -1, 0, 1, 1, 0, 0, -1]
/-- Rational coefficient vector 242 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow242 : Fin 9 → ℚ := ![0, 0, 0, -1, 0, -1, 0, 0, 1]
/-- Rational coefficient vector 243 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow243 : Fin 9 → ℚ := ![-1, 1, 0, 1, 1, 0, 0, 0, -1]
/-- Rational coefficient vector 244 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow244 : Fin 9 → ℚ := ![0, 0, -1, -1, 0, 1, 0, 0, 0]
/-- Rational coefficient vector 245 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow245 : Fin 9 → ℚ := ![0, -1, 1, -1, 0, -1, 0, 0, 1]
/-- Rational coefficient vector 246 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow246 : Fin 9 → ℚ := ![0, 0, -1, -2, 0, 0, 0, 0, 1]
/-- Rational coefficient vector 247 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow247 : Fin 9 → ℚ := ![0, -1, 0, -2, 0, 0, 0, 0, 1]
/-- Rational coefficient vector 248 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow248 : Fin 9 → ℚ := ![0, -1, 0, 0, 1, 1, 0, 0, -1]
/-- Rational coefficient vector 249 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow249 : Fin 9 → ℚ := ![0, -1, 0, -1, 0, 1, 0, 0, 0]
/-- Rational coefficient vector 250 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow250 : Fin 9 → ℚ := ![1, 0, 0, 0, -1, -1, 0, 0, 1]
/-- Rational coefficient vector 251 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow251 : Fin 9 → ℚ := ![0, 1, -1, 0, -1, 1, 0, 0, 0]
/-- Rational coefficient vector 252 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow252 : Fin 9 → ℚ := ![0, 1, -1, -1, -1, 0, 0, 0, 1]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 253). -/
noncomputable def coordinateRow253 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 51 440), (mkRat 51 440), (mkRat 51 440), (mkRat 169 1100), (mkRat 169 1100), (mkRat 51 220)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 254). -/
noncomputable def coordinateRow254 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 1 25), (mkRat 1 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 31 200), (mkRat 31 200), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 255). -/
noncomputable def coordinateRow255 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 200), (mkRat 71 600), (mkRat 23 150), (mkRat 23 150), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 256). -/
noncomputable def coordinateRow256 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 47 300), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 257). -/
noncomputable def coordinateRow257 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 89 2200), (mkRat 51 440), (mkRat 51 440), (mkRat 51 440), (mkRat 169 1100), (mkRat 169 1100), (mkRat 63 275)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 258). -/
noncomputable def coordinateRow258 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 7 60), (mkRat 7 60), (mkRat 23 150), (mkRat 23 150), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 259). -/
noncomputable def coordinateRow259 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 159 1400), (mkRat 81 700), (mkRat 81 700), (mkRat 107 700), (mkRat 107 700), (mkRat 81 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 260). -/
noncomputable def coordinateRow260 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 1 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 61 400), (mkRat 61 400), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 261). -/
noncomputable def coordinateRow261 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 31 200), (mkRat 31 200), (mkRat 23 100)]
/-- Rational coefficient vector 262 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow262 : Fin 9 → ℚ := ![0, 0, 0, 0, -300, 300, 0, 0, 0]
/-- Rational coefficient vector 263 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow263 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, -300, 300, 0]
/-- Rational coefficient vector 264 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow264 : Fin 9 → ℚ := ![0, (mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 265 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow265 : Fin 9 → ℚ := ![0, 300, -300, 0, 600, 0, 0, 0, -300]
/-- Rational coefficient vector 266 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow266 : Fin 9 → ℚ := ![131, 331, -69, 331, -69, -69, -69, -69, -69]
/-- Rational coefficient vector 267 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow267 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 993 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 268). -/
noncomputable def coordinateRow268 : Fin 9 → ℚ := ![(mkRat 131 3400), (mkRat 131 3400), (mkRat 131 3400), (mkRat 387 3400), (mkRat 393 3400), (mkRat 393 3400), (mkRat 131 850), (mkRat 131 850), (mkRat 393 1700)]
/-- Rational coefficient vector 269 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow269 : Fin 9 → ℚ := ![393, 393, -207, 393, -207, -207, 393, -207, -207]
/-- Rational coefficient vector 270 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow270 : Fin 9 → ℚ := ![(mkRat (-2227) 6), (mkRat (-5627) 6), (mkRat 391 2), (mkRat (-5627) 6), (mkRat 391 2), (mkRat 391 2), (mkRat 391 2), (mkRat 391 2), (mkRat 391 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 271). -/
noncomputable def coordinateRow271 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 93 800), (mkRat 93 800), (mkRat 93 800), (mkRat 49 320), (mkRat 49 320), (mkRat 183 800)]
/-- Rational coefficient vector 272 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow272 : Fin 9 → ℚ := ![0, 0, 0, -600, 600, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 273). -/
noncomputable def coordinateRow273 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 29 760), (mkRat 29 760), (mkRat 87 760), (mkRat 441 3800), (mkRat 441 3800), (mkRat 293 1900), (mkRat 293 1900), (mkRat 219 950)]
/-- Rational coefficient vector 274 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow274 : Fin 9 → ℚ := ![(mkRat 2227 6), (mkRat 2227 6), (mkRat 2227 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 275). -/
noncomputable def coordinateRow275 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 1 24), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 23 100)]
/-- Rational coefficient vector 276 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow276 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat 2200 3), 0, 0, 0, (mkRat (-1100) 3)]
/-- Rational coefficient vector 277 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow277 : Fin 9 → ℚ := ![0, -300, 300, 0, -600, 0, 0, 0, 300]
/-- Rational coefficient vector 278 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow278 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0, 0]
/-- Rational coefficient vector 279 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow279 : Fin 9 → ℚ := ![(mkRat 917 3), (mkRat 2317 3), -161, (mkRat 917 3), (mkRat 917 3), -161, -161, -161, -161]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 280). -/
noncomputable def coordinateRow280 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 1 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 31 200), (mkRat 31 200), (mkRat 23 100)]
/-- Rational coefficient vector 281 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow281 : Fin 9 → ℚ := ![-262, -662, 138, -262, -262, 138, 138, 138, 138]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 282). -/
noncomputable def coordinateRow282 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 93 800), (mkRat 93 800), (mkRat 93 800), (mkRat 121 800), (mkRat 31 200), (mkRat 183 800)]
/-- Rational coefficient vector 283 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow283 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 284 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow284 : Fin 9 → ℚ := ![(mkRat (-524) 3), 92, 92, 92, 92, 92, (mkRat (-1324) 3), 92, 92]
/-- Rational coefficient vector 285 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow285 : Fin 9 → ℚ := ![262, 262, -138, 262, -138, -138, 262, -138, -138]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 286). -/
noncomputable def coordinateRow286 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 1 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 3 20), (mkRat 31 200), (mkRat 23 100)]
/-- Rational coefficient vector 287 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow287 : Fin 9 → ℚ := ![-131, 69, 69, 69, -331, 69, -331, 69, 269]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 288). -/
noncomputable def coordinateRow288 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 159 1400), (mkRat 159 1400), (mkRat 33 280), (mkRat 107 700), (mkRat 107 700), (mkRat 81 350)]
/-- Rational coefficient vector 289 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow289 : Fin 9 → ℚ := ![0, 0, 0, 0, 300, 300, 0, 0, -300]
/-- Rational coefficient vector 290 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow290 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1400) 3), 0, 0, 0, (mkRat 700 3)]
/-- Rational coefficient vector 291 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow291 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 292 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow292 : Fin 9 → ℚ := ![-131, 69, 69, 69, 69, 69, -331, 69, 69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 45 (vector 293). -/
noncomputable def coordinateRow293 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 7 30)]
/-- Rational coefficient vector 294 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow294 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-700) 3), (mkRat 700 3), 0, 0, 0]
/-- Rational coefficient vector 295 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow295 : Fin 9 → ℚ := ![0, -1, 1, 0, -2, 0, 0, 0, 1]
/-- Rational coefficient vector 296 for linear forms on the atom exponents in the 9-atom cover, part 45. -/
noncomputable def coordinateRow296 : Fin 9 → ℚ := ![0, 0, 0, 0, -2, 0, 0, 0, 1]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex0 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 179 2000), (mkRat 179 2000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 107 500)], coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, ![0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0, 0, 0], ![0, 0, (mkRat 2000 13), 0, (mkRat 2000 13), 0, 0, 0, (mkRat (-2000) 13)], coordinateRow14], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex1 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow15],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow16, ![0, 0, (mkRat 3800 13), 0, 0, (mkRat 3800 13), 0, 0, (mkRat (-3800) 13)], ![0, 0, (mkRat (-3400) 13), 0, (mkRat (-3400) 13), 0, 0, 0, (mkRat 3400 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex2 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow17, coordinateRow15],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow18, coordinateRow12, coordinateRow13, coordinateRow16, ![0, 0, (mkRat (-2000) 13), 0, 0, (mkRat (-2000) 13), 0, 0, (mkRat 2000 13)], coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex3 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow20, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow17, coordinateRow15],
       ![coordinateRow8, coordinateRow21, coordinateRow10, coordinateRow22, coordinateRow18, coordinateRow12, coordinateRow13, ![0, 0, (mkRat (-2000) 13), (mkRat 2000 13), (mkRat 2000 13), (mkRat (-2000) 13), 0, 0, 0], coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex4 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow20, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow7, coordinateRow15],
       ![coordinateRow8, coordinateRow21, coordinateRow10, coordinateRow22, ![(mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat 3972 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13)], coordinateRow12, coordinateRow13, ![0, 0, (mkRat 3800 13), (mkRat (-3800) 13), (mkRat (-3800) 13), (mkRat 3800 13), 0, 0, 0], coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex5 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow20, coordinateRow4, coordinateRow5, ![(mkRat 131 3000), (mkRat 131 3000), (mkRat 131 1500), (mkRat 131 1500), (mkRat 19 150), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 600)], coordinateRow7, coordinateRow15],
       ![coordinateRow8, coordinateRow21, coordinateRow10, ![(mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13)], coordinateRow12, coordinateRow13, ![(mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat (-1965) 13), (mkRat (-4965) 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13)], ![(mkRat (-1311) 13), (mkRat (-1311) 13), (mkRat 2489 13), (mkRat (-1311) 13), (mkRat 2489 13), (mkRat 2489 13), (mkRat (-1311) 13), (mkRat (-1311) 13), (mkRat (-1311) 13)], coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex6 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow25, coordinateRow26, coordinateRow27, coordinateRow28, coordinateRow29, coordinateRow30, coordinateRow31, coordinateRow32, coordinateRow33],
       ![coordinateRow34, coordinateRow35, coordinateRow36, coordinateRow37, coordinateRow38, coordinateRow39, coordinateRow40, coordinateRow41, coordinateRow42], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex7 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow25, coordinateRow26, coordinateRow27, coordinateRow28, coordinateRow29, coordinateRow30, coordinateRow31, coordinateRow43, coordinateRow33],
       ![coordinateRow34, coordinateRow35, coordinateRow36, coordinateRow37, coordinateRow38, coordinateRow39, coordinateRow44, coordinateRow45, coordinateRow46], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex8 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow25, coordinateRow26, coordinateRow27, coordinateRow28, coordinateRow29, coordinateRow30, ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 120), (mkRat 7 30)], coordinateRow32, coordinateRow33],
       ![coordinateRow34, coordinateRow35, coordinateRow36, coordinateRow37, coordinateRow47, coordinateRow39, coordinateRow48, coordinateRow49, coordinateRow42], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex9 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow25, coordinateRow26, coordinateRow27, coordinateRow28, coordinateRow29, ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 93 800), (mkRat 93 800), (mkRat 93 800), (mkRat 93 800), (mkRat 19 100), (mkRat 183 800)], coordinateRow30, coordinateRow31, coordinateRow43],
       ![coordinateRow34, coordinateRow35, coordinateRow36, coordinateRow50, coordinateRow38, coordinateRow51, coordinateRow39, coordinateRow44, coordinateRow52], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex10 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64],
       ![coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow71, coordinateRow72, ![-180, -180, 0, 0, 0, 180, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex11 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow64, coordinateRow73],
       ![coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow74, coordinateRow75, ![0, -280, 0, 0, 0, 140, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex12 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow76, coordinateRow64, coordinateRow73],
       ![coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow77, ![(mkRat (-393) 4), (mkRat (-993) 4), (mkRat 207 4), (mkRat (-393) 4), (mkRat (-393) 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4)], coordinateRow75, coordinateRow78], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex13 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow79],
       ![coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow80, coordinateRow70, coordinateRow71, ![-200, 0, 0, 0, 0, 100, 0, 0, 0], ![140, 140, 0, 0, 0, -140, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex14 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow81, coordinateRow79],
       ![coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow80, coordinateRow70, ![(mkRat (-807) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat 393 10), (mkRat 993 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10)], ![200, 0, 0, 0, 0, -100, 0, 0, 0], coordinateRow82], 0, []⟩

end LeanGoldbach.CubeRootNinePolytopePart45
