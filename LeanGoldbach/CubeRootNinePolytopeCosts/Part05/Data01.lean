/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootNinePolytopePart05

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 5 (vector 0). -/
noncomputable def coordinateRow0 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 27 100), (mkRat 27 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 5 (vector 1). -/
noncomputable def coordinateRow1 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 89 2200), (mkRat 83 1100), (mkRat 51 440), (mkRat 51 440), (mkRat 593 2200), (mkRat 593 2200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 5 (vector 2). -/
noncomputable def coordinateRow2 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 43 550), (mkRat 51 440), (mkRat 51 440), (mkRat 593 2200), (mkRat 593 2200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 5 (vector 3). -/
noncomputable def coordinateRow3 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 161 600), (mkRat 163 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 5 (vector 4). -/
noncomputable def coordinateRow4 : Fin 9 → ℚ := ![(mkRat 5 136), (mkRat 131 3400), (mkRat 131 3400), (mkRat 131 3400), (mkRat 131 1700), (mkRat 393 3400), (mkRat 393 3400), (mkRat 917 3400), (mkRat 917 3400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 5 (vector 5). -/
noncomputable def coordinateRow5 : Fin 9 → ℚ := ![(mkRat 37 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 39 500), (mkRat 23 200), (mkRat 23 200), (mkRat 269 1000), (mkRat 269 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 5 (vector 6). -/
noncomputable def coordinateRow6 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 29 760), (mkRat 151 3800), (mkRat 151 3800), (mkRat 37 475), (mkRat 87 760), (mkRat 87 760), (mkRat 1021 3800), (mkRat 1021 3800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 5 (vector 7). -/
noncomputable def coordinateRow7 : Fin 9 → ℚ := ![(mkRat 53 1400), (mkRat 53 1400), (mkRat 11 280), (mkRat 11 280), (mkRat 27 350), (mkRat 159 1400), (mkRat 163 1400), (mkRat 377 1400), (mkRat 377 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 5 (vector 8). -/
noncomputable def coordinateRow8 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 79 2000), (mkRat 79 2000), (mkRat 19 250), (mkRat 57 500), (mkRat 117 1000), (mkRat 269 1000), (mkRat 269 1000)]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow9 : Fin 9 → ℚ := ![393, 393, -207, -207, -207, -207, -207, 393, -207]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow10 : Fin 9 → ℚ := ![0, 0, (mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow11 : Fin 9 → ℚ := ![(mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2)]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow12 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, -300, 300]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow13 : Fin 9 → ℚ := ![(mkRat (-5627) 6), (mkRat (-5627) 6), (mkRat 4573 6), (mkRat (-2227) 6), (mkRat (-2227) 6), (mkRat 391 2), (mkRat (-2227) 6), (mkRat 391 2), (mkRat 391 2)]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow14 : Fin 9 → ℚ := ![(mkRat 655 2), (mkRat 2655 2), (mkRat (-1345) 2), (mkRat 655 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2)]
/-- Rational coefficient vector 15 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow15 : Fin 9 → ℚ := ![0, (mkRat (-1900) 3), (mkRat 1900 3), 0, 0, (mkRat 950 3), (mkRat (-950) 3), 0, 0]
/-- Rational coefficient vector 16 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow16 : Fin 9 → ℚ := ![(mkRat (-917) 2), (mkRat (-917) 2), (mkRat (-917) 2), (mkRat 483 2), (mkRat 483 2), (mkRat (-1617) 2), (mkRat (-217) 2), (mkRat 483 2), (mkRat 483 2)]
/-- Rational coefficient vector 17 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow17 : Fin 9 → ℚ := ![(mkRat 1310 3), (mkRat 1310 3), (mkRat 1310 3), -230, -230, (mkRat 1310 3), (mkRat 1310 3), -230, -230]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 5 (vector 18). -/
noncomputable def coordinateRow18 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 1 25), (mkRat 1 25), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 161 600), (mkRat 161 600)]
/-- Rational coefficient vector 19 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow19 : Fin 9 → ℚ := ![(mkRat (-2489) 6), (mkRat (-6289) 6), (mkRat 437 2), (mkRat 437 2), (mkRat 437 2), (mkRat (-2489) 6), (mkRat (-2489) 6), (mkRat 437 2), (mkRat 437 2)]
/-- Rational coefficient vector 20 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow20 : Fin 9 → ℚ := ![393, 393, 393, -207, -207, 693, 93, -207, -207]
/-- Rational coefficient vector 21 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow21 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 5 (vector 22). -/
noncomputable def coordinateRow22 : Fin 9 → ℚ := ![(mkRat 59 1600), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 183 1600), (mkRat 93 800), (mkRat 431 1600), (mkRat 431 1600)]
/-- Rational coefficient vector 23 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow23 : Fin 9 → ℚ := ![(mkRat 655 2), (mkRat 655 2), (mkRat 655 2), (mkRat 655 2), (mkRat 655 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2)]
/-- Rational coefficient vector 24 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow24 : Fin 9 → ℚ := ![0, (mkRat 3200 3), (mkRat (-3200) 3), 0, 0, (mkRat (-1600) 3), (mkRat 1600 3), 0, 0]
/-- Rational coefficient vector 25 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow25 : Fin 9 → ℚ := ![(mkRat (-917) 2), (mkRat (-2317) 2), (mkRat 483 2), (mkRat 483 2), (mkRat 483 2), (mkRat (-917) 2), (mkRat (-917) 2), (mkRat 483 2), (mkRat 483 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 5 (vector 26). -/
noncomputable def coordinateRow26 : Fin 9 → ℚ := ![(mkRat 37 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 19 250), (mkRat 23 200), (mkRat 117 1000), (mkRat 269 1000), (mkRat 269 1000)]
/-- Rational coefficient vector 27 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow27 : Fin 9 → ℚ := ![(mkRat (-1048) 3), 184, (mkRat (-2648) 3), 184, 184, (mkRat (-2648) 3), 184, 184, 184]
/-- Rational coefficient vector 28 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow28 : Fin 9 → ℚ := ![(mkRat 655 2), (mkRat 1655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2)]
/-- Rational coefficient vector 29 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow29 : Fin 9 → ℚ := ![0, (mkRat (-2000) 3), (mkRat 2000 3), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 5 (vector 30). -/
noncomputable def coordinateRow30 : Fin 9 → ℚ := ![(mkRat 13 350), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 107 1400), (mkRat 81 700), (mkRat 81 700), (mkRat 47 175), (mkRat 47 175)]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow31 : Fin 9 → ℚ := ![0, 500, -500, 500, 500, -500, 0, 0, 0]
/-- Rational coefficient vector 32 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow32 : Fin 9 → ℚ := ![(mkRat 917 3), (mkRat 2317 3), -161, -161, -161, (mkRat 917 3), (mkRat 917 3), -161, -161]
/-- Rational coefficient vector 33 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow33 : Fin 9 → ℚ := ![0, -600, 600, 0, 0, 300, -300, 0, 0]
/-- Rational coefficient vector 34 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow34 : Fin 9 → ℚ := ![(mkRat 917 3), -161, (mkRat 2317 3), -161, -161, (mkRat 2317 3), -161, -161, -161]
/-- Rational coefficient vector 35 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow35 : Fin 9 → ℚ := ![0, 1000, -1000, 0, 0, -500, 500, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 5 (vector 36). -/
noncomputable def coordinateRow36 : Fin 9 → ℚ := ![(mkRat 173 4600), (mkRat 173 4600), (mkRat 179 4600), (mkRat 179 4600), (mkRat 44 575), (mkRat 531 4600), (mkRat 531 4600), (mkRat 1241 4600), (mkRat 1241 4600)]
/-- Rational coefficient vector 37 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow37 : Fin 9 → ℚ := ![(mkRat (-1700) 3), (mkRat 1700 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 38 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow38 : Fin 9 → ℚ := ![(mkRat (-3013) 12), (mkRat (-4071) 4), (mkRat 6187 12), (mkRat (-3013) 12), (mkRat (-3013) 12), (mkRat 529 4), (mkRat (-3013) 12), (mkRat 529 4), (mkRat 529 4)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 5 (vector 39). -/
noncomputable def coordinateRow39 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 43 1100), (mkRat 43 1100), (mkRat 83 1100), (mkRat 51 440), (mkRat 51 440), (mkRat 593 2200), (mkRat 593 2200)]
/-- Rational coefficient vector 40 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow40 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 5 (vector 41). -/
noncomputable def coordinateRow41 : Fin 9 → ℚ := ![(mkRat 59 1600), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 121 1600), (mkRat 93 800), (mkRat 93 800), (mkRat 431 1600), (mkRat 431 1600)]
/-- Rational coefficient vector 42 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow42 : Fin 9 → ℚ := ![(mkRat (-5627) 6), (mkRat (-2227) 6), (mkRat 391 2), (mkRat 391 2), (mkRat 391 2), (mkRat (-2227) 6), (mkRat (-2227) 6), (mkRat 391 2), (mkRat 391 2)]
/-- Rational coefficient vector 43 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow43 : Fin 9 → ℚ := ![0, (mkRat (-1600) 3), (mkRat 1600 3), (mkRat (-1600) 3), (mkRat (-1600) 3), (mkRat 1600 3), 0, 0, 0]
/-- Rational coefficient vector 44 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow44 : Fin 9 → ℚ := ![(mkRat 917 3), 1239, (mkRat (-1883) 3), (mkRat 917 3), (mkRat 917 3), -161, (mkRat 917 3), -161, -161]
/-- Rational coefficient vector 45 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow45 : Fin 9 → ℚ := ![(mkRat 917 3), (mkRat 917 3), (mkRat 917 3), (mkRat 917 3), (mkRat 917 3), (mkRat 917 3), -161, -161, -161]
/-- Rational coefficient vector 46 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow46 : Fin 9 → ℚ := ![(mkRat (-1441) 6), (mkRat (-1947) 2), (mkRat 2959 6), (mkRat (-1441) 6), (mkRat (-1441) 6), (mkRat 253 2), (mkRat (-1441) 6), (mkRat 253 2), (mkRat 253 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 5 (vector 47). -/
noncomputable def coordinateRow47 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 159 1400), (mkRat 159 1400), (mkRat 373 1400), (mkRat 379 1400)]
/-- Rational coefficient vector 48 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow48 : Fin 9 → ℚ := ![(mkRat (-993) 2), (mkRat (-993) 2), (mkRat 807 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 807 2)]
/-- Rational coefficient vector 49 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow49 : Fin 9 → ℚ := ![(mkRat 2317 6), (mkRat 2317 6), (mkRat (-1883) 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2)]
/-- Rational coefficient vector 50 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow50 : Fin 9 → ℚ := ![-500, 500, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 51 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow51 : Fin 9 → ℚ := ![-500, -500, 1000, 0, 0, 500, -500, 0, 0]
/-- Rational coefficient vector 52 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow52 : Fin 9 → ℚ := ![(mkRat (-1655) 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat 345 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 5 (vector 53). -/
noncomputable def coordinateRow53 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 9 80), (mkRat 93 800), (mkRat 107 400), (mkRat 217 800)]
/-- Rational coefficient vector 54 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow54 : Fin 9 → ℚ := ![(mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2)]
/-- Rational coefficient vector 55 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow55 : Fin 9 → ℚ := ![(mkRat 800 3), (mkRat 800 3), (mkRat (-1600) 3), 0, 0, (mkRat (-800) 3), (mkRat 800 3), 0, 0]
/-- Rational coefficient vector 56 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow56 : Fin 9 → ℚ := ![(mkRat (-1600) 3), (mkRat 1600 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 57 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow57 : Fin 9 → ℚ := ![(mkRat (-2648) 3), (mkRat (-1048) 3), 184, 184, 184, (mkRat (-1048) 3), (mkRat (-1048) 3), 184, 184]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 5 (vector 58). -/
noncomputable def coordinateRow58 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 2 25), (mkRat 23 200), (mkRat 23 200), (mkRat 161 600), (mkRat 161 600)]
/-- Rational coefficient vector 59 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow59 : Fin 9 → ℚ := ![(mkRat (-1100) 3), (mkRat (-2200) 3), (mkRat 1100 3), (mkRat (-1100) 3), 0, (mkRat 1100 3), 0, (mkRat (-1100) 3), (mkRat 1100 3)]
/-- Rational coefficient vector 60 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow60 : Fin 9 → ℚ := ![(mkRat 993 2), (mkRat 993 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-807) 2)]
/-- Rational coefficient vector 61 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow61 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-700) 3), (mkRat 700 3)]
/-- Rational coefficient vector 62 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow62 : Fin 9 → ℚ := ![(mkRat (-700) 3), (mkRat (-700) 3), (mkRat 1400 3), 0, 0, (mkRat 700 3), (mkRat (-700) 3), (mkRat (-700) 3), (mkRat 700 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 5 (vector 63). -/
noncomputable def coordinateRow63 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 93 800), (mkRat 93 800), (mkRat 107 400), (mkRat 107 400)]
/-- Rational coefficient vector 64 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow64 : Fin 9 → ℚ := ![0, 300, -300, 300, 300, -300, 0, 300, -300]
/-- Rational coefficient vector 65 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow65 : Fin 9 → ℚ := ![(mkRat 1324 3), (mkRat 524 3), -92, -92, -92, (mkRat 524 3), (mkRat 524 3), -92, -92]
/-- Rational coefficient vector 66 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow66 : Fin 9 → ℚ := ![(mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 67 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow67 : Fin 9 → ℚ := ![(mkRat (-1400) 3), (mkRat (-1400) 3), (mkRat 2800 3), 0, 0, (mkRat 1400 3), (mkRat (-1400) 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 5 (vector 68). -/
noncomputable def coordinateRow68 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 200), (mkRat 71 600), (mkRat 161 600), (mkRat 161 600)]
/-- Rational coefficient vector 69 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow69 : Fin 9 → ℚ := ![(mkRat 524 3), -92, (mkRat 1324 3), -92, -92, (mkRat 1324 3), -92, -92, -92]
/-- Rational coefficient vector 70 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow70 : Fin 9 → ℚ := ![300, 300, -600, 0, 0, -300, 300, 0, 0]
/-- Rational coefficient vector 71 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow71 : Fin 9 → ℚ := ![(mkRat 917 6), (mkRat (-161) 2), (mkRat 2317 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 2317 6), (mkRat (-161) 2), (mkRat (-1883) 6), (mkRat 917 6)]
/-- Rational coefficient vector 72 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow72 : Fin 9 → ℚ := ![(mkRat (-524) 3), 92, (mkRat (-1324) 3), 92, 92, (mkRat (-1324) 3), 92, 92, 92]
/-- Rational coefficient vector 73 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow73 : Fin 9 → ℚ := ![(mkRat 993 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 5 (vector 74). -/
noncomputable def coordinateRow74 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 79 1000), (mkRat 57 500), (mkRat 117 1000), (mkRat 269 1000), (mkRat 269 1000)]
/-- Rational coefficient vector 75 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow75 : Fin 9 → ℚ := ![(mkRat 1000 3), (mkRat 1000 3), (mkRat (-2000) 3), 0, 0, (mkRat (-1000) 3), (mkRat 1000 3), (mkRat 1000 3), (mkRat (-1000) 3)]
/-- Rational coefficient vector 76 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow76 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3)]
/-- Rational coefficient vector 77 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow77 : Fin 9 → ℚ := ![(mkRat (-655) 3), 115, (mkRat (-1655) 3), 115, 115, (mkRat (-1655) 3), 115, (mkRat 1345 3), (mkRat (-655) 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 5 (vector 78). -/
noncomputable def coordinateRow78 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 117 1000), (mkRat 117 1000), (mkRat 269 1000), (mkRat 269 1000)]
/-- Rational coefficient vector 79 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow79 : Fin 9 → ℚ := ![(mkRat (-1100) 3), (mkRat (-1100) 3), 0, 0, (mkRat 1100 3), 0, 0, 0, 0]
/-- Rational coefficient vector 80 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow80 : Fin 9 → ℚ := ![(mkRat 1655 3), (mkRat 655 3), -115, -115, -115, (mkRat 655 3), (mkRat 655 3), -115, -115]
/-- Rational coefficient vector 81 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow81 : Fin 9 → ℚ := ![(mkRat (-2648) 3), (mkRat (-2648) 3), (mkRat 2152 3), (mkRat (-1048) 3), (mkRat (-1048) 3), 184, (mkRat (-1048) 3), 184, 184]
/-- Rational coefficient vector 82 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow82 : Fin 9 → ℚ := ![0, (mkRat (-1000) 3), (mkRat 1000 3), (mkRat (-1000) 3), (mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0]
/-- Rational coefficient vector 83 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow83 : Fin 9 → ℚ := ![(mkRat 1324 3), (mkRat 1324 3), (mkRat (-1076) 3), (mkRat 524 3), (mkRat 524 3), -92, (mkRat 524 3), -92, -92]
/-- Rational coefficient vector 84 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow84 : Fin 9 → ℚ := ![(mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, -92]
/-- Rational coefficient vector 85 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow85 : Fin 9 → ℚ := ![0, -300, 300, -300, -300, 300, 0, -300, 300]
/-- Rational coefficient vector 86 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow86 : Fin 9 → ℚ := ![0, (mkRat 700 3), (mkRat (-700) 3), (mkRat 700 3), (mkRat 700 3), (mkRat (-700) 3), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 5 (vector 87). -/
noncomputable def coordinateRow87 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 1 24), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 161 600), (mkRat 161 600)]
/-- Rational coefficient vector 88 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow88 : Fin 9 → ℚ := ![(mkRat (-1100) 3), (mkRat (-2200) 3), 0, 0, 0, (mkRat 1100 3), 0, (mkRat (-1100) 3), (mkRat 1100 3)]
/-- Rational coefficient vector 89 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow89 : Fin 9 → ℚ := ![300, 600, -300, 300, 0, -300, 0, 300, -300]
/-- Rational coefficient vector 90 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow90 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 91 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow91 : Fin 9 → ℚ := ![-300, -300, 0, 0, 300, 0, 0, 0, 0]
/-- Rational coefficient vector 92 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow92 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat (-807) 2), (mkRat 993 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 993 2), (mkRat (-207) 2), (mkRat (-807) 2), (mkRat 393 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 5 (vector 93). -/
noncomputable def coordinateRow93 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 41 1000), (mkRat 19 250), (mkRat 57 500), (mkRat 117 1000), (mkRat 269 1000), (mkRat 269 1000)]
/-- Rational coefficient vector 94 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow94 : Fin 9 → ℚ := ![115, (mkRat 1345 3), (mkRat (-1655) 3), 115, (mkRat (-655) 3), (mkRat (-1655) 3), 115, (mkRat 1345 3), (mkRat (-655) 3)]
/-- Rational coefficient vector 95 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow95 : Fin 9 → ℚ := ![(mkRat 655 3), -115, -115, -115, (mkRat 655 3), (mkRat 655 3), (mkRat 655 3), -115, -115]
/-- Rational coefficient vector 96 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow96 : Fin 9 → ℚ := ![(mkRat (-1000) 3), (mkRat (-1000) 3), 0, 0, (mkRat 1000 3), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 5 (vector 97). -/
noncomputable def coordinateRow97 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 159 1400), (mkRat 159 1400), (mkRat 47 175), (mkRat 47 175)]
/-- Rational coefficient vector 98 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow98 : Fin 9 → ℚ := ![93, -207, -207, -207, -207, 93, -207, 93, 93]
/-- Rational coefficient vector 99 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow99 : Fin 9 → ℚ := ![(mkRat 700 3), (mkRat 1400 3), 0, 0, 0, (mkRat (-700) 3), 0, (mkRat 700 3), (mkRat (-700) 3)]
/-- Rational coefficient vector 100 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow100 : Fin 9 → ℚ := ![0, 0, -300, 300, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 101 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow101 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 993 2), (mkRat (-207) 2), (mkRat (-807) 2), (mkRat 393 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 5 (vector 102). -/
noncomputable def coordinateRow102 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 19 250), (mkRat 113 1000), (mkRat 117 1000), (mkRat 269 1000), (mkRat 269 1000)]
/-- Rational coefficient vector 103 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow103 : Fin 9 → ℚ := ![(mkRat (-700) 3), 0, 0, 0, (mkRat 1400 3), (mkRat (-700) 3), 0, (mkRat 700 3), (mkRat (-700) 3)]
/-- Rational coefficient vector 104 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow104 : Fin 9 → ℚ := ![(mkRat 524 3), -92, -92, -92, (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92]
/-- Rational coefficient vector 105 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow105 : Fin 9 → ℚ := ![600, 0, 600, 0, -600, 300, -300, 0, 0]
/-- Rational coefficient vector 106 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow106 : Fin 9 → ℚ := ![(mkRat (-2000) 3), (mkRat (-2000) 3), 0, 0, (mkRat 2000 3), (mkRat (-1000) 3), (mkRat 1000 3), 0, 0]
/-- Rational coefficient vector 107 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow107 : Fin 9 → ℚ := ![500, 500, 0, 0, -500, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 5 (vector 108). -/
noncomputable def coordinateRow108 : Fin 9 → ℚ := ![(mkRat 103 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 297 2600), (mkRat 297 2600), (mkRat 697 2600), (mkRat 697 2600)]
/-- Rational coefficient vector 109 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow109 : Fin 9 → ℚ := ![0, -600, 600, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 110 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow110 : Fin 9 → ℚ := ![(mkRat 1300 3), (mkRat 1300 3), 0, 0, (mkRat (-1300) 3), (mkRat 650 3), (mkRat (-650) 3), 0, 0]
/-- Rational coefficient vector 111 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow111 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -250, 250, 0, 0]
/-- Rational coefficient vector 112 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow112 : Fin 9 → ℚ := ![(mkRat 1400 3), (mkRat 1400 3), (mkRat 2800 3), 0, (mkRat (-2800) 3), (mkRat 1400 3), (mkRat (-1400) 3), 0, 0]
/-- Rational coefficient vector 113 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow113 : Fin 9 → ℚ := ![-1000, 0, -1000, 0, 1000, -500, 500, 0, 0]
/-- Rational coefficient vector 114 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow114 : Fin 9 → ℚ := ![(mkRat 1324 3), (mkRat 524 3), (mkRat 1324 3), -92, (mkRat (-1076) 3), (mkRat 1324 3), -92, -92, -92]
/-- Rational coefficient vector 115 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow115 : Fin 9 → ℚ := ![-300, -300, -600, 0, 600, -300, 300, 0, 0]
/-- Rational coefficient vector 116 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow116 : Fin 9 → ℚ := ![(mkRat 2317 6), (mkRat 917 6), (mkRat 2317 6), (mkRat (-161) 2), (mkRat (-1883) 6), (mkRat 2317 6), (mkRat (-161) 2), (mkRat (-1883) 6), (mkRat 917 6)]
/-- Rational coefficient vector 117 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow117 : Fin 9 → ℚ := ![(mkRat (-1324) 3), (mkRat (-524) 3), (mkRat (-1324) 3), 92, (mkRat 1076 3), (mkRat (-1324) 3), 92, 92, 92]
/-- Rational coefficient vector 118 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow118 : Fin 9 → ℚ := ![(mkRat (-1655) 3), (mkRat (-655) 3), (mkRat (-1655) 3), 115, (mkRat 1345 3), (mkRat (-1655) 3), 115, (mkRat 1345 3), (mkRat (-655) 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 5 (vector 119). -/
noncomputable def coordinateRow119 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 9 80), (mkRat 93 800), (mkRat 431 1600), (mkRat 431 1600)]
/-- Rational coefficient vector 120 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow120 : Fin 9 → ℚ := ![92, (mkRat 1076 3), (mkRat (-524) 3), (mkRat (-524) 3), (mkRat (-524) 3), (mkRat (-1324) 3), 92, (mkRat 1076 3), (mkRat (-524) 3)]
/-- Rational coefficient vector 121 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow121 : Fin 9 → ℚ := ![0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 122 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow122 : Fin 9 → ℚ := ![-207, -207, -207, -207, 393, -207, -207, 393, -207]
/-- Rational coefficient vector 123 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow123 : Fin 9 → ℚ := ![184, 184, (mkRat 2152 3), (mkRat (-1048) 3), -1416, 184, (mkRat (-1048) 3), 184, 184]
/-- Rational coefficient vector 124 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow124 : Fin 9 → ℚ := ![(mkRat (-1883) 3), (mkRat 917 3), (mkRat (-1883) 3), (mkRat 917 3), 1239, -161, (mkRat 917 3), -161, -161]
/-- Rational coefficient vector 125 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow125 : Fin 9 → ℚ := ![(mkRat 2959 6), (mkRat (-1441) 6), (mkRat 2959 6), (mkRat (-1441) 6), (mkRat (-1947) 2), (mkRat 253 2), (mkRat (-1441) 6), (mkRat 253 2), (mkRat 253 2)]
/-- Rational coefficient vector 126 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow126 : Fin 9 → ℚ := ![(mkRat 1000 3), 0, (mkRat 1000 3), (mkRat (-1000) 3), (mkRat (-2000) 3), (mkRat 1000 3), 0, 0, 0]
/-- Rational coefficient vector 127 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow127 : Fin 9 → ℚ := ![-92, -92, (mkRat (-1076) 3), (mkRat 524 3), 708, -92, (mkRat 524 3), -92, -92]
/-- Rational coefficient vector 128 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow128 : Fin 9 → ℚ := ![300, 0, 300, -300, -600, 300, 0, -300, 300]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow129 : Fin 9 → ℚ := ![(mkRat (-700) 3), 0, (mkRat (-700) 3), (mkRat 700 3), (mkRat 1400 3), (mkRat (-700) 3), 0, 0, 0]
/-- Rational coefficient vector 130 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow130 : Fin 9 → ℚ := ![(mkRat 1100 3), 0, 0, 0, (mkRat (-2200) 3), (mkRat 1100 3), 0, (mkRat (-1100) 3), (mkRat 1100 3)]
/-- Rational coefficient vector 131 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow131 : Fin 9 → ℚ := ![-300, 0, -300, 300, 600, -300, 0, 300, -300]
/-- Rational coefficient vector 132 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow132 : Fin 9 → ℚ := ![0, 2, -2, 0, 0, -1, 1, 0, 0]
/-- Rational coefficient vector 133 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow133 : Fin 9 → ℚ := ![331, 331, -269, 131, 131, -69, 131, 131, -269]
/-- Rational coefficient vector 134 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow134 : Fin 9 → ℚ := ![331, 331, -269, 131, 131, -69, 131, -69, -69]
/-- Rational coefficient vector 135 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow135 : Fin 9 → ℚ := ![-131, -531, 269, -131, -131, 69, -131, 69, 69]
/-- Rational coefficient vector 136 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow136 : Fin 9 → ℚ := ![1, 2, -1, 1, 0, -1, 0, 1, -1]
/-- Rational coefficient vector 137 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow137 : Fin 9 → ℚ := ![1, 2, 0, 0, 0, -1, 0, 1, -1]
/-- Rational coefficient vector 138 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow138 : Fin 9 → ℚ := ![1, 1, -2, 0, 0, -1, 1, 0, 0]
/-- Rational coefficient vector 139 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow139 : Fin 9 → ℚ := ![1, 1, -2, 0, 0, -1, 1, 1, -1]
/-- Rational coefficient vector 140 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow140 : Fin 9 → ℚ := ![69, 269, -331, 69, -131, -331, 69, 269, -131]
/-- Rational coefficient vector 141 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow141 : Fin 9 → ℚ := ![69, 269, -131, -131, -131, -331, 69, 269, -131]
/-- Rational coefficient vector 142 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow142 : Fin 9 → ℚ := ![131, -69, 331, -69, -69, 331, -69, -69, -69]
/-- Rational coefficient vector 143 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow143 : Fin 9 → ℚ := ![0, -1, 1, -1, -1, 1, 0, 0, 0]
/-- Rational coefficient vector 144 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow144 : Fin 9 → ℚ := ![0, -1, 1, -1, -1, 1, 0, -1, 1]
/-- Rational coefficient vector 145 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow145 : Fin 9 → ℚ := ![-131, 69, -331, 69, 69, -331, 69, 269, -131]
/-- Rational coefficient vector 146 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow146 : Fin 9 → ℚ := ![-1, 0, -1, 1, 2, -1, 0, 0, 0]
/-- Rational coefficient vector 147 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow147 : Fin 9 → ℚ := ![-69, -69, -269, 131, 531, -69, 131, -69, -69]
/-- Rational coefficient vector 148 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow148 : Fin 9 → ℚ := ![269, -131, 269, -131, -531, 69, -131, 69, 69]
/-- Rational coefficient vector 149 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow149 : Fin 9 → ℚ := ![1, 0, 0, 0, -2, 1, 0, -1, 1]
/-- Rational coefficient vector 150 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow150 : Fin 9 → ℚ := ![-1, 0, -1, 1, 2, -1, 0, 1, -1]
/-- Rational coefficient vector 151 for linear forms on the atom exponents in the 9-atom cover, part 5. -/
noncomputable def coordinateRow151 : Fin 9 → ℚ := ![-331, -131, -331, 69, 269, -331, 69, 269, -131]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex0 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow15, coordinateRow16, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex1 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow19, coordinateRow20, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex2 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow22, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow23, coordinateRow24, coordinateRow25, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex3 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow22, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow23, coordinateRow27, coordinateRow28, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex4 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow30, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow31, coordinateRow32, coordinateRow33, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex5 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow30, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow31, coordinateRow34, coordinateRow35, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex6 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow36, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow37, coordinateRow38, ![(mkRat 2489 12), (mkRat 2489 12), (mkRat 2489 12), (mkRat 2489 12), (mkRat 2489 12), (mkRat 2489 12), (mkRat (-437) 4), (mkRat (-437) 4), (mkRat (-437) 4)], coordinateRow16, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex7 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow36, coordinateRow6, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow37, coordinateRow38, ![(mkRat (-2489) 12), (mkRat (-2489) 12), (mkRat (-2489) 12), (mkRat 5111 12), (mkRat 5111 12), (mkRat (-6289) 12), (mkRat (-2489) 12), (mkRat 437 4), (mkRat 437 4)], coordinateRow20, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex8 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow36, coordinateRow39, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow37, ![(mkRat (-3013) 6), (mkRat (-7613) 6), (mkRat 529 2), (mkRat 529 2), (mkRat 529 2), (mkRat (-3013) 6), (mkRat (-3013) 6), (mkRat 529 2), (mkRat 529 2)], ![(mkRat 1441 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-2959) 6), (mkRat (-2959) 6), (mkRat 3641 6), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2)], coordinateRow40, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex9 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow41, coordinateRow30, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow42, coordinateRow43, coordinateRow44, coordinateRow33, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex10 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow41, coordinateRow30, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow42, coordinateRow43, coordinateRow45, coordinateRow35, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex11 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow41, coordinateRow39, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow42, ![(mkRat 1048 3), (mkRat 2648 3), -184, -184, -184, (mkRat 1048 3), (mkRat 1048 3), -184, -184], coordinateRow46, coordinateRow40, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex12 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow48, coordinateRow49, coordinateRow50, coordinateRow15, coordinateRow16, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex13 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow5, coordinateRow6, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow48, coordinateRow49, coordinateRow50, coordinateRow19, coordinateRow20, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex14 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow5, coordinateRow22, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow48, coordinateRow49, coordinateRow51, coordinateRow24, coordinateRow25, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex15 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow5, coordinateRow22, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow48, coordinateRow49, coordinateRow51, coordinateRow27, coordinateRow28, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex16 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow5, coordinateRow30, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow48, coordinateRow49, coordinateRow52, coordinateRow32, coordinateRow33, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex17 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow5, coordinateRow30, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow48, coordinateRow49, coordinateRow52, coordinateRow34, coordinateRow35, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex18 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow53, coordinateRow22, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow48, coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow25, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex19 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow53, coordinateRow22, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow48, coordinateRow54, coordinateRow55, coordinateRow57, coordinateRow28, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex20 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow58, coordinateRow47, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow50, coordinateRow15, coordinateRow16, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex21 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow58, coordinateRow47, coordinateRow5, coordinateRow6, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow50, coordinateRow19, coordinateRow20, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex22 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow58, coordinateRow47, coordinateRow5, coordinateRow22, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow51, coordinateRow24, coordinateRow25, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex23 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow58, coordinateRow47, coordinateRow5, coordinateRow22, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow51, coordinateRow27, coordinateRow28, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex24 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow58, coordinateRow47, coordinateRow5, coordinateRow30, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow52, coordinateRow32, coordinateRow33, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex25 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow58, coordinateRow47, coordinateRow5, coordinateRow30, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow52, coordinateRow34, coordinateRow35, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex26 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow58, coordinateRow47, coordinateRow53, coordinateRow22, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow59, coordinateRow60, coordinateRow62, coordinateRow55, coordinateRow56, coordinateRow25, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex27 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow58, coordinateRow47, coordinateRow53, coordinateRow22, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow59, coordinateRow60, coordinateRow62, coordinateRow55, coordinateRow57, coordinateRow28, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex28 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow58, coordinateRow47, coordinateRow63, coordinateRow30, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow59, coordinateRow64, coordinateRow61, coordinateRow65, coordinateRow66, coordinateRow33, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex29 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow58, coordinateRow47, coordinateRow63, coordinateRow30, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow59, coordinateRow64, coordinateRow61, coordinateRow65, coordinateRow67, coordinateRow35, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex30 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow58, coordinateRow47, coordinateRow63, coordinateRow68, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow59, coordinateRow64, coordinateRow61, coordinateRow69, coordinateRow70, coordinateRow50, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex31 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow58, coordinateRow47, coordinateRow53, coordinateRow68, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow59, coordinateRow64, coordinateRow71, coordinateRow72, coordinateRow73, coordinateRow50, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex32 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow58, coordinateRow74, coordinateRow53, coordinateRow22, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow59, coordinateRow40, coordinateRow75, coordinateRow76, coordinateRow56, coordinateRow25, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex33 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow58, coordinateRow74, coordinateRow53, coordinateRow22, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow59, coordinateRow40, coordinateRow75, coordinateRow76, coordinateRow57, coordinateRow28, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex34 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow58, coordinateRow74, coordinateRow53, coordinateRow68, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow59, coordinateRow40, coordinateRow77, coordinateRow76, coordinateRow73, coordinateRow50, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex35 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow78, coordinateRow41, coordinateRow30, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow79, coordinateRow12, coordinateRow80, coordinateRow81, coordinateRow44, coordinateRow33, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex36 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow78, coordinateRow41, coordinateRow30, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow79, coordinateRow12, coordinateRow80, coordinateRow81, coordinateRow45, coordinateRow35, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex37 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow78, coordinateRow41, coordinateRow39, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow79, coordinateRow12, coordinateRow80, coordinateRow56, coordinateRow46, coordinateRow40, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex38 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow78, coordinateRow63, coordinateRow30, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow79, coordinateRow12, coordinateRow82, coordinateRow83, coordinateRow66, coordinateRow33, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex39 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow78, coordinateRow63, coordinateRow30, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow79, coordinateRow12, coordinateRow82, coordinateRow83, coordinateRow67, coordinateRow35, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex40 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow78, coordinateRow63, coordinateRow68, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow79, coordinateRow12, coordinateRow82, coordinateRow84, coordinateRow70, coordinateRow50, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex41 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow63, coordinateRow30, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow79, coordinateRow85, coordinateRow86, coordinateRow65, coordinateRow66, coordinateRow33, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex42 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow63, coordinateRow30, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow79, coordinateRow85, coordinateRow86, coordinateRow65, coordinateRow67, coordinateRow35, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex43 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow63, coordinateRow68, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow79, coordinateRow85, coordinateRow86, coordinateRow69, coordinateRow70, coordinateRow50, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex44 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow53, coordinateRow68, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow79, coordinateRow85, coordinateRow54, coordinateRow72, coordinateRow73, coordinateRow50, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex45 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow87, coordinateRow58, coordinateRow47, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow88, coordinateRow89, coordinateRow90, coordinateRow61, coordinateRow50, coordinateRow15, coordinateRow16, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex46 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow87, coordinateRow58, coordinateRow47, coordinateRow5, coordinateRow6, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow88, coordinateRow89, coordinateRow90, coordinateRow61, coordinateRow50, coordinateRow19, coordinateRow20, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex47 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow87, coordinateRow58, coordinateRow47, coordinateRow5, coordinateRow22, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow88, coordinateRow89, coordinateRow90, coordinateRow61, coordinateRow51, coordinateRow24, coordinateRow25, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex48 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow87, coordinateRow58, coordinateRow47, coordinateRow5, coordinateRow22, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow88, coordinateRow89, coordinateRow90, coordinateRow61, coordinateRow51, coordinateRow27, coordinateRow28, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex49 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow87, coordinateRow58, coordinateRow47, coordinateRow5, coordinateRow30, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow88, coordinateRow89, coordinateRow90, coordinateRow61, coordinateRow52, coordinateRow32, coordinateRow33, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex50 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow87, coordinateRow58, coordinateRow47, coordinateRow5, coordinateRow30, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow88, coordinateRow89, coordinateRow90, coordinateRow61, coordinateRow52, coordinateRow34, coordinateRow35, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex51 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow87, coordinateRow58, coordinateRow47, coordinateRow53, coordinateRow22, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow88, coordinateRow89, coordinateRow90, coordinateRow62, coordinateRow55, coordinateRow56, coordinateRow25, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex52 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow87, coordinateRow58, coordinateRow47, coordinateRow53, coordinateRow22, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow88, coordinateRow89, coordinateRow90, coordinateRow62, coordinateRow55, coordinateRow57, coordinateRow28, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex53 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow87, coordinateRow58, coordinateRow47, coordinateRow63, coordinateRow30, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow88, coordinateRow89, coordinateRow91, coordinateRow61, coordinateRow65, coordinateRow66, coordinateRow33, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex54 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow87, coordinateRow58, coordinateRow47, coordinateRow63, coordinateRow30, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow88, coordinateRow89, coordinateRow91, coordinateRow61, coordinateRow65, coordinateRow67, coordinateRow35, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex55 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow87, coordinateRow58, coordinateRow47, coordinateRow63, coordinateRow68, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow88, coordinateRow89, coordinateRow91, coordinateRow61, coordinateRow69, coordinateRow70, coordinateRow50, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex56 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow87, coordinateRow58, coordinateRow47, coordinateRow53, coordinateRow68, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow88, coordinateRow89, coordinateRow91, coordinateRow71, coordinateRow72, coordinateRow73, coordinateRow50, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex57 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow87, coordinateRow58, coordinateRow74, coordinateRow53, coordinateRow22, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow88, coordinateRow89, coordinateRow92, coordinateRow75, coordinateRow76, coordinateRow56, coordinateRow25, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex58 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow87, coordinateRow58, coordinateRow74, coordinateRow53, coordinateRow22, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow88, coordinateRow89, coordinateRow92, coordinateRow75, coordinateRow76, coordinateRow57, coordinateRow28, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex59 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow87, coordinateRow58, coordinateRow74, coordinateRow53, coordinateRow68, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow88, coordinateRow89, coordinateRow92, coordinateRow77, coordinateRow76, coordinateRow73, coordinateRow50, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex60 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow87, coordinateRow93, coordinateRow74, coordinateRow53, coordinateRow22, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow88, coordinateRow40, coordinateRow94, coordinateRow95, coordinateRow76, coordinateRow56, coordinateRow25, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex61 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow87, coordinateRow93, coordinateRow74, coordinateRow53, coordinateRow22, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow88, coordinateRow40, coordinateRow94, coordinateRow95, coordinateRow76, coordinateRow57, coordinateRow28, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex62 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow87, coordinateRow93, coordinateRow74, coordinateRow53, coordinateRow68, coordinateRow26, coordinateRow8],
       ![coordinateRow9, coordinateRow88, coordinateRow40, coordinateRow94, coordinateRow96, coordinateRow76, coordinateRow73, coordinateRow50, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex63 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow87, coordinateRow58, coordinateRow47, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow90, coordinateRow61, coordinateRow50, coordinateRow15, coordinateRow16, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex64 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow87, coordinateRow58, coordinateRow47, coordinateRow5, coordinateRow6, coordinateRow18, coordinateRow8],
       ![coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow90, coordinateRow61, coordinateRow50, coordinateRow19, coordinateRow20, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex65 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow87, coordinateRow58, coordinateRow47, coordinateRow5, coordinateRow22, coordinateRow7, coordinateRow8],
       ![coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow90, coordinateRow61, coordinateRow51, coordinateRow24, coordinateRow25, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex66 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow87, coordinateRow58, coordinateRow47, coordinateRow5, coordinateRow22, coordinateRow26, coordinateRow8],
       ![coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow90, coordinateRow61, coordinateRow51, coordinateRow27, coordinateRow28, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex67 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow87, coordinateRow58, coordinateRow47, coordinateRow5, coordinateRow30, coordinateRow18, coordinateRow8],
       ![coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow90, coordinateRow61, coordinateRow52, coordinateRow32, coordinateRow33, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow87, coordinateRow58, coordinateRow47, coordinateRow5, coordinateRow30, coordinateRow26, coordinateRow8],
       ![coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow90, coordinateRow61, coordinateRow52, coordinateRow34, coordinateRow35, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow87, coordinateRow58, coordinateRow47, coordinateRow53, coordinateRow22, coordinateRow7, coordinateRow8],
       ![coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow90, coordinateRow62, coordinateRow55, coordinateRow56, coordinateRow25, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow87, coordinateRow58, coordinateRow47, coordinateRow53, coordinateRow22, coordinateRow26, coordinateRow8],
       ![coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow90, coordinateRow62, coordinateRow55, coordinateRow57, coordinateRow28, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow87, coordinateRow58, coordinateRow47, coordinateRow63, coordinateRow30, coordinateRow18, coordinateRow8],
       ![coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow91, coordinateRow61, coordinateRow65, coordinateRow66, coordinateRow33, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow87, coordinateRow58, coordinateRow47, coordinateRow63, coordinateRow30, coordinateRow26, coordinateRow8],
       ![coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow91, coordinateRow61, coordinateRow65, coordinateRow67, coordinateRow35, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex73 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow87, coordinateRow58, coordinateRow47, coordinateRow63, coordinateRow68, coordinateRow26, coordinateRow8],
       ![coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow91, coordinateRow61, coordinateRow69, coordinateRow70, coordinateRow50, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow87, coordinateRow58, coordinateRow47, coordinateRow53, coordinateRow68, coordinateRow26, coordinateRow8],
       ![coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow91, coordinateRow71, coordinateRow72, coordinateRow73, coordinateRow50, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow87, coordinateRow58, coordinateRow74, coordinateRow53, coordinateRow22, coordinateRow7, coordinateRow8],
       ![coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow92, coordinateRow75, coordinateRow76, coordinateRow56, coordinateRow25, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow87, coordinateRow58, coordinateRow74, coordinateRow53, coordinateRow22, coordinateRow26, coordinateRow8],
       ![coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow92, coordinateRow75, coordinateRow76, coordinateRow57, coordinateRow28, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex77 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow87, coordinateRow58, coordinateRow74, coordinateRow53, coordinateRow68, coordinateRow26, coordinateRow8],
       ![coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow92, coordinateRow77, coordinateRow76, coordinateRow73, coordinateRow50, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex78 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow87, coordinateRow93, coordinateRow74, coordinateRow53, coordinateRow22, coordinateRow7, coordinateRow8],
       ![coordinateRow98, coordinateRow99, coordinateRow101, coordinateRow94, coordinateRow95, coordinateRow76, coordinateRow56, coordinateRow25, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex79 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow87, coordinateRow93, coordinateRow74, coordinateRow53, coordinateRow22, coordinateRow26, coordinateRow8],
       ![coordinateRow98, coordinateRow99, coordinateRow101, coordinateRow94, coordinateRow95, coordinateRow76, coordinateRow57, coordinateRow28, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex80 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow87, coordinateRow93, coordinateRow74, coordinateRow53, coordinateRow68, coordinateRow26, coordinateRow8],
       ![coordinateRow98, coordinateRow99, coordinateRow101, coordinateRow94, coordinateRow96, coordinateRow76, coordinateRow73, coordinateRow50, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex81 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow87, coordinateRow47, coordinateRow63, coordinateRow30, coordinateRow18, coordinateRow8, coordinateRow102],
       ![coordinateRow98, coordinateRow103, coordinateRow100, coordinateRow61, coordinateRow104, coordinateRow66, coordinateRow105, coordinateRow106, coordinateRow107], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex82 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow87, coordinateRow47, coordinateRow63, coordinateRow30, coordinateRow18, coordinateRow108, coordinateRow102],
       ![coordinateRow98, coordinateRow103, coordinateRow100, coordinateRow61, coordinateRow104, coordinateRow66, coordinateRow109, coordinateRow110, coordinateRow111], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex83 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow87, coordinateRow47, coordinateRow63, coordinateRow30, coordinateRow26, coordinateRow8, coordinateRow102],
       ![coordinateRow98, coordinateRow103, coordinateRow100, coordinateRow61, coordinateRow104, coordinateRow112, coordinateRow113, coordinateRow29, coordinateRow107], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex84 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow87, coordinateRow47, coordinateRow63, coordinateRow68, coordinateRow26, coordinateRow8, coordinateRow102],
       ![coordinateRow98, coordinateRow103, coordinateRow100, coordinateRow61, coordinateRow114, coordinateRow115, coordinateRow50, coordinateRow29, coordinateRow107], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex85 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow87, coordinateRow47, coordinateRow53, coordinateRow68, coordinateRow26, coordinateRow8, coordinateRow102],
       ![coordinateRow98, coordinateRow103, coordinateRow100, coordinateRow116, coordinateRow117, coordinateRow90, coordinateRow50, coordinateRow29, coordinateRow107], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex86 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow87, coordinateRow93, coordinateRow53, coordinateRow68, coordinateRow26, coordinateRow8, coordinateRow102],
       ![coordinateRow98, coordinateRow103, ![(mkRat 993 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat 993 2), (mkRat (-207) 2), (mkRat (-807) 2), (mkRat 393 2)], coordinateRow118, coordinateRow76, coordinateRow90, coordinateRow50, coordinateRow29, coordinateRow107], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 87 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex87 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow119, coordinateRow93, coordinateRow74, coordinateRow53, coordinateRow22, coordinateRow7, coordinateRow8],
       ![coordinateRow98, coordinateRow54, coordinateRow120, coordinateRow121, coordinateRow95, coordinateRow76, coordinateRow56, coordinateRow25, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 88 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex88 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow119, coordinateRow93, coordinateRow74, coordinateRow53, coordinateRow22, coordinateRow26, coordinateRow8],
       ![coordinateRow98, coordinateRow54, coordinateRow120, coordinateRow121, coordinateRow95, coordinateRow76, coordinateRow57, coordinateRow28, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 89 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex89 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow119, coordinateRow93, coordinateRow74, coordinateRow53, coordinateRow68, coordinateRow26, coordinateRow8],
       ![coordinateRow98, coordinateRow54, coordinateRow120, coordinateRow121, coordinateRow96, coordinateRow76, coordinateRow73, coordinateRow50, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 90 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex90 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow119, coordinateRow93, coordinateRow53, coordinateRow68, coordinateRow26, coordinateRow8, coordinateRow102],
       ![coordinateRow98, coordinateRow54, ![(mkRat (-1324) 3), (mkRat (-524) 3), (mkRat (-524) 3), (mkRat (-524) 3), (mkRat 1076 3), (mkRat (-1324) 3), 92, (mkRat 1076 3), (mkRat (-524) 3)], coordinateRow121, coordinateRow76, coordinateRow90, coordinateRow50, coordinateRow29, coordinateRow107], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 91 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex91 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow78, coordinateRow41, coordinateRow30, coordinateRow18, coordinateRow8, coordinateRow102],
       ![coordinateRow122, coordinateRow10, coordinateRow12, coordinateRow95, coordinateRow123, coordinateRow124, coordinateRow105, coordinateRow106, coordinateRow107], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 92 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex92 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow78, coordinateRow41, coordinateRow30, coordinateRow18, coordinateRow108, coordinateRow102],
       ![coordinateRow122, coordinateRow10, coordinateRow12, coordinateRow95, coordinateRow123, coordinateRow124, coordinateRow109, coordinateRow110, coordinateRow111], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 93 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex93 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow78, coordinateRow41, coordinateRow30, coordinateRow26, coordinateRow8, coordinateRow102],
       ![coordinateRow122, coordinateRow10, coordinateRow12, coordinateRow95, coordinateRow123, coordinateRow45, coordinateRow113, coordinateRow29, coordinateRow107], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 94 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex94 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow78, coordinateRow41, coordinateRow39, coordinateRow18, coordinateRow8, coordinateRow102],
       ![coordinateRow122, coordinateRow10, coordinateRow12, coordinateRow95, coordinateRow56, coordinateRow125, coordinateRow40, coordinateRow106, coordinateRow107], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 95 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex95 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow78, coordinateRow41, coordinateRow39, coordinateRow18, coordinateRow108, coordinateRow102],
       ![coordinateRow122, coordinateRow10, coordinateRow12, coordinateRow95, coordinateRow56, coordinateRow125, ![(mkRat (-807) 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 1593 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)], coordinateRow110, coordinateRow111], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 96 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex96 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow78, coordinateRow41, coordinateRow39, ![(mkRat 131 3400), (mkRat 131 3400), (mkRat 131 3400), (mkRat 131 3400), (mkRat 32 425), (mkRat 393 3400), (mkRat 393 3400), (mkRat 917 3400), (mkRat 917 3400)], coordinateRow108, coordinateRow102],
       ![coordinateRow122, coordinateRow10, coordinateRow12, coordinateRow95, coordinateRow56, ![0, (mkRat (-2200) 3), (mkRat 2200 3), 0, 0, 0, 0, 0, 0], ![(mkRat 4573 12), (mkRat 4573 12), (mkRat (-2227) 12), (mkRat (-2227) 12), (mkRat (-3009) 4), (mkRat 391 4), (mkRat (-2227) 12), (mkRat 391 4), (mkRat 391 4)], ![(mkRat 1703 12), (mkRat 1703 12), (mkRat 1703 12), (mkRat 1703 12), (mkRat 1703 12), (mkRat 1703 12), (mkRat (-299) 4), (mkRat (-299) 4), (mkRat (-299) 4)], coordinateRow111], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 97 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex97 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow78, coordinateRow63, coordinateRow30, coordinateRow18, coordinateRow8, coordinateRow102],
       ![coordinateRow122, coordinateRow10, coordinateRow12, coordinateRow126, coordinateRow127, coordinateRow66, coordinateRow105, coordinateRow106, coordinateRow107], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 98 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex98 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow78, coordinateRow63, coordinateRow30, coordinateRow18, coordinateRow108, coordinateRow102],
       ![coordinateRow122, coordinateRow10, coordinateRow12, coordinateRow126, coordinateRow127, coordinateRow66, coordinateRow109, coordinateRow110, coordinateRow111], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 99 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex99 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow78, coordinateRow63, coordinateRow30, coordinateRow26, coordinateRow8, coordinateRow102],
       ![coordinateRow122, coordinateRow10, coordinateRow12, coordinateRow126, coordinateRow127, coordinateRow112, coordinateRow113, coordinateRow29, coordinateRow107], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 100 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex100 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow78, coordinateRow63, coordinateRow68, coordinateRow26, coordinateRow8, coordinateRow102],
       ![coordinateRow122, coordinateRow10, coordinateRow12, coordinateRow126, coordinateRow84, coordinateRow115, coordinateRow50, coordinateRow29, coordinateRow107], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 101 in the 9-atom cover, part 5. -/
noncomputable def quadratureSimplex101 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow47, coordinateRow63, coordinateRow30, coordinateRow18, coordinateRow8, coordinateRow102],
       ![coordinateRow122, coordinateRow10, coordinateRow128, coordinateRow129, coordinateRow104, coordinateRow66, coordinateRow105, coordinateRow106, coordinateRow107], 0, []⟩

end LeanGoldbach.CubeRootNinePolytopePart05
