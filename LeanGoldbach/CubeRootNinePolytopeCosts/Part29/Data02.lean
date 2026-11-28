/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part29.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart29

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex48 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow1, coordinateRow4, coordinateRow50, coordinateRow34, coordinateRow20, coordinateRow64, coordinateRow21],
       ![coordinateRow70, coordinateRow92, coordinateRow88, coordinateRow13, coordinateRow62, coordinateRow53, coordinateRow85, ![(mkRat 5296 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-5904) 13), -208, (mkRat 496 13), (mkRat 2096 13), (mkRat (-1104) 13)], coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex49 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow1, coordinateRow2, coordinateRow67, coordinateRow3, coordinateRow4, coordinateRow75, coordinateRow69],
       ![coordinateRow70, coordinateRow94, coordinateRow95, coordinateRow11, coordinateRow72, coordinateRow12, ![(mkRat 248 13), (mkRat 1848 13), (mkRat 1048 13), (mkRat (-2152) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 248 13), (mkRat 248 13), (mkRat 248 13)], ![(mkRat (-341) 13), (mkRat (-4741) 13), (mkRat 759 13), (mkRat 2959 13), (mkRat 759 13), (mkRat 759 13), (mkRat (-341) 13), (mkRat (-341) 13), (mkRat (-341) 13)], coordinateRow96], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex50 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow1, coordinateRow2, coordinateRow67, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow69],
       ![coordinateRow70, coordinateRow94, coordinateRow95, coordinateRow11, coordinateRow72, coordinateRow12, coordinateRow13, ![(mkRat 341 13), (mkRat 4741 13), (mkRat (-759) 13), (mkRat (-2959) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat 341 13), (mkRat 341 13), (mkRat 341 13)], ![(mkRat (-3234) 13), (mkRat (-3234) 13), (mkRat 966 13), (mkRat 3766 13), (mkRat 966 13), (mkRat 966 13), (mkRat (-434) 13), (mkRat (-434) 13), (mkRat (-434) 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex51 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow1, coordinateRow2, coordinateRow67, coordinateRow3, ![(mkRat 29 680), (mkRat 29 680), (mkRat 29 680), (mkRat 303 3400), (mkRat 303 3400), (mkRat 303 3400), (mkRat 29 170), (mkRat 369 1700), (mkRat 369 1700)], coordinateRow75, coordinateRow69],
       ![coordinateRow70, coordinateRow94, ![(mkRat 1834 13), (mkRat 1834 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13)], coordinateRow11, coordinateRow72, coordinateRow12, ![(mkRat (-527) 13), (mkRat (-3927) 13), (mkRat (-2227) 13), (mkRat 4573 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat (-527) 13), (mkRat (-527) 13), (mkRat (-527) 13)], ![0, (mkRat (-2200) 13), (mkRat 2200 13), 0, 0, 0, 0, 0, 0], coordinateRow96], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex52 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow1, coordinateRow2, coordinateRow67, coordinateRow3, coordinateRow4, coordinateRow5, coordinateRow26],
       ![coordinateRow70, ![(mkRat (-874) 13), (mkRat (-874) 13), (mkRat (-874) 13), (mkRat 1178 39), (mkRat (-874) 13), (mkRat (-874) 13), (mkRat 1178 39), (mkRat 1178 39), (mkRat 1178 39)], ![(mkRat 2478 13), (mkRat (-322) 13), (mkRat (-322) 13), (mkRat 4634 39), (mkRat (-322) 13), (mkRat (-322) 13), (mkRat (-3766) 39), (mkRat 4634 39), (mkRat (-3766) 39)], coordinateRow11, ![(mkRat (-2464) 13), (mkRat (-2464) 13), (mkRat 736 13), (mkRat (-992) 39), (mkRat 3936 13), (mkRat 736 13), (mkRat (-992) 39), (mkRat (-992) 39), (mkRat (-992) 39)], coordinateRow12, coordinateRow13, coordinateRow25, ![(mkRat 2156 13), (mkRat 2156 13), (mkRat (-644) 13), (mkRat (-7532) 39), (mkRat (-644) 13), (mkRat (-644) 13), (mkRat 868 39), (mkRat 868 39), (mkRat 868 39)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex53 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow4, coordinateRow50, coordinateRow34, coordinateRow7, coordinateRow59, coordinateRow8, coordinateRow21],
       ![coordinateRow98, coordinateRow99, coordinateRow13, coordinateRow62, coordinateRow53, coordinateRow38, coordinateRow100, ![(mkRat 2760 13), (mkRat 2760 13), (mkRat 2760 13), (mkRat (-5240) 13), (mkRat (-1240) 13), (mkRat 2760 13), (mkRat 2760 13), (mkRat (-5240) 13), (mkRat 2760 13)], ![(mkRat (-2070) 13), (mkRat (-2070) 13), (mkRat (-2070) 13), (mkRat 930 13), (mkRat 3930 13), (mkRat (-2070) 13), (mkRat (-2070) 13), (mkRat 3930 13), (mkRat (-2070) 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex54 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow4, coordinateRow50, coordinateRow34, coordinateRow7, coordinateRow59, coordinateRow64, coordinateRow21],
       ![coordinateRow98, coordinateRow99, coordinateRow13, coordinateRow62, coordinateRow53, coordinateRow38, coordinateRow65, ![(mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat 496 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13)], coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex55 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow4, coordinateRow50, coordinateRow34, coordinateRow7, coordinateRow20, coordinateRow64, coordinateRow21],
       ![coordinateRow98, coordinateRow99, coordinateRow13, coordinateRow62, coordinateRow53, coordinateRow23, coordinateRow37, ![(mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13)], coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex56 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow4, coordinateRow50, coordinateRow34, coordinateRow7, coordinateRow59, coordinateRow8, coordinateRow28],
       ![coordinateRow98, coordinateRow99, coordinateRow13, coordinateRow62, ![(mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat 558 13), (mkRat 558 13), (mkRat 558 13), (mkRat (-1242) 13), (mkRat 2358 13), (mkRat (-1242) 13)], coordinateRow38, coordinateRow100, coordinateRow17, ![(mkRat 1932 13), (mkRat 1932 13), (mkRat 1932 13), (mkRat (-868) 13), (mkRat (-3668) 13), (mkRat 1932 13), (mkRat 1932 13), (mkRat (-3668) 13), (mkRat 1932 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex57 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow4, coordinateRow50, coordinateRow48, coordinateRow7, coordinateRow59, coordinateRow8, coordinateRow28],
       ![coordinateRow98, coordinateRow99, coordinateRow13, ![(mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat 496 13), (mkRat 496 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat 496 13)], ![138, 138, 138, -62, -62, -62, 138, -262, 138], coordinateRow38, coordinateRow100, coordinateRow17, coordinateRow47], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex58 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow66, coordinateRow4, coordinateRow50, coordinateRow82, coordinateRow34, coordinateRow68, coordinateRow20],
       ![coordinateRow98, coordinateRow101, coordinateRow71, coordinateRow13, coordinateRow62, coordinateRow90, coordinateRow53, coordinateRow74, coordinateRow81], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex59 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow66, coordinateRow4, coordinateRow50, coordinateRow82, coordinateRow34, coordinateRow20, coordinateRow21],
       ![coordinateRow98, coordinateRow101, coordinateRow71, coordinateRow13, coordinateRow62, coordinateRow91, coordinateRow53, coordinateRow85, coordinateRow86], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex60 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow66, coordinateRow4, coordinateRow75, coordinateRow50, coordinateRow82, coordinateRow34, coordinateRow68],
       ![coordinateRow98, coordinateRow101, coordinateRow71, coordinateRow76, coordinateRow77, coordinateRow62, coordinateRow90, coordinateRow53, coordinateRow80], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex61 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow97, coordinateRow66, coordinateRow4, coordinateRow50, coordinateRow34, coordinateRow20, coordinateRow64, coordinateRow21],
       ![coordinateRow98, coordinateRow101, coordinateRow92, coordinateRow13, coordinateRow62, coordinateRow53, coordinateRow85, ![(mkRat 5296 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-4304) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13)], coordinateRow24], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex62 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow128],
       ![coordinateRow129, coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow133, coordinateRow134, coordinateRow135, ![-138, -538, -138, -138, -138, -138, 662, -538, 262], coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex63 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow125, coordinateRow126, coordinateRow137, coordinateRow128],
       ![coordinateRow129, coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow133, coordinateRow134, coordinateRow138, coordinateRow139, ![(mkRat (-253) 2), (mkRat (-2959) 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat 1441 6)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex64 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow125, coordinateRow126, coordinateRow140, coordinateRow137],
       ![coordinateRow129, coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow133, coordinateRow141, ![93, -507, -207, -207, 93, -207, 93, 93, 93], ![(mkRat 345 2), (mkRat 1345 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-655) 2)], coordinateRow142], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex65 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow126, coordinateRow143, coordinateRow127, coordinateRow128],
       ![coordinateRow129, coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow144, coordinateRow135, coordinateRow145, coordinateRow146, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex66 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow126, coordinateRow143, coordinateRow147, coordinateRow128],
       ![coordinateRow129, coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow144, coordinateRow135, ![-161, (mkRat (-1883) 3), -161, -161, -161, -161, (mkRat 2317 3), (mkRat (-1883) 3), (mkRat 917 3)], coordinateRow148, coordinateRow149], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex67 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow126, coordinateRow137, coordinateRow147, coordinateRow128],
       ![coordinateRow129, coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow144, coordinateRow138, coordinateRow139, coordinateRow150, coordinateRow149], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, ![(mkRat 97 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 303 2600), (mkRat 2 13), (mkRat 497 2600), (mkRat 497 2600), (mkRat 497 2600)], coordinateRow124, coordinateRow125, coordinateRow140, coordinateRow137],
       ![coordinateRow129, coordinateRow130, coordinateRow131, coordinateRow151, coordinateRow152, coordinateRow133, coordinateRow141, ![(mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2)], coordinateRow142], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow153, coordinateRow143, coordinateRow127, coordinateRow128],
       ![coordinateRow129, coordinateRow130, coordinateRow154, coordinateRow132, coordinateRow144, coordinateRow155, coordinateRow156, coordinateRow146, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow153, coordinateRow143, coordinateRow147, coordinateRow128],
       ![coordinateRow129, coordinateRow130, coordinateRow154, coordinateRow132, coordinateRow144, coordinateRow155, coordinateRow157, coordinateRow148, coordinateRow149], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow153, coordinateRow158, coordinateRow127, coordinateRow128],
       ![coordinateRow129, coordinateRow130, coordinateRow154, coordinateRow132, coordinateRow144, coordinateRow150, coordinateRow159, coordinateRow160, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow125, coordinateRow158, coordinateRow127, coordinateRow128],
       ![coordinateRow129, coordinateRow130, coordinateRow154, coordinateRow132, coordinateRow133, coordinateRow134, ![(mkRat (-1100) 3), (mkRat (-1100) 3), 0, 0, (mkRat (-1100) 3), 0, (mkRat 1100 3), (mkRat (-1100) 3), (mkRat 1100 3)], coordinateRow160, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex73 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow123, coordinateRow124, coordinateRow161, coordinateRow153, coordinateRow143, coordinateRow127, coordinateRow128],
       ![coordinateRow129, coordinateRow162, coordinateRow132, coordinateRow144, coordinateRow163, coordinateRow164, coordinateRow156, coordinateRow146, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow123, coordinateRow124, coordinateRow161, coordinateRow153, coordinateRow143, coordinateRow147, coordinateRow128],
       ![coordinateRow129, coordinateRow162, coordinateRow132, coordinateRow144, coordinateRow163, coordinateRow164, coordinateRow157, coordinateRow148, coordinateRow149], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow123, coordinateRow124, coordinateRow161, coordinateRow153, coordinateRow158, coordinateRow127, coordinateRow128],
       ![coordinateRow129, coordinateRow162, coordinateRow132, coordinateRow144, coordinateRow163, coordinateRow165, coordinateRow159, coordinateRow160, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow123, coordinateRow124, coordinateRow161, coordinateRow166, coordinateRow158, coordinateRow127, coordinateRow128],
       ![coordinateRow129, coordinateRow162, coordinateRow132, coordinateRow144, coordinateRow145, coordinateRow167, coordinateRow168, coordinateRow160, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex77 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow123, coordinateRow124, coordinateRow125, coordinateRow166, coordinateRow158, coordinateRow127, coordinateRow128],
       ![coordinateRow129, coordinateRow162, coordinateRow132, coordinateRow133, coordinateRow134, ![-400, -400, 0, 0, -400, 0, 400, 0, 0], coordinateRow168, coordinateRow160, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex78 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow169, coordinateRow123, coordinateRow170, coordinateRow153, coordinateRow143, coordinateRow127, coordinateRow128],
       ![coordinateRow171, coordinateRow162, coordinateRow172, coordinateRow132, coordinateRow173, coordinateRow174, coordinateRow156, coordinateRow146, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex79 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow169, coordinateRow123, coordinateRow170, coordinateRow153, coordinateRow143, coordinateRow147, coordinateRow128],
       ![coordinateRow171, coordinateRow162, coordinateRow172, coordinateRow132, coordinateRow173, coordinateRow174, coordinateRow157, coordinateRow148, coordinateRow149], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex80 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow169, coordinateRow123, coordinateRow170, coordinateRow153, coordinateRow158, coordinateRow127, coordinateRow128],
       ![coordinateRow171, coordinateRow162, coordinateRow172, coordinateRow132, coordinateRow173, coordinateRow175, coordinateRow159, coordinateRow160, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex81 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow169, coordinateRow123, coordinateRow170, coordinateRow176, coordinateRow143, coordinateRow127, coordinateRow128],
       ![coordinateRow171, coordinateRow162, coordinateRow172, coordinateRow132, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow146, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex82 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow169, coordinateRow123, coordinateRow170, coordinateRow176, coordinateRow143, coordinateRow147, coordinateRow128],
       ![coordinateRow171, coordinateRow162, coordinateRow172, coordinateRow132, coordinateRow177, coordinateRow178, coordinateRow180, coordinateRow148, coordinateRow149], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex83 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow169, coordinateRow123, coordinateRow170, coordinateRow176, coordinateRow181, coordinateRow147, coordinateRow128],
       ![coordinateRow171, coordinateRow162, coordinateRow172, coordinateRow132, coordinateRow177, coordinateRow182, coordinateRow183, coordinateRow175, coordinateRow149], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex84 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow169, coordinateRow123, coordinateRow161, coordinateRow153, coordinateRow143, coordinateRow127, coordinateRow128],
       ![coordinateRow171, coordinateRow162, coordinateRow184, coordinateRow132, coordinateRow185, coordinateRow164, coordinateRow156, coordinateRow146, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex85 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow169, coordinateRow123, coordinateRow161, coordinateRow153, coordinateRow143, coordinateRow147, coordinateRow128],
       ![coordinateRow171, coordinateRow162, coordinateRow184, coordinateRow132, coordinateRow185, coordinateRow164, coordinateRow157, coordinateRow148, coordinateRow149], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex86 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow169, coordinateRow123, coordinateRow161, coordinateRow153, coordinateRow158, coordinateRow127, coordinateRow128],
       ![coordinateRow171, coordinateRow162, coordinateRow184, coordinateRow132, coordinateRow185, coordinateRow165, coordinateRow159, coordinateRow160, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 87 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex87 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow169, coordinateRow123, coordinateRow161, coordinateRow166, coordinateRow158, coordinateRow127, coordinateRow128],
       ![coordinateRow171, coordinateRow162, coordinateRow184, coordinateRow132, coordinateRow179, coordinateRow167, coordinateRow168, coordinateRow160, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 88 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex88 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow170, coordinateRow153, coordinateRow143, coordinateRow127, coordinateRow128],
       ![coordinateRow171, coordinateRow130, coordinateRow154, coordinateRow132, coordinateRow186, coordinateRow174, coordinateRow156, coordinateRow146, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 89 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex89 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow170, coordinateRow153, coordinateRow143, coordinateRow147, coordinateRow128],
       ![coordinateRow171, coordinateRow130, coordinateRow154, coordinateRow132, coordinateRow186, coordinateRow174, coordinateRow157, coordinateRow148, coordinateRow149], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 90 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex90 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow170, coordinateRow153, coordinateRow158, coordinateRow127, coordinateRow128],
       ![coordinateRow171, coordinateRow130, coordinateRow154, coordinateRow132, coordinateRow186, coordinateRow175, coordinateRow159, coordinateRow160, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 91 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex91 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow170, coordinateRow176, coordinateRow143, coordinateRow127, coordinateRow128],
       ![coordinateRow171, coordinateRow130, coordinateRow154, coordinateRow132, coordinateRow187, coordinateRow178, coordinateRow179, coordinateRow146, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 92 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex92 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow170, coordinateRow176, coordinateRow143, coordinateRow147, coordinateRow128],
       ![coordinateRow171, coordinateRow130, coordinateRow154, coordinateRow132, coordinateRow187, coordinateRow178, coordinateRow180, coordinateRow148, coordinateRow149], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 93 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex93 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow170, coordinateRow176, coordinateRow181, coordinateRow147, coordinateRow128],
       ![coordinateRow171, coordinateRow130, coordinateRow154, coordinateRow132, coordinateRow187, coordinateRow182, coordinateRow183, coordinateRow175, coordinateRow149], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 94 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex94 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow126, coordinateRow176, coordinateRow143, coordinateRow127, coordinateRow128],
       ![coordinateRow171, coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow135, coordinateRow184, coordinateRow179, coordinateRow146, coordinateRow136], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 95 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex95 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow126, coordinateRow176, coordinateRow143, coordinateRow147, coordinateRow128],
       ![coordinateRow171, coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow135, coordinateRow184, coordinateRow180, coordinateRow148, coordinateRow149], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 96 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex96 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow126, coordinateRow176, coordinateRow181, coordinateRow147, coordinateRow128],
       ![coordinateRow171, coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow135, ![-115, (mkRat (-1345) 3), -115, -115, -115, -115, (mkRat 1655 3), (mkRat (-1345) 3), (mkRat 655 3)], coordinateRow183, coordinateRow175, coordinateRow149], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 97 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex97 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow126, coordinateRow137, coordinateRow181, coordinateRow147, coordinateRow128],
       ![coordinateRow171, coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow138, coordinateRow139, coordinateRow186, coordinateRow175, coordinateRow149], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 98 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex98 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow199, coordinateRow200, coordinateRow201, coordinateRow202, coordinateRow203, coordinateRow204, coordinateRow205, coordinateRow206, coordinateRow207],
       ![coordinateRow208, coordinateRow130, coordinateRow209, coordinateRow132, coordinateRow141, coordinateRow210, coordinateRow211, coordinateRow212, coordinateRow213], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 99 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex99 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow199, coordinateRow200, coordinateRow201, coordinateRow202, coordinateRow203, coordinateRow204, coordinateRow214, coordinateRow206, coordinateRow207],
       ![coordinateRow208, coordinateRow130, coordinateRow209, coordinateRow132, coordinateRow141, coordinateRow215, coordinateRow216, coordinateRow212, ![93, -207, -507, -207, 93, -207, 93, 93, 93]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 100 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex100 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow199, coordinateRow200, coordinateRow201, coordinateRow202, coordinateRow203, coordinateRow204, coordinateRow214, coordinateRow206, coordinateRow217],
       ![coordinateRow208, coordinateRow130, coordinateRow209, coordinateRow132, coordinateRow141, ![124, -676, -276, -276, 124, -276, 124, 124, 124], coordinateRow218, coordinateRow219, ![-186, 414, 1014, 414, -186, 414, -186, -186, -186]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 101 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex101 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow199, coordinateRow200, coordinateRow201, coordinateRow202, coordinateRow203, coordinateRow220, coordinateRow205, coordinateRow206, coordinateRow207],
       ![coordinateRow208, coordinateRow130, coordinateRow209, coordinateRow132, coordinateRow221, coordinateRow222, coordinateRow179, coordinateRow212, coordinateRow213], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 102 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex102 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow199, coordinateRow200, coordinateRow201, coordinateRow202, coordinateRow203, coordinateRow214, coordinateRow206, ![(mkRat 97 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 1 13), (mkRat 2 13), (mkRat 497 2600), (mkRat 497 2600), (mkRat 3 13)], coordinateRow217],
       ![coordinateRow208, coordinateRow130, coordinateRow209, coordinateRow151, coordinateRow141, coordinateRow218, coordinateRow219, coordinateRow152, ![0, -600, 600, 0, 0, 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 103 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex103 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow199, coordinateRow200, coordinateRow201, coordinateRow202, coordinateRow223, coordinateRow203, coordinateRow204, coordinateRow205, coordinateRow207],
       ![coordinateRow208, coordinateRow130, coordinateRow224, coordinateRow132, coordinateRow225, coordinateRow141, coordinateRow210, coordinateRow211, coordinateRow226], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 104 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex104 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow199, coordinateRow200, coordinateRow201, coordinateRow202, coordinateRow223, coordinateRow203, coordinateRow204, coordinateRow214, coordinateRow207],
       ![coordinateRow208, coordinateRow130, coordinateRow224, coordinateRow132, coordinateRow225, coordinateRow141, coordinateRow215, coordinateRow216, coordinateRow227], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 105 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex105 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow199, coordinateRow200, coordinateRow201, coordinateRow202, coordinateRow223, coordinateRow203, coordinateRow220, coordinateRow205, coordinateRow207],
       ![coordinateRow208, coordinateRow130, coordinateRow224, coordinateRow132, coordinateRow225, coordinateRow221, coordinateRow222, coordinateRow179, coordinateRow226], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 106 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex106 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow199, coordinateRow200, coordinateRow228, coordinateRow202, coordinateRow223, coordinateRow203, coordinateRow204, coordinateRow205, coordinateRow207],
       ![coordinateRow208, coordinateRow229, coordinateRow230, coordinateRow132, coordinateRow231, coordinateRow141, coordinateRow210, coordinateRow211, coordinateRow226], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 107 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex107 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow199, coordinateRow200, coordinateRow228, coordinateRow202, coordinateRow223, coordinateRow203, coordinateRow204, coordinateRow214, coordinateRow207],
       ![coordinateRow208, coordinateRow229, coordinateRow230, coordinateRow132, coordinateRow231, coordinateRow141, coordinateRow215, coordinateRow216, coordinateRow227], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 108 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex108 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow199, coordinateRow200, coordinateRow228, coordinateRow202, coordinateRow223, coordinateRow203, coordinateRow220, coordinateRow205, coordinateRow207],
       ![coordinateRow208, coordinateRow229, coordinateRow230, coordinateRow132, coordinateRow231, coordinateRow221, coordinateRow222, coordinateRow179, coordinateRow226], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 109 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex109 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow199, coordinateRow228, coordinateRow202, coordinateRow223, coordinateRow203, coordinateRow204, coordinateRow214, coordinateRow207, coordinateRow232],
       ![coordinateRow233, coordinateRow234, coordinateRow132, coordinateRow231, coordinateRow141, coordinateRow215, ![0, (mkRat 700 3), 0, 0, (mkRat (-700) 3), (mkRat (-700) 3), (mkRat 700 3), 0, 0], ![(mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 393 2)], coordinateRow235], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 110 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex110 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow199, coordinateRow228, coordinateRow202, coordinateRow223, coordinateRow203, coordinateRow204, coordinateRow214, ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 121 800), (mkRat 31 160), (mkRat 31 160), (mkRat 183 800)], coordinateRow232],
       ![coordinateRow233, coordinateRow234, coordinateRow132, coordinateRow231, coordinateRow141, coordinateRow215, ![(mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6)], ![(mkRat (-524) 3), 92, (mkRat (-524) 3), 92, (mkRat (-524) 3), (mkRat (-524) 3), (mkRat 1076 3), 92, (mkRat (-524) 3)], ![(mkRat 655 3), -115, -115, -115, (mkRat 655 3), -115, -115, -115, (mkRat 655 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 111 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex111 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow199, coordinateRow228, coordinateRow202, coordinateRow223, coordinateRow203, coordinateRow204, coordinateRow205, coordinateRow207, coordinateRow232],
       ![coordinateRow233, coordinateRow234, coordinateRow132, coordinateRow231, coordinateRow141, ![0, 0, 400, 0, -400, -400, 400, 0, 0], ![0, (mkRat (-1400) 3), 0, 0, (mkRat 1400 3), (mkRat 1400 3), (mkRat (-1400) 3), 0, 0], coordinateRow226, coordinateRow235], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 112 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex112 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow199, coordinateRow228, coordinateRow202, coordinateRow223, coordinateRow203, coordinateRow220, coordinateRow205, coordinateRow207, coordinateRow232],
       ![coordinateRow233, coordinateRow234, coordinateRow132, coordinateRow231, ![0, 0, 0, 300, -300, -300, 300, 0, 0], ![0, 0, (mkRat (-1100) 3), 0, (mkRat 1100 3), (mkRat 1100 3), (mkRat (-1100) 3), 0, 0], coordinateRow179, coordinateRow226, coordinateRow235], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 113 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex113 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow199, coordinateRow200, coordinateRow201, coordinateRow202, coordinateRow220, coordinateRow205, coordinateRow206, coordinateRow207, coordinateRow232],
       ![coordinateRow171, coordinateRow130, coordinateRow209, coordinateRow132, coordinateRow149, coordinateRow179, ![92, 92, 92, (mkRat (-524) 3), (mkRat 1076 3), 92, (mkRat (-524) 3), (mkRat (-524) 3), 92], ![93, 93, 93, 93, -507, -207, 93, 93, 93], coordinateRow236], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 114 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex114 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow199, coordinateRow200, coordinateRow201, coordinateRow202, coordinateRow220, coordinateRow205, coordinateRow206, ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 2 25), (mkRat 23 150), (mkRat 23 120), (mkRat 23 120), (mkRat 23 100)], coordinateRow232],
       ![coordinateRow171, coordinateRow130, coordinateRow209, coordinateRow132, coordinateRow149, coordinateRow179, ![(mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, -92, -92, -92, (mkRat 524 3)], ![-93, -93, -93, -93, 507, 207, -93, -93, -93], ![(mkRat 310 3), (mkRat 310 3), -230, -230, -230, -230, (mkRat 310 3), (mkRat 310 3), (mkRat 310 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 115 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex115 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow199, coordinateRow200, coordinateRow201, coordinateRow202, coordinateRow223, coordinateRow220, coordinateRow205, coordinateRow207, coordinateRow232],
       ![coordinateRow171, coordinateRow130, ![92, 92, 92, (mkRat (-524) 3), (mkRat 1076 3), 92, (mkRat (-1324) 3), 92, 92], coordinateRow132, ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2)], coordinateRow149, coordinateRow179, coordinateRow226, coordinateRow236], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 116 in the 9-atom cover, part 29. -/
noncomputable def quadratureSimplex116 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow199, coordinateRow200, coordinateRow228, coordinateRow202, coordinateRow223, coordinateRow220, coordinateRow205, coordinateRow207, coordinateRow232],
       ![coordinateRow171, ![0, 0, 0, -300, 300, 300, -300, 0, 0], ![-115, -115, -115, (mkRat 655 3), (mkRat (-1345) 3), -115, (mkRat 1655 3), -115, -115], coordinateRow132, coordinateRow231, coordinateRow149, coordinateRow179, coordinateRow226, coordinateRow236], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 29, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(11, (mkRat 1400 13))], [(6, (mkRat 2800 13))], [(10, (mkRat 1400 13))], [(8, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(15, (mkRat 2200 13))], [(18, (mkRat 32 13))], [(16, (mkRat 34 13))], [(3, (mkRat 4000 13))]]
