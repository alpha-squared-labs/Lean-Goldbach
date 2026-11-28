/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootNinePolytopePart23

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 0). -/
noncomputable def coordinateRow0 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 7 200), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 200), (mkRat 93 400), (mkRat 93 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 1). -/
noncomputable def coordinateRow1 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 200), (mkRat 183 800), (mkRat 183 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 2). -/
noncomputable def coordinateRow2 : Fin 9 → ℚ := ![(mkRat 151 3800), (mkRat 151 3800), (mkRat 29 380), (mkRat 29 380), (mkRat 29 380), (mkRat 29 380), (mkRat 293 1900), (mkRat 219 950), (mkRat 219 950)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 3). -/
noncomputable def coordinateRow3 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 1 24), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 150), (mkRat 23 100), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 4). -/
noncomputable def coordinateRow4 : Fin 9 → ℚ := ![(mkRat 103 2600), (mkRat 103 2600), (mkRat 97 1300), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 2 13), (mkRat 3 13), (mkRat 3 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 5). -/
noncomputable def coordinateRow5 : Fin 9 → ℚ := ![(mkRat 103 2600), (mkRat 103 2600), (mkRat 197 2600), (mkRat 197 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 2 13), (mkRat 3 13), (mkRat 3 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 6). -/
noncomputable def coordinateRow6 : Fin 9 → ℚ := ![(mkRat 79 2000), (mkRat 79 2000), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 31 400), (mkRat 307 2000), (mkRat 231 1000), (mkRat 231 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 7). -/
noncomputable def coordinateRow7 : Fin 9 → ℚ := ![(mkRat 151 3800), (mkRat 151 3800), (mkRat 29 380), (mkRat 29 380), (mkRat 29 380), (mkRat 37 475), (mkRat 29 190), (mkRat 219 950), (mkRat 219 950)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 8). -/
noncomputable def coordinateRow8 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 107 1400), (mkRat 107 1400), (mkRat 107 1400), (mkRat 11 140), (mkRat 107 700), (mkRat 321 1400), (mkRat 81 350)]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow9 : Fin 9 → ℚ := ![-92, -92, (mkRat 124 3), (mkRat 124 3), (mkRat 124 3), -92, -92, (mkRat 124 3), (mkRat 124 3)]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow10 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat 800 3), (mkRat 800 3), 0, (mkRat (-800) 3)]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow11 : Fin 9 → ℚ := ![(mkRat 2489 6), (mkRat (-437) 2), (mkRat 2489 6), (mkRat 2489 6), (mkRat (-437) 2), (mkRat (-5111) 6), (mkRat (-437) 2), (mkRat (-437) 2), (mkRat 2489 6)]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow12 : Fin 9 → ℚ := ![-300, 300, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow13 : Fin 9 → ℚ := ![0, 0, (mkRat (-1300) 3), (mkRat 1300 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow14 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-2600) 3), (mkRat 2600 3), 0, 0, 0, 0]
/-- Rational coefficient vector 15 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow15 : Fin 9 → ℚ := ![(mkRat 2489 6), (mkRat (-437) 2), (mkRat 2489 6), (mkRat 2489 6), (mkRat 2489 6), (mkRat (-437) 2), (mkRat (-5111) 6), (mkRat 2489 6), (mkRat (-437) 2)]
/-- Rational coefficient vector 16 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow16 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-1400) 3), (mkRat 1400 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 17). -/
noncomputable def coordinateRow17 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 39 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 39 500), (mkRat 77 500), (mkRat 23 100), (mkRat 29 125)]
/-- Rational coefficient vector 18 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow18 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-2000) 3), (mkRat 2000 3), 0, (mkRat 2000 3), (mkRat (-2000) 3)]
/-- Rational coefficient vector 19 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow19 : Fin 9 → ℚ := ![(mkRat (-655) 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat 1345 2), (mkRat (-655) 2), (mkRat 345 2)]
/-- Rational coefficient vector 20 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow20 : Fin 9 → ℚ := ![(mkRat 917 3), -161, (mkRat 917 3), (mkRat 917 3), (mkRat 917 3), -161, (mkRat (-1883) 3), -161, (mkRat 917 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 21). -/
noncomputable def coordinateRow21 : Fin 9 → ℚ := ![(mkRat 199 5000), (mkRat 199 5000), (mkRat 19 250), (mkRat 19 250), (mkRat 193 2500), (mkRat 193 2500), (mkRat 383 2500), (mkRat 144 625), (mkRat 144 625)]
/-- Rational coefficient vector 22 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow22 : Fin 9 → ℚ := ![(mkRat (-1703) 3), 299, (mkRat (-1703) 3), (mkRat (-4303) 3), (mkRat (-1703) 3), (mkRat 3497 3), (mkRat 3497 3), 299, (mkRat (-1703) 3)]
/-- Rational coefficient vector 23 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow23 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1900) 3), (mkRat 1900 3), 0, (mkRat 1900 3), (mkRat (-1900) 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 24). -/
noncomputable def coordinateRow24 : Fin 9 → ℚ := ![(mkRat 79 2000), (mkRat 79 2000), (mkRat 19 250), (mkRat 19 250), (mkRat 31 400), (mkRat 31 400), (mkRat 307 2000), (mkRat 459 2000), (mkRat 231 1000)]
/-- Rational coefficient vector 25 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow25 : Fin 9 → ℚ := ![(mkRat 3275 6), (mkRat (-575) 2), (mkRat 3275 6), (mkRat 3275 6), (mkRat 3275 6), (mkRat (-575) 2), (mkRat (-6725) 6), (mkRat 3275 6), (mkRat (-575) 2)]
/-- Rational coefficient vector 26 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow26 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat 2000 3), (mkRat (-2000) 3), 0, (mkRat (-2000) 3), (mkRat 2000 3)]
/-- Rational coefficient vector 27 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow27 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 28). -/
noncomputable def coordinateRow28 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 53 700), (mkRat 53 700), (mkRat 27 350), (mkRat 27 350), (mkRat 27 175), (mkRat 23 100), (mkRat 81 350)]
/-- Rational coefficient vector 29 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow29 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-2600) 3), 0, (mkRat 2600 3), 0, (mkRat 2600 3), (mkRat (-2600) 3)]
/-- Rational coefficient vector 30 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow30 : Fin 9 → ℚ := ![0, 0, 0, 0, 700, -700, 0, -700, 700]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow31 : Fin 9 → ℚ := ![(mkRat (-655) 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat (-1655) 2), (mkRat 1345 2), (mkRat 1345 2), (mkRat 345 2), (mkRat (-655) 2)]
/-- Rational coefficient vector 32 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow32 : Fin 9 → ℚ := ![(mkRat (-917) 2), (mkRat 483 2), (mkRat (-917) 2), (mkRat (-917) 2), (mkRat (-917) 2), (mkRat 483 2), (mkRat 1883 2), (mkRat (-917) 2), (mkRat 483 2)]
/-- Rational coefficient vector 33 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow33 : Fin 9 → ℚ := ![(mkRat 1310 3), -230, (mkRat 1310 3), (mkRat 1310 3), (mkRat 3310 3), (mkRat (-2690) 3), (mkRat (-2690) 3), -230, (mkRat 1310 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 34). -/
noncomputable def coordinateRow34 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 150), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 35 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow35 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1900) 3), (mkRat (-1900) 3), 0, (mkRat 1900 3), 0, 0]
/-- Rational coefficient vector 36 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow36 : Fin 9 → ℚ := ![393, -207, 393, 993, 393, -807, -807, -207, 393]
/-- Rational coefficient vector 37 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow37 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-2500) 3), (mkRat 2500 3), 0, 0, 0, 0]
/-- Rational coefficient vector 38 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow38 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-2500) 3), 0, (mkRat 2500 3), 0, (mkRat 2500 3), (mkRat (-2500) 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 39). -/
noncomputable def coordinateRow39 : Fin 9 → ℚ := ![(mkRat 103 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 2 13), (mkRat 297 1300), (mkRat 3 13)]
/-- Rational coefficient vector 40 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow40 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-2000) 3), (mkRat 2000 3), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 41). -/
noncomputable def coordinateRow41 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 107 1400), (mkRat 107 1400), (mkRat 107 1400), (mkRat 107 1400), (mkRat 31 200), (mkRat 321 1400), (mkRat 81 350)]
/-- Rational coefficient vector 42 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow42 : Fin 9 → ℚ := ![(mkRat 2489 6), (mkRat (-437) 2), (mkRat 2489 6), (mkRat (-437) 2), (mkRat (-437) 2), (mkRat (-437) 2), (mkRat (-437) 2), (mkRat 2489 6), (mkRat (-437) 2)]
/-- Rational coefficient vector 43 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow43 : Fin 9 → ℚ := ![0, 0, 0, (mkRat 1400 3), 0, (mkRat (-1400) 3), 0, (mkRat (-1400) 3), (mkRat 1400 3)]
/-- Rational coefficient vector 44 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow44 : Fin 9 → ℚ := ![0, 0, 0, -700, 700, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 45). -/
noncomputable def coordinateRow45 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 2 25), (mkRat 23 150), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 46 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow46 : Fin 9 → ℚ := ![(mkRat 524 3), -92, (mkRat 524 3), (mkRat 524 3), -92, -92, (mkRat 524 3), -92, -92]
/-- Rational coefficient vector 47 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow47 : Fin 9 → ℚ := ![(mkRat (-393) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 807 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2)]
/-- Rational coefficient vector 48 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow48 : Fin 9 → ℚ := ![(mkRat 1310 3), -230, (mkRat 1310 3), (mkRat 1310 3), (mkRat (-2690) 3), -230, -230, (mkRat 1310 3), -230]
/-- Rational coefficient vector 49 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow49 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-2600) 3), (mkRat (-2600) 3), 0, (mkRat 2600 3), 0, 0]
/-- Rational coefficient vector 50 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow50 : Fin 9 → ℚ := ![(mkRat 917 3), -161, (mkRat 917 3), (mkRat 917 3), (mkRat (-1883) 3), -161, -161, -161, (mkRat 917 3)]
/-- Rational coefficient vector 51 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow51 : Fin 9 → ℚ := ![(mkRat 1703 3), -299, (mkRat 1703 3), -299, -299, -299, -299, (mkRat 1703 3), -299]
/-- Rational coefficient vector 52 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow52 : Fin 9 → ℚ := ![0, 0, 0, 0, -1000, 0, 500, 0, 0]
/-- Rational coefficient vector 53 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow53 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat 4000 3), 0, (mkRat (-2000) 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 54). -/
noncomputable def coordinateRow54 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 121 1600), (mkRat 121 1600), (mkRat 31 400), (mkRat 31 400), (mkRat 31 200), (mkRat 369 1600), (mkRat 369 1600)]
/-- Rational coefficient vector 55 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow55 : Fin 9 → ℚ := ![0, 0, 0, 0, 300, 300, -300, 0, 0]
/-- Rational coefficient vector 56 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow56 : Fin 9 → ℚ := ![(mkRat (-1048) 3), 184, (mkRat (-1048) 3), (mkRat (-1048) 3), (mkRat (-1048) 3), 184, (mkRat 2152 3), 184, (mkRat (-1048) 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 57). -/
noncomputable def coordinateRow57 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 79 1000), (mkRat 31 200), (mkRat 231 1000), (mkRat 231 1000)]
/-- Rational coefficient vector 58 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow58 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, -500, 500]
/-- Rational coefficient vector 59 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow59 : Fin 9 → ℚ := ![(mkRat (-655) 3), 115, (mkRat (-655) 3), (mkRat (-655) 3), (mkRat (-655) 3), 115, (mkRat 1345 3), 115, (mkRat (-655) 3)]
/-- Rational coefficient vector 60 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow60 : Fin 9 → ℚ := ![0, 0, 0, 0, -300, 300, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 61). -/
noncomputable def coordinateRow61 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 39 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 39 500), (mkRat 39 500), (mkRat 77 500), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 62 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow62 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-2000) 3), (mkRat 2000 3)]
/-- Rational coefficient vector 63 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow63 : Fin 9 → ℚ := ![(mkRat 524 3), -92, (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, -92]
/-- Rational coefficient vector 64 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow64 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1900) 3), (mkRat (-1900) 3), (mkRat 1900 3), 0, 0]
/-- Rational coefficient vector 65 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow65 : Fin 9 → ℚ := ![(mkRat 1703 3), -299, (mkRat 1703 3), -299, (mkRat 1703 3), (mkRat 1703 3), (mkRat (-3497) 3), (mkRat 1703 3), -299]
/-- Rational coefficient vector 66 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow66 : Fin 9 → ℚ := ![0, 0, 0, 0, -500, 500, 0, 0, 0]
/-- Rational coefficient vector 67 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow67 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, (mkRat 1000 3), (mkRat (-1000) 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 68). -/
noncomputable def coordinateRow68 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 47 300), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 69 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow69 : Fin 9 → ℚ := ![(mkRat (-393) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat (-393) 2), (mkRat 207 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 70). -/
noncomputable def coordinateRow70 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 107 1400), (mkRat 107 1400), (mkRat 107 1400), (mkRat 107 1400), (mkRat 107 700), (mkRat 81 350), (mkRat 81 350)]
/-- Rational coefficient vector 71 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow71 : Fin 9 → ℚ := ![-92, -92, (mkRat 124 3), (mkRat 124 3), (mkRat 124 3), (mkRat 124 3), (mkRat 124 3), (mkRat 124 3), -92]
/-- Rational coefficient vector 72 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow72 : Fin 9 → ℚ := ![(mkRat 2489 6), (mkRat (-437) 2), (mkRat 2489 6), (mkRat 2489 6), (mkRat (-437) 2), (mkRat (-437) 2), (mkRat 2489 6), (mkRat (-437) 2), (mkRat (-437) 2)]
/-- Rational coefficient vector 73 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow73 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1400) 3), (mkRat (-1400) 3), 0, (mkRat 1400 3)]
/-- Rational coefficient vector 74 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow74 : Fin 9 → ℚ := ![(mkRat 917 3), -161, (mkRat 917 3), (mkRat 917 3), (mkRat 917 3), (mkRat 917 3), -161, -161, -161]
/-- Rational coefficient vector 75 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow75 : Fin 9 → ℚ := ![(mkRat (-1703) 3), 299, (mkRat (-1703) 3), (mkRat (-4303) 3), (mkRat (-1703) 3), 299, 299, 299, 299]
/-- Rational coefficient vector 76 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow76 : Fin 9 → ℚ := ![(mkRat (-917) 2), (mkRat 483 2), (mkRat (-917) 2), (mkRat (-917) 2), (mkRat (-917) 2), (mkRat (-917) 2), (mkRat 483 2), (mkRat (-917) 2), (mkRat 1883 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 77). -/
noncomputable def coordinateRow77 : Fin 9 → ℚ := ![(mkRat 103 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 197 1300), (mkRat 3 13), (mkRat 3 13)]
/-- Rational coefficient vector 78 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow78 : Fin 9 → ℚ := ![(mkRat (-917) 3), 161, (mkRat (-917) 3), (mkRat (-2317) 3), (mkRat (-917) 3), (mkRat (-917) 3), (mkRat (-917) 3), 161, (mkRat 1883 3)]
/-- Rational coefficient vector 79 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow79 : Fin 9 → ℚ := ![(mkRat 1703 6), (mkRat (-299) 2), (mkRat 1703 6), (mkRat 4303 6), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 80). -/
noncomputable def coordinateRow80 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 121 800), (mkRat 183 800), (mkRat 93 400)]
/-- Rational coefficient vector 81 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow81 : Fin 9 → ℚ := ![0, 0, 0, (mkRat 800 3), 0, (mkRat (-800) 3), 0, (mkRat (-800) 3), (mkRat 800 3)]
/-- Rational coefficient vector 82 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow82 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1400) 3), 0, 0, (mkRat (-1400) 3), (mkRat 1400 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 83). -/
noncomputable def coordinateRow83 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 150), (mkRat 23 100), (mkRat 7 30)]
/-- Rational coefficient vector 84 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow84 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1900) 3), (mkRat (-1900) 3), (mkRat (-1900) 3), 0, 0, (mkRat 1900 3)]
/-- Rational coefficient vector 85 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow85 : Fin 9 → ℚ := ![393, -207, 393, 993, 393, 393, 393, -207, -807]
/-- Rational coefficient vector 86 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow86 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1300) 3), (mkRat (-1300) 3), 0, (mkRat 1300 3)]
/-- Rational coefficient vector 87 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow87 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-800) 3), (mkRat (-800) 3), 0, (mkRat 800 3)]
/-- Rational coefficient vector 88 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow88 : Fin 9 → ℚ := ![0, 0, 0, (mkRat 1400 3), 0, 0, (mkRat 1400 3), (mkRat (-1400) 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 89). -/
noncomputable def coordinateRow89 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 121 800), (mkRat 369 1600), (mkRat 369 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 90). -/
noncomputable def coordinateRow90 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 47 600), (mkRat 47 600), (mkRat 23 150), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 91 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow91 : Fin 9 → ℚ := ![-92, -92, (mkRat 124 3), -92, -92, -92, (mkRat 124 3), (mkRat 124 3), (mkRat 124 3)]
/-- Rational coefficient vector 92 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow92 : Fin 9 → ℚ := ![(mkRat 1048 3), -184, (mkRat 1048 3), -184, -184, -184, -184, (mkRat 1048 3), -184]
/-- Rational coefficient vector 93 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow93 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3)]
/-- Rational coefficient vector 94 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow94 : Fin 9 → ℚ := ![(mkRat (-1048) 3), 184, (mkRat (-1048) 3), (mkRat 1352 3), (mkRat 1352 3), 184, (mkRat (-248) 3), (mkRat (-1048) 3), 184]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 95). -/
noncomputable def coordinateRow95 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 29 760), (mkRat 29 380), (mkRat 37 475), (mkRat 37 475), (mkRat 37 475), (mkRat 29 190), (mkRat 219 950), (mkRat 219 950)]
/-- Rational coefficient vector 96 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow96 : Fin 9 → ℚ := ![0, 0, 0, -600, 600, 0, 0, 0, 0]
/-- Rational coefficient vector 97 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow97 : Fin 9 → ℚ := ![0, 0, (mkRat (-1900) 3), (mkRat 1900 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 98 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow98 : Fin 9 → ℚ := ![(mkRat (-1048) 3), 184, (mkRat (-1048) 3), 184, (mkRat 2152 3), (mkRat 2152 3), (mkRat (-1048) 3), 184, (mkRat (-1048) 3)]
/-- Rational coefficient vector 99 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow99 : Fin 9 → ℚ := ![(mkRat 1703 3), -299, (mkRat 1703 3), (mkRat 403 3), (mkRat (-2197) 3), (mkRat (-3497) 3), (mkRat 403 3), -299, (mkRat 1703 3)]
/-- Rational coefficient vector 100 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow100 : Fin 9 → ℚ := ![0, 0, 0, (mkRat 800 3), (mkRat 800 3), 0, (mkRat (-800) 3), 0, 0]
/-- Rational coefficient vector 101 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow101 : Fin 9 → ℚ := ![(mkRat (-393) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-93) 2), (mkRat 507 2), (mkRat 807 2), (mkRat (-93) 2), (mkRat 207 2), (mkRat (-393) 2)]
/-- Rational coefficient vector 102 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow102 : Fin 9 → ℚ := ![(mkRat 3275 6), (mkRat (-575) 2), (mkRat 3275 6), (mkRat (-4225) 6), (mkRat (-4225) 6), (mkRat (-575) 2), (mkRat 775 6), (mkRat 3275 6), (mkRat (-575) 2)]
/-- Rational coefficient vector 103 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow103 : Fin 9 → ℚ := ![0, 0, 0, (mkRat 800 3), (mkRat 800 3), (mkRat 800 3), 0, 0, (mkRat (-800) 3)]
/-- Rational coefficient vector 104 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow104 : Fin 9 → ℚ := ![393, -207, 393, -207, -807, -807, 393, -207, 393]
/-- Rational coefficient vector 105 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow105 : Fin 9 → ℚ := ![0, 0, 0, (mkRat 1300 3), (mkRat 1300 3), 0, (mkRat (-1300) 3), 0, 0]
/-- Rational coefficient vector 106 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow106 : Fin 9 → ℚ := ![131, -69, 131, 331, 131, 131, 131, -69, -269]
/-- Rational coefficient vector 107 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow107 : Fin 9 → ℚ := ![-131, 69, -131, -131, -131, -131, 69, -131, 269]
/-- Rational coefficient vector 108 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow108 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -1, -1, 0, 1]
/-- Rational coefficient vector 109 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow109 : Fin 9 → ℚ := ![-131, 69, -131, -131, 69, 269, 69, 69, -131]
/-- Rational coefficient vector 110 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow110 : Fin 9 → ℚ := ![131, -69, 131, 131, 331, -269, -269, -69, 131]
/-- Rational coefficient vector 111 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow111 : Fin 9 → ℚ := ![0, 0, 0, 0, 1, -1, 0, -1, 1]
/-- Rational coefficient vector 112 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow112 : Fin 9 → ℚ := ![-131, 69, -131, -131, 269, 69, 69, -131, 69]
/-- Rational coefficient vector 113 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow113 : Fin 9 → ℚ := ![0, 0, 0, 0, 2, 0, -1, 0, 0]
/-- Rational coefficient vector 114 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow114 : Fin 9 → ℚ := ![-131, 69, -131, -131, 269, 69, 69, 69, -131]
/-- Rational coefficient vector 115 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow115 : Fin 9 → ℚ := ![131, -69, 131, 131, 331, -69, -69, -69, -69]
/-- Rational coefficient vector 116 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow116 : Fin 9 → ℚ := ![131, -69, 131, 331, 131, -69, -69, -69, -69]
/-- Rational coefficient vector 117 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow117 : Fin 9 → ℚ := ![0, 0, 0, 1, 0, -1, 0, -1, 1]
/-- Rational coefficient vector 118 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow118 : Fin 9 → ℚ := ![0, 0, 0, 1, 0, 0, 1, -1, 0]
/-- Rational coefficient vector 119 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow119 : Fin 9 → ℚ := ![131, -69, 131, -69, 331, 131, -69, 131, -269]
/-- Rational coefficient vector 120 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow120 : Fin 9 → ℚ := ![-131, 69, -131, 69, -131, -331, 69, -131, 269]
/-- Rational coefficient vector 121 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow121 : Fin 9 → ℚ := ![131, -69, 131, 131, 331, 131, 131, -69, -269]
/-- Rational coefficient vector 122 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow122 : Fin 9 → ℚ := ![-131, 69, -131, -131, -131, -331, -131, 69, 269]
/-- Rational coefficient vector 123 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow123 : Fin 9 → ℚ := ![0, 0, 0, 1, 1, 0, -1, 0, 0]
/-- Rational coefficient vector 124 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow124 : Fin 9 → ℚ := ![131, -69, 131, 331, 131, -269, -269, -69, 131]
/-- Rational coefficient vector 125 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow125 : Fin 9 → ℚ := ![0, 0, 0, 1, 1, 1, 0, 0, -1]
/-- Rational coefficient vector 126 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow126 : Fin 9 → ℚ := ![-131, 69, -131, -131, -131, 69, 269, 69, -131]
/-- Rational coefficient vector 127 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow127 : Fin 9 → ℚ := ![0, 0, 0, 0, 2, 0, -1, 1, -1]
/-- Rational coefficient vector 128 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow128 : Fin 9 → ℚ := ![0, 0, 0, 0, -1, -1, 1, 0, 0]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow129 : Fin 9 → ℚ := ![-131, 69, -131, 69, -131, -131, 269, -131, 69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 130). -/
noncomputable def coordinateRow130 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 17 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 200), (mkRat 19 100), (mkRat 107 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 131). -/
noncomputable def coordinateRow131 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 200), (mkRat 19 100), (mkRat 107 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 132). -/
noncomputable def coordinateRow132 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 2 25), (mkRat 23 150), (mkRat 23 120), (mkRat 161 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 133). -/
noncomputable def coordinateRow133 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 97 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 2 13), (mkRat 503 2600), (mkRat 703 2600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 134). -/
noncomputable def coordinateRow134 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 29 760), (mkRat 29 380), (mkRat 37 475), (mkRat 37 475), (mkRat 37 475), (mkRat 29 190), (mkRat 731 3800), (mkRat 1021 3800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 135). -/
noncomputable def coordinateRow135 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 121 800), (mkRat 31 160), (mkRat 107 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 136). -/
noncomputable def coordinateRow136 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 47 600), (mkRat 47 600), (mkRat 23 150), (mkRat 23 120), (mkRat 161 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 137). -/
noncomputable def coordinateRow137 : Fin 9 → ℚ := ![(mkRat 41 1000), (mkRat 41 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 125), (mkRat 193 1000), (mkRat 269 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 138). -/
noncomputable def coordinateRow138 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 19 250), (mkRat 31 400), (mkRat 31 400), (mkRat 31 200), (mkRat 193 1000), (mkRat 269 1000)]
/-- Rational coefficient vector 139 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow139 : Fin 9 → ℚ := ![(mkRat (-400) 3), (mkRat 400 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 140 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow140 : Fin 9 → ℚ := ![(mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6)]
/-- Rational coefficient vector 141 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow141 : Fin 9 → ℚ := ![0, 0, (mkRat 800 3), 0, 0, 0, 0, (mkRat 800 3), (mkRat (-800) 3)]
/-- Rational coefficient vector 142 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow142 : Fin 9 → ℚ := ![(mkRat 655 6), (mkRat 655 6), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat 655 6)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 143). -/
noncomputable def coordinateRow143 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 150), (mkRat 39 200), (mkRat 161 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 144). -/
noncomputable def coordinateRow144 : Fin 9 → ℚ := ![(mkRat 131 3400), (mkRat 131 3400), (mkRat 32 425), (mkRat 131 1700), (mkRat 131 1700), (mkRat 131 1700), (mkRat 131 850), (mkRat 131 680), (mkRat 917 3400)]
/-- Rational coefficient vector 145 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow145 : Fin 9 → ℚ := ![0, 0, 0, (mkRat 1900 3), 0, 0, 0, (mkRat 1900 3), (mkRat (-1900) 3)]
/-- Rational coefficient vector 146 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow146 : Fin 9 → ℚ := ![(mkRat 655 6), (mkRat 655 6), (mkRat 655 6), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat 655 6), (mkRat (-115) 2)]
/-- Rational coefficient vector 147 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow147 : Fin 9 → ℚ := ![0, 0, (mkRat (-1700) 3), 0, 0, 0, 0, (mkRat (-1700) 3), (mkRat 1700 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 148). -/
noncomputable def coordinateRow148 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 121 1600), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 49 320), (mkRat 307 1600), (mkRat 431 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 149). -/
noncomputable def coordinateRow149 : Fin 9 → ℚ := ![(mkRat 53 1400), (mkRat 53 1400), (mkRat 53 700), (mkRat 27 350), (mkRat 27 350), (mkRat 27 350), (mkRat 27 175), (mkRat 271 1400), (mkRat 377 1400)]
/-- Rational coefficient vector 150 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow150 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat 1900 3), 0, (mkRat (-950) 3), 0, 0]
/-- Rational coefficient vector 151 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow151 : Fin 9 → ℚ := ![0, 0, 300, 0, 0, 0, 0, 300, -300]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 152). -/
noncomputable def coordinateRow152 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 61 400), (mkRat 77 400), (mkRat 27 100)]
/-- Rational coefficient vector 153 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow153 : Fin 9 → ℚ := ![(mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 154). -/
noncomputable def coordinateRow154 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 150), (mkRat 23 120), (mkRat 163 600)]
/-- Rational coefficient vector 155 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow155 : Fin 9 → ℚ := ![(mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2)]
/-- Rational coefficient vector 156 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow156 : Fin 9 → ℚ := ![0, 0, 0, -300, 0, 0, 0, -300, 300]
/-- Rational coefficient vector 157 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow157 : Fin 9 → ℚ := ![0, 0, (mkRat (-1700) 3), (mkRat 1700 3), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 158). -/
noncomputable def coordinateRow158 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 79 1000), (mkRat 31 200), (mkRat 193 1000), (mkRat 269 1000)]
/-- Rational coefficient vector 159 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow159 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-2000) 3), 0, (mkRat 1000 3), 0, 0]
/-- Rational coefficient vector 160 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow160 : Fin 9 → ℚ := ![0, 0, -700, 700, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 161 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow161 : Fin 9 → ℚ := ![0, 0, 0, 700, 0, 0, 0, 700, -700]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 162). -/
noncomputable def coordinateRow162 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 47 300), (mkRat 23 120), (mkRat 161 600)]
/-- Rational coefficient vector 163 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow163 : Fin 9 → ℚ := ![0, 0, 0, 0, -300, -300, 300, 0, 0]
/-- Rational coefficient vector 164 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow164 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0]
/-- Rational coefficient vector 165 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow165 : Fin 9 → ℚ := ![0, 0, 1, 0, 0, 0, -1, -1, 1]
/-- Rational coefficient vector 166 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow166 : Fin 9 → ℚ := ![0, 0, 0, 0, -2, 0, 1, 0, 0]
/-- Rational coefficient vector 167 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow167 : Fin 9 → ℚ := ![0, 0, 0, -1, 0, 0, 0, -1, 1]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 168). -/
noncomputable def coordinateRow168 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 17 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 19 100), (mkRat 19 100), (mkRat 93 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 169). -/
noncomputable def coordinateRow169 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 19 100), (mkRat 19 100), (mkRat 93 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 170). -/
noncomputable def coordinateRow170 : Fin 9 → ℚ := ![(mkRat 41 1000), (mkRat 41 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 193 1000), (mkRat 193 1000), (mkRat 57 250)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 171). -/
noncomputable def coordinateRow171 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 19 100), (mkRat 31 160), (mkRat 183 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 172). -/
noncomputable def coordinateRow172 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 77 400), (mkRat 77 400), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 173). -/
noncomputable def coordinateRow173 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 47 600), (mkRat 47 600), (mkRat 23 120), (mkRat 23 120), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 174). -/
noncomputable def coordinateRow174 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 2 25), (mkRat 23 120), (mkRat 23 120), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 175). -/
noncomputable def coordinateRow175 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 79 1000), (mkRat 193 1000), (mkRat 193 1000), (mkRat 231 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 176). -/
noncomputable def coordinateRow176 : Fin 9 → ℚ := ![(mkRat 131 3400), (mkRat 131 3400), (mkRat 32 425), (mkRat 131 1700), (mkRat 131 1700), (mkRat 131 1700), (mkRat 131 680), (mkRat 131 680), (mkRat 393 1700)]
/-- Rational coefficient vector 177 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow177 : Fin 9 → ℚ := ![(mkRat 524 3), -92, (mkRat 524 3), -92, -92, -92, -92, -92, (mkRat 524 3)]
/-- Rational coefficient vector 178 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow178 : Fin 9 → ℚ := ![(mkRat 655 6), (mkRat 655 6), (mkRat 655 6), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat 655 6), (mkRat (-115) 2), (mkRat (-115) 2)]
/-- Rational coefficient vector 179 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow179 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3), 0]
/-- Rational coefficient vector 180 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow180 : Fin 9 → ℚ := ![-138, -138, 262, 262, -138, -138, 262, -138, -138]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 181). -/
noncomputable def coordinateRow181 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 121 1600), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 307 1600), (mkRat 307 1600), (mkRat 369 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 182). -/
noncomputable def coordinateRow182 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 19 250), (mkRat 31 400), (mkRat 31 400), (mkRat 193 1000), (mkRat 193 1000), (mkRat 231 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 183). -/
noncomputable def coordinateRow183 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 7 90), (mkRat 7 90), (mkRat 7 90), (mkRat 23 120), (mkRat 23 120), (mkRat 23 100)]
/-- Rational coefficient vector 184 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow184 : Fin 9 → ℚ := ![-276, -276, 124, -276, -276, -276, 124, 124, 124]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 185). -/
noncomputable def coordinateRow185 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 97 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 503 2600), (mkRat 503 2600), (mkRat 3 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 23 (vector 186). -/
noncomputable def coordinateRow186 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 120), (mkRat 39 200), (mkRat 23 100)]
/-- Rational coefficient vector 187 for linear forms on the atom exponents in the 9-atom cover, part 23. -/
noncomputable def coordinateRow187 : Fin 9 → ℚ := ![(mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2)]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex0 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, ![(mkRat (-1310) 3), 230, (mkRat (-1310) 3), (mkRat (-1310) 3), (mkRat (-3310) 3), (mkRat 2690 3), (mkRat 2690 3), 230, (mkRat (-1310) 3)], coordinateRow15, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex1 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow18, coordinateRow19, coordinateRow20], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex2 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow21, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow22, ![(mkRat 3275 6), (mkRat (-575) 2), (mkRat 3275 6), (mkRat 3275 6), (mkRat 8275 6), (mkRat (-6725) 6), (mkRat (-6725) 6), (mkRat (-575) 2), (mkRat 3275 6)], coordinateRow23, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex3 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow21, coordinateRow24, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow22, coordinateRow25, coordinateRow26, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex4 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow28, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow29, coordinateRow30, coordinateRow31, coordinateRow20], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex5 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow28, coordinateRow24, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow29, coordinateRow32, coordinateRow33, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex6 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow34, coordinateRow21, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow35, coordinateRow12, coordinateRow13, coordinateRow36, coordinateRow37, coordinateRow23, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex7 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow34, coordinateRow21, coordinateRow24, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow35, coordinateRow12, coordinateRow13, coordinateRow36, coordinateRow38, coordinateRow26, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex8 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow34, coordinateRow39, coordinateRow24, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow35, coordinateRow12, coordinateRow13, ![393, -207, 393, 393, 393, -207, -807, 393, -207], ![0, 0, 0, (mkRat 1300 3), 0, (mkRat (-1300) 3), 0, (mkRat (-1300) 3), (mkRat 1300 3)], coordinateRow40, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex9 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow41, coordinateRow28, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow42, coordinateRow12, coordinateRow13, coordinateRow43, coordinateRow44, coordinateRow31, coordinateRow20], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex10 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow41, coordinateRow28, coordinateRow24, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow42, coordinateRow12, coordinateRow13, coordinateRow43, ![(mkRat (-917) 2), (mkRat 483 2), (mkRat (-917) 2), (mkRat (-2317) 2), (mkRat (-917) 2), (mkRat 1883 2), (mkRat 1883 2), (mkRat 483 2), (mkRat (-917) 2)], coordinateRow33, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex11 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow41, coordinateRow39, coordinateRow24, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow42, coordinateRow12, coordinateRow13, ![(mkRat (-917) 3), 161, (mkRat (-917) 3), (mkRat (-917) 3), (mkRat (-917) 3), 161, (mkRat 1883 3), (mkRat (-917) 3), 161], ![(mkRat 1703 6), (mkRat (-299) 2), (mkRat 1703 6), (mkRat 4303 6), (mkRat 1703 6), (mkRat (-3497) 6), (mkRat (-3497) 6), (mkRat (-299) 2), (mkRat 1703 6)], coordinateRow40, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex12 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow45, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow46, coordinateRow47, coordinateRow12, coordinateRow13, coordinateRow14, ![0, 0, 0, 0, (mkRat (-4000) 3), 0, (mkRat 2000 3), 0, 0], coordinateRow15, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex13 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow45, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow46, coordinateRow47, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow48, coordinateRow19, coordinateRow20], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex14 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow45, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow21, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow46, coordinateRow47, coordinateRow12, coordinateRow13, coordinateRow49, ![0, 0, 0, 0, (mkRat 5000 3), 0, (mkRat (-2500) 3), 0, 0], ![(mkRat 2489 6), (mkRat (-437) 2), (mkRat 2489 6), (mkRat 2489 6), (mkRat (-5111) 6), (mkRat (-437) 2), (mkRat (-437) 2), (mkRat 2489 6), (mkRat (-437) 2)], coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex15 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow45, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow21, coordinateRow24, coordinateRow8],
       ![coordinateRow9, coordinateRow46, coordinateRow47, coordinateRow12, coordinateRow13, coordinateRow49, coordinateRow25, ![(mkRat (-1310) 3), 230, (mkRat (-1310) 3), (mkRat (-1310) 3), (mkRat 2690 3), 230, 230, (mkRat (-1310) 3), 230], coordinateRow50], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex16 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow45, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow28, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow46, coordinateRow47, coordinateRow12, coordinateRow13, coordinateRow51, ![(mkRat (-917) 2), (mkRat 483 2), (mkRat (-917) 2), (mkRat (-917) 2), (mkRat 1883 2), (mkRat 483 2), (mkRat 483 2), (mkRat (-917) 2), (mkRat 483 2)], coordinateRow52, coordinateRow20], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex17 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow45, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow28, coordinateRow24, coordinateRow8],
       ![coordinateRow9, coordinateRow46, coordinateRow47, coordinateRow12, coordinateRow13, coordinateRow51, coordinateRow32, coordinateRow53, coordinateRow50], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex18 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow45, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow54, coordinateRow28, coordinateRow17],
       ![coordinateRow9, coordinateRow46, coordinateRow55, coordinateRow12, coordinateRow13, coordinateRow51, coordinateRow56, ![0, 0, 0, 0, 1400, 0, -700, -700, 700], coordinateRow52], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex19 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow45, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow54, coordinateRow57, coordinateRow17],
       ![coordinateRow9, coordinateRow46, coordinateRow55, coordinateRow12, coordinateRow13, coordinateRow51, ![(mkRat (-1048) 3), 184, (mkRat (-1048) 3), (mkRat (-1048) 3), (mkRat 2152 3), 184, 184, (mkRat (-1048) 3), 184], ![0, 0, 0, 0, (mkRat (-2000) 3), 0, (mkRat 1000 3), (mkRat 1000 3), (mkRat (-1000) 3)], coordinateRow58], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex20 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow45, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow57, coordinateRow17],
       ![coordinateRow9, coordinateRow46, coordinateRow55, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow48, coordinateRow59, coordinateRow58], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex21 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow45, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow54, coordinateRow28, coordinateRow24],
       ![coordinateRow9, coordinateRow46, coordinateRow60, coordinateRow12, coordinateRow13, coordinateRow51, ![(mkRat (-1048) 3), 184, (mkRat (-1048) 3), (mkRat (-1048) 3), (mkRat 2152 3), 184, 184, 184, (mkRat (-1048) 3)], ![0, 0, 0, 0, -1400, 0, 700, -700, 700], coordinateRow53], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex22 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow45, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow54, coordinateRow61, coordinateRow24],
       ![coordinateRow9, coordinateRow46, coordinateRow60, coordinateRow12, coordinateRow13, coordinateRow51, ![(mkRat (-1048) 3), 184, (mkRat (-1048) 3), (mkRat (-1048) 3), (mkRat (-1048) 3), 184, (mkRat 2152 3), (mkRat (-1048) 3), 184], ![0, 0, 0, 0, 1000, 0, -500, 500, -500], coordinateRow62], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex23 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow45, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow21, coordinateRow61, coordinateRow24],
       ![coordinateRow9, coordinateRow46, coordinateRow60, coordinateRow12, coordinateRow13, coordinateRow49, coordinateRow25, ![(mkRat (-655) 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat 1345 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2)], coordinateRow62], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex24 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow54, coordinateRow28, coordinateRow17],
       ![coordinateRow9, coordinateRow63, coordinateRow64, coordinateRow12, coordinateRow13, coordinateRow65, coordinateRow56, coordinateRow30, coordinateRow66], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex25 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow54, coordinateRow57, coordinateRow17],
       ![coordinateRow9, coordinateRow63, coordinateRow64, coordinateRow12, coordinateRow13, coordinateRow65, ![(mkRat (-1048) 3), 184, (mkRat (-1048) 3), (mkRat (-1048) 3), 184, (mkRat (-1048) 3), (mkRat 2152 3), (mkRat (-1048) 3), 184], coordinateRow67, coordinateRow58], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex26 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow57, coordinateRow17],
       ![coordinateRow9, coordinateRow63, coordinateRow64, coordinateRow12, coordinateRow13, coordinateRow14, ![(mkRat 1310 3), -230, (mkRat 1310 3), (mkRat 1310 3), -230, (mkRat 1310 3), (mkRat (-2690) 3), (mkRat 1310 3), -230], coordinateRow59, coordinateRow58], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex27 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow68, coordinateRow54, coordinateRow28, coordinateRow17],
       ![coordinateRow9, coordinateRow63, coordinateRow42, coordinateRow12, coordinateRow13, coordinateRow69, ![0, 0, 0, (mkRat (-1600) 3), 0, (mkRat 1600 3), 0, (mkRat 1600 3), (mkRat (-1600) 3)], coordinateRow30, coordinateRow66], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex28 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow68, coordinateRow54, coordinateRow57, coordinateRow17],
       ![coordinateRow9, coordinateRow63, coordinateRow42, coordinateRow12, coordinateRow13, coordinateRow69, ![0, 0, 0, (mkRat (-1600) 3), (mkRat 1600 3), 0, 0, 0, 0], coordinateRow67, coordinateRow58], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex29 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow68, coordinateRow41, coordinateRow28, coordinateRow17],
       ![coordinateRow9, coordinateRow63, coordinateRow42, coordinateRow12, coordinateRow13, ![(mkRat (-393) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 807 2), (mkRat 207 2), (mkRat (-393) 2)], coordinateRow43, coordinateRow44, coordinateRow66], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex30 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow70, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow71, coordinateRow72, coordinateRow12, coordinateRow13, coordinateRow73, coordinateRow14, ![(mkRat (-1310) 3), 230, (mkRat (-1310) 3), (mkRat (-1310) 3), (mkRat (-3310) 3), 230, 230, 230, 230], ![(mkRat 2489 6), (mkRat (-437) 2), (mkRat 2489 6), (mkRat 2489 6), (mkRat 2489 6), (mkRat 2489 6), (mkRat (-437) 2), (mkRat 2489 6), (mkRat (-5111) 6)], coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex31 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow70, coordinateRow5, coordinateRow6, coordinateRow17, coordinateRow8],
       ![coordinateRow71, coordinateRow72, coordinateRow12, coordinateRow13, coordinateRow73, coordinateRow14, coordinateRow18, ![(mkRat (-655) 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 1345 2)], coordinateRow74], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex32 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow70, coordinateRow5, coordinateRow21, coordinateRow7, coordinateRow8],
       ![coordinateRow71, coordinateRow72, coordinateRow12, coordinateRow13, coordinateRow73, coordinateRow75, ![(mkRat 3275 6), (mkRat (-575) 2), (mkRat 3275 6), (mkRat 3275 6), (mkRat 8275 6), (mkRat (-575) 2), (mkRat (-575) 2), (mkRat (-575) 2), (mkRat (-575) 2)], coordinateRow23, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex33 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow70, coordinateRow5, coordinateRow21, coordinateRow24, coordinateRow8],
       ![coordinateRow71, coordinateRow72, coordinateRow12, coordinateRow13, coordinateRow73, coordinateRow75, ![(mkRat 3275 6), (mkRat (-575) 2), (mkRat 3275 6), (mkRat 3275 6), (mkRat 3275 6), (mkRat 3275 6), (mkRat (-575) 2), (mkRat 3275 6), (mkRat (-6725) 6)], coordinateRow26, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex34 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow70, coordinateRow5, coordinateRow28, coordinateRow17, coordinateRow8],
       ![coordinateRow71, coordinateRow72, coordinateRow12, coordinateRow13, coordinateRow73, coordinateRow29, coordinateRow30, ![(mkRat (-655) 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat (-1655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2)], coordinateRow74], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex35 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow70, coordinateRow5, coordinateRow28, coordinateRow24, coordinateRow8],
       ![coordinateRow71, coordinateRow72, coordinateRow12, coordinateRow13, coordinateRow73, coordinateRow29, coordinateRow76, ![(mkRat 1310 3), -230, (mkRat 1310 3), (mkRat 1310 3), (mkRat 3310 3), -230, -230, -230, -230], coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex36 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow70, coordinateRow77, coordinateRow21, coordinateRow7, coordinateRow8],
       ![coordinateRow71, coordinateRow72, coordinateRow12, coordinateRow13, coordinateRow78, coordinateRow79, coordinateRow37, coordinateRow23, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex37 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow70, coordinateRow77, coordinateRow21, coordinateRow24, coordinateRow8],
       ![coordinateRow71, coordinateRow72, coordinateRow12, coordinateRow13, coordinateRow78, coordinateRow79, coordinateRow38, coordinateRow26, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex38 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow70, coordinateRow77, coordinateRow80, coordinateRow24, coordinateRow8],
       ![coordinateRow71, coordinateRow72, coordinateRow12, coordinateRow13, coordinateRow78, ![(mkRat 1703 6), (mkRat (-299) 2), (mkRat 1703 6), (mkRat 1703 6), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-3497) 6)], coordinateRow81, coordinateRow40, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex39 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow70, coordinateRow80, coordinateRow28, coordinateRow17, coordinateRow8],
       ![coordinateRow71, coordinateRow72, coordinateRow12, coordinateRow13, coordinateRow82, coordinateRow81, coordinateRow44, ![(mkRat (-655) 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat (-1655) 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 1345 2)], ![(mkRat 917 3), -161, (mkRat 917 3), -161, (mkRat 917 3), (mkRat 2317 3), -161, (mkRat 917 3), (mkRat (-1883) 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex40 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow70, coordinateRow80, coordinateRow28, coordinateRow24, coordinateRow8],
       ![coordinateRow71, coordinateRow72, coordinateRow12, coordinateRow13, coordinateRow82, coordinateRow81, coordinateRow76, ![(mkRat 1310 3), -230, (mkRat 1310 3), -230, (mkRat 3310 3), (mkRat 1310 3), -230, (mkRat 1310 3), (mkRat (-2690) 3)], coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex41 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow70, coordinateRow80, coordinateRow83, coordinateRow28, coordinateRow17],
       ![coordinateRow71, coordinateRow72, coordinateRow12, coordinateRow13, coordinateRow82, coordinateRow63, ![(mkRat (-393) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-993) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 807 2)], coordinateRow44, coordinateRow66], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex42 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow34, coordinateRow77, coordinateRow21, coordinateRow7, coordinateRow8],
       ![coordinateRow71, coordinateRow84, coordinateRow12, coordinateRow13, coordinateRow85, coordinateRow86, coordinateRow37, coordinateRow23, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex43 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow34, coordinateRow77, coordinateRow21, coordinateRow24, coordinateRow8],
       ![coordinateRow71, coordinateRow84, coordinateRow12, coordinateRow13, coordinateRow85, coordinateRow86, coordinateRow38, coordinateRow26, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex44 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow34, coordinateRow77, coordinateRow80, coordinateRow24, coordinateRow8],
       ![coordinateRow71, coordinateRow84, coordinateRow12, coordinateRow13, coordinateRow85, ![0, 0, 0, (mkRat (-1300) 3), 0, 0, (mkRat (-1300) 3), (mkRat 1300 3), 0], coordinateRow81, coordinateRow40, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex45 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow34, coordinateRow80, coordinateRow39, coordinateRow24, coordinateRow8],
       ![coordinateRow71, coordinateRow84, coordinateRow12, coordinateRow13, ![393, -207, 393, 393, 393, 393, -207, 393, -807], coordinateRow87, ![0, 0, 0, (mkRat 1300 3), 0, 0, (mkRat 1300 3), (mkRat (-1300) 3), 0], coordinateRow40, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex46 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow80, coordinateRow41, coordinateRow28, coordinateRow17, coordinateRow8],
       ![coordinateRow71, coordinateRow42, coordinateRow12, coordinateRow13, coordinateRow87, coordinateRow88, coordinateRow44, ![(mkRat (-655) 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat (-1655) 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat 1345 2)], ![(mkRat 917 3), -161, (mkRat 917 3), (mkRat 917 3), (mkRat 917 3), (mkRat 2317 3), (mkRat 917 3), -161, (mkRat (-1883) 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex47 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow80, coordinateRow41, coordinateRow28, coordinateRow24, coordinateRow8],
       ![coordinateRow71, coordinateRow42, coordinateRow12, coordinateRow13, coordinateRow87, coordinateRow88, ![(mkRat (-917) 2), (mkRat 483 2), (mkRat (-917) 2), (mkRat (-2317) 2), (mkRat (-917) 2), (mkRat (-917) 2), (mkRat (-917) 2), (mkRat 483 2), (mkRat 1883 2)], ![(mkRat 1310 3), -230, (mkRat 1310 3), (mkRat 1310 3), (mkRat 3310 3), (mkRat 1310 3), (mkRat 1310 3), -230, (mkRat (-2690) 3)], coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex48 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow80, coordinateRow41, coordinateRow39, coordinateRow24, coordinateRow8],
       ![coordinateRow71, coordinateRow42, coordinateRow12, coordinateRow13, coordinateRow87, ![(mkRat (-917) 3), 161, (mkRat (-917) 3), (mkRat (-917) 3), (mkRat (-917) 3), (mkRat (-917) 3), 161, (mkRat (-917) 3), (mkRat 1883 3)], ![(mkRat 1703 6), (mkRat (-299) 2), (mkRat 1703 6), (mkRat 4303 6), (mkRat 1703 6), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-3497) 6)], coordinateRow40, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex49 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow80, coordinateRow41, coordinateRow83, coordinateRow28, coordinateRow17],
       ![coordinateRow71, coordinateRow42, coordinateRow12, coordinateRow13, coordinateRow63, coordinateRow88, ![(mkRat (-393) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat (-993) 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 807 2)], coordinateRow44, coordinateRow66], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex50 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow89, coordinateRow45, coordinateRow3, coordinateRow4, coordinateRow80, coordinateRow90, coordinateRow61],
       ![coordinateRow91, coordinateRow46, coordinateRow92, coordinateRow60, coordinateRow12, coordinateRow13, coordinateRow93, ![-786, 414, -786, 1014, 1014, 414, -186, -186, -186], ![655, -345, 655, -1345, -345, -345, 155, 155, 155]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex51 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow89, coordinateRow45, coordinateRow3, coordinateRow4, coordinateRow80, coordinateRow61, coordinateRow24],
       ![coordinateRow91, coordinateRow46, coordinateRow92, coordinateRow60, coordinateRow12, coordinateRow13, coordinateRow94, ![-655, 345, -655, 345, 1345, 345, -155, -155, -155], ![(mkRat 2620 3), -460, (mkRat 2620 3), (mkRat (-3380) 3), (mkRat (-3380) 3), -460, (mkRat 620 3), (mkRat 620 3), (mkRat 620 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex52 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow89, coordinateRow45, coordinateRow3, coordinateRow4, coordinateRow80, coordinateRow95, coordinateRow90],
       ![coordinateRow91, coordinateRow46, coordinateRow92, coordinateRow60, coordinateRow12, ![(mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 403 6), (mkRat 403 6), (mkRat 403 6)], coordinateRow93, ![(mkRat (-2489) 6), (mkRat 437 2), (mkRat (-2489) 6), (mkRat 5111 6), (mkRat 437 2), (mkRat 437 2), (mkRat (-589) 6), (mkRat (-589) 6), (mkRat (-589) 6)], coordinateRow96], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex53 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow89, coordinateRow45, coordinateRow3, coordinateRow80, ![(mkRat 3 80), (mkRat 1 25), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 61 400), (mkRat 23 100), (mkRat 23 100)], coordinateRow95, coordinateRow90],
       ![coordinateRow91, coordinateRow46, coordinateRow92, coordinateRow60, ![93, 93, -207, -207, -207, -207, 93, 93, 93], coordinateRow93, ![-524, 276, 276, 276, 276, 276, -124, -124, -124], coordinateRow97, coordinateRow96], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex54 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow89, coordinateRow45, coordinateRow3, coordinateRow4, coordinateRow80, coordinateRow24, coordinateRow8],
       ![coordinateRow91, coordinateRow46, coordinateRow92, ![-393, 207, -393, 207, 507, 507, -93, -93, -93], coordinateRow12, coordinateRow13, coordinateRow94, coordinateRow40, ![(mkRat 1834 3), -322, (mkRat 1834 3), -322, (mkRat (-3766) 3), -322, (mkRat 434 3), (mkRat 434 3), (mkRat 434 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex55 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow89, coordinateRow3, coordinateRow4, coordinateRow77, coordinateRow21, coordinateRow7, coordinateRow8],
       ![coordinateRow91, coordinateRow46, coordinateRow98, coordinateRow12, coordinateRow13, coordinateRow99, coordinateRow37, coordinateRow23, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex56 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow89, coordinateRow3, coordinateRow4, coordinateRow77, coordinateRow21, coordinateRow24, coordinateRow8],
       ![coordinateRow91, coordinateRow46, coordinateRow98, coordinateRow12, coordinateRow13, coordinateRow99, coordinateRow38, coordinateRow26, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex57 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow89, coordinateRow3, coordinateRow4, coordinateRow77, coordinateRow80, coordinateRow24, coordinateRow8],
       ![coordinateRow91, coordinateRow46, coordinateRow98, coordinateRow12, coordinateRow13, ![(mkRat 1703 3), -299, (mkRat 1703 3), -299, (mkRat (-2197) 3), (mkRat (-2197) 3), (mkRat 403 3), (mkRat 403 3), (mkRat 403 3)], coordinateRow81, coordinateRow40, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex58 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow89, coordinateRow45, coordinateRow3, coordinateRow4, coordinateRow21, coordinateRow7, coordinateRow8],
       ![coordinateRow91, coordinateRow46, coordinateRow100, coordinateRow101, coordinateRow12, coordinateRow13, coordinateRow37, ![(mkRat 2489 6), (mkRat (-437) 2), (mkRat 2489 6), (mkRat 589 6), (mkRat (-2337) 2), (mkRat (-437) 2), (mkRat 589 6), (mkRat 2489 6), (mkRat (-437) 2)], coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex59 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow89, coordinateRow45, coordinateRow3, coordinateRow4, coordinateRow21, coordinateRow24, coordinateRow8],
       ![coordinateRow91, coordinateRow46, coordinateRow100, coordinateRow101, coordinateRow12, coordinateRow13, coordinateRow102, ![(mkRat (-1310) 3), 230, (mkRat (-1310) 3), (mkRat (-310) 3), 1230, 230, (mkRat (-310) 3), (mkRat (-1310) 3), 230], ![(mkRat 917 3), -161, (mkRat 917 3), (mkRat 217 3), -861, -161, (mkRat 217 3), -161, (mkRat 917 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex60 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow89, coordinateRow45, coordinateRow3, coordinateRow4, coordinateRow21, coordinateRow61, coordinateRow24],
       ![coordinateRow91, coordinateRow46, coordinateRow100, coordinateRow60, coordinateRow12, coordinateRow13, coordinateRow102, ![(mkRat (-655) 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-155) 2), (mkRat 1845 2), (mkRat 345 2), (mkRat (-155) 2), (mkRat 345 2), (mkRat (-655) 2)], coordinateRow62], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex61 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow34, coordinateRow77, coordinateRow21, coordinateRow7, coordinateRow8],
       ![coordinateRow91, coordinateRow103, coordinateRow12, coordinateRow13, coordinateRow104, coordinateRow105, coordinateRow37, coordinateRow23, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex62 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow34, coordinateRow77, coordinateRow21, coordinateRow24, coordinateRow8],
       ![coordinateRow91, coordinateRow103, coordinateRow12, coordinateRow13, coordinateRow104, coordinateRow105, coordinateRow38, coordinateRow26, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex63 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow34, coordinateRow77, coordinateRow80, coordinateRow24, coordinateRow8],
       ![coordinateRow91, coordinateRow103, coordinateRow12, coordinateRow13, coordinateRow104, ![0, 0, 0, 0, (mkRat 1300 3), (mkRat 1300 3), (mkRat (-1300) 3), (mkRat 1300 3), (mkRat (-1300) 3)], coordinateRow81, coordinateRow40, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex64 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow34, coordinateRow80, coordinateRow39, coordinateRow24, coordinateRow8],
       ![coordinateRow91, coordinateRow103, coordinateRow12, coordinateRow13, ![393, -207, 393, -207, -207, -207, -207, 393, -207], coordinateRow100, ![0, 0, 0, 0, (mkRat (-1300) 3), (mkRat (-1300) 3), (mkRat 1300 3), (mkRat (-1300) 3), (mkRat 1300 3)], coordinateRow40, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex65 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow133, coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow138],
       ![coordinateRow139, coordinateRow46, coordinateRow60, coordinateRow140, coordinateRow97, coordinateRow141, ![0, 0, 300, -600, 600, 0, -300, -300, 300], coordinateRow142, ![0, 0, (mkRat (-1000) 3), 0, 0, 0, (mkRat 1000 3), (mkRat 1000 3), (mkRat (-1000) 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex66 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow133, coordinateRow134, coordinateRow135, coordinateRow137, coordinateRow143, coordinateRow138],
       ![coordinateRow139, coordinateRow46, coordinateRow60, coordinateRow140, coordinateRow97, ![0, 0, (mkRat 1600 3), (mkRat (-1600) 3), (mkRat 1600 3), 0, (mkRat (-800) 3), 0, 0], coordinateRow142, ![0, 0, -300, 600, -600, 0, 300, 300, -300], coordinateRow40], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex67 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow133, coordinateRow134, coordinateRow136, coordinateRow137, coordinateRow138, coordinateRow144],
       ![coordinateRow139, coordinateRow46, coordinateRow60, coordinateRow140, coordinateRow145, ![0, 0, 0, -600, 600, 0, -300, -600, 600], coordinateRow146, ![0, 0, 0, 0, 0, 0, (mkRat 1000 3), (mkRat 2000 3), (mkRat (-2000) 3)], coordinateRow147], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow133, coordinateRow134, coordinateRow136, coordinateRow137, coordinateRow148, coordinateRow144],
       ![coordinateRow139, coordinateRow46, coordinateRow60, coordinateRow140, coordinateRow145, coordinateRow96, coordinateRow146, ![0, 0, 0, 0, 0, 0, (mkRat (-1600) 3), (mkRat (-3200) 3), (mkRat 3200 3)], ![0, 0, (mkRat (-1700) 3), 0, 0, 0, (mkRat 1700 3), (mkRat 1700 3), (mkRat (-1700) 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow133, coordinateRow134, coordinateRow137, coordinateRow143, coordinateRow138, coordinateRow149],
       ![coordinateRow139, coordinateRow46, coordinateRow60, coordinateRow140, coordinateRow150, coordinateRow142, coordinateRow151, coordinateRow40, ![0, 0, -700, 700, -700, 0, 350, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow133, coordinateRow134, coordinateRow137, coordinateRow138, coordinateRow149, coordinateRow144],
       ![coordinateRow139, coordinateRow46, coordinateRow60, coordinateRow140, coordinateRow150, coordinateRow146, coordinateRow40, ![0, 0, 0, 700, -700, 0, 350, 700, -700], coordinateRow147], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow133, coordinateRow134, coordinateRow152, coordinateRow135, coordinateRow136, coordinateRow137],
       ![coordinateRow139, coordinateRow46, coordinateRow60, coordinateRow153, coordinateRow97, ![0, 0, 400, 0, 0, 0, -400, -400, 400], coordinateRow141, coordinateRow96, coordinateRow142], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow133, coordinateRow134, coordinateRow152, coordinateRow136, coordinateRow137, coordinateRow154],
       ![coordinateRow139, coordinateRow46, coordinateRow60, coordinateRow153, coordinateRow97, ![0, 0, 800, 0, 0, 0, -400, 0, 0], coordinateRow96, coordinateRow146, ![0, 0, -300, 0, 0, 0, 0, -300, 300]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex73 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow133, coordinateRow134, coordinateRow136, coordinateRow137, coordinateRow154, coordinateRow148],
       ![coordinateRow139, coordinateRow46, coordinateRow60, coordinateRow153, ![0, 0, (mkRat 1900 3), (mkRat 1900 3), 0, 0, (mkRat (-1900) 3), 0, 0], coordinateRow96, coordinateRow146, ![0, 0, 300, 0, 0, 0, -300, -300, 300], ![0, 0, (mkRat (-3200) 3), 0, 0, 0, (mkRat 1600 3), 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow133, coordinateRow136, coordinateRow137, coordinateRow154, coordinateRow138, coordinateRow144],
       ![coordinateRow139, coordinateRow46, coordinateRow60, coordinateRow155, ![0, 0, 0, 0, 600, 0, -300, 0, 0], coordinateRow146, coordinateRow156, ![0, 0, 0, (mkRat (-2000) 3), 0, 0, (mkRat 1000 3), 0, 0], coordinateRow157], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow133, coordinateRow136, coordinateRow137, coordinateRow154, coordinateRow148, coordinateRow144],
       ![coordinateRow139, coordinateRow46, coordinateRow60, coordinateRow155, coordinateRow96, coordinateRow146, coordinateRow156, ![0, 0, 0, (mkRat 3200 3), 0, 0, (mkRat (-1600) 3), 0, 0], ![0, 0, (mkRat (-1700) 3), (mkRat (-1700) 3), 0, 0, (mkRat 1700 3), 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow133, coordinateRow158, coordinateRow137, coordinateRow143, coordinateRow138, coordinateRow149],
       ![coordinateRow139, coordinateRow46, coordinateRow55, coordinateRow140, coordinateRow159, coordinateRow142, coordinateRow151, coordinateRow40, coordinateRow160], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex77 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow133, coordinateRow158, coordinateRow137, coordinateRow138, coordinateRow149, coordinateRow144],
       ![coordinateRow139, coordinateRow46, coordinateRow55, coordinateRow140, coordinateRow159, coordinateRow146, coordinateRow40, coordinateRow161, coordinateRow147], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex78 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow133, coordinateRow158, coordinateRow137, coordinateRow154, coordinateRow138, coordinateRow144],
       ![coordinateRow139, coordinateRow46, coordinateRow55, coordinateRow155, coordinateRow159, coordinateRow146, coordinateRow156, coordinateRow40, coordinateRow157], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex79 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow130, coordinateRow131, coordinateRow162, coordinateRow133, coordinateRow158, coordinateRow137, coordinateRow143, coordinateRow138, coordinateRow149],
       ![coordinateRow139, coordinateRow63, coordinateRow163, coordinateRow140, coordinateRow164, coordinateRow142, coordinateRow151, coordinateRow40, coordinateRow160], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 9-atom cover, part 23. -/
noncomputable def quadratureSimplex80 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow130, coordinateRow131, coordinateRow162, coordinateRow133, coordinateRow158, coordinateRow137, coordinateRow138, coordinateRow149, coordinateRow144],
       ![coordinateRow139, coordinateRow63, coordinateRow163, coordinateRow140, coordinateRow164, coordinateRow146, coordinateRow40, coordinateRow161, coordinateRow147], 0, []⟩

end LeanGoldbach.CubeRootNinePolytopePart23
