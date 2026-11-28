/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootEightPolytopePart14

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 14 (vector 0). -/
def coordinateRow0 : Fin 8 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 173 1400), (mkRat 31 175), (mkRat 31 140), (mkRat 359 1400)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 14 (vector 1). -/
def coordinateRow1 : Fin 8 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 207 1600), (mkRat 289 1600), (mkRat 69 320), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 14 (vector 2). -/
def coordinateRow2 : Fin 8 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 97 1200), (mkRat 19 150), (mkRat 69 400), (mkRat 131 600), (mkRat 317 1200)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 14 (vector 3). -/
def coordinateRow3 : Fin 8 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 89 1800), (mkRat 19 225), (mkRat 19 150), (mkRat 317 1800), (mkRat 131 600), (mkRat 469 1800)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 14 (vector 4). -/
def coordinateRow4 : Fin 8 → ℚ := ![(mkRat 59 1500), (mkRat 131 3000), (mkRat 131 3000), (mkRat 131 1500), (mkRat 131 1000), (mkRat 131 750), (mkRat 131 600), (mkRat 131 500)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 14 (vector 5). -/
def coordinateRow5 : Fin 8 → ℚ := ![(mkRat 97 2400), (mkRat 11 240), (mkRat 11 240), (mkRat 69 800), (mkRat 19 150), (mkRat 427 2400), (mkRat 131 600), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 14 (vector 6). -/
def coordinateRow6 : Fin 8 → ℚ := ![(mkRat 9 220), (mkRat 103 2200), (mkRat 103 2200), (mkRat 193 2200), (mkRat 283 2200), (mkRat 193 1100), (mkRat 119 550), (mkRat 283 1100)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 14 (vector 7). -/
def coordinateRow7 : Fin 8 → ℚ := ![(mkRat 97 2400), (mkRat 11 240), (mkRat 11 240), (mkRat 69 800), (mkRat 317 2400), (mkRat 69 400), (mkRat 131 600), (mkRat 207 800)]
/-- Rational coefficient vector 8 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow8 : Fin 8 → ℚ := ![(mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 9 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow9 : Fin 8 → ℚ := ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 10 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow10 : Fin 8 → ℚ := ![(mkRat 786 13), (mkRat 786 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat (-414) 13), (mkRat 786 13)]
/-- Rational coefficient vector 11 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow11 : Fin 8 → ℚ := ![0, (mkRat (-1800) 13), (mkRat 1800 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 12 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow12 : Fin 8 → ℚ := ![(mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat 1965 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat 1965 13)]
/-- Rational coefficient vector 13 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow13 : Fin 8 → ℚ := ![0, 0, 0, (mkRat (-2400) 13), (mkRat 2400 13), 0, (mkRat 2400 13), (mkRat (-2400) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 14 (vector 14). -/
def coordinateRow14 : Fin 8 → ℚ := ![(mkRat 1 25), (mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 13 100), (mkRat 7 40), (mkRat 11 50), (mkRat 13 50)]
/-- Rational coefficient vector 15 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow15 : Fin 8 → ℚ := ![-131, -131, -131, -331, 69, 69, 269, -131]
/-- Rational coefficient vector 16 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow16 : Fin 8 → ℚ := ![(mkRat 1572 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 14 (vector 17). -/
def coordinateRow17 : Fin 8 → ℚ := ![(mkRat 111 2800), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 93 700), (mkRat 69 400), (mkRat 607 2800), (mkRat 731 2800)]
/-- Rational coefficient vector 18 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow18 : Fin 8 → ℚ := ![(mkRat (-4965) 13), (mkRat 1035 13), (mkRat (-1965) 13), (mkRat (-1965) 13), (mkRat (-1965) 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13)]
/-- Rational coefficient vector 19 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow19 : Fin 8 → ℚ := ![(mkRat 3668 13), (mkRat (-1932) 13), (mkRat 868 13), (mkRat 3668 13), (mkRat 868 13), (mkRat (-1932) 13), (mkRat (-1932) 13), (mkRat 868 13)]
/-- Rational coefficient vector 20 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow20 : Fin 8 → ℚ := ![(mkRat (-1441) 13), (mkRat 2959 13), (mkRat 759 13), (mkRat 759 13), (mkRat (-1441) 13), (mkRat 759 13), (mkRat (-1441) 13), (mkRat 759 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 14 (vector 21). -/
def coordinateRow21 : Fin 8 → ℚ := ![(mkRat 1 25), (mkRat 9 200), (mkRat 9 200), (mkRat 9 100), (mkRat 13 100), (mkRat 7 40), (mkRat 43 200), (mkRat 13 50)]
/-- Rational coefficient vector 22 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow22 : Fin 8 → ℚ := ![(mkRat 3668 13), (mkRat (-1932) 13), (mkRat 868 13), (mkRat 868 13), (mkRat 3668 13), (mkRat (-1932) 13), (mkRat 868 13), (mkRat (-1932) 13)]
/-- Rational coefficient vector 23 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow23 : Fin 8 → ℚ := ![(mkRat (-1441) 13), (mkRat 2959 13), (mkRat 759 13), (mkRat (-1441) 13), (mkRat 759 13), (mkRat 759 13), (mkRat 759 13), (mkRat (-1441) 13)]
/-- Rational coefficient vector 24 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow24 : Fin 8 → ℚ := ![0, 0, 0, 200, -200, 0, -200, 200]
/-- Rational coefficient vector 25 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow25 : Fin 8 → ℚ := ![(mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat (-1035) 13), (mkRat 1965 13), (mkRat (-1035) 13), (mkRat 1965 13), (mkRat (-1035) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 14 (vector 26). -/
def coordinateRow26 : Fin 8 → ℚ := ![(mkRat 111 2800), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 359 2800), (mkRat 31 175), (mkRat 607 2800), (mkRat 731 2800)]
/-- Rational coefficient vector 27 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow27 : Fin 8 → ℚ := ![(mkRat (-1572) 13), (mkRat 3228 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat 828 13), (mkRat 828 13), (mkRat 828 13), (mkRat (-1572) 13)]
/-- Rational coefficient vector 28 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow28 : Fin 8 → ℚ := ![131, 131, 131, 131, 131, -69, -69, -69]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 14 (vector 29). -/
def coordinateRow29 : Fin 8 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 41 800), (mkRat 69 800), (mkRat 207 1600), (mkRat 69 400), (mkRat 69 320), (mkRat 207 800)]
/-- Rational coefficient vector 30 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow30 : Fin 8 → ℚ := ![(mkRat (-2979) 13), (mkRat (-1179) 13), (mkRat 621 13), (mkRat (-1179) 13), (mkRat (-1179) 13), (mkRat 621 13), (mkRat 621 13), (mkRat 621 13)]
/-- Rational coefficient vector 31 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow31 : Fin 8 → ℚ := ![(mkRat 2648 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 32 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow32 : Fin 8 → ℚ := ![(mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13)]
/-- Rational coefficient vector 33 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow33 : Fin 8 → ℚ := ![(mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 14 (vector 34). -/
def coordinateRow34 : Fin 8 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 6 125), (mkRat 179 2000), (mkRat 131 1000), (mkRat 69 400), (mkRat 107 500), (mkRat 131 500)]
/-- Rational coefficient vector 35 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow35 : Fin 8 → ℚ := ![(mkRat 1600 13), (mkRat 1600 13), (mkRat 1600 13), 0, (mkRat 1600 13), 0, 0, (mkRat (-1600) 13)]
/-- Rational coefficient vector 36 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow36 : Fin 8 → ℚ := ![(mkRat 1310 13), (mkRat (-2690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13)]
/-- Rational coefficient vector 37 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow37 : Fin 8 → ℚ := ![-131, 269, 69, 69, -131, 69, -131, 69]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 14 (vector 38). -/
def coordinateRow38 : Fin 8 → ℚ := ![(mkRat 9 220), (mkRat 9 220), (mkRat 103 2200), (mkRat 193 2200), (mkRat 283 2200), (mkRat 193 1100), (mkRat 119 550), (mkRat 579 2200)]
/-- Rational coefficient vector 39 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow39 : Fin 8 → ℚ := ![(mkRat (-1179) 13), (mkRat 621 13), (mkRat 2421 13), (mkRat (-1179) 13), (mkRat 621 13), (mkRat 621 13), (mkRat 621 13), (mkRat (-1179) 13)]
/-- Rational coefficient vector 40 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow40 : Fin 8 → ℚ := ![(mkRat 1441 13), (mkRat (-2959) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat 1441 13)]
/-- Rational coefficient vector 41 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow41 : Fin 8 → ℚ := ![(mkRat (-3668) 13), (mkRat 1932 13), (mkRat (-868) 13), (mkRat (-868) 13), (mkRat (-3668) 13), (mkRat 1932 13), (mkRat (-868) 13), (mkRat 1932 13)]
/-- Rational coefficient vector 42 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow42 : Fin 8 → ℚ := ![(mkRat (-2200) 13), (mkRat (-2200) 13), (mkRat (-2200) 13), 0, (mkRat (-2200) 13), 0, 0, (mkRat 2200 13)]
/-- Rational coefficient vector 43 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow43 : Fin 8 → ℚ := ![(mkRat 3310 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat 1310 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 14 (vector 44). -/
def coordinateRow44 : Fin 8 → ℚ := ![(mkRat 6 125), (mkRat 6 125), (mkRat 6 125), (mkRat 83 1000), (mkRat 131 1000), (mkRat 83 500), (mkRat 107 500), (mkRat 131 500)]
/-- Rational coefficient vector 45 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow45 : Fin 8 → ℚ := ![(mkRat (-1200) 13), 0, 0, (mkRat (-1200) 13), (mkRat (-1200) 13), 0, 0, (mkRat 1200 13)]
/-- Rational coefficient vector 46 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow46 : Fin 8 → ℚ := ![(mkRat 1655 13), (mkRat 655 13), (mkRat (-345) 13), (mkRat 655 13), (mkRat 655 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat (-345) 13)]
/-- Rational coefficient vector 47 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow47 : Fin 8 → ℚ := ![0, (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 48 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow48 : Fin 8 → ℚ := ![(mkRat (-1048) 13), (mkRat 552 13), (mkRat 2152 13), (mkRat (-1048) 13), (mkRat 552 13), (mkRat 552 13), (mkRat 552 13), (mkRat (-1048) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 14 (vector 49). -/
def coordinateRow49 : Fin 8 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 93 700), (mkRat 47 280), (mkRat 297 1400), (mkRat 93 350)]
/-- Rational coefficient vector 50 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow50 : Fin 8 → ℚ := ![(mkRat 1000 13), (mkRat 1000 13), (mkRat 1000 13), 0, (mkRat 1000 13), 0, 0, (mkRat (-1000) 13)]
/-- Rational coefficient vector 51 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow51 : Fin 8 → ℚ := ![(mkRat 917 13), (mkRat (-483) 13), (mkRat (-1883) 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13)]
/-- Rational coefficient vector 52 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow52 : Fin 8 → ℚ := ![0, (mkRat (-2000) 13), (mkRat 2000 13), 0, 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 14 (vector 53). -/
def coordinateRow53 : Fin 8 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 207 1600), (mkRat 69 400), (mkRat 69 320), (mkRat 427 1600)]
/-- Rational coefficient vector 54 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow54 : Fin 8 → ℚ := ![0, (mkRat 1200 13), (mkRat 1200 13), (mkRat (-1200) 13), 0, 0, 0, 0]
/-- Rational coefficient vector 55 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow55 : Fin 8 → ℚ := ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat (-2152) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13)]
/-- Rational coefficient vector 56 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow56 : Fin 8 → ℚ := ![0, (mkRat (-2200) 13), (mkRat 2200 13), 0, 0, 0, 0, 0]
/-- Rational coefficient vector 57 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow57 : Fin 8 → ℚ := ![(mkRat (-3641) 13), (mkRat (-1441) 13), (mkRat 759 13), (mkRat (-1441) 13), (mkRat (-1441) 13), (mkRat 759 13), (mkRat 759 13), (mkRat 759 13)]
/-- Rational coefficient vector 58 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow58 : Fin 8 → ℚ := ![(mkRat (-1600) 13), (mkRat (-1600) 13), (mkRat (-1600) 13), 0, (mkRat (-1600) 13), 0, 0, (mkRat 1600 13)]
/-- Rational coefficient vector 59 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow59 : Fin 8 → ℚ := ![(mkRat 2317 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 14 (vector 60). -/
def coordinateRow60 : Fin 8 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 19 225), (mkRat 241 1800), (mkRat 317 1800), (mkRat 131 600), (mkRat 469 1800)]
/-- Rational coefficient vector 61 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow61 : Fin 8 → ℚ := ![0, (mkRat 1600 13), 0, 0, 0, (mkRat 1600 13), (mkRat (-1600) 13), 0]
/-- Rational coefficient vector 62 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow62 : Fin 8 → ℚ := ![(mkRat 1179 13), (mkRat (-2421) 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat (-621) 13)]
/-- Rational coefficient vector 63 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow63 : Fin 8 → ℚ := ![(mkRat 1834 13), (mkRat 1834 13), (mkRat 1834 13), (mkRat 1834 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13)]
/-- Rational coefficient vector 64 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow64 : Fin 8 → ℚ := ![(mkRat (-2800) 13), (mkRat 2800 13), 0, 0, 0, 0, 0, 0]
/-- Rational coefficient vector 65 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow65 : Fin 8 → ℚ := ![-262, 138, -62, -262, -62, 138, 138, -62]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 14 (vector 66). -/
def coordinateRow66 : Fin 8 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 11 80), (mkRat 69 400), (mkRat 69 320), (mkRat 207 800)]
/-- Rational coefficient vector 67 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow67 : Fin 8 → ℚ := ![(mkRat (-621) 13), (mkRat (-2421) 13), (mkRat (-621) 13), (mkRat (-2421) 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat 1179 13)]
/-- Rational coefficient vector 68 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow68 : Fin 8 → ℚ := ![(mkRat 1600 13), 0, 0, (mkRat 1600 13), (mkRat 1600 13), 0, 0, (mkRat (-1600) 13)]
/-- Rational coefficient vector 69 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow69 : Fin 8 → ℚ := ![(mkRat 655 13), (mkRat 655 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat (-345) 13), (mkRat 655 13)]
/-- Rational coefficient vector 70 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow70 : Fin 8 → ℚ := ![0, (mkRat 1000 13), (mkRat 1000 13), (mkRat (-1000) 13), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 14 (vector 71). -/
def coordinateRow71 : Fin 8 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 93 700), (mkRat 31 175), (mkRat 297 1400), (mkRat 359 1400)]
/-- Rational coefficient vector 72 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow72 : Fin 8 → ℚ := ![(mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-2152) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13)]
/-- Rational coefficient vector 73 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow73 : Fin 8 → ℚ := ![(mkRat 1400 13), 0, 0, (mkRat 1400 13), (mkRat 1400 13), 0, 0, (mkRat (-1400) 13)]
/-- Rational coefficient vector 74 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow74 : Fin 8 → ℚ := ![(mkRat 483 13), (mkRat 1883 13), (mkRat 483 13), (mkRat 1883 13), (mkRat 483 13), (mkRat 483 13), (mkRat (-917) 13), (mkRat (-917) 13)]
/-- Rational coefficient vector 75 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow75 : Fin 8 → ℚ := ![(mkRat 1048 13), (mkRat (-2152) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 14 (vector 76). -/
def coordinateRow76 : Fin 8 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 69 800), (mkRat 207 1600), (mkRat 69 400), (mkRat 179 800), (mkRat 207 800)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 14 (vector 77). -/
def coordinateRow77 : Fin 8 → ℚ := ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 83 2000), (mkRat 179 2000), (mkRat 131 1000), (mkRat 69 400), (mkRat 441 2000), (mkRat 131 500)]
/-- Rational coefficient vector 78 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow78 : Fin 8 → ℚ := ![(mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 79 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow79 : Fin 8 → ℚ := ![(mkRat 1179 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat (-621) 13)]
/-- Rational coefficient vector 80 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow80 : Fin 8 → ℚ := ![(mkRat (-1048) 13), (mkRat 552 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat 2152 13), (mkRat (-1048) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 14 (vector 81). -/
def coordinateRow81 : Fin 8 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 11 120), (mkRat 241 1800), (mkRat 38 225), (mkRat 131 600), (mkRat 469 1800)]
/-- Rational coefficient vector 82 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow82 : Fin 8 → ℚ := ![(mkRat 2979 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat (-621) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 14 (vector 83). -/
def coordinateRow83 : Fin 8 → ℚ := ![(mkRat 31 700), (mkRat 31 700), (mkRat 31 700), (mkRat 31 350), (mkRat 93 700), (mkRat 47 280), (mkRat 31 140), (mkRat 359 1400)]
/-- Rational coefficient vector 84 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow84 : Fin 8 → ℚ := ![(mkRat (-2648) 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat 2152 13), (mkRat 552 13)]
/-- Rational coefficient vector 85 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow85 : Fin 8 → ℚ := ![(mkRat 1400 13), (mkRat 1400 13), (mkRat 1400 13), 0, (mkRat 1400 13), 0, 0, (mkRat (-1400) 13)]
/-- Rational coefficient vector 86 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow86 : Fin 8 → ℚ := ![(mkRat 1179 13), (mkRat (-2421) 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat (-621) 13), (mkRat 1179 13)]
/-- Rational coefficient vector 87 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow87 : Fin 8 → ℚ := ![0, (mkRat (-1600) 13), 0, 0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0]
/-- Rational coefficient vector 88 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow88 : Fin 8 → ℚ := ![(mkRat (-1179) 13), (mkRat (-1179) 13), (mkRat 2421 13), (mkRat (-1179) 13), (mkRat 621 13), (mkRat (-1179) 13), (mkRat 2421 13), (mkRat (-1179) 13)]
/-- Rational coefficient vector 89 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow89 : Fin 8 → ℚ := ![(mkRat 1441 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-2959) 13), (mkRat 1441 13)]
/-- Rational coefficient vector 90 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow90 : Fin 8 → ℚ := ![0, (mkRat (-2000) 13), 0, 0, 0, (mkRat (-2000) 13), (mkRat 2000 13), 0]
/-- Rational coefficient vector 91 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow91 : Fin 8 → ℚ := ![(mkRat (-3310) 13), (mkRat (-1310) 13), (mkRat (-1310) 13), (mkRat (-1310) 13), (mkRat (-1310) 13), (mkRat (-1310) 13), (mkRat 2690 13), (mkRat 690 13)]
/-- Rational coefficient vector 92 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow92 : Fin 8 → ℚ := ![(mkRat 3310 13), (mkRat 1310 13), (mkRat 1310 13), (mkRat 1310 13), (mkRat 1310 13), (mkRat 1310 13), (mkRat (-2690) 13), (mkRat (-690) 13)]
/-- Rational coefficient vector 93 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow93 : Fin 8 → ℚ := ![0, (mkRat (-1800) 13), 0, 0, 0, (mkRat (-1800) 13), (mkRat 1800 13), 0]
/-- Rational coefficient vector 94 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow94 : Fin 8 → ℚ := ![(mkRat (-2979) 13), (mkRat (-2979) 13), (mkRat 621 13), (mkRat (-1179) 13), (mkRat (-1179) 13), (mkRat (-1179) 13), (mkRat 2421 13), (mkRat 621 13)]
/-- Rational coefficient vector 95 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow95 : Fin 8 → ℚ := ![(mkRat 2648 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-2152) 13), (mkRat (-552) 13)]
/-- Rational coefficient vector 96 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow96 : Fin 8 → ℚ := ![(mkRat (-917) 13), (mkRat 483 13), (mkRat 483 13), (mkRat (-917) 13), (mkRat 483 13), (mkRat (-917) 13), (mkRat 1883 13), (mkRat (-917) 13)]
/-- Rational coefficient vector 97 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow97 : Fin 8 → ℚ := ![0, (mkRat (-1400) 13), 0, 0, 0, (mkRat (-1400) 13), (mkRat 1400 13), 0]
/-- Rational coefficient vector 98 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow98 : Fin 8 → ℚ := ![(mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-2690) 13), (mkRat 1310 13)]
/-- Rational coefficient vector 99 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow99 : Fin 8 → ℚ := ![0, 0, (mkRat 1200 13), (mkRat (-1200) 13), 0, (mkRat (-1200) 13), (mkRat 1200 13), 0]
/-- Rational coefficient vector 100 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow100 : Fin 8 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat (-2152) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-2152) 13), (mkRat 1048 13)]
/-- Rational coefficient vector 101 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow101 : Fin 8 → ℚ := ![(mkRat (-1200) 13), (mkRat (-1200) 13), 0, (mkRat (-1200) 13), (mkRat (-1200) 13), (mkRat (-1200) 13), (mkRat 1200 13), (mkRat 1200 13)]
/-- Rational coefficient vector 102 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow102 : Fin 8 → ℚ := ![(mkRat 1655 13), (mkRat 1655 13), (mkRat (-345) 13), (mkRat 655 13), (mkRat 655 13), (mkRat 655 13), (mkRat (-1345) 13), (mkRat (-345) 13)]
/-- Rational coefficient vector 103 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow103 : Fin 8 → ℚ := ![(mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat 2152 13), (mkRat (-1048) 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat 2152 13), (mkRat (-1048) 13)]
/-- Rational coefficient vector 104 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow104 : Fin 8 → ℚ := ![(mkRat 917 13), (mkRat 917 13), (mkRat (-1883) 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-1883) 13), (mkRat 917 13)]
/-- Rational coefficient vector 105 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow105 : Fin 8 → ℚ := ![(mkRat 1600 13), (mkRat 1600 13), 0, (mkRat 1600 13), (mkRat 1600 13), (mkRat 1600 13), (mkRat (-1600) 13), (mkRat (-1600) 13)]
/-- Rational coefficient vector 106 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow106 : Fin 8 → ℚ := ![0, 0, (mkRat 1000 13), (mkRat (-1000) 13), 0, (mkRat (-1000) 13), (mkRat 1000 13), 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 14 (vector 107). -/
def coordinateRow107 : Fin 8 → ℚ := ![(mkRat 19 450), (mkRat 19 450), (mkRat 19 450), (mkRat 11 120), (mkRat 19 150), (mkRat 317 1800), (mkRat 131 600), (mkRat 469 1800)]
/-- Rational coefficient vector 108 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow108 : Fin 8 → ℚ := ![(mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 109 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow109 : Fin 8 → ℚ := ![(mkRat (-1179) 13), (mkRat 621 13), (mkRat (-1179) 13), (mkRat 2421 13), (mkRat (-1179) 13), (mkRat 621 13), (mkRat (-1179) 13), (mkRat 621 13)]
/-- Rational coefficient vector 110 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow110 : Fin 8 → ℚ := ![(mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13)]
/-- Rational coefficient vector 111 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow111 : Fin 8 → ℚ := ![0, (mkRat (-1800) 13), (mkRat (-1800) 13), (mkRat 1800 13), 0, 0, 0, 0]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 14 (vector 112). -/
def coordinateRow112 : Fin 8 → ℚ := ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 151 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 69 320), (mkRat 207 800)]
/-- Rational coefficient vector 113 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow113 : Fin 8 → ℚ := ![(mkRat (-1800) 13), (mkRat (-1800) 13), (mkRat (-1800) 13), 0, (mkRat (-1800) 13), 0, 0, (mkRat 1800 13)]
/-- Rational coefficient vector 114 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow114 : Fin 8 → ℚ := ![(mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13)]
/-- Rational coefficient vector 115 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow115 : Fin 8 → ℚ := ![0, 0, (mkRat (-1600) 13), (mkRat 1600 13), 0, (mkRat 1600 13), (mkRat (-1600) 13), 0]
/-- Rational coefficient vector 116 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow116 : Fin 8 → ℚ := ![(mkRat 1179 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat (-2421) 13), (mkRat 1179 13), (mkRat (-621) 13), (mkRat 1179 13), (mkRat (-621) 13)]
/-- Rational coefficient vector 117 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow117 : Fin 8 → ℚ := ![(mkRat (-552) 13), (mkRat (-2152) 13), (mkRat (-2152) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13)]
/-- Rational coefficient vector 118 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow118 : Fin 8 → ℚ := ![(mkRat (-1048) 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat 2152 13), (mkRat (-1048) 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat 552 13)]
/-- Rational coefficient vector 119 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow119 : Fin 8 → ℚ := ![0, (mkRat (-1600) 13), (mkRat (-1600) 13), (mkRat 1600 13), 0, 0, 0, 0]
/-- Rational coefficient vector 120 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow120 : Fin 8 → ℚ := ![(mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-2152) 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat (-552) 13)]
/-- Positive exponent coordinates shared by simplex vertices in the 8-atom cover, part 14 (vector 121). -/
def coordinateRow121 : Fin 8 → ℚ := ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 11 120), (mkRat 19 150), (mkRat 69 400), (mkRat 131 600), (mkRat 19 75)]
/-- Rational coefficient vector 122 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow122 : Fin 8 → ℚ := ![(mkRat 434 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 434 13), (mkRat 434 13), (mkRat 434 13)]
/-- Rational coefficient vector 123 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow123 : Fin 8 → ℚ := ![(mkRat 414 13), (mkRat 414 13), (mkRat 414 13), (mkRat 1614 13), (mkRat 414 13), (mkRat (-786) 13), (mkRat 414 13), (mkRat (-786) 13)]
/-- Rational coefficient vector 124 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow124 : Fin 8 → ℚ := ![(mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13)]
/-- Rational coefficient vector 125 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow125 : Fin 8 → ℚ := ![0, (mkRat 1400 13), 0, 0, 0, (mkRat 1400 13), (mkRat (-1400) 13), 0]
/-- Rational coefficient vector 126 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow126 : Fin 8 → ℚ := ![(mkRat 414 13), (mkRat 1614 13), (mkRat 414 13), (mkRat 1614 13), (mkRat 414 13), (mkRat 414 13), (mkRat (-786) 13), (mkRat (-786) 13)]
/-- Rational coefficient vector 127 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow127 : Fin 8 → ℚ := ![(mkRat 414 13), (mkRat 1614 13), (mkRat 1614 13), (mkRat 414 13), (mkRat 414 13), (mkRat (-786) 13), (mkRat 414 13), (mkRat (-786) 13)]
/-- Rational coefficient vector 128 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow128 : Fin 8 → ℚ := ![131, -269, -69, -69, 131, -69, 131, -69]
/-- Rational coefficient vector 129 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow129 : Fin 8 → ℚ := ![331, -69, 131, 131, 131, -69, -69, -69]
/-- Rational coefficient vector 130 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow130 : Fin 8 → ℚ := ![131, -69, 31, 131, 31, -69, -69, 31]
/-- Rational coefficient vector 131 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow131 : Fin 8 → ℚ := ![1, 0, 0, 1, 1, 0, 0, -1]
/-- Rational coefficient vector 132 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow132 : Fin 8 → ℚ := ![331, 131, -69, 131, 131, -69, -69, -69]
/-- Rational coefficient vector 133 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow133 : Fin 8 → ℚ := ![69, 69, 69, 269, 69, -131, 69, -131]
/-- Rational coefficient vector 134 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow134 : Fin 8 → ℚ := ![-131, 69, -31, -31, -131, 69, -31, 69]
/-- Rational coefficient vector 135 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow135 : Fin 8 → ℚ := ![0, -1, 0, 0, 0, -1, 1, 0]
/-- Rational coefficient vector 136 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow136 : Fin 8 → ℚ := ![69, 269, 69, 269, 69, 69, -131, -131]
/-- Rational coefficient vector 137 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow137 : Fin 8 → ℚ := ![331, 131, 131, 131, 131, 131, -269, -69]
/-- Rational coefficient vector 138 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow138 : Fin 8 → ℚ := ![1, 1, 0, 1, 1, 1, -1, -1]
/-- Rational coefficient vector 139 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow139 : Fin 8 → ℚ := ![331, 331, -69, 131, 131, 131, -269, -69]
/-- Rational coefficient vector 140 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow140 : Fin 8 → ℚ := ![-1, -1, -1, 0, -1, 0, 0, 1]
/-- Rational coefficient vector 141 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow141 : Fin 8 → ℚ := ![131, -69, -69, 131, -69, 131, -269, 131]
/-- Rational coefficient vector 142 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow142 : Fin 8 → ℚ := ![131, 131, -269, 131, -69, 131, -269, 131]
/-- Rational coefficient vector 143 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow143 : Fin 8 → ℚ := ![0, -1, -1, 1, 0, 0, 0, 0]
/-- Rational coefficient vector 144 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow144 : Fin 8 → ℚ := ![0, 0, -1, 1, 0, 1, -1, 0]
/-- Rational coefficient vector 145 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow145 : Fin 8 → ℚ := ![69, 269, 269, 69, 69, -131, 69, -131]
/-- Rational coefficient vector 146 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow146 : Fin 8 → ℚ := ![131, -69, 131, -269, 131, -69, 131, -69]
/-- Rational coefficient vector 147 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow147 : Fin 8 → ℚ := ![331, 131, 331, -69, 131, -69, -69, -69]
/-- Rational coefficient vector 148 for linear forms on the atom exponents in the 8-atom cover, part 14. -/
def coordinateRow148 : Fin 8 → ℚ := ![331, 331, 131, -69, 131, -69, -69, -69]
/-- Vertices, barycentric forms and quadrature subdivision of simplex 0 in the 8-atom cover, part 14. -/
def quadratureSimplex0 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, ![(mkRat (-3144) 13), (mkRat 1656 13), (mkRat (-744) 13), (mkRat (-3144) 13), (mkRat (-744) 13), (mkRat 1656 13), (mkRat 1656 13), (mkRat (-744) 13)], ![(mkRat 1441 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat 3641 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-2959) 13), (mkRat 1441 13)], coordinateRow13], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 1 in the 8-atom cover, part 14. -/
def quadratureSimplex1 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow14, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow12, ![(mkRat (-1572) 13), (mkRat 3228 13), (mkRat 828 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat 828 13)], coordinateRow15, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 2 in the 8-atom cover, part 14. -/
def quadratureSimplex2 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow17, coordinateRow6, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow18, coordinateRow19, coordinateRow20, coordinateRow13], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 3 in the 8-atom cover, part 14. -/
def quadratureSimplex3 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow17, coordinateRow6, coordinateRow21],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow18, coordinateRow22, coordinateRow23, coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 4 in the 8-atom cover, part 14. -/
def quadratureSimplex4 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow6, coordinateRow21],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow25, ![(mkRat (-3144) 13), (mkRat 1656 13), (mkRat (-744) 13), (mkRat (-744) 13), (mkRat (-3144) 13), (mkRat 1656 13), (mkRat (-744) 13), (mkRat 1656 13)], ![(mkRat 1441 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat (-759) 13), (mkRat 3641 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat (-2959) 13)], coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 5 in the 8-atom cover, part 14. -/
def quadratureSimplex5 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow26, coordinateRow21],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow11, coordinateRow25, coordinateRow27, ![(mkRat (-1834) 13), (mkRat (-1834) 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat (-4634) 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 3766 13)], coordinateRow28], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 6 in the 8-atom cover, part 14. -/
def quadratureSimplex6 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow29, coordinateRow17, coordinateRow6, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow30, coordinateRow31, coordinateRow32, coordinateRow20, coordinateRow13], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 7 in the 8-atom cover, part 14. -/
def quadratureSimplex7 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow29, coordinateRow17, coordinateRow6, coordinateRow21],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow30, coordinateRow31, coordinateRow33, coordinateRow23, coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 8 in the 8-atom cover, part 14. -/
def quadratureSimplex8 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow29, coordinateRow34, coordinateRow17, coordinateRow21],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow30, coordinateRow35, coordinateRow36, coordinateRow33, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 9 in the 8-atom cover, part 14. -/
def quadratureSimplex9 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow38, coordinateRow4, coordinateRow17, coordinateRow21],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow39, coordinateRow40, coordinateRow18, coordinateRow22, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 8-atom cover, part 14. -/
def quadratureSimplex10 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow38, coordinateRow4, coordinateRow26, coordinateRow21],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow39, coordinateRow40, coordinateRow25, coordinateRow41, coordinateRow28], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 8-atom cover, part 14. -/
def quadratureSimplex11 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow38, coordinateRow34, coordinateRow17, coordinateRow21],
       ![coordinateRow8, coordinateRow9, coordinateRow10, coordinateRow39, coordinateRow42, coordinateRow43, coordinateRow33, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 8-atom cover, part 14. -/
def quadratureSimplex12 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow44, coordinateRow29, coordinateRow17, coordinateRow6, coordinateRow7],
       ![coordinateRow8, coordinateRow9, coordinateRow45, coordinateRow46, coordinateRow47, coordinateRow32, coordinateRow20, coordinateRow13], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 8-atom cover, part 14. -/
