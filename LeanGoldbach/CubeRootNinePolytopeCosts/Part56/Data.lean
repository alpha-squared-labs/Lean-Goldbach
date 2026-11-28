/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part56.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart56

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex47 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow105, coordinateRow106, coordinateRow112, coordinateRow127, coordinateRow119, coordinateRow143, coordinateRow132, coordinateRow133, coordinateRow122],
       ![coordinateRow144, coordinateRow115, coordinateRow145, coordinateRow136, coordinateRow125, coordinateRow146, coordinateRow139, ![(mkRat 1965 34), (mkRat (-4035) 34), (mkRat 1965 34), (mkRat (-1035) 34), (mkRat (-1035) 34), (mkRat 4965 34), (mkRat (-1035) 34), (mkRat (-1035) 34), (mkRat (-1035) 34)], ![(mkRat (-1048) 17), (mkRat 552 17), (mkRat 552 17), (mkRat 552 17), (mkRat 552 17), (mkRat (-2648) 17), (mkRat 552 17), (mkRat 552 17), (mkRat 552 17)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex48 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow105, coordinateRow106, coordinateRow112, coordinateRow127, coordinateRow119, coordinateRow143, coordinateRow132, coordinateRow113, coordinateRow122],
       ![coordinateRow144, coordinateRow115, coordinateRow145, coordinateRow136, coordinateRow125, coordinateRow146, ![(mkRat (-414) 17), (mkRat (-414) 17), (mkRat 786 17), (mkRat (-414) 17), (mkRat (-414) 17), (mkRat 1986 17), (mkRat (-414) 17), (mkRat (-414) 17), (mkRat (-414) 17)], ![(mkRat (-1703) 34), (mkRat 3497 34), (mkRat (-1703) 34), (mkRat 897 34), (mkRat 897 34), (mkRat (-4303) 34), (mkRat 897 34), (mkRat 897 34), (mkRat 897 34)], coordinateRow131], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex49 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow105, coordinateRow106, coordinateRow112, coordinateRow127, coordinateRow119, coordinateRow143, ![(mkRat 131 1800), (mkRat 131 1800), (mkRat 131 1800), (mkRat 131 1800), (mkRat 131 1800), (mkRat 19 150), (mkRat 131 900), (mkRat 131 900), (mkRat 131 600)], coordinateRow113, coordinateRow122],
       ![coordinateRow144, coordinateRow115, coordinateRow145, coordinateRow136, coordinateRow125, ![(mkRat 524 17), (mkRat 524 17), (mkRat 524 17), (mkRat (-276) 17), (mkRat (-276) 17), (mkRat 524 17), (mkRat (-276) 17), (mkRat (-276) 17), (mkRat (-276) 17)], ![(mkRat 621 34), (mkRat 621 34), (mkRat (-1179) 34), (mkRat 621 34), (mkRat 621 34), (mkRat (-2979) 34), (mkRat 621 34), (mkRat 621 34), (mkRat 621 34)], coordinateRow120, coordinateRow131], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex50 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow105, coordinateRow106, coordinateRow112, coordinateRow127, coordinateRow119, coordinateRow143, coordinateRow132, coordinateRow133, coordinateRow140],
       ![coordinateRow144, coordinateRow115, coordinateRow141, coordinateRow136, coordinateRow125, coordinateRow146, coordinateRow139, coordinateRow142, ![(mkRat 1179 34), (mkRat (-621) 34), (mkRat (-621) 34), (mkRat (-621) 34), (mkRat (-621) 34), (mkRat 2979 34), (mkRat (-621) 34), (mkRat (-621) 34), (mkRat (-621) 34)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex51 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow157, coordinateRow158],
       ![coordinateRow159, coordinateRow160, coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow165, ![(mkRat (-759) 13), (mkRat 3641 13), (mkRat 3641 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13)], ![0, (mkRat (-3200) 13), (mkRat (-3200) 13), 0, 0, 0, 0, (mkRat 3200 13), 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex52 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow158, coordinateRow166],
       ![coordinateRow159, coordinateRow160, coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow164, ![(mkRat (-690) 13), (mkRat 1310 13), (mkRat 5310 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13), (mkRat (-690) 13)], coordinateRow167, ![(mkRat 1035 13), (mkRat (-4965) 13), (mkRat (-4965) 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13), (mkRat 1035 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex53 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow155, coordinateRow158, coordinateRow166, coordinateRow168],
       ![coordinateRow159, coordinateRow160, coordinateRow161, coordinateRow162, coordinateRow163, ![(mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 2648 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13)], coordinateRow167, coordinateRow169, coordinateRow170], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex54 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow153, coordinateRow154, ![(mkRat 9 200), (mkRat 17 200), (mkRat 17 200), (mkRat 17 200), (mkRat 9 100), (mkRat 13 100), (mkRat 13 100), (mkRat 7 40), (mkRat 7 40)], coordinateRow158, coordinateRow166, coordinateRow168],
       ![coordinateRow159, coordinateRow160, coordinateRow161, coordinateRow162, ![(mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13)], coordinateRow171, coordinateRow167, coordinateRow169, coordinateRow60], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex55 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow153, coordinateRow154, ![(mkRat 103 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 283 2200), (mkRat 283 2200), (mkRat 373 2200), (mkRat 193 1100)], coordinateRow155, coordinateRow156, coordinateRow172],
       ![coordinateRow159, coordinateRow173, coordinateRow161, ![(mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13)], coordinateRow163, ![(mkRat 759 13), (mkRat 759 13), (mkRat 759 13), (mkRat 759 13), (mkRat 759 13), (mkRat 759 13), (mkRat 759 13), (mkRat (-3641) 13), (mkRat 759 13)], coordinateRow164, coordinateRow165, ![(mkRat (-966) 13), (mkRat 1834 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex56 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow157, coordinateRow172],
       ![coordinateRow159, coordinateRow173, coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow165, ![(mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat 3641 13), (mkRat (-759) 13)], ![0, (mkRat 2800 13), (mkRat 2800 13), 0, 0, 0, 0, (mkRat (-2800) 13), 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex57 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow176, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow182],
       ![coordinateRow74, coordinateRow183, coordinateRow184, coordinateRow185, coordinateRow186, coordinateRow77, coordinateRow187, coordinateRow188, ![0, 0, (mkRat 1600 3), (mkRat (-1600) 3), 0, 0, 0, (mkRat (-1600) 3), (mkRat 1600 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex58 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow176, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow189],
       ![coordinateRow74, coordinateRow183, coordinateRow184, coordinateRow185, coordinateRow186, coordinateRow190, coordinateRow187, coordinateRow191, ![0, 0, (mkRat (-1900) 3), (mkRat 1900 3), 0, 0, 0, (mkRat 1900 3), (mkRat (-1900) 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex59 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow176, coordinateRow177, coordinateRow178, coordinateRow192, coordinateRow179, coordinateRow180, coordinateRow182],
       ![coordinateRow74, coordinateRow183, coordinateRow184, coordinateRow185, coordinateRow193, coordinateRow194, coordinateRow77, coordinateRow187, ![0, 0, (mkRat 3200 3), 0, 0, 0, (mkRat (-1600) 3), 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex60 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow176, coordinateRow177, coordinateRow195, coordinateRow178, coordinateRow192, coordinateRow179, coordinateRow180],
       ![coordinateRow74, coordinateRow183, coordinateRow184, coordinateRow196, coordinateRow197, coordinateRow193, coordinateRow194, ![0, 0, (mkRat 1400 3), (mkRat 1400 3), 0, 0, (mkRat (-1400) 3), 0, 0], coordinateRow187], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex61 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow176, coordinateRow177, coordinateRow195, coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow189],
       ![coordinateRow74, coordinateRow183, coordinateRow184, coordinateRow196, coordinateRow197, coordinateRow186, coordinateRow190, coordinateRow187, ![0, 0, (mkRat 1900 3), (mkRat 1900 3), 0, 0, (mkRat (-1900) 3), (mkRat 1900 3), (mkRat (-1900) 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex62 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow176, coordinateRow177, coordinateRow195, coordinateRow178, coordinateRow192, coordinateRow180, coordinateRow198],
       ![coordinateRow74, coordinateRow183, coordinateRow184, coordinateRow196, coordinateRow199, coordinateRow193, coordinateRow13, ![0, 0, (mkRat 1300 3), (mkRat 1300 3), 0, (mkRat (-1300) 3), 0, 0, 0], ![0, 0, (mkRat (-1900) 3), (mkRat (-1900) 3), 0, 0, (mkRat 1900 3), 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex63 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow176, coordinateRow178, coordinateRow200, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow182],
       ![coordinateRow74, coordinateRow183, coordinateRow104, coordinateRow186, coordinateRow201, coordinateRow77, coordinateRow187, coordinateRow188, ![0, (mkRat (-1600) 3), 0, (mkRat (-1600) 3), 0, 0, (mkRat 1600 3), (mkRat (-1600) 3), (mkRat 1600 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex64 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow176, coordinateRow178, coordinateRow200, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow189],
       ![coordinateRow74, coordinateRow183, coordinateRow104, coordinateRow186, coordinateRow201, ![0, (mkRat (-1400) 3), (mkRat (-1400) 3), 0, 0, 0, (mkRat 1400 3), (mkRat (-1400) 3), (mkRat 1400 3)], coordinateRow187, coordinateRow202, ![0, (mkRat 1900 3), 0, (mkRat 1900 3), 0, 0, (mkRat (-1900) 3), (mkRat 1900 3), (mkRat (-1900) 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex65 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow176, coordinateRow178, coordinateRow200, coordinateRow180, coordinateRow203, coordinateRow181, coordinateRow189],
       ![coordinateRow74, coordinateRow183, coordinateRow104, coordinateRow186, coordinateRow42, coordinateRow187, ![0, (mkRat 1700 3), (mkRat 1700 3), 0, 0, 0, (mkRat (-1700) 3), (mkRat 1700 3), (mkRat (-1700) 3)], coordinateRow202, coordinateRow204], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex66 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow176, coordinateRow178, coordinateRow192, coordinateRow200, coordinateRow179, coordinateRow180, coordinateRow182],
       ![coordinateRow74, coordinateRow183, coordinateRow104, coordinateRow193, coordinateRow194, coordinateRow201, coordinateRow77, coordinateRow187, ![0, (mkRat (-1600) 3), (mkRat 1600 3), 0, 0, 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex67 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow176, ![(mkRat 39 1000), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 117 1000), (mkRat 77 500), (mkRat 77 500), (mkRat 77 500), (mkRat 77 500)], coordinateRow177, coordinateRow195, coordinateRow178, coordinateRow192, coordinateRow198],
       ![coordinateRow74, ![(mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)], coordinateRow184, ![0, 0, -500, -500, 0, 500, 0, 0, 0], coordinateRow196, coordinateRow199, coordinateRow193, coordinateRow13, ![0, 0, 0, 0, 0, (mkRat (-1900) 3), (mkRat 1900 3), 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow176, coordinateRow205, coordinateRow206, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow182],
       ![coordinateRow207, coordinateRow183, coordinateRow104, coordinateRow208, coordinateRow209, ![0, (mkRat 1400 3), (mkRat (-1400) 3), 0, 0, 0, (mkRat (-1400) 3), 0, (mkRat 1400 3)], coordinateRow187, coordinateRow210, coordinateRow211], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow176, coordinateRow205, coordinateRow206, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow189],
       ![coordinateRow207, coordinateRow183, coordinateRow104, coordinateRow208, coordinateRow209, coordinateRow190, coordinateRow187, coordinateRow202, coordinateRow212], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow176, coordinateRow205, coordinateRow206, coordinateRow213, coordinateRow180, coordinateRow181, coordinateRow182],
       ![coordinateRow207, coordinateRow183, coordinateRow104, coordinateRow208, coordinateRow214, ![0, (mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0, (mkRat 1100 3), 0, (mkRat (-1100) 3)], coordinateRow187, coordinateRow210, coordinateRow31], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow176, coordinateRow205, coordinateRow200, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow182],
       ![coordinateRow207, coordinateRow183, coordinateRow104, coordinateRow215, coordinateRow216, coordinateRow77, coordinateRow187, coordinateRow210, coordinateRow211], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow176, coordinateRow205, coordinateRow200, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow189],
       ![coordinateRow207, coordinateRow183, coordinateRow104, coordinateRow215, coordinateRow216, ![0, (mkRat (-1400) 3), 0, (mkRat 1400 3), 0, 0, (mkRat 1400 3), (mkRat (-1400) 3), 0], coordinateRow187, coordinateRow202, coordinateRow212], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex73 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow176, coordinateRow205, coordinateRow200, coordinateRow180, coordinateRow203, coordinateRow181, coordinateRow189],
       ![coordinateRow207, coordinateRow183, coordinateRow104, coordinateRow215, coordinateRow42, coordinateRow187, ![0, (mkRat 1700 3), 0, (mkRat (-1700) 3), 0, 0, (mkRat (-1700) 3), (mkRat 1700 3), 0], coordinateRow202, coordinateRow204], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow176, coordinateRow177, coordinateRow206, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow182],
       ![coordinateRow207, coordinateRow183, coordinateRow184, coordinateRow185, coordinateRow217, ![0, 0, (mkRat (-2800) 3), 0, 0, 0, 0, 0, (mkRat 1400 3)], coordinateRow187, coordinateRow210, ![0, 0, (mkRat 3200 3), 0, 0, 0, 0, (mkRat (-1600) 3), 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow176, coordinateRow177, coordinateRow206, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow189],
       ![coordinateRow207, coordinateRow183, coordinateRow184, coordinateRow185, coordinateRow217, coordinateRow190, coordinateRow187, coordinateRow191, ![0, 0, (mkRat (-3800) 3), 0, 0, 0, 0, (mkRat 1900 3), 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow176, coordinateRow177, coordinateRow206, coordinateRow213, coordinateRow180, coordinateRow181, coordinateRow182],
       ![coordinateRow207, coordinateRow183, coordinateRow184, coordinateRow185, coordinateRow214, ![0, 0, (mkRat 2200 3), 0, 0, 0, 0, 0, (mkRat (-1100) 3)], coordinateRow187, coordinateRow210, coordinateRow31], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex77 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow174, coordinateRow175, coordinateRow176, coordinateRow177, coordinateRow195, coordinateRow206, coordinateRow179, coordinateRow180, coordinateRow189],
       ![coordinateRow207, coordinateRow183, coordinateRow184, coordinateRow196, coordinateRow197, coordinateRow217, coordinateRow190, coordinateRow187, coordinateRow28], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex78 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow221, coordinateRow222, coordinateRow223, coordinateRow224, coordinateRow225, coordinateRow226, coordinateRow227, coordinateRow228, coordinateRow229],
       ![coordinateRow230, coordinateRow231, coordinateRow232, coordinateRow233, coordinateRow234, ![0, (mkRat 2400 13), 0, 0, 0, 0, (mkRat 2400 13), 0, (mkRat (-2400) 13)], coordinateRow235, coordinateRow236, coordinateRow237], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex79 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow221, coordinateRow222, coordinateRow223, coordinateRow224, coordinateRow225, coordinateRow226, coordinateRow228, coordinateRow238, coordinateRow229],
       ![coordinateRow230, coordinateRow231, coordinateRow232, coordinateRow233, coordinateRow234, ![0, 0, (mkRat 2400 13), 0, 0, (mkRat 2400 13), 0, 0, (mkRat (-2400) 13)], coordinateRow236, ![0, (mkRat 3200 13), (mkRat (-3200) 13), 0, 0, (mkRat (-3200) 13), (mkRat 3200 13), 0, 0], coordinateRow239], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex80 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow221, coordinateRow222, coordinateRow223, coordinateRow224, coordinateRow225, coordinateRow228, coordinateRow238, coordinateRow240, coordinateRow229],
       ![coordinateRow230, coordinateRow231, coordinateRow232, coordinateRow233, coordinateRow160, coordinateRow236, ![0, (mkRat 3200 13), 0, 0, 0, 0, (mkRat 3200 13), 0, (mkRat (-3200) 13)], ![0, 0, (mkRat (-2400) 13), 0, 0, (mkRat (-2400) 13), 0, 0, (mkRat 2400 13)], coordinateRow239], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex81 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow221, coordinateRow222, coordinateRow223, coordinateRow224, coordinateRow225, coordinateRow228, coordinateRow241, coordinateRow242, coordinateRow229],
       ![coordinateRow230, coordinateRow243, coordinateRow232, coordinateRow233, coordinateRow160, coordinateRow236, ![0, 0, (mkRat (-1600) 13), 0, 0, (mkRat (-1600) 13), 0, 0, (mkRat 1600 13)], coordinateRow235, coordinateRow237], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex82 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow221, coordinateRow222, coordinateRow223, coordinateRow224, coordinateRow225, coordinateRow228, coordinateRow241, coordinateRow240, coordinateRow229],
       ![coordinateRow230, coordinateRow243, coordinateRow232, coordinateRow233, coordinateRow160, coordinateRow236, ![0, (mkRat (-1600) 13), 0, 0, 0, 0, (mkRat (-1600) 13), 0, (mkRat 1600 13)], ![0, (mkRat 2400 13), (mkRat (-2400) 13), 0, 0, (mkRat (-2400) 13), (mkRat 2400 13), 0, 0], coordinateRow239], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 9-atom cover, part 56. -/
noncomputable def quadratureSimplex83 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow221, coordinateRow222, coordinateRow223, coordinateRow224, coordinateRow225, coordinateRow227, coordinateRow228, coordinateRow242, coordinateRow229],
       ![coordinateRow230, coordinateRow243, coordinateRow232, coordinateRow233, coordinateRow234, ![0, 0, (mkRat 3000 13), 0, 0, (mkRat 3000 13), 0, 0, (mkRat (-3000) 13)], coordinateRow236, ![0, (mkRat (-3000) 13), 0, 0, 0, 0, (mkRat (-3000) 13), 0, (mkRat 3000 13)], coordinateRow237], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 56, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(3, (mkRat 500 3))], [(1, 200)], [(2, 300)], [(10, (mkRat 1700 3))], [(9, 300)], [(8, 300)], [(13, (mkRat 11 6))], [(4, 400)], [(14, (mkRat 13 6))]]
/-- At leaf 1 of the 9-atom cover, part 56, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(3, (mkRat 500 3))], [(1, 200)], [(2, 300)], [(12, (mkRat 1700 3))], [(9, 300)], [(8, 300)], [(7, (mkRat 1100 3))], [(14, (mkRat 5 2))], [(4, 400)]]
/-- At leaf 2 of the 9-atom cover, part 56, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(3, (mkRat 500 3))], [(1, 200)], [(2, 300)], [(10, (mkRat 1700 3))], [(9, 300)], [(0, 300)], [(4, 400)], [(13, (mkRat 11 6))], [(7, (mkRat 1300 3))]]
/-- At leaf 3 of the 9-atom cover, part 56, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(3, (mkRat 500 3))], [(1, 200)], [(13, 300)], [(9, 300)], [(8, 300)], [(7, (mkRat 1100 3))], [(12, (mkRat 2200 3))], [(14, (mkRat 5 2))], [(4, 400)]]
/-- At leaf 4 of the 9-atom cover, part 56, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(3, (mkRat 500 3))], [(1, 200)], [(13, 300)], [(9, 300)], [(8, 300)], [(7, (mkRat 1100 3))], [(10, (mkRat 2200 3))], [(11, 2)], [(14, (mkRat 19 6))]]
/-- At leaf 5 of the 9-atom cover, part 56, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(6, (mkRat 500 3))], [(1, 200)], [(9, 300)], [(13, 600)], [(8, 300)], [(7, (mkRat 1100 3))], [(2, (mkRat 2200 3))], [(14, (mkRat 5 2))], [(4, 400)]]
/-- At leaf 6 of the 9-atom cover, part 56, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(6, (mkRat 500 3))], [(1, 200)], [(9, 300)], [(13, 600)], [(8, 300)], [(7, (mkRat 1100 3))], [(15, (mkRat 11 3))], [(11, 2)], [(14, (mkRat 19 6))]]
/-- At leaf 7 of the 9-atom cover, part 56, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(6, (mkRat 500 3))], [(1, 200)], [(9, 300)], [(10, 600)], [(8, 300)], [(7, (mkRat 1100 3))], [(11, 2)], [(15, (mkRat 5 2))], [(2, (mkRat 1900 3))]]
/-- At leaf 8 of the 9-atom cover, part 56, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(3, (mkRat 500 3))], [(1, 200)], [(14, 300)], [(12, (mkRat 3 2))], [(8, 300)], [(7, (mkRat 1100 3))], [(10, (mkRat 2200 3))], [(11, (mkRat 8 3))], [(4, (mkRat 1900 3))]]
/-- At leaf 9 of the 9-atom cover, part 56, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(6, (mkRat 500 3))], [(1, 200)], [(12, (mkRat 3 2))], [(14, 600)], [(8, 300)], [(7, (mkRat 1100 3))], [(13, (mkRat 11 3))], [(11, (mkRat 8 3))], [(4, (mkRat 1900 3))]]
/-- At leaf 10 of the 9-atom cover, part 56, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(6, (mkRat 500 3))], [(1, 200)], [(12, (mkRat 3 2))], [(10, 600)], [(8, 300)], [(7, (mkRat 1100 3))], [(13, 2)], [(14, (mkRat 1600 3))], [(4, (mkRat 1900 3))]]
/-- At leaf 11 of the 9-atom cover, part 56, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(6, (mkRat 500 3))], [(1, 200)], [(12, (mkRat 3 2))], [(10, 600)], [(8, 300)], [(7, (mkRat 1100 3))], [(11, 2)], [(14, 500)], [(2, (mkRat 1900 3))]]
/-- At leaf 12 of the 9-atom cover, part 56, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(3, (mkRat 500 3))], [(5, 200)], [(14, 300)], [(8, 300)], [(7, (mkRat 1100 3))], [(10, (mkRat 2200 3))], [(9, (mkRat 1600 3))], [(4, (mkRat 1900 3))], [(12, (mkRat 13 6))]]
/-- At leaf 13 of the 9-atom cover, part 56, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(6, (mkRat 500 3))], [(5, 200)], [(14, 600)], [(8, 300)], [(7, (mkRat 1100 3))], [(13, (mkRat 11 3))], [(9, (mkRat 1600 3))], [(4, (mkRat 1900 3))], [(12, (mkRat 13 6))]]
/-- At leaf 14 of the 9-atom cover, part 56, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(6, (mkRat 500 3))], [(5, 200)], [(10, 600)], [(8, 300)], [(7, (mkRat 1100 3))], [(9, 400)], [(14, (mkRat 5 2))], [(15, (mkRat 19 6))], [(12, (mkRat 13 6))]]
/-- At leaf 15 of the 9-atom cover, part 56, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(6, (mkRat 500 3))], [(5, 200)], [(10, 600)], [(8, 300)], [(7, (mkRat 1100 3))], [(9, 400)], [(4, 500)], [(15, (mkRat 3 2))], [(2, (mkRat 1300 3))]]
/-- At leaf 16 of the 9-atom cover, part 56, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(6, (mkRat 500 3))], [(5, 200)], [(10, 600)], [(8, 300)], [(7, (mkRat 1100 3))], [(13, 2)], [(14, (mkRat 8 3))], [(4, (mkRat 1900 3))], [(12, (mkRat 13 6))]]
/-- At leaf 17 of the 9-atom cover, part 56, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(5, (mkRat 1600 3))], [(9, (mkRat 400 3))], [(8, (mkRat 800 3))], [(1, 400)], [(4, 300)], [(7, (mkRat 400 3))], [(3, (mkRat 1100 3))], [(11, 3)], [(0, 200)]]
/-- At leaf 18 of the 9-atom cover, part 56, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(5, (mkRat 1600 3))], [(9, (mkRat 400 3))], [(8, (mkRat 800 3))], [(1, 400)], [(4, 300)], [(7, (mkRat 400 3))], [(10, (mkRat 11 3))], [(11, (mkRat 8 3))], [(2, 400)]]
/-- At leaf 19 of the 9-atom cover, part 56, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(5, (mkRat 1600 3))], [(9, (mkRat 400 3))], [(8, (mkRat 800 3))], [(1, 400)], [(11, 3)], [(7, (mkRat 400 3))], [(10, 2)], [(3, (mkRat 800 3))], [(2, 400)]]
/-- At leaf 20 of the 9-atom cover, part 56, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(5, (mkRat 1600 3))], [(9, (mkRat 400 3))], [(8, (mkRat 800 3))], [(12, 4)], [(7, (mkRat 400 3))], [(4, 200)], [(3, (mkRat 800 3))], [(2, 400)], [(11, 3)]]
/-- At leaf 21 of the 9-atom cover, part 56, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(6, (mkRat 800 3))], [(9, (mkRat 400 3))], [(8, (mkRat 800 3))], [(7, (mkRat 400 3))], [(12, (mkRat 5 3))], [(4, 200)], [(3, (mkRat 800 3))], [(2, 400)], [(1, 300)]]
/-- At leaf 22 of the 9-atom cover, part 56, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(10, (mkRat 400 3))], [(4, 300)], [(8, (mkRat 700 3))], [(7, (mkRat 1400 3))], [(12, (mkRat 3 2))], [(9, (mkRat 500 3))], [(2, 500)], [(11, (mkRat 5 2))], [(3, (mkRat 1000 3))]]
/-- At leaf 23 of the 9-atom cover, part 56, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(10, (mkRat 400 3))], [(4, 300)], [(8, (mkRat 700 3))], [(13, (mkRat 7 6))], [(9, (mkRat 500 3))], [(2, 500)], [(12, (mkRat 13 6))], [(6, 500)], [(3, (mkRat 1000 3))]]
/-- At leaf 24 of the 9-atom cover, part 56, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(10, (mkRat 400 3))], [(4, 300)], [(0, (mkRat 700 3))], [(9, (mkRat 500 3))], [(2, 500)], [(13, (mkRat 13 6))], [(7, (mkRat 2600 3))], [(6, 500)], [(3, (mkRat 1000 3))]]
/-- At leaf 25 of the 9-atom cover, part 56, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(10, (mkRat 400 3))], [(4, 300)], [(8, (mkRat 700 3))], [(7, (mkRat 1400 3))], [(6, 300)], [(9, (mkRat 500 3))], [(12, 500)], [(3, (mkRat 1000 3))], [(11, (mkRat 3 2))]]
/-- At leaf 26 of the 9-atom cover, part 56, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(10, (mkRat 400 3))], [(5, 300)], [(2, 400)], [(8, (mkRat 700 3))], [(7, (mkRat 1400 3))], [(6, 300)], [(9, (mkRat 500 3))], [(1, (mkRat 1000 3))], [(13, (mkRat 13 6))]]
/-- At leaf 27 of the 9-atom cover, part 56, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(10, (mkRat 400 3))], [(5, 300)], [(12, 400)], [(8, (mkRat 700 3))], [(7, (mkRat 1400 3))], [(6, 300)], [(9, (mkRat 500 3))], [(3, (mkRat 1000 3))], [(13, (mkRat 3 2))]]
/-- At leaf 28 of the 9-atom cover, part 56, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, (mkRat 400 3))], [(4, 300)], [(8, (mkRat 500 3))], [(3, (mkRat 1300 3))], [(1, (mkRat 1000 3))], [(7, (mkRat 500 3))], [(6, (mkRat 1000 3))], [(11, (mkRat 8 3))], [(0, 500)]]
/-- At leaf 29 of the 9-atom cover, part 56, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, (mkRat 400 3))], [(4, 300)], [(8, (mkRat 500 3))], [(3, (mkRat 1300 3))], [(10, (mkRat 1000 3))], [(7, (mkRat 500 3))], [(6, (mkRat 1000 3))], [(2, 500)], [(11, (mkRat 3 2))]]
/-- At leaf 30 of the 9-atom cover, part 56, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, (mkRat 400 3))], [(4, 300)], [(8, (mkRat 500 3))], [(11, (mkRat 1300 3))], [(7, (mkRat 500 3))], [(6, (mkRat 1000 3))], [(10, 400)], [(2, 500)], [(1, 300)]]
/-- At leaf 31 of the 9-atom cover, part 56, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 400 3))], [(5, 300)], [(8, (mkRat 500 3))], [(7, (mkRat 500 3))], [(6, (mkRat 1000 3))], [(11, (mkRat 800 3))], [(3, 400)], [(2, 500)], [(1, 300)]]
/-- At leaf 32 of the 9-atom cover, part 56, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(6, (mkRat 500 17))], [(10, (mkRat 500 17))], [(4, (mkRat 1500 17))], [(9, (mkRat 1100 17))], [(2, (mkRat 1800 17))], [(8, (mkRat 2200 17))], [(15, (mkRat 9 34))], [(16, (mkRat 5 17))], [(0, (mkRat 1300 17))]]
/-- At leaf 33 of the 9-atom cover, part 56, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(6, (mkRat 500 17))], [(10, (mkRat 500 17))], [(4, (mkRat 1500 17))], [(9, (mkRat 1100 17))], [(2, (mkRat 1800 17))], [(13, (mkRat 11 34))], [(15, (mkRat 9 34)), (16, (mkRat 9 34))], [(16, (mkRat 5 34))], [(1, (mkRat 1300 17))]]
/-- At leaf 34 of the 9-atom cover, part 56, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(6, (mkRat 500 17))], [(10, (mkRat 500 17))], [(4, (mkRat 1500 17))], [(9, (mkRat 1100 17))], [(2, (mkRat 1800 17))], [(13, (mkRat 11 34))], [(16, (mkRat 900 17))], [(15, (mkRat 5 34)), (16, (mkRat 500 17))], [(1, (mkRat 1300 17))]]
/-- At leaf 35 of the 9-atom cover, part 56, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(6, (mkRat 500 17))], [(10, (mkRat 500 17))], [(4, (mkRat 1500 17))], [(9, (mkRat 1100 17))], [(2, (mkRat 1800 17))], [(14, (mkRat 11 34))], [(16, (mkRat 1000 17))], [(15, (mkRat 5 34))], [(3, (mkRat 1300 17))]]
/-- At leaf 36 of the 9-atom cover, part 56, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(6, (mkRat 500 17))], [(10, (mkRat 500 17))], [(4, (mkRat 1500 17))], [(9, (mkRat 1100 17))], [(15, (mkRat 9 34))], [(13, (mkRat 5 17)), (14, (mkRat 5 34))], [(8, (mkRat 1000 17))], [(3, (mkRat 1300 17))], [(14, (mkRat 4 17))]]
/-- At leaf 37 of the 9-atom cover, part 56, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(6, (mkRat 500 17))], [(10, (mkRat 500 17))], [(4, (mkRat 1500 17))], [(11, (mkRat 11 34))], [(13, (mkRat 5 17)), (14, (mkRat 5 34)), (15, (mkRat 5 34))], [(15, (mkRat 5 34))], [(8, (mkRat 1000 17))], [(3, (mkRat 1300 17))], [(2, (mkRat 1600 17))]]
/-- At leaf 38 of the 9-atom cover, part 56, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(6, (mkRat 500 17))], [(10, (mkRat 500 17))], [(4, (mkRat 1500 17))], [(9, (mkRat 1100 17))], [(12, (mkRat 9 17))], [(3, (mkRat 900 17))], [(8, (mkRat 1000 17))], [(15, (mkRat 6 17))], [(1, (mkRat 1600 17))]]
/-- At leaf 39 of the 9-atom cover, part 56, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(6, (mkRat 500 17))], [(10, (mkRat 500 17))], [(4, (mkRat 1500 17))], [(9, (mkRat 1100 17))], [(12, (mkRat 9 17))], [(16, (mkRat 9 34))], [(8, (mkRat 1000 17))], [(15, (mkRat 13 34))], [(13, (mkRat 8 17))]]
/-- At leaf 40 of the 9-atom cover, part 56, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(6, (mkRat 500 17))], [(10, (mkRat 500 17))], [(4, (mkRat 1500 17))], [(9, (mkRat 1100 17))], [(14, (mkRat 9 34))], [(16, (mkRat 5 34))], [(8, (mkRat 1000 17))], [(3, (mkRat 1300 17))], [(13, (mkRat 8 17)), (16, (mkRat 4 17))]]
/-- At leaf 41 of the 9-atom cover, part 56, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(6, (mkRat 500 17))], [(10, (mkRat 500 17))], [(4, (mkRat 1500 17))], [(11, (mkRat 11 34))], [(12, (mkRat 5 17)), (14, (mkRat 5 17))], [(14, (mkRat 5 34))], [(8, (mkRat 1000 17))], [(3, (mkRat 1300 17))], [(2, (mkRat 1600 17))]]
/-- At leaf 42 of the 9-atom cover, part 56, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(6, (mkRat 500 17))], [(10, (mkRat 500 17))], [(4, (mkRat 1500 17))], [(13, (mkRat 11 34))], [(3, (mkRat 900 17))], [(12, (mkRat 5 34))], [(8, (mkRat 1000 17))], [(14, (mkRat 1200 17))], [(1, (mkRat 1600 17))]]
/-- At leaf 43 of the 9-atom cover, part 56, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(6, (mkRat 500 17))], [(10, (mkRat 500 17))], [(4, (mkRat 1500 17))], [(13, (mkRat 11 34))], [(15, (mkRat 900 17))], [(12, (mkRat 5 34))], [(8, (mkRat 1000 17))], [(14, (mkRat 1300 17))], [(2, (mkRat 1600 17))]]
/-- At leaf 44 of the 9-atom cover, part 56, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(6, (mkRat 500 17))], [(10, (mkRat 500 17))], [(4, (mkRat 1500 17))], [(11, (mkRat 11 34))], [(15, (mkRat 1000 17))], [(12, (mkRat 5 34)), (15, (mkRat 500 17))], [(8, (mkRat 1000 17))], [(3, (mkRat 1300 17))], [(2, (mkRat 1600 17))]]
/-- At leaf 45 of the 9-atom cover, part 56, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(6, (mkRat 500 17))], [(10, (mkRat 500 17))], [(5, (mkRat 750 17))], [(3, (mkRat 450 17)), (11, (mkRat 9 68)), (14, (mkRat 450 17))], [(9, (mkRat 500 17))], [(8, (mkRat 1000 17))], [(15, (mkRat 3 17))], [(14, (mkRat 1500 17))], [(1, (mkRat 1600 17))]]
/-- At leaf 46 of the 9-atom cover, part 56, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(6, (mkRat 500 17))], [(10, (mkRat 500 17))], [(5, (mkRat 750 17))], [(3, (mkRat 900 17))], [(9, (mkRat 500 17))], [(8, (mkRat 1000 17))], [(15, (mkRat 3 17))], [(13, (mkRat 15 68))], [(1, (mkRat 1600 17))]]
/-- At leaf 47 of the 9-atom cover, part 56, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(6, (mkRat 500 17))], [(10, (mkRat 500 17))], [(5, (mkRat 750 17))], [(11, (mkRat 9 34)), (13, (mkRat 9 68))], [(9, (mkRat 500 17))], [(8, (mkRat 1000 17))], [(13, (mkRat 3 17))], [(14, (mkRat 1300 17))], [(2, (mkRat 1600 17))]]
/-- At leaf 48 of the 9-atom cover, part 56, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(6, (mkRat 500 17))], [(10, (mkRat 500 17))], [(5, (mkRat 750 17))], [(13, (mkRat 9 68))], [(9, (mkRat 500 17))], [(8, (mkRat 1000 17))], [(15, (mkRat 3 17))], [(14, (mkRat 1500 17))], [(1, (mkRat 1600 17))]]
/-- At leaf 49 of the 9-atom cover, part 56, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(6, (mkRat 500 17))], [(10, (mkRat 500 17))], [(5, (mkRat 750 17))], [(3, (mkRat 900 17))], [(9, (mkRat 500 17))], [(8, (mkRat 1000 17))], [(15, (mkRat 3 17))], [(3, (mkRat 750 17)), (11, (mkRat 15 68)), (14, (mkRat 750 17))], [(1, (mkRat 1600 17))]]
/-- At leaf 50 of the 9-atom cover, part 56, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(6, (mkRat 500 17))], [(10, (mkRat 500 17))], [(5, (mkRat 750 17))], [(13, (mkRat 9 68))], [(9, (mkRat 500 17))], [(8, (mkRat 1000 17))], [(11, (mkRat 6 17)), (13, (mkRat 3 17))], [(14, (mkRat 1300 17))], [(2, (mkRat 1600 17))]]
/-- At leaf 51 of the 9-atom cover, part 56, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(6, (mkRat 500 17))], [(10, (mkRat 500 17))], [(12, (mkRat 1500 17))], [(13, (mkRat 5 17))], [(9, (mkRat 500 17))], [(8, (mkRat 1000 17))], [(3, (mkRat 1200 17))], [(14, (mkRat 15 34))], [(15, (mkRat 8 17))]]
/-- At leaf 52 of the 9-atom cover, part 56, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(6, (mkRat 500 17))], [(10, (mkRat 500 17))], [(12, (mkRat 1500 17))], [(1, (mkRat 1000 17))], [(9, (mkRat 500 17))], [(8, (mkRat 1000 17))], [(3, (mkRat 1200 17))], [(2, (mkRat 1500 17))], [(15, (mkRat 9 34))]]
/-- At leaf 53 of the 9-atom cover, part 56, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(6, (mkRat 500 17))], [(10, (mkRat 500 17))], [(12, (mkRat 1500 17))], [(13, (mkRat 5 17))], [(9, (mkRat 500 17))], [(8, (mkRat 1000 17))], [(11, (mkRat 6 17))], [(14, (mkRat 13 34))], [(2, (mkRat 1600 17))]]
/-- At leaf 54 of the 9-atom cover, part 56, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(7, (mkRat 500 17))], [(10, (mkRat 500 17))], [(5, (mkRat 1000 17))], [(9, (mkRat 500 17))], [(8, (mkRat 1000 17))], [(12, (mkRat 800 17))], [(3, (mkRat 1200 17))], [(13, (mkRat 15 34))], [(14, (mkRat 8 17))]]
/-- At leaf 55 of the 9-atom cover, part 56, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(7, (mkRat 500 17))], [(10, (mkRat 500 17))], [(1, (mkRat 1000 17))], [(9, (mkRat 500 17))], [(8, (mkRat 1000 17))], [(12, (mkRat 800 17))], [(3, (mkRat 1200 17))], [(2, (mkRat 1500 17))], [(14, (mkRat 9 34))]]
/-- At leaf 56 of the 9-atom cover, part 56, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(7, (mkRat 500 17))], [(10, (mkRat 500 17))], [(5, (mkRat 1000 17))], [(9, (mkRat 500 17))], [(8, (mkRat 1000 17))], [(12, (mkRat 800 17))], [(14, (mkRat 6 17))], [(13, (mkRat 13 34))], [(2, (mkRat 1600 17))]]
/-- At leaf 57 of the 9-atom cover, part 56, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(7, (mkRat 500 17))], [(10, (mkRat 500 17))], [(5, (mkRat 1000 17))], [(9, (mkRat 500 17))], [(8, (mkRat 1000 17))], [(4, (mkRat 800 17))], [(14, (mkRat 9 34))], [(3, (mkRat 1300 17))], [(2, (mkRat 1600 17))]]
/-- At leaf 58 of the 9-atom cover, part 56, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(10, (mkRat 800 13))], [(2, (mkRat 1600 13))], [(9, (mkRat 800 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(5, (mkRat 3200 13))], [(6, (mkRat 2000 13))], [(11, (mkRat 11 13))], [(12, (mkRat 3200 13))]]
/-- At leaf 59 of the 9-atom cover, part 56, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(10, (mkRat 800 13))], [(4, (mkRat 1600 13))], [(9, (mkRat 800 13))], [(3, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(13, (mkRat 11 13))], [(5, (mkRat 3200 13))], [(6, (mkRat 2000 13))], [(0, (mkRat 2800 13))]]
/-- At leaf 60 of the 9-atom cover, part 56, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(10, (mkRat 800 13))], [(4, (mkRat 1600 13))], [(9, (mkRat 800 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(5, (mkRat 3200 13))], [(6, (mkRat 2000 13))], [(13, (mkRat 11 13))], [(12, (mkRat 2800 13))]]
/-- At leaf 61 of the 9-atom cover, part 56, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(10, (mkRat 800 13))], [(2, (mkRat 1600 13))], [(9, (mkRat 800 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(5, (mkRat 3200 13))], [(12, (mkRat 10 13))], [(0, (mkRat 3200 13))], [(11, (mkRat 15 13))]]
/-- At leaf 62 of the 9-atom cover, part 56, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(10, (mkRat 800 13))], [(2, (mkRat 1600 13))], [(9, (mkRat 800 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(13, (mkRat 8 13))], [(0, (mkRat 3200 13))], [(6, (mkRat 3000 13))], [(12, 1)]]
/-- At leaf 63 of the 9-atom cover, part 56, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(10, (mkRat 800 13))], [(2, (mkRat 1600 13))], [(9, (mkRat 800 13))], [(8, (mkRat 1600 13))], [(1, (mkRat 1600 13))], [(13, 1)], [(0, (mkRat 3200 13))], [(6, (mkRat 3000 13))], [(5, 400)]]
/-- At leaf 64 of the 9-atom cover, part 56, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, (mkRat 400 3))], [(10, 300)], [(8, 300)], [(11, (mkRat 1300 3))], [(13, (mkRat 1400 3))], [(5, (mkRat 1400 3))], [(0, (mkRat 1300 3))], [(14, 700)], [(15, (mkRat 1600 3))]]
/-- At leaf 65 of the 9-atom cover, part 56, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, (mkRat 400 3))], [(10, 300)], [(8, 300)], [(11, (mkRat 1300 3))], [(13, (mkRat 1400 3))], [(7, (mkRat 1400 3))], [(0, (mkRat 1300 3))], [(12, 700)], [(15, (mkRat 1900 3))]]
/-- At leaf 66 of the 9-atom cover, part 56, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, (mkRat 400 3))], [(10, 300)], [(8, 300)], [(11, (mkRat 1300 3))], [(4, (mkRat 1400 3))], [(14, 300)], [(5, (mkRat 1400 3))], [(0, (mkRat 1300 3))], [(12, (mkRat 1600 3))]]
/-- At leaf 67 of the 9-atom cover, part 56, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(1, (mkRat 400 3))], [(10, 300)], [(8, 300)], [(11, (mkRat 1300 3))], [(13, 300)], [(14, (mkRat 1400 3))], [(0, (mkRat 1300 3))], [(4, 700)], [(15, (mkRat 1600 3))]]
/-- At leaf 68 of the 9-atom cover, part 56, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(1, (mkRat 400 3))], [(10, 300)], [(8, 300)], [(11, (mkRat 1300 3))], [(13, 300)], [(7, (mkRat 1400 3))], [(0, (mkRat 1300 3))], [(12, 700)], [(15, (mkRat 1900 3))]]
/-- At leaf 69 of the 9-atom cover, part 56, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(1, (mkRat 400 3))], [(10, 300)], [(8, 300)], [(11, (mkRat 1300 3))], [(5, 300)], [(14, (mkRat 1100 3))], [(0, (mkRat 1300 3))], [(4, 700)], [(7, (mkRat 1600 3))]]
/-- At leaf 70 of the 9-atom cover, part 56, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, (mkRat 400 3))], [(10, 300)], [(8, 300)], [(6, (mkRat 1300 3))], [(12, (mkRat 1100 3))], [(14, (mkRat 1400 3))], [(7, (mkRat 1400 3))], [(0, (mkRat 1300 3))], [(13, (mkRat 1900 3))]]
/-- At leaf 71 of the 9-atom cover, part 56, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(1, (mkRat 400 3))], [(10, 300)], [(8, 300)], [(6, (mkRat 1300 3))], [(12, (mkRat 1100 3))], [(14, 300)], [(7, (mkRat 1400 3))], [(0, (mkRat 1300 3))], [(4, (mkRat 1900 3))]]
/-- At leaf 72 of the 9-atom cover, part 56, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 400 3))], [(10, 300)], [(8, 300)], [(6, (mkRat 1300 3))], [(12, (mkRat 1100 3))], [(4, (mkRat 1400 3))], [(13, 300)], [(14, (mkRat 1400 3))], [(0, (mkRat 1300 3))]]
/-- At leaf 73 of the 9-atom cover, part 56, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(9, (mkRat 400 3))], [(10, 300)], [(8, 300)], [(6, (mkRat 1300 3))], [(5, (mkRat 1100 3))], [(4, (mkRat 1400 3))], [(7, 300)], [(15, (mkRat 1300 3))], [(14, (mkRat 1900 3))]]
/-- At leaf 74 of the 9-atom cover, part 56, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(9, (mkRat 400 3))], [(3, 300)], [(8, 300)], [(15, 500)], [(6, (mkRat 1300 3))], [(5, (mkRat 1100 3))], [(4, (mkRat 1400 3))], [(7, 300)], [(0, (mkRat 1900 3))]]
/-- At leaf 75 of the 9-atom cover, part 56, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(9, (mkRat 400 3))], [(10, 300)], [(2, 300)], [(12, (mkRat 1400 3))], [(11, 400)], [(5, (mkRat 1400 3))], [(0, (mkRat 1300 3))], [(14, 700)], [(13, (mkRat 1600 3))]]
/-- At leaf 76 of the 9-atom cover, part 56, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(9, (mkRat 400 3))], [(10, 300)], [(2, 300)], [(4, (mkRat 1400 3))], [(14, 300)], [(11, 400)], [(5, (mkRat 1400 3))], [(0, (mkRat 1300 3))], [(6, (mkRat 1600 3))]]
/-- At leaf 77 of the 9-atom cover, part 56, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf77 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(9, (mkRat 400 3))], [(10, 300)], [(2, 300)], [(12, (mkRat 1400 3))], [(11, 400)], [(14, (mkRat 1400 3))], [(0, (mkRat 1300 3))], [(6, 700)], [(13, (mkRat 1900 3))]]
/-- At leaf 78 of the 9-atom cover, part 56, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf78 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(9, (mkRat 400 3))], [(10, 300)], [(2, 300)], [(12, (mkRat 1400 3))], [(7, 400)], [(0, (mkRat 1300 3))], [(14, (mkRat 1700 3))], [(6, 700)], [(5, (mkRat 1900 3))]]
/-- At leaf 79 of the 9-atom cover, part 56, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf79 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(1, (mkRat 400 3))], [(10, 300)], [(2, 300)], [(11, (mkRat 700 3))], [(13, 300)], [(14, (mkRat 1400 3))], [(0, (mkRat 1300 3))], [(4, 700)], [(15, (mkRat 1600 3))]]
/-- At leaf 80 of the 9-atom cover, part 56, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf80 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(1, (mkRat 400 3))], [(10, 300)], [(2, 300)], [(11, (mkRat 700 3))], [(13, 300)], [(7, (mkRat 1400 3))], [(0, (mkRat 1300 3))], [(6, 700)], [(15, (mkRat 1900 3))]]
/-- At leaf 81 of the 9-atom cover, part 56, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf81 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(1, (mkRat 400 3))], [(10, 300)], [(2, 300)], [(11, (mkRat 700 3))], [(5, 300)], [(14, (mkRat 1100 3))], [(0, (mkRat 1300 3))], [(4, 700)], [(7, (mkRat 1600 3))]]
/-- At leaf 82 of the 9-atom cover, part 56, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf82 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(1, (mkRat 400 3))], [(10, 300)], [(2, 300)], [(12, (mkRat 700 3))], [(13, 400)], [(5, (mkRat 1400 3))], [(0, (mkRat 1300 3))], [(4, 700)], [(14, (mkRat 1600 3))]]
/-- At leaf 83 of the 9-atom cover, part 56, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf83 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(1, (mkRat 400 3))], [(10, 300)], [(2, 300)], [(12, (mkRat 700 3))], [(13, 400)], [(15, (mkRat 1400 3))], [(0, (mkRat 1300 3))], [(6, 700)], [(14, (mkRat 1900 3))]]
/-- At leaf 84 of the 9-atom cover, part 56, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf84 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(1, (mkRat 400 3))], [(10, 300)], [(2, 300)], [(12, (mkRat 700 3))], [(7, 400)], [(0, (mkRat 1300 3))], [(15, (mkRat 1700 3))], [(6, 700)], [(5, (mkRat 1900 3))]]
/-- At leaf 85 of the 9-atom cover, part 56, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf85 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, (mkRat 600 13))], [(3, (mkRat 2400 13))], [(8, (mkRat 1000 13))], [(7, (mkRat 2000 13))], [(2, (mkRat 1600 13))], [(10, (mkRat 2400 13))], [(11, (mkRat 3000 13))], [(5, (mkRat 1600 13))], [(0, (mkRat 3800 13))]]
/-- At leaf 86 of the 9-atom cover, part 56, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf86 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, (mkRat 600 13))], [(3, (mkRat 2400 13))], [(8, (mkRat 1000 13))], [(7, (mkRat 2000 13))], [(2, (mkRat 1600 13))], [(12, (mkRat 2400 13))], [(5, (mkRat 1600 13))], [(11, (mkRat 3200 13))], [(1, (mkRat 3800 13))]]
/-- At leaf 87 of the 9-atom cover, part 56, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf87 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, (mkRat 600 13))], [(3, (mkRat 2400 13))], [(8, (mkRat 1000 13))], [(7, (mkRat 2000 13))], [(6, (mkRat 1600 13))], [(5, (mkRat 1600 13))], [(10, (mkRat 3200 13))], [(12, (mkRat 2400 13))], [(1, (mkRat 3800 13))]]
/-- At leaf 88 of the 9-atom cover, part 56, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf88 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(9, (mkRat 600 13))], [(4, (mkRat 2400 13))], [(8, (mkRat 1000 13))], [(7, (mkRat 2000 13))], [(2, (mkRat 1600 13))], [(12, (mkRat 3000 13))], [(5, (mkRat 1600 13))], [(10, (mkRat 3000 13))], [(0, (mkRat 3800 13))]]
/-- At leaf 89 of the 9-atom cover, part 56, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf89 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 600 13))], [(4, (mkRat 2400 13))], [(8, (mkRat 1000 13))], [(7, (mkRat 2000 13))], [(6, (mkRat 1600 13))], [(5, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(11, (mkRat 3000 13))], [(0, (mkRat 3800 13))]]
/-- At leaf 90 of the 9-atom cover, part 56, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf90 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, (mkRat 600 13))], [(4, (mkRat 2400 13))], [(8, (mkRat 1000 13))], [(7, (mkRat 2000 13))], [(6, (mkRat 1600 13))], [(5, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(11, (mkRat 2400 13))], [(1, (mkRat 3800 13))]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- List of simplex covers with affine cuts for the 9-atom rows in part 56, block 0. -/
noncomputable def cubeRootNineDirectPolytopesPart56Block0 : List (CubeRootPolytopeSimplexCertificate 8) := [
  ⟨rowAt 218, [.subset 71, .subset 193, .gapLower 4, .subset 27, .gapLower 6, .subset 39, .subset 56, .gapLower 3, .gapLower 1, .gapLower 7, .subset 74],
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
      quadratureSimplex16
    ],
    .split ![269, 69, 69, -131, -131, 69, 69, -131, 69]
      (.split ![1, 1, 0, 0, -1, 0, 0, 0, 0]
        (.split ![-131, -331, 69, 69, 69, 69, -131, 69, 69]
          (.split ![131, 331, -69, 131, -269, -69, 131, -69, -69]
            (coverLeaf0)
            (coverLeaf1))
          (coverLeaf2))
        (.split coordinateRow43
          (.split coordinateRow44
            (coverLeaf3)
            (coverLeaf4))
          (.split coordinateRow44
            (coverLeaf5)
            (.split coordinateRow45
              (coverLeaf6)
              (coverLeaf7)))))
      (.split ![269, 69, 69, -131, -131, 69, 69, 69, -131]
        (.split coordinateRow45
          (.split coordinateRow43
            (coverLeaf8)
            (coverLeaf9))
          (.split ![0, 0, 0, 0, 1, -1, -1, 1, 0]
            (coverLeaf10)
            (coverLeaf11)))
        (.split coordinateRow45
          (.split coordinateRow43
            (coverLeaf12)
            (coverLeaf13))
          (.split ![-269, -69, -69, 131, -69, 131, 131, -269, 131]
            (.split ![269, 69, 69, -131, 69, -131, 69, 69, -131]
              (coverLeaf14)
              (coverLeaf15))
            (coverLeaf16))))⟩,
  ⟨rowAt 219, [.subset 30, .gapLower 7, .gapLower 2, .gapLower 1, .gapLower 3, .subset 280, .subset 384, .gapLower 0, .gapLower 6, .gapLower 5],
    [
      quadratureSimplex17,
      quadratureSimplex18,
      quadratureSimplex19,
      quadratureSimplex20,
      quadratureSimplex21
    ],
    .split ![31, 31, 31, -269, -69, 31, 31, 31, 31]
      (.split ![31, -69, 131, -269, -69, 31, 31, 31, 31]
        (coverLeaf17)
        (coverLeaf18))
      (.split ![31, 31, 31, -169, -169, 31, 31, 31, 31]
        (coverLeaf19)
        (.split ![31, 31, 31, -169, -169, 31, 31, 131, -69]
          (coverLeaf20)
          (coverLeaf21)))⟩,
  ⟨rowAt 220, [.subset 31, .subset 97, .subset 39, .gapLower 5, .subset 262, .subset 288, .gapLower 3, .gapLower 2, .gapLower 1, .gapLower 6, .subset 273],
    [
      quadratureSimplex22,
      quadratureSimplex23,
      quadratureSimplex24,
      quadratureSimplex25,
      quadratureSimplex26,
      quadratureSimplex27
    ],
    .split ![131, 331, 331, -69, -69, -69, -69, -69, -69]
      (.split ![-131, -331, -331, 269, -131, 69, 69, 69, 69]
        (coverLeaf22)
        (.split ![-131, -331, 69, -131, -131, 69, 69, 69, 69]
          (coverLeaf23)
          (coverLeaf24)))
      (.split ![0, 1, 1, 0, 0, -1, 0, 0, 0]
        (coverLeaf25)
        (.split coordinateRow87
          (coverLeaf26)
          (coverLeaf27)))⟩,
  ⟨rowAt 223, [.subset 39, .subset 97, .gapLower 1, .gapLower 0, .subset 259, .subset 320, .gapLower 2, .gapLower 3, .gapLower 6, .subset 288],
    [
      quadratureSimplex28,
      quadratureSimplex29,
      quadratureSimplex30,
      quadratureSimplex31
    ],
    .split ![0, 2, 0, 0, 0, 0, -1, 0, 0]
      (.split ![131, 331, -69, -69, -69, 131, -69, -69, -69]
        (coverLeaf28)
        (coverLeaf29))
      (.split ![1, 1, 0, 0, 0, 0, -1, 0, 0]
        (coverLeaf30)
        (coverLeaf31))⟩]
