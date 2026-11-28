/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootNinePolytopePart51

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 0). -/
noncomputable def coordinateRow0 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 93 800), (mkRat 31 200), (mkRat 19 100), (mkRat 19 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 1). -/
noncomputable def coordinateRow1 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 71 600), (mkRat 23 150), (mkRat 23 120), (mkRat 23 120)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 2). -/
noncomputable def coordinateRow2 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 29 150), (mkRat 29 150)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 3). -/
noncomputable def coordinateRow3 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 120), (mkRat 39 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 4). -/
noncomputable def coordinateRow4 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 11 140), (mkRat 159 1400), (mkRat 159 1400), (mkRat 107 700), (mkRat 269 1400), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 5). -/
noncomputable def coordinateRow5 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 1 24), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 120), (mkRat 23 120)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 6). -/
noncomputable def coordinateRow6 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 1 25), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 61 400), (mkRat 77 400), (mkRat 77 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 7). -/
noncomputable def coordinateRow7 : Fin 9 → ℚ := ![(mkRat 13 350), (mkRat 11 280), (mkRat 107 1400), (mkRat 11 140), (mkRat 81 700), (mkRat 81 700), (mkRat 107 700), (mkRat 269 1400), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 8). -/
noncomputable def coordinateRow8 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 31 800), (mkRat 61 800), (mkRat 31 400), (mkRat 23 200), (mkRat 93 800), (mkRat 123 800), (mkRat 77 400), (mkRat 77 400)]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow9 : Fin 9 → ℚ := ![-92, -92, (mkRat 524 3), -92, (mkRat 524 3), -92, (mkRat 524 3), -92, -92]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow10 : Fin 9 → ℚ := ![300, 0, 0, 0, 0, 300, -300, 0, 0]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow11 : Fin 9 → ℚ := ![393, -207, -207, -207, 393, -207, -207, 393, -207]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow12 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, -300, 300]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow13 : Fin 9 → ℚ := ![(mkRat 700 3), 0, 0, (mkRat 700 3), (mkRat (-700) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow14 : Fin 9 → ℚ := ![300, 300, -300, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 15 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow15 : Fin 9 → ℚ := ![-800, 0, 800, -400, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 16 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow16 : Fin 9 → ℚ := ![-800, 0, 0, 0, -800, 0, 800, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 17). -/
noncomputable def coordinateRow17 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 43 1100), (mkRat 169 2200), (mkRat 169 2200), (mkRat 63 550), (mkRat 51 440), (mkRat 169 1100), (mkRat 53 275), (mkRat 53 275)]
/-- Rational coefficient vector 18 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow18 : Fin 9 → ℚ := ![-400, 0, 400, 0, 400, 0, -400, 0, 0]
/-- Rational coefficient vector 19 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow19 : Fin 9 → ℚ := ![(mkRat (-2200) 3), 0, (mkRat 2200 3), (mkRat (-2200) 3), (mkRat (-2200) 3), 0, (mkRat 2200 3), 0, 0]
/-- Rational coefficient vector 20 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow20 : Fin 9 → ℚ := ![0, 0, -800, 800, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 21). -/
noncomputable def coordinateRow21 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 89 2200), (mkRat 83 1100), (mkRat 43 550), (mkRat 51 440), (mkRat 51 440), (mkRat 169 1100), (mkRat 421 2200), (mkRat 421 2200)]
/-- Rational coefficient vector 22 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow22 : Fin 9 → ℚ := ![-300, 300, 300, -300, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 23 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow23 : Fin 9 → ℚ := ![(mkRat 2200 3), 0, (mkRat (-2200) 3), (mkRat 1100 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 24 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow24 : Fin 9 → ℚ := ![(mkRat (-1400) 3), 0, (mkRat 1400 3), 0, (mkRat 1400 3), 0, (mkRat (-1400) 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 25). -/
noncomputable def coordinateRow25 : Fin 9 → ℚ := ![(mkRat 53 1400), (mkRat 11 280), (mkRat 53 700), (mkRat 27 350), (mkRat 23 200), (mkRat 163 1400), (mkRat 27 175), (mkRat 269 1400), (mkRat 269 1400)]
/-- Rational coefficient vector 26 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow26 : Fin 9 → ℚ := ![(mkRat 1100 3), 0, (mkRat (-1100) 3), (mkRat 1100 3), (mkRat 1100 3), 0, (mkRat (-1100) 3), 0, 0]
/-- Rational coefficient vector 27 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow27 : Fin 9 → ℚ := ![-1600, 0, 800, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 28 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow28 : Fin 9 → ℚ := ![700, 0, -700, 0, -700, 0, 700, 0, 0]
/-- Rational coefficient vector 29 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow29 : Fin 9 → ℚ := ![0, 300, 0, 0, 300, 0, -300, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 30). -/
noncomputable def coordinateRow30 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 151 3800), (mkRat 29 380), (mkRat 29 380), (mkRat 87 760), (mkRat 441 3800), (mkRat 293 1900), (mkRat 731 3800), (mkRat 731 3800)]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow31 : Fin 9 → ℚ := ![(mkRat (-4400) 3), 0, (mkRat 2200 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 32 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow32 : Fin 9 → ℚ := ![0, 0, -700, 700, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 33). -/
noncomputable def coordinateRow33 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 107 1400), (mkRat 107 1400), (mkRat 159 1400), (mkRat 81 700), (mkRat 31 200), (mkRat 269 1400), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 34). -/
noncomputable def coordinateRow34 : Fin 9 → ℚ := ![(mkRat 131 3400), (mkRat 131 3400), (mkRat 131 1700), (mkRat 131 1700), (mkRat 387 3400), (mkRat 393 3400), (mkRat 131 850), (mkRat 131 680), (mkRat 131 680)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 35). -/
noncomputable def coordinateRow35 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 29 760), (mkRat 29 380), (mkRat 37 475), (mkRat 87 760), (mkRat 441 3800), (mkRat 293 1900), (mkRat 731 3800), (mkRat 731 3800)]
/-- Rational coefficient vector 36 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow36 : Fin 9 → ℚ := ![(mkRat 700 3), (mkRat 700 3), 0, (mkRat 700 3), 0, 0, (mkRat (-700) 3), 0, 0]
/-- Rational coefficient vector 37 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow37 : Fin 9 → ℚ := ![(mkRat 1400 3), (mkRat 1400 3), (mkRat (-1400) 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 38 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow38 : Fin 9 → ℚ := ![(mkRat 1900 3), (mkRat (-1900) 3), (mkRat (-1900) 3), (mkRat 1900 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 39 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow39 : Fin 9 → ℚ := ![-800, 800, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 40 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow40 : Fin 9 → ℚ := ![(mkRat (-2200) 3), (mkRat 2200 3), (mkRat 2200 3), (mkRat (-2200) 3), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 41). -/
noncomputable def coordinateRow41 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 121 1600), (mkRat 31 400), (mkRat 183 1600), (mkRat 93 800), (mkRat 31 200), (mkRat 307 1600), (mkRat 307 1600)]
/-- Rational coefficient vector 42 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow42 : Fin 9 → ℚ := ![(mkRat (-1400) 3), 0, (mkRat 1400 3), (mkRat (-1400) 3), (mkRat (-1400) 3), 0, (mkRat 1400 3), 0, 0]
/-- Rational coefficient vector 43 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow43 : Fin 9 → ℚ := ![(mkRat (-1900) 3), (mkRat (-3800) 3), (mkRat 1900 3), 0, (mkRat (-1900) 3), 0, (mkRat 1900 3), 0, 0]
/-- Rational coefficient vector 44 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow44 : Fin 9 → ℚ := ![(mkRat 1600 3), (mkRat (-1600) 3), (mkRat (-1600) 3), (mkRat 1600 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 45 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow45 : Fin 9 → ℚ := ![-1600, -800, 800, 0, -800, 0, 800, 0, 0]
/-- Rational coefficient vector 46 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow46 : Fin 9 → ℚ := ![700, 1400, -700, 0, 700, 0, -700, 0, 0]
/-- Rational coefficient vector 47 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow47 : Fin 9 → ℚ := ![0, (mkRat (-1400) 3), 0, 0, (mkRat (-1400) 3), 0, (mkRat 1400 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 48). -/
noncomputable def coordinateRow48 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 2 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 120), (mkRat 23 120)]
/-- Rational coefficient vector 49 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow49 : Fin 9 → ℚ := ![0, (mkRat 700 3), (mkRat 700 3), 0, (mkRat (-700) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 50 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow50 : Fin 9 → ℚ := ![300, -300, -300, 300, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 51 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow51 : Fin 9 → ℚ := ![(mkRat 1100 3), (mkRat 1100 3), (mkRat (-1100) 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 52 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow52 : Fin 9 → ℚ := ![0, (mkRat 1100 3), 0, 0, (mkRat 1100 3), 0, (mkRat (-1100) 3), 0, 0]
/-- Rational coefficient vector 53 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow53 : Fin 9 → ℚ := ![300, 0, -300, 300, 300, 0, -300, 0, 0]
/-- Rational coefficient vector 54 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow54 : Fin 9 → ℚ := ![(mkRat 1600 3), (mkRat 1600 3), (mkRat (-1600) 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 55 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow55 : Fin 9 → ℚ := ![0, (mkRat (-1600) 3), 0, 0, (mkRat (-1600) 3), 0, (mkRat 1600 3), 0, 0]
/-- Rational coefficient vector 56 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow56 : Fin 9 → ℚ := ![-300, -300, 0, 300, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 57 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow57 : Fin 9 → ℚ := ![(mkRat 2200 3), (mkRat 1100 3), (mkRat (-1100) 3), 0, (mkRat 1100 3), 0, (mkRat (-1100) 3), 0, 0]
/-- Rational coefficient vector 58 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow58 : Fin 9 → ℚ := ![(mkRat 3200 3), 0, (mkRat (-1600) 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 59 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow59 : Fin 9 → ℚ := ![-2100, 0, 700, 0, -700, 0, 700, 0, 0]
/-- Rational coefficient vector 60 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow60 : Fin 9 → ℚ := ![(mkRat (-700) 3), 0, (mkRat 700 3), (mkRat 700 3), (mkRat (-700) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 61 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow61 : Fin 9 → ℚ := ![600, 300, -300, 0, 300, 0, -300, 0, 0]
/-- Rational coefficient vector 62 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow62 : Fin 9 → ℚ := ![(mkRat 2800 3), 0, (mkRat (-1400) 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 63 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow63 : Fin 9 → ℚ := ![300, 300, 0, -300, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 64). -/
noncomputable def coordinateRow64 : Fin 9 → ℚ := ![(mkRat 103 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 297 2600), (mkRat 297 2600), (mkRat 2 13), (mkRat 497 2600), (mkRat 503 2600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 65). -/
noncomputable def coordinateRow65 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 39 1000), (mkRat 19 250), (mkRat 39 500), (mkRat 23 200), (mkRat 23 200), (mkRat 77 500), (mkRat 191 1000), (mkRat 193 1000)]
/-- Rational coefficient vector 66 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow66 : Fin 9 → ℚ := ![-900, 0, 300, 0, -300, 0, 300, -300, 300]
/-- Rational coefficient vector 67 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow67 : Fin 9 → ℚ := ![-300, 300, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 68 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow68 : Fin 9 → ℚ := ![(mkRat 2600 3), 0, 0, (mkRat (-1300) 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 69 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow69 : Fin 9 → ℚ := ![(mkRat (-1600) 3), 0, 0, 0, (mkRat (-1600) 3), 0, (mkRat 1600 3), 0, 0]
/-- Rational coefficient vector 70 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow70 : Fin 9 → ℚ := ![0, 0, (mkRat (-1600) 3), (mkRat 1600 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 71 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow71 : Fin 9 → ℚ := ![(mkRat (-2200) 3), 0, 0, (mkRat 1100 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 72 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow72 : Fin 9 → ℚ := ![1500, 0, -500, 0, 500, 0, -500, 0, 0]
/-- Rational coefficient vector 73 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow73 : Fin 9 → ℚ := ![(mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 74). -/
noncomputable def coordinateRow74 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 39 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 23 200), (mkRat 23 200), (mkRat 77 500), (mkRat 193 1000), (mkRat 193 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 75). -/
noncomputable def coordinateRow75 : Fin 9 → ℚ := ![(mkRat 179 4600), (mkRat 179 4600), (mkRat 173 2300), (mkRat 179 2300), (mkRat 531 4600), (mkRat 531 4600), (mkRat 71 460), (mkRat 883 4600), (mkRat 883 4600)]
/-- Rational coefficient vector 76 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow76 : Fin 9 → ℚ := ![-207, -207, 393, 393, -207, -207, -207, 393, -207]
/-- Rational coefficient vector 77 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow77 : Fin 9 → ℚ := ![-500, 0, -500, -1000, 500, 0, 500, 0, 0]
/-- Rational coefficient vector 78 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow78 : Fin 9 → ℚ := ![(mkRat 4600 3), 0, 0, (mkRat 2300 3), 0, 0, (mkRat (-2300) 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 79). -/
noncomputable def coordinateRow79 : Fin 9 → ℚ := ![(mkRat 151 3800), (mkRat 151 3800), (mkRat 29 380), (mkRat 29 380), (mkRat 87 760), (mkRat 87 760), (mkRat 293 1900), (mkRat 731 3800), (mkRat 731 3800)]
/-- Rational coefficient vector 80 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow80 : Fin 9 → ℚ := ![(mkRat (-1400) 3), 0, 0, 0, (mkRat (-1400) 3), 0, (mkRat 1400 3), 0, 0]
/-- Rational coefficient vector 81 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow81 : Fin 9 → ℚ := ![0, 0, (mkRat (-1150) 3), (mkRat 1150 3), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 82). -/
noncomputable def coordinateRow82 : Fin 9 → ℚ := ![(mkRat 131 3400), (mkRat 131 3400), (mkRat 32 425), (mkRat 131 1700), (mkRat 393 3400), (mkRat 393 3400), (mkRat 131 850), (mkRat 131 680), (mkRat 131 680)]
/-- Rational coefficient vector 83 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow83 : Fin 9 → ℚ := ![1000, 0, 0, -500, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 84 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow84 : Fin 9 → ℚ := ![300, 300, 0, 300, 0, 0, -300, 0, 0]
/-- Rational coefficient vector 85 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow85 : Fin 9 → ℚ := ![500, 0, -500, -500, 500, 0, 0, 0, 0]
/-- Rational coefficient vector 86 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow86 : Fin 9 → ℚ := ![-1400, 0, 0, -700, 0, 0, 700, 0, 0]
/-- Rational coefficient vector 87 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow87 : Fin 9 → ℚ := ![(mkRat 1400 3), 0, 0, (mkRat 1400 3), (mkRat (-1400) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 88 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow88 : Fin 9 → ℚ := ![(mkRat 1600 3), 0, 0, (mkRat 1600 3), (mkRat (-1600) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 89 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow89 : Fin 9 → ℚ := ![(mkRat (-1700) 3), 0, (mkRat (-1700) 3), (mkRat (-3400) 3), (mkRat 1700 3), 0, (mkRat 1700 3), 0, 0]
/-- Rational coefficient vector 90 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow90 : Fin 9 → ℚ := ![(mkRat 1700 3), 0, (mkRat (-1700) 3), (mkRat (-1700) 3), (mkRat 1700 3), 0, 0, 0, 0]
/-- Rational coefficient vector 91 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow91 : Fin 9 → ℚ := ![-300, 0, -300, -600, 300, 0, 300, -300, 300]
/-- Rational coefficient vector 92 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow92 : Fin 9 → ℚ := ![(mkRat 1300 3), 0, (mkRat 1300 3), (mkRat 2600 3), (mkRat (-1300) 3), 0, (mkRat (-1300) 3), 0, 0]
/-- Rational coefficient vector 93 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow93 : Fin 9 → ℚ := ![(mkRat (-3200) 3), 0, (mkRat 1600 3), 1600, (mkRat (-3200) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 94 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow94 : Fin 9 → ℚ := ![(mkRat 2300 3), 0, (mkRat (-2300) 3), (mkRat (-2300) 3), (mkRat 2300 3), 0, 0, 0, 0]
/-- Rational coefficient vector 95 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow95 : Fin 9 → ℚ := ![(mkRat 1900 3), 0, (mkRat (-950) 3), -950, (mkRat 1900 3), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 96). -/
noncomputable def coordinateRow96 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 31 400), (mkRat 231 2000), (mkRat 231 2000), (mkRat 307 2000), (mkRat 193 1000), (mkRat 193 1000)]
/-- Rational coefficient vector 97 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow97 : Fin 9 → ℚ := ![393, 393, 393, -207, -207, -207, -207, 393, -207]
/-- Rational coefficient vector 98 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow98 : Fin 9 → ℚ := ![0, (mkRat (-2000) 3), (mkRat (-2000) 3), 0, (mkRat 2000 3), 0, 0, 0, 0]
/-- Rational coefficient vector 99 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow99 : Fin 9 → ℚ := ![300, 0, 0, 300, -300, 0, 0, 0, 0]
/-- Rational coefficient vector 100 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow100 : Fin 9 → ℚ := ![-300, 0, 300, 300, -300, 0, 0, 0, 0]
/-- Rational coefficient vector 101 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow101 : Fin 9 → ℚ := ![(mkRat (-2000) 3), (mkRat (-2000) 3), 0, (mkRat 2000 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 102 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow102 : Fin 9 → ℚ := ![0, (mkRat (-2300) 3), (mkRat (-2300) 3), 0, (mkRat 2300 3), 0, 0, 0, 0]
/-- Rational coefficient vector 103 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow103 : Fin 9 → ℚ := ![-507, -207, 93, -207, 93, -207, 93, 93, 93]
/-- Rational coefficient vector 104 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow104 : Fin 9 → ℚ := ![(mkRat 350 3), 0, (mkRat 350 3), (mkRat 700 3), (mkRat (-350) 3), 0, (mkRat (-350) 3), (mkRat 350 3), (mkRat (-350) 3)]
/-- Rational coefficient vector 105 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow105 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-1300) 3), (mkRat 1300 3)]
/-- Rational coefficient vector 106 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow106 : Fin 9 → ℚ := ![(mkRat 2800 3), 0, 0, (mkRat (-1400) 3), 0, 0, 0, (mkRat 1400 3), (mkRat (-1400) 3)]
/-- Rational coefficient vector 107 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow107 : Fin 9 → ℚ := ![1150, 0, (mkRat (-1150) 3), 0, (mkRat 1150 3), 0, (mkRat (-1150) 3), (mkRat 1150 3), (mkRat (-1150) 3)]
/-- Rational coefficient vector 108 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow108 : Fin 9 → ℚ := ![-1000, 0, 0, 500, 0, 0, 0, -500, 500]
/-- Rational coefficient vector 109 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow109 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, -500, 500]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 110). -/
noncomputable def coordinateRow110 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 29 760), (mkRat 29 380), (mkRat 37 475), (mkRat 441 3800), (mkRat 441 3800), (mkRat 29 190), (mkRat 731 3800), (mkRat 731 3800)]
/-- Rational coefficient vector 111 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow111 : Fin 9 → ℚ := ![0, 0, 0, 0, -300, 300, 0, 0, 0]
/-- Rational coefficient vector 112 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow112 : Fin 9 → ℚ := ![-207, -207, -207, -207, -207, -207, 393, 393, -207]
/-- Rational coefficient vector 113 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow113 : Fin 9 → ℚ := ![0, 300, 300, -300, 300, 0, -300, 0, 0]
/-- Rational coefficient vector 114 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow114 : Fin 9 → ℚ := ![(mkRat (-2800) 3), 0, (mkRat 1400 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 115 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow115 : Fin 9 → ℚ := ![(mkRat 1900 3), 0, 0, 0, (mkRat 1900 3), 0, (mkRat (-1900) 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 116). -/
noncomputable def coordinateRow116 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 121 1600), (mkRat 31 400), (mkRat 93 800), (mkRat 93 800), (mkRat 49 320), (mkRat 307 1600), (mkRat 307 1600)]
/-- Rational coefficient vector 117 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow117 : Fin 9 → ℚ := ![(mkRat (-1100) 3), 0, (mkRat (-1100) 3), (mkRat 1100 3), (mkRat (-1100) 3), 0, (mkRat 1100 3), 0, 0]
/-- Rational coefficient vector 118 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow118 : Fin 9 → ℚ := ![(mkRat (-1900) 3), 0, (mkRat 1900 3), 0, (mkRat 1900 3), 0, (mkRat (-1900) 3), 0, 0]
/-- Rational coefficient vector 119 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow119 : Fin 9 → ℚ := ![(mkRat (-1400) 3), 0, (mkRat (-1400) 3), (mkRat 1400 3), (mkRat (-1400) 3), 0, (mkRat 1400 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 120). -/
noncomputable def coordinateRow120 : Fin 9 → ℚ := ![(mkRat 131 3400), (mkRat 131 3400), (mkRat 131 1700), (mkRat 131 1700), (mkRat 393 3400), (mkRat 393 3400), (mkRat 259 1700), (mkRat 131 680), (mkRat 131 680)]
/-- Rational coefficient vector 121 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow121 : Fin 9 → ℚ := ![0, 0, (mkRat (-1900) 3), (mkRat 1900 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 122 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow122 : Fin 9 → ℚ := ![(mkRat 1700 3), 0, (mkRat 1700 3), (mkRat (-1700) 3), (mkRat 1700 3), 0, (mkRat (-1700) 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 123). -/
noncomputable def coordinateRow123 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 107 1400), (mkRat 107 1400), (mkRat 81 700), (mkRat 81 700), (mkRat 107 700), (mkRat 269 1400), (mkRat 269 1400)]
/-- Rational coefficient vector 124 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow124 : Fin 9 → ℚ := ![(mkRat 1400 3), 0, (mkRat 1400 3), (mkRat (-1400) 3), (mkRat 1400 3), 0, (mkRat (-1400) 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 125). -/
noncomputable def coordinateRow125 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 120), (mkRat 23 120)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 126). -/
noncomputable def coordinateRow126 : Fin 9 → ℚ := ![(mkRat 43 1100), (mkRat 43 1100), (mkRat 83 1100), (mkRat 43 550), (mkRat 51 440), (mkRat 51 440), (mkRat 169 1100), (mkRat 421 2200), (mkRat 421 2200)]
/-- Rational coefficient vector 127 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow127 : Fin 9 → ℚ := ![0, 0, (mkRat 700 3), (mkRat 700 3), 0, 0, (mkRat (-700) 3), 0, 0]
/-- Rational coefficient vector 128 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow128 : Fin 9 → ℚ := ![0, 0, (mkRat 1600 3), 0, (mkRat 3200 3), 0, (mkRat (-3200) 3), 0, 0]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow129 : Fin 9 → ℚ := ![(mkRat 2200 3), 0, (mkRat (-2200) 3), 0, (mkRat (-2200) 3), 0, (mkRat 2200 3), 0, 0]
/-- Rational coefficient vector 130 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow130 : Fin 9 → ℚ := ![(mkRat 700 3), (mkRat 700 3), (mkRat 700 3), 0, 0, 0, (mkRat (-700) 3), 0, 0]
/-- Rational coefficient vector 131 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow131 : Fin 9 → ℚ := ![0, -300, -300, 300, -300, 0, 300, 0, 0]
/-- Rational coefficient vector 132 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow132 : Fin 9 → ℚ := ![0, 0, 300, 0, 600, 0, -600, -300, 300]
/-- Rational coefficient vector 133 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow133 : Fin 9 → ℚ := ![(mkRat 2200 3), 0, 0, 0, (mkRat 2200 3), 0, (mkRat (-2200) 3), 0, 0]
/-- Rational coefficient vector 134 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow134 : Fin 9 → ℚ := ![0, 0, (mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 135 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow135 : Fin 9 → ℚ := ![0, 0, -500, 0, -1000, 0, 1000, 0, 0]
/-- Rational coefficient vector 136 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow136 : Fin 9 → ℚ := ![0, 0, -500, -1000, 1000, 0, 0, 0, 0]
/-- Rational coefficient vector 137 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow137 : Fin 9 → ℚ := ![0, 0, 0, (mkRat 2300 3), (mkRat (-4600) 3), 0, (mkRat 2300 3), 0, 0]
/-- Rational coefficient vector 138 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow138 : Fin 9 → ℚ := ![600, 0, 0, 0, 600, 0, -600, 0, 0]
/-- Rational coefficient vector 139 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow139 : Fin 9 → ℚ := ![(mkRat 2200 3), 0, 0, (mkRat 2200 3), (mkRat (-2200) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 140 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow140 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1600) 3), (mkRat 3200 3), 0, (mkRat (-1600) 3), 0, 0]
/-- Rational coefficient vector 141 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow141 : Fin 9 → ℚ := ![0, 0, -500, -500, 0, 0, 500, 0, 0]
/-- Rational coefficient vector 142 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow142 : Fin 9 → ℚ := ![0, 0, (mkRat (-1700) 3), (mkRat (-3400) 3), (mkRat 3400 3), 0, 0, 0, 0]
/-- Rational coefficient vector 143 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow143 : Fin 9 → ℚ := ![0, 0, (mkRat (-1700) 3), (mkRat (-1700) 3), 0, 0, (mkRat 1700 3), 0, 0]
/-- Rational coefficient vector 144 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow144 : Fin 9 → ℚ := ![0, 0, -300, -600, 600, 0, 0, -300, 300]
/-- Rational coefficient vector 145 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow145 : Fin 9 → ℚ := ![0, 0, (mkRat 1300 3), (mkRat 2600 3), (mkRat (-2600) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 146 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow146 : Fin 9 → ℚ := ![0, 0, (mkRat (-2300) 3), (mkRat (-2300) 3), 0, 0, (mkRat 2300 3), 0, 0]
/-- Rational coefficient vector 147 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow147 : Fin 9 → ℚ := ![(mkRat (-2000) 3), (mkRat (-2000) 3), (mkRat (-2000) 3), 0, 0, 0, (mkRat 2000 3), 0, 0]
/-- Rational coefficient vector 148 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow148 : Fin 9 → ℚ := ![0, 0, 300, 300, 0, 0, -300, 0, 0]
/-- Rational coefficient vector 149 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow149 : Fin 9 → ℚ := ![-207, -207, 93, -207, 393, -207, -207, 93, 93]
/-- Rational coefficient vector 150 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow150 : Fin 9 → ℚ := ![0, 0, (mkRat 350 3), (mkRat 700 3), (mkRat (-700) 3), 0, 0, (mkRat 350 3), (mkRat (-350) 3)]
/-- Rational coefficient vector 151 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow151 : Fin 9 → ℚ := ![0, 0, (mkRat (-1150) 3), 0, (mkRat (-2300) 3), 0, (mkRat 2300 3), (mkRat 1150 3), (mkRat (-1150) 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 152). -/
noncomputable def coordinateRow152 : Fin 9 → ℚ := ![(mkRat 103 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 297 2600), (mkRat 303 2600), (mkRat 2 13), (mkRat 497 2600), (mkRat 497 2600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 153). -/
noncomputable def coordinateRow153 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 39 1000), (mkRat 19 250), (mkRat 39 500), (mkRat 23 200), (mkRat 117 1000), (mkRat 77 500), (mkRat 191 1000), (mkRat 191 1000)]
/-- Rational coefficient vector 154 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow154 : Fin 9 → ℚ := ![-207, -207, 93, -207, 93, 93, -207, 93, 93]
/-- Rational coefficient vector 155 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow155 : Fin 9 → ℚ := ![(mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2)]
/-- Rational coefficient vector 156 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow156 : Fin 9 → ℚ := ![(mkRat 2600 3), 0, 0, (mkRat (-1300) 3), 0, 0, 0, (mkRat 1300 3), (mkRat (-1300) 3)]
/-- Rational coefficient vector 157 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow157 : Fin 9 → ℚ := ![(mkRat (-529) 2), (mkRat (-529) 2), (mkRat (-529) 2), (mkRat (-529) 2), (mkRat (-529) 2), (mkRat (-529) 2), (mkRat 3013 6), (mkRat 3013 6), (mkRat (-529) 2)]
/-- Rational coefficient vector 158 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow158 : Fin 9 → ℚ := ![(mkRat 3013 6), (mkRat (-529) 2), (mkRat (-529) 2), (mkRat (-529) 2), (mkRat 3013 6), (mkRat (-529) 2), (mkRat (-529) 2), (mkRat 3013 6), (mkRat (-529) 2)]
/-- Rational coefficient vector 159 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow159 : Fin 9 → ℚ := ![299, 299, (mkRat (-403) 3), 299, (mkRat (-1703) 3), 299, 299, (mkRat (-403) 3), (mkRat (-403) 3)]
/-- Rational coefficient vector 160 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow160 : Fin 9 → ℚ := ![(mkRat 2197 3), 299, (mkRat (-403) 3), 299, (mkRat (-403) 3), 299, (mkRat (-403) 3), (mkRat (-403) 3), (mkRat (-403) 3)]
/-- Rational coefficient vector 161 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow161 : Fin 9 → ℚ := ![345, 345, -155, 345, -655, 345, 345, -155, -155]
/-- Rational coefficient vector 162 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow162 : Fin 9 → ℚ := ![845, 345, -155, 345, -155, 345, -155, -155, -155]
/-- Rational coefficient vector 163 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow163 : Fin 9 → ℚ := ![(mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 164). -/
noncomputable def coordinateRow164 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 47 300), (mkRat 23 120), (mkRat 23 120)]
/-- Rational coefficient vector 165 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow165 : Fin 9 → ℚ := ![(mkRat 524 3), -92, (mkRat 524 3), -92, (mkRat 524 3), (mkRat 524 3), -92, -92, -92]
/-- Rational coefficient vector 166 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow166 : Fin 9 → ℚ := ![-300, 0, 0, 0, 0, -300, 300, 0, 0]
/-- Rational coefficient vector 167 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow167 : Fin 9 → ℚ := ![0, 0, (mkRat (-1400) 3), (mkRat 1400 3), (mkRat 1400 3), (mkRat (-1400) 3), 0, 0, 0]
/-- Rational coefficient vector 168 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow168 : Fin 9 → ℚ := ![0, 0, 0, 0, -800, 800, 0, 0, 0]
/-- Rational coefficient vector 169 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow169 : Fin 9 → ℚ := ![0, 0, (mkRat 2200 3), (mkRat (-2200) 3), (mkRat (-2200) 3), (mkRat 2200 3), 0, 0, 0]
/-- Rational coefficient vector 170 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow170 : Fin 9 → ℚ := ![(mkRat (-2800) 3), 0, (mkRat 1400 3), 0, (mkRat 1400 3), (mkRat (-1400) 3), 0, 0, 0]
/-- Rational coefficient vector 171 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow171 : Fin 9 → ℚ := ![0, 0, (mkRat (-1100) 3), (mkRat 1100 3), (mkRat 1100 3), (mkRat (-1100) 3), 0, 0, 0]
/-- Rational coefficient vector 172 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow172 : Fin 9 → ℚ := ![1400, 0, -700, 0, -700, 700, 0, 0, 0]
/-- Rational coefficient vector 173 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow173 : Fin 9 → ℚ := ![-300, 300, 0, 0, 300, -300, 0, 0, 0]
/-- Rational coefficient vector 174 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow174 : Fin 9 → ℚ := ![0, (mkRat 700 3), 0, (mkRat 700 3), 0, (mkRat (-700) 3), 0, 0, 0]
/-- Rational coefficient vector 175 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow175 : Fin 9 → ℚ := ![0, 0, (mkRat 1400 3), (mkRat (-1400) 3), (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0]
/-- Rational coefficient vector 176 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow176 : Fin 9 → ℚ := ![0, (mkRat (-3800) 3), (mkRat 1900 3), 0, (mkRat (-1900) 3), (mkRat 1900 3), 0, 0, 0]
/-- Rational coefficient vector 177 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow177 : Fin 9 → ℚ := ![-800, -800, 800, 0, -800, 800, 0, 0, 0]
/-- Rational coefficient vector 178 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow178 : Fin 9 → ℚ := ![0, 1400, -700, 0, 700, -700, 0, 0, 0]
/-- Rational coefficient vector 179 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow179 : Fin 9 → ℚ := ![(mkRat 1400 3), (mkRat (-1400) 3), 0, 0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0]
/-- Rational coefficient vector 180 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow180 : Fin 9 → ℚ := ![(mkRat (-1100) 3), (mkRat 1100 3), 0, 0, (mkRat 1100 3), (mkRat (-1100) 3), 0, 0, 0]
/-- Rational coefficient vector 181 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow181 : Fin 9 → ℚ := ![0, 0, -300, 300, 300, -300, 0, 0, 0]
/-- Rational coefficient vector 182 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow182 : Fin 9 → ℚ := ![(mkRat 1600 3), (mkRat (-1600) 3), 0, 0, (mkRat (-1600) 3), (mkRat 1600 3), 0, 0, 0]
/-- Rational coefficient vector 183 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow183 : Fin 9 → ℚ := ![(mkRat 1100 3), (mkRat 1100 3), (mkRat (-1100) 3), 0, (mkRat 1100 3), (mkRat (-1100) 3), 0, 0, 0]
/-- Rational coefficient vector 184 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow184 : Fin 9 → ℚ := ![-1400, 0, 700, 0, -700, 700, 0, 0, 0]
/-- Rational coefficient vector 185 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow185 : Fin 9 → ℚ := ![300, 300, -300, 0, 300, -300, 0, 0, 0]
/-- Rational coefficient vector 186 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow186 : Fin 9 → ℚ := ![-600, 0, 300, 0, -300, 300, 0, -300, 300]
/-- Rational coefficient vector 187 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow187 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1600) 3), (mkRat 1600 3), 0, 0, 0]
/-- Rational coefficient vector 188 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow188 : Fin 9 → ℚ := ![1000, 0, -500, 0, 500, -500, 0, 0, 0]
/-- Rational coefficient vector 189 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow189 : Fin 9 → ℚ := ![0, 0, -500, -1000, 500, 500, 0, 0, 0]
/-- Rational coefficient vector 190 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow190 : Fin 9 → ℚ := ![(mkRat 2300 3), 0, 0, (mkRat 2300 3), 0, (mkRat (-2300) 3), 0, 0, 0]
/-- Rational coefficient vector 191 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow191 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0]
/-- Rational coefficient vector 192 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow192 : Fin 9 → ℚ := ![0, 300, 0, 300, 0, -300, 0, 0, 0]
/-- Rational coefficient vector 193 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow193 : Fin 9 → ℚ := ![-700, 0, 0, -700, 0, 700, 0, 0, 0]
/-- Rational coefficient vector 194 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow194 : Fin 9 → ℚ := ![500, 0, 0, -1000, 0, 500, 0, 0, 0]
/-- Rational coefficient vector 195 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow195 : Fin 9 → ℚ := ![0, 0, (mkRat (-1700) 3), (mkRat 1700 3), (mkRat 1700 3), (mkRat (-1700) 3), 0, 0, 0]
/-- Rational coefficient vector 196 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow196 : Fin 9 → ℚ := ![0, 0, (mkRat (-1700) 3), (mkRat (-3400) 3), (mkRat 1700 3), (mkRat 1700 3), 0, 0, 0]
/-- Rational coefficient vector 197 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow197 : Fin 9 → ℚ := ![(mkRat (-1100) 3), 0, 0, (mkRat 2200 3), 0, (mkRat (-1100) 3), 0, 0, 0]
/-- Rational coefficient vector 198 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow198 : Fin 9 → ℚ := ![0, 0, -300, -600, 300, 300, 0, -300, 300]
/-- Rational coefficient vector 199 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow199 : Fin 9 → ℚ := ![0, 0, (mkRat 1300 3), (mkRat 2600 3), (mkRat (-1300) 3), (mkRat (-1300) 3), 0, 0, 0]
/-- Rational coefficient vector 200 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow200 : Fin 9 → ℚ := ![0, (mkRat 1100 3), 0, (mkRat 1100 3), 0, (mkRat (-1100) 3), 0, 0, 0]
/-- Rational coefficient vector 201 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow201 : Fin 9 → ℚ := ![0, 0, (mkRat 350 3), (mkRat 700 3), (mkRat (-350) 3), (mkRat (-350) 3), 0, (mkRat 350 3), (mkRat (-350) 3)]
/-- Rational coefficient vector 202 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow202 : Fin 9 → ℚ := ![(mkRat 2300 3), 0, (mkRat (-1150) 3), 0, (mkRat 1150 3), (mkRat (-1150) 3), 0, (mkRat 1150 3), (mkRat (-1150) 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 203). -/
noncomputable def coordinateRow203 : Fin 9 → ℚ := ![(mkRat 5 136), (mkRat 131 3400), (mkRat 131 1700), (mkRat 131 1700), (mkRat 393 3400), (mkRat 393 3400), (mkRat 131 850), (mkRat 131 680), (mkRat 131 680)]
/-- Rational coefficient vector 204 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow204 : Fin 9 → ℚ := ![0, 0, 0, 300, -300, -300, 300, 0, 0]
/-- Rational coefficient vector 205 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow205 : Fin 9 → ℚ := ![(mkRat (-1700) 3), 0, 0, (mkRat (-1700) 3), (mkRat 1700 3), 0, 0, 0, 0]
/-- Rational coefficient vector 206 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow206 : Fin 9 → ℚ := ![0, 300, -300, -300, 300, 0, 0, 0, 0]
/-- Rational coefficient vector 207 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow207 : Fin 9 → ℚ := ![0, 0, 800, 400, -800, 0, 0, 0, 0]
/-- Rational coefficient vector 208 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow208 : Fin 9 → ℚ := ![0, 300, 300, 0, -300, 0, 0, 0, 0]
/-- Rational coefficient vector 209 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow209 : Fin 9 → ℚ := ![0, 0, (mkRat (-2200) 3), (mkRat (-1100) 3), (mkRat 2200 3), 0, 0, 0, 0]
/-- Rational coefficient vector 210 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow210 : Fin 9 → ℚ := ![0, 0, (mkRat 1400 3), (mkRat 2800 3), (mkRat (-1400) 3), (mkRat (-1400) 3), 0, 0, 0]
/-- Rational coefficient vector 211 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow211 : Fin 9 → ℚ := ![0, 0, 800, 1600, -1600, 0, 0, 0, 0]
/-- Rational coefficient vector 212 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow212 : Fin 9 → ℚ := ![0, 0, -700, -1400, 700, 700, 0, 0, 0]
/-- Rational coefficient vector 213 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow213 : Fin 9 → ℚ := ![0, 0, (mkRat 2200 3), (mkRat 4400 3), (mkRat (-4400) 3), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 214). -/
noncomputable def coordinateRow214 : Fin 9 → ℚ := ![(mkRat 13 350), (mkRat 11 280), (mkRat 107 1400), (mkRat 107 1400), (mkRat 81 700), (mkRat 81 700), (mkRat 31 200), (mkRat 269 1400), (mkRat 269 1400)]
/-- Rational coefficient vector 215 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow215 : Fin 9 → ℚ := ![(mkRat (-1700) 3), 0, (mkRat 1700 3), (mkRat 1700 3), (mkRat (-1700) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 216 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow216 : Fin 9 → ℚ := ![0, 0, (mkRat (-1400) 3), (mkRat (-2800) 3), (mkRat 2800 3), 0, 0, 0, 0]
/-- Rational coefficient vector 217 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow217 : Fin 9 → ℚ := ![0, 0, 0, 0, -700, 700, 0, 0, 0]
/-- Rational coefficient vector 218 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow218 : Fin 9 → ℚ := ![0, 0, (mkRat 1900 3), (mkRat (-1900) 3), (mkRat (-1900) 3), (mkRat 1900 3), 0, 0, 0]
/-- Rational coefficient vector 219 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow219 : Fin 9 → ℚ := ![0, (mkRat 1100 3), (mkRat (-1100) 3), (mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0]
/-- Rational coefficient vector 220 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow220 : Fin 9 → ℚ := ![(mkRat (-1400) 3), 0, 0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 221). -/
noncomputable def coordinateRow221 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 31 200), (mkRat 77 400), (mkRat 77 400)]
/-- Rational coefficient vector 222 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow222 : Fin 9 → ℚ := ![0, 300, -300, 0, 0, -300, 300, 0, 0]
/-- Rational coefficient vector 223 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow223 : Fin 9 → ℚ := ![-400, -400, 400, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 224 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow224 : Fin 9 → ℚ := ![(mkRat (-1400) 3), (mkRat 1400 3), 0, 0, (mkRat 1400 3), (mkRat (-1400) 3), 0, 0, 0]
/-- Rational coefficient vector 225 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow225 : Fin 9 → ℚ := ![(mkRat 1900 3), (mkRat (-1900) 3), 0, 0, (mkRat (-1900) 3), (mkRat 1900 3), 0, 0, 0]
/-- Rational coefficient vector 226 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow226 : Fin 9 → ℚ := ![-400, 400, 400, -400, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 227 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow227 : Fin 9 → ℚ := ![0, -400, 400, 400, -400, 0, 0, 0, 0]
/-- Rational coefficient vector 228 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow228 : Fin 9 → ℚ := ![0, 400, 400, 0, -400, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 229). -/
noncomputable def coordinateRow229 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 169 2200), (mkRat 169 2200), (mkRat 51 440), (mkRat 51 440), (mkRat 169 1100), (mkRat 53 275), (mkRat 53 275)]
/-- Rational coefficient vector 230 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow230 : Fin 9 → ℚ := ![(mkRat 524 3), -92, (mkRat 524 3), (mkRat 524 3), -92, -92, (mkRat 524 3), -92, -92]
/-- Rational coefficient vector 231 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow231 : Fin 9 → ℚ := ![(mkRat (-2200) 3), 0, 0, (mkRat (-2200) 3), (mkRat 2200 3), 0, 0, 0, 0]
/-- Rational coefficient vector 232 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow232 : Fin 9 → ℚ := ![393, -207, -207, 393, -807, -207, 393, 393, -207]
/-- Rational coefficient vector 233 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow233 : Fin 9 → ℚ := ![0, 0, (mkRat (-2200) 3), 0, 0, 0, (mkRat 1100 3), 0, 0]
/-- Rational coefficient vector 234 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow234 : Fin 9 → ℚ := ![(mkRat (-1400) 3), 0, (mkRat 1400 3), (mkRat 1400 3), (mkRat (-1400) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 235 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow235 : Fin 9 → ℚ := ![(mkRat 1600 3), 0, (mkRat (-1600) 3), (mkRat (-1600) 3), (mkRat 1600 3), 0, 0, 0, 0]
/-- Rational coefficient vector 236 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow236 : Fin 9 → ℚ := ![0, 0, (mkRat 1900 3), (mkRat 1900 3), 0, 0, (mkRat (-1900) 3), 0, 0]
/-- Rational coefficient vector 237 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow237 : Fin 9 → ℚ := ![0, 0, 800, 0, 0, 0, -400, 0, 0]
/-- Rational coefficient vector 238 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow238 : Fin 9 → ℚ := ![-400, 0, 400, 400, -400, 0, 0, 0, 0]
/-- Rational coefficient vector 239 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow239 : Fin 9 → ℚ := ![0, 0, (mkRat (-3200) 3), 0, 0, 0, (mkRat 1600 3), 0, 0]
/-- Rational coefficient vector 240 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow240 : Fin 9 → ℚ := ![(mkRat 1400 3), 0, (mkRat (-1400) 3), (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0, 0]
/-- Rational coefficient vector 241 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow241 : Fin 9 → ℚ := ![0, 0, (mkRat 3400 3), 0, 0, 0, (mkRat (-1700) 3), 0, 0]
/-- Rational coefficient vector 242 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow242 : Fin 9 → ℚ := ![393, -207, 393, 993, -807, -207, -207, 393, -207]
/-- Rational coefficient vector 243 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow243 : Fin 9 → ℚ := ![500, 0, 0, -1000, 500, 0, 0, 0, 0]
/-- Rational coefficient vector 244 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow244 : Fin 9 → ℚ := ![(mkRat (-1700) 3), 0, (mkRat (-1700) 3), (mkRat 1700 3), (mkRat (-1700) 3), 0, (mkRat 1700 3), 0, 0]
/-- Rational coefficient vector 245 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow245 : Fin 9 → ℚ := ![(mkRat 1600 3), 0, 0, 0, (mkRat 1600 3), 0, (mkRat (-1600) 3), 0, 0]
/-- Rational coefficient vector 246 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow246 : Fin 9 → ℚ := ![(mkRat (-1100) 3), 0, 0, (mkRat 2200 3), (mkRat (-1100) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 247 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow247 : Fin 9 → ℚ := ![0, (mkRat (-2000) 3), (mkRat (-2000) 3), (mkRat 2000 3), (mkRat (-2000) 3), 0, (mkRat 2000 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 248). -/
noncomputable def coordinateRow248 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 303 2600), (mkRat 303 2600), (mkRat 2 13), (mkRat 497 2600), (mkRat 497 2600)]
/-- Rational coefficient vector 249 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow249 : Fin 9 → ℚ := ![-253, -253, -253, -253, -253, -253, (mkRat 1441 3), (mkRat 1441 3), -253]
/-- Rational coefficient vector 250 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow250 : Fin 9 → ℚ := ![(mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 3497 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 299 2)]
/-- Rational coefficient vector 251 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow251 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 252 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow252 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 253 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow253 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 254). -/
noncomputable def coordinateRow254 : Fin 9 → ℚ := ![(mkRat 59 1600), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 93 800), (mkRat 49 320), (mkRat 307 1600), (mkRat 307 1600)]
/-- Rational coefficient vector 255 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow255 : Fin 9 → ℚ := ![0, (mkRat 1300 3), (mkRat (-1300) 3), (mkRat (-1300) 3), (mkRat 1300 3), 0, 0, 0, 0]
/-- Rational coefficient vector 256 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow256 : Fin 9 → ℚ := ![(mkRat (-1048) 3), (mkRat (-1048) 3), (mkRat 2152 3), 184, 184, 184, (mkRat (-1048) 3), (mkRat (-1048) 3), 184]
/-- Rational coefficient vector 257 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow257 : Fin 9 → ℚ := ![262, 262, 262, -138, -138, -138, -138, 262, -138]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 258). -/
noncomputable def coordinateRow258 : Fin 9 → ℚ := ![(mkRat 53 1400), (mkRat 53 1400), (mkRat 27 350), (mkRat 27 350), (mkRat 163 1400), (mkRat 163 1400), (mkRat 107 700), (mkRat 269 1400), (mkRat 269 1400)]
/-- Rational coefficient vector 259 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow259 : Fin 9 → ℚ := ![(mkRat 2227 6), (mkRat 2227 6), (mkRat 2227 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6), (mkRat (-391) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 260). -/
noncomputable def coordinateRow260 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 7 60), (mkRat 7 60), (mkRat 23 150), (mkRat 23 120), (mkRat 23 120)]
/-- Rational coefficient vector 261 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow261 : Fin 9 → ℚ := ![(mkRat (-1300) 3), (mkRat 1300 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 262 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow262 : Fin 9 → ℚ := ![207, -393, 207, -393, 807, 207, -393, -393, 207]
/-- Rational coefficient vector 263 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow263 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-2200) 3), (mkRat 4400 3), 0, (mkRat (-2200) 3), 0, 0]
/-- Rational coefficient vector 264 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow264 : Fin 9 → ℚ := ![(mkRat (-1700) 3), 0, 0, 0, (mkRat (-1700) 3), 0, (mkRat 1700 3), 0, 0]
/-- Rational coefficient vector 265 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow265 : Fin 9 → ℚ := ![0, 0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 266 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow266 : Fin 9 → ℚ := ![0, 0, (mkRat 1400 3), (mkRat 1400 3), 0, 0, (mkRat (-1400) 3), 0, 0]
/-- Rational coefficient vector 267 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow267 : Fin 9 → ℚ := ![0, 0, (mkRat (-1400) 3), (mkRat (-1400) 3), 0, 0, (mkRat 1400 3), 0, 0]
/-- Rational coefficient vector 268 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow268 : Fin 9 → ℚ := ![-207, -207, 393, 993, -1407, -207, 393, 393, -207]
/-- Rational coefficient vector 269 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow269 : Fin 9 → ℚ := ![0, 0, (mkRat (-1700) 3), (mkRat 1700 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 270 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow270 : Fin 9 → ℚ := ![-253, -253, (mkRat 1441 3), (mkRat 1441 3), -253, -253, -253, (mkRat 1441 3), -253]
/-- Rational coefficient vector 271 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow271 : Fin 9 → ℚ := ![(mkRat (-1703) 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-4303) 6), (mkRat 3497 6), (mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2)]
/-- Rational coefficient vector 272 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow272 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 993 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 273 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow273 : Fin 9 → ℚ := ![207, -393, -393, -993, 807, 207, 207, -393, 207]
/-- Rational coefficient vector 274 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow274 : Fin 9 → ℚ := ![(mkRat 655 2), (mkRat 655 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 275). -/
noncomputable def coordinateRow275 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 29 760), (mkRat 29 380), (mkRat 29 380), (mkRat 441 3800), (mkRat 441 3800), (mkRat 293 1900), (mkRat 731 3800), (mkRat 731 3800)]
/-- Rational coefficient vector 276 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow276 : Fin 9 → ℚ := ![(mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-4303) 6), (mkRat 6097 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 299 2)]
/-- Rational coefficient vector 277 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow277 : Fin 9 → ℚ := ![(mkRat 437 2), (mkRat (-2489) 6), (mkRat (-2489) 6), (mkRat (-6289) 6), (mkRat 5111 6), (mkRat 437 2), (mkRat 437 2), (mkRat (-2489) 6), (mkRat 437 2)]
/-- Rational coefficient vector 278 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow278 : Fin 9 → ℚ := ![(mkRat 1441 3), -253, -253, -253, (mkRat 1441 3), -253, -253, (mkRat 1441 3), -253]
/-- Rational coefficient vector 279 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow279 : Fin 9 → ℚ := ![0, 0, 0, -300, 300, 300, -300, 0, 0]
/-- Rational coefficient vector 280 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow280 : Fin 9 → ℚ := ![0, 0, 0, 800, -1600, 0, 800, 0, 0]
/-- Rational coefficient vector 281 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow281 : Fin 9 → ℚ := ![0, 0, 400, 400, 0, 0, -400, 0, 0]
/-- Rational coefficient vector 282 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow282 : Fin 9 → ℚ := ![0, 0, (mkRat 2200 3), 0, (mkRat (-4400) 3), 0, (mkRat 2200 3), 0, 0]
/-- Rational coefficient vector 283 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow283 : Fin 9 → ℚ := ![0, 0, (mkRat (-1100) 3), 0, (mkRat 2200 3), 0, (mkRat (-1100) 3), 0, 0]
/-- Rational coefficient vector 284 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow284 : Fin 9 → ℚ := ![0, 0, -700, -700, 0, 0, 700, 0, 0]
/-- Rational coefficient vector 285 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow285 : Fin 9 → ℚ := ![0, 0, 0, 700, -1400, 0, 700, 0, 0]
/-- Rational coefficient vector 286 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow286 : Fin 9 → ℚ := ![0, 0, (mkRat 1900 3), 0, (mkRat (-3800) 3), 0, (mkRat 1900 3), 0, 0]
/-- Rational coefficient vector 287 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow287 : Fin 9 → ℚ := ![(mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, -92, -92]
/-- Rational coefficient vector 288 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow288 : Fin 9 → ℚ := ![0, -300, 0, -300, 0, 300, 0, 0, 0]
/-- Rational coefficient vector 289 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow289 : Fin 9 → ℚ := ![-300, -300, 0, -300, 0, 0, 300, 0, 0]
/-- Rational coefficient vector 290 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow290 : Fin 9 → ℚ := ![0, (mkRat 1400 3), (mkRat 1400 3), 0, (mkRat (-1400) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 291 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow291 : Fin 9 → ℚ := ![0, (mkRat (-1900) 3), (mkRat 1900 3), (mkRat 1900 3), (mkRat (-1900) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 292 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow292 : Fin 9 → ℚ := ![-800, 0, 800, 800, -800, 0, 0, 0, 0]
/-- Rational coefficient vector 293 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow293 : Fin 9 → ℚ := ![0, 700, -700, -700, 700, 0, 0, 0, 0]
/-- Rational coefficient vector 294 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow294 : Fin 9 → ℚ := ![0, -800, 0, 1600, -800, 0, 0, 0, 0]
/-- Rational coefficient vector 295 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow295 : Fin 9 → ℚ := ![0, (mkRat 1900 3), 0, (mkRat (-3800) 3), (mkRat 1900 3), 0, 0, 0, 0]
/-- Rational coefficient vector 296 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow296 : Fin 9 → ℚ := ![-700, 700, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 297 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow297 : Fin 9 → ℚ := ![500, 500, 0, -500, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 298 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow298 : Fin 9 → ℚ := ![0, (mkRat (-1700) 3), (mkRat (-1700) 3), 0, (mkRat 1700 3), 0, 0, 0, 0]
/-- Rational coefficient vector 299 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow299 : Fin 9 → ℚ := ![0, -300, 0, 0, -300, 0, 300, 0, 0]
/-- Rational coefficient vector 300 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow300 : Fin 9 → ℚ := ![0, 700, 0, 700, -700, 0, 0, 0, 0]
/-- Rational coefficient vector 301 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow301 : Fin 9 → ℚ := ![0, (mkRat 2200 3), (mkRat 2200 3), 0, (mkRat (-2200) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 302 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow302 : Fin 9 → ℚ := ![0, (mkRat 1900 3), (mkRat 1900 3), 0, (mkRat (-1900) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 303 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow303 : Fin 9 → ℚ := ![0, 0, -300, -300, 0, 0, 300, 0, 0]
/-- Rational coefficient vector 304 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow304 : Fin 9 → ℚ := ![0, (mkRat (-2200) 3), 0, (mkRat (-2200) 3), (mkRat 2200 3), 0, 0, 0, 0]
/-- Rational coefficient vector 305 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow305 : Fin 9 → ℚ := ![0, 0, (mkRat (-2000) 3), (mkRat 2000 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 306 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow306 : Fin 9 → ℚ := ![(mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 307 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow307 : Fin 9 → ℚ := ![(mkRat 524 3), (mkRat 524 3), -92, -92, (mkRat 524 3), -92, (mkRat 524 3), -92, -92]
/-- Rational coefficient vector 308 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow308 : Fin 9 → ℚ := ![(mkRat (-393) 2), (mkRat (-993) 2), (mkRat 207 2), (mkRat 807 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 207 2)]
/-- Rational coefficient vector 309 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow309 : Fin 9 → ℚ := ![-161, (mkRat 2317 3), (mkRat (-1883) 3), -161, -161, -161, (mkRat 917 3), (mkRat 917 3), -161]
/-- Rational coefficient vector 310 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow310 : Fin 9 → ℚ := ![(mkRat (-1600) 3), (mkRat 1600 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 311 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow311 : Fin 9 → ℚ := ![(mkRat 483 2), (mkRat (-2317) 2), (mkRat 1883 2), (mkRat 483 2), (mkRat 483 2), (mkRat 483 2), (mkRat (-917) 2), (mkRat (-917) 2), (mkRat 483 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 51 (vector 312). -/
noncomputable def coordinateRow312 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 43 550), (mkRat 43 550), (mkRat 51 440), (mkRat 51 440), (mkRat 169 1100), (mkRat 421 2200), (mkRat 421 2200)]
/-- Rational coefficient vector 313 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow313 : Fin 9 → ℚ := ![0, 0, -300, 300, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 314 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow314 : Fin 9 → ℚ := ![0, (mkRat (-700) 3), (mkRat 700 3), (mkRat 700 3), (mkRat (-700) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 315 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow315 : Fin 9 → ℚ := ![0, (mkRat (-2200) 3), (mkRat 2200 3), 0, (mkRat 2200 3), 0, (mkRat (-2200) 3), 0, 0]
/-- Rational coefficient vector 316 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow316 : Fin 9 → ℚ := ![-400, 0, 0, 0, -400, 0, 400, 0, 0]
/-- Rational coefficient vector 317 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow317 : Fin 9 → ℚ := ![393, 393, -807, -207, -207, -207, 393, 393, -207]
/-- Rational coefficient vector 318 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow318 : Fin 9 → ℚ := ![0, 0, (mkRat 1400 3), 0, 0, 0, (mkRat (-700) 3), 0, 0]
/-- Rational coefficient vector 319 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow319 : Fin 9 → ℚ := ![(mkRat 700 3), (mkRat (-700) 3), (mkRat 700 3), (mkRat 700 3), 0, 0, (mkRat (-700) 3), 0, 0]
/-- Rational coefficient vector 320 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow320 : Fin 9 → ℚ := ![0, 0, (mkRat (-4000) 3), 0, 0, 0, (mkRat 2000 3), 0, 0]
/-- Rational coefficient vector 321 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow321 : Fin 9 → ℚ := ![(mkRat (-1700) 3), (mkRat 1700 3), (mkRat (-1700) 3), (mkRat (-1700) 3), 0, 0, (mkRat 1700 3), 0, 0]
/-- Rational coefficient vector 322 for linear forms on the atom exponents in the 9-atom cover, part 51. -/
noncomputable def coordinateRow322 : Fin 9 → ℚ := ![(mkRat (-2200) 3), (mkRat (-2200) 3), (mkRat 2200 3), 0, 0, 0, 0, 0, 0]

end LeanGoldbach.CubeRootNinePolytopePart51