def quadratureSimplex13 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow44, coordinateRow29, coordinateRow17, coordinateRow6, coordinateRow21],
       ![coordinateRow8, coordinateRow9, coordinateRow45, coordinateRow46, coordinateRow47, coordinateRow33, coordinateRow23, coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 8-atom cover, part 14. -/
def quadratureSimplex14 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow44, coordinateRow29, coordinateRow34, coordinateRow17, coordinateRow21],
       ![coordinateRow8, coordinateRow9, coordinateRow45, coordinateRow46, coordinateRow48, coordinateRow36, coordinateRow33, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 8-atom cover, part 14. -/
def quadratureSimplex15 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow44, coordinateRow49, coordinateRow34, coordinateRow17, coordinateRow21],
       ![coordinateRow8, coordinateRow9, coordinateRow45, coordinateRow50, coordinateRow51, coordinateRow52, coordinateRow33, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 8-atom cover, part 14. -/
def quadratureSimplex16 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow53, coordinateRow38, coordinateRow4, coordinateRow17, coordinateRow21],
       ![coordinateRow8, coordinateRow9, coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow18, coordinateRow22, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 8-atom cover, part 14. -/
def quadratureSimplex17 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow53, coordinateRow38, coordinateRow4, coordinateRow26, coordinateRow21],
       ![coordinateRow8, coordinateRow9, coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow25, coordinateRow41, coordinateRow28], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 8-atom cover, part 14. -/
