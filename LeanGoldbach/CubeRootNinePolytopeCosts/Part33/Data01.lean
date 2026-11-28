/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootNinePolytopePart33

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 0). -/
noncomputable def coordinateRow0 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 11 80), (mkRat 69 400), (mkRat 69 320), (mkRat 69 320)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 1). -/
noncomputable def coordinateRow1 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 41 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 69 400), (mkRat 69 320), (mkRat 69 320)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 2). -/
noncomputable def coordinateRow2 : Fin 9 → ℚ := ![(mkRat 9 220), (mkRat 9 220), (mkRat 103 2200), (mkRat 103 2200), (mkRat 193 2200), (mkRat 283 2200), (mkRat 193 1100), (mkRat 119 550), (mkRat 119 550)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 3). -/
noncomputable def coordinateRow3 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 97 1200), (mkRat 19 150), (mkRat 69 400), (mkRat 131 600), (mkRat 131 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 4). -/
noncomputable def coordinateRow4 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 93 700), (mkRat 47 280), (mkRat 297 1400), (mkRat 31 140)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 5). -/
noncomputable def coordinateRow5 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 151 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 69 320), (mkRat 69 320)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 6). -/
noncomputable def coordinateRow6 : Fin 9 → ℚ := ![(mkRat 111 2800), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 93 700), (mkRat 69 400), (mkRat 607 2800), (mkRat 607 2800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 7). -/
noncomputable def coordinateRow7 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 93 700), (mkRat 47 280), (mkRat 607 2800), (mkRat 607 2800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 8). -/
noncomputable def coordinateRow8 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 207 1600), (mkRat 69 400), (mkRat 703 3200), (mkRat 703 3200)]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow9 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow10 : Fin 9 → ℚ := ![0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow11 : Fin 9 → ℚ := ![0, (mkRat (-2200) 13), (mkRat 2200 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow12 : Fin 9 → ℚ := ![(mkRat 786 13), (mkRat 1986 13), (mkRat 786 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat 786 13), (mkRat (-414) 13), (mkRat (-414) 13)]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow13 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-1400) 13), (mkRat 1400 13)]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow14 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 15 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow15 : Fin 9 → ℚ := ![(mkRat (-2800) 13), (mkRat 2800 13), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 16). -/
noncomputable def coordinateRow16 : Fin 9 → ℚ := ![(mkRat 59 1500), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 1500), (mkRat 131 1000), (mkRat 131 750), (mkRat 131 600), (mkRat 131 600)]
/-- Rational coefficient vector 17 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow17 : Fin 9 → ℚ := ![(mkRat (-1834) 13), (mkRat 966 13), (mkRat 3766 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13), (mkRat (-4634) 13), (mkRat 3766 13), (mkRat (-1834) 13)]
/-- Rational coefficient vector 18 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow18 : Fin 9 → ℚ := ![(mkRat (-1035) 13), (mkRat 1965 13), (mkRat (-4035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat 4965 13), (mkRat (-4035) 13), (mkRat 1965 13)]
/-- Rational coefficient vector 19 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow19 : Fin 9 → ℚ := ![0, (mkRat (-3200) 13), 0, 0, 0, 0, (mkRat (-3200) 13), (mkRat 3200 13), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 20). -/
noncomputable def coordinateRow20 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 11 120), (mkRat 19 150), (mkRat 317 1800), (mkRat 131 600), (mkRat 131 600)]
/-- Rational coefficient vector 21 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow21 : Fin 9 → ℚ := ![0, (mkRat 1600 13), (mkRat 1600 13), 0, (mkRat 1600 13), 0, (mkRat (-1600) 13), (mkRat 1600 13), (mkRat (-1600) 13)]
/-- Rational coefficient vector 22 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow22 : Fin 9 → ℚ := ![(mkRat 1179 13), (mkRat (-621) 13), (mkRat (-2421) 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat 2979 13), (mkRat (-2421) 13), (mkRat 1179 13)]
/-- Rational coefficient vector 23 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow23 : Fin 9 → ℚ := ![(mkRat (-3000) 13), (mkRat 3000 13), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 24). -/
noncomputable def coordinateRow24 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 207 1600), (mkRat 69 400), (mkRat 69 320), (mkRat 179 800)]
/-- Rational coefficient vector 25 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow25 : Fin 9 → ℚ := ![0, (mkRat 1400 13), (mkRat 1400 13), 0, (mkRat 1400 13), 0, (mkRat (-1400) 13), 0, 0]
/-- Rational coefficient vector 26 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow26 : Fin 9 → ℚ := ![0, (mkRat (-1600) 13), (mkRat (-1600) 13), 0, (mkRat (-1600) 13), 0, (mkRat 1600 13), (mkRat (-1600) 13), (mkRat 1600 13)]
/-- Rational coefficient vector 27 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow27 : Fin 9 → ℚ := ![(mkRat 1179 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat (-621) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 28). -/
noncomputable def coordinateRow28 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 9 100), (mkRat 13 100), (mkRat 7 40), (mkRat 43 200), (mkRat 43 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 29). -/
noncomputable def coordinateRow29 : Fin 9 → ℚ := ![(mkRat 111 2800), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 359 2800), (mkRat 31 175), (mkRat 607 2800), (mkRat 607 2800)]
/-- Rational coefficient vector 30 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow30 : Fin 9 → ℚ := ![(mkRat 786 13), (mkRat 786 13), (mkRat 786 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat 786 13), (mkRat (-414) 13)]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow31 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 32 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow32 : Fin 9 → ℚ := ![(mkRat (-2800) 13), 0, 0, 0, 0, 0, (mkRat (-2800) 13), (mkRat 2800 13), 0]
/-- Rational coefficient vector 33 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow33 : Fin 9 → ℚ := ![69, 269, 269, 69, 69, 69, 69, -131, -131]
/-- Rational coefficient vector 34 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow34 : Fin 9 → ℚ := ![(mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-3766) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat 1834 13)]
/-- Rational coefficient vector 35 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow35 : Fin 9 → ℚ := ![0, (mkRat 2800 13), 0, 0, 0, 0, (mkRat 2800 13), (mkRat (-2800) 13), 0]
/-- Rational coefficient vector 36 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow36 : Fin 9 → ℚ := ![(mkRat 1179 13), (mkRat (-2421) 13), (mkRat (-2421) 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat 1179 13)]
/-- Rational coefficient vector 37 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow37 : Fin 9 → ℚ := ![(mkRat (-3000) 13), 0, 0, 0, 0, 0, (mkRat (-3000) 13), (mkRat 3000 13), 0]
/-- Rational coefficient vector 38 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow38 : Fin 9 → ℚ := ![(mkRat 1179 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat (-621) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 39). -/
noncomputable def coordinateRow39 : Fin 9 → ℚ := ![(mkRat 159 3800), (mkRat 43 950), (mkRat 43 950), (mkRat 43 950), (mkRat 331 3800), (mkRat 503 3800), (mkRat 649 3800), (mkRat 821 3800), (mkRat 821 3800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 40). -/
noncomputable def coordinateRow40 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 317 3600), (mkRat 469 3600), (mkRat 69 400), (mkRat 773 3600), (mkRat 773 3600)]
/-- Rational coefficient vector 41 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow41 : Fin 9 → ℚ := ![(mkRat 372 13), (mkRat 372 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 372 13), (mkRat 372 13), (mkRat 372 13)]
/-- Rational coefficient vector 42 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow42 : Fin 9 → ℚ := ![-69, 131, -269, -69, -69, -69, 331, -269, 131]
/-- Rational coefficient vector 43 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow43 : Fin 9 → ℚ := ![(mkRat 1242 13), (mkRat 1242 13), (mkRat 4842 13), (mkRat 1242 13), (mkRat 1242 13), (mkRat 1242 13), (mkRat (-2358) 13), (mkRat 1242 13), (mkRat (-2358) 13)]
/-- Rational coefficient vector 44 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow44 : Fin 9 → ℚ := ![(mkRat (-1104) 13), (mkRat 496 13), -208, (mkRat (-1104) 13), (mkRat 496 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat 496 13), (mkRat 496 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 45). -/
noncomputable def coordinateRow45 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 9 100), (mkRat 13 100), (mkRat 17 100), (mkRat 43 200), (mkRat 43 200)]
/-- Rational coefficient vector 46 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow46 : Fin 9 → ℚ := ![(mkRat (-3600) 13), (mkRat 3600 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 47 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow47 : Fin 9 → ℚ := ![469, -131, 269, 69, 69, 69, 69, -131, -131]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 48). -/
noncomputable def coordinateRow48 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 179 4000), (mkRat 179 4000), (mkRat 179 2000), (mkRat 131 1000), (mkRat 69 400), (mkRat 869 4000), (mkRat 869 4000)]
/-- Rational coefficient vector 49 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow49 : Fin 9 → ℚ := ![(mkRat 1441 13), (mkRat 1441 13), (mkRat 3641 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat (-759) 13)]
/-- Rational coefficient vector 50 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow50 : Fin 9 → ℚ := ![(mkRat 1400 13), (mkRat 1400 13), (mkRat 2800 13), 0, 0, 0, (mkRat (-1400) 13), (mkRat 1400 13), (mkRat (-1400) 13)]
/-- Rational coefficient vector 51 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow51 : Fin 9 → ℚ := ![(mkRat 496 13), (mkRat 496 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat 496 13), (mkRat 496 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 52). -/
noncomputable def coordinateRow52 : Fin 9 → ℚ := ![(mkRat 173 4200), (mkRat 173 4200), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 109 840), (mkRat 731 4200), (mkRat 131 600), (mkRat 131 600)]
/-- Rational coefficient vector 53 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow53 : Fin 9 → ℚ := ![(mkRat (-4200) 13), (mkRat (-4200) 13), (mkRat (-8400) 13), 0, 0, 0, (mkRat 4200 13), (mkRat (-4200) 13), (mkRat 4200 13)]
/-- Rational coefficient vector 54 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow54 : Fin 9 → ℚ := ![(mkRat 2096 13), (mkRat 2096 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13)]
/-- Rational coefficient vector 55 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow55 : Fin 9 → ℚ := ![(mkRat (-2751) 13), (mkRat (-6951) 13), (mkRat (-2751) 13), (mkRat 1449 13), (mkRat 1449 13), (mkRat 1449 13), (mkRat (-2751) 13), (mkRat 1449 13), (mkRat 1449 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 56). -/
noncomputable def coordinateRow56 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 151 3200), (mkRat 151 3200), (mkRat 69 800), (mkRat 207 1600), (mkRat 69 400), (mkRat 69 320), (mkRat 69 320)]
/-- Rational coefficient vector 57 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow57 : Fin 9 → ℚ := ![(mkRat (-1518) 13), (mkRat (-1518) 13), (mkRat (-1518) 13), (mkRat (-1518) 13), (mkRat 682 13), (mkRat (-1518) 13), (mkRat 682 13), (mkRat 682 13), (mkRat 682 13)]
/-- Rational coefficient vector 58 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow58 : Fin 9 → ℚ := ![(mkRat 2208 13), (mkRat (-992) 13), 416, (mkRat 2208 13), (mkRat (-992) 13), (mkRat 2208 13), (mkRat (-992) 13), (mkRat (-992) 13), (mkRat (-992) 13)]
/-- Rational coefficient vector 59 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow59 : Fin 9 → ℚ := ![331, -69, -69, -69, 131, -69, 131, -69, -69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 60). -/
noncomputable def coordinateRow60 : Fin 9 → ℚ := ![(mkRat 29 680), (mkRat 29 680), (mkRat 29 680), (mkRat 79 1700), (mkRat 303 3400), (mkRat 56 425), (mkRat 29 170), (mkRat 369 1700), (mkRat 369 1700)]
/-- Rational coefficient vector 61 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow61 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 62 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow62 : Fin 9 → ℚ := ![(mkRat (-2227) 13), (mkRat (-2227) 13), (mkRat (-5627) 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat (-2227) 13), (mkRat 1173 13), (mkRat 1173 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 63). -/
noncomputable def coordinateRow63 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 11 240), (mkRat 317 3600), (mkRat 469 3600), (mkRat 69 400), (mkRat 131 600), (mkRat 131 600)]
/-- Rational coefficient vector 64 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow64 : Fin 9 → ℚ := ![0, (mkRat (-4200) 13), (mkRat 4200 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 65 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow65 : Fin 9 → ℚ := ![(mkRat (-2358) 13), (mkRat (-2358) 13), (mkRat (-5958) 13), (mkRat 1242 13), (mkRat 1242 13), (mkRat 1242 13), (mkRat (-2358) 13), (mkRat 1242 13), (mkRat 1242 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 66). -/
noncomputable def coordinateRow66 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 93 700), (mkRat 31 175), (mkRat 297 1400), (mkRat 297 1400)]
/-- Rational coefficient vector 67 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow67 : Fin 9 → ℚ := ![(mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 68 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow68 : Fin 9 → ℚ := ![(mkRat 1400 13), 0, 0, 0, 0, 0, (mkRat 1400 13), (mkRat (-1400) 13), 0]
/-- Rational coefficient vector 69 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow69 : Fin 9 → ℚ := ![269, -131, 269, 69, 69, 69, -131, 69, -131]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 70). -/
noncomputable def coordinateRow70 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 207 1600), (mkRat 289 1600), (mkRat 69 320), (mkRat 69 320)]
/-- Rational coefficient vector 71 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow71 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 72). -/
noncomputable def coordinateRow72 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 225), (mkRat 241 1800), (mkRat 317 1800), (mkRat 131 600), (mkRat 131 600)]
/-- Rational coefficient vector 73 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow73 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 74 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow74 : Fin 9 → ℚ := ![0, (mkRat (-1800) 13), (mkRat (-1800) 13), 0, (mkRat (-1800) 13), 0, (mkRat 1800 13), 0, 0]
/-- Rational coefficient vector 75 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow75 : Fin 9 → ℚ := ![-131, -131, -331, 69, 69, 69, -131, 69, 69]
/-- Rational coefficient vector 76 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow76 : Fin 9 → ℚ := ![-131, -331, -131, 69, 69, 69, -131, 69, 69]
/-- Rational coefficient vector 77 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow77 : Fin 9 → ℚ := ![-1, -1, -2, 0, 0, 0, 1, -1, 1]
/-- Rational coefficient vector 78 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow78 : Fin 9 → ℚ := ![0, 1, 0, 0, 0, 0, 1, -1, 0]
/-- Rational coefficient vector 79 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow79 : Fin 9 → ℚ := ![1, 0, 0, 0, 0, 0, 1, -1, 0]
/-- Rational coefficient vector 80 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow80 : Fin 9 → ℚ := ![69, 69, 269, 69, 69, 69, -131, 69, -131]
/-- Rational coefficient vector 81 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow81 : Fin 9 → ℚ := ![69, -31, 169, 69, -31, 69, -31, -31, -31]
/-- Rational coefficient vector 82 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow82 : Fin 9 → ℚ := ![131, -269, -269, -69, -69, -69, 131, -69, 131]
/-- Rational coefficient vector 83 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow83 : Fin 9 → ℚ := ![0, -1, -1, 0, -1, 0, 1, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 84). -/
noncomputable def coordinateRow84 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 31 300), (mkRat 31 200), (mkRat 19 100), (mkRat 29 120)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 85). -/
noncomputable def coordinateRow85 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 207 1400), (mkRat 69 350), (mkRat 73 280)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 86). -/
noncomputable def coordinateRow86 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 89 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 207 1400), (mkRat 69 350), (mkRat 69 280)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 87). -/
noncomputable def coordinateRow87 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 31 300), (mkRat 83 600), (mkRat 31 150), (mkRat 29 120)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 88). -/
noncomputable def coordinateRow88 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 79 700), (mkRat 207 1400), (mkRat 69 350), (mkRat 69 280)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 89). -/
noncomputable def coordinateRow89 : Fin 9 → ℚ := ![(mkRat 13 300), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 31 300), (mkRat 11 75), (mkRat 119 600), (mkRat 1 4)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 90). -/
noncomputable def coordinateRow90 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 79 1400), (mkRat 79 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 207 1400), (mkRat 69 350), (mkRat 69 280)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 91). -/
noncomputable def coordinateRow91 : Fin 9 → ℚ := ![(mkRat 19 400), (mkRat 19 400), (mkRat 43 800), (mkRat 43 800), (mkRat 81 800), (mkRat 81 800), (mkRat 119 800), (mkRat 157 800), (mkRat 1 4)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 92). -/
noncomputable def coordinateRow92 : Fin 9 → ℚ := ![(mkRat 159 3400), (mkRat 159 3400), (mkRat 179 3400), (mkRat 179 3400), (mkRat 169 1700), (mkRat 169 1700), (mkRat 517 3400), (mkRat 169 850), (mkRat 171 680)]
/-- Rational coefficient vector 93 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow93 : Fin 9 → ℚ := ![(mkRat 393 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10)]
/-- Rational coefficient vector 94 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow94 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20)]
/-- Rational coefficient vector 95 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow95 : Fin 9 → ℚ := ![0, 0, -70, 70, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 96 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow96 : Fin 9 → ℚ := ![(mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat (-207) 10)]
/-- Rational coefficient vector 97 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow97 : Fin 9 → ℚ := ![0, 0, 0, 0, -70, 70, 0, 0, 0]
/-- Rational coefficient vector 98 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow98 : Fin 9 → ℚ := ![-120, 120, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 99 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow99 : Fin 9 → ℚ := ![(mkRat (-1173) 20), (mkRat (-1173) 20), (mkRat (-1173) 20), (mkRat (-1173) 20), (mkRat (-1173) 20), (mkRat (-1173) 20), (mkRat 2227 20), (mkRat 2227 20), (mkRat (-1173) 20)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 100). -/
noncomputable def coordinateRow100 : Fin 9 → ℚ := ![(mkRat 29 600), (mkRat 29 600), (mkRat 11 200), (mkRat 11 200), (mkRat 29 300), (mkRat 29 300), (mkRat 91 600), (mkRat 1 5), (mkRat 149 600)]
/-- Rational coefficient vector 101 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow101 : Fin 9 → ℚ := ![(mkRat 483 10), (mkRat (-917) 10), (mkRat 1883 10), (mkRat 483 10), (mkRat 483 10), (mkRat 483 10), (mkRat (-917) 10), (mkRat (-917) 10), (mkRat 483 10)]
/-- Rational coefficient vector 102 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow102 : Fin 9 → ℚ := ![0, -340, 0, 0, 170, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 103). -/
noncomputable def coordinateRow103 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 11 200), (mkRat 11 200), (mkRat 11 200), (mkRat 1 10), (mkRat 1 10), (mkRat 29 200), (mkRat 1 5), (mkRat 49 200)]
/-- Rational coefficient vector 104 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow104 : Fin 9 → ℚ := ![-120, -120, 0, 0, 120, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 105). -/
noncomputable def coordinateRow105 : Fin 9 → ℚ := ![(mkRat 97 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 107 1100), (mkRat 107 1100), (mkRat 331 2200), (mkRat 56 275), (mkRat 109 440)]
/-- Rational coefficient vector 106 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow106 : Fin 9 → ℚ := ![(mkRat 69 2), (mkRat 269 2), (mkRat 269 2), (mkRat 69 2), (mkRat (-131) 2), (mkRat 69 2), (mkRat (-131) 2), (mkRat (-131) 2), (mkRat 69 2)]
/-- Rational coefficient vector 107 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow107 : Fin 9 → ℚ := ![0, -150, 150, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 108). -/
noncomputable def coordinateRow108 : Fin 9 → ℚ := ![(mkRat 111 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 1300), (mkRat 131 1300), (mkRat 393 2600), (mkRat 131 650), (mkRat 131 520)]
/-- Rational coefficient vector 109 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow109 : Fin 9 → ℚ := ![(mkRat (-393) 5), (mkRat 207 5), (mkRat 807 5), (mkRat 207 5), (mkRat 207 5), (mkRat 207 5), (mkRat (-393) 5), (mkRat (-393) 5), (mkRat 207 5)]
/-- Rational coefficient vector 110 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow110 : Fin 9 → ℚ := ![0, 150, 150, 0, -150, 0, 0, 0, 0]
/-- Rational coefficient vector 111 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow111 : Fin 9 → ℚ := ![0, 220, 0, 0, -110, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 112). -/
noncomputable def coordinateRow112 : Fin 9 → ℚ := ![(mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 19 200), (mkRat 43 400), (mkRat 31 200), (mkRat 81 400), (mkRat 1 4)]
/-- Rational coefficient vector 113 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow113 : Fin 9 → ℚ := ![(mkRat (-917) 20), (mkRat 483 20), (mkRat 1883 20), (mkRat 483 20), (mkRat (-917) 20), (mkRat 1883 20), (mkRat (-917) 20), (mkRat (-917) 20), (mkRat 483 20)]
/-- Rational coefficient vector 114 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow114 : Fin 9 → ℚ := ![(mkRat 262 5), (mkRat (-138) 5), (mkRat (-538) 5), (mkRat (-138) 5), (mkRat (-138) 5), (mkRat (-138) 5), (mkRat 262 5), (mkRat 262 5), (mkRat (-138) 5)]
/-- Rational coefficient vector 115 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow115 : Fin 9 → ℚ := ![-130, 130, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 116 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow116 : Fin 9 → ℚ := ![-130, -130, 0, 0, 130, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 117). -/
noncomputable def coordinateRow117 : Fin 9 → ℚ := ![(mkRat 19 400), (mkRat 19 400), (mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 31 300), (mkRat 11 75), (mkRat 119 600), (mkRat 1 4)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 118). -/
noncomputable def coordinateRow118 : Fin 9 → ℚ := ![(mkRat 121 2600), (mkRat 121 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 1300), (mkRat 131 1300), (mkRat 393 2600), (mkRat 131 650), (mkRat 131 520)]
/-- Rational coefficient vector 119 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow119 : Fin 9 → ℚ := ![(mkRat 393 10), (mkRat 393 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat (-207) 10)]
/-- Rational coefficient vector 120 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow120 : Fin 9 → ℚ := ![0, 0, 340, 0, -170, 0, 0, 0, 0]
/-- Rational coefficient vector 121 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow121 : Fin 9 → ℚ := ![(mkRat (-393) 5), (mkRat (-393) 5), (mkRat 207 5), (mkRat 207 5), (mkRat 807 5), (mkRat 207 5), (mkRat (-393) 5), (mkRat (-393) 5), (mkRat 207 5)]
/-- Rational coefficient vector 122 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow122 : Fin 9 → ℚ := ![(mkRat (-897) 20), (mkRat 4303 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat (-3497) 20), (mkRat (-897) 20), (mkRat 1703 20), (mkRat 1703 20), (mkRat (-897) 20)]
/-- Rational coefficient vector 123 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow123 : Fin 9 → ℚ := ![0, -260, -260, 0, 260, 0, 0, 0, 0]
/-- Rational coefficient vector 124 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow124 : Fin 9 → ℚ := ![(mkRat (-917) 20), (mkRat (-917) 20), (mkRat 483 20), (mkRat 483 20), (mkRat 483 20), (mkRat 1883 20), (mkRat (-917) 20), (mkRat (-917) 20), (mkRat 483 20)]
/-- Rational coefficient vector 125 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow125 : Fin 9 → ℚ := ![(mkRat 262 5), (mkRat 262 5), (mkRat (-138) 5), (mkRat (-138) 5), (mkRat (-538) 5), (mkRat (-138) 5), (mkRat 262 5), (mkRat 262 5), (mkRat (-138) 5)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 126). -/
noncomputable def coordinateRow126 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 207 1400), (mkRat 37 175), (mkRat 69 280)]
/-- Rational coefficient vector 127 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow127 : Fin 9 → ℚ := ![0, 0, 60, 0, 0, 60, -60, 0, 0]
/-- Rational coefficient vector 128 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow128 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat (-483) 20), (mkRat (-1883) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-1883) 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20)]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow129 : Fin 9 → ℚ := ![0, 0, 0, 0, -80, 80, 0, 0, 0]
/-- Rational coefficient vector 130 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow130 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-1883) 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 131). -/
noncomputable def coordinateRow131 : Fin 9 → ℚ := ![(mkRat 29 600), (mkRat 29 600), (mkRat 29 600), (mkRat 11 200), (mkRat 31 300), (mkRat 31 300), (mkRat 29 200), (mkRat 1 5), (mkRat 149 600)]
/-- Rational coefficient vector 132 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow132 : Fin 9 → ℚ := ![0, 0, 70, 70, -70, 0, 0, 0, 0]
/-- Rational coefficient vector 133 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow133 : Fin 9 → ℚ := ![(mkRat 207 5), (mkRat (-993) 5), (mkRat 1407 5), (mkRat 207 5), (mkRat 207 5), (mkRat 207 5), (mkRat (-393) 5), (mkRat (-393) 5), (mkRat 207 5)]
/-- Rational coefficient vector 134 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow134 : Fin 9 → ℚ := ![(mkRat (-897) 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat 1703 20), (mkRat 1703 20), (mkRat (-897) 20)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 135). -/
noncomputable def coordinateRow135 : Fin 9 → ℚ := ![(mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 43 800), (mkRat 81 800), (mkRat 81 800), (mkRat 119 800), (mkRat 81 400), (mkRat 1 4)]
/-- Rational coefficient vector 136 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow136 : Fin 9 → ℚ := ![(mkRat (-276) 5), (mkRat 1324 5), (mkRat (-1876) 5), (mkRat (-276) 5), (mkRat (-276) 5), (mkRat (-276) 5), (mkRat 524 5), (mkRat 524 5), (mkRat (-276) 5)]
/-- Rational coefficient vector 137 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow137 : Fin 9 → ℚ := ![0, -260, 260, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 138 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow138 : Fin 9 → ℚ := ![0, 0, -320, 0, 160, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 139). -/
noncomputable def coordinateRow139 : Fin 9 → ℚ := ![(mkRat 131 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 121 1300), (mkRat 131 1300), (mkRat 393 2600), (mkRat 131 650), (mkRat 131 520)]
/-- Rational coefficient vector 140 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow140 : Fin 9 → ℚ := ![(mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20)]
/-- Rational coefficient vector 141 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow141 : Fin 9 → ℚ := ![-70, -70, 0, 0, 0, 70, 0, 0, 0]
/-- Rational coefficient vector 142 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow142 : Fin 9 → ℚ := ![-100, 100, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 143 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow143 : Fin 9 → ℚ := ![(mkRat 1883 10), (mkRat 483 10), (mkRat 1883 10), (mkRat 483 10), (mkRat (-917) 10), (mkRat 483 10), (mkRat (-917) 10), (mkRat (-917) 10), (mkRat 483 10)]
/-- Rational coefficient vector 144 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow144 : Fin 9 → ℚ := ![(mkRat (-807) 4), (mkRat (-807) 4), (mkRat (-207) 4), (mkRat (-207) 4), (mkRat 393 4), (mkRat (-207) 4), (mkRat 393 4), (mkRat 393 4), (mkRat (-207) 4)]
/-- Rational coefficient vector 145 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow145 : Fin 9 → ℚ := ![130, 130, 0, 0, -130, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 146). -/
noncomputable def coordinateRow146 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 19 200), (mkRat 31 300), (mkRat 11 75), (mkRat 119 600), (mkRat 1 4)]
/-- Rational coefficient vector 147 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow147 : Fin 9 → ℚ := ![0, -140, 140, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 148 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow148 : Fin 9 → ℚ := ![(mkRat (-2959) 20), (mkRat (-759) 20), (mkRat (-2959) 20), (mkRat (-759) 20), (mkRat 1441 20), (mkRat (-759) 20), (mkRat 1441 20), (mkRat 1441 20), (mkRat (-759) 20)]
/-- Rational coefficient vector 149 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow149 : Fin 9 → ℚ := ![-110, 110, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 150 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow150 : Fin 9 → ℚ := ![-80, -80, 0, 0, 0, 80, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 151). -/
noncomputable def coordinateRow151 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 227 1400), (mkRat 69 350), (mkRat 69 280)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 152). -/
noncomputable def coordinateRow152 : Fin 9 → ℚ := ![(mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 81 800), (mkRat 81 800), (mkRat 31 200), (mkRat 81 400), (mkRat 1 4)]
/-- Rational coefficient vector 153 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow153 : Fin 9 → ℚ := ![(mkRat 393 10), (mkRat 393 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10)]
/-- Rational coefficient vector 154 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow154 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-483) 20)]
/-- Rational coefficient vector 155 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow155 : Fin 9 → ℚ := ![0, 0, -70, 0, 0, -70, 70, 0, 0]
/-- Rational coefficient vector 156 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow156 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-483) 20)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 157). -/
noncomputable def coordinateRow157 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 19 200), (mkRat 19 200), (mkRat 31 200), (mkRat 119 600), (mkRat 1 4)]
/-- Rational coefficient vector 158 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow158 : Fin 9 → ℚ := ![120, 120, 0, 0, 0, -120, 0, 0, 0]
/-- Rational coefficient vector 159 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow159 : Fin 9 → ℚ := ![0, 0, 0, 0, -130, 130, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 160). -/
noncomputable def coordinateRow160 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 37 350), (mkRat 37 350), (mkRat 207 1400), (mkRat 69 350), (mkRat 69 280)]
/-- Rational coefficient vector 161 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow161 : Fin 9 → ℚ := ![(mkRat 393 10), (mkRat 393 10), (mkRat 393 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10)]
/-- Rational coefficient vector 162 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow162 : Fin 9 → ℚ := ![0, 0, -140, -140, 140, 0, 0, 0, 0]
/-- Rational coefficient vector 163 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow163 : Fin 9 → ℚ := ![0, 0, -160, 160, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 164). -/
noncomputable def coordinateRow164 : Fin 9 → ℚ := ![(mkRat 117 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 107 1100), (mkRat 107 1100), (mkRat 331 2200), (mkRat 107 550), (mkRat 109 440)]
/-- Rational coefficient vector 165 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow165 : Fin 9 → ℚ := ![(mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat 393 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10)]
/-- Rational coefficient vector 166 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow166 : Fin 9 → ℚ := ![131, -69, -269, -69, -69, -69, 131, 131, -69]
/-- Rational coefficient vector 167 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow167 : Fin 9 → ℚ := ![-69, 331, -69, -69, -269, -69, 131, 131, -69]
/-- Rational coefficient vector 168 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow168 : Fin 9 → ℚ := ![-69, 131, -269, -69, -69, -69, 131, 131, -69]
/-- Rational coefficient vector 169 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow169 : Fin 9 → ℚ := ![131, -69, -269, -69, 131, -269, 131, 131, -69]
/-- Rational coefficient vector 170 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow170 : Fin 9 → ℚ := ![0, 0, -1, 0, 0, -1, 1, 0, 0]
/-- Rational coefficient vector 171 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow171 : Fin 9 → ℚ := ![-69, -269, -269, -69, 131, -69, 131, 131, -69]
/-- Rational coefficient vector 172 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow172 : Fin 9 → ℚ := ![-269, -69, -269, -69, 131, -69, 131, 131, -69]
/-- Rational coefficient vector 173 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow173 : Fin 9 → ℚ := ![269, 269, 69, 69, -131, 69, -131, -131, 69]
/-- Rational coefficient vector 174 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow174 : Fin 9 → ℚ := ![0, 0, -1, -1, 1, 0, 0, 0, 0]
/-- Rational coefficient vector 175 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow175 : Fin 9 → ℚ := ![0, 0, -2, 0, 1, 0, 0, 0, 0]
/-- Rational coefficient vector 176 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow176 : Fin 9 → ℚ := ![-69, 331, -469, -69, -69, -69, 131, 131, -69]
/-- Rational coefficient vector 177 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow177 : Fin 9 → ℚ := ![131, 131, -269, -269, 131, -269, 131, 131, -69]
/-- Rational coefficient vector 178 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow178 : Fin 9 → ℚ := ![131, 131, -69, -69, -69, -269, 131, 131, -69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 179). -/
noncomputable def coordinateRow179 : Fin 9 → ℚ := ![(mkRat 11 200), (mkRat 11 200), (mkRat 11 200), (mkRat 11 200), (mkRat 9 100), (mkRat 9 100), (mkRat 1 5), (mkRat 1 5), (mkRat 1 5)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 180). -/
noncomputable def coordinateRow180 : Fin 9 → ℚ := ![(mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 81 800), (mkRat 81 800), (mkRat 81 400), (mkRat 81 400), (mkRat 81 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 181). -/
noncomputable def coordinateRow181 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 89 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 350), (mkRat 69 350), (mkRat 69 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 182). -/
noncomputable def coordinateRow182 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 79 700), (mkRat 69 350), (mkRat 69 350), (mkRat 69 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 183). -/
noncomputable def coordinateRow183 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 31 300), (mkRat 19 100), (mkRat 119 600), (mkRat 119 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 184). -/
noncomputable def coordinateRow184 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 31 300), (mkRat 19 100), (mkRat 19 100), (mkRat 31 150)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 185). -/
noncomputable def coordinateRow185 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 11 200), (mkRat 11 200), (mkRat 1 10), (mkRat 1 10), (mkRat 1 5), (mkRat 1 5), (mkRat 1 5)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 186). -/
noncomputable def coordinateRow186 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 350), (mkRat 69 350), (mkRat 37 175)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 187). -/
noncomputable def coordinateRow187 : Fin 9 → ℚ := ![(mkRat 111 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 1300), (mkRat 131 1300), (mkRat 131 650), (mkRat 131 650), (mkRat 131 650)]
/-- Rational coefficient vector 188 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow188 : Fin 9 → ℚ := ![(mkRat 131 4), (mkRat 131 4), (mkRat 131 4), (mkRat (-69) 4), (mkRat (-69) 4), (mkRat (-69) 4), (mkRat 131 4), (mkRat (-69) 4), (mkRat (-69) 4)]
/-- Rational coefficient vector 189 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow189 : Fin 9 → ℚ := ![(mkRat 524 5), (mkRat (-276) 5), (mkRat (-276) 5), (mkRat (-276) 5), (mkRat 524 5), (mkRat (-276) 5), (mkRat 524 5), (mkRat (-276) 5), (mkRat (-276) 5)]
/-- Rational coefficient vector 190 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow190 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, -120, 120, 0]
/-- Rational coefficient vector 191 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow191 : Fin 9 → ℚ := ![0, -100, 100, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 192). -/
noncomputable def coordinateRow192 : Fin 9 → ℚ := ![(mkRat 13 300), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 31 300), (mkRat 119 600), (mkRat 119 600), (mkRat 119 600)]
/-- Rational coefficient vector 193 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow193 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, -60, 60]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 194). -/
noncomputable def coordinateRow194 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 350), (mkRat 143 700), (mkRat 143 700)]
/-- Rational coefficient vector 195 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow195 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, -70, 70]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 196). -/
noncomputable def coordinateRow196 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 37 350), (mkRat 37 350), (mkRat 69 350), (mkRat 69 350), (mkRat 69 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 197). -/
noncomputable def coordinateRow197 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 31 300), (mkRat 44 225), (mkRat 44 225), (mkRat 44 225)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 198). -/
noncomputable def coordinateRow198 : Fin 9 → ℚ := ![(mkRat 19 400), (mkRat 43 800), (mkRat 43 800), (mkRat 43 800), (mkRat 81 800), (mkRat 81 800), (mkRat 157 800), (mkRat 157 800), (mkRat 157 800)]
/-- Rational coefficient vector 199 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow199 : Fin 9 → ℚ := ![(mkRat 31 2), (mkRat 31 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat 31 2), (mkRat 31 2), (mkRat 31 2)]
/-- Rational coefficient vector 200 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow200 : Fin 9 → ℚ := ![(mkRat 1179 10), (mkRat (-621) 10), (mkRat (-621) 10), (mkRat (-621) 10), (mkRat 1179 10), (mkRat (-621) 10), (mkRat 1179 10), (mkRat (-621) 10), (mkRat (-621) 10)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 201). -/
noncomputable def coordinateRow201 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 193 1000), (mkRat 193 1000), (mkRat 193 1000), (mkRat 193 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 202). -/
noncomputable def coordinateRow202 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 269 1400), (mkRat 269 1400), (mkRat 269 1400), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 203). -/
noncomputable def coordinateRow203 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 263 1400), (mkRat 269 1400), (mkRat 269 1400), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 204). -/
noncomputable def coordinateRow204 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 19 100), (mkRat 19 100), (mkRat 31 160), (mkRat 31 160)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 205). -/
noncomputable def coordinateRow205 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 120), (mkRat 23 120), (mkRat 23 120), (mkRat 39 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 206). -/
noncomputable def coordinateRow206 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 2 25), (mkRat 23 120), (mkRat 23 120), (mkRat 23 120), (mkRat 23 120)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 207). -/
noncomputable def coordinateRow207 : Fin 9 → ℚ := ![(mkRat 13 350), (mkRat 13 350), (mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 269 1400), (mkRat 269 1400), (mkRat 269 1400), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 208). -/
noncomputable def coordinateRow208 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 89 2200), (mkRat 89 2200), (mkRat 43 550), (mkRat 421 2200), (mkRat 421 2200), (mkRat 421 2200), (mkRat 421 2200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 209). -/
noncomputable def coordinateRow209 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 1 24), (mkRat 23 300), (mkRat 23 120), (mkRat 23 120), (mkRat 23 120), (mkRat 23 120)]
/-- Rational coefficient vector 210 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow210 : Fin 9 → ℚ := ![(mkRat 310 3), (mkRat 310 3), (mkRat 310 3), -230, -230, (mkRat 310 3), (mkRat 310 3), (mkRat 310 3), -230]
/-- Rational coefficient vector 211 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow211 : Fin 9 → ℚ := ![(mkRat (-700) 3), (mkRat 700 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 212 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow212 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-700) 3), (mkRat 700 3), 0, 0]
/-- Rational coefficient vector 213 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow213 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3), 0]
/-- Rational coefficient vector 214 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow214 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, -300, 300]
/-- Rational coefficient vector 215 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow215 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 216 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow216 : Fin 9 → ℚ := ![0, 0, -300, 300, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 217). -/
noncomputable def coordinateRow217 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 1 25), (mkRat 1 25), (mkRat 2 25), (mkRat 19 100), (mkRat 19 100), (mkRat 19 100), (mkRat 19 100)]
/-- Rational coefficient vector 218 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow218 : Fin 9 → ℚ := ![131, 331, 131, -69, -69, 131, -69, -69, -69]
/-- Rational coefficient vector 219 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow219 : Fin 9 → ℚ := ![0, (mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 220 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow220 : Fin 9 → ℚ := ![131, 131, -69, -69, 131, 131, -69, -69, -69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 221). -/
noncomputable def coordinateRow221 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 7 200), (mkRat 7 200), (mkRat 17 200), (mkRat 3 25), (mkRat 31 200), (mkRat 31 200), (mkRat 19 100), (mkRat 19 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 222). -/
noncomputable def coordinateRow222 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 1 25), (mkRat 3 40), (mkRat 23 200), (mkRat 31 200), (mkRat 31 200), (mkRat 19 100), (mkRat 19 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 223). -/
noncomputable def coordinateRow223 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 13 175), (mkRat 33 280), (mkRat 107 700), (mkRat 107 700), (mkRat 269 1400), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 224). -/
noncomputable def coordinateRow224 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 159 1400), (mkRat 107 700), (mkRat 107 700), (mkRat 269 1400), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 225). -/
noncomputable def coordinateRow225 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 23 120), (mkRat 39 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 226). -/
noncomputable def coordinateRow226 : Fin 9 → ℚ := ![(mkRat 13 350), (mkRat 11 280), (mkRat 11 280), (mkRat 107 1400), (mkRat 81 700), (mkRat 107 700), (mkRat 31 200), (mkRat 269 1400), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 227). -/
noncomputable def coordinateRow227 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 29 150), (mkRat 29 150)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 228). -/
noncomputable def coordinateRow228 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 79 2000), (mkRat 19 250), (mkRat 231 2000), (mkRat 307 2000), (mkRat 307 2000), (mkRat 193 1000), (mkRat 193 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 229). -/
noncomputable def coordinateRow229 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 29 760), (mkRat 151 3800), (mkRat 29 380), (mkRat 441 3800), (mkRat 29 190), (mkRat 293 1900), (mkRat 731 3800), (mkRat 731 3800)]
/-- Rational coefficient vector 230 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow230 : Fin 9 → ℚ := ![-23, -23, -23, (mkRat 131 3), (mkRat 131 3), (mkRat 131 3), -23, -23, -23]
/-- Rational coefficient vector 231 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow231 : Fin 9 → ℚ := ![131, -69, -69, -69, -69, 131, 131, -69, -69]
/-- Rational coefficient vector 232 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow232 : Fin 9 → ℚ := ![0, (mkRat 700 3), 0, 0, (mkRat 700 3), 0, (mkRat (-700) 3), 0, 0]
/-- Rational coefficient vector 233 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow233 : Fin 9 → ℚ := ![0, (mkRat 700 3), (mkRat 700 3), (mkRat 700 3), 0, 0, (mkRat (-700) 3), 0, 0]
/-- Rational coefficient vector 234 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow234 : Fin 9 → ℚ := ![(mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 235 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow235 : Fin 9 → ℚ := ![393, -207, -807, -207, -207, -207, 393, 393, -207]
/-- Rational coefficient vector 236 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow236 : Fin 9 → ℚ := ![(mkRat 1900 3), (mkRat (-1900) 3), 0, 0, 0, (mkRat (-1900) 3), (mkRat 1900 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 237). -/
noncomputable def coordinateRow237 : Fin 9 → ℚ := ![(mkRat 131 3400), (mkRat 131 3400), (mkRat 131 3400), (mkRat 131 1700), (mkRat 393 3400), (mkRat 259 1700), (mkRat 131 850), (mkRat 131 680), (mkRat 131 680)]
/-- Rational coefficient vector 238 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow238 : Fin 9 → ℚ := ![-207, -207, -207, -207, -207, 393, -207, 393, -207]
/-- Rational coefficient vector 239 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow239 : Fin 9 → ℚ := ![0, (mkRat (-1900) 3), (mkRat 1900 3), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 240). -/
noncomputable def coordinateRow240 : Fin 9 → ℚ := ![(mkRat 37 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 19 250), (mkRat 23 200), (mkRat 77 500), (mkRat 77 500), (mkRat 193 1000), (mkRat 193 1000)]
/-- Rational coefficient vector 241 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow241 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0]
/-- Rational coefficient vector 242 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow242 : Fin 9 → ℚ := ![-500, 500, 0, 0, 0, 500, -500, 0, 0]
/-- Rational coefficient vector 243 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow243 : Fin 9 → ℚ := ![0, (mkRat (-2000) 3), (mkRat 2000 3), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 244). -/
noncomputable def coordinateRow244 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 1 24), (mkRat 23 300), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 23 120), (mkRat 23 120)]
/-- Rational coefficient vector 245 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow245 : Fin 9 → ℚ := ![(mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2)]
/-- Rational coefficient vector 246 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow246 : Fin 9 → ℚ := ![(mkRat (-393) 2), (mkRat 207 2), (mkRat 807 2), (mkRat 207 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2)]
/-- Rational coefficient vector 247 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow247 : Fin 9 → ℚ := ![-230, -230, -230, -230, -230, (mkRat 1310 3), -230, (mkRat 1310 3), -230]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 248). -/
noncomputable def coordinateRow248 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 200), (mkRat 23 150), (mkRat 47 300), (mkRat 23 120), (mkRat 23 120)]
/-- Rational coefficient vector 249 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow249 : Fin 9 → ℚ := ![0, 0, (mkRat 700 3), (mkRat 700 3), (mkRat (-700) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 250 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow250 : Fin 9 → ℚ := ![0, -300, 0, 0, -300, 0, 300, 0, 0]
/-- Rational coefficient vector 251 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow251 : Fin 9 → ℚ := ![393, 393, -807, -207, 393, -207, -207, 393, -207]
/-- Rational coefficient vector 252 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow252 : Fin 9 → ℚ := ![(mkRat 1900 3), 0, 0, 0, (mkRat 1900 3), (mkRat (-1900) 3), 0, 0, 0]
/-- Rational coefficient vector 253 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow253 : Fin 9 → ℚ := ![0, (mkRat 1400 3), 0, 0, (mkRat 1400 3), (mkRat (-1400) 3), 0, 0, 0]
/-- Rational coefficient vector 254 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow254 : Fin 9 → ℚ := ![-500, 0, 0, 0, -500, 500, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 33 (vector 255). -/
noncomputable def coordinateRow255 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 57 500), (mkRat 31 200), (mkRat 31 200), (mkRat 193 1000), (mkRat 193 1000)]
/-- Rational coefficient vector 256 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow256 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -300, 300, 0, 0]
/-- Rational coefficient vector 257 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow257 : Fin 9 → ℚ := ![0, (mkRat (-1000) 3), 0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0]
/-- Rational coefficient vector 258 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow258 : Fin 9 → ℚ := ![-500, 500, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 259 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow259 : Fin 9 → ℚ := ![(mkRat (-393) 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 207 2)]
/-- Rational coefficient vector 260 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow260 : Fin 9 → ℚ := ![(mkRat 1310 3), -230, -230, -230, (mkRat 1310 3), -230, -230, (mkRat 1310 3), -230]
/-- Rational coefficient vector 261 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow261 : Fin 9 → ℚ := ![131, 131, 131, 131, -69, 131, -69, -69, -69]
/-- Rational coefficient vector 262 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow262 : Fin 9 → ℚ := ![0, 0, (mkRat (-700) 3), (mkRat (-700) 3), (mkRat 700 3), 0, 0, 0, 0]
/-- Rational coefficient vector 263 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow263 : Fin 9 → ℚ := ![0, -300, -300, -300, 0, 0, 300, 0, 0]
/-- Rational coefficient vector 264 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow264 : Fin 9 → ℚ := ![393, 393, -207, 393, -207, -207, -207, 393, -207]
/-- Rational coefficient vector 265 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow265 : Fin 9 → ℚ := ![-1, 1, 0, 0, 0, 1, -1, 0, 0]
/-- Rational coefficient vector 266 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow266 : Fin 9 → ℚ := ![-1, 0, -1, -1, 0, 1, 0, 0, 0]
/-- Rational coefficient vector 267 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow267 : Fin 9 → ℚ := ![1, 1, 0, 1, 0, -1, 0, 0, 0]
/-- Rational coefficient vector 268 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow268 : Fin 9 → ℚ := ![0, -1, -1, -1, 0, 1, 0, 0, 0]
/-- Rational coefficient vector 269 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow269 : Fin 9 → ℚ := ![-1, 0, 0, 0, -1, 1, 0, 0, 0]
/-- Rational coefficient vector 270 for linear forms on the atom exponents in the 9-atom cover, part 33. -/
noncomputable def coordinateRow270 : Fin 9 → ℚ := ![0, -1, 0, 0, -1, 1, 0, 0, 0]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex0 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow15, ![(mkRat 483 13), (mkRat (-917) 13), (mkRat 1883 13), (mkRat 483 13), (mkRat 483 13), (mkRat 483 13), (mkRat (-2317) 13), (mkRat 1883 13), (mkRat (-917) 13)], ![(mkRat (-552) 13), (mkRat (-2152) 13), (mkRat (-2152) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex1 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow16, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow17, coordinateRow18, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex2 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow20, coordinateRow16, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow21, coordinateRow22, coordinateRow23, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex3 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow24, coordinateRow20, coordinateRow16, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow25, coordinateRow26, coordinateRow27, coordinateRow23, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex4 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow28, coordinateRow29],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow30, coordinateRow13, coordinateRow31, coordinateRow32, coordinateRow33, coordinateRow34], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex5 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow16, coordinateRow29],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow30, coordinateRow13, coordinateRow31, ![(mkRat (-1834) 13), (mkRat 3766 13), (mkRat 3766 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat (-1834) 13)], ![(mkRat (-1035) 13), (mkRat (-4035) 13), (mkRat (-4035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat 1965 13), (mkRat 1965 13)], coordinateRow35], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex6 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow20, coordinateRow16, coordinateRow29],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow30, coordinateRow13, coordinateRow21, coordinateRow36, coordinateRow37, coordinateRow35], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex7 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow24, coordinateRow20, coordinateRow16, coordinateRow29],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow30, coordinateRow25, coordinateRow26, coordinateRow38, coordinateRow37, coordinateRow35], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex8 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow39, coordinateRow40],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow41, coordinateRow13, coordinateRow31, ![(mkRat (-3766) 13), (mkRat 1834 13), (mkRat (-3766) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat 1834 13)], ![(mkRat 1311 13), (mkRat (-2489) 13), (mkRat 5111 13), (mkRat 1311 13), (mkRat 1311 13), (mkRat 1311 13), (mkRat (-6289) 13), (mkRat 5111 13), (mkRat (-2489) 13)], ![0, (mkRat 3600 13), 0, 0, 0, 0, (mkRat 3600 13), (mkRat (-3600) 13), 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex9 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow28, coordinateRow40],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow41, coordinateRow13, coordinateRow31, coordinateRow32, coordinateRow42, coordinateRow43], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex10 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow7, coordinateRow39, coordinateRow40],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow41, coordinateRow13, coordinateRow44, ![(mkRat 3766 13), (mkRat (-1834) 13), (mkRat 3766 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat (-1834) 13)], ![(mkRat (-8911) 13), (mkRat 2489 13), (mkRat (-5111) 13), (mkRat (-1311) 13), (mkRat (-1311) 13), (mkRat (-1311) 13), (mkRat (-1311) 13), (mkRat 2489 13), (mkRat 2489 13)], ![(mkRat 4842 13), (mkRat 1242 13), (mkRat 4842 13), (mkRat 1242 13), (mkRat 1242 13), (mkRat 1242 13), (mkRat 1242 13), (mkRat (-2358) 13), (mkRat (-2358) 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex11 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow7, coordinateRow40, coordinateRow45],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow41, coordinateRow13, coordinateRow44, coordinateRow32, coordinateRow46, coordinateRow47], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex12 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow39],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow41, coordinateRow13, coordinateRow14, ![(mkRat (-3766) 13), (mkRat (-966) 13), (mkRat (-3766) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat 1834 13)], ![0, (mkRat (-2800) 13), 0, 0, 0, 0, (mkRat (-2800) 13), (mkRat 2800 13), 0], ![(mkRat 1311 13), (mkRat 5111 13), (mkRat 5111 13), (mkRat 1311 13), (mkRat 1311 13), (mkRat 1311 13), (mkRat 1311 13), (mkRat (-2489) 13), (mkRat (-2489) 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex13 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow48, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow49, coordinateRow13, coordinateRow14, coordinateRow15, ![(mkRat (-2620) 13), (mkRat (-6620) 13), (mkRat (-2620) 13), (mkRat 1380 13), (mkRat 1380 13), (mkRat 1380 13), (mkRat (-2620) 13), (mkRat 1380 13), (mkRat 1380 13)], coordinateRow50, coordinateRow51], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex14 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow48, coordinateRow52, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow49, coordinateRow13, coordinateRow14, coordinateRow15, ![(mkRat 1380 13), (mkRat (-2620) 13), (mkRat 5380 13), (mkRat 1380 13), (mkRat 1380 13), (mkRat 1380 13), (mkRat (-6620) 13), (mkRat 5380 13), (mkRat (-2620) 13)], coordinateRow53, coordinateRow54], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex15 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow16, coordinateRow52, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow49, coordinateRow13, coordinateRow14, coordinateRow17, coordinateRow18, coordinateRow55, coordinateRow54], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex16 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow20, coordinateRow16, coordinateRow52, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow49, coordinateRow13, coordinateRow21, coordinateRow22, coordinateRow23, coordinateRow55, coordinateRow54], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex17 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow24, coordinateRow20, coordinateRow16, coordinateRow52, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow49, coordinateRow25, coordinateRow26, coordinateRow27, coordinateRow23, coordinateRow55, coordinateRow54], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex18 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow56, coordinateRow7, coordinateRow39, coordinateRow40],
       ![coordinateRow9, coordinateRow10, coordinateRow57, coordinateRow41, coordinateRow13, coordinateRow58, ![(mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13)], ![(mkRat (-6289) 13), (mkRat 1311 13), (mkRat 1311 13), (mkRat 1311 13), (mkRat (-2489) 13), (mkRat 1311 13), (mkRat (-2489) 13), (mkRat 1311 13), (mkRat 1311 13)], ![(mkRat 2358 13), (mkRat 2358 13), (mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat 2358 13), (mkRat (-1242) 13), (mkRat 2358 13), (mkRat (-1242) 13), (mkRat (-1242) 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex19 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow56, coordinateRow7, coordinateRow40, coordinateRow45],
       ![coordinateRow9, coordinateRow10, coordinateRow57, coordinateRow41, coordinateRow13, coordinateRow58, coordinateRow32, coordinateRow46, coordinateRow59], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex20 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow60, coordinateRow48, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow61, coordinateRow13, coordinateRow14, coordinateRow15, coordinateRow62, ![0, (mkRat (-4000) 13), (mkRat 4000 13), 0, 0, 0, 0, 0, 0], coordinateRow50, coordinateRow51], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex21 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow60, coordinateRow48, coordinateRow52, coordinateRow8],
       ![coordinateRow9, coordinateRow61, coordinateRow13, coordinateRow14, coordinateRow15, coordinateRow62, ![(mkRat 4000 13), 0, (mkRat 12000 13), 0, 0, 0, (mkRat (-4000) 13), (mkRat 4000 13), (mkRat (-4000) 13)], coordinateRow53, coordinateRow54], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex22 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow60, coordinateRow63, coordinateRow52, coordinateRow8],
       ![coordinateRow9, coordinateRow61, coordinateRow13, coordinateRow14, coordinateRow15, ![(mkRat 1173 13), (mkRat (-2227) 13), (mkRat 4573 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat (-5627) 13), (mkRat 4573 13), (mkRat (-2227) 13)], ![(mkRat (-3600) 13), 0, (mkRat (-10800) 13), 0, 0, 0, (mkRat 3600 13), (mkRat (-3600) 13), (mkRat 3600 13)], coordinateRow64, coordinateRow54], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex23 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow16, coordinateRow63, coordinateRow52, coordinateRow8],
       ![coordinateRow9, coordinateRow61, coordinateRow13, coordinateRow14, coordinateRow17, coordinateRow18, coordinateRow65, coordinateRow64, coordinateRow54], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex24 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow5, coordinateRow20, coordinateRow16, coordinateRow63, coordinateRow52, coordinateRow8],
       ![coordinateRow9, coordinateRow61, coordinateRow13, coordinateRow21, coordinateRow22, coordinateRow23, coordinateRow65, coordinateRow64, coordinateRow54], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex25 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow24, coordinateRow20, coordinateRow16, coordinateRow63, coordinateRow52, coordinateRow8],
       ![coordinateRow9, coordinateRow61, coordinateRow25, coordinateRow26, coordinateRow27, coordinateRow23, coordinateRow65, coordinateRow64, coordinateRow54], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex26 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow20, coordinateRow29],
       ![coordinateRow67, coordinateRow68, coordinateRow10, coordinateRow11, coordinateRow30, coordinateRow13, coordinateRow21, coordinateRow36, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex27 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow28, coordinateRow29],
       ![coordinateRow67, coordinateRow68, coordinateRow10, coordinateRow11, coordinateRow30, coordinateRow13, coordinateRow31, ![-131, 269, 269, 69, 69, 69, -131, 69, -131], coordinateRow34], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex28 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow24, coordinateRow20, coordinateRow29],
       ![coordinateRow67, coordinateRow68, coordinateRow10, coordinateRow11, coordinateRow30, coordinateRow25, coordinateRow26, coordinateRow38, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex29 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow28, coordinateRow40],
       ![coordinateRow67, coordinateRow68, coordinateRow10, coordinateRow11, coordinateRow41, coordinateRow13, coordinateRow31, ![-269, 131, -269, -69, -69, -69, 131, -69, 131], coordinateRow43], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex30 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow40, coordinateRow45],
       ![coordinateRow67, coordinateRow68, coordinateRow10, coordinateRow11, coordinateRow41, coordinateRow13, coordinateRow44, coordinateRow46, coordinateRow69], 0, []⟩

end LeanGoldbach.CubeRootNinePolytopePart33
