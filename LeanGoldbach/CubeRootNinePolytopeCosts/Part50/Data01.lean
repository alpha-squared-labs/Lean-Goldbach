/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootNinePolytopePart50

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 50 (vector 0). -/
noncomputable def coordinateRow0 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 179 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 50 (vector 1). -/
noncomputable def coordinateRow1 : Fin 9 → ℚ := ![(mkRat 6 125), (mkRat 6 125), (mkRat 83 1000), (mkRat 83 1000), (mkRat 83 1000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 179 1000), (mkRat 107 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 50 (vector 2). -/
noncomputable def coordinateRow2 : Fin 9 → ℚ := ![(mkRat 9 220), (mkRat 9 220), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 579 4400), (mkRat 579 4400), (mkRat 193 1100), (mkRat 119 550)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 50 (vector 3). -/
noncomputable def coordinateRow3 : Fin 9 → ℚ := ![(mkRat 9 220), (mkRat 9 220), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 283 2200), (mkRat 37 275), (mkRat 193 1100), (mkRat 119 550)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 50 (vector 4). -/
noncomputable def coordinateRow4 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 69 800), (mkRat 69 800), (mkRat 179 2000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 703 4000), (mkRat 869 4000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 50 (vector 5). -/
noncomputable def coordinateRow5 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 225), (mkRat 317 3600), (mkRat 317 3600), (mkRat 469 3600), (mkRat 469 3600), (mkRat 317 1800), (mkRat 131 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 50 (vector 6). -/
noncomputable def coordinateRow6 : Fin 9 → ℚ := ![(mkRat 59 1500), (mkRat 131 3000), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 750), (mkRat 131 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 50 (vector 7). -/
noncomputable def coordinateRow7 : Fin 9 → ℚ := ![(mkRat 97 2400), (mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 317 2400), (mkRat 317 2400), (mkRat 69 400), (mkRat 131 600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 50 (vector 8). -/
noncomputable def coordinateRow8 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 11 240), (mkRat 19 225), (mkRat 317 3600), (mkRat 317 3600), (mkRat 469 3600), (mkRat 469 3600), (mkRat 69 400), (mkRat 131 600)]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow9 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13)]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow10 : Fin 9 → ℚ := ![(mkRat 655 13), (mkRat 655 13), (mkRat 655 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat 655 13), (mkRat (-345) 13)]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow11 : Fin 9 → ℚ := ![(mkRat 2882 13), (mkRat (-1518) 13), (mkRat 2882 13), (mkRat 2882 13), (mkRat (-1518) 13), (mkRat 2882 13), (mkRat (-1518) 13), (mkRat (-1518) 13), (mkRat (-1518) 13)]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow12 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-2200) 13), (mkRat 2200 13), 0, 0]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow13 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-4000) 13), (mkRat 4000 13), 0, 0, 0, 0]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow14 : Fin 9 → ℚ := ![(mkRat (-2358) 13), (mkRat (-2358) 13), (mkRat (-5958) 13), (mkRat 1242 13), (mkRat (-2358) 13), (mkRat 1242 13), (mkRat 1242 13), (mkRat 1242 13), (mkRat 1242 13)]
/-- Rational coefficient vector 15 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow15 : Fin 9 → ℚ := ![(mkRat (-3000) 13), (mkRat 3000 13), (mkRat 3000 13), 0, 0, (mkRat (-3000) 13), (mkRat (-3000) 13), (mkRat 3000 13), 0]
/-- Rational coefficient vector 16 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow16 : Fin 9 → ℚ := ![(mkRat 2358 13), (mkRat 2358 13), (mkRat 2358 13), (mkRat 2358 13), (mkRat 2358 13), (mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat (-1242) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 50 (vector 17). -/
noncomputable def coordinateRow17 : Fin 9 → ℚ := ![(mkRat 173 4200), (mkRat 31 700), (mkRat 359 4200), (mkRat 31 350), (mkRat 31 350), (mkRat 109 840), (mkRat 109 840), (mkRat 731 4200), (mkRat 131 600)]
/-- Rational coefficient vector 18 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow18 : Fin 9 → ℚ := ![(mkRat (-4965) 13), (mkRat 1035 13), (mkRat (-1965) 13), (mkRat (-1965) 13), (mkRat (-1965) 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13)]
/-- Rational coefficient vector 19 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow19 : Fin 9 → ℚ := ![0, 0, (mkRat (-3600) 13), 0, 0, (mkRat 3600 13), (mkRat 3600 13), (mkRat (-3600) 13), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 50 (vector 20). -/
noncomputable def coordinateRow20 : Fin 9 → ℚ := ![(mkRat 131 3000), (mkRat 131 3000), (mkRat 83 1000), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1000), (mkRat 131 1000), (mkRat 131 750), (mkRat 131 600)]
/-- Rational coefficient vector 21 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow21 : Fin 9 → ℚ := ![(mkRat 3000 13), (mkRat (-3000) 13), (mkRat (-3000) 13), 0, 0, (mkRat 3000 13), (mkRat 3000 13), (mkRat (-3000) 13), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 50 (vector 22). -/
noncomputable def coordinateRow22 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 151 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 69 320)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 50 (vector 23). -/
noncomputable def coordinateRow23 : Fin 9 → ℚ := ![(mkRat 29 680), (mkRat 29 680), (mkRat 29 340), (mkRat 29 340), (mkRat 303 3400), (mkRat 56 425), (mkRat 56 425), (mkRat 593 3400), (mkRat 369 1700)]
/-- Rational coefficient vector 24 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow24 : Fin 9 → ℚ := ![(mkRat (-6620) 13), (mkRat 1380 13), (mkRat (-2620) 13), (mkRat (-2620) 13), (mkRat 1380 13), (mkRat (-2620) 13), (mkRat (-2620) 13), (mkRat 5380 13), (mkRat 1380 13)]
/-- Rational coefficient vector 25 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow25 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 26 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow26 : Fin 9 → ℚ := ![(mkRat (-2400) 13), (mkRat 2400 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 27 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow27 : Fin 9 → ℚ := ![0, 0, (mkRat (-3000) 13), (mkRat 3000 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 28 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow28 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-2400) 13), 0, (mkRat 2400 13), (mkRat 2400 13), (mkRat (-2400) 13), 0]
/-- Rational coefficient vector 29 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow29 : Fin 9 → ℚ := ![(mkRat (-2620) 13), (mkRat (-2620) 13), (mkRat (-6620) 13), (mkRat (-2620) 13), (mkRat 1380 13), (mkRat 1380 13), (mkRat 1380 13), (mkRat 1380 13), (mkRat 1380 13)]
/-- Rational coefficient vector 30 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow30 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat 2648 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow31 : Fin 9 → ℚ := ![0, 0, (mkRat (-3600) 13), (mkRat 3600 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 32 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow32 : Fin 9 → ℚ := ![(mkRat (-3000) 13), (mkRat 3000 13), (mkRat 3000 13), (mkRat (-3000) 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 33 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow33 : Fin 9 → ℚ := ![0, 0, 0, (mkRat 4200 13), 0, (mkRat (-4200) 13), (mkRat (-4200) 13), (mkRat 4200 13), 0]
/-- Rational coefficient vector 34 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow34 : Fin 9 → ℚ := ![(mkRat (-6620) 13), (mkRat 1380 13), (mkRat (-2620) 13), (mkRat (-6620) 13), (mkRat 1380 13), (mkRat 1380 13), (mkRat 1380 13), (mkRat 1380 13), (mkRat 1380 13)]
/-- Rational coefficient vector 35 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow35 : Fin 9 → ℚ := ![0, 0, 0, (mkRat 3600 13), 0, (mkRat (-3600) 13), (mkRat (-3600) 13), (mkRat 3600 13), 0]
/-- Rational coefficient vector 36 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow36 : Fin 9 → ℚ := ![(mkRat 2648 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 37 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow37 : Fin 9 → ℚ := ![(mkRat (-3600) 13), (mkRat 3600 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 38 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow38 : Fin 9 → ℚ := ![(mkRat 3600 13), (mkRat (-3600) 13), (mkRat (-3600) 13), (mkRat 3600 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 39 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow39 : Fin 9 → ℚ := ![(mkRat (-4200) 13), (mkRat 4200 13), (mkRat 4200 13), 0, 0, (mkRat (-4200) 13), (mkRat (-4200) 13), (mkRat 4200 13), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 50 (vector 40). -/
noncomputable def coordinateRow40 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 11 80), (mkRat 69 400), (mkRat 69 320)]
/-- Rational coefficient vector 41 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow41 : Fin 9 → ℚ := ![(mkRat (-3641) 13), (mkRat 759 13), (mkRat (-1441) 13), (mkRat (-1441) 13), (mkRat 759 13), (mkRat (-3641) 13), (mkRat 759 13), (mkRat 2959 13), (mkRat 759 13)]
/-- Rational coefficient vector 42 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow42 : Fin 9 → ℚ := ![(mkRat 2648 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-2152) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 43 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow43 : Fin 9 → ℚ := ![(mkRat (-2227) 13), (mkRat (-2227) 13), (mkRat (-2227) 13), (mkRat (-5627) 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13)]
/-- Rational coefficient vector 44 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow44 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0, 0]
/-- Rational coefficient vector 45 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow45 : Fin 9 → ℚ := ![(mkRat (-1965) 13), (mkRat (-1965) 13), (mkRat (-4965) 13), (mkRat (-1965) 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 50 (vector 46). -/
noncomputable def coordinateRow46 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 47 560), (mkRat 31 350), (mkRat 31 350), (mkRat 359 2800), (mkRat 93 700), (mkRat 69 400), (mkRat 607 2800)]
/-- Rational coefficient vector 47 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow47 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1600) 13), 0, (mkRat 1600 13), (mkRat 1600 13), (mkRat (-1600) 13), 0]
/-- Rational coefficient vector 48 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow48 : Fin 9 → ℚ := ![(mkRat 4634 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat 4634 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 50 (vector 49). -/
noncomputable def coordinateRow49 : Fin 9 → ℚ := ![(mkRat 29 680), (mkRat 29 680), (mkRat 29 340), (mkRat 303 3400), (mkRat 303 3400), (mkRat 87 680), (mkRat 56 425), (mkRat 593 3400), (mkRat 369 1700)]
/-- Rational coefficient vector 50 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow50 : Fin 9 → ℚ := ![(mkRat (-3641) 13), (mkRat 759 13), (mkRat (-1441) 13), (mkRat (-3641) 13), (mkRat 759 13), (mkRat (-1441) 13), (mkRat 2959 13), (mkRat 759 13), (mkRat 759 13)]
/-- Rational coefficient vector 51 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow51 : Fin 9 → ℚ := ![(mkRat (-2358) 13), (mkRat (-2358) 13), (mkRat (-5958) 13), (mkRat (-2358) 13), (mkRat 1242 13), (mkRat 1242 13), (mkRat 1242 13), (mkRat 1242 13), (mkRat 1242 13)]
/-- Rational coefficient vector 52 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow52 : Fin 9 → ℚ := ![(mkRat 5627 13), (mkRat (-1173) 13), (mkRat 2227 13), (mkRat 5627 13), (mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat (-1173) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 50 (vector 53). -/
noncomputable def coordinateRow53 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 179 2000), (mkRat 179 2000), (mkRat 179 2000), (mkRat 131 1000), (mkRat 131 1000), (mkRat 69 400), (mkRat 107 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 50 (vector 54). -/
noncomputable def coordinateRow54 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 93 700), (mkRat 93 700), (mkRat 47 280), (mkRat 297 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 50 (vector 55). -/
noncomputable def coordinateRow55 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 9 100), (mkRat 9 100), (mkRat 13 100), (mkRat 13 100), (mkRat 17 100), (mkRat 43 200)]
/-- Rational coefficient vector 56 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow56 : Fin 9 → ℚ := ![0, (mkRat (-4400) 13), (mkRat (-4400) 13), 0, 0, (mkRat 4400 13), 0, 0, 0]
/-- Rational coefficient vector 57 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow57 : Fin 9 → ℚ := ![(mkRat (-3000) 13), (mkRat 3000 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 58 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow58 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1400) 13), 0, (mkRat 1400 13), (mkRat 1400 13), (mkRat (-1400) 13), 0]
/-- Rational coefficient vector 59 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow59 : Fin 9 → ℚ := ![0, 0, -200, 200, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 50 (vector 60). -/
noncomputable def coordinateRow60 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 289 3200), (mkRat 289 3200), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 69 320)]
/-- Rational coefficient vector 61 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow61 : Fin 9 → ℚ := ![(mkRat 1310 13), (mkRat 1310 13), (mkRat 5310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13)]
/-- Rational coefficient vector 62 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow62 : Fin 9 → ℚ := ![0, 0, 0, (mkRat 3200 13), 0, (mkRat (-3200) 13), (mkRat (-3200) 13), (mkRat 3200 13), 0]
/-- Rational coefficient vector 63 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow63 : Fin 9 → ℚ := ![0, 0, -200, 0, 0, 200, 200, -200, 0]
/-- Rational coefficient vector 64 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow64 : Fin 9 → ℚ := ![(mkRat (-1035) 13), (mkRat 4965 13), (mkRat 7965 13), (mkRat 1965 13), (mkRat (-1035) 13), (mkRat (-4035) 13), (mkRat (-4035) 13), (mkRat 1965 13), (mkRat (-1035) 13)]
/-- Rational coefficient vector 65 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow65 : Fin 9 → ℚ := ![(mkRat 917 13), (mkRat 917 13), (mkRat 2317 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 66 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow66 : Fin 9 → ℚ := ![(mkRat (-2358) 13), (mkRat (-2358) 13), (mkRat (-9558) 13), (mkRat (-2358) 13), (mkRat 1242 13), (mkRat 4842 13), (mkRat 4842 13), (mkRat (-2358) 13), (mkRat 1242 13)]
/-- Rational coefficient vector 67 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow67 : Fin 9 → ℚ := ![(mkRat (-1035) 13), (mkRat 4965 13), (mkRat 7965 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13)]
/-- Rational coefficient vector 68 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow68 : Fin 9 → ℚ := ![(mkRat (-2751) 13), (mkRat (-2751) 13), (mkRat (-11151) 13), (mkRat 1449 13), (mkRat 1449 13), (mkRat 1449 13), (mkRat 1449 13), (mkRat 1449 13), (mkRat 1449 13)]
/-- Rational coefficient vector 69 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow69 : Fin 9 → ℚ := ![(mkRat 2096 13), (mkRat 2096 13), (mkRat 8496 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-4304) 13), (mkRat (-4304) 13), (mkRat 2096 13), (mkRat (-1104) 13)]
/-- Rational coefficient vector 70 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow70 : Fin 9 → ℚ := ![131, 131, 331, 131, -69, -69, -69, -69, -69]
/-- Rational coefficient vector 71 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow71 : Fin 9 → ℚ := ![(mkRat (-759) 13), (mkRat 3641 13), (mkRat 5841 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat (-5159) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-759) 13)]
/-- Rational coefficient vector 72 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow72 : Fin 9 → ℚ := ![(mkRat 552 13), (mkRat (-2648) 13), (mkRat (-4248) 13), (mkRat (-1048) 13), (mkRat 552 13), (mkRat 2152 13), (mkRat 2152 13), (mkRat (-1048) 13), (mkRat 552 13)]
/-- Rational coefficient vector 73 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow73 : Fin 9 → ℚ := ![(mkRat (-759) 13), (mkRat 3641 13), (mkRat 5841 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-2959) 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat (-759) 13)]
/-- Rational coefficient vector 74 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow74 : Fin 9 → ℚ := ![(mkRat 1173 13), (mkRat (-5627) 13), (mkRat (-9027) 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13)]
/-- Rational coefficient vector 75 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow75 : Fin 9 → ℚ := ![(mkRat (-4200) 13), (mkRat 4200 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 76 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow76 : Fin 9 → ℚ := ![0, 0, 0, (mkRat 3400 13), 0, (mkRat (-3400) 13), (mkRat (-3400) 13), (mkRat 3400 13), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 50 (vector 77). -/
noncomputable def coordinateRow77 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 427 3200), (mkRat 427 3200), (mkRat 69 400), (mkRat 69 320)]
/-- Rational coefficient vector 78 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow78 : Fin 9 → ℚ := ![(mkRat (-759) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-759) 13)]
/-- Rational coefficient vector 79 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow79 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0]
/-- Rational coefficient vector 80 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow80 : Fin 9 → ℚ := ![(mkRat 1035 26), (mkRat (-4965) 26), (mkRat (-7965) 26), (mkRat (-1965) 26), (mkRat 1035 26), (mkRat 7035 26), (mkRat 1035 26), (mkRat (-1965) 26), (mkRat 1035 26)]
/-- Rational coefficient vector 81 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow81 : Fin 9 → ℚ := ![(mkRat (-759) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat (-759) 13)]
/-- Rational coefficient vector 82 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow82 : Fin 9 → ℚ := ![(mkRat 621 13), (mkRat (-2979) 13), (mkRat (-4779) 13), (mkRat 621 13), (mkRat 621 13), (mkRat 2421 13), (mkRat (-1179) 13), (mkRat 621 13), (mkRat 621 13)]
/-- Rational coefficient vector 83 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow83 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, (mkRat (-3400) 13), (mkRat 3400 13), 0, 0]
/-- Rational coefficient vector 84 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow84 : Fin 9 → ℚ := ![(mkRat 331 2), (mkRat (-69) 2), (mkRat 131 2), (mkRat 331 2), (mkRat (-69) 2), (mkRat 131 2), (mkRat (-269) 2), (mkRat (-69) 2), (mkRat (-69) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 50 (vector 85). -/
noncomputable def coordinateRow85 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 41 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 69 320)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 50 (vector 86). -/
noncomputable def coordinateRow86 : Fin 9 → ℚ := ![(mkRat 9 220), (mkRat 103 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 193 1100), (mkRat 119 550)]
/-- Rational coefficient vector 87 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow87 : Fin 9 → ℚ := ![(mkRat 655 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat 655 13), (mkRat (-345) 13), (mkRat 655 13), (mkRat (-345) 13)]
/-- Rational coefficient vector 88 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow88 : Fin 9 → ℚ := ![(mkRat (-3000) 13), 0, (mkRat (-3000) 13), 0, 0, (mkRat 3000 13), 0, 0, 0]
/-- Rational coefficient vector 89 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow89 : Fin 9 → ℚ := ![(mkRat 1310 13), (mkRat (-690) 13), (mkRat 3310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13)]
/-- Rational coefficient vector 90 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow90 : Fin 9 → ℚ := ![0, (mkRat 1600 13), 0, 0, 0, 0, (mkRat 1600 13), (mkRat (-1600) 13), 0]
/-- Rational coefficient vector 91 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow91 : Fin 9 → ℚ := ![0, 0, (mkRat 2200 13), 0, 0, (mkRat (-2200) 13), (mkRat (-2200) 13), (mkRat 2200 13), 0]
/-- Rational coefficient vector 92 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow92 : Fin 9 → ℚ := ![0, 0, (mkRat (-3200) 13), (mkRat 3200 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 93 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow93 : Fin 9 → ℚ := ![0, (mkRat 1600 13), (mkRat 1600 13), 0, 0, (mkRat (-1600) 13), 0, 0, 0]
/-- Rational coefficient vector 94 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow94 : Fin 9 → ℚ := ![(mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat 1965 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat 4965 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13)]
/-- Rational coefficient vector 95 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow95 : Fin 9 → ℚ := ![(mkRat (-2751) 13), (mkRat 1449 13), (mkRat (-6951) 13), (mkRat 1449 13), (mkRat 1449 13), (mkRat (-2751) 13), (mkRat 1449 13), (mkRat 1449 13), (mkRat 1449 13)]
/-- Rational coefficient vector 96 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow96 : Fin 9 → ℚ := ![(mkRat 2096 13), (mkRat (-1104) 13), (mkRat 5296 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-4304) 13), (mkRat 2096 13), (mkRat (-1104) 13)]
/-- Rational coefficient vector 97 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow97 : Fin 9 → ℚ := ![131, -69, 131, 131, -69, 131, -69, -69, -69]
/-- Rational coefficient vector 98 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow98 : Fin 9 → ℚ := ![(mkRat (-2358) 13), (mkRat 1242 13), (mkRat (-5958) 13), (mkRat (-2358) 13), (mkRat 1242 13), (mkRat 1242 13), (mkRat 4842 13), (mkRat (-2358) 13), (mkRat 1242 13)]
/-- Rational coefficient vector 99 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow99 : Fin 9 → ℚ := ![(mkRat 2096 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13)]
/-- Rational coefficient vector 100 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow100 : Fin 9 → ℚ := ![(mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat 1965 13), (mkRat 1965 13), (mkRat (-1035) 13), (mkRat 1965 13), (mkRat (-4035) 13), (mkRat 1965 13), (mkRat (-1035) 13)]
/-- Rational coefficient vector 101 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow101 : Fin 9 → ℚ := ![(mkRat 917 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 102 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow102 : Fin 9 → ℚ := ![131, -69, 131, 331, -69, -69, -269, 131, -69]
/-- Rational coefficient vector 103 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow103 : Fin 9 → ℚ := ![(mkRat 1173 13), (mkRat 1173 13), (mkRat (-2227) 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat (-5627) 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13)]
/-- Rational coefficient vector 104 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow104 : Fin 9 → ℚ := ![(mkRat (-4200) 13), 0, (mkRat (-4200) 13), 0, 0, (mkRat 4200 13), 0, 0, 0]
/-- Rational coefficient vector 105 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow105 : Fin 9 → ℚ := ![(mkRat 966 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 3766 13), (mkRat (-1834) 13), (mkRat 966 13)]
/-- Rational coefficient vector 106 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow106 : Fin 9 → ℚ := ![(mkRat (-3600) 13), 0, (mkRat (-3600) 13), 0, 0, (mkRat 3600 13), 0, 0, 0]
/-- Rational coefficient vector 107 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow107 : Fin 9 → ℚ := ![(mkRat 552 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat 2152 13), (mkRat (-1048) 13), (mkRat 552 13)]
/-- Rational coefficient vector 108 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow108 : Fin 9 → ℚ := ![(mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 2317 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 109 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow109 : Fin 9 → ℚ := ![(mkRat 966 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat 966 13), (mkRat (-4634) 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 50 (vector 110). -/
noncomputable def coordinateRow110 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 1600), (mkRat 289 1600), (mkRat 69 320)]
/-- Rational coefficient vector 111 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow111 : Fin 9 → ℚ := ![(mkRat 655 13), (mkRat 655 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat 655 13), (mkRat 655 13), (mkRat (-345) 13), (mkRat (-345) 13)]
/-- Rational coefficient vector 112 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow112 : Fin 9 → ℚ := ![0, 0, (mkRat 1600 13), 0, 0, (mkRat (-1600) 13), (mkRat (-1600) 13), (mkRat 1600 13), 0]
/-- Rational coefficient vector 113 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow113 : Fin 9 → ℚ := ![(mkRat 2096 13), (mkRat 2096 13), (mkRat 5296 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13)]
/-- Rational coefficient vector 114 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow114 : Fin 9 → ℚ := ![0, (mkRat (-1600) 13), 0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0]
/-- Rational coefficient vector 115 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow115 : Fin 9 → ℚ := ![0, (mkRat 2200 13), (mkRat 2200 13), 0, 0, (mkRat (-2200) 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 50 (vector 116). -/
noncomputable def coordinateRow116 : Fin 9 → ℚ := ![(mkRat 103 2200), (mkRat 103 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 373 2200), (mkRat 119 550)]
/-- Rational coefficient vector 117 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow117 : Fin 9 → ℚ := ![(mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13)]
/-- Rational coefficient vector 118 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow118 : Fin 9 → ℚ := ![(mkRat 2200 13), 0, (mkRat 2200 13), 0, 0, (mkRat (-2200) 13), 0, 0, 0]
/-- Rational coefficient vector 119 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow119 : Fin 9 → ℚ := ![(mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 120 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow120 : Fin 9 → ℚ := ![-69, -69, -69, 131, -69, 331, -69, -69, -69]
/-- Rational coefficient vector 121 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow121 : Fin 9 → ℚ := ![(mkRat (-1600) 13), (mkRat 1600 13), (mkRat (-1600) 13), 0, 0, (mkRat 1600 13), (mkRat 1600 13), (mkRat (-1600) 13), 0]
/-- Rational coefficient vector 122 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow122 : Fin 9 → ℚ := ![(mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat 5296 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 50 (vector 123). -/
noncomputable def coordinateRow123 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 19 150), (mkRat 317 2400), (mkRat 69 400), (mkRat 131 600)]
/-- Rational coefficient vector 124 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow124 : Fin 9 → ℚ := ![(mkRat 1441 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13)]
/-- Rational coefficient vector 125 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow125 : Fin 9 → ℚ := ![(mkRat 828 13), (mkRat 828 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat 828 13), (mkRat (-3972) 13), (mkRat 828 13), (mkRat 828 13), (mkRat 828 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 50 (vector 126). -/
noncomputable def coordinateRow126 : Fin 9 → ℚ := ![(mkRat 131 3000), (mkRat 131 3000), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1500), (mkRat 19 150), (mkRat 131 1000), (mkRat 131 750), (mkRat 131 600)]
/-- Rational coefficient vector 127 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow127 : Fin 9 → ℚ := ![0, 0, (mkRat (-3400) 13), (mkRat 3400 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 128 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow128 : Fin 9 → ℚ := ![(mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat (-1965) 13), (mkRat 1035 13), (mkRat (-4965) 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 50 (vector 129). -/
noncomputable def coordinateRow129 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 359 2800), (mkRat 359 2800), (mkRat 69 400), (mkRat 607 2800)]
/-- Rational coefficient vector 130 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow130 : Fin 9 → ℚ := ![0, (mkRat 2200 13), 0, 0, 0, 0, (mkRat 2200 13), (mkRat (-2200) 13), 0]
/-- Rational coefficient vector 131 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow131 : Fin 9 → ℚ := ![(mkRat (-2200) 13), (mkRat 2200 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 132 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow132 : Fin 9 → ℚ := ![(mkRat 2800 13), (mkRat (-2800) 13), (mkRat 2800 13), 0, 0, (mkRat (-2800) 13), (mkRat (-2800) 13), (mkRat 2800 13), 0]
/-- Rational coefficient vector 133 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow133 : Fin 9 → ℚ := ![(mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 3310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13)]
/-- Rational coefficient vector 134 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow134 : Fin 9 → ℚ := ![(mkRat 2800 13), 0, (mkRat 2800 13), 0, 0, (mkRat (-2800) 13), 0, 0, 0]
/-- Rational coefficient vector 135 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow135 : Fin 9 → ℚ := ![0, 0, 0, 1, 0, -1, -1, 1, 0]
/-- Rational coefficient vector 136 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow136 : Fin 9 → ℚ := ![1, -1, -1, 0, 0, 1, 1, -1, 0]
/-- Rational coefficient vector 137 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow137 : Fin 9 → ℚ := ![131, 131, 331, -69, 131, -69, -69, -69, -69]
/-- Rational coefficient vector 138 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow138 : Fin 9 → ℚ := ![331, -69, 131, 331, -69, -69, -69, -69, -69]
/-- Rational coefficient vector 139 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow139 : Fin 9 → ℚ := ![131, 131, 131, 331, -69, -69, -69, -69, -69]
/-- Rational coefficient vector 140 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow140 : Fin 9 → ℚ := ![-69, 331, 131, 531, -69, -469, -69, 131, -69]
/-- Rational coefficient vector 141 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow141 : Fin 9 → ℚ := ![331, -69, 131, 531, -69, -469, -69, 131, -69]
/-- Rational coefficient vector 142 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow142 : Fin 9 → ℚ := ![0, 0, 0, 1, 0, -2, 0, 1, 0]
/-- Rational coefficient vector 143 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow143 : Fin 9 → ℚ := ![69, -331, -531, -131, 69, 269, 269, -131, 69]
/-- Rational coefficient vector 144 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow144 : Fin 9 → ℚ := ![-131, -131, -331, -331, 69, 269, 269, -131, 69]
/-- Rational coefficient vector 145 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow145 : Fin 9 → ℚ := ![-131, -131, -531, -131, 69, 269, 269, -131, 69]
/-- Rational coefficient vector 146 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow146 : Fin 9 → ℚ := ![1, -1, -1, 1, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 147 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow147 : Fin 9 → ℚ := ![69, -331, -531, 69, 69, 69, 69, 69, 69]
/-- Rational coefficient vector 148 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow148 : Fin 9 → ℚ := ![0, 0, 1, 0, 0, -1, -1, 1, 0]
/-- Rational coefficient vector 149 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow149 : Fin 9 → ℚ := ![331, -69, 131, 131, 131, -69, -69, -69, -69]
/-- Rational coefficient vector 150 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow150 : Fin 9 → ℚ := ![-331, 69, -531, -331, 69, 269, 669, -331, 69]
/-- Rational coefficient vector 151 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow151 : Fin 9 → ℚ := ![69, -331, -531, -331, 69, 269, 669, -331, 69]
/-- Rational coefficient vector 152 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow152 : Fin 9 → ℚ := ![69, -331, -531, -331, 69, 669, 269, -331, 69]
/-- Rational coefficient vector 153 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow153 : Fin 9 → ℚ := ![-131, -131, -531, 69, 69, 69, 69, 69, 69]
/-- Rational coefficient vector 154 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow154 : Fin 9 → ℚ := ![69, -331, -531, 69, 69, 269, -131, 69, 69]
/-- Rational coefficient vector 155 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow155 : Fin 9 → ℚ := ![-131, 69, -331, 69, 69, -131, 69, 69, 69]
/-- Rational coefficient vector 156 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow156 : Fin 9 → ℚ := ![69, 69, -131, 69, 69, -331, 69, 69, 69]
/-- Rational coefficient vector 157 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow157 : Fin 9 → ℚ := ![0, -1, 0, 0, 0, 0, -1, 1, 0]
/-- Rational coefficient vector 158 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow158 : Fin 9 → ℚ := ![69, 69, -131, -131, 69, -131, 269, -131, 69]
/-- Rational coefficient vector 159 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow159 : Fin 9 → ℚ := ![69, 69, 69, -131, 69, -331, 69, 69, 69]
/-- Rational coefficient vector 160 for linear forms on the atom exponents in the 9-atom cover, part 50. -/
noncomputable def coordinateRow160 : Fin 9 → ℚ := ![1, -1, 1, 0, 0, -1, -1, 1, 0]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex0 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow15, ![(mkRat (-1572) 13), (mkRat (-1572) 13), (mkRat (-3972) 13), (mkRat (-1572) 13), (mkRat (-1572) 13), (mkRat 3228 13), (mkRat 3228 13), (mkRat (-1572) 13), (mkRat 828 13)], coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex1 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow18, ![(mkRat 2751 13), (mkRat 2751 13), (mkRat 6951 13), (mkRat 2751 13), (mkRat 2751 13), (mkRat (-5649) 13), (mkRat (-5649) 13), (mkRat 2751 13), (mkRat (-1449) 13)], coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex2 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow7, coordinateRow20, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, ![(mkRat (-5958) 13), (mkRat 1242 13), (mkRat (-2358) 13), (mkRat 1242 13), (mkRat (-2358) 13), (mkRat (-2358) 13), (mkRat (-2358) 13), (mkRat 4842 13), (mkRat 1242 13)], ![(mkRat (-3972) 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat (-1572) 13), (mkRat (-1572) 13), (mkRat 828 13), (mkRat 828 13), (mkRat 828 13), (mkRat 828 13)], coordinateRow21, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex3 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow22, coordinateRow7, coordinateRow23, coordinateRow20],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow24, coordinateRow25, coordinateRow26, ![(mkRat 3400 13), (mkRat (-3400) 13), 0, (mkRat (-3400) 13), 0, (mkRat 3400 13), (mkRat 3400 13), (mkRat (-3400) 13), 0], coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex4 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow22, coordinateRow7, coordinateRow20, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow24, ![(mkRat 2648 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-2152) 13), (mkRat (-552) 13)], coordinateRow28, coordinateRow21, ![(mkRat (-3600) 13), (mkRat 3600 13), 0, (mkRat 3600 13), 0, (mkRat (-3600) 13), (mkRat (-3600) 13), (mkRat 3600 13), 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex5 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow22, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow29, coordinateRow15, coordinateRow30, coordinateRow28, coordinateRow31], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex6 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow22, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow29, coordinateRow32, coordinateRow30, coordinateRow33, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex7 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow22, coordinateRow20, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow34, coordinateRow35, coordinateRow36, coordinateRow21, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex8 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow22, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow34, coordinateRow38, coordinateRow36, coordinateRow39, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex9 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow40, coordinateRow22, coordinateRow7, coordinateRow23, coordinateRow20],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow41, coordinateRow42, coordinateRow25, coordinateRow26, coordinateRow43, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex10 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow40, coordinateRow22, coordinateRow7, coordinateRow20, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow41, coordinateRow42, coordinateRow44, ![(mkRat (-3972) 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat (-3972) 13), (mkRat 828 13), (mkRat 828 13), (mkRat 828 13), (mkRat 828 13), (mkRat 828 13)], coordinateRow45, ![(mkRat 2358 13), (mkRat 2358 13), (mkRat 2358 13), (mkRat 5958 13), (mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat (-1242) 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex11 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow40, coordinateRow22, coordinateRow20, coordinateRow46, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow41, coordinateRow47, coordinateRow44, coordinateRow45, coordinateRow48, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex12 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow22, coordinateRow49, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow50, coordinateRow51, coordinateRow44, coordinateRow52, coordinateRow39, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex13 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow22, coordinateRow49, coordinateRow46, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow50, coordinateRow51, coordinateRow44, ![(mkRat 2227 13), (mkRat 2227 13), (mkRat 5627 13), (mkRat 5627 13), (mkRat (-1173) 13), (mkRat (-4573) 13), (mkRat (-4573) 13), (mkRat 2227 13), (mkRat (-1173) 13)], ![(mkRat 2800 13), (mkRat (-2800) 13), (mkRat (-2800) 13), 0, 0, (mkRat 2800 13), (mkRat 2800 13), (mkRat (-2800) 13), 0], coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex14 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow22, coordinateRow20, coordinateRow46, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow50, coordinateRow35, coordinateRow44, ![(mkRat (-1965) 13), (mkRat (-1965) 13), (mkRat (-4965) 13), (mkRat (-4965) 13), (mkRat 1035 13), (mkRat 4035 13), (mkRat 4035 13), (mkRat (-1965) 13), (mkRat 1035 13)], coordinateRow48, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex15 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow6, coordinateRow53, coordinateRow22, coordinateRow54, coordinateRow55],
       ![coordinateRow9, coordinateRow10, coordinateRow56, coordinateRow12, coordinateRow57, ![(mkRat 1310 13), (mkRat 1310 13), (mkRat 5310 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-2690) 13), (mkRat (-2690) 13), (mkRat 1310 13), (mkRat (-690) 13)], coordinateRow44, coordinateRow58, coordinateRow59], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex16 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow6, coordinateRow53, coordinateRow22, coordinateRow60, coordinateRow55],
       ![coordinateRow9, coordinateRow10, coordinateRow56, coordinateRow12, coordinateRow57, coordinateRow61, coordinateRow44, coordinateRow62, coordinateRow63], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex17 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow6, coordinateRow22, coordinateRow54, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow56, coordinateRow12, coordinateRow64, coordinateRow44, coordinateRow65, ![(mkRat (-1572) 13), (mkRat (-1572) 13), (mkRat (-3972) 13), (mkRat (-3972) 13), (mkRat 828 13), (mkRat 3228 13), (mkRat 3228 13), (mkRat (-1572) 13), (mkRat 828 13)], coordinateRow31], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex18 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow6, coordinateRow22, coordinateRow54, coordinateRow55, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow56, coordinateRow12, coordinateRow64, coordinateRow44, coordinateRow58, ![131, 131, 331, 331, -69, -269, -269, 131, -69], coordinateRow66], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex19 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow6, coordinateRow22, coordinateRow17, coordinateRow60, coordinateRow55],
       ![coordinateRow9, coordinateRow10, coordinateRow56, coordinateRow12, coordinateRow67, coordinateRow44, coordinateRow68, coordinateRow69, coordinateRow63], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex20 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow6, coordinateRow22, coordinateRow17, coordinateRow55, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow56, coordinateRow12, coordinateRow67, coordinateRow44, coordinateRow33, coordinateRow70, coordinateRow66], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex21 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow40, coordinateRow22, coordinateRow54, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow56, coordinateRow71, coordinateRow72, coordinateRow44, coordinateRow65, ![(mkRat (-2400) 13), (mkRat 2400 13), (mkRat 2400 13), (mkRat (-2400) 13), 0, 0, 0, 0, 0], coordinateRow31], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex22 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow40, coordinateRow22, coordinateRow54, coordinateRow55, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow56, coordinateRow71, coordinateRow72, coordinateRow44, ![(mkRat (-483) 13), (mkRat 2317 13), (mkRat 3717 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13)], ![200, -200, -200, 200, 0, 0, 0, 0, 0], coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex23 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow40, coordinateRow22, coordinateRow46, coordinateRow55, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow56, coordinateRow71, coordinateRow47, coordinateRow44, ![(mkRat 966 13), (mkRat (-4634) 13), (mkRat (-7434) 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13)], coordinateRow70, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex24 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow22, coordinateRow49, coordinateRow17, coordinateRow60, coordinateRow55],
       ![coordinateRow9, coordinateRow10, coordinateRow56, coordinateRow73, coordinateRow44, coordinateRow74, coordinateRow75, coordinateRow69, coordinateRow63], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex25 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow22, coordinateRow49, coordinateRow17, coordinateRow55, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow56, coordinateRow73, coordinateRow44, coordinateRow74, ![(mkRat (-1449) 13), (mkRat 6951 13), (mkRat 11151 13), (mkRat 2751 13), (mkRat (-1449) 13), (mkRat (-5649) 13), (mkRat (-5649) 13), (mkRat 2751 13), (mkRat (-1449) 13)], coordinateRow70, coordinateRow66], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex26 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow22, coordinateRow49, coordinateRow46, coordinateRow55, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow56, coordinateRow73, coordinateRow44, coordinateRow76, ![(mkRat 966 13), (mkRat (-4634) 13), (mkRat (-7434) 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat 3766 13), (mkRat 3766 13), (mkRat (-1834) 13), (mkRat 966 13)], coordinateRow70, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex27 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow40, coordinateRow22, coordinateRow54, coordinateRow77, coordinateRow7, coordinateRow20],
       ![coordinateRow9, coordinateRow10, coordinateRow78, coordinateRow79, coordinateRow44, ![(mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat 2317 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13)], ![(mkRat 552 13), (mkRat (-2648) 13), (mkRat (-1048) 13), (mkRat (-4248) 13), (mkRat 552 13), (mkRat 3752 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat 552 13)], coordinateRow26, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex28 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow40, coordinateRow22, coordinateRow54, coordinateRow7, coordinateRow20, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow78, coordinateRow79, coordinateRow44, ![(mkRat 2317 26), (mkRat (-483) 26), (mkRat 917 26), (mkRat 917 26), (mkRat (-483) 26), (mkRat 2317 26), (mkRat (-483) 26), (mkRat (-1883) 26), (mkRat (-483) 26)], ![(mkRat (-1986) 13), (mkRat 414 13), (mkRat (-786) 13), (mkRat (-3186) 13), (mkRat 414 13), (mkRat 2814 13), (mkRat 414 13), (mkRat (-786) 13), (mkRat 414 13)], coordinateRow80, ![(mkRat (-621) 13), (mkRat 2979 13), (mkRat 1179 13), (mkRat 4779 13), (mkRat (-621) 13), (mkRat (-4221) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat (-621) 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex29 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow40, coordinateRow22, coordinateRow54, coordinateRow20, coordinateRow55, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow78, coordinateRow79, coordinateRow44, ![0, 0, 0, (mkRat (-1400) 13), 0, (mkRat 2800 13), 0, (mkRat (-1400) 13), 0], coordinateRow80, ![(mkRat 331 2), (mkRat (-69) 2), (mkRat 131 2), (mkRat 531 2), (mkRat (-69) 2), (mkRat (-469) 2), (mkRat (-69) 2), (mkRat 131 2), (mkRat (-69) 2)], coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex30 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow40, coordinateRow22, coordinateRow77, coordinateRow7, coordinateRow23, coordinateRow20],
       ![coordinateRow9, coordinateRow10, coordinateRow78, coordinateRow79, coordinateRow25, ![(mkRat 2648 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 2648 13), (mkRat (-552) 13), (mkRat (-2152) 13), (mkRat (-552) 13)], coordinateRow26, coordinateRow43, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex31 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow40, coordinateRow22, coordinateRow20, coordinateRow46, coordinateRow55, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow78, coordinateRow47, coordinateRow44, coordinateRow80, ![0, 0, 0, (mkRat 2800 13), 0, (mkRat (-5600) 13), 0, (mkRat 2800 13), 0], ![(mkRat 331 2), (mkRat (-69) 2), (mkRat 131 2), (mkRat 131 2), (mkRat (-69) 2), (mkRat 331 2), (mkRat (-69) 2), (mkRat (-269) 2), (mkRat (-69) 2)], coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex32 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow5, coordinateRow22, coordinateRow49, coordinateRow17, coordinateRow60, coordinateRow55],
       ![coordinateRow9, coordinateRow10, coordinateRow81, coordinateRow82, coordinateRow44, coordinateRow83, coordinateRow75, ![(mkRat 2648 13), (mkRat (-552) 13), (mkRat 4248 13), (mkRat 2648 13), (mkRat (-552) 13), (mkRat (-2152) 13), (mkRat (-5352) 13), (mkRat 2648 13), (mkRat (-552) 13)], coordinateRow63], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex33 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow5, coordinateRow22, coordinateRow49, coordinateRow17, coordinateRow55, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow81, coordinateRow82, coordinateRow44, coordinateRow83, ![(mkRat (-1449) 26), (mkRat 6951 26), (mkRat 11151 26), (mkRat 6951 26), (mkRat (-1449) 26), (mkRat (-5649) 26), (mkRat (-14049) 26), (mkRat 6951 26), (mkRat (-1449) 26)], coordinateRow84, ![(mkRat (-2979) 13), (mkRat 621 13), (mkRat (-4779) 13), (mkRat (-2979) 13), (mkRat 621 13), (mkRat 2421 13), (mkRat 6021 13), (mkRat (-2979) 13), (mkRat 621 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex34 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow5, coordinateRow22, coordinateRow49, coordinateRow46, coordinateRow55, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow81, coordinateRow82, coordinateRow44, ![(mkRat (-1173) 26), (mkRat 5627 26), (mkRat 9027 26), (mkRat 5627 26), (mkRat (-1173) 26), (mkRat (-11373) 26), (mkRat (-4573) 26), (mkRat 5627 26), (mkRat (-1173) 26)], ![(mkRat 483 13), (mkRat (-2317) 13), (mkRat (-3717) 13), (mkRat (-2317) 13), (mkRat 483 13), (mkRat 1883 13), (mkRat 4683 13), (mkRat (-2317) 13), (mkRat 483 13)], coordinateRow84, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex35 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow5, coordinateRow22, coordinateRow20, coordinateRow46, coordinateRow55, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow81, coordinateRow35, coordinateRow44, ![(mkRat 1035 26), (mkRat (-4965) 26), (mkRat (-7965) 26), (mkRat (-4965) 26), (mkRat 1035 26), (mkRat 10035 26), (mkRat 4035 26), (mkRat (-4965) 26), (mkRat 1035 26)], ![0, 0, 0, 0, 0, (mkRat (-2800) 13), (mkRat 2800 13), 0, 0], coordinateRow84, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex36 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow6, coordinateRow53, coordinateRow22, coordinateRow85, coordinateRow86, coordinateRow60],
       ![coordinateRow9, coordinateRow87, coordinateRow12, coordinateRow88, coordinateRow89, coordinateRow44, coordinateRow90, coordinateRow91, coordinateRow92], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex37 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow6, coordinateRow53, coordinateRow22, coordinateRow85, coordinateRow60, coordinateRow55],
       ![coordinateRow9, coordinateRow87, coordinateRow12, coordinateRow88, coordinateRow89, coordinateRow44, coordinateRow93, coordinateRow62, coordinateRow63], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex38 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow6, coordinateRow53, coordinateRow22, coordinateRow54, coordinateRow85, coordinateRow55],
       ![coordinateRow9, coordinateRow87, coordinateRow12, coordinateRow88, ![(mkRat 1310 13), (mkRat (-690) 13), (mkRat 3310 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-2690) 13), (mkRat 1310 13), (mkRat (-690) 13)], coordinateRow44, coordinateRow58, coordinateRow93, coordinateRow59], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex39 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow6, coordinateRow22, coordinateRow85, coordinateRow17, coordinateRow60, coordinateRow55],
       ![coordinateRow9, coordinateRow87, coordinateRow12, coordinateRow94, coordinateRow44, coordinateRow93, coordinateRow95, coordinateRow96, coordinateRow63], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex40 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow6, coordinateRow22, coordinateRow85, coordinateRow17, coordinateRow55, coordinateRow8],
       ![coordinateRow9, coordinateRow87, coordinateRow12, coordinateRow94, coordinateRow44, coordinateRow93, coordinateRow33, coordinateRow97, coordinateRow98], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex41 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow6, coordinateRow22, coordinateRow85, coordinateRow86, coordinateRow17, coordinateRow60],
       ![coordinateRow9, coordinateRow87, coordinateRow12, coordinateRow94, coordinateRow44, coordinateRow90, coordinateRow91, coordinateRow95, coordinateRow99], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex42 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow6, coordinateRow22, coordinateRow54, coordinateRow85, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow87, coordinateRow12, coordinateRow100, coordinateRow44, coordinateRow101, coordinateRow93, ![(mkRat (-1572) 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat (-3972) 13), (mkRat 828 13), (mkRat 828 13), (mkRat 3228 13), (mkRat (-1572) 13), (mkRat 828 13)], coordinateRow31], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex43 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow6, coordinateRow22, coordinateRow54, coordinateRow85, coordinateRow55, coordinateRow8],
       ![coordinateRow9, coordinateRow87, coordinateRow12, coordinateRow100, coordinateRow44, coordinateRow58, coordinateRow93, coordinateRow102, coordinateRow98], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex44 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow22, coordinateRow85, coordinateRow49, coordinateRow17, coordinateRow60, coordinateRow55],
       ![coordinateRow9, coordinateRow87, coordinateRow81, coordinateRow44, coordinateRow93, coordinateRow103, coordinateRow104, coordinateRow96, coordinateRow63], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex45 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow22, coordinateRow85, coordinateRow49, coordinateRow17, coordinateRow55, coordinateRow8],
       ![coordinateRow9, coordinateRow87, coordinateRow81, coordinateRow44, coordinateRow93, coordinateRow103, ![(mkRat (-1449) 13), (mkRat (-1449) 13), (mkRat 2751 13), (mkRat 2751 13), (mkRat (-1449) 13), (mkRat 2751 13), (mkRat (-5649) 13), (mkRat 2751 13), (mkRat (-1449) 13)], coordinateRow97, coordinateRow98], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex46 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow22, coordinateRow85, coordinateRow49, coordinateRow46, coordinateRow55, coordinateRow8],
       ![coordinateRow9, coordinateRow87, coordinateRow81, coordinateRow44, coordinateRow93, coordinateRow76, coordinateRow105, coordinateRow97, coordinateRow106], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex47 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow22, coordinateRow85, coordinateRow86, coordinateRow49, coordinateRow17, coordinateRow60],
       ![coordinateRow9, coordinateRow87, coordinateRow81, coordinateRow44, coordinateRow90, coordinateRow91, coordinateRow103, coordinateRow104, coordinateRow99], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex48 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow40, coordinateRow22, coordinateRow54, coordinateRow85, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow87, coordinateRow78, coordinateRow107, coordinateRow44, coordinateRow101, coordinateRow93, ![(mkRat (-2400) 13), 0, 0, (mkRat (-2400) 13), 0, (mkRat 2400 13), 0, 0, 0], coordinateRow31], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex49 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow40, coordinateRow22, coordinateRow54, coordinateRow85, coordinateRow55, coordinateRow8],
       ![coordinateRow9, coordinateRow87, coordinateRow78, coordinateRow107, coordinateRow44, coordinateRow108, coordinateRow93, ![200, 0, 0, 200, 0, -200, 0, 0, 0], coordinateRow106], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex50 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow40, coordinateRow22, coordinateRow85, coordinateRow46, coordinateRow55, coordinateRow8],
       ![coordinateRow9, coordinateRow87, coordinateRow78, coordinateRow47, coordinateRow44, coordinateRow93, coordinateRow109, coordinateRow97, coordinateRow106], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex51 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow110, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow17],
       ![coordinateRow9, coordinateRow111, coordinateRow112, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow18, ![(mkRat 2751 13), (mkRat 2751 13), (mkRat 2751 13), (mkRat 2751 13), (mkRat 2751 13), (mkRat (-1449) 13), (mkRat (-1449) 13), (mkRat (-1449) 13), (mkRat (-1449) 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex52 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow110, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow22, coordinateRow17],
       ![coordinateRow9, coordinateRow111, coordinateRow112, coordinateRow11, coordinateRow12, coordinateRow34, coordinateRow38, coordinateRow36, coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex53 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow110, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow22, coordinateRow17],
       ![coordinateRow9, coordinateRow111, coordinateRow112, coordinateRow11, coordinateRow12, coordinateRow29, coordinateRow32, coordinateRow30, ![0, 0, (mkRat (-4200) 13), (mkRat 4200 13), 0, 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex54 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow110, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow22, coordinateRow49, coordinateRow17],
       ![coordinateRow9, coordinateRow111, coordinateRow112, coordinateRow11, coordinateRow50, coordinateRow51, coordinateRow44, coordinateRow52, coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex55 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow110, coordinateRow2, coordinateRow3, coordinateRow6, coordinateRow53, coordinateRow22, coordinateRow60],
       ![coordinateRow9, coordinateRow111, coordinateRow112, coordinateRow56, coordinateRow12, coordinateRow57, coordinateRow61, coordinateRow44, coordinateRow92], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex56 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow110, coordinateRow2, coordinateRow3, coordinateRow6, coordinateRow22, coordinateRow17, coordinateRow60],
       ![coordinateRow9, coordinateRow111, coordinateRow112, coordinateRow56, coordinateRow12, coordinateRow67, coordinateRow44, coordinateRow68, coordinateRow113], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex57 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow110, coordinateRow2, coordinateRow3, coordinateRow22, coordinateRow49, coordinateRow17, coordinateRow60],
       ![coordinateRow9, coordinateRow111, coordinateRow112, coordinateRow56, coordinateRow73, coordinateRow44, coordinateRow74, coordinateRow75, coordinateRow113], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex58 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow110, coordinateRow2, coordinateRow5, coordinateRow22, coordinateRow49, coordinateRow17, coordinateRow60],
       ![coordinateRow9, coordinateRow111, coordinateRow112, coordinateRow81, coordinateRow82, coordinateRow44, coordinateRow83, coordinateRow75, ![(mkRat 2648 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 2648 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-2152) 13), (mkRat (-552) 13), (mkRat (-552) 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex59 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow110, coordinateRow3, coordinateRow6, coordinateRow53, coordinateRow22, coordinateRow86, coordinateRow60],
       ![coordinateRow9, coordinateRow111, coordinateRow114, coordinateRow12, coordinateRow88, coordinateRow89, coordinateRow44, coordinateRow115, coordinateRow92], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex60 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow110, coordinateRow3, coordinateRow6, coordinateRow22, coordinateRow86, coordinateRow17, coordinateRow60],
       ![coordinateRow9, coordinateRow111, coordinateRow114, coordinateRow12, coordinateRow94, coordinateRow44, coordinateRow115, coordinateRow95, coordinateRow99], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex61 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow110, coordinateRow3, coordinateRow22, coordinateRow86, coordinateRow49, coordinateRow17, coordinateRow60],
       ![coordinateRow9, coordinateRow111, coordinateRow114, coordinateRow81, coordinateRow44, coordinateRow115, coordinateRow103, coordinateRow104, coordinateRow99], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex62 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow22, coordinateRow116, coordinateRow85, coordinateRow49, coordinateRow60, coordinateRow55],
       ![coordinateRow117, coordinateRow87, coordinateRow81, coordinateRow44, coordinateRow118, coordinateRow119, coordinateRow103, ![(mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-4304) 13), (mkRat 2096 13), (mkRat (-1104) 13)], coordinateRow63], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex63 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow22, coordinateRow116, coordinateRow85, coordinateRow49, coordinateRow46, coordinateRow55],
       ![coordinateRow117, coordinateRow87, coordinateRow81, coordinateRow44, coordinateRow118, coordinateRow119, coordinateRow76, coordinateRow105, coordinateRow120], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex64 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow22, coordinateRow116, coordinateRow85, coordinateRow86, coordinateRow49, coordinateRow60],
       ![coordinateRow117, coordinateRow87, coordinateRow81, coordinateRow44, coordinateRow118, coordinateRow121, coordinateRow91, coordinateRow103, coordinateRow122], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex65 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow22, coordinateRow116, coordinateRow85, coordinateRow123, coordinateRow49, coordinateRow46],
       ![coordinateRow117, coordinateRow87, coordinateRow81, coordinateRow44, coordinateRow124, coordinateRow119, coordinateRow125, coordinateRow76, ![0, 0, (mkRat (-2800) 13), 0, 0, (mkRat 2800 13), (mkRat 2800 13), (mkRat (-2800) 13), 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex66 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow22, coordinateRow116, coordinateRow85, coordinateRow123, coordinateRow49, coordinateRow126],
       ![coordinateRow117, coordinateRow87, coordinateRow81, coordinateRow44, coordinateRow124, coordinateRow119, ![(mkRat 828 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat (-1572) 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat 3228 13), (mkRat (-1572) 13), (mkRat 828 13)], coordinateRow127, ![0, 0, (mkRat 3000 13), 0, 0, (mkRat (-3000) 13), (mkRat (-3000) 13), (mkRat 3000 13), 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex67 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow22, coordinateRow116, coordinateRow85, coordinateRow86, coordinateRow49, coordinateRow126],
       ![coordinateRow117, coordinateRow87, coordinateRow81, coordinateRow44, coordinateRow124, ![(mkRat (-1048) 13), (mkRat 2152 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat 2152 13), (mkRat (-1048) 13), (mkRat 552 13)], ![(mkRat (-759) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-2959) 13), (mkRat 1441 13), (mkRat (-759) 13)], coordinateRow127, coordinateRow128], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow22, coordinateRow116, coordinateRow86, coordinateRow49, coordinateRow60, coordinateRow129],
       ![coordinateRow117, coordinateRow87, coordinateRow81, coordinateRow44, coordinateRow130, coordinateRow131, coordinateRow103, coordinateRow122, coordinateRow132], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow22, coordinateRow116, coordinateRow86, coordinateRow49, coordinateRow129, coordinateRow126],
       ![coordinateRow117, coordinateRow87, coordinateRow81, coordinateRow44, coordinateRow130, coordinateRow131, coordinateRow127, ![(mkRat 1834 13), (mkRat (-3766) 13), (mkRat 1834 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-3766) 13), (mkRat 1834 13), (mkRat (-966) 13)], coordinateRow128], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow53, coordinateRow22, coordinateRow116, coordinateRow85, coordinateRow86, coordinateRow60],
       ![coordinateRow117, coordinateRow87, coordinateRow12, coordinateRow133, coordinateRow44, coordinateRow118, coordinateRow121, coordinateRow91, coordinateRow92], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow53, coordinateRow22, coordinateRow116, coordinateRow85, coordinateRow60, coordinateRow55],
       ![coordinateRow117, coordinateRow87, coordinateRow12, coordinateRow133, coordinateRow44, coordinateRow118, coordinateRow119, coordinateRow62, coordinateRow63], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow53, coordinateRow22, coordinateRow116, coordinateRow86, coordinateRow60, coordinateRow129],
       ![coordinateRow117, coordinateRow87, coordinateRow12, coordinateRow133, coordinateRow44, coordinateRow130, coordinateRow131, coordinateRow92, coordinateRow132], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex73 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow53, coordinateRow22, coordinateRow54, coordinateRow116, coordinateRow85, coordinateRow55],
       ![coordinateRow117, coordinateRow87, coordinateRow12, ![(mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-2690) 13), (mkRat 1310 13), (mkRat (-690) 13)], coordinateRow44, coordinateRow58, coordinateRow118, coordinateRow119, coordinateRow59], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow40, coordinateRow22, coordinateRow116, coordinateRow85, coordinateRow123, coordinateRow46],
       ![coordinateRow117, coordinateRow87, coordinateRow78, coordinateRow47, coordinateRow44, coordinateRow124, coordinateRow119, coordinateRow125, ![0, 0, (mkRat (-2800) 13), (mkRat 2800 13), 0, 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow40, coordinateRow22, coordinateRow116, coordinateRow85, coordinateRow46, coordinateRow55],
       ![coordinateRow117, coordinateRow87, coordinateRow78, coordinateRow47, coordinateRow44, coordinateRow118, coordinateRow119, coordinateRow109, coordinateRow120], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow40, coordinateRow22, coordinateRow54, coordinateRow116, coordinateRow85, coordinateRow55],
       ![coordinateRow117, coordinateRow87, coordinateRow78, coordinateRow107, coordinateRow44, coordinateRow108, coordinateRow118, coordinateRow119, coordinateRow59], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex77 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow110, coordinateRow3, coordinateRow22, coordinateRow86, coordinateRow49, coordinateRow60, coordinateRow129],
       ![coordinateRow117, coordinateRow111, coordinateRow114, coordinateRow81, coordinateRow44, coordinateRow131, coordinateRow103, coordinateRow122, coordinateRow134], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex78 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow110, coordinateRow3, coordinateRow22, coordinateRow86, coordinateRow49, coordinateRow129, coordinateRow126],
       ![coordinateRow117, coordinateRow111, coordinateRow114, coordinateRow81, coordinateRow44, coordinateRow131, coordinateRow127, ![(mkRat 1834 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13)], coordinateRow128], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 9-atom cover, part 50. -/