def quadratureSimplex18 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow53, coordinateRow38, coordinateRow34, coordinateRow17, coordinateRow21],
       ![coordinateRow8, coordinateRow9, coordinateRow54, coordinateRow55, coordinateRow57, coordinateRow43, coordinateRow33, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 8-atom cover, part 14. -/
def quadratureSimplex19 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow53, coordinateRow49, coordinateRow34, coordinateRow17, coordinateRow21],
       ![coordinateRow8, coordinateRow9, coordinateRow54, coordinateRow58, coordinateRow59, coordinateRow52, coordinateRow33, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 8-atom cover, part 14. -/
def quadratureSimplex20 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow60, coordinateRow2, coordinateRow3, coordinateRow38, coordinateRow4, coordinateRow17],
       ![coordinateRow8, coordinateRow61, coordinateRow62, coordinateRow10, coordinateRow39, coordinateRow40, coordinateRow18, coordinateRow63], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 8-atom cover, part 14. -/
def quadratureSimplex21 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow60, coordinateRow2, coordinateRow3, coordinateRow38, coordinateRow34, coordinateRow17],
       ![coordinateRow8, coordinateRow61, coordinateRow62, coordinateRow10, coordinateRow39, coordinateRow42, coordinateRow43, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 8-atom cover, part 14. -/
def quadratureSimplex22 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow60, coordinateRow2, coordinateRow3, coordinateRow29, coordinateRow34, coordinateRow17],
       ![coordinateRow8, coordinateRow61, coordinateRow62, coordinateRow10, coordinateRow30, coordinateRow35, coordinateRow36, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 8-atom cover, part 14. -/
def quadratureSimplex23 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow60, coordinateRow2, coordinateRow3, coordinateRow29, coordinateRow17, coordinateRow7],
       ![coordinateRow8, coordinateRow61, coordinateRow62, coordinateRow10, coordinateRow30, coordinateRow31, coordinateRow32, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 8-atom cover, part 14. -/
def quadratureSimplex24 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow60, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow17, coordinateRow7],
       ![coordinateRow8, coordinateRow61, coordinateRow62, coordinateRow10, coordinateRow11, coordinateRow18, coordinateRow19, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 8-atom cover, part 14. -/
def quadratureSimplex25 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow60, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow14, coordinateRow7],
       ![coordinateRow8, coordinateRow61, coordinateRow62, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow65, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 8-atom cover, part 14. -/
def quadratureSimplex26 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow60, coordinateRow2, coordinateRow53, coordinateRow38, coordinateRow4, coordinateRow17],
       ![coordinateRow8, coordinateRow61, coordinateRow62, coordinateRow54, coordinateRow55, coordinateRow56, coordinateRow18, coordinateRow63], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 8-atom cover, part 14. -/
