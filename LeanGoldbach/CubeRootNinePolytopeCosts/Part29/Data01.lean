/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootNinePolytopePart29

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 0). -/
noncomputable def coordinateRow0 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 31 175), (mkRat 297 1400), (mkRat 297 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 1). -/
noncomputable def coordinateRow1 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 47 280), (mkRat 607 2800), (mkRat 607 2800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 2). -/
noncomputable def coordinateRow2 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 47 280), (mkRat 297 1400), (mkRat 31 140)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 3). -/
noncomputable def coordinateRow3 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 151 1600), (mkRat 69 400), (mkRat 69 320), (mkRat 69 320)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 4). -/
noncomputable def coordinateRow4 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 41 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 400), (mkRat 69 320), (mkRat 69 320)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 5). -/
noncomputable def coordinateRow5 : Fin 9 → ℚ := ![(mkRat 9 220), (mkRat 103 2200), (mkRat 103 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 373 2200), (mkRat 119 550), (mkRat 119 550)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 6). -/
noncomputable def coordinateRow6 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 151 3200), (mkRat 151 3200), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 400), (mkRat 69 320), (mkRat 69 320)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 7). -/
noncomputable def coordinateRow7 : Fin 9 → ℚ := ![(mkRat 29 680), (mkRat 79 1700), (mkRat 79 1700), (mkRat 29 340), (mkRat 29 340), (mkRat 29 340), (mkRat 593 3400), (mkRat 369 1700), (mkRat 369 1700)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 8). -/
noncomputable def coordinateRow8 : Fin 9 → ℚ := ![(mkRat 179 4000), (mkRat 179 4000), (mkRat 179 4000), (mkRat 83 1000), (mkRat 69 800), (mkRat 69 800), (mkRat 703 4000), (mkRat 869 4000), (mkRat 869 4000)]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow9 : Fin 9 → ℚ := ![(mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow10 : Fin 9 → ℚ := ![(mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13)]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow11 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-1400) 13), (mkRat 1400 13)]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow12 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow13 : Fin 9 → ℚ := ![0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow14 : Fin 9 → ℚ := ![(mkRat (-4400) 13), 0, 0, (mkRat (-2200) 13), (mkRat 4400 13), 0, 0, 0, 0]
/-- Rational coefficient vector 15 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow15 : Fin 9 → ℚ := ![416, 416, (mkRat 2208 13), (mkRat (-992) 13), (mkRat (-992) 13), (mkRat 2208 13), (mkRat (-992) 13), (mkRat (-992) 13), (mkRat (-992) 13)]
/-- Rational coefficient vector 16 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow16 : Fin 9 → ℚ := ![(mkRat (-2346) 13), (mkRat (-2346) 13), (mkRat (-2346) 13), (mkRat 4454 13), -442, (mkRat (-2346) 13), (mkRat 1054 13), (mkRat 1054 13), (mkRat 1054 13)]
/-- Rational coefficient vector 17 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow17 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-4000) 13), (mkRat 4000 13), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 18). -/
noncomputable def coordinateRow18 : Fin 9 → ℚ := ![(mkRat 43 950), (mkRat 43 950), (mkRat 43 950), (mkRat 159 1900), (mkRat 331 3800), (mkRat 331 3800), (mkRat 331 1900), (mkRat 821 3800), (mkRat 821 3800)]
/-- Rational coefficient vector 19 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow19 : Fin 9 → ℚ := ![(mkRat 2622 13), (mkRat 2622 13), (mkRat 2622 13), (mkRat (-4978) 13), 494, (mkRat 2622 13), (mkRat (-1178) 13), (mkRat (-1178) 13), (mkRat (-1178) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 20). -/
noncomputable def coordinateRow20 : Fin 9 → ℚ := ![(mkRat 97 2400), (mkRat 11 240), (mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 400), (mkRat 131 600), (mkRat 131 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 21). -/
noncomputable def coordinateRow21 : Fin 9 → ℚ := ![(mkRat 131 3000), (mkRat 131 3000), (mkRat 131 3000), (mkRat 83 1000), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 750), (mkRat 131 600), (mkRat 131 600)]
/-- Rational coefficient vector 22 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow22 : Fin 9 → ℚ := ![(mkRat (-682) 13), 286, (mkRat 1518 13), (mkRat (-2882) 13), 286, (mkRat 1518 13), (mkRat (-682) 13), (mkRat (-682) 13), (mkRat (-682) 13)]
/-- Rational coefficient vector 23 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow23 : Fin 9 → ℚ := ![(mkRat 3400 13), (mkRat 3400 13), 0, 0, (mkRat (-3400) 13), 0, 0, 0, 0]
/-- Rational coefficient vector 24 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow24 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-3000) 13), (mkRat 3000 13), 0, 0, 0, 0]
/-- Rational coefficient vector 25 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow25 : Fin 9 → ℚ := ![(mkRat (-2200) 13), (mkRat 2200 13), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 26). -/
noncomputable def coordinateRow26 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 47 560), (mkRat 31 350), (mkRat 31 350), (mkRat 69 400), (mkRat 607 2800), (mkRat 607 2800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 27). -/
noncomputable def coordinateRow27 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 17 200), (mkRat 9 100), (mkRat 7 40), (mkRat 43 200), (mkRat 43 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 28). -/
noncomputable def coordinateRow28 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 47 560), (mkRat 47 560), (mkRat 31 350), (mkRat 31 175), (mkRat 607 2800), (mkRat 607 2800)]
/-- Rational coefficient vector 29 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow29 : Fin 9 → ℚ := ![(mkRat (-3200) 13), 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), (mkRat 1600 13), 0, 0, 0]
/-- Rational coefficient vector 30 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow30 : Fin 9 → ℚ := ![(mkRat (-3200) 13), (mkRat 3200 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow31 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-3800) 13), (mkRat 3800 13), 0, 0, 0, 0]
/-- Rational coefficient vector 32 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow32 : Fin 9 → ℚ := ![(mkRat (-1932) 13), (mkRat (-1932) 13), (mkRat (-1932) 13), (mkRat 868 13), (mkRat (-1932) 13), (mkRat (-1932) 13), (mkRat 868 13), (mkRat 868 13), (mkRat 868 13)]
/-- Rational coefficient vector 33 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow33 : Fin 9 → ℚ := ![(mkRat 5600 13), 0, 0, (mkRat 2800 13), (mkRat (-5600) 13), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 34). -/
noncomputable def coordinateRow34 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 225), (mkRat 19 225), (mkRat 11 120), (mkRat 317 1800), (mkRat 131 600), (mkRat 131 600)]
/-- Rational coefficient vector 35 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow35 : Fin 9 → ℚ := ![(mkRat (-496) 13), 208, (mkRat 1104 13), (mkRat (-2096) 13), (mkRat 1104 13), 208, (mkRat (-496) 13), (mkRat (-496) 13), (mkRat (-496) 13)]
/-- Rational coefficient vector 36 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow36 : Fin 9 → ℚ := ![(mkRat 558 13), -234, (mkRat (-1242) 13), (mkRat 2358 13), -234, (mkRat (-1242) 13), (mkRat 558 13), (mkRat 558 13), (mkRat 558 13)]
/-- Rational coefficient vector 37 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow37 : Fin 9 → ℚ := ![(mkRat (-4800) 13), 0, 0, 0, (mkRat 2400 13), 0, 0, 0, 0]
/-- Rational coefficient vector 38 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow38 : Fin 9 → ℚ := ![(mkRat (-3400) 13), (mkRat 3400 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 39 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow39 : Fin 9 → ℚ := ![(mkRat 8000 13), 0, 0, 0, (mkRat (-4000) 13), 0, 0, 0, 0]
/-- Rational coefficient vector 40 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow40 : Fin 9 → ℚ := ![(mkRat (-6000) 13), 0, 0, (mkRat (-3000) 13), (mkRat 6000 13), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 41). -/
noncomputable def coordinateRow41 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 400), (mkRat 511 2400), (mkRat 131 600)]
/-- Rational coefficient vector 42 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow42 : Fin 9 → ℚ := ![(mkRat (-2800) 13), 0, 0, (mkRat (-1400) 13), (mkRat 1400 13), (mkRat 1400 13), 0, (mkRat (-1400) 13), (mkRat 1400 13)]
/-- Rational coefficient vector 43 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow43 : Fin 9 → ℚ := ![(mkRat 4800 13), 0, 0, (mkRat 2400 13), (mkRat (-2400) 13), (mkRat (-2400) 13), 0, 0, 0]
/-- Rational coefficient vector 44 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow44 : Fin 9 → ℚ := ![138, 138, 138, -62, -62, 338, -62, -62, -62]
/-- Rational coefficient vector 45 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow45 : Fin 9 → ℚ := ![(mkRat 2622 13), (mkRat 2622 13), (mkRat 2622 13), (mkRat (-4978) 13), (mkRat 2622 13), 494, (mkRat (-1178) 13), (mkRat (-1178) 13), (mkRat (-1178) 13)]
/-- Rational coefficient vector 46 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow46 : Fin 9 → ℚ := ![(mkRat (-2760) 13), (mkRat (-2760) 13), (mkRat (-2760) 13), (mkRat 1240 13), (mkRat 1240 13), -520, (mkRat 1240 13), (mkRat 1240 13), (mkRat 1240 13)]
/-- Rational coefficient vector 47 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow47 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-2800) 13), (mkRat 2800 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 48). -/
noncomputable def coordinateRow48 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 17 200), (mkRat 17 200), (mkRat 7 40), (mkRat 43 200), (mkRat 11 50)]
/-- Rational coefficient vector 49 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow49 : Fin 9 → ℚ := ![312, 312, (mkRat 1656 13), (mkRat (-744) 13), (mkRat (-744) 13), (mkRat 1656 13), (mkRat (-744) 13), (mkRat (-744) 13), (mkRat (-744) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 50). -/
noncomputable def coordinateRow50 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 400), (mkRat 69 320), (mkRat 179 800)]
/-- Rational coefficient vector 51 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow51 : Fin 9 → ℚ := ![(mkRat (-434) 13), 182, (mkRat 966 13), (mkRat (-1834) 13), (mkRat 966 13), 182, (mkRat (-434) 13), (mkRat (-1834) 13), (mkRat 966 13)]
/-- Rational coefficient vector 52 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow52 : Fin 9 → ℚ := ![(mkRat 496 13), -208, (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13), -208, (mkRat 496 13), (mkRat 496 13), (mkRat 496 13)]
/-- Rational coefficient vector 53 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow53 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1800) 13), (mkRat 1800 13), 0, 0, 0]
/-- Rational coefficient vector 54 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow54 : Fin 9 → ℚ := ![-208, -208, (mkRat (-1104) 13), (mkRat 496 13), (mkRat 496 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat 496 13), (mkRat 496 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 55). -/
noncomputable def coordinateRow55 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 400), (mkRat 69 320), (mkRat 69 320)]
/-- Rational coefficient vector 56 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow56 : Fin 9 → ℚ := ![(mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 434 13), (mkRat 434 13), (mkRat 434 13), (mkRat (-966) 13), (mkRat 434 13), (mkRat 434 13)]
/-- Rational coefficient vector 57 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow57 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-2400) 13), (mkRat 2400 13)]
/-- Rational coefficient vector 58 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow58 : Fin 9 → ℚ := ![(mkRat 4800 13), 0, 0, (mkRat 2400 13), (mkRat (-2400) 13), (mkRat (-2400) 13), 0, (mkRat 2400 13), (mkRat (-2400) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 59). -/
noncomputable def coordinateRow59 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 17 200), (mkRat 17 200), (mkRat 7 40), (mkRat 87 400), (mkRat 87 400)]
/-- Rational coefficient vector 60 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow60 : Fin 9 → ℚ := ![400, 0, 0, 200, -200, -200, 0, 200, -200]
/-- Rational coefficient vector 61 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow61 : Fin 9 → ℚ := ![(mkRat 1400 13), (mkRat 1400 13), 0, 0, 0, (mkRat 1400 13), (mkRat (-1400) 13), 0, 0]
/-- Rational coefficient vector 62 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow62 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13)]
/-- Rational coefficient vector 63 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow63 : Fin 9 → ℚ := ![62, -338, -138, 262, -138, -338, 62, 262, -138]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 64). -/
noncomputable def coordinateRow64 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 400), (mkRat 703 3200), (mkRat 703 3200)]
/-- Rational coefficient vector 65 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow65 : Fin 9 → ℚ := ![400, 0, 0, 0, -200, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 66). -/
noncomputable def coordinateRow66 : Fin 9 → ℚ := ![(mkRat 159 3800), (mkRat 159 3800), (mkRat 159 3800), (mkRat 331 3800), (mkRat 331 3800), (mkRat 331 3800), (mkRat 331 1900), (mkRat 417 1900), (mkRat 417 1900)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 67). -/
noncomputable def coordinateRow67 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 289 3200), (mkRat 289 3200), (mkRat 69 400), (mkRat 69 320), (mkRat 69 320)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 68). -/
noncomputable def coordinateRow68 : Fin 9 → ℚ := ![(mkRat 59 1500), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 750), (mkRat 131 600), (mkRat 131 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 69). -/
noncomputable def coordinateRow69 : Fin 9 → ℚ := ![(mkRat 111 2800), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 69 400), (mkRat 607 2800), (mkRat 607 2800)]
/-- Rational coefficient vector 70 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow70 : Fin 9 → ℚ := ![(mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 71 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow71 : Fin 9 → ℚ := ![(mkRat 2489 13), (mkRat (-1311) 13), (mkRat (-1311) 13), (mkRat 2489 13), (mkRat (-1311) 13), (mkRat (-1311) 13), (mkRat (-1311) 13), (mkRat 2489 13), (mkRat (-1311) 13)]
/-- Rational coefficient vector 72 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow72 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-3200) 13), (mkRat 3200 13), 0, 0, 0, 0]
/-- Rational coefficient vector 73 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow73 : Fin 9 → ℚ := ![(mkRat (-3000) 13), (mkRat 3000 13), 0, (mkRat (-6000) 13), 0, 0, (mkRat 3000 13), (mkRat (-3000) 13), (mkRat 3000 13)]
/-- Rational coefficient vector 74 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow74 : Fin 9 → ℚ := ![(mkRat (-4965) 13), (mkRat (-1965) 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat (-1965) 13), (mkRat 1035 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 75). -/
noncomputable def coordinateRow75 : Fin 9 → ℚ := ![(mkRat 9 220), (mkRat 9 220), (mkRat 103 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 1100), (mkRat 119 550), (mkRat 119 550)]
/-- Rational coefficient vector 76 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow76 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 77 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow77 : Fin 9 → ℚ := ![(mkRat (-1441) 13), (mkRat (-3641) 13), (mkRat 759 13), (mkRat 759 13), (mkRat 759 13), (mkRat 759 13), (mkRat 759 13), (mkRat (-1441) 13), (mkRat 759 13)]
/-- Rational coefficient vector 78 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow78 : Fin 9 → ℚ := ![0, 0, 0, (mkRat 3200 13), (mkRat (-1600) 13), (mkRat 1600 13), (mkRat (-1600) 13), (mkRat 1600 13), (mkRat (-1600) 13)]
/-- Rational coefficient vector 79 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow79 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-3600) 13), 0, 0, (mkRat 1800 13), (mkRat (-1800) 13), (mkRat 1800 13)]
/-- Rational coefficient vector 80 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow80 : Fin 9 → ℚ := ![(mkRat (-3000) 13), (mkRat 3000 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 81 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow81 : Fin 9 → ℚ := ![(mkRat 1572 13), (mkRat 3972 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 82). -/
noncomputable def coordinateRow82 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 225), (mkRat 317 3600), (mkRat 317 3600), (mkRat 317 1800), (mkRat 131 600), (mkRat 131 600)]
/-- Rational coefficient vector 83 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow83 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat 1600 13), (mkRat 1600 13), (mkRat (-1600) 13), (mkRat 1600 13), (mkRat (-1600) 13)]
/-- Rational coefficient vector 84 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow84 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-3600) 13), (mkRat 1800 13), (mkRat (-1800) 13), (mkRat 1800 13), (mkRat (-1800) 13), (mkRat 1800 13)]
/-- Rational coefficient vector 85 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow85 : Fin 9 → ℚ := ![(mkRat (-2400) 13), (mkRat 2400 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 86 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow86 : Fin 9 → ℚ := ![(mkRat 4965 13), (mkRat 1965 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat 1965 13), (mkRat (-1035) 13)]
/-- Rational coefficient vector 87 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow87 : Fin 9 → ℚ := ![(mkRat (-5296) 13), (mkRat (-2096) 13), (mkRat 1104 13), (mkRat (-2096) 13), (mkRat 4304 13), (mkRat 1104 13), (mkRat 1104 13), (mkRat (-2096) 13), (mkRat 1104 13)]
/-- Rational coefficient vector 88 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow88 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat 1400 13), (mkRat 1400 13), (mkRat (-1400) 13), 0, 0]
/-- Rational coefficient vector 89 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow89 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1600) 13), (mkRat (-1600) 13), (mkRat 1600 13), (mkRat (-1600) 13), (mkRat 1600 13)]
/-- Rational coefficient vector 90 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow90 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-3600) 13), (mkRat 3600 13), 0, 0, 0, 0]
/-- Rational coefficient vector 91 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow91 : Fin 9 → ℚ := ![(mkRat (-5958) 13), (mkRat (-2358) 13), (mkRat 1242 13), (mkRat (-2358) 13), (mkRat 4842 13), (mkRat 1242 13), (mkRat 1242 13), (mkRat (-2358) 13), (mkRat 1242 13)]
/-- Rational coefficient vector 92 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow92 : Fin 9 → ℚ := ![(mkRat (-3800) 13), (mkRat (-3800) 13), 0, 0, (mkRat 3800 13), 0, 0, 0, 0]
/-- Rational coefficient vector 93 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow93 : Fin 9 → ℚ := ![(mkRat 4634 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-3766) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13)]
/-- Rational coefficient vector 94 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow94 : Fin 9 → ℚ := ![(mkRat 589 13), (mkRat 589 13), (mkRat (-1311) 13), (mkRat (-1311) 13), (mkRat (-1311) 13), (mkRat (-1311) 13), (mkRat 589 13), (mkRat 589 13), (mkRat 589 13)]
/-- Rational coefficient vector 95 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow95 : Fin 9 → ℚ := ![(mkRat 1400 13), (mkRat (-1400) 13), 0, (mkRat 2800 13), 0, 0, (mkRat (-1400) 13), (mkRat 1400 13), (mkRat (-1400) 13)]
/-- Rational coefficient vector 96 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow96 : Fin 9 → ℚ := ![(mkRat (-2800) 13), (mkRat 2800 13), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 97). -/
noncomputable def coordinateRow97 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 289 1600), (mkRat 69 320), (mkRat 69 320)]
/-- Rational coefficient vector 98 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow98 : Fin 9 → ℚ := ![(mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 99 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow99 : Fin 9 → ℚ := ![(mkRat (-1600) 13), (mkRat (-1600) 13), 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0]
/-- Rational coefficient vector 100 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow100 : Fin 9 → ℚ := ![262, -138, -138, 262, -138, -138, -138, 262, -138]
/-- Rational coefficient vector 101 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow101 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1600) 13), (mkRat (-1600) 13), (mkRat 1600 13), 0, 0]
/-- Rational coefficient vector 102 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow102 : Fin 9 → ℚ := ![2, 0, 0, 1, -2, 0, 0, 0, 0]
/-- Rational coefficient vector 103 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow103 : Fin 9 → ℚ := ![-169, -169, -69, 31, 31, -69, 31, 31, 31]
/-- Rational coefficient vector 104 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow104 : Fin 9 → ℚ := ![2, 0, 0, 0, -1, 0, 0, 0, 0]
/-- Rational coefficient vector 105 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow105 : Fin 9 → ℚ := ![2, 0, 0, 1, -1, -1, 0, 0, 0]
/-- Rational coefficient vector 106 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow106 : Fin 9 → ℚ := ![2, 0, 0, 1, -1, -1, 0, 1, -1]
/-- Rational coefficient vector 107 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow107 : Fin 9 → ℚ := ![-69, -69, -69, 31, 31, -169, 31, 31, 31]
/-- Rational coefficient vector 108 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow108 : Fin 9 → ℚ := ![-69, -69, -69, 131, -69, -169, 31, 31, 31]
/-- Rational coefficient vector 109 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow109 : Fin 9 → ℚ := ![-269, -69, -69, 31, 31, -69, 31, -69, 131]
/-- Rational coefficient vector 110 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow110 : Fin 9 → ℚ := ![-1, -1, 0, 0, 0, -1, 1, 0, 0]
/-- Rational coefficient vector 111 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow111 : Fin 9 → ℚ := ![31, -169, -69, 131, -69, -169, 31, 131, -69]
/-- Rational coefficient vector 112 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow112 : Fin 9 → ℚ := ![69, 69, 69, -31, -31, -31, 69, -131, 69]
/-- Rational coefficient vector 113 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow113 : Fin 9 → ℚ := ![-131, -331, 69, 69, 69, 69, 69, -131, 69]
/-- Rational coefficient vector 114 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow114 : Fin 9 → ℚ := ![-31, -231, -131, 269, 69, 69, -31, -31, -31]
/-- Rational coefficient vector 115 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow115 : Fin 9 → ℚ := ![31, 431, -69, -269, -69, -69, 31, 31, 31]
/-- Rational coefficient vector 116 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow116 : Fin 9 → ℚ := ![0, 0, 0, 0, -1, -1, 1, -1, 1]
/-- Rational coefficient vector 117 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow117 : Fin 9 → ℚ := ![0, 0, 0, -2, 1, -1, 1, -1, 1]
/-- Rational coefficient vector 118 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow118 : Fin 9 → ℚ := ![0, 0, 0, 0, -1, -1, 1, 0, 0]
/-- Rational coefficient vector 119 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow119 : Fin 9 → ℚ := ![231, 231, -69, -269, -69, -69, 31, 31, 31]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 120). -/
noncomputable def coordinateRow120 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 159 1400), (mkRat 107 700), (mkRat 269 1400), (mkRat 269 1400), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 121). -/
noncomputable def coordinateRow121 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 47 300), (mkRat 23 120), (mkRat 23 120), (mkRat 23 120)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 122). -/
noncomputable def coordinateRow122 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 93 800), (mkRat 31 200), (mkRat 19 100), (mkRat 19 100), (mkRat 31 160)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 123). -/
noncomputable def coordinateRow123 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 33 280), (mkRat 107 700), (mkRat 269 1400), (mkRat 269 1400), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 124). -/
noncomputable def coordinateRow124 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 89 2200), (mkRat 89 2200), (mkRat 51 440), (mkRat 169 1100), (mkRat 421 2200), (mkRat 421 2200), (mkRat 421 2200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 125). -/
noncomputable def coordinateRow125 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 1 24), (mkRat 23 200), (mkRat 23 150), (mkRat 23 120), (mkRat 23 120), (mkRat 23 120)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 126). -/
noncomputable def coordinateRow126 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 71 600), (mkRat 23 150), (mkRat 23 120), (mkRat 23 120), (mkRat 23 120)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 127). -/
noncomputable def coordinateRow127 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 3 80), (mkRat 1 25), (mkRat 47 400), (mkRat 61 400), (mkRat 77 400), (mkRat 77 400), (mkRat 77 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 128). -/
noncomputable def coordinateRow128 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 89 2200), (mkRat 51 440), (mkRat 169 1100), (mkRat 421 2200), (mkRat 53 275), (mkRat 53 275)]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow129 : Fin 9 → ℚ := ![(mkRat 217 3), (mkRat 217 3), (mkRat 217 3), -161, -161, -161, (mkRat 217 3), (mkRat 217 3), (mkRat 217 3)]
/-- Rational coefficient vector 130 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow130 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 131 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow131 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3)]
/-- Rational coefficient vector 132 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow132 : Fin 9 → ℚ := ![(mkRat (-700) 3), (mkRat 700 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 133 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow133 : Fin 9 → ℚ := ![0, (mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 134 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow134 : Fin 9 → ℚ := ![(mkRat 207 2), (mkRat 807 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat 207 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2)]
/-- Rational coefficient vector 135 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow135 : Fin 9 → ℚ := ![300, 300, 0, 0, 300, 0, -300, 300, -300]
/-- Rational coefficient vector 136 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow136 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-2200) 3), (mkRat 2200 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 137). -/
noncomputable def coordinateRow137 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 93 800), (mkRat 31 200), (mkRat 19 100), (mkRat 307 1600), (mkRat 307 1600)]
/-- Rational coefficient vector 138 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow138 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 139 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow139 : Fin 9 → ℚ := ![92, (mkRat 1076 3), 92, 92, 92, 92, (mkRat (-1324) 3), (mkRat 1076 3), (mkRat (-524) 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 140). -/
noncomputable def coordinateRow140 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 117 1000), (mkRat 77 500), (mkRat 191 1000), (mkRat 191 1000), (mkRat 191 1000)]
/-- Rational coefficient vector 141 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow141 : Fin 9 → ℚ := ![0, 0, -300, 300, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 142 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow142 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-1600) 3), (mkRat 1600 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 143). -/
noncomputable def coordinateRow143 : Fin 9 → ℚ := ![(mkRat 13 350), (mkRat 13 350), (mkRat 11 280), (mkRat 11 280), (mkRat 33 280), (mkRat 107 700), (mkRat 269 1400), (mkRat 269 1400), (mkRat 269 1400)]
/-- Rational coefficient vector 144 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow144 : Fin 9 → ℚ := ![(mkRat 253 2), (mkRat 253 2), (mkRat 253 2), (mkRat 2959 6), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2), (mkRat (-1441) 6), (mkRat (-1441) 6)]
/-- Rational coefficient vector 145 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow145 : Fin 9 → ℚ := ![-161, (mkRat (-1883) 3), (mkRat 917 3), (mkRat (-1883) 3), -161, -161, -161, (mkRat 917 3), (mkRat 917 3)]
/-- Rational coefficient vector 146 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow146 : Fin 9 → ℚ := ![0, 0, -400, 400, 0, 0, 800, -800, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 147). -/
noncomputable def coordinateRow147 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 97 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 303 2600), (mkRat 2 13), (mkRat 497 2600), (mkRat 5 26), (mkRat 5 26)]
/-- Rational coefficient vector 148 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow148 : Fin 9 → ℚ := ![0, 0, (mkRat 1300 3), (mkRat (-1300) 3), 0, 0, (mkRat (-2600) 3), (mkRat 2600 3), 0]
/-- Rational coefficient vector 149 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow149 : Fin 9 → ℚ := ![0, 0, (mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 150 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow150 : Fin 9 → ℚ := ![(mkRat (-299) 2), (mkRat (-3497) 6), (mkRat 1703 6), (mkRat (-3497) 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat 1703 6)]
/-- Rational coefficient vector 151 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow151 : Fin 9 → ℚ := ![-161, -161, -161, -161, (mkRat 217 3), -161, (mkRat 217 3), (mkRat 217 3), (mkRat 217 3)]
/-- Rational coefficient vector 152 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow152 : Fin 9 → ℚ := ![(mkRat (-403) 3), (mkRat 2197 3), 299, 299, (mkRat (-403) 3), 299, (mkRat (-403) 3), (mkRat (-403) 3), (mkRat (-403) 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 153). -/
noncomputable def coordinateRow153 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 97 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 303 2600), (mkRat 2 13), (mkRat 497 2600), (mkRat 497 2600), (mkRat 503 2600)]
/-- Rational coefficient vector 154 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow154 : Fin 9 → ℚ := ![(mkRat 800 3), (mkRat 800 3), 0, 0, (mkRat 800 3), 0, (mkRat (-800) 3), 0, 0]
/-- Rational coefficient vector 155 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow155 : Fin 9 → ℚ := ![(mkRat (-1300) 3), (mkRat (-1300) 3), 0, 0, (mkRat (-1300) 3), 0, (mkRat 1300 3), (mkRat (-1300) 3), (mkRat 1300 3)]
/-- Rational coefficient vector 156 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow156 : Fin 9 → ℚ := ![(mkRat 917 3), -161, (mkRat 917 3), (mkRat (-1883) 3), (mkRat 917 3), -161, (mkRat (-1883) 3), (mkRat 2317 3), -161]
/-- Rational coefficient vector 157 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow157 : Fin 9 → ℚ := ![(mkRat 917 3), -161, -161, -161, (mkRat 917 3), -161, (mkRat 917 3), -161, -161]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 158). -/
noncomputable def coordinateRow158 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 89 2200), (mkRat 51 440), (mkRat 169 1100), (mkRat 421 2200), (mkRat 421 2200), (mkRat 427 2200)]
/-- Rational coefficient vector 159 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow159 : Fin 9 → ℚ := ![(mkRat (-1441) 6), (mkRat 253 2), (mkRat (-1441) 6), (mkRat 2959 6), (mkRat (-1441) 6), (mkRat 253 2), (mkRat 2959 6), (mkRat (-3641) 6), (mkRat 253 2)]
/-- Rational coefficient vector 160 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow160 : Fin 9 → ℚ := ![262, -138, -138, -138, 262, -138, 262, -138, -138]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 161). -/
noncomputable def coordinateRow161 : Fin 9 → ℚ := ![(mkRat 13 350), (mkRat 13 350), (mkRat 11 280), (mkRat 11 280), (mkRat 81 700), (mkRat 31 200), (mkRat 269 1400), (mkRat 269 1400), (mkRat 269 1400)]
/-- Rational coefficient vector 162 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow162 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 163 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow163 : Fin 9 → ℚ := ![(mkRat (-1400) 3), (mkRat (-1400) 3), 0, 0, (mkRat (-1400) 3), 0, (mkRat 1400 3), 0, 0]
/-- Rational coefficient vector 164 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow164 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-1300) 3), (mkRat 1300 3)]
/-- Rational coefficient vector 165 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow165 : Fin 9 → ℚ := ![(mkRat 1703 6), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-3497) 6), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-3497) 6), (mkRat 1703 6), (mkRat 1703 6)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 166). -/
noncomputable def coordinateRow166 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 3 80), (mkRat 1 25), (mkRat 23 200), (mkRat 31 200), (mkRat 77 400), (mkRat 77 400), (mkRat 77 400)]
/-- Rational coefficient vector 167 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow167 : Fin 9 → ℚ := ![-262, 138, -262, 538, -262, 138, 538, -262, -262]
/-- Rational coefficient vector 168 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow168 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-1100) 3), (mkRat 1100 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 169). -/
noncomputable def coordinateRow169 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 57 500), (mkRat 31 200), (mkRat 193 1000), (mkRat 193 1000), (mkRat 193 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 170). -/
noncomputable def coordinateRow170 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 150), (mkRat 23 120), (mkRat 23 120), (mkRat 39 200)]
/-- Rational coefficient vector 171 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow171 : Fin 9 → ℚ := ![(mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2)]
/-- Rational coefficient vector 172 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow172 : Fin 9 → ℚ := ![(mkRat (-1000) 3), (mkRat (-1000) 3), 0, 0, (mkRat (-1000) 3), 0, (mkRat 1000 3), 0, 0]
/-- Rational coefficient vector 173 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow173 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat 393 2)]
/-- Rational coefficient vector 174 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow174 : Fin 9 → ℚ := ![(mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 3497 6), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 3497 6), (mkRat (-4303) 6), (mkRat 299 2)]
/-- Rational coefficient vector 175 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow175 : Fin 9 → ℚ := ![0, (mkRat (-1300) 3), (mkRat 1300 3), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 176). -/
noncomputable def coordinateRow176 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 117 1000), (mkRat 19 125), (mkRat 193 1000), (mkRat 193 1000), (mkRat 193 1000)]
/-- Rational coefficient vector 177 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow177 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, -300, 300]
/-- Rational coefficient vector 178 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow178 : Fin 9 → ℚ := ![(mkRat 655 3), (mkRat 655 3), -115, (mkRat (-1345) 3), (mkRat 655 3), -115, (mkRat (-1345) 3), (mkRat 1655 3), -115]
/-- Rational coefficient vector 179 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow179 : Fin 9 → ℚ := ![0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 180 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow180 : Fin 9 → ℚ := ![0, (mkRat (-1400) 3), 0, (mkRat 1400 3), 0, 0, (mkRat 2800 3), (mkRat (-2800) 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 181). -/
noncomputable def coordinateRow181 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 150), (mkRat 23 120), (mkRat 29 150), (mkRat 29 150)]
/-- Rational coefficient vector 182 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow182 : Fin 9 → ℚ := ![(mkRat 655 3), -115, -115, -115, (mkRat 655 3), -115, (mkRat 655 3), -115, -115]
/-- Rational coefficient vector 183 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow183 : Fin 9 → ℚ := ![0, 300, 0, -300, 0, 0, -600, 600, 0]
/-- Rational coefficient vector 184 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow184 : Fin 9 → ℚ := ![-115, -115, -115, (mkRat (-1345) 3), -115, -115, -115, (mkRat 655 3), (mkRat 655 3)]
/-- Rational coefficient vector 185 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow185 : Fin 9 → ℚ := ![(mkRat (-917) 3), (mkRat (-917) 3), 161, (mkRat 1883 3), (mkRat (-917) 3), 161, (mkRat 1883 3), (mkRat (-917) 3), (mkRat (-917) 3)]
/-- Rational coefficient vector 186 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow186 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2)]
/-- Rational coefficient vector 187 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow187 : Fin 9 → ℚ := ![-300, -300, 0, 0, -300, 0, 300, -300, 300]
/-- Rational coefficient vector 188 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow188 : Fin 9 → ℚ := ![-1, -1, 0, 0, -1, 0, 1, -1, 1]
/-- Rational coefficient vector 189 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow189 : Fin 9 → ℚ := ![-69, -269, 131, -269, -69, -69, -69, 131, 131]
/-- Rational coefficient vector 190 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow190 : Fin 9 → ℚ := ![69, 269, 69, 69, 69, 69, -331, 269, -131]
/-- Rational coefficient vector 191 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow191 : Fin 9 → ℚ := ![-31, 169, 69, 69, -31, 69, -31, -31, -31]
/-- Rational coefficient vector 192 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow192 : Fin 9 → ℚ := ![0, 0, 1, -1, 0, 0, -2, 2, 0]
/-- Rational coefficient vector 193 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow193 : Fin 9 → ℚ := ![-1, -1, 0, 0, -1, 0, 1, 0, 0]
/-- Rational coefficient vector 194 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow194 : Fin 9 → ℚ := ![-131, 69, -131, 269, -131, 69, 269, -331, 69]
/-- Rational coefficient vector 195 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow195 : Fin 9 → ℚ := ![-131, 69, -131, 269, -131, 69, 269, -131, -131]
/-- Rational coefficient vector 196 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow196 : Fin 9 → ℚ := ![131, 131, -69, -269, 131, -69, -269, 331, -69]
/-- Rational coefficient vector 197 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow197 : Fin 9 → ℚ := ![-131, -131, 69, 269, -131, 69, 269, -131, -131]
/-- Rational coefficient vector 198 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow198 : Fin 9 → ℚ := ![0, 1, 0, -1, 0, 0, -2, 2, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 199). -/
noncomputable def coordinateRow199 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 107 700), (mkRat 269 1400), (mkRat 269 1400), (mkRat 159 700)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 200). -/
noncomputable def coordinateRow200 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 47 300), (mkRat 23 120), (mkRat 23 120), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 201). -/
noncomputable def coordinateRow201 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 200), (mkRat 19 100), (mkRat 31 160), (mkRat 183 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 202). -/
noncomputable def coordinateRow202 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 107 700), (mkRat 269 1400), (mkRat 269 1400), (mkRat 81 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 203). -/
noncomputable def coordinateRow203 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 1 24), (mkRat 23 300), (mkRat 23 150), (mkRat 23 120), (mkRat 23 120), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 204). -/
noncomputable def coordinateRow204 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 1 25), (mkRat 1 25), (mkRat 31 400), (mkRat 61 400), (mkRat 77 400), (mkRat 77 400), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 205). -/
noncomputable def coordinateRow205 : Fin 9 → ℚ := ![(mkRat 13 350), (mkRat 13 350), (mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 107 700), (mkRat 269 1400), (mkRat 269 1400), (mkRat 81 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 206). -/
noncomputable def coordinateRow206 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 200), (mkRat 19 100), (mkRat 19 100), (mkRat 93 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 207). -/
noncomputable def coordinateRow207 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 150), (mkRat 23 120), (mkRat 23 120), (mkRat 7 30)]
/-- Rational coefficient vector 208 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow208 : Fin 9 → ℚ := ![(mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2)]
/-- Rational coefficient vector 209 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow209 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3), 0]
/-- Rational coefficient vector 210 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow210 : Fin 9 → ℚ := ![0, 0, 800, 0, -400, 0, 0, 0, 0]
/-- Rational coefficient vector 211 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow211 : Fin 9 → ℚ := ![0, (mkRat (-1400) 3), (mkRat (-1400) 3), 0, (mkRat 1400 3), 0, 0, 0, 0]
/-- Rational coefficient vector 212 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow212 : Fin 9 → ℚ := ![92, 92, (mkRat 1076 3), 92, 92, 92, (mkRat (-524) 3), (mkRat (-524) 3), 92]
/-- Rational coefficient vector 213 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow213 : Fin 9 → ℚ := ![93, 93, -207, -207, -207, -207, 93, 93, 93]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 214). -/
noncomputable def coordinateRow214 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 13 175), (mkRat 107 700), (mkRat 269 1400), (mkRat 269 1400), (mkRat 81 350)]
/-- Rational coefficient vector 215 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow215 : Fin 9 → ℚ := ![0, -400, 400, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 216 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow216 : Fin 9 → ℚ := ![0, (mkRat 700 3), (mkRat 700 3), 0, (mkRat (-700) 3), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 217). -/
noncomputable def coordinateRow217 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 1 25), (mkRat 1 25), (mkRat 23 300), (mkRat 23 150), (mkRat 23 120), (mkRat 23 120), (mkRat 23 100)]
/-- Rational coefficient vector 218 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow218 : Fin 9 → ℚ := ![(mkRat 217 3), (mkRat 217 3), -161, -161, -161, -161, (mkRat 217 3), (mkRat 217 3), (mkRat 217 3)]
/-- Rational coefficient vector 219 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow219 : Fin 9 → ℚ := ![(mkRat 524 3), -92, -92, -92, (mkRat 524 3), -92, -92, -92, (mkRat 524 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 220). -/
noncomputable def coordinateRow220 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 89 2200), (mkRat 43 550), (mkRat 169 1100), (mkRat 421 2200), (mkRat 421 2200), (mkRat 51 220)]
/-- Rational coefficient vector 221 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow221 : Fin 9 → ℚ := ![0, 0, 300, 300, -300, 0, 0, 0, 0]
/-- Rational coefficient vector 222 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow222 : Fin 9 → ℚ := ![0, 0, (mkRat (-2200) 3), 0, (mkRat 1100 3), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 223). -/
noncomputable def coordinateRow223 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 150), (mkRat 23 120), (mkRat 39 200), (mkRat 23 100)]
/-- Rational coefficient vector 224 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow224 : Fin 9 → ℚ := ![92, 92, (mkRat 1076 3), 92, 92, 92, (mkRat (-1324) 3), 92, 92]
/-- Rational coefficient vector 225 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow225 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 226 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow226 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 227 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow227 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 228). -/
noncomputable def coordinateRow228 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 31 200), (mkRat 193 1000), (mkRat 193 1000), (mkRat 231 1000)]
/-- Rational coefficient vector 229 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow229 : Fin 9 → ℚ := ![0, 0, 300, 0, 0, 300, -300, 0, 0]
/-- Rational coefficient vector 230 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow230 : Fin 9 → ℚ := ![-115, -115, (mkRat (-1345) 3), -115, -115, -115, (mkRat 1655 3), -115, -115]
/-- Rational coefficient vector 231 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow231 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, -300, 300, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 29 (vector 232). -/
noncomputable def coordinateRow232 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 79 1000), (mkRat 19 125), (mkRat 193 1000), (mkRat 193 1000), (mkRat 231 1000)]
/-- Rational coefficient vector 233 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow233 : Fin 9 → ℚ := ![(mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2)]
/-- Rational coefficient vector 234 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow234 : Fin 9 → ℚ := ![-115, -115, -115, -115, -115, (mkRat 655 3), (mkRat 655 3), -115, -115]
/-- Rational coefficient vector 235 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow235 : Fin 9 → ℚ := ![0, 0, (mkRat (-1000) 3), 0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0]
/-- Rational coefficient vector 236 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow236 : Fin 9 → ℚ := ![0, 0, (mkRat (-1000) 3), (mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0, 0]
/-- Rational coefficient vector 237 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow237 : Fin 9 → ℚ := ![-69, -69, -269, -69, -69, -69, 331, -69, -69]
/-- Rational coefficient vector 238 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow238 : Fin 9 → ℚ := ![0, 1, 1, 0, -1, 0, 0, 0, 0]
/-- Rational coefficient vector 239 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow239 : Fin 9 → ℚ := ![-69, -69, -269, -69, -69, -69, 131, 131, -69]
/-- Rational coefficient vector 240 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow240 : Fin 9 → ℚ := ![0, 0, -1, 0, 0, -1, 1, 0, 0]
/-- Rational coefficient vector 241 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow241 : Fin 9 → ℚ := ![0, -1, 0, 0, 1, 1, -1, 0, 0]
/-- Rational coefficient vector 242 for linear forms on the atom exponents in the 9-atom cover, part 29. -/
noncomputable def coordinateRow242 : Fin 9 → ℚ := ![-131, 69, -131, 69, -131, -131, 269, 69, -131]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex0 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow15, coordinateRow16, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex1 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow18, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, ![(mkRat 3200 13), (mkRat 3200 13), 0, (mkRat 3200 13), (mkRat (-6400) 13), 0, 0, 0, 0], coordinateRow19, ![(mkRat (-2760) 13), (mkRat (-2760) 13), (mkRat (-2760) 13), (mkRat 1240 13), (mkRat (-2760) 13), (mkRat (-2760) 13), (mkRat 1240 13), (mkRat 1240 13), (mkRat 1240 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex2 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow7, coordinateRow20, coordinateRow21],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow22, coordinateRow23, ![-312, -312, (mkRat (-1656) 13), (mkRat 3144 13), (mkRat (-1656) 13), (mkRat (-1656) 13), (mkRat 744 13), (mkRat 744 13), (mkRat 744 13)], coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex3 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow7, coordinateRow8, coordinateRow21],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow22, coordinateRow16, ![520, 520, (mkRat 2760 13), (mkRat (-5240) 13), (mkRat 2760 13), (mkRat 2760 13), (mkRat (-1240) 13), (mkRat (-1240) 13), (mkRat (-1240) 13)], ![-390, -390, (mkRat (-2070) 13), (mkRat 930 13), (mkRat 930 13), (mkRat (-2070) 13), (mkRat 930 13), (mkRat 930 13), (mkRat 930 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex4 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow18, coordinateRow8, coordinateRow21],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow25, coordinateRow19, ![(mkRat 1240 13), (mkRat 1240 13), (mkRat (-2760) 13), (mkRat 5240 13), (mkRat (-10760) 13), (mkRat (-2760) 13), (mkRat 1240 13), (mkRat 1240 13), (mkRat 1240 13)], ![(mkRat (-3000) 13), (mkRat (-3000) 13), 0, (mkRat (-3000) 13), (mkRat 6000 13), 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex5 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow18, coordinateRow26, coordinateRow21],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow25, ![(mkRat 3800 13), (mkRat 3800 13), 0, 0, (mkRat (-3800) 13), 0, 0, 0, 0], ![(mkRat (-868) 13), (mkRat (-868) 13), (mkRat 1932 13), (mkRat (-3668) 13), (mkRat 7532 13), (mkRat 1932 13), (mkRat (-868) 13), (mkRat (-868) 13), (mkRat (-868) 13)], ![(mkRat (-2070) 13), (mkRat (-2070) 13), (mkRat (-2070) 13), (mkRat 930 13), (mkRat (-2070) 13), (mkRat (-2070) 13), (mkRat 930 13), (mkRat 930 13), (mkRat 930 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex6 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow18, coordinateRow27, coordinateRow28],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow29, coordinateRow13, coordinateRow30, coordinateRow31, ![538, 138, 138, 138, -262, 138, -62, -62, -62], coordinateRow32], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex7 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow18, coordinateRow8, coordinateRow28],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow29, coordinateRow13, coordinateRow30, ![(mkRat 10222 13), (mkRat 2622 13), (mkRat 2622 13), (mkRat (-1178) 13), (mkRat (-1178) 13), (mkRat 2622 13), (mkRat (-1178) 13), (mkRat (-1178) 13), (mkRat (-1178) 13)], ![(mkRat (-10760) 13), (mkRat (-2760) 13), (mkRat (-2760) 13), (mkRat (-2760) 13), (mkRat 5240 13), (mkRat (-2760) 13), (mkRat 1240 13), (mkRat 1240 13), (mkRat 1240 13)], coordinateRow33], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex8 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow7, coordinateRow8, coordinateRow28],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow29, coordinateRow13, coordinateRow15, ![(mkRat (-9146) 13), (mkRat (-2346) 13), (mkRat (-2346) 13), (mkRat 1054 13), (mkRat 1054 13), (mkRat (-2346) 13), (mkRat 1054 13), (mkRat 1054 13), (mkRat 1054 13)], coordinateRow17, coordinateRow33], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex9 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow34, coordinateRow7, coordinateRow20, coordinateRow21],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow35, coordinateRow13, coordinateRow36, coordinateRow23, coordinateRow37, coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex10 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow34, coordinateRow7, coordinateRow8, coordinateRow21],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow35, coordinateRow13, coordinateRow36, coordinateRow38, coordinateRow39, coordinateRow40], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex11 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow34, coordinateRow7, coordinateRow8, coordinateRow28],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow35, coordinateRow13, ![-234, -234, (mkRat (-1242) 13), (mkRat 558 13), (mkRat 558 13), (mkRat (-1242) 13), (mkRat 558 13), (mkRat 558 13), (mkRat 558 13)], coordinateRow38, coordinateRow17, coordinateRow33], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex12 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow41, coordinateRow6, coordinateRow18, coordinateRow27, coordinateRow28],
       ![coordinateRow9, coordinateRow10, coordinateRow42, coordinateRow13, coordinateRow43, coordinateRow30, coordinateRow31, coordinateRow44, coordinateRow32], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex13 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow41, coordinateRow6, coordinateRow18, coordinateRow8, coordinateRow28],
       ![coordinateRow9, coordinateRow10, coordinateRow42, coordinateRow13, coordinateRow43, coordinateRow30, coordinateRow45, coordinateRow46, coordinateRow47], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex14 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow41, coordinateRow6, coordinateRow7, coordinateRow8, coordinateRow28],
       ![coordinateRow9, coordinateRow10, coordinateRow42, coordinateRow13, coordinateRow43, ![(mkRat (-992) 13), 416, (mkRat 2208 13), (mkRat (-4192) 13), (mkRat 2208 13), 416, (mkRat (-992) 13), (mkRat (-992) 13), (mkRat (-992) 13)], ![(mkRat (-2346) 13), (mkRat (-2346) 13), (mkRat (-2346) 13), (mkRat 4454 13), (mkRat (-2346) 13), -442, (mkRat 1054 13), (mkRat 1054 13), (mkRat 1054 13)], coordinateRow17, coordinateRow47], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex15 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow41, coordinateRow48, coordinateRow7, coordinateRow8, coordinateRow28],
       ![coordinateRow9, coordinateRow10, coordinateRow42, coordinateRow13, coordinateRow49, ![62, -338, -138, 262, -138, -338, 62, 62, 62], coordinateRow38, coordinateRow17, coordinateRow47], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex16 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow50, coordinateRow34, coordinateRow7, coordinateRow20, coordinateRow21],
       ![coordinateRow9, coordinateRow10, coordinateRow51, coordinateRow13, coordinateRow52, coordinateRow53, coordinateRow23, coordinateRow37, coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex17 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow50, coordinateRow34, coordinateRow7, coordinateRow8, coordinateRow21],
       ![coordinateRow9, coordinateRow10, coordinateRow51, coordinateRow13, coordinateRow52, coordinateRow53, coordinateRow38, coordinateRow39, coordinateRow40], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex18 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow50, coordinateRow34, coordinateRow7, coordinateRow8, coordinateRow28],
       ![coordinateRow9, coordinateRow10, coordinateRow51, coordinateRow13, coordinateRow52, ![(mkRat (-3600) 13), 0, 0, (mkRat (-1800) 13), (mkRat 1800 13), (mkRat 1800 13), 0, 0, 0], coordinateRow38, coordinateRow17, coordinateRow33], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex19 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow50, coordinateRow48, coordinateRow7, coordinateRow8, coordinateRow28],
       ![coordinateRow9, coordinateRow10, coordinateRow51, coordinateRow13, coordinateRow54, ![400, 0, 0, 200, -200, -200, 0, 0, 0], coordinateRow38, coordinateRow17, coordinateRow47], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex20 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow41, coordinateRow6, coordinateRow55, coordinateRow18, coordinateRow27, coordinateRow28],
       ![coordinateRow9, coordinateRow56, coordinateRow13, coordinateRow57, coordinateRow30, coordinateRow58, coordinateRow31, coordinateRow44, coordinateRow32], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex21 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow41, coordinateRow6, coordinateRow55, coordinateRow18, coordinateRow8, coordinateRow28],
       ![coordinateRow9, coordinateRow56, coordinateRow13, coordinateRow57, coordinateRow30, coordinateRow58, coordinateRow45, coordinateRow46, coordinateRow47], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex22 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow41, coordinateRow6, coordinateRow55, coordinateRow59, coordinateRow8, coordinateRow28],
       ![coordinateRow9, coordinateRow56, coordinateRow13, coordinateRow57, coordinateRow30, ![(mkRat 6456 13), (mkRat 1656 13), (mkRat 1656 13), (mkRat (-744) 13), (mkRat (-744) 13), (mkRat 1656 13), (mkRat (-744) 13), (mkRat 1656 13), (mkRat (-3144) 13)], ![-138, -138, -138, 262, -138, -338, 62, 62, 62], coordinateRow17, coordinateRow47], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex23 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow41, coordinateRow6, coordinateRow7, coordinateRow59, coordinateRow8, coordinateRow28],
       ![coordinateRow9, coordinateRow56, coordinateRow13, coordinateRow57, ![416, 416, (mkRat 2208 13), (mkRat (-992) 13), (mkRat (-992) 13), (mkRat 2208 13), (mkRat (-992) 13), (mkRat 2208 13), (mkRat (-4192) 13)], ![(mkRat (-9146) 13), (mkRat (-2346) 13), (mkRat (-2346) 13), (mkRat 1054 13), (mkRat 1054 13), (mkRat (-2346) 13), (mkRat 1054 13), (mkRat (-2346) 13), (mkRat 4454 13)], coordinateRow60, coordinateRow17, coordinateRow47], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex24 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow41, coordinateRow48, coordinateRow7, coordinateRow59, coordinateRow8, coordinateRow28],
       ![coordinateRow9, coordinateRow56, coordinateRow13, coordinateRow49, ![-338, -338, -138, 62, 62, -138, 62, -138, 262], coordinateRow38, coordinateRow60, coordinateRow17, coordinateRow47], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex25 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow50, coordinateRow34, coordinateRow7, coordinateRow59, coordinateRow8, coordinateRow21],
       ![coordinateRow9, coordinateRow61, coordinateRow13, coordinateRow62, coordinateRow53, coordinateRow38, coordinateRow63, ![520, 520, (mkRat 2760 13), (mkRat (-5240) 13), (mkRat (-1240) 13), 520, (mkRat (-1240) 13), (mkRat (-5240) 13), (mkRat 2760 13)], ![-390, -390, (mkRat (-2070) 13), (mkRat 930 13), (mkRat 3930 13), -390, (mkRat 930 13), (mkRat 3930 13), (mkRat (-2070) 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex26 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow50, coordinateRow34, coordinateRow7, coordinateRow59, coordinateRow64, coordinateRow21],
       ![coordinateRow9, coordinateRow61, coordinateRow13, coordinateRow62, coordinateRow53, coordinateRow38, coordinateRow65, ![-208, -208, (mkRat (-1104) 13), (mkRat 2096 13), (mkRat 496 13), -208, (mkRat 496 13), (mkRat 2096 13), (mkRat (-1104) 13)], coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex27 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow50, coordinateRow34, coordinateRow7, coordinateRow20, coordinateRow64, coordinateRow21],
       ![coordinateRow9, coordinateRow61, coordinateRow13, coordinateRow62, coordinateRow53, coordinateRow23, coordinateRow37, ![(mkRat 496 13), -208, (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13), -208, (mkRat 496 13), (mkRat 2096 13), (mkRat (-1104) 13)], coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex28 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow50, coordinateRow34, coordinateRow7, coordinateRow59, coordinateRow8, coordinateRow28],
       ![coordinateRow9, coordinateRow61, coordinateRow13, coordinateRow62, ![-234, -234, (mkRat (-1242) 13), (mkRat 558 13), (mkRat 558 13), (mkRat (-1242) 13), (mkRat 558 13), (mkRat 2358 13), (mkRat (-1242) 13)], coordinateRow38, coordinateRow63, coordinateRow17, ![364, 364, (mkRat 1932 13), (mkRat (-868) 13), (mkRat (-3668) 13), 364, (mkRat (-868) 13), (mkRat (-3668) 13), (mkRat 1932 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex29 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow50, coordinateRow48, coordinateRow7, coordinateRow59, coordinateRow8, coordinateRow28],
       ![coordinateRow9, coordinateRow61, coordinateRow13, coordinateRow54, ![338, 338, 138, -62, -62, 138, -62, -262, 138], coordinateRow38, coordinateRow63, coordinateRow17, coordinateRow47], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex30 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow2, coordinateRow67, coordinateRow3, coordinateRow4, coordinateRow68, coordinateRow5, coordinateRow69],
       ![coordinateRow70, coordinateRow71, coordinateRow11, coordinateRow72, coordinateRow12, coordinateRow13, coordinateRow73, ![(mkRat 1441 13), (mkRat 3641 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-759) 13)], ![(mkRat (-1834) 13), (mkRat (-4634) 13), (mkRat 966 13), (mkRat 6566 13), (mkRat 966 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat (-1834) 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex31 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow2, coordinateRow67, coordinateRow3, coordinateRow4, coordinateRow68, coordinateRow5, coordinateRow20],
       ![coordinateRow70, coordinateRow71, coordinateRow11, coordinateRow72, coordinateRow12, coordinateRow13, coordinateRow74, ![0, 0, 0, (mkRat 4400 13), 0, 0, (mkRat (-2200) 13), (mkRat 2200 13), (mkRat (-2200) 13)], ![(mkRat 1572 13), (mkRat 3972 13), (mkRat (-828) 13), (mkRat (-5628) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat 1572 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex32 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow2, coordinateRow67, coordinateRow3, coordinateRow4, coordinateRow75, coordinateRow68, coordinateRow69],
       ![coordinateRow70, coordinateRow71, coordinateRow11, coordinateRow72, coordinateRow12, coordinateRow76, coordinateRow77, coordinateRow73, ![0, 0, 0, (mkRat 5600 13), 0, 0, (mkRat (-2800) 13), (mkRat 2800 13), (mkRat (-2800) 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex33 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow2, coordinateRow67, coordinateRow3, coordinateRow4, coordinateRow75, coordinateRow34, coordinateRow68],
       ![coordinateRow70, coordinateRow71, coordinateRow11, coordinateRow72, coordinateRow78, coordinateRow76, coordinateRow77, coordinateRow79, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex34 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow2, coordinateRow67, coordinateRow3, coordinateRow4, coordinateRow34, coordinateRow68, coordinateRow20],
       ![coordinateRow70, coordinateRow71, coordinateRow11, coordinateRow72, coordinateRow78, coordinateRow13, coordinateRow79, coordinateRow74, coordinateRow81], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex35 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow2, coordinateRow67, coordinateRow4, coordinateRow82, coordinateRow34, coordinateRow68, coordinateRow20],
       ![coordinateRow70, coordinateRow71, coordinateRow11, coordinateRow83, coordinateRow13, coordinateRow84, coordinateRow53, coordinateRow74, coordinateRow81], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex36 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow2, coordinateRow67, coordinateRow4, coordinateRow82, coordinateRow34, coordinateRow20, coordinateRow21],
       ![coordinateRow70, coordinateRow71, coordinateRow11, coordinateRow83, coordinateRow13, ![(mkRat (-5958) 13), (mkRat (-2358) 13), (mkRat 1242 13), (mkRat (-2358) 13), 234, (mkRat (-558) 13), 234, (mkRat (-4158) 13), 234], coordinateRow53, coordinateRow85, coordinateRow86], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex37 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow2, coordinateRow67, coordinateRow4, coordinateRow75, coordinateRow82, coordinateRow34, coordinateRow68],
       ![coordinateRow70, coordinateRow71, coordinateRow11, coordinateRow83, coordinateRow76, coordinateRow77, coordinateRow84, coordinateRow53, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex38 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow2, coordinateRow67, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow20, coordinateRow21],
       ![coordinateRow70, coordinateRow71, coordinateRow11, coordinateRow87, coordinateRow12, coordinateRow13, ![(mkRat 7282 13), (mkRat 2882 13), (mkRat (-1518) 13), (mkRat 2882 13), (mkRat (-1518) 13), (mkRat (-1518) 13), -286, (mkRat 5082 13), -286], ![(mkRat (-10344) 13), (mkRat (-744) 13), (mkRat 1656 13), (mkRat (-3144) 13), (mkRat 1656 13), (mkRat 1656 13), 312, (mkRat (-5544) 13), 312], coordinateRow86], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex39 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow2, coordinateRow67, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow26, coordinateRow21],
       ![coordinateRow70, coordinateRow71, coordinateRow11, coordinateRow87, coordinateRow12, coordinateRow13, coordinateRow25, ![(mkRat 12068 13), (mkRat 868 13), (mkRat (-1932) 13), (mkRat 3668 13), (mkRat (-1932) 13), (mkRat (-1932) 13), -364, (mkRat 6468 13), -364], ![(mkRat (-7965) 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat (-4965) 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 4035 13), (mkRat (-4965) 13), (mkRat 4035 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex40 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow2, coordinateRow67, coordinateRow3, coordinateRow4, coordinateRow34, coordinateRow20, coordinateRow21],
       ![coordinateRow70, coordinateRow71, coordinateRow11, coordinateRow87, ![(mkRat 5296 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat 2096 13), -208, (mkRat 496 13), -208, (mkRat 3696 13), -208], coordinateRow13, ![(mkRat (-5958) 13), (mkRat (-2358) 13), (mkRat 1242 13), (mkRat (-2358) 13), (mkRat 1242 13), (mkRat 1242 13), 234, (mkRat (-4158) 13), 234], coordinateRow85, coordinateRow86], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex41 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow2, coordinateRow4, coordinateRow50, coordinateRow82, coordinateRow34, coordinateRow68, coordinateRow20],
       ![coordinateRow70, coordinateRow71, coordinateRow88, coordinateRow13, coordinateRow89, coordinateRow90, coordinateRow53, coordinateRow74, coordinateRow81], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex42 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow2, coordinateRow4, coordinateRow50, coordinateRow82, coordinateRow34, coordinateRow20, coordinateRow21],
       ![coordinateRow70, coordinateRow71, coordinateRow88, coordinateRow13, coordinateRow89, coordinateRow91, coordinateRow53, coordinateRow85, coordinateRow86], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex43 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow2, coordinateRow4, coordinateRow75, coordinateRow50, coordinateRow82, coordinateRow34, coordinateRow68],
       ![coordinateRow70, coordinateRow71, coordinateRow88, coordinateRow76, coordinateRow77, coordinateRow89, coordinateRow90, coordinateRow53, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex44 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow20, coordinateRow21],
       ![coordinateRow70, coordinateRow92, coordinateRow93, coordinateRow11, coordinateRow12, coordinateRow13, ![(mkRat (-7282) 13), (mkRat (-2882) 13), (mkRat 1518 13), (mkRat (-2882) 13), (mkRat 10318 13), (mkRat 1518 13), (mkRat (-682) 13), (mkRat (-682) 13), (mkRat (-682) 13)], ![(mkRat 5544 13), (mkRat 5544 13), (mkRat (-1656) 13), (mkRat 3144 13), (mkRat (-11256) 13), (mkRat (-1656) 13), (mkRat 744 13), (mkRat 744 13), (mkRat 744 13)], coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex45 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow26, coordinateRow21],
       ![coordinateRow70, coordinateRow92, coordinateRow93, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow25, ![(mkRat (-6468) 13), (mkRat (-6468) 13), (mkRat 1932 13), (mkRat (-3668) 13), (mkRat 13132 13), (mkRat 1932 13), (mkRat (-868) 13), (mkRat (-868) 13), (mkRat (-868) 13)], ![(mkRat 6930 13), (mkRat 6930 13), (mkRat (-2070) 13), (mkRat 930 13), (mkRat (-11070) 13), (mkRat (-2070) 13), (mkRat 930 13), (mkRat 930 13), (mkRat 930 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex46 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow34, coordinateRow20, coordinateRow21],
       ![coordinateRow70, coordinateRow92, coordinateRow93, coordinateRow11, ![(mkRat (-5296) 13), (mkRat (-2096) 13), (mkRat 1104 13), (mkRat (-2096) 13), (mkRat 5904 13), 208, (mkRat (-496) 13), (mkRat (-496) 13), (mkRat (-496) 13)], coordinateRow13, ![(mkRat 5958 13), (mkRat 2358 13), (mkRat (-1242) 13), (mkRat 2358 13), (mkRat (-8442) 13), (mkRat (-1242) 13), (mkRat 558 13), (mkRat 558 13), (mkRat 558 13)], coordinateRow85, coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex47 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow50, coordinateRow34, coordinateRow20, coordinateRow21],
       ![coordinateRow70, coordinateRow92, coordinateRow93, ![(mkRat (-4634) 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 5166 13), 182, (mkRat (-434) 13), (mkRat (-1834) 13), (mkRat 966 13)], coordinateRow13, ![(mkRat 5296 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-5904) 13), -208, (mkRat 496 13), (mkRat 496 13), (mkRat 496 13)], coordinateRow53, coordinateRow85, coordinateRow24], 0, []⟩

end LeanGoldbach.CubeRootNinePolytopePart29
