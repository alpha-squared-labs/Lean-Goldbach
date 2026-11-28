/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootNinePolytopePart18

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 0). -/
noncomputable def coordinateRow0 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 31 200), (mkRat 193 1000), (mkRat 231 1000), (mkRat 231 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 1). -/
noncomputable def coordinateRow1 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 107 700), (mkRat 269 1400), (mkRat 81 350), (mkRat 81 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 2). -/
noncomputable def coordinateRow2 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 41 1000), (mkRat 19 125), (mkRat 193 1000), (mkRat 231 1000), (mkRat 231 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 3). -/
noncomputable def coordinateRow3 : Fin 9 → ℚ := ![(mkRat 13 350), (mkRat 13 350), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 107 700), (mkRat 269 1400), (mkRat 81 350), (mkRat 81 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 4). -/
noncomputable def coordinateRow4 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 150), (mkRat 23 120), (mkRat 23 100), (mkRat 7 30)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 5). -/
noncomputable def coordinateRow5 : Fin 9 → ℚ := ![(mkRat 53 1400), (mkRat 53 1400), (mkRat 53 1400), (mkRat 11 280), (mkRat 11 280), (mkRat 107 700), (mkRat 269 1400), (mkRat 81 350), (mkRat 81 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 6). -/
noncomputable def coordinateRow6 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 29 760), (mkRat 29 760), (mkRat 151 3800), (mkRat 151 3800), (mkRat 293 1900), (mkRat 29 152), (mkRat 219 950), (mkRat 219 950)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 7). -/
noncomputable def coordinateRow7 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 1 25), (mkRat 1 25), (mkRat 23 150), (mkRat 23 120), (mkRat 23 100), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 8). -/
noncomputable def coordinateRow8 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 107 700), (mkRat 269 1400), (mkRat 321 1400), (mkRat 321 1400)]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow9 : Fin 9 → ℚ := ![-115, -115, -115, -115, -115, (mkRat 655 3), (mkRat 655 3), -115, -115]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow10 : Fin 9 → ℚ := ![(mkRat (-700) 3), (mkRat 700 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow11 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0, 0]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow12 : Fin 9 → ℚ := ![0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow13 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, -300, 300]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow14 : Fin 9 → ℚ := ![(mkRat 917 4), (mkRat 917 4), (mkRat (-1883) 4), (mkRat 917 4), (mkRat (-1883) 4), (mkRat (-1883) 4), (mkRat (-483) 4), (mkRat 2317 4), (mkRat (-483) 4)]
/-- Rational coefficient vector 15 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow15 : Fin 9 → ℚ := ![-393, -393, -393, 807, 207, 207, 807, -993, 207]
/-- Rational coefficient vector 16 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow16 : Fin 9 → ℚ := ![(mkRat 917 3), (mkRat 917 3), (mkRat 917 3), -161, -161, -161, -161, (mkRat 917 3), -161]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 17). -/
noncomputable def coordinateRow17 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 200), (mkRat 19 100), (mkRat 369 1600), (mkRat 369 1600)]
/-- Rational coefficient vector 18 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow18 : Fin 9 → ℚ := ![(mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat (-1076) 3), -92, -92, (mkRat (-1076) 3), (mkRat 1324 3), -92]
/-- Rational coefficient vector 19 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow19 : Fin 9 → ℚ := ![(mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 20). -/
noncomputable def coordinateRow20 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 79 2000), (mkRat 79 2000), (mkRat 19 125), (mkRat 193 1000), (mkRat 231 1000), (mkRat 231 1000)]
/-- Rational coefficient vector 21 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow21 : Fin 9 → ℚ := ![(mkRat 917 2), (mkRat 917 2), (mkRat (-483) 2), (mkRat (-483) 2), (mkRat (-483) 2), (mkRat (-483) 2), (mkRat (-1883) 2), (mkRat 2317 2), (mkRat (-483) 2)]
/-- Rational coefficient vector 22 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow22 : Fin 9 → ℚ := ![(mkRat (-393) 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat 807 2), (mkRat 807 2), (mkRat 207 2), (mkRat (-993) 2), (mkRat 207 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 23). -/
noncomputable def coordinateRow23 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 121 800), (mkRat 31 160), (mkRat 369 1600), (mkRat 369 1600)]
/-- Rational coefficient vector 24 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow24 : Fin 9 → ℚ := ![(mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat (-1076) 3), (mkRat (-1076) 3), (mkRat (-1076) 3), -92, (mkRat 1324 3), -92]
/-- Rational coefficient vector 25 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow25 : Fin 9 → ℚ := ![(mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 26). -/
noncomputable def coordinateRow26 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 150), (mkRat 23 120), (mkRat 139 600), (mkRat 139 600)]
/-- Rational coefficient vector 27 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow27 : Fin 9 → ℚ := ![0, 0, -700, 700, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 28). -/
noncomputable def coordinateRow28 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 200), (mkRat 19 100), (mkRat 183 800), (mkRat 93 400)]
/-- Rational coefficient vector 29 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow29 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2)]
/-- Rational coefficient vector 30 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow30 : Fin 9 → ℚ := ![(mkRat (-524) 3), (mkRat (-524) 3), (mkRat 1076 3), (mkRat (-524) 3), (mkRat 1076 3), (mkRat 1076 3), 92, (mkRat (-1324) 3), 92]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow31 : Fin 9 → ℚ := ![(mkRat 2489 6), (mkRat 2489 6), (mkRat (-437) 2), (mkRat (-437) 2), (mkRat (-437) 2), (mkRat (-437) 2), (mkRat (-5111) 6), (mkRat 6289 6), (mkRat (-437) 2)]
/-- Rational coefficient vector 32 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow32 : Fin 9 → ℚ := ![0, 0, (mkRat (-1900) 3), (mkRat 1900 3), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 33). -/
noncomputable def coordinateRow33 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 107 700), (mkRat 269 1400), (mkRat 159 700), (mkRat 81 350)]
/-- Rational coefficient vector 34 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow34 : Fin 9 → ℚ := ![(mkRat (-917) 6), (mkRat (-917) 6), (mkRat 161 2), (mkRat 161 2), (mkRat 161 2), (mkRat 161 2), (mkRat 1883 6), (mkRat (-2317) 6), (mkRat 161 2)]
/-- Rational coefficient vector 35 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow35 : Fin 9 → ℚ := ![0, 0, -600, 600, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 36). -/
noncomputable def coordinateRow36 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 121 800), (mkRat 31 160), (mkRat 183 800), (mkRat 93 400)]
/-- Rational coefficient vector 37 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow37 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat 393 2)]
/-- Rational coefficient vector 38 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow38 : Fin 9 → ℚ := ![(mkRat (-524) 3), (mkRat (-524) 3), 92, 92, 92, 92, (mkRat 1076 3), (mkRat (-1324) 3), 92]
/-- Rational coefficient vector 39 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow39 : Fin 9 → ℚ := ![(mkRat 655 3), (mkRat 655 3), (mkRat (-1345) 3), (mkRat 655 3), (mkRat (-1345) 3), (mkRat (-1345) 3), -115, (mkRat 1655 3), -115]
/-- Rational coefficient vector 40 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow40 : Fin 9 → ℚ := ![0, 0, (mkRat (-2000) 3), (mkRat 2000 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 41 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow41 : Fin 9 → ℚ := ![(mkRat (-917) 6), (mkRat (-917) 6), (mkRat 1883 6), (mkRat (-917) 6), (mkRat 1883 6), (mkRat 1883 6), (mkRat 161 2), (mkRat (-2317) 6), (mkRat 161 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 42). -/
noncomputable def coordinateRow42 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 97 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 2 13), (mkRat 497 2600), (mkRat 3 13), (mkRat 3 13)]
/-- Rational coefficient vector 43 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow43 : Fin 9 → ℚ := ![(mkRat 917 3), -161, -161, (mkRat 917 3), (mkRat (-1883) 3), (mkRat (-1883) 3), -161, (mkRat 917 3), (mkRat 917 3)]
/-- Rational coefficient vector 44 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow44 : Fin 9 → ℚ := ![(mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 3497 6), (mkRat (-1703) 6), (mkRat 3497 6), (mkRat 3497 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-1703) 6)]
/-- Rational coefficient vector 45 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow45 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3)]
/-- Rational coefficient vector 46 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow46 : Fin 9 → ℚ := ![(mkRat 524 3), (mkRat 524 3), -92, -92, -92, -92, (mkRat (-1076) 3), (mkRat 524 3), (mkRat 524 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 47). -/
noncomputable def coordinateRow47 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 1 24), (mkRat 23 150), (mkRat 23 120), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 48 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow48 : Fin 9 → ℚ := ![(mkRat 655 3), -115, -115, -115, -115, (mkRat (-1345) 3), -115, (mkRat 655 3), (mkRat 655 3)]
/-- Rational coefficient vector 49 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow49 : Fin 9 → ℚ := ![(mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat 807 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2)]
/-- Rational coefficient vector 50 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow50 : Fin 9 → ℚ := ![0, (mkRat (-1300) 3), (mkRat 1300 3), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 51). -/
noncomputable def coordinateRow51 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 150), (mkRat 39 200), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 52 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow52 : Fin 9 → ℚ := ![(mkRat 310 3), (mkRat 310 3), -230, -230, -230, (mkRat 310 3), -230, (mkRat 310 3), (mkRat 310 3)]
/-- Rational coefficient vector 53 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow53 : Fin 9 → ℚ := ![(mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2), (mkRat 207 2), (mkRat 207 2), (mkRat 807 2), (mkRat (-393) 2), (mkRat (-393) 2)]
/-- Rational coefficient vector 54 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow54 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-700) 3), (mkRat 700 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 55). -/
noncomputable def coordinateRow55 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 200), (mkRat 31 160), (mkRat 183 800), (mkRat 183 800)]
/-- Rational coefficient vector 56 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow56 : Fin 9 → ℚ := ![0, 0, 0, -300, 300, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 57). -/
noncomputable def coordinateRow57 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 47 300), (mkRat 23 120), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 58 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow58 : Fin 9 → ℚ := ![(mkRat 310 3), -230, -230, -230, -230, -230, (mkRat 310 3), (mkRat 310 3), (mkRat 310 3)]
/-- Rational coefficient vector 59 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow59 : Fin 9 → ℚ := ![(mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2), (mkRat 207 2), (mkRat 207 2), (mkRat 807 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2)]
/-- Rational coefficient vector 60 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow60 : Fin 9 → ℚ := ![-131, -131, 269, -131, 269, 269, 69, -331, 69]
/-- Rational coefficient vector 61 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow61 : Fin 9 → ℚ := ![131, 131, 131, -269, -269, -269, -69, 331, -69]
/-- Rational coefficient vector 62 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow62 : Fin 9 → ℚ := ![-131, 69, 69, -131, 269, 269, 69, -131, -131]
/-- Rational coefficient vector 63 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow63 : Fin 9 → ℚ := ![-131, -131, 269, -131, 269, 269, 69, -131, -131]
/-- Rational coefficient vector 64 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow64 : Fin 9 → ℚ := ![-131, 69, 69, 69, 69, 269, 69, -131, -131]
/-- Rational coefficient vector 65 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow65 : Fin 9 → ℚ := ![-131, -131, 69, 69, 69, 69, 269, -131, -131]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 66). -/
noncomputable def coordinateRow66 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 207 1400), (mkRat 69 350), (mkRat 31 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 67). -/
noncomputable def coordinateRow67 : Fin 9 → ℚ := ![(mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 3 50), (mkRat 19 200), (mkRat 31 200), (mkRat 81 400), (mkRat 119 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 68). -/
noncomputable def coordinateRow68 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 207 1400), (mkRat 37 175), (mkRat 207 700)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 69). -/
noncomputable def coordinateRow69 : Fin 9 → ℚ := ![(mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 43 400), (mkRat 31 200), (mkRat 81 400), (mkRat 119 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 70). -/
noncomputable def coordinateRow70 : Fin 9 → ℚ := ![(mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 43 800), (mkRat 43 800), (mkRat 19 200), (mkRat 31 200), (mkRat 81 400), (mkRat 119 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 71). -/
noncomputable def coordinateRow71 : Fin 9 → ℚ := ![(mkRat 83 1800), (mkRat 83 1800), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 22 225), (mkRat 31 200), (mkRat 181 900), (mkRat 269 900)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 72). -/
noncomputable def coordinateRow72 : Fin 9 → ℚ := ![(mkRat 111 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 1300), (mkRat 393 2600), (mkRat 131 650), (mkRat 393 1300)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 73). -/
noncomputable def coordinateRow73 : Fin 9 → ℚ := ![(mkRat 173 3800), (mkRat 173 3800), (mkRat 193 3800), (mkRat 193 3800), (mkRat 193 3800), (mkRat 193 1900), (mkRat 579 3800), (mkRat 193 950), (mkRat 569 1900)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 74). -/
noncomputable def coordinateRow74 : Fin 9 → ℚ := ![(mkRat 159 3400), (mkRat 159 3400), (mkRat 179 3400), (mkRat 179 3400), (mkRat 179 3400), (mkRat 179 1700), (mkRat 497 3400), (mkRat 169 850), (mkRat 507 1700)]
/-- Rational coefficient vector 75 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow75 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20)]
/-- Rational coefficient vector 76 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow76 : Fin 9 → ℚ := ![0, 0, 0, -80, 80, 0, 0, 0, 0]
/-- Rational coefficient vector 77 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow77 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-483) 20)]
/-- Rational coefficient vector 78 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow78 : Fin 9 → ℚ := ![(mkRat 262 5), (mkRat 262 5), (mkRat (-138) 5), (mkRat (-138) 5), (mkRat (-138) 5), (mkRat 262 5), (mkRat 262 5), (mkRat (-138) 5), (mkRat (-138) 5)]
/-- Rational coefficient vector 79 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow79 : Fin 9 → ℚ := ![0, 0, -160, 160, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 80 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow80 : Fin 9 → ℚ := ![(mkRat 1179 10), (mkRat 1179 10), (mkRat 2979 10), (mkRat (-621) 10), (mkRat (-621) 10), (mkRat (-621) 10), (mkRat 1179 10), (mkRat (-621) 10), (mkRat (-621) 10)]
/-- Rational coefficient vector 81 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow81 : Fin 9 → ℚ := ![-130, 130, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 82 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow82 : Fin 9 → ℚ := ![(mkRat 2227 40), (mkRat 2227 40), (mkRat 2227 40), (mkRat 2227 40), (mkRat 2227 40), (mkRat 2227 40), (mkRat (-1173) 40), (mkRat (-1173) 40), (mkRat (-1173) 40)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 83). -/
noncomputable def coordinateRow83 : Fin 9 → ℚ := ![(mkRat 13 300), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 11 75), (mkRat 119 600), (mkRat 181 600)]
/-- Rational coefficient vector 84 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow84 : Fin 9 → ℚ := ![(mkRat (-2227) 20), (mkRat (-5627) 20), (mkRat (-2227) 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat (-2227) 20), (mkRat 1173 20), (mkRat 1173 20)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 85). -/
noncomputable def coordinateRow85 : Fin 9 → ℚ := ![(mkRat 19 400), (mkRat 19 400), (mkRat 43 800), (mkRat 43 800), (mkRat 43 800), (mkRat 81 800), (mkRat 119 800), (mkRat 157 800), (mkRat 119 400)]
/-- Rational coefficient vector 86 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow86 : Fin 9 → ℚ := ![(mkRat (-2979) 20), (mkRat (-2979) 20), (mkRat 2421 20), (mkRat (-1179) 20), (mkRat (-1179) 20), (mkRat (-1179) 20), (mkRat 621 20), (mkRat 621 20), (mkRat 621 20)]
/-- Rational coefficient vector 87 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow87 : Fin 9 → ℚ := ![-120, 120, 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 88). -/
noncomputable def coordinateRow88 : Fin 9 → ℚ := ![(mkRat 159 3400), (mkRat 159 3400), (mkRat 159 3400), (mkRat 179 3400), (mkRat 179 3400), (mkRat 169 1700), (mkRat 517 3400), (mkRat 87 425), (mkRat 507 1700)]
/-- Rational coefficient vector 89 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow89 : Fin 9 → ℚ := ![(mkRat 524 5), (mkRat 524 5), (mkRat 524 5), (mkRat 524 5), (mkRat (-276) 5), (mkRat (-276) 5), (mkRat 524 5), (mkRat (-276) 5), (mkRat (-276) 5)]
/-- Rational coefficient vector 90 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow90 : Fin 9 → ℚ := ![(mkRat (-2227) 20), (mkRat (-2227) 20), (mkRat (-5627) 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat (-2227) 20), (mkRat 1173 20), (mkRat 1173 20)]
/-- Rational coefficient vector 91 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow91 : Fin 9 → ℚ := ![0, -170, 170, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 92). -/
noncomputable def coordinateRow92 : Fin 9 → ℚ := ![(mkRat 29 600), (mkRat 29 600), (mkRat 29 600), (mkRat 11 200), (mkRat 11 200), (mkRat 31 300), (mkRat 29 200), (mkRat 1 5), (mkRat 89 300)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 93). -/
noncomputable def coordinateRow93 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 79 1400), (mkRat 79 1400), (mkRat 69 700), (mkRat 207 1400), (mkRat 69 350), (mkRat 207 700)]
/-- Rational coefficient vector 94 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow94 : Fin 9 → ℚ := ![(mkRat (-662) 5), (mkRat (-662) 5), (mkRat (-262) 5), (mkRat 538 5), (mkRat (-262) 5), (mkRat (-262) 5), (mkRat 138 5), (mkRat 138 5), (mkRat 138 5)]
/-- Rational coefficient vector 95 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow95 : Fin 9 → ℚ := ![(mkRat 2317 20), (mkRat 2317 20), (mkRat (-1883) 20), (mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20)]
/-- Rational coefficient vector 96 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow96 : Fin 9 → ℚ := ![(mkRat 524 5), (mkRat 524 5), (mkRat 1324 5), (mkRat (-276) 5), (mkRat (-276) 5), (mkRat (-276) 5), (mkRat 524 5), (mkRat (-276) 5), (mkRat (-276) 5)]
/-- Rational coefficient vector 97 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow97 : Fin 9 → ℚ := ![(mkRat (-393) 4), (mkRat (-393) 4), (mkRat (-993) 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4), (mkRat (-393) 4), (mkRat 207 4), (mkRat 207 4)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 98). -/
noncomputable def coordinateRow98 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 227 1400), (mkRat 69 350), (mkRat 207 700)]
/-- Rational coefficient vector 99 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow99 : Fin 9 → ℚ := ![0, -80, -80, 0, 0, 80, 0, 0, 0]
/-- Rational coefficient vector 100 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow100 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat 2317 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20)]
/-- Rational coefficient vector 101 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow101 : Fin 9 → ℚ := ![(mkRat 662 5), (mkRat (-138) 5), (mkRat 262 5), (mkRat 262 5), (mkRat 262 5), (mkRat 262 5), (mkRat (-138) 5), (mkRat (-138) 5), (mkRat (-138) 5)]
/-- Rational coefficient vector 102 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow102 : Fin 9 → ℚ := ![0, -180, 180, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 103 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow103 : Fin 9 → ℚ := ![(mkRat (-4303) 20), (mkRat 897 20), (mkRat (-1703) 20), (mkRat (-1703) 20), (mkRat (-1703) 20), (mkRat (-1703) 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20)]
/-- Rational coefficient vector 104 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow104 : Fin 9 → ℚ := ![(mkRat 393 5), (mkRat 393 5), (mkRat 393 5), (mkRat 393 5), (mkRat 393 5), (mkRat 393 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat (-207) 5)]
/-- Rational coefficient vector 105 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow105 : Fin 9 → ℚ := ![0, -160, 160, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 106). -/
noncomputable def coordinateRow106 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 31 200), (mkRat 19 100), (mkRat 22 75)]
/-- Rational coefficient vector 107 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow107 : Fin 9 → ℚ := ![(mkRat 993 10), (mkRat 993 10), (mkRat 393 10), (mkRat (-807) 10), (mkRat 393 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10)]
/-- Rational coefficient vector 108 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow108 : Fin 9 → ℚ := ![0, 0, -140, 140, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 109). -/
noncomputable def coordinateRow109 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 79 700), (mkRat 207 1400), (mkRat 69 350), (mkRat 207 700)]
/-- Rational coefficient vector 110 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow110 : Fin 9 → ℚ := ![-80, -80, -80, 80, -80, 0, 80, 0, 0]
/-- Rational coefficient vector 111 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow111 : Fin 9 → ℚ := ![(mkRat 2317 20), (mkRat 2317 20), (mkRat 917 20), (mkRat (-1883) 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20)]
/-- Rational coefficient vector 112 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow112 : Fin 9 → ℚ := ![(mkRat 917 10), (mkRat 917 10), (mkRat 917 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat (-483) 10)]
/-- Rational coefficient vector 113 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow113 : Fin 9 → ℚ := ![(mkRat 393 10), (mkRat 993 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 114). -/
noncomputable def coordinateRow114 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 13 150), (mkRat 31 200), (mkRat 31 150), (mkRat 22 75)]
/-- Rational coefficient vector 115 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow115 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-483) 20)]
/-- Rational coefficient vector 116 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow116 : Fin 9 → ℚ := ![0, 60, 60, 0, 0, -60, 0, 0, 0]
/-- Rational coefficient vector 117 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow117 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 118). -/
noncomputable def coordinateRow118 : Fin 9 → ℚ := ![(mkRat 11 200), (mkRat 11 200), (mkRat 11 200), (mkRat 11 200), (mkRat 11 200), (mkRat 9 100), (mkRat 29 200), (mkRat 1 5), (mkRat 29 100)]
/-- Rational coefficient vector 119 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow119 : Fin 9 → ℚ := ![(mkRat 393 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 120). -/
noncomputable def coordinateRow120 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 83 600), (mkRat 31 150), (mkRat 22 75)]
/-- Rational coefficient vector 121 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow121 : Fin 9 → ℚ := ![(mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-1883) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20)]
/-- Rational coefficient vector 122 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow122 : Fin 9 → ℚ := ![60, 60, 60, -60, 60, 0, -60, 0, 0]
/-- Rational coefficient vector 123 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow123 : Fin 9 → ℚ := ![0, -70, -70, 0, 0, 70, 0, 0, 0]
/-- Rational coefficient vector 124 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow124 : Fin 9 → ℚ := ![0, 50, 50, 0, 0, -50, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 125). -/
noncomputable def coordinateRow125 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 89 1400), (mkRat 69 700), (mkRat 207 1400), (mkRat 69 350), (mkRat 207 700)]
/-- Rational coefficient vector 126 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow126 : Fin 9 → ℚ := ![(mkRat (-138) 5), (mkRat (-138) 5), (mkRat (-138) 5), (mkRat (-138) 5), (mkRat (-138) 5), (mkRat (-138) 5), (mkRat 262 5), (mkRat 262 5), (mkRat (-138) 5)]
/-- Rational coefficient vector 127 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow127 : Fin 9 → ℚ := ![(mkRat 483 20), (mkRat 483 20), (mkRat 483 20), (mkRat (-917) 20), (mkRat 1883 20), (mkRat 483 20), (mkRat (-917) 20), (mkRat (-917) 20), (mkRat 483 20)]
/-- Rational coefficient vector 128 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow128 : Fin 9 → ℚ := ![(mkRat 393 10), (mkRat 393 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat (-207) 10)]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow129 : Fin 9 → ℚ := ![131, 331, 131, -69, -69, -69, 131, -69, -69]
/-- Rational coefficient vector 130 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow130 : Fin 9 → ℚ := ![331, 331, -269, 131, 131, 131, -69, -69, -69]
/-- Rational coefficient vector 131 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow131 : Fin 9 → ℚ := ![593, 593, 393, -7, -7, -7, 193, -207, -207]
/-- Rational coefficient vector 132 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow132 : Fin 9 → ℚ := ![1, 1, 1, -1, 1, 0, -1, 0, 0]
/-- Rational coefficient vector 133 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow133 : Fin 9 → ℚ := ![331, 331, 131, -269, 131, 131, -69, -69, -69]
/-- Rational coefficient vector 134 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow134 : Fin 9 → ℚ := ![69, 69, 69, -131, 269, 69, -131, -131, 69]
/-- Rational coefficient vector 135 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow135 : Fin 9 → ℚ := ![131, 531, -269, 131, 131, 131, -69, -69, -69]
/-- Rational coefficient vector 136 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow136 : Fin 9 → ℚ := ![-331, 69, -131, -131, -131, -131, 69, 69, 69]
/-- Rational coefficient vector 137 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow137 : Fin 9 → ℚ := ![1, 0, 0, -1, 1, 1, -1, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 138). -/
noncomputable def coordinateRow138 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 241 1800), (mkRat 317 1800), (mkRat 131 600), (mkRat 469 1800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 139). -/
noncomputable def coordinateRow139 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 89 1800), (mkRat 19 150), (mkRat 317 1800), (mkRat 131 600), (mkRat 469 1800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 140). -/
noncomputable def coordinateRow140 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 179 800), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 141). -/
noncomputable def coordinateRow141 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 69 320), (mkRat 427 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 142). -/
noncomputable def coordinateRow142 : Fin 9 → ℚ := ![(mkRat 59 1500), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 1000), (mkRat 131 750), (mkRat 131 600), (mkRat 131 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 143). -/
noncomputable def coordinateRow143 : Fin 9 → ℚ := ![(mkRat 159 3800), (mkRat 159 3800), (mkRat 159 3800), (mkRat 43 950), (mkRat 43 950), (mkRat 49 380), (mkRat 331 1900), (mkRat 417 1900), (mkRat 993 3800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 144). -/
noncomputable def coordinateRow144 : Fin 9 → ℚ := ![(mkRat 173 4200), (mkRat 173 4200), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 109 840), (mkRat 731 4200), (mkRat 131 600), (mkRat 1103 4200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 145). -/
noncomputable def coordinateRow145 : Fin 9 → ℚ := ![(mkRat 159 3800), (mkRat 159 3800), (mkRat 43 950), (mkRat 43 950), (mkRat 43 950), (mkRat 503 3800), (mkRat 649 3800), (mkRat 821 3800), (mkRat 993 3800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 146). -/
noncomputable def coordinateRow146 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 469 3600), (mkRat 69 400), (mkRat 773 3600), (mkRat 469 1800)]
/-- Rational coefficient vector 147 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow147 : Fin 9 → ℚ := ![(mkRat 1179 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat (-621) 13)]
/-- Rational coefficient vector 148 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow148 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1800) 13), (mkRat 1800 13), 0, 0, 0, 0]
/-- Rational coefficient vector 149 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow149 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 150 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow150 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13)]
/-- Rational coefficient vector 151 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow151 : Fin 9 → ℚ := ![(mkRat (-3000) 13), (mkRat 3000 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 152 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow152 : Fin 9 → ℚ := ![0, 0, (mkRat (-3800) 13), (mkRat 3800 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 153 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow153 : Fin 9 → ℚ := ![(mkRat 2358 13), (mkRat 2358 13), (mkRat 2358 13), (mkRat 2358 13), (mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat 2358 13), (mkRat (-1242) 13), (mkRat (-1242) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 154). -/
noncomputable def coordinateRow154 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 179 4000), (mkRat 179 4000), (mkRat 179 4000), (mkRat 511 4000), (mkRat 703 4000), (mkRat 869 4000), (mkRat 131 500)]
/-- Rational coefficient vector 155 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow155 : Fin 9 → ℚ := ![(mkRat 1179 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat (-621) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 156). -/
noncomputable def coordinateRow156 : Fin 9 → ℚ := ![(mkRat 29 680), (mkRat 29 680), (mkRat 29 680), (mkRat 79 1700), (mkRat 79 1700), (mkRat 56 425), (mkRat 29 170), (mkRat 369 1700), (mkRat 883 3400)]
/-- Rational coefficient vector 157 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow157 : Fin 9 → ℚ := ![(mkRat (-2489) 26), (mkRat (-10089) 26), (mkRat (-2489) 26), (mkRat 5111 26), (mkRat (-2489) 26), (mkRat (-2489) 26), (mkRat 1311 26), (mkRat 1311 26), (mkRat 1311 26)]
/-- Rational coefficient vector 158 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow158 : Fin 9 → ℚ := ![(mkRat (-2489) 13), (mkRat (-6289) 13), (mkRat 1311 13), (mkRat (-2489) 13), (mkRat 1311 13), (mkRat 1311 13), (mkRat (-2489) 13), (mkRat 1311 13), (mkRat 1311 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 159). -/
noncomputable def coordinateRow159 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 151 3200), (mkRat 151 3200), (mkRat 207 1600), (mkRat 69 400), (mkRat 69 320), (mkRat 207 800)]
/-- Rational coefficient vector 160 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow160 : Fin 9 → ℚ := ![(mkRat 2096 13), (mkRat 5296 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-1104) 13)]
/-- Rational coefficient vector 161 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow161 : Fin 9 → ℚ := ![0, (mkRat (-3600) 13), (mkRat 3600 13), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 162). -/
noncomputable def coordinateRow162 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 11 240), (mkRat 11 240), (mkRat 19 150), (mkRat 317 1800), (mkRat 131 600), (mkRat 469 1800)]
/-- Rational coefficient vector 163 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow163 : Fin 9 → ℚ := ![(mkRat (-2489) 13), (mkRat (-6289) 13), (mkRat (-2489) 13), (mkRat 1311 13), (mkRat 1311 13), (mkRat 1311 13), (mkRat (-2489) 13), (mkRat 1311 13), (mkRat 1311 13)]
/-- Rational coefficient vector 164 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow164 : Fin 9 → ℚ := ![(mkRat (-1310) 13), (mkRat (-5310) 13), (mkRat 2690 13), (mkRat (-1310) 13), (mkRat (-1310) 13), (mkRat (-1310) 13), (mkRat 690 13), (mkRat 690 13), (mkRat 690 13)]
/-- Rational coefficient vector 165 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow165 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 4248 13), (mkRat (-2152) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 166). -/
noncomputable def coordinateRow166 : Fin 9 → ℚ := ![(mkRat 111 2800), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 93 700), (mkRat 69 400), (mkRat 607 2800), (mkRat 731 2800)]
/-- Rational coefficient vector 167 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow167 : Fin 9 → ℚ := ![(mkRat (-4965) 13), (mkRat (-4965) 13), (mkRat (-1965) 13), (mkRat 4035 13), (mkRat (-1965) 13), (mkRat (-1965) 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13)]
/-- Rational coefficient vector 168 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow168 : Fin 9 → ℚ := ![(mkRat 1834 13), (mkRat 7434 13), (mkRat 1834 13), (mkRat (-3766) 13), (mkRat 1834 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13)]
/-- Rational coefficient vector 169 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow169 : Fin 9 → ℚ := ![0, 0, (mkRat (-3400) 13), (mkRat 3400 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 170 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow170 : Fin 9 → ℚ := ![(mkRat (-2227) 13), (mkRat (-5627) 13), (mkRat (-2227) 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat (-2227) 13), (mkRat 1173 13), (mkRat 1173 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 171). -/
noncomputable def coordinateRow171 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 13 100), (mkRat 7 40), (mkRat 43 200), (mkRat 13 50)]
/-- Rational coefficient vector 172 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow172 : Fin 9 → ℚ := ![0, 0, (mkRat (-3200) 13), (mkRat 3200 13), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 173). -/
noncomputable def coordinateRow173 : Fin 9 → ℚ := ![(mkRat 111 2800), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 359 2800), (mkRat 31 175), (mkRat 607 2800), (mkRat 731 2800)]
/-- Rational coefficient vector 174 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow174 : Fin 9 → ℚ := ![(mkRat (-4965) 13), (mkRat (-1965) 13), (mkRat (-1965) 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat (-1965) 13), (mkRat 1035 13), (mkRat 1035 13)]
/-- Rational coefficient vector 175 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow175 : Fin 9 → ℚ := ![(mkRat 1834 13), (mkRat 4634 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13)]
/-- Rational coefficient vector 176 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow176 : Fin 9 → ℚ := ![0, 0, (mkRat (-3600) 13), (mkRat 3600 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 177 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow177 : Fin 9 → ℚ := ![(mkRat (-1179) 13), (mkRat (-4779) 13), (mkRat (-1179) 13), (mkRat 2421 13), (mkRat (-1179) 13), (mkRat (-1179) 13), (mkRat 621 13), (mkRat 621 13), (mkRat 621 13)]
/-- Rational coefficient vector 178 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow178 : Fin 9 → ℚ := ![131, 531, 131, -269, 131, 131, -69, -69, -69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 179). -/
noncomputable def coordinateRow179 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 93 700), (mkRat 47 280), (mkRat 297 1400), (mkRat 93 350)]
/-- Rational coefficient vector 180 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow180 : Fin 9 → ℚ := ![(mkRat (-1600) 13), (mkRat (-1600) 13), (mkRat (-1600) 13), (mkRat 1600 13), (mkRat (-1600) 13), (mkRat (-1600) 13), 0, 0, (mkRat 1600 13)]
/-- Rational coefficient vector 181 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow181 : Fin 9 → ℚ := ![(mkRat 2317 13), (mkRat 2317 13), (mkRat 917 13), (mkRat (-1883) 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 182 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow182 : Fin 9 → ℚ := ![(mkRat (-2800) 13), (mkRat 2800 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 183 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow183 : Fin 9 → ℚ := ![(mkRat (-4634) 13), (mkRat (-1834) 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat 966 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 184). -/
noncomputable def coordinateRow184 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 173 1400), (mkRat 31 175), (mkRat 31 140), (mkRat 359 1400)]
/-- Rational coefficient vector 185 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow185 : Fin 9 → ℚ := ![(mkRat (-1600) 13), 0, 0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0]
/-- Rational coefficient vector 186 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow186 : Fin 9 → ℚ := ![(mkRat 2317 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 187 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow187 : Fin 9 → ℚ := ![(mkRat (-4634) 13), (mkRat (-4634) 13), (mkRat (-1834) 13), (mkRat 3766 13), (mkRat (-1834) 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13)]
/-- Rational coefficient vector 188 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow188 : Fin 9 → ℚ := ![-200, 200, 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 189). -/
noncomputable def coordinateRow189 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 19 150), (mkRat 69 400), (mkRat 131 600), (mkRat 19 75)]
/-- Rational coefficient vector 190 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow190 : Fin 9 → ℚ := ![(mkRat 1200 13), (mkRat 1200 13), (mkRat 1200 13), (mkRat (-1200) 13), (mkRat 1200 13), (mkRat 1200 13), 0, 0, (mkRat (-1200) 13)]
/-- Rational coefficient vector 191 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow191 : Fin 9 → ℚ := ![(mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 192). -/
noncomputable def coordinateRow192 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 93 700), (mkRat 47 280), (mkRat 31 140), (mkRat 359 1400)]
/-- Rational coefficient vector 193 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow193 : Fin 9 → ℚ := ![(mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-2152) 13), (mkRat (-2152) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13)]
/-- Rational coefficient vector 194 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow194 : Fin 9 → ℚ := ![(mkRat 1400 13), (mkRat 1400 13), (mkRat 1400 13), (mkRat (-1400) 13), (mkRat 1400 13), (mkRat 1400 13), 0, 0, (mkRat (-1400) 13)]
/-- Rational coefficient vector 195 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow195 : Fin 9 → ℚ := ![(mkRat 1986 13), (mkRat 786 13), (mkRat 786 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat 786 13), (mkRat (-414) 13), (mkRat (-414) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 196). -/
noncomputable def coordinateRow196 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 41 800), (mkRat 207 1600), (mkRat 69 400), (mkRat 69 320), (mkRat 207 800)]
/-- Rational coefficient vector 197 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow197 : Fin 9 → ℚ := ![(mkRat (-621) 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat (-2421) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat 1179 13)]
/-- Rational coefficient vector 198 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow198 : Fin 9 → ℚ := ![(mkRat 552 13), (mkRat 552 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat 2152 13), (mkRat 2152 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat (-1048) 13)]
/-- Rational coefficient vector 199 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow199 : Fin 9 → ℚ := ![(mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 200 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow200 : Fin 9 → ℚ := ![(mkRat (-1400) 13), 0, 0, 0, 0, 0, (mkRat (-1400) 13), (mkRat 1400 13), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 201). -/
noncomputable def coordinateRow201 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 207 1600), (mkRat 289 1600), (mkRat 69 320), (mkRat 207 800)]
/-- Rational coefficient vector 202 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow202 : Fin 9 → ℚ := ![(mkRat (-621) 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat (-621) 13)]
/-- Rational coefficient vector 203 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow203 : Fin 9 → ℚ := ![(mkRat 1600 13), 0, 0, 0, 0, 0, (mkRat 1600 13), (mkRat (-1600) 13), 0]
/-- Rational coefficient vector 204 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow204 : Fin 9 → ℚ := ![(mkRat 786 13), (mkRat 786 13), (mkRat 786 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat 786 13), (mkRat (-414) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 205). -/
noncomputable def coordinateRow205 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 93 700), (mkRat 31 175), (mkRat 297 1400), (mkRat 359 1400)]
/-- Rational coefficient vector 206 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow206 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 18 (vector 207). -/
noncomputable def coordinateRow207 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 11 80), (mkRat 69 400), (mkRat 69 320), (mkRat 207 800)]
/-- Rational coefficient vector 208 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow208 : Fin 9 → ℚ := ![(mkRat 558 13), (mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat 558 13), (mkRat 558 13), (mkRat 558 13)]
/-- Rational coefficient vector 209 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow209 : Fin 9 → ℚ := ![(mkRat 552 13), (mkRat 552 13), (mkRat 552 13), (mkRat 552 13), (mkRat 552 13), (mkRat 2152 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat (-1048) 13)]
/-- Rational coefficient vector 210 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow210 : Fin 9 → ℚ := ![131, 331, -69, 131, -69, -69, 131, -69, -69]
/-- Rational coefficient vector 211 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow211 : Fin 9 → ℚ := ![131, 131, 131, 131, -269, -269, 331, -69, -69]
/-- Rational coefficient vector 212 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow212 : Fin 9 → ℚ := ![331, 131, 131, -69, -69, -69, 131, -69, -69]
/-- Rational coefficient vector 213 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow213 : Fin 9 → ℚ := ![1, 0, 0, 0, 0, 0, 1, -1, 0]
/-- Rational coefficient vector 214 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow214 : Fin 9 → ℚ := ![1, 1, 1, -1, 1, 1, 0, 0, -1]
/-- Rational coefficient vector 215 for linear forms on the atom exponents in the 9-atom cover, part 18. -/
noncomputable def coordinateRow215 : Fin 9 → ℚ := ![69, 69, 69, 69, 69, 269, 69, -131, -131]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex0 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, ![(mkRat 2489 12), (mkRat 2489 12), (mkRat 2489 12), (mkRat (-5111) 12), (mkRat 2489 12), (mkRat 2489 12), (mkRat (-8911) 12), (mkRat 6289 12), (mkRat (-437) 4)], coordinateRow15, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex1 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, ![(mkRat (-2489) 12), (mkRat (-2489) 12), (mkRat (-2489) 12), (mkRat 5111 12), (mkRat 5111 12), (mkRat 5111 12), (mkRat 437 4), (mkRat (-6289) 12), (mkRat 437 4)], coordinateRow18, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex2 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow20, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow21, ![(mkRat (-655) 3), (mkRat (-655) 3), (mkRat (-655) 3), (mkRat 1345 3), (mkRat (-655) 3), (mkRat (-655) 3), (mkRat 2345 3), (mkRat (-1655) 3), 115], coordinateRow22, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex3 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow20, coordinateRow23, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow21, ![(mkRat (-1310) 3), (mkRat (-1310) 3), (mkRat (-1310) 3), (mkRat 2690 3), 230, 230, (mkRat 2690 3), (mkRat (-3310) 3), 230], coordinateRow24, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex4 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow26, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow27, ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-807) 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 993 2), (mkRat (-207) 2)], ![0, 0, 0, 0, (mkRat 800 3), (mkRat 800 3), (mkRat (-800) 3), 0, 0], coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex5 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow26, coordinateRow23, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow27, ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-807) 2), (mkRat 993 2), (mkRat (-207) 2)], ![0, 0, 0, 0, (mkRat (-800) 3), (mkRat (-800) 3), (mkRat 800 3), 0, 0], coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex6 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow28, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow29, coordinateRow30, coordinateRow31, coordinateRow15, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex7 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow28, coordinateRow6, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow29, coordinateRow30, coordinateRow32, coordinateRow18, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex8 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow28, coordinateRow33, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow29, ![0, 0, (mkRat 800 3), (mkRat (-800) 3), (mkRat 800 3), (mkRat 800 3), (mkRat (-800) 3), 0, 0], coordinateRow34, coordinateRow35, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex9 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow36, coordinateRow20, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow37, coordinateRow38, coordinateRow39, coordinateRow22, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex10 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow36, coordinateRow20, coordinateRow23, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow37, coordinateRow38, coordinateRow40, coordinateRow24, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex11 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow36, coordinateRow33, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow37, ![0, 0, (mkRat (-800) 3), (mkRat 800 3), (mkRat (-800) 3), (mkRat (-800) 3), (mkRat 800 3), 0, 0], coordinateRow41, coordinateRow35, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex12 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow42, coordinateRow28, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow43, coordinateRow44, coordinateRow45, coordinateRow31, coordinateRow15, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex13 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow42, coordinateRow28, coordinateRow6, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow43, coordinateRow44, coordinateRow45, coordinateRow32, coordinateRow18, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex14 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow42, coordinateRow28, coordinateRow33, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow43, coordinateRow44, coordinateRow46, coordinateRow34, coordinateRow35, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex15 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow47, coordinateRow42, coordinateRow28, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow48, coordinateRow49, coordinateRow50, coordinateRow45, coordinateRow31, coordinateRow15, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex16 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow47, coordinateRow42, coordinateRow28, coordinateRow6, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow48, coordinateRow49, coordinateRow50, coordinateRow45, coordinateRow32, coordinateRow18, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex17 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow47, coordinateRow42, coordinateRow28, coordinateRow33, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow48, coordinateRow49, coordinateRow50, coordinateRow46, coordinateRow34, coordinateRow35, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex18 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow51, coordinateRow2, coordinateRow3, coordinateRow36, coordinateRow20, coordinateRow7, coordinateRow8],
       ![coordinateRow52, coordinateRow10, coordinateRow53, coordinateRow11, coordinateRow12, coordinateRow45, coordinateRow39, coordinateRow22, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex19 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow51, coordinateRow2, coordinateRow3, coordinateRow36, coordinateRow20, coordinateRow23, coordinateRow8],
       ![coordinateRow52, coordinateRow10, coordinateRow53, coordinateRow11, coordinateRow12, coordinateRow45, coordinateRow40, coordinateRow24, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex20 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow51, coordinateRow2, coordinateRow3, coordinateRow36, coordinateRow33, coordinateRow7, coordinateRow8],
       ![coordinateRow52, coordinateRow10, coordinateRow53, coordinateRow11, coordinateRow12, ![(mkRat 524 3), (mkRat 524 3), (mkRat (-1076) 3), (mkRat 524 3), (mkRat (-1076) 3), (mkRat (-1076) 3), -92, (mkRat 524 3), (mkRat 524 3)], coordinateRow41, coordinateRow35, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex21 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow51, coordinateRow2, coordinateRow3, coordinateRow42, coordinateRow33, coordinateRow7, coordinateRow8],
       ![coordinateRow52, coordinateRow10, coordinateRow53, coordinateRow11, coordinateRow43, coordinateRow44, coordinateRow54, coordinateRow35, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex22 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow51, coordinateRow2, coordinateRow47, coordinateRow42, coordinateRow33, coordinateRow7, coordinateRow8],
       ![coordinateRow52, coordinateRow10, coordinateRow53, coordinateRow48, coordinateRow49, coordinateRow50, coordinateRow54, coordinateRow35, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex23 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow51, coordinateRow55, coordinateRow47, coordinateRow42, coordinateRow33, coordinateRow7, coordinateRow8],
       ![coordinateRow52, coordinateRow10, ![0, -300, 0, 0, 0, -300, 300, 0, 0], ![(mkRat (-524) 3), 92, 92, 92, 92, (mkRat 1076 3), 92, (mkRat (-524) 3), (mkRat (-524) 3)], coordinateRow56, coordinateRow50, coordinateRow54, coordinateRow35, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex24 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow57, coordinateRow47, coordinateRow42, coordinateRow28, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow58, coordinateRow10, coordinateRow59, coordinateRow56, coordinateRow50, coordinateRow45, coordinateRow31, coordinateRow15, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex25 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow57, coordinateRow47, coordinateRow42, coordinateRow28, coordinateRow6, coordinateRow17, coordinateRow8],
       ![coordinateRow58, coordinateRow10, coordinateRow59, coordinateRow56, coordinateRow50, coordinateRow45, coordinateRow32, coordinateRow18, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex26 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow57, coordinateRow47, coordinateRow42, coordinateRow28, coordinateRow33, coordinateRow7, coordinateRow8],
       ![coordinateRow58, coordinateRow10, coordinateRow59, coordinateRow56, coordinateRow50, coordinateRow46, coordinateRow34, coordinateRow35, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex27 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow57, coordinateRow55, coordinateRow47, coordinateRow42, coordinateRow33, coordinateRow7, coordinateRow8],
       ![coordinateRow58, coordinateRow10, ![0, 300, 0, 0, 0, 300, -300, 0, 0], ![(mkRat (-524) 3), (mkRat (-524) 3), 92, 92, 92, 92, (mkRat 1076 3), (mkRat (-524) 3), (mkRat (-524) 3)], coordinateRow56, coordinateRow50, coordinateRow54, coordinateRow35, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex28 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow71, coordinateRow72, coordinateRow73, coordinateRow74],
       ![coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow80, coordinateRow81, ![(mkRat (-7467) 40), (mkRat (-15067) 40), (mkRat (-7467) 40), (mkRat 133 40), (mkRat 133 40), (mkRat 133 40), (mkRat (-3667) 40), (mkRat 3933 40), (mkRat 3933 40)], coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex29 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow71, coordinateRow72, coordinateRow83, coordinateRow74],
       ![coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow80, ![(mkRat (-7709) 20), (mkRat (-7709) 20), (mkRat (-5109) 20), (mkRat 91 20), (mkRat 91 20), (mkRat 91 20), (mkRat (-2509) 20), (mkRat 2691 20), (mkRat 2691 20)], ![(mkRat 1179 5), (mkRat 2379 5), (mkRat 1179 5), (mkRat (-21) 5), (mkRat (-21) 5), (mkRat (-21) 5), (mkRat 579 5), (mkRat (-621) 5), (mkRat (-621) 5)], coordinateRow84], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex30 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow71, coordinateRow85, coordinateRow83, coordinateRow74],
       ![coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow86, ![(mkRat 1186 5), (mkRat 1186 5), (mkRat 786 5), (mkRat (-14) 5), (mkRat (-14) 5), (mkRat (-14) 5), (mkRat 386 5), (mkRat (-414) 5), (mkRat (-414) 5)], coordinateRow87, coordinateRow84], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex31 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow88, coordinateRow72, coordinateRow73, coordinateRow74],
       ![coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow78, coordinateRow89, coordinateRow90, coordinateRow81, ![(mkRat (-2489) 40), (mkRat (-10089) 40), (mkRat 5111 40), (mkRat (-2489) 40), (mkRat (-2489) 40), (mkRat (-2489) 40), (mkRat 1311 40), (mkRat 1311 40), (mkRat 1311 40)], coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex32 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow88, coordinateRow72, coordinateRow83, coordinateRow74],
       ![coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow78, coordinateRow89, coordinateRow90, ![(mkRat (-4303) 20), (mkRat (-4303) 20), (mkRat 3497 20), (mkRat (-1703) 20), (mkRat (-1703) 20), (mkRat (-1703) 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20)], ![(mkRat 393 5), (mkRat 1593 5), (mkRat (-807) 5), (mkRat 393 5), (mkRat 393 5), (mkRat 393 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat (-207) 5)], coordinateRow91], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex33 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow88, coordinateRow92, coordinateRow83, coordinateRow74],
       ![coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow78, coordinateRow89, ![(mkRat (-10081) 40), (mkRat (-10081) 40), (mkRat (-6681) 40), (mkRat 119 40), (mkRat 119 40), (mkRat 119 40), (mkRat (-3281) 40), (mkRat 3519 40), (mkRat 3519 40)], ![(mkRat 993 8), (mkRat 993 8), (mkRat (-807) 8), (mkRat 393 8), (mkRat 393 8), (mkRat 393 8), (mkRat (-207) 8), (mkRat (-207) 8), (mkRat (-207) 8)], coordinateRow87, coordinateRow91], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex34 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow93, coordinateRow85, coordinateRow83, coordinateRow74],
       ![coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow78, coordinateRow94, coordinateRow95, coordinateRow96, coordinateRow87, coordinateRow84], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex35 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow93, coordinateRow92, coordinateRow83, coordinateRow74],
       ![coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow78, coordinateRow94, ![(mkRat 4151 20), (mkRat 4151 20), (mkRat 2751 20), (mkRat (-49) 20), (mkRat (-49) 20), (mkRat (-49) 20), (mkRat 1351 20), (mkRat (-1449) 20), (mkRat (-1449) 20)], coordinateRow97, coordinateRow87, coordinateRow91], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex36 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow98, coordinateRow70, coordinateRow71, coordinateRow85, coordinateRow83],
       ![coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow99, coordinateRow100, coordinateRow79, coordinateRow86, coordinateRow101, coordinateRow87], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex37 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow98, coordinateRow70, coordinateRow71, coordinateRow72, coordinateRow83],
       ![coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow99, coordinateRow100, coordinateRow79, coordinateRow102, coordinateRow103, coordinateRow104], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex38 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow98, coordinateRow70, coordinateRow93, coordinateRow85, coordinateRow83],
       ![coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow99, coordinateRow100, coordinateRow94, coordinateRow95, coordinateRow105, coordinateRow87], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex39 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow98, coordinateRow106, coordinateRow93, coordinateRow85, coordinateRow83],
       ![coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow99, ![-70, 0, 0, 70, -70, -70, 70, 0, 0], coordinateRow107, coordinateRow108, coordinateRow105, coordinateRow87], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex40 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow109, coordinateRow93, coordinateRow85, coordinateRow83, coordinateRow74],
       ![coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow110, coordinateRow111, coordinateRow108, coordinateRow96, coordinateRow87, coordinateRow84], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex41 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow109, coordinateRow93, coordinateRow92, coordinateRow83, coordinateRow74],
       ![coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow110, coordinateRow111, coordinateRow112, coordinateRow97, coordinateRow87, coordinateRow91], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex42 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow109, coordinateRow106, coordinateRow93, coordinateRow85, coordinateRow83],
       ![coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow110, ![70, 0, 0, -70, 70, 70, -70, 0, 0], coordinateRow113, coordinateRow108, coordinateRow105, coordinateRow87], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex43 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow114, coordinateRow98, coordinateRow70, coordinateRow71, coordinateRow85, coordinateRow83],
       ![coordinateRow75, coordinateRow76, coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow79, coordinateRow86, coordinateRow101, coordinateRow87], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex44 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow114, coordinateRow98, coordinateRow70, coordinateRow71, coordinateRow72, coordinateRow83],
       ![coordinateRow75, coordinateRow76, coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow79, coordinateRow102, coordinateRow103, coordinateRow104], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex45 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow114, coordinateRow98, coordinateRow70, coordinateRow93, coordinateRow85, coordinateRow83],
       ![coordinateRow75, coordinateRow76, coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow94, coordinateRow95, coordinateRow105, coordinateRow87], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex46 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow114, coordinateRow98, coordinateRow106, coordinateRow93, coordinateRow85, coordinateRow83],
       ![coordinateRow75, coordinateRow76, coordinateRow115, coordinateRow116, ![-70, -70, -70, 70, -70, 0, 70, 0, 0], coordinateRow107, coordinateRow108, coordinateRow105, coordinateRow87], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex47 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow114, coordinateRow118, coordinateRow106, coordinateRow93, coordinateRow85, coordinateRow83],
       ![coordinateRow75, coordinateRow76, coordinateRow115, ![-60, 0, 0, 60, -60, -60, 60, 0, 0], ![50, 50, 50, -50, 50, 0, -50, 0, 0], coordinateRow119, coordinateRow108, coordinateRow105, coordinateRow87], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex48 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow120, coordinateRow109, coordinateRow93, coordinateRow85, coordinateRow83, coordinateRow74],
       ![coordinateRow75, coordinateRow76, coordinateRow121, coordinateRow122, coordinateRow117, coordinateRow108, coordinateRow96, coordinateRow87, coordinateRow84], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex49 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow120, coordinateRow109, coordinateRow93, coordinateRow92, coordinateRow83, coordinateRow74],
       ![coordinateRow75, coordinateRow76, coordinateRow121, coordinateRow122, coordinateRow117, coordinateRow112, coordinateRow97, coordinateRow87, coordinateRow91], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex50 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow120, coordinateRow109, coordinateRow106, coordinateRow93, coordinateRow85, coordinateRow83],
       ![coordinateRow75, coordinateRow76, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow113, coordinateRow108, coordinateRow105, coordinateRow87], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex51 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow120, coordinateRow118, coordinateRow106, coordinateRow93, coordinateRow85, coordinateRow83],
       ![coordinateRow75, coordinateRow76, coordinateRow121, ![60, 0, 0, -60, 60, 60, -60, 0, 0], coordinateRow124, coordinateRow119, coordinateRow108, coordinateRow105, coordinateRow87], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex52 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow66, coordinateRow67, coordinateRow125, coordinateRow120, coordinateRow109, coordinateRow93, coordinateRow85, coordinateRow83, coordinateRow74],
       ![coordinateRow75, coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow117, coordinateRow108, coordinateRow96, coordinateRow87, coordinateRow84], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex53 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow66, coordinateRow67, coordinateRow125, coordinateRow120, coordinateRow109, coordinateRow93, coordinateRow92, coordinateRow83, coordinateRow74],
       ![coordinateRow75, coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow117, coordinateRow112, coordinateRow97, coordinateRow87, coordinateRow91], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex54 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow66, coordinateRow67, coordinateRow125, coordinateRow120, coordinateRow109, coordinateRow106, coordinateRow93, coordinateRow85, coordinateRow83],
       ![coordinateRow75, coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow123, coordinateRow113, coordinateRow108, coordinateRow105, coordinateRow87], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex55 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow66, coordinateRow67, coordinateRow125, coordinateRow120, coordinateRow118, coordinateRow106, coordinateRow93, coordinateRow85, coordinateRow83],
       ![coordinateRow75, coordinateRow126, coordinateRow127, ![(mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat (-207) 10)], coordinateRow124, coordinateRow119, coordinateRow108, coordinateRow105, coordinateRow87], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex56 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow142, coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146],
       ![coordinateRow147, coordinateRow148, coordinateRow149, coordinateRow150, coordinateRow151, coordinateRow152, ![(mkRat (-2751) 26), (mkRat (-11151) 26), (mkRat 5649 26), (mkRat (-2751) 26), (mkRat (-2751) 26), (mkRat (-2751) 26), (mkRat 1449 26), (mkRat 1449 26), (mkRat 1449 26)], ![(mkRat (-2489) 26), (mkRat (-2489) 26), (mkRat (-2489) 26), (mkRat (-2489) 26), (mkRat 5111 26), (mkRat 5111 26), (mkRat (-6289) 26), (mkRat 1311 26), (mkRat 1311 26)], coordinateRow153], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex57 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow142, coordinateRow143, coordinateRow144, coordinateRow154, coordinateRow146],
       ![coordinateRow147, coordinateRow148, coordinateRow149, coordinateRow150, coordinateRow151, coordinateRow152, ![(mkRat (-2751) 13), (mkRat (-6951) 13), (mkRat 1449 13), (mkRat (-2751) 13), (mkRat 1449 13), (mkRat 1449 13), (mkRat (-2751) 13), (mkRat 1449 13), (mkRat 1449 13)], ![(mkRat 1310 13), (mkRat 1310 13), (mkRat 1310 13), (mkRat 1310 13), (mkRat (-2690) 13), (mkRat (-2690) 13), (mkRat 3310 13), (mkRat (-690) 13), (mkRat (-690) 13)], coordinateRow155], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex58 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow142, coordinateRow143, coordinateRow156, coordinateRow145, coordinateRow146],
       ![coordinateRow147, coordinateRow148, coordinateRow149, coordinateRow150, coordinateRow151, coordinateRow157, ![(mkRat 2227 26), (mkRat 9027 26), (mkRat (-4573) 26), (mkRat 2227 26), (mkRat 2227 26), (mkRat 2227 26), (mkRat (-1173) 26), (mkRat (-1173) 26), (mkRat (-1173) 26)], coordinateRow158, coordinateRow153], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex59 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow142, coordinateRow143, coordinateRow156, coordinateRow159, coordinateRow146],
       ![coordinateRow147, coordinateRow148, coordinateRow149, coordinateRow150, coordinateRow151, coordinateRow157, ![(mkRat (-2227) 26), (mkRat (-2227) 26), (mkRat (-2227) 26), (mkRat (-2227) 26), (mkRat 4573 26), (mkRat 4573 26), (mkRat (-5627) 26), (mkRat 1173 26), (mkRat 1173 26)], coordinateRow160, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex60 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow142, coordinateRow143, coordinateRow162, coordinateRow154, coordinateRow146],
       ![coordinateRow147, coordinateRow148, coordinateRow149, coordinateRow150, coordinateRow151, coordinateRow163, ![(mkRat 2358 13), (mkRat 5958 13), (mkRat (-1242) 13), (mkRat 2358 13), (mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat 2358 13), (mkRat (-1242) 13), (mkRat (-1242) 13)], coordinateRow164, coordinateRow155], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex61 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow142, coordinateRow143, coordinateRow162, coordinateRow159, coordinateRow146],
       ![coordinateRow147, coordinateRow148, coordinateRow149, coordinateRow150, coordinateRow151, coordinateRow163, ![(mkRat 1179 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat (-2421) 13), (mkRat (-2421) 13), (mkRat 2979 13), (mkRat (-621) 13), (mkRat (-621) 13)], coordinateRow165, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex62 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow142, coordinateRow166, coordinateRow156, coordinateRow145, coordinateRow146],
       ![coordinateRow147, coordinateRow148, coordinateRow149, coordinateRow150, coordinateRow167, coordinateRow168, coordinateRow169, coordinateRow158, coordinateRow153], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 9-atom cover, part 18. -/
noncomputable def quadratureSimplex63 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow142, coordinateRow166, coordinateRow156, coordinateRow159, coordinateRow146],
       ![coordinateRow147, coordinateRow148, coordinateRow149, coordinateRow150, coordinateRow167, coordinateRow168, coordinateRow170, coordinateRow160, coordinateRow161], 0, []⟩

end LeanGoldbach.CubeRootNinePolytopePart18