def quadratureSimplex27 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow60, coordinateRow2, coordinateRow53, coordinateRow38, coordinateRow34, coordinateRow17],
       ![coordinateRow8, coordinateRow61, coordinateRow62, coordinateRow54, coordinateRow55, coordinateRow57, coordinateRow43, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 8-atom cover, part 14. -/
def quadratureSimplex28 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow60, coordinateRow2, coordinateRow53, coordinateRow49, coordinateRow34, coordinateRow17],
       ![coordinateRow8, coordinateRow61, coordinateRow62, coordinateRow54, coordinateRow58, coordinateRow59, coordinateRow52, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 8-atom cover, part 14. -/
def quadratureSimplex29 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow60, coordinateRow2, coordinateRow44, coordinateRow29, coordinateRow34, coordinateRow17],
       ![coordinateRow8, coordinateRow61, coordinateRow62, coordinateRow45, coordinateRow46, coordinateRow48, coordinateRow36, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 8-atom cover, part 14. -/
def quadratureSimplex30 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow60, coordinateRow2, coordinateRow44, coordinateRow29, coordinateRow17, coordinateRow7],
       ![coordinateRow8, coordinateRow61, coordinateRow62, coordinateRow45, coordinateRow46, coordinateRow47, coordinateRow32, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 8-atom cover, part 14. -/
def quadratureSimplex31 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow60, coordinateRow2, coordinateRow44, coordinateRow49, coordinateRow34, coordinateRow17],
       ![coordinateRow8, coordinateRow61, coordinateRow62, coordinateRow45, coordinateRow50, coordinateRow51, coordinateRow52, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 8-atom cover, part 14. -/
def quadratureSimplex32 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow60, coordinateRow66, coordinateRow44, coordinateRow29, coordinateRow34, coordinateRow17],
       ![coordinateRow8, coordinateRow61, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow48, coordinateRow36, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 8-atom cover, part 14. -/
def quadratureSimplex33 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow60, coordinateRow66, coordinateRow44, coordinateRow29, coordinateRow17, coordinateRow7],
       ![coordinateRow8, coordinateRow61, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow47, coordinateRow32, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 8-atom cover, part 14. -/
def quadratureSimplex34 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow60, coordinateRow66, coordinateRow44, coordinateRow49, coordinateRow34, coordinateRow17],
       ![coordinateRow8, coordinateRow61, coordinateRow67, coordinateRow68, coordinateRow70, coordinateRow51, coordinateRow52, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 8-atom cover, part 14. -/
def quadratureSimplex35 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow71, coordinateRow44, coordinateRow29, coordinateRow17, coordinateRow6, coordinateRow7],
       ![coordinateRow8, coordinateRow72, coordinateRow73, coordinateRow69, coordinateRow47, coordinateRow32, coordinateRow20, coordinateRow13], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 8-atom cover, part 14. -/
