/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootNinePolytopePart19

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 0). -/
noncomputable def coordinateRow0 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 207 1400), (mkRat 71 280), (mkRat 71 280)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 1). -/
noncomputable def coordinateRow1 : Fin 9 → ℚ := ![(mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 3 50), (mkRat 19 200), (mkRat 31 200), (mkRat 1 4), (mkRat 1 4)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 2). -/
noncomputable def coordinateRow2 : Fin 9 → ℚ := ![(mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 43 400), (mkRat 31 200), (mkRat 1 4), (mkRat 1 4)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 3). -/
noncomputable def coordinateRow3 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 207 1400), (mkRat 69 280), (mkRat 73 280)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 4). -/
noncomputable def coordinateRow4 : Fin 9 → ℚ := ![(mkRat 111 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 1300), (mkRat 393 2600), (mkRat 131 520), (mkRat 131 520)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 5). -/
noncomputable def coordinateRow5 : Fin 9 → ℚ := ![(mkRat 159 3400), (mkRat 159 3400), (mkRat 159 3400), (mkRat 179 3400), (mkRat 179 3400), (mkRat 169 1700), (mkRat 517 3400), (mkRat 171 680), (mkRat 171 680)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 6). -/
noncomputable def coordinateRow6 : Fin 9 → ℚ := ![(mkRat 121 2600), (mkRat 121 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 1300), (mkRat 393 2600), (mkRat 131 520), (mkRat 131 520)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 7). -/
noncomputable def coordinateRow7 : Fin 9 → ℚ := ![(mkRat 221 4600), (mkRat 221 4600), (mkRat 241 4600), (mkRat 241 4600), (mkRat 241 4600), (mkRat 241 2300), (mkRat 663 4600), (mkRat 229 920), (mkRat 229 920)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 8). -/
noncomputable def coordinateRow8 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 227 4200), (mkRat 227 4200), (mkRat 227 4200), (mkRat 69 700), (mkRat 207 1400), (mkRat 69 280), (mkRat 69 280)]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow9 : Fin 9 → ℚ := ![(mkRat 917 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat 917 10), (mkRat (-483) 10)]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow10 : Fin 9 → ℚ := ![0, 0, 0, -80, 80, 0, 0, 0, 0]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow11 : Fin 9 → ℚ := ![(mkRat 262 5), (mkRat 262 5), (mkRat (-138) 5), (mkRat (-138) 5), (mkRat (-138) 5), (mkRat 262 5), (mkRat 262 5), (mkRat (-138) 5), (mkRat (-138) 5)]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow12 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, -70, 70]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow13 : Fin 9 → ℚ := ![-130, 130, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow14 : Fin 9 → ℚ := ![0, 0, -170, 170, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 15 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow15 : Fin 9 → ℚ := ![(mkRat 2751 40), (mkRat 2751 40), (mkRat 2751 40), (mkRat 2751 40), (mkRat (-1449) 40), (mkRat (-1449) 40), (mkRat 2751 40), (mkRat (-1449) 40), (mkRat (-1449) 40)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 16). -/
noncomputable def coordinateRow16 : Fin 9 → ℚ := ![(mkRat 19 400), (mkRat 19 400), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 19 200), (mkRat 31 200), (mkRat 1 4), (mkRat 1 4)]
/-- Rational coefficient vector 17 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow17 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 18). -/
noncomputable def coordinateRow18 : Fin 9 → ℚ := ![(mkRat 29 600), (mkRat 29 600), (mkRat 29 600), (mkRat 11 200), (mkRat 11 200), (mkRat 31 300), (mkRat 29 200), (mkRat 149 600), (mkRat 149 600)]
/-- Rational coefficient vector 19 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow19 : Fin 9 → ℚ := ![(mkRat (-2227) 40), (mkRat (-12427) 40), (mkRat 1173 40), (mkRat 4573 40), (mkRat (-2227) 40), (mkRat (-2227) 40), (mkRat 1173 40), (mkRat 1173 40), (mkRat 1173 40)]
/-- Rational coefficient vector 20 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow20 : Fin 9 → ℚ := ![(mkRat (-3013) 40), (mkRat (-12213) 40), (mkRat 6187 40), (mkRat (-3013) 40), (mkRat 1587 40), (mkRat 1587 40), (mkRat (-3013) 40), (mkRat 1587 40), (mkRat 1587 40)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 21). -/
noncomputable def coordinateRow21 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 79 1400), (mkRat 79 1400), (mkRat 69 700), (mkRat 207 1400), (mkRat 69 280), (mkRat 69 280)]
/-- Rational coefficient vector 22 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow22 : Fin 9 → ℚ := ![(mkRat 917 10), (mkRat 3717 10), (mkRat (-1883) 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat (-483) 10)]
/-- Rational coefficient vector 23 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow23 : Fin 9 → ℚ := ![0, -210, 210, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 24). -/
noncomputable def coordinateRow24 : Fin 9 → ℚ := ![(mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 43 800), (mkRat 43 800), (mkRat 19 200), (mkRat 31 200), (mkRat 1 4), (mkRat 1 4)]
/-- Rational coefficient vector 25 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow25 : Fin 9 → ℚ := ![(mkRat (-2227) 20), (mkRat (-9027) 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat 1173 20), (mkRat (-2227) 20), (mkRat 1173 20), (mkRat 1173 20)]
/-- Rational coefficient vector 26 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow26 : Fin 9 → ℚ := ![(mkRat (-262) 5), (mkRat (-1462) 5), (mkRat 938 5), (mkRat (-262) 5), (mkRat (-262) 5), (mkRat (-262) 5), (mkRat 138 5), (mkRat 138 5), (mkRat 138 5)]
/-- Rational coefficient vector 27 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow27 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat 5117 20), (mkRat (-3283) 20), (mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 28). -/
noncomputable def coordinateRow28 : Fin 9 → ℚ := ![(mkRat 13 300), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 11 75), (mkRat 1 4), (mkRat 1 4)]
/-- Rational coefficient vector 29 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow29 : Fin 9 → ℚ := ![(mkRat (-4303) 20), (mkRat (-6903) 20), (mkRat 897 20), (mkRat 3497 20), (mkRat (-1703) 20), (mkRat (-1703) 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20)]
/-- Rational coefficient vector 30 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow30 : Fin 9 → ℚ := ![(mkRat 393 5), (mkRat 2193 5), (mkRat (-207) 5), (mkRat (-807) 5), (mkRat 393 5), (mkRat 393 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat (-207) 5)]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow31 : Fin 9 → ℚ := ![0, 0, -150, 150, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 32 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow32 : Fin 9 → ℚ := ![(mkRat (-393) 4), (mkRat (-1593) 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4), (mkRat (-393) 4), (mkRat 207 4), (mkRat 207 4)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 33). -/
noncomputable def coordinateRow33 : Fin 9 → ℚ := ![(mkRat 97 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 107 1100), (mkRat 331 2200), (mkRat 109 440), (mkRat 109 440)]
/-- Rational coefficient vector 34 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow34 : Fin 9 → ℚ := ![(mkRat 1441 20), (mkRat 5841 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat 1441 20), (mkRat (-759) 20), (mkRat (-759) 20)]
/-- Rational coefficient vector 35 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow35 : Fin 9 → ℚ := ![0, 0, -140, 140, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 36). -/
noncomputable def coordinateRow36 : Fin 9 → ℚ := ![(mkRat 13 300), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 19 200), (mkRat 31 200), (mkRat 1 4), (mkRat 1 4)]
/-- Rational coefficient vector 37 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow37 : Fin 9 → ℚ := ![(mkRat (-4303) 20), (mkRat (-4303) 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20), (mkRat (-1703) 20), (mkRat 897 20), (mkRat 897 20)]
/-- Rational coefficient vector 38 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow38 : Fin 9 → ℚ := ![(mkRat 393 5), (mkRat 1593 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat 393 5), (mkRat (-207) 5), (mkRat (-207) 5)]
/-- Rational coefficient vector 39 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow39 : Fin 9 → ℚ := ![0, 0, -160, 160, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 40 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow40 : Fin 9 → ℚ := ![(mkRat (-262) 5), (mkRat (-1462) 5), (mkRat 138 5), (mkRat 538 5), (mkRat (-262) 5), (mkRat (-262) 5), (mkRat 138 5), (mkRat 138 5), (mkRat 138 5)]
/-- Rational coefficient vector 41 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow41 : Fin 9 → ℚ := ![(mkRat 1441 20), (mkRat 8041 20), (mkRat (-759) 20), (mkRat (-2959) 20), (mkRat 1441 20), (mkRat 1441 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 42). -/
noncomputable def coordinateRow42 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 83 600), (mkRat 29 120), (mkRat 31 120)]
/-- Rational coefficient vector 43 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow43 : Fin 9 → ℚ := ![(mkRat (-2317) 20), (mkRat (-3717) 20), (mkRat 483 20), (mkRat 1883 20), (mkRat (-917) 20), (mkRat (-917) 20), (mkRat 483 20), (mkRat (-917) 20), (mkRat 1883 20)]
/-- Rational coefficient vector 44 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow44 : Fin 9 → ℚ := ![(mkRat 993 10), (mkRat 1593 10), (mkRat (-207) 10), (mkRat (-807) 10), (mkRat 393 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10)]
/-- Rational coefficient vector 45 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow45 : Fin 9 → ℚ := ![-120, 120, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 46 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow46 : Fin 9 → ℚ := ![(mkRat (-993) 5), (mkRat (-993) 5), (mkRat 207 5), (mkRat 207 5), (mkRat 207 5), (mkRat 207 5), (mkRat (-393) 5), (mkRat 207 5), (mkRat 207 5)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 47). -/
noncomputable def coordinateRow47 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 227 1400), (mkRat 69 280), (mkRat 69 280)]
/-- Rational coefficient vector 48 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow48 : Fin 9 → ℚ := ![-80, -80, 0, 0, 0, 80, 0, 0, 0]
/-- Rational coefficient vector 49 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow49 : Fin 9 → ℚ := ![(mkRat 2317 20), (mkRat 2317 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 50). -/
noncomputable def coordinateRow50 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 31 200), (mkRat 29 120), (mkRat 29 120)]
/-- Rational coefficient vector 51 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow51 : Fin 9 → ℚ := ![-110, 110, 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 52 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow52 : Fin 9 → ℚ := ![(mkRat 993 10), (mkRat 993 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 53). -/
noncomputable def coordinateRow53 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 79 700), (mkRat 207 1400), (mkRat 69 280), (mkRat 69 280)]
/-- Rational coefficient vector 54 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow54 : Fin 9 → ℚ := ![-80, -160, 0, 80, -80, 0, 80, -80, 80]
/-- Rational coefficient vector 55 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow55 : Fin 9 → ℚ := ![(mkRat 2317 20), (mkRat 3717 20), (mkRat (-483) 20), (mkRat (-1883) 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-1883) 20)]
/-- Rational coefficient vector 56 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow56 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, -60, 60]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 57). -/
noncomputable def coordinateRow57 : Fin 9 → ℚ := ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 89 1400), (mkRat 69 700), (mkRat 207 1400), (mkRat 69 280), (mkRat 69 280)]
/-- Rational coefficient vector 58 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow58 : Fin 9 → ℚ := ![-80, -160, 0, 0, 0, 0, 80, -80, 80]
/-- Rational coefficient vector 59 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow59 : Fin 9 → ℚ := ![70, 140, 0, -70, 70, 0, -70, 70, -70]
/-- Rational coefficient vector 60 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow60 : Fin 9 → ℚ := ![(mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20)]
/-- Rational coefficient vector 61 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow61 : Fin 9 → ℚ := ![-70, -70, 0, 0, 0, 70, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 62). -/
noncomputable def coordinateRow62 : Fin 9 → ℚ := ![(mkRat 117 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 107 1100), (mkRat 311 2200), (mkRat 109 440), (mkRat 109 440)]
/-- Rational coefficient vector 63 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow63 : Fin 9 → ℚ := ![(mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat 917 10), (mkRat (-483) 10), (mkRat 917 10), (mkRat (-483) 10)]
/-- Rational coefficient vector 64 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow64 : Fin 9 → ℚ := ![110, 110, 0, 0, 0, -110, 0, 0, 0]
/-- Rational coefficient vector 65 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow65 : Fin 9 → ℚ := ![(mkRat 393 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 66). -/
noncomputable def coordinateRow66 : Fin 9 → ℚ := ![(mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 600), (mkRat 31 300), (mkRat 83 600), (mkRat 1 4), (mkRat 1 4)]
/-- Rational coefficient vector 67 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow67 : Fin 9 → ℚ := ![(mkRat 217 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat 217 10), (mkRat 217 10), (mkRat 217 10)]
/-- Rational coefficient vector 68 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow68 : Fin 9 → ℚ := ![60, 120, 0, 0, 0, 0, -60, 60, -60]
/-- Rational coefficient vector 69 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow69 : Fin 9 → ℚ := ![0, 0, 0, -70, 70, 0, 0, 0, 0]
/-- Rational coefficient vector 70 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow70 : Fin 9 → ℚ := ![331, 531, -69, -269, 131, 131, -69, -69, -69]
/-- Rational coefficient vector 71 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow71 : Fin 9 → ℚ := ![131, 731, -469, 131, 131, 131, -69, -69, -69]
/-- Rational coefficient vector 72 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow72 : Fin 9 → ℚ := ![131, 731, -69, -269, 131, 131, -69, -69, -69]
/-- Rational coefficient vector 73 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow73 : Fin 9 → ℚ := ![1, 2, 0, -1, 1, 0, -1, 1, -1]
/-- Rational coefficient vector 74 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow74 : Fin 9 → ℚ := ![331, 531, -69, -269, 131, 131, -69, 131, -269]
/-- Rational coefficient vector 75 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow75 : Fin 9 → ℚ := ![1, 2, 0, 0, 0, 0, -1, 1, -1]
/-- Rational coefficient vector 76 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow76 : Fin 9 → ℚ := ![0, -1, 0, 1, -1, -1, 1, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 77). -/
noncomputable def coordinateRow77 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 117 1000), (mkRat 193 1000), (mkRat 231 1000), (mkRat 231 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 78). -/
noncomputable def coordinateRow78 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 13 175), (mkRat 159 1400), (mkRat 269 1400), (mkRat 81 350), (mkRat 81 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 79). -/
noncomputable def coordinateRow79 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 200), (mkRat 23 120), (mkRat 23 100), (mkRat 7 30)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 80). -/
noncomputable def coordinateRow80 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 41 1000), (mkRat 19 250), (mkRat 57 500), (mkRat 193 1000), (mkRat 231 1000), (mkRat 231 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 81). -/
noncomputable def coordinateRow81 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 79 1000), (mkRat 57 500), (mkRat 193 1000), (mkRat 231 1000), (mkRat 231 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 82). -/
noncomputable def coordinateRow82 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 97 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 297 2600), (mkRat 503 2600), (mkRat 3 13), (mkRat 3 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 83). -/
noncomputable def coordinateRow83 : Fin 9 → ℚ := ![(mkRat 5 136), (mkRat 131 3400), (mkRat 131 3400), (mkRat 131 3400), (mkRat 131 1700), (mkRat 393 3400), (mkRat 131 680), (mkRat 393 1700), (mkRat 393 1700)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 84). -/
noncomputable def coordinateRow84 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 23 200), (mkRat 77 400), (mkRat 37 160), (mkRat 37 160)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 85). -/
noncomputable def coordinateRow85 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 43 1100), (mkRat 43 1100), (mkRat 43 550), (mkRat 51 440), (mkRat 421 2200), (mkRat 507 2200), (mkRat 507 2200)]
/-- Rational coefficient vector 86 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow86 : Fin 9 → ℚ := ![(mkRat 655 3), -115, -115, -115, -115, (mkRat 655 3), (mkRat 655 3), -115, -115]
/-- Rational coefficient vector 87 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow87 : Fin 9 → ℚ := ![(mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2)]
/-- Rational coefficient vector 88 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow88 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, -300, 300]
/-- Rational coefficient vector 89 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow89 : Fin 9 → ℚ := ![0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 90 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow90 : Fin 9 → ℚ := ![(mkRat 655 3), (mkRat 655 3), -115, -115, (mkRat 655 3), -115, (mkRat 655 3), -115, -115]
/-- Rational coefficient vector 91 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow91 : Fin 9 → ℚ := ![0, 0, (mkRat 1300 3), 0, 0, 0, (mkRat 1300 3), (mkRat (-1300) 3), 0]
/-- Rational coefficient vector 92 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow92 : Fin 9 → ℚ := ![(mkRat (-1700) 3), (mkRat 1700 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 93 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow93 : Fin 9 → ℚ := ![-262, -1062, -262, -262, -262, -262, -662, 938, 138]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 94). -/
noncomputable def coordinateRow94 : Fin 9 → ℚ := ![(mkRat 59 1600), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 93 800), (mkRat 307 1600), (mkRat 369 1600), (mkRat 369 1600)]
/-- Rational coefficient vector 95 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow95 : Fin 9 → ℚ := ![(mkRat (-5627) 6), (mkRat (-5627) 6), (mkRat (-2227) 6), (mkRat (-2227) 6), (mkRat (-2227) 6), (mkRat (-2227) 6), (mkRat (-5627) 6), (mkRat 7973 6), (mkRat 391 2)]
/-- Rational coefficient vector 96 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow96 : Fin 9 → ℚ := ![(mkRat 1048 3), 1416, (mkRat 1048 3), (mkRat 1048 3), (mkRat 1048 3), (mkRat 1048 3), (mkRat 2648 3), (mkRat (-3752) 3), -184]
/-- Rational coefficient vector 97 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow97 : Fin 9 → ℚ := ![0, (mkRat (-2200) 3), 0, 0, 0, 0, (mkRat (-2200) 3), (mkRat 2200 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 98). -/
noncomputable def coordinateRow98 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 1 25), (mkRat 1 25), (mkRat 31 400), (mkRat 23 200), (mkRat 77 400), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 99 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow99 : Fin 9 → ℚ := ![(mkRat (-1600) 3), (mkRat 1600 3), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 100). -/
noncomputable def coordinateRow100 : Fin 9 → ℚ := ![(mkRat 37 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 39 500), (mkRat 23 200), (mkRat 193 1000), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 101 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow101 : Fin 9 → ℚ := ![(mkRat 655 3), -115, -115, -115, (mkRat 655 3), -115, -115, (mkRat 655 3), -115]
/-- Rational coefficient vector 102 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow102 : Fin 9 → ℚ := ![0, (mkRat (-1300) 3), (mkRat 1300 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 103 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow103 : Fin 9 → ℚ := ![0, 500, 0, 0, 0, 0, 500, -500, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 104). -/
noncomputable def coordinateRow104 : Fin 9 → ℚ := ![(mkRat 59 1600), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 183 1600), (mkRat 31 160), (mkRat 369 1600), (mkRat 369 1600)]
/-- Rational coefficient vector 105 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow105 : Fin 9 → ℚ := ![(mkRat 655 2), (mkRat 655 2), (mkRat 655 2), (mkRat 655 2), (mkRat 655 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2)]
/-- Rational coefficient vector 106 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow106 : Fin 9 → ℚ := ![(mkRat (-4303) 6), (mkRat (-1703) 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2)]
/-- Rational coefficient vector 107 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow107 : Fin 9 → ℚ := ![662, -138, 262, 262, 262, 262, -138, -138, -138]
/-- Rational coefficient vector 108 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow108 : Fin 9 → ℚ := ![(mkRat (-1600) 3), 0, 0, 0, 0, 0, (mkRat (-1600) 3), (mkRat 1600 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 109). -/
noncomputable def coordinateRow109 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 2 25), (mkRat 23 200), (mkRat 23 120), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 110 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow110 : Fin 9 → ℚ := ![(mkRat (-1000) 3), (mkRat (-1000) 3), 0, (mkRat (-1000) 3), 0, (mkRat (-1000) 3), 0, (mkRat 1000 3), 0]
/-- Rational coefficient vector 111 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow111 : Fin 9 → ℚ := ![0, 0, 400, 0, 0, 0, 400, -400, 0]
/-- Rational coefficient vector 112 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow112 : Fin 9 → ℚ := ![0, -400, 400, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 113). -/
noncomputable def coordinateRow113 : Fin 9 → ℚ := ![(mkRat 53 1400), (mkRat 53 1400), (mkRat 53 1400), (mkRat 11 280), (mkRat 27 350), (mkRat 23 200), (mkRat 269 1400), (mkRat 81 350), (mkRat 81 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 114). -/
noncomputable def coordinateRow114 : Fin 9 → ℚ := ![(mkRat 29 760), (mkRat 29 760), (mkRat 29 760), (mkRat 151 3800), (mkRat 37 475), (mkRat 441 3800), (mkRat 29 152), (mkRat 219 950), (mkRat 219 950)]
/-- Rational coefficient vector 115 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow115 : Fin 9 → ℚ := ![0, 0, 0, (mkRat 1000 3), 0, 0, (mkRat 1000 3), (mkRat (-1000) 3), 0]
/-- Rational coefficient vector 116 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow116 : Fin 9 → ℚ := ![0, -800, 800, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 117 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow117 : Fin 9 → ℚ := ![(mkRat 2489 12), (mkRat 2489 12), (mkRat 2489 12), (mkRat 2489 12), (mkRat 2489 12), (mkRat 2489 12), (mkRat (-437) 4), (mkRat (-437) 4), (mkRat (-437) 4)]
/-- Rational coefficient vector 118 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow118 : Fin 9 → ℚ := ![(mkRat 1441 6), (mkRat 1441 6), (mkRat 1947 2), (mkRat 1441 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat 3641 6), (mkRat (-5159) 6), (mkRat (-253) 2)]
/-- Rational coefficient vector 119 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow119 : Fin 9 → ℚ := ![0, 0, (mkRat (-1900) 3), 0, 0, 0, (mkRat (-1900) 3), (mkRat 1900 3), 0]
/-- Rational coefficient vector 120 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow120 : Fin 9 → ℚ := ![0, (mkRat (-2200) 3), (mkRat 2200 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 121 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow121 : Fin 9 → ℚ := ![(mkRat (-1000) 3), (mkRat (-1000) 3), (mkRat (-1000) 3), (mkRat (-1000) 3), 0, (mkRat (-1000) 3), (mkRat (-1000) 3), (mkRat 2000 3), 0]
/-- Rational coefficient vector 122 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow122 : Fin 9 → ℚ := ![(mkRat 993 2), (mkRat 993 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 993 2), (mkRat (-1407) 2), (mkRat (-207) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 123). -/
noncomputable def coordinateRow123 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 1 24), (mkRat 23 300), (mkRat 23 200), (mkRat 23 120), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 124 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow124 : Fin 9 → ℚ := ![(mkRat (-1000) 3), (mkRat (-1000) 3), (mkRat (-1000) 3), 0, 0, (mkRat (-1000) 3), 0, (mkRat 1000 3), 0]
/-- Rational coefficient vector 125 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow125 : Fin 9 → ℚ := ![300, 300, 0, 300, 0, 300, 0, -300, 0]
/-- Rational coefficient vector 126 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow126 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 127 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow127 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 128). -/
noncomputable def coordinateRow128 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 93 800), (mkRat 19 100), (mkRat 183 800), (mkRat 93 400)]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow129 : Fin 9 → ℚ := ![-300, -300, -300, 0, 0, -300, 0, 0, 300]
/-- Rational coefficient vector 130 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow130 : Fin 9 → ℚ := ![(mkRat 800 3), (mkRat 800 3), (mkRat 800 3), 0, 0, (mkRat 800 3), 0, (mkRat (-800) 3), 0]
/-- Rational coefficient vector 131 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow131 : Fin 9 → ℚ := ![0, 0, -300, 300, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 132 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow132 : Fin 9 → ℚ := ![0, 0, 0, 300, 0, 0, 300, -300, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 133). -/
noncomputable def coordinateRow133 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 200), (mkRat 23 120), (mkRat 139 600), (mkRat 139 600)]
/-- Rational coefficient vector 134 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow134 : Fin 9 → ℚ := ![(mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 135). -/
noncomputable def coordinateRow135 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 93 800), (mkRat 19 100), (mkRat 369 1600), (mkRat 369 1600)]
/-- Rational coefficient vector 136 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow136 : Fin 9 → ℚ := ![0, 0, (mkRat (-1900) 3), (mkRat 1900 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 137 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow137 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1600) 3), 0, 0, (mkRat (-1600) 3), (mkRat 1600 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 138). -/
noncomputable def coordinateRow138 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 1 25), (mkRat 1 25), (mkRat 3 40), (mkRat 23 200), (mkRat 19 100), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 139 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow139 : Fin 9 → ℚ := ![(mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-1883) 6), (mkRat (-161) 2), (mkRat 917 6), (mkRat 917 6)]
/-- Rational coefficient vector 140 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow140 : Fin 9 → ℚ := ![200, 200, 200, 0, 0, 200, 0, 0, -200]
/-- Rational coefficient vector 141 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow141 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 142). -/
noncomputable def coordinateRow142 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 200), (mkRat 39 200), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 143 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow143 : Fin 9 → ℚ := ![-115, -115, -115, -115, -115, (mkRat 655 3), -115, (mkRat 655 3), -115]
/-- Rational coefficient vector 144 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow144 : Fin 9 → ℚ := ![300, 0, 0, 0, 0, 0, 300, -300, 0]
/-- Rational coefficient vector 145 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow145 : Fin 9 → ℚ := ![-500, 500, 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 146). -/
noncomputable def coordinateRow146 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 93 800), (mkRat 31 160), (mkRat 183 800), (mkRat 183 800)]
/-- Rational coefficient vector 147 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow147 : Fin 9 → ℚ := ![(mkRat 800 3), 0, 0, 0, 0, 0, (mkRat 800 3), (mkRat (-800) 3), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 19 (vector 148). -/
noncomputable def coordinateRow148 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 71 600), (mkRat 23 120), (mkRat 23 100), (mkRat 23 100)]
/-- Rational coefficient vector 149 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow149 : Fin 9 → ℚ := ![(mkRat 310 3), -230, -230, -230, -230, -230, (mkRat 310 3), (mkRat 310 3), (mkRat 310 3)]
/-- Rational coefficient vector 150 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow150 : Fin 9 → ℚ := ![(mkRat 207 2), (mkRat 207 2), (mkRat 207 2), (mkRat 207 2), (mkRat 207 2), (mkRat 807 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2)]
/-- Rational coefficient vector 151 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow151 : Fin 9 → ℚ := ![131, 131, 131, -69, -69, -69, -69, 131, -69]
/-- Rational coefficient vector 152 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow152 : Fin 9 → ℚ := ![0, 1, 0, 0, 0, 0, 1, -1, 0]
/-- Rational coefficient vector 153 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow153 : Fin 9 → ℚ := ![331, 331, 131, 131, 131, 131, 331, -469, -69]
/-- Rational coefficient vector 154 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow154 : Fin 9 → ℚ := ![131, 531, 131, 131, 131, 131, 331, -469, -69]
/-- Rational coefficient vector 155 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow155 : Fin 9 → ℚ := ![1, 0, 0, 0, 0, 0, 1, -1, 0]
/-- Rational coefficient vector 156 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow156 : Fin 9 → ℚ := ![331, -69, 131, 131, 131, 131, -69, -69, -69]
/-- Rational coefficient vector 157 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow157 : Fin 9 → ℚ := ![331, 131, -69, 131, 131, 131, -69, -69, -69]
/-- Rational coefficient vector 158 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow158 : Fin 9 → ℚ := ![131, 131, -69, 131, 131, 131, -269, 131, -69]
/-- Rational coefficient vector 159 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow159 : Fin 9 → ℚ := ![1, 1, 1, 0, 0, 1, 0, 0, -1]
/-- Rational coefficient vector 160 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow160 : Fin 9 → ℚ := ![1, 1, 1, 0, 0, 1, 0, -1, 0]
/-- Rational coefficient vector 161 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow161 : Fin 9 → ℚ := ![69, 69, 69, 69, 69, 269, 69, -131, -131]
/-- Rational coefficient vector 162 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow162 : Fin 9 → ℚ := ![1, 1, 1, 1, 0, 1, 1, -2, 0]
/-- Rational coefficient vector 163 for linear forms on the atom exponents in the 9-atom cover, part 19. -/
noncomputable def coordinateRow163 : Fin 9 → ℚ := ![131, 131, 531, 131, 131, 131, 331, -469, -69]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex0 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, ![(mkRat (-1703) 30), (mkRat (-9503) 30), (mkRat 6097 30), (mkRat (-1703) 30), (mkRat (-1703) 30), (mkRat (-1703) 30), (mkRat 299 10), (mkRat 299 10), (mkRat 299 10)], ![(mkRat (-3013) 120), (mkRat (-3013) 120), (mkRat (-3013) 120), (mkRat (-3013) 120), (mkRat 10787 120), (mkRat 10787 120), (mkRat (-4071) 40), (mkRat 529 40), (mkRat 529 40)], coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex1 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow16, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, ![(mkRat (-1703) 20), (mkRat (-6903) 20), (mkRat 3497 20), (mkRat (-1703) 20), (mkRat 897 20), (mkRat 897 20), (mkRat (-1703) 20), (mkRat 897 20), (mkRat 897 20)], ![(mkRat 131 5), (mkRat 131 5), (mkRat 131 5), (mkRat 131 5), (mkRat (-469) 5), (mkRat (-469) 5), (mkRat 531 5), (mkRat (-69) 5), (mkRat (-69) 5)], coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex2 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow18, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow19, ![(mkRat 393 8), (mkRat 2193 8), (mkRat (-1407) 8), (mkRat 393 8), (mkRat 393 8), (mkRat 393 8), (mkRat (-207) 8), (mkRat (-207) 8), (mkRat (-207) 8)], coordinateRow20, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex3 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow18, coordinateRow21, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow19, ![(mkRat (-393) 8), (mkRat (-993) 8), (mkRat 207 8), (mkRat (-393) 8), (mkRat 807 8), (mkRat 807 8), (mkRat (-993) 8), (mkRat 207 8), (mkRat 207 8)], coordinateRow22, coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex4 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow24, coordinateRow16, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow25, ![(mkRat 524 5), (mkRat 2124 5), (mkRat (-1076) 5), (mkRat 524 5), (mkRat (-276) 5), (mkRat (-276) 5), (mkRat 524 5), (mkRat (-276) 5), (mkRat (-276) 5)], coordinateRow26, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex5 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow24, coordinateRow21, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow25, ![(mkRat 262 5), (mkRat 662 5), (mkRat (-138) 5), (mkRat 262 5), (mkRat (-538) 5), (mkRat (-538) 5), (mkRat 662 5), (mkRat (-138) 5), (mkRat (-138) 5)], coordinateRow27, coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex6 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow28, coordinateRow18, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow29, coordinateRow30, coordinateRow31, coordinateRow20, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex7 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow28, coordinateRow18, coordinateRow21, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow29, coordinateRow30, coordinateRow32, coordinateRow22, coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex8 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow28, coordinateRow33, coordinateRow21, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow29, ![0, 120, 0, -120, 120, 120, -120, 0, 0], coordinateRow34, coordinateRow35, coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex9 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow36, coordinateRow24, coordinateRow16, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow37, coordinateRow38, coordinateRow39, coordinateRow26, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex10 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow36, coordinateRow24, coordinateRow21, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow37, coordinateRow38, coordinateRow40, coordinateRow27, coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex11 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow36, coordinateRow33, coordinateRow21, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow37, ![0, -120, 0, 120, -120, -120, 120, 0, 0], coordinateRow41, coordinateRow35, coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex12 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow42, coordinateRow28, coordinateRow18, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow43, coordinateRow44, coordinateRow45, coordinateRow31, coordinateRow20, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex13 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow42, coordinateRow28, coordinateRow18, coordinateRow21, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow43, coordinateRow44, coordinateRow45, coordinateRow32, coordinateRow22, coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex14 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow42, coordinateRow28, coordinateRow33, coordinateRow21, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow43, coordinateRow44, coordinateRow46, coordinateRow34, coordinateRow35, coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex15 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow36, coordinateRow24, coordinateRow16, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow48, coordinateRow12, coordinateRow49, coordinateRow45, coordinateRow39, coordinateRow26, coordinateRow17], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex16 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow36, coordinateRow24, coordinateRow21, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow48, coordinateRow12, coordinateRow49, coordinateRow45, coordinateRow40, coordinateRow27, coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex17 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow36, coordinateRow33, coordinateRow21, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow48, coordinateRow12, coordinateRow49, ![(mkRat (-993) 5), (mkRat (-1593) 5), (mkRat 207 5), (mkRat 807 5), (mkRat (-393) 5), (mkRat (-393) 5), (mkRat 207 5), (mkRat 207 5), (mkRat 207 5)], coordinateRow41, coordinateRow35, coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex18 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow47, coordinateRow50, coordinateRow33, coordinateRow21, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow48, coordinateRow12, ![0, -70, 0, 70, -70, -70, 70, 0, 0], coordinateRow44, coordinateRow51, coordinateRow35, coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex19 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow42, coordinateRow50, coordinateRow33, coordinateRow21, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow48, ![0, -70, 0, 70, -70, -70, 70, -70, 70], ![0, 60, 0, -60, 60, 60, -60, 0, 0], coordinateRow52, coordinateRow51, coordinateRow35, coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex20 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow53, coordinateRow42, coordinateRow28, coordinateRow18, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow45, coordinateRow31, coordinateRow20, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex21 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow53, coordinateRow42, coordinateRow28, coordinateRow18, coordinateRow21, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow45, coordinateRow32, coordinateRow22, coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex22 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow53, coordinateRow42, coordinateRow28, coordinateRow33, coordinateRow21, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow46, coordinateRow34, coordinateRow35, coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex23 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow53, coordinateRow42, coordinateRow50, coordinateRow33, coordinateRow21, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow54, ![0, 70, 0, -70, 70, 70, -70, 70, -70], coordinateRow56, coordinateRow52, coordinateRow51, coordinateRow35, coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex24 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow57, coordinateRow53, coordinateRow42, coordinateRow28, coordinateRow18, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow56, coordinateRow45, coordinateRow31, coordinateRow20, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex25 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow57, coordinateRow53, coordinateRow42, coordinateRow28, coordinateRow18, coordinateRow21, coordinateRow8],
       ![coordinateRow9, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow56, coordinateRow45, coordinateRow32, coordinateRow22, coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex26 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow57, coordinateRow53, coordinateRow42, coordinateRow28, coordinateRow33, coordinateRow21, coordinateRow8],
       ![coordinateRow9, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow56, coordinateRow46, coordinateRow34, coordinateRow35, coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex27 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow57, coordinateRow53, coordinateRow42, coordinateRow50, coordinateRow33, coordinateRow21, coordinateRow8],
       ![coordinateRow9, coordinateRow58, coordinateRow59, coordinateRow61, coordinateRow56, coordinateRow52, coordinateRow51, coordinateRow35, coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex28 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow47, coordinateRow36, coordinateRow24, coordinateRow16, coordinateRow8, coordinateRow62],
       ![coordinateRow63, coordinateRow10, coordinateRow12, coordinateRow60, coordinateRow45, coordinateRow39, ![(mkRat 538 5), (mkRat (-662) 5), (mkRat 938 5), (mkRat (-262) 5), (mkRat (-262) 5), (mkRat (-1062) 5), (mkRat 138 5), (mkRat 138 5), (mkRat 138 5)], ![(mkRat (-1883) 20), (mkRat (-1883) 20), (mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat 3717 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20)], coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex29 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow47, coordinateRow36, coordinateRow24, coordinateRow16, ![(mkRat 131 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 131 2600), (mkRat 121 1300), (mkRat 393 2600), (mkRat 131 520), (mkRat 131 520)], coordinateRow62],
       ![coordinateRow63, coordinateRow10, coordinateRow12, coordinateRow60, coordinateRow45, coordinateRow39, ![0, -240, 240, 0, 0, 0, 0, 0, 0], ![(mkRat 3497 40), (mkRat 3497 40), (mkRat (-1703) 40), (mkRat (-1703) 40), (mkRat (-1703) 40), (mkRat (-6903) 40), (mkRat 897 40), (mkRat 897 40), (mkRat 897 40)], ![(mkRat 1441 40), (mkRat 1441 40), (mkRat 1441 40), (mkRat 1441 40), (mkRat 1441 40), (mkRat 1441 40), (mkRat (-759) 40), (mkRat (-759) 40), (mkRat (-759) 40)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex30 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow47, coordinateRow36, coordinateRow24, coordinateRow21, coordinateRow8, coordinateRow62],
       ![coordinateRow63, coordinateRow10, coordinateRow12, coordinateRow60, coordinateRow45, ![(mkRat 538 5), (mkRat (-662) 5), (mkRat 138 5), (mkRat 538 5), (mkRat (-262) 5), (mkRat (-1062) 5), (mkRat 138 5), (mkRat 138 5), (mkRat 138 5)], ![(mkRat (-1883) 20), (mkRat 2317 20), (mkRat (-3283) 20), (mkRat 917 20), (mkRat 917 20), (mkRat 3717 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20)], coordinateRow23, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex31 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow47, coordinateRow36, coordinateRow33, coordinateRow21, coordinateRow8, coordinateRow62],
       ![coordinateRow63, coordinateRow10, coordinateRow12, coordinateRow60, ![(mkRat 207 5), (mkRat (-393) 5), (mkRat 207 5), (mkRat 807 5), (mkRat (-393) 5), (mkRat (-1593) 5), (mkRat 207 5), (mkRat 207 5), (mkRat 207 5)], ![(mkRat (-2959) 20), (mkRat 3641 20), (mkRat (-759) 20), (mkRat (-2959) 20), (mkRat 1441 20), (mkRat 5841 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20)], coordinateRow35, coordinateRow23, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex32 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow47, coordinateRow50, coordinateRow33, coordinateRow21, coordinateRow8, coordinateRow62],
       ![coordinateRow63, coordinateRow10, coordinateRow12, ![70, 0, 0, 70, -70, -140, 70, 0, 0], ![(mkRat (-207) 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-807) 10), (mkRat 393 10), (mkRat 1593 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10)], coordinateRow51, coordinateRow35, coordinateRow23, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex33 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow3, coordinateRow42, coordinateRow50, coordinateRow33, coordinateRow21, coordinateRow8, coordinateRow62],
       ![coordinateRow63, coordinateRow10, ![70, 0, 0, 70, -70, -140, 70, -70, 70], ![-60, 0, 0, -60, 60, 120, -60, 0, 0], coordinateRow65, coordinateRow51, coordinateRow35, coordinateRow23, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex34 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow57, coordinateRow42, coordinateRow50, coordinateRow33, coordinateRow21, coordinateRow8, coordinateRow62],
       ![coordinateRow63, ![80, 0, 0, 0, 0, -160, 80, -80, 80], ![-70, 0, 0, -70, 70, 140, -70, 70, -70], coordinateRow56, coordinateRow65, coordinateRow51, coordinateRow35, coordinateRow23, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex35 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow57, coordinateRow53, coordinateRow42, coordinateRow28, coordinateRow18, coordinateRow7, coordinateRow8],
       ![coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow60, coordinateRow56, coordinateRow45, coordinateRow31, coordinateRow20, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex36 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow57, coordinateRow53, coordinateRow42, coordinateRow28, coordinateRow18, coordinateRow21, coordinateRow8],
       ![coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow60, coordinateRow56, coordinateRow45, coordinateRow32, coordinateRow22, coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex37 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow57, coordinateRow53, coordinateRow42, coordinateRow28, coordinateRow33, coordinateRow21, coordinateRow8],
       ![coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow60, coordinateRow56, coordinateRow46, coordinateRow34, coordinateRow35, coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex38 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow57, coordinateRow53, coordinateRow42, coordinateRow50, coordinateRow33, coordinateRow21, coordinateRow8],
       ![coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow61, coordinateRow56, coordinateRow52, coordinateRow51, coordinateRow35, coordinateRow23], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex39 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow57, coordinateRow42, coordinateRow50, coordinateRow33, coordinateRow21, coordinateRow8, coordinateRow62],
       ![coordinateRow67, ![-60, 0, 0, 0, 0, 120, -60, 60, -60], coordinateRow69, coordinateRow56, coordinateRow65, coordinateRow51, coordinateRow35, coordinateRow23, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex40 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow83, coordinateRow84, coordinateRow85],
       ![coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow92, coordinateRow93, ![(mkRat 1441 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex41 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow83, coordinateRow94, coordinateRow85],
       ![coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow95, coordinateRow96, coordinateRow97], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex42 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow98, coordinateRow94, coordinateRow85],
       ![coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow90, ![(mkRat (-4303) 6), (mkRat (-4303) 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 3497 6), (mkRat 299 2)], ![662, 662, 262, 262, 262, 262, 662, -938, -138], coordinateRow99, coordinateRow97], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex43 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow83, coordinateRow94, coordinateRow100],
       ![coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow101, coordinateRow102, ![(mkRat (-5627) 6), (mkRat 391 2), (mkRat (-2227) 6), (mkRat (-2227) 6), (mkRat (-2227) 6), (mkRat (-2227) 6), (mkRat 391 2), (mkRat 391 2), (mkRat 391 2)], ![(mkRat 1048 3), -184, (mkRat 1048 3), (mkRat 1048 3), (mkRat 1048 3), (mkRat 1048 3), (mkRat (-2152) 3), (mkRat 1048 3), -184], coordinateRow103], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex44 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow83, coordinateRow104, coordinateRow100],
       ![coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow101, coordinateRow102, ![(mkRat (-1700) 3), 0, 0, 0, 0, 0, (mkRat (-1700) 3), (mkRat 1700 3), 0], ![(mkRat (-1048) 3), 184, (mkRat (-1048) 3), (mkRat (-1048) 3), (mkRat (-1048) 3), (mkRat (-1048) 3), (mkRat 2152 3), (mkRat (-1048) 3), 184], coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex45 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow98, coordinateRow94, coordinateRow100],
       ![coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow101, coordinateRow106, coordinateRow107, coordinateRow108, coordinateRow103], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex46 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow80, coordinateRow81, coordinateRow109, coordinateRow98, coordinateRow94, coordinateRow85],
       ![coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow110, ![(mkRat 993 2), (mkRat 993 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2)], coordinateRow111, coordinateRow99, coordinateRow97], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex47 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow80, coordinateRow81, coordinateRow109, coordinateRow98, coordinateRow94, coordinateRow100],
       ![coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow110, ![(mkRat 993 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)], coordinateRow112, coordinateRow108, coordinateRow103], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex48 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow80, coordinateRow81, coordinateRow83, coordinateRow84, coordinateRow113, coordinateRow114],
       ![coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow115, coordinateRow90, coordinateRow92, coordinateRow116, ![(mkRat (-917) 4), (mkRat (-917) 4), (mkRat (-3717) 4), (mkRat (-917) 4), (mkRat (-917) 4), (mkRat (-917) 4), (mkRat (-2317) 4), (mkRat 3283 4), (mkRat 483 4)], coordinateRow117], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex49 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow80, coordinateRow81, coordinateRow83, coordinateRow84, coordinateRow85, coordinateRow114],
       ![coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow115, coordinateRow90, coordinateRow92, coordinateRow93, coordinateRow118, coordinateRow119], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex50 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow80, coordinateRow81, coordinateRow83, coordinateRow94, coordinateRow85, coordinateRow114],
       ![coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow115, coordinateRow90, coordinateRow95, coordinateRow96, coordinateRow120, coordinateRow119], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex51 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow80, coordinateRow81, coordinateRow109, coordinateRow94, coordinateRow85, coordinateRow114],
       ![coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow115, coordinateRow121, coordinateRow122, coordinateRow99, coordinateRow120, coordinateRow119], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex52 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow80, coordinateRow123, coordinateRow109, coordinateRow98, coordinateRow94, coordinateRow85],
       ![coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow124, coordinateRow125, coordinateRow126, coordinateRow111, coordinateRow99, coordinateRow97], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex53 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow80, coordinateRow123, coordinateRow109, coordinateRow98, coordinateRow94, coordinateRow100],
       ![coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow124, coordinateRow125, coordinateRow127, coordinateRow112, coordinateRow108, coordinateRow103], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex54 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow80, coordinateRow123, coordinateRow109, coordinateRow94, coordinateRow85, coordinateRow114],
       ![coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow124, ![300, 300, 300, 300, 0, 300, 300, -600, 0], coordinateRow126, coordinateRow99, coordinateRow120, coordinateRow119], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex55 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow128, coordinateRow123, coordinateRow109, coordinateRow98, coordinateRow94, coordinateRow85],
       ![coordinateRow86, coordinateRow87, coordinateRow129, coordinateRow130, coordinateRow131, coordinateRow126, coordinateRow111, coordinateRow99, coordinateRow97], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex56 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow128, coordinateRow123, coordinateRow109, coordinateRow98, coordinateRow94, coordinateRow100],
       ![coordinateRow86, coordinateRow87, coordinateRow129, coordinateRow130, coordinateRow131, coordinateRow127, coordinateRow112, coordinateRow108, coordinateRow103], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex57 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow128, coordinateRow123, coordinateRow109, coordinateRow94, coordinateRow85, coordinateRow114],
       ![coordinateRow86, coordinateRow87, coordinateRow129, coordinateRow130, coordinateRow132, coordinateRow126, coordinateRow99, coordinateRow120, coordinateRow119], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex58 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow81, coordinateRow83, coordinateRow84, coordinateRow133, coordinateRow113, coordinateRow114],
       ![coordinateRow86, coordinateRow134, coordinateRow88, coordinateRow90, coordinateRow92, coordinateRow116, ![0, 0, 0, -600, 0, 0, -600, 600, 0], ![(mkRat (-917) 4), (mkRat (-917) 4), (mkRat (-3717) 4), (mkRat 1883 4), (mkRat (-917) 4), (mkRat (-917) 4), (mkRat 483 4), (mkRat 483 4), (mkRat 483 4)], coordinateRow117], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex59 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow81, coordinateRow83, coordinateRow84, coordinateRow133, coordinateRow135, coordinateRow114],
       ![coordinateRow86, coordinateRow134, coordinateRow88, coordinateRow90, coordinateRow92, coordinateRow116, ![(mkRat (-393) 2), (mkRat (-393) 2), (mkRat (-1593) 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat (-993) 2), (mkRat 1407 2), (mkRat 207 2)], ![(mkRat 524 3), (mkRat 524 3), 708, (mkRat (-1076) 3), (mkRat 524 3), (mkRat 524 3), -92, -92, -92], coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex60 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow81, coordinateRow83, coordinateRow84, coordinateRow85, coordinateRow135, coordinateRow114],
       ![coordinateRow86, coordinateRow134, coordinateRow88, coordinateRow90, coordinateRow92, coordinateRow93, coordinateRow118, coordinateRow137, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex61 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow81, coordinateRow83, coordinateRow94, coordinateRow85, coordinateRow135, coordinateRow114],
       ![coordinateRow86, coordinateRow134, coordinateRow88, coordinateRow90, coordinateRow95, coordinateRow96, coordinateRow120, coordinateRow137, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex62 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow81, coordinateRow109, coordinateRow94, coordinateRow85, coordinateRow135, coordinateRow114],
       ![coordinateRow86, coordinateRow134, coordinateRow88, coordinateRow121, coordinateRow122, coordinateRow99, coordinateRow120, coordinateRow137, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex63 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow128, coordinateRow109, coordinateRow94, coordinateRow85, coordinateRow135, coordinateRow114],
       ![coordinateRow86, coordinateRow134, ![-300, -300, -300, -300, 0, -300, -300, 300, 300], ![(mkRat 800 3), (mkRat 800 3), (mkRat 800 3), (mkRat 800 3), 0, (mkRat 800 3), (mkRat 800 3), (mkRat (-1600) 3), 0], coordinateRow126, coordinateRow99, coordinateRow120, coordinateRow137, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex64 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow138, coordinateRow128, coordinateRow123, coordinateRow109, coordinateRow98, coordinateRow94, coordinateRow85],
       ![coordinateRow86, coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow131, coordinateRow126, coordinateRow111, coordinateRow99, coordinateRow97], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex65 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow138, coordinateRow128, coordinateRow123, coordinateRow109, coordinateRow98, coordinateRow94, coordinateRow100],
       ![coordinateRow86, coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow131, coordinateRow127, coordinateRow112, coordinateRow108, coordinateRow103], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex66 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow138, coordinateRow128, coordinateRow123, coordinateRow109, coordinateRow94, coordinateRow85, coordinateRow114],
       ![coordinateRow86, coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow132, coordinateRow126, coordinateRow99, coordinateRow120, coordinateRow119], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex67 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow138, coordinateRow128, coordinateRow109, coordinateRow94, coordinateRow85, coordinateRow135, coordinateRow114],
       ![coordinateRow86, coordinateRow139, ![200, 200, 200, 200, 0, 200, 200, -200, -200], coordinateRow141, coordinateRow126, coordinateRow99, coordinateRow120, coordinateRow137, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow80, coordinateRow81, coordinateRow142, coordinateRow82, coordinateRow98, coordinateRow100],
       ![coordinateRow143, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow101, coordinateRow144, coordinateRow106, coordinateRow107, coordinateRow145], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow80, coordinateRow81, coordinateRow142, coordinateRow82, coordinateRow104, coordinateRow100],
       ![coordinateRow143, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow101, coordinateRow144, coordinateRow102, ![(mkRat (-2648) 3), 184, (mkRat (-1048) 3), (mkRat (-1048) 3), (mkRat (-1048) 3), (mkRat (-1048) 3), 184, 184, 184], coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow80, coordinateRow81, coordinateRow142, coordinateRow146, coordinateRow98, coordinateRow100],
       ![coordinateRow143, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow101, ![(mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat (-393) 2), (mkRat 207 2)], ![(mkRat 1324 3), (mkRat 524 3), -92, (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, -92], coordinateRow112, coordinateRow145], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow80, coordinateRow81, coordinateRow109, coordinateRow146, coordinateRow98, coordinateRow100],
       ![coordinateRow143, coordinateRow87, coordinateRow88, coordinateRow89, ![0, (mkRat (-1000) 3), 0, (mkRat (-1000) 3), 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0], ![(mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat (-207) 2)], coordinateRow147, coordinateRow112, coordinateRow145], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow80, coordinateRow123, coordinateRow109, coordinateRow146, coordinateRow98, coordinateRow100],
       ![coordinateRow143, coordinateRow87, coordinateRow88, ![0, (mkRat (-1000) 3), (mkRat (-1000) 3), 0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0], ![0, 300, 0, 300, 0, 300, -300, 0, 0], coordinateRow127, coordinateRow147, coordinateRow112, coordinateRow145], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex73 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow79, coordinateRow128, coordinateRow123, coordinateRow109, coordinateRow146, coordinateRow98, coordinateRow100],
       ![coordinateRow143, coordinateRow87, ![0, -300, -300, 0, 0, -300, 300, -300, 300], ![0, (mkRat 800 3), (mkRat 800 3), 0, 0, (mkRat 800 3), (mkRat (-800) 3), 0, 0], coordinateRow131, coordinateRow127, coordinateRow147, coordinateRow112, coordinateRow145], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow78, coordinateRow138, coordinateRow128, coordinateRow123, coordinateRow109, coordinateRow146, coordinateRow98, coordinateRow100],
       ![coordinateRow143, ![(mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-1883) 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat 917 6)], ![0, 200, 200, 0, 0, 200, -200, 200, -200], coordinateRow141, coordinateRow131, coordinateRow127, coordinateRow147, coordinateRow112, coordinateRow145], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow148, coordinateRow138, coordinateRow128, coordinateRow123, coordinateRow109, coordinateRow98, coordinateRow94, coordinateRow85],
       ![coordinateRow149, coordinateRow150, coordinateRow151, coordinateRow141, coordinateRow131, coordinateRow126, coordinateRow111, coordinateRow99, coordinateRow97], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow148, coordinateRow138, coordinateRow128, coordinateRow123, coordinateRow109, coordinateRow98, coordinateRow94, coordinateRow100],
       ![coordinateRow149, coordinateRow150, coordinateRow151, coordinateRow141, coordinateRow131, coordinateRow127, coordinateRow112, coordinateRow108, coordinateRow103], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex77 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow148, coordinateRow138, coordinateRow128, coordinateRow123, coordinateRow109, coordinateRow94, coordinateRow85, coordinateRow114],
       ![coordinateRow149, coordinateRow150, coordinateRow151, coordinateRow141, coordinateRow132, coordinateRow126, coordinateRow99, coordinateRow120, coordinateRow119], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex78 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow148, coordinateRow138, coordinateRow128, coordinateRow109, coordinateRow94, coordinateRow85, coordinateRow135, coordinateRow114],
       ![coordinateRow149, coordinateRow150, ![131, 131, 131, 131, -69, -69, 131, -69, -69], coordinateRow141, coordinateRow126, coordinateRow99, coordinateRow120, coordinateRow137, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 9-atom cover, part 19. -/
noncomputable def quadratureSimplex79 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow77, coordinateRow148, coordinateRow138, coordinateRow128, coordinateRow123, coordinateRow109, coordinateRow146, coordinateRow98, coordinateRow100],
       ![coordinateRow149, ![(mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2), (mkRat 207 2), (mkRat 207 2), (mkRat 807 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat (-393) 2)], coordinateRow151, coordinateRow141, coordinateRow131, coordinateRow127, coordinateRow147, coordinateRow112, coordinateRow145], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 19, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(1, 140)], [(10, 80)], [(7, 80)], [(9, 70)], [(6, 130)], [(5, 170)], [(14, (mkRat 13 30))], [(15, (mkRat 23 120))], [(0, 105)]]
