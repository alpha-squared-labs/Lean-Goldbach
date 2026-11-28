/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part48.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart48

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex38 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow99, coordinateRow41, coordinateRow45, coordinateRow46, coordinateRow93, coordinateRow47, coordinateRow97, coordinateRow62],
       ![coordinateRow100, coordinateRow101, coordinateRow94, coordinateRow54, coordinateRow64, coordinateRow82, coordinateRow104, coordinateRow98, coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex39 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow99, coordinateRow41, coordinateRow45, coordinateRow46, coordinateRow93, coordinateRow105, coordinateRow106, coordinateRow62],
       ![coordinateRow100, coordinateRow107, coordinateRow94, coordinateRow54, coordinateRow64, coordinateRow82, ![(mkRat 483 13), (mkRat 483 13), (mkRat 483 13), (mkRat 1883 13), (mkRat 483 13), (mkRat 483 13), (mkRat 483 13), (mkRat (-2317) 13), (mkRat 483 13)], ![0, 0, 0, -200, 200, 0, 0, 200, -200], coordinateRow72], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex40 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow99, coordinateRow41, coordinateRow45, coordinateRow46, coordinateRow93, coordinateRow105, coordinateRow97, coordinateRow62],
       ![coordinateRow100, coordinateRow107, coordinateRow94, coordinateRow54, coordinateRow64, coordinateRow82, ![(mkRat 483 13), (mkRat 483 13), (mkRat 483 13), (mkRat 483 13), (mkRat 1883 13), (mkRat 483 13), (mkRat 483 13), (mkRat (-917) 13), (mkRat (-917) 13)], ![0, 0, 0, (mkRat 2400 13), (mkRat (-2400) 13), 0, 0, (mkRat (-2400) 13), (mkRat 2400 13)], coordinateRow75], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex41 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow99, coordinateRow41, coordinateRow45, coordinateRow46, coordinateRow93, coordinateRow68, coordinateRow106, coordinateRow62],
       ![coordinateRow100, coordinateRow107, coordinateRow94, coordinateRow54, coordinateRow64, coordinateRow95, ![(mkRat (-1518) 13), (mkRat (-1518) 13), (mkRat (-1518) 13), (mkRat (-5918) 13), (mkRat (-1518) 13), (mkRat (-1518) 13), (mkRat (-1518) 13), (mkRat 7282 13), (mkRat (-1518) 13)], coordinateRow108, coordinateRow72], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex42 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow40, coordinateRow99, coordinateRow41, coordinateRow44, coordinateRow45, coordinateRow46, coordinateRow68, coordinateRow106, coordinateRow62],
       ![coordinateRow100, coordinateRow107, coordinateRow50, ![(mkRat (-2800) 13), 0, (mkRat (-2800) 13), (mkRat (-2800) 13), 0, 0, 0, (mkRat 2800 13), 0], coordinateRow54, coordinateRow64, ![(mkRat 2882 13), (mkRat (-1518) 13), (mkRat 2882 13), (mkRat (-1518) 13), (mkRat (-1518) 13), (mkRat (-1518) 13), (mkRat (-1518) 13), (mkRat 2882 13), (mkRat (-1518) 13)], coordinateRow108, coordinateRow72], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex43 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow119, coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow125, coordinateRow126, coordinateRow127],
       ![coordinateRow128, coordinateRow107, coordinateRow50, coordinateRow129, coordinateRow130, coordinateRow131, ![(mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat 5296 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13)], ![(mkRat 1173 13), (mkRat 1173 13), (mkRat (-2227) 13), (mkRat (-9027) 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13)], coordinateRow132], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex44 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow119, coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow125, coordinateRow133, coordinateRow127],
       ![coordinateRow128, coordinateRow107, coordinateRow50, coordinateRow129, coordinateRow130, coordinateRow131, coordinateRow134, ![(mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat 7434 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13)], ![(mkRat 1035 13), (mkRat 1035 13), (mkRat (-4965) 13), (mkRat (-4965) 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex45 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow119, coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow126, coordinateRow127, coordinateRow135],
       ![coordinateRow128, coordinateRow107, coordinateRow50, coordinateRow129, coordinateRow130, coordinateRow136, ![(mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat 2227 13), (mkRat 2227 13), (mkRat 5627 13), (mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat (-1173) 13)], coordinateRow132, ![(mkRat 1518 13), (mkRat 1518 13), (mkRat (-2882) 13), (mkRat (-7282) 13), (mkRat (-2882) 13), (mkRat 1518 13), (mkRat 1518 13), (mkRat 1518 13), (mkRat 1518 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex46 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow119, coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow137, coordinateRow125, coordinateRow126, coordinateRow127],
       ![coordinateRow128, coordinateRow107, coordinateRow50, coordinateRow129, coordinateRow138, coordinateRow139, ![(mkRat 5296 13), (mkRat 5296 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13)], ![(mkRat (-5627) 13), (mkRat (-5627) 13), (mkRat (-2227) 13), (mkRat (-2227) 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13)], coordinateRow140], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex47 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow119, coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow137, coordinateRow125, coordinateRow133, coordinateRow127],
       ![coordinateRow128, coordinateRow107, coordinateRow50, coordinateRow129, coordinateRow138, coordinateRow139, coordinateRow134, ![(mkRat 4634 13), (mkRat 4634 13), (mkRat 1834 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13)], ![(mkRat (-1965) 13), (mkRat (-1965) 13), (mkRat (-4965) 13), (mkRat (-1965) 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex48 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow119, coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow137, coordinateRow126, coordinateRow127, coordinateRow141],
       ![coordinateRow128, coordinateRow107, coordinateRow50, coordinateRow129, coordinateRow138, coordinateRow142, coordinateRow143, coordinateRow140, ![(mkRat (-5958) 13), (mkRat (-5958) 13), (mkRat (-2358) 13), (mkRat 1242 13), (mkRat (-2358) 13), (mkRat 1242 13), (mkRat 1242 13), (mkRat 1242 13), (mkRat 1242 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex49 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow119, coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow144, coordinateRow137, coordinateRow125],
       ![coordinateRow128, coordinateRow107, coordinateRow50, coordinateRow129, coordinateRow145, coordinateRow146, ![(mkRat (-483) 13), (mkRat (-483) 13), (mkRat 3717 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13)], coordinateRow147, coordinateRow134], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex50 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow119, coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow124, coordinateRow137, coordinateRow125, coordinateRow133],
       ![coordinateRow128, coordinateRow107, coordinateRow50, coordinateRow129, coordinateRow145, ![(mkRat 524 13), (mkRat 524 13), (mkRat 1324 13), (mkRat 524 13), (mkRat (-276) 13), (mkRat (-276) 13), (mkRat (-276) 13), (mkRat (-276) 13), (mkRat (-276) 13)], ![(mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat 5627 13), (mkRat 5627 13), (mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat (-1173) 13)], coordinateRow134, ![(mkRat 966 13), (mkRat 966 13), (mkRat (-7434) 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex51 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow119, coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow148, coordinateRow123, coordinateRow137, coordinateRow125, coordinateRow126],
       ![coordinateRow128, coordinateRow107, coordinateRow50, coordinateRow149, coordinateRow150, coordinateRow138, coordinateRow147, ![(mkRat 2096 13), (mkRat 2096 13), (mkRat 5296 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13)], ![(mkRat (-2227) 13), (mkRat (-2227) 13), (mkRat (-5627) 13), (mkRat (-2227) 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat 1173 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex52 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow119, coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow148, coordinateRow123, coordinateRow137, coordinateRow126, coordinateRow141],
       ![coordinateRow128, coordinateRow107, coordinateRow50, coordinateRow149, coordinateRow150, coordinateRow138, coordinateRow142, coordinateRow143, ![(mkRat (-2358) 13), (mkRat (-2358) 13), (mkRat (-5958) 13), (mkRat 1242 13), (mkRat (-2358) 13), (mkRat 1242 13), (mkRat 1242 13), (mkRat 1242 13), (mkRat 1242 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex53 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow119, coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow148, coordinateRow123, coordinateRow144, coordinateRow137, coordinateRow125],
       ![coordinateRow128, coordinateRow107, coordinateRow50, coordinateRow149, coordinateRow150, coordinateRow145, ![(mkRat 917 13), (mkRat 917 13), (mkRat 2317 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13)], coordinateRow147, coordinateRow134], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex54 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow119, coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow151, coordinateRow124, coordinateRow144, coordinateRow137, coordinateRow125],
       ![coordinateRow128, coordinateRow107, coordinateRow152, coordinateRow129, coordinateRow153, coordinateRow146, ![(mkRat (-483) 13), (mkRat (-483) 13), (mkRat 2317 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13)], coordinateRow147, coordinateRow134], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex55 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow119, coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow151, coordinateRow124, coordinateRow137, coordinateRow125, coordinateRow133],
       ![coordinateRow128, coordinateRow107, coordinateRow152, coordinateRow129, coordinateRow153, ![(mkRat 524 13), (mkRat 524 13), (mkRat 524 13), (mkRat (-276) 13), (mkRat (-276) 13), (mkRat (-276) 13), (mkRat (-276) 13), (mkRat 524 13), (mkRat (-276) 13)], ![(mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat 2227 13), (mkRat 2227 13), (mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat (-1173) 13), (mkRat 2227 13), (mkRat (-1173) 13)], coordinateRow134, ![(mkRat 966 13), (mkRat 966 13), (mkRat (-4634) 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 966 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex56 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow119, coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow151, coordinateRow148, coordinateRow144, coordinateRow137, coordinateRow125],
       ![coordinateRow128, coordinateRow107, coordinateRow152, coordinateRow149, coordinateRow153, coordinateRow150, ![(mkRat 917 13), (mkRat 917 13), (mkRat 917 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat (-483) 13), (mkRat 917 13), (mkRat (-483) 13)], coordinateRow147, coordinateRow134], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex57 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow119, coordinateRow120, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow124, ![(mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 17 200), (mkRat 17 200), (mkRat 9 100), (mkRat 13 100), (mkRat 7 40), (mkRat 13 50)], coordinateRow127, coordinateRow135],
       ![coordinateRow128, ![(mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13)], coordinateRow50, coordinateRow129, coordinateRow130, coordinateRow136, coordinateRow154, coordinateRow132, ![0, 0, 0, (mkRat (-4400) 13), (mkRat 4400 13), 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex58 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow158, coordinateRow159, coordinateRow160, coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow164, ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 7 60), (mkRat 7 60), (mkRat 23 120), (mkRat 23 120)], coordinateRow165],
       ![coordinateRow166, coordinateRow167, coordinateRow56, coordinateRow168, coordinateRow169, coordinateRow10, ![0, 0, 0, (mkRat (-1600) 3), (mkRat 1600 3), 0, 0, 0, 0], ![-393, -393, -393, 207, -393, 807, 207, -393, 207], ![(mkRat 1048 3), (mkRat 1048 3), (mkRat 1048 3), -184, -184, -184, -184, (mkRat 1048 3), -184]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex59 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow158, coordinateRow159, coordinateRow160, coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow170, coordinateRow165],
       ![coordinateRow166, coordinateRow167, coordinateRow56, coordinateRow168, coordinateRow169, coordinateRow10, ![(mkRat (-1048) 3), (mkRat (-1048) 3), (mkRat (-1048) 3), (mkRat (-1048) 3), 184, (mkRat 2152 3), 184, (mkRat (-1048) 3), 184], ![(mkRat 917 3), (mkRat 917 3), (mkRat 917 3), -161, (mkRat 917 3), (mkRat (-1883) 3), -161, (mkRat 917 3), -161], coordinateRow36], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex60 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow158, coordinateRow159, coordinateRow160, coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow171, coordinateRow170, coordinateRow165],
       ![coordinateRow166, coordinateRow167, coordinateRow56, coordinateRow168, ![(mkRat (-3641) 6), (mkRat 253 2), (mkRat (-1441) 6), (mkRat (-1441) 6), (mkRat 253 2), (mkRat 2959 6), (mkRat 253 2), (mkRat (-1441) 6), (mkRat 253 2)], coordinateRow10, ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)], coordinateRow172, coordinateRow36], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex61 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow158, coordinateRow159, coordinateRow160, coordinateRow161, coordinateRow163, coordinateRow173, coordinateRow171, coordinateRow170, coordinateRow165],
       ![coordinateRow166, coordinateRow167, coordinateRow56, ![(mkRat (-800) 3), 0, 0, 0, (mkRat 800 3), (mkRat 800 3), 0, (mkRat (-800) 3), 0], coordinateRow10, coordinateRow174, coordinateRow15, coordinateRow172, coordinateRow36], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex62 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow158, coordinateRow159, coordinateRow160, coordinateRow163, coordinateRow173, coordinateRow171, ![(mkRat 1 25), (mkRat 1 25), (mkRat 3 40), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 77 400), (mkRat 77 400)], coordinateRow170, coordinateRow165],
       ![coordinateRow166, ![-161, -161, -161, (mkRat 917 3), (mkRat 917 3), (mkRat 917 3), -161, -161, -161], coordinateRow56, coordinateRow10, ![131, -69, 131, 131, 131, -69, -69, -69, -69], coordinateRow15, ![400, 0, 0, 0, -400, -400, 0, 400, 0], coordinateRow172, coordinateRow36], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex63 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow175, coordinateRow176, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow182, coordinateRow183],
       ![coordinateRow184, coordinateRow185, coordinateRow186, coordinateRow187, coordinateRow188, coordinateRow189, ![0, 0, 0, 0, 0, 120, 120, 0, -120], coordinateRow190, coordinateRow191], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex64 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow175, coordinateRow176, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow192, coordinateRow183],
       ![coordinateRow184, coordinateRow185, coordinateRow186, coordinateRow187, coordinateRow188, coordinateRow189, ![0, 0, 0, 0, 240, -120, 120, -120, 0], coordinateRow193, coordinateRow194], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex65 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow175, coordinateRow176, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow195, coordinateRow180, coordinateRow192, coordinateRow183],
       ![coordinateRow184, coordinateRow185, coordinateRow186, coordinateRow187, coordinateRow196, ![0, 0, 0, 0, -300, 150, -150, 150, 0], coordinateRow189, coordinateRow197, coordinateRow194], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex66 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow175, coordinateRow176, coordinateRow177, coordinateRow178, coordinateRow180, coordinateRow198, coordinateRow181, coordinateRow182, coordinateRow183],
       ![coordinateRow184, coordinateRow185, coordinateRow186, coordinateRow199, coordinateRow189, coordinateRow200, coordinateRow201, coordinateRow190, coordinateRow191], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex67 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow175, coordinateRow176, coordinateRow177, coordinateRow178, coordinateRow180, coordinateRow198, coordinateRow181, coordinateRow192, coordinateRow183],
       ![coordinateRow184, coordinateRow185, coordinateRow186, coordinateRow199, coordinateRow189, coordinateRow200, coordinateRow202, coordinateRow193, coordinateRow194], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow175, coordinateRow176, coordinateRow177, coordinateRow178, coordinateRow180, coordinateRow198, coordinateRow203, coordinateRow182, coordinateRow183],
       ![coordinateRow184, coordinateRow185, coordinateRow186, coordinateRow199, coordinateRow189, coordinateRow197, coordinateRow204, coordinateRow205, coordinateRow191], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow175, coordinateRow176, coordinateRow177, coordinateRow180, coordinateRow206, coordinateRow198, coordinateRow181, coordinateRow182, coordinateRow183],
       ![coordinateRow184, coordinateRow207, coordinateRow186, coordinateRow189, coordinateRow208, coordinateRow209, coordinateRow201, coordinateRow190, coordinateRow191], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow175, coordinateRow176, coordinateRow177, coordinateRow180, coordinateRow206, coordinateRow198, coordinateRow181, coordinateRow192, coordinateRow183],
       ![coordinateRow184, coordinateRow207, coordinateRow186, coordinateRow189, coordinateRow208, coordinateRow209, coordinateRow202, coordinateRow193, coordinateRow194], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow175, coordinateRow176, coordinateRow177, coordinateRow180, coordinateRow206, coordinateRow198, coordinateRow203, coordinateRow182, coordinateRow183],
       ![coordinateRow184, coordinateRow207, coordinateRow186, coordinateRow189, coordinateRow208, ![0, 0, 0, -70, -70, 70, 70, 70, -70], coordinateRow204, coordinateRow205, coordinateRow191], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow175, coordinateRow176, coordinateRow177, coordinateRow180, coordinateRow206, coordinateRow210, coordinateRow203, coordinateRow182, coordinateRow183],
       ![coordinateRow184, coordinateRow207, coordinateRow186, coordinateRow189, ![0, 0, 0, 0, 0, 60, 60, 0, -60], ![0, 0, 0, 100, 100, -100, -100, -100, 100], coordinateRow211, coordinateRow205, coordinateRow191], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex73 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow175, coordinateRow176, coordinateRow212, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow195, coordinateRow180, coordinateRow183],
       ![coordinateRow213, coordinateRow185, coordinateRow214, coordinateRow186, coordinateRow187, coordinateRow196, ![0, 0, 0, 0, -300, 300, 0, 150, -150], coordinateRow189, coordinateRow194], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow175, coordinateRow176, coordinateRow212, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow182, coordinateRow183],
       ![coordinateRow213, coordinateRow185, coordinateRow214, coordinateRow186, coordinateRow187, ![0, 0, 0, -200, -200, 400, 0, 200, -200], coordinateRow189, coordinateRow190, coordinateRow191], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow175, coordinateRow176, coordinateRow212, coordinateRow177, coordinateRow178, coordinateRow180, coordinateRow203, coordinateRow182, coordinateRow183],
       ![coordinateRow213, coordinateRow185, coordinateRow214, coordinateRow186, ![0, 0, 0, -150, -150, 150, 150, 150, -150], coordinateRow189, coordinateRow204, coordinateRow205, coordinateRow191], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow175, coordinateRow176, coordinateRow212, coordinateRow177, coordinateRow180, coordinateRow215, coordinateRow203, coordinateRow182, coordinateRow183],
       ![coordinateRow213, coordinateRow185, ![0, 0, 0, -110, -110, 0, 0, 110, 0], coordinateRow186, coordinateRow189, ![0, 0, 0, 70, 70, -70, -70, -70, 70], coordinateRow211, coordinateRow205, coordinateRow191], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex77 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow175, coordinateRow176, coordinateRow177, coordinateRow180, coordinateRow210, coordinateRow215, coordinateRow203, coordinateRow182, coordinateRow183],
       ![coordinateRow213, coordinateRow207, coordinateRow186, coordinateRow189, ![0, 0, 0, 100, 100, 0, 0, -100, 0], ![0, 0, 0, 0, 0, -70, -70, 0, 70], coordinateRow211, coordinateRow205, coordinateRow191], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex78 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow220, coordinateRow221, coordinateRow222, coordinateRow223, coordinateRow224, coordinateRow225, ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 227 1400), (mkRat 69 280)], coordinateRow226, coordinateRow227],
       ![coordinateRow228, coordinateRow229, coordinateRow230, coordinateRow209, coordinateRow231, ![(mkRat 131 5), (mkRat 131 5), (mkRat (-69) 5), (mkRat (-69) 5), (mkRat (-69) 5), (mkRat (-69) 5), (mkRat (-69) 5), (mkRat (-69) 5), (mkRat 131 5)], ![0, 0, 70, 0, 0, 0, 0, 70, -70], coordinateRow232, ![0, 0, -160, 160, 0, 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex79 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow220, coordinateRow221, coordinateRow222, coordinateRow223, coordinateRow224, coordinateRow225, coordinateRow226, coordinateRow227, coordinateRow233],
       ![coordinateRow228, coordinateRow229, coordinateRow230, coordinateRow209, coordinateRow231, coordinateRow234, coordinateRow232, ![0, 0, 0, 160, 0, 0, 0, 160, -160], ![0, 0, -130, 0, 0, 0, 0, -130, 130]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex80 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow220, coordinateRow221, coordinateRow222, coordinateRow223, coordinateRow224, coordinateRow225, ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 69 700), (mkRat 207 1400), (mkRat 73 280)], coordinateRow226, coordinateRow233],
       ![coordinateRow228, coordinateRow229, coordinateRow9, coordinateRow209, coordinateRow231, coordinateRow234, ![0, 0, 0, -70, 0, 0, 0, -70, 70], coordinateRow232, ![0, 0, -130, 130, 0, 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex81 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow235, coordinateRow236, coordinateRow237, coordinateRow238, coordinateRow239, coordinateRow240, coordinateRow241, coordinateRow242, coordinateRow243],
       ![coordinateRow244, coordinateRow245, coordinateRow246, coordinateRow247, coordinateRow248, coordinateRow249, ![0, -1000, 0, 0, 0, 0, 0, 500, 0], ![0, 1200, -600, 600, 0, 0, 0, -600, 0], coordinateRow250], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex82 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow235, coordinateRow236, coordinateRow237, coordinateRow238, coordinateRow239, coordinateRow240, coordinateRow241, coordinateRow251, coordinateRow243],
       ![coordinateRow244, coordinateRow245, coordinateRow246, coordinateRow247, coordinateRow248, coordinateRow249, ![0, 0, -500, 500, 0, 0, 0, 0, 0], ![0, (mkRat (-1700) 3), (mkRat 850 3), (mkRat (-850) 3), 0, 0, 0, (mkRat 850 3), 0], ![0, 0, (mkRat 1150 3), (mkRat 1150 3), 0, 0, 0, (mkRat (-1150) 3), 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex83 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow235, coordinateRow236, coordinateRow237, coordinateRow238, coordinateRow239, coordinateRow240, coordinateRow252, coordinateRow242, coordinateRow243],
       ![coordinateRow244, coordinateRow245, coordinateRow246, ![(mkRat (-207) 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2)], coordinateRow248, coordinateRow249, ![0, 800, 0, 0, 0, 0, 0, -400, 0], coordinateRow253, coordinateRow250], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex84 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow235, coordinateRow236, coordinateRow237, coordinateRow239, coordinateRow240, ![(mkRat 31 800), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 93 800), (mkRat 121 800), (mkRat 107 400)], coordinateRow252, coordinateRow242, coordinateRow243],
       ![coordinateRow244, coordinateRow245, ![(mkRat 155 3), -115, -115, -115, -115, (mkRat 155 3), (mkRat 155 3), (mkRat 155 3), (mkRat 155 3)], coordinateRow248, coordinateRow249, ![92, (mkRat 1076 3), 92, 92, 92, 92, 92, (mkRat (-524) 3), (mkRat (-524) 3)], ![-138, 262, -138, -138, -138, -138, -138, -138, 262], coordinateRow253, coordinateRow250], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex85 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow235, coordinateRow236, coordinateRow237, coordinateRow238, coordinateRow239, coordinateRow240, coordinateRow254, coordinateRow255, coordinateRow251],
       ![coordinateRow256, coordinateRow245, coordinateRow246, coordinateRow247, coordinateRow248, ![0, 0, 0, 300, 300, 0, 0, -300, 0], ![0, 0, 0, (mkRat (-2800) 3), 0, 0, 0, (mkRat 1400 3), 0], coordinateRow257, coordinateRow258], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex86 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow235, coordinateRow236, coordinateRow237, coordinateRow238, coordinateRow239, coordinateRow240, coordinateRow241, coordinateRow255, coordinateRow251],
       ![coordinateRow256, coordinateRow245, coordinateRow246, coordinateRow247, coordinateRow248, coordinateRow249, ![0, 0, 0, 1000, 0, 0, 0, -500, 0], ![0, 0, (mkRat (-2000) 3), (mkRat (-2000) 3), 0, 0, 0, (mkRat 2000 3), 0], coordinateRow258], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 87 in the 9-atom cover, part 48. -/