def quadratureSimplex36 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow71, coordinateRow44, coordinateRow29, coordinateRow17, coordinateRow6, coordinateRow21],
       ![coordinateRow8, coordinateRow72, coordinateRow73, coordinateRow69, coordinateRow47, coordinateRow33, coordinateRow23, coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 8-atom cover, part 14. -/
def quadratureSimplex37 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow71, coordinateRow44, coordinateRow29, coordinateRow34, coordinateRow17, coordinateRow21],
       ![coordinateRow8, coordinateRow72, coordinateRow73, coordinateRow69, coordinateRow48, coordinateRow36, coordinateRow33, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 8-atom cover, part 14. -/
def quadratureSimplex38 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow71, coordinateRow44, coordinateRow49, coordinateRow34, coordinateRow17, coordinateRow21],
       ![coordinateRow8, coordinateRow72, coordinateRow73, coordinateRow70, coordinateRow51, coordinateRow52, coordinateRow33, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 8-atom cover, part 14. -/
def quadratureSimplex39 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow71, coordinateRow66, coordinateRow44, coordinateRow29, coordinateRow34, coordinateRow17],
       ![coordinateRow8, coordinateRow72, coordinateRow74, coordinateRow75, coordinateRow69, coordinateRow48, coordinateRow36, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 8-atom cover, part 14. -/
def quadratureSimplex40 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow71, coordinateRow66, coordinateRow44, coordinateRow29, coordinateRow17, coordinateRow7],
       ![coordinateRow8, coordinateRow72, coordinateRow74, coordinateRow75, coordinateRow69, coordinateRow47, coordinateRow32, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 8-atom cover, part 14. -/
def quadratureSimplex41 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow71, coordinateRow66, coordinateRow44, coordinateRow49, coordinateRow34, coordinateRow17],
       ![coordinateRow8, coordinateRow72, coordinateRow74, coordinateRow75, coordinateRow70, coordinateRow51, coordinateRow52, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 8-atom cover, part 14. -/
def quadratureSimplex42 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow60, coordinateRow2, coordinateRow3, coordinateRow76, coordinateRow77, coordinateRow4, coordinateRow17],
       ![coordinateRow78, coordinateRow79, coordinateRow10, coordinateRow11, coordinateRow80, coordinateRow36, coordinateRow18, coordinateRow63], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 8-atom cover, part 14. -/