/-- At leaf 1 of the 9-atom cover, part 19, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(1, 140)], [(10, 80)], [(7, 80)], [(9, 70)], [(6, 130)], [(5, 170)], [(12, (mkRat 13 20))], [(15, (mkRat 1 5))], [(2, 70)]]
/-- At leaf 2 of the 9-atom cover, part 19, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(1, 140)], [(10, 80)], [(7, 80)], [(9, 70)], [(6, 130)], [(15, (mkRat 17 40))], [(14, (mkRat 3 8))], [(12, (mkRat 23 40))], [(0, 105)]]
/-- At leaf 3 of the 9-atom cover, part 19, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(1, 140)], [(10, 80)], [(7, 80)], [(9, 70)], [(13, (mkRat 13 20))], [(15, (mkRat 3 5))], [(5, 150)], [(12, (mkRat 23 40))], [(0, 105)]]
/-- At leaf 4 of the 9-atom cover, part 19, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(1, 140)], [(10, 80)], [(7, 80)], [(15, (mkRat 7 20))], [(13, (mkRat 3 10))], [(6, 120)], [(5, 150)], [(12, (mkRat 23 40))], [(0, 105)]]
/-- At leaf 5 of the 9-atom cover, part 19, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(1, 140)], [(10, 80)], [(14, 80)], [(15, (mkRat 7 20))], [(9, 60)], [(6, 120)], [(5, 150)], [(12, (mkRat 23 40))], [(0, 105)]]
/-- At leaf 6 of the 9-atom cover, part 19, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(1, 140)], [(15, 80)], [(14, 70)], [(7, 70)], [(9, 60)], [(6, 120)], [(5, 150)], [(12, (mkRat 23 40))], [(0, 105)]]
/-- At leaf 7 of the 9-atom cover, part 19, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(3, 70)], [(15, 60)], [(10, 70)], [(7, 70)], [(9, 60)], [(6, 120)], [(5, 150)], [(12, (mkRat 23 40))], [(0, 105)]]
/-- At leaf 8 of the 9-atom cover, part 19, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(1, 140)], [(10, 80)], [(7, 80)], [(9, 70)], [(6, 130)], [(15, (mkRat 17 40))], [(14, (mkRat 3 8))], [(12, (mkRat 7 10))], [(4, 210)]]
/-- At leaf 9 of the 9-atom cover, part 19, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(1, 140)], [(10, 80)], [(7, 80)], [(9, 70)], [(13, (mkRat 13 20))], [(15, (mkRat 3 5))], [(11, (mkRat 3 4))], [(12, (mkRat 7 10))], [(4, 210)]]
/-- At leaf 10 of the 9-atom cover, part 19, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(1, 140)], [(10, 80)], [(7, 80)], [(9, 70)], [(6, 130)], [(11, (mkRat 17 20))], [(12, (mkRat 4 5))], [(15, (mkRat 2 5))], [(2, 70)]]
/-- At leaf 11 of the 9-atom cover, part 19, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(1, 140)], [(10, 80)], [(7, 80)], [(9, 70)], [(6, 130)], [(11, (mkRat 17 20))], [(14, (mkRat 2 5))], [(15, (mkRat 7 20))], [(4, 210)]]
/-- At leaf 12 of the 9-atom cover, part 19, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(1, 140)], [(10, 80)], [(7, 80)], [(15, (mkRat 7 20))], [(13, (mkRat 3 10))], [(6, 120)], [(11, (mkRat 3 4))], [(12, (mkRat 7 10))], [(4, 210)]]
/-- At leaf 13 of the 9-atom cover, part 19, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(1, 140)], [(10, 80)], [(14, 80)], [(15, (mkRat 7 20))], [(9, 60)], [(6, 120)], [(11, (mkRat 3 4))], [(12, (mkRat 7 10))], [(4, 210)]]
/-- At leaf 14 of the 9-atom cover, part 19, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(1, 140)], [(15, 80)], [(14, 70)], [(7, 70)], [(9, 60)], [(6, 120)], [(11, (mkRat 3 4))], [(12, (mkRat 7 10))], [(4, 210)]]
/-- At leaf 15 of the 9-atom cover, part 19, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(3, 70)], [(15, 60)], [(10, 70)], [(7, 70)], [(9, 60)], [(6, 120)], [(11, (mkRat 3 4))], [(12, (mkRat 7 10))], [(4, 210)]]
/-- At leaf 16 of the 9-atom cover, part 19, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(1, 140)], [(10, 80)], [(7, 80)], [(9, 70)], [(12, (mkRat 13 20))], [(11, (mkRat 3 5))], [(5, 160)], [(15, (mkRat 2 5))], [(2, 70)]]
/-- At leaf 17 of the 9-atom cover, part 19, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(1, 140)], [(10, 80)], [(7, 80)], [(9, 70)], [(12, (mkRat 13 20))], [(11, (mkRat 3 5))], [(14, (mkRat 2 5))], [(15, (mkRat 7 20))], [(4, 210)]]
/-- At leaf 18 of the 9-atom cover, part 19, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(1, 140)], [(10, 80)], [(7, 80)], [(9, 70)], [(13, (mkRat 13 20))], [(15, 120)], [(11, (mkRat 11 20))], [(5, 140)], [(4, 210)]]

end LeanGoldbach.CubeRootNinePolytopePart19
