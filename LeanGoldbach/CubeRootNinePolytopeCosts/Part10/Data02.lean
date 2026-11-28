/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part10.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart10

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex60 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow149, coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow115, coordinateRow111],
       ![coordinateRow104, coordinateRow76, coordinateRow150, coordinateRow151, coordinateRow156, coordinateRow157, coordinateRow116, coordinateRow153, coordinateRow118], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex61 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow149, coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow101, coordinateRow111],
       ![coordinateRow104, coordinateRow76, coordinateRow150, coordinateRow151, coordinateRow156, coordinateRow157, coordinateRow158, coordinateRow154, coordinateRow155], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex62 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow149, coordinateRow98, coordinateRow99, coordinateRow130, coordinateRow115, coordinateRow111],
       ![coordinateRow104, coordinateRow76, coordinateRow150, coordinateRow151, coordinateRow156, ![-62, -62, 338, 138, -62, 338, -62, -262, 138], coordinateRow132, coordinateRow159, coordinateRow118], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex63 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow149, coordinateRow98, coordinateRow142, coordinateRow139, coordinateRow115, coordinateRow111],
       ![coordinateRow104, coordinateRow76, coordinateRow150, coordinateRow151, coordinateRow143, coordinateRow147, coordinateRow160, coordinateRow141, coordinateRow118], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex64 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow149, coordinateRow98, coordinateRow142, coordinateRow130, coordinateRow115, coordinateRow111],
       ![coordinateRow104, coordinateRow76, coordinateRow150, coordinateRow151, coordinateRow143, ![62, 62, -338, -138, 62, -338, 62, 262, -138], coordinateRow161, coordinateRow159, coordinateRow118], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex65 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow149, coordinateRow99, coordinateRow100, coordinateRow101, coordinateRow111, coordinateRow162],
       ![coordinateRow104, coordinateRow76, coordinateRow150, coordinateRow43, coordinateRow163, coordinateRow158, ![182, (mkRat 966 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 3766 13), (mkRat (-434) 13), (mkRat (-1834) 13), (mkRat 966 13)], ![-208, (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-4304) 13), (mkRat 496 13), (mkRat 496 13), (mkRat 496 13)], coordinateRow164], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex66 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow149, coordinateRow99, coordinateRow100, coordinateRow101, coordinateRow165, coordinateRow162],
       ![coordinateRow104, coordinateRow76, coordinateRow150, coordinateRow43, coordinateRow163, coordinateRow158, coordinateRow108, coordinateRow166, coordinateRow167], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex67 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow149, coordinateRow99, coordinateRow100, coordinateRow115, coordinateRow111, coordinateRow162],
       ![coordinateRow104, coordinateRow76, coordinateRow150, coordinateRow43, coordinateRow163, ![221, (mkRat (-2227) 13), (mkRat 1173 13), (mkRat 1173 13), (mkRat (-2227) 13), (mkRat 4573 13), (mkRat (-527) 13), (mkRat (-2227) 13), (mkRat 1173 13)], ![-247, (mkRat (-1311) 13), (mkRat 2489 13), (mkRat (-1311) 13), (mkRat 2489 13), (mkRat (-5111) 13), (mkRat 589 13), (mkRat 2489 13), (mkRat (-1311) 13)], coordinateRow118, coordinateRow164], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow149, coordinateRow99, coordinateRow130, coordinateRow115, coordinateRow111, coordinateRow162],
       ![coordinateRow104, coordinateRow76, coordinateRow150, coordinateRow43, ![138, -62, 138, 138, -262, 538, -62, -262, 138], ![-364, (mkRat 3668 13), (mkRat (-1932) 13), (mkRat (-1932) 13), (mkRat 3668 13), (mkRat (-7532) 13), (mkRat 868 13), (mkRat 3668 13), (mkRat (-1932) 13)], coordinateRow159, coordinateRow118, coordinateRow164], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow149, coordinateRow168, coordinateRow142, coordinateRow139, coordinateRow115, coordinateRow111],
       ![coordinateRow104, coordinateRow76, coordinateRow150, coordinateRow169, coordinateRow170, coordinateRow163, coordinateRow160, coordinateRow141, coordinateRow118], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow149, coordinateRow168, coordinateRow142, coordinateRow130, coordinateRow115, coordinateRow111],
       ![coordinateRow104, coordinateRow76, coordinateRow150, coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow161, coordinateRow159, coordinateRow118], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow149, coordinateRow168, coordinateRow130, coordinateRow115, coordinateRow111, coordinateRow162],
       ![coordinateRow104, coordinateRow76, coordinateRow150, coordinateRow169, ![(mkRat (-966) 13), (mkRat 434 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-3766) 13), (mkRat 434 13), (mkRat 1834 13), (mkRat (-966) 13)], coordinateRow16, coordinateRow159, coordinateRow118, coordinateRow164], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow172, coordinateRow142, coordinateRow130, coordinateRow115, coordinateRow111, coordinateRow103],
       ![coordinateRow104, coordinateRow76, coordinateRow173, coordinateRow174, coordinateRow175, coordinateRow145, coordinateRow133, coordinateRow118, coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex73 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow172, coordinateRow142, coordinateRow130, coordinateRow111, coordinateRow123, coordinateRow103],
       ![coordinateRow104, coordinateRow76, coordinateRow173, coordinateRow174, coordinateRow175, coordinateRow146, coordinateRow118, coordinateRow129, coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow172, coordinateRow142, coordinateRow139, coordinateRow115, coordinateRow111, coordinateRow103],
       ![coordinateRow104, coordinateRow76, coordinateRow173, coordinateRow174, coordinateRow163, coordinateRow148, coordinateRow141, coordinateRow118, coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow172, coordinateRow168, coordinateRow142, coordinateRow139, coordinateRow115, coordinateRow111],
       ![coordinateRow104, coordinateRow76, coordinateRow173, coordinateRow176, coordinateRow177, coordinateRow163, coordinateRow160, coordinateRow141, coordinateRow118], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow172, coordinateRow168, coordinateRow142, coordinateRow130, coordinateRow115, coordinateRow111],
       ![coordinateRow104, coordinateRow76, coordinateRow173, coordinateRow176, coordinateRow177, coordinateRow171, coordinateRow161, coordinateRow159, coordinateRow118], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex77 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow172, coordinateRow168, coordinateRow130, coordinateRow115, coordinateRow111, coordinateRow162],
       ![coordinateRow104, coordinateRow76, coordinateRow173, coordinateRow176, coordinateRow13, coordinateRow16, coordinateRow159, coordinateRow118, coordinateRow164], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex78 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow178, coordinateRow172, coordinateRow142, coordinateRow130, coordinateRow115, coordinateRow111, coordinateRow103],
       ![coordinateRow104, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow175, coordinateRow145, coordinateRow133, coordinateRow118, coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex79 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow178, coordinateRow172, coordinateRow142, coordinateRow130, coordinateRow111, coordinateRow123, coordinateRow103],
       ![coordinateRow104, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow175, coordinateRow146, coordinateRow118, coordinateRow129, coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex80 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow178, coordinateRow172, coordinateRow142, coordinateRow139, coordinateRow115, coordinateRow111, coordinateRow103],
       ![coordinateRow104, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow163, coordinateRow148, coordinateRow141, coordinateRow118, coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex81 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow178, coordinateRow172, coordinateRow168, coordinateRow142, coordinateRow139, coordinateRow115, coordinateRow111],
       ![coordinateRow104, coordinateRow179, coordinateRow180, coordinateRow182, coordinateRow177, coordinateRow163, coordinateRow160, coordinateRow141, coordinateRow118], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex82 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow178, coordinateRow172, coordinateRow168, coordinateRow142, coordinateRow130, coordinateRow115, coordinateRow111],
       ![coordinateRow104, coordinateRow179, coordinateRow180, coordinateRow182, coordinateRow177, coordinateRow171, coordinateRow161, coordinateRow159, coordinateRow118], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex83 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow178, coordinateRow172, coordinateRow168, coordinateRow130, coordinateRow115, coordinateRow111, coordinateRow162],
       ![coordinateRow104, coordinateRow179, coordinateRow180, coordinateRow182, coordinateRow13, coordinateRow16, coordinateRow159, coordinateRow118, coordinateRow164], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex84 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow183, coordinateRow99, coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow103],
       ![coordinateRow184, coordinateRow76, coordinateRow105, coordinateRow57, coordinateRow163, coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow110], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex85 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow183, coordinateRow99, coordinateRow100, coordinateRow101, coordinateRow111, coordinateRow103],
       ![coordinateRow184, coordinateRow76, coordinateRow105, coordinateRow57, coordinateRow163, coordinateRow107, coordinateRow112, coordinateRow113, coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex86 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow183, coordinateRow99, coordinateRow100, coordinateRow115, coordinateRow111, coordinateRow103],
       ![coordinateRow184, coordinateRow76, coordinateRow105, coordinateRow57, coordinateRow163, coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 87 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex87 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow183, coordinateRow99, coordinateRow101, coordinateRow119, coordinateRow102, coordinateRow103],
       ![coordinateRow184, coordinateRow76, coordinateRow105, coordinateRow57, coordinateRow185, coordinateRow108, coordinateRow121, coordinateRow122, coordinateRow110], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 88 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex88 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow183, coordinateRow99, coordinateRow101, coordinateRow119, coordinateRow123, coordinateRow103],
       ![coordinateRow184, coordinateRow76, coordinateRow105, coordinateRow57, coordinateRow185, coordinateRow108, coordinateRow124, coordinateRow125, coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 89 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex89 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow183, coordinateRow99, coordinateRow101, coordinateRow111, coordinateRow123, coordinateRow103],
       ![coordinateRow184, coordinateRow76, coordinateRow105, coordinateRow57, coordinateRow185, coordinateRow127, coordinateRow128, coordinateRow129, coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 90 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex90 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow183, coordinateRow99, coordinateRow130, coordinateRow115, coordinateRow111, coordinateRow103],
       ![coordinateRow184, coordinateRow76, coordinateRow105, coordinateRow57, coordinateRow186, coordinateRow132, coordinateRow133, coordinateRow118, coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 91 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex91 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow183, coordinateRow99, coordinateRow130, coordinateRow111, coordinateRow123, coordinateRow103],
       ![coordinateRow184, coordinateRow76, coordinateRow105, coordinateRow57, coordinateRow186, coordinateRow134, coordinateRow118, coordinateRow129, coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 92 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex92 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow183, coordinateRow187, coordinateRow101, coordinateRow119, coordinateRow102, coordinateRow103],
       ![coordinateRow184, coordinateRow76, coordinateRow105, coordinateRow66, coordinateRow63, coordinateRow108, coordinateRow16, coordinateRow122, coordinateRow110], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 93 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex93 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow183, coordinateRow187, coordinateRow101, coordinateRow119, coordinateRow123, coordinateRow103],
       ![coordinateRow184, coordinateRow76, coordinateRow105, coordinateRow66, coordinateRow63, coordinateRow108, ![(mkRat (-3668) 13), (mkRat (-868) 13), (mkRat 7532 13), (mkRat 1932 13), (mkRat 1932 13), (mkRat 1932 13), (mkRat (-868) 13), (mkRat (-868) 13), (mkRat (-868) 13)], coordinateRow125, coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 94 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex94 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow183, coordinateRow187, coordinateRow101, coordinateRow111, coordinateRow123, coordinateRow103],
       ![coordinateRow184, coordinateRow76, coordinateRow105, coordinateRow66, coordinateRow63, ![(mkRat (-1834) 13), (mkRat (-434) 13), (mkRat 3766 13), (mkRat 966 13), (mkRat 966 13), (mkRat 966 13), (mkRat (-434) 13), (mkRat (-1834) 13), (mkRat 966 13)], ![(mkRat 2096 13), (mkRat 496 13), (mkRat (-4304) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat 496 13), (mkRat 496 13)], coordinateRow188, coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 95 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex95 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow183, coordinateRow187, coordinateRow189, coordinateRow111, coordinateRow123, coordinateRow103],
       ![coordinateRow184, coordinateRow76, coordinateRow105, coordinateRow66, ![(mkRat (-2358) 13), (mkRat (-2358) 13), 234, (mkRat 1242 13), 234, (mkRat 1242 13), (mkRat (-558) 13), (mkRat (-2358) 13), (mkRat 1242 13)], ![(mkRat 2620 13), (mkRat 620 13), (mkRat (-5380) 13), (mkRat (-1380) 13), (mkRat (-1380) 13), (mkRat (-1380) 13), (mkRat 620 13), (mkRat 2620 13), (mkRat (-1380) 13)], coordinateRow118, coordinateRow188, coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 96 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex96 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow183, coordinateRow190, coordinateRow130, coordinateRow115, coordinateRow111, coordinateRow103],
       ![coordinateRow184, coordinateRow76, coordinateRow105, coordinateRow191, coordinateRow192, coordinateRow16, coordinateRow133, coordinateRow118, coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 97 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex97 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow183, coordinateRow190, coordinateRow130, coordinateRow111, coordinateRow123, coordinateRow103],
       ![coordinateRow184, coordinateRow76, coordinateRow105, coordinateRow191, coordinateRow192, coordinateRow193, coordinateRow118, coordinateRow129, coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 98 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex98 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow183, coordinateRow190, coordinateRow189, coordinateRow111, coordinateRow123, coordinateRow103],
       ![coordinateRow184, coordinateRow76, coordinateRow105, coordinateRow191, ![(mkRat 2358 13), (mkRat 2358 13), -234, (mkRat (-1242) 13), -234, (mkRat (-1242) 13), (mkRat 558 13), (mkRat 2358 13), (mkRat (-1242) 13)], coordinateRow62, coordinateRow118, coordinateRow188, coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 99 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex99 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow183, coordinateRow99, coordinateRow100, coordinateRow101, coordinateRow111, coordinateRow162],
       ![coordinateRow184, coordinateRow76, coordinateRow150, coordinateRow57, coordinateRow163, coordinateRow158, ![182, (mkRat 3766 13), (mkRat 966 13), (mkRat 966 13), (mkRat (-1834) 13), (mkRat 966 13), (mkRat (-434) 13), (mkRat (-1834) 13), (mkRat 966 13)], ![-208, (mkRat (-4304) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat 496 13), (mkRat 496 13), (mkRat 496 13)], coordinateRow194], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 100 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex100 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow183, coordinateRow99, coordinateRow100, coordinateRow101, coordinateRow165, coordinateRow162],
       ![coordinateRow184, coordinateRow76, coordinateRow150, coordinateRow57, coordinateRow163, coordinateRow158, coordinateRow108, coordinateRow195, coordinateRow167], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 101 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex101 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow183, coordinateRow99, coordinateRow100, coordinateRow115, coordinateRow111, coordinateRow162],
       ![coordinateRow184, coordinateRow76, coordinateRow150, coordinateRow57, coordinateRow163, ![221, (mkRat 1173 13), (mkRat 4573 13), (mkRat 1173 13), (mkRat (-2227) 13), (mkRat 1173 13), (mkRat (-527) 13), (mkRat (-2227) 13), (mkRat 1173 13)], ![-247, (mkRat (-5111) 13), (mkRat (-1311) 13), (mkRat (-1311) 13), (mkRat 2489 13), (mkRat (-1311) 13), (mkRat 589 13), (mkRat 2489 13), (mkRat (-1311) 13)], coordinateRow118, coordinateRow194], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 102 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex102 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow183, coordinateRow99, coordinateRow130, coordinateRow115, coordinateRow111, coordinateRow162],
       ![coordinateRow184, coordinateRow76, coordinateRow150, coordinateRow57, ![138, 338, 538, 138, -262, 138, -62, -262, 138], ![-364, (mkRat (-1932) 13), (mkRat (-7532) 13), (mkRat (-1932) 13), (mkRat 3668 13), (mkRat (-1932) 13), (mkRat 868 13), (mkRat 3668 13), (mkRat (-1932) 13)], coordinateRow159, coordinateRow118, coordinateRow194], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 103 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex103 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow183, coordinateRow190, coordinateRow130, coordinateRow115, coordinateRow111, coordinateRow162],
       ![coordinateRow184, coordinateRow76, coordinateRow150, ![(mkRat 1104 13), (mkRat 1104 13), 208, (mkRat 1104 13), (mkRat (-2096) 13), 208, (mkRat (-496) 13), (mkRat (-2096) 13), (mkRat 1104 13)], ![(mkRat (-1242) 13), -234, (mkRat (-4842) 13), (mkRat (-1242) 13), (mkRat 2358 13), (mkRat (-1242) 13), (mkRat 558 13), (mkRat 2358 13), (mkRat (-1242) 13)], coordinateRow16, coordinateRow159, coordinateRow118, coordinateRow194], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 104 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex104 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow172, coordinateRow190, coordinateRow130, coordinateRow115, coordinateRow111, coordinateRow103],
       ![coordinateRow184, coordinateRow76, coordinateRow196, coordinateRow197, coordinateRow56, coordinateRow16, coordinateRow133, coordinateRow118, coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 105 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex105 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow172, coordinateRow190, coordinateRow130, coordinateRow111, coordinateRow123, coordinateRow103],
       ![coordinateRow184, coordinateRow76, coordinateRow196, coordinateRow197, coordinateRow56, coordinateRow193, coordinateRow118, coordinateRow129, coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 106 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex106 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow172, coordinateRow190, coordinateRow189, coordinateRow111, coordinateRow123, coordinateRow103],
       ![coordinateRow184, coordinateRow76, coordinateRow196, coordinateRow197, coordinateRow61, coordinateRow62, coordinateRow118, coordinateRow188, coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 107 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex107 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow172, coordinateRow190, coordinateRow130, coordinateRow115, coordinateRow111, coordinateRow162],
       ![coordinateRow184, coordinateRow76, coordinateRow196, ![(mkRat (-1104) 13), (mkRat (-1104) 13), -208, (mkRat (-1104) 13), (mkRat 2096 13), -208, (mkRat 496 13), (mkRat 2096 13), (mkRat (-1104) 13)], coordinateRow56, coordinateRow16, coordinateRow159, coordinateRow118, coordinateRow194], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 108 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex108 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow178, coordinateRow172, coordinateRow190, coordinateRow130, coordinateRow115, coordinateRow111, coordinateRow103],
       ![coordinateRow184, coordinateRow198, coordinateRow199, coordinateRow181, coordinateRow56, coordinateRow16, coordinateRow133, coordinateRow118, coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 109 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex109 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow178, coordinateRow172, coordinateRow190, coordinateRow130, coordinateRow111, coordinateRow123, coordinateRow103],
       ![coordinateRow184, coordinateRow198, coordinateRow199, coordinateRow181, coordinateRow56, coordinateRow193, coordinateRow118, coordinateRow129, coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 110 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex110 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow178, coordinateRow172, coordinateRow190, coordinateRow189, coordinateRow111, coordinateRow123, coordinateRow103],
       ![coordinateRow184, coordinateRow198, coordinateRow199, coordinateRow181, coordinateRow61, coordinateRow62, coordinateRow118, coordinateRow188, coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 111 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex111 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow96, coordinateRow178, coordinateRow172, coordinateRow190, coordinateRow130, coordinateRow115, coordinateRow111, coordinateRow162],
       ![coordinateRow184, coordinateRow198, coordinateRow199, coordinateRow182, coordinateRow56, coordinateRow16, coordinateRow159, coordinateRow118, coordinateRow194], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 112 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex112 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow200, coordinateRow178, coordinateRow172, coordinateRow142, coordinateRow130, coordinateRow115, coordinateRow111, coordinateRow103],
       ![coordinateRow201, coordinateRow202, coordinateRow11, coordinateRow181, coordinateRow175, coordinateRow145, coordinateRow133, coordinateRow118, coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 113 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex113 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow200, coordinateRow178, coordinateRow172, coordinateRow142, coordinateRow130, coordinateRow111, coordinateRow123, coordinateRow103],
       ![coordinateRow201, coordinateRow202, coordinateRow11, coordinateRow181, coordinateRow175, coordinateRow146, coordinateRow118, coordinateRow129, coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 114 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex114 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow200, coordinateRow178, coordinateRow172, coordinateRow142, coordinateRow139, coordinateRow115, coordinateRow111, coordinateRow103],
       ![coordinateRow201, coordinateRow202, coordinateRow11, coordinateRow181, coordinateRow163, coordinateRow148, coordinateRow141, coordinateRow118, coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 115 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex115 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow200, coordinateRow178, coordinateRow172, coordinateRow168, coordinateRow142, coordinateRow139, coordinateRow115, coordinateRow111],
       ![coordinateRow201, coordinateRow202, coordinateRow11, coordinateRow182, coordinateRow177, coordinateRow163, coordinateRow160, coordinateRow141, coordinateRow118], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 116 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex116 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow200, coordinateRow178, coordinateRow172, coordinateRow168, coordinateRow142, coordinateRow130, coordinateRow115, coordinateRow111],
       ![coordinateRow201, coordinateRow202, coordinateRow11, coordinateRow182, coordinateRow177, coordinateRow171, coordinateRow161, coordinateRow159, coordinateRow118], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 117 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex117 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow200, coordinateRow178, coordinateRow172, coordinateRow168, coordinateRow130, coordinateRow115, coordinateRow111, coordinateRow162],
       ![coordinateRow201, coordinateRow202, coordinateRow11, coordinateRow182, coordinateRow13, coordinateRow16, coordinateRow159, coordinateRow118, coordinateRow164], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 118 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex118 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow200, coordinateRow178, coordinateRow172, coordinateRow190, coordinateRow130, coordinateRow115, coordinateRow111, coordinateRow103],
       ![coordinateRow201, coordinateRow203, coordinateRow11, coordinateRow181, coordinateRow56, coordinateRow16, coordinateRow133, coordinateRow118, coordinateRow114], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 119 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex119 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow200, coordinateRow178, coordinateRow172, coordinateRow190, coordinateRow130, coordinateRow111, coordinateRow123, coordinateRow103],
       ![coordinateRow201, coordinateRow203, coordinateRow11, coordinateRow181, coordinateRow56, coordinateRow193, coordinateRow118, coordinateRow129, coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 120 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex120 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow200, coordinateRow178, coordinateRow172, coordinateRow190, coordinateRow189, coordinateRow111, coordinateRow123, coordinateRow103],
       ![coordinateRow201, coordinateRow203, coordinateRow11, coordinateRow181, coordinateRow61, coordinateRow62, coordinateRow118, coordinateRow188, coordinateRow126], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 121 in the 9-atom cover, part 10. -/