def quadratureSimplex43 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow60, coordinateRow2, coordinateRow3, coordinateRow76, coordinateRow77, coordinateRow81, coordinateRow17],
       ![coordinateRow78, coordinateRow79, coordinateRow10, coordinateRow11, coordinateRow80, ![(mkRat (-2000) 13), (mkRat (-2000) 13), (mkRat (-2000) 13), 0, (mkRat (-2000) 13), 0, 0, (mkRat 2000 13)], coordinateRow82, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 8-atom cover, part 14. -/
def quadratureSimplex44 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow60, coordinateRow2, coordinateRow3, coordinateRow76, coordinateRow83, coordinateRow81, coordinateRow17],
       ![coordinateRow78, coordinateRow79, coordinateRow10, coordinateRow11, coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 8-atom cover, part 14. -/
def quadratureSimplex45 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow60, coordinateRow2, coordinateRow3, coordinateRow76, coordinateRow83, coordinateRow17, coordinateRow7],
       ![coordinateRow78, coordinateRow79, coordinateRow10, coordinateRow11, coordinateRow84, ![(mkRat 2317 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13)], coordinateRow32, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 8-atom cover, part 14. -/
def quadratureSimplex46 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow60, coordinateRow2, coordinateRow3, coordinateRow76, coordinateRow4, coordinateRow17, coordinateRow7],
       ![coordinateRow78, coordinateRow79, coordinateRow10, coordinateRow11, coordinateRow87, coordinateRow18, coordinateRow19, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 8-atom cover, part 14. -/
def quadratureSimplex47 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow60, coordinateRow2, coordinateRow3, coordinateRow76, coordinateRow4, coordinateRow14, coordinateRow7],
       ![coordinateRow78, coordinateRow79, coordinateRow10, coordinateRow11, coordinateRow87, coordinateRow12, coordinateRow65, coordinateRow16], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 8-atom cover, part 14. -/
def quadratureSimplex48 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow60, coordinateRow2, coordinateRow3, coordinateRow38, coordinateRow77, coordinateRow4, coordinateRow17],
       ![coordinateRow78, coordinateRow79, coordinateRow10, coordinateRow88, coordinateRow89, coordinateRow90, coordinateRow18, coordinateRow63], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 8-atom cover, part 14. -/
def quadratureSimplex49 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow60, coordinateRow2, coordinateRow3, coordinateRow38, coordinateRow77, coordinateRow81, coordinateRow17],
       ![coordinateRow78, coordinateRow79, coordinateRow10, coordinateRow88, coordinateRow89, coordinateRow91, coordinateRow82, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 8-atom cover, part 14. -/
def quadratureSimplex50 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow60, coordinateRow2, coordinateRow3, coordinateRow38, coordinateRow34, coordinateRow81, coordinateRow17],
       ![coordinateRow78, coordinateRow79, coordinateRow10, coordinateRow88, coordinateRow42, coordinateRow92, coordinateRow93, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 8-atom cover, part 14. -/
def quadratureSimplex51 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow60, coordinateRow2, coordinateRow3, coordinateRow29, coordinateRow83, coordinateRow81, coordinateRow17],
       ![coordinateRow78, coordinateRow79, coordinateRow10, coordinateRow94, coordinateRow95, coordinateRow96, coordinateRow86, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 8-atom cover, part 14. -/
def quadratureSimplex52 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow60, coordinateRow2, coordinateRow3, coordinateRow29, coordinateRow83, coordinateRow17, coordinateRow7],
       ![coordinateRow78, coordinateRow79, coordinateRow10, coordinateRow94, coordinateRow95, coordinateRow97, coordinateRow32, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 8-atom cover, part 14. -/
def quadratureSimplex53 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow60, coordinateRow2, coordinateRow3, coordinateRow29, coordinateRow34, coordinateRow81, coordinateRow17],
       ![coordinateRow78, coordinateRow79, coordinateRow10, coordinateRow94, coordinateRow35, coordinateRow98, coordinateRow93, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 8-atom cover, part 14. -/
def quadratureSimplex54 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow60, coordinateRow2, coordinateRow53, coordinateRow38, coordinateRow77, coordinateRow4, coordinateRow17],
       ![coordinateRow78, coordinateRow79, coordinateRow99, coordinateRow100, coordinateRow56, coordinateRow90, coordinateRow18, coordinateRow63], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 8-atom cover, part 14. -/
def quadratureSimplex55 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow60, coordinateRow2, coordinateRow53, coordinateRow38, coordinateRow77, coordinateRow81, coordinateRow17],
       ![coordinateRow78, coordinateRow79, coordinateRow99, coordinateRow100, coordinateRow56, coordinateRow91, coordinateRow82, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 8-atom cover, part 14. -/
def quadratureSimplex56 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow60, coordinateRow2, coordinateRow53, coordinateRow38, coordinateRow34, coordinateRow81, coordinateRow17],
       ![coordinateRow78, coordinateRow79, coordinateRow99, coordinateRow100, ![(mkRat (-3641) 13), (mkRat (-3641) 13), (mkRat 759 13), (mkRat (-1441) 13), (mkRat (-1441) 13), (mkRat (-1441) 13), (mkRat 2959 13), (mkRat 759 13)], coordinateRow92, coordinateRow93, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 8-atom cover, part 14. -/
def quadratureSimplex57 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow60, coordinateRow2, coordinateRow53, coordinateRow49, coordinateRow34, coordinateRow81, coordinateRow17],
       ![coordinateRow78, coordinateRow79, coordinateRow99, coordinateRow58, ![(mkRat 2317 13), (mkRat 2317 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-1883) 13), (mkRat (-483) 13)], coordinateRow52, coordinateRow93, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 8-atom cover, part 14. -/
def quadratureSimplex58 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow60, coordinateRow2, coordinateRow44, coordinateRow29, coordinateRow83, coordinateRow81, coordinateRow17],
       ![coordinateRow78, coordinateRow79, coordinateRow101, coordinateRow102, coordinateRow47, coordinateRow96, coordinateRow86, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 8-atom cover, part 14. -/
def quadratureSimplex59 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow60, coordinateRow2, coordinateRow44, coordinateRow29, coordinateRow83, coordinateRow17, coordinateRow7],
       ![coordinateRow78, coordinateRow79, coordinateRow101, coordinateRow102, coordinateRow47, coordinateRow97, coordinateRow32, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 8-atom cover, part 14. -/
def quadratureSimplex60 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow60, coordinateRow2, coordinateRow44, coordinateRow29, coordinateRow34, coordinateRow81, coordinateRow17],
       ![coordinateRow78, coordinateRow79, coordinateRow101, coordinateRow102, coordinateRow103, coordinateRow98, coordinateRow93, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 8-atom cover, part 14. -/
def quadratureSimplex61 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow60, coordinateRow2, coordinateRow44, coordinateRow49, coordinateRow34, coordinateRow81, coordinateRow17],
       ![coordinateRow78, coordinateRow79, coordinateRow101, coordinateRow50, coordinateRow104, coordinateRow52, coordinateRow93, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 8-atom cover, part 14. -/
def quadratureSimplex62 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow60, coordinateRow66, coordinateRow44, coordinateRow29, coordinateRow83, coordinateRow81, coordinateRow17],
       ![coordinateRow78, coordinateRow67, coordinateRow105, coordinateRow69, coordinateRow47, coordinateRow96, coordinateRow86, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 8-atom cover, part 14. -/
def quadratureSimplex63 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow60, coordinateRow66, coordinateRow44, coordinateRow29, coordinateRow83, coordinateRow17, coordinateRow7],
       ![coordinateRow78, coordinateRow67, coordinateRow105, coordinateRow69, coordinateRow47, coordinateRow97, coordinateRow32, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 8-atom cover, part 14. -/
def quadratureSimplex64 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow60, coordinateRow66, coordinateRow44, coordinateRow29, coordinateRow34, coordinateRow81, coordinateRow17],
       ![coordinateRow78, coordinateRow67, coordinateRow105, coordinateRow69, coordinateRow103, coordinateRow98, coordinateRow93, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 8-atom cover, part 14. -/
def quadratureSimplex65 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow60, coordinateRow66, coordinateRow44, coordinateRow49, coordinateRow34, coordinateRow81, coordinateRow17],
       ![coordinateRow78, coordinateRow67, coordinateRow105, coordinateRow106, coordinateRow104, coordinateRow52, coordinateRow93, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 8-atom cover, part 14. -/
def quadratureSimplex66 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow107, coordinateRow53, coordinateRow38, coordinateRow77, coordinateRow4, coordinateRow17],
       ![coordinateRow108, coordinateRow9, coordinateRow109, coordinateRow110, coordinateRow56, ![(mkRat 1310 13), (mkRat (-2690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-690) 13)], coordinateRow18, coordinateRow63], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 8-atom cover, part 14. -/
