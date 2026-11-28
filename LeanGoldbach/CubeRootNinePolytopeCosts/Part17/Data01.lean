/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootNinePolytopePart17

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 0). -/
noncomputable def coordinateRow0 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 41 1000), (mkRat 41 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 193 1000), (mkRat 193 1000), (mkRat 269 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 1). -/
noncomputable def coordinateRow1 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 3 80), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 77 400), (mkRat 77 400), (mkRat 27 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 2). -/
noncomputable def coordinateRow2 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 41 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 193 1000), (mkRat 193 1000), (mkRat 269 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 3). -/
noncomputable def coordinateRow3 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 120), (mkRat 39 200), (mkRat 161 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 4). -/
noncomputable def coordinateRow4 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 19 250), (mkRat 79 1000), (mkRat 193 1000), (mkRat 193 1000), (mkRat 269 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 5). -/
noncomputable def coordinateRow5 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 193 1000), (mkRat 193 1000), (mkRat 269 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 6). -/
noncomputable def coordinateRow6 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 29 150), (mkRat 29 150), (mkRat 161 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 7). -/
noncomputable def coordinateRow7 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 31 400), (mkRat 31 400), (mkRat 193 1000), (mkRat 193 1000), (mkRat 269 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 8). -/
noncomputable def coordinateRow8 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 47 600), (mkRat 47 600), (mkRat 23 120), (mkRat 23 120), (mkRat 161 600)]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow9 : Fin 9 → ℚ := ![(mkRat (-500) 3), (mkRat 500 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow10 : Fin 9 → ℚ := ![-138, -138, -138, 262, -138, -138, -138, -138, 262]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow11 : Fin 9 → ℚ := ![0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow12 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, -300, 300, 0]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow13 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow14 : Fin 9 → ℚ := ![(mkRat 655 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2)]
/-- Rational coefficient vector 15 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow15 : Fin 9 → ℚ := ![(mkRat (-655) 3), (mkRat (-655) 3), (mkRat (-655) 3), -885, (mkRat 1345 3), (mkRat (-655) 3), 115, 115, 115]
/-- Rational coefficient vector 16 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow16 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 17). -/
noncomputable def coordinateRow17 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 307 1600), (mkRat 307 1600), (mkRat 107 400)]
/-- Rational coefficient vector 18 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow18 : Fin 9 → ℚ := ![(mkRat 524 3), (mkRat 524 3), (mkRat 524 3), 708, (mkRat (-1076) 3), (mkRat 524 3), -92, -92, -92]
/-- Rational coefficient vector 19 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow19 : Fin 9 → ℚ := ![0, 0, 0, -600, 600, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 20). -/
noncomputable def coordinateRow20 : Fin 9 → ℚ := ![(mkRat 103 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 497 2600), (mkRat 497 2600), (mkRat 697 2600)]
/-- Rational coefficient vector 21 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow21 : Fin 9 → ℚ := ![(mkRat 655 4), (mkRat 655 4), (mkRat (-1345) 4), (mkRat (-1345) 4), (mkRat 655 4), (mkRat (-1345) 4), (mkRat 1655 4), (mkRat (-345) 4), (mkRat (-345) 4)]
/-- Rational coefficient vector 22 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow22 : Fin 9 → ℚ := ![0, 0, 0, (mkRat 1600 3), 0, 0, (mkRat 1600 3), 0, (mkRat (-1600) 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 23). -/
noncomputable def coordinateRow23 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 19 250), (mkRat 39 500), (mkRat 39 500), (mkRat 191 1000), (mkRat 191 1000), (mkRat 269 1000)]
/-- Rational coefficient vector 24 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow24 : Fin 9 → ℚ := ![0, 0, 0, 0, 600, 0, 600, 0, -600]
/-- Rational coefficient vector 25 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow25 : Fin 9 → ℚ := ![0, 0, 0, -500, 0, 0, -500, 0, 500]
/-- Rational coefficient vector 26 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow26 : Fin 9 → ℚ := ![(mkRat 655 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 27). -/
noncomputable def coordinateRow27 : Fin 9 → ℚ := ![(mkRat 131 3400), (mkRat 131 3400), (mkRat 131 3400), (mkRat 32 425), (mkRat 131 1700), (mkRat 131 1700), (mkRat 131 680), (mkRat 131 680), (mkRat 917 3400)]
/-- Rational coefficient vector 28 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow28 : Fin 9 → ℚ := ![(mkRat 655 4), (mkRat 655 4), (mkRat 655 4), (mkRat 655 4), (mkRat 655 4), (mkRat 655 4), (mkRat (-345) 4), (mkRat (-345) 4), (mkRat (-345) 4)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 29). -/
noncomputable def coordinateRow29 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 2 25), (mkRat 23 120), (mkRat 23 120), (mkRat 161 600)]
/-- Rational coefficient vector 30 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow30 : Fin 9 → ℚ := ![(mkRat 655 3), (mkRat 655 3), (mkRat (-1345) 3), (mkRat (-1345) 3), -115, -115, (mkRat 1655 3), -115, -115]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow31 : Fin 9 → ℚ := ![(mkRat (-393) 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat 807 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat (-993) 2), (mkRat 207 2), (mkRat 207 2)]
/-- Rational coefficient vector 32 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow32 : Fin 9 → ℚ := ![(mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6)]
/-- Rational coefficient vector 33 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow33 : Fin 9 → ℚ := ![(mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 34). -/
noncomputable def coordinateRow34 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 19 100), (mkRat 31 160), (mkRat 107 400)]
/-- Rational coefficient vector 35 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow35 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 36 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow36 : Fin 9 → ℚ := ![(mkRat (-524) 3), (mkRat (-524) 3), (mkRat 1076 3), (mkRat 1076 3), 92, 92, (mkRat (-1324) 3), 92, 92]
/-- Rational coefficient vector 37 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow37 : Fin 9 → ℚ := ![0, 0, 0, 0, -300, 300, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 38). -/
noncomputable def coordinateRow38 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 1 24), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 120), (mkRat 23 120), (mkRat 161 600)]
/-- Rational coefficient vector 39 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow39 : Fin 9 → ℚ := ![(mkRat 655 3), -115, -115, (mkRat (-1345) 3), -115, -115, (mkRat 655 3), (mkRat 655 3), -115]
/-- Rational coefficient vector 40 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow40 : Fin 9 → ℚ := ![(mkRat (-393) 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat 807 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2)]
/-- Rational coefficient vector 41 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow41 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 42). -/
noncomputable def coordinateRow42 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 120), (mkRat 23 120), (mkRat 163 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 43). -/
noncomputable def coordinateRow43 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 19 100), (mkRat 19 100), (mkRat 217 800)]
/-- Rational coefficient vector 44 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow44 : Fin 9 → ℚ := ![-138, -138, -138, 262, 262, -138, 262, -138, -138]
/-- Rational coefficient vector 45 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow45 : Fin 9 → ℚ := ![0, 0, 0, -500, 500, 0, 0, 0, 0]
/-- Rational coefficient vector 46 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow46 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-800) 3), 0, (mkRat (-800) 3), 0, (mkRat 800 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 47). -/
noncomputable def coordinateRow47 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 43 550), (mkRat 43 550), (mkRat 43 550), (mkRat 421 2200), (mkRat 421 2200), (mkRat 593 2200)]
/-- Rational coefficient vector 48 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow48 : Fin 9 → ℚ := ![124, -276, -276, -276, -276, -276, 124, 124, 124]
/-- Rational coefficient vector 49 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow49 : Fin 9 → ℚ := ![(mkRat (-1441) 6), (mkRat 253 2), (mkRat 253 2), (mkRat 2959 6), (mkRat 253 2), (mkRat 253 2), (mkRat (-1441) 6), (mkRat (-1441) 6), (mkRat 253 2)]
/-- Rational coefficient vector 50 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow50 : Fin 9 → ℚ := ![0, -300, 300, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 51 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow51 : Fin 9 → ℚ := ![0, 0, 0, -1, 0, 0, -1, 0, 1]
/-- Rational coefficient vector 52 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow52 : Fin 9 → ℚ := ![131, 131, 131, 531, -269, 131, -69, -69, -69]
/-- Rational coefficient vector 53 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow53 : Fin 9 → ℚ := ![-131, -131, 269, 269, -131, 269, -331, 69, 69]
/-- Rational coefficient vector 54 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow54 : Fin 9 → ℚ := ![0, 0, 0, 0, -1, 0, -1, 0, 1]
/-- Rational coefficient vector 55 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow55 : Fin 9 → ℚ := ![131, 131, 131, 531, -69, 131, 131, -69, -269]
/-- Rational coefficient vector 56 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow56 : Fin 9 → ℚ := ![-131, -131, 269, 269, 69, 269, -131, 69, -131]
/-- Rational coefficient vector 57 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow57 : Fin 9 → ℚ := ![-131, -131, 269, 269, 69, 69, -131, -131, 69]
/-- Rational coefficient vector 58 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow58 : Fin 9 → ℚ := ![-131, 69, 69, 269, 69, 69, -131, -131, 69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 59). -/
noncomputable def coordinateRow59 : Fin 9 → ℚ := ![(mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 200), (mkRat 23 100), (mkRat 31 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 60). -/
noncomputable def coordinateRow60 : Fin 9 → ℚ := ![(mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 11 80), (mkRat 23 100), (mkRat 23 80)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 61). -/
noncomputable def coordinateRow61 : Fin 9 → ℚ := ![(mkRat 19 350), (mkRat 19 350), (mkRat 19 350), (mkRat 19 350), (mkRat 19 350), (mkRat 103 1400), (mkRat 179 1400), (mkRat 331 1400), (mkRat 407 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 62). -/
noncomputable def coordinateRow62 : Fin 9 → ℚ := ![(mkRat 19 350), (mkRat 19 350), (mkRat 19 350), (mkRat 19 350), (mkRat 179 2800), (mkRat 179 2800), (mkRat 179 1400), (mkRat 331 1400), (mkRat 407 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 63). -/
noncomputable def coordinateRow63 : Fin 9 → ℚ := ![(mkRat 53 1000), (mkRat 53 1000), (mkRat 53 1000), (mkRat 31 500), (mkRat 31 500), (mkRat 31 500), (mkRat 31 250), (mkRat 239 1000), (mkRat 73 250)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 64). -/
noncomputable def coordinateRow64 : Fin 9 → ℚ := ![(mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 200), (mkRat 101 400), (mkRat 23 80)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 65). -/
noncomputable def coordinateRow65 : Fin 9 → ℚ := ![(mkRat 13 275), (mkRat 131 2200), (mkRat 131 2200), (mkRat 131 2200), (mkRat 131 2200), (mkRat 131 2200), (mkRat 131 1100), (mkRat 131 550), (mkRat 131 440)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 66). -/
noncomputable def coordinateRow66 : Fin 9 → ℚ := ![(mkRat 19 350), (mkRat 19 350), (mkRat 179 2800), (mkRat 179 2800), (mkRat 179 2800), (mkRat 179 2800), (mkRat 19 175), (mkRat 331 1400), (mkRat 407 1400)]
/-- Rational coefficient vector 67 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow67 : Fin 9 → ℚ := ![(mkRat 262 9), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat 262 9)]
/-- Rational coefficient vector 68 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow68 : Fin 9 → ℚ := ![(mkRat 262 9), (mkRat 262 9), (mkRat 262 9), (mkRat 262 9), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat 262 9), (mkRat (-46) 3), (mkRat (-46) 3)]
/-- Rational coefficient vector 69 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow69 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1400) 27), (mkRat 1400 27), 0, 0, 0]
/-- Rational coefficient vector 70 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow70 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-2800) 27), (mkRat 2800 27), 0, 0, 0, 0]
/-- Rational coefficient vector 71 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow71 : Fin 9 → ℚ := ![0, 0, (mkRat (-1000) 9), (mkRat 1000 9), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 72 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow72 : Fin 9 → ℚ := ![(mkRat 262 9), (mkRat 262 9), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat 262 9), (mkRat (-46) 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 73). -/
noncomputable def coordinateRow73 : Fin 9 → ℚ := ![(mkRat 97 2000), (mkRat 31 500), (mkRat 31 500), (mkRat 31 500), (mkRat 31 500), (mkRat 31 500), (mkRat 221 2000), (mkRat 469 2000), (mkRat 593 2000)]
/-- Rational coefficient vector 74 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow74 : Fin 9 → ℚ := ![0, (mkRat (-2800) 27), (mkRat 2800 27), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 75). -/
noncomputable def coordinateRow75 : Fin 9 → ℚ := ![(mkRat 31 500), (mkRat 31 500), (mkRat 31 500), (mkRat 31 500), (mkRat 31 500), (mkRat 31 500), (mkRat 97 1000), (mkRat 31 125), (mkRat 283 1000)]
/-- Rational coefficient vector 76 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow76 : Fin 9 → ℚ := ![(mkRat (-2000) 27), (mkRat 2000 27), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 77). -/
noncomputable def coordinateRow77 : Fin 9 → ℚ := ![(mkRat 29 520), (mkRat 29 520), (mkRat 29 520), (mkRat 43 650), (mkRat 43 650), (mkRat 43 650), (mkRat 29 260), (mkRat 607 2600), (mkRat 94 325)]
/-- Rational coefficient vector 78 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow78 : Fin 9 → ℚ := ![(mkRat 655 27), (mkRat 655 27), (mkRat (-115) 9), (mkRat (-115) 9), (mkRat (-115) 9), (mkRat (-115) 9), (mkRat (-115) 9), (mkRat 655 27), (mkRat (-115) 9)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 79). -/
noncomputable def coordinateRow79 : Fin 9 → ℚ := ![(mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 11 160), (mkRat 11 160), (mkRat 23 200), (mkRat 23 100), (mkRat 23 80)]
/-- Rational coefficient vector 80 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow80 : Fin 9 → ℚ := ![0, 0, (mkRat (-2600) 27), (mkRat 2600 27), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 81). -/
noncomputable def coordinateRow81 : Fin 9 → ℚ := ![(mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 2 25), (mkRat 23 200), (mkRat 23 100), (mkRat 23 80)]
/-- Rational coefficient vector 82 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow82 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-800) 9), (mkRat 800 9), 0, 0, 0, 0]
/-- Rational coefficient vector 83 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow83 : Fin 9 → ℚ := ![131, 531, -269, 131, 131, 131, -69, -69, -69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 84). -/
noncomputable def coordinateRow84 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 150), (mkRat 23 100), (mkRat 163 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 85). -/
noncomputable def coordinateRow85 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 19 250), (mkRat 79 1000), (mkRat 31 200), (mkRat 231 1000), (mkRat 269 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 86). -/
noncomputable def coordinateRow86 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 150), (mkRat 7 30), (mkRat 161 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 87). -/
noncomputable def coordinateRow87 : Fin 9 → ℚ := ![(mkRat 5 136), (mkRat 131 3400), (mkRat 131 3400), (mkRat 131 1700), (mkRat 131 1700), (mkRat 131 1700), (mkRat 131 850), (mkRat 393 1700), (mkRat 917 3400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 88). -/
noncomputable def coordinateRow88 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 47 300), (mkRat 23 100), (mkRat 161 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 89). -/
noncomputable def coordinateRow89 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 41 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 31 200), (mkRat 231 1000), (mkRat 269 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 90). -/
noncomputable def coordinateRow90 : Fin 9 → ℚ := ![(mkRat 13 350), (mkRat 11 280), (mkRat 11 280), (mkRat 107 1400), (mkRat 107 1400), (mkRat 107 1400), (mkRat 31 200), (mkRat 81 350), (mkRat 47 175)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 91). -/
noncomputable def coordinateRow91 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 2 13), (mkRat 3 13), (mkRat 697 2600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 92). -/
noncomputable def coordinateRow92 : Fin 9 → ℚ := ![(mkRat 173 4600), (mkRat 179 4600), (mkRat 179 4600), (mkRat 44 575), (mkRat 179 2300), (mkRat 179 2300), (mkRat 88 575), (mkRat 531 2300), (mkRat 247 920)]
/-- Rational coefficient vector 93 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow93 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 94 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow94 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 95 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow95 : Fin 9 → ℚ := ![(mkRat (-1700) 3), (mkRat (-1700) 3), 0, (mkRat 1700 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 96 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow96 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 97 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow97 : Fin 9 → ℚ := ![(mkRat 1703 6), (mkRat 1703 6), (mkRat 1703 6), (mkRat 2301 2), (mkRat (-3497) 6), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2)]
/-- Rational coefficient vector 98 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow98 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-2300) 3), (mkRat 2300 3), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 99). -/
noncomputable def coordinateRow99 : Fin 9 → ℚ := ![(mkRat 187 5000), (mkRat 193 5000), (mkRat 193 5000), (mkRat 19 250), (mkRat 193 2500), (mkRat 193 2500), (mkRat 193 1250), (mkRat 579 2500), (mkRat 269 1000)]
/-- Rational coefficient vector 100 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow100 : Fin 9 → ℚ := ![(mkRat (-3275) 12), (mkRat (-3275) 12), (mkRat (-3275) 12), (mkRat (-4425) 4), (mkRat 6725 12), (mkRat (-3275) 12), (mkRat 575 4), (mkRat 575 4), (mkRat 575 4)]
/-- Rational coefficient vector 101 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow101 : Fin 9 → ℚ := ![(mkRat 3013 12), (mkRat 3013 12), (mkRat 3013 12), (mkRat 3013 12), (mkRat 3013 12), (mkRat 3013 12), (mkRat (-529) 4), (mkRat (-529) 4), (mkRat (-529) 4)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 102). -/
noncomputable def coordinateRow102 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 1 24), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 150), (mkRat 23 100), (mkRat 161 600)]
/-- Rational coefficient vector 103 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow103 : Fin 9 → ℚ := ![(mkRat (-655) 3), 115, 115, -885, 115, (mkRat (-655) 3), 115, 115, 115]
/-- Rational coefficient vector 104 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow104 : Fin 9 → ℚ := ![0, (mkRat 2600 3), 0, 0, (mkRat (-1300) 3), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 105). -/
noncomputable def coordinateRow105 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 29 760), (mkRat 151 3800), (mkRat 29 380), (mkRat 37 475), (mkRat 37 475), (mkRat 29 190), (mkRat 219 950), (mkRat 1021 3800)]
/-- Rational coefficient vector 106 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow106 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 1593 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 107 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow107 : Fin 9 → ℚ := ![0, (mkRat 4600 3), 0, (mkRat (-2300) 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 108 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow108 : Fin 9 → ℚ := ![0, (mkRat (-3800) 3), 0, 0, (mkRat 1900 3), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 109). -/
noncomputable def coordinateRow109 : Fin 9 → ℚ := ![(mkRat 53 1400), (mkRat 53 1400), (mkRat 11 280), (mkRat 53 700), (mkRat 27 350), (mkRat 27 350), (mkRat 27 175), (mkRat 81 350), (mkRat 377 1400)]
/-- Rational coefficient vector 110 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow110 : Fin 9 → ℚ := ![0, (mkRat 1000 3), (mkRat 1000 3), 0, (mkRat (-1000) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 111 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow111 : Fin 9 → ℚ := ![0, (mkRat 5000 3), 0, (mkRat (-2500) 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 112 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow112 : Fin 9 → ℚ := ![(mkRat 2489 12), (mkRat 2489 12), (mkRat 2489 12), (mkRat 2489 12), (mkRat 2489 12), (mkRat 2489 12), (mkRat (-437) 4), (mkRat (-437) 4), (mkRat (-437) 4)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 113). -/
noncomputable def coordinateRow113 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 200), (mkRat 183 800), (mkRat 107 400)]
/-- Rational coefficient vector 114 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow114 : Fin 9 → ℚ := ![0, 0, 0, -600, 300, -300, 300, 0, 0]
/-- Rational coefficient vector 115 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow115 : Fin 9 → ℚ := ![(mkRat 524 3), -92, -92, 708, -92, (mkRat 524 3), -92, -92, -92]
/-- Rational coefficient vector 116 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow116 : Fin 9 → ℚ := ![0, 300, 300, 0, -300, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 117). -/
noncomputable def coordinateRow117 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 47 600), (mkRat 47 600), (mkRat 23 150), (mkRat 23 100), (mkRat 161 600)]
/-- Rational coefficient vector 118 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow118 : Fin 9 → ℚ := ![0, -600, -600, 0, 600, 0, 0, 0, 0]
/-- Rational coefficient vector 119 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow119 : Fin 9 → ℚ := ![0, (mkRat (-1900) 3), (mkRat 1900 3), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 120). -/
noncomputable def coordinateRow120 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 31 400), (mkRat 31 400), (mkRat 31 200), (mkRat 231 1000), (mkRat 269 1000)]
/-- Rational coefficient vector 121 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow121 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 122 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow122 : Fin 9 → ℚ := ![0, (mkRat (-2000) 3), (mkRat (-2000) 3), 0, (mkRat 2000 3), 0, 0, 0, 0]
/-- Rational coefficient vector 123 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow123 : Fin 9 → ℚ := ![(mkRat (-917) 4), (mkRat (-3717) 4), (mkRat 1883 4), (mkRat (-917) 4), (mkRat (-917) 4), (mkRat (-917) 4), (mkRat 483 4), (mkRat 483 4), (mkRat 483 4)]
/-- Rational coefficient vector 124 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow124 : Fin 9 → ℚ := ![(mkRat 3013 12), (mkRat 4071 4), (mkRat (-6187) 12), (mkRat 3013 12), (mkRat 3013 12), (mkRat 3013 12), (mkRat (-529) 4), (mkRat (-529) 4), (mkRat (-529) 4)]
/-- Rational coefficient vector 125 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow125 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-807) 2), (mkRat (-807) 2), (mkRat 1593 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 126). -/
noncomputable def coordinateRow126 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 97 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 2 13), (mkRat 3 13), (mkRat 703 2600)]
/-- Rational coefficient vector 127 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow127 : Fin 9 → ℚ := ![(mkRat (-1700) 3), (mkRat 1700 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 128 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow128 : Fin 9 → ℚ := ![0, (mkRat (-2600) 3), 0, (mkRat 1300 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow129 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1900) 3), (mkRat 1900 3), 0, 0, 0, 0]
/-- Rational coefficient vector 130 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow130 : Fin 9 → ℚ := ![0, (mkRat 1900 3), (mkRat 1900 3), (mkRat (-1900) 3), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 131). -/
noncomputable def coordinateRow131 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 1 25), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 61 400), (mkRat 23 100), (mkRat 27 100)]
/-- Rational coefficient vector 132 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow132 : Fin 9 → ℚ := ![0, (mkRat (-2600) 3), 0, (mkRat (-1300) 3), (mkRat 1300 3), (mkRat (-1300) 3), (mkRat 1300 3), 0, 0]
/-- Rational coefficient vector 133 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow133 : Fin 9 → ℚ := ![0, 0, 0, 800, -400, 400, -400, 0, 0]
/-- Rational coefficient vector 134 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow134 : Fin 9 → ℚ := ![(mkRat 524 3), -92, -92, (mkRat 524 3), (mkRat 524 3), -92, (mkRat 524 3), -92, -92]
/-- Rational coefficient vector 135 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow135 : Fin 9 → ℚ := ![(mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, (mkRat 524 3), -92, -92]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 136). -/
noncomputable def coordinateRow136 : Fin 9 → ℚ := ![(mkRat 59 1600), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 49 320), (mkRat 369 1600), (mkRat 431 1600)]
/-- Rational coefficient vector 137 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow137 : Fin 9 → ℚ := ![(mkRat (-1700) 3), (mkRat (-1700) 3), 0, (mkRat (-1700) 3), (mkRat 1700 3), (mkRat (-1700) 3), (mkRat 1700 3), 0, 0]
/-- Rational coefficient vector 138 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow138 : Fin 9 → ℚ := ![0, 0, 0, (mkRat 3200 3), (mkRat (-1600) 3), (mkRat 1600 3), (mkRat (-1600) 3), 0, 0]
/-- Rational coefficient vector 139 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow139 : Fin 9 → ℚ := ![0, (mkRat 3200 3), 0, (mkRat 1600 3), (mkRat (-1600) 3), (mkRat 1600 3), (mkRat (-1600) 3), 0, 0]
/-- Rational coefficient vector 140 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow140 : Fin 9 → ℚ := ![0, -800, 0, 400, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 141). -/
noncomputable def coordinateRow141 : Fin 9 → ℚ := ![(mkRat 53 1400), (mkRat 53 1400), (mkRat 53 1400), (mkRat 27 350), (mkRat 27 350), (mkRat 27 350), (mkRat 27 175), (mkRat 81 350), (mkRat 377 1400)]
/-- Rational coefficient vector 142 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow142 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 143 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow143 : Fin 9 → ℚ := ![0, -700, -700, 700, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 144 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow144 : Fin 9 → ℚ := ![0, (mkRat (-1300) 3), (mkRat 1300 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 145 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow145 : Fin 9 → ℚ := ![0, -400, 400, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 146). -/
noncomputable def coordinateRow146 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 29 760), (mkRat 29 760), (mkRat 37 475), (mkRat 37 475), (mkRat 37 475), (mkRat 29 190), (mkRat 219 950), (mkRat 1021 3800)]
/-- Rational coefficient vector 147 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow147 : Fin 9 → ℚ := ![(mkRat (-1600) 3), (mkRat 1600 3), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 148). -/
noncomputable def coordinateRow148 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 121 800), (mkRat 93 400), (mkRat 107 400)]
/-- Rational coefficient vector 149 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow149 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 150 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow150 : Fin 9 → ℚ := ![(mkRat 800 3), (mkRat 800 3), 0, (mkRat 800 3), (mkRat (-800) 3), (mkRat 800 3), (mkRat (-800) 3), 0, 0]
/-- Rational coefficient vector 151 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow151 : Fin 9 → ℚ := ![(mkRat (-1600) 3), (mkRat (-1600) 3), 0, (mkRat 1600 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 152 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow152 : Fin 9 → ℚ := ![0, (mkRat (-1900) 3), (mkRat (-1900) 3), (mkRat 1900 3), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 153). -/
noncomputable def coordinateRow153 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 2 25), (mkRat 23 150), (mkRat 23 100), (mkRat 161 600)]
/-- Rational coefficient vector 154 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow154 : Fin 9 → ℚ := ![-115, (mkRat (-1345) 3), -115, -115, -115, -115, (mkRat 655 3), (mkRat 655 3), -115]
/-- Rational coefficient vector 155 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow155 : Fin 9 → ℚ := ![(mkRat 207 2), (mkRat 807 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2)]
/-- Rational coefficient vector 156 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow156 : Fin 9 → ℚ := ![(mkRat 524 3), -92, -92, (mkRat 524 3), -92, -92, -92, (mkRat 524 3), -92]
/-- Rational coefficient vector 157 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow157 : Fin 9 → ℚ := ![(mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, -92, -92, (mkRat 524 3), -92]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 158). -/
noncomputable def coordinateRow158 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 1 25), (mkRat 3 40), (mkRat 3 40), (mkRat 3 40), (mkRat 31 200), (mkRat 23 100), (mkRat 27 100)]
/-- Rational coefficient vector 159 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow159 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 160 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow160 : Fin 9 → ℚ := ![200, 200, 0, -200, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 161 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow161 : Fin 9 → ℚ := ![(mkRat (-1655) 3), (mkRat (-655) 3), 115, (mkRat (-1655) 3), 115, (mkRat (-655) 3), 115, 115, 115]
/-- Rational coefficient vector 162 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow162 : Fin 9 → ℚ := ![(mkRat (-1300) 3), (mkRat 1300 3), 0, (mkRat 1300 3), (mkRat (-1300) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 163 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow163 : Fin 9 → ℚ := ![(mkRat (-2300) 3), (mkRat 2300 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 164 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow164 : Fin 9 → ℚ := ![(mkRat 1900 3), (mkRat (-1900) 3), 0, (mkRat (-1900) 3), (mkRat 1900 3), 0, 0, 0, 0]
/-- Rational coefficient vector 165 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow165 : Fin 9 → ℚ := ![(mkRat (-1000) 3), 0, (mkRat 1000 3), (mkRat 1000 3), (mkRat (-1000) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 166 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow166 : Fin 9 → ℚ := ![(mkRat (-2500) 3), (mkRat 2500 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 167 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow167 : Fin 9 → ℚ := ![-300, -300, 0, -300, 300, -300, 300, 0, 0]
/-- Rational coefficient vector 168 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow168 : Fin 9 → ℚ := ![(mkRat 1324 3), (mkRat 524 3), -92, (mkRat 1324 3), -92, (mkRat 524 3), -92, -92, -92]
/-- Rational coefficient vector 169 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow169 : Fin 9 → ℚ := ![-300, 0, 300, 300, -300, 0, 0, 0, 0]
/-- Rational coefficient vector 170 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow170 : Fin 9 → ℚ := ![600, 0, -600, -600, 600, 0, 0, 0, 0]
/-- Rational coefficient vector 171 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow171 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 993 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 172 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow172 : Fin 9 → ℚ := ![(mkRat 2000 3), 0, (mkRat (-2000) 3), (mkRat (-2000) 3), (mkRat 2000 3), 0, 0, 0, 0]
/-- Rational coefficient vector 173 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow173 : Fin 9 → ℚ := ![(mkRat (-4425) 4), (mkRat (-3275) 12), (mkRat 6725 12), (mkRat (-3275) 12), (mkRat (-3275) 12), (mkRat (-3275) 12), (mkRat 575 4), (mkRat 575 4), (mkRat 575 4)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 174). -/
noncomputable def coordinateRow174 : Fin 9 → ℚ := ![(mkRat 41 1000), (mkRat 41 1000), (mkRat 41 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 125), (mkRat 57 250), (mkRat 269 1000)]
/-- Rational coefficient vector 175 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow175 : Fin 9 → ℚ := ![0, 0, 0, -400, 200, -200, 200, 0, 0]
/-- Rational coefficient vector 176 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow176 : Fin 9 → ℚ := ![(mkRat 500 3), (mkRat 500 3), 0, (mkRat 500 3), (mkRat (-500) 3), (mkRat 500 3), (mkRat (-500) 3), 0, 0]
/-- Rational coefficient vector 177 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow177 : Fin 9 → ℚ := ![-92, -92, (mkRat 524 3), (mkRat 1324 3), -92, -92, (mkRat 524 3), -92, -92]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 178). -/
noncomputable def coordinateRow178 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 19 250), (mkRat 39 500), (mkRat 39 500), (mkRat 19 125), (mkRat 23 100), (mkRat 269 1000)]
/-- Rational coefficient vector 179 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow179 : Fin 9 → ℚ := ![393, -207, -207, 393, 393, -207, 393, -207, -207]
/-- Rational coefficient vector 180 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow180 : Fin 9 → ℚ := ![(mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-1655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat 345 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 181). -/
noncomputable def coordinateRow181 : Fin 9 → ℚ := ![(mkRat 131 3400), (mkRat 131 3400), (mkRat 131 3400), (mkRat 32 425), (mkRat 131 1700), (mkRat 131 1700), (mkRat 131 850), (mkRat 393 1700), (mkRat 917 3400)]
/-- Rational coefficient vector 182 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow182 : Fin 9 → ℚ := ![131, 131, 131, 131, -69, -69, 131, -69, -69]
/-- Rational coefficient vector 183 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow183 : Fin 9 → ℚ := ![(mkRat 1310 3), -230, -230, (mkRat 1310 3), (mkRat 1310 3), -230, (mkRat 1310 3), -230, -230]
/-- Rational coefficient vector 184 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow184 : Fin 9 → ℚ := ![(mkRat 391 2), (mkRat 391 2), (mkRat (-2227) 6), (mkRat (-5627) 6), (mkRat 391 2), (mkRat 391 2), (mkRat (-2227) 6), (mkRat 391 2), (mkRat 391 2)]
/-- Rational coefficient vector 185 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow185 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 186 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow186 : Fin 9 → ℚ := ![0, 0, 0, (mkRat 1600 3), (mkRat (-800) 3), (mkRat 800 3), (mkRat (-800) 3), 0, 0]
/-- Rational coefficient vector 187 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow187 : Fin 9 → ℚ := ![(mkRat 500 3), (mkRat 500 3), 0, (mkRat (-500) 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 188 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow188 : Fin 9 → ℚ := ![(mkRat 655 6), (mkRat 655 6), (mkRat 655 6), (mkRat 655 6), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat 655 6), (mkRat (-115) 2), (mkRat (-115) 2)]
/-- Rational coefficient vector 189 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow189 : Fin 9 → ℚ := ![(mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2), (mkRat 807 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 17 (vector 190). -/
noncomputable def coordinateRow190 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 121 800), (mkRat 183 800), (mkRat 217 800)]
/-- Rational coefficient vector 191 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow191 : Fin 9 → ℚ := ![93, -207, -207, -207, -207, -207, 93, 93, 93]
/-- Rational coefficient vector 192 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow192 : Fin 9 → ℚ := ![92, (mkRat 1076 3), 92, 92, 92, 92, (mkRat (-524) 3), (mkRat (-524) 3), 92]
/-- Rational coefficient vector 193 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow193 : Fin 9 → ℚ := ![(mkRat (-524) 3), 92, 92, (mkRat 1076 3), 92, 92, (mkRat (-524) 3), (mkRat (-524) 3), 92]
/-- Rational coefficient vector 194 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow194 : Fin 9 → ℚ := ![1, 1, 0, -1, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 195 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow195 : Fin 9 → ℚ := ![-131, -131, -131, -531, 269, -131, 69, 69, 69]
/-- Rational coefficient vector 196 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow196 : Fin 9 → ℚ := ![0, -2, 0, 0, 1, 0, 0, 0, 0]
/-- Rational coefficient vector 197 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow197 : Fin 9 → ℚ := ![0, -2, 0, 1, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 198 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow198 : Fin 9 → ℚ := ![0, -1, -1, 0, 1, 0, 0, 0, 0]
/-- Rational coefficient vector 199 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow199 : Fin 9 → ℚ := ![0, -1, -1, 1, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 200 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow200 : Fin 9 → ℚ := ![131, -269, -269, 531, 131, 131, -69, -69, -69]
/-- Rational coefficient vector 201 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow201 : Fin 9 → ℚ := ![1, 1, 0, 1, -1, 1, -1, 0, 0]
/-- Rational coefficient vector 202 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow202 : Fin 9 → ℚ := ![1, -1, 0, -1, 1, 0, 0, 0, 0]
/-- Rational coefficient vector 203 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow203 : Fin 9 → ℚ := ![331, 131, -69, 331, -69, 131, -69, -69, -69]
/-- Rational coefficient vector 204 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow204 : Fin 9 → ℚ := ![1, 0, -1, -1, 1, 0, 0, 0, 0]
/-- Rational coefficient vector 205 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow205 : Fin 9 → ℚ := ![69, 69, -131, -331, 69, 69, -131, 69, 69]
/-- Rational coefficient vector 206 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow206 : Fin 9 → ℚ := ![531, 131, -269, 131, 131, 131, -69, -69, -69]
/-- Rational coefficient vector 207 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow207 : Fin 9 → ℚ := ![69, 269, 69, 69, -131, 269, -131, -131, 69]
/-- Rational coefficient vector 208 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow208 : Fin 9 → ℚ := ![69, 269, 69, 69, 69, 69, -131, -131, 69]
/-- Rational coefficient vector 209 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow209 : Fin 9 → ℚ := ![-131, 69, 69, 269, -131, 269, -131, -131, 69]
/-- Rational coefficient vector 210 for linear forms on the atom exponents in the 9-atom cover, part 17. -/
noncomputable def coordinateRow210 : Fin 9 → ℚ := ![0, 2, 0, 1, -1, 1, -1, 0, 0]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex0 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, ![0, 0, 0, 600, 0, 0, 600, 0, -600], coordinateRow15, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex1 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, ![(mkRat (-393) 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat (-393) 2), (mkRat 1407 2), (mkRat 207 2), (mkRat (-993) 2)], coordinateRow18, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex2 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow20, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow21, ![(mkRat 1703 12), (mkRat 1703 12), (mkRat 1703 12), (mkRat 1703 12), (mkRat (-3497) 12), (mkRat 1703 12), (mkRat (-6097) 12), (mkRat (-299) 4), (mkRat 4303 12)], coordinateRow22, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex3 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow20, coordinateRow8, coordinateRow23],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow21, ![(mkRat 1703 12), (mkRat 1703 12), (mkRat 1703 12), (mkRat 2301 4), (mkRat (-3497) 12), (mkRat 1703 12), (mkRat (-299) 4), (mkRat (-299) 4), (mkRat (-299) 4)], coordinateRow24, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex4 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow7, coordinateRow8, coordinateRow23],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow26, coordinateRow15, ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 1593 2), (mkRat 393 2), (mkRat 393 2), (mkRat 993 2), (mkRat (-207) 2), (mkRat (-1407) 2)], coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex5 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow7, coordinateRow27, coordinateRow23],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow26, ![0, 0, 0, 0, (mkRat 2000 3), 0, (mkRat 2000 3), 0, (mkRat (-2000) 3)], ![(mkRat (-2227) 12), (mkRat (-2227) 12), (mkRat (-2227) 12), (mkRat (-3009) 4), (mkRat (-2227) 12), (mkRat (-2227) 12), (mkRat (-5627) 12), (mkRat 391 4), (mkRat 7973 12)], coordinateRow28], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex6 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow29, coordinateRow20, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow30, coordinateRow31, coordinateRow32, coordinateRow22, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex7 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow29, coordinateRow20, coordinateRow8, coordinateRow23],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow30, coordinateRow31, coordinateRow33, coordinateRow24, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex8 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow34, coordinateRow29, coordinateRow20, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow35, coordinateRow36, coordinateRow37, coordinateRow32, coordinateRow22, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex9 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow34, coordinateRow29, coordinateRow20, coordinateRow8, coordinateRow23],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow35, coordinateRow36, coordinateRow37, coordinateRow33, coordinateRow24, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex10 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow38, coordinateRow34, coordinateRow29, coordinateRow20, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow39, coordinateRow40, coordinateRow41, coordinateRow37, coordinateRow32, coordinateRow22, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex11 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow38, coordinateRow34, coordinateRow29, coordinateRow20, coordinateRow8, coordinateRow23],
       ![coordinateRow9, coordinateRow10, coordinateRow39, coordinateRow40, coordinateRow41, coordinateRow37, coordinateRow33, coordinateRow24, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex12 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow42, coordinateRow43, coordinateRow23],
       ![coordinateRow9, coordinateRow44, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow26, ![(mkRat (-393) 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat (-1593) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 807 2)], coordinateRow18, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex13 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow42, coordinateRow27, coordinateRow23],
       ![coordinateRow9, coordinateRow44, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow26, ![0, 0, 0, 0, -300, 0, -300, 0, 300], ![(mkRat (-2227) 12), (mkRat (-2227) 12), (mkRat (-2227) 12), (mkRat (-3009) 4), (mkRat 4573 12), (mkRat (-2227) 12), (mkRat 391 4), (mkRat 391 4), (mkRat 391 4)], coordinateRow28], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex14 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow20, coordinateRow43, coordinateRow23],
       ![coordinateRow9, coordinateRow44, coordinateRow11, coordinateRow12, coordinateRow13, ![(mkRat 655 4), (mkRat 655 4), (mkRat (-1345) 4), (mkRat (-1345) 4), (mkRat (-345) 4), (mkRat (-1345) 4), (mkRat 655 4), (mkRat (-345) 4), (mkRat 655 4)], ![(mkRat 1703 12), (mkRat 1703 12), (mkRat 1703 12), (mkRat 2301 4), (mkRat (-299) 4), (mkRat 1703 12), (mkRat 1703 12), (mkRat (-299) 4), (mkRat (-3497) 12)], coordinateRow46, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex15 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow29, coordinateRow20, coordinateRow43, coordinateRow23],
       ![coordinateRow9, coordinateRow44, coordinateRow11, coordinateRow12, ![(mkRat 655 3), (mkRat 655 3), (mkRat (-1345) 3), (mkRat (-1345) 3), (mkRat (-1345) 3), -115, (mkRat 655 3), -115, (mkRat 655 3)], ![(mkRat (-393) 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat 807 2), (mkRat 207 2), (mkRat 807 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat (-393) 2)], coordinateRow33, coordinateRow46, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex16 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow34, coordinateRow29, coordinateRow20, coordinateRow43, coordinateRow23],
       ![coordinateRow9, coordinateRow44, coordinateRow11, ![(mkRat 393 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-807) 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2)], ![(mkRat (-524) 3), (mkRat (-524) 3), (mkRat 1076 3), (mkRat 1076 3), (mkRat 1076 3), 92, (mkRat (-524) 3), 92, (mkRat (-524) 3)], coordinateRow37, coordinateRow33, coordinateRow46, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex17 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow38, coordinateRow34, coordinateRow29, coordinateRow20, coordinateRow43, coordinateRow23],
       ![coordinateRow9, coordinateRow44, ![(mkRat 655 3), -115, -115, (mkRat (-1345) 3), (mkRat (-1345) 3), -115, -115, (mkRat 655 3), (mkRat 655 3)], ![(mkRat (-393) 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat 807 2), (mkRat 807 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2)], coordinateRow41, coordinateRow37, coordinateRow33, coordinateRow46, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex18 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow47, coordinateRow38, coordinateRow34, coordinateRow29, coordinateRow20, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow48, coordinateRow49, coordinateRow50, coordinateRow41, coordinateRow37, coordinateRow32, coordinateRow22, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex19 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow47, coordinateRow38, coordinateRow34, coordinateRow29, coordinateRow20, coordinateRow8, coordinateRow23],
       ![coordinateRow9, coordinateRow48, coordinateRow49, coordinateRow50, coordinateRow41, coordinateRow37, coordinateRow33, coordinateRow24, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex20 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow47, coordinateRow38, coordinateRow34, coordinateRow29, coordinateRow20, coordinateRow43, coordinateRow23],
       ![coordinateRow9, coordinateRow48, ![(mkRat (-1441) 6), (mkRat 253 2), (mkRat 253 2), (mkRat 2959 6), (mkRat 2959 6), (mkRat 253 2), (mkRat 253 2), (mkRat (-1441) 6), (mkRat (-1441) 6)], coordinateRow50, coordinateRow41, coordinateRow37, coordinateRow33, coordinateRow46, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex21 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow65, ![(mkRat 83 1600), (mkRat 83 1600), (mkRat 193 3200), (mkRat 193 3200), (mkRat 193 3200), (mkRat 193 3200), (mkRat 193 1600), (mkRat 193 800), (mkRat 469 1600)], coordinateRow66],
       ![coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow71, coordinateRow72, ![(mkRat (-2200) 27), (mkRat 2200 27), 0, 0, 0, 0, 0, 0, 0], ![(mkRat (-1048) 27), (mkRat (-472) 3), (mkRat 2152 27), (mkRat (-1048) 27), (mkRat (-1048) 27), (mkRat (-1048) 27), (mkRat 184 9), (mkRat 184 9), (mkRat 184 9)], ![(mkRat 917 27), (mkRat 917 27), (mkRat 917 27), (mkRat 917 27), (mkRat 917 27), (mkRat 917 27), (mkRat (-161) 9), (mkRat (-161) 9), (mkRat (-161) 9)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex22 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow65, coordinateRow73, coordinateRow66],
       ![coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow71, coordinateRow72, ![(mkRat (-3641) 27), (mkRat (-3641) 27), (mkRat 2959 27), (mkRat (-1441) 27), (mkRat (-1441) 27), (mkRat (-1441) 27), (mkRat 253 9), (mkRat 253 9), (mkRat 253 9)], ![(mkRat 1310 27), (mkRat 590 3), (mkRat (-2690) 27), (mkRat 1310 27), (mkRat 1310 27), (mkRat 1310 27), (mkRat (-230) 9), (mkRat (-230) 9), (mkRat (-230) 9)], coordinateRow74], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex23 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow75, coordinateRow73, coordinateRow66],
       ![coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow71, ![(mkRat (-400) 9), (mkRat (-400) 9), (mkRat 400 9), (mkRat (-400) 9), (mkRat (-400) 9), (mkRat (-400) 9), 0, (mkRat 400 9), 0], ![(mkRat 1655 27), (mkRat 1655 27), (mkRat (-1345) 27), (mkRat 655 27), (mkRat 655 27), (mkRat 655 27), (mkRat (-115) 9), (mkRat (-115) 9), (mkRat (-115) 9)], coordinateRow76, coordinateRow74], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex24 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow77, coordinateRow75, coordinateRow73, coordinateRow66],
       ![coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow70, ![(mkRat (-500) 9), (mkRat (-500) 9), (mkRat (-500) 9), (mkRat 500 9), (mkRat (-500) 9), (mkRat (-500) 9), 0, (mkRat 500 9), 0], ![(mkRat 1300 27), (mkRat 1300 27), (mkRat (-1300) 27), (mkRat 1300 27), (mkRat 1300 27), (mkRat 1300 27), 0, (mkRat (-1300) 27), 0], coordinateRow78, coordinateRow76, coordinateRow74], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex25 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow79, coordinateRow77, coordinateRow75, coordinateRow73, coordinateRow66],
       ![coordinateRow67, coordinateRow68, coordinateRow69, ![(mkRat (-1400) 27), (mkRat (-1400) 27), (mkRat (-1400) 27), (mkRat (-1400) 27), (mkRat 1400 27), (mkRat (-1400) 27), 0, (mkRat 1400 27), 0], ![(mkRat 400 9), (mkRat 400 9), (mkRat 400 9), (mkRat (-400) 9), (mkRat 400 9), (mkRat 400 9), 0, (mkRat (-400) 9), 0], coordinateRow80, coordinateRow78, coordinateRow76, coordinateRow74], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex26 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow81, coordinateRow79, coordinateRow77, coordinateRow75, coordinateRow73, coordinateRow66],
       ![coordinateRow67, coordinateRow68, ![(mkRat (-1400) 27), (mkRat (-1400) 27), (mkRat (-1400) 27), (mkRat (-1400) 27), 0, 0, 0, (mkRat 1400 27), 0], ![(mkRat 400 9), (mkRat 400 9), (mkRat 400 9), (mkRat 400 9), (mkRat (-400) 9), (mkRat 400 9), 0, (mkRat (-400) 9), 0], coordinateRow82, coordinateRow80, coordinateRow78, coordinateRow76, coordinateRow74], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex27 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow59, coordinateRow60, ![(mkRat 31 500), (mkRat 31 500), (mkRat 31 500), (mkRat 31 500), (mkRat 31 500), (mkRat 31 500), (mkRat 31 250), (mkRat 221 1000), (mkRat 283 1000)], coordinateRow81, coordinateRow79, coordinateRow77, coordinateRow75, coordinateRow73, coordinateRow66],
       ![coordinateRow67, ![(mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat 262 9), (mkRat 262 9), (mkRat (-46) 3)], ![(mkRat 1000 27), (mkRat 1000 27), (mkRat 1000 27), (mkRat 1000 27), 0, 0, 0, (mkRat (-1000) 27), 0], ![0, 0, 0, 0, (mkRat (-400) 9), (mkRat 400 9), 0, 0, 0], coordinateRow82, coordinateRow80, coordinateRow78, coordinateRow76, coordinateRow74], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex28 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow92],
       ![coordinateRow93, coordinateRow13, coordinateRow94, coordinateRow95, coordinateRow96, coordinateRow11, ![(mkRat (-917) 3), (mkRat 1883 3), (mkRat (-917) 3), -1239, 161, (mkRat (-917) 3), 161, 161, 161], coordinateRow97, coordinateRow98], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex29 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow90, coordinateRow99, coordinateRow92],
       ![coordinateRow93, coordinateRow13, coordinateRow94, coordinateRow95, coordinateRow96, coordinateRow11, ![0, (mkRat 2800 3), 0, 0, (mkRat (-1400) 3), 0, 0, 0, 0], coordinateRow100, coordinateRow101], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex30 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow102, coordinateRow91, coordinateRow92],
       ![coordinateRow93, coordinateRow13, coordinateRow94, coordinateRow95, coordinateRow96, coordinateRow103, ![(mkRat 393 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat 1593 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)], coordinateRow104, coordinateRow98], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex31 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow102, coordinateRow92, coordinateRow105],
       ![coordinateRow93, coordinateRow13, coordinateRow94, coordinateRow95, coordinateRow96, coordinateRow103, coordinateRow106, coordinateRow107, coordinateRow108], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex32 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow99, coordinateRow109, coordinateRow105],
       ![coordinateRow93, coordinateRow13, coordinateRow94, coordinateRow95, coordinateRow96, coordinateRow110, coordinateRow111, ![(mkRat (-917) 4), (mkRat (-6517) 4), (mkRat (-917) 4), (mkRat (-917) 4), (mkRat 1883 4), (mkRat (-917) 4), (mkRat 483 4), (mkRat 483 4), (mkRat 483 4)], coordinateRow112], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex33 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow99, coordinateRow92, coordinateRow105],
       ![coordinateRow93, coordinateRow13, coordinateRow94, coordinateRow95, coordinateRow96, coordinateRow110, coordinateRow100, ![(mkRat 3013 12), (mkRat 21413 12), (mkRat 3013 12), (mkRat 3013 12), (mkRat (-6187) 12), (mkRat 3013 12), (mkRat (-529) 4), (mkRat (-529) 4), (mkRat (-529) 4)], coordinateRow108], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex34 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow113, coordinateRow102, coordinateRow91, coordinateRow92],
       ![coordinateRow93, coordinateRow13, coordinateRow94, coordinateRow95, coordinateRow114, coordinateRow115, coordinateRow50, coordinateRow104, coordinateRow98], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex35 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow113, coordinateRow102, coordinateRow92, coordinateRow105],
       ![coordinateRow93, coordinateRow13, coordinateRow94, coordinateRow95, coordinateRow114, coordinateRow115, coordinateRow116, coordinateRow107, coordinateRow108], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex36 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow113, coordinateRow117, coordinateRow92, coordinateRow105],
       ![coordinateRow93, coordinateRow13, coordinateRow94, coordinateRow95, coordinateRow114, coordinateRow18, coordinateRow118, coordinateRow107, coordinateRow119], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex37 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow120, coordinateRow99, coordinateRow109, coordinateRow105],
       ![coordinateRow93, coordinateRow13, coordinateRow94, coordinateRow95, coordinateRow121, coordinateRow122, coordinateRow111, coordinateRow123, coordinateRow112], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex38 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow120, coordinateRow99, coordinateRow92, coordinateRow105],
       ![coordinateRow93, coordinateRow13, coordinateRow94, coordinateRow95, coordinateRow121, coordinateRow122, ![(mkRat (-3275) 12), (mkRat 6725 12), (mkRat 6725 12), (mkRat (-4425) 4), (mkRat (-3275) 12), (mkRat (-3275) 12), (mkRat 575 4), (mkRat 575 4), (mkRat 575 4)], coordinateRow124, coordinateRow119], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex39 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow120, coordinateRow117, coordinateRow92, coordinateRow105],
       ![coordinateRow93, coordinateRow13, coordinateRow94, coordinateRow95, coordinateRow121, coordinateRow15, coordinateRow125, coordinateRow107, coordinateRow119], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex40 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow126, coordinateRow88, coordinateRow113, coordinateRow102, coordinateRow105],
       ![coordinateRow93, coordinateRow13, coordinateRow94, coordinateRow127, coordinateRow128, coordinateRow114, coordinateRow115, coordinateRow116, coordinateRow129], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex41 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow126, coordinateRow88, coordinateRow113, coordinateRow117, coordinateRow105],
       ![coordinateRow93, coordinateRow13, coordinateRow94, coordinateRow127, coordinateRow128, coordinateRow114, coordinateRow18, coordinateRow118, coordinateRow130], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex42 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow126, coordinateRow88, coordinateRow89, coordinateRow102, coordinateRow105],
       ![coordinateRow93, coordinateRow13, coordinateRow94, coordinateRow127, coordinateRow128, coordinateRow96, coordinateRow103, coordinateRow106, coordinateRow129], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex43 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow126, coordinateRow88, coordinateRow89, coordinateRow109, coordinateRow105],
       ![coordinateRow93, coordinateRow13, coordinateRow94, coordinateRow127, coordinateRow128, coordinateRow96, coordinateRow110, ![(mkRat (-917) 4), (mkRat (-917) 4), (mkRat (-917) 4), (mkRat (-3717) 4), (mkRat 1883 4), (mkRat (-917) 4), (mkRat 483 4), (mkRat 483 4), (mkRat 483 4)], coordinateRow112], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex44 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow126, coordinateRow88, coordinateRow120, coordinateRow117, coordinateRow105],
       ![coordinateRow93, coordinateRow13, coordinateRow94, coordinateRow127, coordinateRow128, coordinateRow121, coordinateRow15, coordinateRow125, coordinateRow130], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex45 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow126, coordinateRow88, coordinateRow120, coordinateRow109, coordinateRow105],
       ![coordinateRow93, coordinateRow13, coordinateRow94, coordinateRow127, coordinateRow128, coordinateRow121, coordinateRow122, ![(mkRat (-917) 4), (mkRat 1883 4), (mkRat 1883 4), (mkRat (-3717) 4), (mkRat (-917) 4), (mkRat (-917) 4), (mkRat 483 4), (mkRat 483 4), (mkRat 483 4)], coordinateRow112], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex46 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow126, coordinateRow131, coordinateRow113, coordinateRow102, coordinateRow105],
       ![coordinateRow93, coordinateRow13, coordinateRow94, coordinateRow127, coordinateRow132, coordinateRow133, coordinateRow134, coordinateRow116, coordinateRow129], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex47 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow126, coordinateRow131, coordinateRow113, coordinateRow117, coordinateRow105],
       ![coordinateRow93, coordinateRow13, coordinateRow94, coordinateRow127, coordinateRow132, coordinateRow133, coordinateRow135, coordinateRow118, coordinateRow130], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex48 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow136, coordinateRow113, coordinateRow102, coordinateRow91, coordinateRow92],
       ![coordinateRow93, coordinateRow13, coordinateRow94, coordinateRow137, coordinateRow138, coordinateRow134, coordinateRow50, coordinateRow104, coordinateRow98], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex49 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow136, coordinateRow113, coordinateRow102, coordinateRow92, coordinateRow105],
       ![coordinateRow93, coordinateRow13, coordinateRow94, coordinateRow137, coordinateRow138, coordinateRow134, coordinateRow116, coordinateRow107, coordinateRow108], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex50 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow136, coordinateRow113, coordinateRow117, coordinateRow92, coordinateRow105],
       ![coordinateRow93, coordinateRow13, coordinateRow94, coordinateRow137, coordinateRow138, coordinateRow135, coordinateRow118, coordinateRow107, coordinateRow119], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex51 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow136, coordinateRow131, coordinateRow113, coordinateRow102, coordinateRow105],
       ![coordinateRow93, coordinateRow13, coordinateRow94, coordinateRow137, coordinateRow139, coordinateRow140, coordinateRow134, coordinateRow116, coordinateRow129], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex52 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow136, coordinateRow131, coordinateRow113, coordinateRow117, coordinateRow105],
       ![coordinateRow93, coordinateRow13, coordinateRow94, coordinateRow137, coordinateRow139, coordinateRow140, coordinateRow135, coordinateRow118, coordinateRow130], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex53 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow141, coordinateRow87, coordinateRow126, coordinateRow88, coordinateRow113, coordinateRow117],
       ![coordinateRow93, coordinateRow13, coordinateRow142, coordinateRow143, coordinateRow127, coordinateRow144, coordinateRow114, coordinateRow18, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex54 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow141, coordinateRow87, coordinateRow126, coordinateRow88, coordinateRow120, coordinateRow117],
       ![coordinateRow93, coordinateRow13, coordinateRow142, coordinateRow143, coordinateRow127, coordinateRow144, coordinateRow121, coordinateRow15, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex55 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow141, coordinateRow87, coordinateRow126, coordinateRow131, coordinateRow113, coordinateRow117],
       ![coordinateRow93, coordinateRow13, coordinateRow142, coordinateRow143, coordinateRow127, ![0, (mkRat (-1300) 3), (mkRat 1300 3), (mkRat (-2600) 3), (mkRat 1300 3), (mkRat (-1300) 3), (mkRat 1300 3), 0, 0], coordinateRow133, coordinateRow135, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex56 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow141, coordinateRow87, coordinateRow136, coordinateRow131, coordinateRow113, coordinateRow117],
       ![coordinateRow93, coordinateRow13, coordinateRow142, coordinateRow143, ![(mkRat (-1700) 3), 0, (mkRat 1700 3), (mkRat (-3400) 3), (mkRat 1700 3), (mkRat (-1700) 3), (mkRat 1700 3), 0, 0], ![0, (mkRat 1600 3), (mkRat (-1600) 3), (mkRat 3200 3), (mkRat (-1600) 3), (mkRat 1600 3), (mkRat (-1600) 3), 0, 0], coordinateRow145, coordinateRow135, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex57 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow141, coordinateRow146, coordinateRow136, coordinateRow131, coordinateRow113, coordinateRow117],
       ![coordinateRow93, coordinateRow13, coordinateRow142, ![-350, -700, -350, 0, 350, -350, 350, 0, 0], ![(mkRat 950 3), 0, (mkRat (-950) 3), (mkRat 1900 3), (mkRat (-950) 3), (mkRat 950 3), (mkRat (-950) 3), 0, 0], coordinateRow147, coordinateRow145, coordinateRow135, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex58 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow148, coordinateRow136, coordinateRow113, coordinateRow102, coordinateRow91, coordinateRow92],
       ![coordinateRow93, coordinateRow13, coordinateRow149, coordinateRow150, coordinateRow151, coordinateRow134, coordinateRow50, coordinateRow104, coordinateRow98], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex59 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow148, coordinateRow136, coordinateRow113, coordinateRow102, coordinateRow92, coordinateRow105],
       ![coordinateRow93, coordinateRow13, coordinateRow149, coordinateRow150, coordinateRow151, coordinateRow134, coordinateRow116, coordinateRow107, coordinateRow108], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex60 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow148, coordinateRow136, coordinateRow113, coordinateRow117, coordinateRow92, coordinateRow105],
       ![coordinateRow93, coordinateRow13, coordinateRow149, coordinateRow150, coordinateRow151, coordinateRow135, coordinateRow118, coordinateRow107, coordinateRow119], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex61 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow148, coordinateRow136, coordinateRow131, coordinateRow113, coordinateRow102, coordinateRow105],
       ![coordinateRow93, coordinateRow13, coordinateRow149, coordinateRow150, coordinateRow147, coordinateRow140, coordinateRow134, coordinateRow116, coordinateRow129], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex62 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow148, coordinateRow136, coordinateRow131, coordinateRow113, coordinateRow117, coordinateRow105],
       ![coordinateRow93, coordinateRow13, coordinateRow149, coordinateRow150, coordinateRow147, coordinateRow140, coordinateRow135, coordinateRow118, coordinateRow130], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex63 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow148, coordinateRow146, coordinateRow136, coordinateRow131, coordinateRow113, coordinateRow117],
       ![coordinateRow93, coordinateRow13, coordinateRow149, ![(mkRat 800 3), (mkRat 1600 3), (mkRat 800 3), 0, (mkRat (-800) 3), (mkRat 800 3), (mkRat (-800) 3), 0, 0], coordinateRow152, coordinateRow147, coordinateRow145, coordinateRow135, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex64 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow153, coordinateRow148, coordinateRow136, coordinateRow113, coordinateRow102, coordinateRow91, coordinateRow92],
       ![coordinateRow93, coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow151, coordinateRow134, coordinateRow50, coordinateRow104, coordinateRow98], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex65 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow153, coordinateRow148, coordinateRow136, coordinateRow113, coordinateRow102, coordinateRow92, coordinateRow105],
       ![coordinateRow93, coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow151, coordinateRow134, coordinateRow116, coordinateRow107, coordinateRow108], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex66 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow153, coordinateRow148, coordinateRow136, coordinateRow113, coordinateRow117, coordinateRow92, coordinateRow105],
       ![coordinateRow93, coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow151, coordinateRow135, coordinateRow118, coordinateRow107, coordinateRow119], 0, []⟩

end LeanGoldbach.CubeRootNinePolytopePart17
