/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootNinePolytopePart10

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 0). -/
noncomputable def coordinateRow0 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 69 320), (mkRat 31 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 1). -/
noncomputable def coordinateRow1 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 11 80), (mkRat 69 320), (mkRat 483 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 2). -/
noncomputable def coordinateRow2 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 89 1800), (mkRat 19 225), (mkRat 19 225), (mkRat 241 1800), (mkRat 131 600), (mkRat 109 360)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 3). -/
noncomputable def coordinateRow3 : Fin 9 → ℚ := ![(mkRat 97 2400), (mkRat 97 2400), (mkRat 11 240), (mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 317 2400), (mkRat 131 600), (mkRat 731 2400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 4). -/
noncomputable def coordinateRow4 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 47 560), (mkRat 47 560), (mkRat 93 700), (mkRat 31 140), (mkRat 421 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 5). -/
noncomputable def coordinateRow5 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 179 800), (mkRat 483 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 6). -/
noncomputable def coordinateRow6 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 111 1400), (mkRat 31 350), (mkRat 93 700), (mkRat 31 140), (mkRat 421 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 7). -/
noncomputable def coordinateRow7 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 97 1200), (mkRat 11 120), (mkRat 19 150), (mkRat 131 600), (mkRat 359 1200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 8). -/
noncomputable def coordinateRow8 : Fin 9 → ℚ := ![(mkRat 111 2800), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 359 2800), (mkRat 607 2800), (mkRat 171 560)]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow9 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13)]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow10 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow11 : Fin 9 → ℚ := ![0, 0, (mkRat (-1800) 13), (mkRat 1800 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow12 : Fin 9 → ℚ := ![0, (mkRat (-2400) 13), (mkRat 2400 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow13 : Fin 9 → ℚ := ![0, (mkRat 2800 13), (mkRat 2800 13), 0, 0, (mkRat (-2800) 13), 0, 0, 0]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow14 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat (-2152) 13), (mkRat (-2152) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 15 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow15 : Fin 9 → ℚ := ![(mkRat (-2317) 13), (mkRat 483 13), (mkRat (-917) 13), (mkRat (-917) 13), (mkRat (-2317) 13), (mkRat 483 13), (mkRat 483 13), (mkRat 483 13), (mkRat 483 13)]
/-- Rational coefficient vector 16 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow16 : Fin 9 → ℚ := ![(mkRat (-2800) 13), (mkRat 2800 13), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 17). -/
noncomputable def coordinateRow17 : Fin 9 → ℚ := ![(mkRat 59 1500), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1000), (mkRat 131 600), (mkRat 917 3000)]
/-- Rational coefficient vector 18 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow18 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1400) 13), (mkRat 1400 13), 0, 0, 0]
/-- Rational coefficient vector 19 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow19 : Fin 9 → ℚ := ![(mkRat (-4965) 13), (mkRat 1035 13), (mkRat (-1965) 13), (mkRat (-1965) 13), (mkRat (-1965) 13), (mkRat (-1965) 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13)]
/-- Rational coefficient vector 20 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow20 : Fin 9 → ℚ := ![(mkRat 1834 13), (mkRat 1834 13), (mkRat 1834 13), (mkRat 1834 13), (mkRat 1834 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 21). -/
noncomputable def coordinateRow21 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 173 1400), (mkRat 31 140), (mkRat 421 1400)]
/-- Rational coefficient vector 22 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow22 : Fin 9 → ℚ := ![(mkRat 2317 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat 2317 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 23 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow23 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1200) 13), (mkRat 1200 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 24). -/
noncomputable def coordinateRow24 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 69 320), (mkRat 483 1600)]
/-- Rational coefficient vector 25 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow25 : Fin 9 → ℚ := ![(mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13)]
/-- Rational coefficient vector 26 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow26 : Fin 9 → ℚ := ![(mkRat (-1572) 13), (mkRat 3228 13), (mkRat 3228 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat (-1572) 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat 828 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 27). -/
noncomputable def coordinateRow27 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 241 5400), (mkRat 241 5400), (mkRat 241 5400), (mkRat 19 225), (mkRat 19 225), (mkRat 241 1800), (mkRat 131 600), (mkRat 109 360)]
/-- Rational coefficient vector 28 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow28 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 29 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow29 : Fin 9 → ℚ := ![(mkRat (-1883) 13), (mkRat 917 13), (mkRat (-1883) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 30). -/
noncomputable def coordinateRow30 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 19 150), (mkRat 131 600), (mkRat 359 1200)]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow31 : Fin 9 → ℚ := ![(mkRat (-1400) 13), (mkRat 1400 13), 0, (mkRat (-1400) 13), (mkRat (-1400) 13), (mkRat (-1400) 13), 0, (mkRat 1400 13), 0]
/-- Rational coefficient vector 32 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow32 : Fin 9 → ℚ := ![(mkRat 917 13), (mkRat (-1883) 13), (mkRat (-1883) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 33). -/
noncomputable def coordinateRow33 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 11 240), (mkRat 11 240), (mkRat 19 225), (mkRat 19 225), (mkRat 241 1800), (mkRat 131 600), (mkRat 109 360)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 34). -/
noncomputable def coordinateRow34 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 151 3200), (mkRat 151 3200), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 69 320), (mkRat 483 1600)]
/-- Rational coefficient vector 35 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow35 : Fin 9 → ℚ := ![(mkRat (-3228) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13)]
/-- Rational coefficient vector 36 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow36 : Fin 9 → ℚ := ![(mkRat 5848 13), (mkRat (-3752) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 37 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow37 : Fin 9 → ℚ := ![(mkRat (-4800) 13), (mkRat 4800 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 38 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow38 : Fin 9 → ℚ := ![(mkRat (-6579) 13), (mkRat 4221 13), (mkRat (-1179) 13), (mkRat (-1179) 13), (mkRat (-1179) 13), (mkRat (-1179) 13), (mkRat 621 13), (mkRat 621 13), (mkRat 621 13)]
/-- Rational coefficient vector 39 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow39 : Fin 9 → ℚ := ![(mkRat 4304 13), (mkRat (-2096) 13), (mkRat 4304 13), (mkRat 1104 13), (mkRat (-2096) 13), (mkRat (-2096) 13), (mkRat 1104 13), (mkRat (-2096) 13), (mkRat 1104 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 40). -/
noncomputable def coordinateRow40 : Fin 9 → ℚ := ![(mkRat 9 220), (mkRat 9 220), (mkRat 103 2200), (mkRat 103 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 283 2200), (mkRat 119 550), (mkRat 669 2200)]
/-- Rational coefficient vector 41 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow41 : Fin 9 → ℚ := ![(mkRat (-2400) 13), 0, (mkRat 2400 13), (mkRat (-2400) 13), (mkRat (-2400) 13), (mkRat (-2400) 13), 0, (mkRat 2400 13), 0]
/-- Rational coefficient vector 42 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow42 : Fin 9 → ℚ := ![(mkRat 2200 13), (mkRat (-2200) 13), 0, (mkRat 2200 13), (mkRat 2200 13), (mkRat 2200 13), 0, (mkRat (-2200) 13), 0]
/-- Rational coefficient vector 43 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow43 : Fin 9 → ℚ := ![0, (mkRat 2400 13), (mkRat 2400 13), 0, 0, (mkRat (-2400) 13), 0, 0, 0]
/-- Rational coefficient vector 44 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow44 : Fin 9 → ℚ := ![(mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 45). -/
noncomputable def coordinateRow45 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 41 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 69 320), (mkRat 483 1600)]
/-- Rational coefficient vector 46 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow46 : Fin 9 → ℚ := ![(mkRat (-1800) 13), 0, 0, 0, (mkRat (-1800) 13), (mkRat (-1800) 13), 0, (mkRat 1800 13), 0]
/-- Rational coefficient vector 47 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow47 : Fin 9 → ℚ := ![(mkRat 1600 13), 0, (mkRat (-1600) 13), (mkRat 1600 13), (mkRat 1600 13), (mkRat 1600 13), 0, (mkRat (-1600) 13), 0]
/-- Rational coefficient vector 48 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow48 : Fin 9 → ℚ := ![0, (mkRat (-2200) 13), (mkRat 2200 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 49 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow49 : Fin 9 → ℚ := ![(mkRat (-2959) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-759) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 50). -/
noncomputable def coordinateRow50 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 225), (mkRat 11 120), (mkRat 241 1800), (mkRat 131 600), (mkRat 109 360)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 51). -/
noncomputable def coordinateRow51 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 151 1600), (mkRat 207 1600), (mkRat 69 320), (mkRat 483 1600)]
/-- Rational coefficient vector 52 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow52 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 53 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow53 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 54 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow54 : Fin 9 → ℚ := ![0, (mkRat 1400 13), (mkRat 1400 13), 0, (mkRat (-1400) 13), 0, 0, 0, 0]
/-- Rational coefficient vector 55 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow55 : Fin 9 → ℚ := ![(mkRat (-2979) 13), (mkRat (-1179) 13), (mkRat (-2979) 13), (mkRat (-1179) 13), (mkRat (-1179) 13), (mkRat 621 13), (mkRat 621 13), (mkRat 621 13), (mkRat 621 13)]
/-- Rational coefficient vector 56 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow56 : Fin 9 → ℚ := ![0, (mkRat (-1800) 13), (mkRat (-1800) 13), 0, 0, (mkRat 1800 13), 0, 0, 0]
/-- Rational coefficient vector 57 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow57 : Fin 9 → ℚ := ![0, (mkRat (-1600) 13), (mkRat (-1600) 13), 0, 0, (mkRat 1600 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 58). -/
noncomputable def coordinateRow58 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 83 2000), (mkRat 83 2000), (mkRat 179 2000), (mkRat 179 2000), (mkRat 131 1000), (mkRat 441 2000), (mkRat 607 2000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 59). -/
noncomputable def coordinateRow59 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 11 120), (mkRat 11 120), (mkRat 19 150), (mkRat 131 600), (mkRat 109 360)]
/-- Rational coefficient vector 60 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow60 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 61 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow61 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1800) 13), (mkRat 1800 13), 0, 0, 0]
/-- Rational coefficient vector 62 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow62 : Fin 9 → ℚ := ![0, (mkRat (-2000) 13), (mkRat (-2000) 13), 0, (mkRat 2000 13), 0, 0, 0, 0]
/-- Rational coefficient vector 63 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow63 : Fin 9 → ℚ := ![0, (mkRat (-1800) 13), (mkRat (-1800) 13), 0, (mkRat 1800 13), 0, 0, 0, 0]
/-- Rational coefficient vector 64 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow64 : Fin 9 → ℚ := ![(mkRat (-1600) 13), 0, (mkRat (-1600) 13), (mkRat (-1600) 13), (mkRat (-1600) 13), 0, 0, (mkRat 1600 13), 0]
/-- Rational coefficient vector 65 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow65 : Fin 9 → ℚ := ![0, (mkRat 1200 13), (mkRat 1200 13), 0, (mkRat (-1200) 13), 0, 0, 0, 0]
/-- Rational coefficient vector 66 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow66 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0]
/-- Rational coefficient vector 67 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow67 : Fin 9 → ℚ := ![(mkRat (-2400) 13), (mkRat (-2400) 13), 0, (mkRat (-2400) 13), (mkRat (-2400) 13), 0, 0, (mkRat 2400 13), 0]
/-- Rational coefficient vector 68 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow68 : Fin 9 → ℚ := ![(mkRat 2200 13), 0, (mkRat 2200 13), (mkRat 2200 13), (mkRat 2200 13), 0, 0, (mkRat (-2200) 13), 0]
/-- Rational coefficient vector 69 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow69 : Fin 9 → ℚ := ![(mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 70 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow70 : Fin 9 → ℚ := ![(mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 71 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow71 : Fin 9 → ℚ := ![(mkRat (-1800) 13), (mkRat (-1800) 13), (mkRat (-1800) 13), 0, (mkRat (-1800) 13), 0, 0, (mkRat 1800 13), 0]
/-- Rational coefficient vector 72 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow72 : Fin 9 → ℚ := ![(mkRat 1600 13), (mkRat 1600 13), 0, (mkRat 1600 13), (mkRat 1600 13), 0, 0, (mkRat (-1600) 13), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 73). -/
noncomputable def coordinateRow73 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 93 700), (mkRat 297 1400), (mkRat 421 1400)]
/-- Rational coefficient vector 74 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow74 : Fin 9 → ℚ := ![(mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 75 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow75 : Fin 9 → ℚ := ![(mkRat 1400 13), 0, 0, 0, (mkRat 1400 13), (mkRat 1400 13), 0, (mkRat (-1400) 13), 0]
/-- Rational coefficient vector 76 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow76 : Fin 9 → ℚ := ![0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 77 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow77 : Fin 9 → ℚ := ![(mkRat 1400 13), (mkRat 1400 13), (mkRat 1400 13), 0, (mkRat 1400 13), 0, 0, (mkRat (-1400) 13), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 78). -/
noncomputable def coordinateRow78 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 47 560), (mkRat 47 560), (mkRat 93 700), (mkRat 607 2800), (mkRat 171 560)]
/-- Rational coefficient vector 79 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow79 : Fin 9 → ℚ := ![(mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat 496 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat 496 13)]
/-- Rational coefficient vector 80 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow80 : Fin 9 → ℚ := ![(mkRat 3766 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 966 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 81). -/
noncomputable def coordinateRow81 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 17 200), (mkRat 13 100), (mkRat 43 200), (mkRat 61 200)]
/-- Rational coefficient vector 82 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow82 : Fin 9 → ℚ := ![0, (mkRat (-3200) 13), (mkRat 3200 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 83 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow83 : Fin 9 → ℚ := ![731, -69, -269, 131, 131, 131, -69, -69, -69]
/-- Rational coefficient vector 84 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow84 : Fin 9 → ℚ := ![269, 69, 69, 69, -131, -131, 69, -131, 69]
/-- Rational coefficient vector 85 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow85 : Fin 9 → ℚ := ![-331, 69, -131, -131, -131, -131, 69, 69, 69]
/-- Rational coefficient vector 86 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow86 : Fin 9 → ℚ := ![0, -1, -1, 0, 1, 0, 0, 0, 0]
/-- Rational coefficient vector 87 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow87 : Fin 9 → ℚ := ![0, -1, -1, 0, 0, 1, 0, 0, 0]
/-- Rational coefficient vector 88 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow88 : Fin 9 → ℚ := ![331, -69, 131, 131, 331, -69, -69, -69, -69]
/-- Rational coefficient vector 89 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow89 : Fin 9 → ℚ := ![1, 0, -1, 1, 1, 1, 0, -1, 0]
/-- Rational coefficient vector 90 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow90 : Fin 9 → ℚ := ![1, -1, 0, 1, 1, 1, 0, -1, 0]
/-- Rational coefficient vector 91 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow91 : Fin 9 → ℚ := ![1, 0, 0, 0, 1, 1, 0, -1, 0]
/-- Rational coefficient vector 92 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow92 : Fin 9 → ℚ := ![1, 1, 0, 1, 1, 0, 0, -1, 0]
/-- Rational coefficient vector 93 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow93 : Fin 9 → ℚ := ![1, 1, 1, 0, 1, 0, 0, -1, 0]
/-- Rational coefficient vector 94 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow94 : Fin 9 → ℚ := ![-731, 469, -131, -131, -131, -131, 69, 69, 69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 95). -/
noncomputable def coordinateRow95 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 93 700), (mkRat 359 1400), (mkRat 359 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 96). -/
noncomputable def coordinateRow96 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 41 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 800), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 97). -/
noncomputable def coordinateRow97 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 173 1400), (mkRat 731 2800), (mkRat 731 2800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 98). -/
noncomputable def coordinateRow98 : Fin 9 → ℚ := ![(mkRat 97 2400), (mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 317 2400), (mkRat 207 800), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 99). -/
noncomputable def coordinateRow99 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 9 100), (mkRat 13 100), (mkRat 13 50), (mkRat 13 50)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 100). -/
noncomputable def coordinateRow100 : Fin 9 → ℚ := ![(mkRat 29 680), (mkRat 29 680), (mkRat 79 1700), (mkRat 79 1700), (mkRat 29 340), (mkRat 303 3400), (mkRat 87 680), (mkRat 883 3400), (mkRat 883 3400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 101). -/
noncomputable def coordinateRow101 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 173 1400), (mkRat 359 1400), (mkRat 93 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 102). -/
noncomputable def coordinateRow102 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 11 240), (mkRat 11 240), (mkRat 317 3600), (mkRat 317 3600), (mkRat 19 150), (mkRat 469 1800), (mkRat 469 1800)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 103). -/
noncomputable def coordinateRow103 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 179 4000), (mkRat 179 4000), (mkRat 69 800), (mkRat 69 800), (mkRat 131 1000), (mkRat 131 500), (mkRat 131 500)]
/-- Rational coefficient vector 104 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow104 : Fin 9 → ℚ := ![(mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 105 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow105 : Fin 9 → ℚ := ![(mkRat 1834 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13)]
/-- Rational coefficient vector 106 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow106 : Fin 9 → ℚ := ![-200, 0, -200, 0, 0, 200, 0, 0, 0]
/-- Rational coefficient vector 107 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow107 : Fin 9 → ℚ := ![(mkRat 3400 13), 0, (mkRat 3400 13), 0, (mkRat (-3400) 13), 0, 0, 0, 0]
/-- Rational coefficient vector 108 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow108 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-1400) 13), (mkRat 1400 13)]
/-- Rational coefficient vector 109 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow109 : Fin 9 → ℚ := ![(mkRat (-4158) 13), (mkRat (-2358) 13), (mkRat 1242 13), (mkRat 1242 13), (mkRat 4842 13), (mkRat 1242 13), (mkRat (-558) 13), (mkRat (-558) 13), (mkRat (-558) 13)]
/-- Rational coefficient vector 110 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow110 : Fin 9 → ℚ := ![(mkRat 620 13), (mkRat (-1380) 13), (mkRat (-1380) 13), (mkRat (-1380) 13), (mkRat (-1380) 13), (mkRat (-1380) 13), (mkRat 620 13), (mkRat 620 13), (mkRat 620 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 111). -/
noncomputable def coordinateRow111 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 800), (mkRat 427 1600)]
/-- Rational coefficient vector 112 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow112 : Fin 9 → ℚ := ![(mkRat (-3234) 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat 966 13), (mkRat 3766 13), (mkRat 966 13), (mkRat (-434) 13), (mkRat (-1834) 13), (mkRat 966 13)]
/-- Rational coefficient vector 113 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow113 : Fin 9 → ℚ := ![(mkRat 3696 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-4304) 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat 496 13), (mkRat 496 13)]
/-- Rational coefficient vector 114 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow114 : Fin 9 → ℚ := ![(mkRat (-4000) 13), (mkRat (-4000) 13), 0, 0, (mkRat 4000 13), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 115). -/
noncomputable def coordinateRow115 : Fin 9 → ℚ := ![(mkRat 159 3800), (mkRat 159 3800), (mkRat 43 950), (mkRat 43 950), (mkRat 159 1900), (mkRat 331 3800), (mkRat 503 3800), (mkRat 993 3800), (mkRat 993 3800)]
/-- Rational coefficient vector 116 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow116 : Fin 9 → ℚ := ![(mkRat (-527) 13), (mkRat (-2227) 13), (mkRat 4573 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat (-527) 13), (mkRat (-2227) 13), (mkRat 1173 13)]
/-- Rational coefficient vector 117 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow117 : Fin 9 → ℚ := ![(mkRat 4389 13), (mkRat 2489 13), (mkRat (-1311) 13), (mkRat (-1311) 13), (mkRat (-5111) 13), (mkRat (-1311) 13), (mkRat 589 13), (mkRat 2489 13), (mkRat (-1311) 13)]
/-- Rational coefficient vector 118 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow118 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 119). -/
noncomputable def coordinateRow119 : Fin 9 → ℚ := ![(mkRat 111 2800), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 359 2800), (mkRat 731 2800), (mkRat 731 2800)]
/-- Rational coefficient vector 120 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow120 : Fin 9 → ℚ := ![0, 0, 0, 0, -200, 200, 0, 0, 0]
/-- Rational coefficient vector 121 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow121 : Fin 9 → ℚ := ![(mkRat (-2800) 13), 0, (mkRat (-2800) 13), 0, (mkRat 2800 13), 0, 0, 0, 0]
/-- Rational coefficient vector 122 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow122 : Fin 9 → ℚ := ![(mkRat (-558) 13), (mkRat (-2358) 13), (mkRat 4842 13), (mkRat 1242 13), (mkRat 1242 13), (mkRat 1242 13), (mkRat (-558) 13), (mkRat (-558) 13), (mkRat (-558) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 123). -/
noncomputable def coordinateRow123 : Fin 9 → ℚ := ![(mkRat 59 1500), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1000), (mkRat 131 500), (mkRat 131 500)]
/-- Rational coefficient vector 124 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow124 : Fin 9 → ℚ := ![(mkRat (-3668) 13), (mkRat (-3668) 13), 364, (mkRat 1932 13), 364, (mkRat 1932 13), (mkRat (-868) 13), (mkRat (-868) 13), (mkRat (-868) 13)]
/-- Rational coefficient vector 125 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow125 : Fin 9 → ℚ := ![(mkRat 930 13), (mkRat 3930 13), (mkRat (-8070) 13), (mkRat (-2070) 13), (mkRat (-2070) 13), (mkRat (-2070) 13), (mkRat 930 13), (mkRat 930 13), (mkRat 930 13)]
/-- Rational coefficient vector 126 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow126 : Fin 9 → ℚ := ![0, (mkRat (-4000) 13), (mkRat 4000 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 127 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow127 : Fin 9 → ℚ := ![(mkRat (-1834) 13), (mkRat (-1834) 13), 182, (mkRat 966 13), 182, (mkRat 966 13), (mkRat (-434) 13), (mkRat (-1834) 13), (mkRat 966 13)]
/-- Rational coefficient vector 128 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow128 : Fin 9 → ℚ := ![(mkRat 2096 13), (mkRat 2096 13), -208, (mkRat (-1104) 13), -208, (mkRat (-1104) 13), (mkRat 496 13), (mkRat 496 13), (mkRat 496 13)]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow129 : Fin 9 → ℚ := ![(mkRat (-3000) 13), 0, (mkRat (-3000) 13), 0, (mkRat 3000 13), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 130). -/
noncomputable def coordinateRow130 : Fin 9 → ℚ := ![(mkRat 111 2800), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 47 560), (mkRat 31 350), (mkRat 93 700), (mkRat 731 2800), (mkRat 731 2800)]
/-- Rational coefficient vector 131 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow131 : Fin 9 → ℚ := ![-262, -262, 338, 138, 138, 338, -62, -262, 138]
/-- Rational coefficient vector 132 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow132 : Fin 9 → ℚ := ![(mkRat 868 13), (mkRat 3668 13), (mkRat (-7532) 13), (mkRat (-1932) 13), (mkRat (-1932) 13), (mkRat (-1932) 13), (mkRat 868 13), (mkRat 3668 13), (mkRat (-1932) 13)]
/-- Rational coefficient vector 133 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow133 : Fin 9 → ℚ := ![(mkRat 3800 13), 0, (mkRat 3800 13), 0, (mkRat (-3800) 13), 0, 0, 0, 0]
/-- Rational coefficient vector 134 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow134 : Fin 9 → ℚ := ![(mkRat 3668 13), (mkRat 3668 13), -364, (mkRat (-1932) 13), -364, (mkRat (-1932) 13), (mkRat 868 13), (mkRat 3668 13), (mkRat (-1932) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 135). -/
noncomputable def coordinateRow135 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 151 3200), (mkRat 151 3200), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 207 800), (mkRat 207 800)]
/-- Rational coefficient vector 136 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow136 : Fin 9 → ℚ := ![(mkRat (-2400) 13), (mkRat 2400 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 137 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow137 : Fin 9 → ℚ := ![(mkRat 3200 13), 0, (mkRat 3200 13), 0, 0, (mkRat (-3200) 13), 0, 0, 0]
/-- Rational coefficient vector 138 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow138 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-3400) 13), (mkRat 3400 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 139). -/
noncomputable def coordinateRow139 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 11 240), (mkRat 11 240), (mkRat 19 225), (mkRat 19 225), (mkRat 241 1800), (mkRat 469 1800), (mkRat 469 1800)]
/-- Rational coefficient vector 140 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow140 : Fin 9 → ℚ := ![(mkRat (-496) 13), (mkRat (-2096) 13), (mkRat 4304 13), (mkRat 1104 13), (mkRat 1104 13), (mkRat 1104 13), (mkRat (-496) 13), (mkRat (-2096) 13), (mkRat 1104 13)]
/-- Rational coefficient vector 141 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow141 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-3800) 13), (mkRat 3800 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 142). -/
noncomputable def coordinateRow142 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 17 200), (mkRat 27 200), (mkRat 13 50), (mkRat 13 50)]
/-- Rational coefficient vector 143 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow143 : Fin 9 → ℚ := ![(mkRat (-3144) 13), (mkRat (-744) 13), (mkRat 6456 13), (mkRat 1656 13), (mkRat 1656 13), (mkRat 1656 13), (mkRat (-744) 13), (mkRat (-3144) 13), (mkRat 1656 13)]
/-- Rational coefficient vector 144 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow144 : Fin 9 → ℚ := ![262, 262, -338, -138, -138, -338, 62, 262, -138]
/-- Rational coefficient vector 145 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow145 : Fin 9 → ℚ := ![(mkRat (-2800) 13), 0, (mkRat (-2800) 13), 0, 0, (mkRat 2800 13), 0, 0, 0]
/-- Rational coefficient vector 146 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow146 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-2800) 13), (mkRat 2800 13), 0, 0, 0]
/-- Rational coefficient vector 147 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow147 : Fin 9 → ℚ := ![62, 262, -538, -138, -138, -138, 62, 262, -138]
/-- Rational coefficient vector 148 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow148 : Fin 9 → ℚ := ![(mkRat 3600 13), 0, (mkRat 3600 13), 0, 0, (mkRat (-3600) 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 149). -/
noncomputable def coordinateRow149 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 19 150), (mkRat 207 800), (mkRat 207 800)]
/-- Rational coefficient vector 150 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow150 : Fin 9 → ℚ := ![(mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13)]
/-- Rational coefficient vector 151 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow151 : Fin 9 → ℚ := ![(mkRat 2400 13), (mkRat 2400 13), 0, 0, (mkRat (-2400) 13), 0, 0, 0, 0]
/-- Rational coefficient vector 152 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow152 : Fin 9 → ℚ := ![0, (mkRat (-3200) 13), (mkRat 3200 13), 0, (mkRat 3200 13), (mkRat (-3200) 13), 0, 0, 0]
/-- Rational coefficient vector 153 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow153 : Fin 9 → ℚ := ![(mkRat 589 13), (mkRat (-1311) 13), (mkRat (-1311) 13), (mkRat (-1311) 13), (mkRat (-1311) 13), (mkRat (-1311) 13), (mkRat 589 13), (mkRat 2489 13), (mkRat (-1311) 13)]
/-- Rational coefficient vector 154 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow154 : Fin 9 → ℚ := ![(mkRat (-434) 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13), (mkRat (-434) 13), (mkRat (-1834) 13), (mkRat 966 13)]
/-- Rational coefficient vector 155 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow155 : Fin 9 → ℚ := ![(mkRat 496 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat 496 13), (mkRat 496 13)]
/-- Rational coefficient vector 156 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow156 : Fin 9 → ℚ := ![(mkRat (-2400) 13), 0, (mkRat 2400 13), 0, (mkRat 2400 13), (mkRat (-2400) 13), 0, 0, 0]
/-- Rational coefficient vector 157 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow157 : Fin 9 → ℚ := ![0, 200, -200, 0, -200, 200, 0, 0, 0]
/-- Rational coefficient vector 158 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow158 : Fin 9 → ℚ := ![0, (mkRat (-3400) 13), (mkRat 3400 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 159 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow159 : Fin 9 → ℚ := ![0, (mkRat (-3800) 13), (mkRat 3800 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 160 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow160 : Fin 9 → ℚ := ![0, (mkRat (-3600) 13), (mkRat 3600 13), 0, (mkRat 3600 13), (mkRat (-3600) 13), 0, 0, 0]
/-- Rational coefficient vector 161 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow161 : Fin 9 → ℚ := ![0, (mkRat 2800 13), (mkRat (-2800) 13), 0, (mkRat (-2800) 13), (mkRat 2800 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 162). -/
noncomputable def coordinateRow162 : Fin 9 → ℚ := ![(mkRat 131 3000), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 3000), (mkRat 83 1000), (mkRat 131 1500), (mkRat 131 1000), (mkRat 131 500), (mkRat 131 500)]
/-- Rational coefficient vector 163 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow163 : Fin 9 → ℚ := ![-200, 200, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 164 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow164 : Fin 9 → ℚ := ![(mkRat 3000 13), 0, (mkRat (-3000) 13), 0, (mkRat (-3000) 13), (mkRat 3000 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 165). -/
noncomputable def coordinateRow165 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 9 100), (mkRat 1 8), (mkRat 13 50), (mkRat 13 50)]
/-- Rational coefficient vector 166 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow166 : Fin 9 → ℚ := ![169, 69, -131, 69, -131, 269, -31, -31, -31]
/-- Rational coefficient vector 167 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow167 : Fin 9 → ℚ := ![(mkRat 465 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat 465 13), (mkRat 465 13), (mkRat 465 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 168). -/
noncomputable def coordinateRow168 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 47 560), (mkRat 47 560), (mkRat 93 700), (mkRat 731 2800), (mkRat 731 2800)]
/-- Rational coefficient vector 169 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow169 : Fin 9 → ℚ := ![(mkRat 828 13), 156, (mkRat 3228 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat 828 13), (mkRat (-372) 13), (mkRat (-1572) 13), (mkRat 828 13)]
/-- Rational coefficient vector 170 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow170 : Fin 9 → ℚ := ![(mkRat 1834 13), (mkRat 434 13), (mkRat (-3766) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 434 13), (mkRat 1834 13), (mkRat (-966) 13)]
/-- Rational coefficient vector 171 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow171 : Fin 9 → ℚ := ![-200, 0, 200, 0, 200, -200, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 172). -/
noncomputable def coordinateRow172 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 841 3200), (mkRat 841 3200)]
/-- Rational coefficient vector 173 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow173 : Fin 9 → ℚ := ![0, (mkRat 1400 13), (mkRat 2800 13), 0, 0, 0, (mkRat (-1400) 13), 0, 0]
/-- Rational coefficient vector 174 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow174 : Fin 9 → ℚ := ![(mkRat 2096 13), (mkRat 496 13), (mkRat (-4304) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat 2096 13), (mkRat (-1104) 13)]
/-- Rational coefficient vector 175 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow175 : Fin 9 → ℚ := ![0, 200, 200, 0, 0, -200, 0, 0, 0]
/-- Rational coefficient vector 176 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow176 : Fin 9 → ℚ := ![(mkRat (-1104) 13), -208, (mkRat (-4304) 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat 2096 13), (mkRat (-1104) 13)]
/-- Rational coefficient vector 177 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow177 : Fin 9 → ℚ := ![(mkRat 2800 13), (mkRat 2800 13), 0, 0, (mkRat (-2800) 13), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 178). -/
noncomputable def coordinateRow178 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 89 1800), (mkRat 19 225), (mkRat 19 225), (mkRat 241 1800), (mkRat 469 1800), (mkRat 469 1800)]
/-- Rational coefficient vector 179 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow179 : Fin 9 → ℚ := ![0, (mkRat 1600 13), (mkRat 1600 13), (mkRat 1600 13), 0, 0, (mkRat (-1600) 13), 0, 0]
/-- Rational coefficient vector 180 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow180 : Fin 9 → ℚ := ![0, (mkRat (-1800) 13), (mkRat (-3600) 13), 0, 0, 0, (mkRat 1800 13), 0, 0]
/-- Rational coefficient vector 181 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow181 : Fin 9 → ℚ := ![(mkRat 2096 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13)]
/-- Rational coefficient vector 182 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow182 : Fin 9 → ℚ := ![(mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 183). -/
noncomputable def coordinateRow183 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 151 1600), (mkRat 207 1600), (mkRat 207 800), (mkRat 207 800)]
/-- Rational coefficient vector 184 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow184 : Fin 9 → ℚ := ![(mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 185 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow185 : Fin 9 → ℚ := ![0, 200, 200, 0, -200, 0, 0, 0, 0]
/-- Rational coefficient vector 186 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow186 : Fin 9 → ℚ := ![-262, -62, 538, 138, 138, 138, -62, -262, 138]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 187). -/
noncomputable def coordinateRow187 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 11 120), (mkRat 11 120), (mkRat 19 150), (mkRat 469 1800), (mkRat 469 1800)]
/-- Rational coefficient vector 188 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow188 : Fin 9 → ℚ := ![(mkRat (-3000) 13), (mkRat 3000 13), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 189). -/
noncomputable def coordinateRow189 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 83 2000), (mkRat 83 2000), (mkRat 179 2000), (mkRat 179 2000), (mkRat 131 1000), (mkRat 131 500), (mkRat 131 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 190). -/
noncomputable def coordinateRow190 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 225), (mkRat 11 120), (mkRat 241 1800), (mkRat 469 1800), (mkRat 469 1800)]
/-- Rational coefficient vector 191 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow191 : Fin 9 → ℚ := ![(mkRat (-2096) 13), (mkRat (-2096) 13), 208, (mkRat 1104 13), (mkRat 1104 13), 208, (mkRat (-496) 13), (mkRat (-2096) 13), (mkRat 1104 13)]
/-- Rational coefficient vector 192 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow192 : Fin 9 → ℚ := ![(mkRat 2358 13), (mkRat 558 13), (mkRat (-4842) 13), (mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat 558 13), (mkRat 2358 13), (mkRat (-1242) 13)]
/-- Rational coefficient vector 193 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow193 : Fin 9 → ℚ := ![0, (mkRat 2800 13), (mkRat 2800 13), 0, (mkRat (-2800) 13), 0, 0, 0, 0]
/-- Rational coefficient vector 194 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow194 : Fin 9 → ℚ := ![(mkRat 3000 13), (mkRat 3000 13), 0, 0, (mkRat (-3000) 13), 0, 0, 0, 0]
/-- Rational coefficient vector 195 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow195 : Fin 9 → ℚ := ![169, 269, 69, 69, -131, 69, -31, -31, -31]
/-- Rational coefficient vector 196 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow196 : Fin 9 → ℚ := ![0, 0, (mkRat 1400 13), 0, 0, (mkRat 1400 13), (mkRat (-1400) 13), 0, 0]
/-- Rational coefficient vector 197 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow197 : Fin 9 → ℚ := ![(mkRat 2096 13), (mkRat 2096 13), -208, (mkRat (-1104) 13), (mkRat (-1104) 13), -208, (mkRat 496 13), (mkRat 2096 13), (mkRat (-1104) 13)]
/-- Rational coefficient vector 198 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow198 : Fin 9 → ℚ := ![0, 0, 0, (mkRat 1600 13), 0, (mkRat 1600 13), (mkRat (-1600) 13), 0, 0]
/-- Rational coefficient vector 199 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow199 : Fin 9 → ℚ := ![0, 0, (mkRat (-1800) 13), 0, 0, (mkRat (-1800) 13), (mkRat 1800 13), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 10 (vector 200). -/
noncomputable def coordinateRow200 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 11 80), (mkRat 207 800), (mkRat 207 800)]
/-- Rational coefficient vector 201 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow201 : Fin 9 → ℚ := ![(mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 202 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow202 : Fin 9 → ℚ := ![0, (mkRat (-1600) 13), (mkRat (-1600) 13), (mkRat (-1600) 13), 0, 0, (mkRat 1600 13), 0, 0]
/-- Rational coefficient vector 203 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow203 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1600) 13), 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0]
/-- Rational coefficient vector 204 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow204 : Fin 9 → ℚ := ![1, 1, 0, 0, -1, 0, 0, 0, 0]
/-- Rational coefficient vector 205 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow205 : Fin 9 → ℚ := ![-1, 0, -1, 0, 1, 0, 0, 0, 0]
/-- Rational coefficient vector 206 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow206 : Fin 9 → ℚ := ![1, 0, 1, 0, 0, -1, 0, 0, 0]
/-- Rational coefficient vector 207 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow207 : Fin 9 → ℚ := ![31, 131, -269, -69, -69, -69, 31, 131, -69]
/-- Rational coefficient vector 208 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow208 : Fin 9 → ℚ := ![131, 131, -169, -69, -69, -169, 31, 131, -69]
/-- Rational coefficient vector 209 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow209 : Fin 9 → ℚ := ![131, 131, -169, -69, -169, -69, 31, 31, 31]
/-- Rational coefficient vector 210 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow210 : Fin 9 → ℚ := ![31, 131, -269, -69, -69, -69, 31, 31, 31]
/-- Rational coefficient vector 211 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow211 : Fin 9 → ℚ := ![131, 131, -169, -69, -169, -69, 31, 131, -69]
/-- Rational coefficient vector 212 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow212 : Fin 9 → ℚ := ![1, 0, -1, 0, -1, 1, 0, 0, 0]
/-- Rational coefficient vector 213 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow213 : Fin 9 → ℚ := ![0, 1, -1, 0, -1, 1, 0, 0, 0]
/-- Rational coefficient vector 214 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow214 : Fin 9 → ℚ := ![-31, 69, 69, 69, 69, 69, -31, -131, 69]
/-- Rational coefficient vector 215 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow215 : Fin 9 → ℚ := ![-169, -69, 131, -69, 131, -269, 31, 131, -69]
/-- Rational coefficient vector 216 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow216 : Fin 9 → ℚ := ![-169, 131, -69, -69, 131, -269, 31, 131, -69]
/-- Rational coefficient vector 217 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow217 : Fin 9 → ℚ := ![-169, -269, -69, -69, 131, -69, 31, 131, -69]
/-- Rational coefficient vector 218 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow218 : Fin 9 → ℚ := ![-169, -69, -269, -69, 131, -69, 31, 131, -69]
/-- Rational coefficient vector 219 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow219 : Fin 9 → ℚ := ![0, -1, -2, 0, 0, 0, 1, 0, 0]
/-- Rational coefficient vector 220 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow220 : Fin 9 → ℚ := ![0, -1, -1, -1, 0, 0, 1, 0, 0]
/-- Rational coefficient vector 221 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow221 : Fin 9 → ℚ := ![0, 0, -1, 0, 0, -1, 1, 0, 0]
/-- Rational coefficient vector 222 for linear forms on the atom exponents in the 9-atom cover, part 10. -/
noncomputable def coordinateRow222 : Fin 9 → ℚ := ![0, 0, 0, -1, 0, -1, 1, 0, 0]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex0 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow15, ![(mkRat 1986 13), (mkRat (-414) 13), (mkRat 786 13), (mkRat 786 13), (mkRat 786 13), (mkRat 786 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13)], coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex1 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, coordinateRow18, coordinateRow19, coordinateRow20], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex2 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow21, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, ![(mkRat (-1600) 13), (mkRat (-1600) 13), (mkRat (-3200) 13), (mkRat (-1600) 13), (mkRat (-1600) 13), (mkRat 1600 13), 0, (mkRat 1600 13), 0], coordinateRow22, coordinateRow23, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex3 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow17, coordinateRow8, coordinateRow24],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow25, coordinateRow18, ![(mkRat (-6930) 13), 390, (mkRat 2070 13), (mkRat (-930) 13), (mkRat (-3930) 13), (mkRat (-3930) 13), (mkRat 2070 13), (mkRat (-930) 13), (mkRat 2070 13)], ![(mkRat 4585 13), (mkRat (-3815) 13), (mkRat (-3815) 13), (mkRat 385 13), (mkRat 4585 13), (mkRat 4585 13), (mkRat (-2415) 13), (mkRat 1785 13), (mkRat (-2415) 13)], coordinateRow26], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex4 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow17, coordinateRow27, coordinateRow24],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow25, coordinateRow18, ![(mkRat (-4035) 26), (mkRat 1965 26), (mkRat (-4035) 26), (mkRat (-1035) 26), (mkRat 1965 26), (mkRat 1965 26), (mkRat (-1035) 26), (mkRat 1965 26), (mkRat (-1035) 26)], ![(mkRat (-5895) 26), (mkRat 4905 26), (mkRat 4905 26), (mkRat (-495) 26), (mkRat (-5895) 26), (mkRat (-5895) 26), (mkRat 3105 26), (mkRat (-2295) 26), (mkRat 3105 26)], coordinateRow28], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex5 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow7, coordinateRow8, coordinateRow24],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow25, ![(mkRat (-3234) 13), 182, (mkRat 966 13), (mkRat (-434) 13), (mkRat (-3234) 13), (mkRat (-434) 13), (mkRat 966 13), (mkRat (-434) 13), (mkRat 966 13)], ![(mkRat 2772 13), -156, (mkRat (-828) 13), (mkRat 372 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat 372 13), (mkRat (-828) 13)], coordinateRow29, coordinateRow26], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex6 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow30, coordinateRow21, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow31, ![(mkRat 1200 13), (mkRat 1200 13), (mkRat 2400 13), (mkRat 1200 13), (mkRat 1200 13), (mkRat (-1200) 13), 0, (mkRat (-1200) 13), 0], coordinateRow32, coordinateRow23, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex7 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow30, coordinateRow7, coordinateRow8, coordinateRow24],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow31, ![(mkRat 2772 13), -156, (mkRat (-828) 13), (mkRat 372 13), (mkRat 2772 13), (mkRat 372 13), (mkRat (-828) 13), (mkRat 372 13), (mkRat (-828) 13)], coordinateRow23, coordinateRow29, coordinateRow26], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex8 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow33, coordinateRow34, coordinateRow24],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow35, coordinateRow25, coordinateRow18, ![(mkRat (-1737) 13), (mkRat 1863 13), (mkRat 3663 13), (mkRat 63 13), (mkRat (-3537) 13), (mkRat (-3537) 13), (mkRat 1863 13), (mkRat (-1737) 13), (mkRat 1863 13)], coordinateRow36, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex9 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow33, coordinateRow27, coordinateRow24],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow35, coordinateRow25, coordinateRow18, ![(mkRat 4842 13), (mkRat (-2358) 13), (mkRat 4842 13), (mkRat 1242 13), (mkRat (-2358) 13), (mkRat (-2358) 13), (mkRat 1242 13), (mkRat (-2358) 13), (mkRat 1242 13)], coordinateRow38, coordinateRow28], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex10 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow7, coordinateRow34, coordinateRow24],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow35, coordinateRow25, ![(mkRat (-1351) 13), (mkRat 1449 13), (mkRat 2849 13), (mkRat 49 13), (mkRat (-4151) 13), (mkRat (-1351) 13), (mkRat 1449 13), (mkRat (-1351) 13), (mkRat 1449 13)], ![(mkRat 1158 13), (mkRat (-1242) 13), (mkRat (-2442) 13), (mkRat (-42) 13), (mkRat 2358 13), (mkRat 2358 13), (mkRat (-1242) 13), (mkRat 1158 13), (mkRat (-1242) 13)], coordinateRow39, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex11 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow30, coordinateRow7, coordinateRow34, coordinateRow24],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow35, ![(mkRat 483 13), (mkRat 483 13), (mkRat 1883 13), (mkRat (-917) 13), (mkRat (-2317) 13), (mkRat (-2317) 13), (mkRat 483 13), (mkRat 483 13), (mkRat 483 13)], ![(mkRat 1158 13), (mkRat (-1242) 13), (mkRat (-2442) 13), (mkRat (-42) 13), (mkRat 3558 13), (mkRat 1158 13), (mkRat (-1242) 13), (mkRat 1158 13), (mkRat (-1242) 13)], coordinateRow23, coordinateRow39, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex12 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow40, coordinateRow30, coordinateRow21, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow41, coordinateRow42, coordinateRow43, coordinateRow32, coordinateRow23, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex13 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow40, coordinateRow30, coordinateRow7, coordinateRow8, coordinateRow24],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow41, coordinateRow42, coordinateRow44, coordinateRow23, coordinateRow29, coordinateRow26], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex14 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow40, coordinateRow30, coordinateRow7, coordinateRow34, coordinateRow24],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow41, ![(mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-2959) 13), (mkRat 1441 13), (mkRat 3641 13), (mkRat 3641 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13)], coordinateRow44, coordinateRow23, coordinateRow39, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex15 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow40, coordinateRow30, coordinateRow21, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow46, coordinateRow47, coordinateRow48, coordinateRow43, coordinateRow32, coordinateRow23, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex16 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow40, coordinateRow30, coordinateRow7, coordinateRow8, coordinateRow24],
       ![coordinateRow9, coordinateRow10, coordinateRow46, coordinateRow47, coordinateRow48, coordinateRow44, coordinateRow23, coordinateRow29, coordinateRow26], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex17 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow40, coordinateRow30, coordinateRow7, coordinateRow34, coordinateRow24],
       ![coordinateRow9, coordinateRow10, coordinateRow46, coordinateRow47, coordinateRow49, coordinateRow44, coordinateRow23, coordinateRow39, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex18 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow6, coordinateRow50, coordinateRow51, coordinateRow8],
       ![coordinateRow9, coordinateRow52, coordinateRow11, coordinateRow12, coordinateRow53, coordinateRow54, coordinateRow55, ![(mkRat 2648 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13)], coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex19 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow6, coordinateRow50, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow52, coordinateRow11, coordinateRow12, coordinateRow53, coordinateRow54, coordinateRow56, coordinateRow19, coordinateRow20], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex20 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow51, coordinateRow8],
       ![coordinateRow9, coordinateRow52, coordinateRow11, coordinateRow12, coordinateRow53, coordinateRow15, ![(mkRat 1986 13), (mkRat 786 13), (mkRat 1986 13), (mkRat 786 13), (mkRat 786 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13)], coordinateRow57, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex21 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow50, coordinateRow58, coordinateRow59, coordinateRow8],
       ![coordinateRow9, coordinateRow52, coordinateRow11, coordinateRow12, coordinateRow60, coordinateRow61, ![(mkRat (-3310) 13), (mkRat (-1310) 13), (mkRat (-3310) 13), (mkRat (-1310) 13), (mkRat 690 13), (mkRat (-1310) 13), (mkRat 690 13), (mkRat 690 13), (mkRat 690 13)], ![(mkRat 2979 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat (-621) 13)], coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex22 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow50, coordinateRow58, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow52, coordinateRow11, coordinateRow12, coordinateRow60, coordinateRow61, coordinateRow62, coordinateRow19, coordinateRow20], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex23 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow50, coordinateRow51, coordinateRow59, coordinateRow8],
       ![coordinateRow9, coordinateRow52, coordinateRow11, coordinateRow12, coordinateRow60, coordinateRow55, ![(mkRat 2648 13), (mkRat 1048 13), (mkRat 2648 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13)], coordinateRow63, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex24 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow21, coordinateRow7, coordinateRow51, coordinateRow8],
       ![coordinateRow9, coordinateRow52, coordinateRow11, coordinateRow12, coordinateRow64, coordinateRow22, coordinateRow65, coordinateRow57, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex25 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow5, coordinateRow21, coordinateRow51, coordinateRow59, coordinateRow8],
       ![coordinateRow9, coordinateRow52, coordinateRow11, coordinateRow12, coordinateRow64, ![(mkRat 2317 13), (mkRat 917 13), (mkRat 2317 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13)], coordinateRow66, coordinateRow63, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex26 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow40, coordinateRow21, coordinateRow7, coordinateRow51, coordinateRow8],
       ![coordinateRow9, coordinateRow52, coordinateRow11, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow65, coordinateRow57, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex27 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow40, coordinateRow21, coordinateRow51, coordinateRow59, coordinateRow8],
       ![coordinateRow9, coordinateRow52, coordinateRow11, coordinateRow67, coordinateRow68, coordinateRow70, coordinateRow66, coordinateRow63, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex28 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow40, coordinateRow21, coordinateRow7, coordinateRow51, coordinateRow8],
       ![coordinateRow9, coordinateRow52, coordinateRow71, coordinateRow72, coordinateRow48, coordinateRow69, coordinateRow65, coordinateRow57, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex29 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow40, coordinateRow21, coordinateRow51, coordinateRow59, coordinateRow8],
       ![coordinateRow9, coordinateRow52, coordinateRow71, coordinateRow72, coordinateRow48, coordinateRow70, coordinateRow66, coordinateRow63, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex30 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow73, coordinateRow45, coordinateRow40, coordinateRow30, coordinateRow21, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow74, coordinateRow75, coordinateRow76, coordinateRow48, coordinateRow43, coordinateRow32, coordinateRow23, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex31 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow73, coordinateRow45, coordinateRow40, coordinateRow30, coordinateRow7, coordinateRow8, coordinateRow24],
       ![coordinateRow9, coordinateRow74, coordinateRow75, coordinateRow76, coordinateRow48, coordinateRow44, coordinateRow23, coordinateRow29, coordinateRow26], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex32 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow73, coordinateRow45, coordinateRow40, coordinateRow30, coordinateRow7, coordinateRow34, coordinateRow24],
       ![coordinateRow9, coordinateRow74, coordinateRow75, coordinateRow76, coordinateRow49, coordinateRow44, coordinateRow23, coordinateRow39, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex33 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow73, coordinateRow45, coordinateRow40, coordinateRow21, coordinateRow7, coordinateRow51, coordinateRow8],
       ![coordinateRow9, coordinateRow74, coordinateRow77, coordinateRow76, coordinateRow48, coordinateRow69, coordinateRow65, coordinateRow57, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex34 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow73, coordinateRow45, coordinateRow40, coordinateRow21, coordinateRow51, coordinateRow59, coordinateRow8],
       ![coordinateRow9, coordinateRow74, coordinateRow77, coordinateRow76, coordinateRow48, coordinateRow70, coordinateRow66, coordinateRow63, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex35 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow6, coordinateRow78, coordinateRow33, coordinateRow34, coordinateRow24],
       ![coordinateRow79, coordinateRow10, coordinateRow11, coordinateRow25, coordinateRow18, coordinateRow80, ![(mkRat (-6579) 13), (mkRat 621 13), (mkRat 2421 13), (mkRat (-1179) 13), (mkRat (-1179) 13), (mkRat (-1179) 13), (mkRat 621 13), (mkRat 621 13), (mkRat 621 13)], coordinateRow36, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex36 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow6, coordinateRow78, coordinateRow33, coordinateRow27, coordinateRow24],
       ![coordinateRow79, coordinateRow10, coordinateRow11, coordinateRow25, coordinateRow18, coordinateRow80, ![0, (mkRat (-3600) 13), (mkRat 3600 13), 0, 0, 0, 0, 0, 0], coordinateRow38, coordinateRow28], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex37 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow6, coordinateRow78, coordinateRow34, coordinateRow24, coordinateRow81],
       ![coordinateRow79, coordinateRow10, coordinateRow11, coordinateRow25, coordinateRow18, ![(mkRat (-6468) 13), (mkRat 1932 13), 364, (mkRat (-868) 13), (mkRat (-3668) 13), (mkRat (-3668) 13), (mkRat 1932 13), (mkRat (-868) 13), (mkRat 1932 13)], coordinateRow82, coordinateRow37, coordinateRow83], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex38 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow6, coordinateRow7, coordinateRow34, coordinateRow24, coordinateRow81],
       ![coordinateRow79, coordinateRow10, coordinateRow11, coordinateRow25, ![(mkRat (-3234) 13), (mkRat 966 13), 182, (mkRat (-434) 13), (mkRat (-3234) 13), (mkRat (-434) 13), (mkRat 966 13), (mkRat (-434) 13), (mkRat 966 13)], ![(mkRat 2772 13), (mkRat (-828) 13), -156, (mkRat 372 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat 372 13), (mkRat (-828) 13)], coordinateRow82, coordinateRow37, coordinateRow84], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex39 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow4, coordinateRow30, coordinateRow7, coordinateRow34, coordinateRow24, coordinateRow81],
       ![coordinateRow79, coordinateRow10, coordinateRow11, ![(mkRat (-1400) 13), 0, (mkRat 1400 13), (mkRat (-1400) 13), (mkRat (-1400) 13), (mkRat (-1400) 13), 0, (mkRat 1400 13), 0], ![(mkRat 2772 13), (mkRat (-828) 13), -156, (mkRat 372 13), (mkRat 2772 13), (mkRat 372 13), (mkRat (-828) 13), (mkRat 372 13), (mkRat (-828) 13)], coordinateRow23, coordinateRow82, coordinateRow37, coordinateRow84], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex40 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow30, coordinateRow7, coordinateRow34, coordinateRow24, coordinateRow81],
       ![coordinateRow79, coordinateRow10, coordinateRow46, coordinateRow47, coordinateRow44, coordinateRow23, coordinateRow82, coordinateRow37, coordinateRow84], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex41 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow73, coordinateRow45, coordinateRow30, coordinateRow7, coordinateRow34, coordinateRow24, coordinateRow81],
       ![coordinateRow79, coordinateRow74, coordinateRow75, coordinateRow76, coordinateRow44, coordinateRow23, coordinateRow82, coordinateRow37, coordinateRow84], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex42 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow103],
       ![coordinateRow104, coordinateRow76, coordinateRow105, coordinateRow43, coordinateRow106, coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow110], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex43 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow101, coordinateRow111, coordinateRow103],
       ![coordinateRow104, coordinateRow76, coordinateRow105, coordinateRow43, coordinateRow106, coordinateRow107, coordinateRow112, coordinateRow113, coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex44 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow115, coordinateRow111, coordinateRow103],
       ![coordinateRow104, coordinateRow76, coordinateRow105, coordinateRow43, coordinateRow106, coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex45 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow101, coordinateRow119, coordinateRow102, coordinateRow103],
       ![coordinateRow104, coordinateRow76, coordinateRow105, coordinateRow43, coordinateRow120, coordinateRow108, coordinateRow121, coordinateRow122, coordinateRow110], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex46 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow101, coordinateRow119, coordinateRow123, coordinateRow103],
       ![coordinateRow104, coordinateRow76, coordinateRow105, coordinateRow43, coordinateRow120, coordinateRow108, coordinateRow124, coordinateRow125, coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex47 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow101, coordinateRow111, coordinateRow123, coordinateRow103],
       ![coordinateRow104, coordinateRow76, coordinateRow105, coordinateRow43, coordinateRow120, coordinateRow127, coordinateRow128, coordinateRow129, coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex48 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow130, coordinateRow115, coordinateRow111, coordinateRow103],
       ![coordinateRow104, coordinateRow76, coordinateRow105, coordinateRow43, coordinateRow131, coordinateRow132, coordinateRow133, coordinateRow118, coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex49 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow130, coordinateRow111, coordinateRow123, coordinateRow103],
       ![coordinateRow104, coordinateRow76, coordinateRow105, coordinateRow43, coordinateRow131, coordinateRow134, coordinateRow118, coordinateRow129, coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex50 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow135, coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow103],
       ![coordinateRow104, coordinateRow76, coordinateRow105, coordinateRow136, coordinateRow137, coordinateRow138, coordinateRow108, coordinateRow109, coordinateRow110], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex51 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow135, coordinateRow100, coordinateRow101, coordinateRow111, coordinateRow103],
       ![coordinateRow104, coordinateRow76, coordinateRow105, coordinateRow136, coordinateRow137, coordinateRow138, coordinateRow112, coordinateRow113, coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex52 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow135, coordinateRow100, coordinateRow115, coordinateRow111, coordinateRow103],
       ![coordinateRow104, coordinateRow76, coordinateRow105, coordinateRow136, coordinateRow137, ![(mkRat (-3927) 13), (mkRat (-2227) 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 4573 13), (mkRat (-527) 13), (mkRat (-2227) 13), (mkRat 1173 13)], coordinateRow117, coordinateRow118, coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex53 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow135, coordinateRow139, coordinateRow115, coordinateRow111, coordinateRow103],
       ![coordinateRow104, coordinateRow76, coordinateRow105, coordinateRow136, coordinateRow140, ![(mkRat 4158 13), (mkRat 2358 13), (mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat (-4842) 13), (mkRat 558 13), (mkRat 2358 13), (mkRat (-1242) 13)], coordinateRow141, coordinateRow118, coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex54 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow142, coordinateRow130, coordinateRow115, coordinateRow111, coordinateRow103],
       ![coordinateRow104, coordinateRow76, coordinateRow105, coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow133, coordinateRow118, coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex55 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow142, coordinateRow130, coordinateRow111, coordinateRow123, coordinateRow103],
       ![coordinateRow104, coordinateRow76, coordinateRow105, coordinateRow143, coordinateRow144, coordinateRow146, coordinateRow118, coordinateRow129, coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex56 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow142, coordinateRow139, coordinateRow115, coordinateRow111, coordinateRow103],
       ![coordinateRow104, coordinateRow76, coordinateRow105, coordinateRow143, coordinateRow147, coordinateRow148, coordinateRow141, coordinateRow118, coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex57 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow149, coordinateRow98, coordinateRow135, coordinateRow100, coordinateRow115, coordinateRow111],
       ![coordinateRow104, coordinateRow76, coordinateRow150, coordinateRow151, coordinateRow136, coordinateRow152, ![(mkRat (-527) 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat (-2227) 13), (mkRat 4573 13), (mkRat (-527) 13), (mkRat (-2227) 13), (mkRat 1173 13)], coordinateRow153, coordinateRow118], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex58 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow149, coordinateRow98, coordinateRow135, coordinateRow100, coordinateRow101, coordinateRow111],
       ![coordinateRow104, coordinateRow76, coordinateRow150, coordinateRow151, coordinateRow136, coordinateRow152, coordinateRow138, coordinateRow154, coordinateRow155], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex59 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow149, coordinateRow98, coordinateRow135, coordinateRow139, coordinateRow115, coordinateRow111],
       ![coordinateRow104, coordinateRow76, coordinateRow150, coordinateRow151, coordinateRow136, coordinateRow140, ![(mkRat 558 13), (mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat 2358 13), (mkRat (-4842) 13), (mkRat 558 13), (mkRat 2358 13), (mkRat (-1242) 13)], coordinateRow141, coordinateRow118], 0, []⟩

end LeanGoldbach.CubeRootNinePolytopePart10