noncomputable def quadratureSimplex79 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow110, coordinateRow3, coordinateRow53, coordinateRow22, coordinateRow86, coordinateRow60, coordinateRow129],
       ![coordinateRow117, coordinateRow111, coordinateRow114, coordinateRow12, coordinateRow133, coordinateRow44, coordinateRow131, coordinateRow92, coordinateRow134], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 50, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(9, (mkRat 4400 13))], [(1, (mkRat 2200 13))], [(12, (mkRat 4000 13))], [(18, (mkRat 18 13))], [(17, (mkRat 3000 13))], [(14, (mkRat 2400 13)), (18, (mkRat 12 13))], [(0, (mkRat 3600 13))]]
/-- At leaf 1 of the 9-atom cover, part 50, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(9, (mkRat 4400 13))], [(1, (mkRat 2200 13))], [(15, (mkRat 20 13))], [(17, (mkRat 3000 13))], [(18, (mkRat 8 13))], [(14, (mkRat 2400 13))], [(5, (mkRat 3600 13))]]
/-- At leaf 2 of the 9-atom cover, part 50, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(9, (mkRat 4400 13))], [(1, (mkRat 2200 13))], [(12, (mkRat 4000 13))], [(18, (mkRat 18 13))], [(14, (mkRat 2400 13)), (18, (mkRat 12 13))], [(17, (mkRat 3000 13))], [(0, (mkRat 3600 13))]]
/-- At leaf 3 of the 9-atom cover, part 50, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(9, (mkRat 4400 13))], [(1, (mkRat 2200 13))], [(16, (mkRat 20 13))], [(0, (mkRat 1600 13))], [(8, (mkRat 2400 13))], [(19, (mkRat 3400 13))], [(5, (mkRat 3000 13))]]
/-- At leaf 4 of the 9-atom cover, part 50, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(9, (mkRat 4400 13))], [(1, (mkRat 2200 13))], [(16, (mkRat 20 13))], [(18, (mkRat 8 13))], [(14, (mkRat 2400 13))], [(17, (mkRat 3000 13))], [(19, (mkRat 3600 13))]]
/-- At leaf 5 of the 9-atom cover, part 50, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(9, (mkRat 4400 13))], [(17, (mkRat 11 13))], [(16, (mkRat 8 13))], [(0, (mkRat 1600 13))], [(8, (mkRat 2400 13))], [(19, (mkRat 17 13))], [(5, (mkRat 3000 13))]]
/-- At leaf 6 of the 9-atom cover, part 50, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(9, (mkRat 4400 13))], [(17, (mkRat 11 13))], [(16, (mkRat 8 13))], [(12, (mkRat 1600 13))], [(18, (mkRat 12 13))], [(15, (mkRat 15 13))], [(19, (mkRat 18 13))]]
/-- At leaf 7 of the 9-atom cover, part 50, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(9, (mkRat 4400 13))], [(17, (mkRat 11 13))], [(14, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(15, (mkRat 15 13))], [(18, (mkRat 14 13))], [(8, (mkRat 3600 13))]]
/-- At leaf 8 of the 9-atom cover, part 50, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(2, (mkRat 2200 13))], [(1, (mkRat 1600 13))], [(0, (mkRat 1600 13))], [(17, (mkRat 8 13))], [(8, (mkRat 2400 13))], [(19, (mkRat 17 13))], [(5, (mkRat 3000 13))]]
/-- At leaf 9 of the 9-atom cover, part 50, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(2, (mkRat 2200 13))], [(1, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(19, (mkRat 7 13))], [(18, (mkRat 8 13))], [(8, (mkRat 2400 13))], [(5, (mkRat 3000 13))]]
/-- At leaf 10 of the 9-atom cover, part 50, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(2, (mkRat 2200 13))], [(1, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 7 26))], [(19, (mkRat 6 13))], [(15, (mkRat 15 13)), (17, (mkRat 15 26))], [(18, (mkRat 9 13))]]
/-- At leaf 11 of the 9-atom cover, part 50, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(2, (mkRat 2200 13))], [(1, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(20, (mkRat 1400 13))], [(15, (mkRat 15 13)), (17, (mkRat 15 26))], [(19, (mkRat 1 2))], [(8, (mkRat 3600 13))]]
/-- At leaf 12 of the 9-atom cover, part 50, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(2, (mkRat 2200 13))], [(14, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(15, (mkRat 15 13)), (17, (mkRat 15 26))], [(20, (mkRat 2800 13))], [(17, (mkRat 1 2))], [(8, (mkRat 3600 13))]]
/-- At leaf 13 of the 9-atom cover, part 50, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(13, (mkRat 4400 13))], [(1, (mkRat 2200 13))], [(8, (mkRat 3000 13))], [(19, (mkRat 10 13))], [(12, (mkRat 1600 13))], [(14, (mkRat 1400 13))], [(5, 200)]]
/-- At leaf 14 of the 9-atom cover, part 50, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(13, (mkRat 4400 13))], [(1, (mkRat 2200 13))], [(17, (mkRat 15 13))], [(12, (mkRat 1600 13))], [(14, (mkRat 1400 13))], [(18, 1)], [(19, (mkRat 18 13))]]
/-- At leaf 15 of the 9-atom cover, part 50, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(13, (mkRat 4400 13))], [(1, (mkRat 2200 13))], [(17, (mkRat 15 13))], [(12, (mkRat 1600 13))], [(15, (mkRat 7 13))], [(18, (mkRat 12 13))], [(5, (mkRat 3600 13))]]
/-- At leaf 16 of the 9-atom cover, part 50, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(13, (mkRat 4400 13))], [(16, (mkRat 11 13))], [(17, (mkRat 8 13))], [(12, (mkRat 1600 13))], [(15, (mkRat 7 13))], [(18, (mkRat 2400 13))], [(5, (mkRat 3600 13))]]
/-- At leaf 17 of the 9-atom cover, part 50, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(13, (mkRat 4400 13))], [(16, (mkRat 11 13))], [(17, (mkRat 8 13))], [(12, (mkRat 1600 13))], [(19, (mkRat 7 13))], [(18, 200)], [(8, (mkRat 3600 13))]]
/-- At leaf 18 of the 9-atom cover, part 50, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(13, (mkRat 4400 13))], [(16, (mkRat 11 13))], [(14, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(19, (mkRat 14 13))], [(15, 1)], [(8, (mkRat 3600 13))]]
/-- At leaf 19 of the 9-atom cover, part 50, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(2, (mkRat 2200 13))], [(1, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(5, (mkRat 1400 13)), (15, (mkRat 7 13))], [(18, (mkRat 8 13))], [(8, (mkRat 2400 13))], [(5, (mkRat 3000 13))]]
/-- At leaf 20 of the 9-atom cover, part 50, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(4, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(2, (mkRat 2200 13))], [(1, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(15, (mkRat 7 13)), (16, (mkRat 7 26))], [(17, (mkRat 6 13))], [(16, (mkRat 15 26))], [(18, (mkRat 9 13))]]

end LeanGoldbach.CubeRootNinePolytopePart50