def quadratureSimplex67 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow107, coordinateRow53, coordinateRow38, coordinateRow77, coordinateRow81, coordinateRow17],
       ![coordinateRow108, coordinateRow9, coordinateRow109, coordinateRow110, coordinateRow56, ![(mkRat (-2000) 13), (mkRat (-2000) 13), (mkRat (-2000) 13), (mkRat (-2000) 13), 0, 0, (mkRat 2000 13), 0], coordinateRow82, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 8-atom cover, part 14. -/
def quadratureSimplex68 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow107, coordinateRow53, coordinateRow38, coordinateRow34, coordinateRow81, coordinateRow17],
       ![coordinateRow108, coordinateRow9, coordinateRow109, coordinateRow110, ![(mkRat (-2200) 13), (mkRat (-4400) 13), 0, (mkRat (-2200) 13), 0, 0, (mkRat 2200 13), 0], ![(mkRat 2000 13), (mkRat 2000 13), (mkRat 2000 13), (mkRat 2000 13), 0, 0, (mkRat (-2000) 13), 0], coordinateRow62, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 8-atom cover, part 14. -/
def quadratureSimplex69 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow107, coordinateRow53, coordinateRow49, coordinateRow34, coordinateRow81, coordinateRow17],
       ![coordinateRow108, coordinateRow9, coordinateRow109, ![(mkRat (-552) 13), (mkRat (-2152) 13), (mkRat (-552) 13), (mkRat (-2152) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13)], ![(mkRat 1400 13), (mkRat 2800 13), 0, (mkRat 1400 13), 0, 0, (mkRat (-1400) 13), 0], coordinateRow52, coordinateRow62, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 8-atom cover, part 14. -/
def quadratureSimplex70 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow107, coordinateRow53, coordinateRow38, coordinateRow4, coordinateRow17, coordinateRow21],
       ![coordinateRow108, coordinateRow9, coordinateRow111, coordinateRow110, coordinateRow56, coordinateRow18, coordinateRow22, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 8-atom cover, part 14. -/
def quadratureSimplex71 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow107, coordinateRow53, coordinateRow38, coordinateRow4, coordinateRow26, coordinateRow21],
       ![coordinateRow108, coordinateRow9, coordinateRow111, coordinateRow110, coordinateRow56, coordinateRow25, coordinateRow41, coordinateRow28], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 8-atom cover, part 14. -/
def quadratureSimplex72 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow107, coordinateRow53, coordinateRow38, coordinateRow34, coordinateRow17, coordinateRow21],
       ![coordinateRow108, coordinateRow9, coordinateRow111, coordinateRow110, coordinateRow57, coordinateRow43, coordinateRow33, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 8-atom cover, part 14. -/
def quadratureSimplex73 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow107, coordinateRow53, coordinateRow49, coordinateRow34, coordinateRow17, coordinateRow21],
       ![coordinateRow108, coordinateRow9, coordinateRow111, ![(mkRat (-1600) 13), 0, 0, (mkRat (-1600) 13), (mkRat (-1600) 13), 0, 0, (mkRat 1600 13)], coordinateRow59, coordinateRow52, coordinateRow33, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 8-atom cover, part 14. -/
def quadratureSimplex74 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow107, coordinateRow112, coordinateRow49, coordinateRow34, coordinateRow81, coordinateRow17],
       ![coordinateRow108, coordinateRow9, coordinateRow113, ![(mkRat 552 13), (mkRat 2152 13), (mkRat 552 13), (mkRat 2152 13), (mkRat 552 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat (-1048) 13)], coordinateRow114, coordinateRow52, coordinateRow62, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 8-atom cover, part 14. -/
def quadratureSimplex75 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow107, coordinateRow112, coordinateRow49, coordinateRow34, coordinateRow17, coordinateRow21],
       ![coordinateRow108, coordinateRow9, coordinateRow113, coordinateRow68, coordinateRow114, coordinateRow52, coordinateRow33, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 8-atom cover, part 14. -/
def quadratureSimplex76 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow60, coordinateRow53, coordinateRow38, coordinateRow77, coordinateRow4, coordinateRow17],
       ![coordinateRow108, coordinateRow115, coordinateRow116, coordinateRow110, coordinateRow56, ![0, (mkRat (-2000) 13), (mkRat (-2000) 13), (mkRat 2000 13), 0, 0, 0, 0], coordinateRow18, coordinateRow63], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 8-atom cover, part 14. -/
def quadratureSimplex77 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow60, coordinateRow53, coordinateRow38, coordinateRow77, coordinateRow81, coordinateRow17],
       ![coordinateRow108, coordinateRow115, coordinateRow116, coordinateRow110, coordinateRow56, ![(mkRat (-3310) 13), (mkRat (-1310) 13), (mkRat (-3310) 13), (mkRat 690 13), (mkRat (-1310) 13), (mkRat 690 13), (mkRat 690 13), (mkRat 690 13)], coordinateRow82, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 8-atom cover, part 14. -/
def quadratureSimplex78 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow60, coordinateRow53, coordinateRow38, coordinateRow34, coordinateRow81, coordinateRow17],
       ![coordinateRow108, coordinateRow115, coordinateRow116, coordinateRow110, ![(mkRat (-3641) 13), (mkRat (-3641) 13), (mkRat (-1441) 13), (mkRat 759 13), (mkRat (-1441) 13), (mkRat 759 13), (mkRat 759 13), (mkRat 759 13)], ![(mkRat 3310 13), (mkRat 1310 13), (mkRat 3310 13), (mkRat (-690) 13), (mkRat 1310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13)], coordinateRow111, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 8-atom cover, part 14. -/
def quadratureSimplex79 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow60, coordinateRow53, coordinateRow49, coordinateRow34, coordinateRow81, coordinateRow17],
       ![coordinateRow108, coordinateRow115, coordinateRow116, coordinateRow58, ![(mkRat 2317 13), (mkRat 2317 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13)], coordinateRow52, coordinateRow111, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 8-atom cover, part 14. -/
def quadratureSimplex80 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow60, coordinateRow66, coordinateRow49, coordinateRow34, coordinateRow81, coordinateRow17],
       ![coordinateRow108, coordinateRow115, coordinateRow67, coordinateRow35, coordinateRow114, coordinateRow52, coordinateRow111, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 8-atom cover, part 14. -/
def quadratureSimplex81 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow71, coordinateRow112, coordinateRow49, coordinateRow34, coordinateRow81, coordinateRow17],
       ![coordinateRow108, coordinateRow117, coordinateRow85, coordinateRow118, coordinateRow114, coordinateRow52, coordinateRow62, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 8-atom cover, part 14. -/
def quadratureSimplex82 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow71, coordinateRow112, coordinateRow49, coordinateRow34, coordinateRow17, coordinateRow21],
       ![coordinateRow108, coordinateRow117, coordinateRow85, coordinateRow119, coordinateRow114, coordinateRow52, coordinateRow33, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 8-atom cover, part 14. -/
def quadratureSimplex83 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow71, coordinateRow66, coordinateRow49, coordinateRow34, coordinateRow81, coordinateRow17],
       ![coordinateRow108, coordinateRow117, coordinateRow74, coordinateRow120, coordinateRow114, coordinateRow52, coordinateRow111, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 8-atom cover, part 14. -/
def quadratureSimplex84 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow121, coordinateRow71, coordinateRow44, coordinateRow29, coordinateRow17, coordinateRow6, coordinateRow7],
       ![coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow69, coordinateRow47, coordinateRow32, coordinateRow20, coordinateRow13], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 8-atom cover, part 14. -/
