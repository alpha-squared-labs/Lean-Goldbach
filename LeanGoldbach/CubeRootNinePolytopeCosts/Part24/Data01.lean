/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootNinePolytopePart24

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 0). -/
noncomputable def coordinateRow0 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 31 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 1). -/
noncomputable def coordinateRow1 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 140), (mkRat 11 140), (mkRat 159 1400), (mkRat 107 700), (mkRat 107 700), (mkRat 107 350)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 2). -/
noncomputable def coordinateRow2 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 121 800), (mkRat 31 200), (mkRat 49 160)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 3). -/
noncomputable def coordinateRow3 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 2 25), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 23 75)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 4). -/
noncomputable def coordinateRow4 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 89 2200), (mkRat 83 1100), (mkRat 43 550), (mkRat 51 440), (mkRat 169 1100), (mkRat 169 1100), (mkRat 169 550)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 5). -/
noncomputable def coordinateRow5 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 59 800), (mkRat 31 400), (mkRat 93 800), (mkRat 31 200), (mkRat 31 200), (mkRat 49 160)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 6). -/
noncomputable def coordinateRow6 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 79 1000), (mkRat 57 500), (mkRat 31 200), (mkRat 31 200), (mkRat 307 1000)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 7). -/
noncomputable def coordinateRow7 : Fin 9 → ℚ := ![(mkRat 3 80), (mkRat 3 80), (mkRat 3 80), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 31 200), (mkRat 31 200), (mkRat 123 400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 8). -/
noncomputable def coordinateRow8 : Fin 9 → ℚ := ![(mkRat 5 136), (mkRat 131 3400), (mkRat 131 3400), (mkRat 131 1700), (mkRat 131 1700), (mkRat 393 3400), (mkRat 131 850), (mkRat 131 850), (mkRat 131 425)]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow9 : Fin 9 → ℚ := ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow10 : Fin 9 → ℚ := ![(mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2)]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow11 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3), 0]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow12 : Fin 9 → ℚ := ![0, 0, -300, 0, 300, 300, 0, -300, 0]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow13 : Fin 9 → ℚ := ![0, (mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 14 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow14 : Fin 9 → ℚ := ![(mkRat 524 3), (mkRat 524 3), -92, -92, -92, (mkRat 524 3), (mkRat 524 3), -92, -92]
/-- Rational coefficient vector 15 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow15 : Fin 9 → ℚ := ![262, -538, -138, 262, -138, 262, 262, -138, -138]
/-- Rational coefficient vector 16 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow16 : Fin 9 → ℚ := ![(mkRat (-1700) 3), (mkRat 1700 3), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 17). -/
noncomputable def coordinateRow17 : Fin 9 → ℚ := ![(mkRat 37 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 19 250), (mkRat 39 500), (mkRat 23 200), (mkRat 77 500), (mkRat 77 500), (mkRat 77 250)]
/-- Rational coefficient vector 18 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow18 : Fin 9 → ℚ := ![(mkRat (-655) 2), (mkRat 1345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat 345 2)]
/-- Rational coefficient vector 19 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow19 : Fin 9 → ℚ := ![(mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6), (mkRat (-391) 2), (mkRat 2227 6), (mkRat 2227 6), (mkRat (-391) 2), (mkRat (-391) 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 20). -/
noncomputable def coordinateRow20 : Fin 9 → ℚ := ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 19 250), (mkRat 117 1000), (mkRat 31 200), (mkRat 31 200), (mkRat 307 1000)]
/-- Rational coefficient vector 21 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow21 : Fin 9 → ℚ := ![0, -400, 0, 0, 0, -400, 0, 400, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 22). -/
noncomputable def coordinateRow22 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 97 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 303 2600), (mkRat 2 13), (mkRat 2 13), (mkRat 4 13)]
/-- Rational coefficient vector 23 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow23 : Fin 9 → ℚ := ![(mkRat 655 3), (mkRat 655 3), -115, -115, -115, (mkRat 655 3), (mkRat 655 3), -115, -115]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 24). -/
noncomputable def coordinateRow24 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 71 600), (mkRat 23 150), (mkRat 23 150), (mkRat 23 75)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 25). -/
noncomputable def coordinateRow25 : Fin 9 → ℚ := ![(mkRat 83 2200), (mkRat 43 1100), (mkRat 43 1100), (mkRat 83 1100), (mkRat 43 550), (mkRat 51 440), (mkRat 169 1100), (mkRat 169 1100), (mkRat 169 550)]
/-- Rational coefficient vector 26 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow26 : Fin 9 → ℚ := ![0, -300, -300, 0, 300, 0, 0, 0, 0]
/-- Rational coefficient vector 27 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow27 : Fin 9 → ℚ := ![(mkRat 524 3), -92, -92, -92, -92, -92, (mkRat 524 3), (mkRat 524 3), -92]
/-- Rational coefficient vector 28 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow28 : Fin 9 → ℚ := ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)]
/-- Rational coefficient vector 29 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow29 : Fin 9 → ℚ := ![(mkRat (-1345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat 655 2), (mkRat (-345) 2)]
/-- Rational coefficient vector 30 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow30 : Fin 9 → ℚ := ![253, (mkRat 2959 3), 253, (mkRat (-1441) 3), 253, 253, (mkRat (-1441) 3), (mkRat (-1441) 3), 253]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow31 : Fin 9 → ℚ := ![0, 300, 0, 0, 0, 300, 0, -300, 0]
/-- Rational coefficient vector 32 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow32 : Fin 9 → ℚ := ![(mkRat (-655) 2), (mkRat 2345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-655) 2), (mkRat 345 2)]
/-- Rational coefficient vector 33 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow33 : Fin 9 → ℚ := ![(mkRat (-391) 2), (mkRat (-4573) 6), (mkRat (-391) 2), (mkRat 2227 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6), (mkRat 2227 6), (mkRat (-391) 2)]
/-- Rational coefficient vector 34 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow34 : Fin 9 → ℚ := ![0, (mkRat 1600 3), 0, (mkRat (-800) 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 35 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow35 : Fin 9 → ℚ := ![(mkRat 655 3), (mkRat (-2345) 3), -115, (mkRat 655 3), -115, -115, (mkRat 655 3), (mkRat 655 3), -115]
/-- Rational coefficient vector 36 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow36 : Fin 9 → ℚ := ![0, (mkRat (-2600) 3), 0, (mkRat 1300 3), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 37 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow37 : Fin 9 → ℚ := ![(mkRat 655 3), -115, -115, -115, -115, -115, (mkRat 655 3), (mkRat 655 3), -115]
/-- Rational coefficient vector 38 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow38 : Fin 9 → ℚ := ![0, 0, 0, -300, 300, 0, 0, 0, 0]
/-- Rational coefficient vector 39 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow39 : Fin 9 → ℚ := ![0, (mkRat (-1300) 3), (mkRat 1300 3), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 40). -/
noncomputable def coordinateRow40 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 150), (mkRat 47 300), (mkRat 23 75)]
/-- Rational coefficient vector 41 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow41 : Fin 9 → ℚ := ![0, 0, (mkRat (-800) 3), 0, (mkRat 800 3), (mkRat 800 3), (mkRat (-800) 3), 0, 0]
/-- Rational coefficient vector 42 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow42 : Fin 9 → ℚ := ![0, 0, 300, 0, -300, -300, 0, 300, 0]
/-- Rational coefficient vector 43 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow43 : Fin 9 → ℚ := ![0, -400, -400, 0, 400, 0, 0, 0, 0]
/-- Rational coefficient vector 44 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow44 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 45). -/
noncomputable def coordinateRow45 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 23 600), (mkRat 1 24), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 23 75)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 46). -/
noncomputable def coordinateRow46 : Fin 9 → ℚ := ![(mkRat 1 25), (mkRat 1 25), (mkRat 1 25), (mkRat 3 40), (mkRat 3 40), (mkRat 23 200), (mkRat 31 200), (mkRat 31 200), (mkRat 61 200)]
/-- Rational coefficient vector 47 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow47 : Fin 9 → ℚ := ![(mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2)]
/-- Rational coefficient vector 48 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow48 : Fin 9 → ℚ := ![0, -300, 300, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 49 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow49 : Fin 9 → ℚ := ![0, 400, 0, 0, -200, 0, 0, 0, 0]
/-- Rational coefficient vector 50 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow50 : Fin 9 → ℚ := ![(mkRat 524 3), (mkRat (-1876) 3), -92, -92, (mkRat 524 3), -92, (mkRat 524 3), (mkRat 524 3), -92]
/-- Rational coefficient vector 51 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow51 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-800) 3), (mkRat 800 3), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 52). -/
noncomputable def coordinateRow52 : Fin 9 → ℚ := ![(mkRat 97 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 1 13), (mkRat 297 2600), (mkRat 2 13), (mkRat 2 13), (mkRat 4 13)]
/-- Rational coefficient vector 53 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow53 : Fin 9 → ℚ := ![131, -69, -69, -69, -69, -69, 131, 131, -69]
/-- Rational coefficient vector 54 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow54 : Fin 9 → ℚ := ![(mkRat (-1703) 6), (mkRat 6097 6), (mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 299 2)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 55). -/
noncomputable def coordinateRow55 : Fin 9 → ℚ := ![(mkRat 23 600), (mkRat 1 25), (mkRat 1 25), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 150), (mkRat 23 150), (mkRat 23 75)]
/-- Rational coefficient vector 56 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow56 : Fin 9 → ℚ := ![0, 0, 0, -500, 500, 0, 0, 0, 0]
/-- Rational coefficient vector 57 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow57 : Fin 9 → ℚ := ![0, 300, 300, 0, -300, 0, 0, 0, 0]
/-- Rational coefficient vector 58 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow58 : Fin 9 → ℚ := ![0, (mkRat (-2200) 3), 0, 0, (mkRat 1100 3), 0, 0, 0, 0]
/-- Rational coefficient vector 59 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow59 : Fin 9 → ℚ := ![0, (mkRat 800 3), 0, 0, 0, (mkRat 800 3), (mkRat (-800) 3), 0, 0]
/-- Rational coefficient vector 60 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow60 : Fin 9 → ℚ := ![0, -300, 0, 0, 0, -300, 0, 300, 0]
/-- Rational coefficient vector 61 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow61 : Fin 9 → ℚ := ![(mkRat 655 3), (mkRat (-1345) 3), -115, (mkRat 655 3), -115, (mkRat 655 3), (mkRat 655 3), -115, -115]
/-- Rational coefficient vector 62 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow62 : Fin 9 → ℚ := ![131, 131, -69, -69, -69, 131, 131, -69, -69]
/-- Rational coefficient vector 63 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow63 : Fin 9 → ℚ := ![(mkRat (-1703) 6), (mkRat 3497 6), (mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2)]
/-- Rational coefficient vector 64 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow64 : Fin 9 → ℚ := ![(mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2)]
/-- Rational coefficient vector 65 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow65 : Fin 9 → ℚ := ![0, 0, 0, 0, 0, 0, -300, 300, 0]
/-- Rational coefficient vector 66 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow66 : Fin 9 → ℚ := ![0, 200, 0, 0, -200, -200, 200, 0, 0]
/-- Rational coefficient vector 67 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow67 : Fin 9 → ℚ := ![(mkRat 524 3), -92, -92, -92, (mkRat 524 3), (mkRat 1324 3), -92, -92, -92]
/-- Rational coefficient vector 68 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow68 : Fin 9 → ℚ := ![(mkRat (-655) 3), 115, 115, (mkRat (-655) 3), 115, (mkRat (-1655) 3), 115, 115, 115]
/-- Rational coefficient vector 69 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow69 : Fin 9 → ℚ := ![0, (mkRat (-1000) 3), 0, 0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0]
/-- Rational coefficient vector 70 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow70 : Fin 9 → ℚ := ![(mkRat 655 3), -115, -115, (mkRat 655 3), -115, (mkRat 1655 3), -115, -115, -115]
/-- Rational coefficient vector 71 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow71 : Fin 9 → ℚ := ![0, -400, 0, 0, 0, -400, 400, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 72). -/
noncomputable def coordinateRow72 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 9 80), (mkRat 31 200), (mkRat 31 200), (mkRat 49 160)]
/-- Rational coefficient vector 73 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow73 : Fin 9 → ℚ := ![(mkRat (-524) 3), 92, 92, 92, (mkRat (-524) 3), (mkRat (-1324) 3), 92, 92, 92]
/-- Rational coefficient vector 74 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow74 : Fin 9 → ℚ := ![0, 0, 300, 0, -300, -300, 300, 0, 0]
/-- Rational coefficient vector 75 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow75 : Fin 9 → ℚ := ![0, (mkRat (-1100) 3), 0, 0, (mkRat 1100 3), (mkRat 1100 3), (mkRat (-1100) 3), 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 76). -/
noncomputable def coordinateRow76 : Fin 9 → ℚ := ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 107 1400), (mkRat 107 1400), (mkRat 81 700), (mkRat 107 700), (mkRat 107 700), (mkRat 431 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 77). -/
noncomputable def coordinateRow77 : Fin 9 → ℚ := ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 121 1600), (mkRat 31 400), (mkRat 93 800), (mkRat 49 320), (mkRat 49 320), (mkRat 493 1600)]
/-- Rational coefficient vector 78 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow78 : Fin 9 → ℚ := ![-207, -207, -207, 93, -207, -207, 93, 93, 93]
/-- Rational coefficient vector 79 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow79 : Fin 9 → ℚ := ![(mkRat (-2200) 3), (mkRat 2200 3), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 80 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow80 : Fin 9 → ℚ := ![(mkRat 2152 3), 184, 184, (mkRat (-1048) 3), 184, 184, (mkRat (-1048) 3), (mkRat (-1048) 3), 184]
/-- Rational coefficient vector 81 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow81 : Fin 9 → ℚ := ![-131, 269, 69, -131, 69, -131, -131, 69, 69]
/-- Rational coefficient vector 82 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow82 : Fin 9 → ℚ := ![-131, -131, -131, 269, 69, 69, -131, -131, 69]
/-- Rational coefficient vector 83 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow83 : Fin 9 → ℚ := ![0, 1, 1, 0, -1, 0, 0, 0, 0]
/-- Rational coefficient vector 84 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow84 : Fin 9 → ℚ := ![0, -2, 0, 1, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 85 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow85 : Fin 9 → ℚ := ![0, -2, 0, 0, 1, 0, 0, 0, 0]
/-- Rational coefficient vector 86 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow86 : Fin 9 → ℚ := ![-131, 269, 69, 69, -131, -131, -131, 69, 69]
/-- Rational coefficient vector 87 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow87 : Fin 9 → ℚ := ![0, -1, 0, 0, 0, -1, 1, 0, 0]
/-- Rational coefficient vector 88 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow88 : Fin 9 → ℚ := ![0, -1, 0, 0, 1, 1, -1, 0, 0]
/-- Rational coefficient vector 89 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow89 : Fin 9 → ℚ := ![-131, 69, 69, 69, -131, -331, 69, 69, 69]
/-- Rational coefficient vector 90 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow90 : Fin 9 → ℚ := ![131, -69, -69, 131, -69, 331, -69, -69, -69]
/-- Rational coefficient vector 91 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow91 : Fin 9 → ℚ := ![-69, -269, -69, 131, -69, -69, 131, 131, -69]
/-- Rational coefficient vector 92 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow92 : Fin 9 → ℚ := ![269, 69, 69, -131, 69, 69, -131, -131, 69]
/-- Rational coefficient vector 93 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow93 : Fin 9 → ℚ := ![-131, 469, 69, 69, -131, 69, -131, -131, 69]
/-- Rational coefficient vector 94 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow94 : Fin 9 → ℚ := ![131, -469, -69, 131, -69, -69, 131, 131, -69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 95). -/
noncomputable def coordinateRow95 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 69 400), (mkRat 31 100)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 96). -/
noncomputable def coordinateRow96 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 111 1400), (mkRat 31 350), (mkRat 31 350), (mkRat 93 700), (mkRat 31 175), (mkRat 421 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 97). -/
noncomputable def coordinateRow97 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 173 1400), (mkRat 31 175), (mkRat 421 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 98). -/
noncomputable def coordinateRow98 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 31 350), (mkRat 31 350), (mkRat 93 700), (mkRat 47 280), (mkRat 421 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 99). -/
noncomputable def coordinateRow99 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 151 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 483 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 100). -/
noncomputable def coordinateRow100 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 225), (mkRat 19 225), (mkRat 11 120), (mkRat 241 1800), (mkRat 317 1800), (mkRat 109 360)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 101). -/
noncomputable def coordinateRow101 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 41 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 69 400), (mkRat 483 1600)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 102). -/
noncomputable def coordinateRow102 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 47 560), (mkRat 47 560), (mkRat 31 350), (mkRat 93 700), (mkRat 31 175), (mkRat 421 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 103). -/
noncomputable def coordinateRow103 : Fin 9 → ℚ := ![(mkRat 29 680), (mkRat 79 1700), (mkRat 79 1700), (mkRat 29 340), (mkRat 29 340), (mkRat 29 340), (mkRat 56 425), (mkRat 593 3400), (mkRat 257 850)]
/-- Rational coefficient vector 104 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow104 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13)]
/-- Rational coefficient vector 105 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow105 : Fin 9 → ℚ := ![0, 0, 0, (mkRat (-1400) 13), (mkRat 1400 13), 0, 0, 0, 0]
/-- Rational coefficient vector 106 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow106 : Fin 9 → ℚ := ![(mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 107 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow107 : Fin 9 → ℚ := ![(mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 108 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow108 : Fin 9 → ℚ := ![(mkRat 552 13), (mkRat 2152 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat 2152 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat 552 13)]
/-- Rational coefficient vector 109 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow109 : Fin 9 → ℚ := ![(mkRat (-4221) 13), (mkRat (-2421) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat (-621) 13)]
/-- Rational coefficient vector 110 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow110 : Fin 9 → ℚ := ![0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 111 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow111 : Fin 9 → ℚ := ![(mkRat (-3400) 13), (mkRat 3400 13), 0, 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 112). -/
noncomputable def coordinateRow112 : Fin 9 → ℚ := ![(mkRat 97 2400), (mkRat 11 240), (mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 317 2400), (mkRat 69 400), (mkRat 731 2400)]
/-- Rational coefficient vector 113 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow113 : Fin 9 → ℚ := ![(mkRat (-4800) 13), 0, 0, 0, (mkRat 2400 13), 0, 0, 0, 0]
/-- Rational coefficient vector 114 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow114 : Fin 9 → ℚ := ![(mkRat 3400 13), (mkRat 3400 13), 0, 0, (mkRat (-3400) 13), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 115). -/
noncomputable def coordinateRow115 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 17 200), (mkRat 9 100), (mkRat 13 100), (mkRat 7 40), (mkRat 3 10)]
/-- Rational coefficient vector 116 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow116 : Fin 9 → ℚ := ![(mkRat (-3200) 13), 0, 0, 0, 0, (mkRat 1600 13), 0, 0, 0]
/-- Rational coefficient vector 117 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow117 : Fin 9 → ℚ := ![469, 269, 69, -131, -131, 69, -131, -131, 69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 118). -/
noncomputable def coordinateRow118 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 151 3200), (mkRat 151 3200), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 69 400), (mkRat 483 1600)]
/-- Rational coefficient vector 119 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow119 : Fin 9 → ℚ := ![400, 0, 0, 0, -200, 0, 0, 0, 0]
/-- Rational coefficient vector 120 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow120 : Fin 9 → ℚ := ![(mkRat 1104 13), (mkRat 4304 13), (mkRat 1104 13), (mkRat (-2096) 13), (mkRat 1104 13), (mkRat 1104 13), (mkRat (-2096) 13), (mkRat (-2096) 13), (mkRat 1104 13)]
/-- Rational coefficient vector 121 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow121 : Fin 9 → ℚ := ![(mkRat (-4573) 13), (mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat 2227 13), (mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat 2227 13), (mkRat 2227 13), (mkRat (-1173) 13)]
/-- Rational coefficient vector 122 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow122 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 123). -/
noncomputable def coordinateRow123 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 11 80), (mkRat 69 400), (mkRat 483 1600)]
/-- Rational coefficient vector 124 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow124 : Fin 9 → ℚ := ![(mkRat 1400 13), (mkRat 1400 13), 0, 0, 0, (mkRat 1400 13), 0, (mkRat (-1400) 13), 0]
/-- Rational coefficient vector 125 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow125 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1800) 13), (mkRat 1800 13), 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 126). -/
noncomputable def coordinateRow126 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 17 200), (mkRat 17 200), (mkRat 27 200), (mkRat 7 40), (mkRat 3 10)]
/-- Rational coefficient vector 127 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow127 : Fin 9 → ℚ := ![-69, -269, -69, 131, 131, -269, 131, 131, -69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 128). -/
noncomputable def coordinateRow128 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 317 2400), (mkRat 69 400), (mkRat 359 1200)]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow129 : Fin 9 → ℚ := ![(mkRat (-1883) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 130 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow130 : Fin 9 → ℚ := ![0, 0, 0, 0, -200, 200, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 131). -/
noncomputable def coordinateRow131 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 289 1600), (mkRat 483 1600)]
/-- Rational coefficient vector 132 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow132 : Fin 9 → ℚ := ![(mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 133 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow133 : Fin 9 → ℚ := ![(mkRat (-1600) 13), (mkRat (-1600) 13), 0, 0, 0, (mkRat (-1600) 13), 0, (mkRat 1600 13), 0]
/-- Rational coefficient vector 134 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow134 : Fin 9 → ℚ := ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 135 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow135 : Fin 9 → ℚ := ![131, -69, -69, 131, 131, -69, 131, -69, -69]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 136). -/
noncomputable def coordinateRow136 : Fin 9 → ℚ := ![(mkRat 9 220), (mkRat 9 220), (mkRat 9 220), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 37 275), (mkRat 193 1100), (mkRat 669 2200)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 137). -/
noncomputable def coordinateRow137 : Fin 9 → ℚ := ![(mkRat 59 1500), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1500), (mkRat 131 1000), (mkRat 131 750), (mkRat 917 3000)]
/-- Rational coefficient vector 138 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow138 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat (-1600) 13), (mkRat (-1600) 13), 0, (mkRat 1600 13), 0]
/-- Rational coefficient vector 139 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow139 : Fin 9 → ℚ := ![0, (mkRat (-4400) 13), 0, 0, (mkRat 2200 13), 0, 0, 0, 0]
/-- Rational coefficient vector 140 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow140 : Fin 9 → ℚ := ![(mkRat (-3000) 13), (mkRat 3000 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 141 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow141 : Fin 9 → ℚ := ![0, (mkRat 4800 13), 0, 0, (mkRat (-2400) 13), 0, 0, 0, 0]
/-- Rational coefficient vector 142 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow142 : Fin 9 → ℚ := ![(mkRat (-3000) 13), (mkRat (-3000) 13), 0, 0, (mkRat 3000 13), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 143). -/
noncomputable def coordinateRow143 : Fin 9 → ℚ := ![(mkRat 9 220), (mkRat 9 220), (mkRat 103 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 283 2200), (mkRat 193 1100), (mkRat 669 2200)]
/-- Rational coefficient vector 144 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow144 : Fin 9 → ℚ := ![(mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 145 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow145 : Fin 9 → ℚ := ![0, 0, 0, 0, (mkRat 1400 13), (mkRat 1400 13), 0, (mkRat (-1400) 13), 0]
/-- Rational coefficient vector 146 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow146 : Fin 9 → ℚ := ![(mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 147 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow147 : Fin 9 → ℚ := ![0, (mkRat (-2200) 13), (mkRat 2200 13), 0, 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 148). -/
noncomputable def coordinateRow148 : Fin 9 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 83 2000), (mkRat 179 2000), (mkRat 179 2000), (mkRat 179 2000), (mkRat 131 1000), (mkRat 69 400), (mkRat 607 2000)]
/-- Rational coefficient vector 149 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow149 : Fin 9 → ℚ := ![(mkRat (-1048) 13), (mkRat 552 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat 552 13), (mkRat 2152 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat 552 13)]
/-- Rational coefficient vector 150 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow150 : Fin 9 → ℚ := ![(mkRat 1179 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat (-2421) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat (-621) 13)]
/-- Rational coefficient vector 151 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow151 : Fin 9 → ℚ := ![0, (mkRat 1600 13), (mkRat 1600 13), 0, (mkRat (-1600) 13), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 152). -/
noncomputable def coordinateRow152 : Fin 9 → ℚ := ![(mkRat 29 680), (mkRat 29 680), (mkRat 79 1700), (mkRat 29 340), (mkRat 303 3400), (mkRat 303 3400), (mkRat 87 680), (mkRat 593 3400), (mkRat 257 850)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 153). -/
noncomputable def coordinateRow153 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 241 5400), (mkRat 241 5400), (mkRat 19 225), (mkRat 241 2700), (mkRat 241 2700), (mkRat 697 5400), (mkRat 469 2700), (mkRat 109 360)]
/-- Rational coefficient vector 154 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow154 : Fin 9 → ℚ := ![(mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 155 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow155 : Fin 9 → ℚ := ![(mkRat (-2959) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat (-759) 13)]
/-- Rational coefficient vector 156 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow156 : Fin 9 → ℚ := ![(mkRat (-5400) 13), (mkRat 5400 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 157 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow157 : Fin 9 → ℚ := ![(mkRat (-4035) 26), (mkRat 4965 26), (mkRat (-1035) 26), (mkRat 1965 26), (mkRat (-4035) 26), (mkRat (-1035) 26), (mkRat 1965 26), (mkRat 1965 26), (mkRat (-1035) 26)]
/-- Rational coefficient vector 158 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow158 : Fin 9 → ℚ := ![(mkRat (-3537) 26), (mkRat 1863 26), (mkRat 1863 26), (mkRat (-3537) 26), (mkRat 7263 26), (mkRat 1863 26), (mkRat (-3537) 26), (mkRat (-3537) 26), (mkRat 1863 26)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 159). -/
noncomputable def coordinateRow159 : Fin 9 → ℚ := ![(mkRat 19 450), (mkRat 11 240), (mkRat 11 240), (mkRat 19 225), (mkRat 317 3600), (mkRat 317 3600), (mkRat 469 3600), (mkRat 69 400), (mkRat 109 360)]
/-- Rational coefficient vector 160 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow160 : Fin 9 → ℚ := ![(mkRat (-3228) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat (-828) 13)]
/-- Rational coefficient vector 161 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow161 : Fin 9 → ℚ := ![(mkRat (-5400) 13), (mkRat (-5400) 13), 0, 0, (mkRat 5400 13), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 162). -/
noncomputable def coordinateRow162 : Fin 9 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 289 3200), (mkRat 289 3200), (mkRat 207 1600), (mkRat 69 400), (mkRat 483 1600)]
/-- Rational coefficient vector 163 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow163 : Fin 9 → ℚ := ![0, (mkRat (-3200) 13), (mkRat (-3200) 13), 0, (mkRat 3200 13), 0, 0, 0, 0]
/-- Rational coefficient vector 164 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow164 : Fin 9 → ℚ := ![(mkRat 3200 13), (mkRat 3200 13), 0, 0, (mkRat (-3200) 13), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 165). -/
noncomputable def coordinateRow165 : Fin 9 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 47 560), (mkRat 31 350), (mkRat 31 350), (mkRat 359 2800), (mkRat 69 400), (mkRat 171 560)]
/-- Rational coefficient vector 166 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow166 : Fin 9 → ℚ := ![(mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat 496 13), (mkRat 496 13)]
/-- Rational coefficient vector 167 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow167 : Fin 9 → ℚ := ![(mkRat 3766 13), (mkRat 966 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat (-1834) 13), (mkRat 966 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 168). -/
noncomputable def coordinateRow168 : Fin 9 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 19 150), (mkRat 69 400), (mkRat 731 2400)]
/-- Rational coefficient vector 169 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow169 : Fin 9 → ℚ := ![(mkRat (-3200) 13), (mkRat 3200 13), 0, 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 170 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow170 : Fin 9 → ℚ := ![(mkRat 3228 13), (mkRat 828 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat 828 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat (-1572) 13), (mkRat 828 13)]
/-- Rational coefficient vector 171 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow171 : Fin 9 → ℚ := ![(mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat 496 13), (mkRat 496 13), (mkRat 496 13), (mkRat (-1104) 13), (mkRat 496 13)]
/-- Rational coefficient vector 172 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow172 : Fin 9 → ℚ := ![(mkRat 3228 13), (mkRat 828 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat (-1572) 13), (mkRat (-1572) 13), (mkRat (-1572) 13), (mkRat 828 13), (mkRat 828 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 9-atom cover, part 24 (vector 173). -/
noncomputable def coordinateRow173 : Fin 9 → ℚ := ![(mkRat 9 200), (mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 17 200), (mkRat 17 200), (mkRat 13 100), (mkRat 7 40), (mkRat 61 200)]
/-- Rational coefficient vector 174 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow174 : Fin 9 → ℚ := ![69, -131, 69, -131, -331, -131, -131, 269, 69]
/-- Rational coefficient vector 175 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow175 : Fin 9 → ℚ := ![269, 69, 69, -131, -131, -131, -131, 69, 69]
/-- Rational coefficient vector 176 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow176 : Fin 9 → ℚ := ![-1, -1, 0, 0, 0, -1, 0, 1, 0]
/-- Rational coefficient vector 177 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow177 : Fin 9 → ℚ := ![-2, 0, 0, 0, 1, 0, 0, 0, 0]
/-- Rational coefficient vector 178 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow178 : Fin 9 → ℚ := ![2, 0, 0, 0, 0, -1, 0, 0, 0]
/-- Rational coefficient vector 179 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow179 : Fin 9 → ℚ := ![-131, 69, 69, -131, 269, 69, -131, -131, 69]
/-- Rational coefficient vector 180 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow180 : Fin 9 → ℚ := ![0, 0, 0, 0, 1, 1, 0, -1, 0]
/-- Rational coefficient vector 181 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow181 : Fin 9 → ℚ := ![-131, 69, 69, -131, 69, 269, -131, -131, 69]
/-- Rational coefficient vector 182 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow182 : Fin 9 → ℚ := ![0, 2, 0, 0, -1, 0, 0, 0, 0]
/-- Rational coefficient vector 183 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow183 : Fin 9 → ℚ := ![-131, -131, -131, -131, 469, 69, -131, -131, 69]
/-- Rational coefficient vector 184 for linear forms on the atom exponents in the 9-atom cover, part 24. -/
noncomputable def coordinateRow184 : Fin 9 → ℚ := ![-269, 331, -69, 131, -269, -69, 131, 131, -69]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex0 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, ![(mkRat (-655) 3), 115, 115, (mkRat (-655) 3), 115, (mkRat (-1655) 3), (mkRat (-655) 3), (mkRat 1345 3), 115], coordinateRow15, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex1 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, coordinateRow14, ![0, (mkRat (-1000) 3), 0, 0, 0, (mkRat (-1000) 3), 0, (mkRat 1000 3), 0], coordinateRow18, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex2 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow20, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow13, ![0, (mkRat 800 3), 0, (mkRat (-800) 3), 0, (mkRat (-800) 3), 0, (mkRat 800 3), 0], ![(mkRat 655 3), -115, -115, (mkRat 655 3), -115, (mkRat 1655 3), (mkRat 655 3), (mkRat (-1345) 3), -115], coordinateRow21, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex3 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow22, coordinateRow20, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, ![0, 0, (mkRat 1100 3), (mkRat (-1100) 3), 0, (mkRat (-1100) 3), 0, (mkRat 1100 3), 0], ![0, (mkRat (-1300) 3), 0, (mkRat 1300 3), 0, (mkRat 1300 3), 0, (mkRat (-1300) 3), 0], coordinateRow23, coordinateRow21, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex4 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow24, coordinateRow17, coordinateRow25],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow26, coordinateRow13, coordinateRow27, coordinateRow28, coordinateRow29, coordinateRow30], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex5 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow24, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow26, coordinateRow13, coordinateRow27, coordinateRow31, coordinateRow32, coordinateRow33], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex6 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow24, coordinateRow20, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow26, coordinateRow13, coordinateRow34, coordinateRow31, coordinateRow35, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex7 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow22, coordinateRow24, coordinateRow20, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow26, ![0, (mkRat 1100 3), (mkRat 1100 3), (mkRat (-1100) 3), 0, 0, 0, 0, 0], coordinateRow36, coordinateRow31, coordinateRow37, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex8 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow22, coordinateRow24, coordinateRow20, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow38, coordinateRow39, ![0, 0, -300, 300, 0, 300, 0, -300, 0], ![(mkRat 655 3), (mkRat 655 3), (mkRat 655 3), (mkRat (-1345) 3), -115, -115, (mkRat 655 3), (mkRat 655 3), -115], ![0, -400, -400, 400, 0, 0, 0, 0, 0], coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex9 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow22, coordinateRow24, ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 83 2200), (mkRat 43 550), (mkRat 43 550), (mkRat 51 440), (mkRat 169 1100), (mkRat 169 1100), (mkRat 169 550)], coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow38, coordinateRow39, ![(mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)], ![(mkRat (-1441) 6), (mkRat (-1441) 6), (mkRat (-1441) 6), (mkRat 2959 6), (mkRat 253 2), (mkRat 253 2), (mkRat (-1441) 6), (mkRat (-1441) 6), (mkRat 253 2)], ![262, -138, -138, -138, -138, -138, 262, 262, -138], coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex10 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow40, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow41, coordinateRow42, coordinateRow13, coordinateRow14, ![(mkRat (-655) 3), 115, (mkRat (-655) 3), (mkRat (-655) 3), (mkRat 1345 3), (mkRat (-655) 3), (mkRat (-655) 3), 115, 115], coordinateRow15, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex11 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow40, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow41, coordinateRow42, coordinateRow13, coordinateRow14, ![0, (mkRat (-1000) 3), (mkRat (-1000) 3), 0, (mkRat 1000 3), 0, 0, 0, 0], coordinateRow18, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex12 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow40, coordinateRow4, coordinateRow5, coordinateRow20, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow41, coordinateRow42, coordinateRow13, ![0, (mkRat 800 3), (mkRat (-800) 3), (mkRat (-800) 3), (mkRat 800 3), 0, 0, 0, 0], ![(mkRat 655 3), -115, (mkRat 655 3), (mkRat 655 3), (mkRat (-1345) 3), (mkRat 655 3), (mkRat 655 3), -115, -115], coordinateRow43, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex13 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow40, coordinateRow4, coordinateRow22, coordinateRow20, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow10, coordinateRow41, coordinateRow42, coordinateRow44, ![0, (mkRat (-1300) 3), (mkRat 1300 3), (mkRat 1300 3), (mkRat (-1300) 3), 0, 0, 0, 0], coordinateRow23, coordinateRow43, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex14 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow46, coordinateRow5, coordinateRow24, coordinateRow17, coordinateRow25],
       ![coordinateRow9, coordinateRow47, coordinateRow11, coordinateRow48, coordinateRow49, coordinateRow50, coordinateRow28, coordinateRow29, coordinateRow30], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex15 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow46, coordinateRow5, coordinateRow24, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow47, coordinateRow11, coordinateRow48, coordinateRow49, coordinateRow50, coordinateRow31, coordinateRow32, coordinateRow33], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex16 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow46, coordinateRow5, coordinateRow24, coordinateRow20, coordinateRow8],
       ![coordinateRow9, coordinateRow47, coordinateRow11, coordinateRow48, coordinateRow49, coordinateRow51, coordinateRow31, coordinateRow35, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex17 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow46, coordinateRow24, coordinateRow52, coordinateRow17, coordinateRow25],
       ![coordinateRow9, coordinateRow47, coordinateRow11, coordinateRow48, coordinateRow53, coordinateRow28, coordinateRow54, ![-345, -1345, -345, 155, 155, -345, 655, 655, -345], coordinateRow30], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex18 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow46, coordinateRow24, coordinateRow52, coordinateRow55, coordinateRow25],
       ![coordinateRow9, coordinateRow47, coordinateRow11, coordinateRow48, coordinateRow53, coordinateRow28, ![(mkRat (-3497) 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2)], ![207, 807, 207, -93, -93, 207, -393, -393, 207], coordinateRow44], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex19 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow46, coordinateRow24, coordinateRow52, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow47, coordinateRow11, coordinateRow48, coordinateRow53, coordinateRow31, coordinateRow54, coordinateRow56, coordinateRow33], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex20 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow4, coordinateRow5, coordinateRow24, coordinateRow17, coordinateRow25],
       ![coordinateRow9, coordinateRow47, coordinateRow11, coordinateRow57, coordinateRow58, coordinateRow27, coordinateRow28, coordinateRow29, coordinateRow30], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex21 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow4, coordinateRow5, coordinateRow24, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow47, coordinateRow11, coordinateRow57, coordinateRow58, coordinateRow27, coordinateRow31, coordinateRow32, coordinateRow33], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex22 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow4, coordinateRow5, coordinateRow24, coordinateRow20, coordinateRow8],
       ![coordinateRow9, coordinateRow47, coordinateRow11, coordinateRow57, coordinateRow58, coordinateRow34, coordinateRow31, coordinateRow35, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex23 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow4, coordinateRow22, coordinateRow24, coordinateRow20, coordinateRow8],
       ![coordinateRow9, coordinateRow47, coordinateRow11, coordinateRow57, coordinateRow44, coordinateRow36, coordinateRow31, coordinateRow37, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex24 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow40, coordinateRow45, coordinateRow4, coordinateRow5, coordinateRow20, coordinateRow8],
       ![coordinateRow9, coordinateRow47, coordinateRow59, coordinateRow60, coordinateRow57, coordinateRow58, coordinateRow34, coordinateRow61, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex25 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow40, coordinateRow45, coordinateRow4, coordinateRow5, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow47, coordinateRow59, coordinateRow60, coordinateRow57, coordinateRow58, coordinateRow14, coordinateRow18, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex26 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow40, coordinateRow45, coordinateRow4, coordinateRow22, coordinateRow20, coordinateRow8],
       ![coordinateRow9, coordinateRow47, coordinateRow59, coordinateRow60, coordinateRow57, coordinateRow44, coordinateRow36, coordinateRow23, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex27 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow40, coordinateRow45, coordinateRow46, coordinateRow5, coordinateRow20, coordinateRow8],
       ![coordinateRow9, coordinateRow47, coordinateRow59, coordinateRow60, coordinateRow48, coordinateRow49, coordinateRow51, coordinateRow61, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex28 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow40, coordinateRow45, coordinateRow46, coordinateRow5, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow47, coordinateRow59, coordinateRow60, coordinateRow48, coordinateRow49, ![(mkRat 524 3), (mkRat (-1076) 3), -92, -92, (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92], coordinateRow18, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex29 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow40, coordinateRow45, coordinateRow46, coordinateRow52, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow47, coordinateRow59, coordinateRow60, coordinateRow48, coordinateRow62, coordinateRow63, coordinateRow56, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex30 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow40, coordinateRow45, coordinateRow46, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow64, coordinateRow65, coordinateRow48, coordinateRow66, coordinateRow67, coordinateRow68, coordinateRow15, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex31 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow40, coordinateRow45, coordinateRow46, coordinateRow5, coordinateRow6, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow64, coordinateRow65, coordinateRow48, coordinateRow66, coordinateRow67, coordinateRow69, coordinateRow18, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex32 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow40, coordinateRow45, coordinateRow46, coordinateRow5, coordinateRow20, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow64, coordinateRow65, coordinateRow48, coordinateRow66, coordinateRow51, coordinateRow70, coordinateRow71, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex33 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow40, coordinateRow45, coordinateRow46, coordinateRow72, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow64, coordinateRow65, coordinateRow48, coordinateRow62, coordinateRow73, ![0, 0, 0, (mkRat (-1000) 3), (mkRat 1000 3), 0, 0, 0, 0], coordinateRow15, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex34 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow40, coordinateRow45, coordinateRow46, coordinateRow72, coordinateRow6, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow64, coordinateRow65, coordinateRow48, coordinateRow62, coordinateRow73, ![(mkRat 655 3), (mkRat (-1345) 3), -115, -115, (mkRat 655 3), (mkRat 655 3), (mkRat 655 3), -115, -115], coordinateRow18, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex35 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow40, coordinateRow45, coordinateRow46, coordinateRow72, coordinateRow52, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow64, coordinateRow65, coordinateRow48, coordinateRow62, ![0, (mkRat (-800) 3), 0, 0, 0, (mkRat (-800) 3), (mkRat 800 3), 0, 0], coordinateRow63, coordinateRow56, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex36 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow40, coordinateRow45, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow64, coordinateRow65, coordinateRow74, coordinateRow75, coordinateRow14, coordinateRow68, coordinateRow15, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex37 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow40, coordinateRow45, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow17, coordinateRow8],
       ![coordinateRow9, coordinateRow64, coordinateRow65, coordinateRow74, coordinateRow75, coordinateRow14, coordinateRow69, coordinateRow18, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex38 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow40, coordinateRow45, coordinateRow4, coordinateRow5, coordinateRow20, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow64, coordinateRow65, coordinateRow74, coordinateRow75, ![0, (mkRat 800 3), 0, (mkRat (-800) 3), 0, (mkRat (-800) 3), (mkRat 800 3), 0, 0], coordinateRow70, coordinateRow71, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex39 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow40, coordinateRow45, coordinateRow4, coordinateRow22, coordinateRow20, coordinateRow7, coordinateRow8],
       ![coordinateRow9, coordinateRow64, coordinateRow65, coordinateRow74, coordinateRow44, ![0, (mkRat (-1300) 3), 0, (mkRat 1300 3), 0, (mkRat 1300 3), (mkRat (-1300) 3), 0, 0], coordinateRow23, coordinateRow71, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex40 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow46, coordinateRow24, coordinateRow76, coordinateRow77, coordinateRow25],
       ![coordinateRow78, coordinateRow47, coordinateRow11, coordinateRow48, coordinateRow53, coordinateRow28, ![(mkRat (-917) 3), (mkRat 3283 3), 161, 161, (mkRat (-917) 3), 161, (mkRat (-917) 3), (mkRat (-917) 3), 161], ![(mkRat 3200 3), (mkRat (-3200) 3), 0, (mkRat (-1600) 3), (mkRat 1600 3), 0, 0, 0, 0], coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex41 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow46, coordinateRow24, coordinateRow76, coordinateRow55, coordinateRow25],
       ![coordinateRow78, coordinateRow47, coordinateRow11, coordinateRow48, coordinateRow53, coordinateRow28, ![(mkRat 1883 3), 161, 161, (mkRat (-917) 3), 161, 161, (mkRat (-917) 3), (mkRat (-917) 3), 161], ![-600, 600, 0, 300, -300, 0, 0, 0, 0], coordinateRow44], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex42 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow46, coordinateRow5, coordinateRow24, coordinateRow77, coordinateRow25],
       ![coordinateRow78, coordinateRow47, coordinateRow11, coordinateRow48, coordinateRow49, coordinateRow50, coordinateRow28, coordinateRow80, coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex43 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow45, coordinateRow4, coordinateRow5, coordinateRow24, coordinateRow77, coordinateRow25],
       ![coordinateRow78, coordinateRow47, coordinateRow11, coordinateRow57, coordinateRow58, coordinateRow27, coordinateRow28, coordinateRow80, coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex44 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow24, coordinateRow77, coordinateRow25],
       ![coordinateRow78, coordinateRow10, coordinateRow11, coordinateRow26, coordinateRow13, coordinateRow27, coordinateRow28, coordinateRow80, coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex45 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow103],
       ![coordinateRow104, coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow110, ![(mkRat 5600 13), 0, 0, 0, (mkRat (-2800) 13), 0, 0, 0, 0], coordinateRow111], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex46 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow101, coordinateRow112, coordinateRow103],
       ![coordinateRow104, coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow108, ![(mkRat (-621) 13), (mkRat (-2421) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat (-621) 13)], coordinateRow110, coordinateRow113, coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex47 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow101, coordinateRow115, coordinateRow102, coordinateRow103],
       ![coordinateRow104, coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow116, coordinateRow110, coordinateRow117, ![(mkRat (-966) 13), (mkRat (-3766) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat 1834 13), (mkRat (-966) 13)], coordinateRow111], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex48 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow101, coordinateRow115, coordinateRow118, coordinateRow103],
       ![coordinateRow104, coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow116, coordinateRow110, coordinateRow119, coordinateRow120, coordinateRow121], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex49 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow101, coordinateRow112, coordinateRow118, coordinateRow103],
       ![coordinateRow104, coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow122, coordinateRow110, coordinateRow113, coordinateRow120, ![(mkRat 2227 13), (mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat 2227 13), (mkRat (-4573) 13), (mkRat (-1173) 13), (mkRat 2227 13), (mkRat 2227 13), (mkRat (-1173) 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex50 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow100, coordinateRow101, coordinateRow123, coordinateRow112, coordinateRow103],
       ![coordinateRow104, coordinateRow105, coordinateRow106, coordinateRow124, coordinateRow125, coordinateRow110, ![(mkRat (-552) 13), (mkRat (-2152) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-2152) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13)], coordinateRow113, coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex51 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow100, coordinateRow101, coordinateRow123, coordinateRow126, coordinateRow103],
       ![coordinateRow104, coordinateRow105, coordinateRow106, coordinateRow124, coordinateRow125, coordinateRow110, ![(mkRat (-3752) 13), (mkRat (-2152) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 2648 13), (mkRat (-2152) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13)], coordinateRow119, coordinateRow111], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex52 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow126, coordinateRow103],
       ![coordinateRow104, coordinateRow105, coordinateRow106, coordinateRow124, coordinateRow109, coordinateRow110, ![(mkRat 6566 13), (mkRat 3766 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat (-4634) 13), (mkRat 3766 13), (mkRat (-1834) 13), (mkRat (-1834) 13), (mkRat 966 13)], coordinateRow127, coordinateRow111], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex53 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow101, coordinateRow115, coordinateRow128, coordinateRow118, coordinateRow103],
       ![coordinateRow104, coordinateRow105, coordinateRow106, coordinateRow129, coordinateRow110, coordinateRow130, ![(mkRat 4800 13), 0, 0, 0, 0, (mkRat (-2400) 13), 0, 0, 0], coordinateRow120, coordinateRow121], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex54 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow101, coordinateRow115, coordinateRow128, coordinateRow126, coordinateRow103],
       ![coordinateRow104, coordinateRow105, coordinateRow106, coordinateRow129, coordinateRow110, coordinateRow130, ![(mkRat 5628 13), (mkRat 3228 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat (-1572) 13), (mkRat (-1572) 13), (mkRat 828 13)], coordinateRow91, coordinateRow111], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex55 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow101, coordinateRow115, coordinateRow102, coordinateRow126, coordinateRow103],
       ![coordinateRow104, coordinateRow105, coordinateRow106, coordinateRow129, coordinateRow110, coordinateRow117, ![(mkRat (-6566) 13), (mkRat (-3766) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat 1834 13), (mkRat 1834 13), (mkRat (-966) 13)], ![400, 0, 0, 0, 0, -200, 0, 0, 0], coordinateRow111], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex56 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow131, coordinateRow100, coordinateRow101, coordinateRow123, coordinateRow112, coordinateRow103],
       ![coordinateRow104, coordinateRow105, coordinateRow132, coordinateRow133, coordinateRow125, coordinateRow110, coordinateRow134, coordinateRow113, coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex57 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow131, coordinateRow100, coordinateRow101, coordinateRow123, coordinateRow126, coordinateRow103],
       ![coordinateRow104, coordinateRow105, coordinateRow132, coordinateRow133, coordinateRow125, coordinateRow110, ![(mkRat (-2152) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 2648 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13)], coordinateRow119, coordinateRow111], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex58 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow131, coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow126, coordinateRow103],
       ![coordinateRow104, coordinateRow105, coordinateRow132, coordinateRow133, ![(mkRat (-2421) 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat (-621) 13)], coordinateRow110, ![(mkRat 3766 13), (mkRat 966 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat (-4634) 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat 966 13)], coordinateRow135, coordinateRow111], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex59 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow131, coordinateRow100, coordinateRow101, coordinateRow123, coordinateRow136, coordinateRow137],
       ![coordinateRow104, coordinateRow105, coordinateRow132, coordinateRow138, coordinateRow125, coordinateRow110, ![(mkRat 1048 13), (mkRat 2648 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13)], coordinateRow139, coordinateRow140], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex60 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow131, coordinateRow100, coordinateRow101, coordinateRow123, coordinateRow112, coordinateRow137],
       ![coordinateRow104, coordinateRow105, coordinateRow132, coordinateRow138, coordinateRow125, coordinateRow110, coordinateRow134, coordinateRow141, coordinateRow142], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex61 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow131, coordinateRow100, coordinateRow101, coordinateRow143, coordinateRow136, coordinateRow137],
       ![coordinateRow104, coordinateRow105, coordinateRow132, coordinateRow138, coordinateRow125, ![(mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13)], ![(mkRat (-1441) 13), (mkRat (-3641) 13), (mkRat 759 13), (mkRat (-1441) 13), (mkRat 759 13), (mkRat 759 13), (mkRat (-1441) 13), (mkRat 759 13), (mkRat 759 13)], ![(mkRat 1441 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat (-759) 13)], coordinateRow140], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex62 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow100, coordinateRow101, coordinateRow123, coordinateRow136, coordinateRow137],
       ![coordinateRow104, coordinateRow105, coordinateRow144, coordinateRow145, coordinateRow125, coordinateRow110, ![(mkRat 1048 13), (mkRat 2648 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-2152) 13), (mkRat (-2152) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13)], coordinateRow139, coordinateRow140], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex63 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow100, coordinateRow101, coordinateRow123, coordinateRow112, coordinateRow137],
       ![coordinateRow104, coordinateRow105, coordinateRow144, coordinateRow145, coordinateRow125, coordinateRow110, ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-2152) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13)], coordinateRow141, coordinateRow142], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex64 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow100, coordinateRow101, coordinateRow143, coordinateRow136, coordinateRow137],
       ![coordinateRow104, coordinateRow105, coordinateRow144, coordinateRow145, coordinateRow125, ![(mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-2152) 13), (mkRat (-2152) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13)], ![(mkRat (-1441) 13), (mkRat (-3641) 13), (mkRat 759 13), (mkRat (-1441) 13), (mkRat 2959 13), (mkRat 2959 13), (mkRat (-1441) 13), (mkRat (-1441) 13), (mkRat 759 13)], ![(mkRat 1441 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat (-2959) 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat (-759) 13)], coordinateRow140], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex65 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow143, coordinateRow136, coordinateRow137],
       ![coordinateRow104, coordinateRow105, coordinateRow144, coordinateRow146, ![(mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat 2152 13), (mkRat 2152 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat 552 13)], ![(mkRat 1179 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat (-4221) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat (-621) 13)], coordinateRow147, ![0, (mkRat (-2200) 13), (mkRat (-2200) 13), 0, (mkRat 2200 13), 0, 0, 0, 0], coordinateRow140], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex66 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow143, coordinateRow148, coordinateRow136, coordinateRow137],
       ![coordinateRow104, coordinateRow105, coordinateRow144, coordinateRow146, coordinateRow122, coordinateRow147, ![(mkRat (-1310) 13), (mkRat (-1310) 13), (mkRat (-1310) 13), (mkRat (-1310) 13), (mkRat 4690 13), (mkRat 690 13), (mkRat (-1310) 13), (mkRat (-1310) 13), (mkRat 690 13)], ![(mkRat 1441 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-2959) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat (-759) 13)], coordinateRow140], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex67 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow101, coordinateRow143, coordinateRow137],
       ![coordinateRow104, coordinateRow105, coordinateRow144, coordinateRow107, coordinateRow149, coordinateRow150, coordinateRow151, coordinateRow139, coordinateRow140], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow101, coordinateRow112, coordinateRow137],
       ![coordinateRow104, coordinateRow105, coordinateRow144, coordinateRow107, coordinateRow149, coordinateRow150, coordinateRow110, coordinateRow141, coordinateRow142], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow101, coordinateRow143, coordinateRow152, coordinateRow153],
       ![coordinateRow104, coordinateRow154, coordinateRow144, coordinateRow107, coordinateRow122, coordinateRow151, coordinateRow155, ![(mkRat 4573 13), (mkRat (-5627) 13), (mkRat 1173 13), (mkRat (-2227) 13), (mkRat 4573 13), (mkRat 1173 13), (mkRat (-2227) 13), (mkRat (-2227) 13), (mkRat 1173 13)], coordinateRow156], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow101, coordinateRow143, coordinateRow137, coordinateRow153],
       ![coordinateRow104, coordinateRow154, coordinateRow144, coordinateRow107, coordinateRow122, coordinateRow151, coordinateRow139, coordinateRow157, coordinateRow158], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow101, coordinateRow112, coordinateRow159, coordinateRow153],
       ![coordinateRow104, coordinateRow154, coordinateRow144, coordinateRow107, coordinateRow122, coordinateRow110, coordinateRow160, ![(mkRat 4842 13), (mkRat 8442 13), (mkRat 1242 13), (mkRat (-2358) 13), (mkRat (-2358) 13), (mkRat 1242 13), (mkRat (-2358) 13), (mkRat (-2358) 13), (mkRat 1242 13)], coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow101, coordinateRow112, coordinateRow137, coordinateRow153],
       ![coordinateRow104, coordinateRow154, coordinateRow144, coordinateRow107, coordinateRow122, coordinateRow110, coordinateRow141, ![(mkRat (-4035) 26), (mkRat (-7035) 26), (mkRat (-1035) 26), (mkRat 1965 26), (mkRat 1965 26), (mkRat (-1035) 26), (mkRat 1965 26), (mkRat 1965 26), (mkRat (-1035) 26)], coordinateRow158], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex73 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow143, coordinateRow148, coordinateRow162, coordinateRow153],
       ![coordinateRow104, coordinateRow154, coordinateRow144, coordinateRow146, coordinateRow122, coordinateRow147, ![(mkRat (-2690) 13), (mkRat 1310 13), (mkRat (-2690) 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat 1310 13), (mkRat (-690) 13)], ![(mkRat 4304 13), (mkRat (-5296) 13), (mkRat 1104 13), (mkRat (-2096) 13), (mkRat 4304 13), (mkRat 1104 13), (mkRat (-2096) 13), (mkRat (-2096) 13), (mkRat 1104 13)], coordinateRow156], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow143, coordinateRow148, coordinateRow137, coordinateRow153],
       ![coordinateRow104, coordinateRow154, coordinateRow144, coordinateRow146, coordinateRow122, coordinateRow147, ![0, (mkRat (-2000) 13), (mkRat (-2000) 13), 0, (mkRat 2000 13), 0, 0, 0, 0], coordinateRow157, coordinateRow158], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow143, coordinateRow162, coordinateRow152, coordinateRow153],
       ![coordinateRow104, coordinateRow154, coordinateRow144, coordinateRow146, coordinateRow122, coordinateRow155, coordinateRow163, ![(mkRat 4573 13), (mkRat (-2227) 13), (mkRat 4573 13), (mkRat (-2227) 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat (-2227) 13), (mkRat (-2227) 13), (mkRat 1173 13)], coordinateRow156], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow101, coordinateRow112, coordinateRow118, coordinateRow159],
       ![coordinateRow104, coordinateRow154, coordinateRow106, coordinateRow107, coordinateRow122, coordinateRow110, coordinateRow160, coordinateRow164, ![(mkRat (-2358) 13), (mkRat 1242 13), (mkRat 1242 13), (mkRat (-2358) 13), (mkRat 4842 13), (mkRat 1242 13), (mkRat (-2358) 13), (mkRat (-2358) 13), (mkRat 1242 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex77 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow101, coordinateRow165, coordinateRow152, coordinateRow153],
       ![coordinateRow166, coordinateRow154, coordinateRow144, coordinateRow107, coordinateRow122, coordinateRow151, coordinateRow167, ![0, (mkRat (-6800) 13), 0, 0, (mkRat 3400 13), 0, 0, 0, 0], coordinateRow156], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex78 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow101, coordinateRow165, coordinateRow159, coordinateRow153],
       ![coordinateRow166, coordinateRow154, coordinateRow144, coordinateRow107, coordinateRow122, coordinateRow110, coordinateRow167, ![0, (mkRat 7200 13), 0, 0, (mkRat (-3600) 13), 0, 0, 0, 0], coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex79 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow165, coordinateRow162, coordinateRow152, coordinateRow153],
       ![coordinateRow166, coordinateRow154, coordinateRow144, coordinateRow146, coordinateRow122, coordinateRow167, coordinateRow163, ![0, (mkRat (-3400) 13), (mkRat 3400 13), 0, 0, 0, 0, 0, 0], coordinateRow156], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex80 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow101, coordinateRow165, coordinateRow168, coordinateRow118],
       ![coordinateRow166, coordinateRow154, coordinateRow106, coordinateRow107, coordinateRow122, coordinateRow110, ![(mkRat (-1834) 13), (mkRat 966 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 3766 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat (-1834) 13), (mkRat 966 13)], ![(mkRat 4800 13), 0, 0, 0, (mkRat (-2400) 13), 0, 0, 0, 0], coordinateRow169], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex81 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow101, coordinateRow165, coordinateRow118, coordinateRow159],
       ![coordinateRow166, coordinateRow154, coordinateRow106, coordinateRow107, coordinateRow122, coordinateRow110, coordinateRow167, coordinateRow164, ![(mkRat (-7200) 13), 0, 0, 0, (mkRat 3600 13), 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 9-atom cover, part 24. -/
noncomputable def quadratureSimplex82 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow101, coordinateRow115, coordinateRow168, coordinateRow118],
       ![coordinateRow166, coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow149, coordinateRow110, ![131, -69, -69, 131, -269, -69, 131, 131, -69], coordinateRow170, coordinateRow169], 0, []⟩

end LeanGoldbach.CubeRootNinePolytopePart24