noncomputable def quadratureSimplex87 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow235, coordinateRow236, coordinateRow237, coordinateRow238, coordinateRow239, ![(mkRat 23 600), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 47 300), (mkRat 161 600)], coordinateRow254, coordinateRow255, coordinateRow251],
       ![coordinateRow256, coordinateRow245, coordinateRow246, coordinateRow247, ![(mkRat 262 3), (mkRat 262 3), (mkRat 262 3), (mkRat 262 3), (mkRat 262 3), -46, -46, -46, -46], ![0, 0, 0, -300, -300, 0, 0, 300, 0], coordinateRow172, coordinateRow257, coordinateRow258], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 48, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(11, 100)], [(10, 300)], [(5, 200)], [(4, 300)], [(7, 200)], [(14, (mkRat 4 3))], [(2, (mkRat 1400 3))], [(13, 400)], [(1, 300)]]
/-- At leaf 1 of the 9-atom cover, part 48, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(11, 100)], [(0, 300)], [(5, 200)], [(4, 300)], [(7, 200)], [(2, (mkRat 1400 3))], [(6, 400)], [(1, 300)], [(14, (mkRat 13 6))]]
/-- At leaf 2 of the 9-atom cover, part 48, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(11, 100)], [(10, 300)], [(5, 200)], [(4, 300)], [(7, 200)], [(6, (mkRat 800 3))], [(12, (mkRat 1400 3))], [(14, 300)], [(13, (mkRat 1900 3))]]
/-- At leaf 3 of the 9-atom cover, part 48, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(11, 100)], [(10, 300)], [(5, 200)], [(4, 300)], [(7, 200)], [(15, (mkRat 4 3))], [(12, (mkRat 1400 3))], [(14, 600)], [(1, (mkRat 1900 3))]]
/-- At leaf 4 of the 9-atom cover, part 48, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(11, 100)], [(10, 300)], [(5, 200)], [(4, 300)], [(8, 200)], [(12, (mkRat 1400 3))], [(15, (mkRat 8 3))], [(6, 600)], [(1, (mkRat 1900 3))]]
/-- At leaf 5 of the 9-atom cover, part 48, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(11, 100)], [(10, 300)], [(5, 200)], [(9, 300)], [(7, 200)], [(6, (mkRat 800 3))], [(14, 300)], [(12, (mkRat 1400 3))], [(2, (mkRat 1900 3))]]
/-- At leaf 6 of the 9-atom cover, part 48, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(11, 100)], [(10, 300)], [(5, 200)], [(9, 300)], [(7, 200)], [(13, (mkRat 4 3))], [(14, 600)], [(12, (mkRat 1400 3))], [(15, (mkRat 1900 3))]]
/-- At leaf 7 of the 9-atom cover, part 48, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(11, 100)], [(10, 300)], [(3, 200)], [(9, 300)], [(7, 200)], [(13, (mkRat 4 3))], [(2, 600)], [(1, (mkRat 1400 3))], [(15, (mkRat 1900 3))]]
/-- At leaf 8 of the 9-atom cover, part 48, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(11, 100)], [(10, 300)], [(5, 200)], [(9, 300)], [(8, 200)], [(13, (mkRat 8 3))], [(6, 600)], [(12, (mkRat 1400 3))], [(14, (mkRat 1900 3))]]
/-- At leaf 9 of the 9-atom cover, part 48, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(11, 100)], [(10, 300)], [(3, 200)], [(9, 300)], [(8, 200)], [(13, (mkRat 8 3))], [(15, 3)], [(1, (mkRat 1400 3))], [(14, (mkRat 1900 3))]]
/-- At leaf 10 of the 9-atom cover, part 48, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(11, 100)], [(10, 300)], [(3, 200)], [(9, 300)], [(8, 200)], [(2, (mkRat 1600 3))], [(15, (mkRat 17 6))], [(1, (mkRat 1400 3))], [(6, (mkRat 1900 3))]]
/-- At leaf 11 of the 9-atom cover, part 48, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(4, (mkRat 600 13))], [(3, (mkRat 1600 13))], [(11, (mkRat 8 13))], [(13, 1)], [(2, (mkRat 2800 13))], [(8, (mkRat 1600 13))], [(15, (mkRat 11 13))], [(1, 200)], [(14, (mkRat 20 13))]]
/-- At leaf 12 of the 9-atom cover, part 48, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(4, (mkRat 600 13))], [(3, (mkRat 1600 13))], [(11, (mkRat 8 13))], [(13, 1)], [(2, (mkRat 2800 13))], [(0, (mkRat 1600 13))], [(1, 200)], [(15, (mkRat 17 13))], [(7, (mkRat 4000 13))]]
/-- At leaf 13 of the 9-atom cover, part 48, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(4, (mkRat 600 13))], [(3, (mkRat 1600 13))], [(11, (mkRat 8 13))], [(13, 1)], [(12, (mkRat 14 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2200 13))], [(15, 1)], [(14, (mkRat 18 13))]]
/-- At leaf 14 of the 9-atom cover, part 48, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(4, (mkRat 600 13))], [(3, (mkRat 1600 13))], [(11, (mkRat 8 13))], [(6, 200)], [(12, (mkRat 14 13)), (15, (mkRat 7 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2200 13))], [(15, (mkRat 11 13))], [(1, (mkRat 3600 13))]]
/-- At leaf 15 of the 9-atom cover, part 48, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(4, (mkRat 600 13))], [(3, (mkRat 1600 13))], [(10, (mkRat 3200 13))], [(2, (mkRat 2800 13))], [(8, (mkRat 1600 13))], [(14, (mkRat 11 13))], [(1, (mkRat 1600 13))], [(16, (mkRat 15 13))], [(6, (mkRat 4000 13))]]
/-- At leaf 16 of the 9-atom cover, part 48, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(4, (mkRat 600 13))], [(3, (mkRat 1600 13))], [(10, (mkRat 3200 13))], [(2, (mkRat 2800 13))], [(8, (mkRat 1600 13))], [(14, (mkRat 11 13))], [(13, (mkRat 8 13))], [(16, 1)], [(15, (mkRat 20 13))]]
/-- At leaf 17 of the 9-atom cover, part 48, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(4, (mkRat 600 13))], [(3, (mkRat 1600 13))], [(10, (mkRat 3200 13))], [(12, (mkRat 14 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2200 13))], [(13, (mkRat 8 13))], [(6, 200)], [(15, (mkRat 18 13))]]
/-- At leaf 18 of the 9-atom cover, part 48, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(4, (mkRat 600 13))], [(3, (mkRat 1600 13))], [(10, (mkRat 3200 13))], [(2, (mkRat 2800 13))], [(0, (mkRat 1600 13))], [(1, (mkRat 1600 13))], [(14, (mkRat 12 13))], [(15, (mkRat 3000 13))], [(6, (mkRat 4000 13))]]
/-- At leaf 19 of the 9-atom cover, part 48, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(4, (mkRat 600 13))], [(3, (mkRat 1600 13))], [(10, (mkRat 3200 13))], [(2, (mkRat 2800 13))], [(0, (mkRat 1600 13))], [(1, (mkRat 1600 13))], [(16, (mkRat 12 13))], [(15, (mkRat 3400 13))], [(7, (mkRat 4000 13))]]
/-- At leaf 20 of the 9-atom cover, part 48, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(4, (mkRat 600 13))], [(3, (mkRat 1600 13))], [(10, (mkRat 3200 13))], [(2, (mkRat 2800 13))], [(0, (mkRat 1600 13))], [(13, (mkRat 8 13))], [(16, 1)], [(14, (mkRat 17 13))], [(7, (mkRat 4000 13))]]
/-- At leaf 21 of the 9-atom cover, part 48, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(4, (mkRat 600 13))], [(3, (mkRat 1600 13))], [(11, (mkRat 8 13))], [(14, 1)], [(8, (mkRat 1600 13))], [(7, (mkRat 2200 13))], [(15, (mkRat 17 13))], [(13, (mkRat 4400 13))], [(1, (mkRat 3600 13))]]
/-- At leaf 22 of the 9-atom cover, part 48, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(4, (mkRat 600 13))], [(3, (mkRat 1600 13))], [(11, (mkRat 8 13))], [(6, 200)], [(15, (mkRat 7 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2200 13))], [(12, (mkRat 11 13)), (13, (mkRat 2200 13))], [(1, (mkRat 3600 13))]]
/-- At leaf 23 of the 9-atom cover, part 48, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(4, (mkRat 600 13))], [(3, (mkRat 1600 13))], [(15, (mkRat 3200 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2200 13))], [(14, (mkRat 12 13))], [(6, (mkRat 3400 13))], [(13, (mkRat 4400 13))], [(1, (mkRat 3600 13))]]
/-- At leaf 24 of the 9-atom cover, part 48, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(4, (mkRat 600 13))], [(5, (mkRat 1600 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2200 13))], [(15, (mkRat 3200 13))], [(11, (mkRat 12 13))], [(6, (mkRat 3400 13))], [(13, (mkRat 4400 13))], [(1, (mkRat 3600 13))]]
/-- At leaf 25 of the 9-atom cover, part 48, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(4, (mkRat 600 13))], [(3, (mkRat 1600 13))], [(11, (mkRat 8 13))], [(15, 1)], [(8, (mkRat 1600 13))], [(7, (mkRat 2200 13))], [(12, (mkRat 17 13))], [(13, 200)], [(2, (mkRat 3600 13))]]
/-- At leaf 26 of the 9-atom cover, part 48, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(4, (mkRat 600 13))], [(3, (mkRat 1600 13))], [(14, (mkRat 3200 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2200 13))], [(15, (mkRat 12 13))], [(16, (mkRat 3400 13))], [(13, 200)], [(2, (mkRat 3600 13))]]
/-- At leaf 27 of the 9-atom cover, part 48, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(4, (mkRat 600 13))], [(3, (mkRat 1600 13))], [(14, (mkRat 3200 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2200 13))], [(12, (mkRat 12 13))], [(16, (mkRat 1600 13))], [(6, 200)], [(2, (mkRat 3600 13))]]
/-- At leaf 28 of the 9-atom cover, part 48, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(4, (mkRat 600 13))], [(5, (mkRat 1600 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2200 13))], [(14, (mkRat 3200 13))], [(11, (mkRat 12 13))], [(15, (mkRat 3400 13))], [(13, 200)], [(2, (mkRat 3600 13))]]
/-- At leaf 29 of the 9-atom cover, part 48, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(4, (mkRat 600 13))], [(5, (mkRat 1600 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2200 13))], [(14, (mkRat 3200 13))], [(16, (mkRat 12 13))], [(15, (mkRat 1600 13))], [(6, 200)], [(2, (mkRat 3600 13))]]
/-- At leaf 30 of the 9-atom cover, part 48, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(4, (mkRat 600 13))], [(5, (mkRat 1600 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2200 13))], [(10, (mkRat 3200 13))], [(11, (mkRat 8 13))], [(6, 200)], [(16, (mkRat 12 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 31 of the 9-atom cover, part 48, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(9, (mkRat 600 13))], [(11, (mkRat 8 13))], [(3, (mkRat 1600 13))], [(10, 400)], [(2, (mkRat 2800 13))], [(8, (mkRat 1600 13))], [(15, (mkRat 11 13))], [(1, 200)], [(14, (mkRat 20 13))]]
/-- At leaf 32 of the 9-atom cover, part 48, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(9, (mkRat 600 13))], [(11, (mkRat 8 13))], [(3, (mkRat 1600 13))], [(10, 400)], [(2, (mkRat 2800 13))], [(0, (mkRat 1600 13))], [(1, 200)], [(15, (mkRat 17 13))], [(7, (mkRat 4000 13))]]
/-- At leaf 33 of the 9-atom cover, part 48, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(9, (mkRat 600 13))], [(11, (mkRat 8 13))], [(3, (mkRat 1600 13))], [(10, 400)], [(15, (mkRat 14 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2200 13))], [(13, 1)], [(14, (mkRat 18 13))]]
/-- At leaf 34 of the 9-atom cover, part 48, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(9, (mkRat 600 13))], [(11, (mkRat 8 13))], [(3, (mkRat 1600 13))], [(12, 400)], [(8, (mkRat 1600 13))], [(7, (mkRat 2200 13))], [(15, (mkRat 17 13))], [(13, 1), (15, 1)], [(2, (mkRat 3600 13))]]
/-- At leaf 35 of the 9-atom cover, part 48, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(9, (mkRat 600 13))], [(11, (mkRat 8 13))], [(3, (mkRat 1600 13))], [(12, 400)], [(8, (mkRat 1600 13))], [(7, (mkRat 2200 13))], [(14, (mkRat 17 13))], [(15, (mkRat 4400 13))], [(1, (mkRat 3600 13))]]
/-- At leaf 36 of the 9-atom cover, part 48, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(9, (mkRat 600 13))], [(11, (mkRat 8 13))], [(3, (mkRat 1600 13))], [(12, 400)], [(8, (mkRat 1600 13))], [(7, (mkRat 2200 13))], [(13, (mkRat 17 13)), (15, (mkRat 3400 13))], [(15, 200)], [(2, (mkRat 3600 13))]]
/-- At leaf 37 of the 9-atom cover, part 48, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(9, (mkRat 600 13))], [(11, (mkRat 8 13))], [(3, (mkRat 1600 13))], [(15, 1)], [(14, (mkRat 7 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2200 13))], [(13, (mkRat 11 13))], [(1, (mkRat 3600 13))]]
/-- At leaf 38 of the 9-atom cover, part 48, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(9, (mkRat 600 13))], [(6, (mkRat 1600 13))], [(3, (mkRat 1600 13))], [(12, (mkRat 2800 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2200 13))], [(10, (mkRat 4400 13))], [(15, 1)], [(1, (mkRat 3600 13))]]
/-- At leaf 39 of the 9-atom cover, part 48, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(9, (mkRat 600 13))], [(11, (mkRat 8 13))], [(5, (mkRat 1600 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2200 13))], [(12, (mkRat 3200 13))], [(15, (mkRat 17 13))], [(13, (mkRat 4400 13))], [(1, (mkRat 3600 13))]]
/-- At leaf 40 of the 9-atom cover, part 48, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(9, (mkRat 600 13))], [(6, (mkRat 1600 13))], [(5, (mkRat 1600 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2200 13))], [(12, (mkRat 3200 13))], [(14, (mkRat 22 13))], [(15, 1)], [(1, (mkRat 3600 13))]]
/-- At leaf 41 of the 9-atom cover, part 48, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(9, (mkRat 600 13))], [(6, (mkRat 1600 13))], [(5, (mkRat 1600 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2200 13))], [(10, (mkRat 3200 13))], [(14, (mkRat 7 13))], [(13, 200)], [(1, (mkRat 3600 13))]]
/-- At leaf 42 of the 9-atom cover, part 48, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(9, (mkRat 600 13))], [(11, (mkRat 8 13))], [(5, (mkRat 1600 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2200 13))], [(12, (mkRat 3200 13))], [(14, (mkRat 17 13))], [(13, 200)], [(2, (mkRat 3600 13))]]
/-- At leaf 43 of the 9-atom cover, part 48, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(9, (mkRat 600 13))], [(11, (mkRat 8 13))], [(5, (mkRat 1600 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2200 13))], [(10, (mkRat 3200 13))], [(15, 1)], [(14, (mkRat 12 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 44 of the 9-atom cover, part 48, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(9, (mkRat 600 13))], [(6, (mkRat 1600 13))], [(5, (mkRat 1600 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2200 13))], [(10, (mkRat 3200 13))], [(15, (mkRat 7 13))], [(13, (mkRat 2400 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 45 of the 9-atom cover, part 48, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(11, (mkRat 800 13))], [(8, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(3, (mkRat 1600 13))], [(13, (mkRat 800 13))], [(14, (mkRat 16 13))], [(15, (mkRat 17 13))], [(1, (mkRat 3000 13))]]
/-- At leaf 46 of the 9-atom cover, part 48, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(11, (mkRat 800 13))], [(8, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(3, (mkRat 1600 13))], [(13, (mkRat 800 13))], [(5, (mkRat 3200 13))], [(15, (mkRat 14 13))], [(12, (mkRat 15 13)), (13, (mkRat 3000 13))]]
/-- At leaf 47 of the 9-atom cover, part 48, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(11, (mkRat 800 13))], [(8, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(3, (mkRat 1600 13))], [(7, (mkRat 800 13))], [(15, (mkRat 17 13))], [(1, (mkRat 3000 13))], [(14, (mkRat 22 13))]]
/-- At leaf 48 of the 9-atom cover, part 48, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(11, (mkRat 800 13))], [(2, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(3, (mkRat 1600 13))], [(7, (mkRat 800 13))], [(15, 1)], [(1, (mkRat 3000 13))], [(5, (mkRat 4400 13))]]
/-- At leaf 49 of the 9-atom cover, part 48, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(11, (mkRat 800 13))], [(8, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(6, (mkRat 1600 13))], [(13, (mkRat 3400 13))], [(15, (mkRat 16 13))], [(16, (mkRat 17 13))], [(14, (mkRat 3000 13))]]
/-- At leaf 50 of the 9-atom cover, part 48, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(11, (mkRat 800 13))], [(8, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(6, (mkRat 1600 13))], [(13, (mkRat 3400 13))], [(5, (mkRat 3200 13))], [(16, (mkRat 14 13))], [(12, (mkRat 15 13))]]
/-- At leaf 51 of the 9-atom cover, part 48, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(11, (mkRat 800 13))], [(8, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(6, (mkRat 1600 13))], [(7, (mkRat 3400 13))], [(5, (mkRat 3400 13))], [(14, (mkRat 3000 13))], [(15, (mkRat 18 13))]]
/-- At leaf 52 of the 9-atom cover, part 48, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(11, (mkRat 800 13))], [(8, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 1600 13))], [(14, (mkRat 2200 13))], [(6, (mkRat 1600 13))], [(1, (mkRat 3400 13))], [(15, (mkRat 16 13))], [(12, (mkRat 17 13))]]
/-- At leaf 53 of the 9-atom cover, part 48, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(11, (mkRat 800 13))], [(8, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 1600 13))], [(14, (mkRat 2200 13))], [(6, (mkRat 1600 13))], [(7, (mkRat 3400 13))], [(5, (mkRat 3400 13))], [(15, (mkRat 18 13))]]
/-- At leaf 54 of the 9-atom cover, part 48, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(11, (mkRat 800 13))], [(8, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(3, (mkRat 1600 13))], [(12, (mkRat 4 13)), (13, (mkRat 4 13))], [(14, (mkRat 16 13))], [(15, (mkRat 17 13))], [(1, (mkRat 3000 13))]]
/-- At leaf 55 of the 9-atom cover, part 48, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(11, (mkRat 800 13))], [(8, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(3, (mkRat 1600 13))], [(12, (mkRat 4 13)), (13, (mkRat 4 13))], [(5, (mkRat 3200 13))], [(15, (mkRat 14 13))], [(13, (mkRat 15 13))]]
/-- At leaf 56 of the 9-atom cover, part 48, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(11, (mkRat 800 13))], [(8, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(3, (mkRat 1600 13))], [(7, (mkRat 800 13))], [(15, (mkRat 17 13))], [(1, (mkRat 3000 13))], [(14, (mkRat 22 13))]]
/-- At leaf 57 of the 9-atom cover, part 48, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(11, (mkRat 800 13))], [(2, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(3, (mkRat 1600 13))], [(7, (mkRat 800 13))], [(15, 1)], [(1, (mkRat 3000 13))], [(5, (mkRat 4400 13))]]
/-- At leaf 58 of the 9-atom cover, part 48, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(11, (mkRat 800 13))], [(8, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(14, (mkRat 1600 13))], [(15, (mkRat 800 13))], [(16, (mkRat 7 13))], [(1, (mkRat 3400 13))], [(5, (mkRat 3200 13))]]
/-- At leaf 59 of the 9-atom cover, part 48, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(11, (mkRat 800 13))], [(8, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(14, (mkRat 1600 13))], [(12, (mkRat 4 13))], [(13, (mkRat 17 13))], [(5, (mkRat 3200 13))], [(16, (mkRat 14 13))]]
/-- At leaf 60 of the 9-atom cover, part 48, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(11, (mkRat 800 13))], [(8, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 1600 13))], [(15, (mkRat 2200 13))], [(14, (mkRat 1600 13))], [(12, (mkRat 7 13))], [(1, (mkRat 3400 13))], [(5, (mkRat 3200 13))]]
/-- At leaf 61 of the 9-atom cover, part 48, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(11, (mkRat 800 13))], [(8, (mkRat 1600 13))], [(0, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(14, (mkRat 1400 13))], [(15, (mkRat 800 13))], [(16, (mkRat 7 13))], [(1, (mkRat 3400 13))], [(5, (mkRat 3200 13))]]
/-- At leaf 62 of the 9-atom cover, part 48, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(11, (mkRat 800 13))], [(8, (mkRat 1600 13))], [(0, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(14, (mkRat 1400 13))], [(6, (mkRat 800 13))], [(3, (mkRat 3400 13))], [(5, (mkRat 3200 13))], [(16, (mkRat 14 13))]]
/-- At leaf 63 of the 9-atom cover, part 48, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(11, (mkRat 800 13))], [(8, (mkRat 1600 13))], [(0, (mkRat 1600 13))], [(4, (mkRat 1600 13))], [(14, (mkRat 1400 13))], [(15, (mkRat 2200 13))], [(6, (mkRat 1400 13))], [(1, (mkRat 3400 13))], [(5, (mkRat 3200 13))]]
/-- At leaf 64 of the 9-atom cover, part 48, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, 100)], [(3, (mkRat 1400 3))], [(8, 200)], [(5, (mkRat 800 3))], [(4, (mkRat 1100 3))], [(7, 300)], [(2, (mkRat 1600 3))], [(11, 3)], [(0, (mkRat 1600 3))]]
/-- At leaf 65 of the 9-atom cover, part 48, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, 100)], [(3, (mkRat 1400 3))], [(8, 200)], [(5, (mkRat 800 3))], [(4, (mkRat 1100 3))], [(7, 300)], [(10, (mkRat 8 3))], [(11, (mkRat 7 3))], [(1, (mkRat 1600 3))]]
/-- At leaf 66 of the 9-atom cover, part 48, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, 100)], [(3, (mkRat 1400 3))], [(8, 200)], [(5, (mkRat 800 3))], [(11, (mkRat 11 6))], [(7, 300)], [(10, (mkRat 3 2))], [(2, (mkRat 1400 3))], [(1, (mkRat 1600 3))]]
/-- At leaf 67 of the 9-atom cover, part 48, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, 100)], [(3, (mkRat 1400 3))], [(8, 200)], [(12, (mkRat 800 3))], [(7, 300)], [(11, 1)], [(4, 300)], [(2, (mkRat 1400 3))], [(1, (mkRat 1600 3))]]
/-- At leaf 68 of the 9-atom cover, part 48, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, 100)], [(6, (mkRat 1400 3))], [(8, 200)], [(7, 300)], [(5, 200)], [(4, 300)], [(12, 400)], [(2, (mkRat 1400 3))], [(1, (mkRat 1600 3))]]
/-- At leaf 69 of the 9-atom cover, part 48, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(5, 30)], [(6, 140)], [(9, 70)], [(4, 150)], [(11, 200)], [(7, 100)], [(12, 120)], [(13, 160)], [(0, 220)]]
/-- At leaf 70 of the 9-atom cover, part 48, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(5, 30)], [(6, 140)], [(9, 70)], [(4, 150)], [(11, 200)], [(7, 100)], [(14, 120)], [(13, 70)], [(1, 110)]]
/-- At leaf 71 of the 9-atom cover, part 48, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(5, 30)], [(6, 140)], [(9, 70)], [(4, 150)], [(3, 200)], [(14, 150)], [(7, 100)], [(12, 70)], [(1, 110)]]
/-- At leaf 72 of the 9-atom cover, part 48, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(2, 30)], [(6, 140)], [(12, 110)], [(9, 70)], [(4, 150)], [(10, 200)], [(7, 100)], [(13, 160)], [(0, 220)]]
/-- At leaf 73 of the 9-atom cover, part 48, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(2, 30)], [(6, 140)], [(12, 110)], [(9, 70)], [(4, 150)], [(3, 200)], [(13, 150)], [(7, 100)], [(1, 110)]]
/-- At leaf 74 of the 9-atom cover, part 48, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(5, 30)], [(6, 140)], [(9, 70)], [(13, 150)], [(7, 100)], [(11, 70)], [(10, 120)], [(12, 160)], [(0, 220)]]
/-- At leaf 75 of the 9-atom cover, part 48, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(5, 30)], [(8, 140)], [(9, 70)], [(7, 100)], [(13, 60)], [(4, 70)], [(10, 120)], [(12, 160)], [(0, 220)]]
/-- At leaf 76 of the 9-atom cover, part 48, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(5, 30)], [(6, 140)], [(9, 70)], [(13, 150)], [(7, 100)], [(11, 70)], [(3, 120)], [(12, 70)], [(1, 110)]]
/-- At leaf 77 of the 9-atom cover, part 48, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf77 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(5, 30)], [(8, 140)], [(9, 70)], [(7, 100)], [(13, 60)], [(4, 70)], [(3, 120)], [(12, 70)], [(1, 110)]]
/-- At leaf 78 of the 9-atom cover, part 48, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf78 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(5, 30)], [(6, 140)], [(9, 70)], [(12, 150)], [(7, 100)], [(11, 70)], [(10, 110)], [(3, 160)], [(0, 220)]]
/-- At leaf 79 of the 9-atom cover, part 48, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf79 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(5, 30)], [(8, 140)], [(9, 70)], [(7, 100)], [(12, 60)], [(13, 70)], [(10, 110)], [(3, 160)], [(0, 220)]]
/-- At leaf 80 of the 9-atom cover, part 48, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf80 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(5, 30)], [(8, 140)], [(9, 70)], [(7, 100)], [(11, 60)], [(13, 100)], [(4, 110)], [(3, 160)], [(0, 220)]]
/-- At leaf 81 of the 9-atom cover, part 48, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf81 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(2, 30)], [(6, 140)], [(11, 110)], [(9, 70)], [(13, 150)], [(7, 100)], [(10, 110)], [(3, 160)], [(0, 220)]]
/-- At leaf 82 of the 9-atom cover, part 48, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf82 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(2, 30)], [(6, 140)], [(12, 110)], [(9, 70)], [(7, 100)], [(13, 70)], [(4, 110)], [(3, 160)], [(0, 220)]]
/-- At leaf 83 of the 9-atom cover, part 48, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf83 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(2, 30)], [(8, 140)], [(9, 70)], [(7, 100)], [(12, 100)], [(11, 70)], [(4, 110)], [(3, 160)], [(0, 220)]]
/-- At leaf 84 of the 9-atom cover, part 48, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf84 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, 30)], [(8, 60)], [(4, 100)], [(7, 70)], [(6, 140)], [(1, 40)], [(10, 70)], [(3, 150)], [(0, 160)]]
/-- At leaf 85 of the 9-atom cover, part 48, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf85 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, 30)], [(8, 60)], [(4, 100)], [(7, 70)], [(6, 140)], [(5, 40)], [(3, 150)], [(11, 160)], [(10, 130)]]
/-- At leaf 86 of the 9-atom cover, part 48, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf86 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, 30)], [(8, 60)], [(2, 100)], [(7, 70)], [(6, 140)], [(5, 40)], [(11, 70)], [(3, 150)], [(0, 130)]]
/-- At leaf 87 of the 9-atom cover, part 48, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf87 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(5, (mkRat 800 3))], [(10, (mkRat 400 3))], [(7, (mkRat 500 3))], [(6, 300)], [(9, (mkRat 400 3))], [(8, 300)], [(12, 500)], [(11, 600)], [(0, (mkRat 2300 3))]]
/-- At leaf 88 of the 9-atom cover, part 48, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf88 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(5, (mkRat 800 3))], [(10, (mkRat 400 3))], [(7, (mkRat 500 3))], [(13, (mkRat 3 2))], [(9, (mkRat 400 3))], [(8, 300)], [(12, 400)], [(4, 600)], [(0, (mkRat 2300 3))]]
/-- At leaf 89 of the 9-atom cover, part 48, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf89 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(5, (mkRat 800 3))], [(10, (mkRat 400 3))], [(3, (mkRat 500 3))], [(9, (mkRat 400 3))], [(8, 300)], [(13, (mkRat 4 3))], [(6, 400)], [(4, 600)], [(0, (mkRat 2300 3))]]
/-- At leaf 90 of the 9-atom cover, part 48, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf90 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(2, (mkRat 800 3))], [(10, (mkRat 400 3))], [(7, (mkRat 500 3))], [(6, 300)], [(9, (mkRat 400 3))], [(13, 300)], [(12, (mkRat 1400 3))], [(4, (mkRat 2000 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 91 of the 9-atom cover, part 48, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf91 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(2, (mkRat 800 3))], [(10, (mkRat 400 3))], [(7, (mkRat 500 3))], [(6, 300)], [(1, (mkRat 400 3))], [(13, 300)], [(8, (mkRat 1400 3))], [(4, (mkRat 2000 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 92 of the 9-atom cover, part 48, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf92 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(5, (mkRat 800 3))], [(10, (mkRat 400 3))], [(7, (mkRat 500 3))], [(6, 300)], [(9, (mkRat 400 3))], [(8, 300)], [(4, 500)], [(11, (mkRat 850 3))], [(13, (mkRat 1150 3))]]
/-- At leaf 93 of the 9-atom cover, part 48, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf93 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(2, (mkRat 800 3))], [(10, (mkRat 400 3))], [(7, (mkRat 500 3))], [(6, 300)], [(9, (mkRat 400 3))], [(8, 300)], [(12, 500)], [(13, (mkRat 2000 3))], [(0, (mkRat 1700 3))]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- List of simplex covers with affine cuts for the 9-atom rows in part 48, block 0. -/
noncomputable def cubeRootNineDirectPolytopesPart48Block0 : List (CubeRootPolytopeSimplexCertificate 8) := [
  ⟨rowAt 184, [.subset 112, .gapLower 0, .gapLower 4, .subset 135, .subset 272, .subset 145, .subset 53, .gapLower 2, .subset 31, .subset 261, .gapLower 5, .subset 140],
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
      quadratureSimplex10
    ],
    .split ![-1, 0, -1, 0, 1, 0, 0, 0, 0]
      (.split ![-1, 0, -1, 0, 0, 1, 0, 0, 0]
        (.split ![69, 69, 69, 69, -131, -331, 69, 69, 69]
          (coverLeaf0)
          (coverLeaf1))
        (.split coordinateRow37
          (coverLeaf2)
          (.split coordinateRow38
            (coverLeaf3)
            (coverLeaf4))))
      (.split coordinateRow38
        (.split coordinateRow37
          (coverLeaf5)
          (.split coordinateRow39
            (coverLeaf6)
            (coverLeaf7)))
        (.split coordinateRow39
          (coverLeaf8)
          (.split ![-131, -131, -331, 69, 69, -131, 69, 69, 69]
            (coverLeaf9)
            (coverLeaf10))))⟩,
  ⟨rowAt 185, [.subset 31, .gapLower 7, .gapLower 3, .subset 77, .subset 60, .subset 192, .gapLower 4, .gapLower 2, .gapLower 0, .subset 99, .subset 133],
    [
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
      quadratureSimplex24,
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
      quadratureSimplex42
    ],
    .split ![69, 69, 69, 69, 69, 269, 69, -131, -131]
      (.split coordinateRow109
        (.split ![-331, 69, -331, 69, 69, -131, 69, -131, 269]
          (.split coordinateRow110
            (.split coordinateRow111
              (coverLeaf11)
              (coverLeaf12))
            (.split coordinateRow112
              (coverLeaf13)
              (coverLeaf14)))
          (.split coordinateRow111
            (.split coordinateRow110
              (.split coordinateRow86
                (coverLeaf15)
                (coverLeaf16))
              (coverLeaf17))
            (.split ![0, 0, 1, -1, -1, 1, 0, 0, 0]
              (coverLeaf18)
              (.split coordinateRow86
                (coverLeaf19)
                (coverLeaf20)))))
        (.split coordinateRow113
          (.split coordinateRow114
            (.split coordinateRow115
              (coverLeaf21)
              (coverLeaf22))
            (.split coordinateRow116
              (coverLeaf23)
              (coverLeaf24)))
          (.split coordinateRow116
            (.split coordinateRow114
              (coverLeaf25)
              (.split coordinateRow117
                (coverLeaf26)
                (coverLeaf27)))
            (.split coordinateRow117
              (coverLeaf28)
              (.split coordinateRow118
                (coverLeaf29)
                (coverLeaf30))))))
      (.split coordinateRow116
        (.split coordinateRow112
          (.split coordinateRow110
            (.split coordinateRow111
              (coverLeaf31)
              (coverLeaf32))
            (.split coordinateRow109
              (coverLeaf33)
              (coverLeaf34)))
          (.split coordinateRow115
            (.split coordinateRow113
              (coverLeaf35)
              (coverLeaf36))
            (.split coordinateRow108
              (coverLeaf37)
              (coverLeaf38))))
        (.split coordinateRow113
          (.split coordinateRow118
            (.split coordinateRow108
              (coverLeaf39)
              (coverLeaf40))
            (coverLeaf41))
          (.split coordinateRow118
            (coverLeaf42)
            (.split coordinateRow108
              (coverLeaf43)
              (coverLeaf44)))))⟩,
  ⟨rowAt 186, [.subset 193, .gapLower 2, .subset 60, .subset 140, .subset 259, .gapLower 3, .subset 135, .subset 31, .gapLower 4, .subset 260, .subset 77, .gapLower 0],
    [
      quadratureSimplex43,
      quadratureSimplex44,
      quadratureSimplex45,
      quadratureSimplex46,
      quadratureSimplex47,
      quadratureSimplex48,
      quadratureSimplex49,
      quadratureSimplex50,
      quadratureSimplex51,
      quadratureSimplex52,
      quadratureSimplex53,
      quadratureSimplex54,
      quadratureSimplex55,
      quadratureSimplex56,
      quadratureSimplex57
    ],
    .split ![131, 131, 331, 131, -69, -69, -69, -69, -69]
      (.split ![-1, -1, 0, 1, 0, 0, 0, 0, 0]
        (.split coordinateRow155
          (.split coordinateRow156
            (coverLeaf45)
            (coverLeaf46))
          (.split coordinateRow154
            (coverLeaf47)
            (coverLeaf48)))
        (.split coordinateRow157
          (.split ![-331, -331, -131, 69, -131, 69, 69, 69, 69]
            (.split ![331, 331, 131, 131, -69, -69, -69, -69, -69]
              (coverLeaf49)
              (coverLeaf50))
            (coverLeaf51))
          (.split coordinateRow38
            (coverLeaf52)
            (coverLeaf53))))
      (.split ![-69, -69, 331, 331, -69, -69, -69, -69, -69]
        (.split coordinateRow155
          (.split coordinateRow156
            (coverLeaf54)
            (coverLeaf55))
          (.split coordinateRow154
            (coverLeaf56)
            (coverLeaf57)))
        (.split ![0, 0, 1, 1, 0, 0, 0, -1, 0]
          (.split coordinateRow157
            (.split ![69, 69, -531, -131, 69, 69, 69, 69, 69]
              (coverLeaf58)
              (coverLeaf59))
            (coverLeaf60))
          (.split coordinateRow157
            (.split ![69, 69, -331, 69, 69, 69, 69, -131, 69]
              (coverLeaf61)
              (coverLeaf62))
            (coverLeaf63))))⟩,
  ⟨rowAt 187, [.subset 135, .gapLower 4, .gapLower 3, .subset 137, .gapLower 0, .subset 29, .subset 56, .gapLower 5, .gapLower 7, .subset 99],
    [
      quadratureSimplex58,
      quadratureSimplex59,
      quadratureSimplex60,
      quadratureSimplex61,
      quadratureSimplex62
    ],
    .split ![131, 131, 131, 131, -69, -269, -69, 131, -69]
      (.split ![131, 131, 131, -69, 131, -269, -69, 131, -69]
        (coverLeaf64)
        (coverLeaf65))
      (.split coordinateRow174
        (coverLeaf66)
        (.split ![1, 0, 0, 0, -1, -1, 0, 1, 0]
          (coverLeaf67)
          (coverLeaf68)))⟩]
/-- List of simplex covers with affine cuts for the 9-atom rows in part 48, block 1. -/
noncomputable def cubeRootNineDirectPolytopesPart48Block1 : List (CubeRootPolytopeSimplexCertificate 8) := [
  ⟨rowAt 188, [.gapLower 4, .gapLower 7, .subset 259, .gapLower 3, .gapLower 5, .subset 99, .subset 29, .gapLower 2, .subset 133, .gapLower 0],
    [
      quadratureSimplex63,
      quadratureSimplex64,
      quadratureSimplex65,
      quadratureSimplex66,
      quadratureSimplex67,
      quadratureSimplex68,
      quadratureSimplex69,
      quadratureSimplex70,
      quadratureSimplex71,
      quadratureSimplex72,
      quadratureSimplex73,
      quadratureSimplex74,
      quadratureSimplex75,
      quadratureSimplex76,
      quadratureSimplex77
    ],
    .split ![0, 0, 0, 1, 1, -2, 0, -1, 1]
      (.split ![0, 0, 0, 1, 1, -1, 1, -1, 0]
        (.split coordinateRow216
          (.split coordinateRow217
            (coverLeaf69)
            (.split ![0, 0, 0, 0, -2, 1, -1, 1, 0]
              (coverLeaf70)
              (coverLeaf71)))
          (.split coordinateRow217
            (coverLeaf72)
            (coverLeaf73)))
        (.split coordinateRow217
          (.split coordinateRow218
            (coverLeaf74)
            (coverLeaf75))
          (.split coordinateRow218
            (coverLeaf76)
            (coverLeaf77))))
      (.split coordinateRow216
        (.split coordinateRow218
          (coverLeaf78)
          (.split coordinateRow219
            (coverLeaf79)
            (coverLeaf80)))
        (.split coordinateRow218
          (.split coordinateRow219
            (coverLeaf81)
            (coverLeaf82))
          (coverLeaf83)))⟩,
  ⟨rowAt 189, [.gapLower 2, .subset 259, .subset 140, .gapLower 3, .subset 260, .subset 135, .gapLower 4, .gapLower 5, .subset 29, .gapLower 0],
    [
      quadratureSimplex78,
      quadratureSimplex79,
      quadratureSimplex80
    ],
    .split ![0, 0, -1, 0, 0, 0, 0, -1, 1]
      (coverLeaf84)
      (.split ![0, 0, 0, -1, 0, 0, 0, -1, 1]
        (coverLeaf85)
        (coverLeaf86))⟩,
  ⟨rowAt 190, [.gapLower 1, .subset 31, .subset 46, .subset 30, .gapLower 2, .subset 162, .subset 258, .subset 99, .gapLower 3, .subset 135, .gapLower 5],
    [
      quadratureSimplex81,
      quadratureSimplex82,
      quadratureSimplex83,
      quadratureSimplex84,
      quadratureSimplex85,
      quadratureSimplex86,
      quadratureSimplex87
    ],
    .split ![0, -2, 1, -1, 0, 0, 0, 1, 0]
      (.split ![0, 2, 0, 0, 0, 0, 0, -1, 0]
        (coverLeaf87)
        (.split ![69, 269, 69, 69, 69, 69, 69, -131, -131]
          (coverLeaf88)
          (coverLeaf89)))
      (.split ![0, 0, 0, 2, 0, 0, 0, -1, 0]
        (.split ![0, 0, 0, -1, -1, 0, 0, 1, 0]
          (coverLeaf90)
          (coverLeaf91))
        (.split ![0, 0, -1, -1, 0, 0, 0, 1, 0]
          (coverLeaf92)
          (coverLeaf93)))⟩]

end LeanGoldbach.CubeRootNinePolytopePart48