/-- At leaf 1 of the 9-atom cover, part 29, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(11, (mkRat 1400 13))], [(6, (mkRat 2800 13))], [(10, (mkRat 1400 13))], [(8, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 22 13))], [(13, (mkRat 3400 13))], [(19, (mkRat 24 13))], [(3, (mkRat 3000 13))]]
/-- At leaf 2 of the 9-atom cover, part 29, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(11, (mkRat 1400 13))], [(6, (mkRat 2800 13))], [(10, (mkRat 1400 13))], [(8, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 22 13))], [(16, (mkRat 34 13))], [(19, (mkRat 40 13))], [(18, (mkRat 30 13))]]
/-- At leaf 3 of the 9-atom cover, part 29, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(11, (mkRat 1400 13))], [(6, (mkRat 2800 13))], [(10, (mkRat 1400 13))], [(14, (mkRat 16 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 18 13))], [(13, (mkRat 3400 13))], [(18, (mkRat 2400 13))], [(3, (mkRat 3000 13))]]
/-- At leaf 4 of the 9-atom cover, part 29, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(11, (mkRat 1400 13))], [(6, (mkRat 2800 13))], [(10, (mkRat 1400 13))], [(14, (mkRat 16 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 18 13))], [(9, (mkRat 3400 13))], [(18, (mkRat 4000 13))], [(15, (mkRat 3000 13))]]
/-- At leaf 5 of the 9-atom cover, part 29, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(11, (mkRat 1400 13))], [(6, (mkRat 2800 13))], [(10, (mkRat 1400 13))], [(8, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(15, (mkRat 2200 13))], [(17, (mkRat 3200 13))], [(16, (mkRat 38 13))], [(4, (mkRat 4000 13))]]
/-- At leaf 6 of the 9-atom cover, part 29, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(11, (mkRat 1400 13))], [(6, (mkRat 2800 13))], [(10, (mkRat 1400 13))], [(8, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(16, (mkRat 38 13))], [(18, (mkRat 40 13))], [(17, (mkRat 3000 13))]]
/-- At leaf 7 of the 9-atom cover, part 29, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(11, (mkRat 1400 13))], [(6, (mkRat 2800 13))], [(10, (mkRat 1400 13))], [(8, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(13, (mkRat 3800 13))], [(18, (mkRat 28 13))], [(4, (mkRat 3000 13))]]
/-- At leaf 8 of the 9-atom cover, part 29, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(11, (mkRat 1400 13))], [(6, (mkRat 2800 13))], [(10, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(9, (mkRat 3200 13))], [(3, (mkRat 3800 13))], [(18, 2)], [(4, (mkRat 2800 13))]]
/-- At leaf 9 of the 9-atom cover, part 29, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(11, (mkRat 1400 13))], [(6, (mkRat 2800 13))], [(10, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(9, (mkRat 3200 13))], [(17, (mkRat 38 13))], [(18, (mkRat 40 13))], [(15, (mkRat 2800 13))]]
/-- At leaf 10 of the 9-atom cover, part 29, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(11, (mkRat 1400 13))], [(6, (mkRat 2800 13))], [(10, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(18, (mkRat 32 13))], [(17, (mkRat 34 13))], [(3, (mkRat 4000 13))], [(15, (mkRat 2800 13))]]
/-- At leaf 11 of the 9-atom cover, part 29, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(11, (mkRat 1400 13))], [(6, (mkRat 2800 13))], [(10, (mkRat 1400 13))], [(14, (mkRat 16 13))], [(12, (mkRat 1600 13))], [(18, (mkRat 18 13))], [(9, (mkRat 3400 13))], [(3, (mkRat 4000 13))], [(15, (mkRat 2800 13))]]
/-- At leaf 12 of the 9-atom cover, part 29, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(11, (mkRat 1400 13))], [(6, (mkRat 2800 13))], [(17, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(16, (mkRat 2400 13))], [(9, (mkRat 3200 13))], [(3, (mkRat 3800 13))], [(18, 2)], [(4, (mkRat 2800 13))]]
/-- At leaf 13 of the 9-atom cover, part 29, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(11, (mkRat 1400 13))], [(6, (mkRat 2800 13))], [(17, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(16, (mkRat 2400 13))], [(9, (mkRat 3200 13))], [(19, (mkRat 38 13))], [(18, (mkRat 40 13))], [(8, (mkRat 2800 13))]]
/-- At leaf 14 of the 9-atom cover, part 29, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(11, (mkRat 1400 13))], [(6, (mkRat 2800 13))], [(17, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(16, (mkRat 2400 13))], [(14, (mkRat 32 13))], [(19, (mkRat 34 13))], [(3, (mkRat 4000 13))], [(8, (mkRat 2800 13))]]
/-- At leaf 15 of the 9-atom cover, part 29, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(11, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(10, (mkRat 2400 13))], [(9, (mkRat 3200 13))], [(17, (mkRat 2400 13))], [(3, (mkRat 3800 13))], [(19, 2)], [(4, (mkRat 2800 13))]]
/-- At leaf 16 of the 9-atom cover, part 29, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(11, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(10, (mkRat 2400 13))], [(9, (mkRat 3200 13))], [(17, (mkRat 2400 13))], [(18, (mkRat 38 13))], [(19, (mkRat 40 13))], [(8, (mkRat 2800 13))]]
/-- At leaf 17 of the 9-atom cover, part 29, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(11, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(10, (mkRat 2400 13))], [(9, (mkRat 3200 13))], [(19, (mkRat 24 13))], [(18, 2)], [(3, (mkRat 4000 13))], [(8, (mkRat 2800 13))]]
/-- At leaf 18 of the 9-atom cover, part 29, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(11, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(10, (mkRat 2400 13))], [(14, (mkRat 32 13)), (17, (mkRat 3200 13))], [(19, (mkRat 34 13))], [(17, 200)], [(3, (mkRat 4000 13))], [(8, (mkRat 2800 13))]]
/-- At leaf 19 of the 9-atom cover, part 29, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(11, (mkRat 1400 13))], [(6, (mkRat 2800 13))], [(18, (mkRat 14 13))], [(12, (mkRat 1600 13))], [(14, (mkRat 16 13))], [(8, (mkRat 1800 13))], [(13, (mkRat 3400 13))], [(17, (mkRat 2400 13))], [(3, (mkRat 3000 13))]]
/-- At leaf 20 of the 9-atom cover, part 29, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(11, (mkRat 1400 13))], [(16, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(8, (mkRat 1800 13))], [(13, (mkRat 3400 13))], [(17, (mkRat 2400 13))], [(18, (mkRat 16 13))], [(3, (mkRat 3000 13))]]
/-- At leaf 21 of the 9-atom cover, part 29, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(11, (mkRat 1400 13))], [(6, (mkRat 2800 13))], [(18, (mkRat 14 13))], [(12, (mkRat 1600 13))], [(14, (mkRat 16 13))], [(8, (mkRat 1800 13))], [(9, (mkRat 3400 13))], [(17, (mkRat 4000 13))], [(15, (mkRat 30 13)), (18, (mkRat 30 13))]]
/-- At leaf 22 of the 9-atom cover, part 29, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(11, (mkRat 1400 13))], [(16, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(8, (mkRat 1800 13))], [(9, (mkRat 3400 13))], [(18, 2)], [(19, (mkRat 40 13))], [(15, (mkRat 30 13))]]
/-- At leaf 23 of the 9-atom cover, part 29, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(11, (mkRat 1400 13))], [(16, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(8, (mkRat 1800 13))], [(9, (mkRat 3400 13))], [(17, 200)], [(19, (mkRat 16 13))], [(3, (mkRat 3000 13))]]
/-- At leaf 24 of the 9-atom cover, part 29, these witnesses imply membership in simplex 53 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 53 ![[(5, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(8, (mkRat 1800 13))], [(9, (mkRat 3400 13))], [(6, 400)], [(17, (mkRat 40 13))], [(18, (mkRat 30 13))]]
/-- At leaf 25 of the 9-atom cover, part 29, these witnesses imply membership in simplex 56 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 56 ![[(5, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(19, (mkRat 18 13))], [(9, (mkRat 3400 13))], [(6, 400)], [(3, (mkRat 4000 13))], [(18, (mkRat 28 13))]]
/-- At leaf 26 of the 9-atom cover, part 29, these witnesses imply membership in simplex 57 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 57 ![[(5, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(2, (mkRat 1600 13))], [(19, 2)], [(9, (mkRat 3400 13))], [(6, 400)], [(3, (mkRat 4000 13))], [(8, (mkRat 2800 13))]]
/-- At leaf 27 of the 9-atom cover, part 29, these witnesses imply membership in simplex 55 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 55 ![[(5, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(8, (mkRat 1800 13))], [(13, (mkRat 3400 13))], [(18, (mkRat 2400 13))], [(6, (mkRat 3200 13))], [(3, (mkRat 3000 13))]]
/-- At leaf 28 of the 9-atom cover, part 29, these witnesses imply membership in simplex 54 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 54 ![[(5, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(8, (mkRat 1800 13))], [(9, (mkRat 3400 13))], [(18, 200)], [(17, (mkRat 16 13))], [(3, (mkRat 3000 13))]]
/-- At leaf 29 of the 9-atom cover, part 29, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(11, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(10, (mkRat 2400 13))], [(9, (mkRat 3200 13))], [(18, (mkRat 24 13))], [(9, 200), (14, 2)], [(3, (mkRat 4000 13))], [(8, (mkRat 2800 13))]]
/-- At leaf 30 of the 9-atom cover, part 29, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(11, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(10, (mkRat 2400 13))], [(17, (mkRat 32 13))], [(18, (mkRat 34 13))], [(14, 2), (17, 2)], [(3, (mkRat 4000 13))], [(8, (mkRat 2800 13))]]
/-- At leaf 31 of the 9-atom cover, part 29, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(11, (mkRat 1400 13))], [(6, (mkRat 2800 13))], [(18, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(16, (mkRat 24 13))], [(14, 2)], [(9, (mkRat 3400 13))], [(3, (mkRat 4000 13))], [(8, (mkRat 2800 13))]]
/-- At leaf 32 of the 9-atom cover, part 29, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(11, (mkRat 1400 13))], [(2, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(16, (mkRat 24 13))], [(17, 2)], [(9, (mkRat 3400 13))], [(18, 200)], [(3, (mkRat 4000 13))], [(8, (mkRat 2800 13))]]
/-- At leaf 33 of the 9-atom cover, part 29, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(11, (mkRat 1400 13))], [(6, (mkRat 2800 13))], [(17, (mkRat 14 13))], [(12, (mkRat 1600 13))], [(14, (mkRat 16 13))], [(8, (mkRat 1800 13))], [(13, (mkRat 3400 13))], [(19, (mkRat 2400 13))], [(3, (mkRat 3000 13))]]
/-- At leaf 34 of the 9-atom cover, part 29, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(11, (mkRat 1400 13))], [(6, (mkRat 2800 13))], [(17, (mkRat 14 13))], [(12, (mkRat 1600 13))], [(14, (mkRat 16 13))], [(8, (mkRat 1800 13))], [(9, (mkRat 3400 13))], [(19, (mkRat 4000 13))], [(18, (mkRat 3000 13))]]
/-- At leaf 35 of the 9-atom cover, part 29, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(11, (mkRat 1400 13))], [(6, (mkRat 2800 13))], [(17, (mkRat 14 13))], [(12, (mkRat 1600 13))], [(14, (mkRat 16 13))], [(19, (mkRat 1800 13))], [(9, (mkRat 3400 13))], [(3, (mkRat 4000 13))], [(18, (mkRat 2800 13))]]
/-- At leaf 36 of the 9-atom cover, part 29, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(11, (mkRat 1400 13))], [(6, (mkRat 2800 13))], [(17, (mkRat 14 13))], [(12, (mkRat 1600 13))], [(16, (mkRat 16 13))], [(19, 200)], [(9, (mkRat 3400 13))], [(3, (mkRat 4000 13))], [(8, (mkRat 2800 13))]]
/-- At leaf 37 of the 9-atom cover, part 29, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(11, (mkRat 1400 13))], [(18, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(19, (mkRat 18 13))], [(9, (mkRat 3400 13))], [(17, 2)], [(3, (mkRat 4000 13))], [(15, (mkRat 28 13))]]
/-- At leaf 38 of the 9-atom cover, part 29, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(11, (mkRat 1400 13))], [(18, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(16, (mkRat 16 13))], [(19, 2)], [(9, (mkRat 3400 13))], [(17, 2)], [(3, (mkRat 4000 13))], [(8, (mkRat 2800 13))]]
/-- At leaf 39 of the 9-atom cover, part 29, these witnesses imply membership in simplex 56 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 56 ![[(5, (mkRat 1400 13))], [(18, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(19, (mkRat 18 13))], [(9, (mkRat 3400 13))], [(6, 400)], [(3, (mkRat 4000 13))], [(15, (mkRat 28 13)), (18, (mkRat 2800 13))]]
/-- At leaf 40 of the 9-atom cover, part 29, these witnesses imply membership in simplex 57 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 57 ![[(5, (mkRat 1400 13))], [(18, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(2, (mkRat 1600 13))], [(19, 2)], [(9, (mkRat 3400 13))], [(6, 400)], [(3, (mkRat 4000 13))], [(8, (mkRat 2800 13))]]
/-- At leaf 41 of the 9-atom cover, part 29, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(7, (mkRat 1400 13))], [(6, (mkRat 3800 13))], [(10, (mkRat 1400 13))], [(3, (mkRat 3200 13))], [(8, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(16, (mkRat 3000 13))], [(17, (mkRat 11 13))], [(18, (mkRat 14 13))]]
/-- At leaf 42 of the 9-atom cover, part 29, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(7, (mkRat 1400 13))], [(6, (mkRat 3800 13))], [(10, (mkRat 1400 13))], [(3, (mkRat 3200 13))], [(8, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(14, (mkRat 15 13))], [(15, (mkRat 2200 13))], [(18, (mkRat 12 13))]]
/-- At leaf 43 of the 9-atom cover, part 29, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(7, (mkRat 1400 13))], [(6, (mkRat 3800 13))], [(10, (mkRat 1400 13))], [(3, (mkRat 3200 13))], [(8, (mkRat 1600 13))], [(0, (mkRat 1600 13))], [(17, (mkRat 11 13))], [(16, (mkRat 3000 13))], [(15, (mkRat 2800 13))]]
/-- At leaf 44 of the 9-atom cover, part 29, these witnesses imply membership in simplex 49 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 49 ![[(7, (mkRat 1400 13))], [(1, (mkRat 1900 13))], [(16, (mkRat 1400 13))], [(10, (mkRat 1400 13))], [(3, (mkRat 3200 13))], [(8, (mkRat 1600 13))], [(17, (mkRat 8 13))], [(18, (mkRat 11 13))], [(9, (mkRat 2800 13))]]
/-- At leaf 45 of the 9-atom cover, part 29, these witnesses imply membership in simplex 50 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 50 ![[(7, (mkRat 1400 13))], [(1, (mkRat 1900 13))], [(16, (mkRat 1400 13))], [(10, (mkRat 1400 13))], [(3, (mkRat 3200 13))], [(8, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(18, (mkRat 11 13))], [(14, (mkRat 14 13)), (16, (mkRat 1400 13))]]
/-- At leaf 46 of the 9-atom cover, part 29, these witnesses imply membership in simplex 51 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 51 ![[(7, (mkRat 1400 13))], [(1, (mkRat 1900 13))], [(0, (mkRat 2800 13))], [(10, (mkRat 1400 13))], [(3, (mkRat 3200 13))], [(8, (mkRat 1600 13))], [(17, (mkRat 17 13))], [(12, (mkRat 2200 13))], [(9, (mkRat 2800 13))]]
/-- At leaf 47 of the 9-atom cover, part 29, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(7, (mkRat 1400 13))], [(6, (mkRat 3800 13))], [(10, (mkRat 1400 13))], [(3, (mkRat 3200 13))], [(18, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(15, (mkRat 1800 13))], [(14, (mkRat 15 13))], [(16, (mkRat 12 13))]]
/-- At leaf 48 of the 9-atom cover, part 29, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(7, (mkRat 1400 13))], [(6, (mkRat 3800 13))], [(10, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(18, (mkRat 1800 13))], [(8, (mkRat 1800 13))], [(14, (mkRat 15 13))], [(16, (mkRat 12 13))]]
/-- At leaf 49 of the 9-atom cover, part 29, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(7, (mkRat 1400 13))], [(6, (mkRat 3800 13))], [(18, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 1600 13))], [(3, (mkRat 3600 13))], [(8, (mkRat 1800 13))], [(14, (mkRat 15 13))], [(16, (mkRat 12 13))]]
/-- At leaf 50 of the 9-atom cover, part 29, these witnesses imply membership in simplex 58 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 58 ![[(5, (mkRat 1400 13))], [(18, (mkRat 1600 13))], [(6, (mkRat 3800 13))], [(12, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(3, (mkRat 3600 13))], [(8, (mkRat 1800 13))], [(14, (mkRat 15 13))], [(16, (mkRat 12 13))]]
/-- At leaf 51 of the 9-atom cover, part 29, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(7, (mkRat 1400 13))], [(6, (mkRat 3800 13))], [(10, (mkRat 1400 13))], [(3, (mkRat 3200 13))], [(18, (mkRat 1600 13))], [(0, (mkRat 1600 13))], [(16, (mkRat 11 13))], [(15, (mkRat 1800 13))], [(9, (mkRat 3000 13))]]
/-- At leaf 52 of the 9-atom cover, part 29, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(7, (mkRat 1400 13))], [(6, (mkRat 3800 13))], [(10, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(0, (mkRat 1600 13))], [(16, (mkRat 11 13))], [(18, (mkRat 1800 13))], [(8, (mkRat 1800 13))], [(9, (mkRat 3000 13))]]
/-- At leaf 53 of the 9-atom cover, part 29, these witnesses imply membership in simplex 43 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 43 ![[(7, (mkRat 1400 13))], [(6, (mkRat 3800 13))], [(18, (mkRat 1400 13))], [(0, (mkRat 1600 13))], [(16, (mkRat 11 13))], [(17, (mkRat 1600 13))], [(3, (mkRat 3600 13))], [(8, (mkRat 1800 13))], [(9, (mkRat 3000 13))]]
/-- At leaf 54 of the 9-atom cover, part 29, these witnesses imply membership in simplex 60 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 60 ![[(5, (mkRat 1400 13))], [(18, (mkRat 1600 13))], [(6, (mkRat 3800 13))], [(0, (mkRat 1600 13))], [(16, (mkRat 11 13))], [(10, (mkRat 1600 13))], [(3, (mkRat 3600 13))], [(8, (mkRat 1800 13))], [(9, (mkRat 3000 13))]]
/-- At leaf 55 of the 9-atom cover, part 29, these witnesses imply membership in simplex 49 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 49 ![[(7, (mkRat 1400 13))], [(1, (mkRat 1900 13))], [(14, (mkRat 14 13)), (16, (mkRat 14 13))], [(10, (mkRat 1400 13))], [(3, (mkRat 3200 13))], [(8, (mkRat 1600 13))], [(17, (mkRat 8 13))], [(18, (mkRat 11 13))], [(9, (mkRat 2800 13))]]
/-- At leaf 56 of the 9-atom cover, part 29, these witnesses imply membership in simplex 50 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 50 ![[(7, (mkRat 1400 13))], [(1, (mkRat 1900 13))], [(14, (mkRat 14 13)), (16, (mkRat 14 13))], [(10, (mkRat 1400 13))], [(3, (mkRat 3200 13))], [(8, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(18, (mkRat 11 13))], [(16, (mkRat 14 13))]]
/-- At leaf 57 of the 9-atom cover, part 29, these witnesses imply membership in simplex 51 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 51 ![[(7, (mkRat 1400 13))], [(1, (mkRat 1900 13))], [(0, (mkRat 2800 13))], [(10, (mkRat 1400 13))], [(3, (mkRat 3200 13))], [(8, (mkRat 1600 13))], [(17, (mkRat 17 13))], [(12, (mkRat 2200 13))], [(9, (mkRat 2800 13))]]
/-- At leaf 58 of the 9-atom cover, part 29, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(7, (mkRat 1400 13))], [(6, (mkRat 3800 13))], [(10, (mkRat 1400 13))], [(18, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 18 13))], [(8, (mkRat 1800 13))], [(9, (mkRat 2400 13))], [(14, (mkRat 15 13))]]
/-- At leaf 59 of the 9-atom cover, part 29, these witnesses imply membership in simplex 42 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 42 ![[(7, (mkRat 1400 13))], [(6, (mkRat 3800 13))], [(19, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(18, (mkRat 1600 13))], [(15, (mkRat 18 13))], [(8, (mkRat 1800 13))], [(9, (mkRat 2400 13))], [(14, (mkRat 15 13))]]
/-- At leaf 60 of the 9-atom cover, part 29, these witnesses imply membership in simplex 59 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 59 ![[(5, (mkRat 1400 13))], [(19, (mkRat 1600 13))], [(6, (mkRat 3800 13))], [(12, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(15, (mkRat 18 13))], [(8, (mkRat 1800 13))], [(9, (mkRat 2400 13))], [(14, (mkRat 15 13))]]
/-- At leaf 61 of the 9-atom cover, part 29, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(7, (mkRat 1400 13))], [(6, (mkRat 3800 13))], [(10, (mkRat 1400 13))], [(15, (mkRat 16 13))], [(8, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(19, (mkRat 22 13))], [(18, (mkRat 24 13))], [(14, (mkRat 15 13))]]
/-- At leaf 62 of the 9-atom cover, part 29, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(7, (mkRat 1400 13))], [(6, (mkRat 3800 13))], [(10, (mkRat 1400 13))], [(15, (mkRat 16 13))], [(17, (mkRat 16 13))], [(12, (mkRat 1600 13))], [(19, (mkRat 18 13))], [(9, (mkRat 2400 13))], [(14, (mkRat 15 13))]]
/-- At leaf 63 of the 9-atom cover, part 29, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(7, (mkRat 1400 13))], [(6, (mkRat 3800 13))], [(10, (mkRat 1400 13))], [(15, (mkRat 16 13))], [(8, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(18, (mkRat 28 13))], [(19, (mkRat 15 13))]]
/-- At leaf 64 of the 9-atom cover, part 29, these witnesses imply membership in simplex 52 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 52 ![[(7, (mkRat 1400 13))], [(4, (mkRat 3800 39))], [(19, (mkRat 14 39))], [(10, (mkRat 1400 13))], [(15, (mkRat 16 13)), (19, (mkRat 16 39))], [(8, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(16, (mkRat 28 39))]]
/-- At leaf 65 of the 9-atom cover, part 29, these witnesses imply membership in simplex 44 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 44 ![[(7, (mkRat 1400 13))], [(13, (mkRat 3800 13))], [(15, (mkRat 14 13))], [(10, (mkRat 1400 13))], [(8, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(18, (mkRat 22 13))], [(16, (mkRat 24 13))], [(3, (mkRat 3000 13))]]
/-- At leaf 66 of the 9-atom cover, part 29, these witnesses imply membership in simplex 46 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 46 ![[(7, (mkRat 1400 13))], [(13, (mkRat 3800 13))], [(15, (mkRat 14 13))], [(10, (mkRat 1400 13))], [(17, (mkRat 16 13))], [(12, (mkRat 1600 13))], [(18, (mkRat 18 13))], [(9, (mkRat 2400 13))], [(3, (mkRat 3000 13))]]
/-- At leaf 67 of the 9-atom cover, part 29, these witnesses imply membership in simplex 47 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 47 ![[(7, (mkRat 1400 13))], [(13, (mkRat 3800 13))], [(15, (mkRat 14 13))], [(19, (mkRat 14 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 16 13))], [(8, (mkRat 1800 13))], [(9, (mkRat 2400 13))], [(3, (mkRat 3000 13))]]
/-- At leaf 68 of the 9-atom cover, part 29, these witnesses imply membership in simplex 48 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 48 ![[(7, (mkRat 1400 13))], [(13, (mkRat 3800 13))], [(18, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(8, (mkRat 1800 13))], [(9, (mkRat 2400 13))], [(19, (mkRat 16 13))], [(3, (mkRat 3000 13))]]
/-- At leaf 69 of the 9-atom cover, part 29, these witnesses imply membership in simplex 61 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 61 ![[(5, (mkRat 1400 13))], [(18, (mkRat 1600 13))], [(13, (mkRat 3800 13))], [(12, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(8, (mkRat 1800 13))], [(9, (mkRat 2400 13))], [(15, (mkRat 16 13))], [(3, (mkRat 3000 13))]]
/-- At leaf 70 of the 9-atom cover, part 29, these witnesses imply membership in simplex 49 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 49 ![[(7, (mkRat 1400 13))], [(1, (mkRat 1900 13))], [(9, (mkRat 2800 13)), (14, (mkRat 14 13)), (17, (mkRat 14 13))], [(10, (mkRat 1400 13))], [(3, (mkRat 3200 13))], [(8, (mkRat 1600 13))], [(18, (mkRat 8 13))], [(17, (mkRat 11 13))], [(9, (mkRat 2800 13))]]
/-- At leaf 71 of the 9-atom cover, part 29, these witnesses imply membership in simplex 51 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 51 ![[(7, (mkRat 1400 13))], [(1, (mkRat 1900 13))], [(0, (mkRat 2800 13))], [(10, (mkRat 1400 13))], [(3, (mkRat 3200 13))], [(8, (mkRat 1600 13))], [(18, (mkRat 17 13))], [(12, (mkRat 2200 13))], [(9, (mkRat 2800 13))]]
/-- At leaf 72 of the 9-atom cover, part 29, these witnesses imply membership in simplex 45 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 45 ![[(7, (mkRat 1400 13))], [(13, (mkRat 3800 13))], [(15, (mkRat 14 13))], [(10, (mkRat 1400 13))], [(8, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(16, (mkRat 28 13))], [(18, (mkRat 30 13))]]
/-- At leaf 73 of the 9-atom cover, part 29, these witnesses imply membership in simplex 50 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 50 ![[(7, (mkRat 1400 13))], [(1, (mkRat 1900 13))], [(15, (mkRat 14 13)), (16, (mkRat 7 13)), (19, (mkRat 7 13))], [(10, (mkRat 1400 13))], [(3, (mkRat 3200 13))], [(8, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 11 13))], [(19, (mkRat 14 13))]]
/-- At leaf 74 of the 9-atom cover, part 29, these witnesses imply membership in simplex 52 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 52 ![[(7, (mkRat 1400 13))], [(4, (mkRat 3800 39))], [(15, (mkRat 14 13)), (18, (mkRat 28 39))], [(10, (mkRat 1400 13))], [(18, (mkRat 32 39))], [(8, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(19, (mkRat 28 39))]]
/-- At leaf 75 of the 9-atom cover, part 29, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(4, (mkRat 700 3))], [(9, 300)], [(8, (mkRat 800 3))], [(10, (mkRat 700 3))], [(3, (mkRat 1100 3))], [(13, (mkRat 3 2))], [(12, 300)], [(15, 2)], [(0, (mkRat 2200 3))]]
/-- At leaf 76 of the 9-atom cover, part 29, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(4, (mkRat 700 3))], [(9, 300)], [(8, (mkRat 800 3))], [(10, (mkRat 700 3))], [(3, (mkRat 1100 3))], [(13, (mkRat 3 2))], [(6, 300)], [(15, (mkRat 4 3))], [(14, (mkRat 11 6))]]
/-- At leaf 77 of the 9-atom cover, part 29, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf77 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(4, (mkRat 700 3))], [(9, 300)], [(8, (mkRat 800 3))], [(10, (mkRat 700 3))], [(3, (mkRat 1100 3))], [(2, 300)], [(15, 3)], [(14, (mkRat 5 2))], [(0, (mkRat 1600 3))]]
/-- At leaf 78 of the 9-atom cover, part 29, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf78 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(4, (mkRat 700 3))], [(9, 300)], [(8, (mkRat 800 3))], [(1, (mkRat 700 3))], [(15, (mkRat 13 3))], [(3, (mkRat 1100 3))], [(2, 300)], [(6, 500)], [(0, (mkRat 1600 3))]]
/-- At leaf 79 of the 9-atom cover, part 29, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf79 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(4, (mkRat 700 3))], [(9, 300)], [(8, (mkRat 800 3))], [(10, (mkRat 700 3))], [(11, (mkRat 11 6))], [(12, 300)], [(13, (mkRat 7 3))], [(15, 400)], [(0, (mkRat 2200 3))]]
/-- At leaf 80 of the 9-atom cover, part 29, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf80 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(4, (mkRat 700 3))], [(9, 300)], [(8, (mkRat 800 3))], [(10, (mkRat 700 3))], [(11, (mkRat 11 6))], [(12, 300)], [(14, (mkRat 7 3))], [(15, (mkRat 1300 3))], [(2, (mkRat 1100 3))]]
/-- At leaf 81 of the 9-atom cover, part 29, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf81 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(4, (mkRat 700 3))], [(9, 300)], [(8, (mkRat 800 3))], [(10, (mkRat 700 3))], [(11, (mkRat 11 6))], [(6, 300)], [(14, (mkRat 4 3))], [(13, (mkRat 13 6))], [(2, (mkRat 1100 3))]]
/-- At leaf 82 of the 9-atom cover, part 29, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf82 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(4, (mkRat 700 3))], [(9, 300)], [(13, (mkRat 800 3))], [(10, (mkRat 700 3))], [(11, (mkRat 11 6))], [(12, (mkRat 1300 3))], [(14, (mkRat 7 3))], [(15, 400)], [(0, (mkRat 2200 3))]]
/-- At leaf 83 of the 9-atom cover, part 29, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf83 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(4, (mkRat 700 3))], [(9, 300)], [(13, (mkRat 800 3))], [(10, (mkRat 700 3))], [(11, (mkRat 11 6))], [(12, (mkRat 1300 3))], [(6, (mkRat 1400 3))], [(15, (mkRat 1300 3))], [(2, (mkRat 1100 3))]]
/-- At leaf 84 of the 9-atom cover, part 29, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf84 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(4, (mkRat 700 3))], [(9, 300)], [(13, (mkRat 800 3))], [(10, (mkRat 700 3))], [(3, (mkRat 1100 3))], [(15, (mkRat 3 2))], [(12, (mkRat 1100 3))], [(6, 400)], [(0, (mkRat 2200 3))]]
/-- At leaf 85 of the 9-atom cover, part 29, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf85 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(4, (mkRat 700 3))], [(9, 300)], [(13, (mkRat 800 3))], [(10, (mkRat 700 3))], [(11, (mkRat 11 6))], [(15, (mkRat 13 6))], [(14, (mkRat 11 6))], [(6, 400)], [(0, (mkRat 2200 3))]]
/-- At leaf 86 of the 9-atom cover, part 29, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf86 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(4, (mkRat 700 3))], [(5, 300)], [(10, (mkRat 700 3))], [(11, (mkRat 11 6))], [(13, (mkRat 1400 3))], [(8, (mkRat 1300 3))], [(14, (mkRat 7 3))], [(15, 400)], [(0, (mkRat 2200 3))]]
/-- At leaf 87 of the 9-atom cover, part 29, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf87 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(4, (mkRat 700 3))], [(5, 300)], [(10, (mkRat 700 3))], [(11, (mkRat 11 6))], [(13, (mkRat 1400 3))], [(8, (mkRat 1300 3))], [(6, (mkRat 1400 3))], [(15, (mkRat 1300 3))], [(2, (mkRat 1100 3))]]
/-- At leaf 88 of the 9-atom cover, part 29, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf88 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(4, (mkRat 700 3))], [(5, 300)], [(10, (mkRat 700 3))], [(3, (mkRat 1100 3))], [(15, (mkRat 3 2))], [(13, 400)], [(8, (mkRat 1100 3))], [(6, 400)], [(0, (mkRat 2200 3))]]
/-- At leaf 89 of the 9-atom cover, part 29, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf89 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(4, (mkRat 700 3))], [(5, 300)], [(10, (mkRat 700 3))], [(11, (mkRat 11 6))], [(13, (mkRat 1400 3))], [(16, (mkRat 13 6))], [(14, (mkRat 11 6))], [(6, 400)], [(0, (mkRat 2200 3))]]
/-- At leaf 90 of the 9-atom cover, part 29, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf90 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(4, (mkRat 700 3))], [(5, 300)], [(10, (mkRat 700 3))], [(11, (mkRat 11 6))], [(15, (mkRat 7 3))], [(16, 2)], [(8, (mkRat 1100 3))], [(6, 400)], [(0, (mkRat 2200 3))]]
/-- At leaf 91 of the 9-atom cover, part 29, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf91 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(7, (mkRat 700 3))], [(9, 300)], [(13, (mkRat 800 3))], [(10, (mkRat 700 3))], [(11, (mkRat 3 2))], [(14, (mkRat 13 6))], [(15, (mkRat 7 3))], [(12, 400)], [(0, (mkRat 2200 3))]]
/-- At leaf 92 of the 9-atom cover, part 29, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf92 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(7, (mkRat 700 3))], [(9, 300)], [(13, (mkRat 800 3))], [(10, (mkRat 700 3))], [(11, (mkRat 3 2))], [(3, (mkRat 1300 3))], [(15, (mkRat 11 6))], [(6, 400)], [(0, (mkRat 2200 3))]]
/-- At leaf 93 of the 9-atom cover, part 29, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf93 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(7, (mkRat 700 3))], [(9, 300)], [(8, (mkRat 800 3))], [(10, (mkRat 700 3))], [(15, 300)], [(11, (mkRat 5 3))], [(3, (mkRat 1400 3))], [(12, 400)], [(0, (mkRat 2200 3))]]
/-- At leaf 94 of the 9-atom cover, part 29, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf94 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(7, (mkRat 700 3))], [(9, 300)], [(13, (mkRat 800 3))], [(10, (mkRat 700 3))], [(15, 300)], [(14, (mkRat 5 3))], [(3, (mkRat 1400 3))], [(12, 400)], [(0, (mkRat 2200 3))]]
/-- At leaf 95 of the 9-atom cover, part 29, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf95 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(7, (mkRat 700 3))], [(5, 300)], [(13, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(15, (mkRat 3 2))], [(16, (mkRat 13 6))], [(14, (mkRat 7 3))], [(12, 400)], [(0, (mkRat 2200 3))]]
/-- At leaf 96 of the 9-atom cover, part 29, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf96 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(7, (mkRat 700 3))], [(5, 300)], [(13, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(8, 300)], [(16, (mkRat 5 3))], [(3, (mkRat 1400 3))], [(12, 400)], [(0, (mkRat 2200 3))]]
/-- At leaf 97 of the 9-atom cover, part 29, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf97 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(7, (mkRat 700 3))], [(5, 300)], [(11, (mkRat 5 3))], [(10, (mkRat 700 3))], [(15, (mkRat 7 3))], [(8, (mkRat 1300 3))], [(14, (mkRat 7 3))], [(12, 400)], [(0, (mkRat 2200 3))]]
/-- At leaf 98 of the 9-atom cover, part 29, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf98 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(7, (mkRat 700 3))], [(5, 300)], [(13, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(16, (mkRat 3 2))], [(3, (mkRat 1300 3))], [(14, (mkRat 11 6))], [(6, 400)], [(0, (mkRat 2200 3))]]
/-- At leaf 99 of the 9-atom cover, part 29, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf99 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(7, (mkRat 700 3))], [(5, 300)], [(11, (mkRat 5 3))], [(10, (mkRat 700 3))], [(16, (mkRat 7 3))], [(15, (mkRat 13 6))], [(14, (mkRat 11 6))], [(6, 400)], [(0, (mkRat 2200 3))]]
/-- At leaf 100 of the 9-atom cover, part 29, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf100 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(7, (mkRat 700 3))], [(5, 300)], [(11, (mkRat 5 3))], [(10, (mkRat 700 3))], [(3, (mkRat 1400 3))], [(15, 2)], [(8, (mkRat 1100 3))], [(6, 400)], [(0, (mkRat 2200 3))]]
/-- At leaf 101 of the 9-atom cover, part 29, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf101 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(7, (mkRat 700 3))], [(9, 300)], [(8, (mkRat 800 3))], [(10, (mkRat 700 3))], [(14, 300)], [(11, (mkRat 5 3))], [(16, (mkRat 1400 3))], [(12, (mkRat 1300 3))], [(2, (mkRat 1100 3))]]
/-- At leaf 102 of the 9-atom cover, part 29, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf102 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(7, (mkRat 700 3))], [(9, 300)], [(8, (mkRat 800 3))], [(10, (mkRat 700 3))], [(14, 300)], [(15, (mkRat 5 3))], [(16, 300)], [(3, (mkRat 1300 3))], [(2, (mkRat 1100 3))]]
/-- At leaf 103 of the 9-atom cover, part 29, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf103 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(7, (mkRat 700 3))], [(9, 300)], [(8, (mkRat 800 3))], [(10, (mkRat 700 3))], [(6, 300)], [(15, (mkRat 4 3))], [(11, (mkRat 3 2))], [(3, (mkRat 1300 3))], [(2, (mkRat 1100 3))]]
/-- At leaf 104 of the 9-atom cover, part 29, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf104 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(7, (mkRat 700 3))], [(9, 300)], [(13, (mkRat 800 3))], [(10, (mkRat 700 3))], [(11, (mkRat 3 2))], [(15, (mkRat 13 6))], [(6, (mkRat 1400 3))], [(12, (mkRat 1300 3))], [(2, (mkRat 1100 3))]]
/-- At leaf 105 of the 9-atom cover, part 29, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf105 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(7, (mkRat 700 3))], [(9, 300)], [(13, (mkRat 800 3))], [(10, (mkRat 700 3))], [(14, 300)], [(15, (mkRat 5 3))], [(16, (mkRat 1400 3))], [(12, (mkRat 1300 3))], [(2, (mkRat 1100 3))]]
/-- At leaf 106 of the 9-atom cover, part 29, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf106 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(7, (mkRat 700 3))], [(9, 300)], [(13, (mkRat 800 3))], [(10, (mkRat 700 3))], [(14, 300)], [(6, (mkRat 1000 3))], [(16, 300)], [(3, (mkRat 1300 3))], [(2, (mkRat 1100 3))]]
/-- At leaf 107 of the 9-atom cover, part 29, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf107 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(7, (mkRat 700 3))], [(5, 300)], [(13, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(15, (mkRat 3 2))], [(14, (mkRat 13 6))], [(6, (mkRat 1400 3))], [(12, (mkRat 1300 3))], [(2, (mkRat 1100 3))]]
/-- At leaf 108 of the 9-atom cover, part 29, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf108 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(7, (mkRat 700 3))], [(5, 300)], [(11, (mkRat 5 3))], [(10, (mkRat 700 3))], [(15, (mkRat 7 3))], [(8, (mkRat 1300 3))], [(6, (mkRat 1400 3))], [(12, (mkRat 1300 3))], [(2, (mkRat 1100 3))]]
/-- At leaf 109 of the 9-atom cover, part 29, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf109 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(7, (mkRat 700 3))], [(5, 300)], [(13, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(8, 300)], [(14, (mkRat 5 3))], [(15, (mkRat 1400 3))], [(12, (mkRat 1300 3))], [(2, (mkRat 1100 3))]]
/-- At leaf 110 of the 9-atom cover, part 29, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf110 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(7, (mkRat 700 3))], [(5, 300)], [(13, (mkRat 1000 3))], [(10, (mkRat 700 3))], [(8, 300)], [(6, (mkRat 1000 3))], [(15, 300)], [(3, (mkRat 1300 3))], [(2, (mkRat 1100 3))]]
/-- At leaf 111 of the 9-atom cover, part 29, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf111 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(6, (mkRat 700 3))], [(11, 300)], [(10, (mkRat 800 3))], [(4, (mkRat 700 3))], [(9, 300)], [(12, 400)], [(14, (mkRat 1400 3))], [(15, (mkRat 4 3))], [(8, 300)]]
/-- At leaf 112 of the 9-atom cover, part 29, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf112 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(6, (mkRat 700 3))], [(11, 300)], [(13, (mkRat 4 3))], [(4, (mkRat 700 3))], [(15, (mkRat 3 2))], [(9, 300)], [(12, 400)], [(14, (mkRat 1400 3))], [(2, 300)]]
/-- At leaf 113 of the 9-atom cover, part 29, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf113 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(6, (mkRat 700 3))], [(11, 300)], [(10, (mkRat 800 3))], [(4, (mkRat 700 3))], [(9, 300)], [(3, 400)], [(14, (mkRat 700 3))], [(16, (mkRat 4 3))], [(15, 3)]]
/-- At leaf 114 of the 9-atom cover, part 29, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf114 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(6, (mkRat 700 3))], [(11, 300)], [(13, (mkRat 4 3))], [(4, (mkRat 700 3))], [(16, (mkRat 3 2))], [(9, 300)], [(3, 400)], [(14, (mkRat 700 3))], [(7, 300)]]
/-- At leaf 115 of the 9-atom cover, part 29, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf115 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(6, (mkRat 700 3))], [(11, 300)], [(10, (mkRat 800 3))], [(4, (mkRat 700 3))], [(9, 300)], [(16, 4)], [(8, (mkRat 700 3))], [(7, (mkRat 800 3))], [(15, 6)]]
/-- At leaf 116 of the 9-atom cover, part 29, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf116 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(6, (mkRat 700 3))], [(11, 300)], [(10, (mkRat 800 3))], [(5, (mkRat 700 3))], [(9, 300)], [(8, (mkRat 700 3))], [(7, (mkRat 800 3))], [(16, (mkRat 13 3))], [(3, 600)]]
/-- At leaf 117 of the 9-atom cover, part 29, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf117 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(6, (mkRat 700 3))], [(14, 300)], [(13, (mkRat 5 3))], [(4, (mkRat 700 3))], [(10, 300)], [(9, 300)], [(12, 400)], [(15, (mkRat 1400 3))], [(2, 300)]]
/-- At leaf 118 of the 9-atom cover, part 29, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf118 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(6, (mkRat 700 3))], [(14, 300)], [(13, (mkRat 5 3))], [(4, (mkRat 700 3))], [(10, 300)], [(9, 300)], [(3, 400)], [(15, (mkRat 700 3))], [(7, 300)]]
/-- At leaf 119 of the 9-atom cover, part 29, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf119 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(0, (mkRat 700 3))], [(11, (mkRat 1000 3))], [(4, (mkRat 700 3))], [(10, 300)], [(9, 300)], [(3, 400)], [(15, (mkRat 700 3))], [(16, (mkRat 3 2))], [(14, (mkRat 1000 3))]]
/-- At leaf 120 of the 9-atom cover, part 29, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf120 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(0, (mkRat 700 3))], [(11, (mkRat 1000 3))], [(4, (mkRat 700 3))], [(10, 300)], [(9, 300)], [(3, 400)], [(2, (mkRat 700 3))], [(16, (mkRat 4 3))], [(7, (mkRat 1000 3))]]
/-- At leaf 121 of the 9-atom cover, part 29, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf121 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(0, (mkRat 700 3))], [(11, (mkRat 1000 3))], [(4, (mkRat 700 3))], [(10, 300)], [(9, 300)], [(12, 400), (14, 400)], [(15, (mkRat 1400 3))], [(2, 300)], [(14, (mkRat 1000 3))]]
/-- At leaf 122 of the 9-atom cover, part 29, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf122 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(6, (mkRat 700 3))], [(11, 300)], [(10, (mkRat 800 3))], [(4, (mkRat 700 3))], [(13, 300), (14, 300)], [(12, (mkRat 1100 3))], [(3, (mkRat 1400 3))], [(15, (mkRat 4 3))], [(8, 300)]]
/-- At leaf 123 of the 9-atom cover, part 29, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf123 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(6, (mkRat 700 3))], [(11, 300)], [(16, (mkRat 4 3))], [(4, (mkRat 700 3))], [(15, (mkRat 3 2))], [(13, 300), (14, 300)], [(12, (mkRat 1100 3))], [(3, (mkRat 1400 3))], [(2, 300)]]
/-- At leaf 124 of the 9-atom cover, part 29, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf124 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(6, (mkRat 700 3))], [(14, 300)], [(16, (mkRat 5 3))], [(4, (mkRat 700 3))], [(10, 300)], [(13, 300), (14, 300)], [(12, (mkRat 1100 3))], [(3, (mkRat 1400 3))], [(2, 300)]]
/-- At leaf 125 of the 9-atom cover, part 29, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf125 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(0, (mkRat 700 3))], [(11, (mkRat 1000 3))], [(4, (mkRat 700 3))], [(10, 300)], [(9, 300)], [(3, 400)], [(15, (mkRat 700 3))], [(16, (mkRat 3 2))], [(14, (mkRat 1000 3))]]
/-- At leaf 126 of the 9-atom cover, part 29, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf126 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(0, (mkRat 700 3))], [(11, (mkRat 1000 3))], [(4, (mkRat 700 3))], [(10, 300)], [(9, 300)], [(3, 400)], [(2, (mkRat 700 3))], [(16, (mkRat 4 3))], [(7, (mkRat 1000 3))]]
/-- At leaf 127 of the 9-atom cover, part 29, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf127 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(0, (mkRat 700 3))], [(11, (mkRat 1000 3))], [(4, (mkRat 700 3))], [(10, 300)], [(9, 300)], [(16, 400)], [(15, (mkRat 1400 3))], [(2, 300)], [(14, (mkRat 1000 3))]]
/-- At leaf 128 of the 9-atom cover, part 29, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf128 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(0, (mkRat 700 3))], [(11, (mkRat 1000 3))], [(4, (mkRat 700 3))], [(10, 300)], [(13, 300)], [(16, (mkRat 1100 3))], [(3, (mkRat 1400 3))], [(2, 300)], [(14, (mkRat 1000 3))]]
/-- At leaf 129 of the 9-atom cover, part 29, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf129 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(6, (mkRat 700 3))], [(11, 300)], [(10, (mkRat 800 3))], [(4, (mkRat 700 3))], [(14, 300)], [(12, (mkRat 1100 3))], [(3, (mkRat 1400 3))], [(15, (mkRat 4 3))], [(8, 300)]]
/-- At leaf 130 of the 9-atom cover, part 29, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf130 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(6, (mkRat 700 3))], [(11, 300)], [(16, (mkRat 4 3))], [(4, (mkRat 700 3))], [(15, (mkRat 3 2))], [(14, 300)], [(12, (mkRat 1100 3))], [(3, (mkRat 1400 3))], [(2, 300)]]
/-- At leaf 131 of the 9-atom cover, part 29, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf131 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(6, (mkRat 700 3))], [(13, 300), (14, 300)], [(16, (mkRat 5 3))], [(4, (mkRat 700 3))], [(10, 300)], [(14, 300)], [(12, (mkRat 1100 3))], [(3, (mkRat 1400 3))], [(2, 300)]]
/-- At leaf 132 of the 9-atom cover, part 29, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf132 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(1, (mkRat 700 3))], [(11, 300)], [(10, (mkRat 800 3))], [(4, (mkRat 700 3))], [(9, (mkRat 1100 3))], [(3, (mkRat 1400 3))], [(15, (mkRat 4 3))], [(16, 3)], [(14, (mkRat 1000 3))]]
/-- At leaf 133 of the 9-atom cover, part 29, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf133 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(1, (mkRat 700 3))], [(11, 300)], [(10, (mkRat 800 3))], [(4, (mkRat 700 3))], [(9, (mkRat 1100 3))], [(3, (mkRat 1400 3))], [(2, (mkRat 800 3))], [(16, 3)], [(8, (mkRat 1000 3))]]
/-- At leaf 134 of the 9-atom cover, part 29, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf134 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(1, (mkRat 700 3))], [(11, 300)], [(16, (mkRat 4 3))], [(4, (mkRat 700 3))], [(15, (mkRat 3 2))], [(9, (mkRat 1100 3))], [(3, (mkRat 1400 3))], [(2, 300)], [(14, (mkRat 1000 3))]]
/-- At leaf 135 of the 9-atom cover, part 29, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf135 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(1, (mkRat 700 3))], [(13, 300)], [(16, (mkRat 5 3))], [(4, (mkRat 700 3))], [(10, 300)], [(9, (mkRat 1100 3))], [(3, (mkRat 1400 3))], [(2, 300)], [(14, (mkRat 1000 3))]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 9-atom cover, part 29. -/
noncomputable def simplexGroup01 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15]
/-- The list of simplices charged together as group 2 of the 9-atom cover, part 29. -/
noncomputable def simplexGroup02 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20, quadratureSimplex21, quadratureSimplex22, quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27, quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31]
/-- The list of simplices charged together as group 3 of the 9-atom cover, part 29. -/
noncomputable def simplexGroup03 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36, quadratureSimplex37, quadratureSimplex38, quadratureSimplex39, quadratureSimplex40, quadratureSimplex41, quadratureSimplex42, quadratureSimplex43, quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47]
/-- The list of simplices charged together as group 4 of the 9-atom cover, part 29. -/
noncomputable def simplexGroup04 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex48, quadratureSimplex49, quadratureSimplex50, quadratureSimplex51, quadratureSimplex52, quadratureSimplex53, quadratureSimplex54, quadratureSimplex55, quadratureSimplex56, quadratureSimplex57, quadratureSimplex58, quadratureSimplex59, quadratureSimplex60, quadratureSimplex61]
/-- Affine form for split 1 of table row 97 in the 9-atom cover, part 29, with opposite signs on the two branches. -/
noncomputable def certificate97Cut01 : CubeRootCellForm 8 :=
  ![-1, -1, 0, 0, 1, 0, 0, 0, 0]

end LeanGoldbach.CubeRootNinePolytopePart29
