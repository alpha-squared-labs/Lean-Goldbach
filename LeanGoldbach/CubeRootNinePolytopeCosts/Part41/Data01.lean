/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootNinePolytopePart41

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 0). -/
noncomputable def coordinateRow0 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 31 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 1). -/
noncomputable def coordinateRow1 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 151 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 483 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 2). -/
noncomputable def coordinateRow2 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 111 1400), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 93 700), (mkRat 93 700), (mkRat 421 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 3). -/
noncomputable def coordinateRow3 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 11 80), (mkRat 483 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 4). -/
noncomputable def coordinateRow4 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 47 560), (mkRat 47 560), (mkRat 31 350), (mkRat 31 350), (mkRat 93 700), (mkRat 93 700), (mkRat 421 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 5). -/
noncomputable def coordinateRow5 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 427 3200), (mkRat 427 3200), (mkRat 483 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 6). -/
noncomputable def coordinateRow6 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 41 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 483 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 7). -/
noncomputable def coordinateRow7 : Fin 9 → ℚ := ![(mkRat 9 220), (mkRat 103 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 669 2200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 8). -/
noncomputable def coordinateRow8 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 359 2800), (mkRat 359 2800), (mkRat 421 1400)]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow9 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13)]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow10 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow11 : Fin 9 → ℚ := ![0, 0, (mkRat (-1400) 13), (mkRat 1400 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow12 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow13 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-2800) 13), (mkRat 2800 13), 0, 0, 0, 0]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow14 : Fin 9 → ℚ := ![(mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-2152) 13), (mkRat (-552) 13), (mkRat 2648 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 15 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow15 : Fin 9 → ℚ := ![(mkRat 1600 13), (mkRat 1600 13), 0, 0, (mkRat (-1600) 13), 0, 0, 0, 0]
/-- Rational coefficient vector 16 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow16 : Fin 9 → ℚ := ![(mkRat 2317 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 17). -/
noncomputable def coordinateRow17 : Fin 9 → ℚ := ![(mkRat 103 2200), (mkRat 103 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 82 275)]
/-- Rational coefficient vector 18 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow18 : Fin 9 → ℚ := ![(mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 19 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow19 : Fin 9 → ℚ := ![(mkRat 4400 13), 0, 0, 0, (mkRat (-2200) 13), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 20). -/
noncomputable def coordinateRow20 : Fin 9 → ℚ := ![(mkRat 97 2400), (mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 317 2400), (mkRat 317 2400), (mkRat 731 2400)]
/-- Rational coefficient vector 21 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow21 : Fin 9 → ℚ := ![(mkRat 2096 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-1104) 13)]
/-- Rational coefficient vector 22 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow22 : Fin 9 → ℚ := ![(mkRat (-759) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat 3641 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 23). -/
noncomputable def coordinateRow23 : Fin 9 → ℚ := ![(mkRat 59 1500), (mkRat 131 3000), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1000), (mkRat 131 1000), (mkRat 917 3000)]
/-- Rational coefficient vector 24 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow24 : Fin 9 → ℚ := ![(mkRat 1441 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 25). -/
noncomputable def coordinateRow25 : Fin 9 → ℚ := ![(mkRat 9 220), (mkRat 9 220), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 579 4400), (mkRat 579 4400), (mkRat 669 2200)]
/-- Rational coefficient vector 26 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow26 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-3752) 13), (mkRat (-552) 13), (mkRat 2648 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 27 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow27 : Fin 9 → ℚ := ![(mkRat (-2200) 13), (mkRat 2200 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 28 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow28 : Fin 9 → ℚ := ![(mkRat (-4965) 13), (mkRat 1035 13), (mkRat (-1965) 13), (mkRat (-1965) 13), (mkRat (-1965) 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 29). -/
noncomputable def coordinateRow29 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 317 2400), (mkRat 317 2400), (mkRat 359 1200)]
/-- Rational coefficient vector 30 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow30 : Fin 9 → ℚ := ![(mkRat (-4304) 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat 2096 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-1104) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 31). -/
noncomputable def coordinateRow31 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 17 200), (mkRat 9 100), (mkRat 9 100), (mkRat 13 100), (mkRat 13 100), (mkRat 3 10)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 32). -/
noncomputable def coordinateRow32 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 289 3200), (mkRat 289 3200), (mkRat 207 1600), (mkRat 207 1600), (mkRat 483 1600)]
/-- Rational coefficient vector 33 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow33 : Fin 9 → ℚ := ![(mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 4634 13), (mkRat (-966) 13), (mkRat (-966) 13)]
/-- Rational coefficient vector 34 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow34 : Fin 9 → ℚ := ![(mkRat (-6400) 13), 0, 0, 0, (mkRat 3200 13), 0, 0, 0, 0]
/-- Rational coefficient vector 35 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow35 : Fin 9 → ℚ := ![(mkRat 1834 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13)]
/-- Rational coefficient vector 36 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow36 : Fin 9 → ℚ := ![69, 69, -131, -131, 269, 69, -331, 69, 69]
/-- Rational coefficient vector 37 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow37 : Fin 9 → ℚ := ![(mkRat (-3766) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat 1834 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13)]
/-- Rational coefficient vector 38 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow38 : Fin 9 → ℚ := ![(mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-1883) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 2317 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 39). -/
noncomputable def coordinateRow39 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 69 800), (mkRat 69 800), (mkRat 179 2000), (mkRat 179 2000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 607 2000)]
/-- Rational coefficient vector 40 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow40 : Fin 9 → ℚ := ![(mkRat 5296 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat 2096 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13)]
/-- Rational coefficient vector 41 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow41 : Fin 9 → ℚ := ![(mkRat 2882 13), (mkRat (-1518) 13), (mkRat 2882 13), (mkRat 2882 13), (mkRat (-1518) 13), (mkRat (-1518) 13), (mkRat 2882 13), (mkRat (-1518) 13), (mkRat (-1518) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 42). -/
noncomputable def coordinateRow42 : Fin 9 → ℚ := ![(mkRat 9 220), (mkRat 9 220), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 283 2200), (mkRat 37 275), (mkRat 669 2200)]
/-- Rational coefficient vector 43 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow43 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-2152) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 44 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow44 : Fin 9 → ℚ := ![(mkRat (-1441) 13), (mkRat (-1441) 13), (mkRat (-1441) 13), (mkRat 2959 13), (mkRat 759 13), (mkRat 759 13), (mkRat (-3641) 13), (mkRat 759 13), (mkRat 759 13)]
/-- Rational coefficient vector 45 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow45 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-3200) 13), (mkRat 3200 13), 0, 0, 0, 0]
/-- Rational coefficient vector 46 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow46 : Fin 9 → ℚ := ![(mkRat 2317 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 2317 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 47 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow47 : Fin 9 → ℚ := ![(mkRat (-759) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat 3641 13), (mkRat (-759) 13), (mkRat (-759) 13)]
/-- Rational coefficient vector 48 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow48 : Fin 9 → ℚ := ![(mkRat (-6620) 13), (mkRat 1380 13), (mkRat (-2620) 13), (mkRat (-6620) 13), (mkRat 1380 13), (mkRat 1380 13), (mkRat 1380 13), (mkRat 1380 13), (mkRat 1380 13)]
/-- Rational coefficient vector 49 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow49 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-4000) 13), (mkRat 4000 13), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 50). -/
noncomputable def coordinateRow50 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 173 1400), (mkRat 93 700), (mkRat 421 1400)]
/-- Rational coefficient vector 51 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow51 : Fin 9 → ℚ := ![(mkRat 483 13), (mkRat 483 13), (mkRat (-917) 13), (mkRat 483 13), (mkRat 483 13), (mkRat 483 13), (mkRat (-2317) 13), (mkRat 483 13), (mkRat 483 13)]
/-- Rational coefficient vector 52 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow52 : Fin 9 → ℚ := ![(mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 53 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow53 : Fin 9 → ℚ := ![0, 0, 0, -200, 200, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 54). -/
noncomputable def coordinateRow54 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 83 1000), (mkRat 179 2000), (mkRat 179 2000), (mkRat 179 2000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 607 2000)]
/-- Rational coefficient vector 55 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow55 : Fin 9 → ℚ := ![(mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 56 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow56 : Fin 9 → ℚ := ![(mkRat (-1310) 13), (mkRat (-1310) 13), (mkRat (-1310) 13), (mkRat 2690 13), (mkRat 690 13), (mkRat 690 13), (mkRat (-1310) 13), (mkRat (-1310) 13), (mkRat 690 13)]
/-- Rational coefficient vector 57 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow57 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-2200) 13), (mkRat 2200 13), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 58). -/
noncomputable def coordinateRow58 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 359 4200), (mkRat 359 4200), (mkRat 359 4200), (mkRat 31 350), (mkRat 93 700), (mkRat 93 700), (mkRat 421 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 59). -/
noncomputable def coordinateRow59 : Fin 9 → ℚ := ![(mkRat 29 680), (mkRat 79 1700), (mkRat 29 340), (mkRat 29 340), (mkRat 29 340), (mkRat 303 3400), (mkRat 56 425), (mkRat 56 425), (mkRat 257 850)]
/-- Rational coefficient vector 60 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow60 : Fin 9 → ℚ := ![(mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 61 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow61 : Fin 9 → ℚ := ![(mkRat 1572 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13)]
/-- Rational coefficient vector 62 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow62 : Fin 9 → ℚ := ![(mkRat (-3400) 13), (mkRat 3400 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 63 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow63 : Fin 9 → ℚ := ![(mkRat 1173 13), (mkRat 1173 13), (mkRat (-2227) 13), (mkRat (-2227) 13), (mkRat (-5627) 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13)]
/-- Rational coefficient vector 64 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow64 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 65). -/
noncomputable def coordinateRow65 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 17 200), (mkRat 17 200), (mkRat 9 100), (mkRat 13 100), (mkRat 13 100), (mkRat 61 200)]
/-- Rational coefficient vector 66 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow66 : Fin 9 → ℚ := ![(mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat 496 13), (mkRat 496 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat (-1104) 13), (mkRat 496 13)]
/-- Rational coefficient vector 67 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow67 : Fin 9 → ℚ := ![269, 69, -131, -131, -131, 69, -131, 69, 69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 68). -/
noncomputable def coordinateRow68 : Fin 9 → ℚ := ![(mkRat 151 3200), (mkRat 151 3200), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 483 1600)]
/-- Rational coefficient vector 69 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow69 : Fin 9 → ℚ := ![69, 69, -131, -131, -331, 69, 69, 69, 69]
/-- Rational coefficient vector 70 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow70 : Fin 9 → ℚ := ![(mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat (-3228) 13), (mkRat (-828) 13), (mkRat 3972 13), (mkRat (-828) 13), (mkRat (-828) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 71). -/
noncomputable def coordinateRow71 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 19 225), (mkRat 19 225), (mkRat 317 3600), (mkRat 317 3600), (mkRat 469 3600), (mkRat 469 3600), (mkRat 109 360)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 72). -/
noncomputable def coordinateRow72 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 19 150), (mkRat 317 2400), (mkRat 731 2400)]
/-- Rational coefficient vector 73 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow73 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-3600) 13), (mkRat 3600 13), 0, 0, 0, 0]
/-- Rational coefficient vector 74 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow74 : Fin 9 → ℚ := ![(mkRat 2484 13), (mkRat 2484 13), (mkRat (-4716) 13), (mkRat (-4716) 13), (mkRat (-1116) 13), (mkRat 2484 13), (mkRat (-4716) 13), (mkRat 2484 13), (mkRat 2484 13)]
/-- Rational coefficient vector 75 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow75 : Fin 9 → ℚ := ![(mkRat 4304 13), (mkRat 1104 13), (mkRat (-2096) 13), (mkRat (-2096) 13), (mkRat (-2096) 13), (mkRat 1104 13), (mkRat (-2096) 13), (mkRat 1104 13), (mkRat 1104 13)]
/-- Rational coefficient vector 76 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow76 : Fin 9 → ℚ := ![(mkRat (-1518) 13), (mkRat (-1518) 13), (mkRat 2882 13), (mkRat 2882 13), (mkRat 682 13), (mkRat (-1518) 13), (mkRat 2882 13), (mkRat (-1518) 13), (mkRat (-1518) 13)]
/-- Rational coefficient vector 77 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow77 : Fin 9 → ℚ := ![-331, 69, -131, -131, -131, 69, 69, 69, 69]
/-- Rational coefficient vector 78 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow78 : Fin 9 → ℚ := ![69, 69, -131, 69, 69, 69, -331, 69, 69]
/-- Rational coefficient vector 79 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow79 : Fin 9 → ℚ := ![-2, 0, 0, 1, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 80 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow80 : Fin 9 → ℚ := ![-131, -131, -131, -131, 469, 69, -331, 69, 69]
/-- Rational coefficient vector 81 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow81 : Fin 9 → ℚ := ![-1, -1, 0, 0, 1, 0, 0, 0, 0]
/-- Rational coefficient vector 82 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow82 : Fin 9 → ℚ := ![-131, -131, -131, 269, 69, 69, -131, -131, 69]
/-- Rational coefficient vector 83 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow83 : Fin 9 → ℚ := ![-331, 69, -131, -331, 69, 69, 69, 69, 69]
/-- Rational coefficient vector 84 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow84 : Fin 9 → ℚ := ![-69, -69, 131, 131, 31, -69, 131, -69, -69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 85). -/
noncomputable def coordinateRow85 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 31 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 86). -/
noncomputable def coordinateRow86 : Fin 9 → ℚ := ![(mkRat 41 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 117 1000), (mkRat 117 1000), (mkRat 117 1000), (mkRat 38 125)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 87). -/
noncomputable def coordinateRow87 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 71 600), (mkRat 23 75)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 88). -/
noncomputable def coordinateRow88 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 59 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 93 800), (mkRat 93 800), (mkRat 49 160)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 89). -/
noncomputable def coordinateRow89 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 9 80), (mkRat 93 800), (mkRat 93 800), (mkRat 49 160)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 90). -/
noncomputable def coordinateRow90 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 2 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 75)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 91). -/
noncomputable def coordinateRow91 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 3 40), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 123 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 92). -/
noncomputable def coordinateRow92 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 39 500), (mkRat 39 500), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 77 250)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 93). -/
noncomputable def coordinateRow93 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 47 600), (mkRat 47 600), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 75)]
/-- Rational coefficient vector 94 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow94 : Fin 9 → ℚ := ![-207, 93, 93, -207, -207, 93, 93, -207, 93]
/-- Rational coefficient vector 95 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow95 : Fin 9 → ℚ := ![(mkRat 655 6), (mkRat 655 6), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat 655 6), (mkRat 655 6), (mkRat (-115) 2), (mkRat (-115) 2)]
/-- Rational coefficient vector 96 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow96 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, -300, 300, 0]
/-- Rational coefficient vector 97 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow97 : Fin 9 → ℚ := ![(mkRat (-800) 3), (mkRat (-800) 3), 0, 0, 0, 0, (mkRat 800 3), 0, 0]
/-- Rational coefficient vector 98 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow98 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3), 0, 0]
/-- Rational coefficient vector 99 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow99 : Fin 9 → ℚ := ![0, 0, 0, -300, 300, 0, 0, 0, 0]
/-- Rational coefficient vector 100 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow100 : Fin 9 → ℚ := ![(mkRat 345 2), (mkRat (-655) 2), (mkRat (-1655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2)]
/-- Rational coefficient vector 101 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow101 : Fin 9 → ℚ := ![-207, 393, 393, 393, -207, 393, -207, -207, -207]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 102). -/
noncomputable def coordinateRow102 : Fin 9 → ℚ := ![(mkRat 39 1000), (mkRat 19 250), (mkRat 39 500), (mkRat 39 500), (mkRat 39 500), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 153 500)]
/-- Rational coefficient vector 103 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow103 : Fin 9 → ℚ := ![(mkRat (-345) 2), (mkRat 655 2), (mkRat 1655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2)]
/-- Rational coefficient vector 104 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow104 : Fin 9 → ℚ := ![0, 0, -600, 600, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 105). -/
noncomputable def coordinateRow105 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 1100), (mkRat 83 1100), (mkRat 43 550), (mkRat 43 550), (mkRat 51 440), (mkRat 51 440), (mkRat 51 440), (mkRat 169 550)]
/-- Rational coefficient vector 106 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow106 : Fin 9 → ℚ := ![0, (mkRat (-800) 3), (mkRat 800 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 107 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow107 : Fin 9 → ℚ := ![(mkRat (-1100) 3), 0, (mkRat (-1100) 3), 0, 0, 0, (mkRat 1100 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 108). -/
noncomputable def coordinateRow108 : Fin 9 → ℚ := ![(mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 297 2600), (mkRat 297 2600), (mkRat 303 2600), (mkRat 4 13)]
/-- Rational coefficient vector 109 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow109 : Fin 9 → ℚ := ![-300, -300, 0, 0, 0, 0, 0, 300, 0]
/-- Rational coefficient vector 110 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow110 : Fin 9 → ℚ := ![(mkRat 1300 3), (mkRat 1300 3), 0, 0, 0, 0, (mkRat (-1300) 3), 0, 0]
/-- Rational coefficient vector 111 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow111 : Fin 9 → ℚ := ![0, -400, 400, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 112 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow112 : Fin 9 → ℚ := ![138, -662, -262, 138, 138, -262, 138, 138, 138]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 113). -/
noncomputable def coordinateRow113 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 183 1600), (mkRat 183 1600), (mkRat 93 800), (mkRat 49 160)]
/-- Rational coefficient vector 114 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow114 : Fin 9 → ℚ := ![-184, (mkRat 2648 3), (mkRat 1048 3), -184, -184, (mkRat 1048 3), -184, -184, -184]
/-- Rational coefficient vector 115 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow115 : Fin 9 → ℚ := ![0, -500, 500, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 116). -/
noncomputable def coordinateRow116 : Fin 9 → ℚ := ![(mkRat 1 24), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 75)]
/-- Rational coefficient vector 117 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow117 : Fin 9 → ℚ := ![(mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat 655 6), (mkRat 655 6), (mkRat 655 6), (mkRat (-115) 2)]
/-- Rational coefficient vector 118 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow118 : Fin 9 → ℚ := ![300, 300, 0, 0, 0, 0, 0, -300, 0]
/-- Rational coefficient vector 119 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow119 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-1300) 3), (mkRat 1300 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 120). -/
noncomputable def coordinateRow120 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 61 200)]
/-- Rational coefficient vector 121 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow121 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-1600) 3), (mkRat 1600 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 122). -/
noncomputable def coordinateRow122 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 1 13), (mkRat 297 2600), (mkRat 303 2600), (mkRat 303 2600), (mkRat 4 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 123). -/
noncomputable def coordinateRow123 : Fin 9 → ℚ := ![(mkRat 13 350), (mkRat 107 1400), (mkRat 107 1400), (mkRat 107 1400), (mkRat 11 140), (mkRat 81 700), (mkRat 81 700), (mkRat 81 700), (mkRat 431 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 124). -/
noncomputable def coordinateRow124 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 123 400)]
/-- Rational coefficient vector 125 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow125 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 126 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow126 : Fin 9 → ℚ := ![0, 0, (mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 127 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow127 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1300) 3), (mkRat 1300 3), 0, 0]
/-- Rational coefficient vector 128 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow128 : Fin 9 → ℚ := ![-138, 262, 262, 262, -138, 262, -138, -138, -138]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow129 : Fin 9 → ℚ := ![-538, 262, 262, -138, -138, 262, 262, -138, -138]
/-- Rational coefficient vector 130 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow130 : Fin 9 → ℚ := ![-69, 131, 331, -69, -69, 131, -69, -69, -69]
/-- Rational coefficient vector 131 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow131 : Fin 9 → ℚ := ![-269, 131, 131, -69, -69, 131, 131, -69, -69]
/-- Rational coefficient vector 132 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow132 : Fin 9 → ℚ := ![-69, 331, 131, -69, -69, 131, -69, -69, -69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 133). -/
noncomputable def coordinateRow133 : Fin 9 → ℚ := ![(mkRat 6 125), (mkRat 6 125), (mkRat 83 1000), (mkRat 83 1000), (mkRat 83 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 134). -/
noncomputable def coordinateRow134 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 11 80), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 135). -/
noncomputable def coordinateRow135 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 427 4800), (mkRat 427 4800), (mkRat 427 4800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 136). -/
noncomputable def coordinateRow136 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 173 1400), (mkRat 93 700), (mkRat 93 700), (mkRat 359 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 137). -/
noncomputable def coordinateRow137 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 151 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 138). -/
noncomputable def coordinateRow138 : Fin 9 → ℚ := ![(mkRat 139 3600), (mkRat 11 240), (mkRat 317 3600), (mkRat 317 3600), (mkRat 317 3600), (mkRat 469 3600), (mkRat 469 3600), (mkRat 469 3600), (mkRat 469 1800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 139). -/
noncomputable def coordinateRow139 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 83 1000), (mkRat 179 2000), (mkRat 179 2000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 140). -/
noncomputable def coordinateRow140 : Fin 9 → ℚ := ![(mkRat 59 1500), (mkRat 6 125), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 773 3000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 141). -/
noncomputable def coordinateRow141 : Fin 9 → ℚ := ![(mkRat 97 2400), (mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 317 2400), (mkRat 317 2400), (mkRat 317 2400), (mkRat 207 800)]
/-- Rational coefficient vector 142 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow142 : Fin 9 → ℚ := ![(mkRat 655 13), (mkRat 655 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat 655 13)]
/-- Rational coefficient vector 143 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow143 : Fin 9 → ℚ := ![(mkRat 1572 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13)]
/-- Rational coefficient vector 144 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow144 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1400) 13), (mkRat 1400 13), 0, 0]
/-- Rational coefficient vector 145 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow145 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0, 0]
/-- Rational coefficient vector 146 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow146 : Fin 9 → ℚ := ![(mkRat (-2421) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat (-2421) 13), (mkRat (-621) 13), (mkRat (-2421) 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat 2979 13)]
/-- Rational coefficient vector 147 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow147 : Fin 9 → ℚ := ![0, 0, (mkRat (-2000) 13), (mkRat 2000 13), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 148). -/
noncomputable def coordinateRow148 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 9 200), (mkRat 17 200), (mkRat 9 100), (mkRat 9 100), (mkRat 13 100), (mkRat 13 100), (mkRat 13 100), (mkRat 13 50)]
/-- Rational coefficient vector 149 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow149 : Fin 9 → ℚ := ![(mkRat (-690) 13), (mkRat (-2690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat 3310 13), (mkRat (-690) 13), (mkRat (-690) 13)]
/-- Rational coefficient vector 150 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow150 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat 3000 13), (mkRat 3000 13), 0, (mkRat (-3000) 13)]
/-- Rational coefficient vector 151 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow151 : Fin 9 → ℚ := ![69, 269, -131, 269, 69, -131, -331, 69, 69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 152). -/
noncomputable def coordinateRow152 : Fin 9 → ℚ := ![(mkRat 59 1500), (mkRat 131 3000), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 500)]
/-- Rational coefficient vector 153 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow153 : Fin 9 → ℚ := ![(mkRat (-1179) 13), (mkRat 4221 13), (mkRat (-1179) 13), (mkRat 2421 13), (mkRat 621 13), (mkRat (-1179) 13), (mkRat (-2979) 13), (mkRat 621 13), (mkRat 621 13)]
/-- Rational coefficient vector 154 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow154 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat 2400 13), (mkRat 2400 13), 0, (mkRat (-2400) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 155). -/
noncomputable def coordinateRow155 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 69 800), (mkRat 69 800), (mkRat 179 2000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 500)]
/-- Rational coefficient vector 156 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow156 : Fin 9 → ℚ := ![(mkRat (-524) 13), (mkRat 1876 13), (mkRat (-524) 13), (mkRat (-524) 13), (mkRat 1876 13), (mkRat (-524) 13), (mkRat (-1324) 13), (mkRat 276 13), (mkRat 276 13)]
/-- Rational coefficient vector 157 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow157 : Fin 9 → ℚ := ![(mkRat 1310 13), (mkRat (-4690) 13), (mkRat 1310 13), (mkRat (-2690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat 3310 13), (mkRat (-690) 13), (mkRat (-690) 13)]
/-- Rational coefficient vector 158 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow158 : Fin 9 → ℚ := ![(mkRat (-3000) 13), (mkRat 3000 13), 0, 0, 0, (mkRat (-3000) 13), (mkRat (-3000) 13), 0, (mkRat 3000 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 159). -/
noncomputable def coordinateRow159 : Fin 9 → ℚ := ![(mkRat 29 680), (mkRat 29 680), (mkRat 29 340), (mkRat 29 340), (mkRat 303 3400), (mkRat 56 425), (mkRat 56 425), (mkRat 56 425), (mkRat 883 3400)]
/-- Rational coefficient vector 160 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow160 : Fin 9 → ℚ := ![(mkRat (-2400) 13), (mkRat 2400 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 161 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow161 : Fin 9 → ℚ := ![(mkRat 3400 13), (mkRat (-3400) 13), 0, 0, 0, (mkRat 3400 13), (mkRat 3400 13), 0, (mkRat (-3400) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 162). -/
noncomputable def coordinateRow162 : Fin 9 → ℚ := ![(mkRat 159 3800), (mkRat 159 3800), (mkRat 331 3800), (mkRat 331 3800), (mkRat 331 3800), (mkRat 49 380), (mkRat 503 3800), (mkRat 503 3800), (mkRat 993 3800)]
/-- Rational coefficient vector 163 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow163 : Fin 9 → ℚ := ![(mkRat (-917) 26), (mkRat 3283 26), (mkRat (-917) 26), (mkRat (-917) 26), (mkRat 3283 26), (mkRat (-3717) 26), (mkRat 483 26), (mkRat 483 26), (mkRat 483 26)]
/-- Rational coefficient vector 164 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow164 : Fin 9 → ℚ := ![(mkRat 2489 26), (mkRat (-8911) 26), (mkRat 2489 26), (mkRat 2489 26), (mkRat (-8911) 26), (mkRat 2489 26), (mkRat 6289 26), (mkRat (-1311) 26), (mkRat (-1311) 26)]
/-- Rational coefficient vector 165 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow165 : Fin 9 → ℚ := ![(mkRat (-4000) 13), (mkRat 4000 13), 0, (mkRat (-4000) 13), (mkRat 4000 13), (mkRat (-4000) 13), (mkRat (-4000) 13), 0, (mkRat 4000 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 166). -/
noncomputable def coordinateRow166 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 427 3200), (mkRat 427 3200), (mkRat 207 800)]
/-- Rational coefficient vector 167 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow167 : Fin 9 → ℚ := ![(mkRat 3200 13), (mkRat (-3200) 13), 0, (mkRat 3200 13), (mkRat (-3200) 13), (mkRat 3200 13), (mkRat 3200 13), 0, (mkRat (-3200) 13)]
/-- Rational coefficient vector 168 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow168 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-3400) 13), (mkRat 3400 13), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 169). -/
noncomputable def coordinateRow169 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 289 3200), (mkRat 289 3200), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 800)]
/-- Rational coefficient vector 170 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow170 : Fin 9 → ℚ := ![(mkRat (-1656) 13), (mkRat (-1656) 13), (mkRat 3144 13), (mkRat (-1656) 13), (mkRat (-1656) 13), (mkRat (-1656) 13), (mkRat (-1656) 13), (mkRat (-1656) 13), (mkRat 3144 13)]
/-- Rational coefficient vector 171 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow171 : Fin 9 → ℚ := ![-200, 200, 0, 0, 0, -400, -400, 0, 400]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 172). -/
noncomputable def coordinateRow172 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 109 840), (mkRat 109 840), (mkRat 109 840), (mkRat 359 1400)]
/-- Rational coefficient vector 173 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow173 : Fin 9 → ℚ := ![(mkRat (-1500) 13), (mkRat 1500 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 174 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow174 : Fin 9 → ℚ := ![(mkRat 2100 13), (mkRat (-2100) 13), 0, 0, 0, (mkRat 4200 13), (mkRat 4200 13), 0, (mkRat (-4200) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 175). -/
noncomputable def coordinateRow175 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 317 2400), (mkRat 317 2400), (mkRat 317 2400), (mkRat 207 800)]
/-- Rational coefficient vector 176 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow176 : Fin 9 → ℚ := ![(mkRat 6456 13), (mkRat 1656 13), (mkRat (-3144) 13), (mkRat 6456 13), (mkRat 1656 13), (mkRat 6456 13), (mkRat 1656 13), (mkRat 1656 13), (mkRat (-7944) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 177). -/
noncomputable def coordinateRow177 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 500)]
/-- Rational coefficient vector 178 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow178 : Fin 9 → ℚ := ![(mkRat 1310 13), (mkRat (-4690) 13), (mkRat 1310 13), (mkRat 1310 13), (mkRat (-4690) 13), (mkRat 5310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13)]
/-- Rational coefficient vector 179 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow179 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-3800) 13), (mkRat 3800 13), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 180). -/
noncomputable def coordinateRow180 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 359 2800), (mkRat 359 2800), (mkRat 93 700), (mkRat 359 1400)]
/-- Rational coefficient vector 181 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow181 : Fin 9 → ℚ := ![(mkRat (-552) 13), (mkRat (-2152) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 182 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow182 : Fin 9 → ℚ := ![(mkRat 966 13), (mkRat 3766 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat (-4634) 13), (mkRat 966 13), (mkRat 966 13)]
/-- Rational coefficient vector 183 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow183 : Fin 9 → ℚ := ![0, 0, (mkRat (-3200) 13), (mkRat 3200 13), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 184). -/
noncomputable def coordinateRow184 : Fin 9 → ℚ := ![(mkRat 9 220), (mkRat 103 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 37 275), (mkRat 283 1100)]
/-- Rational coefficient vector 185 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow185 : Fin 9 → ℚ := ![(mkRat 3766 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 3766 13), (mkRat 966 13), (mkRat 3766 13), (mkRat 966 13), (mkRat 966 13), (mkRat (-4634) 13)]
/-- Rational coefficient vector 186 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow186 : Fin 9 → ℚ := ![0, 0, -200, 200, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 187 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow187 : Fin 9 → ℚ := ![(mkRat 759 13), (mkRat 2959 13), (mkRat 759 13), (mkRat 759 13), (mkRat 759 13), (mkRat (-1441) 13), (mkRat (-3641) 13), (mkRat 759 13), (mkRat 759 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 188). -/
noncomputable def coordinateRow188 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 427 1600)]
/-- Rational coefficient vector 189 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow189 : Fin 9 → ℚ := ![(mkRat 655 13), (mkRat 655 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat 655 13), (mkRat 655 13), (mkRat (-345) 13), (mkRat (-345) 13)]
/-- Rational coefficient vector 190 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow190 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1600) 13), (mkRat (-1600) 13), 0, (mkRat 1600 13)]
/-- Rational coefficient vector 191 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow191 : Fin 9 → ℚ := ![(mkRat (-2421) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat (-2421) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat 2979 13), (mkRat (-621) 13), (mkRat (-621) 13)]
/-- Rational coefficient vector 192 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow192 : Fin 9 → ℚ := ![(mkRat (-3000) 13), (mkRat 3000 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 193 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow193 : Fin 9 → ℚ := ![(mkRat (-1656) 13), (mkRat (-1656) 13), (mkRat 3144 13), (mkRat (-1656) 13), (mkRat (-1656) 13), (mkRat 3144 13), (mkRat 3144 13), (mkRat (-1656) 13), (mkRat (-1656) 13)]
/-- Rational coefficient vector 194 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow194 : Fin 9 → ℚ := ![-200, 200, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 195 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow195 : Fin 9 → ℚ := ![(mkRat 3766 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 3766 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat (-4634) 13), (mkRat 966 13), (mkRat 966 13)]
/-- Rational coefficient vector 196 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow196 : Fin 9 → ℚ := ![(mkRat (-2200) 13), (mkRat 2200 13), (mkRat 2200 13), (mkRat (-2200) 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 197 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow197 : Fin 9 → ℚ := ![(mkRat 3200 13), (mkRat (-3200) 13), (mkRat (-3200) 13), (mkRat 3200 13), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 198). -/
noncomputable def coordinateRow198 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 359 2800), (mkRat 359 2800), (mkRat 359 2800), (mkRat 731 2800)]
/-- Rational coefficient vector 199 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow199 : Fin 9 → ℚ := ![(mkRat (-552) 13), (mkRat (-2152) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13)]
/-- Rational coefficient vector 200 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow200 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-2800) 13), (mkRat 2800 13), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 201). -/
noncomputable def coordinateRow201 : Fin 9 → ℚ := ![(mkRat 9 220), (mkRat 103 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 579 2200)]
/-- Rational coefficient vector 202 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow202 : Fin 9 → ℚ := ![(mkRat 3766 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 3766 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat (-1834) 13), (mkRat (-1834) 13), (mkRat 966 13)]
/-- Rational coefficient vector 203 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow203 : Fin 9 → ℚ := ![(mkRat (-2959) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-2959) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat (-759) 13)]
/-- Rational coefficient vector 204 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow204 : Fin 9 → ℚ := ![(mkRat 759 13), (mkRat 2959 13), (mkRat 759 13), (mkRat 759 13), (mkRat 759 13), (mkRat (-1441) 13), (mkRat (-1441) 13), (mkRat (-1441) 13), (mkRat 759 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 205). -/
noncomputable def coordinateRow205 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 41 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 800)]
/-- Rational coefficient vector 206 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow206 : Fin 9 → ℚ := ![(mkRat 310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 310 13), (mkRat 310 13), (mkRat 310 13), (mkRat 310 13)]
/-- Rational coefficient vector 207 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow207 : Fin 9 → ℚ := ![(mkRat 552 13), (mkRat 2152 13), (mkRat 552 13), (mkRat 552 13), (mkRat 552 13), (mkRat 552 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat (-1048) 13)]
/-- Rational coefficient vector 208 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow208 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-2800) 13), (mkRat (-2800) 13), 0, (mkRat 2800 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 41 (vector 209). -/
noncomputable def coordinateRow209 : Fin 9 → ℚ := ![(mkRat 103 2200), (mkRat 103 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 283 1100)]
/-- Rational coefficient vector 210 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow210 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-2200) 13), (mkRat (-2200) 13), 0, (mkRat 2200 13)]
/-- Rational coefficient vector 211 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow211 : Fin 9 → ℚ := ![(mkRat 552 13), (mkRat 2152 13), (mkRat 552 13), (mkRat 552 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat 552 13)]
/-- Rational coefficient vector 212 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow212 : Fin 9 → ℚ := ![269, 69, -131, 269, 69, 269, 69, 69, -331]
/-- Rational coefficient vector 213 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow213 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, -1, -1, 0, 1]
/-- Rational coefficient vector 214 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow214 : Fin 9 → ℚ := ![1, -1, 0, 0, 0, 1, 1, 0, -1]
/-- Rational coefficient vector 215 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow215 : Fin 9 → ℚ := ![-169, -169, 131, -269, -69, -169, 31, -69, 231]
/-- Rational coefficient vector 216 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow216 : Fin 9 → ℚ := ![219, 119, -131, 269, 69, 169, -31, 69, -231]
/-- Rational coefficient vector 217 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow217 : Fin 9 → ℚ := ![1, -1, 0, 0, 0, 2, 2, 0, -2]
/-- Rational coefficient vector 218 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow218 : Fin 9 → ℚ := ![269, 69, -131, 269, 69, -131, -331, 69, 69]
/-- Rational coefficient vector 219 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow219 : Fin 9 → ℚ := ![131, -469, 131, 131, -469, 531, -69, -69, -69]
/-- Rational coefficient vector 220 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow220 : Fin 9 → ℚ := ![1, -1, 0, 1, -1, 1, 1, 0, -1]
/-- Rational coefficient vector 221 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow221 : Fin 9 → ℚ := ![69, 269, 69, 69, 69, -131, -131, -131, 69]
/-- Rational coefficient vector 222 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow222 : Fin 9 → ℚ := ![1, -1, -1, 1, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 223 for linear forms on the atom exponents in the 9-atom cover, part 41. -/
noncomputable def coordinateRow223 : Fin 9 → ℚ := ![-269, -69, 131, -269, -69, 131, 131, 131, -69]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex0 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow15, ![(mkRat (-4400) 13), 0, 0, 0, (mkRat 2200 13), 0, 0, 0, 0], coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex1 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow18, coordinateRow19, ![(mkRat (-3283) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat 3717 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex2 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow20, coordinateRow6, coordinateRow7],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow21, ![(mkRat (-3972) 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat (-1572) 13), (mkRat (-1572) 13), (mkRat 828 13), (mkRat 828 13), (mkRat 828 13), (mkRat 828 13)], coordinateRow15, coordinateRow22], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex3 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow20, coordinateRow7, coordinateRow23],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow21, ![(mkRat (-1572) 13), (mkRat 3228 13), (mkRat (-1572) 13), (mkRat (-1572) 13), (mkRat (-3972) 13), (mkRat 828 13), (mkRat 828 13), (mkRat 828 13), (mkRat 828 13)], coordinateRow24, ![(mkRat (-3000) 13), (mkRat (-3000) 13), 0, 0, (mkRat 3000 13), 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex4 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow7, coordinateRow8, coordinateRow25],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow26, coordinateRow27, coordinateRow16, ![(mkRat (-2200) 13), (mkRat (-2200) 13), 0, 0, (mkRat 2200 13), 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex5 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow7, coordinateRow23, coordinateRow25],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow26, coordinateRow24, coordinateRow28, ![(mkRat 1441 13), (mkRat (-2959) 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat 3641 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex6 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow29, coordinateRow6, coordinateRow17],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow30, ![(mkRat 5628 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat (-1572) 13), (mkRat (-6372) 13), (mkRat 828 13), (mkRat 828 13), (mkRat 828 13), (mkRat 828 13)], coordinateRow18, coordinateRow22], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex7 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow31, coordinateRow32, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow33, coordinateRow18, ![469, 69, -131, -131, 69, 69, -331, 69, 69], coordinateRow34, coordinateRow35], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex8 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow31, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow33, coordinateRow18, coordinateRow36, coordinateRow19, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex9 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow7, coordinateRow32, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow33, ![(mkRat 2152 13), (mkRat 2152 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat 552 13), (mkRat 552 13), (mkRat (-2648) 13), (mkRat 552 13), (mkRat 552 13)], ![(mkRat (-5159) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat 3641 13), (mkRat (-759) 13), (mkRat (-759) 13)], ![(mkRat 1104 13), (mkRat 1104 13), (mkRat (-2096) 13), (mkRat (-2096) 13), (mkRat 4304 13), (mkRat 1104 13), (mkRat (-5296) 13), (mkRat 1104 13), (mkRat 1104 13)], coordinateRow35], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex10 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow7, coordinateRow32, coordinateRow8, coordinateRow25],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow38, coordinateRow27, ![(mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat 3752 13), (mkRat 552 13), (mkRat (-2648) 13), (mkRat 552 13), (mkRat 552 13)], ![(mkRat 427 2), (mkRat (-49) 26), (mkRat 2751 26), (mkRat 2751 26), (mkRat (-1449) 26), (mkRat (-1449) 26), (mkRat 1351 26), (mkRat (-1449) 26), (mkRat (-1449) 26)], ![(mkRat (-2959) 26), (mkRat (-2959) 26), (mkRat 1441 26), (mkRat 1441 26), (mkRat (-759) 26), (mkRat (-759) 26), (mkRat 3641 26), (mkRat (-759) 26), (mkRat (-759) 26)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex11 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow7, coordinateRow32, coordinateRow39, coordinateRow25],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow38, coordinateRow27, coordinateRow40, ![-610, (mkRat 70 13), (mkRat (-3930) 13), (mkRat (-3930) 13), (mkRat 2070 13), (mkRat 2070 13), (mkRat (-1930) 13), (mkRat 2070 13), (mkRat 2070 13)], coordinateRow41], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex12 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow7, coordinateRow39, coordinateRow23, coordinateRow25],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow38, coordinateRow24, ![(mkRat (-1310) 13), (mkRat (-1310) 13), (mkRat (-1310) 13), (mkRat (-1310) 13), (mkRat 4690 13), (mkRat 690 13), (mkRat (-3310) 13), (mkRat 690 13), (mkRat 690 13)], coordinateRow28, coordinateRow41], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex13 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow42, coordinateRow7, coordinateRow32, coordinateRow8, coordinateRow25],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow43, coordinateRow44, coordinateRow27, coordinateRow45, coordinateRow46, coordinateRow47], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex14 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow42, coordinateRow7, coordinateRow32, coordinateRow39, coordinateRow25],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow43, coordinateRow44, coordinateRow27, coordinateRow40, coordinateRow48, coordinateRow41], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex15 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow42, coordinateRow7, coordinateRow39, coordinateRow23, coordinateRow25],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow43, coordinateRow44, coordinateRow24, coordinateRow49, coordinateRow28, coordinateRow41], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex16 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow42, coordinateRow50, coordinateRow7, coordinateRow32, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow43, ![(mkRat (-2200) 13), (mkRat (-2200) 13), 0, (mkRat 2200 13), 0, 0, 0, 0, 0], coordinateRow51, coordinateRow27, coordinateRow45, coordinateRow35], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex17 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow6, coordinateRow50, coordinateRow31, coordinateRow32, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow52, coordinateRow18, coordinateRow51, ![400, 0, 0, -200, 0, 0, 0, 0, 0], coordinateRow34, coordinateRow35], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex18 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow6, coordinateRow50, coordinateRow31, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow52, coordinateRow18, coordinateRow51, coordinateRow53, coordinateRow19, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex19 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow6, coordinateRow50, coordinateRow7, coordinateRow32, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow52, ![(mkRat 1600 13), (mkRat 1600 13), 0, (mkRat (-1600) 13), 0, 0, 0, 0, 0], coordinateRow51, ![(mkRat (-4400) 13), 0, 0, (mkRat 2200 13), 0, 0, 0, 0, 0], coordinateRow45, coordinateRow35], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex20 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow54, coordinateRow42, coordinateRow7, coordinateRow32, coordinateRow8, coordinateRow25],
       ![coordinateRow9, coordinateRow10, coordinateRow55, coordinateRow56, coordinateRow57, coordinateRow27, coordinateRow45, coordinateRow46, coordinateRow47], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex21 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow54, coordinateRow42, coordinateRow7, coordinateRow32, coordinateRow39, coordinateRow25],
       ![coordinateRow9, coordinateRow10, coordinateRow55, coordinateRow56, coordinateRow57, coordinateRow27, coordinateRow40, coordinateRow48, coordinateRow41], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex22 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow54, coordinateRow42, coordinateRow7, coordinateRow39, coordinateRow23, coordinateRow25],
       ![coordinateRow9, coordinateRow10, coordinateRow55, coordinateRow56, coordinateRow57, coordinateRow24, coordinateRow49, coordinateRow28, coordinateRow41], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex23 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow54, coordinateRow42, coordinateRow50, coordinateRow7, coordinateRow32, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow55, coordinateRow56, ![(mkRat (-759) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat (-759) 13)], coordinateRow51, coordinateRow27, coordinateRow45, coordinateRow35], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex24 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow29, coordinateRow58, coordinateRow59],
       ![coordinateRow9, coordinateRow60, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow30, coordinateRow61, ![(mkRat 5649 13), (mkRat (-2751) 13), (mkRat (-2751) 13), (mkRat (-2751) 13), (mkRat (-6951) 13), (mkRat 1449 13), (mkRat 1449 13), (mkRat 1449 13), (mkRat 1449 13)], coordinateRow62], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex25 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow29, coordinateRow6, coordinateRow59],
       ![coordinateRow9, coordinateRow60, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow30, ![(mkRat 4800 13), 0, 0, 0, (mkRat (-2400) 13), 0, 0, 0, 0], ![(mkRat (-2152) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 2648 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13)], coordinateRow63], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex26 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow20, coordinateRow6, coordinateRow59],
       ![coordinateRow9, coordinateRow60, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow21, ![(mkRat (-4800) 13), 0, 0, 0, (mkRat 2400 13), 0, 0, 0, 0], coordinateRow64, coordinateRow63], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex27 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow65, coordinateRow4, coordinateRow29, coordinateRow58, coordinateRow59],
       ![coordinateRow66, coordinateRow60, coordinateRow11, coordinateRow12, coordinateRow67, coordinateRow13, coordinateRow61, ![0, (mkRat (-4200) 13), 0, 0, (mkRat (-4200) 13), 0, (mkRat 4200 13), 0, 0], coordinateRow62], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex28 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow65, coordinateRow4, coordinateRow29, coordinateRow6, coordinateRow59],
       ![coordinateRow66, coordinateRow60, coordinateRow11, coordinateRow12, coordinateRow67, coordinateRow13, ![(mkRat 1572 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13)], ![0, (mkRat 1600 13), 0, 0, (mkRat 1600 13), 0, (mkRat (-1600) 13), 0, 0], ![(mkRat (-3400) 13), 0, 0, 0, (mkRat (-3400) 13), 0, (mkRat 3400 13), 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex29 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow65, coordinateRow4, coordinateRow29, coordinateRow6, coordinateRow68],
       ![coordinateRow66, coordinateRow60, coordinateRow11, coordinateRow12, coordinateRow69, coordinateRow13, coordinateRow70, coordinateRow18, ![(mkRat 3200 13), 0, 0, 0, (mkRat 3200 13), 0, (mkRat (-3200) 13), 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex30 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow65, coordinateRow4, coordinateRow6, coordinateRow71, coordinateRow68],
       ![coordinateRow66, coordinateRow60, coordinateRow11, coordinateRow12, coordinateRow69, coordinateRow33, coordinateRow18, ![(mkRat 1242 13), (mkRat 1242 13), (mkRat (-2358) 13), (mkRat (-2358) 13), (mkRat 4842 13), (mkRat 1242 13), (mkRat (-5958) 13), (mkRat 1242 13), (mkRat 1242 13)], coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex31 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow65, coordinateRow6, coordinateRow72, coordinateRow71, coordinateRow68],
       ![coordinateRow66, coordinateRow60, coordinateRow11, coordinateRow52, coordinateRow69, coordinateRow18, ![(mkRat 828 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat 828 13), (mkRat 828 13), (mkRat 828 13), (mkRat (-3972) 13), (mkRat 828 13), (mkRat 828 13)], coordinateRow73, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex32 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow31, coordinateRow71, coordinateRow68],
       ![coordinateRow66, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow33, coordinateRow18, ![-69, -69, 131, 131, 331, -69, -69, -69, -69], coordinateRow74, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex33 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow31, coordinateRow68, coordinateRow17],
       ![coordinateRow66, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow33, coordinateRow18, coordinateRow36, coordinateRow75, coordinateRow76], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex34 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow29, coordinateRow6, coordinateRow68, coordinateRow17],
       ![coordinateRow66, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow70, coordinateRow18, coordinateRow75, coordinateRow22], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex35 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow6, coordinateRow50, coordinateRow31, coordinateRow71, coordinateRow68],
       ![coordinateRow66, coordinateRow10, coordinateRow11, coordinateRow52, coordinateRow18, coordinateRow51, ![-138, -138, 262, 62, 262, -138, 262, -138, -138], coordinateRow74, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex36 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow6, coordinateRow50, coordinateRow31, coordinateRow68, coordinateRow17],
       ![coordinateRow66, coordinateRow10, coordinateRow11, coordinateRow52, coordinateRow18, coordinateRow51, coordinateRow53, coordinateRow75, coordinateRow76], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex37 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow6, coordinateRow50, coordinateRow72, coordinateRow71, coordinateRow68],
       ![coordinateRow66, coordinateRow10, coordinateRow11, coordinateRow52, coordinateRow18, ![(mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat 2317 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13)], ![(mkRat 1656 13), (mkRat 1656 13), (mkRat (-3144) 13), (mkRat (-744) 13), (mkRat (-3144) 13), (mkRat 1656 13), (mkRat (-3144) 13), (mkRat 1656 13), (mkRat 1656 13)], coordinateRow73, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex38 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow92, coordinateRow93],
       ![coordinateRow94, coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, ![400, 0, 400, 0, 0, 0, -400, 0, 0], coordinateRow100, coordinateRow101], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex39 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow102, coordinateRow93],
       ![coordinateRow94, coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, ![538, -262, -262, 138, 138, -262, -262, 138, 138], coordinateRow103, coordinateRow104], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex40 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow105, coordinateRow89, coordinateRow90, coordinateRow92, coordinateRow93],
       ![coordinateRow94, coordinateRow95, coordinateRow96, coordinateRow106, coordinateRow107, coordinateRow98, coordinateRow99, ![(mkRat 1345 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat 345 2)], coordinateRow101], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex41 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow89, coordinateRow90, coordinateRow108, coordinateRow91, coordinateRow92, coordinateRow93],
       ![coordinateRow94, coordinateRow95, coordinateRow109, coordinateRow98, coordinateRow99, coordinateRow110, coordinateRow111, coordinateRow100, coordinateRow101], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex42 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow89, coordinateRow90, coordinateRow108, coordinateRow91, coordinateRow102, coordinateRow93],
       ![coordinateRow94, coordinateRow95, coordinateRow109, coordinateRow98, coordinateRow99, coordinateRow110, coordinateRow112, coordinateRow103, coordinateRow104], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex43 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow89, coordinateRow90, coordinateRow108, coordinateRow113, coordinateRow102, coordinateRow93],
       ![coordinateRow94, coordinateRow95, coordinateRow109, coordinateRow98, coordinateRow99, ![(mkRat 3497 6), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2)], coordinateRow114, coordinateRow115, coordinateRow104], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex44 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow85, coordinateRow86, coordinateRow89, coordinateRow90, coordinateRow116, coordinateRow108, coordinateRow91, coordinateRow92, coordinateRow93],
       ![coordinateRow94, coordinateRow117, coordinateRow98, coordinateRow99, coordinateRow118, coordinateRow119, coordinateRow111, coordinateRow100, coordinateRow101], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex45 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow85, coordinateRow86, coordinateRow89, coordinateRow90, coordinateRow116, coordinateRow108, coordinateRow91, coordinateRow102, coordinateRow93],
       ![coordinateRow94, coordinateRow117, coordinateRow98, coordinateRow99, coordinateRow118, coordinateRow119, coordinateRow112, coordinateRow103, coordinateRow104], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex46 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow85, coordinateRow86, coordinateRow89, coordinateRow90, coordinateRow116, coordinateRow108, coordinateRow113, coordinateRow102, coordinateRow93],
       ![coordinateRow94, coordinateRow117, coordinateRow98, coordinateRow99, coordinateRow118, ![(mkRat 299 2), (mkRat (-4303) 6), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 3497 6), (mkRat 299 2)], coordinateRow114, coordinateRow115, coordinateRow104], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex47 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow85, coordinateRow86, coordinateRow89, coordinateRow90, coordinateRow116, coordinateRow120, coordinateRow113, coordinateRow102, coordinateRow93],
       ![coordinateRow94, coordinateRow117, coordinateRow98, coordinateRow99, ![(mkRat 807 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2)], ![-138, 662, 262, -138, -138, 262, 262, -538, -138], coordinateRow121, coordinateRow115, coordinateRow104], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex48 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow105, coordinateRow122, coordinateRow123, coordinateRow90, coordinateRow124],
       ![coordinateRow125, coordinateRow95, coordinateRow96, coordinateRow106, coordinateRow126, coordinateRow127, ![(mkRat (-1400) 3), 0, 0, (mkRat (-1400) 3), 0, (mkRat 1400 3), 0, 0, 0], ![300, 0, 0, 0, 300, -300, 0, 0, 0], coordinateRow128], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex49 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow105, coordinateRow122, coordinateRow123, coordinateRow124, ![(mkRat 5 136), (mkRat 131 1700), (mkRat 131 1700), (mkRat 131 1700), (mkRat 131 1700), (mkRat 393 3400), (mkRat 393 3400), (mkRat 393 3400), (mkRat 131 425)]],
       ![coordinateRow125, coordinateRow95, coordinateRow96, coordinateRow106, coordinateRow126, coordinateRow127, ![0, 0, 0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0, 0], ![262, 262, 262, 262, 262, -138, -138, -138, -138], ![(mkRat (-1700) 3), 0, 0, 0, (mkRat (-1700) 3), (mkRat 1700 3), 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex50 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow105, coordinateRow122, coordinateRow89, coordinateRow90, coordinateRow124],
       ![coordinateRow125, coordinateRow95, coordinateRow96, coordinateRow106, coordinateRow126, ![(mkRat (-1300) 3), 0, 0, (mkRat (-1300) 3), 0, 0, (mkRat 1300 3), 0, 0], ![(mkRat 800 3), 0, 0, (mkRat 800 3), 0, (mkRat (-800) 3), 0, 0, 0], coordinateRow99, coordinateRow128], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex51 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow105, coordinateRow89, coordinateRow90, coordinateRow124, coordinateRow93],
       ![coordinateRow125, coordinateRow95, coordinateRow96, coordinateRow106, coordinateRow107, coordinateRow98, coordinateRow99, coordinateRow129, ![600, 0, 0, 600, 0, 0, -600, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex52 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow90, coordinateRow124, coordinateRow102, coordinateRow93],
       ![coordinateRow125, coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow129, ![500, 0, 500, 0, 0, 0, -500, 0, 0], coordinateRow104], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex53 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow89, coordinateRow90, coordinateRow124, coordinateRow113, coordinateRow102, coordinateRow93],
       ![coordinateRow125, coordinateRow95, coordinateRow109, coordinateRow98, coordinateRow99, coordinateRow129, ![(mkRat 1600 3), (mkRat 1600 3), 0, 0, 0, 0, (mkRat (-1600) 3), 0, 0], coordinateRow115, coordinateRow104], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex54 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow85, coordinateRow86, coordinateRow89, coordinateRow90, coordinateRow124, coordinateRow120, coordinateRow113, coordinateRow102, coordinateRow93],
       ![coordinateRow125, coordinateRow117, coordinateRow98, coordinateRow99, coordinateRow129, ![400, 400, 0, 0, 0, 0, 0, -400, 0], coordinateRow121, coordinateRow115, coordinateRow104], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex55 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow133, coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow141],
       ![coordinateRow142, coordinateRow12, coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow147, ![(mkRat 1035 13), (mkRat 4035 13), (mkRat (-1965) 13), (mkRat 4035 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat (-1965) 13), (mkRat 1035 13), (mkRat (-1965) 13)], ![(mkRat (-828) 13), (mkRat (-3228) 13), (mkRat 1572 13), (mkRat (-3228) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat 3972 13), (mkRat (-828) 13), (mkRat (-828) 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex56 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow133, coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow148],
       ![coordinateRow142, coordinateRow12, coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow149, coordinateRow150, coordinateRow151], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex57 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow133, coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow138, coordinateRow139, coordinateRow152, coordinateRow141],
       ![coordinateRow142, coordinateRow12, coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow153, coordinateRow147, ![(mkRat (-1035) 13), (mkRat (-4035) 13), (mkRat 1965 13), (mkRat (-4035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat 1965 13), (mkRat (-1035) 13), (mkRat 1965 13)], coordinateRow154], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 9-atom cover, part 41. -/
noncomputable def quadratureSimplex58 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow133, coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow139, coordinateRow155, coordinateRow152, coordinateRow141],
       ![coordinateRow142, coordinateRow12, coordinateRow143, coordinateRow144, coordinateRow156, coordinateRow147, coordinateRow157, coordinateRow158, coordinateRow154], 0, []⟩

end LeanGoldbach.CubeRootNinePolytopePart41