/-- List of simplex covers with affine cuts for the 9-atom rows in part 56, block 1. -/
noncomputable def cubeRootNineDirectPolytopesPart56Block1 : List (CubeRootPolytopeSimplexCertificate 8) := [
  ⟨rowAt 224, [.subset 31, .gapLower 5, .gapLower 1, .gapLower 0, .subset 39, .subset 97, .subset 259, .subset 288, .gapLower 2, .gapLower 3, .gapLower 6],
    [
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
      quadratureSimplex45,
      quadratureSimplex46,
      quadratureSimplex47,
      quadratureSimplex48,
      quadratureSimplex49,
      quadratureSimplex50
    ],
    .split ![331, 331, 131, -69, -69, -69, -69, -69, -69]
      (.split ![131, 331, 331, -269, 131, 131, -269, -69, -69]
        (.split ![131, 131, 531, -269, 131, 131, -269, -69, -69]
          (.split ![331, -69, 531, -269, 131, -69, -69, -69, -69]
            (.split ![331, -69, 131, 131, 131, -69, -69, -69, -69]
              (.split ![131, 131, 131, 131, 131, 131, -269, -69, -69]
                (coverLeaf32)
                (coverLeaf33))
              (.split ![1, -1, 0, 0, 0, -1, 1, 0, 0]
                (coverLeaf34)
                (coverLeaf35)))
            (.split coordinateRow147
              (coverLeaf36)
              (coverLeaf37)))
          (.split coordinateRow147
            (.split ![-131, -131, -531, 269, -131, -331, 469, 69, 69]
              (coverLeaf38)
              (.split ![69, -331, -531, 269, -131, -331, 469, 69, 69]
                (coverLeaf39)
                (coverLeaf40)))
            (coverLeaf41)))
        (.split ![131, 331, 331, -69, -69, 131, -269, -69, -69]
          (.split coordinateRow148
            (coverLeaf42)
            (.split ![1, 0, -1, 0, 0, -1, 1, 0, 0]
              (coverLeaf43)
              (coverLeaf44)))
          (.split coordinateRow148
            (.split coordinateRow149
              (coverLeaf45)
              (coverLeaf46))
            (coverLeaf47))))
      (.split coordinateRow43
        (.split ![531, 331, -69, -69, -69, -269, 131, -69, -69]
          (.split coordinateRow148
            (.split coordinateRow149
              (coverLeaf48)
              (coverLeaf49))
            (coverLeaf50))
          (.split ![-531, -131, -131, 69, 69, 69, 69, 69, 69]
            (.split ![531, 331, -69, -69, -69, -69, -69, -69, -69]
              (coverLeaf51)
              (coverLeaf52))
            (coverLeaf53)))
        (.split ![-131, 269, -131, 69, 69, -331, 69, 69, 69]
          (.split coordinateRow87
            (coverLeaf54)
            (coverLeaf55))
          (.split ![69, 69, -131, 69, 69, -331, 69, 69, 69]
            (coverLeaf56)
            (coverLeaf57))))⟩,
  ⟨rowAt 226, [.subset 134, .subset 30, .subset 39, .subset 384, .subset 161, .gapLower 2, .gapLower 1, .gapLower 3, .gapLower 7, .gapLower 5, .subset 98],
    [
      quadratureSimplex51,
      quadratureSimplex52,
      quadratureSimplex53,
      quadratureSimplex54,
      quadratureSimplex55,
      quadratureSimplex56
    ],
    .split ![69, -331, -331, 69, 69, 69, 69, 69, 69]
      (.split ![0, 1, 1, 0, 0, 0, 0, -1, 0]
        (coverLeaf58)
        (.split ![-69, -69, -69, -69, -69, -69, -69, 331, -69]
          (coverLeaf59)
          (coverLeaf60)))
      (.split coordinateRow170
        (coverLeaf61)
        (.split coordinateRow171
          (coverLeaf62)
          (coverLeaf63)))⟩,
  ⟨rowAt 227, [.gapLower 5, .subset 29, .subset 97, .subset 30, .gapLower 6, .gapLower 2, .gapLower 1, .gapLower 7, .subset 39, .subset 273, .subset 50],
    [
      quadratureSimplex57,
      quadratureSimplex58,
      quadratureSimplex59,
      quadratureSimplex60,
      quadratureSimplex61,
      quadratureSimplex62,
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
    .split ![0, 1, 1, 0, 0, 0, -1, 0, 0]
      (.split ![0, 0, -2, 0, 0, 0, 1, 0, 0]
        (.split coordinateRow218
          (.split coordinateRow219
            (.split ![0, 0, -1, 1, 0, 0, 0, 1, -1]
              (coverLeaf64)
              (coverLeaf65))
            (coverLeaf66))
          (.split ![0, 0, 2, 0, 0, 0, 0, 0, -1]
            (.split ![0, 0, -2, 0, 0, 0, 0, 1, 0]
              (coverLeaf67)
              (coverLeaf68))
            (coverLeaf69)))
        (.split coordinateRow219
          (.split coordinateRow218
            (coverLeaf70)
            (coverLeaf71))
          (.split ![0, 0, -1, -1, 0, 0, 1, 0, 0]
            (coverLeaf72)
            (.split ![0, 0, -1, -1, 0, 1, 0, 0, 0]
              (coverLeaf73)
              (coverLeaf74)))))
      (.split coordinateRow218
        (.split ![0, 1, 0, 1, 0, 0, -1, 1, -1]
          (.split coordinateRow219
            (coverLeaf75)
            (coverLeaf76))
          (.split ![0, 1, 1, 0, 0, 0, -1, 1, -1]
            (coverLeaf77)
            (coverLeaf78)))
        (.split ![0, 1, 0, -1, 0, 0, -1, 0, 1]
          (.split ![0, -1, 1, 0, 0, 0, 1, 0, -1]
            (.split coordinateRow220
              (coverLeaf79)
              (coverLeaf80))
            (coverLeaf81))
          (.split coordinateRow220
            (coverLeaf82)
            (.split ![0, 1, 0, -1, 0, 0, -1, 1, 0]
              (coverLeaf83)
              (coverLeaf84)))))⟩,
  ⟨rowAt 228, [.gapLower 5, .gapLower 1, .subset 259, .subset 288, .subset 98, .gapLower 6, .subset 39, .gapLower 2, .gapLower 3, .subset 30],
    [
      quadratureSimplex78,
      quadratureSimplex79,
      quadratureSimplex80,
      quadratureSimplex81,
      quadratureSimplex82,
      quadratureSimplex83
    ],
    .split ![0, -1, 0, 0, 0, 0, -1, 0, 1]
      (.split coordinateRow148
        (coverLeaf85)
        (.split coordinateRow244
          (coverLeaf86)
          (coverLeaf87)))
      (.split coordinateRow148
        (.split coordinateRow244
          (coverLeaf88)
          (coverLeaf89))
        (coverLeaf90))⟩]

end LeanGoldbach.CubeRootNinePolytopePart56