noncomputable def quadratureSimplex121 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow95, coordinateRow200, coordinateRow178, coordinateRow172, coordinateRow190, coordinateRow130, coordinateRow115, coordinateRow111, coordinateRow162],
       ![coordinateRow201, coordinateRow203, coordinateRow11, coordinateRow182, coordinateRow56, coordinateRow16, coordinateRow159, coordinateRow118, coordinateRow194], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 10, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(3, (mkRat 1600 13))], [(1, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(9, (mkRat 2400 13))], [(8, (mkRat 1600 13))], [(16, (mkRat 1400 13))], [(14, (mkRat 9 13))], [(15, (mkRat 8 13))], [(4, (mkRat 2800 13))]]
/-- At leaf 1 of the 9-atom cover, part 10, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(3, (mkRat 1600 13))], [(1, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(9, (mkRat 2400 13))], [(0, (mkRat 1600 13))], [(10, (mkRat 1800 13))], [(17, (mkRat 10 13))], [(15, (mkRat 9 13))], [(4, (mkRat 2800 13))]]
/-- At leaf 2 of the 9-atom cover, part 10, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(3, (mkRat 1600 13))], [(1, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(9, (mkRat 2400 13))], [(0, (mkRat 1600 13))], [(14, (mkRat 9 13))], [(17, (mkRat 8 13))], [(16, (mkRat 1800 13))], [(4, (mkRat 2800 13))]]
/-- At leaf 3 of the 9-atom cover, part 10, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(3, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(9, (mkRat 2400 13))], [(16, (mkRat 2800 13))], [(12, (mkRat 8 13))], [(10, (mkRat 1400 13))], [(15, (mkRat 15 13))], [(2, (mkRat 2800 13))]]
/-- At leaf 4 of the 9-atom cover, part 10, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(3, (mkRat 1600 13))], [(1, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(9, (mkRat 2400 13))], [(8, (mkRat 1600 13))], [(17, (mkRat 1400 13))], [(16, (mkRat 1800 13))], [(15, (mkRat 15 13))], [(2, (mkRat 2800 13))]]
/-- At leaf 5 of the 9-atom cover, part 10, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(3, (mkRat 1600 13))], [(1, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(9, (mkRat 2400 13))], [(0, (mkRat 1600 13))], [(10, (mkRat 1800 13))], [(17, (mkRat 2000 13))], [(15, (mkRat 15 13))], [(2, (mkRat 2800 13))]]
/-- At leaf 6 of the 9-atom cover, part 10, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(3, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(9, (mkRat 2400 13))], [(15, (mkRat 2800 13))], [(12, (mkRat 8 13))], [(16, (mkRat 7 13))], [(17, (mkRat 6 13))], [(4, (mkRat 2800 13))]]
/-- At leaf 7 of the 9-atom cover, part 10, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(3, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(9, (mkRat 2400 13))], [(15, (mkRat 2800 13))], [(12, (mkRat 8 13))], [(10, (mkRat 1400 13))], [(17, (mkRat 15 13))], [(2, (mkRat 2800 13))]]
/-- At leaf 8 of the 9-atom cover, part 10, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(3, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(9, (mkRat 2400 13))], [(15, (mkRat 2800 13))], [(17, (mkRat 1600 13))], [(16, (mkRat 7 13))], [(10, (mkRat 1200 13))], [(4, (mkRat 2800 13))]]
/-- At leaf 9 of the 9-atom cover, part 10, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(3, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(9, (mkRat 2400 13))], [(13, (mkRat 1400 13)), (15, (mkRat 1400 13))], [(17, (mkRat 1200 13))], [(12, (mkRat 7 13))], [(10, (mkRat 1200 13))], [(4, (mkRat 2800 13))]]
/-- At leaf 10 of the 9-atom cover, part 10, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(3, (mkRat 1600 13))], [(1, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(9, (mkRat 2400 13))], [(8, (mkRat 1600 13))], [(16, (mkRat 7 13))], [(14, (mkRat 6 13))], [(15, (mkRat 1600 13))], [(4, (mkRat 2800 13))]]
/-- At leaf 11 of the 9-atom cover, part 10, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(3, (mkRat 1600 13))], [(1, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(9, (mkRat 2400 13))], [(13, (mkRat 1600 13))], [(16, (mkRat 7 13))], [(17, (mkRat 1200 13))], [(15, (mkRat 1600 13))], [(4, (mkRat 2800 13))]]
/-- At leaf 12 of the 9-atom cover, part 10, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(3, (mkRat 1600 13))], [(1, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(9, (mkRat 2400 13))], [(13, (mkRat 1600 13))], [(14, (mkRat 7 13))], [(10, (mkRat 1600 13))], [(17, (mkRat 1800 13))], [(4, (mkRat 2800 13))]]
/-- At leaf 13 of the 9-atom cover, part 10, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(3, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(9, (mkRat 2400 13))], [(16, (mkRat 1400 13))], [(13, (mkRat 2400 13)), (16, (mkRat 1200 13))], [(12, (mkRat 7 13))], [(10, (mkRat 1200 13))], [(4, (mkRat 2800 13))]]
/-- At leaf 14 of the 9-atom cover, part 10, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(3, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(15, (mkRat 2400 13))], [(16, (mkRat 2200 13))], [(14, (mkRat 2400 13))], [(12, (mkRat 7 13))], [(10, (mkRat 1200 13))], [(4, (mkRat 2800 13))]]
/-- At leaf 15 of the 9-atom cover, part 10, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(3, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(16, (mkRat 1800 13))], [(15, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(14, (mkRat 2400 13))], [(12, (mkRat 7 13))], [(10, (mkRat 1200 13))], [(4, (mkRat 2800 13))]]
/-- At leaf 16 of the 9-atom cover, part 10, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(3, (mkRat 1600 13))], [(5, (mkRat 1600 13))], [(16, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(14, (mkRat 2400 13))], [(12, (mkRat 7 13))], [(10, (mkRat 1200 13))], [(4, (mkRat 2800 13))]]
/-- At leaf 17 of the 9-atom cover, part 10, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(3, (mkRat 1600 13))], [(1, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(16, (mkRat 2400 13))], [(13, (mkRat 2200 13))], [(8, (mkRat 1400 13))], [(15, (mkRat 1200 13))], [(14, (mkRat 1600 13))], [(4, (mkRat 2800 13))]]
/-- At leaf 18 of the 9-atom cover, part 10, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(3, (mkRat 1600 13))], [(1, (mkRat 1600 13))], [(17, (mkRat 1800 13))], [(16, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(8, (mkRat 1400 13))], [(15, (mkRat 1200 13))], [(14, (mkRat 1600 13))], [(4, (mkRat 2800 13))]]
/-- At leaf 19 of the 9-atom cover, part 10, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(3, (mkRat 1600 13))], [(5, (mkRat 1600 13))], [(17, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(8, (mkRat 1400 13))], [(15, (mkRat 1200 13))], [(14, (mkRat 1600 13))], [(4, (mkRat 2800 13))]]
/-- At leaf 20 of the 9-atom cover, part 10, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(3, (mkRat 1600 13))], [(1, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(16, (mkRat 2400 13))], [(13, (mkRat 2200 13))], [(0, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(15, (mkRat 1800 13))], [(4, (mkRat 2800 13))]]
/-- At leaf 21 of the 9-atom cover, part 10, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(3, (mkRat 1600 13))], [(1, (mkRat 1600 13))], [(17, (mkRat 1800 13))], [(16, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(0, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(15, (mkRat 1800 13))], [(4, (mkRat 2800 13))]]
/-- At leaf 22 of the 9-atom cover, part 10, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(3, (mkRat 1600 13))], [(5, (mkRat 1600 13))], [(17, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(0, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(15, (mkRat 1800 13))], [(4, (mkRat 2800 13))]]
/-- At leaf 23 of the 9-atom cover, part 10, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(3, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(9, (mkRat 2400 13))], [(8, (mkRat 2800 13))], [(10, (mkRat 1400 13))], [(15, (mkRat 30 13))], [(16, (mkRat 35 13))], [(12, (mkRat 12 13))]]
/-- At leaf 24 of the 9-atom cover, part 10, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(3, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(9, (mkRat 2400 13))], [(8, (mkRat 2800 13))], [(10, (mkRat 1400 13))], [(13, (mkRat 15 26))], [(16, (mkRat 45 26))], [(2, (mkRat 1600 13))]]
/-- At leaf 25 of the 9-atom cover, part 10, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(3, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(9, (mkRat 2400 13))], [(8, (mkRat 2800 13))], [(14, (mkRat 14 13))], [(15, (mkRat 12 13))], [(13, (mkRat 7 13))], [(12, (mkRat 12 13))]]
/-- At leaf 26 of the 9-atom cover, part 10, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(3, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(9, (mkRat 2400 13))], [(16, (mkRat 1400 13))], [(14, (mkRat 12 13))], [(10, (mkRat 1200 13))], [(13, (mkRat 7 13))], [(12, (mkRat 12 13))]]
/-- At leaf 27 of the 9-atom cover, part 10, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(3, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(15, (mkRat 2400 13))], [(16, (mkRat 2200 13))], [(8, (mkRat 2400 13))], [(10, (mkRat 1200 13))], [(13, (mkRat 7 13))], [(12, (mkRat 12 13))]]
/-- At leaf 28 of the 9-atom cover, part 10, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(3, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(16, (mkRat 1800 13))], [(15, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(8, (mkRat 2400 13))], [(10, (mkRat 1200 13))], [(13, (mkRat 7 13))], [(12, (mkRat 12 13))]]
/-- At leaf 29 of the 9-atom cover, part 10, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(3, (mkRat 1600 13))], [(5, (mkRat 1600 13))], [(16, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(8, (mkRat 2400 13))], [(10, (mkRat 1200 13))], [(13, (mkRat 7 13))], [(12, (mkRat 12 13))]]
/-- At leaf 30 of the 9-atom cover, part 10, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(3, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(14, (mkRat 12 13))], [(8, (mkRat 2800 13))], [(10, (mkRat 1400 13))], [(16, (mkRat 9 13))], [(17, (mkRat 8 13))], [(4, (mkRat 4800 13))]]
/-- At leaf 31 of the 9-atom cover, part 10, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(3, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(14, (mkRat 12 13))], [(8, (mkRat 2800 13))], [(10, (mkRat 1400 13))], [(13, (mkRat 18 13))], [(17, (mkRat 9 13))], [(2, (mkRat 1600 13))]]
/-- At leaf 32 of the 9-atom cover, part 10, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(3, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(14, (mkRat 12 13))], [(8, (mkRat 2800 13))], [(15, (mkRat 7 13))], [(16, (mkRat 6 13))], [(13, (mkRat 16 13))], [(4, (mkRat 4800 13))]]
/-- At leaf 33 of the 9-atom cover, part 10, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(3, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(14, (mkRat 12 13))], [(17, (mkRat 7 13))], [(15, (mkRat 6 13))], [(10, (mkRat 1200 13))], [(13, (mkRat 16 13))], [(4, (mkRat 4800 13))]]
/-- At leaf 34 of the 9-atom cover, part 10, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(3, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(16, (mkRat 2400 13))], [(17, (mkRat 11 13))], [(8, (mkRat 2400 13))], [(10, (mkRat 1200 13))], [(13, (mkRat 16 13))], [(4, (mkRat 4800 13))]]
/-- At leaf 35 of the 9-atom cover, part 10, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(3, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(17, (mkRat 1800 13))], [(16, (mkRat 1600 13))], [(14, (mkRat 11 13))], [(8, (mkRat 2400 13))], [(10, (mkRat 1200 13))], [(13, (mkRat 16 13))], [(4, (mkRat 4800 13))]]
/-- At leaf 36 of the 9-atom cover, part 10, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(3, (mkRat 1600 13))], [(5, (mkRat 1600 13))], [(17, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(14, (mkRat 11 13))], [(8, (mkRat 2400 13))], [(10, (mkRat 1200 13))], [(13, (mkRat 16 13))], [(4, (mkRat 4800 13))]]
/-- At leaf 37 of the 9-atom cover, part 10, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(6, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(8, (mkRat 2800 13))], [(10, (mkRat 1400 13))], [(14, (mkRat 14 13))], [(17, (mkRat 9 13))], [(16, (mkRat 8 13))], [(4, (mkRat 4800 13))]]
/-- At leaf 38 of the 9-atom cover, part 10, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(6, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(8, (mkRat 2800 13))], [(10, (mkRat 1400 13))], [(15, (mkRat 28 13))], [(9, (mkRat 3200 13))], [(4, (mkRat 4800 13))], [(17, 1)]]
/-- At leaf 39 of the 9-atom cover, part 10, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(6, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(8, (mkRat 2800 13))], [(10, (mkRat 1400 13))], [(14, (mkRat 14 13))], [(9, (mkRat 3600 13))], [(16, (mkRat 9 13))], [(2, (mkRat 1600 13))]]
/-- At leaf 40 of the 9-atom cover, part 10, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(6, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(8, (mkRat 2800 13))], [(17, (mkRat 14 13))], [(15, (mkRat 12 13))], [(9, (mkRat 3200 13))], [(4, (mkRat 4800 13))], [(14, 1)]]
/-- At leaf 41 of the 9-atom cover, part 10, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(6, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(16, (mkRat 1400 13))], [(17, (mkRat 12 13))], [(10, (mkRat 1200 13))], [(9, (mkRat 3200 13))], [(4, (mkRat 4800 13))], [(14, 1)]]
/-- At leaf 42 of the 9-atom cover, part 10, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(6, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(17, (mkRat 1800 13))], [(16, (mkRat 1600 13))], [(8, (mkRat 2400 13))], [(10, (mkRat 1200 13))], [(9, (mkRat 3200 13))], [(4, (mkRat 4800 13))], [(14, 1)]]
/-- At leaf 43 of the 9-atom cover, part 10, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(6, (mkRat 1600 13))], [(5, (mkRat 1600 13))], [(17, (mkRat 1400 13))], [(11, (mkRat 1600 13))], [(8, (mkRat 2400 13))], [(10, (mkRat 1200 13))], [(9, (mkRat 3200 13))], [(4, (mkRat 4800 13))], [(14, 1)]]
/-- At leaf 44 of the 9-atom cover, part 10, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(16, (mkRat 2400 13))], [(17, 200)], [(13, (mkRat 3400 13))], [(7, (mkRat 1400 13))], [(15, (mkRat 18 13))], [(2, (mkRat 2000 13))]]
/-- At leaf 45 of the 9-atom cover, part 10, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(6, (mkRat 2400 13))], [(17, (mkRat 3200 13))], [(0, (mkRat 3400 13))], [(7, (mkRat 1400 13))], [(15, (mkRat 18 13))], [(2, (mkRat 2000 13))]]
/-- At leaf 46 of the 9-atom cover, part 10, these witnesses imply membership in simplex 42 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 42 ![[(9, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(16, (mkRat 1600 13))], [(6, 200)], [(13, (mkRat 3400 13))], [(7, (mkRat 1400 13))], [(15, (mkRat 18 13))], [(2, (mkRat 2000 13))]]
/-- At leaf 47 of the 9-atom cover, part 10, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(16, (mkRat 2400 13))], [(17, 200)], [(13, (mkRat 3400 13))], [(14, (mkRat 14 13))], [(15, (mkRat 16 13))], [(12, (mkRat 4000 13))]]
/-- At leaf 48 of the 9-atom cover, part 10, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(6, (mkRat 2400 13))], [(17, (mkRat 3200 13))], [(0, (mkRat 3400 13))], [(14, (mkRat 14 13))], [(15, (mkRat 16 13))], [(12, (mkRat 4000 13))]]
/-- At leaf 49 of the 9-atom cover, part 10, these witnesses imply membership in simplex 43 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 43 ![[(9, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(16, (mkRat 1600 13))], [(6, 200)], [(13, (mkRat 3400 13))], [(14, (mkRat 14 13))], [(15, (mkRat 16 13))], [(12, (mkRat 4000 13))]]
/-- At leaf 50 of the 9-atom cover, part 10, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(17, (mkRat 2400 13))], [(16, 200)], [(15, (mkRat 17 13))], [(14, (mkRat 19 13))], [(7, (mkRat 1600 13))], [(12, (mkRat 4000 13))]]
/-- At leaf 51 of the 9-atom cover, part 10, these witnesses imply membership in simplex 44 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 44 ![[(9, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(17, (mkRat 1600 13))], [(6, 200)], [(15, (mkRat 17 13))], [(14, (mkRat 19 13))], [(7, (mkRat 1600 13))], [(12, (mkRat 4000 13))]]
/-- At leaf 52 of the 9-atom cover, part 10, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(6, (mkRat 2400 13))], [(16, (mkRat 3200 13))], [(17, (mkRat 17 13))], [(14, (mkRat 19 13))], [(7, (mkRat 1600 13))], [(12, (mkRat 4000 13))]]
/-- At leaf 53 of the 9-atom cover, part 10, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(6, (mkRat 2400 13))], [(15, (mkRat 16 13))], [(17, (mkRat 18 13))], [(0, (mkRat 3800 13))], [(7, (mkRat 1600 13))], [(12, (mkRat 4000 13))]]
/-- At leaf 54 of the 9-atom cover, part 10, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(17, (mkRat 2400 13))], [(16, 2)], [(15, (mkRat 28 13))], [(13, (mkRat 3800 13))], [(7, (mkRat 1600 13))], [(12, (mkRat 4000 13))]]
/-- At leaf 55 of the 9-atom cover, part 10, these witnesses imply membership in simplex 48 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 48 ![[(9, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(17, (mkRat 1600 13))], [(11, 2)], [(15, (mkRat 28 13))], [(13, (mkRat 3800 13))], [(7, (mkRat 1600 13))], [(12, (mkRat 4000 13))]]
/-- At leaf 56 of the 9-atom cover, part 10, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(11, (mkRat 24 13))], [(16, 2)], [(17, (mkRat 2800 13))], [(13, (mkRat 3800 13))], [(7, (mkRat 1600 13))], [(12, (mkRat 4000 13))]]
/-- At leaf 57 of the 9-atom cover, part 10, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(11, (mkRat 24 13))], [(15, 2)], [(17, (mkRat 3600 13))], [(0, (mkRat 3800 13))], [(7, (mkRat 1600 13))], [(12, (mkRat 4000 13))]]
/-- At leaf 58 of the 9-atom cover, part 10, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(14, (mkRat 2400 13))], [(0, 200)], [(7, (mkRat 1400 13))], [(13, (mkRat 2800 13))], [(16, (mkRat 18 13))], [(2, (mkRat 2000 13))]]
/-- At leaf 59 of the 9-atom cover, part 10, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(14, (mkRat 2400 13))], [(0, 200)], [(7, (mkRat 1400 13))], [(15, (mkRat 28 13))], [(16, (mkRat 30 13))], [(5, (mkRat 4000 13))]]
/-- At leaf 60 of the 9-atom cover, part 10, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(14, (mkRat 2400 13))], [(0, 200)], [(16, (mkRat 14 13))], [(15, (mkRat 16 13))], [(13, (mkRat 3000 13))], [(5, (mkRat 4000 13))]]
/-- At leaf 61 of the 9-atom cover, part 10, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(14, (mkRat 2400 13))], [(17, 2)], [(16, (mkRat 28 13))], [(7, (mkRat 1600 13))], [(13, (mkRat 3000 13))], [(5, (mkRat 4000 13))]]
/-- At leaf 62 of the 9-atom cover, part 10, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(11, (mkRat 24 13))], [(17, 2)], [(0, (mkRat 2800 13))], [(7, (mkRat 1600 13))], [(13, (mkRat 3000 13))], [(5, (mkRat 4000 13))]]
/-- At leaf 63 of the 9-atom cover, part 10, these witnesses imply membership in simplex 45 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 45 ![[(9, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(14, (mkRat 1600 13))], [(15, 200)], [(7, (mkRat 1400 13))], [(13, (mkRat 2800 13))], [(17, (mkRat 18 13))], [(2, (mkRat 2000 13))]]
/-- At leaf 64 of the 9-atom cover, part 10, these witnesses imply membership in simplex 46 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 46 ![[(9, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(14, (mkRat 1600 13))], [(15, 200)], [(7, (mkRat 1400 13))], [(16, (mkRat 28 13))], [(17, (mkRat 30 13))], [(5, (mkRat 4000 13))]]
/-- At leaf 65 of the 9-atom cover, part 10, these witnesses imply membership in simplex 47 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 47 ![[(9, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(14, (mkRat 1600 13))], [(15, 200)], [(17, (mkRat 14 13))], [(16, (mkRat 16 13))], [(13, (mkRat 3000 13))], [(5, (mkRat 4000 13))]]
/-- At leaf 66 of the 9-atom cover, part 10, these witnesses imply membership in simplex 49 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 49 ![[(9, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(14, (mkRat 1600 13))], [(11, 2)], [(17, (mkRat 28 13))], [(7, (mkRat 1600 13))], [(13, (mkRat 3000 13))], [(5, (mkRat 4000 13))]]
/-- At leaf 67 of the 9-atom cover, part 10, these witnesses imply membership in simplex 50 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 50 ![[(9, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(0, (mkRat 1600 13))], [(15, (mkRat 1800 13))], [(7, (mkRat 1400 13))], [(6, (mkRat 2800 13))], [(16, (mkRat 18 13))], [(2, (mkRat 2000 13))]]
/-- At leaf 68 of the 9-atom cover, part 10, these witnesses imply membership in simplex 51 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 51 ![[(9, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(0, (mkRat 1600 13))], [(15, (mkRat 1800 13))], [(7, (mkRat 1400 13))], [(17, (mkRat 28 13))], [(16, (mkRat 30 13))], [(5, (mkRat 4000 13))]]
/-- At leaf 69 of the 9-atom cover, part 10, these witnesses imply membership in simplex 52 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 52 ![[(9, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(0, (mkRat 1600 13))], [(15, (mkRat 1800 13))], [(11, (mkRat 14 13))], [(17, (mkRat 16 13))], [(6, (mkRat 3000 13))], [(5, (mkRat 4000 13))]]
/-- At leaf 70 of the 9-atom cover, part 10, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(12, (mkRat 2400 13))], [(6, (mkRat 2400 13))], [(14, (mkRat 3200 13))], [(15, (mkRat 17 13))], [(16, (mkRat 19 13))], [(7, (mkRat 1600 13))]]
/-- At leaf 71 of the 9-atom cover, part 10, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(12, (mkRat 2400 13))], [(6, (mkRat 2400 13))], [(14, (mkRat 3200 13))], [(0, (mkRat 3400 13))], [(16, (mkRat 14 13))], [(2, (mkRat 1600 13))]]
/-- At leaf 72 of the 9-atom cover, part 10, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(12, (mkRat 2400 13))], [(6, (mkRat 2400 13))], [(16, (mkRat 16 13))], [(15, (mkRat 18 13))], [(0, (mkRat 3800 13))], [(7, (mkRat 1600 13))]]
/-- At leaf 73 of the 9-atom cover, part 10, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(12, (mkRat 2400 13))], [(11, (mkRat 24 13))], [(16, 2)], [(14, (mkRat 3600 13))], [(0, (mkRat 3800 13))], [(7, (mkRat 1600 13))]]
/-- At leaf 74 of the 9-atom cover, part 10, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(12, (mkRat 2400 13))], [(13, (mkRat 2400 13))], [(14, 200)], [(15, (mkRat 17 13))], [(16, (mkRat 19 13))], [(7, (mkRat 1600 13))]]
/-- At leaf 75 of the 9-atom cover, part 10, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(12, (mkRat 2400 13))], [(13, (mkRat 2400 13))], [(14, 200)], [(5, (mkRat 3400 13))], [(16, (mkRat 14 13))], [(2, (mkRat 1600 13))]]
/-- At leaf 76 of the 9-atom cover, part 10, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(12, (mkRat 2400 13))], [(13, (mkRat 2400 13))], [(16, 2)], [(15, (mkRat 28 13))], [(5, (mkRat 3800 13))], [(7, (mkRat 1600 13))]]
/-- At leaf 77 of the 9-atom cover, part 10, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf77 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(12, (mkRat 2400 13))], [(11, (mkRat 24 13))], [(16, 2)], [(14, (mkRat 2800 13))], [(5, (mkRat 3800 13))], [(7, (mkRat 1600 13))]]
/-- At leaf 78 of the 9-atom cover, part 10, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf78 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(14, (mkRat 2400 13))], [(6, 200)], [(5, (mkRat 3400 13))], [(15, (mkRat 14 13))], [(16, (mkRat 16 13))], [(13, (mkRat 3000 13))]]
/-- At leaf 79 of the 9-atom cover, part 10, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf79 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(14, (mkRat 2400 13))], [(6, 200)], [(5, (mkRat 3400 13))], [(7, (mkRat 1400 13))], [(16, 1)], [(2, (mkRat 1500 13))]]
/-- At leaf 80 of the 9-atom cover, part 10, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf80 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(14, (mkRat 2400 13))], [(6, 200)], [(16, (mkRat 17 13))], [(15, (mkRat 19 13))], [(7, (mkRat 1600 13))], [(13, (mkRat 3000 13))]]
/-- At leaf 81 of the 9-atom cover, part 10, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf81 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(14, (mkRat 2400 13))], [(11, 2), (13, 400)], [(16, (mkRat 28 13))], [(5, (mkRat 3800 13))], [(7, (mkRat 1600 13))], [(13, (mkRat 3000 13))]]
/-- At leaf 82 of the 9-atom cover, part 10, these witnesses imply membership in simplex 57 from the active inequalities. -/
noncomputable def coverLeaf82 : CubeRootPolytopeCutTree 8 :=
  .simplex 57 ![[(9, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(14, (mkRat 1600 13))], [(6, 200)], [(5, (mkRat 3400 13))], [(15, (mkRat 14 13))], [(16, (mkRat 16 13))], [(12, (mkRat 3000 13))]]
/-- At leaf 83 of the 9-atom cover, part 10, these witnesses imply membership in simplex 58 from the active inequalities. -/
noncomputable def coverLeaf83 : CubeRootPolytopeCutTree 8 :=
  .simplex 58 ![[(9, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(14, (mkRat 1600 13))], [(6, 200)], [(5, (mkRat 3400 13))], [(7, (mkRat 1400 13))], [(16, 1)], [(2, (mkRat 1500 13))]]
/-- At leaf 84 of the 9-atom cover, part 10, these witnesses imply membership in simplex 59 from the active inequalities. -/
noncomputable def coverLeaf84 : CubeRootPolytopeCutTree 8 :=
  .simplex 59 ![[(9, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(14, (mkRat 1600 13))], [(6, 200)], [(16, (mkRat 17 13))], [(15, (mkRat 19 13))], [(7, (mkRat 1600 13))], [(12, (mkRat 3000 13))]]
/-- At leaf 85 of the 9-atom cover, part 10, these witnesses imply membership in simplex 60 from the active inequalities. -/
noncomputable def coverLeaf85 : CubeRootPolytopeCutTree 8 :=
  .simplex 60 ![[(9, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(14, (mkRat 1600 13))], [(11, 2), (12, 400)], [(16, (mkRat 28 13))], [(5, (mkRat 3800 13))], [(7, (mkRat 1600 13))], [(12, (mkRat 3000 13))]]
/-- At leaf 86 of the 9-atom cover, part 10, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf86 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(16, (mkRat 1400 13))], [(11, (mkRat 16 13))], [(14, 200)], [(15, (mkRat 2800 13))], [(13, (mkRat 3800 13))], [(7, (mkRat 1600 13))], [(12, (mkRat 4000 13))]]
/-- At leaf 87 of the 9-atom cover, part 10, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf87 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(8, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(16, (mkRat 1800 13))], [(1, (mkRat 3200 13))], [(14, 200)], [(15, (mkRat 2800 13))], [(13, (mkRat 3800 13))], [(7, (mkRat 1600 13))], [(12, (mkRat 4000 13))]]
/-- At leaf 88 of the 9-atom cover, part 10, these witnesses imply membership in simplex 70 from the active inequalities. -/
noncomputable def coverLeaf88 : CubeRootPolytopeCutTree 8 :=
  .simplex 70 ![[(3, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(10, (mkRat 1800 13))], [(1, (mkRat 3200 13))], [(14, 200)], [(15, (mkRat 2800 13))], [(13, (mkRat 3800 13))], [(7, (mkRat 1600 13))], [(12, (mkRat 4000 13))]]
/-- At leaf 89 of the 9-atom cover, part 10, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf89 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(16, (mkRat 1400 13))], [(11, (mkRat 16 13))], [(6, 200)], [(15, (mkRat 3600 13))], [(0, (mkRat 3800 13))], [(7, (mkRat 1600 13))], [(12, (mkRat 4000 13))]]
/-- At leaf 90 of the 9-atom cover, part 10, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf90 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(8, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(16, (mkRat 1800 13))], [(1, (mkRat 3200 13))], [(6, 200)], [(15, (mkRat 3600 13))], [(0, (mkRat 3800 13))], [(7, (mkRat 1600 13))], [(12, (mkRat 4000 13))]]
/-- At leaf 91 of the 9-atom cover, part 10, these witnesses imply membership in simplex 72 from the active inequalities. -/
noncomputable def coverLeaf91 : CubeRootPolytopeCutTree 8 :=
  .simplex 72 ![[(3, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(10, (mkRat 1800 13))], [(1, (mkRat 3200 13))], [(6, 200)], [(15, (mkRat 3600 13))], [(0, (mkRat 3800 13))], [(7, (mkRat 1600 13))], [(12, (mkRat 4000 13))]]
/-- At leaf 92 of the 9-atom cover, part 10, these witnesses imply membership in simplex 54 from the active inequalities. -/
noncomputable def coverLeaf92 : CubeRootPolytopeCutTree 8 :=
  .simplex 54 ![[(9, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(16, (mkRat 16 13))], [(11, (mkRat 18 13))], [(6, (mkRat 2800 13))], [(13, (mkRat 3800 13))], [(7, (mkRat 1600 13))], [(12, (mkRat 4000 13))]]
/-- At leaf 93 of the 9-atom cover, part 10, these witnesses imply membership in simplex 62 from the active inequalities. -/
noncomputable def coverLeaf93 : CubeRootPolytopeCutTree 8 :=
  .simplex 62 ![[(9, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(15, (mkRat 1400 13))], [(16, (mkRat 16 13))], [(14, (mkRat 1800 13))], [(6, (mkRat 2800 13))], [(13, (mkRat 3800 13))], [(7, (mkRat 1600 13))], [(12, (mkRat 4000 13))]]
/-- At leaf 94 of the 9-atom cover, part 10, these witnesses imply membership in simplex 66 from the active inequalities. -/
noncomputable def coverLeaf94 : CubeRootPolytopeCutTree 8 :=
  .simplex 66 ![[(9, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(15, (mkRat 1800 13))], [(1, (mkRat 3200 13))], [(14, (mkRat 1800 13))], [(6, (mkRat 2800 13))], [(13, (mkRat 3800 13))], [(7, (mkRat 1600 13))], [(12, (mkRat 4000 13))]]
/-- At leaf 95 of the 9-atom cover, part 10, these witnesses imply membership in simplex 76 from the active inequalities. -/
noncomputable def coverLeaf95 : CubeRootPolytopeCutTree 8 :=
  .simplex 76 ![[(3, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(10, (mkRat 1800 13))], [(1, (mkRat 3200 13))], [(14, (mkRat 1800 13))], [(6, (mkRat 2800 13))], [(13, (mkRat 3800 13))], [(7, (mkRat 1600 13))], [(12, (mkRat 4000 13))]]
/-- At leaf 96 of the 9-atom cover, part 10, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf96 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(16, (mkRat 1400 13))], [(11, (mkRat 16 13))], [(15, 200)], [(0, (mkRat 2800 13))], [(7, (mkRat 1600 13))], [(13, (mkRat 3000 13))], [(5, (mkRat 4000 13))]]
/-- At leaf 97 of the 9-atom cover, part 10, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf97 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(8, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(16, (mkRat 1800 13))], [(1, (mkRat 3200 13))], [(15, 200)], [(0, (mkRat 2800 13))], [(7, (mkRat 1600 13))], [(13, (mkRat 3000 13))], [(5, (mkRat 4000 13))]]
/-- At leaf 98 of the 9-atom cover, part 10, these witnesses imply membership in simplex 71 from the active inequalities. -/
noncomputable def coverLeaf98 : CubeRootPolytopeCutTree 8 :=
  .simplex 71 ![[(3, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(10, (mkRat 1800 13))], [(1, (mkRat 3200 13))], [(15, 200)], [(0, (mkRat 2800 13))], [(7, (mkRat 1600 13))], [(13, (mkRat 3000 13))], [(5, (mkRat 4000 13))]]
/-- At leaf 99 of the 9-atom cover, part 10, these witnesses imply membership in simplex 55 from the active inequalities. -/
noncomputable def coverLeaf99 : CubeRootPolytopeCutTree 8 :=
  .simplex 55 ![[(9, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(17, (mkRat 16 13))], [(11, (mkRat 18 13))], [(14, (mkRat 2800 13))], [(7, (mkRat 1600 13))], [(13, (mkRat 3000 13))], [(5, (mkRat 4000 13))]]
/-- At leaf 100 of the 9-atom cover, part 10, these witnesses imply membership in simplex 63 from the active inequalities. -/
noncomputable def coverLeaf100 : CubeRootPolytopeCutTree 8 :=
  .simplex 63 ![[(9, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(16, (mkRat 1400 13))], [(17, (mkRat 16 13))], [(15, (mkRat 1800 13))], [(14, (mkRat 2800 13))], [(7, (mkRat 1600 13))], [(13, (mkRat 3000 13))], [(5, (mkRat 4000 13))]]
/-- At leaf 101 of the 9-atom cover, part 10, these witnesses imply membership in simplex 67 from the active inequalities. -/
noncomputable def coverLeaf101 : CubeRootPolytopeCutTree 8 :=
  .simplex 67 ![[(9, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(16, (mkRat 1800 13))], [(1, (mkRat 3200 13))], [(15, (mkRat 1800 13))], [(14, (mkRat 2800 13))], [(7, (mkRat 1600 13))], [(13, (mkRat 3000 13))], [(5, (mkRat 4000 13))]]
/-- At leaf 102 of the 9-atom cover, part 10, these witnesses imply membership in simplex 77 from the active inequalities. -/
noncomputable def coverLeaf102 : CubeRootPolytopeCutTree 8 :=
  .simplex 77 ![[(3, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(10, (mkRat 1800 13))], [(1, (mkRat 3200 13))], [(15, (mkRat 1800 13))], [(14, (mkRat 2800 13))], [(7, (mkRat 1600 13))], [(13, (mkRat 3000 13))], [(5, (mkRat 4000 13))]]
/-- At leaf 103 of the 9-atom cover, part 10, these witnesses imply membership in simplex 53 from the active inequalities. -/
noncomputable def coverLeaf103 : CubeRootPolytopeCutTree 8 :=
  .simplex 53 ![[(9, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(0, (mkRat 1600 13))], [(16, (mkRat 18 13))], [(11, (mkRat 20 13))], [(7, (mkRat 1600 13))], [(6, (mkRat 3000 13))], [(5, (mkRat 4000 13))]]
/-- At leaf 104 of the 9-atom cover, part 10, these witnesses imply membership in simplex 56 from the active inequalities. -/
noncomputable def coverLeaf104 : CubeRootPolytopeCutTree 8 :=
  .simplex 56 ![[(9, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(1, (mkRat 2800 13))], [(15, (mkRat 16 13))], [(16, (mkRat 18 13))], [(14, (mkRat 2000 13))], [(7, (mkRat 1600 13))], [(6, (mkRat 3000 13))], [(5, (mkRat 4000 13))]]
/-- At leaf 105 of the 9-atom cover, part 10, these witnesses imply membership in simplex 64 from the active inequalities. -/
noncomputable def coverLeaf105 : CubeRootPolytopeCutTree 8 :=
  .simplex 64 ![[(9, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(16, (mkRat 1400 13))], [(15, (mkRat 16 13))], [(0, (mkRat 1800 13))], [(14, (mkRat 2000 13))], [(7, (mkRat 1600 13))], [(6, (mkRat 3000 13))], [(5, (mkRat 4000 13))]]
/-- At leaf 106 of the 9-atom cover, part 10, these witnesses imply membership in simplex 68 from the active inequalities. -/
noncomputable def coverLeaf106 : CubeRootPolytopeCutTree 8 :=
  .simplex 68 ![[(9, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(16, (mkRat 1800 13))], [(1, (mkRat 3200 13))], [(0, (mkRat 1800 13))], [(14, (mkRat 2000 13))], [(7, (mkRat 1600 13))], [(6, (mkRat 3000 13))], [(5, (mkRat 4000 13))]]
/-- At leaf 107 of the 9-atom cover, part 10, these witnesses imply membership in simplex 78 from the active inequalities. -/
noncomputable def coverLeaf107 : CubeRootPolytopeCutTree 8 :=
  .simplex 78 ![[(3, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(10, (mkRat 1800 13))], [(1, (mkRat 3200 13))], [(0, (mkRat 1800 13))], [(14, (mkRat 2000 13))], [(7, (mkRat 1600 13))], [(6, (mkRat 3000 13))], [(5, (mkRat 4000 13))]]
/-- At leaf 108 of the 9-atom cover, part 10, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf108 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(14, (mkRat 2400 13))], [(6, 200)], [(5, (mkRat 3400 13))], [(16, (mkRat 14 13))], [(17, (mkRat 16 13))], [(0, (mkRat 1000 13)), (5, (mkRat 1000 13)), (11, (mkRat 10 13)), (16, (mkRat 10 13))]]
/-- At leaf 109 of the 9-atom cover, part 10, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf109 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(14, (mkRat 2400 13))], [(6, 200)], [(5, (mkRat 3400 13))], [(7, (mkRat 1400 13))], [(17, 1)], [(2, (mkRat 1500 13))]]
/-- At leaf 110 of the 9-atom cover, part 10, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf110 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(14, (mkRat 2400 13))], [(6, 200)], [(15, (mkRat 17 13))], [(16, (mkRat 19 13))], [(7, (mkRat 1600 13))], [(6, (mkRat 1500 13)), (11, (mkRat 15 13)), (15, (mkRat 15 13))]]
/-- At leaf 111 of the 9-atom cover, part 10, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf111 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(13, (mkRat 12 13))], [(11, (mkRat 14 13))], [(6, 200)], [(17, (mkRat 3600 13))], [(0, (mkRat 3800 13))], [(7, (mkRat 1600 13))]]
/-- At leaf 112 of the 9-atom cover, part 10, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf112 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(13, (mkRat 12 13))], [(11, (mkRat 14 13))], [(16, 200)], [(17, (mkRat 2800 13))], [(5, (mkRat 3800 13))], [(7, (mkRat 1600 13))]]
/-- At leaf 113 of the 9-atom cover, part 10, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf113 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(14, (mkRat 2400 13))], [(17, 2)], [(15, (mkRat 28 13))], [(5, (mkRat 3800 13))], [(7, (mkRat 1600 13))], [(16, (mkRat 3000 13))]]
/-- At leaf 114 of the 9-atom cover, part 10, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf114 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(13, (mkRat 12 13))], [(17, (mkRat 14 13))], [(6, (mkRat 2800 13))], [(5, (mkRat 3800 13))], [(7, (mkRat 1600 13))], [(16, (mkRat 3000 13))]]
/-- At leaf 115 of the 9-atom cover, part 10, these witnesses imply membership in simplex 57 from the active inequalities. -/
noncomputable def coverLeaf115 : CubeRootPolytopeCutTree 8 :=
  .simplex 57 ![[(9, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(14, (mkRat 1600 13))], [(6, 200)], [(5, (mkRat 3400 13))], [(15, (mkRat 14 13))], [(16, (mkRat 16 13))], [(12, (mkRat 3000 13))]]
/-- At leaf 116 of the 9-atom cover, part 10, these witnesses imply membership in simplex 58 from the active inequalities. -/
noncomputable def coverLeaf116 : CubeRootPolytopeCutTree 8 :=
  .simplex 58 ![[(9, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(14, (mkRat 1600 13))], [(6, 200)], [(5, (mkRat 3400 13))], [(7, (mkRat 1400 13))], [(16, 1)], [(2, (mkRat 1500 13))]]
/-- At leaf 117 of the 9-atom cover, part 10, these witnesses imply membership in simplex 59 from the active inequalities. -/
noncomputable def coverLeaf117 : CubeRootPolytopeCutTree 8 :=
  .simplex 59 ![[(9, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(14, (mkRat 1600 13))], [(6, 200)], [(16, (mkRat 17 13))], [(15, (mkRat 19 13))], [(7, (mkRat 1600 13))], [(12, (mkRat 3000 13))]]
/-- At leaf 118 of the 9-atom cover, part 10, these witnesses imply membership in simplex 60 from the active inequalities. -/
noncomputable def coverLeaf118 : CubeRootPolytopeCutTree 8 :=
  .simplex 60 ![[(9, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(14, (mkRat 1600 13))], [(13, 2)], [(16, (mkRat 28 13))], [(5, (mkRat 3800 13))], [(7, (mkRat 1600 13))], [(12, (mkRat 3000 13))]]
/-- At leaf 119 of the 9-atom cover, part 10, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf119 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(16, (mkRat 1400 13))], [(13, (mkRat 16 13))], [(12, (mkRat 2800 13))], [(6, 200)], [(15, (mkRat 3600 13))], [(0, (mkRat 3800 13))], [(7, (mkRat 1600 13))]]
/-- At leaf 120 of the 9-atom cover, part 10, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf120 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(8, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(16, (mkRat 1800 13))], [(4, (mkRat 3200 13))], [(12, (mkRat 2800 13))], [(6, 200)], [(15, (mkRat 3600 13))], [(0, (mkRat 3800 13))], [(7, (mkRat 1600 13))]]
/-- At leaf 121 of the 9-atom cover, part 10, these witnesses imply membership in simplex 73 from the active inequalities. -/
noncomputable def coverLeaf121 : CubeRootPolytopeCutTree 8 :=
  .simplex 73 ![[(3, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(10, (mkRat 1800 13))], [(4, (mkRat 3200 13))], [(12, (mkRat 2800 13))], [(6, 200)], [(15, (mkRat 3600 13))], [(0, (mkRat 3800 13))], [(7, (mkRat 1600 13))]]
/-- At leaf 122 of the 9-atom cover, part 10, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf122 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(16, (mkRat 1400 13))], [(13, (mkRat 16 13))], [(12, (mkRat 2800 13))], [(14, 200)], [(15, (mkRat 2800 13))], [(5, (mkRat 3800 13))], [(7, (mkRat 1600 13))]]
/-- At leaf 123 of the 9-atom cover, part 10, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf123 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(8, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(16, (mkRat 1800 13))], [(4, (mkRat 3200 13))], [(12, (mkRat 2800 13))], [(14, 200)], [(15, (mkRat 2800 13))], [(5, (mkRat 3800 13))], [(7, (mkRat 1600 13))]]
/-- At leaf 124 of the 9-atom cover, part 10, these witnesses imply membership in simplex 74 from the active inequalities. -/
noncomputable def coverLeaf124 : CubeRootPolytopeCutTree 8 :=
  .simplex 74 ![[(3, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(10, (mkRat 1800 13))], [(4, (mkRat 3200 13))], [(12, (mkRat 2800 13))], [(14, 200)], [(15, (mkRat 2800 13))], [(5, (mkRat 3800 13))], [(7, (mkRat 1600 13))]]
/-- At leaf 125 of the 9-atom cover, part 10, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf125 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(8, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(16, (mkRat 1400 13))], [(13, (mkRat 16 13))], [(15, (mkRat 2800 13))], [(6, (mkRat 2800 13))], [(5, (mkRat 3800 13))], [(7, (mkRat 1600 13))], [(14, (mkRat 3000 13))]]
/-- At leaf 126 of the 9-atom cover, part 10, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf126 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(8, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(16, (mkRat 1800 13))], [(4, (mkRat 3200 13))], [(15, (mkRat 2800 13))], [(6, (mkRat 2800 13))], [(5, (mkRat 3800 13))], [(7, (mkRat 1600 13))], [(14, (mkRat 3000 13))]]
/-- At leaf 127 of the 9-atom cover, part 10, these witnesses imply membership in simplex 75 from the active inequalities. -/
noncomputable def coverLeaf127 : CubeRootPolytopeCutTree 8 :=
  .simplex 75 ![[(3, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(10, (mkRat 1800 13))], [(4, (mkRat 3200 13))], [(15, (mkRat 2800 13))], [(6, (mkRat 2800 13))], [(5, (mkRat 3800 13))], [(7, (mkRat 1600 13))], [(14, (mkRat 3000 13))]]
/-- At leaf 128 of the 9-atom cover, part 10, these witnesses imply membership in simplex 61 from the active inequalities. -/
noncomputable def coverLeaf128 : CubeRootPolytopeCutTree 8 :=
  .simplex 61 ![[(9, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(17, (mkRat 16 13))], [(13, (mkRat 18 13))], [(6, (mkRat 2800 13))], [(5, (mkRat 3800 13))], [(7, (mkRat 1600 13))], [(12, (mkRat 3000 13))]]
/-- At leaf 129 of the 9-atom cover, part 10, these witnesses imply membership in simplex 65 from the active inequalities. -/
noncomputable def coverLeaf129 : CubeRootPolytopeCutTree 8 :=
  .simplex 65 ![[(9, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(16, (mkRat 1400 13))], [(17, (mkRat 16 13))], [(15, (mkRat 1800 13))], [(6, (mkRat 2800 13))], [(5, (mkRat 3800 13))], [(7, (mkRat 1600 13))], [(12, (mkRat 3000 13))]]
/-- At leaf 130 of the 9-atom cover, part 10, these witnesses imply membership in simplex 69 from the active inequalities. -/
noncomputable def coverLeaf130 : CubeRootPolytopeCutTree 8 :=
  .simplex 69 ![[(9, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(16, (mkRat 1800 13))], [(4, (mkRat 3200 13))], [(15, (mkRat 1800 13))], [(6, (mkRat 2800 13))], [(5, (mkRat 3800 13))], [(7, (mkRat 1600 13))], [(12, (mkRat 3000 13))]]
/-- At leaf 131 of the 9-atom cover, part 10, these witnesses imply membership in simplex 79 from the active inequalities. -/
noncomputable def coverLeaf131 : CubeRootPolytopeCutTree 8 :=
  .simplex 79 ![[(3, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(10, (mkRat 1800 13))], [(4, (mkRat 3200 13))], [(15, (mkRat 1800 13))], [(6, (mkRat 2800 13))], [(5, (mkRat 3800 13))], [(7, (mkRat 1600 13))], [(12, (mkRat 3000 13))]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 9-atom cover, part 10. -/
noncomputable def simplexGroup01 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15]
/-- The list of simplices charged together as group 2 of the 9-atom cover, part 10. -/
noncomputable def simplexGroup02 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20, quadratureSimplex21, quadratureSimplex22, quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27, quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31]
/-- The list of simplices charged together as group 3 of the 9-atom cover, part 10. -/
noncomputable def simplexGroup03 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36, quadratureSimplex37, quadratureSimplex38, quadratureSimplex39, quadratureSimplex40, quadratureSimplex41]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 45 in the 9-atom cover, part 10. -/
noncomputable def certificate45 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 45, [.subset 135, .subset 87, .subset 63, .subset 257, .gapLower 0, .subset 192, .subset 79, .subset 113, .subset 145, .gapLower 1, .gapLower 4, .gapLower 2],
    (simplexGroup01 ++
      simplexGroup02 ++
      simplexGroup03),
    .split ![-131, 269, 269, 69, -131, -131, 69, -131, 69]
      (.split ![1, 0, 1, 1, 1, 0, 0, -1, 0]
        (.split ![331, 131, 331, 131, 131, -69, -69, -69, -69]
          (.split coordinateRow85
            (.split coordinateRow86
              (coverLeaf0)
              (.split ![331, 131, 331, 131, -69, 131, -69, -69, -69]
                (coverLeaf1)
                (coverLeaf2)))
            (.split coordinateRow87
              (coverLeaf3)
              (.split coordinateRow86
                (coverLeaf4)
                (coverLeaf5))))
          (.split coordinateRow87
            (.split coordinateRow88
              (.split coordinateRow85
                (coverLeaf6)
                (coverLeaf7))
              (.split ![1, 1, 2, 1, 1, -1, 0, -1, 0]
                (coverLeaf8)
                (coverLeaf9)))
            (.split coordinateRow88
              (coverLeaf10)
              (.split coordinateRow86
                (coverLeaf11)
                (coverLeaf12)))))
        (.split coordinateRow87
          (.split coordinateRow89
            (.split coordinateRow90
              (coverLeaf13)
              (coverLeaf14))
            (.split coordinateRow91
              (coverLeaf15)
              (coverLeaf16)))
          (.split coordinateRow86
            (.split coordinateRow92
              (coverLeaf17)
              (.split coordinateRow93
                (coverLeaf18)
                (coverLeaf19)))
            (.split coordinateRow92
              (coverLeaf20)
              (.split coordinateRow93
                (coverLeaf21)
                (coverLeaf22))))))
      (.split ![269, -131, 269, 69, -131, -131, 69, -131, 69]
        (.split ![231, -169, -69, 31, 231, 31, -69, 31, -69]
          (.split ![231, -169, -69, 31, 131, 131, -69, 31, -69]
            (.split ![-131, 109, 109, -11, -131, -131, 69, -51, 69]
              (coverLeaf23)
              (coverLeaf24))
            (coverLeaf25))
          (.split coordinateRow89
            (.split coordinateRow90
              (coverLeaf26)
              (coverLeaf27))
            (.split coordinateRow91
              (coverLeaf28)
              (coverLeaf29))))
        (.split coordinateRow84
          (.split ![193, -207, -407, -7, 593, 193, -207, 193, -207]
            (.split ![193, -207, -407, -7, 393, 393, -207, 193, -207]
              (.split coordinateRow94
                (coverLeaf30)
                (coverLeaf31))
              (coverLeaf32))
            (.split coordinateRow89
              (.split ![-69, -69, -269, 131, 331, 331, -69, -69, -69]
                (coverLeaf33)
                (coverLeaf34))
              (.split coordinateRow91
                (coverLeaf35)
                (coverLeaf36))))
          (.split ![231, -69, -169, 31, 131, 131, -69, 31, -69]
            (.split coordinateRow94
              (.split coordinateRow83
                (coverLeaf37)
                (coverLeaf38))
              (coverLeaf39))
            (.split coordinateRow89
              (.split ![231, -69, -169, 31, 231, 31, -69, 31, -69]
                (coverLeaf40)
                (coverLeaf41))
              (.split coordinateRow91
                (coverLeaf42)
                (coverLeaf43))))))⟩
/-- The list of simplices charged together as group 4 of the 9-atom cover, part 10. -/
noncomputable def simplexGroup04 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex42, quadratureSimplex43, quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47, quadratureSimplex48, quadratureSimplex49, quadratureSimplex50, quadratureSimplex51, quadratureSimplex52, quadratureSimplex53, quadratureSimplex54, quadratureSimplex55, quadratureSimplex56, quadratureSimplex57]
/-- The list of simplices charged together as group 5 of the 9-atom cover, part 10. -/
noncomputable def simplexGroup05 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex58, quadratureSimplex59, quadratureSimplex60, quadratureSimplex61, quadratureSimplex62, quadratureSimplex63, quadratureSimplex64, quadratureSimplex65, quadratureSimplex66, quadratureSimplex67, quadratureSimplex68, quadratureSimplex69, quadratureSimplex70, quadratureSimplex71, quadratureSimplex72, quadratureSimplex73]
/-- The list of simplices charged together as group 6 of the 9-atom cover, part 10. -/
noncomputable def simplexGroup06 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex74, quadratureSimplex75, quadratureSimplex76, quadratureSimplex77, quadratureSimplex78, quadratureSimplex79, quadratureSimplex80, quadratureSimplex81, quadratureSimplex82, quadratureSimplex83, quadratureSimplex84, quadratureSimplex85, quadratureSimplex86, quadratureSimplex87, quadratureSimplex88, quadratureSimplex89]
/-- The list of simplices charged together as group 7 of the 9-atom cover, part 10. -/
noncomputable def simplexGroup07 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex90, quadratureSimplex91, quadratureSimplex92, quadratureSimplex93, quadratureSimplex94, quadratureSimplex95, quadratureSimplex96, quadratureSimplex97, quadratureSimplex98, quadratureSimplex99, quadratureSimplex100, quadratureSimplex101, quadratureSimplex102, quadratureSimplex103, quadratureSimplex104, quadratureSimplex105]
/-- The list of simplices charged together as group 8 of the 9-atom cover, part 10. -/
noncomputable def simplexGroup08 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex106, quadratureSimplex107, quadratureSimplex108, quadratureSimplex109, quadratureSimplex110, quadratureSimplex111, quadratureSimplex112, quadratureSimplex113, quadratureSimplex114, quadratureSimplex115, quadratureSimplex116, quadratureSimplex117, quadratureSimplex118, quadratureSimplex119, quadratureSimplex120, quadratureSimplex121]

end LeanGoldbach.CubeRootNinePolytopePart10
