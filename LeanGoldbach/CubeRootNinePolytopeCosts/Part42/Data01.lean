/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootNinePolytopePart42

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 0). -/
noncomputable def coordinateRow0 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 9 80), (mkRat 93 800), (mkRat 93 800), (mkRat 31 200), (mkRat 107 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 1). -/
noncomputable def coordinateRow1 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 3 40), (mkRat 3 40), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 31 200), (mkRat 27 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 2). -/
noncomputable def coordinateRow2 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 71 600), (mkRat 23 150), (mkRat 161 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 3). -/
noncomputable def coordinateRow3 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 93 800), (mkRat 93 800), (mkRat 121 800), (mkRat 107 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 4). -/
noncomputable def coordinateRow4 : Fin 9 → ℚ := ![(mkRat 73 2000), (mkRat 79 2000), (mkRat 31 400), (mkRat 31 400), (mkRat 231 2000), (mkRat 231 2000), (mkRat 231 2000), (mkRat 307 2000), (mkRat 269 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 5). -/
noncomputable def coordinateRow5 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 47 300), (mkRat 161 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 6). -/
noncomputable def coordinateRow6 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 1100), (mkRat 43 550), (mkRat 51 440), (mkRat 51 440), (mkRat 51 440), (mkRat 169 1100), (mkRat 593 2200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 7). -/
noncomputable def coordinateRow7 : Fin 9 → ℚ := ![(mkRat 5 136), (mkRat 137 3400), (mkRat 131 1700), (mkRat 131 1700), (mkRat 393 3400), (mkRat 393 3400), (mkRat 393 3400), (mkRat 131 850), (mkRat 911 3400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 8). -/
noncomputable def coordinateRow8 : Fin 9 → ℚ := ![(mkRat 13 350), (mkRat 11 280), (mkRat 107 1400), (mkRat 107 1400), (mkRat 81 700), (mkRat 81 700), (mkRat 81 700), (mkRat 31 200), (mkRat 47 175)]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow9 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3), 0, 0, 0]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow10 : Fin 9 → ℚ := ![131, 131, -69, -69, -69, -69, -69, -69, 131]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow11 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -300, 300, 0, 0]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow12 : Fin 9 → ℚ := ![(mkRat 524 3), -92, (mkRat 524 3), -92, (mkRat 524 3), (mkRat 524 3), -92, -92, -92]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow13 : Fin 9 → ℚ := ![-230, -230, (mkRat 1310 3), -230, -230, -230, -230, -230, (mkRat 1310 3)]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow14 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 15 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow15 : Fin 9 → ℚ := ![0, 0, (mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 16 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow16 : Fin 9 → ℚ := ![(mkRat 391 2), (mkRat 4573 6), (mkRat (-2227) 6), (mkRat 4573 6), (mkRat 391 2), (mkRat (-2227) 6), (mkRat 391 2), (mkRat 391 2), (mkRat (-2227) 6)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 17). -/
noncomputable def coordinateRow17 : Fin 9 → ℚ := ![(mkRat 13 350), (mkRat 11 280), (mkRat 107 1400), (mkRat 11 140), (mkRat 81 700), (mkRat 81 700), (mkRat 81 700), (mkRat 107 700), (mkRat 47 175)]
/-- Rational coefficient vector 18 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow18 : Fin 9 → ℚ := ![(mkRat (-2227) 6), (mkRat 391 2), (mkRat (-2227) 6), (mkRat (-2227) 6), (mkRat 391 2), (mkRat 4573 6), (mkRat 391 2), (mkRat 391 2), (mkRat (-2227) 6)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 19). -/
noncomputable def coordinateRow19 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 1 25), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 31 200), (mkRat 107 400)]
/-- Rational coefficient vector 20 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow20 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 21 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow21 : Fin 9 → ℚ := ![0, 0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 22). -/
noncomputable def coordinateRow22 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 2 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 161 600)]
/-- Rational coefficient vector 23 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow23 : Fin 9 → ℚ := ![138, 538, 138, 138, 138, -262, 138, 138, -262]
/-- Rational coefficient vector 24 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow24 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 25 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow25 : Fin 9 → ℚ := ![(mkRat (-917) 3), 161, (mkRat (-2317) 3), 161, 161, (mkRat 1883 3), 161, 161, (mkRat (-917) 3)]
/-- Rational coefficient vector 26 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow26 : Fin 9 → ℚ := ![0, 0, 0, 0, 300, 0, 0, 300, -300]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 27). -/
noncomputable def coordinateRow27 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 31 200), (mkRat 27 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 28). -/
noncomputable def coordinateRow28 : Fin 9 → ℚ := ![(mkRat 5 136), (mkRat 131 3400), (mkRat 131 1700), (mkRat 131 1700), (mkRat 393 3400), (mkRat 393 3400), (mkRat 393 3400), (mkRat 131 850), (mkRat 917 3400)]
/-- Rational coefficient vector 29 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow29 : Fin 9 → ℚ := ![0, (mkRat 2000 3), 0, (mkRat 2000 3), 0, (mkRat (-2000) 3), 0, 0, 0]
/-- Rational coefficient vector 30 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow30 : Fin 9 → ℚ := ![262, -138, 262, 262, -138, -538, -138, -138, 262]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow31 : Fin 9 → ℚ := ![(mkRat (-1700) 3), (mkRat (-1700) 3), 0, (mkRat (-3400) 3), 0, (mkRat 3400 3), 0, 0, 0]
/-- Rational coefficient vector 32 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow32 : Fin 9 → ℚ := ![(mkRat (-391) 2), (mkRat (-4573) 6), (mkRat 2227 6), (mkRat (-4573) 6), (mkRat (-391) 2), (mkRat 2227 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6)]
/-- Rational coefficient vector 33 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow33 : Fin 9 → ℚ := ![(mkRat (-917) 3), 161, (mkRat (-917) 3), (mkRat (-917) 3), 161, (mkRat 1883 3), 161, 161, (mkRat (-917) 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 34). -/
noncomputable def coordinateRow34 : Fin 9 → ℚ := ![(mkRat 37 1000), (mkRat 39 1000), (mkRat 39 500), (mkRat 39 500), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 77 500), (mkRat 269 1000)]
/-- Rational coefficient vector 35 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow35 : Fin 9 → ℚ := ![(mkRat (-2000) 3), 0, (mkRat (-2000) 3), 0, 0, (mkRat 2000 3), 0, 0, 0]
/-- Rational coefficient vector 36 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow36 : Fin 9 → ℚ := ![-138, -538, -138, -138, -138, 262, -138, -138, 262]
/-- Rational coefficient vector 37 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow37 : Fin 9 → ℚ := ![0, 0, -300, 300, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 38 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow38 : Fin 9 → ℚ := ![500, 500, 1000, 0, 0, -1000, 0, 0, 0]
/-- Rational coefficient vector 39 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow39 : Fin 9 → ℚ := ![(mkRat 655 2), (mkRat (-345) 2), (mkRat 1655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-1345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2)]
/-- Rational coefficient vector 40 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow40 : Fin 9 → ℚ := ![(mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 41 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow41 : Fin 9 → ℚ := ![(mkRat (-550) 3), (mkRat (-550) 3), (mkRat (-1100) 3), 0, 0, (mkRat 1100 3), 0, 0, 0]
/-- Rational coefficient vector 42 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow42 : Fin 9 → ℚ := ![150, 150, 0, 300, 0, -300, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 43). -/
noncomputable def coordinateRow43 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 39 1000), (mkRat 39 500), (mkRat 39 500), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 77 500), (mkRat 267 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 44). -/
noncomputable def coordinateRow44 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 47 600), (mkRat 47 600), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 161 600)]
/-- Rational coefficient vector 45 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow45 : Fin 9 → ℚ := ![-92, -92, -92, -92, (mkRat 524 3), (mkRat 1324 3), -92, -92, -92]
/-- Rational coefficient vector 46 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow46 : Fin 9 → ℚ := ![-400, 400, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 47 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow47 : Fin 9 → ℚ := ![(mkRat 1345 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2)]
/-- Rational coefficient vector 48 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow48 : Fin 9 → ℚ := ![-207, -207, 393, -207, -207, -207, -207, -207, 393]
/-- Rational coefficient vector 49 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow49 : Fin 9 → ℚ := ![600, 0, 600, 0, 0, -600, 0, 0, 0]
/-- Rational coefficient vector 50 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow50 : Fin 9 → ℚ := ![(mkRat (-1345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2)]
/-- Rational coefficient vector 51 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow51 : Fin 9 → ℚ := ![-500, 500, 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 52). -/
noncomputable def coordinateRow52 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 169 2200), (mkRat 169 2200), (mkRat 51 440), (mkRat 51 440), (mkRat 51 440), (mkRat 169 1100), (mkRat 593 2200)]
/-- Rational coefficient vector 53 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow53 : Fin 9 → ℚ := ![(mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, -92, -92]
/-- Rational coefficient vector 54 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow54 : Fin 9 → ℚ := ![0, (mkRat (-2200) 3), 0, (mkRat (-2200) 3), 0, (mkRat 2200 3), 0, 0, 0]
/-- Rational coefficient vector 55 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow55 : Fin 9 → ℚ := ![(mkRat (-391) 2), (mkRat 2227 6), (mkRat 2227 6), (mkRat 2227 6), (mkRat (-391) 2), (mkRat (-4573) 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 56). -/
noncomputable def coordinateRow56 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 29 760), (mkRat 29 380), (mkRat 29 380), (mkRat 441 3800), (mkRat 441 3800), (mkRat 441 3800), (mkRat 293 1900), (mkRat 1021 3800)]
/-- Rational coefficient vector 57 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow57 : Fin 9 → ℚ := ![-253, -253, (mkRat 1441 3), -253, -253, -253, -253, -253, (mkRat 1441 3)]
/-- Rational coefficient vector 58 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow58 : Fin 9 → ℚ := ![(mkRat 437 2), (mkRat (-2489) 6), (mkRat (-2489) 6), (mkRat (-2489) 6), (mkRat 437 2), (mkRat 5111 6), (mkRat 437 2), (mkRat 437 2), (mkRat (-2489) 6)]
/-- Rational coefficient vector 59 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow59 : Fin 9 → ℚ := ![(mkRat (-1700) 3), (mkRat 1700 3), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 60). -/
noncomputable def coordinateRow60 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 183 1600), (mkRat 183 1600), (mkRat 93 800), (mkRat 31 200), (mkRat 107 400)]
/-- Rational coefficient vector 61 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow61 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 62 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow62 : Fin 9 → ℚ := ![184, 184, 184, 184, (mkRat (-1048) 3), (mkRat (-2648) 3), 184, 184, 184]
/-- Rational coefficient vector 63 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow63 : Fin 9 → ℚ := ![500, 0, 0, 0, 500, 500, 0, 0, -500]
/-- Rational coefficient vector 64 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow64 : Fin 9 → ℚ := ![0, 400, 0, 0, 400, 400, 0, 0, -400]
/-- Rational coefficient vector 65 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow65 : Fin 9 → ℚ := ![393, -207, 393, -207, 393, 393, -207, -207, -207]
/-- Rational coefficient vector 66 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow66 : Fin 9 → ℚ := ![-500, 0, 0, 0, -500, -500, 0, 0, 500]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 67). -/
noncomputable def coordinateRow67 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 29 760), (mkRat 37 475), (mkRat 37 475), (mkRat 87 760), (mkRat 87 760), (mkRat 441 3800), (mkRat 293 1900), (mkRat 1021 3800)]
/-- Rational coefficient vector 68 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow68 : Fin 9 → ℚ := ![0, (mkRat (-1900) 3), 0, 0, (mkRat (-1900) 3), (mkRat (-1900) 3), 0, 0, (mkRat 1900 3)]
/-- Rational coefficient vector 69 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow69 : Fin 9 → ℚ := ![(mkRat 437 2), (mkRat 437 2), (mkRat 437 2), (mkRat 437 2), (mkRat (-2489) 6), (mkRat (-6289) 6), (mkRat 437 2), (mkRat 437 2), (mkRat 437 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 70). -/
noncomputable def coordinateRow70 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 1 24), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 161 600)]
/-- Rational coefficient vector 71 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow71 : Fin 9 → ℚ := ![62, -138, -138, -138, 62, 62, -138, 62, 62]
/-- Rational coefficient vector 72 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow72 : Fin 9 → ℚ := ![(mkRat 207 2), (mkRat 807 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 207 2)]
/-- Rational coefficient vector 73 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow73 : Fin 9 → ℚ := ![0, 0, 0, 0, 400, 0, 0, 400, -400]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 74). -/
noncomputable def coordinateRow74 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 39 1000), (mkRat 39 500), (mkRat 39 500), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 19 125), (mkRat 269 1000)]
/-- Rational coefficient vector 75 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow75 : Fin 9 → ℚ := ![-300, 300, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 76 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow76 : Fin 9 → ℚ := ![(mkRat 1345 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 77). -/
noncomputable def coordinateRow77 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 61 400), (mkRat 107 400)]
/-- Rational coefficient vector 78 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow78 : Fin 9 → ℚ := ![(mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2)]
/-- Rational coefficient vector 79 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow79 : Fin 9 → ℚ := ![(mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 80). -/
noncomputable def coordinateRow80 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 1 25), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 61 400), (mkRat 27 100)]
/-- Rational coefficient vector 81 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow81 : Fin 9 → ℚ := ![(mkRat 207 2), (mkRat 807 2), (mkRat 207 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2)]
/-- Rational coefficient vector 82 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow82 : Fin 9 → ℚ := ![(mkRat (-1345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2)]
/-- Rational coefficient vector 83 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow83 : Fin 9 → ℚ := ![0, 0, 0, 0, -400, 0, 0, -400, 400]
/-- Rational coefficient vector 84 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow84 : Fin 9 → ℚ := ![-207, -207, 393, -207, 393, -207, -207, 393, -207]
/-- Rational coefficient vector 85 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow85 : Fin 9 → ℚ := ![(mkRat 655 2), (mkRat (-345) 2), (mkRat 1655 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-1345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2)]
/-- Rational coefficient vector 86 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow86 : Fin 9 → ℚ := ![262, -138, 262, 262, 262, -538, -138, 262, -138]
/-- Rational coefficient vector 87 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow87 : Fin 9 → ℚ := ![-230, -230, (mkRat 1310 3), -230, (mkRat 1310 3), -230, -230, (mkRat 1310 3), -230]
/-- Rational coefficient vector 88 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow88 : Fin 9 → ℚ := ![(mkRat (-917) 3), 161, (mkRat (-2317) 3), 161, (mkRat (-917) 3), (mkRat 1883 3), 161, (mkRat (-917) 3), 161]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 89). -/
noncomputable def coordinateRow89 : Fin 9 → ℚ := ![(mkRat 103 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 297 2600), (mkRat 297 2600), (mkRat 303 2600), (mkRat 2 13), (mkRat 697 2600)]
/-- Rational coefficient vector 90 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow90 : Fin 9 → ℚ := ![(mkRat 299 2), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-4303) 6), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2)]
/-- Rational coefficient vector 91 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow91 : Fin 9 → ℚ := ![0, 300, 0, 0, 0, 300, 0, -300, 0]
/-- Rational coefficient vector 92 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow92 : Fin 9 → ℚ := ![500, 0, 0, 0, 0, 500, 0, -500, 0]
/-- Rational coefficient vector 93 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow93 : Fin 9 → ℚ := ![0, 300, 0, 0, 300, 300, 0, 0, -300]
/-- Rational coefficient vector 94 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow94 : Fin 9 → ℚ := ![(mkRat 299 2), (mkRat 3497 6), (mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2)]
/-- Rational coefficient vector 95 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow95 : Fin 9 → ℚ := ![0, (mkRat (-1600) 3), 0, 0, 0, (mkRat (-1600) 3), 0, (mkRat 1600 3), 0]
/-- Rational coefficient vector 96 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow96 : Fin 9 → ℚ := ![(mkRat 299 2), (mkRat 3497 6), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 97). -/
noncomputable def coordinateRow97 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 183 1600), (mkRat 183 1600), (mkRat 93 800), (mkRat 49 320), (mkRat 431 1600)]
/-- Rational coefficient vector 98 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow98 : Fin 9 → ℚ := ![(mkRat (-437) 2), (mkRat (-437) 2), (mkRat 2489 6), (mkRat (-437) 2), (mkRat 2489 6), (mkRat (-437) 2), (mkRat (-437) 2), (mkRat 2489 6), (mkRat (-437) 2)]
/-- Rational coefficient vector 99 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow99 : Fin 9 → ℚ := ![(mkRat 655 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 100). -/
noncomputable def coordinateRow100 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 163 600)]
/-- Rational coefficient vector 101 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow101 : Fin 9 → ℚ := ![131, 131, -69, -69, 131, -69, -69, 131, -69]
/-- Rational coefficient vector 102 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow102 : Fin 9 → ℚ := ![0, 0, 0, 0, -300, 0, 0, -300, 300]
/-- Rational coefficient vector 103 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow103 : Fin 9 → ℚ := ![-138, -538, -138, -138, 262, 262, -138, 262, -138]
/-- Rational coefficient vector 104 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow104 : Fin 9 → ℚ := ![(mkRat (-253) 2), (mkRat (-2959) 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2)]
/-- Rational coefficient vector 105 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow105 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 106 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow106 : Fin 9 → ℚ := ![138, 538, 138, 138, -262, -262, 138, -262, 138]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 107). -/
noncomputable def coordinateRow107 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 297 2600), (mkRat 303 2600), (mkRat 303 2600), (mkRat 2 13), (mkRat 697 2600)]
/-- Rational coefficient vector 108 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow108 : Fin 9 → ℚ := ![(mkRat 524 3), -92, (mkRat 524 3), (mkRat 524 3), -92, -92, -92, (mkRat 524 3), -92]
/-- Rational coefficient vector 109 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow109 : Fin 9 → ℚ := ![(mkRat (-1703) 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 3497 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2)]
/-- Rational coefficient vector 110 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow110 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat 1700 3), 0, 0, (mkRat 1700 3), (mkRat (-1700) 3)]
/-- Rational coefficient vector 111 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow111 : Fin 9 → ℚ := ![161, (mkRat 1883 3), (mkRat (-917) 3), (mkRat 1883 3), (mkRat (-917) 3), (mkRat (-917) 3), 161, (mkRat (-917) 3), 161]
/-- Rational coefficient vector 112 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow112 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat 1400 3), 0, 0, (mkRat 1400 3), (mkRat (-1400) 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 113). -/
noncomputable def coordinateRow113 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 7 60), (mkRat 7 60), (mkRat 23 150), (mkRat 161 600)]
/-- Rational coefficient vector 114 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow114 : Fin 9 → ℚ := ![(mkRat (-1300) 3), (mkRat 1300 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 115 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow115 : Fin 9 → ℚ := ![207, -393, -393, -393, -393, 807, 207, -393, 207]
/-- Rational coefficient vector 116 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow116 : Fin 9 → ℚ := ![-131, 69, -131, -131, -131, 269, 69, -131, 69]
/-- Rational coefficient vector 117 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow117 : Fin 9 → ℚ := ![131, -69, 131, 131, -69, -269, -69, -69, 131]
/-- Rational coefficient vector 118 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow118 : Fin 9 → ℚ := ![-69, -269, 131, -269, -69, 131, -69, -69, 131]
/-- Rational coefficient vector 119 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow119 : Fin 9 → ℚ := ![0, 0, 0, 0, -1, 0, 0, -1, 1]
/-- Rational coefficient vector 120 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow120 : Fin 9 → ℚ := ![69, 269, -131, 269, -131, -131, 69, -131, 69]
/-- Rational coefficient vector 121 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow121 : Fin 9 → ℚ := ![69, -131, -131, -131, 69, 269, 69, 69, -131]
/-- Rational coefficient vector 122 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow122 : Fin 9 → ℚ := ![69, -131, -131, -131, -131, 269, 69, -131, 69]
/-- Rational coefficient vector 123 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow123 : Fin 9 → ℚ := ![1, 0, 1, 0, 0, -1, 0, 0, 0]
/-- Rational coefficient vector 124 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow124 : Fin 9 → ℚ := ![-69, -269, -69, -69, -69, 131, -69, -69, 131]
/-- Rational coefficient vector 125 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow125 : Fin 9 → ℚ := ![131, -69, 331, -69, -69, -269, -69, -69, 131]
/-- Rational coefficient vector 126 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow126 : Fin 9 → ℚ := ![-1, -1, -2, 0, 0, 2, 0, 0, 0]
/-- Rational coefficient vector 127 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow127 : Fin 9 → ℚ := ![69, 69, 69, 69, -131, -331, 69, 69, 69]
/-- Rational coefficient vector 128 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow128 : Fin 9 → ℚ := ![-269, -69, -69, -69, -69, 131, -69, -69, 131]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow129 : Fin 9 → ℚ := ![-1, 0, 0, 0, -1, -1, 0, 0, 1]
/-- Rational coefficient vector 130 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow130 : Fin 9 → ℚ := ![0, -1, 0, 0, -1, -1, 0, 0, 1]
/-- Rational coefficient vector 131 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow131 : Fin 9 → ℚ := ![-131, 69, -331, 69, -131, 269, 69, -131, 69]
/-- Rational coefficient vector 132 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow132 : Fin 9 → ℚ := ![269, 69, 69, 69, -131, -131, 69, -131, 69]
/-- Rational coefficient vector 133 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow133 : Fin 9 → ℚ := ![1, 0, 0, 0, 0, 1, 0, -1, 0]
/-- Rational coefficient vector 134 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow134 : Fin 9 → ℚ := ![0, -1, 0, 0, 0, -1, 0, 1, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 135). -/
noncomputable def coordinateRow135 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 3 40), (mkRat 3 40), (mkRat 23 200), (mkRat 23 200), (mkRat 31 200), (mkRat 31 200), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 136). -/
noncomputable def coordinateRow136 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 7 30)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 137). -/
noncomputable def coordinateRow137 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 1 24), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 138). -/
noncomputable def coordinateRow138 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 1100), (mkRat 43 550), (mkRat 51 440), (mkRat 51 440), (mkRat 169 1100), (mkRat 169 1100), (mkRat 51 220)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 139). -/
noncomputable def coordinateRow139 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 97 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 303 2600), (mkRat 303 2600), (mkRat 2 13), (mkRat 2 13), (mkRat 3 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 140). -/
noncomputable def coordinateRow140 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 71 600), (mkRat 23 150), (mkRat 23 150), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 141). -/
noncomputable def coordinateRow141 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 93 800), (mkRat 121 800), (mkRat 31 200), (mkRat 183 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 142). -/
noncomputable def coordinateRow142 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 1 25), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 61 400), (mkRat 31 200), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 143). -/
noncomputable def coordinateRow143 : Fin 9 → ℚ := ![(mkRat 37 1000), (mkRat 39 1000), (mkRat 39 500), (mkRat 39 500), (mkRat 23 200), (mkRat 23 200), (mkRat 77 500), (mkRat 77 500), (mkRat 23 100)]
/-- Rational coefficient vector 144 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow144 : Fin 9 → ℚ := ![131, -69, -69, -69, -69, -69, 131, 131, -69]
/-- Rational coefficient vector 145 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow145 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 146 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow146 : Fin 9 → ℚ := ![0, 300, 0, 0, 300, 0, 0, -300, 0]
/-- Rational coefficient vector 147 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow147 : Fin 9 → ℚ := ![(mkRat (-1300) 3), 0, 0, (mkRat (-1300) 3), (mkRat 1300 3), 0, 0, 0, 0]
/-- Rational coefficient vector 148 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow148 : Fin 9 → ℚ := ![0, 0, 0, 0, -300, 300, 0, 0, 0]
/-- Rational coefficient vector 149 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow149 : Fin 9 → ℚ := ![(mkRat 1324 3), -92, (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, -92, -92]
/-- Rational coefficient vector 150 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow150 : Fin 9 → ℚ := ![(mkRat 655 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 151). -/
noncomputable def coordinateRow151 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 43 550), (mkRat 43 550), (mkRat 51 440), (mkRat 51 440), (mkRat 169 1100), (mkRat 169 1100), (mkRat 63 275)]
/-- Rational coefficient vector 152 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow152 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3), 0]
/-- Rational coefficient vector 153 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow153 : Fin 9 → ℚ := ![-500, 0, 0, 0, -500, 0, 0, 500, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 154). -/
noncomputable def coordinateRow154 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 297 2600), (mkRat 303 2600), (mkRat 2 13), (mkRat 2 13), (mkRat 3 13)]
/-- Rational coefficient vector 155 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow155 : Fin 9 → ℚ := ![(mkRat 993 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 156 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow156 : Fin 9 → ℚ := ![(mkRat (-4303) 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2)]
/-- Rational coefficient vector 157 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow157 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, -400, 400, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 158). -/
noncomputable def coordinateRow158 : Fin 9 → ℚ := ![(mkRat 5 136), (mkRat 131 3400), (mkRat 131 1700), (mkRat 131 1700), (mkRat 393 3400), (mkRat 393 3400), (mkRat 131 850), (mkRat 131 850), (mkRat 393 1700)]
/-- Rational coefficient vector 159 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow159 : Fin 9 → ℚ := ![(mkRat 1703 6), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2)]
/-- Rational coefficient vector 160 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow160 : Fin 9 → ℚ := ![(mkRat (-5627) 6), (mkRat 391 2), (mkRat (-2227) 6), (mkRat (-2227) 6), (mkRat 391 2), (mkRat (-2227) 6), (mkRat 391 2), (mkRat 391 2), (mkRat 391 2)]
/-- Rational coefficient vector 161 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow161 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1300) 3), (mkRat 1300 3), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 162). -/
noncomputable def coordinateRow162 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 2 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 23 100)]
/-- Rational coefficient vector 163 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow163 : Fin 9 → ℚ := ![(mkRat (-1100) 3), 0, (mkRat (-1100) 3), 0, (mkRat 1100 3), 0, 0, 0, 0]
/-- Rational coefficient vector 164 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow164 : Fin 9 → ℚ := ![(mkRat 524 3), -92, (mkRat 524 3), -92, (mkRat 1324 3), -92, -92, -92, -92]
/-- Rational coefficient vector 165 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow165 : Fin 9 → ℚ := ![300, 0, 0, 300, -300, 0, 0, 0, 0]
/-- Rational coefficient vector 166 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow166 : Fin 9 → ℚ := ![(mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2)]
/-- Rational coefficient vector 167 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow167 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 168 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow168 : Fin 9 → ℚ := ![(mkRat (-1703) 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2), (mkRat (-4303) 6), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 169). -/
noncomputable def coordinateRow169 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 7 60), (mkRat 7 60), (mkRat 23 150), (mkRat 23 150), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 170). -/
noncomputable def coordinateRow170 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 93 800), (mkRat 49 320), (mkRat 49 320), (mkRat 183 800)]
/-- Rational coefficient vector 171 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow171 : Fin 9 → ℚ := ![207, 207, -393, -393, 807, 207, -393, -393, 207]
/-- Rational coefficient vector 172 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow172 : Fin 9 → ℚ := ![(mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-2959) 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-253) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 173). -/
noncomputable def coordinateRow173 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 107 1400), (mkRat 11 140), (mkRat 81 700), (mkRat 81 700), (mkRat 107 700), (mkRat 107 700), (mkRat 321 1400)]
/-- Rational coefficient vector 174 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow174 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1600) 3), (mkRat 3200 3), 0, 0, (mkRat (-1600) 3), 0]
/-- Rational coefficient vector 175 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow175 : Fin 9 → ℚ := ![0, 0, 0, 300, -600, 0, 0, 300, 0]
/-- Rational coefficient vector 176 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow176 : Fin 9 → ℚ := ![(mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2)]
/-- Rational coefficient vector 177 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow177 : Fin 9 → ℚ := ![(mkRat (-2959) 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-253) 2)]
/-- Rational coefficient vector 178 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow178 : Fin 9 → ℚ := ![-368, -368, (mkRat 2096 3), (mkRat 496 3), -368, -368, (mkRat 2096 3), (mkRat 496 3), -368]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 179). -/
noncomputable def coordinateRow179 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 121 1600), (mkRat 31 400), (mkRat 93 800), (mkRat 93 800), (mkRat 49 320), (mkRat 49 320), (mkRat 369 1600)]
/-- Rational coefficient vector 180 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow180 : Fin 9 → ℚ := ![-207, -207, 393, -207, 393, -207, 393, -207, -207]
/-- Rational coefficient vector 181 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow181 : Fin 9 → ℚ := ![368, 368, (mkRat (-2096) 3), (mkRat (-496) 3), 368, 368, (mkRat (-2096) 3), (mkRat (-496) 3), 368]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 182). -/
noncomputable def coordinateRow182 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 61 400), (mkRat 61 400), (mkRat 23 100)]
/-- Rational coefficient vector 183 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow183 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 184 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow184 : Fin 9 → ℚ := ![400, 0, 400, 0, -400, 0, 0, 0, 0]
/-- Rational coefficient vector 185 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow185 : Fin 9 → ℚ := ![-300, 300, -300, 0, 600, 0, 0, -300, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 186). -/
noncomputable def coordinateRow186 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 11 140), (mkRat 159 1400), (mkRat 159 1400), (mkRat 107 700), (mkRat 107 700), (mkRat 81 350)]
/-- Rational coefficient vector 187 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow187 : Fin 9 → ℚ := ![0, 400, 0, 0, 400, 0, 0, -400, 0]
/-- Rational coefficient vector 188 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow188 : Fin 9 → ℚ := ![(mkRat 700 3), (mkRat (-700) 3), (mkRat 700 3), 0, (mkRat (-1400) 3), 0, 0, (mkRat 700 3), 0]
/-- Rational coefficient vector 189 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow189 : Fin 9 → ℚ := ![-262, 538, -262, 138, -262, 138, -262, 138, 138]
/-- Rational coefficient vector 190 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow190 : Fin 9 → ℚ := ![(mkRat 1441 6), (mkRat (-2959) 6), (mkRat 1441 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2)]
/-- Rational coefficient vector 191 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow191 : Fin 9 → ℚ := ![-207, -207, 93, 93, -207, -207, 93, 93, 93]
/-- Rational coefficient vector 192 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow192 : Fin 9 → ℚ := ![538, 138, 138, -262, 138, 138, -262, -262, 138]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 193). -/
noncomputable def coordinateRow193 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 47 300), (mkRat 23 100)]
/-- Rational coefficient vector 194 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow194 : Fin 9 → ℚ := ![131, 131, -69, -69, 131, -69, 131, -69, -69]
/-- Rational coefficient vector 195 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow195 : Fin 9 → ℚ := ![0, -300, 0, 0, -300, 0, 0, 300, 0]
/-- Rational coefficient vector 196 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow196 : Fin 9 → ℚ := ![0, (mkRat 800 3), 0, 0, (mkRat 800 3), 0, (mkRat (-800) 3), 0, 0]
/-- Rational coefficient vector 197 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow197 : Fin 9 → ℚ := ![0, 400, 0, 0, 400, 0, -400, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 198). -/
noncomputable def coordinateRow198 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 31 200), (mkRat 31 200), (mkRat 23 100)]
/-- Rational coefficient vector 199 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow199 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, -300, 300, 0]
/-- Rational coefficient vector 200 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow200 : Fin 9 → ℚ := ![0, -400, 0, 0, -400, 0, 400, 0, 0]
/-- Rational coefficient vector 201 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow201 : Fin 9 → ℚ := ![(mkRat 655 2), (mkRat 655 2), (mkRat 655 2), (mkRat 655 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2)]
/-- Rational coefficient vector 202 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow202 : Fin 9 → ℚ := ![(mkRat (-345) 2), (mkRat 655 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat 1655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2)]
/-- Rational coefficient vector 203 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow203 : Fin 9 → ℚ := ![(mkRat 1441 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat 3641 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 42 (vector 204). -/
noncomputable def coordinateRow204 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 29 760), (mkRat 29 380), (mkRat 37 475), (mkRat 87 760), (mkRat 441 3800), (mkRat 293 1900), (mkRat 293 1900), (mkRat 219 950)]
/-- Rational coefficient vector 205 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow205 : Fin 9 → ℚ := ![-138, -138, 262, -138, 262, -138, 262, -138, -138]
/-- Rational coefficient vector 206 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow206 : Fin 9 → ℚ := ![(mkRat 437 2), (mkRat (-2489) 6), (mkRat (-2489) 6), (mkRat 437 2), (mkRat (-6289) 6), (mkRat 437 2), (mkRat 437 2), (mkRat 437 2), (mkRat 437 2)]
/-- Rational coefficient vector 207 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow207 : Fin 9 → ℚ := ![(mkRat 700 3), 0, (mkRat 700 3), 0, (mkRat (-700) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 208 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow208 : Fin 9 → ℚ := ![1, 0, 1, 0, -1, 0, 0, 0, 0]
/-- Rational coefficient vector 209 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow209 : Fin 9 → ℚ := ![1, 0, 0, 1, -1, 0, 0, 0, 0]
/-- Rational coefficient vector 210 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow210 : Fin 9 → ℚ := ![-331, 69, -131, -131, -131, 69, 69, 69, 69]
/-- Rational coefficient vector 211 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow211 : Fin 9 → ℚ := ![-331, 69, -131, -131, 69, -131, 69, 69, 69]
/-- Rational coefficient vector 212 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow212 : Fin 9 → ℚ := ![-131, 69, -131, 69, -331, 69, 69, 69, 69]
/-- Rational coefficient vector 213 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow213 : Fin 9 → ℚ := ![-69, -69, 131, 131, -269, -69, 131, 131, -69]
/-- Rational coefficient vector 214 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow214 : Fin 9 → ℚ := ![69, 69, -131, -31, 69, 69, -131, -31, 69]
/-- Rational coefficient vector 215 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow215 : Fin 9 → ℚ := ![69, 69, -31, -131, 69, 69, -131, -31, 69]
/-- Rational coefficient vector 216 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow216 : Fin 9 → ℚ := ![0, 0, 0, 1, -2, 0, 0, 1, 0]
/-- Rational coefficient vector 217 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow217 : Fin 9 → ℚ := ![131, -269, 131, -69, 131, -69, 131, -69, -69]
/-- Rational coefficient vector 218 for linear forms on the atom exponents in the 9-atom cover, part 42. -/
noncomputable def coordinateRow218 : Fin 9 → ℚ := ![69, -131, -131, 69, -331, 69, 69, 69, 69]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex0 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow15, coordinateRow16, ![(mkRat (-1400) 3), (mkRat (-1400) 3), 0, (mkRat (-2800) 3), 0, (mkRat 2800 3), 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex1 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow17],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, ![(mkRat (-1100) 3), (mkRat (-1100) 3), (mkRat (-1100) 3), (mkRat (-1100) 3), 0, (mkRat 2200 3), 0, 0, 0], coordinateRow18, ![(mkRat 1400 3), (mkRat 1400 3), 0, (mkRat 2800 3), 0, (mkRat (-2800) 3), 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex2 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow7, coordinateRow17],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow20, ![400, 400, 400, 400, 0, -800, 0, 0, 0], coordinateRow18, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex3 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow22, coordinateRow17],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow20, coordinateRow23, coordinateRow24, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex4 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow22, coordinateRow17],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow26, ![(mkRat (-253) 2), (mkRat (-2959) 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6)], coordinateRow24, ![(mkRat (-434) 3), (mkRat 2366 3), (mkRat (-1834) 3), 322, 322, 322, 322, 322, (mkRat (-1834) 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex5 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow27, coordinateRow28],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow29, coordinateRow26, coordinateRow15, coordinateRow30, coordinateRow31], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex6 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow28, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow29, coordinateRow14, coordinateRow15, coordinateRow32, coordinateRow33], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex7 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow27, coordinateRow22, coordinateRow34],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow35, coordinateRow26, coordinateRow36, coordinateRow37, coordinateRow38], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex8 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow19, coordinateRow22, coordinateRow34],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow35, coordinateRow20, coordinateRow23, coordinateRow37, coordinateRow39], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex9 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow27, coordinateRow22],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow40, coordinateRow26, coordinateRow41, ![62, -338, 262, -138, -138, -138, -138, -138, 262], coordinateRow42], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex10 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow19, coordinateRow43, coordinateRow22, coordinateRow44],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow45, coordinateRow20, coordinateRow46, coordinateRow47, coordinateRow37, coordinateRow48], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex11 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow19, coordinateRow22, coordinateRow44, coordinateRow34],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow45, coordinateRow20, coordinateRow23, coordinateRow37, coordinateRow49, coordinateRow50], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex12 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow27, coordinateRow22, coordinateRow44, coordinateRow34],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow45, coordinateRow26, coordinateRow36, coordinateRow37, coordinateRow49, coordinateRow51], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex13 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow6, coordinateRow52, coordinateRow28, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow53, coordinateRow14, coordinateRow15, coordinateRow54, coordinateRow55, coordinateRow33], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex14 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow6, coordinateRow52, coordinateRow8, coordinateRow56],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow53, coordinateRow14, coordinateRow15, coordinateRow57, ![(mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0, 0, 0, 0, 0], coordinateRow58], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex15 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow6, coordinateRow27, coordinateRow52, coordinateRow28],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow53, coordinateRow26, coordinateRow15, coordinateRow30, coordinateRow54, coordinateRow59], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex16 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow5, coordinateRow60, coordinateRow19, coordinateRow43, coordinateRow22, coordinateRow44],
       ![coordinateRow9, coordinateRow10, coordinateRow61, coordinateRow20, coordinateRow62, coordinateRow46, coordinateRow63, coordinateRow37, coordinateRow48], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex17 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow5, coordinateRow60, coordinateRow19, coordinateRow22, coordinateRow44, coordinateRow34],
       ![coordinateRow9, coordinateRow10, coordinateRow61, coordinateRow20, coordinateRow62, coordinateRow64, coordinateRow37, coordinateRow65, coordinateRow66], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex18 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow5, coordinateRow60, coordinateRow67, coordinateRow22, coordinateRow44, coordinateRow34],
       ![coordinateRow9, coordinateRow10, coordinateRow61, coordinateRow20, ![184, (mkRat 2152 3), 184, 184, 184, (mkRat (-1048) 3), 184, 184, (mkRat (-1048) 3)], coordinateRow68, coordinateRow37, coordinateRow65, coordinateRow51], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex19 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow5, coordinateRow27, coordinateRow67, coordinateRow22, coordinateRow44, coordinateRow34],
       ![coordinateRow9, coordinateRow10, coordinateRow61, coordinateRow26, coordinateRow36, coordinateRow69, coordinateRow37, coordinateRow65, coordinateRow51], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex20 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow70, coordinateRow19, coordinateRow43, coordinateRow22, coordinateRow44],
       ![coordinateRow9, coordinateRow71, coordinateRow11, coordinateRow45, coordinateRow72, ![-538, -138, -138, -138, 262, 262, -138, 262, -138], coordinateRow47, coordinateRow37, coordinateRow48], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex21 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow70, coordinateRow19, coordinateRow22, coordinateRow44, coordinateRow34],
       ![coordinateRow9, coordinateRow71, coordinateRow11, coordinateRow45, coordinateRow72, coordinateRow73, coordinateRow37, coordinateRow49, coordinateRow50], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex22 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow70, coordinateRow43, coordinateRow22, coordinateRow44, coordinateRow74],
       ![coordinateRow9, coordinateRow71, coordinateRow11, coordinateRow45, coordinateRow75, coordinateRow47, coordinateRow37, ![-1014, -414, 186, -414, 186, 186, -414, 186, 186], coordinateRow76], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex23 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow70, coordinateRow43, coordinateRow22, coordinateRow77, coordinateRow74],
       ![coordinateRow9, coordinateRow71, coordinateRow11, coordinateRow45, coordinateRow75, coordinateRow78, coordinateRow37, ![676, 276, -124, 276, -124, -124, 276, -124, -124], coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex24 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow70, coordinateRow22, coordinateRow44, coordinateRow34, coordinateRow80],
       ![coordinateRow9, coordinateRow71, coordinateRow11, coordinateRow45, coordinateRow81, coordinateRow37, coordinateRow49, coordinateRow82, coordinateRow83], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex25 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow70, coordinateRow22, coordinateRow44, coordinateRow80, coordinateRow74],
       ![coordinateRow9, coordinateRow71, coordinateRow11, coordinateRow45, coordinateRow81, coordinateRow37, coordinateRow84, ![-538, -138, -138, -138, -138, 262, -138, -138, 262], coordinateRow76], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex26 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow70, coordinateRow19, coordinateRow22, coordinateRow34],
       ![coordinateRow9, coordinateRow71, coordinateRow11, coordinateRow12, coordinateRow35, coordinateRow72, coordinateRow73, coordinateRow37, coordinateRow39], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex27 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow70, coordinateRow22, coordinateRow34, coordinateRow80],
       ![coordinateRow9, coordinateRow71, coordinateRow11, coordinateRow12, coordinateRow35, coordinateRow81, coordinateRow37, coordinateRow85, coordinateRow83], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex28 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow70, coordinateRow19, coordinateRow7, coordinateRow17],
       ![coordinateRow9, coordinateRow71, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow72, coordinateRow86, coordinateRow18, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex29 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow70, coordinateRow19, coordinateRow22, coordinateRow17],
       ![coordinateRow9, coordinateRow71, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow72, coordinateRow73, coordinateRow24, coordinateRow25], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex30 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow70, coordinateRow22, coordinateRow80, coordinateRow17],
       ![coordinateRow9, coordinateRow71, coordinateRow11, coordinateRow12, coordinateRow87, coordinateRow81, coordinateRow14, coordinateRow83, coordinateRow88], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex31 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow89, coordinateRow70, coordinateRow19, coordinateRow43, coordinateRow22, coordinateRow44],
       ![coordinateRow9, coordinateRow71, coordinateRow61, coordinateRow90, coordinateRow91, ![-400, 0, 0, 0, 0, -400, 0, 400, 0], coordinateRow63, coordinateRow37, coordinateRow48], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex32 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow89, coordinateRow70, coordinateRow19, coordinateRow22, coordinateRow44, coordinateRow34],
       ![coordinateRow9, coordinateRow71, coordinateRow61, coordinateRow90, coordinateRow91, coordinateRow73, coordinateRow37, coordinateRow65, coordinateRow66], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex33 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow89, coordinateRow70, coordinateRow43, coordinateRow22, coordinateRow44, coordinateRow74],
       ![coordinateRow9, coordinateRow71, coordinateRow61, coordinateRow90, coordinateRow75, coordinateRow63, coordinateRow37, ![-807, -207, 393, -207, -207, -807, -207, 393, 393], coordinateRow92], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex34 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow89, coordinateRow70, coordinateRow43, coordinateRow22, coordinateRow77, coordinateRow74],
       ![coordinateRow9, coordinateRow71, coordinateRow61, coordinateRow90, coordinateRow75, coordinateRow78, coordinateRow37, ![538, 138, -262, 138, 138, 538, 138, -262, -262], coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex35 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow89, coordinateRow70, coordinateRow22, coordinateRow44, coordinateRow34, coordinateRow80],
       ![coordinateRow9, coordinateRow71, coordinateRow61, coordinateRow90, coordinateRow93, coordinateRow37, coordinateRow65, ![-500, 0, 0, 0, 0, -500, 0, 500, 0], coordinateRow83], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex36 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow89, coordinateRow70, coordinateRow22, coordinateRow44, coordinateRow80, coordinateRow74],
       ![coordinateRow9, coordinateRow71, coordinateRow61, coordinateRow90, coordinateRow93, coordinateRow37, coordinateRow84, ![-400, 0, 0, 0, -400, -400, 0, 0, 400], coordinateRow92], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex37 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow89, coordinateRow60, coordinateRow19, coordinateRow43, coordinateRow22, coordinateRow44],
       ![coordinateRow9, coordinateRow71, coordinateRow61, coordinateRow94, coordinateRow95, coordinateRow46, coordinateRow63, coordinateRow37, coordinateRow48], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex38 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow89, coordinateRow60, coordinateRow19, coordinateRow22, coordinateRow44, coordinateRow34],
       ![coordinateRow9, coordinateRow71, coordinateRow61, coordinateRow94, coordinateRow95, coordinateRow64, coordinateRow37, coordinateRow65, coordinateRow66], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex39 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow89, coordinateRow60, coordinateRow67, coordinateRow22, coordinateRow44, coordinateRow34],
       ![coordinateRow9, coordinateRow71, coordinateRow61, coordinateRow94, ![0, 0, 0, 0, (mkRat 1600 3), 0, 0, (mkRat 1600 3), (mkRat (-1600) 3)], coordinateRow68, coordinateRow37, coordinateRow65, coordinateRow51], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex40 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow89, coordinateRow67, coordinateRow22, coordinateRow44, coordinateRow34, coordinateRow80],
       ![coordinateRow9, coordinateRow71, coordinateRow61, coordinateRow96, coordinateRow68, coordinateRow37, coordinateRow65, ![-500, 500, 0, 0, 500, 0, 0, 500, -500], coordinateRow83], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex41 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow89, coordinateRow67, coordinateRow22, coordinateRow44, coordinateRow80, coordinateRow74],
       ![coordinateRow9, coordinateRow71, coordinateRow61, coordinateRow96, coordinateRow68, coordinateRow37, ![-207, 393, 393, -207, 993, 393, -207, 393, -807], coordinateRow46, ![500, -500, 0, 0, -500, 0, 0, -500, 500]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex42 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow89, coordinateRow67, coordinateRow22, coordinateRow80, coordinateRow97, coordinateRow74],
       ![coordinateRow9, coordinateRow71, coordinateRow61, coordinateRow96, coordinateRow98, coordinateRow37, coordinateRow46, ![184, (mkRat (-1048) 3), (mkRat (-1048) 3), 184, (mkRat (-2648) 3), (mkRat (-1048) 3), 184, (mkRat (-1048) 3), (mkRat 2152 3)], coordinateRow99], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex43 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow100, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow27, coordinateRow28],
       ![coordinateRow9, coordinateRow101, coordinateRow11, coordinateRow102, coordinateRow12, coordinateRow29, coordinateRow15, coordinateRow86, coordinateRow31], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex44 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow100, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow27, coordinateRow22],
       ![coordinateRow9, coordinateRow101, coordinateRow11, coordinateRow102, coordinateRow12, coordinateRow40, coordinateRow41, ![62, -338, 262, -138, 262, -138, -138, 262, -138], coordinateRow42], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex45 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow100, coordinateRow3, coordinateRow4, coordinateRow27, coordinateRow22, coordinateRow34],
       ![coordinateRow9, coordinateRow101, coordinateRow11, coordinateRow102, coordinateRow12, coordinateRow35, coordinateRow103, coordinateRow37, coordinateRow38], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex46 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow100, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow22, coordinateRow17],
       ![coordinateRow9, coordinateRow101, coordinateRow11, coordinateRow102, coordinateRow12, coordinateRow87, coordinateRow104, coordinateRow14, ![(mkRat (-434) 3), (mkRat 2366 3), (mkRat (-1834) 3), 322, (mkRat (-1834) 3), 322, 322, (mkRat (-1834) 3), 322]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex47 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow100, coordinateRow3, coordinateRow6, coordinateRow27, coordinateRow52, coordinateRow28],
       ![coordinateRow9, coordinateRow101, coordinateRow11, coordinateRow102, coordinateRow53, coordinateRow15, coordinateRow86, coordinateRow54, coordinateRow59], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex48 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow100, coordinateRow3, coordinateRow27, coordinateRow22, coordinateRow44, coordinateRow34],
       ![coordinateRow9, coordinateRow101, coordinateRow11, coordinateRow102, coordinateRow45, coordinateRow103, coordinateRow37, coordinateRow49, coordinateRow51], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex49 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow100, coordinateRow3, coordinateRow4, coordinateRow22, coordinateRow34, coordinateRow80],
       ![coordinateRow9, coordinateRow101, coordinateRow11, coordinateRow105, coordinateRow12, coordinateRow35, coordinateRow37, coordinateRow85, coordinateRow106], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex50 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow100, coordinateRow3, coordinateRow4, coordinateRow22, coordinateRow80, coordinateRow17],
       ![coordinateRow9, coordinateRow101, coordinateRow11, coordinateRow105, coordinateRow12, coordinateRow87, coordinateRow14, coordinateRow106, coordinateRow88], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex51 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow100, coordinateRow3, coordinateRow22, coordinateRow44, coordinateRow34, coordinateRow80],
       ![coordinateRow9, coordinateRow101, coordinateRow11, coordinateRow105, coordinateRow45, coordinateRow37, coordinateRow49, coordinateRow82, coordinateRow106], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex52 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow100, coordinateRow3, coordinateRow22, coordinateRow44, coordinateRow80, coordinateRow74],
       ![coordinateRow9, coordinateRow101, coordinateRow11, coordinateRow105, coordinateRow45, coordinateRow37, coordinateRow84, coordinateRow46, coordinateRow76], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex53 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow100, coordinateRow67, coordinateRow22, coordinateRow44, coordinateRow34, coordinateRow80],
       ![coordinateRow9, coordinateRow101, coordinateRow61, coordinateRow105, coordinateRow69, coordinateRow37, coordinateRow65, coordinateRow82, coordinateRow106], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex54 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow100, coordinateRow67, coordinateRow22, coordinateRow44, coordinateRow80, coordinateRow74],
       ![coordinateRow9, coordinateRow101, coordinateRow61, coordinateRow105, coordinateRow69, coordinateRow37, ![-414, -414, 186, -414, 786, 786, -414, 186, -414], coordinateRow46, coordinateRow76], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex55 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow100, coordinateRow67, coordinateRow22, coordinateRow80, coordinateRow97, coordinateRow74],
       ![coordinateRow9, coordinateRow101, coordinateRow61, coordinateRow105, coordinateRow98, coordinateRow37, coordinateRow46, ![368, 368, (mkRat (-496) 3), 368, (mkRat (-2096) 3), (mkRat (-2096) 3), 368, (mkRat (-496) 3), 368], coordinateRow99], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex56 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow100, coordinateRow27, coordinateRow67, coordinateRow22, coordinateRow44, coordinateRow34],
       ![coordinateRow9, coordinateRow101, coordinateRow61, coordinateRow102, coordinateRow103, coordinateRow69, coordinateRow37, coordinateRow65, coordinateRow51], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex57 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow107, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow108, coordinateRow10, coordinateRow11, coordinateRow109, coordinateRow12, coordinateRow13, coordinateRow15, coordinateRow16, ![-161, (mkRat (-1883) 3), (mkRat 917 3), (mkRat (-1883) 3), (mkRat 917 3), (mkRat 917 3), -161, (mkRat 917 3), -161]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex58 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow107, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow7, coordinateRow17],
       ![coordinateRow108, coordinateRow10, coordinateRow11, coordinateRow109, coordinateRow12, coordinateRow13, coordinateRow104, coordinateRow110, coordinateRow111], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex59 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow107, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow28, coordinateRow8],
       ![coordinateRow108, coordinateRow10, coordinateRow11, coordinateRow109, coordinateRow12, coordinateRow29, coordinateRow15, coordinateRow32, coordinateRow112], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex60 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow107, coordinateRow3, coordinateRow6, coordinateRow52, coordinateRow28, coordinateRow8],
       ![coordinateRow108, coordinateRow10, coordinateRow11, coordinateRow109, coordinateRow53, coordinateRow15, coordinateRow54, coordinateRow55, coordinateRow112], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex61 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow107, coordinateRow3, coordinateRow6, coordinateRow52, coordinateRow8, coordinateRow56],
       ![coordinateRow108, coordinateRow10, coordinateRow11, coordinateRow109, coordinateRow53, coordinateRow15, coordinateRow57, ![-161, (mkRat 917 3), (mkRat 917 3), (mkRat 917 3), (mkRat 917 3), (mkRat (-1883) 3), -161, (mkRat 917 3), -161], coordinateRow58], 0, []⟩

end LeanGoldbach.CubeRootNinePolytopePart42
