/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootNinePolytopePart52

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 0). -/
noncomputable def coordinateRow0 : Fin 9 → ℚ := ![(mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 69 400), (mkRat 101 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 1). -/
noncomputable def coordinateRow1 : Fin 9 → ℚ := ![(mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 200), (mkRat 23 200), (mkRat 11 80), (mkRat 69 400), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 2). -/
noncomputable def coordinateRow2 : Fin 9 → ℚ := ![(mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 39 200), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 3). -/
noncomputable def coordinateRow3 : Fin 9 → ℚ := ![(mkRat 13 275), (mkRat 131 2200), (mkRat 131 2200), (mkRat 131 2200), (mkRat 131 1100), (mkRat 131 1100), (mkRat 131 1100), (mkRat 393 2200), (mkRat 131 550)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 4). -/
noncomputable def coordinateRow4 : Fin 9 → ℚ := ![(mkRat 31 500), (mkRat 31 500), (mkRat 31 500), (mkRat 31 500), (mkRat 31 250), (mkRat 31 250), (mkRat 31 250), (mkRat 159 1000), (mkRat 221 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 5). -/
noncomputable def coordinateRow5 : Fin 9 → ℚ := ![(mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 2 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 69 400), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 6). -/
noncomputable def coordinateRow6 : Fin 9 → ℚ := ![(mkRat 19 350), (mkRat 19 350), (mkRat 179 2800), (mkRat 179 2800), (mkRat 331 2800), (mkRat 331 2800), (mkRat 331 2800), (mkRat 69 400), (mkRat 331 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 7). -/
noncomputable def coordinateRow7 : Fin 9 → ℚ := ![(mkRat 19 350), (mkRat 19 350), (mkRat 17 280), (mkRat 17 280), (mkRat 23 200), (mkRat 17 140), (mkRat 17 140), (mkRat 123 700), (mkRat 331 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 8). -/
noncomputable def coordinateRow8 : Fin 9 → ℚ := ![(mkRat 29 520), (mkRat 29 520), (mkRat 317 5200), (mkRat 317 5200), (mkRat 29 260), (mkRat 317 2600), (mkRat 317 2600), (mkRat 231 1300), (mkRat 607 2600)]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow9 : Fin 9 → ℚ := ![(mkRat 262 9), (mkRat 262 9), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat 262 9)]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow10 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-400) 9), (mkRat 400 9), 0, 0]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow11 : Fin 9 → ℚ := ![(mkRat 262 9), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat 262 9), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat 262 9), (mkRat (-46) 3)]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow12 : Fin 9 → ℚ := ![(mkRat (-2200) 27), (mkRat 2200 27), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow13 : Fin 9 → ℚ := ![(mkRat 655 27), (mkRat 655 27), (mkRat (-115) 9), (mkRat (-115) 9), (mkRat 655 27), (mkRat 655 27), (mkRat (-115) 9), (mkRat (-115) 9), (mkRat (-115) 9)]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow14 : Fin 9 → ℚ := ![0, 0, (mkRat (-400) 9), (mkRat 400 9), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 15 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow15 : Fin 9 → ℚ := ![0, (mkRat 5200 27), (mkRat 5200 27), 0, (mkRat (-5200) 27), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 16). -/
noncomputable def coordinateRow16 : Fin 9 → ℚ := ![(mkRat 23 400), (mkRat 23 400), (mkRat 11 160), (mkRat 11 160), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 69 400), (mkRat 23 100)]
/-- Rational coefficient vector 17 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow17 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-2600) 27), (mkRat 2600 27), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 18). -/
noncomputable def coordinateRow18 : Fin 9 → ℚ := ![(mkRat 29 520), (mkRat 29 520), (mkRat 29 520), (mkRat 43 650), (mkRat 29 260), (mkRat 317 2600), (mkRat 317 2600), (mkRat 231 1300), (mkRat 607 2600)]
/-- Rational coefficient vector 19 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow19 : Fin 9 → ℚ := ![0, 0, (mkRat 400 9), (mkRat 400 9), 0, (mkRat (-400) 9), 0, 0, 0]
/-- Rational coefficient vector 20 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow20 : Fin 9 → ℚ := ![0, 0, (mkRat (-5200) 27), 0, 0, (mkRat 2600 27), 0, 0, 0]
/-- Rational coefficient vector 21 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow21 : Fin 9 → ℚ := ![0, (mkRat (-2800) 9), 0, 0, (mkRat 1400 9), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 22). -/
noncomputable def coordinateRow22 : Fin 9 → ℚ := ![(mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 200), (mkRat 101 800), (mkRat 101 800), (mkRat 69 400), (mkRat 23 100)]
/-- Rational coefficient vector 23 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow23 : Fin 9 → ℚ := ![(mkRat 655 27), (mkRat 655 27), (mkRat 655 27), (mkRat 655 27), (mkRat 655 27), (mkRat (-115) 9), (mkRat (-115) 9), (mkRat (-115) 9), (mkRat (-115) 9)]
/-- Rational coefficient vector 24 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow24 : Fin 9 → ℚ := ![0, 0, (mkRat (-800) 9), (mkRat (-800) 9), 0, (mkRat 800 9), 0, 0, 0]
/-- Rational coefficient vector 25 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow25 : Fin 9 → ℚ := ![0, 0, (mkRat (-2600) 27), (mkRat 2600 27), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 26). -/
noncomputable def coordinateRow26 : Fin 9 → ℚ := ![(mkRat 1 20), (mkRat 13 200), (mkRat 13 200), (mkRat 13 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 9 50), (mkRat 23 100)]
/-- Rational coefficient vector 27 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow27 : Fin 9 → ℚ := ![(mkRat (-2200) 27), (mkRat (-2200) 27), 0, 0, (mkRat 2200 27), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 28). -/
noncomputable def coordinateRow28 : Fin 9 → ℚ := ![(mkRat 83 1600), (mkRat 193 3200), (mkRat 193 3200), (mkRat 193 3200), (mkRat 359 3200), (mkRat 193 1600), (mkRat 193 1600), (mkRat 579 3200), (mkRat 149 640)]
/-- Rational coefficient vector 29 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow29 : Fin 9 → ℚ := ![0, 0, (mkRat 400 3), 0, 0, (mkRat (-200) 3), 0, 0, 0]
/-- Rational coefficient vector 30 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow30 : Fin 9 → ℚ := ![0, (mkRat (-5200) 27), (mkRat 5200 27), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow31 : Fin 9 → ℚ := ![0, (mkRat 6400 27), 0, 0, (mkRat (-3200) 27), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 32). -/
noncomputable def coordinateRow32 : Fin 9 → ℚ := ![(mkRat 29 520), (mkRat 29 520), (mkRat 29 520), (mkRat 29 520), (mkRat 317 2600), (mkRat 317 2600), (mkRat 317 2600), (mkRat 231 1300), (mkRat 607 2600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 33). -/
noncomputable def coordinateRow33 : Fin 9 → ℚ := ![(mkRat 19 350), (mkRat 19 350), (mkRat 19 350), (mkRat 179 2800), (mkRat 331 2800), (mkRat 331 2800), (mkRat 331 2800), (mkRat 51 280), (mkRat 331 1400)]
/-- Rational coefficient vector 34 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow34 : Fin 9 → ℚ := ![(mkRat 262 9), (mkRat 262 9), (mkRat 262 9), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat 262 9), (mkRat (-46) 3)]
/-- Rational coefficient vector 35 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow35 : Fin 9 → ℚ := ![(mkRat 1703 27), (mkRat 1703 27), (mkRat (-299) 9), (mkRat (-299) 9), (mkRat 1703 27), (mkRat 1703 27), (mkRat (-299) 9), (mkRat (-299) 9), (mkRat (-299) 9)]
/-- Rational coefficient vector 36 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow36 : Fin 9 → ℚ := ![(mkRat (-1834) 27), (mkRat (-4634) 27), (mkRat (-1834) 27), (mkRat 322 9), (mkRat 322 9), (mkRat (-1834) 27), (mkRat 322 9), (mkRat 322 9), (mkRat 322 9)]
/-- Rational coefficient vector 37 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow37 : Fin 9 → ℚ := ![0, (mkRat 2600 27), (mkRat (-2600) 27), 0, (mkRat (-2600) 27), (mkRat 2600 27), 0, 0, 0]
/-- Rational coefficient vector 38 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow38 : Fin 9 → ℚ := ![0, (mkRat (-1400) 9), (mkRat 1400 9), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 39 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow39 : Fin 9 → ℚ := ![0, (mkRat (-2800) 27), (mkRat 2800 27), 0, (mkRat 2800 27), (mkRat (-2800) 27), 0, 0, 0]
/-- Rational coefficient vector 40 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow40 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1400) 9), (mkRat 1400 9), 0, 0, 0]
/-- Rational coefficient vector 41 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow41 : Fin 9 → ℚ := ![0, (mkRat (-2600) 27), (mkRat (-2600) 27), 0, (mkRat 2600 27), 0, 0, 0, 0]
/-- Rational coefficient vector 42 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow42 : Fin 9 → ℚ := ![(mkRat 655 27), (mkRat 1655 27), (mkRat 655 27), (mkRat (-115) 9), (mkRat (-115) 9), (mkRat 655 27), (mkRat (-115) 9), (mkRat (-115) 9), (mkRat (-115) 9)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 43). -/
noncomputable def coordinateRow43 : Fin 9 → ℚ := ![(mkRat 131 2200), (mkRat 131 2200), (mkRat 131 2200), (mkRat 131 2200), (mkRat 47 440), (mkRat 131 1100), (mkRat 131 1100), (mkRat 393 2200), (mkRat 131 550)]
/-- Rational coefficient vector 44 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow44 : Fin 9 → ℚ := ![(mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat 262 9), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat 262 9)]
/-- Rational coefficient vector 45 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow45 : Fin 9 → ℚ := ![(mkRat (-200) 3), (mkRat 200 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 46 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow46 : Fin 9 → ℚ := ![(mkRat 2200 27), (mkRat 2200 27), 0, 0, (mkRat (-2200) 27), 0, 0, 0, 0]
/-- Rational coefficient vector 47 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow47 : Fin 9 → ℚ := ![(mkRat (-3200) 27), (mkRat 3200 27), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 48). -/
noncomputable def coordinateRow48 : Fin 9 → ℚ := ![(mkRat 13 200), (mkRat 13 200), (mkRat 13 200), (mkRat 13 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 33 200), (mkRat 23 100)]
/-- Rational coefficient vector 49 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow49 : Fin 9 → ℚ := ![0, (mkRat (-800) 9), (mkRat 800 9), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 50 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow50 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-2200) 27), (mkRat 2200 27), 0, 0, 0]
/-- Rational coefficient vector 51 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow51 : Fin 9 → ℚ := ![0, 0, -2, 0, 0, 1, 0, 0, 0]
/-- Rational coefficient vector 52 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow52 : Fin 9 → ℚ := ![0, 0, -1, -1, 0, 1, 0, 0, 0]
/-- Rational coefficient vector 53 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow53 : Fin 9 → ℚ := ![0, -1, 1, 0, 1, -1, 0, 0, 0]
/-- Rational coefficient vector 54 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow54 : Fin 9 → ℚ := ![1, 1, 0, 0, -1, 0, 0, 0, 0]
/-- Rational coefficient vector 55 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow55 : Fin 9 → ℚ := ![0, 2, -2, 0, -1, 1, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 56). -/
noncomputable def coordinateRow56 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 117 1000), (mkRat 117 1000), (mkRat 117 1000), (mkRat 193 1000), (mkRat 193 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 57). -/
noncomputable def coordinateRow57 : Fin 9 → ℚ := ![(mkRat 1 24), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 120), (mkRat 23 120)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 58). -/
noncomputable def coordinateRow58 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 71 600), (mkRat 23 120), (mkRat 23 120)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 59). -/
noncomputable def coordinateRow59 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 93 800), (mkRat 93 800), (mkRat 19 100), (mkRat 19 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 60). -/
noncomputable def coordinateRow60 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 2 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 120), (mkRat 23 120)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 61). -/
noncomputable def coordinateRow61 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 19 100), (mkRat 77 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 62). -/
noncomputable def coordinateRow62 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 19 250), (mkRat 39 500), (mkRat 39 500), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 191 1000), (mkRat 193 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 63). -/
noncomputable def coordinateRow63 : Fin 9 → ℚ := ![(mkRat 79 2000), (mkRat 19 250), (mkRat 31 400), (mkRat 31 400), (mkRat 57 500), (mkRat 231 2000), (mkRat 231 2000), (mkRat 383 2000), (mkRat 193 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 64). -/
noncomputable def coordinateRow64 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 107 1400), (mkRat 31 400), (mkRat 31 400), (mkRat 159 1400), (mkRat 81 700), (mkRat 81 700), (mkRat 269 1400), (mkRat 269 1400)]
/-- Rational coefficient vector 65 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow65 : Fin 9 → ℚ := ![-115, (mkRat 155 3), -115, -115, (mkRat 155 3), (mkRat 155 3), -115, (mkRat 155 3), (mkRat 155 3)]
/-- Rational coefficient vector 66 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow66 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 67 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow67 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -300, 300, 0, 0]
/-- Rational coefficient vector 68 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow68 : Fin 9 → ℚ := ![92, (mkRat (-524) 3), 92, 92, 92, (mkRat 1076 3), 92, (mkRat (-524) 3), (mkRat (-524) 3)]
/-- Rational coefficient vector 69 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow69 : Fin 9 → ℚ := ![0, 0, -300, 300, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 70 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow70 : Fin 9 → ℚ := ![-138, 662, -138, -138, -138, -138, -138, -138, 262]
/-- Rational coefficient vector 71 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow71 : Fin 9 → ℚ := ![(mkRat (-345) 2), (mkRat (-345) 2), (mkRat 1655 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-1345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2)]
/-- Rational coefficient vector 72 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow72 : Fin 9 → ℚ := ![460, (mkRat (-2620) 3), (mkRat (-2620) 3), 460, (mkRat (-620) 3), (mkRat 3380 3), 460, (mkRat (-2620) 3), 460]
/-- Rational coefficient vector 73 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow73 : Fin 9 → ℚ := ![-322, (mkRat 1834 3), (mkRat 1834 3), -322, -322, -322, -322, (mkRat 1834 3), -322]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 74). -/
noncomputable def coordinateRow74 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 47 600), (mkRat 47 600), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 120), (mkRat 23 120)]
/-- Rational coefficient vector 75 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow75 : Fin 9 → ℚ := ![(mkRat 345 2), (mkRat (-1655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2)]
/-- Rational coefficient vector 76 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow76 : Fin 9 → ℚ := ![-207, 393, 393, -207, 93, -507, -207, 393, -207]
/-- Rational coefficient vector 77 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow77 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 78). -/
noncomputable def coordinateRow78 : Fin 9 → ℚ := ![(mkRat 137 3400), (mkRat 131 1700), (mkRat 131 1700), (mkRat 131 1700), (mkRat 387 3400), (mkRat 393 3400), (mkRat 393 3400), (mkRat 649 3400), (mkRat 131 680)]
/-- Rational coefficient vector 79 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow79 : Fin 9 → ℚ := ![-276, 524, 524, -276, 124, -676, -276, 124, 124]
/-- Rational coefficient vector 80 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow80 : Fin 9 → ℚ := ![(mkRat 391 2), (mkRat 391 2), (mkRat (-5627) 6), (mkRat 391 2), (mkRat (-2227) 6), (mkRat 4573 6), (mkRat 391 2), (mkRat (-2227) 6), (mkRat 391 2)]
/-- Rational coefficient vector 81 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow81 : Fin 9 → ℚ := ![230, (mkRat (-3310) 3), 230, 230, 230, 230, 230, (mkRat (-1310) 3), 230]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 82). -/
noncomputable def coordinateRow82 : Fin 9 → ℚ := ![(mkRat 199 5000), (mkRat 193 2500), (mkRat 193 2500), (mkRat 193 2500), (mkRat 567 5000), (mkRat 579 5000), (mkRat 579 5000), (mkRat 959 5000), (mkRat 959 5000)]
/-- Rational coefficient vector 83 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow83 : Fin 9 → ℚ := ![391, (mkRat (-2227) 3), (mkRat (-2227) 3), 391, (mkRat (-527) 3), (mkRat 2873 3), 391, (mkRat (-2227) 3), 391]
/-- Rational coefficient vector 84 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow84 : Fin 9 → ℚ := ![(mkRat (-575) 2), (mkRat 8275 6), (mkRat (-575) 2), (mkRat (-575) 2), (mkRat (-575) 2), (mkRat (-575) 2), (mkRat (-575) 2), (mkRat 3275 6), (mkRat (-575) 2)]
/-- Rational coefficient vector 85 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow85 : Fin 9 → ℚ := ![0, (mkRat (-2800) 3), (mkRat 2800 3), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 86). -/
noncomputable def coordinateRow86 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 39 500), (mkRat 39 500), (mkRat 39 500), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 191 1000), (mkRat 191 1000)]
/-- Rational coefficient vector 87 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow87 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, -400, 400]
/-- Rational coefficient vector 88 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow88 : Fin 9 → ℚ := ![(mkRat (-345) 2), (mkRat 1655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2)]
/-- Rational coefficient vector 89 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow89 : Fin 9 → ℚ := ![0, -600, 600, 0, 300, -300, 0, 0, 0]
/-- Rational coefficient vector 90 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow90 : Fin 9 → ℚ := ![(mkRat (-345) 2), (mkRat 655 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat 155 2), (mkRat (-845) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2)]
/-- Rational coefficient vector 91 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow91 : Fin 9 → ℚ := ![0, (mkRat 2500 3), (mkRat (-2500) 3), 0, (mkRat (-1250) 3), (mkRat 1250 3), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 92). -/
noncomputable def coordinateRow92 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 107 1400), (mkRat 107 1400), (mkRat 11 140), (mkRat 159 1400), (mkRat 81 700), (mkRat 81 700), (mkRat 269 1400), (mkRat 269 1400)]
/-- Rational coefficient vector 93 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow93 : Fin 9 → ℚ := ![-207, 393, 93, 93, 93, -507, -207, 93, 93]
/-- Rational coefficient vector 94 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow94 : Fin 9 → ℚ := ![322, (mkRat (-1834) 3), (mkRat (-1834) 3), 322, (mkRat (-434) 3), (mkRat 2366 3), 322, (mkRat (-434) 3), (mkRat (-434) 3)]
/-- Rational coefficient vector 95 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow95 : Fin 9 → ℚ := ![(mkRat (-391) 2), (mkRat 5627 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6)]
/-- Rational coefficient vector 96 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow96 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-1700) 3), (mkRat 1700 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 97). -/
noncomputable def coordinateRow97 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 1100), (mkRat 43 550), (mkRat 43 550), (mkRat 51 440), (mkRat 51 440), (mkRat 51 440), (mkRat 421 2200), (mkRat 421 2200)]
/-- Rational coefficient vector 98 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow98 : Fin 9 → ℚ := ![0, (mkRat 800 3), 0, 0, 0, (mkRat 800 3), 0, (mkRat (-800) 3), 0]
/-- Rational coefficient vector 99 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow99 : Fin 9 → ℚ := ![(mkRat 253 2), (mkRat (-3641) 6), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2), (mkRat (-1441) 6)]
/-- Rational coefficient vector 100 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow100 : Fin 9 → ℚ := ![-345, 655, 655, -345, 155, -845, -345, 155, 155]
/-- Rational coefficient vector 101 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow101 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, -500, 500]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 102). -/
noncomputable def coordinateRow102 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 121 1600), (mkRat 31 400), (mkRat 31 400), (mkRat 183 1600), (mkRat 93 800), (mkRat 93 800), (mkRat 307 1600), (mkRat 307 1600)]
/-- Rational coefficient vector 103 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow103 : Fin 9 → ℚ := ![368, (mkRat (-2096) 3), (mkRat (-2096) 3), 368, (mkRat (-496) 3), (mkRat 2704 3), 368, (mkRat (-496) 3), (mkRat (-496) 3)]
/-- Rational coefficient vector 104 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow104 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-2000) 3), (mkRat 2000 3)]
/-- Rational coefficient vector 105 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow105 : Fin 9 → ℚ := ![184, (mkRat (-2648) 3), 184, 184, 184, 184, 184, 184, (mkRat (-1048) 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 106). -/
noncomputable def coordinateRow106 : Fin 9 → ℚ := ![(mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 297 2600), (mkRat 303 2600), (mkRat 303 2600), (mkRat 497 2600), (mkRat 497 2600)]
/-- Rational coefficient vector 107 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow107 : Fin 9 → ℚ := ![-92, (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, -92, -92]
/-- Rational coefficient vector 108 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow108 : Fin 9 → ℚ := ![299, (mkRat (-1703) 3), (mkRat (-403) 3), (mkRat (-403) 3), (mkRat (-403) 3), (mkRat 2197 3), 299, (mkRat (-403) 3), (mkRat (-403) 3)]
/-- Rational coefficient vector 109 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow109 : Fin 9 → ℚ := ![0, 0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 110). -/
noncomputable def coordinateRow110 : Fin 9 → ℚ := ![(mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 297 2600), (mkRat 297 2600), (mkRat 303 2600), (mkRat 497 2600), (mkRat 503 2600)]
/-- Rational coefficient vector 111 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow111 : Fin 9 → ℚ := ![(mkRat 207 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2), (mkRat 207 2), (mkRat 207 2), (mkRat 807 2), (mkRat (-393) 2), (mkRat (-393) 2)]
/-- Rational coefficient vector 112 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow112 : Fin 9 → ℚ := ![(mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-3497) 6), (mkRat (-299) 2), (mkRat 1703 6), (mkRat 1703 6)]
/-- Rational coefficient vector 113 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow113 : Fin 9 → ℚ := ![0, 400, 0, 0, 0, 400, 0, -400, 0]
/-- Rational coefficient vector 114 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow114 : Fin 9 → ℚ := ![-138, 262, 662, -138, 262, -138, -138, -138, -138]
/-- Rational coefficient vector 115 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow115 : Fin 9 → ℚ := ![138, -262, 138, 138, 138, 538, 138, -662, 138]
/-- Rational coefficient vector 116 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow116 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 117 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow117 : Fin 9 → ℚ := ![161, (mkRat (-917) 3), (mkRat (-2317) 3), 161, (mkRat (-917) 3), 161, 161, 161, 161]
/-- Rational coefficient vector 118 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow118 : Fin 9 → ℚ := ![0, (mkRat 1700 3), 0, 0, 0, (mkRat 1700 3), 0, (mkRat (-1700) 3), 0]
/-- Rational coefficient vector 119 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow119 : Fin 9 → ℚ := ![(mkRat 391 2), (mkRat (-2227) 6), (mkRat 391 2), (mkRat 391 2), (mkRat 391 2), (mkRat 4573 6), (mkRat 391 2), (mkRat (-5627) 6), (mkRat 391 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 120). -/
noncomputable def coordinateRow120 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 183 1600), (mkRat 183 1600), (mkRat 93 800), (mkRat 307 1600), (mkRat 307 1600)]
/-- Rational coefficient vector 121 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow121 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-1300) 3), (mkRat 1300 3)]
/-- Rational coefficient vector 122 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow122 : Fin 9 → ℚ := ![-184, (mkRat 1048 3), -184, -184, -184, (mkRat (-2152) 3), -184, (mkRat 2648 3), -184]
/-- Rational coefficient vector 123 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow123 : Fin 9 → ℚ := ![0, 500, 0, 0, 0, 500, 0, -500, 0]
/-- Rational coefficient vector 124 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow124 : Fin 9 → ℚ := ![0, 0, 500, 0, 250, 250, 0, -500, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 125). -/
noncomputable def coordinateRow125 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 27 350), (mkRat 27 350), (mkRat 27 350), (mkRat 159 1400), (mkRat 23 200), (mkRat 163 1400), (mkRat 269 1400), (mkRat 269 1400)]
/-- Rational coefficient vector 126 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow126 : Fin 9 → ℚ := ![-184, (mkRat 1048 3), (mkRat 2648 3), -184, (mkRat 1048 3), -184, -184, -184, -184]
/-- Rational coefficient vector 127 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow127 : Fin 9 → ℚ := ![0, 0, -1400, 0, -700, -700, 0, 1400, 0]
/-- Rational coefficient vector 128 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow128 : Fin 9 → ℚ := ![0, (mkRat 2500 3), 0, 0, 0, (mkRat 2500 3), 0, (mkRat (-2500) 3), 0]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow129 : Fin 9 → ℚ := ![(mkRat (-483) 2), (mkRat 917 2), (mkRat (-483) 2), (mkRat (-483) 2), (mkRat (-483) 2), (mkRat (-1883) 2), (mkRat (-483) 2), (mkRat 2317 2), (mkRat (-483) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 130). -/
noncomputable def coordinateRow130 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 3 40), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 77 400), (mkRat 77 400)]
/-- Rational coefficient vector 131 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow131 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 132 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow132 : Fin 9 → ℚ := ![0, -400, 0, 0, 0, -400, 0, 400, 0]
/-- Rational coefficient vector 133 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow133 : Fin 9 → ℚ := ![(mkRat (-345) 2), (mkRat 655 2), (mkRat 1655 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2)]
/-- Rational coefficient vector 134 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow134 : Fin 9 → ℚ := ![(mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat 1345 2), (mkRat 345 2), (mkRat (-1655) 2), (mkRat 345 2)]
/-- Rational coefficient vector 135 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow135 : Fin 9 → ℚ := ![230, (mkRat (-1310) 3), 230, 230, 230, (mkRat 2690 3), 230, (mkRat (-3310) 3), 230]
/-- Rational coefficient vector 136 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow136 : Fin 9 → ℚ := ![0, 0, (mkRat 2800 3), 0, 0, (mkRat 2800 3), 0, (mkRat (-2800) 3), 0]
/-- Rational coefficient vector 137 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow137 : Fin 9 → ℚ := ![0, 0, 600, 0, 300, 300, 0, -600, 0]
/-- Rational coefficient vector 138 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow138 : Fin 9 → ℚ := ![(mkRat 253 2), (mkRat (-1441) 6), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2), (mkRat 2959 6), (mkRat 253 2), (mkRat (-1441) 6), (mkRat (-1441) 6)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 139). -/
noncomputable def coordinateRow139 : Fin 9 → ℚ := ![(mkRat 151 3800), (mkRat 29 380), (mkRat 29 380), (mkRat 37 475), (mkRat 87 760), (mkRat 87 760), (mkRat 441 3800), (mkRat 731 3800), (mkRat 731 3800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 140). -/
noncomputable def coordinateRow140 : Fin 9 → ℚ := ![(mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 297 2600), (mkRat 297 2600), (mkRat 303 2600), (mkRat 5 26), (mkRat 5 26)]
/-- Rational coefficient vector 141 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow141 : Fin 9 → ℚ := ![0, -400, 400, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 142 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow142 : Fin 9 → ℚ := ![(mkRat 437 2), (mkRat (-2489) 6), (mkRat (-6289) 6), (mkRat 437 2), (mkRat 437 2), (mkRat (-2489) 6), (mkRat 437 2), (mkRat 437 2), (mkRat 437 2)]
/-- Rational coefficient vector 143 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow143 : Fin 9 → ℚ := ![-299, (mkRat 1703 3), (mkRat 1703 3), -299, -299, -299, -299, (mkRat 1703 3), -299]
/-- Rational coefficient vector 144 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow144 : Fin 9 → ℚ := ![(mkRat (-483) 2), (mkRat 917 2), (mkRat 2317 2), (mkRat (-483) 2), (mkRat (-483) 2), (mkRat 917 2), (mkRat (-483) 2), (mkRat (-483) 2), (mkRat (-483) 2)]
/-- Rational coefficient vector 145 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow145 : Fin 9 → ℚ := ![0, 0, (mkRat (-2600) 3), 0, 0, (mkRat (-2600) 3), 0, (mkRat 2600 3), 0]
/-- Rational coefficient vector 146 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow146 : Fin 9 → ℚ := ![0, 0, 0, 0, -700, 700, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 147). -/
noncomputable def coordinateRow147 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 120), (mkRat 39 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 148). -/
noncomputable def coordinateRow148 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 39 500), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 193 1000), (mkRat 193 1000)]
/-- Rational coefficient vector 149 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow149 : Fin 9 → ℚ := ![(mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat 655 6), (mkRat 655 6), (mkRat 655 6), (mkRat (-115) 2), (mkRat (-115) 2)]
/-- Rational coefficient vector 150 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow150 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, -300, 300]
/-- Rational coefficient vector 151 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow151 : Fin 9 → ℚ := ![(mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-1345) 2), (mkRat 1655 2), (mkRat (-345) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 152). -/
noncomputable def coordinateRow152 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 29 150), (mkRat 29 150)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 153). -/
noncomputable def coordinateRow153 : Fin 9 → ℚ := ![(mkRat 131 3400), (mkRat 131 1700), (mkRat 131 1700), (mkRat 131 1700), (mkRat 387 3400), (mkRat 393 3400), (mkRat 393 3400), (mkRat 131 680), (mkRat 131 680)]
/-- Rational coefficient vector 154 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow154 : Fin 9 → ℚ := ![(mkRat 345 2), (mkRat (-655) 2), (mkRat (-1655) 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2)]
/-- Rational coefficient vector 155 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow155 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1700) 3), (mkRat 3400 3), (mkRat (-1700) 3), 0, 0]
/-- Rational coefficient vector 156 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow156 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -700, 700, 0, 0]
/-- Rational coefficient vector 157 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow157 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat 1300 3), (mkRat (-2600) 3), (mkRat 1300 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 158). -/
noncomputable def coordinateRow158 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 77 400), (mkRat 77 400)]
/-- Rational coefficient vector 159 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow159 : Fin 9 → ℚ := ![-138, 262, -138, -138, -138, -138, -538, 662, -138]
/-- Rational coefficient vector 160 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow160 : Fin 9 → ℚ := ![0, 0, (mkRat 3200 3), 0, (mkRat 1600 3), 0, (mkRat 1600 3), (mkRat (-3200) 3), 0]
/-- Rational coefficient vector 161 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow161 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat 393 2)]
/-- Rational coefficient vector 162 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow162 : Fin 9 → ℚ := ![(mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2), (mkRat 3497 6), (mkRat (-4303) 6), (mkRat 299 2)]
/-- Rational coefficient vector 163 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow163 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1300) 3), (mkRat 1300 3), 0, 0]
/-- Rational coefficient vector 164 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow164 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1600) 3), (mkRat 1600 3), 0, 0]
/-- Rational coefficient vector 165 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow165 : Fin 9 → ℚ := ![0, 0, (mkRat (-3400) 3), 0, (mkRat (-1700) 3), 0, (mkRat (-1700) 3), (mkRat 3400 3), 0]
/-- Rational coefficient vector 166 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow166 : Fin 9 → ℚ := ![(mkRat (-391) 2), (mkRat 2227 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-4573) 6), (mkRat 5627 6), (mkRat (-391) 2)]
/-- Rational coefficient vector 167 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow167 : Fin 9 → ℚ := ![-69, 331, -69, -69, -69, -69, -69, 131, -69]
/-- Rational coefficient vector 168 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow168 : Fin 9 → ℚ := ![69, 69, -331, 69, -131, 269, 69, -131, 69]
/-- Rational coefficient vector 169 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow169 : Fin 9 → ℚ := ![-69, 131, 131, -69, 31, -169, -69, 131, -69]
/-- Rational coefficient vector 170 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow170 : Fin 9 → ℚ := ![69, -131, -131, 69, -31, 169, 69, -31, -31]
/-- Rational coefficient vector 171 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow171 : Fin 9 → ℚ := ![69, -131, -31, -31, -31, 169, 69, -31, -31]
/-- Rational coefficient vector 172 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow172 : Fin 9 → ℚ := ![0, -1, 0, 0, 0, -1, 0, 1, 0]
/-- Rational coefficient vector 173 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow173 : Fin 9 → ℚ := ![69, -131, -331, 69, -131, 69, 69, 69, 69]
/-- Rational coefficient vector 174 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow174 : Fin 9 → ℚ := ![-69, 131, -69, -69, -69, -269, -69, 331, -69]
/-- Rational coefficient vector 175 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow175 : Fin 9 → ℚ := ![0, 0, -2, 0, -1, -1, 0, 2, 0]
/-- Rational coefficient vector 176 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow176 : Fin 9 → ℚ := ![0, 0, -1, 0, 0, -1, 0, 1, 0]
/-- Rational coefficient vector 177 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow177 : Fin 9 → ℚ := ![-69, 131, 331, -69, -69, 131, -69, -69, -69]
/-- Rational coefficient vector 178 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow178 : Fin 9 → ℚ := ![69, -131, 69, 69, 69, 69, 269, -331, 69]
/-- Rational coefficient vector 179 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow179 : Fin 9 → ℚ := ![0, 0, 2, 0, 1, 0, 1, -2, 0]
/-- Rational coefficient vector 180 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow180 : Fin 9 → ℚ := ![0, 0, 0, 0, 1, -2, 1, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 181). -/
noncomputable def coordinateRow181 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 2 25), (mkRat 2 25), (mkRat 2 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 3 20), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 182). -/
noncomputable def coordinateRow182 : Fin 9 → ℚ := ![(mkRat 41 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 117 1000), (mkRat 117 1000), (mkRat 117 1000), (mkRat 19 125), (mkRat 57 250)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 183). -/
noncomputable def coordinateRow183 : Fin 9 → ℚ := ![(mkRat 13 350), (mkRat 107 1400), (mkRat 107 1400), (mkRat 107 1400), (mkRat 81 700), (mkRat 81 700), (mkRat 81 700), (mkRat 31 200), (mkRat 81 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 184). -/
noncomputable def coordinateRow184 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 3 40), (mkRat 3 40), (mkRat 2 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 31 200), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 185). -/
noncomputable def coordinateRow185 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 71 600), (mkRat 23 150), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 186). -/
noncomputable def coordinateRow186 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 3 40), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 31 200), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 187). -/
noncomputable def coordinateRow187 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 7 30)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 188). -/
noncomputable def coordinateRow188 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 297 2600), (mkRat 303 2600), (mkRat 303 2600), (mkRat 2 13), (mkRat 3 13)]
/-- Rational coefficient vector 189 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow189 : Fin 9 → ℚ := ![(mkRat (-69) 2), (mkRat 131 2), (mkRat 131 2), (mkRat 131 2), (mkRat 131 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2)]
/-- Rational coefficient vector 190 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow190 : Fin 9 → ℚ := ![(mkRat 655 6), (mkRat 655 6), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat 655 6), (mkRat 655 6), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2)]
/-- Rational coefficient vector 191 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow191 : Fin 9 → ℚ := ![-161, (mkRat 917 3), -161, -161, (mkRat 917 3), -161, -161, (mkRat 917 3), -161]
/-- Rational coefficient vector 192 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow192 : Fin 9 → ℚ := ![0, 0, -200, 200, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 193). -/
noncomputable def coordinateRow193 : Fin 9 → ℚ := ![(mkRat 131 3400), (mkRat 131 1700), (mkRat 131 1700), (mkRat 131 1700), (mkRat 387 3400), (mkRat 393 3400), (mkRat 393 3400), (mkRat 131 850), (mkRat 393 1700)]
/-- Rational coefficient vector 194 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow194 : Fin 9 → ℚ := ![0, -300, 0, 0, 0, 0, 0, -300, 300]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 195). -/
noncomputable def coordinateRow195 : Fin 9 → ℚ := ![(mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 297 2600), (mkRat 297 2600), (mkRat 303 2600), (mkRat 2 13), (mkRat 3 13)]
/-- Rational coefficient vector 196 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow196 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1700) 3), (mkRat 1700 3), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 52 (vector 197). -/
noncomputable def coordinateRow197 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 47 300), (mkRat 23 100)]
/-- Rational coefficient vector 198 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow198 : Fin 9 → ℚ := ![-161, -161, -161, -161, (mkRat 917 3), -161, -161, -161, (mkRat 917 3)]
/-- Rational coefficient vector 199 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow199 : Fin 9 → ℚ := ![0, 300, 0, 0, 0, 0, 0, 300, -300]
/-- Rational coefficient vector 200 for linear forms on the atom exponents in the 9-atom cover, part 52. -/
noncomputable def coordinateRow200 : Fin 9 → ℚ := ![0, 1, 0, 0, 0, 0, 0, 1, -1]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex0 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, ![0, 0, (mkRat 5600 27), 0, 0, (mkRat (-2800) 27), 0, 0, 0], ![0, (mkRat (-2800) 9), (mkRat (-2800) 9), 0, (mkRat 1400 9), (mkRat 1400 9), 0, 0, 0], coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex1 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow16, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, ![0, (mkRat (-5600) 27), 0, 0, (mkRat 2800 27), 0, 0, 0, 0], ![0, (mkRat 800 9), (mkRat 800 9), 0, (mkRat (-400) 9), (mkRat (-400) 9), 0, 0, 0], coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex2 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow18, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow19, coordinateRow20, coordinateRow21, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex3 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow22, coordinateRow18, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow23, coordinateRow24, coordinateRow25, coordinateRow21, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex4 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow26, coordinateRow16, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow27, coordinateRow13, coordinateRow14, ![0, (mkRat 400 3), 0, 0, (mkRat (-200) 3), 0, 0, 0, 0], ![0, (mkRat (-800) 9), (mkRat 800 9), 0, (mkRat 400 9), (mkRat (-400) 9), 0, 0, 0], coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex5 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow26, coordinateRow28, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow27, coordinateRow13, coordinateRow14, coordinateRow29, ![0, (mkRat 6400 27), (mkRat (-6400) 27), 0, (mkRat (-3200) 27), (mkRat 3200 27), 0, 0, 0], coordinateRow30], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex6 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow18, coordinateRow28, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow27, coordinateRow13, coordinateRow19, coordinateRow20, coordinateRow31, coordinateRow30], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex7 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow22, coordinateRow18, coordinateRow28, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow27, coordinateRow23, coordinateRow24, coordinateRow25, coordinateRow31, coordinateRow30], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex8 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow32, coordinateRow33, coordinateRow3, coordinateRow5, coordinateRow18, coordinateRow7],
       ![coordinateRow9, coordinateRow10, coordinateRow34, coordinateRow35, coordinateRow36, coordinateRow12, ![(mkRat 262 9), (mkRat 262 9), (mkRat 262 9), (mkRat 262 9), (mkRat 262 9), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3)], coordinateRow37, coordinateRow38], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex9 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow32, coordinateRow33, coordinateRow3, coordinateRow5, coordinateRow6, coordinateRow7],
       ![coordinateRow9, coordinateRow10, coordinateRow34, coordinateRow35, coordinateRow36, coordinateRow12, ![(mkRat 262 9), (mkRat 662 9), (mkRat (-46) 3), (mkRat 262 9), (mkRat (-46) 3), (mkRat 262 9), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3)], coordinateRow39, coordinateRow40], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex10 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow32, coordinateRow33, ![(mkRat 47 880), (mkRat 47 880), (mkRat 131 2200), (mkRat 131 2200), (mkRat 131 1100), (mkRat 131 1100), (mkRat 131 1100), (mkRat 393 2200), (mkRat 131 550)], coordinateRow3, coordinateRow6, coordinateRow7],
       ![coordinateRow9, coordinateRow10, coordinateRow34, coordinateRow35, ![0, 0, (mkRat (-2800) 27), (mkRat 2800 27), 0, 0, 0, 0, 0], ![(mkRat (-2882) 27), (mkRat (-7282) 27), (mkRat 506 9), (mkRat (-2882) 27), (mkRat 506 9), (mkRat (-2882) 27), (mkRat 506 9), (mkRat 506 9), (mkRat 506 9)], coordinateRow12, ![(mkRat 1834 27), (mkRat 1834 27), (mkRat 1834 27), (mkRat 1834 27), (mkRat 1834 27), (mkRat (-322) 9), (mkRat (-322) 9), (mkRat (-322) 9), (mkRat (-322) 9)], coordinateRow40], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex11 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow32, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow18, coordinateRow7],
       ![coordinateRow9, coordinateRow10, coordinateRow34, coordinateRow41, coordinateRow12, coordinateRow42, ![0, (mkRat (-400) 9), 0, (mkRat 400 9), (mkRat 400 9), (mkRat (-400) 9), 0, 0, 0], coordinateRow37, coordinateRow38], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex12 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow32, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7],
       ![coordinateRow9, coordinateRow10, coordinateRow34, coordinateRow41, coordinateRow12, coordinateRow42, coordinateRow14, coordinateRow39, coordinateRow40], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex13 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow32, coordinateRow3, coordinateRow4, coordinateRow22, coordinateRow18, coordinateRow7],
       ![coordinateRow9, coordinateRow10, coordinateRow34, coordinateRow41, coordinateRow12, coordinateRow23, ![0, (mkRat 800 9), 0, (mkRat (-800) 9), (mkRat (-800) 9), (mkRat 800 9), 0, 0, 0], coordinateRow25, coordinateRow38], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex14 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow26, coordinateRow16, coordinateRow43, coordinateRow8],
       ![coordinateRow44, coordinateRow10, coordinateRow11, coordinateRow13, coordinateRow14, coordinateRow45, ![(mkRat 400 9), (mkRat (-400) 9), (mkRat 800 9), 0, 0, (mkRat (-400) 9), 0, 0, 0], coordinateRow46, ![(mkRat (-2600) 27), (mkRat (-2600) 27), 0, 0, 0, (mkRat 2600 27), 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex15 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow26, coordinateRow43, coordinateRow28, coordinateRow8],
       ![coordinateRow44, coordinateRow10, coordinateRow11, coordinateRow13, coordinateRow14, coordinateRow29, coordinateRow46, ![(mkRat (-3200) 27), (mkRat 3200 27), (mkRat (-6400) 27), 0, 0, (mkRat 3200 27), 0, 0, 0], coordinateRow30], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex16 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow18, coordinateRow43, coordinateRow28, coordinateRow8],
       ![coordinateRow44, coordinateRow10, coordinateRow11, coordinateRow13, coordinateRow19, coordinateRow20, coordinateRow46, coordinateRow47, coordinateRow30], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex17 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow26, coordinateRow16, coordinateRow48, coordinateRow43],
       ![coordinateRow44, coordinateRow10, coordinateRow11, ![(mkRat (-115) 9), (mkRat (-115) 9), (mkRat (-115) 9), (mkRat (-115) 9), (mkRat 655 27), (mkRat 1655 27), (mkRat (-115) 9), (mkRat (-115) 9), (mkRat (-115) 9)], coordinateRow14, coordinateRow45, coordinateRow49, ![(mkRat 200 3), (mkRat 200 3), 0, 0, 0, (mkRat (-200) 3), 0, 0, 0], coordinateRow50], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex18 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow22, coordinateRow18, coordinateRow43, coordinateRow28, coordinateRow8],
       ![coordinateRow44, coordinateRow10, coordinateRow11, coordinateRow23, coordinateRow24, coordinateRow25, coordinateRow46, coordinateRow47, coordinateRow30], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex19 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow5, coordinateRow26, coordinateRow16, ![(mkRat 31 500), (mkRat 31 500), (mkRat 31 500), (mkRat 31 500), (mkRat 221 2000), (mkRat 221 2000), (mkRat 31 250), (mkRat 69 400), (mkRat 469 2000)], coordinateRow48, coordinateRow43],
       ![coordinateRow44, ![(mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat 262 9), (mkRat 262 9), (mkRat 262 9), (mkRat (-46) 3), (mkRat (-46) 3)], coordinateRow11, coordinateRow14, coordinateRow45, coordinateRow49, ![(mkRat 230 9), (mkRat 230 9), (mkRat 230 9), (mkRat 230 9), (mkRat (-1310) 27), (mkRat (-3310) 27), (mkRat 230 9), (mkRat 230 9), (mkRat 230 9)], ![(mkRat 131 3), (mkRat 131 3), -23, -23, (mkRat 131 3), (mkRat 131 3), -23, -23, -23], coordinateRow50], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex20 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64],
       ![coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow71, coordinateRow72, coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex21 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow74, coordinateRow64],
       ![coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow75, coordinateRow76, coordinateRow77], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex22 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow78, coordinateRow63, coordinateRow64],
       ![coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow79, coordinateRow80, coordinateRow81, coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex23 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow78, coordinateRow82, coordinateRow64],
       ![coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow79, coordinateRow83, coordinateRow84, coordinateRow85], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex24 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow86, coordinateRow74, coordinateRow64],
       ![coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow77], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex25 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow86, coordinateRow82, coordinateRow64],
       ![coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow87, coordinateRow90, coordinateRow91, coordinateRow85], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex26 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow92, coordinateRow78, coordinateRow63, coordinateRow64],
       ![coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow93, coordinateRow94, coordinateRow95, coordinateRow81, coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex27 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow92, coordinateRow78, coordinateRow82, coordinateRow64],
       ![coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow93, coordinateRow94, coordinateRow96, coordinateRow84, coordinateRow85], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex28 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow97, coordinateRow62, coordinateRow63, coordinateRow64],
       ![coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow98, coordinateRow69, coordinateRow99, coordinateRow100, coordinateRow72, coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex29 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow97, coordinateRow62, coordinateRow74, coordinateRow64],
       ![coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow98, coordinateRow69, coordinateRow99, coordinateRow101, coordinateRow76, coordinateRow77], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex30 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow97, coordinateRow102, coordinateRow63, coordinateRow64],
       ![coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow98, coordinateRow69, ![(mkRat (-253) 2), (mkRat (-253) 2), (mkRat 3641 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-2959) 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2)], coordinateRow103, coordinateRow104, coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex31 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow92, coordinateRow102, coordinateRow63, coordinateRow64],
       ![coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow98, ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)], ![161, 161, (mkRat (-2317) 3), 161, (mkRat (-917) 3), (mkRat 1883 3), 161, (mkRat (-917) 3), 161], coordinateRow105, coordinateRow104, coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex32 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow106, coordinateRow92, coordinateRow78, coordinateRow63, coordinateRow64],
       ![coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow95, coordinateRow81, coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex33 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow106, coordinateRow92, coordinateRow78, coordinateRow82, coordinateRow64],
       ![coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow96, coordinateRow84, coordinateRow85], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex34 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow106, coordinateRow92, coordinateRow102, coordinateRow63, coordinateRow64],
       ![coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow107, ![(mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 3497 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2)], coordinateRow109, coordinateRow105, coordinateRow104, coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex35 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow110, coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64],
       ![coordinateRow65, coordinateRow66, coordinateRow111, coordinateRow112, coordinateRow69, coordinateRow113, coordinateRow71, coordinateRow72, coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex36 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow110, coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow74, coordinateRow64],
       ![coordinateRow65, coordinateRow66, coordinateRow111, coordinateRow112, coordinateRow69, coordinateRow113, coordinateRow75, coordinateRow76, coordinateRow77], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex37 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow110, coordinateRow60, coordinateRow61, coordinateRow78, coordinateRow63, coordinateRow64],
       ![coordinateRow65, coordinateRow66, coordinateRow111, coordinateRow112, coordinateRow69, coordinateRow114, coordinateRow80, coordinateRow81, coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex38 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow110, coordinateRow60, coordinateRow61, coordinateRow78, coordinateRow82, coordinateRow64],
       ![coordinateRow65, coordinateRow66, coordinateRow111, coordinateRow112, coordinateRow69, coordinateRow114, coordinateRow83, coordinateRow84, coordinateRow85], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex39 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow110, coordinateRow60, coordinateRow61, coordinateRow86, coordinateRow74, coordinateRow64],
       ![coordinateRow65, coordinateRow66, coordinateRow111, coordinateRow112, coordinateRow69, coordinateRow115, coordinateRow88, coordinateRow89, coordinateRow77], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex40 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow110, coordinateRow60, coordinateRow61, coordinateRow86, coordinateRow82, coordinateRow64],
       ![coordinateRow65, coordinateRow66, coordinateRow111, coordinateRow112, coordinateRow69, coordinateRow115, coordinateRow90, coordinateRow91, coordinateRow85], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex41 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow110, coordinateRow60, coordinateRow92, coordinateRow78, coordinateRow63, coordinateRow64],
       ![coordinateRow65, coordinateRow66, coordinateRow111, coordinateRow112, coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow81, coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex42 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow110, coordinateRow60, coordinateRow92, coordinateRow78, coordinateRow82, coordinateRow64],
       ![coordinateRow65, coordinateRow66, coordinateRow111, coordinateRow112, coordinateRow116, coordinateRow117, coordinateRow119, coordinateRow84, coordinateRow85], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex43 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow110, coordinateRow60, coordinateRow120, coordinateRow86, coordinateRow74, coordinateRow64],
       ![coordinateRow65, coordinateRow66, coordinateRow111, coordinateRow121, coordinateRow69, coordinateRow122, coordinateRow123, coordinateRow89, coordinateRow77], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex44 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow110, coordinateRow60, coordinateRow120, coordinateRow86, coordinateRow82, coordinateRow64],
       ![coordinateRow65, coordinateRow66, coordinateRow111, coordinateRow121, coordinateRow69, coordinateRow122, coordinateRow124, coordinateRow91, coordinateRow85], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex45 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow110, coordinateRow60, coordinateRow120, coordinateRow125, coordinateRow82, coordinateRow64],
       ![coordinateRow65, coordinateRow66, coordinateRow111, coordinateRow121, coordinateRow69, coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow85], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex46 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow110, coordinateRow60, coordinateRow92, coordinateRow125, coordinateRow82, coordinateRow64],
       ![coordinateRow65, coordinateRow66, coordinateRow111, coordinateRow121, coordinateRow116, coordinateRow117, coordinateRow129, coordinateRow128, coordinateRow85], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex47 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow130, coordinateRow58, coordinateRow110, coordinateRow60, coordinateRow62, coordinateRow63, coordinateRow64],
       ![coordinateRow65, coordinateRow131, coordinateRow132, coordinateRow111, coordinateRow112, coordinateRow69, coordinateRow133, coordinateRow72, coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex48 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow130, coordinateRow58, coordinateRow110, coordinateRow60, coordinateRow62, coordinateRow74, coordinateRow64],
       ![coordinateRow65, coordinateRow131, coordinateRow132, coordinateRow111, coordinateRow112, coordinateRow69, coordinateRow134, coordinateRow76, coordinateRow77], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex49 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow130, coordinateRow58, coordinateRow110, coordinateRow60, coordinateRow92, coordinateRow63, coordinateRow64],
       ![coordinateRow65, coordinateRow131, coordinateRow132, coordinateRow111, coordinateRow112, coordinateRow116, coordinateRow117, coordinateRow135, coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex50 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow130, coordinateRow58, coordinateRow110, coordinateRow60, coordinateRow120, coordinateRow125, coordinateRow64],
       ![coordinateRow65, coordinateRow131, coordinateRow132, coordinateRow111, coordinateRow121, coordinateRow69, coordinateRow126, coordinateRow127, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex51 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow130, coordinateRow58, coordinateRow110, coordinateRow60, coordinateRow120, coordinateRow74, coordinateRow64],
       ![coordinateRow65, coordinateRow131, coordinateRow132, coordinateRow111, coordinateRow121, coordinateRow69, coordinateRow122, coordinateRow137, coordinateRow77], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex52 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow130, coordinateRow58, coordinateRow110, coordinateRow60, coordinateRow92, coordinateRow125, coordinateRow64],
       ![coordinateRow65, coordinateRow131, coordinateRow132, coordinateRow111, coordinateRow121, coordinateRow116, coordinateRow117, coordinateRow129, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex53 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow130, coordinateRow58, coordinateRow60, coordinateRow97, coordinateRow62, coordinateRow63, coordinateRow64],
       ![coordinateRow65, coordinateRow131, coordinateRow132, coordinateRow67, coordinateRow69, coordinateRow138, coordinateRow100, coordinateRow72, coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex54 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow130, coordinateRow58, coordinateRow60, coordinateRow97, coordinateRow62, coordinateRow74, coordinateRow64],
       ![coordinateRow65, coordinateRow131, coordinateRow132, coordinateRow67, coordinateRow69, coordinateRow138, coordinateRow101, coordinateRow76, coordinateRow77], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex55 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow130, coordinateRow58, coordinateRow60, coordinateRow97, coordinateRow102, coordinateRow63, coordinateRow64],
       ![coordinateRow65, coordinateRow131, coordinateRow132, coordinateRow67, coordinateRow69, ![(mkRat (-253) 2), (mkRat 1441 6), (mkRat 3641 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2)], coordinateRow103, coordinateRow104, coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex56 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow130, coordinateRow58, coordinateRow60, coordinateRow92, coordinateRow102, coordinateRow63, coordinateRow64],
       ![coordinateRow65, coordinateRow131, coordinateRow132, coordinateRow67, coordinateRow116, coordinateRow117, ![184, (mkRat (-1048) 3), 184, 184, 184, (mkRat 2152 3), 184, (mkRat (-1048) 3), (mkRat (-1048) 3)], coordinateRow104, coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex57 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow130, coordinateRow58, coordinateRow110, coordinateRow60, coordinateRow92, coordinateRow139, coordinateRow140],
       ![coordinateRow65, coordinateRow131, coordinateRow141, coordinateRow111, coordinateRow121, coordinateRow116, coordinateRow77, coordinateRow142, coordinateRow143], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex58 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow130, coordinateRow58, coordinateRow110, coordinateRow60, coordinateRow92, coordinateRow125, coordinateRow140],
       ![coordinateRow65, coordinateRow131, coordinateRow141, coordinateRow111, coordinateRow121, coordinateRow116, coordinateRow117, coordinateRow144, coordinateRow145], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex59 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow130, coordinateRow58, coordinateRow110, coordinateRow60, coordinateRow120, coordinateRow125, coordinateRow140],
       ![coordinateRow65, coordinateRow131, coordinateRow141, coordinateRow111, coordinateRow121, coordinateRow69, coordinateRow126, coordinateRow146, coordinateRow145], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex60 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow130, coordinateRow147, coordinateRow60, coordinateRow148, coordinateRow92, coordinateRow139, coordinateRow140],
       ![coordinateRow149, coordinateRow131, coordinateRow141, coordinateRow150, coordinateRow116, coordinateRow151, coordinateRow77, ![437, (mkRat (-2489) 3), (mkRat (-2489) 3), 437, 437, (mkRat (-589) 3), (mkRat 3211 3), (mkRat (-2489) 3), 437], coordinateRow143], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex61 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow130, coordinateRow147, coordinateRow60, coordinateRow148, coordinateRow92, coordinateRow125, coordinateRow140],
       ![coordinateRow149, coordinateRow131, coordinateRow141, coordinateRow150, coordinateRow116, coordinateRow151, ![322, (mkRat (-1834) 3), (mkRat (-1834) 3), 322, (mkRat (-434) 3), 322, (mkRat 2366 3), (mkRat (-1834) 3), 322], ![-483, 917, 917, -483, -483, 217, -1183, 917, -483], ![299, (mkRat (-1703) 3), (mkRat (-1703) 3), 299, 299, (mkRat (-1703) 3), (mkRat 3497 3), (mkRat (-1703) 3), 299]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex62 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow130, coordinateRow147, coordinateRow60, coordinateRow148, coordinateRow152, coordinateRow153, coordinateRow125],
       ![coordinateRow149, coordinateRow131, coordinateRow141, coordinateRow150, coordinateRow116, coordinateRow154, ![-207, 393, 393, -207, 393, -807, -207, 393, -207], coordinateRow155, coordinateRow156], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex63 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow130, coordinateRow147, coordinateRow60, coordinateRow148, coordinateRow152, coordinateRow125, coordinateRow140],
       ![coordinateRow149, coordinateRow131, coordinateRow141, coordinateRow150, coordinateRow116, coordinateRow154, ![-207, 393, 393, -207, 93, -207, -507, 393, -207], coordinateRow146, coordinateRow157], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex64 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow130, coordinateRow147, coordinateRow60, coordinateRow148, coordinateRow92, coordinateRow153, coordinateRow125],
       ![coordinateRow149, coordinateRow131, coordinateRow141, coordinateRow150, coordinateRow116, ![0, 0, -500, 0, 0, -500, 0, 500, 0], ![161, (mkRat (-917) 3), (mkRat (-917) 3), 161, (mkRat (-917) 3), (mkRat 1883 3), 161, (mkRat (-917) 3), 161], ![(mkRat (-391) 2), (mkRat 2227 6), (mkRat 2227 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6), (mkRat (-4573) 6), (mkRat 2227 6), (mkRat (-391) 2)], coordinateRow156], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex65 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow130, coordinateRow147, coordinateRow60, coordinateRow158, coordinateRow152, coordinateRow153, coordinateRow125],
       ![coordinateRow149, coordinateRow131, coordinateRow141, coordinateRow150, coordinateRow69, coordinateRow114, ![0, 0, -600, 0, 0, -600, 0, 600, 0], coordinateRow155, coordinateRow156], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex66 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow130, coordinateRow147, coordinateRow60, coordinateRow158, coordinateRow152, coordinateRow125, coordinateRow140],
       ![coordinateRow149, coordinateRow131, coordinateRow141, coordinateRow150, coordinateRow69, coordinateRow114, ![0, 0, -600, 0, -300, 0, -300, 600, 0], coordinateRow146, coordinateRow157], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex67 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow130, coordinateRow147, coordinateRow60, coordinateRow158, coordinateRow120, coordinateRow125, coordinateRow140],
       ![coordinateRow149, coordinateRow131, coordinateRow141, coordinateRow150, coordinateRow69, coordinateRow159, coordinateRow160, coordinateRow146, coordinateRow145], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow130, coordinateRow147, coordinateRow110, coordinateRow60, coordinateRow92, coordinateRow139, coordinateRow140],
       ![coordinateRow149, coordinateRow131, coordinateRow141, coordinateRow161, coordinateRow162, coordinateRow116, coordinateRow77, coordinateRow142, coordinateRow143], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow130, coordinateRow147, coordinateRow110, coordinateRow60, coordinateRow92, coordinateRow125, coordinateRow140],
       ![coordinateRow149, coordinateRow131, coordinateRow141, coordinateRow161, coordinateRow162, coordinateRow116, coordinateRow117, coordinateRow144, coordinateRow145], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow130, coordinateRow147, coordinateRow110, coordinateRow60, coordinateRow120, coordinateRow125, coordinateRow140],
       ![coordinateRow149, coordinateRow131, coordinateRow141, coordinateRow161, coordinateRow162, coordinateRow69, coordinateRow126, coordinateRow146, coordinateRow145], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow130, coordinateRow147, coordinateRow110, coordinateRow60, coordinateRow62, coordinateRow63, coordinateRow64],
       ![coordinateRow149, coordinateRow131, coordinateRow132, coordinateRow161, coordinateRow163, coordinateRow69, coordinateRow133, coordinateRow72, coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 52. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow130, coordinateRow147, coordinateRow110, coordinateRow60, coordinateRow62, coordinateRow74, coordinateRow64],
       ![coordinateRow149, coordinateRow131, coordinateRow132, coordinateRow161, coordinateRow163, coordinateRow69, coordinateRow134, coordinateRow76, coordinateRow77], 0, []⟩

end LeanGoldbach.CubeRootNinePolytopePart52
