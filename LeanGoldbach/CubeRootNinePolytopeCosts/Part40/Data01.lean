/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeValidity

namespace LeanGoldbach.CubeRootNinePolytopePart40

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 0). -/
noncomputable def coordinateRow0 : Fin 9 → ℚ := ![(mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 2 25), (mkRat 23 200), (mkRat 69 400), (mkRat 69 400), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 1). -/
noncomputable def coordinateRow1 : Fin 9 → ℚ := ![(mkRat 31 500), (mkRat 31 500), (mkRat 31 500), (mkRat 31 500), (mkRat 31 500), (mkRat 31 250), (mkRat 159 1000), (mkRat 93 500), (mkRat 221 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 2). -/
noncomputable def coordinateRow2 : Fin 9 → ℚ := ![(mkRat 19 350), (mkRat 19 350), (mkRat 19 350), (mkRat 19 350), (mkRat 19 350), (mkRat 179 1400), (mkRat 51 280), (mkRat 51 280), (mkRat 331 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 3). -/
noncomputable def coordinateRow3 : Fin 9 → ℚ := ![(mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 11 160), (mkRat 11 160), (mkRat 23 200), (mkRat 69 400), (mkRat 69 400), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 4). -/
noncomputable def coordinateRow4 : Fin 9 → ℚ := ![(mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 200), (mkRat 69 400), (mkRat 69 400), (mkRat 101 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 5). -/
noncomputable def coordinateRow5 : Fin 9 → ℚ := ![(mkRat 13 275), (mkRat 131 2200), (mkRat 131 2200), (mkRat 131 2200), (mkRat 131 2200), (mkRat 131 1100), (mkRat 393 2200), (mkRat 393 2200), (mkRat 131 550)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 6). -/
noncomputable def coordinateRow6 : Fin 9 → ℚ := ![(mkRat 97 2000), (mkRat 31 500), (mkRat 31 500), (mkRat 31 500), (mkRat 31 500), (mkRat 31 250), (mkRat 69 400), (mkRat 69 400), (mkRat 469 2000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 7). -/
noncomputable def coordinateRow7 : Fin 9 → ℚ := ![(mkRat 19 350), (mkRat 19 350), (mkRat 179 2800), (mkRat 179 2800), (mkRat 179 2800), (mkRat 331 2800), (mkRat 69 400), (mkRat 69 400), (mkRat 331 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 8). -/
noncomputable def coordinateRow8 : Fin 9 → ℚ := ![(mkRat 23 400), (mkRat 23 400), (mkRat 13 200), (mkRat 13 200), (mkRat 13 200), (mkRat 23 200), (mkRat 69 400), (mkRat 69 400), (mkRat 23 100)]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow9 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-400) 9), (mkRat 400 9), 0, 0, 0, 0]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow10 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-1000) 27), (mkRat 1000 27), 0]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow11 : Fin 9 → ℚ := ![(mkRat 917 27), (mkRat (-161) 9), (mkRat (-161) 9), (mkRat (-161) 9), (mkRat (-161) 9), (mkRat 917 27), (mkRat 917 27), (mkRat (-161) 9), (mkRat (-161) 9)]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow12 : Fin 9 → ℚ := ![0, 0, (mkRat (-800) 9), (mkRat 800 9), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow13 : Fin 9 → ℚ := ![(mkRat 262 9), (mkRat 262 9), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat 262 9)]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow14 : Fin 9 → ℚ := ![(mkRat (-2200) 27), 0, 0, 0, 0, (mkRat (-2200) 27), 0, (mkRat 2200 27), 0]
/-- Rational coefficient vector 15 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow15 : Fin 9 → ℚ := ![(mkRat (-1834) 27), (mkRat (-4634) 27), (mkRat 322 9), (mkRat 322 9), (mkRat 322 9), (mkRat 322 9), (mkRat (-1834) 27), (mkRat 322 9), (mkRat 322 9)]
/-- Rational coefficient vector 16 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow16 : Fin 9 → ℚ := ![(mkRat 262 3), (mkRat 262 3), (mkRat 262 3), -46, -46, -46, (mkRat 262 3), -46, -46]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 17). -/
noncomputable def coordinateRow17 : Fin 9 → ℚ := ![(mkRat 19 350), (mkRat 179 2800), (mkRat 179 2800), (mkRat 179 2800), (mkRat 179 2800), (mkRat 331 2800), (mkRat 69 400), (mkRat 69 400), (mkRat 127 560)]
/-- Rational coefficient vector 18 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow18 : Fin 9 → ℚ := ![(mkRat 1834 27), (mkRat 4634 27), (mkRat (-322) 9), (mkRat (-322) 9), (mkRat (-322) 9), (mkRat (-322) 9), (mkRat 1834 27), (mkRat (-322) 9), (mkRat (-322) 9)]
/-- Rational coefficient vector 19 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow19 : Fin 9 → ℚ := ![0, (mkRat (-400) 3), (mkRat 400 3), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 20). -/
noncomputable def coordinateRow20 : Fin 9 → ℚ := ![(mkRat 53 1000), (mkRat 53 1000), (mkRat 31 500), (mkRat 31 500), (mkRat 31 500), (mkRat 23 200), (mkRat 177 1000), (mkRat 177 1000), (mkRat 239 1000)]
/-- Rational coefficient vector 21 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow21 : Fin 9 → ℚ := ![(mkRat (-2200) 27), (mkRat 2200 27), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 22). -/
noncomputable def coordinateRow22 : Fin 9 → ℚ := ![(mkRat 221 4000), (mkRat 221 4000), (mkRat 31 500), (mkRat 31 500), (mkRat 31 500), (mkRat 221 2000), (mkRat 717 4000), (mkRat 717 4000), (mkRat 469 2000)]
/-- Rational coefficient vector 23 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow23 : Fin 9 → ℚ := ![(mkRat (-655) 9), (mkRat (-1655) 9), (mkRat 115 3), (mkRat 115 3), (mkRat 115 3), (mkRat 115 3), (mkRat (-655) 9), (mkRat 115 3), (mkRat 115 3)]
/-- Rational coefficient vector 24 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow24 : Fin 9 → ℚ := ![(mkRat 1310 27), (mkRat 1310 27), (mkRat (-230) 9), (mkRat (-230) 9), (mkRat (-230) 9), (mkRat (-2690) 27), (mkRat 1310 27), (mkRat 1310 27), (mkRat (-230) 9)]
/-- Rational coefficient vector 25 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow25 : Fin 9 → ℚ := ![(mkRat (-3641) 27), (mkRat (-1441) 27), (mkRat 253 9), (mkRat 253 9), (mkRat 253 9), (mkRat 253 9), (mkRat (-1441) 27), (mkRat 253 9), (mkRat 253 9)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 26). -/
noncomputable def coordinateRow26 : Fin 9 → ℚ := ![(mkRat 83 1600), (mkRat 193 3200), (mkRat 193 3200), (mkRat 193 3200), (mkRat 193 3200), (mkRat 359 3200), (mkRat 579 3200), (mkRat 579 3200), (mkRat 149 640)]
/-- Rational coefficient vector 27 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow27 : Fin 9 → ℚ := ![(mkRat 917 27), (mkRat 917 27), (mkRat 2317 27), (mkRat (-161) 9), (mkRat (-161) 9), (mkRat 917 27), (mkRat 917 27), (mkRat (-1883) 27), (mkRat (-161) 9)]
/-- Rational coefficient vector 28 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow28 : Fin 9 → ℚ := ![0, (mkRat (-4000) 27), (mkRat 4000 27), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 29). -/
noncomputable def coordinateRow29 : Fin 9 → ℚ := ![(mkRat 31 500), (mkRat 31 500), (mkRat 31 500), (mkRat 31 500), (mkRat 31 500), (mkRat 221 2000), (mkRat 69 400), (mkRat 69 400), (mkRat 469 2000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 30). -/
noncomputable def coordinateRow30 : Fin 9 → ℚ := ![(mkRat 131 2200), (mkRat 131 2200), (mkRat 131 2200), (mkRat 131 2200), (mkRat 131 2200), (mkRat 47 440), (mkRat 393 2200), (mkRat 393 2200), (mkRat 131 550)]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow31 : Fin 9 → ℚ := ![(mkRat (-400) 9), 0, 0, 0, 0, 0, (mkRat (-400) 9), 0, (mkRat 400 9)]
/-- Rational coefficient vector 32 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow32 : Fin 9 → ℚ := ![(mkRat (-2800) 27), (mkRat 2800 27), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 33 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow33 : Fin 9 → ℚ := ![(mkRat 3641 27), (mkRat 1441 27), (mkRat (-253) 9), (mkRat (-253) 9), (mkRat (-253) 9), (mkRat (-253) 9), (mkRat 1441 27), (mkRat (-253) 9), (mkRat (-253) 9)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 34). -/
noncomputable def coordinateRow34 : Fin 9 → ℚ := ![(mkRat 29 520), (mkRat 29 520), (mkRat 29 520), (mkRat 43 650), (mkRat 43 650), (mkRat 29 260), (mkRat 231 1300), (mkRat 231 1300), (mkRat 607 2600)]
/-- Rational coefficient vector 35 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow35 : Fin 9 → ℚ := ![(mkRat 524 9), (mkRat 524 9), (mkRat 524 9), (mkRat 524 9), (mkRat (-92) 3), (mkRat 524 9), (mkRat 524 9), (mkRat (-1076) 9), (mkRat (-92) 3)]
/-- Rational coefficient vector 36 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow36 : Fin 9 → ℚ := ![(mkRat (-1703) 27), (mkRat (-1703) 27), (mkRat (-4303) 27), (mkRat 299 9), (mkRat 299 9), (mkRat (-1703) 27), (mkRat (-1703) 27), (mkRat 3497 27), (mkRat 299 9)]
/-- Rational coefficient vector 37 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow37 : Fin 9 → ℚ := ![(mkRat 2620 27), (mkRat 2620 27), (mkRat 2620 27), (mkRat (-460) 9), (mkRat (-460) 9), (mkRat (-460) 9), (mkRat 2620 27), (mkRat (-460) 9), (mkRat (-460) 9)]
/-- Rational coefficient vector 38 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow38 : Fin 9 → ℚ := ![(mkRat 2096 27), (mkRat 5296 27), (mkRat (-368) 9), (mkRat (-368) 9), (mkRat (-368) 9), (mkRat (-368) 9), (mkRat 2096 27), (mkRat (-368) 9), (mkRat (-368) 9)]
/-- Rational coefficient vector 39 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow39 : Fin 9 → ℚ := ![(mkRat (-3200) 27), (mkRat 3200 27), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 40). -/
noncomputable def coordinateRow40 : Fin 9 → ℚ := ![(mkRat 31 500), (mkRat 31 500), (mkRat 31 500), (mkRat 31 500), (mkRat 31 500), (mkRat 31 250), (mkRat 69 400), (mkRat 69 400), (mkRat 221 1000)]
/-- Rational coefficient vector 41 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow41 : Fin 9 → ℚ := ![(mkRat (-161) 9), (mkRat (-161) 9), (mkRat (-161) 9), (mkRat (-161) 9), (mkRat (-161) 9), (mkRat 917 27), (mkRat (-161) 9), (mkRat (-161) 9), (mkRat 917 27)]
/-- Rational coefficient vector 42 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow42 : Fin 9 → ℚ := ![(mkRat 2000 27), 0, 0, 0, 0, 0, (mkRat 2000 27), 0, (mkRat (-2000) 27)]
/-- Rational coefficient vector 43 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow43 : Fin 9 → ℚ := ![(mkRat 1441 27), (mkRat 1441 27), (mkRat (-253) 9), (mkRat (-253) 9), (mkRat (-253) 9), (mkRat (-253) 9), (mkRat (-253) 9), (mkRat (-253) 9), (mkRat 1441 27)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 44). -/
noncomputable def coordinateRow44 : Fin 9 → ℚ := ![(mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 200), (mkRat 147 800), (mkRat 147 800), (mkRat 23 100)]
/-- Rational coefficient vector 45 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow45 : Fin 9 → ℚ := ![(mkRat 800 9), 0, 0, 0, 0, 0, (mkRat 800 9), 0, (mkRat (-800) 9)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 46). -/
noncomputable def coordinateRow46 : Fin 9 → ℚ := ![(mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 11 80), (mkRat 69 400), (mkRat 69 400), (mkRat 23 100)]
/-- Rational coefficient vector 47 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow47 : Fin 9 → ℚ := ![(mkRat (-161) 9), (mkRat (-161) 9), (mkRat (-161) 9), (mkRat (-161) 9), (mkRat (-161) 9), (mkRat (-161) 9), (mkRat 917 27), (mkRat 917 27), (mkRat (-161) 9)]
/-- Rational coefficient vector 48 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow48 : Fin 9 → ℚ := ![(mkRat 400 9), 0, 0, 0, 0, (mkRat 400 9), 0, (mkRat (-400) 9), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 49). -/
noncomputable def coordinateRow49 : Fin 9 → ℚ := ![(mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 200), (mkRat 69 400), (mkRat 39 200), (mkRat 23 100)]
/-- Rational coefficient vector 50 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow50 : Fin 9 → ℚ := ![(mkRat 655 27), (mkRat 655 27), (mkRat 655 27), (mkRat 655 27), (mkRat (-115) 9), (mkRat 655 27), (mkRat (-115) 9), (mkRat (-115) 9), (mkRat (-115) 9)]
/-- Rational coefficient vector 51 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow51 : Fin 9 → ℚ := ![(mkRat (-262) 9), (mkRat (-262) 9), (mkRat (-262) 9), (mkRat (-262) 9), (mkRat 46 3), (mkRat (-262) 9), (mkRat (-262) 9), (mkRat 538 9), (mkRat 46 3)]
/-- Rational coefficient vector 52 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow52 : Fin 9 → ℚ := ![0, 0, (mkRat (-2600) 27), (mkRat 2600 27), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 53 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow53 : Fin 9 → ℚ := ![131, 131, -69, -69, -69, -269, 131, 131, -69]
/-- Rational coefficient vector 54 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow54 : Fin 9 → ℚ := ![1, 0, 0, 0, 0, 1, 0, -1, 0]
/-- Rational coefficient vector 55 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow55 : Fin 9 → ℚ := ![-131, -131, -331, 69, 69, -131, -131, 269, 69]
/-- Rational coefficient vector 56 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow56 : Fin 9 → ℚ := ![-131, -131, -131, -131, 69, -131, -131, 269, 69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 57). -/
noncomputable def coordinateRow57 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 43 550), (mkRat 43 550), (mkRat 43 550), (mkRat 51 440), (mkRat 421 2200), (mkRat 421 2200), (mkRat 421 2200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 58). -/
noncomputable def coordinateRow58 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 2 25), (mkRat 23 200), (mkRat 23 120), (mkRat 23 120), (mkRat 23 120)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 59). -/
noncomputable def coordinateRow59 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 13 175), (mkRat 11 140), (mkRat 11 140), (mkRat 159 1400), (mkRat 269 1400), (mkRat 269 1400), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 60). -/
noncomputable def coordinateRow60 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 117 1000), (mkRat 193 1000), (mkRat 193 1000), (mkRat 193 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 61). -/
noncomputable def coordinateRow61 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 41 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 117 1000), (mkRat 193 1000), (mkRat 193 1000), (mkRat 193 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 62). -/
noncomputable def coordinateRow62 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 19 100), (mkRat 19 100), (mkRat 31 160)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 63). -/
noncomputable def coordinateRow63 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 120), (mkRat 23 120), (mkRat 39 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 64). -/
noncomputable def coordinateRow64 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 120), (mkRat 29 150), (mkRat 29 150)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 65). -/
noncomputable def coordinateRow65 : Fin 9 → ℚ := ![(mkRat 103 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 297 2600), (mkRat 497 2600), (mkRat 5 26), (mkRat 5 26)]
/-- Rational coefficient vector 66 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow66 : Fin 9 → ℚ := ![(mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2)]
/-- Rational coefficient vector 67 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow67 : Fin 9 → ℚ := ![0, 0, 0, -300, 300, 0, 0, 0, 0]
/-- Rational coefficient vector 68 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow68 : Fin 9 → ℚ := ![0, 0, (mkRat (-700) 3), (mkRat 700 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 69 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow69 : Fin 9 → ℚ := ![(mkRat 655 3), -115, -115, -115, -115, (mkRat 655 3), (mkRat 655 3), -115, -115]
/-- Rational coefficient vector 70 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow70 : Fin 9 → ℚ := ![(mkRat (-500) 3), (mkRat 500 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 71 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow71 : Fin 9 → ℚ := ![92, 92, (mkRat (-524) 3), 92, 92, (mkRat 1076 3), (mkRat (-1324) 3), 92, 92]
/-- Rational coefficient vector 72 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow72 : Fin 9 → ℚ := ![(mkRat 1703 6), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 73). -/
noncomputable def coordinateRow73 : Fin 9 → ℚ := ![(mkRat 103 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 297 2600), (mkRat 497 2600), (mkRat 497 2600), (mkRat 503 2600)]
/-- Rational coefficient vector 74 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow74 : Fin 9 → ℚ := ![-300, -300, 0, 0, 0, -300, -300, 300, 300]
/-- Rational coefficient vector 75 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow75 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-2600) 3), (mkRat 2600 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 76). -/
noncomputable def coordinateRow76 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 19 100), (mkRat 307 1600), (mkRat 307 1600)]
/-- Rational coefficient vector 77 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow77 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3)]
/-- Rational coefficient vector 78 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow78 : Fin 9 → ℚ := ![92, 92, (mkRat (-524) 3), 92, 92, (mkRat 1076 3), (mkRat (-1324) 3), (mkRat 1076 3), (mkRat (-524) 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 79). -/
noncomputable def coordinateRow79 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 1 24), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 120), (mkRat 23 120), (mkRat 23 120)]
/-- Rational coefficient vector 80 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow80 : Fin 9 → ℚ := ![(mkRat (-1000) 3), 0, 0, 0, 0, (mkRat (-500) 3), (mkRat (-500) 3), (mkRat 500 3), (mkRat 500 3)]
/-- Rational coefficient vector 81 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow81 : Fin 9 → ℚ := ![300, 300, 0, 0, 0, 300, 300, -300, -300]
/-- Rational coefficient vector 82 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow82 : Fin 9 → ℚ := ![(mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-3497) 6), (mkRat 4303 6), (mkRat (-3497) 6), (mkRat 1703 6)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 83). -/
noncomputable def coordinateRow83 : Fin 9 → ℚ := ![(mkRat 103 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 303 2600), (mkRat 497 2600), (mkRat 497 2600), (mkRat 497 2600)]
/-- Rational coefficient vector 84 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow84 : Fin 9 → ℚ := ![-115, -115, -115, -115, -115, (mkRat 155 3), (mkRat 155 3), (mkRat 155 3), (mkRat 155 3)]
/-- Rational coefficient vector 85 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow85 : Fin 9 → ℚ := ![-300, 300, 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 86). -/
noncomputable def coordinateRow86 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 120), (mkRat 23 120), (mkRat 23 120)]
/-- Rational coefficient vector 87 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow87 : Fin 9 → ℚ := ![600, 0, 0, 0, 0, 300, 300, -300, -300]
/-- Rational coefficient vector 88 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow88 : Fin 9 → ℚ := ![(mkRat 310 3), -230, (mkRat 310 3), -230, -230, -230, (mkRat 310 3), (mkRat 310 3), (mkRat 310 3)]
/-- Rational coefficient vector 89 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow89 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-1600) 3), (mkRat 1600 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 90). -/
noncomputable def coordinateRow90 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 107 1400), (mkRat 107 1400), (mkRat 11 140), (mkRat 159 1400), (mkRat 269 1400), (mkRat 269 1400), (mkRat 269 1400)]
/-- Rational coefficient vector 91 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow91 : Fin 9 → ℚ := ![(mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat 807 2), (mkRat (-993) 2), (mkRat 207 2), (mkRat 207 2)]
/-- Rational coefficient vector 92 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow92 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, -300, 300]
/-- Rational coefficient vector 93 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow93 : Fin 9 → ℚ := ![-161, -161, (mkRat 917 3), -161, -161, (mkRat (-1883) 3), (mkRat 2317 3), -161, -161]
/-- Rational coefficient vector 94 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow94 : Fin 9 → ℚ := ![(mkRat 1300 3), (mkRat 1300 3), 0, 0, 0, (mkRat 1300 3), (mkRat 1300 3), (mkRat (-2600) 3), 0]
/-- Rational coefficient vector 95 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow95 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-1300) 3), (mkRat 1300 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 96). -/
noncomputable def coordinateRow96 : Fin 9 → ℚ := ![(mkRat 131 3400), (mkRat 131 3400), (mkRat 131 1700), (mkRat 131 1700), (mkRat 131 1700), (mkRat 387 3400), (mkRat 131 680), (mkRat 131 680), (mkRat 131 680)]
/-- Rational coefficient vector 97 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow97 : Fin 9 → ℚ := ![(mkRat (-253) 4), (mkRat (-253) 4), (mkRat 1441 12), (mkRat 1441 12), (mkRat 1441 12), (mkRat 1441 12), (mkRat (-253) 4), (mkRat (-253) 4), (mkRat (-253) 4)]
/-- Rational coefficient vector 98 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow98 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 99). -/
noncomputable def coordinateRow99 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 27 350), (mkRat 27 350), (mkRat 27 350), (mkRat 159 1400), (mkRat 269 1400), (mkRat 269 1400), (mkRat 269 1400)]
/-- Rational coefficient vector 100 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow100 : Fin 9 → ℚ := ![(mkRat (-483) 4), (mkRat (-483) 4), (mkRat 917 4), (mkRat 917 4), (mkRat (-1883) 4), (mkRat (-1883) 4), (mkRat 2317 4), (mkRat (-483) 4), (mkRat (-483) 4)]
/-- Rational coefficient vector 101 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow101 : Fin 9 → ℚ := ![(mkRat 1441 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2)]
/-- Rational coefficient vector 102 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow102 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, -600, 600, 0]
/-- Rational coefficient vector 103 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow103 : Fin 9 → ℚ := ![1, 1, 0, 0, 0, 1, 1, -1, -1]
/-- Rational coefficient vector 104 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow104 : Fin 9 → ℚ := ![2, 0, 0, 0, 0, 1, 1, -1, -1]
/-- Rational coefficient vector 105 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow105 : Fin 9 → ℚ := ![-31, -31, -131, 69, 69, 169, -31, -31, -31]
/-- Rational coefficient vector 106 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow106 : Fin 9 → ℚ := ![-69, -69, 131, 131, -269, -269, 331, -69, -69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 107). -/
noncomputable def coordinateRow107 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 7 200), (mkRat 7 200), (mkRat 17 200), (mkRat 31 200), (mkRat 31 200), (mkRat 31 200), (mkRat 31 200), (mkRat 19 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 108). -/
noncomputable def coordinateRow108 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 13 175), (mkRat 107 700), (mkRat 107 700), (mkRat 107 700), (mkRat 11 70), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 109). -/
noncomputable def coordinateRow109 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 37 500), (mkRat 77 500), (mkRat 77 500), (mkRat 77 500), (mkRat 77 500), (mkRat 193 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 110). -/
noncomputable def coordinateRow110 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 107 700), (mkRat 107 700), (mkRat 107 700), (mkRat 107 700), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 111). -/
noncomputable def coordinateRow111 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 89 2200), (mkRat 89 2200), (mkRat 83 1100), (mkRat 169 1100), (mkRat 169 1100), (mkRat 169 1100), (mkRat 169 1100), (mkRat 421 2200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 112). -/
noncomputable def coordinateRow112 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 13 175), (mkRat 107 700), (mkRat 107 700), (mkRat 31 200), (mkRat 31 200), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 113). -/
noncomputable def coordinateRow113 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 97 1300), (mkRat 2 13), (mkRat 2 13), (mkRat 2 13), (mkRat 2 13), (mkRat 503 2600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 114). -/
noncomputable def coordinateRow114 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 89 2200), (mkRat 83 1100), (mkRat 169 1100), (mkRat 169 1100), (mkRat 169 1100), (mkRat 169 1100), (mkRat 427 2200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 115). -/
noncomputable def coordinateRow115 : Fin 9 → ℚ := ![(mkRat 131 3400), (mkRat 131 3400), (mkRat 137 3400), (mkRat 32 425), (mkRat 259 1700), (mkRat 131 850), (mkRat 131 850), (mkRat 131 850), (mkRat 131 680)]
/-- Rational coefficient vector 116 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow116 : Fin 9 → ℚ := ![-46, -46, -46, (mkRat 62 3), (mkRat 62 3), (mkRat 62 3), (mkRat 62 3), (mkRat 62 3), -46]
/-- Rational coefficient vector 117 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow117 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-700) 3), (mkRat 700 3), 0]
/-- Rational coefficient vector 118 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow118 : Fin 9 → ℚ := ![(mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2)]
/-- Rational coefficient vector 119 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow119 : Fin 9 → ℚ := ![(mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6)]
/-- Rational coefficient vector 120 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow120 : Fin 9 → ℚ := ![0, 0, (mkRat 1100 3), 0, (mkRat 1100 3), 0, 0, 0, (mkRat (-1100) 3)]
/-- Rational coefficient vector 121 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow121 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0]
/-- Rational coefficient vector 122 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow122 : Fin 9 → ℚ := ![0, (mkRat (-1100) 3), (mkRat 1100 3), 0, (mkRat 1100 3), (mkRat (-1100) 3), 0, 0, 0]
/-- Rational coefficient vector 123 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow123 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1700) 3), (mkRat 1700 3), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 124). -/
noncomputable def coordinateRow124 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 151 3800), (mkRat 151 3800), (mkRat 71 950), (mkRat 29 190), (mkRat 293 1900), (mkRat 293 1900), (mkRat 293 1900), (mkRat 731 3800)]
/-- Rational coefficient vector 125 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow125 : Fin 9 → ℚ := ![0, (mkRat 1900 3), (mkRat (-1900) 3), 0, (mkRat (-1900) 3), (mkRat 1900 3), 0, 0, 0]
/-- Rational coefficient vector 126 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow126 : Fin 9 → ℚ := ![0, (mkRat (-1700) 3), (mkRat 1700 3), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 127). -/
noncomputable def coordinateRow127 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 1 24), (mkRat 23 300), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150), (mkRat 23 120)]
/-- Rational coefficient vector 128 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow128 : Fin 9 → ℚ := ![(mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow129 : Fin 9 → ℚ := ![300, -300, 300, 0, 300, 0, 0, 0, -300]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 130). -/
noncomputable def coordinateRow130 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150), (mkRat 39 200)]
/-- Rational coefficient vector 131 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow131 : Fin 9 → ℚ := ![(mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2)]
/-- Rational coefficient vector 132 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow132 : Fin 9 → ℚ := ![0, 0, -300, 0, -300, 0, 0, 0, 300]
/-- Rational coefficient vector 133 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow133 : Fin 9 → ℚ := ![(mkRat (-1300) 3), (mkRat 1300 3), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 134). -/
noncomputable def coordinateRow134 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 19 250), (mkRat 19 125), (mkRat 77 500), (mkRat 77 500), (mkRat 77 500), (mkRat 193 1000)]
/-- Rational coefficient vector 135 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow135 : Fin 9 → ℚ := ![(mkRat (-1900) 3), (mkRat 1900 3), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 136). -/
noncomputable def coordinateRow136 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 13 175), (mkRat 107 700), (mkRat 27 175), (mkRat 27 175), (mkRat 27 175), (mkRat 269 1400)]
/-- Rational coefficient vector 137 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow137 : Fin 9 → ℚ := ![(mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2)]
/-- Rational coefficient vector 138 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow138 : Fin 9 → ℚ := ![0, -300, 300, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 139 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow139 : Fin 9 → ℚ := ![700, 0, 0, 0, 0, 700, 0, 0, -700]
/-- Rational coefficient vector 140 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow140 : Fin 9 → ℚ := ![0, 1, -1, 0, -1, 1, 0, 0, 0]
/-- Rational coefficient vector 141 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow141 : Fin 9 → ℚ := ![1, 0, 0, 0, 0, 1, 0, 0, -1]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 142). -/
noncomputable def coordinateRow142 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 7 200), (mkRat 7 200), (mkRat 3 25), (mkRat 3 25), (mkRat 3 25), (mkRat 31 200), (mkRat 19 100), (mkRat 19 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 143). -/
noncomputable def coordinateRow143 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 159 1400), (mkRat 159 1400), (mkRat 33 280), (mkRat 107 700), (mkRat 269 1400), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 144). -/
noncomputable def coordinateRow144 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 1 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 31 200), (mkRat 19 100), (mkRat 19 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 145). -/
noncomputable def coordinateRow145 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 120), (mkRat 39 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 146). -/
noncomputable def coordinateRow146 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 1 25), (mkRat 1 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 61 400), (mkRat 77 400), (mkRat 77 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 147). -/
noncomputable def coordinateRow147 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 1 24), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 120), (mkRat 23 120)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 148). -/
noncomputable def coordinateRow148 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 159 1400), (mkRat 81 700), (mkRat 81 700), (mkRat 107 700), (mkRat 269 1400), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 149). -/
noncomputable def coordinateRow149 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 29 150), (mkRat 29 150)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 150). -/
noncomputable def coordinateRow150 : Fin 9 → ℚ := ![(mkRat 131 3400), (mkRat 131 3400), (mkRat 131 3400), (mkRat 387 3400), (mkRat 393 3400), (mkRat 393 3400), (mkRat 131 850), (mkRat 131 680), (mkRat 131 680)]
/-- Rational coefficient vector 151 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow151 : Fin 9 → ℚ := ![-23, -23, -23, (mkRat 131 3), (mkRat 131 3), (mkRat 131 3), -23, -23, -23]
/-- Rational coefficient vector 152 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow152 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-700) 3), (mkRat 700 3), 0, 0, 0]
/-- Rational coefficient vector 153 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow153 : Fin 9 → ℚ := ![131, 131, -69, 131, -69, -69, 131, -69, -69]
/-- Rational coefficient vector 154 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow154 : Fin 9 → ℚ := ![-400, 400, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 155 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow155 : Fin 9 → ℚ := ![393, -207, -207, 393, -207, -207, -207, 393, -207]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 156). -/
noncomputable def coordinateRow156 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 1 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 31 200), (mkRat 77 400), (mkRat 77 400)]
/-- Rational coefficient vector 157 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow157 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1700) 3), (mkRat 1700 3), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 158). -/
noncomputable def coordinateRow158 : Fin 9 → ℚ := ![(mkRat 37 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 77 500), (mkRat 193 1000), (mkRat 193 1000)]
/-- Rational coefficient vector 159 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow159 : Fin 9 → ℚ := ![0, -400, 400, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 160). -/
noncomputable def coordinateRow160 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 7 200), (mkRat 7 200), (mkRat 3 25), (mkRat 3 25), (mkRat 31 200), (mkRat 31 200), (mkRat 31 200), (mkRat 19 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 161). -/
noncomputable def coordinateRow161 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150), (mkRat 39 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 162). -/
noncomputable def coordinateRow162 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 159 1400), (mkRat 159 1400), (mkRat 107 700), (mkRat 107 700), (mkRat 11 70), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 163). -/
noncomputable def coordinateRow163 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 113 1000), (mkRat 23 200), (mkRat 77 500), (mkRat 77 500), (mkRat 77 500), (mkRat 193 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 164). -/
noncomputable def coordinateRow164 : Fin 9 → ℚ := ![(mkRat 131 3400), (mkRat 131 3400), (mkRat 137 3400), (mkRat 387 3400), (mkRat 387 3400), (mkRat 131 850), (mkRat 131 850), (mkRat 131 850), (mkRat 131 680)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 165). -/
noncomputable def coordinateRow165 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 297 2600), (mkRat 297 2600), (mkRat 2 13), (mkRat 2 13), (mkRat 2 13), (mkRat 503 2600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 166). -/
noncomputable def coordinateRow166 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 159 1400), (mkRat 159 1400), (mkRat 107 700), (mkRat 31 200), (mkRat 31 200), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 167). -/
noncomputable def coordinateRow167 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 1 25), (mkRat 1 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150), (mkRat 23 120)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 168). -/
noncomputable def coordinateRow168 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 151 3800), (mkRat 151 3800), (mkRat 87 760), (mkRat 87 760), (mkRat 29 190), (mkRat 293 1900), (mkRat 293 1900), (mkRat 731 3800)]
/-- Rational coefficient vector 169 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow169 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 170 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow170 : Fin 9 → ℚ := ![0, 0, 0, -500, 500, 0, 0, 0, 0]
/-- Rational coefficient vector 171 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow171 : Fin 9 → ℚ := ![(mkRat (-1300) 3), (mkRat 1300 3), (mkRat (-1300) 3), 0, (mkRat (-1300) 3), (mkRat 1300 3), 0, 0, 0]
/-- Rational coefficient vector 172 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow172 : Fin 9 → ℚ := ![393, 393, -207, 393, -207, 393, -207, -207, -207]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 173). -/
noncomputable def coordinateRow173 : Fin 9 → ℚ := ![(mkRat 103 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 297 2600), (mkRat 297 2600), (mkRat 2 13), (mkRat 2 13), (mkRat 2 13), (mkRat 497 2600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 174). -/
noncomputable def coordinateRow174 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 1 24), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150), (mkRat 23 120)]
/-- Rational coefficient vector 175 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow175 : Fin 9 → ℚ := ![(mkRat (-1700) 3), 0, 0, 0, (mkRat (-1700) 3), (mkRat 1700 3), 0, 0, 0]
/-- Rational coefficient vector 176 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow176 : Fin 9 → ℚ := ![(mkRat 2317 3), -161, -161, (mkRat 917 3), -161, -161, (mkRat 917 3), -161, -161]
/-- Rational coefficient vector 177 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow177 : Fin 9 → ℚ := ![300, -300, 300, 0, 300, -300, 0, 0, 0]
/-- Rational coefficient vector 178 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow178 : Fin 9 → ℚ := ![(mkRat (-6289) 6), (mkRat 437 2), (mkRat 437 2), (mkRat (-2489) 6), (mkRat 437 2), (mkRat (-2489) 6), (mkRat 437 2), (mkRat 437 2), (mkRat 437 2)]
/-- Rational coefficient vector 179 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow179 : Fin 9 → ℚ := ![-600, 600, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 180 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow180 : Fin 9 → ℚ := ![(mkRat 4303 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2)]
/-- Rational coefficient vector 181 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow181 : Fin 9 → ℚ := ![(mkRat (-4303) 6), (mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2)]
/-- Rational coefficient vector 182 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow182 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1900) 3), (mkRat 1900 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 183). -/
noncomputable def coordinateRow183 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 159 1400), (mkRat 33 280), (mkRat 107 700), (mkRat 107 700), (mkRat 107 700), (mkRat 269 1400)]
/-- Rational coefficient vector 184 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow184 : Fin 9 → ℚ := ![-500, 0, 0, -500, 0, 500, 0, 0, 0]
/-- Rational coefficient vector 185 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow185 : Fin 9 → ℚ := ![(mkRat 700 3), 0, 0, 0, (mkRat 700 3), (mkRat (-700) 3), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 186). -/
noncomputable def coordinateRow186 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 81 700), (mkRat 81 700), (mkRat 107 700), (mkRat 107 700), (mkRat 107 700), (mkRat 269 1400)]
/-- Rational coefficient vector 187 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow187 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 188 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow188 : Fin 9 → ℚ := ![(mkRat 917 3), -161, -161, -161, -161, (mkRat 917 3), (mkRat 917 3), -161, -161]
/-- Rational coefficient vector 189 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow189 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-700) 3), (mkRat 700 3), 0, 0, 0, 0]
/-- Rational coefficient vector 190 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow190 : Fin 9 → ℚ := ![(mkRat 1400 3), 0, 0, (mkRat 1400 3), 0, (mkRat (-1400) 3), 0, 0, 0]
/-- Rational coefficient vector 191 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow191 : Fin 9 → ℚ := ![(mkRat 917 3), (mkRat 917 3), -161, (mkRat 917 3), -161, (mkRat 917 3), -161, -161, -161]
/-- Rational coefficient vector 192 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow192 : Fin 9 → ℚ := ![-331, 69, 69, -131, 69, 69, -131, 69, 69]
/-- Rational coefficient vector 193 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow193 : Fin 9 → ℚ := ![1, -1, 1, 0, 1, -1, 0, 0, 0]
/-- Rational coefficient vector 194 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow194 : Fin 9 → ℚ := ![331, -69, -69, 131, -69, 131, -69, -69, -69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 195). -/
noncomputable def coordinateRow195 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 7 200), (mkRat 7 100), (mkRat 3 25), (mkRat 3 25), (mkRat 31 200), (mkRat 31 200), (mkRat 31 200), (mkRat 31 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 196). -/
noncomputable def coordinateRow196 : Fin 9 → ℚ := ![(mkRat 131 3400), (mkRat 131 3400), (mkRat 67 850), (mkRat 387 3400), (mkRat 387 3400), (mkRat 131 850), (mkRat 131 850), (mkRat 131 850), (mkRat 131 850)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 197). -/
noncomputable def coordinateRow197 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150), (mkRat 47 300)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 198). -/
noncomputable def coordinateRow198 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 159 1400), (mkRat 33 280), (mkRat 107 700), (mkRat 107 700), (mkRat 107 700), (mkRat 107 700)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 199). -/
noncomputable def coordinateRow199 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 1 24), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 200). -/
noncomputable def coordinateRow200 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 183 1600), (mkRat 183 1600), (mkRat 49 320), (mkRat 49 320), (mkRat 31 200), (mkRat 31 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 201). -/
noncomputable def coordinateRow201 : Fin 9 → ℚ := ![(mkRat 103 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 297 2600), (mkRat 297 2600), (mkRat 2 13), (mkRat 2 13), (mkRat 2 13), (mkRat 2 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 202). -/
noncomputable def coordinateRow202 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 203). -/
noncomputable def coordinateRow203 : Fin 9 → ℚ := ![(mkRat 79 2000), (mkRat 79 2000), (mkRat 31 400), (mkRat 231 2000), (mkRat 231 2000), (mkRat 19 125), (mkRat 307 2000), (mkRat 307 2000), (mkRat 307 2000)]
/-- Rational coefficient vector 204 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow204 : Fin 9 → ℚ := ![(mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6), (mkRat 2227 6), (mkRat (-391) 2), (mkRat 2227 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2)]
/-- Rational coefficient vector 205 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow205 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-2000) 3), (mkRat 2000 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 206). -/
noncomputable def coordinateRow206 : Fin 9 → ℚ := ![(mkRat 179 4600), (mkRat 179 4600), (mkRat 179 2300), (mkRat 21 184), (mkRat 21 184), (mkRat 88 575), (mkRat 71 460), (mkRat 71 460), (mkRat 71 460)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 207). -/
noncomputable def coordinateRow207 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 39 1000), (mkRat 39 500), (mkRat 23 200), (mkRat 23 200), (mkRat 19 125), (mkRat 77 500), (mkRat 77 500), (mkRat 77 500)]
/-- Rational coefficient vector 208 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow208 : Fin 9 → ℚ := ![(mkRat 655 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat 1655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 209). -/
noncomputable def coordinateRow209 : Fin 9 → ℚ := ![(mkRat 103 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 3 26), (mkRat 3 26), (mkRat 397 2600), (mkRat 397 2600), (mkRat 2 13), (mkRat 2 13)]
/-- Rational coefficient vector 210 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow210 : Fin 9 → ℚ := ![600, 0, -600, -600, 0, 0, 600, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 211). -/
noncomputable def coordinateRow211 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 151 3800), (mkRat 37 475), (mkRat 87 760), (mkRat 87 760), (mkRat 29 190), (mkRat 293 1900), (mkRat 293 1900), (mkRat 293 1900)]
/-- Rational coefficient vector 212 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow212 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 213 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow213 : Fin 9 → ℚ := ![(mkRat 2300 3), 0, (mkRat (-2300) 3), (mkRat (-2300) 3), 0, 0, (mkRat 2300 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 214). -/
noncomputable def coordinateRow214 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 89 2200), (mkRat 43 550), (mkRat 249 2200), (mkRat 51 440), (mkRat 169 1100), (mkRat 169 1100), (mkRat 169 1100), (mkRat 169 1100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 215). -/
noncomputable def coordinateRow215 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 39 1000), (mkRat 39 500), (mkRat 113 1000), (mkRat 23 200), (mkRat 77 500), (mkRat 77 500), (mkRat 77 500), (mkRat 77 500)]
/-- Rational coefficient vector 216 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow216 : Fin 9 → ℚ := ![(mkRat 917 6), (mkRat (-161) 2), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2)]
/-- Rational coefficient vector 217 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow217 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-2300) 3), (mkRat 2300 3), 0, 0]
/-- Rational coefficient vector 218 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow218 : Fin 9 → ℚ := ![(mkRat (-1441) 6), (mkRat 253 2), (mkRat (-1441) 6), (mkRat (-3641) 6), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 219). -/
noncomputable def coordinateRow219 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 107 1400), (mkRat 81 700), (mkRat 81 700), (mkRat 107 700), (mkRat 107 700), (mkRat 107 700), (mkRat 31 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 220). -/
noncomputable def coordinateRow220 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 81 700), (mkRat 81 700), (mkRat 107 700), (mkRat 107 700), (mkRat 107 700), (mkRat 107 700)]
/-- Rational coefficient vector 221 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow221 : Fin 9 → ℚ := ![(mkRat 2227 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6), (mkRat 2227 6), (mkRat (-391) 2), (mkRat (-391) 2)]
/-- Rational coefficient vector 222 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow222 : Fin 9 → ℚ := ![(mkRat (-1400) 3), 0, (mkRat 1400 3), (mkRat 1400 3), 0, 0, (mkRat (-1400) 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 223). -/
noncomputable def coordinateRow223 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 2 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 224). -/
noncomputable def coordinateRow224 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 103 2600), (mkRat 103 1300), (mkRat 297 2600), (mkRat 297 2600), (mkRat 2 13), (mkRat 2 13), (mkRat 2 13), (mkRat 2 13)]
/-- Rational coefficient vector 225 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow225 : Fin 9 → ℚ := ![531, -69, -269, -69, -69, 331, 331, -269, -269]
/-- Rational coefficient vector 226 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow226 : Fin 9 → ℚ := ![-131, 69, -131, -331, 69, 69, 69, 69, 69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 227). -/
noncomputable def coordinateRow227 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 7 200), (mkRat 7 200), (mkRat 11 80), (mkRat 11 80), (mkRat 11 80), (mkRat 11 80), (mkRat 69 400), (mkRat 69 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 228). -/
noncomputable def coordinateRow228 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 359 2800), (mkRat 359 2800), (mkRat 359 2800), (mkRat 359 2800), (mkRat 31 175), (mkRat 31 175)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 229). -/
noncomputable def coordinateRow229 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 19 150), (mkRat 19 150), (mkRat 19 150), (mkRat 11 80), (mkRat 69 400), (mkRat 69 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 230). -/
noncomputable def coordinateRow230 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 1 8), (mkRat 13 100), (mkRat 13 100), (mkRat 13 100), (mkRat 7 40), (mkRat 7 40)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 231). -/
noncomputable def coordinateRow231 : Fin 9 → ℚ := ![(mkRat 9 220), (mkRat 103 2200), (mkRat 103 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 193 1100), (mkRat 193 1100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 232). -/
noncomputable def coordinateRow232 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 41 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 69 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 233). -/
noncomputable def coordinateRow233 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 19 150), (mkRat 19 150), (mkRat 317 2400), (mkRat 317 2400), (mkRat 69 400), (mkRat 69 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 234). -/
noncomputable def coordinateRow234 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 13 100), (mkRat 13 100), (mkRat 13 100), (mkRat 13 100), (mkRat 17 100), (mkRat 7 40)]
/-- Rational coefficient vector 235 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow235 : Fin 9 → ℚ := ![(mkRat (-276) 13), (mkRat (-276) 13), (mkRat (-276) 13), (mkRat 124 13), (mkRat 124 13), (mkRat 124 13), (mkRat 124 13), (mkRat 124 13), (mkRat (-276) 13)]
/-- Rational coefficient vector 236 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow236 : Fin 9 → ℚ := ![(mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13)]
/-- Rational coefficient vector 237 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow237 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1200) 13), (mkRat 1200 13), 0, 0]
/-- Rational coefficient vector 238 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow238 : Fin 9 → ℚ := ![0, 0, 0, -200, 200, 0, 0, 0, 0]
/-- Rational coefficient vector 239 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow239 : Fin 9 → ℚ := ![0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 240 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow240 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-2400) 13), (mkRat 2400 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 241). -/
noncomputable def coordinateRow241 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 151 3200), (mkRat 151 3200), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 69 400)]
/-- Rational coefficient vector 242 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow242 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, -200, 200]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 243). -/
noncomputable def coordinateRow243 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 19 150), (mkRat 469 3600), (mkRat 469 3600), (mkRat 469 3600), (mkRat 69 400), (mkRat 69 400)]
/-- Rational coefficient vector 244 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow244 : Fin 9 → ℚ := ![(mkRat (-3200) 13), (mkRat 3200 13), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 245). -/
noncomputable def coordinateRow245 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 7 200), (mkRat 2 25), (mkRat 2 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 31 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 246). -/
noncomputable def coordinateRow246 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 3 40), (mkRat 3 40), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 31 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 247). -/
noncomputable def coordinateRow247 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 9 80), (mkRat 93 800), (mkRat 93 800), (mkRat 93 800), (mkRat 49 160)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 248). -/
noncomputable def coordinateRow248 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 71 600), (mkRat 23 75)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 249). -/
noncomputable def coordinateRow249 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 7 60), (mkRat 7 60), (mkRat 23 75)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 250). -/
noncomputable def coordinateRow250 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 59 800), (mkRat 31 400), (mkRat 93 800), (mkRat 93 800), (mkRat 93 800), (mkRat 93 800), (mkRat 49 160)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 251). -/
noncomputable def coordinateRow251 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 1 24), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 75)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 252). -/
noncomputable def coordinateRow252 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 61 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 253). -/
noncomputable def coordinateRow253 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 121 1600), (mkRat 121 1600), (mkRat 93 800), (mkRat 93 800), (mkRat 93 800), (mkRat 93 800), (mkRat 49 160)]
/-- Rational coefficient vector 254 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow254 : Fin 9 → ℚ := ![-69, -69, 31, 31, 31, 31, -69, -69, 31]
/-- Rational coefficient vector 255 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow255 : Fin 9 → ℚ := ![131, -69, -69, -69, -69, -69, -69, -69, 131]
/-- Rational coefficient vector 256 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow256 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3), 0, 0, 0]
/-- Rational coefficient vector 257 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow257 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, -300, 300, 0]
/-- Rational coefficient vector 258 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow258 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -600, 600, 0, 0]
/-- Rational coefficient vector 259 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow259 : Fin 9 → ℚ := ![0, 0, (mkRat (-800) 3), (mkRat 800 3), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 40 (vector 260). -/
noncomputable def coordinateRow260 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 3 40), (mkRat 2 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 61 200)]
/-- Rational coefficient vector 261 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow261 : Fin 9 → ℚ := ![69, 69, -131, 269, -131, -331, 69, 69, 69]
/-- Rational coefficient vector 262 for linear forms on the atom exponents in the 9-atom cover, part 40. -/
noncomputable def coordinateRow262 : Fin 9 → ℚ := ![262, -138, 262, -138, 262, 262, -138, -138, -138]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex0 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, ![0, (mkRat 2000 27), 0, 0, 0, (mkRat 2000 27), 0, (mkRat (-2000) 27), 0], coordinateRow15, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex1 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, ![(mkRat (-1310) 27), (mkRat (-1310) 27), (mkRat 230 9), (mkRat 230 9), (mkRat 230 9), (mkRat 2690 27), (mkRat (-1310) 27), (mkRat (-1310) 27), (mkRat 230 9)], coordinateRow18, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex2 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow20, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow21, ![0, (mkRat (-1000) 9), 0, 0, 0, (mkRat (-1000) 9), 0, (mkRat 1000 9), 0], ![(mkRat (-1834) 27), (mkRat (-1834) 27), (mkRat 322 9), (mkRat 322 9), (mkRat 322 9), (mkRat 3766 27), (mkRat (-1834) 27), (mkRat (-1834) 27), (mkRat 322 9)], coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex3 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow20, coordinateRow8, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow21, coordinateRow23, ![(mkRat 131 3), (mkRat 131 3), (mkRat 331 3), -23, -23, (mkRat 131 3), (mkRat 131 3), (mkRat (-269) 3), -23], coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex4 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow17, coordinateRow8, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow25, coordinateRow18, ![(mkRat (-131) 3), -177, (mkRat 469 3), 23, 23, (mkRat 269 3), (mkRat (-131) 3), (mkRat (-131) 3), 23], coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex5 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow17, coordinateRow26, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow25, coordinateRow27, ![(mkRat 1048 27), (mkRat 472 3), (mkRat (-3752) 27), (mkRat (-184) 9), (mkRat (-184) 9), (mkRat (-2152) 27), (mkRat 1048 27), (mkRat 1048 27), (mkRat (-184) 9)], coordinateRow28], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex6 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow17, coordinateRow8, coordinateRow29, coordinateRow30],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow31, coordinateRow32, coordinateRow19, ![(mkRat 590 3), (mkRat 1310 27), (mkRat (-230) 9), (mkRat (-230) 9), (mkRat (-230) 9), (mkRat 1310 27), (mkRat 1310 27), (mkRat (-2690) 27), (mkRat (-230) 9)], coordinateRow14], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex7 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow17, coordinateRow8, coordinateRow30, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow31, coordinateRow32, ![177, (mkRat (-269) 3), (mkRat 331 3), -23, -23, (mkRat 131 3), (mkRat 131 3), (mkRat (-269) 3), -23], coordinateRow33, ![(mkRat (-590) 3), (mkRat (-1310) 27), (mkRat 230 9), (mkRat 230 9), (mkRat 230 9), (mkRat (-1310) 27), (mkRat (-1310) 27), (mkRat 2690 27), (mkRat 230 9)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex8 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow17, coordinateRow30, coordinateRow26, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow31, coordinateRow27, coordinateRow33, ![(mkRat (-472) 3), (mkRat 2152 27), (mkRat (-2648) 27), (mkRat 184 9), (mkRat 184 9), (mkRat (-1048) 27), (mkRat (-1048) 27), (mkRat 2152 27), (mkRat 184 9)], coordinateRow28], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex9 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow20, coordinateRow34, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow35, coordinateRow13, coordinateRow21, coordinateRow23, coordinateRow36, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex10 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow34, coordinateRow26, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow35, coordinateRow13, coordinateRow25, coordinateRow36, coordinateRow38, coordinateRow28], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex11 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow34, coordinateRow30, coordinateRow26, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow35, coordinateRow31, coordinateRow36, coordinateRow33, coordinateRow39, coordinateRow28], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex12 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow40, coordinateRow17, coordinateRow8, coordinateRow29, coordinateRow30],
       ![coordinateRow9, coordinateRow10, coordinateRow41, coordinateRow12, coordinateRow42, coordinateRow32, coordinateRow19, ![(mkRat 1310 27), (mkRat 1310 27), (mkRat (-230) 9), (mkRat (-230) 9), (mkRat (-230) 9), (mkRat 1310 27), (mkRat (-2690) 27), (mkRat (-2690) 27), (mkRat 3310 27)], ![0, 0, 0, 0, 0, (mkRat (-2200) 27), (mkRat 2200 27), (mkRat 2200 27), (mkRat (-2200) 27)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex13 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow40, coordinateRow17, coordinateRow8, coordinateRow30, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow41, coordinateRow12, coordinateRow42, coordinateRow32, ![(mkRat 131 3), (mkRat (-269) 3), (mkRat 331 3), -23, -23, (mkRat 131 3), (mkRat (-269) 3), (mkRat (-269) 3), (mkRat 331 3)], coordinateRow43, ![(mkRat (-1310) 27), (mkRat (-1310) 27), (mkRat 230 9), (mkRat 230 9), (mkRat 230 9), (mkRat (-1310) 27), (mkRat 2690 27), (mkRat 2690 27), (mkRat (-3310) 27)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex14 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow40, coordinateRow17, coordinateRow30, coordinateRow26, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow41, coordinateRow12, coordinateRow42, ![(mkRat (-1883) 27), (mkRat 917 27), (mkRat 2317 27), (mkRat (-161) 9), (mkRat (-161) 9), (mkRat 917 27), (mkRat (-1883) 27), (mkRat (-1883) 27), (mkRat 2317 27)], coordinateRow43, ![(mkRat (-1048) 27), (mkRat 2152 27), (mkRat (-2648) 27), (mkRat 184 9), (mkRat 184 9), (mkRat (-1048) 27), (mkRat 2152 27), (mkRat 2152 27), (mkRat (-2648) 27)], coordinateRow28], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex15 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow40, coordinateRow44, coordinateRow30, coordinateRow26, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow41, coordinateRow12, ![(mkRat 655 27), (mkRat 655 27), (mkRat 1655 27), (mkRat (-115) 9), (mkRat (-115) 9), (mkRat 655 27), (mkRat 655 27), (mkRat (-1345) 27), (mkRat (-115) 9)], ![(mkRat 538 9), (mkRat (-262) 9), (mkRat (-662) 9), (mkRat 46 3), (mkRat 46 3), (mkRat (-262) 9), (mkRat 538 9), (mkRat 538 9), (mkRat (-662) 9)], coordinateRow43, coordinateRow39, coordinateRow28], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex16 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow34, coordinateRow44, coordinateRow30, coordinateRow26, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow41, coordinateRow35, coordinateRow36, coordinateRow45, coordinateRow43, coordinateRow39, coordinateRow28], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex17 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow46, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow47, coordinateRow48, coordinateRow12, coordinateRow13, ![(mkRat (-2000) 27), (mkRat 2000 27), 0, 0, 0, 0, 0, 0, 0], coordinateRow15, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex18 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow46, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow47, coordinateRow48, coordinateRow12, coordinateRow13, ![(mkRat (-3310) 27), (mkRat (-1310) 27), (mkRat 230 9), (mkRat 230 9), (mkRat 230 9), (mkRat 230 9), (mkRat (-1310) 27), (mkRat 230 9), (mkRat 230 9)], coordinateRow18, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex19 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow46, coordinateRow3, coordinateRow4, coordinateRow17, coordinateRow8, coordinateRow29],
       ![coordinateRow9, coordinateRow10, coordinateRow47, coordinateRow48, coordinateRow12, coordinateRow31, coordinateRow32, coordinateRow19, ![(mkRat 3310 27), (mkRat 1310 27), (mkRat (-230) 9), (mkRat (-230) 9), (mkRat (-230) 9), (mkRat (-230) 9), (mkRat 1310 27), (mkRat (-230) 9), (mkRat (-230) 9)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex20 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow46, coordinateRow3, coordinateRow40, coordinateRow17, coordinateRow8, coordinateRow29],
       ![coordinateRow9, coordinateRow10, coordinateRow47, ![0, 0, 0, 0, 0, (mkRat 400 9), (mkRat (-400) 9), (mkRat (-400) 9), (mkRat 400 9)], coordinateRow12, coordinateRow42, coordinateRow32, coordinateRow19, ![(mkRat 1310 27), (mkRat 1310 27), (mkRat (-230) 9), (mkRat (-230) 9), (mkRat (-230) 9), (mkRat (-230) 9), (mkRat (-230) 9), (mkRat (-230) 9), (mkRat 1310 27)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex21 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow49, coordinateRow4, coordinateRow5, coordinateRow20, coordinateRow34, coordinateRow22],
       ![coordinateRow9, coordinateRow50, coordinateRow11, coordinateRow51, coordinateRow13, coordinateRow21, coordinateRow23, coordinateRow52, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex22 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow49, coordinateRow4, coordinateRow5, coordinateRow34, coordinateRow26, coordinateRow22],
       ![coordinateRow9, coordinateRow50, coordinateRow11, coordinateRow51, coordinateRow13, coordinateRow25, coordinateRow52, coordinateRow38, coordinateRow28], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex23 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow49, coordinateRow4, coordinateRow34, coordinateRow30, coordinateRow26, coordinateRow22],
       ![coordinateRow9, coordinateRow50, coordinateRow11, coordinateRow51, coordinateRow31, coordinateRow52, coordinateRow33, coordinateRow39, coordinateRow28], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex24 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow49, coordinateRow34, coordinateRow44, coordinateRow30, coordinateRow26, coordinateRow22],
       ![coordinateRow9, coordinateRow50, coordinateRow41, coordinateRow51, coordinateRow52, coordinateRow45, coordinateRow43, coordinateRow39, coordinateRow28], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex25 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow65],
       ![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow71, ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-807) 2), (mkRat 993 2), (mkRat (-807) 2), (mkRat 393 2)], ![(mkRat (-393) 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-1593) 2), (mkRat 1407 2), (mkRat 207 2)], coordinateRow72], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex26 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow73, coordinateRow65],
       ![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow71, coordinateRow74, ![(mkRat 1703 6), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 2301 2), (mkRat (-6097) 6), (mkRat (-299) 2)], coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex27 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow64, coordinateRow76, coordinateRow65],
       ![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow77, coordinateRow74, coordinateRow78, coordinateRow72], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex28 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow79, coordinateRow73, coordinateRow65],
       ![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow80, coordinateRow71, coordinateRow81, coordinateRow82, coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex29 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow79, coordinateRow76, coordinateRow65],
       ![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow80, coordinateRow77, coordinateRow81, coordinateRow78, ![(mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-3497) 6), (mkRat (-299) 2), (mkRat 1703 6), (mkRat 1703 6)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex30 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow62, coordinateRow79, coordinateRow83, coordinateRow76, coordinateRow65],
       ![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow84, coordinateRow77, coordinateRow85, ![(mkRat 1300 3), 0, 0, 0, 0, (mkRat 650 3), (mkRat 650 3), (mkRat (-650) 3), (mkRat (-650) 3)], ![(mkRat (-524) 3), 92, (mkRat (-524) 3), 92, 92, (mkRat 676 3), (mkRat (-1724) 3), 492, (mkRat (-124) 3)], ![(mkRat 1703 6), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-2197) 6), (mkRat 403 6), (mkRat 403 6), (mkRat 403 6)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex31 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow62, coordinateRow79, coordinateRow83, coordinateRow86, coordinateRow65],
       ![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow84, coordinateRow77, coordinateRow85, ![(mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2), (mkRat 3497 6), (mkRat (-4303) 6), (mkRat 3497 6), (mkRat (-1703) 6)], ![393, -207, 393, -207, -207, -507, 1293, -1107, 93], coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex32 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow62, coordinateRow79, coordinateRow73, coordinateRow86, coordinateRow65],
       ![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow84, coordinateRow71, coordinateRow85, coordinateRow82, coordinateRow87, coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex33 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow79, coordinateRow83, coordinateRow76],
       ![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow88, ![(mkRat (-655) 3), 115, (mkRat (-655) 3), 115, 115, (mkRat 845 3), (mkRat (-155) 3), (mkRat (-155) 3), (mkRat (-155) 3)], coordinateRow77, ![93, 93, 393, -207, -207, -507, 93, 93, 93], ![(mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2), (mkRat 3497 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-1703) 6)], coordinateRow89], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex34 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow83, ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 71 600), (mkRat 23 120), (mkRat 23 120), (mkRat 23 120)], coordinateRow76],
       ![coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow88, coordinateRow70, coordinateRow77, coordinateRow72, ![-93, -93, -393, 207, 207, 507, -93, -93, -93], coordinateRow89], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex35 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow63, coordinateRow90, coordinateRow64, coordinateRow65],
       ![coordinateRow66, coordinateRow91, coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow92, coordinateRow93, ![-300, -300, 0, 0, 0, -300, -300, 600, 0], ![(mkRat 1300 3), (mkRat 1300 3), 0, 0, 0, (mkRat 1300 3), (mkRat (-1300) 3), 0, 0]], 0, []⟩

end LeanGoldbach.CubeRootNinePolytopePart40
