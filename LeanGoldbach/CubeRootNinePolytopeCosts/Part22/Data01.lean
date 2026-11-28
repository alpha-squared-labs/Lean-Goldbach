/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootNinePolytopePart22

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 0). -/
noncomputable def coordinateRow0 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 120), (mkRat 31 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 1). -/
noncomputable def coordinateRow1 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 59 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 31 160), (mkRat 49 160)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 2). -/
noncomputable def coordinateRow2 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 19 100), (mkRat 49 160)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 3). -/
noncomputable def coordinateRow3 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 2 25), (mkRat 23 200), (mkRat 23 120), (mkRat 23 75)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 4). -/
noncomputable def coordinateRow4 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 47 600), (mkRat 47 600), (mkRat 23 200), (mkRat 23 120), (mkRat 23 75)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 5). -/
noncomputable def coordinateRow5 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 39 200), (mkRat 23 75)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 6). -/
noncomputable def coordinateRow6 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 121 1600), (mkRat 121 1600), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 31 160), (mkRat 49 160)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 7). -/
noncomputable def coordinateRow7 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 1 25), (mkRat 61 800), (mkRat 61 800), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 77 400), (mkRat 123 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 8). -/
noncomputable def coordinateRow8 : Fin 9 → ℚ := ![(mkRat 13 350), (mkRat 11 280), (mkRat 107 1400), (mkRat 107 1400), (mkRat 31 400), (mkRat 31 400), (mkRat 81 700), (mkRat 269 1400), (mkRat 431 1400)]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow9 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow10 : Fin 9 → ℚ := ![0, 0, (mkRat (-800) 3), (mkRat 800 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow11 : Fin 9 → ℚ := ![(mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, (mkRat 524 3), -92, -92]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow12 : Fin 9 → ℚ := ![0, 0, 0, 0, -300, 300, 0, 0, 0]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow13 : Fin 9 → ℚ := ![0, -300, 0, 0, 600, 0, -300, 0, 0]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow14 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 15 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow15 : Fin 9 → ℚ := ![(mkRat (-2800) 3), (mkRat (-1400) 3), 0, 0, 0, 0, (mkRat 1400 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 16). -/
noncomputable def coordinateRow16 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 19 250), (mkRat 31 400), (mkRat 31 400), (mkRat 117 1000), (mkRat 193 1000), (mkRat 307 1000)]
/-- Rational coefficient vector 17 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow17 : Fin 9 → ℚ := ![(mkRat 1600 3), (mkRat 1600 3), 0, (mkRat (-1600) 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 18 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow18 : Fin 9 → ℚ := ![(mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 19). -/
noncomputable def coordinateRow19 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 297 2600), (mkRat 503 2600), (mkRat 4 13)]
/-- Rational coefficient vector 20 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow20 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 21 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow21 : Fin 9 → ℚ := ![800, 800, 0, -800, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 22). -/
noncomputable def coordinateRow22 : Fin 9 → ℚ := ![(mkRat 5 136), (mkRat 131 3400), (mkRat 131 1700), (mkRat 131 1700), (mkRat 131 1700), (mkRat 131 1700), (mkRat 393 3400), (mkRat 131 680), (mkRat 131 425)]
/-- Rational coefficient vector 23 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow23 : Fin 9 → ℚ := ![0, (mkRat 1400 3), 0, (mkRat (-2800) 3), 0, 0, (mkRat 1400 3), 0, 0]
/-- Rational coefficient vector 24 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow24 : Fin 9 → ℚ := ![(mkRat (-1700) 3), (mkRat (-1700) 3), 0, (mkRat 1700 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 25 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow25 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 26 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow26 : Fin 9 → ℚ := ![0, (mkRat 2800 3), 0, (mkRat (-1400) 3), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 27). -/
noncomputable def coordinateRow27 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 97 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 303 2600), (mkRat 503 2600), (mkRat 4 13)]
/-- Rational coefficient vector 28 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow28 : Fin 9 → ℚ := ![0, (mkRat (-2600) 3), 0, (mkRat 1300 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 29 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow29 : Fin 9 → ℚ := ![(mkRat (-1700) 3), (mkRat 1700 3), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 30). -/
noncomputable def coordinateRow30 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 9 80), (mkRat 31 160), (mkRat 49 160)]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow31 : Fin 9 → ℚ := ![-600, -600, 0, 0, 600, 0, 0, 0, 0]
/-- Rational coefficient vector 32 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow32 : Fin 9 → ℚ := ![(mkRat 1600 3), (mkRat 800 3), 0, 0, 0, 0, (mkRat (-800) 3), 0, 0]
/-- Rational coefficient vector 33 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow33 : Fin 9 → ℚ := ![-400, 400, 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 34). -/
noncomputable def coordinateRow34 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 39 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 39 500), (mkRat 39 500), (mkRat 23 200), (mkRat 193 1000), (mkRat 153 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 35). -/
noncomputable def coordinateRow35 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 151 3800), (mkRat 29 380), (mkRat 29 380), (mkRat 37 475), (mkRat 37 475), (mkRat 87 760), (mkRat 731 3800), (mkRat 583 1900)]
/-- Rational coefficient vector 36 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow36 : Fin 9 → ℚ := ![-92, -92, (mkRat 524 3), (mkRat 524 3), -92, -92, -92, (mkRat 524 3), -92]
/-- Rational coefficient vector 37 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow37 : Fin 9 → ℚ := ![(mkRat (-2152) 3), -184, (mkRat 1048 3), -184, -184, -184, (mkRat 1048 3), (mkRat 1048 3), -184]
/-- Rational coefficient vector 38 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow38 : Fin 9 → ℚ := ![(mkRat (-1900) 3), (mkRat 1900 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 39 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow39 : Fin 9 → ℚ := ![(mkRat 8911 6), (mkRat 5111 6), (mkRat (-2489) 6), (mkRat (-2489) 6), (mkRat 437 2), (mkRat 437 2), (mkRat (-2489) 6), (mkRat (-2489) 6), (mkRat 437 2)]
/-- Rational coefficient vector 40 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow40 : Fin 9 → ℚ := ![0, 0, 0, -600, 600, 0, 0, 0, 0]
/-- Rational coefficient vector 41 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow41 : Fin 9 → ℚ := ![0, (mkRat (-800) 3), 0, (mkRat 1600 3), 0, 0, (mkRat (-800) 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 42). -/
noncomputable def coordinateRow42 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 77 400), (mkRat 123 400)]
/-- Rational coefficient vector 43 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow43 : Fin 9 → ℚ := ![(mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, -92, -92, (mkRat 524 3), -92]
/-- Rational coefficient vector 44 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow44 : Fin 9 → ℚ := ![-262, -662, -262, 938, 138, 138, -262, -262, 138]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 45). -/
noncomputable def coordinateRow45 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 79 1000), (mkRat 117 1000), (mkRat 193 1000), (mkRat 307 1000)]
/-- Rational coefficient vector 46 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow46 : Fin 9 → ℚ := ![0, -300, 0, 0, 300, 300, -300, 0, 0]
/-- Rational coefficient vector 47 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow47 : Fin 9 → ℚ := ![0, (mkRat 1000 3), 0, 0, (mkRat (-2000) 3), 0, (mkRat 1000 3), 0, 0]
/-- Rational coefficient vector 48 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow48 : Fin 9 → ℚ := ![(mkRat 800 3), (mkRat (-800) 3), 0, (mkRat (-1600) 3), (mkRat 1600 3), 0, 0, 0, 0]
/-- Rational coefficient vector 49 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow49 : Fin 9 → ℚ := ![(mkRat (-2800) 3), (mkRat (-2800) 3), 0, 0, (mkRat 2800 3), 0, 0, 0, 0]
/-- Rational coefficient vector 50 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow50 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat 993 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 51 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow51 : Fin 9 → ℚ := ![(mkRat (-1300) 3), (mkRat 1300 3), 0, (mkRat 2600 3), (mkRat (-2600) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 52 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow52 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-2800) 3), (mkRat 2800 3), 0, 0, 0, 0]
/-- Rational coefficient vector 53 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow53 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-2000) 3), (mkRat 2000 3), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 54). -/
noncomputable def coordinateRow54 : Fin 9 → ℚ := ![(mkRat 13 350), (mkRat 11 280), (mkRat 107 1400), (mkRat 107 1400), (mkRat 107 1400), (mkRat 11 140), (mkRat 81 700), (mkRat 269 1400), (mkRat 431 1400)]
/-- Rational coefficient vector 55 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow55 : Fin 9 → ℚ := ![(mkRat 655 3), -115, (mkRat 655 3), (mkRat (-1345) 3), -115, -115, (mkRat 655 3), (mkRat 655 3), -115]
/-- Rational coefficient vector 56 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow56 : Fin 9 → ℚ := ![(mkRat (-917) 3), (mkRat 1883 3), (mkRat (-917) 3), (mkRat 1883 3), (mkRat (-2317) 3), 161, 161, (mkRat (-917) 3), 161]
/-- Rational coefficient vector 57 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow57 : Fin 9 → ℚ := ![(mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2)]
/-- Rational coefficient vector 58 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow58 : Fin 9 → ℚ := ![(mkRat 1703 6), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 59). -/
noncomputable def coordinateRow59 : Fin 9 → ℚ := ![(mkRat 41 1000), (mkRat 41 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 117 1000), (mkRat 193 1000), (mkRat 38 125)]
/-- Rational coefficient vector 60 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow60 : Fin 9 → ℚ := ![(mkRat 524 3), -92, (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, -92]
/-- Rational coefficient vector 61 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow61 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0]
/-- Rational coefficient vector 62 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow62 : Fin 9 → ℚ := ![0, (mkRat 500 3), 0, 0, (mkRat (-500) 3), (mkRat (-500) 3), (mkRat 500 3), 0, 0]
/-- Rational coefficient vector 63 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow63 : Fin 9 → ℚ := ![(mkRat (-2800) 3), 0, 0, 0, 0, (mkRat (-2800) 3), (mkRat 2800 3), 0, 0]
/-- Rational coefficient vector 64 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow64 : Fin 9 → ℚ := ![800, 0, 0, -800, 800, 800, -800, 0, 0]
/-- Rational coefficient vector 65 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow65 : Fin 9 → ℚ := ![(mkRat (-1700) 3), 0, 0, (mkRat 1700 3), (mkRat (-1700) 3), (mkRat (-1700) 3), (mkRat 1700 3), 0, 0]
/-- Rational coefficient vector 66 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow66 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 67). -/
noncomputable def coordinateRow67 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 1 24), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 120), (mkRat 23 75)]
/-- Rational coefficient vector 68 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow68 : Fin 9 → ℚ := ![(mkRat 655 6), (mkRat (-115) 2), (mkRat 655 6), (mkRat (-1345) 6), (mkRat 655 6), (mkRat (-1345) 6), (mkRat 655 6), (mkRat 655 6), (mkRat (-115) 2)]
/-- Rational coefficient vector 69 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow69 : Fin 9 → ℚ := ![(mkRat (-393) 2), (mkRat 807 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat (-993) 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 207 2)]
/-- Rational coefficient vector 70 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow70 : Fin 9 → ℚ := ![(mkRat 1703 6), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-3497) 6), (mkRat 1703 6), (mkRat (-299) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 71). -/
noncomputable def coordinateRow71 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 303 2600), (mkRat 497 2600), (mkRat 4 13)]
/-- Rational coefficient vector 72 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow72 : Fin 9 → ℚ := ![(mkRat (-1703) 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 3497 6), (mkRat (-1703) 6), (mkRat 299 2)]
/-- Rational coefficient vector 73 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow73 : Fin 9 → ℚ := ![(mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6), (mkRat 2227 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6), (mkRat (-391) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 74). -/
noncomputable def coordinateRow74 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 71 600), (mkRat 23 120), (mkRat 23 75)]
/-- Rational coefficient vector 75 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow75 : Fin 9 → ℚ := ![(mkRat 655 6), (mkRat 655 6), (mkRat 655 6), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat 655 6), (mkRat (-115) 2)]
/-- Rational coefficient vector 76 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow76 : Fin 9 → ℚ := ![(mkRat (-393) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat (-393) 2), (mkRat 207 2)]
/-- Rational coefficient vector 77 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow77 : Fin 9 → ℚ := ![(mkRat (-917) 3), 161, (mkRat (-917) 3), (mkRat 1883 3), (mkRat (-917) 3), (mkRat 1883 3), (mkRat (-917) 3), (mkRat (-917) 3), 161]
/-- Rational coefficient vector 78 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow78 : Fin 9 → ℚ := ![0, 300, 0, 0, -300, -300, 300, 0, 0]
/-- Rational coefficient vector 79 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow79 : Fin 9 → ℚ := ![-92, -92, (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, (mkRat 524 3), -92, -92]
/-- Rational coefficient vector 80 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow80 : Fin 9 → ℚ := ![(mkRat 800 3), 0, 0, 0, (mkRat 800 3), 0, (mkRat (-800) 3), 0, 0]
/-- Rational coefficient vector 81 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow81 : Fin 9 → ℚ := ![(mkRat 500 3), (mkRat 500 3), 0, 0, (mkRat (-500) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 82 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow82 : Fin 9 → ℚ := ![0, 0, 0, -800, 800, 0, 0, 0, 0]
/-- Rational coefficient vector 83 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow83 : Fin 9 → ℚ := ![(mkRat 655 6), (mkRat (-115) 2), (mkRat 655 6), (mkRat (-1345) 6), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat 655 6), (mkRat 655 6), (mkRat (-115) 2)]
/-- Rational coefficient vector 84 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow84 : Fin 9 → ℚ := ![(mkRat 207 2), (mkRat 807 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2)]
/-- Rational coefficient vector 85 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow85 : Fin 9 → ℚ := ![(mkRat (-3497) 6), (mkRat (-299) 2), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-3497) 6), (mkRat (-299) 2), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2)]
/-- Rational coefficient vector 86 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow86 : Fin 9 → ℚ := ![(mkRat 5111 6), (mkRat 437 2), (mkRat (-2489) 6), (mkRat (-2489) 6), (mkRat 5111 6), (mkRat 437 2), (mkRat (-2489) 6), (mkRat (-2489) 6), (mkRat 437 2)]
/-- Rational coefficient vector 87 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow87 : Fin 9 → ℚ := ![-1076, -276, 524, -276, -276, -276, 524, 524, -276]
/-- Rational coefficient vector 88 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow88 : Fin 9 → ℚ := ![300, 0, 0, 0, 0, 300, -300, 0, 0]
/-- Rational coefficient vector 89 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow89 : Fin 9 → ℚ := ![(mkRat (-1000) 3), 0, 0, 0, (mkRat (-1000) 3), 0, (mkRat 1000 3), 0, 0]
/-- Rational coefficient vector 90 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow90 : Fin 9 → ℚ := ![300, 300, 0, 0, -300, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 91). -/
noncomputable def coordinateRow91 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 1 25), (mkRat 3 40), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 77 400), (mkRat 123 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 92). -/
noncomputable def coordinateRow92 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 29 760), (mkRat 29 380), (mkRat 37 475), (mkRat 37 475), (mkRat 37 475), (mkRat 87 760), (mkRat 731 3800), (mkRat 583 1900)]
/-- Rational coefficient vector 93 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow93 : Fin 9 → ℚ := ![(mkRat 524 3), -92, -92, -92, -92, -92, (mkRat 524 3), (mkRat 524 3), -92]
/-- Rational coefficient vector 94 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow94 : Fin 9 → ℚ := ![-262, 138, -262, 538, 138, 138, -262, -262, 138]
/-- Rational coefficient vector 95 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow95 : Fin 9 → ℚ := ![0, (mkRat 1400 3), 0, 0, (mkRat (-2800) 3), 0, (mkRat 1400 3), 0, 0]
/-- Rational coefficient vector 96 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow96 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 97). -/
noncomputable def coordinateRow97 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 121 1600), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 183 1600), (mkRat 307 1600), (mkRat 493 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 98). -/
noncomputable def coordinateRow98 : Fin 9 → ℚ := ![(mkRat 179 4600), (mkRat 179 4600), (mkRat 44 575), (mkRat 44 575), (mkRat 179 2300), (mkRat 179 2300), (mkRat 21 184), (mkRat 883 4600), (mkRat 707 2300)]
/-- Rational coefficient vector 99 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow99 : Fin 9 → ℚ := ![-207, -207, 93, -207, -207, -207, 93, 93, 93]
/-- Rational coefficient vector 100 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow100 : Fin 9 → ℚ := ![184, (mkRat (-1048) 3), (mkRat (-1048) 3), (mkRat 2152 3), 184, 184, (mkRat (-1048) 3), (mkRat (-1048) 3), 184]
/-- Rational coefficient vector 101 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow101 : Fin 9 → ℚ := ![(mkRat 6187 6), (mkRat 529 2), (mkRat (-3013) 6), (mkRat 529 2), (mkRat 529 2), (mkRat 529 2), (mkRat (-3013) 6), (mkRat (-3013) 6), (mkRat 529 2)]
/-- Rational coefficient vector 102 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow102 : Fin 9 → ℚ := ![(mkRat (-5111) 6), (mkRat (-437) 2), (mkRat 2489 6), (mkRat (-5111) 6), (mkRat 2489 6), (mkRat (-437) 2), (mkRat 2489 6), (mkRat 2489 6), (mkRat (-437) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 103). -/
noncomputable def coordinateRow103 : Fin 9 → ℚ := ![(mkRat 103 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 297 2600), (mkRat 497 2600), (mkRat 4 13)]
/-- Rational coefficient vector 104 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow104 : Fin 9 → ℚ := ![(mkRat 3497 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 3497 6), (mkRat (-1703) 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 299 2)]
/-- Rational coefficient vector 105 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow105 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-2300) 3), (mkRat 2300 3), 0, 0, 0, 0]
/-- Rational coefficient vector 106 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow106 : Fin 9 → ℚ := ![-1, -1, 0, 1, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 107 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow107 : Fin 9 → ℚ := ![-131, 69, -131, 269, 69, 69, -131, -131, 69]
/-- Rational coefficient vector 108 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow108 : Fin 9 → ℚ := ![1, 1, 0, 0, -1, 0, 0, 0, 0]
/-- Rational coefficient vector 109 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow109 : Fin 9 → ℚ := ![69, 269, -131, 269, -131, 69, -131, -131, 69]
/-- Rational coefficient vector 110 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow110 : Fin 9 → ℚ := ![-1, 1, 0, 2, -2, 0, 0, 0, 0]
/-- Rational coefficient vector 111 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow111 : Fin 9 → ℚ := ![0, -1, 0, 2, 0, 0, -1, 0, 0]
/-- Rational coefficient vector 112 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow112 : Fin 9 → ℚ := ![0, -2, 0, 1, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 113 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow113 : Fin 9 → ℚ := ![-131, -331, -131, 469, 69, 69, -131, -131, 69]
/-- Rational coefficient vector 114 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow114 : Fin 9 → ℚ := ![269, 69, -131, 69, 69, 69, -131, -131, 69]
/-- Rational coefficient vector 115 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow115 : Fin 9 → ℚ := ![-69, 131, 131, -269, -69, -69, 131, 131, -69]
/-- Rational coefficient vector 116 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow116 : Fin 9 → ℚ := ![269, 69, -131, -131, 269, 69, -131, -131, 69]
/-- Rational coefficient vector 117 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow117 : Fin 9 → ℚ := ![-469, 131, 131, 131, -269, -69, 131, 131, -69]
/-- Rational coefficient vector 118 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow118 : Fin 9 → ℚ := ![269, 69, -131, 269, -131, 69, -131, -131, 69]
/-- Rational coefficient vector 119 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow119 : Fin 9 → ℚ := ![-131, 269, -131, 269, -331, 69, 69, -131, 69]
/-- Rational coefficient vector 120 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow120 : Fin 9 → ℚ := ![0, 1, 0, 0, -1, -1, 1, 0, 0]
/-- Rational coefficient vector 121 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow121 : Fin 9 → ℚ := ![-1, -3, 0, 0, 2, 0, 0, 0, 0]
/-- Rational coefficient vector 122 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow122 : Fin 9 → ℚ := ![0, -2, 0, -1, 2, 0, 0, 0, 0]
/-- Rational coefficient vector 123 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow123 : Fin 9 → ℚ := ![-1, 0, 0, 1, -1, -1, 1, 0, 0]
/-- Rational coefficient vector 124 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow124 : Fin 9 → ℚ := ![-131, 69, -131, 69, -131, -131, 269, -131, 69]
/-- Rational coefficient vector 125 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow125 : Fin 9 → ℚ := ![0, -1, 0, -1, 1, -1, 1, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 126). -/
noncomputable def coordinateRow126 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 17 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 9 80), (mkRat 93 400), (mkRat 107 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 127). -/
noncomputable def coordinateRow127 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 9 80), (mkRat 93 400), (mkRat 107 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 128). -/
noncomputable def coordinateRow128 : Fin 9 → ℚ := ![(mkRat 41 1000), (mkRat 41 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 117 1000), (mkRat 57 250), (mkRat 269 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 129). -/
noncomputable def coordinateRow129 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 2 25), (mkRat 23 200), (mkRat 23 100), (mkRat 161 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 130). -/
noncomputable def coordinateRow130 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 47 600), (mkRat 47 600), (mkRat 23 200), (mkRat 23 100), (mkRat 161 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 131). -/
noncomputable def coordinateRow131 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 23 100), (mkRat 27 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 132). -/
noncomputable def coordinateRow132 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 100), (mkRat 163 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 133). -/
noncomputable def coordinateRow133 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 97 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 303 2600), (mkRat 3 13), (mkRat 703 2600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 134). -/
noncomputable def coordinateRow134 : Fin 9 → ℚ := ![(mkRat 53 1400), (mkRat 53 1400), (mkRat 53 700), (mkRat 27 350), (mkRat 27 350), (mkRat 27 350), (mkRat 163 1400), (mkRat 81 350), (mkRat 377 1400)]
/-- Rational coefficient vector 135 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow135 : Fin 9 → ℚ := ![(mkRat (-400) 3), (mkRat 400 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 136 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow136 : Fin 9 → ℚ := ![(mkRat 524 3), -92, (mkRat 524 3), -92, -92, -92, -92, (mkRat 524 3), -92]
/-- Rational coefficient vector 137 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow137 : Fin 9 → ℚ := ![(mkRat 655 6), (mkRat 655 6), (mkRat 655 6), (mkRat 655 6), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat 655 6), (mkRat (-115) 2), (mkRat (-115) 2)]
/-- Rational coefficient vector 138 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow138 : Fin 9 → ℚ := ![0, 0, 0, 1200, 0, 0, 0, -400, 0]
/-- Rational coefficient vector 139 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow139 : Fin 9 → ℚ := ![0, 0, -300, -300, 0, 0, -300, 0, 300]
/-- Rational coefficient vector 140 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow140 : Fin 9 → ℚ := ![(mkRat (-299) 2), (mkRat (-299) 2), (mkRat 4303 6), (mkRat (-6097) 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2)]
/-- Rational coefficient vector 141 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow141 : Fin 9 → ℚ := ![0, 0, -700, 700, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 142). -/
noncomputable def coordinateRow142 : Fin 9 → ℚ := ![(mkRat 131 3400), (mkRat 131 3400), (mkRat 32 425), (mkRat 131 1700), (mkRat 131 1700), (mkRat 131 1700), (mkRat 393 3400), (mkRat 393 1700), (mkRat 917 3400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 143). -/
noncomputable def coordinateRow143 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 29 760), (mkRat 29 380), (mkRat 37 475), (mkRat 37 475), (mkRat 37 475), (mkRat 87 760), (mkRat 219 950), (mkRat 1021 3800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 144). -/
noncomputable def coordinateRow144 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 121 1600), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 183 1600), (mkRat 369 1600), (mkRat 431 1600)]
/-- Rational coefficient vector 145 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow145 : Fin 9 → ℚ := ![-138, -138, 262, -138, -138, -138, -138, -138, 262]
/-- Rational coefficient vector 146 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow146 : Fin 9 → ℚ := ![(mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6), (mkRat 2227 6), (mkRat (-391) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 147). -/
noncomputable def coordinateRow147 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 121 1600), (mkRat 121 1600), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 369 1600), (mkRat 431 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 148). -/
noncomputable def coordinateRow148 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 19 250), (mkRat 31 400), (mkRat 31 400), (mkRat 117 1000), (mkRat 231 1000), (mkRat 269 1000)]
/-- Rational coefficient vector 149 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow149 : Fin 9 → ℚ := ![0, 0, 0, 300, 600, 0, 0, -300, 0]
/-- Rational coefficient vector 150 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow150 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 151 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow151 : Fin 9 → ℚ := ![184, 184, (mkRat (-2648) 3), (mkRat (-1048) 3), 184, 184, (mkRat (-1048) 3), 184, 184]
/-- Rational coefficient vector 152 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow152 : Fin 9 → ℚ := ![(mkRat (-299) 2), (mkRat (-299) 2), (mkRat 4303 6), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2)]
/-- Rational coefficient vector 153 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow153 : Fin 9 → ℚ := ![-207, -207, 393, 393, 393, -207, 393, -207, -207]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 154). -/
noncomputable def coordinateRow154 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 79 1000), (mkRat 117 1000), (mkRat 231 1000), (mkRat 269 1000)]
/-- Rational coefficient vector 155 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow155 : Fin 9 → ℚ := ![0, 0, 0, 300, 300, 300, 0, -300, 0]
/-- Rational coefficient vector 156 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow156 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1000) 3), (mkRat (-2000) 3), 0, 0, (mkRat 1000 3), 0]
/-- Rational coefficient vector 157 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow157 : Fin 9 → ℚ := ![-230, -230, (mkRat 3310 3), -230, (mkRat 1310 3), -230, (mkRat 1310 3), -230, -230]
/-- Rational coefficient vector 158 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow158 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1600) 3), (mkRat 1600 3), 0, 0, 0, 0]
/-- Rational coefficient vector 159 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow159 : Fin 9 → ℚ := ![(mkRat 391 2), (mkRat 391 2), (mkRat (-5627) 6), (mkRat 391 2), (mkRat (-2227) 6), (mkRat 391 2), (mkRat (-2227) 6), (mkRat 391 2), (mkRat 391 2)]
/-- Rational coefficient vector 160 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow160 : Fin 9 → ℚ := ![(mkRat (-483) 2), (mkRat (-483) 2), (mkRat 917 2), (mkRat 917 2), (mkRat 917 2), (mkRat (-483) 2), (mkRat 917 2), (mkRat (-483) 2), (mkRat (-483) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 161). -/
noncomputable def coordinateRow161 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 183 800), (mkRat 107 400)]
/-- Rational coefficient vector 162 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow162 : Fin 9 → ℚ := ![(mkRat 655 6), (mkRat 655 6), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat 655 6)]
/-- Rational coefficient vector 163 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow163 : Fin 9 → ℚ := ![0, 0, (mkRat 800 3), (mkRat 800 3), 0, 0, (mkRat 800 3), 0, (mkRat (-800) 3)]
/-- Rational coefficient vector 164 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow164 : Fin 9 → ℚ := ![(mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 165). -/
noncomputable def coordinateRow165 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 71 600), (mkRat 23 100), (mkRat 161 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 22 (vector 166). -/
noncomputable def coordinateRow166 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 7 30), (mkRat 161 600)]
/-- Rational coefficient vector 167 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow167 : Fin 9 → ℚ := ![0, 0, 0, -300, -300, -300, 0, 300, 0]
/-- Rational coefficient vector 168 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow168 : Fin 9 → ℚ := ![0, 0, 0, -1, -2, 0, 0, 1, 0]
/-- Rational coefficient vector 169 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow169 : Fin 9 → ℚ := ![0, 0, 0, -3, 0, 0, 0, 1, 0]
/-- Rational coefficient vector 170 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow170 : Fin 9 → ℚ := ![69, 69, -131, 669, 69, 69, 69, -131, -131]
/-- Rational coefficient vector 171 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow171 : Fin 9 → ℚ := ![69, 69, -131, 269, 69, 69, -131, -131, 69]
/-- Rational coefficient vector 172 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow172 : Fin 9 → ℚ := ![0, 0, 0, -2, 0, 0, -1, 0, 1]
/-- Rational coefficient vector 173 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow173 : Fin 9 → ℚ := ![-69, -69, 131, 131, -69, -69, 331, 131, -269]
/-- Rational coefficient vector 174 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow174 : Fin 9 → ℚ := ![-69, -69, 31, 131, -69, -69, 131, 31, -69]
/-- Rational coefficient vector 175 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow175 : Fin 9 → ℚ := ![0, 0, 0, -1, -1, -1, 0, 1, 0]
/-- Rational coefficient vector 176 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow176 : Fin 9 → ℚ := ![69, 69, -331, 69, -131, 69, -131, 69, 69]
/-- Rational coefficient vector 177 for linear forms on the atom exponents in the 9-atom cover, part 22. -/
noncomputable def coordinateRow177 : Fin 9 → ℚ := ![69, 69, -331, 469, 69, 69, -131, -131, 69]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex0 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, ![(mkRat 800 3), 0, 0, (mkRat (-1600) 3), 0, 0, (mkRat 800 3), 0, 0], ![400, 800, 0, 0, 0, 0, -400, 0, 0], coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex1 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow16, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow17, ![(mkRat (-1000) 3), (mkRat (-2000) 3), 0, 0, 0, 0, (mkRat 1000 3), 0, 0], coordinateRow18], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex2 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow20, ![(mkRat (-1300) 3), 0, 0, (mkRat 2600 3), 0, 0, (mkRat (-1300) 3), 0, 0], coordinateRow21, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex3 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow8, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow20, ![0, (mkRat 1300 3), 0, (mkRat 1300 3), 0, 0, (mkRat (-1300) 3), 0, 0], coordinateRow23, coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex4 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow16, coordinateRow8, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow25, ![0, (mkRat (-1000) 3), 0, (mkRat (-1000) 3), 0, 0, (mkRat 1000 3), 0, 0], coordinateRow26, coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex5 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow16, coordinateRow27, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow25, ![0, (mkRat 1000 3), 0, (mkRat (-2000) 3), 0, 0, (mkRat 1000 3), 0, 0], coordinateRow28, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex6 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow30, coordinateRow5, coordinateRow6, coordinateRow7],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow31, coordinateRow32, ![(mkRat (-1407) 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2)], ![800, (mkRat 800 3), 0, (mkRat (-1600) 3), 0, 0, 0, 0, 0], coordinateRow33], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex7 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow30, coordinateRow5, coordinateRow19, coordinateRow7],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow31, coordinateRow32, coordinateRow20, ![-1300, (mkRat (-1300) 3), 0, (mkRat 2600 3), 0, 0, 0, 0, 0], coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex8 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow30, coordinateRow6, coordinateRow34, coordinateRow35],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow31, coordinateRow36, coordinateRow37, ![(mkRat 3345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat 345 2)], coordinateRow38], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex9 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow30, coordinateRow6, coordinateRow35, coordinateRow7],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow31, coordinateRow36, ![(mkRat 524 3), -92, (mkRat 524 3), (mkRat (-1076) 3), -92, -92, (mkRat 524 3), (mkRat 524 3), -92], coordinateRow39, ![-1338, -138, 262, 262, -138, -138, 262, 262, -138]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex10 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow30, coordinateRow5, coordinateRow19, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow40, coordinateRow41, coordinateRow20, ![0, (mkRat 2600 3), 0, (mkRat (-1300) 3), 0, 0, 0, 0, 0], coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex11 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow30, coordinateRow5, coordinateRow27, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow40, coordinateRow41, ![(mkRat 393 2), (mkRat 993 2), (mkRat 393 2), (mkRat (-1407) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2)], coordinateRow28, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex12 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow30, coordinateRow42, coordinateRow27, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow40, coordinateRow43, coordinateRow44, ![(mkRat 1703 6), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-3497) 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2)], coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex13 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow45, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow46, coordinateRow47, coordinateRow14, coordinateRow48, ![400, 1200, 0, 0, -800, 0, 0, 0, 0], coordinateRow49], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex14 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow45, coordinateRow5, coordinateRow6, coordinateRow16, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow46, coordinateRow47, coordinateRow14, coordinateRow17, ![(mkRat (-1000) 3), -1000, 0, 0, (mkRat 2000 3), 0, 0, 0, 0], coordinateRow18], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex15 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow45, coordinateRow5, coordinateRow19, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow46, coordinateRow47, coordinateRow50, coordinateRow51, coordinateRow21, coordinateRow49], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex16 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow45, coordinateRow5, coordinateRow19, coordinateRow8, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow46, coordinateRow47, coordinateRow50, ![0, (mkRat 2600 3), 0, (mkRat 1300 3), (mkRat (-2600) 3), 0, 0, 0, 0], coordinateRow52, coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex17 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow45, coordinateRow5, coordinateRow16, coordinateRow8, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow46, coordinateRow47, coordinateRow25, ![0, (mkRat (-2000) 3), 0, (mkRat (-1000) 3), (mkRat 2000 3), 0, 0, 0, 0], coordinateRow26, coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex18 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow45, coordinateRow5, coordinateRow16, coordinateRow27, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow46, coordinateRow47, coordinateRow25, coordinateRow53, coordinateRow28, coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex19 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow45, coordinateRow54, coordinateRow19, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow46, coordinateRow55, coordinateRow56, coordinateRow57, coordinateRow21, coordinateRow49], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex20 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow45, coordinateRow54, coordinateRow19, coordinateRow8, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow46, coordinateRow55, coordinateRow56, coordinateRow58, coordinateRow52, coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex21 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow59, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow14, coordinateRow48, ![400, 400, 0, 0, 0, 800, -800, 0, 0], coordinateRow63], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex22 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow59, coordinateRow5, coordinateRow6, coordinateRow16, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow14, ![(mkRat 1600 3), 0, 0, (mkRat (-1600) 3), (mkRat 1600 3), (mkRat 1600 3), (mkRat (-1600) 3), 0, 0], ![(mkRat (-1000) 3), (mkRat (-1000) 3), 0, 0, 0, (mkRat (-2000) 3), (mkRat 2000 3), 0, 0], coordinateRow18], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex23 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow59, coordinateRow5, coordinateRow19, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow50, coordinateRow51, coordinateRow64, coordinateRow63], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex24 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow59, coordinateRow5, coordinateRow19, coordinateRow8, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow50, ![0, (mkRat 1300 3), 0, (mkRat 1300 3), (mkRat (-1300) 3), (mkRat 1300 3), (mkRat (-1300) 3), 0, 0], coordinateRow52, coordinateRow65], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex25 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow59, coordinateRow5, coordinateRow16, coordinateRow8, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow66, ![0, (mkRat (-1000) 3), 0, (mkRat (-1000) 3), (mkRat 1000 3), (mkRat (-1000) 3), (mkRat 1000 3), 0, 0], ![0, (mkRat 1400 3), 0, (mkRat (-1400) 3), (mkRat 1400 3), (mkRat 1400 3), (mkRat (-1400) 3), 0, 0], coordinateRow65], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex26 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow59, coordinateRow5, coordinateRow16, coordinateRow27, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow66, coordinateRow53, ![0, (mkRat (-1300) 3), 0, (mkRat 1300 3), (mkRat (-1300) 3), (mkRat (-1300) 3), (mkRat 1300 3), 0, 0], coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex27 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow59, coordinateRow67, coordinateRow19, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow60, coordinateRow61, coordinateRow68, coordinateRow69, coordinateRow57, coordinateRow64, coordinateRow63], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex28 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow59, coordinateRow67, coordinateRow19, coordinateRow8, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow60, coordinateRow61, coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow52, coordinateRow65], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex29 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow59, coordinateRow67, coordinateRow71, coordinateRow8, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow60, coordinateRow61, coordinateRow68, ![0, 300, 0, 300, -300, 300, -300, 0, 0], coordinateRow72, coordinateRow52, coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex30 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow59, coordinateRow74, coordinateRow16, coordinateRow8, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow60, coordinateRow61, coordinateRow75, coordinateRow76, ![(mkRat 655 3), (mkRat (-1345) 3), (mkRat 655 3), (mkRat (-1345) 3), (mkRat 1655 3), -115, -115, (mkRat 655 3), -115], ![(mkRat (-917) 3), (mkRat 1883 3), (mkRat (-917) 3), (mkRat (-917) 3), 161, 161, 161, (mkRat (-917) 3), 161], coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex31 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow59, coordinateRow74, coordinateRow16, coordinateRow27, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow60, coordinateRow61, coordinateRow75, coordinateRow76, coordinateRow53, ![(mkRat 1703 6), (mkRat (-3497) 6), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2)], coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex32 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow59, coordinateRow74, coordinateRow71, coordinateRow8, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow60, coordinateRow61, coordinateRow75, ![0, -300, 0, -300, 300, -300, 300, 0, 0], ![(mkRat (-1703) 6), (mkRat 3497 6), (mkRat (-1703) 6), (mkRat 3497 6), (mkRat (-4303) 6), (mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2)], coordinateRow52, coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex33 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow54, coordinateRow67, coordinateRow19, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow60, coordinateRow55, coordinateRow77, coordinateRow78, coordinateRow57, coordinateRow64, coordinateRow63], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex34 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow54, coordinateRow67, coordinateRow19, coordinateRow8, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow60, coordinateRow55, coordinateRow77, coordinateRow78, coordinateRow70, coordinateRow52, coordinateRow65], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex35 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow54, coordinateRow67, coordinateRow71, coordinateRow8, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow60, coordinateRow55, coordinateRow77, coordinateRow25, coordinateRow72, coordinateRow52, coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex36 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow30, coordinateRow59, coordinateRow5, coordinateRow6, coordinateRow7],
       ![coordinateRow9, coordinateRow10, coordinateRow79, coordinateRow12, coordinateRow80, coordinateRow81, ![(mkRat (-807) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2)], coordinateRow48, coordinateRow33], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex37 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow30, coordinateRow59, coordinateRow5, coordinateRow19, coordinateRow7],
       ![coordinateRow9, coordinateRow10, coordinateRow79, coordinateRow12, coordinateRow80, coordinateRow81, ![(mkRat (-207) 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2)], coordinateRow51, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex38 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow30, coordinateRow59, coordinateRow67, coordinateRow19, coordinateRow7],
       ![coordinateRow9, coordinateRow10, coordinateRow79, coordinateRow12, coordinateRow80, coordinateRow83, coordinateRow84, coordinateRow85, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex39 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow30, coordinateRow59, coordinateRow6, coordinateRow34, coordinateRow35],
       ![coordinateRow9, coordinateRow10, coordinateRow79, coordinateRow12, coordinateRow36, coordinateRow81, coordinateRow37, ![(mkRat 2345 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat 1345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat 345 2)], coordinateRow38], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex40 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow30, coordinateRow59, coordinateRow6, coordinateRow35, coordinateRow7],
       ![coordinateRow9, coordinateRow10, coordinateRow79, coordinateRow12, coordinateRow36, coordinateRow81, ![-92, (mkRat (-1076) 3), (mkRat 524 3), (mkRat (-1076) 3), (mkRat 524 3), -92, (mkRat 524 3), (mkRat 524 3), -92], coordinateRow86, ![-938, 262, 262, 262, -538, -138, 262, 262, -138]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex41 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow30, coordinateRow59, coordinateRow67, coordinateRow35, coordinateRow7],
       ![coordinateRow9, coordinateRow10, coordinateRow79, coordinateRow12, coordinateRow36, coordinateRow83, coordinateRow84, coordinateRow86, coordinateRow87], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex42 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow45, coordinateRow59, coordinateRow5, coordinateRow6, coordinateRow7],
       ![coordinateRow9, coordinateRow10, coordinateRow79, coordinateRow88, coordinateRow89, coordinateRow81, coordinateRow14, coordinateRow48, coordinateRow33], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex43 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow45, coordinateRow59, coordinateRow5, coordinateRow19, coordinateRow7],
       ![coordinateRow9, coordinateRow10, coordinateRow79, coordinateRow88, coordinateRow89, coordinateRow81, coordinateRow50, coordinateRow51, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex44 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow45, coordinateRow59, coordinateRow67, coordinateRow19, coordinateRow7],
       ![coordinateRow9, coordinateRow10, coordinateRow79, coordinateRow88, coordinateRow89, ![(mkRat 1655 6), (mkRat (-115) 2), (mkRat 655 6), (mkRat (-1345) 6), (mkRat 655 6), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat 655 6), (mkRat (-115) 2)], coordinateRow69, coordinateRow57, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex45 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow45, coordinateRow54, coordinateRow67, coordinateRow19, coordinateRow7],
       ![coordinateRow9, coordinateRow10, coordinateRow79, coordinateRow88, coordinateRow55, ![(mkRat (-2317) 3), 161, (mkRat (-917) 3), (mkRat 1883 3), (mkRat (-917) 3), 161, 161, (mkRat (-917) 3), 161], coordinateRow90, coordinateRow57, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex46 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow30, coordinateRow42, coordinateRow91, coordinateRow92],
       ![coordinateRow9, coordinateRow93, coordinateRow11, coordinateRow12, coordinateRow40, coordinateRow43, ![-538, -138, 262, -138, -138, -138, 262, 262, -138], coordinateRow33, ![(mkRat 437 2), (mkRat (-2489) 6), (mkRat (-2489) 6), (mkRat 5111 6), (mkRat 437 2), (mkRat 437 2), (mkRat (-2489) 6), (mkRat (-2489) 6), (mkRat 437 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex47 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow30, coordinateRow42, coordinateRow91, coordinateRow22],
       ![coordinateRow9, coordinateRow93, coordinateRow11, coordinateRow12, coordinateRow40, coordinateRow43, coordinateRow44, coordinateRow94, ![(mkRat (-391) 2), (mkRat 2227 6), (mkRat 2227 6), (mkRat (-4573) 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6), (mkRat 2227 6), (mkRat (-391) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex48 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow30, coordinateRow91, coordinateRow19, coordinateRow22],
       ![coordinateRow9, coordinateRow93, coordinateRow11, coordinateRow12, coordinateRow40, coordinateRow41, coordinateRow94, ![(mkRat 1703 6), (mkRat 4303 6), (mkRat 1703 6), (mkRat (-6097) 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2)], coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex49 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow30, coordinateRow91, coordinateRow19, coordinateRow7],
       ![coordinateRow9, coordinateRow93, coordinateRow11, coordinateRow12, coordinateRow31, coordinateRow32, coordinateRow94, ![(mkRat (-6097) 6), (mkRat (-3497) 6), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2)], coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex50 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow30, coordinateRow91, coordinateRow35, coordinateRow7],
       ![coordinateRow9, coordinateRow93, coordinateRow11, coordinateRow12, coordinateRow31, coordinateRow36, coordinateRow94, coordinateRow39, coordinateRow87], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex51 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow91, coordinateRow19, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow93, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow94, coordinateRow57, coordinateRow21, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex52 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow91, coordinateRow19, coordinateRow8, coordinateRow22],
       ![coordinateRow9, coordinateRow93, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow94, coordinateRow58, coordinateRow23, coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex53 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow91, coordinateRow54, coordinateRow19, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow93, coordinateRow11, coordinateRow46, coordinateRow94, coordinateRow95, coordinateRow57, coordinateRow21, coordinateRow49], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex54 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow91, coordinateRow54, coordinateRow19, coordinateRow8, coordinateRow22],
       ![coordinateRow9, coordinateRow93, coordinateRow11, coordinateRow46, coordinateRow94, coordinateRow95, coordinateRow58, coordinateRow52, coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex55 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow30, coordinateRow91, coordinateRow67, coordinateRow19, coordinateRow7],
       ![coordinateRow9, coordinateRow93, coordinateRow79, coordinateRow12, coordinateRow80, coordinateRow94, coordinateRow90, coordinateRow85, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex56 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow30, coordinateRow91, coordinateRow67, coordinateRow35, coordinateRow7],
       ![coordinateRow9, coordinateRow93, coordinateRow79, coordinateRow12, coordinateRow36, coordinateRow94, coordinateRow90, coordinateRow86, coordinateRow87], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex57 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow91, coordinateRow54, coordinateRow67, coordinateRow19, coordinateRow7],
       ![coordinateRow9, coordinateRow93, coordinateRow79, coordinateRow88, coordinateRow94, ![(mkRat (-1400) 3), 0, 0, 0, (mkRat (-1400) 3), 0, (mkRat 1400 3), 0, 0], coordinateRow90, coordinateRow57, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex58 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow91, coordinateRow54, coordinateRow67, coordinateRow19, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow93, coordinateRow60, coordinateRow94, coordinateRow96, coordinateRow78, coordinateRow57, coordinateRow64, coordinateRow63], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex59 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow91, coordinateRow54, coordinateRow67, coordinateRow19, coordinateRow8, coordinateRow22],
       ![coordinateRow9, coordinateRow93, coordinateRow60, coordinateRow94, coordinateRow96, coordinateRow78, coordinateRow70, coordinateRow52, coordinateRow65], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex60 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow91, coordinateRow54, coordinateRow67, coordinateRow71, coordinateRow8, coordinateRow22],
       ![coordinateRow9, coordinateRow93, coordinateRow60, coordinateRow94, coordinateRow96, coordinateRow25, coordinateRow72, coordinateRow52, coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex61 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow30, coordinateRow91, coordinateRow97, coordinateRow98],
       ![coordinateRow99, coordinateRow93, coordinateRow11, coordinateRow12, coordinateRow31, coordinateRow36, coordinateRow33, coordinateRow100, ![(mkRat 2300 3), (mkRat 2300 3), 0, (mkRat (-2300) 3), 0, 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex62 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow30, coordinateRow91, coordinateRow35, coordinateRow98],
       ![coordinateRow99, coordinateRow93, coordinateRow11, coordinateRow12, coordinateRow31, coordinateRow36, coordinateRow94, ![(mkRat (-437) 2), (mkRat 2489 6), (mkRat 2489 6), (mkRat (-5111) 6), (mkRat (-437) 2), (mkRat (-437) 2), (mkRat 2489 6), (mkRat 2489 6), (mkRat (-437) 2)], coordinateRow101], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex63 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow30, coordinateRow91, coordinateRow97, coordinateRow92],
       ![coordinateRow99, coordinateRow93, coordinateRow11, coordinateRow12, coordinateRow40, coordinateRow43, coordinateRow33, ![(mkRat 2152 3), 184, (mkRat (-1048) 3), 184, 184, 184, (mkRat (-1048) 3), (mkRat (-1048) 3), 184], ![(mkRat (-1900) 3), (mkRat (-1900) 3), 0, (mkRat 1900 3), 0, 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex64 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow30, coordinateRow91, coordinateRow67, coordinateRow35, coordinateRow98],
       ![coordinateRow99, coordinateRow93, coordinateRow79, coordinateRow12, coordinateRow36, coordinateRow94, coordinateRow90, coordinateRow102, coordinateRow101], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex65 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow30, coordinateRow91, coordinateRow67, coordinateRow103, coordinateRow98],
       ![coordinateRow99, coordinateRow93, coordinateRow79, coordinateRow12, coordinateRow36, coordinateRow94, ![(mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2)], coordinateRow104, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex66 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow30, coordinateRow91, coordinateRow97, coordinateRow103, coordinateRow98],
       ![coordinateRow99, coordinateRow93, coordinateRow79, coordinateRow12, coordinateRow36, coordinateRow33, coordinateRow100, ![(mkRat 1300 3), (mkRat 1300 3), 0, 0, (mkRat (-1300) 3), 0, 0, 0, 0], coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex67 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow30, coordinateRow59, coordinateRow67, coordinateRow35, coordinateRow98],
       ![coordinateRow99, coordinateRow10, coordinateRow79, coordinateRow12, coordinateRow36, coordinateRow83, coordinateRow84, coordinateRow102, coordinateRow101], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow30, coordinateRow59, coordinateRow67, coordinateRow103, coordinateRow98],
       ![coordinateRow99, coordinateRow10, coordinateRow79, coordinateRow12, coordinateRow36, coordinateRow83, ![-300, 300, 0, 0, 0, 0, 0, 0, 0], coordinateRow104, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow30, coordinateRow59, coordinateRow34, coordinateRow35, coordinateRow98],
       ![coordinateRow99, coordinateRow10, coordinateRow79, coordinateRow12, coordinateRow36, coordinateRow81, ![(mkRat (-345) 2), (mkRat (-1345) 2), (mkRat 655 2), (mkRat (-1345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat 655 2), (mkRat (-345) 2)], coordinateRow38, coordinateRow101], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow30, coordinateRow34, coordinateRow35, coordinateRow98],
       ![coordinateRow99, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow31, coordinateRow36, ![(mkRat 655 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-1345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat 655 2), (mkRat (-345) 2)], coordinateRow38, coordinateRow101], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow129, coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow133, coordinateRow134],
       ![coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow12, coordinateRow40, coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow141], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow129, coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow142, coordinateRow134],
       ![coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow12, coordinateRow40, coordinateRow138, ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-2007) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2)], ![(mkRat 391 2), (mkRat 391 2), (mkRat (-5627) 6), (mkRat 7973 6), (mkRat 391 2), (mkRat 391 2), (mkRat (-2227) 6), (mkRat (-2227) 6), (mkRat 391 2)], ![(mkRat (-483) 2), (mkRat (-483) 2), (mkRat 917 2), (mkRat (-1883) 2), (mkRat (-483) 2), (mkRat (-483) 2), (mkRat 917 2), (mkRat 917 2), (mkRat (-483) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex73 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow129, coordinateRow130, coordinateRow131, coordinateRow143, coordinateRow144, coordinateRow142],
       ![coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow12, coordinateRow40, coordinateRow145, ![0, 0, 0, (mkRat 3800 3), 0, 0, (mkRat 1900 3), 0, (mkRat (-1900) 3)], ![184, 184, (mkRat (-1048) 3), (mkRat (-1048) 3), 184, 184, (mkRat (-2648) 3), (mkRat (-1048) 3), (mkRat 2152 3)], coordinateRow146], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow129, coordinateRow130, coordinateRow131, coordinateRow143, coordinateRow142, coordinateRow134],
       ![coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow12, coordinateRow40, coordinateRow145, ![(mkRat 437 4), (mkRat 437 4), (mkRat (-2489) 12), (mkRat 4237 4), (mkRat 437 4), (mkRat 437 4), (mkRat 437 4), (mkRat (-2489) 12), (mkRat (-2489) 12)], ![0, 0, (mkRat (-1700) 3), (mkRat (-1700) 3), 0, 0, (mkRat (-1700) 3), 0, (mkRat 1700 3)], ![(mkRat (-483) 4), (mkRat (-483) 4), (mkRat 917 4), (mkRat 917 4), (mkRat (-483) 4), (mkRat (-483) 4), (mkRat 2317 4), (mkRat 917 4), (mkRat (-1883) 4)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow129, coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow144, coordinateRow142],
       ![coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow12, coordinateRow40, ![-138, -138, 262, 662, -138, -138, 262, -138, -138], ![0, 0, 0, -600, 0, 0, -300, 0, 300], ![184, 184, (mkRat (-1048) 3), (mkRat 2152 3), 184, 184, (mkRat (-1048) 3), (mkRat (-1048) 3), 184], coordinateRow146], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow129, coordinateRow130, coordinateRow132, coordinateRow147, coordinateRow148, coordinateRow134],
       ![coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow12, coordinateRow149, coordinateRow150, coordinateRow151, ![-230, -230, (mkRat 3310 3), (mkRat (-1690) 3), -230, -230, (mkRat 1310 3), (mkRat 310 3), -230], coordinateRow141], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex77 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow129, coordinateRow130, coordinateRow132, coordinateRow147, coordinateRow142, coordinateRow134],
       ![coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow12, coordinateRow149, coordinateRow150, ![0, 0, 0, -800, 0, 0, 0, (mkRat 800 3), 0], ![(mkRat 391 2), (mkRat 391 2), (mkRat (-5627) 6), (mkRat 2873 6), (mkRat 391 2), (mkRat 391 2), (mkRat (-2227) 6), (mkRat (-527) 6), (mkRat 391 2)], ![(mkRat (-483) 2), (mkRat (-483) 2), (mkRat 917 2), (mkRat 217 2), (mkRat (-483) 2), (mkRat (-483) 2), (mkRat 917 2), (mkRat 217 2), (mkRat (-483) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex78 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow129, coordinateRow130, coordinateRow132, coordinateRow133, coordinateRow148, coordinateRow134],
       ![coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow12, coordinateRow149, coordinateRow139, coordinateRow152, ![0, 0, 0, -1000, 0, 0, 0, (mkRat 1000 3), 0], coordinateRow141], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex79 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow129, coordinateRow130, coordinateRow132, coordinateRow147, ![(mkRat 39 1000), (mkRat 39 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 39 500), (mkRat 39 500), (mkRat 23 200), (mkRat 23 100), (mkRat 269 1000)], coordinateRow144],
       ![coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow12, coordinateRow153, coordinateRow150, ![-184, -184, -184, -184, -184, -184, (mkRat 1048 3), (mkRat 1048 3), -184], ![345, 345, -155, -655, 345, 345, -655, -155, 345], ![0, 0, (mkRat (-1600) 3), (mkRat 1600 3), 0, 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex80 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow129, coordinateRow130, coordinateRow132, coordinateRow147, coordinateRow144, coordinateRow142],
       ![coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow12, coordinateRow153, coordinateRow150, ![184, 184, (mkRat (-1048) 3), (mkRat (-2648) 3), 184, 184, (mkRat (-1048) 3), 184, 184], ![368, 368, (mkRat (-2096) 3), (mkRat (-496) 3), 368, 368, (mkRat (-2096) 3), (mkRat (-496) 3), 368], ![-391, -391, (mkRat 527 3), (mkRat 2227 3), -391, -391, (mkRat 2227 3), (mkRat 527 3), -391]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex81 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow129, coordinateRow154, coordinateRow132, coordinateRow147, coordinateRow148, coordinateRow134],
       ![coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow155, coordinateRow156, coordinateRow150, coordinateRow151, coordinateRow157, coordinateRow141], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex82 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow129, coordinateRow154, coordinateRow132, coordinateRow147, coordinateRow142, coordinateRow134],
       ![coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow155, coordinateRow156, coordinateRow150, coordinateRow158, coordinateRow159, coordinateRow160], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex83 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow129, coordinateRow154, coordinateRow132, coordinateRow133, coordinateRow148, coordinateRow134],
       ![coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow155, coordinateRow156, coordinateRow139, coordinateRow152, coordinateRow53, coordinateRow141], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex84 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow161, coordinateRow129, coordinateRow130, coordinateRow131, coordinateRow143, coordinateRow134],
       ![coordinateRow135, coordinateRow136, coordinateRow162, coordinateRow163, coordinateRow12, coordinateRow40, coordinateRow145, ![(mkRat 437 4), (mkRat 437 4), (mkRat (-6289) 12), (mkRat 8911 12), (mkRat 437 4), (mkRat 437 4), (mkRat (-2489) 12), (mkRat (-2489) 12), (mkRat 437 4)], ![(mkRat (-483) 4), (mkRat (-483) 4), (mkRat (-483) 4), (mkRat (-483) 4), (mkRat (-483) 4), (mkRat (-483) 4), (mkRat 917 4), (mkRat 917 4), (mkRat (-483) 4)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex85 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow161, coordinateRow129, coordinateRow130, coordinateRow131, coordinateRow133, coordinateRow134],
       ![coordinateRow135, coordinateRow136, coordinateRow162, coordinateRow163, coordinateRow12, coordinateRow40, ![0, 0, -400, 800, 0, 0, -400, -400, 400], coordinateRow140, coordinateRow141], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 9-atom cover, part 22. -/
noncomputable def quadratureSimplex86 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow161, coordinateRow129, coordinateRow130, coordinateRow133, coordinateRow148, coordinateRow134],
       ![coordinateRow135, coordinateRow136, coordinateRow162, coordinateRow163, coordinateRow12, ![0, 0, -300, 0, 600, 0, -300, -300, 300], coordinateRow164, ![0, 0, (mkRat 1000 3), (mkRat (-2000) 3), 0, 0, (mkRat 1000 3), (mkRat 1000 3), (mkRat (-1000) 3)], coordinateRow141], 0, []⟩

end LeanGoldbach.CubeRootNinePolytopePart22
