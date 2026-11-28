/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootNinePolytopePart53

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 53 (vector 0). -/
noncomputable def coordinateRow0 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 69 800), (mkRat 69 800), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 703 4000), (mkRat 703 4000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 53 (vector 1). -/
noncomputable def coordinateRow1 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 11 80), (mkRat 69 400), (mkRat 69 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 53 (vector 2). -/
noncomputable def coordinateRow2 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 120), (mkRat 11 120), (mkRat 19 150), (mkRat 19 150), (mkRat 19 150), (mkRat 69 400), (mkRat 69 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 53 (vector 3). -/
noncomputable def coordinateRow3 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 289 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 53 (vector 4). -/
noncomputable def coordinateRow4 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 19 150), (mkRat 317 2400), (mkRat 317 2400), (mkRat 69 400), (mkRat 69 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 53 (vector 5). -/
noncomputable def coordinateRow5 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 41 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 69 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 53 (vector 6). -/
noncomputable def coordinateRow6 : Fin 9 → ℚ := ![(mkRat 9 220), (mkRat 103 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 193 1100), (mkRat 193 1100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 53 (vector 7). -/
noncomputable def coordinateRow7 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 9 200), (mkRat 17 200), (mkRat 9 100), (mkRat 13 100), (mkRat 13 100), (mkRat 13 100), (mkRat 7 40), (mkRat 7 40)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 53 (vector 8). -/
noncomputable def coordinateRow8 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 225), (mkRat 317 3600), (mkRat 469 3600), (mkRat 469 3600), (mkRat 469 3600), (mkRat 317 1800), (mkRat 317 1800)]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow9 : Fin 9 → ℚ := ![(mkRat (-1380) 13), (mkRat (-1380) 13), (mkRat 2620 13), (mkRat (-1380) 13), (mkRat 2620 13), (mkRat 2620 13), (mkRat (-1380) 13), (mkRat (-1380) 13), (mkRat (-1380) 13)]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow10 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow11 : Fin 9 → ℚ := ![(mkRat 786 13), (mkRat (-414) 13), (mkRat 786 13), (mkRat 786 13), (mkRat 786 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13)]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow12 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13)]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow13 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-2400) 13), (mkRat 2400 13), 0, 0, 0]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow14 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 2648 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 15 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow15 : Fin 9 → ℚ := ![(mkRat (-1441) 13), (mkRat 759 13), (mkRat 759 13), (mkRat (-1441) 13), (mkRat (-3641) 13), (mkRat (-1441) 13), (mkRat 759 13), (mkRat 2959 13), (mkRat 759 13)]
/-- Rational coefficient vector 16 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow16 : Fin 9 → ℚ := ![(mkRat 3600 13), 0, (mkRat (-3600) 13), 0, 0, (mkRat (-3600) 13), 0, (mkRat 3600 13), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 53 (vector 17). -/
noncomputable def coordinateRow17 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 113 640), (mkRat 113 640)]
/-- Rational coefficient vector 18 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow18 : Fin 9 → ℚ := ![(mkRat 3200 13), 0, 0, (mkRat (-3200) 13), 0, (mkRat (-3200) 13), 0, (mkRat 3200 13), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 53 (vector 19). -/
noncomputable def coordinateRow19 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 6 125), (mkRat 83 1000), (mkRat 179 2000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 69 400), (mkRat 69 400)]
/-- Rational coefficient vector 20 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow20 : Fin 9 → ℚ := ![0, (mkRat 1600 13), 0, (mkRat (-1600) 13), 0, (mkRat (-1600) 13), 0, (mkRat 1600 13), 0]
/-- Rational coefficient vector 21 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow21 : Fin 9 → ℚ := ![(mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat 3310 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-2690) 13), (mkRat (-690) 13)]
/-- Rational coefficient vector 22 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow22 : Fin 9 → ℚ := ![-331, 69, 69, 69, -331, 69, 69, 69, 69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 53 (vector 23). -/
noncomputable def coordinateRow23 : Fin 9 → ℚ := ![(mkRat 131 3000), (mkRat 131 3000), (mkRat 83 1000), (mkRat 131 1500), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 750), (mkRat 131 750)]
/-- Rational coefficient vector 24 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow24 : Fin 9 → ℚ := ![(mkRat (-2358) 13), (mkRat 1242 13), (mkRat (-2358) 13), (mkRat 1242 13), (mkRat (-5958) 13), (mkRat (-2358) 13), (mkRat 1242 13), (mkRat 4842 13), (mkRat 1242 13)]
/-- Rational coefficient vector 25 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow25 : Fin 9 → ℚ := ![(mkRat 4965 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat 4965 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13)]
/-- Rational coefficient vector 26 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow26 : Fin 9 → ℚ := ![(mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 53 (vector 27). -/
noncomputable def coordinateRow27 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 17 200), (mkRat 13 100), (mkRat 13 100), (mkRat 13 100), (mkRat 7 40), (mkRat 7 40)]
/-- Rational coefficient vector 28 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow28 : Fin 9 → ℚ := ![331, -69, 131, -269, 331, -69, -69, -69, -69]
/-- Rational coefficient vector 29 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow29 : Fin 9 → ℚ := ![0, 0, (mkRat (-3000) 13), (mkRat 3000 13), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 53 (vector 30). -/
noncomputable def coordinateRow30 : Fin 9 → ℚ := ![(mkRat 29 680), (mkRat 29 680), (mkRat 29 340), (mkRat 303 3400), (mkRat 87 680), (mkRat 56 425), (mkRat 56 425), (mkRat 593 3400), (mkRat 593 3400)]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow31 : Fin 9 → ℚ := ![(mkRat 1572 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13)]
/-- Rational coefficient vector 32 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow32 : Fin 9 → ℚ := ![(mkRat (-2200) 13), (mkRat 2200 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 33 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow33 : Fin 9 → ℚ := ![(mkRat (-2227) 13), (mkRat (-2227) 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat (-5627) 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 53 (vector 34). -/
noncomputable def coordinateRow34 : Fin 9 → ℚ := ![(mkRat 131 3000), (mkRat 131 3000), (mkRat 131 1500), (mkRat 131 1500), (mkRat 19 150), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 750), (mkRat 131 750)]
/-- Rational coefficient vector 35 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow35 : Fin 9 → ℚ := ![0, 0, (mkRat (-3400) 13), (mkRat 3400 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 36 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow36 : Fin 9 → ℚ := ![-69, 131, -69, 131, 331, 131, -69, -269, -69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 53 (vector 37). -/
noncomputable def coordinateRow37 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 47 560), (mkRat 31 350), (mkRat 359 2800), (mkRat 93 700), (mkRat 93 700), (mkRat 69 400), (mkRat 69 400)]
/-- Rational coefficient vector 38 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow38 : Fin 9 → ℚ := ![0, (mkRat 2400 13), 0, (mkRat (-2400) 13), (mkRat (-2400) 13), 0, 0, (mkRat 2400 13), 0]
/-- Rational coefficient vector 39 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow39 : Fin 9 → ℚ := ![0, (mkRat (-2800) 13), 0, (mkRat 2800 13), 0, (mkRat 2800 13), 0, (mkRat (-2800) 13), 0]
/-- Rational coefficient vector 40 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow40 : Fin 9 → ℚ := ![(mkRat 1310 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 3310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13)]
/-- Rational coefficient vector 41 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow41 : Fin 9 → ℚ := ![(mkRat (-2000) 13), (mkRat 2000 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 42 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow42 : Fin 9 → ℚ := ![(mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat 4634 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-3766) 13), (mkRat (-966) 13)]
/-- Rational coefficient vector 43 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow43 : Fin 9 → ℚ := ![-200, 200, 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 53 (vector 44). -/
noncomputable def coordinateRow44 : Fin 9 → ℚ := ![(mkRat 103 2200), (mkRat 103 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 373 2200), (mkRat 193 1100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 53 (vector 45). -/
noncomputable def coordinateRow45 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 9 100), (mkRat 13 100), (mkRat 13 100), (mkRat 13 100), (mkRat 17 100), (mkRat 7 40)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 53 (vector 46). -/
noncomputable def coordinateRow46 : Fin 9 → ℚ := ![(mkRat 179 4000), (mkRat 179 4000), (mkRat 83 1000), (mkRat 179 2000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 69 400), (mkRat 69 400)]
/-- Rational coefficient vector 47 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow47 : Fin 9 → ℚ := ![0, 0, 0, (mkRat 1200 13), (mkRat (-1200) 13), (mkRat (-1200) 13), 0, (mkRat 1200 13), 0]
/-- Rational coefficient vector 48 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow48 : Fin 9 → ℚ := ![(mkRat 552 13), (mkRat 552 13), (mkRat (-2648) 13), (mkRat 552 13), (mkRat (-2648) 13), (mkRat (-2648) 13), (mkRat 552 13), (mkRat 2152 13), (mkRat 2152 13)]
/-- Rational coefficient vector 49 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow49 : Fin 9 → ℚ := ![(mkRat 4000 13), 0, (mkRat (-4000) 13), 0, 0, (mkRat (-4000) 13), 0, (mkRat 4000 13), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 53 (vector 50). -/
noncomputable def coordinateRow50 : Fin 9 → ℚ := ![(mkRat 151 3200), (mkRat 151 3200), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 69 400)]
/-- Rational coefficient vector 51 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow51 : Fin 9 → ℚ := ![0, 0, (mkRat (-2000) 13), (mkRat 2000 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 52 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow52 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-2152) 13), (mkRat 2648 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 53 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow53 : Fin 9 → ℚ := ![(mkRat (-3310) 13), (mkRat 690 13), (mkRat (-1310) 13), (mkRat 2690 13), (mkRat (-3310) 13), (mkRat 690 13), (mkRat 690 13), (mkRat 690 13), (mkRat 690 13)]
/-- Rational coefficient vector 54 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow54 : Fin 9 → ℚ := ![-69, -69, 331, -69, 331, 331, -69, -469, -69]
/-- Rational coefficient vector 55 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow55 : Fin 9 → ℚ := ![(mkRat 1572 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat (-3228) 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13)]
/-- Rational coefficient vector 56 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow56 : Fin 9 → ℚ := ![(mkRat (-1834) 13), (mkRat (-1834) 13), (mkRat (-1834) 13), (mkRat 3766 13), (mkRat (-4634) 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13)]
/-- Rational coefficient vector 57 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow57 : Fin 9 → ℚ := ![(mkRat 1035 13), (mkRat 1035 13), (mkRat (-4965) 13), (mkRat 1035 13), (mkRat (-4965) 13), (mkRat (-4965) 13), (mkRat 1035 13), (mkRat 7035 13), (mkRat 1035 13)]
/-- Rational coefficient vector 58 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow58 : Fin 9 → ℚ := ![69, 69, -131, -131, -331, -331, 69, 469, 69]
/-- Rational coefficient vector 59 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow59 : Fin 9 → ℚ := ![(mkRat 2620 13), (mkRat (-1380) 13), (mkRat 2620 13), (mkRat (-1380) 13), (mkRat 6620 13), (mkRat 2620 13), (mkRat (-1380) 13), (mkRat (-5380) 13), (mkRat (-1380) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 53 (vector 60). -/
noncomputable def coordinateRow60 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 151 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 69 400)]
/-- Rational coefficient vector 61 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow61 : Fin 9 → ℚ := ![(mkRat 786 13), (mkRat 786 13), (mkRat 786 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat 786 13), (mkRat (-414) 13)]
/-- Rational coefficient vector 62 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow62 : Fin 9 → ℚ := ![0, (mkRat (-1600) 13), 0, (mkRat 1600 13), (mkRat 1600 13), 0, 0, (mkRat (-1600) 13), 0]
/-- Rational coefficient vector 63 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow63 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-2800) 13), (mkRat 2800 13), 0, 0, 0]
/-- Rational coefficient vector 64 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow64 : Fin 9 → ℚ := ![(mkRat 1834 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13)]
/-- Rational coefficient vector 65 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow65 : Fin 9 → ℚ := ![(mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat 2152 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat 552 13), (mkRat 552 13), (mkRat 552 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 53 (vector 66). -/
noncomputable def coordinateRow66 : Fin 9 → ℚ := ![(mkRat 159 3800), (mkRat 159 3800), (mkRat 331 3800), (mkRat 331 3800), (mkRat 49 380), (mkRat 503 3800), (mkRat 503 3800), (mkRat 331 1900), (mkRat 331 1900)]
/-- Rational coefficient vector 67 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow67 : Fin 9 → ℚ := ![(mkRat 2620 13), (mkRat (-1380) 13), (mkRat (-1380) 13), (mkRat (-1380) 13), (mkRat 2620 13), (mkRat (-1380) 13), (mkRat (-1380) 13), (mkRat 2620 13), (mkRat (-1380) 13)]
/-- Rational coefficient vector 68 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow68 : Fin 9 → ℚ := ![(mkRat (-3800) 13), 0, (mkRat 3800 13), 0, 0, (mkRat 3800 13), 0, (mkRat (-3800) 13), 0]
/-- Rational coefficient vector 69 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow69 : Fin 9 → ℚ := ![(mkRat 2400 13), 0, (mkRat (-2400) 13), 0, (mkRat (-2400) 13), 0, 0, (mkRat 2400 13), 0]
/-- Rational coefficient vector 70 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow70 : Fin 9 → ℚ := ![0, 0, -200, 200, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 71 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow71 : Fin 9 → ℚ := ![-131, 69, -131, 69, -331, -131, 69, 269, 69]
/-- Rational coefficient vector 72 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow72 : Fin 9 → ℚ := ![(mkRat (-690) 13), (mkRat 1310 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat 3310 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-2690) 13), (mkRat (-690) 13)]
/-- Rational coefficient vector 73 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow73 : Fin 9 → ℚ := ![(mkRat 1173 13), (mkRat (-2227) 13), (mkRat (-2227) 13), (mkRat 1173 13), (mkRat (-5627) 13), (mkRat (-2227) 13), (mkRat 1173 13), (mkRat 4573 13), (mkRat 1173 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 53 (vector 74). -/
noncomputable def coordinateRow74 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 427 3200), (mkRat 427 3200), (mkRat 69 400), (mkRat 69 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 53 (vector 75). -/
noncomputable def coordinateRow75 : Fin 9 → ℚ := ![(mkRat 97 2400), (mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 317 2400), (mkRat 317 2400), (mkRat 317 2400), (mkRat 69 400), (mkRat 69 400)]
/-- Rational coefficient vector 76 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow76 : Fin 9 → ℚ := ![(mkRat (-6289) 13), (mkRat 1311 13), (mkRat 1311 13), (mkRat 1311 13), (mkRat (-6289) 13), (mkRat 1311 13), (mkRat 1311 13), (mkRat 1311 13), (mkRat 1311 13)]
/-- Rational coefficient vector 77 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow77 : Fin 9 → ℚ := ![0, 0, (mkRat (-2800) 13), (mkRat 2800 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 78 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow78 : Fin 9 → ℚ := ![(mkRat 5296 13), (mkRat (-4304) 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat 5296 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-4304) 13), (mkRat (-1104) 13)]
/-- Rational coefficient vector 79 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow79 : Fin 9 → ℚ := ![(mkRat (-2400) 13), (mkRat 2400 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 80 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow80 : Fin 9 → ℚ := ![(mkRat (-3310) 13), (mkRat 2690 13), (mkRat (-1310) 13), (mkRat 690 13), (mkRat (-3310) 13), (mkRat (-1310) 13), (mkRat 690 13), (mkRat 2690 13), (mkRat 690 13)]
/-- Rational coefficient vector 81 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow81 : Fin 9 → ℚ := ![(mkRat 1572 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat 3972 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-3228) 13), (mkRat (-828) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 53 (vector 82). -/
noncomputable def coordinateRow82 : Fin 9 → ℚ := ![(mkRat 59 1500), (mkRat 131 3000), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 750), (mkRat 131 750)]
/-- Rational coefficient vector 83 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow83 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-3800) 13), (mkRat 3800 13), 0, 0, 0]
/-- Rational coefficient vector 84 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow84 : Fin 9 → ℚ := ![(mkRat (-3000) 13), 0, (mkRat 3000 13), 0, (mkRat 3000 13), 0, 0, (mkRat (-3000) 13), 0]
/-- Rational coefficient vector 85 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow85 : Fin 9 → ℚ := ![0, (mkRat 1600 13), 0, (mkRat (-1600) 13), (mkRat (-1600) 13), 0, 0, (mkRat 1600 13), 0]
/-- Rational coefficient vector 86 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow86 : Fin 9 → ℚ := ![(mkRat (-4965) 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat (-1965) 13), (mkRat (-1965) 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 53 (vector 87). -/
noncomputable def coordinateRow87 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 179 2000), (mkRat 179 2000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 69 400), (mkRat 69 400)]
/-- Rational coefficient vector 88 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow88 : Fin 9 → ℚ := ![0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 89 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow89 : Fin 9 → ℚ := ![0, (mkRat (-2000) 13), (mkRat 2000 13), 0, (mkRat 2000 13), 0, 0, (mkRat (-2000) 13), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 53 (vector 90). -/
noncomputable def coordinateRow90 : Fin 9 → ℚ := ![(mkRat 131 3000), (mkRat 131 3000), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 511 3000), (mkRat 131 750)]
/-- Rational coefficient vector 91 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow91 : Fin 9 → ℚ := ![(mkRat (-2648) 13), (mkRat 552 13), (mkRat 552 13), (mkRat 552 13), (mkRat (-2648) 13), (mkRat 552 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat 2152 13)]
/-- Rational coefficient vector 92 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow92 : Fin 9 → ℚ := ![(mkRat (-2648) 13), (mkRat (-1048) 13), (mkRat 552 13), (mkRat 2152 13), (mkRat (-1048) 13), (mkRat 552 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat 552 13)]
/-- Rational coefficient vector 93 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow93 : Fin 9 → ℚ := ![(mkRat 3310 13), (mkRat 1310 13), (mkRat (-2690) 13), (mkRat (-690) 13), (mkRat 3310 13), (mkRat (-2690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-690) 13)]
/-- Rational coefficient vector 94 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow94 : Fin 9 → ℚ := ![(mkRat (-6372) 13), (mkRat 828 13), (mkRat 3228 13), (mkRat 828 13), (mkRat (-3972) 13), (mkRat 3228 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat 828 13)]
/-- Rational coefficient vector 95 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow95 : Fin 9 → ℚ := ![531, -69, -269, -69, 331, -269, -69, 131, -69]
/-- Rational coefficient vector 96 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow96 : Fin 9 → ℚ := ![(mkRat (-3000) 13), 0, (mkRat 3000 13), 0, 0, (mkRat 3000 13), 0, (mkRat (-3000) 13), 0]
/-- Rational coefficient vector 97 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow97 : Fin 9 → ℚ := ![(mkRat (-5296) 13), (mkRat (-2096) 13), (mkRat 4304 13), (mkRat 1104 13), (mkRat (-5296) 13), (mkRat 4304 13), (mkRat 1104 13), (mkRat (-2096) 13), (mkRat 1104 13)]
/-- Rational coefficient vector 98 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow98 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-3200) 13), (mkRat 3200 13), 0, 0, 0]
/-- Rational coefficient vector 99 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow99 : Fin 9 → ℚ := ![(mkRat (-1200) 13), 0, (mkRat 1200 13), (mkRat 1200 13), (mkRat (-1200) 13), 0, 0, 0, 0]
/-- Rational coefficient vector 100 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow100 : Fin 9 → ℚ := ![(mkRat 3972 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-3228) 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13)]
/-- Rational coefficient vector 101 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow101 : Fin 9 → ℚ := ![(mkRat (-4634) 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat 3766 13), (mkRat (-4634) 13), (mkRat 3766 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 966 13)]
/-- Rational coefficient vector 102 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow102 : Fin 9 → ℚ := ![(mkRat 2648 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-2152) 13), (mkRat 2648 13), (mkRat (-2152) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 53 (vector 103). -/
noncomputable def coordinateRow103 : Fin 9 → ℚ := ![(mkRat 29 680), (mkRat 29 680), (mkRat 29 340), (mkRat 29 340), (mkRat 56 425), (mkRat 56 425), (mkRat 56 425), (mkRat 593 3400), (mkRat 593 3400)]
/-- Rational coefficient vector 104 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow104 : Fin 9 → ℚ := ![(mkRat (-1380) 13), (mkRat (-1380) 13), (mkRat 2620 13), (mkRat 2620 13), (mkRat (-1380) 13), (mkRat (-1380) 13), (mkRat (-1380) 13), (mkRat 2620 13), (mkRat (-1380) 13)]
/-- Rational coefficient vector 105 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow105 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-2152) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 106 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow106 : Fin 9 → ℚ := ![(mkRat (-3310) 13), (mkRat 690 13), (mkRat (-1310) 13), (mkRat 690 13), (mkRat (-1310) 13), (mkRat 2690 13), (mkRat 690 13), (mkRat (-1310) 13), (mkRat 690 13)]
/-- Rational coefficient vector 107 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow107 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-3400) 13), (mkRat 3400 13), (mkRat 3400 13), 0, (mkRat (-3400) 13), 0]
/-- Rational coefficient vector 108 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow108 : Fin 9 → ℚ := ![(mkRat 2620 13), (mkRat (-1380) 13), (mkRat 2620 13), (mkRat 2620 13), (mkRat 2620 13), (mkRat (-1380) 13), (mkRat (-1380) 13), (mkRat (-1380) 13), (mkRat (-1380) 13)]
/-- Rational coefficient vector 109 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow109 : Fin 9 → ℚ := ![(mkRat 1035 13), (mkRat 1035 13), (mkRat (-4965) 13), (mkRat (-1965) 13), (mkRat (-1965) 13), (mkRat (-1965) 13), (mkRat 1035 13), (mkRat 4035 13), (mkRat 1035 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 53 (vector 110). -/
noncomputable def coordinateRow110 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 317 2400), (mkRat 317 2400), (mkRat 317 2400), (mkRat 69 400), (mkRat 69 400)]
/-- Rational coefficient vector 111 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow111 : Fin 9 → ℚ := ![(mkRat 1173 13), (mkRat 1173 13), (mkRat (-5627) 13), (mkRat (-5627) 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13)]
/-- Rational coefficient vector 112 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow112 : Fin 9 → ℚ := ![(mkRat 3310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat 1310 13), (mkRat (-2690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-690) 13)]
/-- Rational coefficient vector 113 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow113 : Fin 9 → ℚ := ![(mkRat (-828) 13), (mkRat (-828) 13), (mkRat 3972 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-3228) 13), (mkRat (-828) 13)]
/-- Rational coefficient vector 114 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow114 : Fin 9 → ℚ := ![(mkRat (-3972) 13), (mkRat 828 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat (-1572) 13), (mkRat 3228 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat 828 13)]
/-- Rational coefficient vector 115 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow115 : Fin 9 → ℚ := ![(mkRat 3144 13), (mkRat (-1656) 13), (mkRat 3144 13), (mkRat 3144 13), (mkRat 3144 13), (mkRat (-1656) 13), (mkRat (-1656) 13), (mkRat (-1656) 13), (mkRat (-1656) 13)]
/-- Rational coefficient vector 116 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow116 : Fin 9 → ℚ := ![(mkRat 2648 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-2152) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 117 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow117 : Fin 9 → ℚ := ![69, 69, -131, -331, -131, -131, 69, 269, 69]
/-- Rational coefficient vector 118 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow118 : Fin 9 → ℚ := ![(mkRat 1572 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13)]
/-- Rational coefficient vector 119 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow119 : Fin 9 → ℚ := ![(mkRat (-1834) 13), (mkRat (-1834) 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 3766 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 966 13)]
/-- Rational coefficient vector 120 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow120 : Fin 9 → ℚ := ![(mkRat 1310 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat 1310 13), (mkRat (-2690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-690) 13)]
/-- Rational coefficient vector 121 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow121 : Fin 9 → ℚ := ![(mkRat (-2096) 13), (mkRat (-2096) 13), (mkRat 1104 13), (mkRat (-2096) 13), (mkRat (-2096) 13), (mkRat 4304 13), (mkRat 1104 13), (mkRat (-2096) 13), (mkRat 1104 13)]
/-- Rational coefficient vector 122 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow122 : Fin 9 → ℚ := ![(mkRat 552 13), (mkRat 552 13), (mkRat (-2648) 13), (mkRat (-2648) 13), (mkRat 552 13), (mkRat 552 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat 2152 13)]
/-- Rational coefficient vector 123 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow123 : Fin 9 → ℚ := ![-69, -69, 331, 331, -69, -69, -69, -69, -69]
/-- Rational coefficient vector 124 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow124 : Fin 9 → ℚ := ![(mkRat 4000 13), 0, (mkRat (-4000) 13), (mkRat (-2000) 13), (mkRat 2000 13), (mkRat (-2000) 13), 0, (mkRat 2000 13), 0]
/-- Rational coefficient vector 125 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow125 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-2400) 13), (mkRat 2400 13), (mkRat 2400 13), 0, (mkRat (-2400) 13), 0]
/-- Rational coefficient vector 126 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow126 : Fin 9 → ℚ := ![331, -69, -69, 131, 131, -269, -69, 131, -69]
/-- Rational coefficient vector 127 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow127 : Fin 9 → ℚ := ![(mkRat (-6000) 13), 0, (mkRat 6000 13), (mkRat 3000 13), (mkRat (-3000) 13), (mkRat 3000 13), 0, (mkRat (-3000) 13), 0]
/-- Rational coefficient vector 128 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow128 : Fin 9 → ℚ := ![(mkRat 4800 13), 0, (mkRat (-4800) 13), (mkRat (-4800) 13), (mkRat 4800 13), 0, 0, 0, 0]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow129 : Fin 9 → ℚ := ![(mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat 4965 13), (mkRat 4965 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13)]
/-- Rational coefficient vector 130 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow130 : Fin 9 → ℚ := ![(mkRat 3641 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-2959) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-759) 13)]
/-- Rational coefficient vector 131 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow131 : Fin 9 → ℚ := ![(mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat 1310 13)]
/-- Rational coefficient vector 132 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow132 : Fin 9 → ℚ := ![(mkRat (-207) 13), (mkRat (-207) 13), (mkRat 993 13), (mkRat 993 13), (mkRat (-207) 13), (mkRat (-207) 13), (mkRat (-207) 13), (mkRat 393 13), (mkRat (-807) 13)]
/-- Rational coefficient vector 133 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow133 : Fin 9 → ℚ := ![(mkRat 1324 13), (mkRat 1324 13), (mkRat (-276) 13), (mkRat (-1876) 13), (mkRat 1324 13), (mkRat (-1876) 13), (mkRat (-276) 13), (mkRat 524 13), (mkRat 524 13)]
/-- Rational coefficient vector 134 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow134 : Fin 9 → ℚ := ![(mkRat (-3655) 13), (mkRat 345 13), (mkRat 345 13), (mkRat 2345 13), (mkRat (-1655) 13), (mkRat 2345 13), (mkRat 345 13), (mkRat (-655) 13), (mkRat (-655) 13)]
/-- Rational coefficient vector 135 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow135 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, -200, 200]
/-- Rational coefficient vector 136 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow136 : Fin 9 → ℚ := ![(mkRat 3655 13), (mkRat (-345) 13), (mkRat (-2345) 13), (mkRat (-345) 13), (mkRat 1655 13), (mkRat (-2345) 13), (mkRat (-345) 13), (mkRat 2655 13), (mkRat (-1345) 13)]
/-- Rational coefficient vector 137 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow137 : Fin 9 → ℚ := ![(mkRat (-414) 13), (mkRat (-414) 13), (mkRat 1986 13), (mkRat (-414) 13), (mkRat 1986 13), (mkRat 1986 13), (mkRat (-414) 13), (mkRat (-1614) 13), (mkRat (-1614) 13)]
/-- Rational coefficient vector 138 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow138 : Fin 9 → ℚ := ![(mkRat 731 2), (mkRat (-69) 2), (mkRat (-469) 2), (mkRat (-69) 2), (mkRat 331 2), (mkRat (-469) 2), (mkRat (-69) 2), (mkRat 131 2), (mkRat 131 2)]
/-- Rational coefficient vector 139 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow139 : Fin 9 → ℚ := ![(mkRat (-10965) 26), (mkRat 1035 26), (mkRat 7035 26), (mkRat 1035 26), (mkRat (-4965) 26), (mkRat 7035 26), (mkRat 1035 26), (mkRat (-7965) 26), (mkRat 4035 26)]
/-- Rational coefficient vector 140 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow140 : Fin 9 → ℚ := ![(mkRat 3972 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 3972 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-3228) 13)]
/-- Rational coefficient vector 141 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow141 : Fin 9 → ℚ := ![(mkRat (-4386) 13), (mkRat 414 13), (mkRat 2814 13), (mkRat 414 13), (mkRat (-1986) 13), (mkRat 2814 13), (mkRat 414 13), (mkRat (-786) 13), (mkRat (-786) 13)]
/-- Rational coefficient vector 142 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow142 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-3000) 13), (mkRat 3000 13)]
/-- Rational coefficient vector 143 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow143 : Fin 9 → ℚ := ![(mkRat 8041 26), (mkRat (-759) 26), (mkRat (-759) 26), (mkRat (-5159) 26), (mkRat 3641 26), (mkRat (-5159) 26), (mkRat (-759) 26), (mkRat 1441 26), (mkRat 1441 26)]
/-- Rational coefficient vector 144 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow144 : Fin 9 → ℚ := ![(mkRat 1986 13), (mkRat 1986 13), (mkRat (-414) 13), (mkRat (-2814) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat 786 13), (mkRat 786 13)]
/-- Rational coefficient vector 145 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow145 : Fin 9 → ℚ := ![(mkRat (-2317) 13), (mkRat (-2317) 13), (mkRat 483 13), (mkRat 3283 13), (mkRat (-2317) 13), (mkRat 3283 13), (mkRat 483 13), (mkRat (-917) 13), (mkRat (-917) 13)]
/-- Rational coefficient vector 146 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow146 : Fin 9 → ℚ := ![(mkRat 1655 13), (mkRat 1655 13), (mkRat (-2345) 13), (mkRat (-345) 13), (mkRat 1655 13), (mkRat (-2345) 13), (mkRat (-345) 13), (mkRat 655 13), (mkRat 655 13)]
/-- Rational coefficient vector 147 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow147 : Fin 9 → ℚ := ![(mkRat (-2648) 13), (mkRat (-2648) 13), (mkRat 3752 13), (mkRat 552 13), (mkRat (-2648) 13), (mkRat 3752 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat (-1048) 13)]
/-- Rational coefficient vector 148 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow148 : Fin 9 → ℚ := ![(mkRat (-1324) 13), (mkRat (-1324) 13), (mkRat 276 13), (mkRat 1876 13), (mkRat 276 13), (mkRat 276 13), (mkRat 276 13), (mkRat (-524) 13), (mkRat (-524) 13)]
/-- Rational coefficient vector 149 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow149 : Fin 9 → ℚ := ![-1, 0, 1, 0, 0, 1, 0, -1, 0]
/-- Rational coefficient vector 150 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow150 : Fin 9 → ℚ := ![131, -69, -69, 131, 331, 131, -69, -269, -69]
/-- Rational coefficient vector 151 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow151 : Fin 9 → ℚ := ![1, 0, 0, -1, 0, -1, 0, 1, 0]
/-- Rational coefficient vector 152 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow152 : Fin 9 → ℚ := ![0, -1, 0, 1, 0, 1, 0, -1, 0]
/-- Rational coefficient vector 153 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow153 : Fin 9 → ℚ := ![0, -1, 0, 1, 1, 0, 0, -1, 0]
/-- Rational coefficient vector 154 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow154 : Fin 9 → ℚ := ![131, -69, 131, -69, 331, 131, -69, -269, -69]
/-- Rational coefficient vector 155 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow155 : Fin 9 → ℚ := ![69, -131, -131, 69, -331, -131, 69, 269, 69]
/-- Rational coefficient vector 156 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow156 : Fin 9 → ℚ := ![-1, 0, 1, 0, 1, 0, 0, -1, 0]
/-- Rational coefficient vector 157 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow157 : Fin 9 → ℚ := ![-331, 269, -131, 69, -331, -131, 69, 269, 69]
/-- Rational coefficient vector 158 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow158 : Fin 9 → ℚ := ![-331, 69, 69, 69, -131, -131, 69, 69, 69]
/-- Rational coefficient vector 159 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow159 : Fin 9 → ℚ := ![0, -1, 1, 0, 1, 0, 0, -1, 0]
/-- Rational coefficient vector 160 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow160 : Fin 9 → ℚ := ![-131, -131, -131, 269, -331, 69, 69, 69, 69]
/-- Rational coefficient vector 161 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow161 : Fin 9 → ℚ := ![-131, -131, -131, 269, -131, -131, 69, 69, 69]
/-- Rational coefficient vector 162 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow162 : Fin 9 → ℚ := ![-331, -331, 69, 469, -331, 469, 69, -131, -131]
/-- Rational coefficient vector 163 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow163 : Fin 9 → ℚ := ![731, -69, -69, -469, 331, -469, -69, 131, 131]
/-- Rational coefficient vector 164 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow164 : Fin 9 → ℚ := ![731, -69, -69, -469, 331, -469, -69, 531, -269]
/-- Rational coefficient vector 165 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow165 : Fin 9 → ℚ := ![-331, -331, 69, 469, 69, 69, 69, -131, -131]
/-- Rational coefficient vector 166 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow166 : Fin 9 → ℚ := ![331, -69, 131, -69, 131, -269, -69, 131, -69]
/-- Rational coefficient vector 167 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow167 : Fin 9 → ℚ := ![-131, -131, -131, 69, -131, 269, 69, -131, 69]
/-- Rational coefficient vector 168 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow168 : Fin 9 → ℚ := ![-69, -69, 331, 131, 131, 131, -69, -269, -69]
/-- Rational coefficient vector 169 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow169 : Fin 9 → ℚ := ![-69, -69, 331, 331, -69, -69, -69, 131, -269]
/-- Rational coefficient vector 170 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow170 : Fin 9 → ℚ := ![2, 0, -1, -2, 1, -1, 0, 1, 0]
/-- Rational coefficient vector 171 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow171 : Fin 9 → ℚ := ![331, 131, -69, -269, 131, -69, -69, 131, -69]
/-- Rational coefficient vector 172 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow172 : Fin 9 → ℚ := ![-331, -131, 269, 69, -331, 269, 69, -131, 69]
/-- Rational coefficient vector 173 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow173 : Fin 9 → ℚ := ![-331, -131, 269, 69, -131, 69, 69, -131, 69]
/-- Rational coefficient vector 174 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow174 : Fin 9 → ℚ := ![331, 131, -69, -269, 331, -269, -69, 131, -69]
/-- Rational coefficient vector 175 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow175 : Fin 9 → ℚ := ![531, -69, -69, -269, 331, -269, -69, 131, -69]
/-- Rational coefficient vector 176 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow176 : Fin 9 → ℚ := ![-331, 69, 69, -131, -131, 269, 69, -131, 69]
/-- Rational coefficient vector 177 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow177 : Fin 9 → ℚ := ![-2, 0, 2, 1, -1, 1, 0, -1, 0]
/-- Rational coefficient vector 178 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow178 : Fin 9 → ℚ := ![-131, -131, 69, -131, -131, 269, 69, -131, 69]
/-- Rational coefficient vector 179 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow179 : Fin 9 → ℚ := ![-731, 69, 469, 69, -331, 469, 69, -531, 269]
/-- Rational coefficient vector 180 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow180 : Fin 9 → ℚ := ![-731, 69, 469, 69, -331, 469, 69, -131, -131]
/-- Rational coefficient vector 181 for linear forms on the atom exponents in the 9-atom cover, part 53. -/
noncomputable def coordinateRow181 : Fin 9 → ℚ := ![-331, -331, 469, 69, -331, 469, 69, -131, -131]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex0 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow15, ![-200, 0, 0, 200, 0, 200, 0, -200, 0], coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex1 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, ![(mkRat (-3641) 13), (mkRat 759 13), (mkRat 759 13), (mkRat 759 13), (mkRat (-3641) 13), (mkRat 759 13), (mkRat 759 13), (mkRat 759 13), (mkRat 759 13)], coordinateRow18, ![0, 0, (mkRat (-3600) 13), (mkRat 3600 13), 0, 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex2 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow20, coordinateRow21, coordinateRow22, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex3 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow8, coordinateRow23],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow20, ![(mkRat (-2000) 13), 0, 0, (mkRat 2000 13), 0, (mkRat 2000 13), 0, (mkRat (-2000) 13), 0], coordinateRow24, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex4 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow17, coordinateRow8, coordinateRow23],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow26, coordinateRow18, ![(mkRat (-5958) 13), (mkRat 1242 13), (mkRat (-2358) 13), (mkRat 4842 13), (mkRat (-5958) 13), (mkRat 1242 13), (mkRat 1242 13), (mkRat 1242 13), (mkRat 1242 13)], coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex5 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow17, coordinateRow27, coordinateRow23],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow26, ![(mkRat (-2096) 13), (mkRat 1104 13), (mkRat (-2096) 13), (mkRat 1104 13), (mkRat (-5296) 13), (mkRat (-2096) 13), (mkRat 1104 13), (mkRat 4304 13), (mkRat 1104 13)], coordinateRow28, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex6 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow17, coordinateRow8, coordinateRow30],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow31, coordinateRow32, ![(mkRat 1104 13), (mkRat (-2096) 13), (mkRat 1104 13), (mkRat (-2096) 13), (mkRat (-5296) 13), (mkRat (-2096) 13), (mkRat 1104 13), (mkRat 4304 13), (mkRat 1104 13)], ![(mkRat 2358 13), (mkRat 2358 13), (mkRat (-4842) 13), (mkRat 2358 13), (mkRat 5958 13), (mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat (-1242) 13)], coordinateRow33], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex7 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow17, coordinateRow34, coordinateRow30],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow31, coordinateRow32, ![(mkRat 3200 13), 0, (mkRat (-3200) 13), 0, 0, (mkRat (-3200) 13), 0, (mkRat 3200 13), 0], ![(mkRat (-1965) 13), (mkRat (-1965) 13), (mkRat 4035 13), (mkRat (-1965) 13), (mkRat (-4965) 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13)], coordinateRow35], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex8 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow7, coordinateRow8, coordinateRow30],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow31, coordinateRow15, coordinateRow36, coordinateRow16, coordinateRow33], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex9 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow37, coordinateRow19, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow38, coordinateRow39, coordinateRow40, coordinateRow22, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex10 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow37, coordinateRow19, coordinateRow8, coordinateRow23],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow38, coordinateRow39, coordinateRow41, coordinateRow24, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex11 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow37, coordinateRow7, coordinateRow8, coordinateRow30],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow38, coordinateRow42, coordinateRow43, coordinateRow16, coordinateRow33], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex12 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow44, coordinateRow45, coordinateRow46],
       ![coordinateRow9, coordinateRow10, coordinateRow47, coordinateRow48, coordinateRow13, coordinateRow26, ![(mkRat 3641 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-2959) 13), (mkRat 3641 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13)], ![-400, 0, 200, 200, 0, 400, 0, -400, 0], coordinateRow49], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex13 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow44, coordinateRow50, coordinateRow46],
       ![coordinateRow9, coordinateRow10, coordinateRow47, coordinateRow48, coordinateRow13, coordinateRow26, ![(mkRat (-759) 13), (mkRat (-759) 13), (mkRat 3641 13), (mkRat (-759) 13), (mkRat 3641 13), (mkRat 3641 13), (mkRat (-759) 13), (mkRat (-5159) 13), (mkRat (-759) 13)], ![(mkRat 3200 13), 0, (mkRat (-1600) 13), (mkRat (-1600) 13), 0, (mkRat (-3200) 13), 0, (mkRat 3200 13), 0], coordinateRow51], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex14 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow45, coordinateRow46],
       ![coordinateRow9, coordinateRow10, coordinateRow47, coordinateRow48, coordinateRow13, coordinateRow52, coordinateRow53, coordinateRow54, coordinateRow49], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex15 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow37, coordinateRow19, coordinateRow45, coordinateRow46],
       ![coordinateRow9, coordinateRow10, coordinateRow47, coordinateRow48, coordinateRow55, coordinateRow56, coordinateRow41, coordinateRow54, coordinateRow49], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex16 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow50, coordinateRow46, coordinateRow23],
       ![coordinateRow9, coordinateRow10, coordinateRow47, coordinateRow12, coordinateRow13, coordinateRow26, ![(mkRat 2648 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-2152) 13), (mkRat 2648 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13)], ![(mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat 1310 13), (mkRat 3310 13), (mkRat 3310 13), (mkRat (-690) 13), (mkRat (-4690) 13), (mkRat (-690) 13)], coordinateRow57], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex17 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow50, coordinateRow27, coordinateRow23],
       ![coordinateRow9, coordinateRow10, coordinateRow47, coordinateRow12, coordinateRow13, coordinateRow26, ![(mkRat 2096 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat 5296 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-4304) 13), (mkRat (-1104) 13)], coordinateRow58, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex18 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow46, coordinateRow23],
       ![coordinateRow9, coordinateRow10, coordinateRow47, coordinateRow12, coordinateRow13, coordinateRow52, coordinateRow53, coordinateRow59, coordinateRow57], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex19 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow37, coordinateRow19, coordinateRow46, coordinateRow23],
       ![coordinateRow9, coordinateRow10, coordinateRow47, coordinateRow12, coordinateRow55, coordinateRow56, coordinateRow41, coordinateRow59, coordinateRow57], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex20 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow60, coordinateRow37, coordinateRow19, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow61, coordinateRow12, coordinateRow62, coordinateRow63, coordinateRow40, coordinateRow22, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex21 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow60, coordinateRow37, coordinateRow19, coordinateRow8, coordinateRow23],
       ![coordinateRow9, coordinateRow10, coordinateRow61, coordinateRow12, coordinateRow62, coordinateRow63, coordinateRow41, coordinateRow24, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex22 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow60, coordinateRow37, coordinateRow7, coordinateRow8, coordinateRow30],
       ![coordinateRow9, coordinateRow10, coordinateRow61, coordinateRow12, coordinateRow62, coordinateRow64, coordinateRow43, coordinateRow16, coordinateRow33], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex23 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow60, coordinateRow37, coordinateRow19, coordinateRow46, coordinateRow23],
       ![coordinateRow9, coordinateRow10, coordinateRow61, coordinateRow12, coordinateRow65, coordinateRow63, coordinateRow41, coordinateRow59, coordinateRow57], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex24 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow60, coordinateRow37, coordinateRow19, coordinateRow45, coordinateRow46],
       ![coordinateRow9, coordinateRow10, coordinateRow61, coordinateRow48, coordinateRow65, coordinateRow63, coordinateRow41, coordinateRow54, coordinateRow49], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex25 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow66, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7],
       ![coordinateRow67, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow68, coordinateRow69, ![(mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 2648 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-2152) 13), (mkRat (-552) 13)], coordinateRow15, coordinateRow70], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex26 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow66, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow7],
       ![coordinateRow67, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow68, coordinateRow69, ![(mkRat (-1600) 13), (mkRat 1600 13), (mkRat 1600 13), (mkRat (-1600) 13), 0, 0, 0, 0, 0], coordinateRow21, coordinateRow71], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex27 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow66, coordinateRow4, coordinateRow37, coordinateRow19, coordinateRow7],
       ![coordinateRow67, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow68, coordinateRow38, ![(mkRat 2800 13), (mkRat (-2800) 13), (mkRat (-2800) 13), (mkRat 2800 13), 0, 0, 0, 0, 0], coordinateRow72, coordinateRow71], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex28 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow66, coordinateRow4, coordinateRow37, coordinateRow7, coordinateRow30],
       ![coordinateRow67, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow68, coordinateRow38, coordinateRow42, coordinateRow43, coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex29 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow66, coordinateRow4, coordinateRow6, coordinateRow7, coordinateRow30],
       ![coordinateRow67, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow68, coordinateRow31, coordinateRow15, coordinateRow36, coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex30 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow66, coordinateRow4, coordinateRow6, coordinateRow34, coordinateRow30],
       ![coordinateRow67, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow68, coordinateRow31, coordinateRow32, ![(mkRat 1035 13), (mkRat (-1965) 13), (mkRat 1035 13), (mkRat (-1965) 13), (mkRat (-4965) 13), (mkRat (-1965) 13), (mkRat 1035 13), (mkRat 4035 13), (mkRat 1035 13)], coordinateRow35], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex31 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow66, coordinateRow4, coordinateRow37, coordinateRow74, coordinateRow75],
       ![coordinateRow67, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow76, coordinateRow38, coordinateRow77, coordinateRow78, coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex32 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow66, coordinateRow4, coordinateRow37, coordinateRow19, coordinateRow75],
       ![coordinateRow67, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow76, coordinateRow38, ![(mkRat 4634 13), (mkRat (-3766) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat 4634 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-3766) 13), (mkRat (-966) 13)], coordinateRow80, coordinateRow81], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex33 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow66, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow75],
       ![coordinateRow67, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow76, ![(mkRat 3972 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13)], ![(mkRat (-2648) 13), (mkRat 2152 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat (-2648) 13), (mkRat (-1048) 13), (mkRat 552 13), (mkRat 2152 13), (mkRat 552 13)], coordinateRow51, coordinateRow81], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex34 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow66, coordinateRow82, coordinateRow5, coordinateRow6, coordinateRow7],
       ![coordinateRow67, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow83, coordinateRow84, ![(mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13)], coordinateRow15, coordinateRow70], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex35 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow66, coordinateRow82, coordinateRow5, coordinateRow19, coordinateRow7],
       ![coordinateRow67, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow83, coordinateRow84, coordinateRow85, coordinateRow21, coordinateRow71], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex36 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow66, coordinateRow82, coordinateRow5, coordinateRow19, coordinateRow75],
       ![coordinateRow67, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow83, coordinateRow86, coordinateRow85, coordinateRow51, coordinateRow81], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex37 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow60, coordinateRow66, coordinateRow37, coordinateRow74, coordinateRow75],
       ![coordinateRow67, coordinateRow10, coordinateRow61, coordinateRow12, coordinateRow62, coordinateRow76, ![0, (mkRat 2800 13), (mkRat (-2800) 13), 0, (mkRat (-2800) 13), 0, 0, (mkRat 2800 13), 0], coordinateRow78, coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex38 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow60, coordinateRow66, coordinateRow37, coordinateRow19, coordinateRow75],
       ![coordinateRow67, coordinateRow10, coordinateRow61, coordinateRow12, coordinateRow62, coordinateRow76, ![(mkRat 4634 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13)], coordinateRow80, coordinateRow81], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex39 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow60, coordinateRow66, coordinateRow82, coordinateRow19, coordinateRow7],
       ![coordinateRow67, coordinateRow10, coordinateRow61, coordinateRow12, coordinateRow62, coordinateRow83, coordinateRow84, ![(mkRat 1310 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13)], coordinateRow71], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex40 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow60, coordinateRow66, coordinateRow82, coordinateRow19, coordinateRow75],
       ![coordinateRow67, coordinateRow10, coordinateRow61, coordinateRow12, coordinateRow62, coordinateRow83, coordinateRow86, ![0, (mkRat 2000 13), (mkRat (-2000) 13), 0, (mkRat (-2000) 13), 0, 0, (mkRat 2000 13), 0], coordinateRow81], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex41 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow60, coordinateRow66, coordinateRow37, coordinateRow19, coordinateRow7],
       ![coordinateRow67, coordinateRow10, coordinateRow61, coordinateRow12, coordinateRow62, coordinateRow68, ![(mkRat 2800 13), 0, (mkRat (-2800) 13), 0, (mkRat (-2800) 13), 0, 0, (mkRat 2800 13), 0], coordinateRow72, coordinateRow71], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex42 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow60, coordinateRow66, coordinateRow37, coordinateRow7, coordinateRow30],
       ![coordinateRow67, coordinateRow10, coordinateRow61, coordinateRow12, coordinateRow62, coordinateRow68, coordinateRow64, coordinateRow43, coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex43 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow60, coordinateRow87, coordinateRow66, coordinateRow82, coordinateRow75],
       ![coordinateRow67, coordinateRow10, coordinateRow61, coordinateRow12, coordinateRow88, coordinateRow89, coordinateRow83, coordinateRow86, coordinateRow31], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex44 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow60, coordinateRow87, coordinateRow66, coordinateRow74, coordinateRow75],
       ![coordinateRow67, coordinateRow10, coordinateRow61, coordinateRow12, coordinateRow88, coordinateRow89, coordinateRow76, ![(mkRat 5296 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13)], coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex45 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow60, coordinateRow37, coordinateRow19, coordinateRow75, coordinateRow90],
       ![coordinateRow67, coordinateRow10, coordinateRow61, coordinateRow91, coordinateRow92, coordinateRow63, coordinateRow93, coordinateRow94, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex46 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow60, coordinateRow37, coordinateRow19, coordinateRow45, coordinateRow90],
       ![coordinateRow67, coordinateRow10, coordinateRow61, coordinateRow91, coordinateRow92, coordinateRow63, coordinateRow41, coordinateRow95, coordinateRow96], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex47 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow60, coordinateRow37, coordinateRow74, coordinateRow75, coordinateRow90],
       ![coordinateRow67, coordinateRow10, coordinateRow61, coordinateRow91, coordinateRow92, ![(mkRat 4634 13), (mkRat 1834 13), (mkRat (-3766) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13)], coordinateRow97, coordinateRow79, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex48 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow60, coordinateRow87, coordinateRow74, coordinateRow75, coordinateRow90],
       ![coordinateRow67, coordinateRow10, coordinateRow61, coordinateRow91, coordinateRow88, ![(mkRat (-3310) 13), (mkRat (-1310) 13), (mkRat 2690 13), (mkRat 690 13), (mkRat (-1310) 13), (mkRat 690 13), (mkRat 690 13), (mkRat (-1310) 13), (mkRat 690 13)], coordinateRow98, coordinateRow79, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex49 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow37, coordinateRow19, coordinateRow75, coordinateRow90],
       ![coordinateRow67, coordinateRow10, coordinateRow99, coordinateRow91, coordinateRow100, coordinateRow101, coordinateRow93, coordinateRow94, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex50 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow37, coordinateRow19, coordinateRow45, coordinateRow90],
       ![coordinateRow67, coordinateRow10, coordinateRow99, coordinateRow91, coordinateRow100, coordinateRow101, coordinateRow41, coordinateRow95, coordinateRow96], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex51 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow37, coordinateRow74, coordinateRow75, coordinateRow90],
       ![coordinateRow67, coordinateRow10, coordinateRow99, coordinateRow91, coordinateRow100, coordinateRow77, coordinateRow97, coordinateRow79, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex52 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow75, coordinateRow90],
       ![coordinateRow67, coordinateRow10, coordinateRow99, coordinateRow91, coordinateRow13, coordinateRow102, coordinateRow51, coordinateRow94, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex53 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow45, coordinateRow90],
       ![coordinateRow67, coordinateRow10, coordinateRow99, coordinateRow91, coordinateRow13, coordinateRow102, ![(mkRat (-5310) 13), (mkRat 690 13), (mkRat 690 13), (mkRat 2690 13), (mkRat (-3310) 13), (mkRat 2690 13), (mkRat 690 13), (mkRat (-1310) 13), (mkRat 690 13)], coordinateRow95, coordinateRow96], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex54 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow44, coordinateRow45, coordinateRow90],
       ![coordinateRow67, coordinateRow10, coordinateRow99, coordinateRow91, coordinateRow13, coordinateRow26, ![(mkRat 5841 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-2959) 13), (mkRat 3641 13), (mkRat (-2959) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-759) 13)], coordinateRow70, coordinateRow96], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex55 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow103, coordinateRow46, coordinateRow23],
       ![coordinateRow104, coordinateRow10, coordinateRow12, coordinateRow13, coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow108, coordinateRow109], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex56 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow103, coordinateRow46, coordinateRow110],
       ![coordinateRow104, coordinateRow10, coordinateRow12, coordinateRow13, coordinateRow105, coordinateRow106, coordinateRow111, coordinateRow112, coordinateRow113], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex57 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow75, coordinateRow103, coordinateRow110],
       ![coordinateRow104, coordinateRow10, coordinateRow12, coordinateRow13, coordinateRow105, coordinateRow51, coordinateRow114, coordinateRow111, coordinateRow115], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex58 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow103, coordinateRow50, coordinateRow46, coordinateRow23],
       ![coordinateRow104, coordinateRow10, coordinateRow12, coordinateRow13, coordinateRow26, coordinateRow107, coordinateRow116, ![(mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat 3310 13), (mkRat 1310 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-2690) 13), (mkRat (-690) 13)], coordinateRow109], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex59 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow103, coordinateRow50, coordinateRow27, coordinateRow23],
       ![coordinateRow104, coordinateRow10, coordinateRow12, coordinateRow13, coordinateRow26, coordinateRow107, ![(mkRat 2096 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat 2096 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13)], coordinateRow117, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex60 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow103, coordinateRow50, coordinateRow46, coordinateRow110],
       ![coordinateRow104, coordinateRow10, coordinateRow12, coordinateRow13, coordinateRow26, coordinateRow111, coordinateRow116, coordinateRow51, coordinateRow113], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex61 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow37, coordinateRow19, coordinateRow103, coordinateRow46, coordinateRow23],
       ![coordinateRow104, coordinateRow10, coordinateRow12, coordinateRow118, coordinateRow119, coordinateRow41, coordinateRow107, coordinateRow108, coordinateRow109], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex62 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow37, coordinateRow19, coordinateRow103, coordinateRow46, coordinateRow110],
       ![coordinateRow104, coordinateRow10, coordinateRow12, coordinateRow118, coordinateRow119, coordinateRow41, coordinateRow111, coordinateRow112, coordinateRow113], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex63 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow37, coordinateRow19, coordinateRow75, coordinateRow103, coordinateRow110],
       ![coordinateRow104, coordinateRow10, coordinateRow12, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow114, coordinateRow111, coordinateRow115], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex64 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow37, coordinateRow74, coordinateRow75, coordinateRow103, coordinateRow110],
       ![coordinateRow104, coordinateRow10, coordinateRow12, coordinateRow118, coordinateRow77, coordinateRow121, coordinateRow79, coordinateRow111, coordinateRow115], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex65 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow45, coordinateRow46, coordinateRow110],
       ![coordinateRow104, coordinateRow10, coordinateRow122, coordinateRow13, coordinateRow105, coordinateRow106, coordinateRow123, coordinateRow124, coordinateRow125], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex66 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow45, coordinateRow90, coordinateRow110],
       ![coordinateRow104, coordinateRow10, coordinateRow122, coordinateRow13, coordinateRow105, coordinateRow106, coordinateRow126, coordinateRow127, coordinateRow128], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex67 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow75, coordinateRow90, coordinateRow110],
       ![coordinateRow104, coordinateRow10, coordinateRow122, coordinateRow13, coordinateRow105, coordinateRow51, coordinateRow114, coordinateRow129, coordinateRow128], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow44, coordinateRow45, coordinateRow46, coordinateRow110],
       ![coordinateRow104, coordinateRow10, coordinateRow122, coordinateRow13, coordinateRow26, coordinateRow130, ![-400, 0, 200, 400, -200, 200, 0, -200, 0], coordinateRow124, coordinateRow125], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow44, coordinateRow45, coordinateRow90, coordinateRow110],
       ![coordinateRow104, coordinateRow10, coordinateRow122, coordinateRow13, coordinateRow26, coordinateRow130, coordinateRow70, coordinateRow127, coordinateRow128], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow44, coordinateRow50, coordinateRow46, coordinateRow110],
       ![coordinateRow104, coordinateRow10, coordinateRow122, coordinateRow13, coordinateRow26, ![(mkRat (-759) 13), (mkRat (-759) 13), (mkRat 3641 13), (mkRat 3641 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13)], ![(mkRat 3200 13), 0, (mkRat (-1600) 13), (mkRat (-3200) 13), (mkRat 1600 13), (mkRat (-1600) 13), 0, (mkRat 1600 13), 0], coordinateRow51, coordinateRow125], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow37, coordinateRow19, coordinateRow45, coordinateRow46, coordinateRow110],
       ![coordinateRow104, coordinateRow10, coordinateRow122, coordinateRow118, coordinateRow119, coordinateRow41, coordinateRow123, coordinateRow124, coordinateRow125], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow37, coordinateRow19, coordinateRow45, coordinateRow90, coordinateRow110],
       ![coordinateRow104, coordinateRow10, coordinateRow122, coordinateRow118, coordinateRow119, coordinateRow41, coordinateRow126, coordinateRow127, coordinateRow128], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex73 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow37, coordinateRow19, coordinateRow75, coordinateRow90, coordinateRow110],
       ![coordinateRow104, coordinateRow10, coordinateRow122, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow114, coordinateRow129, coordinateRow128], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow4, coordinateRow37, coordinateRow74, coordinateRow75, coordinateRow90, coordinateRow110],
       ![coordinateRow104, coordinateRow10, coordinateRow122, coordinateRow118, coordinateRow77, coordinateRow121, coordinateRow79, coordinateRow129, coordinateRow128], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow45, coordinateRow46, coordinateRow110],
       ![coordinateRow131, coordinateRow10, coordinateRow132, coordinateRow13, coordinateRow133, coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow137], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow45, coordinateRow90, coordinateRow110],
       ![coordinateRow131, coordinateRow10, coordinateRow132, coordinateRow13, coordinateRow133, coordinateRow134, coordinateRow138, coordinateRow139, coordinateRow140], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex77 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow75, coordinateRow90, coordinateRow110],
       ![coordinateRow131, coordinateRow10, coordinateRow132, coordinateRow13, coordinateRow133, coordinateRow51, coordinateRow141, coordinateRow142, coordinateRow140], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex78 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow44, coordinateRow45, coordinateRow46, coordinateRow110],
       ![coordinateRow131, coordinateRow10, coordinateRow132, coordinateRow13, coordinateRow26, coordinateRow143, ![(mkRat (-731) 2), (mkRat 69 2), (mkRat 69 2), (mkRat 469 2), (mkRat (-331) 2), (mkRat 469 2), (mkRat 69 2), (mkRat (-531) 2), (mkRat 269 2)], coordinateRow136, coordinateRow137], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex79 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow44, coordinateRow45, coordinateRow90, coordinateRow110],
       ![coordinateRow131, coordinateRow10, coordinateRow132, coordinateRow13, coordinateRow26, coordinateRow143, coordinateRow70, coordinateRow139, coordinateRow140], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex80 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow44, coordinateRow50, coordinateRow46, coordinateRow110],
       ![coordinateRow131, coordinateRow10, coordinateRow132, coordinateRow13, coordinateRow26, ![0, 0, 0, 0, 0, 0, 0, (mkRat (-2200) 13), (mkRat 2200 13)], ![(mkRat 2924 13), (mkRat (-276) 13), (mkRat (-276) 13), (mkRat (-1876) 13), (mkRat 1324 13), (mkRat (-1876) 13), (mkRat (-276) 13), (mkRat 2124 13), (mkRat (-1076) 13)], coordinateRow51, coordinateRow137], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex81 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow37, coordinateRow19, coordinateRow45, coordinateRow46, coordinateRow110],
       ![coordinateRow131, coordinateRow10, coordinateRow132, coordinateRow144, coordinateRow145, coordinateRow41, coordinateRow135, coordinateRow136, coordinateRow137], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex82 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow37, coordinateRow19, coordinateRow45, coordinateRow90, coordinateRow110],
       ![coordinateRow131, coordinateRow10, coordinateRow132, coordinateRow144, coordinateRow145, coordinateRow41, coordinateRow138, coordinateRow139, coordinateRow140], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 9-atom cover, part 53. -/
noncomputable def quadratureSimplex83 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow37, coordinateRow19, coordinateRow75, coordinateRow90, coordinateRow110],
       ![coordinateRow131, coordinateRow10, coordinateRow132, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow141, coordinateRow142, coordinateRow140], 0, []⟩

end LeanGoldbach.CubeRootNinePolytopePart53
