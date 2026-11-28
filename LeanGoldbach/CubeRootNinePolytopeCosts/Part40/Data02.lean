/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part40.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart40

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex36 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow63, coordinateRow90, coordinateRow73, coordinateRow65],
       ![coordinateRow66, coordinateRow91, coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow74, coordinateRow93, coordinateRow94, coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex37 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow90, coordinateRow79, coordinateRow73, coordinateRow65],
       ![coordinateRow66, coordinateRow91, coordinateRow68, coordinateRow69, coordinateRow80, coordinateRow93, coordinateRow81, coordinateRow95, coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex38 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow90, coordinateRow79, coordinateRow73, coordinateRow86, coordinateRow65],
       ![coordinateRow66, coordinateRow91, coordinateRow68, coordinateRow84, coordinateRow93, coordinateRow85, coordinateRow95, coordinateRow87, coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex39 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow57, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow63, coordinateRow90, coordinateRow96, coordinateRow64, coordinateRow65],
       ![coordinateRow97, coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow92, coordinateRow98, ![(mkRat (-391) 4), (mkRat (-391) 4), (mkRat 2227 12), (mkRat 2227 12), (mkRat (-4573) 12), (mkRat (-4573) 12), (mkRat 5627 12), (mkRat (-391) 4), (mkRat (-391) 4)], ![(mkRat (-993) 4), (mkRat (-993) 4), (mkRat (-393) 4), (mkRat (-393) 4), (mkRat 807 4), (mkRat (-393) 4), (mkRat (-2193) 4), (mkRat 2607 4), (mkRat 207 4)], ![(mkRat 4303 12), (mkRat 4303 12), (mkRat 1703 12), (mkRat 1703 12), (mkRat (-3497) 12), (mkRat 1703 12), (mkRat (-299) 4), (mkRat (-299) 4), (mkRat (-299) 4)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex40 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow57, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow63, coordinateRow90, coordinateRow96, coordinateRow99, coordinateRow65],
       ![coordinateRow97, coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow92, coordinateRow98, ![(mkRat (-1700) 3), (mkRat (-1700) 3), 0, 0, 0, (mkRat (-1700) 3), (mkRat (-1700) 3), (mkRat 3400 3), 0], ![(mkRat 2317 4), (mkRat 2317 4), (mkRat 917 4), (mkRat 917 4), (mkRat (-1883) 4), (mkRat 917 4), (mkRat 5117 4), (mkRat (-6083) 4), (mkRat (-483) 4)], coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex41 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow57, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow63, coordinateRow90, coordinateRow99, coordinateRow73, coordinateRow65],
       ![coordinateRow97, coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow74, coordinateRow98, coordinateRow100, coordinateRow94, coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex42 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow57, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow90, coordinateRow99, coordinateRow79, coordinateRow73, coordinateRow65],
       ![coordinateRow97, coordinateRow68, coordinateRow69, coordinateRow80, coordinateRow98, coordinateRow100, coordinateRow81, coordinateRow95, coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex43 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow57, coordinateRow59, coordinateRow60, coordinateRow90, coordinateRow99, coordinateRow79, coordinateRow73, coordinateRow86, coordinateRow65],
       ![coordinateRow97, coordinateRow68, coordinateRow84, coordinateRow98, coordinateRow100, coordinateRow85, coordinateRow95, coordinateRow87, coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex44 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow63, coordinateRow90, coordinateRow96, coordinateRow64],
       ![coordinateRow101, ![(mkRat (-993) 2), (mkRat (-993) 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2), (mkRat 207 2)], coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow92, ![(mkRat 2317 3), (mkRat 2317 3), (mkRat 917 3), -161, -161, (mkRat 917 3), -161, -161, -161], ![(mkRat (-1700) 3), (mkRat (-1700) 3), 0, 0, 0, (mkRat (-1700) 3), (mkRat 1700 3), 0, 0], coordinateRow102], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex45 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow61, coordinateRow63, ![(mkRat 3 80), (mkRat 3 80), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 77 400), (mkRat 77 400), (mkRat 77 400)], coordinateRow96, coordinateRow64],
       ![coordinateRow101, coordinateRow67, coordinateRow68, coordinateRow69, coordinateRow70, coordinateRow92, ![-662, -662, -262, 138, 138, -262, 138, 138, 138], ![(mkRat 2227 6), (mkRat 2227 6), (mkRat 2227 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6), (mkRat (-391) 2), (mkRat (-391) 2)], coordinateRow102], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex46 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow112, coordinateRow113, coordinateRow114, coordinateRow115],
       ![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow121, ![(mkRat (-1300) 3), (mkRat 1300 3), (mkRat (-1300) 3), 0, (mkRat (-1300) 3), 0, 0, 0, (mkRat 1300 3)], coordinateRow122, coordinateRow123], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex47 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow112, coordinateRow113, coordinateRow124, coordinateRow115],
       ![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow120, coordinateRow121, ![(mkRat (-1300) 3), 0, 0, 0, 0, (mkRat (-1300) 3), 0, 0, (mkRat 1300 3)], coordinateRow125, coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex48 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow127, coordinateRow112, coordinateRow114, coordinateRow115],
       ![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow119, coordinateRow128, coordinateRow129, coordinateRow121, ![(mkRat (-1100) 3), 0, 0, 0, 0, (mkRat (-1100) 3), 0, 0, (mkRat 1100 3)], coordinateRow123], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex49 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow110, coordinateRow130, coordinateRow112, coordinateRow113, coordinateRow114, coordinateRow115],
       ![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow131, coordinateRow132, coordinateRow121, coordinateRow133, coordinateRow122, coordinateRow123], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex50 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow110, coordinateRow130, coordinateRow112, coordinateRow113, coordinateRow124, coordinateRow115],
       ![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow131, coordinateRow132, coordinateRow121, ![(mkRat (-1300) 3), 0, (mkRat 1300 3), 0, (mkRat 1300 3), (mkRat (-1300) 3), 0, 0, 0], coordinateRow125, coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex51 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow110, coordinateRow130, coordinateRow112, coordinateRow134, coordinateRow124, coordinateRow115],
       ![coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow131, ![-300, 0, 0, 0, 0, -300, 0, 0, 300], coordinateRow121, ![500, 0, -500, 0, -500, 500, 0, 0, 0], coordinateRow135, coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex52 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow127, coordinateRow112, ![(mkRat 103 2600), (mkRat 103 2600), (mkRat 103 2600), (mkRat 97 1300), (mkRat 2 13), (mkRat 2 13), (mkRat 2 13), (mkRat 2 13), (mkRat 497 2600)], coordinateRow136],
       ![coordinateRow116, coordinateRow117, coordinateRow137, coordinateRow119, coordinateRow128, coordinateRow138, coordinateRow121, ![(mkRat 1300 3), 0, 0, 0, (mkRat 1300 3), 0, 0, 0, (mkRat (-1300) 3)], ![0, 0, 0, 0, -700, 700, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex53 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow127, coordinateRow112, coordinateRow136, coordinateRow115],
       ![coordinateRow116, coordinateRow117, coordinateRow137, coordinateRow119, coordinateRow128, coordinateRow129, coordinateRow121, coordinateRow139, ![(mkRat (-1700) 3), 0, 0, 0, (mkRat (-1700) 3), 0, 0, 0, (mkRat 1700 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex54 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow110, coordinateRow111, coordinateRow112, coordinateRow136, coordinateRow124, coordinateRow115],
       ![coordinateRow116, coordinateRow117, coordinateRow137, coordinateRow119, coordinateRow120, coordinateRow121, coordinateRow139, ![(mkRat (-1900) 3), (mkRat 1900 3), (mkRat (-1900) 3), 0, (mkRat (-1900) 3), 0, 0, 0, (mkRat 1900 3)], coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex55 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow110, coordinateRow112, coordinateRow136, coordinateRow134, coordinateRow124, coordinateRow115],
       ![coordinateRow116, coordinateRow117, coordinateRow137, coordinateRow131, coordinateRow121, coordinateRow139, ![0, 0, -500, 0, -500, 0, 0, 0, 500], coordinateRow135, coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex56 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow142, coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow147, coordinateRow148, coordinateRow149, coordinateRow150],
       ![coordinateRow151, coordinateRow152, coordinateRow153, coordinateRow92, coordinateRow154, coordinateRow138, ![(mkRat 1400 3), 0, 0, 0, (mkRat 1400 3), 0, (mkRat (-1400) 3), 0, 0], coordinateRow155, ![(mkRat (-1700) 3), 0, 0, (mkRat (-1700) 3), 0, 0, (mkRat 1700 3), 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex57 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow142, coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow147, coordinateRow148, coordinateRow149, ![(mkRat 39 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 19 125), (mkRat 193 1000), (mkRat 193 1000)]],
       ![coordinateRow151, coordinateRow152, coordinateRow153, coordinateRow92, coordinateRow154, coordinateRow138, coordinateRow98, ![-207, -207, -207, -207, -207, -207, 393, 393, -207], ![500, 0, 0, 500, 0, 0, -500, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex58 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow142, coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow147, coordinateRow149, coordinateRow156, coordinateRow150],
       ![coordinateRow151, coordinateRow152, coordinateRow153, coordinateRow92, coordinateRow154, ![300, -300, 300, 0, 300, 0, -300, 0, 0], coordinateRow155, ![-400, 0, 0, 0, -400, 0, 400, 0, 0], coordinateRow157], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex59 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow142, coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow149, coordinateRow158, coordinateRow156, coordinateRow150],
       ![coordinateRow151, coordinateRow152, coordinateRow153, coordinateRow92, ![0, 0, 400, 0, 400, 0, -400, 0, 0], coordinateRow155, ![-500, 500, -500, 0, -500, 0, 500, 0, 0], coordinateRow159, coordinateRow157], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex60 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow142, coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow149, ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 47 300), (mkRat 23 120), (mkRat 23 120)], coordinateRow158, coordinateRow156, coordinateRow150],
       ![coordinateRow151, coordinateRow152, ![131, 131, 131, 131, 131, -69, -69, -69, -69], coordinateRow92, coordinateRow155, ![0, 0, -300, 0, -300, 0, 300, 0, 0], ![-500, 500, 0, 0, 0, 0, 0, 0, 0], coordinateRow159, coordinateRow157], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex61 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow160, coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow165, coordinateRow166, coordinateRow167, coordinateRow168],
       ![coordinateRow116, coordinateRow169, coordinateRow117, coordinateRow170, coordinateRow126, coordinateRow171, ![(mkRat 917 3), (mkRat 917 3), (mkRat (-1883) 3), (mkRat 917 3), (mkRat (-1883) 3), (mkRat 917 3), (mkRat 917 3), -161, -161], coordinateRow172, ![(mkRat (-2489) 6), (mkRat (-2489) 6), (mkRat 5111 6), (mkRat (-2489) 6), (mkRat 5111 6), (mkRat (-6289) 6), (mkRat 437 2), (mkRat 437 2), (mkRat 437 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex62 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow160, coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow165, coordinateRow166, coordinateRow167, coordinateRow173],
       ![coordinateRow116, coordinateRow169, coordinateRow117, coordinateRow170, coordinateRow126, coordinateRow171, coordinateRow121, ![0, 0, 600, 0, 600, -600, 0, 0, 0], ![(mkRat 1703 6), (mkRat 1703 6), (mkRat (-3497) 6), (mkRat 1703 6), (mkRat (-3497) 6), (mkRat 4303 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex63 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow160, coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow165, ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 159 1400), (mkRat 159 1400), (mkRat 27 175), (mkRat 27 175), (mkRat 27 175), (mkRat 269 1400)], coordinateRow166, coordinateRow173],
       ![coordinateRow116, coordinateRow169, coordinateRow117, coordinateRow170, coordinateRow126, coordinateRow133, ![0, 0, -700, 0, -700, 700, 0, 0, 0], coordinateRow121, ![(mkRat 1703 6), (mkRat 1703 6), (mkRat 1703 6), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex64 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow160, coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow166, coordinateRow174, coordinateRow167, coordinateRow168],
       ![coordinateRow116, coordinateRow169, coordinateRow117, coordinateRow170, coordinateRow175, coordinateRow176, coordinateRow177, coordinateRow172, coordinateRow178], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex65 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow160, coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow166, coordinateRow174, coordinateRow167, coordinateRow173],
       ![coordinateRow116, coordinateRow169, coordinateRow117, coordinateRow170, coordinateRow175, coordinateRow121, coordinateRow177, coordinateRow179, coordinateRow180], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex66 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow160, coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow165, coordinateRow174, coordinateRow167, coordinateRow168],
       ![coordinateRow116, coordinateRow169, coordinateRow117, coordinateRow170, ![(mkRat 2227 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6), (mkRat (-4573) 6), (mkRat 2227 6), (mkRat 2227 6), (mkRat (-391) 2), (mkRat (-391) 2)], coordinateRow181, ![(mkRat (-393) 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2)], coordinateRow172, coordinateRow182], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex67 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow160, coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow166, coordinateRow183, coordinateRow174, coordinateRow167, coordinateRow168],
       ![coordinateRow116, coordinateRow169, coordinateRow117, coordinateRow184, coordinateRow176, coordinateRow185, coordinateRow138, coordinateRow172, coordinateRow178], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow160, coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow166, coordinateRow183, coordinateRow174, coordinateRow167, coordinateRow173],
       ![coordinateRow116, coordinateRow169, coordinateRow117, coordinateRow184, coordinateRow121, coordinateRow185, coordinateRow138, coordinateRow179, coordinateRow180], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow160, coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow165, coordinateRow183, coordinateRow174, coordinateRow167, coordinateRow168],
       ![coordinateRow116, coordinateRow169, coordinateRow117, ![(mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2)], coordinateRow181, ![(mkRat (-917) 6), (mkRat 161 2), (mkRat 161 2), (mkRat (-917) 6), (mkRat 1883 6), (mkRat (-917) 6), (mkRat (-917) 6), (mkRat 161 2), (mkRat 161 2)], coordinateRow138, coordinateRow172, coordinateRow182], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow160, coordinateRow161, coordinateRow162, coordinateRow166, coordinateRow183, coordinateRow174, coordinateRow186, coordinateRow167, coordinateRow168],
       ![coordinateRow116, coordinateRow187, coordinateRow117, coordinateRow188, coordinateRow189, coordinateRow138, coordinateRow190, ![-207, 393, -207, -207, -207, 993, -207, -207, -207], ![(mkRat (-2489) 6), (mkRat 437 2), (mkRat 437 2), (mkRat 437 2), (mkRat 437 2), (mkRat (-6289) 6), (mkRat 437 2), (mkRat 437 2), (mkRat 437 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow160, coordinateRow161, coordinateRow162, coordinateRow166, coordinateRow183, coordinateRow174, coordinateRow186, ![(mkRat 39 1000), (mkRat 39 1000), (mkRat 39 1000), (mkRat 23 200), (mkRat 23 200), (mkRat 19 125), (mkRat 77 500), (mkRat 77 500), (mkRat 193 1000)], coordinateRow168],
       ![coordinateRow116, coordinateRow187, coordinateRow117, coordinateRow188, coordinateRow189, coordinateRow138, coordinateRow191, ![(mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-1655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2)], coordinateRow135], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow160, coordinateRow161, coordinateRow162, coordinateRow166, coordinateRow183, coordinateRow174, coordinateRow186, coordinateRow167, coordinateRow173],
       ![coordinateRow116, coordinateRow187, coordinateRow117, coordinateRow121, coordinateRow189, coordinateRow138, coordinateRow190, coordinateRow179, ![(mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 4303 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex73 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow195, coordinateRow196, coordinateRow197, coordinateRow198, coordinateRow199, coordinateRow200, coordinateRow201, coordinateRow202, coordinateRow203],
       ![coordinateRow116, coordinateRow204, coordinateRow92, coordinateRow189, coordinateRow85, coordinateRow89, ![(mkRat 299 2), (mkRat 299 2), (mkRat (-4303) 6), (mkRat (-2301) 2), (mkRat 299 2), (mkRat (-4303) 6), (mkRat 2899 2), (mkRat 299 2), (mkRat 299 2)], ![393, -207, 393, 993, -207, 993, -1407, -207, -207], coordinateRow205], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow195, coordinateRow196, coordinateRow197, coordinateRow198, coordinateRow199, coordinateRow200, coordinateRow201, coordinateRow206, coordinateRow207],
       ![coordinateRow116, coordinateRow204, coordinateRow92, coordinateRow189, coordinateRow85, coordinateRow89, coordinateRow180, ![(mkRat (-3013) 6), (mkRat 529 2), (mkRat (-3013) 6), (mkRat (-7613) 6), (mkRat 529 2), (mkRat (-3013) 6), (mkRat 6187 6), (mkRat 529 2), (mkRat 529 2)], coordinateRow208], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow195, coordinateRow196, coordinateRow197, coordinateRow198, coordinateRow199, coordinateRow200, coordinateRow201, coordinateRow203, coordinateRow207],
       ![coordinateRow116, coordinateRow204, coordinateRow92, coordinateRow189, coordinateRow85, coordinateRow89, ![(mkRat 1300 3), 0, (mkRat (-1300) 3), (mkRat (-1300) 3), 0, 0, (mkRat 1300 3), 0, 0], ![(mkRat 1310 3), -230, (mkRat 1310 3), (mkRat 3310 3), -230, (mkRat 1310 3), (mkRat (-2690) 3), -230, -230], ![(mkRat (-655) 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-1655) 2), (mkRat 345 2), (mkRat (-1655) 2), (mkRat 2345 2), (mkRat 345 2), (mkRat 345 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow195, coordinateRow196, coordinateRow197, coordinateRow198, coordinateRow199, coordinateRow200, coordinateRow202, coordinateRow203, coordinateRow209],
       ![coordinateRow116, coordinateRow204, coordinateRow92, coordinateRow189, coordinateRow85, ![92, 92, (mkRat (-1324) 3), -708, 92, (mkRat (-1324) 3), (mkRat 1076 3), (mkRat 1876 3), 92], coordinateRow210, coordinateRow205, ![(mkRat (-299) 2), (mkRat (-299) 2), (mkRat 4303 6), (mkRat 2301 2), (mkRat (-299) 2), (mkRat 4303 6), (mkRat (-2899) 2), (mkRat (-299) 2), (mkRat (-299) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex77 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow195, coordinateRow196, coordinateRow197, coordinateRow198, coordinateRow199, coordinateRow200, coordinateRow206, coordinateRow207, coordinateRow211],
       ![coordinateRow116, coordinateRow204, coordinateRow92, coordinateRow189, coordinateRow212, coordinateRow89, coordinateRow213, coordinateRow208, coordinateRow178], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex78 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow195, coordinateRow196, coordinateRow197, coordinateRow198, coordinateRow199, coordinateRow200, coordinateRow214, coordinateRow206, coordinateRow215],
       ![coordinateRow116, coordinateRow204, coordinateRow92, coordinateRow216, coordinateRow212, coordinateRow89, ![(mkRat (-3641) 6), (mkRat 253 2), (mkRat 253 2), (mkRat (-1441) 6), (mkRat 253 2), (mkRat (-1441) 6), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2)], coordinateRow217, ![500, 0, -500, -500, 0, 500, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex79 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow195, coordinateRow196, coordinateRow197, coordinateRow198, coordinateRow199, coordinateRow200, coordinateRow214, coordinateRow206, coordinateRow211],
       ![coordinateRow116, coordinateRow204, coordinateRow92, coordinateRow216, coordinateRow212, coordinateRow89, coordinateRow218, coordinateRow213, ![(mkRat (-1900) 3), 0, (mkRat 1900 3), (mkRat 1900 3), 0, (mkRat (-1900) 3), 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex80 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow195, coordinateRow196, coordinateRow197, coordinateRow198, coordinateRow199, coordinateRow200, coordinateRow201, coordinateRow206, coordinateRow215],
       ![coordinateRow116, coordinateRow204, coordinateRow92, coordinateRow216, coordinateRow85, coordinateRow89, coordinateRow180, coordinateRow217, ![(mkRat (-655) 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-1655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex81 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow195, coordinateRow196, coordinateRow197, coordinateRow198, coordinateRow199, coordinateRow219, coordinateRow202, coordinateRow203, coordinateRow209],
       ![coordinateRow116, coordinateRow204, ![(mkRat 207 2), (mkRat 207 2), (mkRat (-993) 2), (mkRat (-1593) 2), (mkRat 207 2), (mkRat (-993) 2), (mkRat 807 2), (mkRat 807 2), (mkRat 807 2)], coordinateRow189, coordinateRow85, ![-161, -161, (mkRat 2317 3), 1239, -161, (mkRat 2317 3), (mkRat (-1883) 3), (mkRat (-3283) 3), -161], coordinateRow210, coordinateRow205, coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex82 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow195, coordinateRow196, coordinateRow197, coordinateRow198, coordinateRow220, coordinateRow199, coordinateRow200, coordinateRow203, coordinateRow209],
       ![coordinateRow116, coordinateRow221, coordinateRow92, coordinateRow189, coordinateRow222, coordinateRow85, ![-708, 92, (mkRat 1076 3), 92, 92, (mkRat (-1324) 3), (mkRat (-1324) 3), (mkRat 1876 3), 92], coordinateRow205, ![(mkRat 2301 2), (mkRat (-299) 2), (mkRat (-3497) 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 4303 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex83 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow195, coordinateRow196, coordinateRow197, coordinateRow198, coordinateRow220, coordinateRow199, coordinateRow200, coordinateRow203, coordinateRow207],
       ![coordinateRow116, coordinateRow221, coordinateRow92, coordinateRow189, coordinateRow222, coordinateRow85, coordinateRow89, ![1770, -230, (mkRat (-2690) 3), -230, -230, (mkRat 1310 3), (mkRat 1310 3), -230, -230], ![(mkRat (-2655) 2), (mkRat 345 2), (mkRat 1345 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-1655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex84 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow195, coordinateRow196, coordinateRow197, coordinateRow198, coordinateRow220, coordinateRow199, coordinateRow200, coordinateRow207, coordinateRow211],
       ![coordinateRow116, coordinateRow221, coordinateRow92, coordinateRow189, coordinateRow222, ![(mkRat 993 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)], coordinateRow89, ![(mkRat 2655 2), (mkRat (-345) 2), (mkRat (-1345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 1655 2), (mkRat (-345) 2), (mkRat (-345) 2)], ![(mkRat (-3363) 2), (mkRat 437 2), (mkRat 5111 6), (mkRat 437 2), (mkRat 437 2), (mkRat (-2489) 6), (mkRat (-2489) 6), (mkRat 437 2), (mkRat 437 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex85 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow195, coordinateRow196, coordinateRow197, coordinateRow198, coordinateRow220, coordinateRow223, coordinateRow224, coordinateRow200, coordinateRow211],
       ![coordinateRow116, coordinateRow221, coordinateRow92, coordinateRow189, coordinateRow191, ![(mkRat (-393) 2), (mkRat (-993) 2), (mkRat 807 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-993) 2), (mkRat 207 2), (mkRat 207 2), (mkRat 207 2)], ![(mkRat (-1300) 3), (mkRat 1300 3), 0, 0, 0, (mkRat 1300 3), (mkRat (-1300) 3), 0, 0], coordinateRow89, coordinateRow182], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex86 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow195, coordinateRow196, coordinateRow197, coordinateRow198, coordinateRow220, coordinateRow223, coordinateRow200, coordinateRow207, coordinateRow211],
       ![coordinateRow116, coordinateRow221, coordinateRow92, coordinateRow189, coordinateRow191, ![(mkRat (-993) 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2)], coordinateRow89, ![500, -500, 0, 0, 0, -500, 500, 0, 0], coordinateRow135], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 87 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex87 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow195, coordinateRow196, coordinateRow197, coordinateRow198, coordinateRow220, coordinateRow199, coordinateRow224, coordinateRow200, coordinateRow211],
       ![coordinateRow116, coordinateRow221, coordinateRow92, coordinateRow189, ![(mkRat 917 6), (mkRat (-161) 2), (mkRat 917 6), (mkRat 2317 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2)], ![(mkRat 393 4), (mkRat 993 4), (mkRat (-807) 4), (mkRat (-207) 4), (mkRat (-207) 4), (mkRat 993 4), (mkRat (-207) 4), (mkRat (-207) 4), (mkRat (-207) 4)], ![(mkRat (-2301) 4), (mkRat 299 4), (mkRat 3497 12), (mkRat 299 4), (mkRat 299 4), (mkRat 299 4), (mkRat (-4303) 12), (mkRat 299 4), (mkRat 299 4)], coordinateRow89, coordinateRow182], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 88 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex88 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow195, coordinateRow196, coordinateRow197, coordinateRow198, coordinateRow199, coordinateRow224, coordinateRow200, coordinateRow214, coordinateRow211],
       ![coordinateRow116, coordinateRow221, coordinateRow92, coordinateRow216, coordinateRow212, ![(mkRat (-1300) 3), 0, (mkRat 1300 3), (mkRat 1300 3), 0, 0, (mkRat (-1300) 3), 0, 0], coordinateRow89, coordinateRow218, coordinateRow182], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 89 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex89 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow195, coordinateRow196, coordinateRow197, coordinateRow198, coordinateRow220, coordinateRow199, coordinateRow219, coordinateRow203, coordinateRow209],
       ![coordinateRow116, coordinateRow221, ![(mkRat (-1593) 2), (mkRat 207 2), (mkRat 807 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-993) 2), (mkRat (-993) 2), (mkRat 807 2), (mkRat 807 2)], coordinateRow189, coordinateRow222, coordinateRow85, ![1239, -161, (mkRat (-1883) 3), -161, -161, (mkRat 2317 3), (mkRat 2317 3), (mkRat (-3283) 3), -161], coordinateRow205, coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 90 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex90 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow195, coordinateRow196, coordinateRow198, coordinateRow220, coordinateRow199, coordinateRow219, coordinateRow202, coordinateRow203, coordinateRow209],
       ![coordinateRow116, ![(mkRat (-391) 3), (mkRat (-391) 3), (mkRat 527 9), (mkRat (-391) 3), (mkRat (-391) 3), (mkRat 527 9), (mkRat 527 9), (mkRat 527 9), (mkRat 527 9)], coordinateRow189, ![(mkRat (-161) 3), (mkRat (-161) 3), (mkRat 2317 9), 413, (mkRat (-161) 3), (mkRat 2317 9), (mkRat (-1883) 9), (mkRat (-1883) 9), (mkRat (-1883) 9)], coordinateRow85, ![0, 0, 0, 0, 0, 0, 0, (mkRat (-1400) 3), (mkRat 1400 3)], coordinateRow225, coordinateRow205, coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 91 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex91 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow227, coordinateRow228, coordinateRow229, coordinateRow230, coordinateRow231, coordinateRow232, ![(mkRat 69 1600), (mkRat 69 1600), (mkRat 69 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 289 1600)], coordinateRow233, coordinateRow234],
       ![coordinateRow235, coordinateRow236, coordinateRow237, coordinateRow238, ![(mkRat (-2200) 13), (mkRat 2200 13), 0, 0, 0, 0, 0, 0, 0], coordinateRow239, ![(mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat (-1048) 13), (mkRat 552 13), (mkRat 552 13), (mkRat (-1048) 13), (mkRat 2152 13)], coordinateRow240, ![131, 131, -69, 131, 131, -69, -69, -69, -69]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 92 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex92 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow227, coordinateRow228, coordinateRow229, coordinateRow230, coordinateRow231, coordinateRow232, coordinateRow233, coordinateRow241, coordinateRow234],
       ![coordinateRow235, coordinateRow236, coordinateRow237, coordinateRow238, ![(mkRat (-3641) 13), (mkRat 759 13), (mkRat 759 13), (mkRat (-1441) 13), (mkRat (-1441) 13), (mkRat 759 13), (mkRat 759 13), (mkRat (-1441) 13), (mkRat 2959 13)], coordinateRow239, coordinateRow240, ![(mkRat 2096 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-4304) 13)], coordinateRow242], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 93 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex93 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow227, coordinateRow228, coordinateRow229, coordinateRow230, coordinateRow232, coordinateRow233, coordinateRow243, coordinateRow241, coordinateRow234],
       ![coordinateRow235, coordinateRow236, coordinateRow237, ![-331, 69, 69, -331, 69, 69, 69, -131, 269], coordinateRow239, coordinateRow240, ![(mkRat 5958 13), (mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat 2358 13), (mkRat 2358 13), (mkRat (-1242) 13), (mkRat (-1242) 13), (mkRat 2358 13), (mkRat (-4842) 13)], coordinateRow244, coordinateRow242], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 94 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex94 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow227, coordinateRow228, coordinateRow229, coordinateRow232, coordinateRow233, ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 207 1600), (mkRat 69 400), (mkRat 69 400)], coordinateRow243, coordinateRow241, coordinateRow234],
       ![coordinateRow235, ![(mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat 917 13)], coordinateRow237, coordinateRow239, coordinateRow240, ![(mkRat 3972 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 3972 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-3228) 13)], ![0, 0, 0, (mkRat (-3600) 13), (mkRat 3600 13), 0, 0, 0, 0], coordinateRow244, coordinateRow242], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 95 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex95 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow245, coordinateRow246, coordinateRow247, coordinateRow248, coordinateRow249, coordinateRow250, coordinateRow251, coordinateRow252, coordinateRow253],
       ![coordinateRow254, coordinateRow255, coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow259, coordinateRow85, ![331, -69, 131, 131, 131, -69, -69, -69, -69], ![-92, -92, (mkRat 524 3), (mkRat (-1076) 3), (mkRat 524 3), (mkRat 1324 3), -92, -92, -92]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 96 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex96 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow245, coordinateRow246, coordinateRow247, coordinateRow248, coordinateRow249, coordinateRow250, coordinateRow251, ![(mkRat 83 2200), (mkRat 89 2200), (mkRat 83 1100), (mkRat 83 1100), (mkRat 51 440), (mkRat 51 440), (mkRat 51 440), (mkRat 51 440), (mkRat 169 550)], coordinateRow253],
       ![coordinateRow254, coordinateRow255, coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow259, ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)], ![(mkRat (-3641) 6), (mkRat 253 2), (mkRat (-1441) 6), (mkRat (-1441) 6), (mkRat (-1441) 6), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2)], ![(mkRat 1048 3), -184, (mkRat 1048 3), -184, (mkRat 1048 3), (mkRat 1048 3), -184, -184, -184]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 97 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex97 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow245, coordinateRow246, coordinateRow247, coordinateRow248, coordinateRow249, coordinateRow250, coordinateRow260, coordinateRow251, coordinateRow252],
       ![coordinateRow254, coordinateRow255, coordinateRow256, coordinateRow257, coordinateRow258, ![-92, -92, -92, -92, (mkRat 524 3), (mkRat 1324 3), -92, -92, -92], coordinateRow261, coordinateRow85, coordinateRow262], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 98 in the 9-atom cover, part 40. -/
