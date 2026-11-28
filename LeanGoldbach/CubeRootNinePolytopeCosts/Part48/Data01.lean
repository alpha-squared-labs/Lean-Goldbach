/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeValidity

namespace LeanGoldbach.CubeRootNinePolytopePart48

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 0). -/
noncomputable def coordinateRow0 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 7 200), (mkRat 2 25), (mkRat 2 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 39 200), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 1). -/
noncomputable def coordinateRow1 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 71 600), (mkRat 23 120), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 2). -/
noncomputable def coordinateRow2 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 3 40), (mkRat 3 40), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 39 200), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 3). -/
noncomputable def coordinateRow3 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 120), (mkRat 7 30)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 4). -/
noncomputable def coordinateRow4 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 3 40), (mkRat 2 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 19 100), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 5). -/
noncomputable def coordinateRow5 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 93 800), (mkRat 93 800), (mkRat 19 100), (mkRat 183 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 6). -/
noncomputable def coordinateRow6 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 107 1400), (mkRat 107 1400), (mkRat 159 1400), (mkRat 81 700), (mkRat 81 700), (mkRat 269 1400), (mkRat 81 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 7). -/
noncomputable def coordinateRow7 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 19 100), (mkRat 23 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 8). -/
noncomputable def coordinateRow8 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 1 24), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 120), (mkRat 23 100)]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow9 : Fin 9 → ℚ := ![(mkRat (-69) 2), (mkRat (-69) 2), (mkRat 131 2), (mkRat 131 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat 131 2), (mkRat (-69) 2)]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow10 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -300, 300, 0, 0]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow11 : Fin 9 → ℚ := ![131, -69, -69, -69, 131, -69, -69, 131, -69]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow12 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow13 : Fin 9 → ℚ := ![0, 0, -200, 200, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow14 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0]
/-- Rational coefficient vector 15 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow15 : Fin 9 → ℚ := ![-300, 300, 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 16). -/
noncomputable def coordinateRow16 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 151 3800), (mkRat 29 380), (mkRat 29 380), (mkRat 87 760), (mkRat 441 3800), (mkRat 441 3800), (mkRat 731 3800), (mkRat 219 950)]
/-- Rational coefficient vector 17 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow17 : Fin 9 → ℚ := ![(mkRat 524 3), -92, (mkRat 524 3), -92, (mkRat 524 3), (mkRat 524 3), -92, -92, -92]
/-- Rational coefficient vector 18 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow18 : Fin 9 → ℚ := ![(mkRat 1400 3), 0, (mkRat 1400 3), 0, (mkRat (-1400) 3), 0, 0, 0, 0]
/-- Rational coefficient vector 19 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow19 : Fin 9 → ℚ := ![0, 300, 300, 0, 0, -300, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 20). -/
noncomputable def coordinateRow20 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 7 60), (mkRat 7 60), (mkRat 23 120), (mkRat 23 100)]
/-- Rational coefficient vector 21 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow21 : Fin 9 → ℚ := ![(mkRat 524 3), (mkRat 524 3), (mkRat 1324 3), -92, (mkRat 524 3), -92, -92, -92, -92]
/-- Rational coefficient vector 22 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow22 : Fin 9 → ℚ := ![0, -600, -600, 0, 0, 600, 0, 0, 0]
/-- Rational coefficient vector 23 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow23 : Fin 9 → ℚ := ![(mkRat (-1900) 3), (mkRat 1900 3), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 24). -/
noncomputable def coordinateRow24 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 121 1600), (mkRat 31 400), (mkRat 183 1600), (mkRat 93 800), (mkRat 93 800), (mkRat 307 1600), (mkRat 369 1600)]
/-- Rational coefficient vector 25 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow25 : Fin 9 → ℚ := ![131, 131, 131, 131, 131, -69, -69, -69, -69]
/-- Rational coefficient vector 26 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow26 : Fin 9 → ℚ := ![(mkRat (-1048) 3), (mkRat (-1048) 3), (mkRat (-2648) 3), 184, (mkRat (-1048) 3), 184, 184, 184, 184]
/-- Rational coefficient vector 27 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow27 : Fin 9 → ℚ := ![393, -207, 393, -207, 393, 393, -207, -207, -207]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 28). -/
noncomputable def coordinateRow28 : Fin 9 → ℚ := ![(mkRat 13 350), (mkRat 11 280), (mkRat 107 1400), (mkRat 107 1400), (mkRat 81 700), (mkRat 81 700), (mkRat 81 700), (mkRat 269 1400), (mkRat 81 350)]
/-- Rational coefficient vector 29 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow29 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 30 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow30 : Fin 9 → ℚ := ![(mkRat (-1400) 3), 0, (mkRat (-1400) 3), 0, (mkRat 1400 3), 0, 0, 0, 0]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow31 : Fin 9 → ℚ := ![0, (mkRat 1900 3), (mkRat 1900 3), 0, (mkRat (-1900) 3), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 32). -/
noncomputable def coordinateRow32 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 29 760), (mkRat 29 380), (mkRat 29 380), (mkRat 441 3800), (mkRat 441 3800), (mkRat 441 3800), (mkRat 731 3800), (mkRat 219 950)]
/-- Rational coefficient vector 33 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow33 : Fin 9 → ℚ := ![131, 131, 131, -69, -69, -69, -69, 131, -69]
/-- Rational coefficient vector 34 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow34 : Fin 9 → ℚ := ![(mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 35 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow35 : Fin 9 → ℚ := ![0, (mkRat (-1900) 3), (mkRat (-1900) 3), 0, (mkRat 1900 3), 0, 0, 0, 0]
/-- Rational coefficient vector 36 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow36 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1600) 3), (mkRat 1600 3), 0, 0, 0]
/-- Rational coefficient vector 37 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow37 : Fin 9 → ℚ := ![0, -1, -1, 0, 0, 1, 0, 0, 0]
/-- Rational coefficient vector 38 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow38 : Fin 9 → ℚ := ![-131, -131, -331, 69, -131, 69, 69, 69, 69]
/-- Rational coefficient vector 39 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow39 : Fin 9 → ℚ := ![0, -1, -1, 0, 1, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 40). -/
noncomputable def coordinateRow40 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 7 200), (mkRat 11 120), (mkRat 11 120), (mkRat 11 120), (mkRat 11 120), (mkRat 19 150), (mkRat 131 600), (mkRat 131 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 41). -/
noncomputable def coordinateRow41 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 11 80), (mkRat 69 320), (mkRat 69 320)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 42). -/
noncomputable def coordinateRow42 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 703 3200), (mkRat 703 3200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 43). -/
noncomputable def coordinateRow43 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 17 200), (mkRat 17 200), (mkRat 9 100), (mkRat 13 100), (mkRat 87 400), (mkRat 87 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 44). -/
noncomputable def coordinateRow44 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 47 560), (mkRat 47 560), (mkRat 31 350), (mkRat 31 350), (mkRat 93 700), (mkRat 607 2800), (mkRat 607 2800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 45). -/
noncomputable def coordinateRow45 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 41 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 69 320), (mkRat 69 320)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 46). -/
noncomputable def coordinateRow46 : Fin 9 → ℚ := ![(mkRat 103 2200), (mkRat 103 2200), (mkRat 9 110), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 283 2200), (mkRat 119 550), (mkRat 119 550)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 47). -/
noncomputable def coordinateRow47 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 17 200), (mkRat 17 200), (mkRat 9 100), (mkRat 13 100), (mkRat 43 200), (mkRat 11 50)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 48). -/
noncomputable def coordinateRow48 : Fin 9 → ℚ := ![(mkRat 179 4000), (mkRat 179 4000), (mkRat 83 1000), (mkRat 69 800), (mkRat 69 800), (mkRat 179 2000), (mkRat 131 1000), (mkRat 869 4000), (mkRat 869 4000)]
/-- Rational coefficient vector 49 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow49 : Fin 9 → ℚ := ![(mkRat (-207) 13), (mkRat (-207) 13), (mkRat 393 13), (mkRat 393 13), (mkRat 393 13), (mkRat 393 13), (mkRat (-207) 13), (mkRat (-207) 13), (mkRat (-207) 13)]
/-- Rational coefficient vector 50 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow50 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 51 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow51 : Fin 9 → ℚ := ![(mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-2152) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13)]
/-- Rational coefficient vector 52 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow52 : Fin 9 → ℚ := ![331, -69, 331, -69, -69, 131, -69, 131, -269]
/-- Rational coefficient vector 53 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow53 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-2800) 13), (mkRat 2800 13), 0, 0, 0, 0]
/-- Rational coefficient vector 54 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow54 : Fin 9 → ℚ := ![(mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 55 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow55 : Fin 9 → ℚ := ![(mkRat 3641 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13)]
/-- Rational coefficient vector 56 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow56 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, -200, 200]
/-- Rational coefficient vector 57 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow57 : Fin 9 → ℚ := ![(mkRat (-6620) 13), (mkRat 1380 13), (mkRat (-6620) 13), (mkRat 1380 13), (mkRat (-2620) 13), (mkRat 1380 13), (mkRat 1380 13), (mkRat 1380 13), (mkRat 1380 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 58). -/
noncomputable def coordinateRow58 : Fin 9 → ℚ := ![(mkRat 29 680), (mkRat 79 1700), (mkRat 29 340), (mkRat 29 340), (mkRat 29 340), (mkRat 303 3400), (mkRat 56 425), (mkRat 369 1700), (mkRat 369 1700)]
/-- Rational coefficient vector 59 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow59 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 60 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow60 : Fin 9 → ℚ := ![(mkRat (-5627) 13), (mkRat 1173 13), (mkRat (-2227) 13), (mkRat (-2227) 13), (mkRat (-2227) 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13)]
/-- Rational coefficient vector 61 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow61 : Fin 9 → ℚ := ![0, 0, (mkRat (-4000) 13), (mkRat 4000 13), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 62). -/
noncomputable def coordinateRow62 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 19 225), (mkRat 19 225), (mkRat 317 3600), (mkRat 317 3600), (mkRat 469 3600), (mkRat 773 3600), (mkRat 131 600)]
/-- Rational coefficient vector 63 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow63 : Fin 9 → ℚ := ![(mkRat (-4634) 13), (mkRat 966 13), (mkRat (-4634) 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13)]
/-- Rational coefficient vector 64 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow64 : Fin 9 → ℚ := ![0, 0, (mkRat (-2200) 13), (mkRat 2200 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 65 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow65 : Fin 9 → ℚ := ![-331, 69, -331, 69, -131, 69, 69, -131, 269]
/-- Rational coefficient vector 66 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow66 : Fin 9 → ℚ := ![(mkRat 5958 13), (mkRat (-1242) 13), (mkRat 5958 13), (mkRat (-1242) 13), (mkRat 2358 13), (mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat (-1242) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 67). -/
noncomputable def coordinateRow67 : Fin 9 → ℚ := ![(mkRat 79 1700), (mkRat 79 1700), (mkRat 29 340), (mkRat 29 340), (mkRat 29 340), (mkRat 303 3400), (mkRat 87 680), (mkRat 369 1700), (mkRat 369 1700)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 68). -/
noncomputable def coordinateRow68 : Fin 9 → ℚ := ![(mkRat 103 2200), (mkRat 103 2200), (mkRat 373 4400), (mkRat 373 4400), (mkRat 193 2200), (mkRat 193 2200), (mkRat 283 2200), (mkRat 119 550), (mkRat 119 550)]
/-- Rational coefficient vector 69 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow69 : Fin 9 → ℚ := ![-331, 69, -331, -331, 69, 269, 69, 269, -131]
/-- Rational coefficient vector 70 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow70 : Fin 9 → ℚ := ![(mkRat 5627 13), (mkRat (-1173) 13), (mkRat 5627 13), (mkRat 5627 13), (mkRat (-4573) 13), (mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat (-4573) 13), (mkRat 2227 13)]
/-- Rational coefficient vector 71 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow71 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-4400) 13), (mkRat 4400 13), 0, 0, (mkRat 4400 13), (mkRat (-4400) 13)]
/-- Rational coefficient vector 72 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow72 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-3600) 13), (mkRat 3600 13)]
/-- Rational coefficient vector 73 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow73 : Fin 9 → ℚ := ![(mkRat 5627 13), (mkRat (-1173) 13), (mkRat 5627 13), (mkRat 2227 13), (mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat (-1173) 13)]
/-- Rational coefficient vector 74 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow74 : Fin 9 → ℚ := ![0, 0, 0, 200, -200, 0, 0, -200, 200]
/-- Rational coefficient vector 75 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow75 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-3600) 13), (mkRat 3600 13), 0, 0, 0, 0]
/-- Rational coefficient vector 76 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow76 : Fin 9 → ℚ := ![0, 0, 0, 0, -200, 200, 0, 0, 0]
/-- Rational coefficient vector 77 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow77 : Fin 9 → ℚ := ![(mkRat (-2317) 13), (mkRat 483 13), (mkRat (-2317) 13), (mkRat (-2317) 13), (mkRat 1883 13), (mkRat 483 13), (mkRat 483 13), (mkRat 1883 13), (mkRat (-917) 13)]
/-- Rational coefficient vector 78 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow78 : Fin 9 → ℚ := ![(mkRat 3641 13), (mkRat (-759) 13), (mkRat 3641 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-2959) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 79). -/
noncomputable def coordinateRow79 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 69 320), (mkRat 179 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 80). -/
noncomputable def coordinateRow80 : Fin 9 → ℚ := ![(mkRat 97 2400), (mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 317 2400), (mkRat 131 600), (mkRat 131 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 81). -/
noncomputable def coordinateRow81 : Fin 9 → ℚ := ![(mkRat 131 3000), (mkRat 131 3000), (mkRat 83 1000), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1000), (mkRat 131 600), (mkRat 131 600)]
/-- Rational coefficient vector 82 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow82 : Fin 9 → ℚ := ![(mkRat 2096 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13)]
/-- Rational coefficient vector 83 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow83 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13)]
/-- Rational coefficient vector 84 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow84 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-4000) 13), (mkRat 4000 13), 0, 0, 0]
/-- Rational coefficient vector 85 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow85 : Fin 9 → ℚ := ![(mkRat (-2648) 13), (mkRat 552 13), (mkRat (-2648) 13), (mkRat 552 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat 2152 13)]
/-- Rational coefficient vector 86 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow86 : Fin 9 → ℚ := ![331, -69, 331, -69, -69, 131, -69, -69, -69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 87). -/
noncomputable def coordinateRow87 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 19 150), (mkRat 131 600), (mkRat 131 600)]
/-- Rational coefficient vector 88 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow88 : Fin 9 → ℚ := ![(mkRat (-3200) 13), 0, (mkRat (-3200) 13), (mkRat (-3200) 13), 0, 0, 0, (mkRat 3200 13), 0]
/-- Rational coefficient vector 89 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow89 : Fin 9 → ℚ := ![(mkRat 3972 13), (mkRat (-828) 13), (mkRat 3972 13), (mkRat 3972 13), (mkRat (-828) 13), (mkRat (-3228) 13), (mkRat (-828) 13), (mkRat (-3228) 13), (mkRat 1572 13)]
/-- Rational coefficient vector 90 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow90 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-3400) 13), (mkRat 3400 13), 0, 0, 0]
/-- Rational coefficient vector 91 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow91 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-3400) 13), 0, (mkRat 3400 13), 0, (mkRat 3400 13), (mkRat (-3400) 13)]
/-- Rational coefficient vector 92 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow92 : Fin 9 → ℚ := ![0, 0, 0, (mkRat 1600 13), 0, (mkRat (-1600) 13), 0, (mkRat (-1600) 13), (mkRat 1600 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 93). -/
noncomputable def coordinateRow93 : Fin 9 → ℚ := ![(mkRat 151 3200), (mkRat 151 3200), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 69 320), (mkRat 69 320)]
/-- Rational coefficient vector 94 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow94 : Fin 9 → ℚ := ![(mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 95 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow95 : Fin 9 → ℚ := ![(mkRat 3200 13), 0, (mkRat 3200 13), (mkRat 3200 13), 0, 0, 0, (mkRat (-3200) 13), 0]
/-- Rational coefficient vector 96 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow96 : Fin 9 → ℚ := ![(mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-3228) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat 1572 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 97). -/
noncomputable def coordinateRow97 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 317 2400), (mkRat 511 2400), (mkRat 131 600)]
/-- Rational coefficient vector 98 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow98 : Fin 9 → ℚ := ![(mkRat 828 13), (mkRat 828 13), (mkRat 828 13), (mkRat 3228 13), (mkRat 828 13), (mkRat 828 13), (mkRat 828 13), (mkRat (-3972) 13), (mkRat 828 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 99). -/
noncomputable def coordinateRow99 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 151 1600), (mkRat 207 1600), (mkRat 69 320), (mkRat 69 320)]
/-- Rational coefficient vector 100 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow100 : Fin 9 → ℚ := ![(mkRat (-414) 13), (mkRat (-414) 13), (mkRat 186 13), (mkRat 186 13), (mkRat 186 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat 186 13), (mkRat 186 13)]
/-- Rational coefficient vector 101 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow101 : Fin 9 → ℚ := ![(mkRat 552 13), (mkRat 552 13), (mkRat 552 13), (mkRat 552 13), (mkRat 552 13), (mkRat 2152 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat (-1048) 13)]
/-- Rational coefficient vector 102 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow102 : Fin 9 → ℚ := ![262, -138, 262, -138, -138, -138, -138, 262, -138]
/-- Rational coefficient vector 103 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow103 : Fin 9 → ℚ := ![-400, 0, -400, -400, 0, 0, 0, 400, 0]
/-- Rational coefficient vector 104 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow104 : Fin 9 → ℚ := ![-69, -69, -69, -69, -269, -69, -69, 131, 131]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 105). -/
noncomputable def coordinateRow105 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 93 700), (mkRat 297 1400), (mkRat 297 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 106). -/
noncomputable def coordinateRow106 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 17 200), (mkRat 9 100), (mkRat 9 100), (mkRat 13 100), (mkRat 43 200), (mkRat 43 200)]
/-- Rational coefficient vector 107 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow107 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0]
/-- Rational coefficient vector 108 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow108 : Fin 9 → ℚ := ![69, 69, 69, 69, 269, 69, 69, -131, -131]
/-- Rational coefficient vector 109 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow109 : Fin 9 → ℚ := ![331, -69, 331, 131, -69, -69, -69, -69, -69]
/-- Rational coefficient vector 110 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow110 : Fin 9 → ℚ := ![331, -69, 331, -69, 131, -69, -69, -69, -69]
/-- Rational coefficient vector 111 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow111 : Fin 9 → ℚ := ![-331, 69, -131, -131, -131, 69, 69, 69, 69]
/-- Rational coefficient vector 112 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow112 : Fin 9 → ℚ := ![331, -69, 331, -69, 131, -69, -69, 131, -269]
/-- Rational coefficient vector 113 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow113 : Fin 9 → ℚ := ![0, 0, 0, 1, -1, 0, 0, -1, 1]
/-- Rational coefficient vector 114 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow114 : Fin 9 → ℚ := ![331, -69, 331, 331, -69, -269, -69, -269, 131]
/-- Rational coefficient vector 115 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow115 : Fin 9 → ℚ := ![-331, 69, -331, -331, 269, 69, 69, 269, -131]
/-- Rational coefficient vector 116 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow116 : Fin 9 → ℚ := ![1, 0, 1, 1, 0, 0, 0, -1, 0]
/-- Rational coefficient vector 117 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow117 : Fin 9 → ℚ := ![0, 0, 0, 1, 0, -1, 0, -1, 1]
/-- Rational coefficient vector 118 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow118 : Fin 9 → ℚ := ![69, 69, 69, 269, 69, 69, 69, -331, 69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 119). -/
noncomputable def coordinateRow119 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 41 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 11 80), (mkRat 69 400), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 120). -/
noncomputable def coordinateRow120 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 151 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 121). -/
noncomputable def coordinateRow121 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 11 80), (mkRat 69 400), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 122). -/
noncomputable def coordinateRow122 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 69 400), (mkRat 427 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 123). -/
noncomputable def coordinateRow123 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 289 1600), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 124). -/
noncomputable def coordinateRow124 : Fin 9 → ℚ := ![(mkRat 41 800), (mkRat 41 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 97 800), (mkRat 69 400), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 125). -/
noncomputable def coordinateRow125 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 289 3200), (mkRat 289 3200), (mkRat 207 1600), (mkRat 69 400), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 126). -/
noncomputable def coordinateRow126 : Fin 9 → ℚ := ![(mkRat 29 680), (mkRat 29 680), (mkRat 29 340), (mkRat 29 340), (mkRat 303 3400), (mkRat 303 3400), (mkRat 56 425), (mkRat 593 3400), (mkRat 883 3400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 127). -/
noncomputable def coordinateRow127 : Fin 9 → ℚ := ![(mkRat 131 3000), (mkRat 131 3000), (mkRat 83 1000), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1000), (mkRat 131 750), (mkRat 131 500)]
/-- Rational coefficient vector 128 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow128 : Fin 9 → ℚ := ![(mkRat (-800) 13), (mkRat 800 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow129 : Fin 9 → ℚ := ![(mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13)]
/-- Rational coefficient vector 130 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow130 : Fin 9 → ℚ := ![(mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 131 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow131 : Fin 9 → ℚ := ![(mkRat 800 13), (mkRat 800 13), 0, (mkRat (-800) 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 132 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow132 : Fin 9 → ℚ := ![0, 0, (mkRat (-3000) 13), (mkRat 3000 13), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 133). -/
noncomputable def coordinateRow133 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 47 560), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 359 2800), (mkRat 69 400), (mkRat 731 2800)]
/-- Rational coefficient vector 134 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow134 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-3200) 13), (mkRat 3200 13), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 135). -/
noncomputable def coordinateRow135 : Fin 9 → ℚ := ![(mkRat 193 4400), (mkRat 193 4400), (mkRat 373 4400), (mkRat 373 4400), (mkRat 193 2200), (mkRat 193 2200), (mkRat 579 4400), (mkRat 193 1100), (mkRat 229 880)]
/-- Rational coefficient vector 136 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow136 : Fin 9 → ℚ := ![(mkRat 524 13), (mkRat 524 13), (mkRat 524 13), (mkRat 524 13), (mkRat 524 13), (mkRat (-276) 13), (mkRat (-276) 13), (mkRat (-276) 13), (mkRat (-276) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 137). -/
noncomputable def coordinateRow137 : Fin 9 → ℚ := ![(mkRat 29 680), (mkRat 29 680), (mkRat 29 340), (mkRat 303 3400), (mkRat 303 3400), (mkRat 303 3400), (mkRat 87 680), (mkRat 593 3400), (mkRat 883 3400)]
/-- Rational coefficient vector 138 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow138 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 139 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow139 : Fin 9 → ℚ := ![(mkRat (-3400) 13), (mkRat (-3400) 13), 0, (mkRat 3400 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 140 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow140 : Fin 9 → ℚ := ![(mkRat 3000 13), (mkRat 3000 13), (mkRat (-3000) 13), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 141). -/
noncomputable def coordinateRow141 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 225), (mkRat 317 3600), (mkRat 317 3600), (mkRat 317 3600), (mkRat 469 3600), (mkRat 317 1800), (mkRat 469 1800)]
/-- Rational coefficient vector 142 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow142 : Fin 9 → ℚ := ![(mkRat 2227 13), (mkRat 2227 13), (mkRat 2227 13), (mkRat 2227 13), (mkRat 2227 13), (mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat (-1173) 13)]
/-- Rational coefficient vector 143 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow143 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-3400) 13), (mkRat 3400 13), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 144). -/
noncomputable def coordinateRow144 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 173 1400), (mkRat 31 175), (mkRat 359 1400)]
/-- Rational coefficient vector 145 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow145 : Fin 9 → ℚ := ![0, 0, (mkRat (-1600) 13), (mkRat (-1600) 13), 0, 0, 0, (mkRat 1600 13), 0]
/-- Rational coefficient vector 146 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow146 : Fin 9 → ℚ := ![(mkRat 800 13), (mkRat 800 13), (mkRat (-800) 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 147 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow147 : Fin 9 → ℚ := ![0, 0, (mkRat (-3400) 13), (mkRat 3400 13), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 148). -/
noncomputable def coordinateRow148 : Fin 9 → ℚ := ![(mkRat 9 220), (mkRat 9 220), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 283 2200), (mkRat 193 1100), (mkRat 579 2200)]
/-- Rational coefficient vector 149 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow149 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13)]
/-- Rational coefficient vector 150 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow150 : Fin 9 → ℚ := ![(mkRat (-2200) 13), (mkRat (-2200) 13), (mkRat 2200 13), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 151). -/
noncomputable def coordinateRow151 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 93 700), (mkRat 47 280), (mkRat 359 1400)]
/-- Rational coefficient vector 152 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow152 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 153 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow153 : Fin 9 → ℚ := ![0, 0, (mkRat 1400 13), (mkRat 1400 13), 0, 0, 0, (mkRat (-1400) 13), 0]
/-- Rational coefficient vector 154 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow154 : Fin 9 → ℚ := ![69, 69, -131, -131, -331, 69, 69, 69, 69]
/-- Rational coefficient vector 155 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow155 : Fin 9 → ℚ := ![69, 69, -131, -331, -131, 69, 69, 69, 69]
/-- Rational coefficient vector 156 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow156 : Fin 9 → ℚ := ![-69, -69, 131, 531, -69, -69, -69, -69, -69]
/-- Rational coefficient vector 157 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow157 : Fin 9 → ℚ := ![-1, -1, 1, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 158). -/
noncomputable def coordinateRow158 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 7 200), (mkRat 2 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 39 200), (mkRat 39 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 159). -/
noncomputable def coordinateRow159 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 13 175), (mkRat 81 700), (mkRat 81 700), (mkRat 81 700), (mkRat 81 700), (mkRat 269 1400), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 160). -/
noncomputable def coordinateRow160 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 3 40), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 19 100), (mkRat 39 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 161). -/
noncomputable def coordinateRow161 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 93 800), (mkRat 93 800), (mkRat 93 800), (mkRat 93 800), (mkRat 19 100), (mkRat 19 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 162). -/
noncomputable def coordinateRow162 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 89 2200), (mkRat 83 1100), (mkRat 51 440), (mkRat 51 440), (mkRat 51 440), (mkRat 51 440), (mkRat 421 2200), (mkRat 421 2200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 163). -/
noncomputable def coordinateRow163 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 71 600), (mkRat 23 120), (mkRat 23 120)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 164). -/
noncomputable def coordinateRow164 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 121 1600), (mkRat 183 1600), (mkRat 93 800), (mkRat 93 800), (mkRat 93 800), (mkRat 307 1600), (mkRat 307 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 165). -/
noncomputable def coordinateRow165 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 183 1600), (mkRat 183 1600), (mkRat 93 800), (mkRat 93 800), (mkRat 307 1600), (mkRat 307 1600)]
/-- Rational coefficient vector 166 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow166 : Fin 9 → ℚ := ![-69, -69, 31, 31, 31, -69, -69, 31, 31]
/-- Rational coefficient vector 167 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow167 : Fin 9 → ℚ := ![(mkRat 917 3), -161, -161, (mkRat 917 3), -161, -161, -161, (mkRat 917 3), -161]
/-- Rational coefficient vector 168 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow168 : Fin 9 → ℚ := ![(mkRat 524 3), -92, (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, -92, -92]
/-- Rational coefficient vector 169 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow169 : Fin 9 → ℚ := ![(mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 170). -/
noncomputable def coordinateRow170 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 107 1400), (mkRat 159 1400), (mkRat 81 700), (mkRat 81 700), (mkRat 81 700), (mkRat 269 1400), (mkRat 269 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 171). -/
noncomputable def coordinateRow171 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 1 24), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 120), (mkRat 23 120)]
/-- Rational coefficient vector 172 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow172 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 173). -/
noncomputable def coordinateRow173 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 2 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 19 100), (mkRat 19 100)]
/-- Rational coefficient vector 174 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow174 : Fin 9 → ℚ := ![331, -69, 131, 131, -69, -269, -69, 131, -69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 175). -/
noncomputable def coordinateRow175 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 7 200), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 31 150), (mkRat 31 150)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 176). -/
noncomputable def coordinateRow176 : Fin 9 → ℚ := ![(mkRat 79 1400), (mkRat 79 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 350), (mkRat 69 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 177). -/
noncomputable def coordinateRow177 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 89 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 350), (mkRat 69 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 178). -/
noncomputable def coordinateRow178 : Fin 9 → ℚ := ![(mkRat 11 200), (mkRat 11 200), (mkRat 29 300), (mkRat 29 300), (mkRat 29 300), (mkRat 29 300), (mkRat 31 300), (mkRat 1 5), (mkRat 1 5)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 179). -/
noncomputable def coordinateRow179 : Fin 9 → ℚ := ![(mkRat 11 200), (mkRat 11 200), (mkRat 19 200), (mkRat 19 200), (mkRat 1 10), (mkRat 1 10), (mkRat 1 10), (mkRat 1 5), (mkRat 1 5)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 180). -/
noncomputable def coordinateRow180 : Fin 9 → ℚ := ![(mkRat 11 200), (mkRat 11 200), (mkRat 9 100), (mkRat 1 10), (mkRat 1 10), (mkRat 1 10), (mkRat 1 10), (mkRat 1 5), (mkRat 1 5)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 181). -/
noncomputable def coordinateRow181 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 19 200), (mkRat 19 200), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 119 600), (mkRat 119 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 182). -/
noncomputable def coordinateRow182 : Fin 9 → ℚ := ![(mkRat 43 800), (mkRat 43 800), (mkRat 19 200), (mkRat 19 200), (mkRat 81 800), (mkRat 81 800), (mkRat 81 800), (mkRat 157 800), (mkRat 81 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 183). -/
noncomputable def coordinateRow183 : Fin 9 → ℚ := ![(mkRat 117 2200), (mkRat 117 2200), (mkRat 107 1100), (mkRat 107 1100), (mkRat 107 1100), (mkRat 28 275), (mkRat 28 275), (mkRat 107 550), (mkRat 56 275)]
/-- Rational coefficient vector 184 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow184 : Fin 9 → ℚ := ![(mkRat (-207) 10), (mkRat (-207) 10), (mkRat 93 10), (mkRat 93 10), (mkRat 93 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat 93 10), (mkRat 93 10)]
/-- Rational coefficient vector 185 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow185 : Fin 9 → ℚ := ![(mkRat 917 10), (mkRat (-483) 10), (mkRat 917 10), (mkRat 917 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10)]
/-- Rational coefficient vector 186 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow186 : Fin 9 → ℚ := ![-70, 70, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 187 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow187 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -150, 150, 0, 0]
/-- Rational coefficient vector 188 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow188 : Fin 9 → ℚ := ![0, 0, 0, -200, -200, 200, -200, 200, 0]
/-- Rational coefficient vector 189 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow189 : Fin 9 → ℚ := ![0, 0, -100, 100, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 190 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow190 : Fin 9 → ℚ := ![0, 0, 0, 0, 320, -320, 0, -160, 160]
/-- Rational coefficient vector 191 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow191 : Fin 9 → ℚ := ![0, 0, 0, 0, -220, 220, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 192). -/
noncomputable def coordinateRow192 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 37 350), (mkRat 37 350), (mkRat 69 350), (mkRat 69 350)]
/-- Rational coefficient vector 193 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow193 : Fin 9 → ℚ := ![0, 0, 0, 0, -140, 140, 0, 70, -70]
/-- Rational coefficient vector 194 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow194 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, -110, 110]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 195). -/
noncomputable def coordinateRow195 : Fin 9 → ℚ := ![(mkRat 11 200), (mkRat 11 200), (mkRat 29 300), (mkRat 29 300), (mkRat 29 300), (mkRat 1 10), (mkRat 1 10), (mkRat 1 5), (mkRat 1 5)]
/-- Rational coefficient vector 196 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow196 : Fin 9 → ℚ := ![0, 0, 0, -200, 200, 0, 0, 0, 0]
/-- Rational coefficient vector 197 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow197 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 70, 70, 0, -70]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 198). -/
noncomputable def coordinateRow198 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 79 700), (mkRat 69 350), (mkRat 69 350)]
/-- Rational coefficient vector 199 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow199 : Fin 9 → ℚ := ![0, 0, 0, -150, -150, 0, 0, 150, 0]
/-- Rational coefficient vector 200 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow200 : Fin 9 → ℚ := ![0, 0, 0, 70, 70, -70, 70, -70, 0]
/-- Rational coefficient vector 201 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow201 : Fin 9 → ℚ := ![0, 0, 0, -120, -120, 240, 0, 120, -120]
/-- Rational coefficient vector 202 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow202 : Fin 9 → ℚ := ![0, 0, 0, -120, 120, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 203). -/
noncomputable def coordinateRow203 : Fin 9 → ℚ := ![(mkRat 117 2200), (mkRat 117 2200), (mkRat 107 1100), (mkRat 107 1100), (mkRat 107 1100), (mkRat 107 1100), (mkRat 117 1100), (mkRat 107 550), (mkRat 56 275)]
/-- Rational coefficient vector 204 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow204 : Fin 9 → ℚ := ![0, 0, 0, 110, 110, -220, 0, -110, 110]
/-- Rational coefficient vector 205 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow205 : Fin 9 → ℚ := ![0, 0, 0, -160, 160, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 206). -/
noncomputable def coordinateRow206 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 19 100), (mkRat 19 100)]
/-- Rational coefficient vector 207 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow207 : Fin 9 → ℚ := ![(mkRat 917 10), (mkRat (-483) 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat 917 10), (mkRat (-483) 10)]
/-- Rational coefficient vector 208 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow208 : Fin 9 → ℚ := ![0, 0, 0, 60, 60, 0, 0, -60, 0]
/-- Rational coefficient vector 209 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow209 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -70, 70, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 210). -/
noncomputable def coordinateRow210 : Fin 9 → ℚ := ![(mkRat 11 200), (mkRat 11 200), (mkRat 1 10), (mkRat 1 10), (mkRat 1 10), (mkRat 1 10), (mkRat 1 10), (mkRat 19 100), (mkRat 1 5)]
/-- Rational coefficient vector 211 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow211 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -110, 110, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 212). -/
noncomputable def coordinateRow212 : Fin 9 → ℚ := ![(mkRat 117 2200), (mkRat 117 2200), (mkRat 107 1100), (mkRat 107 1100), (mkRat 107 1100), (mkRat 107 1100), (mkRat 107 1100), (mkRat 56 275), (mkRat 56 275)]
/-- Rational coefficient vector 213 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow213 : Fin 9 → ℚ := ![(mkRat (-207) 10), (mkRat (-207) 10), (mkRat 93 10), (mkRat 93 10), (mkRat 93 10), (mkRat 93 10), (mkRat 93 10), (mkRat 93 10), (mkRat (-207) 10)]
/-- Rational coefficient vector 214 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow214 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -110, -110, 0, 110]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 215). -/
noncomputable def coordinateRow215 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 350), (mkRat 37 175)]
/-- Rational coefficient vector 216 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow216 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -1, -1, 0, 1]
/-- Rational coefficient vector 217 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow217 : Fin 9 → ℚ := ![0, 0, 0, 0, -2, 2, 0, 1, -1]
/-- Rational coefficient vector 218 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow218 : Fin 9 → ℚ := ![0, 0, 0, 1, 1, 0, 0, -1, 0]
/-- Rational coefficient vector 219 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow219 : Fin 9 → ℚ := ![0, 0, 0, 1, 1, -1, -1, -1, 1]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 220). -/
noncomputable def coordinateRow220 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 41 600), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 83 600), (mkRat 29 120)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 221). -/
noncomputable def coordinateRow221 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 83 600), (mkRat 29 120)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 222). -/
noncomputable def coordinateRow222 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 1 10), (mkRat 1 10), (mkRat 1 10), (mkRat 1 10), (mkRat 1 10), (mkRat 31 200), (mkRat 51 200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 223). -/
noncomputable def coordinateRow223 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 79 700), (mkRat 207 1400), (mkRat 69 280)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 224). -/
noncomputable def coordinateRow224 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 37 350), (mkRat 37 350), (mkRat 207 1400), (mkRat 69 280)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 225). -/
noncomputable def coordinateRow225 : Fin 9 → ℚ := ![(mkRat 3 50), (mkRat 3 50), (mkRat 19 200), (mkRat 19 200), (mkRat 19 200), (mkRat 19 200), (mkRat 19 200), (mkRat 31 200), (mkRat 1 4)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 226). -/
noncomputable def coordinateRow226 : Fin 9 → ℚ := ![(mkRat 29 600), (mkRat 29 600), (mkRat 29 300), (mkRat 29 300), (mkRat 31 300), (mkRat 31 300), (mkRat 31 300), (mkRat 91 600), (mkRat 149 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 227). -/
noncomputable def coordinateRow227 : Fin 9 → ℚ := ![(mkRat 19 400), (mkRat 19 400), (mkRat 19 200), (mkRat 81 800), (mkRat 81 800), (mkRat 81 800), (mkRat 81 800), (mkRat 31 200), (mkRat 1 4)]
/-- Rational coefficient vector 228 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow228 : Fin 9 → ℚ := ![-30, 30, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 229 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow229 : Fin 9 → ℚ := ![(mkRat 393 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat 393 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10)]
/-- Rational coefficient vector 230 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow230 : Fin 9 → ℚ := ![(mkRat (-69) 2), (mkRat (-69) 2), (mkRat 131 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat (-69) 2), (mkRat 131 2)]
/-- Rational coefficient vector 231 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow231 : Fin 9 → ℚ := ![0, 0, 0, 0, -140, 140, 0, 0, 0]
/-- Rational coefficient vector 232 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow232 : Fin 9 → ℚ := ![0, 0, 0, -150, 150, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 233). -/
noncomputable def coordinateRow233 : Fin 9 → ℚ := ![(mkRat 131 2600), (mkRat 131 2600), (mkRat 121 1300), (mkRat 131 1300), (mkRat 131 1300), (mkRat 131 1300), (mkRat 131 1300), (mkRat 393 2600), (mkRat 131 520)]
/-- Rational coefficient vector 234 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow234 : Fin 9 → ℚ := ![(mkRat 131 5), (mkRat 131 5), (mkRat 131 5), (mkRat (-69) 5), (mkRat (-69) 5), (mkRat (-69) 5), (mkRat (-69) 5), (mkRat 131 5), (mkRat (-69) 5)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 235). -/
noncomputable def coordinateRow235 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 93 800), (mkRat 31 200), (mkRat 107 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 236). -/
noncomputable def coordinateRow236 : Fin 9 → ℚ := ![(mkRat 7 200), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 9 80), (mkRat 3 25), (mkRat 31 200), (mkRat 107 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 237). -/
noncomputable def coordinateRow237 : Fin 9 → ℚ := ![(mkRat 41 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 117 1000), (mkRat 117 1000), (mkRat 19 125), (mkRat 269 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 238). -/
noncomputable def coordinateRow238 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 163 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 239). -/
noncomputable def coordinateRow239 : Fin 9 → ℚ := ![(mkRat 17 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 9 80), (mkRat 9 80), (mkRat 31 200), (mkRat 107 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 240). -/
noncomputable def coordinateRow240 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 2 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 161 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 241). -/
noncomputable def coordinateRow241 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 39 500), (mkRat 39 500), (mkRat 23 200), (mkRat 23 200), (mkRat 77 500), (mkRat 269 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 242). -/
noncomputable def coordinateRow242 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 47 600), (mkRat 47 600), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 161 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 243). -/
noncomputable def coordinateRow243 : Fin 9 → ℚ := ![(mkRat 173 4600), (mkRat 44 575), (mkRat 179 2300), (mkRat 179 2300), (mkRat 179 2300), (mkRat 531 4600), (mkRat 531 4600), (mkRat 88 575), (mkRat 247 920)]
/-- Rational coefficient vector 244 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow244 : Fin 9 → ℚ := ![-92, (mkRat 524 3), -92, -92, -92, (mkRat 524 3), -92, (mkRat 524 3), -92]
/-- Rational coefficient vector 245 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow245 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-400) 3), (mkRat 400 3), 0, 0]
/-- Rational coefficient vector 246 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow246 : Fin 9 → ℚ := ![(mkRat 655 6), (mkRat 655 6), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat 655 6), (mkRat 655 6), (mkRat (-115) 2), (mkRat (-115) 2)]
/-- Rational coefficient vector 247 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow247 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 248 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow248 : Fin 9 → ℚ := ![(mkRat 262 3), (mkRat 262 3), (mkRat 262 3), -46, -46, -46, -46, (mkRat 262 3), -46]
/-- Rational coefficient vector 249 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow249 : Fin 9 → ℚ := ![0, 0, 0, -300, 300, 0, 0, 0, 0]
/-- Rational coefficient vector 250 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow250 : Fin 9 → ℚ := ![0, (mkRat (-2300) 3), (mkRat 2300 3), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 251). -/
noncomputable def coordinateRow251 : Fin 9 → ℚ := ![(mkRat 131 3400), (mkRat 32 425), (mkRat 131 1700), (mkRat 131 1700), (mkRat 131 1700), (mkRat 393 3400), (mkRat 393 3400), (mkRat 131 850), (mkRat 917 3400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 252). -/
noncomputable def coordinateRow252 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 61 400), (mkRat 27 100)]
/-- Rational coefficient vector 253 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow253 : Fin 9 → ℚ := ![0, 0, -600, 600, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 254). -/
noncomputable def coordinateRow254 : Fin 9 → ℚ := ![(mkRat 13 350), (mkRat 107 1400), (mkRat 107 1400), (mkRat 107 1400), (mkRat 11 140), (mkRat 81 700), (mkRat 81 700), (mkRat 31 200), (mkRat 47 175)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 48 (vector 255). -/
noncomputable def coordinateRow255 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 250), (mkRat 19 250), (mkRat 31 400), (mkRat 31 400), (mkRat 231 2000), (mkRat 231 2000), (mkRat 31 200), (mkRat 269 1000)]
/-- Rational coefficient vector 256 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow256 : Fin 9 → ℚ := ![-92, (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, (mkRat 524 3), -92, -92, -92]
/-- Rational coefficient vector 257 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow257 : Fin 9 → ℚ := ![0, 0, (mkRat (-2000) 3), (mkRat 2000 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 258 for linear forms on the atom exponents in the 9-atom cover, part 48. -/
noncomputable def coordinateRow258 : Fin 9 → ℚ := ![0, (mkRat (-1700) 3), (mkRat 1700 3), 0, 0, 0, 0, 0, 0]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex0 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, ![-92, -92, -92, -92, (mkRat 524 3), (mkRat 1324 3), -92, -92, -92], coordinateRow14, ![400, 0, 400, 0, 0, -400, 0, 0, 0], coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex1 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow8, coordinateRow16],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow17, coordinateRow18, coordinateRow19, ![(mkRat (-1900) 3), 0, (mkRat (-1900) 3), 0, 0, (mkRat 1900 3), 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex2 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow20, coordinateRow16],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow21, coordinateRow18, coordinateRow22, coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex3 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow24, coordinateRow20, coordinateRow16],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow25, coordinateRow18, coordinateRow26, coordinateRow27, coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex4 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow8, coordinateRow28, coordinateRow16],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow29, coordinateRow13, coordinateRow17, coordinateRow19, coordinateRow30, ![0, 0, 0, 0, (mkRat (-1900) 3), (mkRat 1900 3), 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex5 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow20, coordinateRow28, coordinateRow16],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow29, coordinateRow13, coordinateRow21, coordinateRow22, coordinateRow30, coordinateRow31], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex6 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow24, coordinateRow20, coordinateRow28, coordinateRow16],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow29, coordinateRow25, coordinateRow26, coordinateRow27, coordinateRow30, coordinateRow31], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex7 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow24, coordinateRow20, coordinateRow28, coordinateRow32],
       ![coordinateRow9, coordinateRow10, coordinateRow33, coordinateRow29, coordinateRow25, coordinateRow26, ![393, 393, 993, -207, -207, 393, -207, -207, -207], coordinateRow34, coordinateRow35], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex8 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow24, ![(mkRat 131 3400), (mkRat 131 3400), (mkRat 32 425), (mkRat 131 1700), (mkRat 393 3400), (mkRat 393 3400), (mkRat 393 3400), (mkRat 131 680), (mkRat 393 1700)], coordinateRow28, coordinateRow32],
       ![coordinateRow9, coordinateRow10, coordinateRow33, coordinateRow29, coordinateRow25, coordinateRow36, ![(mkRat (-2227) 6), (mkRat (-2227) 6), (mkRat (-5627) 6), (mkRat 391 2), (mkRat 391 2), (mkRat (-2227) 6), (mkRat 391 2), (mkRat 391 2), (mkRat 391 2)], coordinateRow34, ![(mkRat 2489 6), (mkRat (-437) 2), (mkRat 2489 6), (mkRat (-437) 2), (mkRat 2489 6), (mkRat 2489 6), (mkRat (-437) 2), (mkRat (-437) 2), (mkRat (-437) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex9 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow20, coordinateRow28, coordinateRow32],
       ![coordinateRow9, coordinateRow10, coordinateRow33, coordinateRow29, coordinateRow13, coordinateRow21, ![0, 0, 0, 0, -600, 600, 0, 0, 0], coordinateRow34, coordinateRow35], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex10 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow7, coordinateRow8, ![(mkRat 103 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 297 2600), (mkRat 297 2600), (mkRat 303 2600), (mkRat 497 2600), (mkRat 3 13)]],
       ![coordinateRow9, ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)], coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, ![262, -138, 262, -138, 262, 262, -138, -138, -138], coordinateRow15, ![(mkRat 299 2), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-4303) 6), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex11 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow41, coordinateRow42, coordinateRow43, coordinateRow44, coordinateRow45, coordinateRow46, coordinateRow47, coordinateRow48],
       ![coordinateRow49, coordinateRow50, coordinateRow51, coordinateRow52, coordinateRow53, coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow57], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex12 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow41, coordinateRow42, coordinateRow43, coordinateRow44, coordinateRow45, coordinateRow47, coordinateRow58, coordinateRow48],
       ![coordinateRow49, coordinateRow50, coordinateRow51, coordinateRow52, coordinateRow53, coordinateRow59, coordinateRow56, coordinateRow60, coordinateRow61], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex13 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow41, coordinateRow42, coordinateRow43, coordinateRow44, coordinateRow45, coordinateRow46, coordinateRow47, coordinateRow62],
       ![coordinateRow49, coordinateRow50, coordinateRow51, coordinateRow52, coordinateRow63, coordinateRow54, coordinateRow64, coordinateRow65, coordinateRow66], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex14 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow41, coordinateRow42, coordinateRow43, coordinateRow45, coordinateRow46, coordinateRow67, coordinateRow68, coordinateRow62],
       ![coordinateRow49, coordinateRow50, coordinateRow51, coordinateRow69, coordinateRow54, coordinateRow64, coordinateRow70, coordinateRow71, coordinateRow72], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex15 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow41, coordinateRow42, coordinateRow43, coordinateRow45, coordinateRow46, coordinateRow67, coordinateRow47, coordinateRow62],
       ![coordinateRow49, coordinateRow50, coordinateRow51, coordinateRow69, coordinateRow54, coordinateRow64, coordinateRow73, coordinateRow74, coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex16 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow41, coordinateRow42, coordinateRow43, coordinateRow44, coordinateRow45, coordinateRow46, coordinateRow68, coordinateRow62],
       ![coordinateRow49, coordinateRow50, coordinateRow51, coordinateRow76, coordinateRow77, coordinateRow54, coordinateRow64, coordinateRow78, coordinateRow72], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex17 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow41, coordinateRow42, coordinateRow44, coordinateRow45, coordinateRow79, coordinateRow80, coordinateRow81, coordinateRow48],
       ![coordinateRow49, coordinateRow50, coordinateRow82, coordinateRow53, coordinateRow59, coordinateRow83, ![(mkRat (-3972) 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat (-1572) 13), (mkRat (-1572) 13), (mkRat 828 13), (mkRat 828 13), (mkRat 828 13), (mkRat 828 13)], ![0, 0, (mkRat (-3000) 13), (mkRat 3000 13), (mkRat 3000 13), (mkRat (-3000) 13), 0, 0, 0], coordinateRow84], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex18 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow41, coordinateRow42, coordinateRow44, coordinateRow45, coordinateRow79, coordinateRow80, coordinateRow58, coordinateRow48],
       ![coordinateRow49, coordinateRow50, coordinateRow82, coordinateRow53, coordinateRow59, coordinateRow83, ![(mkRat (-3972) 13), (mkRat 828 13), (mkRat (-3972) 13), (mkRat 828 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat 828 13), (mkRat 828 13), (mkRat 828 13)], ![0, 0, (mkRat 3400 13), (mkRat (-3400) 13), (mkRat (-3400) 13), (mkRat 3400 13), 0, 0, 0], coordinateRow61], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex19 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow41, coordinateRow42, coordinateRow44, coordinateRow45, coordinateRow79, coordinateRow47, coordinateRow58, coordinateRow48],
       ![coordinateRow49, coordinateRow50, coordinateRow82, coordinateRow53, coordinateRow59, coordinateRow85, coordinateRow86, coordinateRow60, coordinateRow61], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex20 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow41, coordinateRow42, coordinateRow44, coordinateRow45, coordinateRow46, coordinateRow79, coordinateRow47, coordinateRow48],
       ![coordinateRow49, coordinateRow50, coordinateRow82, coordinateRow53, coordinateRow54, coordinateRow55, coordinateRow85, coordinateRow86, coordinateRow57], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex21 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow41, coordinateRow42, coordinateRow44, coordinateRow45, coordinateRow46, coordinateRow79, coordinateRow81, coordinateRow48],
       ![coordinateRow49, coordinateRow50, coordinateRow82, coordinateRow53, coordinateRow54, coordinateRow55, coordinateRow83, ![(mkRat (-4965) 13), (mkRat 1035 13), (mkRat (-4965) 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat (-1965) 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13)], coordinateRow84], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex22 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow41, coordinateRow42, coordinateRow44, coordinateRow45, coordinateRow46, coordinateRow79, coordinateRow47, coordinateRow62],
       ![coordinateRow49, coordinateRow50, coordinateRow82, coordinateRow63, coordinateRow54, coordinateRow64, coordinateRow85, coordinateRow76, coordinateRow66], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex23 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow41, coordinateRow42, coordinateRow45, coordinateRow46, coordinateRow87, coordinateRow67, coordinateRow68, coordinateRow62],
       ![coordinateRow49, coordinateRow50, coordinateRow88, coordinateRow54, coordinateRow64, coordinateRow89, coordinateRow90, coordinateRow71, coordinateRow72], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex24 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow41, coordinateRow42, coordinateRow45, coordinateRow46, coordinateRow87, coordinateRow67, coordinateRow47, coordinateRow62],
       ![coordinateRow49, coordinateRow50, coordinateRow88, coordinateRow54, coordinateRow64, coordinateRow89, coordinateRow91, coordinateRow74, coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex25 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow41, coordinateRow42, coordinateRow45, coordinateRow46, coordinateRow87, coordinateRow79, coordinateRow47, coordinateRow62],
       ![coordinateRow49, coordinateRow50, coordinateRow88, coordinateRow54, coordinateRow64, ![(mkRat 3972 13), (mkRat (-828) 13), (mkRat 3972 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13)], coordinateRow92, coordinateRow76, coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex26 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow41, coordinateRow45, coordinateRow46, coordinateRow93, coordinateRow87, coordinateRow67, coordinateRow68, coordinateRow62],
       ![coordinateRow49, coordinateRow94, coordinateRow54, coordinateRow64, coordinateRow95, coordinateRow96, coordinateRow90, coordinateRow71, coordinateRow72], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex27 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow41, coordinateRow45, coordinateRow46, coordinateRow93, coordinateRow87, coordinateRow67, coordinateRow47, coordinateRow62],
       ![coordinateRow49, coordinateRow94, coordinateRow54, coordinateRow64, coordinateRow95, coordinateRow96, coordinateRow91, coordinateRow74, coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex28 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow41, coordinateRow45, coordinateRow46, coordinateRow93, coordinateRow87, coordinateRow79, coordinateRow47, coordinateRow62],
       ![coordinateRow49, coordinateRow94, coordinateRow54, coordinateRow64, coordinateRow95, ![(mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-3228) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 3972 13), (mkRat (-828) 13)], coordinateRow92, coordinateRow76, coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex29 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow41, coordinateRow45, coordinateRow46, coordinateRow93, coordinateRow79, coordinateRow47, coordinateRow97, coordinateRow62],
       ![coordinateRow49, coordinateRow94, coordinateRow54, coordinateRow64, coordinateRow82, coordinateRow51, coordinateRow76, coordinateRow98, coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex30 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow99, coordinateRow41, coordinateRow43, coordinateRow44, coordinateRow45, coordinateRow46, coordinateRow47, coordinateRow48],
       ![coordinateRow100, coordinateRow101, coordinateRow50, coordinateRow102, coordinateRow53, coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow57], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex31 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow99, coordinateRow41, coordinateRow43, coordinateRow44, coordinateRow45, coordinateRow47, coordinateRow58, coordinateRow48],
       ![coordinateRow100, coordinateRow101, coordinateRow50, coordinateRow102, coordinateRow53, coordinateRow59, coordinateRow56, coordinateRow60, coordinateRow61], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex32 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow99, coordinateRow41, coordinateRow43, coordinateRow44, coordinateRow45, coordinateRow46, coordinateRow47, coordinateRow62],
       ![coordinateRow100, coordinateRow101, coordinateRow50, coordinateRow102, coordinateRow63, coordinateRow54, coordinateRow64, coordinateRow65, coordinateRow66], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex33 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow99, coordinateRow41, coordinateRow43, coordinateRow45, coordinateRow46, coordinateRow67, coordinateRow68, coordinateRow62],
       ![coordinateRow100, coordinateRow101, coordinateRow50, coordinateRow103, coordinateRow54, coordinateRow64, coordinateRow70, coordinateRow71, coordinateRow72], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex34 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow99, coordinateRow41, coordinateRow43, coordinateRow45, coordinateRow46, coordinateRow67, coordinateRow47, coordinateRow62],
       ![coordinateRow100, coordinateRow101, coordinateRow50, coordinateRow103, coordinateRow54, coordinateRow64, coordinateRow73, coordinateRow74, coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex35 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow99, coordinateRow41, coordinateRow43, coordinateRow44, coordinateRow45, coordinateRow46, coordinateRow68, coordinateRow62],
       ![coordinateRow100, coordinateRow101, coordinateRow50, coordinateRow104, coordinateRow77, coordinateRow54, coordinateRow64, coordinateRow78, coordinateRow72], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex36 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow99, coordinateRow41, coordinateRow45, coordinateRow46, coordinateRow93, coordinateRow67, coordinateRow68, coordinateRow62],
       ![coordinateRow100, coordinateRow101, coordinateRow94, coordinateRow54, coordinateRow64, coordinateRow95, ![(mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat (-4573) 13), (mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat 2227 13), (mkRat 2227 13)], coordinateRow71, coordinateRow72], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex37 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow99, coordinateRow41, coordinateRow45, coordinateRow46, coordinateRow93, coordinateRow67, coordinateRow47, coordinateRow62],
       ![coordinateRow100, coordinateRow101, coordinateRow94, coordinateRow54, coordinateRow64, coordinateRow95, ![(mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat (-4573) 13), (mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat 5627 13), (mkRat (-1173) 13)], coordinateRow74, coordinateRow75], 0, []⟩

end LeanGoldbach.CubeRootNinePolytopePart48
