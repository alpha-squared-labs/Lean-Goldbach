/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeValidity

namespace LeanGoldbach.CubeRootNinePolytopePart56

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 0). -/
noncomputable def coordinateRow0 : Fin 9 → ℚ := ![(mkRat 41 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 117 1000), (mkRat 117 1000), (mkRat 117 1000), (mkRat 19 125), (mkRat 19 125), (mkRat 19 125)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 1). -/
noncomputable def coordinateRow1 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 3 40), (mkRat 3 40), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 31 200), (mkRat 31 200), (mkRat 31 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 2). -/
noncomputable def coordinateRow2 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 71 600), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 3). -/
noncomputable def coordinateRow3 : Fin 9 → ℚ := ![(mkRat 5 136), (mkRat 131 1700), (mkRat 131 1700), (mkRat 393 3400), (mkRat 393 3400), (mkRat 393 3400), (mkRat 131 850), (mkRat 131 850), (mkRat 131 850)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 4). -/
noncomputable def coordinateRow4 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 47 300)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 5). -/
noncomputable def coordinateRow5 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 2 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 6). -/
noncomputable def coordinateRow6 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 43 550), (mkRat 43 550), (mkRat 249 2200), (mkRat 51 440), (mkRat 51 440), (mkRat 169 1100), (mkRat 169 1100), (mkRat 169 1100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 7). -/
noncomputable def coordinateRow7 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 61 400), (mkRat 31 200), (mkRat 31 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 8). -/
noncomputable def coordinateRow8 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 297 2600), (mkRat 303 2600), (mkRat 303 2600), (mkRat 2 13), (mkRat 2 13), (mkRat 2 13)]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow9 : Fin 9 → ℚ := ![(mkRat 655 6), (mkRat 655 6), (mkRat (-115) 2), (mkRat 655 6), (mkRat 655 6), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2)]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow10 : Fin 9 → ℚ := ![131, -69, -69, -69, -69, -69, 131, 131, -69]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow11 : Fin 9 → ℚ := ![0, 0, 0, 0, -300, 300, 0, 0, 0]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow12 : Fin 9 → ℚ := ![(mkRat (-391) 2), (mkRat 2227 6), (mkRat (-391) 2), (mkRat 2227 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6), (mkRat (-391) 2), (mkRat (-391) 2)]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow13 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, -300, 300]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow14 : Fin 9 → ℚ := ![0, -300, 300, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 15 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow15 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, -400, 400, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 16). -/
noncomputable def coordinateRow16 : Fin 9 → ℚ := ![(mkRat 37 1000), (mkRat 39 500), (mkRat 39 500), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 77 500), (mkRat 77 500), (mkRat 77 500)]
/-- Rational coefficient vector 17 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow17 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 18). -/
noncomputable def coordinateRow18 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 43 550), (mkRat 43 550), (mkRat 63 550), (mkRat 63 550), (mkRat 51 440), (mkRat 169 1100), (mkRat 169 1100), (mkRat 169 1100)]
/-- Rational coefficient vector 19 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow19 : Fin 9 → ℚ := ![-300, -300, 0, 0, 0, 300, 0, 0, 0]
/-- Rational coefficient vector 20 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow20 : Fin 9 → ℚ := ![(mkRat (-1345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 21). -/
noncomputable def coordinateRow21 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 37 475), (mkRat 37 475), (mkRat 87 760), (mkRat 87 760), (mkRat 441 3800), (mkRat 29 190), (mkRat 293 1900), (mkRat 293 1900)]
/-- Rational coefficient vector 22 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow22 : Fin 9 → ℚ := ![-253, (mkRat 1441 3), -253, (mkRat 1441 3), -253, -253, (mkRat 1441 3), -253, -253]
/-- Rational coefficient vector 23 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow23 : Fin 9 → ℚ := ![-538, -138, -138, 262, 262, -138, -138, 262, -138]
/-- Rational coefficient vector 24 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow24 : Fin 9 → ℚ := ![(mkRat 5111 6), (mkRat 437 2), (mkRat 437 2), (mkRat (-2489) 6), (mkRat (-2489) 6), (mkRat 437 2), (mkRat (-2489) 6), (mkRat 437 2), (mkRat 437 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 25). -/
noncomputable def coordinateRow25 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 183 1600), (mkRat 183 1600), (mkRat 93 800), (mkRat 49 320), (mkRat 49 320), (mkRat 31 200)]
/-- Rational coefficient vector 26 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow26 : Fin 9 → ℚ := ![(mkRat (-807) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 27 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow27 : Fin 9 → ℚ := ![(mkRat 2152 3), 184, 184, (mkRat (-1048) 3), (mkRat (-1048) 3), 184, 184, (mkRat (-1048) 3), 184]
/-- Rational coefficient vector 28 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow28 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-1900) 3), (mkRat 1900 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 29). -/
noncomputable def coordinateRow29 : Fin 9 → ℚ := ![(mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 297 2600), (mkRat 297 2600), (mkRat 303 2600), (mkRat 2 13), (mkRat 2 13), (mkRat 2 13)]
/-- Rational coefficient vector 30 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow30 : Fin 9 → ℚ := ![-138, -138, -138, 62, 62, -138, 62, 62, 62]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow31 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-1600) 3), (mkRat 1600 3)]
/-- Rational coefficient vector 32 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow32 : Fin 9 → ℚ := ![(mkRat 3497 6), (mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 33). -/
noncomputable def coordinateRow33 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 47 600), (mkRat 47 600), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150)]
/-- Rational coefficient vector 34 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow34 : Fin 9 → ℚ := ![(mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat 655 6), (mkRat 655 6), (mkRat 655 6), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2)]
/-- Rational coefficient vector 35 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow35 : Fin 9 → ℚ := ![600, 600, 0, 0, 0, -600, 0, 0, 0]
/-- Rational coefficient vector 36 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow36 : Fin 9 → ℚ := ![(mkRat (-2959) 3), -253, -253, (mkRat 1441 3), -253, (mkRat 1441 3), (mkRat 1441 3), -253, -253]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 37). -/
noncomputable def coordinateRow37 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 39 500), (mkRat 39 500), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 19 125), (mkRat 77 500), (mkRat 77 500)]
/-- Rational coefficient vector 38 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow38 : Fin 9 → ℚ := ![-207, 393, -207, 393, -207, -207, 393, -207, -207]
/-- Rational coefficient vector 39 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow39 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1900) 3), (mkRat 1900 3), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 40). -/
noncomputable def coordinateRow40 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 61 400), (mkRat 61 400), (mkRat 31 200)]
/-- Rational coefficient vector 41 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow41 : Fin 9 → ℚ := ![538, 138, 138, -262, 138, -262, -262, 138, 138]
/-- Rational coefficient vector 42 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow42 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, -400, 400]
/-- Rational coefficient vector 43 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow43 : Fin 9 → ℚ := ![1, 1, 0, 0, 0, -1, 0, 0, 0]
/-- Rational coefficient vector 44 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow44 : Fin 9 → ℚ := ![269, 69, 69, -131, -131, 69, -131, 69, 69]
/-- Rational coefficient vector 45 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow45 : Fin 9 → ℚ := ![269, 69, 69, -131, 69, -131, -131, 69, 69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 46). -/
noncomputable def coordinateRow46 : Fin 9 → ℚ := ![(mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 49 320), (mkRat 49 320), (mkRat 49 320), (mkRat 49 320)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 47). -/
noncomputable def coordinateRow47 : Fin 9 → ℚ := ![(mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 59 400), (mkRat 31 200), (mkRat 31 200), (mkRat 31 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 48). -/
noncomputable def coordinateRow48 : Fin 9 → ℚ := ![(mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 121 800), (mkRat 121 800), (mkRat 31 200), (mkRat 31 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 49). -/
noncomputable def coordinateRow49 : Fin 9 → ℚ := ![(mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 61 400), (mkRat 61 400), (mkRat 61 400), (mkRat 31 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 50). -/
noncomputable def coordinateRow50 : Fin 9 → ℚ := ![(mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 2 25), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 51). -/
noncomputable def coordinateRow51 : Fin 9 → ℚ := ![(mkRat 7 100), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 200), (mkRat 31 200), (mkRat 31 200), (mkRat 31 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 52). -/
noncomputable def coordinateRow52 : Fin 9 → ℚ := ![(mkRat 83 1100), (mkRat 83 1100), (mkRat 43 550), (mkRat 43 550), (mkRat 43 550), (mkRat 169 1100), (mkRat 169 1100), (mkRat 169 1100), (mkRat 169 1100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 53). -/
noncomputable def coordinateRow53 : Fin 9 → ℚ := ![(mkRat 3 40), (mkRat 3 40), (mkRat 3 40), (mkRat 31 400), (mkRat 31 400), (mkRat 31 200), (mkRat 31 200), (mkRat 31 200), (mkRat 31 200)]
/-- Rational coefficient vector 54 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow54 : Fin 9 → ℚ := ![(mkRat 496 3), (mkRat 496 3), (mkRat 496 3), -368, -368, (mkRat 496 3), (mkRat 496 3), (mkRat 496 3), -368]
/-- Rational coefficient vector 55 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow55 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-400) 3), (mkRat 400 3), 0, 0]
/-- Rational coefficient vector 56 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow56 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3), 0]
/-- Rational coefficient vector 57 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow57 : Fin 9 → ℚ := ![0, 0, 0, -300, 300, 0, 0, 0, 0]
/-- Rational coefficient vector 58 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow58 : Fin 9 → ℚ := ![(mkRat (-400) 3), (mkRat 400 3), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 59). -/
noncomputable def coordinateRow59 : Fin 9 → ℚ := ![(mkRat 59 800), (mkRat 59 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 200), (mkRat 31 200), (mkRat 31 200), (mkRat 31 200)]
/-- Rational coefficient vector 60 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow60 : Fin 9 → ℚ := ![0, 0, -400, 400, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 61). -/
noncomputable def coordinateRow61 : Fin 9 → ℚ := ![(mkRat 3 40), (mkRat 3 40), (mkRat 3 40), (mkRat 3 40), (mkRat 2 25), (mkRat 31 200), (mkRat 31 200), (mkRat 31 200), (mkRat 31 200)]
/-- Rational coefficient vector 62 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow62 : Fin 9 → ℚ := ![0, (mkRat (-800) 3), (mkRat 800 3), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 63). -/
noncomputable def coordinateRow63 : Fin 9 → ℚ := ![(mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150), (mkRat 47 300)]
/-- Rational coefficient vector 64 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow64 : Fin 9 → ℚ := ![0, 0, 0, -200, 200, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 65). -/
noncomputable def coordinateRow65 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 200), (mkRat 31 200), (mkRat 31 200), (mkRat 19 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 66). -/
noncomputable def coordinateRow66 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150), (mkRat 39 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 67). -/
noncomputable def coordinateRow67 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 13 175), (mkRat 11 140), (mkRat 11 140), (mkRat 11 140), (mkRat 107 700), (mkRat 107 700), (mkRat 107 700), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 68). -/
noncomputable def coordinateRow68 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 107 1400), (mkRat 107 1400), (mkRat 11 140), (mkRat 11 140), (mkRat 107 700), (mkRat 107 700), (mkRat 107 700), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 69). -/
noncomputable def coordinateRow69 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 2 25), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150), (mkRat 23 120)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 70). -/
noncomputable def coordinateRow70 : Fin 9 → ℚ := ![(mkRat 41 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 125), (mkRat 19 125), (mkRat 79 500), (mkRat 193 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 71). -/
noncomputable def coordinateRow71 : Fin 9 → ℚ := ![(mkRat 41 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 77 500), (mkRat 77 500), (mkRat 77 500), (mkRat 193 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 72). -/
noncomputable def coordinateRow72 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 39 500), (mkRat 77 500), (mkRat 77 500), (mkRat 77 500), (mkRat 193 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 73). -/
noncomputable def coordinateRow73 : Fin 9 → ℚ := ![(mkRat 41 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 125), (mkRat 31 200), (mkRat 31 200), (mkRat 193 1000)]
/-- Rational coefficient vector 74 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow74 : Fin 9 → ℚ := ![-92, (mkRat 124 3), (mkRat 124 3), (mkRat 124 3), -92, (mkRat 124 3), (mkRat 124 3), (mkRat 124 3), -92]
/-- Rational coefficient vector 75 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow75 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 76 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow76 : Fin 9 → ℚ := ![0, (mkRat (-700) 3), (mkRat 700 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 77 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow77 : Fin 9 → ℚ := ![0, 0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 78 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow78 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-500) 3), (mkRat 500 3), 0]
/-- Rational coefficient vector 79 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow79 : Fin 9 → ℚ := ![(mkRat 655 2), (mkRat 655 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2)]
/-- Rational coefficient vector 80 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow80 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 81). -/
noncomputable def coordinateRow81 : Fin 9 → ℚ := ![(mkRat 1 24), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150), (mkRat 23 120)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 82). -/
noncomputable def coordinateRow82 : Fin 9 → ℚ := ![(mkRat 103 2600), (mkRat 197 2600), (mkRat 197 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 2 13), (mkRat 2 13), (mkRat 2 13), (mkRat 503 2600)]
/-- Rational coefficient vector 83 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow83 : Fin 9 → ℚ := ![0, 0, 0, -500, 500, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 84). -/
noncomputable def coordinateRow84 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 61 400), (mkRat 61 400), (mkRat 61 400), (mkRat 77 400)]
/-- Rational coefficient vector 85 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow85 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 86 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow86 : Fin 9 → ℚ := ![(mkRat 655 3), -115, -115, -115, -115, (mkRat 655 3), (mkRat 655 3), -115, -115]
/-- Rational coefficient vector 87 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow87 : Fin 9 → ℚ := ![131, -69, -69, -69, -69, 331, -69, -69, -69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 88). -/
noncomputable def coordinateRow88 : Fin 9 → ℚ := ![(mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 9 80), (mkRat 31 200), (mkRat 31 200), (mkRat 19 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 89). -/
noncomputable def coordinateRow89 : Fin 9 → ℚ := ![(mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 39 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 90). -/
noncomputable def coordinateRow90 : Fin 9 → ℚ := ![(mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 117 1000), (mkRat 19 125), (mkRat 79 500), (mkRat 193 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 91). -/
noncomputable def coordinateRow91 : Fin 9 → ℚ := ![(mkRat 97 1300), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 303 2600), (mkRat 2 13), (mkRat 2 13), (mkRat 503 2600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 92). -/
noncomputable def coordinateRow92 : Fin 9 → ℚ := ![(mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 117 1000), (mkRat 31 200), (mkRat 31 200), (mkRat 193 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 93). -/
noncomputable def coordinateRow93 : Fin 9 → ℚ := ![(mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 41 500), (mkRat 117 1000), (mkRat 19 125), (mkRat 19 125), (mkRat 193 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 94). -/
noncomputable def coordinateRow94 : Fin 9 → ℚ := ![(mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 79 1000), (mkRat 79 1000), (mkRat 117 1000), (mkRat 19 125), (mkRat 19 125), (mkRat 193 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 95). -/
noncomputable def coordinateRow95 : Fin 9 → ℚ := ![(mkRat 19 250), (mkRat 19 250), (mkRat 39 500), (mkRat 39 500), (mkRat 39 500), (mkRat 117 1000), (mkRat 19 125), (mkRat 19 125), (mkRat 193 1000)]
/-- Rational coefficient vector 96 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow96 : Fin 9 → ℚ := ![(mkRat 124 3), (mkRat 124 3), (mkRat 124 3), (mkRat 124 3), (mkRat 124 3), -92, (mkRat 124 3), (mkRat 124 3), -92]
/-- Rational coefficient vector 97 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow97 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 98 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow98 : Fin 9 → ℚ := ![(mkRat (-1300) 3), (mkRat 1300 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 99 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow99 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-500) 3), (mkRat 500 3), 0, 0, 0, 0]
/-- Rational coefficient vector 100 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow100 : Fin 9 → ℚ := ![0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 101). -/
noncomputable def coordinateRow101 : Fin 9 → ℚ := ![(mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 71 600), (mkRat 23 150), (mkRat 23 150), (mkRat 23 120)]
/-- Rational coefficient vector 102 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow102 : Fin 9 → ℚ := ![0, -500, 500, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 103). -/
noncomputable def coordinateRow103 : Fin 9 → ℚ := ![(mkRat 3 40), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 47 400), (mkRat 61 400), (mkRat 61 400), (mkRat 77 400)]
/-- Rational coefficient vector 104 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow104 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 105). -/
noncomputable def coordinateRow105 : Fin 9 → ℚ := ![(mkRat 69 1000), (mkRat 69 1000), (mkRat 69 1000), (mkRat 69 1000), (mkRat 69 1000), (mkRat 69 500), (mkRat 69 500), (mkRat 69 500), (mkRat 241 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 106). -/
noncomputable def coordinateRow106 : Fin 9 → ℚ := ![(mkRat 69 1000), (mkRat 69 1000), (mkRat 69 1000), (mkRat 69 1000), (mkRat 69 1000), (mkRat 69 500), (mkRat 69 500), (mkRat 43 250), (mkRat 207 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 107). -/
noncomputable def coordinateRow107 : Fin 9 → ℚ := ![(mkRat 69 1000), (mkRat 69 1000), (mkRat 69 1000), (mkRat 69 1000), (mkRat 69 1000), (mkRat 56 375), (mkRat 56 375), (mkRat 56 375), (mkRat 207 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 108). -/
noncomputable def coordinateRow108 : Fin 9 → ℚ := ![(mkRat 29 440), (mkRat 29 440), (mkRat 29 440), (mkRat 29 440), (mkRat 179 2200), (mkRat 81 550), (mkRat 81 550), (mkRat 81 550), (mkRat 469 2200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 109). -/
noncomputable def coordinateRow109 : Fin 9 → ℚ := ![(mkRat 19 300), (mkRat 19 300), (mkRat 131 1800), (mkRat 131 1800), (mkRat 131 1800), (mkRat 131 900), (mkRat 131 900), (mkRat 131 900), (mkRat 131 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 110). -/
noncomputable def coordinateRow110 : Fin 9 → ℚ := ![(mkRat 29 440), (mkRat 29 440), (mkRat 29 440), (mkRat 81 1100), (mkRat 81 1100), (mkRat 81 550), (mkRat 81 550), (mkRat 81 550), (mkRat 469 2200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 111). -/
noncomputable def coordinateRow111 : Fin 9 → ℚ := ![(mkRat 97 1800), (mkRat 131 1800), (mkRat 131 1800), (mkRat 131 1800), (mkRat 131 1800), (mkRat 131 900), (mkRat 131 900), (mkRat 131 900), (mkRat 131 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 112). -/
noncomputable def coordinateRow112 : Fin 9 → ℚ := ![(mkRat 69 1000), (mkRat 69 1000), (mkRat 69 1000), (mkRat 69 1000), (mkRat 69 1000), (mkRat 69 500), (mkRat 31 200), (mkRat 31 200), (mkRat 207 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 113). -/
noncomputable def coordinateRow113 : Fin 9 → ℚ := ![(mkRat 159 2600), (mkRat 193 2600), (mkRat 193 2600), (mkRat 193 2600), (mkRat 193 2600), (mkRat 44 325), (mkRat 193 1300), (mkRat 193 1300), (mkRat 109 520)]
/-- Rational coefficient vector 114 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow114 : Fin 9 → ℚ := ![(mkRat 655 34), (mkRat 655 34), (mkRat (-345) 34), (mkRat (-345) 34), (mkRat (-345) 34), (mkRat (-345) 34), (mkRat (-345) 34), (mkRat (-345) 34), (mkRat 655 34)]
/-- Rational coefficient vector 115 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow115 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-500) 17), (mkRat 500 17), 0]
/-- Rational coefficient vector 116 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow116 : Fin 9 → ℚ := ![(mkRat 1965 34), (mkRat 1965 34), (mkRat 1965 34), (mkRat (-1035) 34), (mkRat (-1035) 34), (mkRat 1965 34), (mkRat (-1035) 34), (mkRat (-1035) 34), (mkRat (-1035) 34)]
/-- Rational coefficient vector 117 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow117 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1100) 17), (mkRat 1100 17), 0, 0, 0, 0]
/-- Rational coefficient vector 118 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow118 : Fin 9 → ℚ := ![0, (mkRat (-1800) 17), (mkRat 1800 17), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 119). -/
noncomputable def coordinateRow119 : Fin 9 → ℚ := ![(mkRat 69 1000), (mkRat 69 1000), (mkRat 69 1000), (mkRat 43 500), (mkRat 43 500), (mkRat 69 500), (mkRat 69 500), (mkRat 69 500), (mkRat 207 1000)]
/-- Rational coefficient vector 120 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow120 : Fin 9 → ℚ := ![(mkRat (-1300) 17), (mkRat 1300 17), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 121). -/
noncomputable def coordinateRow121 : Fin 9 → ℚ := ![(mkRat 19 300), (mkRat 19 300), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 169 1200), (mkRat 169 1200), (mkRat 169 1200), (mkRat 131 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 122). -/
noncomputable def coordinateRow122 : Fin 9 → ℚ := ![(mkRat 107 1600), (mkRat 107 1600), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 107 800), (mkRat 231 1600), (mkRat 231 1600), (mkRat 169 800)]
/-- Rational coefficient vector 123 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow123 : Fin 9 → ℚ := ![(mkRat (-1179) 17), (mkRat (-2979) 17), (mkRat (-2979) 17), (mkRat 2421 17), (mkRat (-1179) 17), (mkRat (-1179) 17), (mkRat 2421 17), (mkRat 621 17), (mkRat 621 17)]
/-- Rational coefficient vector 124 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow124 : Fin 9 → ℚ := ![(mkRat (-900) 17), (mkRat 900 17), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 125 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow125 : Fin 9 → ℚ := ![0, 0, (mkRat (-1000) 17), (mkRat 1000 17), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 126 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow126 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1600) 17), (mkRat 1600 17), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 127). -/
noncomputable def coordinateRow127 : Fin 9 → ℚ := ![(mkRat 69 1000), (mkRat 69 1000), (mkRat 69 1000), (mkRat 69 1000), (mkRat 103 1000), (mkRat 69 500), (mkRat 69 500), (mkRat 69 500), (mkRat 207 1000)]
/-- Rational coefficient vector 128 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow128 : Fin 9 → ℚ := ![(mkRat (-1441) 34), (mkRat (-3641) 34), (mkRat (-3641) 34), (mkRat 759 34), (mkRat 759 34), (mkRat (-1441) 34), (mkRat 2959 34), (mkRat 759 34), (mkRat 759 34)]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow129 : Fin 9 → ℚ := ![(mkRat 655 34), (mkRat 1655 34), (mkRat 1655 34), (mkRat (-1345) 34), (mkRat 655 34), (mkRat 655 34), (mkRat (-1345) 34), (mkRat (-345) 34), (mkRat (-345) 34)]
/-- Rational coefficient vector 130 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow130 : Fin 9 → ℚ := ![0, (mkRat 1300 17), (mkRat (-1300) 17), 0, 0, (mkRat (-1300) 17), (mkRat 1300 17), 0, 0]
/-- Rational coefficient vector 131 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow131 : Fin 9 → ℚ := ![0, (mkRat (-1600) 17), (mkRat 1600 17), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 132). -/
noncomputable def coordinateRow132 : Fin 9 → ℚ := ![(mkRat 19 300), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 169 1200), (mkRat 169 1200), (mkRat 169 1200), (mkRat 49 240)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 133). -/
noncomputable def coordinateRow133 : Fin 9 → ℚ := ![(mkRat 69 1000), (mkRat 69 1000), (mkRat 241 3000), (mkRat 241 3000), (mkRat 241 3000), (mkRat 69 500), (mkRat 69 500), (mkRat 69 500), (mkRat 207 1000)]
/-- Rational coefficient vector 134 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow134 : Fin 9 → ℚ := ![(mkRat 1965 68), (mkRat (-1035) 68), (mkRat (-1035) 68), (mkRat (-1035) 68), (mkRat (-1035) 68), (mkRat 1965 68), (mkRat 1965 68), (mkRat (-1035) 68), (mkRat (-1035) 68)]
/-- Rational coefficient vector 135 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow135 : Fin 9 → ℚ := ![(mkRat (-4779) 68), (mkRat (-2979) 68), (mkRat 621 68), (mkRat 621 68), (mkRat 621 68), (mkRat 2421 68), (mkRat (-1179) 68), (mkRat 621 68), (mkRat 621 68)]
/-- Rational coefficient vector 136 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow136 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-500) 17), (mkRat 500 17), 0, 0, 0, 0]
/-- Rational coefficient vector 137 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow137 : Fin 9 → ℚ := ![(mkRat (-1500) 17), (mkRat (-1500) 17), 0, 0, 0, (mkRat 1500 17), 0, 0, 0]
/-- Rational coefficient vector 138 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow138 : Fin 9 → ℚ := ![(mkRat 2655 17), (mkRat 1655 17), (mkRat (-345) 17), (mkRat (-345) 17), (mkRat (-345) 17), (mkRat (-1345) 17), (mkRat 655 17), (mkRat (-345) 17), (mkRat (-345) 17)]
/-- Rational coefficient vector 139 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow139 : Fin 9 → ℚ := ![(mkRat (-1200) 17), (mkRat 1200 17), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 140). -/
noncomputable def coordinateRow140 : Fin 9 → ℚ := ![(mkRat 131 1800), (mkRat 131 1800), (mkRat 131 1800), (mkRat 131 1800), (mkRat 131 1800), (mkRat 131 900), (mkRat 131 900), (mkRat 131 900), (mkRat 359 1800)]
/-- Rational coefficient vector 141 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow141 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1000) 17), (mkRat 1000 17), 0, 0]
/-- Rational coefficient vector 142 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow142 : Fin 9 → ℚ := ![0, (mkRat (-1500) 17), (mkRat 1500 17), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 143). -/
noncomputable def coordinateRow143 : Fin 9 → ℚ := ![(mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 107 800), (mkRat 107 800), (mkRat 107 800), (mkRat 169 800)]
/-- Rational coefficient vector 144 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow144 : Fin 9 → ℚ := ![(mkRat (-345) 34), (mkRat (-345) 34), (mkRat (-345) 34), (mkRat (-345) 34), (mkRat (-345) 34), (mkRat 655 34), (mkRat (-345) 34), (mkRat (-345) 34), (mkRat 655 34)]
/-- Rational coefficient vector 145 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow145 : Fin 9 → ℚ := ![(mkRat 655 17), (mkRat (-345) 17), (mkRat (-345) 17), (mkRat (-345) 17), (mkRat (-345) 17), (mkRat 655 17), (mkRat 655 17), (mkRat (-345) 17), (mkRat (-345) 17)]
/-- Rational coefficient vector 146 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow146 : Fin 9 → ℚ := ![(mkRat 800 17), (mkRat 800 17), 0, 0, 0, (mkRat (-800) 17), 0, 0, 0]
/-- Rational coefficient vector 147 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow147 : Fin 9 → ℚ := ![331, 331, 131, -269, 131, -69, -69, -69, -69]
/-- Rational coefficient vector 148 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow148 : Fin 9 → ℚ := ![0, 1, -1, 0, 0, -1, 1, 0, 0]
/-- Rational coefficient vector 149 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow149 : Fin 9 → ℚ := ![-131, -731, 69, 69, 69, 269, -131, 69, 69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 150). -/
noncomputable def coordinateRow150 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 11 80), (mkRat 11 80), (mkRat 69 400), (mkRat 69 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 151). -/
noncomputable def coordinateRow151 : Fin 9 → ℚ := ![(mkRat 41 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 69 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 152). -/
noncomputable def coordinateRow152 : Fin 9 → ℚ := ![(mkRat 41 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 97 800), (mkRat 11 80), (mkRat 69 400), (mkRat 69 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 153). -/
noncomputable def coordinateRow153 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 289 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 154). -/
noncomputable def coordinateRow154 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 151 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 69 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 155). -/
noncomputable def coordinateRow155 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 289 3200), (mkRat 289 3200), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 69 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 156). -/
noncomputable def coordinateRow156 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 1000), (mkRat 179 2000), (mkRat 179 2000), (mkRat 179 2000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 69 400), (mkRat 69 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 157). -/
noncomputable def coordinateRow157 : Fin 9 → ℚ := ![(mkRat 9 220), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 193 1100), (mkRat 193 1100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 158). -/
noncomputable def coordinateRow158 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 113 640), (mkRat 113 640)]
/-- Rational coefficient vector 159 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow159 : Fin 9 → ℚ := ![(mkRat (-276) 13), (mkRat 524 13), (mkRat (-276) 13), (mkRat (-276) 13), (mkRat (-276) 13), (mkRat 524 13), (mkRat 524 13), (mkRat (-276) 13), (mkRat (-276) 13)]
/-- Rational coefficient vector 160 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow160 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 161 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow161 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-800) 13), (mkRat 800 13), 0, 0]
/-- Rational coefficient vector 162 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow162 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13)]
/-- Rational coefficient vector 163 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow163 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0, 0]
/-- Rational coefficient vector 164 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow164 : Fin 9 → ℚ := ![0, 0, (mkRat (-3200) 13), (mkRat 3200 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 165 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow165 : Fin 9 → ℚ := ![0, (mkRat (-2000) 13), (mkRat 2000 13), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 166). -/
noncomputable def coordinateRow166 : Fin 9 → ℚ := ![(mkRat 131 3000), (mkRat 83 1000), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 750), (mkRat 131 750)]
/-- Rational coefficient vector 167 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow167 : Fin 9 → ℚ := ![(mkRat (-1104) 13), (mkRat 2096 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 168). -/
noncomputable def coordinateRow168 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 17 200), (mkRat 17 200), (mkRat 7 80), (mkRat 7 80), (mkRat 13 100), (mkRat 13 100), (mkRat 7 40), (mkRat 7 40)]
/-- Rational coefficient vector 169 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow169 : Fin 9 → ℚ := ![0, (mkRat (-3000) 13), (mkRat 3000 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 170 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow170 : Fin 9 → ℚ := ![69, -131, -531, 69, 69, 69, 69, 69, 69]
/-- Rational coefficient vector 171 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow171 : Fin 9 → ℚ := ![69, -131, -131, -331, 69, 69, 69, 69, 69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 172). -/
noncomputable def coordinateRow172 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 359 2800), (mkRat 359 2800), (mkRat 69 400), (mkRat 69 400)]
/-- Rational coefficient vector 173 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow173 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 174). -/
noncomputable def coordinateRow174 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 9 80), (mkRat 31 200), (mkRat 31 200), (mkRat 31 200), (mkRat 31 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 175). -/
noncomputable def coordinateRow175 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 71 600), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 176). -/
noncomputable def coordinateRow176 : Fin 9 → ℚ := ![(mkRat 1 24), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 177). -/
noncomputable def coordinateRow177 : Fin 9 → ℚ := ![(mkRat 103 2600), (mkRat 97 1300), (mkRat 1 13), (mkRat 1 13), (mkRat 303 2600), (mkRat 2 13), (mkRat 2 13), (mkRat 2 13), (mkRat 2 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 178). -/
noncomputable def coordinateRow178 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 107 1400), (mkRat 107 1400), (mkRat 107 1400), (mkRat 81 700), (mkRat 107 700), (mkRat 107 700), (mkRat 31 200), (mkRat 31 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 179). -/
noncomputable def coordinateRow179 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 107 1400), (mkRat 107 1400), (mkRat 11 140), (mkRat 81 700), (mkRat 107 700), (mkRat 107 700), (mkRat 107 700), (mkRat 31 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 180). -/
noncomputable def coordinateRow180 : Fin 9 → ℚ := ![(mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 303 2600), (mkRat 197 1300), (mkRat 2 13), (mkRat 2 13), (mkRat 2 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 181). -/
noncomputable def coordinateRow181 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 53 700), (mkRat 27 350), (mkRat 27 350), (mkRat 163 1400), (mkRat 107 700), (mkRat 107 700), (mkRat 27 175), (mkRat 27 175)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 182). -/
noncomputable def coordinateRow182 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 121 1600), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 49 320), (mkRat 49 320), (mkRat 49 320), (mkRat 31 200)]
/-- Rational coefficient vector 183 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow183 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 184 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow184 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 185 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow185 : Fin 9 → ℚ := ![0, (mkRat (-1300) 3), (mkRat (-1300) 3), 0, 0, 0, (mkRat 1300 3), 0, 0]
/-- Rational coefficient vector 186 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow186 : Fin 9 → ℚ := ![0, 0, (mkRat (-1400) 3), (mkRat (-1400) 3), 0, 0, 0, 0, (mkRat 1400 3)]
/-- Rational coefficient vector 187 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow187 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1300) 3), (mkRat 1300 3), 0, 0]
/-- Rational coefficient vector 188 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow188 : Fin 9 → ℚ := ![0, 0, 700, 700, 0, 0, -700, 700, -700]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 189). -/
noncomputable def coordinateRow189 : Fin 9 → ℚ := ![(mkRat 151 3800), (mkRat 29 380), (mkRat 29 380), (mkRat 37 475), (mkRat 441 3800), (mkRat 29 190), (mkRat 29 190), (mkRat 293 1900), (mkRat 293 1900)]
/-- Rational coefficient vector 190 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow190 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-1400) 3), (mkRat 1400 3)]
/-- Rational coefficient vector 191 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow191 : Fin 9 → ℚ := ![0, 0, 1400, 0, 0, 0, -700, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 192). -/
noncomputable def coordinateRow192 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150), (mkRat 47 300)]
/-- Rational coefficient vector 193 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow193 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-1400) 3), (mkRat 1400 3), 0]
/-- Rational coefficient vector 194 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow194 : Fin 9 → ℚ := ![0, 0, -300, -300, 0, 0, 300, -300, 300]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 195). -/
noncomputable def coordinateRow195 : Fin 9 → ℚ := ![(mkRat 89 2200), (mkRat 83 1100), (mkRat 83 1100), (mkRat 43 550), (mkRat 51 440), (mkRat 169 1100), (mkRat 169 1100), (mkRat 169 1100), (mkRat 169 1100)]
/-- Rational coefficient vector 196 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow196 : Fin 9 → ℚ := ![0, (mkRat (-1300) 3), (mkRat 1300 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 197 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow197 : Fin 9 → ℚ := ![0, 0, (mkRat (-2200) 3), 0, 0, 0, (mkRat 1100 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 198). -/
noncomputable def coordinateRow198 : Fin 9 → ℚ := ![(mkRat 151 3800), (mkRat 29 380), (mkRat 29 380), (mkRat 29 380), (mkRat 441 3800), (mkRat 29 190), (mkRat 293 1900), (mkRat 293 1900), (mkRat 293 1900)]
/-- Rational coefficient vector 199 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow199 : Fin 9 → ℚ := ![0, 0, (mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 200). -/
noncomputable def coordinateRow200 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 61 400), (mkRat 61 400), (mkRat 61 400), (mkRat 31 200)]
/-- Rational coefficient vector 201 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow201 : Fin 9 → ℚ := ![0, 400, 400, 0, 0, 0, -400, 0, 0]
/-- Rational coefficient vector 202 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow202 : Fin 9 → ℚ := ![0, -700, 700, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 203). -/
noncomputable def coordinateRow203 : Fin 9 → ℚ := ![(mkRat 137 3400), (mkRat 131 1700), (mkRat 131 1700), (mkRat 131 1700), (mkRat 393 3400), (mkRat 259 1700), (mkRat 259 1700), (mkRat 131 850), (mkRat 131 850)]
/-- Rational coefficient vector 204 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow204 : Fin 9 → ℚ := ![0, 0, (mkRat (-1900) 3), (mkRat 1900 3), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 205). -/
noncomputable def coordinateRow205 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 140), (mkRat 11 140), (mkRat 11 140), (mkRat 159 1400), (mkRat 107 700), (mkRat 107 700), (mkRat 107 700), (mkRat 107 700)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 206). -/
noncomputable def coordinateRow206 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 2 25), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150)]
/-- Rational coefficient vector 207 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow207 : Fin 9 → ℚ := ![-92, (mkRat 124 3), -92, -92, -92, (mkRat 124 3), (mkRat 124 3), (mkRat 124 3), (mkRat 124 3)]
/-- Rational coefficient vector 208 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow208 : Fin 9 → ℚ := ![0, (mkRat 700 3), (mkRat 700 3), 0, 0, 0, (mkRat (-700) 3), 0, 0]
/-- Rational coefficient vector 209 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow209 : Fin 9 → ℚ := ![0, -300, 0, 300, 0, 0, 300, 0, -300]
/-- Rational coefficient vector 210 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow210 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, -700, 700, 0]
/-- Rational coefficient vector 211 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow211 : Fin 9 → ℚ := ![0, (mkRat (-1600) 3), (mkRat 1600 3), 0, 0, 0, (mkRat 1600 3), (mkRat (-1600) 3), 0]
/-- Rational coefficient vector 212 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow212 : Fin 9 → ℚ := ![0, (mkRat 1900 3), (mkRat (-1900) 3), 0, 0, 0, (mkRat (-1900) 3), (mkRat 1900 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 213). -/
noncomputable def coordinateRow213 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 1100), (mkRat 43 550), (mkRat 43 550), (mkRat 51 440), (mkRat 169 1100), (mkRat 169 1100), (mkRat 169 1100), (mkRat 169 1100)]
/-- Rational coefficient vector 214 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow214 : Fin 9 → ℚ := ![0, 0, -300, 300, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 215 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow215 : Fin 9 → ℚ := ![0, 0, (mkRat 700 3), (mkRat 700 3), 0, 0, 0, 0, (mkRat (-700) 3)]
/-- Rational coefficient vector 216 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow216 : Fin 9 → ℚ := ![0, 400, 0, -400, 0, 0, -400, 0, 400]
/-- Rational coefficient vector 217 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow217 : Fin 9 → ℚ := ![0, 0, 300, 300, 0, 0, 0, 0, -300]
/-- Rational coefficient vector 218 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow218 : Fin 9 → ℚ := ![0, 0, 1, 1, 0, 0, 0, 0, -1]
/-- Rational coefficient vector 219 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow219 : Fin 9 → ℚ := ![0, 0, -1, -1, 0, 0, 1, -1, 1]
/-- Rational coefficient vector 220 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow220 : Fin 9 → ℚ := ![0, 1, -1, 0, 0, 0, -1, 1, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 221). -/
noncomputable def coordinateRow221 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 11 120), (mkRat 11 120), (mkRat 11 120), (mkRat 11 120), (mkRat 19 150), (mkRat 19 150), (mkRat 19 150), (mkRat 131 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 222). -/
noncomputable def coordinateRow222 : Fin 9 → ℚ := ![(mkRat 97 2400), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 317 2400), (mkRat 317 2400), (mkRat 317 2400), (mkRat 131 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 223). -/
noncomputable def coordinateRow223 : Fin 9 → ℚ := ![(mkRat 6 125), (mkRat 83 1000), (mkRat 83 1000), (mkRat 83 1000), (mkRat 12 125), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 107 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 224). -/
noncomputable def coordinateRow224 : Fin 9 → ℚ := ![(mkRat 6 125), (mkRat 83 1000), (mkRat 83 1000), (mkRat 179 2000), (mkRat 179 2000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 107 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 225). -/
noncomputable def coordinateRow225 : Fin 9 → ℚ := ![(mkRat 41 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 320)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 226). -/
noncomputable def coordinateRow226 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 317 2400), (mkRat 317 2400), (mkRat 317 2400), (mkRat 511 2400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 227). -/
noncomputable def coordinateRow227 : Fin 9 → ℚ := ![(mkRat 6 125), (mkRat 83 1000), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 107 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 228). -/
noncomputable def coordinateRow228 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 11 80), (mkRat 69 320)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 229). -/
noncomputable def coordinateRow229 : Fin 9 → ℚ := ![(mkRat 43 950), (mkRat 159 1900), (mkRat 331 3800), (mkRat 331 3800), (mkRat 331 3800), (mkRat 49 380), (mkRat 503 3800), (mkRat 503 3800), (mkRat 821 3800)]
/-- Rational coefficient vector 230 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow230 : Fin 9 → ℚ := ![(mkRat (-207) 13), (mkRat 393 13), (mkRat 393 13), (mkRat 393 13), (mkRat 393 13), (mkRat (-207) 13), (mkRat (-207) 13), (mkRat (-207) 13), (mkRat (-207) 13)]
/-- Rational coefficient vector 231 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow231 : Fin 9 → ℚ := ![(mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13)]
/-- Rational coefficient vector 232 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow232 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1000) 13), (mkRat 1000 13), 0, 0, 0, 0]
/-- Rational coefficient vector 233 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow233 : Fin 9 → ℚ := ![0, 0, (mkRat (-2000) 13), (mkRat 2000 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 234 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow234 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13)]
/-- Rational coefficient vector 235 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow235 : Fin 9 → ℚ := ![0, (mkRat (-3000) 13), (mkRat 3000 13), 0, 0, (mkRat 3000 13), (mkRat (-3000) 13), 0, 0]
/-- Rational coefficient vector 236 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow236 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0]
/-- Rational coefficient vector 237 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow237 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-3800) 13), (mkRat 3800 13), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 238). -/
noncomputable def coordinateRow238 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 427 3200), (mkRat 427 3200), (mkRat 69 320)]
/-- Rational coefficient vector 239 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow239 : Fin 9 → ℚ := ![0, (mkRat (-3800) 13), (mkRat 3800 13), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 240). -/
noncomputable def coordinateRow240 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 19 150), (mkRat 317 2400), (mkRat 317 2400), (mkRat 131 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 241). -/
noncomputable def coordinateRow241 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 179 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 56 (vector 242). -/
noncomputable def coordinateRow242 : Fin 9 → ℚ := ![(mkRat 131 3000), (mkRat 83 1000), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 600)]
/-- Rational coefficient vector 243 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow243 : Fin 9 → ℚ := ![(mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13)]
/-- Rational coefficient vector 244 for linear forms on the atom exponents in the 9-atom cover, part 56. -/
noncomputable def coordinateRow244 : Fin 9 → ℚ := ![0, 0, -1, 0, 0, -1, 0, 0, 1]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex0 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, ![(mkRat 1441 6), (mkRat 3641 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2)], coordinateRow15, ![(mkRat (-1703) 6), (mkRat (-4303) 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 3497 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex1 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow7, ![(mkRat 83 2200), (mkRat 83 1100), (mkRat 43 550), (mkRat 51 440), (mkRat 51 440), (mkRat 51 440), (mkRat 169 1100), (mkRat 169 1100), (mkRat 169 1100)], coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)], coordinateRow15, ![(mkRat (-1441) 6), (mkRat (-3641) 6), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2), (mkRat (-1441) 6), (mkRat 253 2), (mkRat 253 2)], ![0, 0, 0, (mkRat (-1300) 3), (mkRat 1300 3), 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex2 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow16, coordinateRow7],
       ![coordinateRow9, coordinateRow10, coordinateRow11, ![(mkRat (-1700) 3), (mkRat (-1700) 3), 0, 0, (mkRat 1700 3), 0, 0, 0, 0], coordinateRow13, coordinateRow14, coordinateRow17, ![(mkRat 655 2), (mkRat 1655 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-1345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2)], coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex3 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow18, coordinateRow16, coordinateRow7],
       ![coordinateRow9, coordinateRow10, coordinateRow19, coordinateRow13, coordinateRow14, coordinateRow17, ![(mkRat 2200 3), (mkRat 2200 3), 0, 0, (mkRat (-2200) 3), 0, 0, 0, 0], coordinateRow20, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex4 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow18, coordinateRow7, coordinateRow21],
       ![coordinateRow9, coordinateRow10, coordinateRow19, coordinateRow13, coordinateRow14, coordinateRow17, coordinateRow22, coordinateRow23, coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex5 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow18, coordinateRow25, coordinateRow21],
       ![coordinateRow9, coordinateRow10, coordinateRow19, coordinateRow26, coordinateRow14, coordinateRow17, coordinateRow22, coordinateRow27, coordinateRow28], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex6 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow5, coordinateRow6, coordinateRow18, coordinateRow25, coordinateRow21, coordinateRow29],
       ![coordinateRow9, coordinateRow30, coordinateRow19, coordinateRow14, coordinateRow17, coordinateRow22, coordinateRow31, coordinateRow28, coordinateRow32], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex7 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow33, coordinateRow5, coordinateRow6, coordinateRow18, coordinateRow16, coordinateRow7],
       ![coordinateRow34, coordinateRow10, coordinateRow13, coordinateRow35, coordinateRow14, coordinateRow17, ![0, 0, 0, 0, (mkRat (-2200) 3), (mkRat 2200 3), 0, 0, 0], coordinateRow20, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex8 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow33, coordinateRow5, coordinateRow6, coordinateRow18, coordinateRow7, coordinateRow21],
       ![coordinateRow34, coordinateRow10, coordinateRow13, coordinateRow35, coordinateRow14, coordinateRow17, coordinateRow36, coordinateRow23, coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex9 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow33, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow37, coordinateRow21],
       ![coordinateRow34, coordinateRow10, coordinateRow13, coordinateRow38, coordinateRow14, coordinateRow17, coordinateRow23, ![(mkRat 1345 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat 345 2)], coordinateRow39], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex10 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow33, coordinateRow5, coordinateRow6, coordinateRow40, coordinateRow25, coordinateRow21],
       ![coordinateRow34, coordinateRow10, coordinateRow26, coordinateRow38, coordinateRow14, coordinateRow17, coordinateRow41, ![0, 0, 0, 0, (mkRat (-1600) 3), (mkRat 1600 3), (mkRat 1600 3), (mkRat (-1600) 3), 0], coordinateRow28], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex11 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow33, coordinateRow5, coordinateRow6, coordinateRow40, coordinateRow37, coordinateRow21],
       ![coordinateRow34, coordinateRow10, coordinateRow26, coordinateRow38, coordinateRow14, coordinateRow17, ![538, 138, 138, -262, -262, 138, 138, -262, 138], ![0, 0, 0, 0, 500, -500, -500, 500, 0], coordinateRow39], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex12 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow4, coordinateRow33, coordinateRow5, coordinateRow6, coordinateRow18, coordinateRow25, coordinateRow21],
       ![coordinateRow34, coordinateRow10, coordinateRow26, coordinateRow35, coordinateRow14, coordinateRow17, coordinateRow36, coordinateRow27, coordinateRow28], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex13 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow33, coordinateRow5, coordinateRow6, coordinateRow40, coordinateRow37, coordinateRow21, coordinateRow29],
       ![coordinateRow34, coordinateRow30, coordinateRow38, coordinateRow14, coordinateRow17, coordinateRow42, ![(mkRat 1345 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat 1345 2), (mkRat (-655) 2)], ![(mkRat (-5111) 6), (mkRat (-437) 2), (mkRat (-437) 2), (mkRat 2489 6), (mkRat (-437) 2), (mkRat 2489 6), (mkRat (-437) 2), (mkRat (-437) 2), (mkRat 2489 6)], coordinateRow32], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex14 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow33, coordinateRow5, coordinateRow6, coordinateRow40, coordinateRow37, ![(mkRat 1 24), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150)], coordinateRow29],
       ![coordinateRow34, coordinateRow30, coordinateRow38, coordinateRow14, coordinateRow17, coordinateRow42, ![0, 0, 0, 0, 0, 0, -500, 500, 0], ![(mkRat 807 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2)], ![0, 0, 0, 0, (mkRat (-1300) 3), (mkRat 1300 3), 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex15 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow33, coordinateRow5, coordinateRow6, coordinateRow40, coordinateRow25, coordinateRow21, coordinateRow29],
       ![coordinateRow34, coordinateRow30, coordinateRow38, coordinateRow14, coordinateRow17, coordinateRow41, ![(mkRat (-2152) 3), -184, -184, (mkRat 1048 3), -184, (mkRat 1048 3), (mkRat 1048 3), (mkRat (-2152) 3), (mkRat 1048 3)], coordinateRow28, coordinateRow32], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex16 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow33, coordinateRow5, coordinateRow6, coordinateRow18, coordinateRow25, coordinateRow21, coordinateRow29],
       ![coordinateRow34, coordinateRow30, coordinateRow35, coordinateRow14, coordinateRow17, coordinateRow36, coordinateRow31, coordinateRow28, coordinateRow32], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex17 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow46, coordinateRow47, coordinateRow48, coordinateRow49, coordinateRow50, coordinateRow51, coordinateRow52, ![(mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 47 600), (mkRat 47 600), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150)], coordinateRow53],
       ![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow42, coordinateRow57, coordinateRow58, ![0, (mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0, 0, 0], ![-93, 207, -393, 807, 207, -93, -93, -93, -93], ![62, -138, -138, -138, -138, 62, 62, 62, 62]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex18 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow46, coordinateRow47, coordinateRow48, coordinateRow49, coordinateRow50, coordinateRow51, coordinateRow52, coordinateRow59, coordinateRow53],
       ![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow42, coordinateRow57, coordinateRow58, ![(mkRat (-341) 3), (mkRat (-341) 3), (mkRat (-341) 3), (mkRat 2959 3), 253, (mkRat (-341) 3), (mkRat (-341) 3), (mkRat (-341) 3), (mkRat (-341) 3)], ![(mkRat 248 3), -184, (mkRat 1048 3), (mkRat (-2152) 3), -184, (mkRat 248 3), (mkRat 248 3), (mkRat 248 3), (mkRat 248 3)], coordinateRow60], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex19 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow46, coordinateRow47, coordinateRow48, coordinateRow49, coordinateRow50, coordinateRow51, coordinateRow61, coordinateRow59, coordinateRow53],
       ![coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow42, ![-93, -93, -93, 507, 507, -93, -93, -93, -93], coordinateRow58, ![62, 62, 62, -538, -138, 62, 62, 62, 62], coordinateRow62, coordinateRow60], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex20 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow46, coordinateRow47, coordinateRow48, coordinateRow49, coordinateRow51, coordinateRow61, coordinateRow59, coordinateRow53, coordinateRow63],
       ![coordinateRow54, coordinateRow55, coordinateRow56, ![-124, -124, -124, 676, 676, -124, -124, -524, 276], coordinateRow58, coordinateRow64, coordinateRow62, coordinateRow60, ![93, 93, 93, -507, -507, 93, 93, 93, 93]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex21 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow46, coordinateRow47, coordinateRow48, coordinateRow51, ![(mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 31 200), (mkRat 31 200), (mkRat 31 200), (mkRat 31 200)], coordinateRow61, coordinateRow59, coordinateRow53, coordinateRow63],
       ![![(mkRat 248 3), (mkRat 248 3), (mkRat 248 3), (mkRat 248 3), (mkRat 248 3), (mkRat 248 3), (mkRat 248 3), -184, -184], coordinateRow55, coordinateRow56, coordinateRow58, ![(mkRat 155 3), (mkRat 155 3), (mkRat 155 3), (mkRat (-845) 3), (mkRat (-845) 3), (mkRat 155 3), (mkRat 155 3), (mkRat 655 3), -115], coordinateRow64, coordinateRow62, coordinateRow60, coordinateRow13], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex22 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow71, coordinateRow72, coordinateRow73],
       ![coordinateRow74, coordinateRow75, coordinateRow76, coordinateRow77, ![(mkRat 393 2), (mkRat 993 2), (mkRat 993 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)], coordinateRow78, coordinateRow79, ![(mkRat (-655) 2), (mkRat (-1655) 2), (mkRat (-1655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2)], coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex23 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow71, coordinateRow73, coordinateRow81],
       ![coordinateRow74, coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow57, coordinateRow78, ![0, -500, -500, 0, 0, 500, 0, 0, 0], coordinateRow80, ![(mkRat 393 2), (mkRat 993 2), (mkRat 993 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex24 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow70, coordinateRow71, coordinateRow82, coordinateRow72, coordinateRow73],
       ![coordinateRow74, coordinateRow75, coordinateRow76, ![(mkRat 917 6), (mkRat 2317 6), (mkRat (-161) 2), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2)], coordinateRow78, coordinateRow79, ![(mkRat (-1703) 6), (mkRat (-4303) 6), (mkRat (-4303) 6), (mkRat 3497 6), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2)], coordinateRow83, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex25 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow65, coordinateRow66, coordinateRow67, coordinateRow70, coordinateRow71, ![(mkRat 103 2600), (mkRat 97 1300), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 2 13), (mkRat 2 13), (mkRat 2 13), (mkRat 503 2600)], coordinateRow82, coordinateRow72, coordinateRow73],
       ![coordinateRow74, coordinateRow75, ![(mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2)], coordinateRow78, coordinateRow79, ![(mkRat (-1703) 6), (mkRat (-4303) 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2)], ![0, 0, (mkRat (-2600) 3), (mkRat 2600 3), 0, 0, 0, 0, 0], coordinateRow83, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex26 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow65, coordinateRow66, coordinateRow84, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow73, ![(mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 197 1300), (mkRat 2 13), (mkRat 2 13), (mkRat 503 2600)]],
       ![coordinateRow74, coordinateRow85, ![262, 262, 262, -138, -138, 262, -138, -138, -138], coordinateRow76, coordinateRow77, coordinateRow57, coordinateRow78, coordinateRow86, ![(mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2), (mkRat (-4303) 6), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex27 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow65, coordinateRow66, coordinateRow84, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow73, coordinateRow81],
       ![coordinateRow74, coordinateRow85, ![0, 400, 400, 0, 0, -400, 0, 0, 0], coordinateRow76, coordinateRow77, coordinateRow57, coordinateRow78, coordinateRow80, ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 993 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex28 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow88, coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow92, coordinateRow93, coordinateRow94, ![(mkRat 121 1600), (mkRat 121 1600), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 49 320), (mkRat 49 320), (mkRat 31 160)], coordinateRow95],
       ![coordinateRow96, coordinateRow97, coordinateRow78, coordinateRow98, coordinateRow86, coordinateRow99, coordinateRow100, ![(mkRat (-1048) 3), (mkRat (-2648) 3), 184, 184, 184, (mkRat (-1048) 3), 184, 184, 184], coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex29 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow88, coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow92, coordinateRow93, coordinateRow94, coordinateRow95, coordinateRow101],
       ![coordinateRow96, coordinateRow97, coordinateRow78, coordinateRow98, ![0, (mkRat (-2000) 3), 0, 0, 0, 0, (mkRat 1000 3), 0, 0], coordinateRow99, coordinateRow100, coordinateRow102, ![(mkRat 393 2), (mkRat 993 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex30 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow88, coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow93, coordinateRow94, coordinateRow103, coordinateRow95, coordinateRow101],
       ![coordinateRow96, coordinateRow97, coordinateRow78, ![(mkRat (-1300) 3), (mkRat (-1300) 3), 0, 0, 0, 0, (mkRat 1300 3), 0, 0], coordinateRow99, coordinateRow100, ![0, 800, 0, 0, 0, 0, -400, 0, 0], coordinateRow102, coordinateRow104], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex31 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow88, coordinateRow89, coordinateRow90, coordinateRow93, coordinateRow94, ![(mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 121 800), (mkRat 121 800), (mkRat 31 160)], coordinateRow103, coordinateRow95, coordinateRow101],
       ![coordinateRow96, ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2)], coordinateRow78, coordinateRow99, coordinateRow100, ![(mkRat 800 3), (mkRat 800 3), 0, 0, 0, 0, (mkRat (-800) 3), 0, 0], ![-400, 400, 0, 0, 0, 0, 0, 0, 0], coordinateRow102, coordinateRow104], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex32 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow112, coordinateRow113],
       ![coordinateRow114, coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow118, ![0, 0, (mkRat (-2200) 17), (mkRat 2200 17), 0, 0, 0, 0, 0], ![(mkRat (-2979) 34), (mkRat 621 34), (mkRat (-1179) 34), (mkRat (-1179) 34), (mkRat (-1179) 34), (mkRat 621 34), (mkRat 621 34), (mkRat 621 34), (mkRat 621 34)], ![(mkRat (-655) 17), (mkRat (-655) 17), (mkRat (-655) 17), (mkRat (-655) 17), (mkRat (-655) 17), (mkRat (-655) 17), (mkRat 1345 17), (mkRat 345 17), (mkRat 345 17)], ![(mkRat 1703 34), (mkRat 1703 34), (mkRat 1703 34), (mkRat 1703 34), (mkRat 1703 34), (mkRat (-897) 34), (mkRat (-897) 34), (mkRat (-897) 34), (mkRat (-897) 34)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex33 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow119, coordinateRow113],
       ![coordinateRow114, coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow118, ![(mkRat (-1441) 34), (mkRat (-1441) 34), (mkRat (-5841) 34), (mkRat 2959 34), (mkRat (-1441) 34), (mkRat (-1441) 34), (mkRat 2959 34), (mkRat 759 34), (mkRat 759 34)], ![(mkRat (-900) 17), (mkRat 900 17), 0, 0, 0, (mkRat 900 17), (mkRat (-900) 17), 0, 0], ![(mkRat 655 34), (mkRat 655 34), (mkRat 655 34), (mkRat 655 34), (mkRat 655 34), (mkRat 655 34), (mkRat (-1345) 34), (mkRat (-345) 34), (mkRat (-345) 34)], ![0, 0, 0, 0, 0, (mkRat (-1300) 17), (mkRat 1300 17), 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex34 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow110, coordinateRow112, coordinateRow119, coordinateRow113],
       ![coordinateRow114, coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow118, ![(mkRat (-3641) 34), (mkRat 759 34), (mkRat (-5841) 34), (mkRat 2959 34), (mkRat (-1441) 34), (mkRat 759 34), (mkRat 759 34), (mkRat 759 34), (mkRat 759 34)], ![(mkRat 1000 17), (mkRat (-1000) 17), 0, 0, 0, (mkRat (-1000) 17), (mkRat 1000 17), 0, 0], ![(mkRat 1655 34), (mkRat (-345) 34), (mkRat 655 34), (mkRat 655 34), (mkRat 655 34), (mkRat (-345) 34), (mkRat (-345) 34), (mkRat (-345) 34), (mkRat (-345) 34)], coordinateRow120], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex35 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow111, coordinateRow119, coordinateRow121, coordinateRow122],
       ![coordinateRow114, coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow123, coordinateRow124, coordinateRow125, ![(mkRat 786 17), (mkRat 786 17), (mkRat 3186 17), (mkRat (-1614) 17), (mkRat 786 17), (mkRat 1986 17), (mkRat (-2814) 17), (mkRat (-414) 17), (mkRat (-414) 17)], coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex36 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow111, coordinateRow119, coordinateRow113, coordinateRow122],
       ![coordinateRow114, coordinateRow115, coordinateRow116, coordinateRow117, coordinateRow123, ![(mkRat (-621) 34), (mkRat 2979 34), (mkRat 4779 34), (mkRat (-2421) 34), (mkRat 1179 34), (mkRat 2979 34), (mkRat (-4221) 34), (mkRat (-621) 34), (mkRat (-621) 34)], coordinateRow125, ![(mkRat (-1703) 34), (mkRat (-1703) 34), (mkRat (-6903) 34), (mkRat 3497 34), (mkRat (-1703) 34), (mkRat (-4303) 34), (mkRat 6097 34), (mkRat 897 34), (mkRat 897 34)], ![(mkRat 1048 17), (mkRat 1048 17), (mkRat 4248 17), (mkRat (-2152) 17), (mkRat 1048 17), (mkRat 1048 17), (mkRat (-2152) 17), (mkRat (-552) 17), (mkRat (-552) 17)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex37 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow112, coordinateRow119, coordinateRow113, coordinateRow122],
       ![coordinateRow114, coordinateRow115, coordinateRow116, coordinateRow117, ![(mkRat (-2979) 34), (mkRat (-2979) 34), (mkRat (-1179) 34), (mkRat 2421 34), (mkRat (-1179) 34), (mkRat 621 34), (mkRat 621 34), (mkRat 621 34), (mkRat 621 34)], ![(mkRat 345 34), (mkRat (-1655) 34), (mkRat (-2655) 34), (mkRat 1345 34), (mkRat (-655) 34), (mkRat (-1655) 34), (mkRat 2345 34), (mkRat 345 34), (mkRat 345 34)], coordinateRow125, coordinateRow120, ![(mkRat 1324 17), (mkRat (-276) 17), (mkRat 2124 17), (mkRat (-1076) 17), (mkRat 524 17), (mkRat (-276) 17), (mkRat (-276) 17), (mkRat (-276) 17), (mkRat (-276) 17)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex38 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow108, coordinateRow111, coordinateRow127, coordinateRow119, coordinateRow121, coordinateRow122],
       ![coordinateRow114, coordinateRow115, coordinateRow116, coordinateRow128, coordinateRow124, coordinateRow129, coordinateRow125, ![0, (mkRat (-1200) 17), (mkRat 1200 17), 0, 0, (mkRat 1200 17), (mkRat (-1200) 17), 0, 0], coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex39 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow108, coordinateRow111, coordinateRow127, coordinateRow119, coordinateRow113, coordinateRow122],
       ![coordinateRow114, coordinateRow115, coordinateRow116, coordinateRow128, ![(mkRat (-900) 17), 0, (mkRat 900 17), 0, 0, (mkRat 900 17), (mkRat (-900) 17), 0, 0], coordinateRow129, coordinateRow125, coordinateRow130, coordinateRow131], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex40 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow108, coordinateRow112, coordinateRow127, coordinateRow119, coordinateRow113, coordinateRow122],
       ![coordinateRow114, coordinateRow115, coordinateRow116, ![(mkRat (-3641) 34), (mkRat (-3641) 34), (mkRat (-1441) 34), (mkRat 759 34), (mkRat 759 34), (mkRat 759 34), (mkRat 759 34), (mkRat 759 34), (mkRat 759 34)], ![(mkRat 1000 17), 0, (mkRat (-1000) 17), 0, 0, (mkRat (-1000) 17), (mkRat 1000 17), 0, 0], ![(mkRat 1655 34), (mkRat 1655 34), (mkRat 655 34), (mkRat (-1345) 34), (mkRat 655 34), (mkRat (-345) 34), (mkRat (-345) 34), (mkRat (-345) 34), (mkRat (-345) 34)], coordinateRow125, coordinateRow120, coordinateRow131], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex41 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow111, coordinateRow127, coordinateRow119, coordinateRow132, coordinateRow133, coordinateRow122],
       ![coordinateRow114, coordinateRow115, coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow125, ![(mkRat 393 17), 129, (mkRat (-207) 17), (mkRat (-207) 17), (mkRat (-207) 17), (mkRat (-807) 17), (mkRat 393 17), (mkRat (-207) 17), (mkRat (-207) 17)], ![0, (mkRat (-1500) 17), (mkRat 1500 17), 0, 0, (mkRat 1500 17), (mkRat (-1500) 17), 0, 0], coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex42 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow111, coordinateRow127, coordinateRow119, coordinateRow132, coordinateRow113, coordinateRow122],
       ![coordinateRow114, coordinateRow115, coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow125, ![(mkRat 393 17), (mkRat 993 17), (mkRat 993 17), (mkRat (-207) 17), (mkRat (-207) 17), (mkRat 393 17), (mkRat (-807) 17), (mkRat (-207) 17), (mkRat (-207) 17)], coordinateRow130, coordinateRow131], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex43 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow111, coordinateRow127, coordinateRow119, coordinateRow121, coordinateRow133, coordinateRow122],
       ![coordinateRow114, coordinateRow115, coordinateRow134, coordinateRow124, coordinateRow136, coordinateRow125, ![(mkRat (-393) 17), -129, (mkRat 207 17), (mkRat 207 17), (mkRat 207 17), (mkRat 807 17), (mkRat (-393) 17), (mkRat 207 17), (mkRat 207 17)], ![(mkRat 1965 68), (mkRat 4965 68), (mkRat 4965 68), (mkRat (-1035) 68), (mkRat (-1035) 68), (mkRat 1965 68), (mkRat (-4035) 68), (mkRat (-1035) 68), (mkRat (-1035) 68)], coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex44 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow112, coordinateRow127, coordinateRow119, coordinateRow132, coordinateRow133, coordinateRow122],
       ![coordinateRow114, coordinateRow115, coordinateRow137, coordinateRow138, coordinateRow136, coordinateRow125, coordinateRow139, ![(mkRat 7965 34), (mkRat 1965 34), (mkRat 1965 34), (mkRat (-1035) 34), (mkRat (-1035) 34), (mkRat (-1035) 34), (mkRat (-1035) 34), (mkRat (-1035) 34), (mkRat (-1035) 34)], ![(mkRat (-4248) 17), (mkRat (-2648) 17), (mkRat 552 17), (mkRat 552 17), (mkRat 552 17), (mkRat 552 17), (mkRat 552 17), (mkRat 552 17), (mkRat 552 17)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex45 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow112, coordinateRow127, coordinateRow119, coordinateRow132, coordinateRow113, coordinateRow122],
       ![coordinateRow114, coordinateRow115, coordinateRow137, coordinateRow138, coordinateRow136, coordinateRow125, ![(mkRat 1986 17), (mkRat 1986 17), (mkRat 786 17), (mkRat (-414) 17), (mkRat (-414) 17), (mkRat (-414) 17), (mkRat (-414) 17), (mkRat (-414) 17), (mkRat (-414) 17)], ![(mkRat (-6903) 34), (mkRat (-1703) 34), (mkRat (-1703) 34), (mkRat 897 34), (mkRat 897 34), (mkRat 897 34), (mkRat 897 34), (mkRat 897 34), (mkRat 897 34)], coordinateRow131], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex46 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow112, coordinateRow127, coordinateRow119, coordinateRow132, coordinateRow133, coordinateRow140],
       ![coordinateRow114, coordinateRow115, coordinateRow137, coordinateRow141, coordinateRow136, coordinateRow125, coordinateRow139, coordinateRow142, ![(mkRat 4779 34), (mkRat 2979 34), (mkRat (-621) 34), (mkRat (-621) 34), (mkRat (-621) 34), (mkRat (-621) 34), (mkRat (-621) 34), (mkRat (-621) 34), (mkRat (-621) 34)]], 0, []⟩

end LeanGoldbach.CubeRootNinePolytopePart56