noncomputable def quadratureSimplex98 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow245, coordinateRow246, coordinateRow247, coordinateRow248, coordinateRow249, ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 183 1600), (mkRat 183 1600), (mkRat 93 800), (mkRat 93 800), (mkRat 49 160)], coordinateRow260, coordinateRow251, coordinateRow252],
       ![coordinateRow254, coordinateRow255, coordinateRow256, coordinateRow257, ![-207, -207, -207, -207, 393, 393, 393, -207, -207], ![184, 184, 184, 184, (mkRat (-1048) 3), (mkRat (-2648) 3), 184, 184, 184], ![0, 0, -200, 200, 0, 0, 0, 0, 0], coordinateRow85, coordinateRow262], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 40, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(10, (mkRat 400 9))], [(9, (mkRat 1000 27))], [(5, (mkRat 1400 27))], [(8, (mkRat 800 9))], [(4, (mkRat 400 9))], [(14, (mkRat 2200 27))], [(15, (mkRat 2000 27))], [(12, (mkRat 14 27))], [(0, (mkRat 400 3))]]
/-- At leaf 1 of the 9-atom cover, part 40, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(10, (mkRat 400 9))], [(9, (mkRat 1000 27))], [(5, (mkRat 1400 27))], [(8, (mkRat 800 9))], [(4, (mkRat 400 9))], [(3, (mkRat 2200 27))], [(15, (mkRat 1000 9))], [(13, (mkRat 14 27))], [(0, (mkRat 400 3))]]
/-- At leaf 2 of the 9-atom cover, part 40, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(10, (mkRat 400 9))], [(9, (mkRat 1000 27))], [(1, (mkRat 1400 27))], [(14, (mkRat 400 9))], [(8, (mkRat 800 9))], [(4, (mkRat 400 9))], [(3, (mkRat 2000 27))], [(12, (mkRat 14 27))], [(0, (mkRat 400 3))]]
/-- At leaf 3 of the 9-atom cover, part 40, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(10, (mkRat 400 9))], [(9, (mkRat 1000 27))], [(5, (mkRat 1400 27))], [(8, (mkRat 800 9))], [(4, (mkRat 400 9))], [(3, (mkRat 2200 27))], [(12, (mkRat 5 9))], [(14, (mkRat 1 3))], [(13, (mkRat 10 27))]]
/-- At leaf 4 of the 9-atom cover, part 40, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(10, (mkRat 400 9))], [(9, (mkRat 1000 27))], [(5, (mkRat 1400 27))], [(15, (mkRat 4 9))], [(4, (mkRat 400 9))], [(3, (mkRat 2200 27))], [(12, (mkRat 5 9))], [(14, (mkRat 13 27))], [(0, (mkRat 4000 27))]]
/-- At leaf 5 of the 9-atom cover, part 40, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(10, (mkRat 400 9))], [(6, (mkRat 1000 27))], [(5, (mkRat 1400 27))], [(15, (mkRat 2 9))], [(4, (mkRat 400 9))], [(3, (mkRat 2200 27))], [(12, (mkRat 5 9))], [(8, (mkRat 2600 27))], [(0, (mkRat 4000 27))]]
/-- At leaf 6 of the 9-atom cover, part 40, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(10, (mkRat 400 9))], [(9, (mkRat 1000 27))], [(5, (mkRat 1400 27))], [(8, (mkRat 800 9))], [(4, (mkRat 400 9))], [(14, (mkRat 2200 27))], [(15, (mkRat 10 27))], [(12, (mkRat 14 27))], [(2, (mkRat 400 3))]]
/-- At leaf 7 of the 9-atom cover, part 40, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(10, (mkRat 400 9))], [(9, (mkRat 1000 27))], [(5, (mkRat 1400 27))], [(8, (mkRat 800 9))], [(4, (mkRat 400 9))], [(11, (mkRat 11 27))], [(12, (mkRat 14 27))], [(13, (mkRat 1 3))], [(15, (mkRat 10 27))]]
/-- At leaf 8 of the 9-atom cover, part 40, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(10, (mkRat 400 9))], [(9, (mkRat 1000 27))], [(1, (mkRat 1400 27))], [(14, (mkRat 400 9))], [(8, (mkRat 800 9))], [(4, (mkRat 400 9))], [(11, (mkRat 10 27))], [(12, (mkRat 14 27))], [(2, (mkRat 400 3))]]
/-- At leaf 9 of the 9-atom cover, part 40, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(10, (mkRat 400 9))], [(9, (mkRat 1000 27))], [(5, (mkRat 1400 27))], [(8, (mkRat 800 9))], [(4, (mkRat 400 9))], [(11, (mkRat 11 27))], [(14, (mkRat 7 27))], [(13, (mkRat 8 27))], [(2, (mkRat 4000 27))]]
/-- At leaf 10 of the 9-atom cover, part 40, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(10, (mkRat 400 9))], [(9, (mkRat 1000 27))], [(5, (mkRat 1400 27))], [(15, (mkRat 4 9))], [(4, (mkRat 400 9))], [(11, (mkRat 11 27))], [(14, (mkRat 13 27))], [(12, (mkRat 16 27))], [(2, (mkRat 4000 27))]]
/-- At leaf 11 of the 9-atom cover, part 40, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(10, (mkRat 400 9))], [(6, (mkRat 1000 27))], [(5, (mkRat 1400 27))], [(15, (mkRat 2 9))], [(4, (mkRat 400 9))], [(11, (mkRat 11 27))], [(8, (mkRat 2600 27))], [(12, (mkRat 16 27))], [(2, (mkRat 4000 27))]]
/-- At leaf 12 of the 9-atom cover, part 40, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(10, (mkRat 400 9))], [(9, (mkRat 1000 27))], [(5, (mkRat 1400 27))], [(8, (mkRat 800 9))], [(12, (mkRat 400 9))], [(3, (mkRat 2800 27))], [(2, (mkRat 400 3))], [(15, (mkRat 10 27))], [(14, (mkRat 2200 27))]]
/-- At leaf 13 of the 9-atom cover, part 40, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(10, (mkRat 400 9))], [(9, (mkRat 1000 27))], [(5, (mkRat 1400 27))], [(8, (mkRat 800 9))], [(12, (mkRat 400 9))], [(3, (mkRat 2800 27))], [(13, (mkRat 1 3))], [(11, (mkRat 11 27))], [(15, (mkRat 10 27))]]
/-- At leaf 14 of the 9-atom cover, part 40, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(10, (mkRat 400 9))], [(9, (mkRat 1000 27))], [(1, (mkRat 1400 27))], [(14, (mkRat 400 9))], [(8, (mkRat 800 9))], [(12, (mkRat 400 9))], [(3, (mkRat 2800 27))], [(2, (mkRat 400 3))], [(11, (mkRat 10 27))]]
/-- At leaf 15 of the 9-atom cover, part 40, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(10, (mkRat 400 9))], [(9, (mkRat 1000 27))], [(5, (mkRat 1400 27))], [(8, (mkRat 800 9))], [(12, (mkRat 400 9))], [(14, (mkRat 7 27))], [(11, (mkRat 11 27))], [(13, (mkRat 8 27))], [(2, (mkRat 4000 27))]]
/-- At leaf 16 of the 9-atom cover, part 40, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(10, (mkRat 400 9))], [(9, (mkRat 1000 27))], [(5, (mkRat 1400 27))], [(15, (mkRat 4 9))], [(12, (mkRat 400 9))], [(14, (mkRat 13 27))], [(11, (mkRat 11 27))], [(3, (mkRat 3200 27))], [(2, (mkRat 4000 27))]]
/-- At leaf 17 of the 9-atom cover, part 40, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(10, (mkRat 400 9))], [(6, (mkRat 1000 27))], [(5, (mkRat 1400 27))], [(15, (mkRat 2 9))], [(12, (mkRat 400 9))], [(8, (mkRat 2600 27))], [(11, (mkRat 11 27))], [(3, (mkRat 3200 27))], [(2, (mkRat 4000 27))]]
/-- At leaf 18 of the 9-atom cover, part 40, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(10, (mkRat 400 9))], [(9, (mkRat 1000 27))], [(7, (mkRat 1400 27))], [(8, (mkRat 800 9))], [(12, (mkRat 2000 27))], [(3, (mkRat 2800 27))], [(2, (mkRat 400 3))], [(14, (mkRat 10 27))], [(15, (mkRat 2200 27))]]
/-- At leaf 19 of the 9-atom cover, part 40, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(10, (mkRat 400 9))], [(9, (mkRat 1000 27))], [(1, (mkRat 1400 27))], [(15, (mkRat 400 9))], [(8, (mkRat 800 9))], [(12, (mkRat 2000 27))], [(3, (mkRat 2800 27))], [(2, (mkRat 400 3))], [(4, (mkRat 2000 27))]]
/-- At leaf 20 of the 9-atom cover, part 40, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(10, (mkRat 400 9))], [(9, (mkRat 1000 27))], [(7, (mkRat 1400 27))], [(8, (mkRat 800 9))], [(12, (mkRat 2000 27))], [(3, (mkRat 2800 27))], [(13, (mkRat 1 3))], [(4, (mkRat 2200 27))], [(14, (mkRat 10 27))]]
/-- At leaf 21 of the 9-atom cover, part 40, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(10, (mkRat 400 9))], [(9, (mkRat 1000 27))], [(7, (mkRat 1400 27))], [(8, (mkRat 800 9))], [(12, (mkRat 2000 27))], [(15, (mkRat 7 27))], [(4, (mkRat 2200 27))], [(13, (mkRat 8 27))], [(2, (mkRat 4000 27))]]
/-- At leaf 22 of the 9-atom cover, part 40, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(10, (mkRat 400 9))], [(9, (mkRat 1000 27))], [(7, (mkRat 1400 27))], [(8, (mkRat 800 9))], [(14, (mkRat 5 27))], [(15, (mkRat 2 9))], [(4, (mkRat 2200 27))], [(3, (mkRat 3200 27))], [(2, (mkRat 4000 27))]]
/-- At leaf 23 of the 9-atom cover, part 40, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(10, (mkRat 400 9))], [(9, (mkRat 1000 27))], [(7, (mkRat 1400 27))], [(15, (mkRat 4 9))], [(14, (mkRat 13 27))], [(12, (mkRat 800 9))], [(4, (mkRat 2200 27))], [(3, (mkRat 3200 27))], [(2, (mkRat 4000 27))]]
/-- At leaf 24 of the 9-atom cover, part 40, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(10, (mkRat 400 9))], [(6, (mkRat 1000 27))], [(7, (mkRat 1400 27))], [(15, (mkRat 2 9))], [(8, (mkRat 2600 27))], [(12, (mkRat 800 9))], [(4, (mkRat 2200 27))], [(3, (mkRat 3200 27))], [(2, (mkRat 4000 27))]]
/-- At leaf 25 of the 9-atom cover, part 40, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, (mkRat 1100 3))], [(10, 300)], [(11, (mkRat 700 3))], [(4, (mkRat 1000 3))], [(8, (mkRat 500 3))], [(12, (mkRat 4 3))], [(13, (mkRat 3 2))], [(15, (mkRat 3 2))], [(1, (mkRat 1300 3))]]
/-- At leaf 26 of the 9-atom cover, part 40, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, (mkRat 1100 3))], [(10, 300)], [(11, (mkRat 700 3))], [(4, (mkRat 1000 3))], [(8, (mkRat 500 3))], [(12, (mkRat 4 3))], [(14, 300)], [(15, (mkRat 13 6))], [(3, (mkRat 2600 3))]]
/-- At leaf 27 of the 9-atom cover, part 40, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 1100 3))], [(10, 300)], [(11, (mkRat 700 3))], [(4, (mkRat 1000 3))], [(15, (mkRat 500 3))], [(12, (mkRat 4 3))], [(14, 300)], [(13, (mkRat 13 6))], [(3, (mkRat 2600 3))]]
/-- At leaf 28 of the 9-atom cover, part 40, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(9, (mkRat 1100 3))], [(10, 300)], [(11, (mkRat 700 3))], [(6, (mkRat 500 3))], [(12, (mkRat 4 3))], [(8, 300)], [(13, (mkRat 13 6))], [(15, 300)], [(3, (mkRat 2600 3))]]
/-- At leaf 29 of the 9-atom cover, part 40, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, (mkRat 1100 3))], [(10, 300)], [(11, (mkRat 700 3))], [(4, (mkRat 1000 3))], [(8, (mkRat 500 3))], [(7, (mkRat 800 3))], [(16, 300)], [(13, (mkRat 4 3))], [(1, (mkRat 1300 3))]]
/-- At leaf 30 of the 9-atom cover, part 40, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, (mkRat 1100 3))], [(10, 300)], [(11, (mkRat 700 3))], [(4, (mkRat 1000 3))], [(14, (mkRat 500 3))], [(7, (mkRat 800 3))], [(16, 300)], [(13, (mkRat 4 3))], [(15, (mkRat 13 6))]]
/-- At leaf 31 of the 9-atom cover, part 40, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(9, (mkRat 1100 3))], [(10, 300)], [(11, (mkRat 700 3))], [(2, (mkRat 1000 3))], [(14, (mkRat 500 3)), (15, (mkRat 5 3))], [(7, (mkRat 800 3))], [(16, 3)], [(15, (mkRat 13 6))], [(3, (mkRat 1600 3))]]
/-- At leaf 32 of the 9-atom cover, part 40, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(9, (mkRat 1100 3))], [(10, 300)], [(11, (mkRat 700 3))], [(2, (mkRat 1000 3))], [(8, (mkRat 500 3))], [(7, (mkRat 800 3))], [(1, (mkRat 1300 3))], [(16, 3)], [(3, (mkRat 1600 3))]]
/-- At leaf 33 of the 9-atom cover, part 40, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(9, (mkRat 1100 3))], [(10, 300)], [(11, (mkRat 700 3))], [(6, (mkRat 500 3))], [(7, (mkRat 800 3))], [(8, 300)], [(14, (mkRat 650 3))], [(16, (mkRat 4 3))], [(15, (mkRat 13 6))]]
/-- At leaf 34 of the 9-atom cover, part 40, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(9, (mkRat 1100 3))], [(10, 300)], [(11, (mkRat 700 3))], [(6, (mkRat 500 3))], [(7, (mkRat 800 3))], [(8, 300)], [(13, (mkRat 13 6))], [(16, 3)], [(3, (mkRat 2600 3))]]
/-- At leaf 35 of the 9-atom cover, part 40, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(9, (mkRat 1100 3))], [(10, 300)], [(11, (mkRat 700 3))], [(2, (mkRat 1000 3))], [(15, (mkRat 5 3))], [(7, (mkRat 800 3))], [(16, 3)], [(14, (mkRat 650 3)), (15, (mkRat 13 6))], [(3, (mkRat 1600 3))]]
/-- At leaf 36 of the 9-atom cover, part 40, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(9, (mkRat 1100 3))], [(10, 300)], [(11, (mkRat 700 3))], [(2, (mkRat 1000 3))], [(8, (mkRat 500 3))], [(7, (mkRat 800 3))], [(1, (mkRat 1300 3))], [(16, 3)], [(3, (mkRat 1600 3))]]
/-- At leaf 37 of the 9-atom cover, part 40, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(9, (mkRat 1100 3))], [(15, (mkRat 3 2))], [(11, (mkRat 700 3))], [(4, (mkRat 1000 3))], [(8, (mkRat 500 3))], [(7, 300)], [(12, (mkRat 7 3))], [(13, 300)], [(14, (mkRat 13 12)), (15, (mkRat 13 12))]]
/-- At leaf 38 of the 9-atom cover, part 40, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(5, (mkRat 550 3))], [(11, (mkRat 700 3))], [(4, (mkRat 1000 3))], [(8, (mkRat 500 3))], [(7, 300)], [(10, (mkRat 1400 3))], [(15, (mkRat 17 12))], [(16, (mkRat 3 4))], [(14, (mkRat 13 12))]]
/-- At leaf 39 of the 9-atom cover, part 40, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(5, (mkRat 550 3))], [(11, (mkRat 700 3))], [(4, (mkRat 1000 3))], [(8, (mkRat 500 3))], [(7, 300)], [(10, (mkRat 1400 3))], [(13, (mkRat 1700 3))], [(16, (mkRat 7 4))], [(3, (mkRat 2600 3))]]
/-- At leaf 40 of the 9-atom cover, part 40, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(9, (mkRat 1100 3))], [(14, (mkRat 3 2)), (15, 600)], [(11, (mkRat 700 3))], [(4, (mkRat 1000 3))], [(8, (mkRat 500 3))], [(7, 300)], [(12, (mkRat 7 3))], [(13, 300)], [(15, (mkRat 1300 3))]]
/-- At leaf 41 of the 9-atom cover, part 40, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(0, (mkRat 1100 3))], [(14, (mkRat 3 2))], [(11, (mkRat 700 3))], [(4, (mkRat 1000 3))], [(8, (mkRat 500 3))], [(7, 300)], [(16, (mkRat 7 3))], [(15, (mkRat 1700 3))], [(3, 600)]]
/-- At leaf 42 of the 9-atom cover, part 40, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(0, (mkRat 1100 3))], [(10, 300)], [(11, (mkRat 700 3))], [(4, (mkRat 1000 3))], [(8, (mkRat 500 3))], [(7, 300)], [(16, 2)], [(1, (mkRat 1700 3))], [(3, 600)]]
/-- At leaf 43 of the 9-atom cover, part 40, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(9, (mkRat 1100 3))], [(14, (mkRat 3 2))], [(11, (mkRat 700 3))], [(4, (mkRat 1000 3))], [(8, (mkRat 500 3))], [(15, 300)], [(12, (mkRat 7 3))], [(13, (mkRat 1300 3))], [(3, (mkRat 2600 3))]]
/-- At leaf 44 of the 9-atom cover, part 40, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(9, (mkRat 1100 3))], [(14, (mkRat 3 2))], [(11, (mkRat 700 3))], [(4, (mkRat 1000 3))], [(16, (mkRat 500 3))], [(12, (mkRat 7 3))], [(15, 300)], [(7, (mkRat 1300 3))], [(3, (mkRat 2600 3))]]
/-- At leaf 45 of the 9-atom cover, part 40, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(9, (mkRat 1100 3))], [(14, (mkRat 3 2))], [(11, (mkRat 700 3))], [(6, (mkRat 500 3))], [(12, (mkRat 7 3))], [(8, 300)], [(7, (mkRat 1300 3))], [(16, 300)], [(3, (mkRat 2600 3))]]
/-- At leaf 46 of the 9-atom cover, part 40, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(5, (mkRat 550 3))], [(11, (mkRat 700 3))], [(4, (mkRat 1000 3))], [(8, (mkRat 500 3))], [(15, 300)], [(10, (mkRat 1400 3))], [(14, (mkRat 7 4))], [(13, (mkRat 1300 3))], [(3, (mkRat 2600 3))]]
/-- At leaf 47 of the 9-atom cover, part 40, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(5, (mkRat 550 3))], [(11, (mkRat 700 3))], [(4, (mkRat 1000 3))], [(16, (mkRat 500 3))], [(10, (mkRat 1400 3))], [(14, (mkRat 7 4))], [(15, 300)], [(7, (mkRat 1300 3))], [(3, (mkRat 2600 3))]]
/-- At leaf 48 of the 9-atom cover, part 40, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(5, (mkRat 550 3))], [(11, (mkRat 700 3))], [(6, (mkRat 500 3))], [(10, (mkRat 1400 3))], [(14, (mkRat 7 4))], [(8, 300)], [(7, (mkRat 1300 3))], [(16, 300)], [(3, (mkRat 2600 3))]]
/-- At leaf 49 of the 9-atom cover, part 40, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, (mkRat 200 3))], [(8, (mkRat 700 3))], [(4, 500)], [(3, (mkRat 700 3))], [(10, (mkRat 1100 3))], [(7, (mkRat 1400 3))], [(11, (mkRat 1300 3))], [(12, (mkRat 1100 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 50 of the 9-atom cover, part 40, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, (mkRat 200 3))], [(8, (mkRat 700 3))], [(4, 500)], [(3, (mkRat 700 3))], [(10, (mkRat 1100 3))], [(7, (mkRat 1400 3))], [(13, (mkRat 1300 3))], [(12, (mkRat 1900 3))], [(1, (mkRat 1700 3))]]
/-- At leaf 51 of the 9-atom cover, part 40, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(9, (mkRat 200 3))], [(8, (mkRat 700 3))], [(6, 500)], [(3, (mkRat 700 3))], [(10, (mkRat 1100 3))], [(7, (mkRat 1400 3))], [(13, 700)], [(11, (mkRat 1900 3))], [(1, (mkRat 1700 3))]]
/-- At leaf 52 of the 9-atom cover, part 40, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, (mkRat 200 3))], [(8, (mkRat 700 3))], [(4, 500)], [(3, (mkRat 700 3))], [(2, (mkRat 1100 3))], [(11, 300)], [(7, (mkRat 1400 3))], [(12, (mkRat 1100 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 53 of the 9-atom cover, part 40, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(9, (mkRat 200 3))], [(8, (mkRat 700 3))], [(6, 500)], [(3, (mkRat 700 3))], [(2, (mkRat 1100 3))], [(1, 300)], [(7, (mkRat 1400 3))], [(13, (mkRat 1300 3))], [(0, 700)]]
/-- At leaf 54 of the 9-atom cover, part 40, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(9, (mkRat 200 3))], [(8, (mkRat 700 3))], [(6, 500)], [(3, (mkRat 700 3))], [(2, (mkRat 1100 3))], [(11, 300)], [(7, (mkRat 1400 3))], [(12, 700)], [(13, (mkRat 1700 3))]]
/-- At leaf 55 of the 9-atom cover, part 40, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 200 3))], [(8, (mkRat 700 3))], [(4, 500)], [(5, (mkRat 700 3))], [(10, 300)], [(7, (mkRat 1400 3))], [(2, (mkRat 1300 3))], [(12, (mkRat 1100 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 56 of the 9-atom cover, part 40, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, (mkRat 200 3))], [(8, (mkRat 700 3))], [(4, 500)], [(5, (mkRat 700 3))], [(10, 300)], [(7, (mkRat 1400 3))], [(11, (mkRat 1300 3))], [(12, (mkRat 1900 3))], [(1, (mkRat 1700 3))]]
/-- At leaf 57 of the 9-atom cover, part 40, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(9, (mkRat 200 3))], [(8, (mkRat 700 3))], [(4, 500)], [(5, (mkRat 700 3))], [(12, 300)], [(7, (mkRat 1400 3))], [(11, 500)], [(2, (mkRat 1900 3))], [(1, (mkRat 1700 3))]]
/-- At leaf 58 of the 9-atom cover, part 40, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(9, (mkRat 200 3))], [(8, (mkRat 700 3))], [(6, 500)], [(5, (mkRat 700 3))], [(7, (mkRat 1400 3))], [(12, 700)], [(10, 500)], [(2, (mkRat 1900 3))], [(1, (mkRat 1700 3))]]
/-- At leaf 59 of the 9-atom cover, part 40, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, (mkRat 200 3))], [(8, (mkRat 700 3))], [(6, 200)], [(7, 300)], [(5, 400)], [(4, 300)], [(10, (mkRat 1400 3))], [(0, 600)], [(11, (mkRat 1700 3))]]
/-- At leaf 60 of the 9-atom cover, part 40, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, (mkRat 200 3))], [(8, (mkRat 700 3))], [(6, 200)], [(7, 300)], [(5, 400)], [(4, 300)], [(3, (mkRat 1400 3))], [(2, 600)], [(11, 500)]]
/-- At leaf 61 of the 9-atom cover, part 40, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, (mkRat 200 3))], [(8, (mkRat 700 3))], [(6, 200)], [(7, 300)], [(5, 400)], [(11, 300)], [(0, 600)], [(10, 400)], [(3, (mkRat 1700 3))]]
/-- At leaf 62 of the 9-atom cover, part 40, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 200 3))], [(8, (mkRat 700 3))], [(6, 200)], [(7, 300)], [(12, 400)], [(0, 600)], [(11, 500)], [(4, 400)], [(3, (mkRat 1700 3))]]
/-- At leaf 63 of the 9-atom cover, part 40, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, (mkRat 200 3))], [(8, (mkRat 700 3))], [(1, 200)], [(7, 300)], [(0, 600)], [(12, 300)], [(5, 500)], [(4, 400)], [(3, (mkRat 1700 3))]]
/-- At leaf 64 of the 9-atom cover, part 40, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(10, (mkRat 200 3))], [(5, 300)], [(9, (mkRat 700 3))], [(7, 500)], [(6, (mkRat 1700 3))], [(14, (mkRat 1300 3))], [(13, (mkRat 7 3)), (14, (mkRat 1400 3))], [(1, 600)], [(12, (mkRat 19 6))]]
/-- At leaf 65 of the 9-atom cover, part 40, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(10, (mkRat 200 3))], [(5, 300)], [(9, (mkRat 700 3))], [(7, 500)], [(11, (mkRat 1700 3))], [(13, (mkRat 7 3))], [(14, 300)], [(1, 600)], [(15, (mkRat 19 6))]]
/-- At leaf 66 of the 9-atom cover, part 40, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(10, (mkRat 200 3))], [(5, 300)], [(9, (mkRat 700 3))], [(7, 500)], [(11, (mkRat 1700 3))], [(3, (mkRat 1400 3))], [(14, 300)], [(4, 600)], [(15, (mkRat 13 6))]]
/-- At leaf 67 of the 9-atom cover, part 40, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(10, (mkRat 200 3))], [(5, 300)], [(9, (mkRat 700 3))], [(7, 500)], [(6, (mkRat 1700 3))], [(13, (mkRat 13 6)), (14, (mkRat 13 6))], [(14, (mkRat 7 3))], [(1, 600)], [(12, (mkRat 19 6))]]
/-- At leaf 68 of the 9-atom cover, part 40, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(10, (mkRat 200 3))], [(5, 300)], [(9, (mkRat 700 3))], [(7, 500)], [(15, (mkRat 17 6))], [(13, (mkRat 13 6))], [(14, (mkRat 3 2))], [(1, 600)], [(3, (mkRat 1900 3))]]
/-- At leaf 69 of the 9-atom cover, part 40, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(10, (mkRat 200 3))], [(5, 300)], [(9, (mkRat 700 3))], [(2, 500)], [(13, (mkRat 13 6))], [(15, (mkRat 7 6))], [(6, 300)], [(1, 600)], [(3, (mkRat 1900 3))]]
/-- At leaf 70 of the 9-atom cover, part 40, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(10, (mkRat 200 3))], [(5, 300)], [(9, (mkRat 700 3))], [(7, 500)], [(6, (mkRat 1700 3))], [(13, (mkRat 1300 3))], [(3, (mkRat 1400 3))], [(14, 600)], [(12, (mkRat 13 6))]]
/-- At leaf 71 of the 9-atom cover, part 40, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(10, (mkRat 200 3))], [(5, 300)], [(9, (mkRat 700 3))], [(7, 500)], [(6, (mkRat 1700 3))], [(4, (mkRat 1300 3))], [(14, 700)], [(3, (mkRat 1400 3))], [(0, (mkRat 1300 3))]]
/-- At leaf 72 of the 9-atom cover, part 40, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(10, (mkRat 200 3))], [(5, 300)], [(9, (mkRat 700 3))], [(7, 500)], [(11, (mkRat 1700 3))], [(3, (mkRat 1400 3))], [(13, 300)], [(4, 600)], [(12, (mkRat 13 6)), (13, (mkRat 1300 3))]]
/-- At leaf 73 of the 9-atom cover, part 40, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(10, (mkRat 200 3))], [(5, 300)], [(9, (mkRat 700 3))], [(12, 500)], [(13, (mkRat 7 3))], [(11, (mkRat 700 3))], [(6, 300)], [(1, 600)], [(14, (mkRat 19 6))]]
/-- At leaf 74 of the 9-atom cover, part 40, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(10, (mkRat 200 3))], [(5, 300)], [(9, (mkRat 700 3))], [(12, 500)], [(3, (mkRat 1400 3))], [(11, (mkRat 700 3))], [(6, 300)], [(4, 600)], [(14, (mkRat 13 6))]]
/-- At leaf 75 of the 9-atom cover, part 40, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(10, (mkRat 200 3))], [(5, 300)], [(9, (mkRat 700 3))], [(2, 500)], [(13, (mkRat 13 6))], [(11, (mkRat 700 3)), (13, (mkRat 7 6))], [(6, 300)], [(1, 600)], [(3, (mkRat 1900 3))]]
/-- At leaf 76 of the 9-atom cover, part 40, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(10, (mkRat 200 3))], [(8, 300)], [(9, (mkRat 700 3))], [(2, (mkRat 1400 3))], [(7, (mkRat 700 3))], [(6, 300)], [(12, (mkRat 1400 3))], [(13, 3)], [(14, (mkRat 19 6))]]
/-- At leaf 77 of the 9-atom cover, part 40, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf77 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(10, (mkRat 200 3))], [(8, 300)], [(9, (mkRat 700 3))], [(3, (mkRat 1400 3))], [(7, (mkRat 700 3))], [(6, 300)], [(12, (mkRat 1400 3))], [(4, 600)], [(14, (mkRat 13 6))]]
/-- At leaf 78 of the 9-atom cover, part 40, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf78 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(10, (mkRat 200 3))], [(8, 300)], [(9, (mkRat 700 3))], [(2, (mkRat 1400 3))], [(7, (mkRat 700 3))], [(6, 300)], [(1, (mkRat 1400 3))], [(13, (mkRat 5 2))], [(4, (mkRat 1900 3))]]
/-- At leaf 79 of the 9-atom cover, part 40, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf79 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(10, (mkRat 200 3))], [(9, (mkRat 1700 3))], [(8, 300)], [(7, (mkRat 700 3))], [(2, 300)], [(5, (mkRat 1600 3))], [(13, (mkRat 13 6))], [(12, (mkRat 23 6))], [(14, (mkRat 5 2))]]
/-- At leaf 80 of the 9-atom cover, part 40, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf80 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(10, (mkRat 200 3))], [(9, (mkRat 1700 3))], [(8, 300)], [(3, (mkRat 700 3))], [(2, 300)], [(5, (mkRat 1600 3))], [(13, (mkRat 13 6))], [(0, (mkRat 2300 3))], [(14, (mkRat 5 2))]]
/-- At leaf 81 of the 9-atom cover, part 40, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf81 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(10, (mkRat 200 3))], [(9, (mkRat 1700 3))], [(8, 300)], [(7, (mkRat 700 3))], [(4, 300)], [(5, (mkRat 1600 3))], [(11, (mkRat 2300 3))], [(14, (mkRat 5 2))], [(13, (mkRat 19 6))]]
/-- At leaf 82 of the 9-atom cover, part 40, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf82 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(10, (mkRat 200 3))], [(9, (mkRat 1700 3))], [(8, 300)], [(3, (mkRat 700 3))], [(4, 300)], [(5, (mkRat 1600 3))], [(13, (mkRat 11 6))], [(0, (mkRat 2300 3))], [(15, 500)]]
/-- At leaf 83 of the 9-atom cover, part 40, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf83 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(10, (mkRat 200 3))], [(9, (mkRat 1700 3))], [(8, 300)], [(3, (mkRat 700 3))], [(4, 300)], [(5, (mkRat 1600 3))], [(14, (mkRat 11 6))], [(11, (mkRat 2300 3))], [(15, (mkRat 1900 3))]]
/-- At leaf 84 of the 9-atom cover, part 40, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf84 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(10, (mkRat 200 3))], [(9, (mkRat 1700 3))], [(8, 300)], [(7, (mkRat 700 3))], [(2, 300)], [(5, (mkRat 1600 3))], [(13, (mkRat 13 6))], [(14, 3)], [(0, (mkRat 2000 3))]]
/-- At leaf 85 of the 9-atom cover, part 40, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf85 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(10, (mkRat 200 3))], [(9, (mkRat 1700 3))], [(8, 300)], [(7, (mkRat 700 3))], [(2, 300)], [(5, (mkRat 1600 3))], [(11, (mkRat 1300 3))], [(12, (mkRat 10 3))], [(14, (mkRat 5 2))]]
/-- At leaf 86 of the 9-atom cover, part 40, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf86 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(10, (mkRat 200 3))], [(9, (mkRat 1700 3))], [(8, 300)], [(7, (mkRat 700 3))], [(2, 300)], [(14, (mkRat 4 3))], [(11, 600)], [(0, (mkRat 2000 3))], [(13, (mkRat 13 6))]]
/-- At leaf 87 of the 9-atom cover, part 40, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf87 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(10, (mkRat 200 3))], [(9, (mkRat 1700 3))], [(15, (mkRat 3 2))], [(7, (mkRat 700 3))], [(2, 300)], [(14, (mkRat 7 3))], [(11, 600)], [(0, (mkRat 2000 3))], [(5, (mkRat 2600 3))]]
/-- At leaf 88 of the 9-atom cover, part 40, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf88 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(10, (mkRat 200 3))], [(1, (mkRat 1700 9))], [(7, (mkRat 700 3))], [(15, (mkRat 7 9))], [(2, 300)], [(8, (mkRat 1400 3))], [(11, 600), (15, 1)], [(0, (mkRat 2000 3))], [(5, (mkRat 2600 3))]]
/-- At leaf 89 of the 9-atom cover, part 40, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf89 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(10, (mkRat 200 3))], [(6, (mkRat 1700 3))], [(8, 300)], [(7, (mkRat 700 3))], [(11, (mkRat 1400 3))], [(2, 300)], [(13, (mkRat 4 3))], [(0, (mkRat 2000 3))], [(14, (mkRat 13 6))]]
/-- At leaf 90 of the 9-atom cover, part 40, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf90 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(10, (mkRat 200 3))], [(6, (mkRat 1700 3))], [(8, 300)], [(7, (mkRat 700 3))], [(11, (mkRat 1400 3))], [(2, 300)], [(5, (mkRat 1600 3))], [(12, (mkRat 10 3))], [(14, (mkRat 5 2))]]
/-- At leaf 91 of the 9-atom cover, part 40, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf91 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(10, (mkRat 200 3))], [(6, (mkRat 1700 3))], [(14, (mkRat 3 2))], [(7, (mkRat 700 3))], [(11, (mkRat 1400 3))], [(2, 300)], [(13, (mkRat 7 3))], [(0, (mkRat 2000 3))], [(5, (mkRat 2600 3))]]
/-- At leaf 92 of the 9-atom cover, part 40, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf92 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(10, (mkRat 200 3))], [(1, (mkRat 1700 9))], [(7, (mkRat 700 3))], [(11, (mkRat 1400 3)), (14, (mkRat 7 9))], [(2, 300)], [(8, (mkRat 1400 3))], [(14, 1)], [(0, (mkRat 2000 3))], [(5, (mkRat 2600 3))]]
/-- At leaf 93 of the 9-atom cover, part 40, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf93 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(10, (mkRat 200 3))], [(6, (mkRat 1700 3))], [(8, 300)], [(7, (mkRat 700 3))], [(11, (mkRat 1400 3))], [(14, (mkRat 3 2))], [(5, (mkRat 1600 3))], [(13, (mkRat 5 2)), (14, 5)], [(12, (mkRat 19 6))]]
/-- At leaf 94 of the 9-atom cover, part 40, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf94 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(10, (mkRat 200 3))], [(6, (mkRat 1700 3))], [(8, 300)], [(7, (mkRat 700 3))], [(4, (mkRat 1400 3))], [(13, (mkRat 3 2))], [(15, (mkRat 1300 3))], [(5, (mkRat 1600 3))], [(0, (mkRat 1900 3))]]
/-- At leaf 95 of the 9-atom cover, part 40, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf95 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(10, (mkRat 200 3))], [(6, (mkRat 1700 3))], [(8, 300)], [(7, (mkRat 700 3))], [(4, (mkRat 1400 3))], [(14, (mkRat 3 2))], [(5, (mkRat 1600 3))], [(15, 500)], [(2, (mkRat 1900 3))]]
/-- At leaf 96 of the 9-atom cover, part 40, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf96 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(10, (mkRat 200 3))], [(6, (mkRat 1700 3))], [(8, 300)], [(7, (mkRat 700 3))], [(11, (mkRat 1400 3))], [(13, (mkRat 3 4)), (15, (mkRat 3 4))], [(5, (mkRat 1600 3))], [(15, (mkRat 5 2))], [(12, (mkRat 19 6))]]
/-- At leaf 97 of the 9-atom cover, part 40, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf97 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(10, (mkRat 200 3))], [(6, (mkRat 1700 3))], [(8, 300)], [(7, (mkRat 700 3))], [(14, (mkRat 7 6))], [(13, (mkRat 3 4))], [(15, (mkRat 13 12))], [(5, (mkRat 1600 3))], [(0, (mkRat 1900 3))]]
/-- At leaf 98 of the 9-atom cover, part 40, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf98 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(10, (mkRat 200 3))], [(6, (mkRat 1700 3))], [(8, 300)], [(3, (mkRat 700 3))], [(4, 300)], [(11, (mkRat 1300 3))], [(5, (mkRat 1600 3))], [(14, (mkRat 11 6))], [(0, (mkRat 1900 3))]]
/-- At leaf 99 of the 9-atom cover, part 40, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf99 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, (mkRat 400 13))], [(4, (mkRat 2800 13))], [(8, (mkRat 1200 13))], [(3, 200)], [(2, (mkRat 2200 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 8 13))], [(5, (mkRat 2400 13))], [(0, 200)]]
/-- At leaf 100 of the 9-atom cover, part 40, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf100 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, (mkRat 400 13))], [(4, (mkRat 2800 13))], [(8, (mkRat 1200 13))], [(3, 200)], [(10, (mkRat 11 13))], [(7, (mkRat 1600 13))], [(5, (mkRat 2400 13))], [(11, (mkRat 16 13))], [(1, 200)]]
/-- At leaf 101 of the 9-atom cover, part 40, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf101 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, (mkRat 400 13))], [(4, (mkRat 2800 13))], [(8, (mkRat 1200 13))], [(11, 1)], [(7, (mkRat 1600 13))], [(5, (mkRat 2400 13))], [(10, (mkRat 18 13))], [(2, (mkRat 3200 13))], [(1, 200)]]
/-- At leaf 102 of the 9-atom cover, part 40, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf102 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 400 13))], [(6, (mkRat 1400 13))], [(8, (mkRat 1200 13))], [(7, (mkRat 1600 13))], [(5, (mkRat 2400 13))], [(11, (mkRat 12 13))], [(3, (mkRat 3600 13))], [(2, (mkRat 3200 13))], [(1, 200)]]
/-- At leaf 103 of the 9-atom cover, part 40, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf103 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, 100)], [(8, 200)], [(7, (mkRat 800 3))], [(6, 300)], [(5, 600)], [(4, (mkRat 800 3))], [(2, 300)], [(11, 1)], [(10, (mkRat 4 3))]]
/-- At leaf 104 of the 9-atom cover, part 40, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf104 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, 100)], [(8, 200)], [(7, (mkRat 800 3))], [(6, 300)], [(5, 600)], [(4, (mkRat 800 3))], [(3, 300)], [(11, (mkRat 11 6))], [(1, (mkRat 1600 3))]]
/-- At leaf 105 of the 9-atom cover, part 40, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf105 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, 100)], [(8, 200)], [(7, (mkRat 800 3))], [(6, 300)], [(5, 600)], [(11, (mkRat 4 3))], [(10, 1)], [(2, 300)], [(1, 400)]]
/-- At leaf 106 of the 9-atom cover, part 40, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf106 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, 100)], [(8, 200)], [(7, (mkRat 800 3))], [(6, 300)], [(0, 600)], [(11, (mkRat 8 3))], [(4, 200)], [(2, 300)], [(1, 400)]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- List of simplex covers with affine cuts for the 9-atom rows in part 40, block 0. -/
noncomputable def cubeRootNineDirectPolytopesPart40Block0 : List (CubeRootPolytopeSimplexCertificate 8) := [
  ⟨rowAt 136, [.subset 71, .subset 192, .gapLower 1, .gapLower 0, .subset 259, .subset 97, .subset 47, .subset 288, .gapLower 2, .gapLower 6, .gapLower 3],
    [
      quadratureSimplex0,
      quadratureSimplex1,
      quadratureSimplex2,
      quadratureSimplex3,
      quadratureSimplex4,
      quadratureSimplex5,
      quadratureSimplex6,
      quadratureSimplex7,
      quadratureSimplex8,
      quadratureSimplex9,
      quadratureSimplex10,
      quadratureSimplex11,
      quadratureSimplex12,
      quadratureSimplex13,
      quadratureSimplex14,
      quadratureSimplex15,
      quadratureSimplex16,
      quadratureSimplex17,
      quadratureSimplex18,
      quadratureSimplex19,
      quadratureSimplex20,
      quadratureSimplex21,
      quadratureSimplex22,
      quadratureSimplex23,
      quadratureSimplex24
    ],
    .split ![331, 131, -69, -69, -69, -69, 131, -69, -69]
      (.split ![131, 331, -69, -69, -69, -69, 131, -69, -69]
        (.split coordinateRow53
          (.split coordinateRow54
            (.split ![0, -1, 0, 0, 0, -1, 0, 1, 0]
              (coverLeaf0)
              (coverLeaf1))
            (coverLeaf2))
          (.split coordinateRow55
            (coverLeaf3)
            (.split coordinateRow56
              (coverLeaf4)
              (coverLeaf5))))
        (.split ![131, 531, -469, -69, -69, -269, 131, 131, -69]
          (.split coordinateRow54
            (.split coordinateRow53
              (coverLeaf6)
              (coverLeaf7))
            (coverLeaf8))
          (.split coordinateRow55
            (coverLeaf9)
            (.split coordinateRow56
              (coverLeaf10)
              (coverLeaf11)))))
      (.split ![1, 0, 0, 0, 0, 0, 1, 0, -1]
        (.split ![-531, 269, -331, 69, 69, -131, -131, 269, 69]
          (.split coordinateRow54
            (.split ![-531, -131, 69, 69, 69, -131, -131, 269, 69]
              (coverLeaf12)
              (coverLeaf13))
            (coverLeaf14))
          (.split coordinateRow55
            (coverLeaf15)
            (.split coordinateRow56
              (coverLeaf16)
              (coverLeaf17))))
        (.split ![-131, 269, -331, 69, 69, -131, 269, 269, -331]
          (.split ![-131, -131, 69, 69, 69, -131, 269, 269, -331]
            (.split ![0, 0, 0, 0, 0, 1, -1, -1, 1]
              (coverLeaf18)
              (coverLeaf19))
            (coverLeaf20))
          (.split coordinateRow55
            (.split ![269, -131, -331, 69, 69, -131, 269, 269, -331]
              (coverLeaf21)
              (coverLeaf22))
            (.split coordinateRow56
              (coverLeaf23)
              (coverLeaf24)))))⟩,
  ⟨rowAt 137, [.subset 47, .subset 71, .subset 58, .gapLower 6, .subset 97, .subset 60, .subset 31, .gapLower 7, .gapLower 0, .subset 76, .gapLower 3, .gapLower 2],
    [
      quadratureSimplex25,
      quadratureSimplex26,
      quadratureSimplex27,
      quadratureSimplex28,
      quadratureSimplex29,
      quadratureSimplex30,
      quadratureSimplex31,
      quadratureSimplex32,
      quadratureSimplex33,
      quadratureSimplex34,
      quadratureSimplex35,
      quadratureSimplex36,
      quadratureSimplex37,
      quadratureSimplex38,
      quadratureSimplex39,
      quadratureSimplex40,
      quadratureSimplex41,
      quadratureSimplex42,
      quadratureSimplex43,
      quadratureSimplex44,
      quadratureSimplex45
    ],
    .split ![-69, -69, 131, -69, -69, -269, 331, -69, -69]
      (.split ![69, 69, -131, 69, 69, 269, -331, 269, -131]
        (.split coordinateRow103
          (.split ![131, 131, 131, -69, -69, -69, 531, -469, -69]
            (coverLeaf25)
            (coverLeaf26))
          (.split coordinateRow104
            (coverLeaf27)
            (coverLeaf28)))
        (.split coordinateRow104
          (.split ![69, 69, -131, 69, 69, 269, 69, -131, -131]
            (.split coordinateRow103
              (coverLeaf29)
              (coverLeaf30))
            (.split coordinateRow105
              (coverLeaf31)
              (coverLeaf32)))
          (.split ![-131, 69, -131, 69, 69, 169, -31, -31, -31]
            (.split ![131, -69, 131, -69, -69, -169, 431, -369, 31]
              (coverLeaf33)
              (coverLeaf34))
            (.split coordinateRow105
              (coverLeaf35)
              (coverLeaf36)))))
      (.split ![1, 1, 0, 0, 0, 1, 1, -2, 0]
        (.split ![-331, -331, -131, -131, 269, -131, 69, 69, 69]
          (.split coordinateRow106
            (coverLeaf37)
            (.split ![331, 331, 131, 131, -269, 131, 731, -869, -69]
              (coverLeaf38)
              (coverLeaf39)))
          (.split ![-1, -1, 0, 0, 0, -1, 1, 0, 0]
            (coverLeaf40)
            (.split ![-331, -331, -131, 69, 69, -131, 69, 69, 69]
              (coverLeaf41)
              (coverLeaf42))))
        (.split coordinateRow106
          (.split coordinateRow103
            (coverLeaf43)
            (.split coordinateRow104
              (coverLeaf44)
              (coverLeaf45)))
          (.split coordinateRow103
            (coverLeaf46)
            (.split coordinateRow104
              (coverLeaf47)
              (coverLeaf48)))))⟩,
  ⟨rowAt 140, [.gapLower 4, .gapLower 1, .gapLower 0, .subset 267, .subset 49, .subset 31, .subset 272, .gapLower 5, .gapLower 6, .subset 263],
    [
      quadratureSimplex46,
      quadratureSimplex47,
      quadratureSimplex48,
      quadratureSimplex49,
      quadratureSimplex50,
      quadratureSimplex51,
      quadratureSimplex52,
      quadratureSimplex53,
      quadratureSimplex54,
      quadratureSimplex55
    ],
    .split ![0, 0, -1, 0, -1, 0, 0, 0, 1]
      (.split ![1, -1, 1, 0, 1, 0, 0, 0, -1]
        (.split coordinateRow140
          (coverLeaf49)
          (.split coordinateRow141
            (coverLeaf50)
            (coverLeaf51)))
        (.split coordinateRow141
          (coverLeaf52)
          (.split ![-1, 0, 0, 0, -1, 0, 0, 0, 1]
            (coverLeaf53)
            (coverLeaf54))))
      (.split ![1, 0, -1, 0, -1, 1, 0, 0, 0]
        (.split coordinateRow140
          (coverLeaf55)
          (coverLeaf56))
        (.split coordinateRow141
          (coverLeaf57)
          (coverLeaf58)))⟩,
  ⟨rowAt 141, [.subset 137, .subset 31, .subset 192, .gapLower 3, .gapLower 1, .gapLower 0, .subset 75, .gapLower 7, .gapLower 4, .subset 56],
    [
      quadratureSimplex56,
      quadratureSimplex57,
      quadratureSimplex58,
      quadratureSimplex59,
      quadratureSimplex60
    ],
    .split ![-1, 0, 0, 0, -1, 0, 1, 0, 0]
      (.split ![1, 0, 0, 1, 0, 0, -1, 0, 0]
        (coverLeaf59)
        (coverLeaf60))
      (.split ![-1, 1, -1, 0, -1, 0, 1, 0, 0]
        (coverLeaf61)
        (.split ![0, 0, -1, 0, -1, 0, 1, 0, 0]
          (coverLeaf62)
          (coverLeaf63)))⟩]

end LeanGoldbach.CubeRootNinePolytopePart40