def quadratureSimplex85 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow121, coordinateRow71, coordinateRow44, coordinateRow29, coordinateRow17, coordinateRow6, coordinateRow21],
       ![coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow69, coordinateRow47, coordinateRow33, coordinateRow23, coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 8-atom cover, part 14. -/
def quadratureSimplex86 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow121, coordinateRow71, coordinateRow44, coordinateRow29, coordinateRow34, coordinateRow17, coordinateRow21],
       ![coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow69, coordinateRow48, coordinateRow36, coordinateRow33, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 87 in the 8-atom cover, part 14. -/
def quadratureSimplex87 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow121, coordinateRow71, coordinateRow44, coordinateRow49, coordinateRow34, coordinateRow17, coordinateRow21],
       ![coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow70, coordinateRow51, coordinateRow52, coordinateRow33, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 88 in the 8-atom cover, part 14. -/
def quadratureSimplex88 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow121, coordinateRow71, coordinateRow66, coordinateRow44, coordinateRow29, coordinateRow34, coordinateRow17],
       ![coordinateRow122, coordinateRow123, coordinateRow125, coordinateRow75, coordinateRow69, coordinateRow48, coordinateRow36, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 89 in the 8-atom cover, part 14. -/
def quadratureSimplex89 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow121, coordinateRow71, coordinateRow66, coordinateRow44, coordinateRow29, coordinateRow17, coordinateRow7],
       ![coordinateRow122, coordinateRow123, coordinateRow125, coordinateRow75, coordinateRow69, coordinateRow47, coordinateRow32, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 90 in the 8-atom cover, part 14. -/
def quadratureSimplex90 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow121, coordinateRow71, coordinateRow66, coordinateRow44, coordinateRow49, coordinateRow34, coordinateRow17],
       ![coordinateRow122, coordinateRow123, coordinateRow125, coordinateRow75, coordinateRow70, coordinateRow51, coordinateRow52, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 91 in the 8-atom cover, part 14. -/
def quadratureSimplex91 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow121, coordinateRow66, coordinateRow44, coordinateRow29, coordinateRow83, coordinateRow81, coordinateRow17],
       ![coordinateRow122, coordinateRow126, coordinateRow9, coordinateRow69, coordinateRow47, coordinateRow96, coordinateRow86, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 92 in the 8-atom cover, part 14. -/
def quadratureSimplex92 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow121, coordinateRow66, coordinateRow44, coordinateRow29, coordinateRow83, coordinateRow17, coordinateRow7],
       ![coordinateRow122, coordinateRow126, coordinateRow9, coordinateRow69, coordinateRow47, coordinateRow97, coordinateRow32, coordinateRow27], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 93 in the 8-atom cover, part 14. -/
def quadratureSimplex93 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow121, coordinateRow66, coordinateRow44, coordinateRow29, coordinateRow34, coordinateRow81, coordinateRow17],
       ![coordinateRow122, coordinateRow126, coordinateRow9, coordinateRow69, coordinateRow103, coordinateRow98, coordinateRow93, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 94 in the 8-atom cover, part 14. -/
def quadratureSimplex94 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow121, coordinateRow66, coordinateRow44, coordinateRow49, coordinateRow34, coordinateRow81, coordinateRow17],
       ![coordinateRow122, coordinateRow126, coordinateRow9, coordinateRow106, coordinateRow104, coordinateRow52, coordinateRow93, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 95 in the 8-atom cover, part 14. -/
def quadratureSimplex95 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow121, coordinateRow71, coordinateRow112, coordinateRow49, coordinateRow34, coordinateRow81, coordinateRow17],
       ![coordinateRow122, coordinateRow127, coordinateRow124, coordinateRow118, coordinateRow114, coordinateRow52, coordinateRow62, coordinateRow64], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 96 in the 8-atom cover, part 14. -/
def quadratureSimplex96 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow121, coordinateRow71, coordinateRow112, coordinateRow49, coordinateRow34, coordinateRow17, coordinateRow21],
       ![coordinateRow122, coordinateRow127, coordinateRow124, coordinateRow119, coordinateRow114, coordinateRow52, coordinateRow33, coordinateRow37], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 97 in the 8-atom cover, part 14. -/
def quadratureSimplex97 : CubeRootPolytopeSimplex 7 :=
  ⟨![coordinateRow0, coordinateRow121, coordinateRow71, coordinateRow66, coordinateRow49, coordinateRow34, coordinateRow81, coordinateRow17],
       ![coordinateRow122, coordinateRow127, ![0, 0, (mkRat (-1400) 13), (mkRat 1400 13), 0, (mkRat 1400 13), (mkRat (-1400) 13), 0], coordinateRow120, coordinateRow114, coordinateRow52, coordinateRow111, coordinateRow64], 0, []⟩
/-- At leaf 0 of the 8-atom cover, part 14, these witnesses imply membership in simplex 0 from the active inequalities. -/
def coverLeaf0 : CubeRootPolytopeCutTree 7 :=
  .simplex 0 ![[(7, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1200 13))], [(8, (mkRat 1800 13))], [(2, (mkRat 3000 13))], [(16, (mkRat 24 13))], [(17, (mkRat 11 13))], [(14, (mkRat 2400 13))]]
/-- At leaf 1 of the 8-atom cover, part 14, these witnesses imply membership in simplex 1 from the active inequalities. -/
def coverLeaf1 : CubeRootPolytopeCutTree 7 :=
  .simplex 1 ![[(7, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1200 13))], [(8, (mkRat 1800 13))], [(2, (mkRat 3000 13))], [(13, (mkRat 12 13))], [(17, 1)], [(3, (mkRat 2400 13))]]
/-- At leaf 2 of the 8-atom cover, part 14, these witnesses imply membership in simplex 2 from the active inequalities. -/
def coverLeaf2 : CubeRootPolytopeCutTree 7 :=
  .simplex 2 ![[(7, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1200 13))], [(8, (mkRat 1800 13))], [(15, (mkRat 15 13))], [(16, (mkRat 28 13))], [(13, (mkRat 11 13))], [(14, (mkRat 2400 13))]]
/-- At leaf 3 of the 8-atom cover, part 14, these witnesses imply membership in simplex 6 from the active inequalities. -/
def coverLeaf3 : CubeRootPolytopeCutTree 7 :=
  .simplex 6 ![[(7, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1200 13))], [(17, (mkRat 9 13))], [(15, (mkRat 8 13))], [(2, (mkRat 2800 13))], [(13, (mkRat 11 13))], [(14, (mkRat 2400 13))]]
/-- At leaf 4 of the 8-atom cover, part 14, these witnesses imply membership in simplex 12 from the active inequalities. -/
def coverLeaf4 : CubeRootPolytopeCutTree 7 :=
  .simplex 12 ![[(7, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(16, (mkRat 1200 13))], [(17, (mkRat 5 13))], [(8, (mkRat 1600 13))], [(2, (mkRat 2800 13))], [(13, (mkRat 11 13))], [(14, (mkRat 2400 13))]]
/-- At leaf 5 of the 8-atom cover, part 14, these witnesses imply membership in simplex 35 from the active inequalities. -/
def coverLeaf5 : CubeRootPolytopeCutTree 7 :=
  .simplex 35 ![[(7, (mkRat 1400 13))], [(17, (mkRat 8 13))], [(16, (mkRat 1400 13))], [(9, (mkRat 1000 13))], [(8, (mkRat 1600 13))], [(2, (mkRat 2800 13))], [(13, (mkRat 11 13))], [(14, (mkRat 2400 13))]]
/-- At leaf 6 of the 8-atom cover, part 14, these witnesses imply membership in simplex 84 from the active inequalities. -/
def coverLeaf6 : CubeRootPolytopeCutTree 7 :=
  .simplex 84 ![[(4, (mkRat 1400 13))], [(17, (mkRat 6 13))], [(10, (mkRat 1400 13))], [(9, (mkRat 1000 13))], [(8, (mkRat 1600 13))], [(2, (mkRat 2800 13))], [(13, (mkRat 11 13))], [(14, (mkRat 2400 13))]]
/-- At leaf 7 of the 8-atom cover, part 14, these witnesses imply membership in simplex 3 from the active inequalities. -/
def coverLeaf7 : CubeRootPolytopeCutTree 7 :=
  .simplex 3 ![[(7, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1200 13))], [(8, (mkRat 1800 13))], [(15, (mkRat 15 13))], [(16, (mkRat 28 13))], [(12, (mkRat 11 13))], [(14, 200)]]

end LeanGoldbach.CubeRootEightPolytopePart14
