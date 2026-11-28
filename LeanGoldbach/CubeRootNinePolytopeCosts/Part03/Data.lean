/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part03.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart03

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex40 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow75, coordinateRow76, coordinateRow109, coordinateRow80, coordinateRow81, coordinateRow91, coordinateRow115, coordinateRow106, coordinateRow97],
       ![coordinateRow84, coordinateRow110, coordinateRow116, coordinateRow89, coordinateRow92, ![(mkRat (-3228) 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat 1572 13), (mkRat (-828) 13), (mkRat (-828) 13), (mkRat 1572 13), (mkRat (-828) 13)], ![(mkRat 1104 13), (mkRat 4304 13), (mkRat 1104 13), (mkRat (-2096) 13), (mkRat 1104 13), (mkRat 1104 13), (mkRat (-2096) 13), (mkRat (-2096) 13), (mkRat 1104 13)], coordinateRow114, coordinateRow108], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex41 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow75, coordinateRow76, coordinateRow109, coordinateRow80, coordinateRow102, coordinateRow81, coordinateRow117, coordinateRow118, coordinateRow97],
       ![coordinateRow119, coordinateRow110, coordinateRow111, coordinateRow89, coordinateRow120, coordinateRow92, coordinateRow121, coordinateRow105, coordinateRow100], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex42 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow75, coordinateRow76, coordinateRow109, coordinateRow80, coordinateRow102, coordinateRow81, coordinateRow117, coordinateRow106, coordinateRow97],
       ![coordinateRow119, coordinateRow110, coordinateRow111, coordinateRow89, coordinateRow120, coordinateRow92, coordinateRow122, coordinateRow107, coordinateRow108], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex43 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow75, coordinateRow76, coordinateRow109, coordinateRow80, coordinateRow102, coordinateRow96, coordinateRow81, coordinateRow118, coordinateRow97],
       ![coordinateRow119, coordinateRow110, coordinateRow111, coordinateRow89, coordinateRow112, coordinateRow123, coordinateRow92, coordinateRow124, coordinateRow100], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex44 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow75, coordinateRow76, coordinateRow109, coordinateRow80, coordinateRow81, coordinateRow125, coordinateRow117, coordinateRow118, coordinateRow97],
       ![coordinateRow119, coordinateRow110, coordinateRow116, coordinateRow89, coordinateRow92, coordinateRow126, coordinateRow112, coordinateRow105, coordinateRow100], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex45 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow75, coordinateRow76, coordinateRow109, coordinateRow80, coordinateRow81, coordinateRow125, coordinateRow117, coordinateRow106, coordinateRow97],
       ![coordinateRow119, coordinateRow110, coordinateRow116, coordinateRow89, coordinateRow92, coordinateRow126, coordinateRow113, coordinateRow107, coordinateRow108], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex46 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow75, coordinateRow76, coordinateRow109, coordinateRow80, coordinateRow81, coordinateRow125, coordinateRow115, coordinateRow106, coordinateRow97],
       ![coordinateRow119, coordinateRow110, coordinateRow116, coordinateRow89, coordinateRow92, ![(mkRat 3228 13), (mkRat 828 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat (-1572) 13), (mkRat 828 13), (mkRat 828 13), (mkRat (-1572) 13), (mkRat 828 13)], ![(mkRat (-3200) 13), (mkRat 3200 13), 0, 0, (mkRat 3200 13), 0, (mkRat (-3200) 13), 0, 0], coordinateRow114, coordinateRow108], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex47 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow80, coordinateRow102, coordinateRow81, coordinateRow117, coordinateRow118, coordinateRow97],
       ![coordinateRow119, coordinateRow85, coordinateRow103, coordinateRow89, coordinateRow127, coordinateRow92, coordinateRow121, coordinateRow105, coordinateRow100], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex48 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow80, coordinateRow102, coordinateRow81, coordinateRow117, coordinateRow106, coordinateRow97],
       ![coordinateRow119, coordinateRow85, coordinateRow103, coordinateRow89, coordinateRow127, coordinateRow92, coordinateRow122, coordinateRow107, coordinateRow108], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex49 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow80, coordinateRow102, coordinateRow96, coordinateRow81, coordinateRow118, coordinateRow97],
       ![coordinateRow119, coordinateRow85, coordinateRow103, coordinateRow89, coordinateRow104, coordinateRow123, coordinateRow92, coordinateRow124, coordinateRow100], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex50 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow75, coordinateRow76, coordinateRow77, coordinateRow78, coordinateRow80, coordinateRow96, coordinateRow81, coordinateRow118, coordinateRow97],
       ![coordinateRow119, coordinateRow85, coordinateRow86, coordinateRow98, coordinateRow89, ![(mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat (-966) 13), (mkRat 1834 13), (mkRat (-966) 13)], coordinateRow92, coordinateRow124, coordinateRow100], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex51 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow138, coordinateRow139, coordinateRow140, ![(mkRat 9 220), (mkRat 9 220), (mkRat 9 220), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 193 2200), (mkRat 579 2200), (mkRat 579 2200)], coordinateRow141],
       ![coordinateRow142, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow92, ![(mkRat 2096 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13)], coordinateRow95, ![(mkRat (-2200) 13), (mkRat (-2200) 13), 0, (mkRat 2200 13), 0, 0, 0, 0, 0], coordinateRow143], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex52 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow144],
       ![coordinateRow142, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow92, coordinateRow145, ![(mkRat (-2000) 13), (mkRat (-2000) 13), 0, 0, (mkRat 2000 13), 0, 0, 0, 0], coordinateRow143, ![(mkRat 3000 13), (mkRat 3000 13), 0, (mkRat (-3000) 13), 0, 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex53 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow138, coordinateRow139, coordinateRow146, coordinateRow141, coordinateRow144],
       ![coordinateRow142, coordinateRow85, coordinateRow86, coordinateRow98, coordinateRow92, coordinateRow145, ![(mkRat 2800 13), (mkRat 2800 13), 0, 0, (mkRat (-2800) 13), 0, 0, 0, 0], coordinateRow143, coordinateRow147], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex54 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow138, coordinateRow139, coordinateRow148, coordinateRow146, coordinateRow141, coordinateRow144],
       ![coordinateRow142, coordinateRow85, coordinateRow103, coordinateRow92, coordinateRow145, coordinateRow104, coordinateRow149, coordinateRow143, coordinateRow147], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex55 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow134, coordinateRow135, coordinateRow138, coordinateRow139, ![(mkRat 11 240), (mkRat 11 240), (mkRat 11 240), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 69 800), (mkRat 207 800), (mkRat 207 800)], coordinateRow148, coordinateRow146, coordinateRow141, coordinateRow144],
       ![coordinateRow142, coordinateRow110, coordinateRow92, coordinateRow145, coordinateRow111, coordinateRow112, coordinateRow149, coordinateRow143, coordinateRow147], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex56 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow157, coordinateRow158],
       ![coordinateRow159, coordinateRow160, coordinateRow28, coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow165, coordinateRow166], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex57 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow167, coordinateRow158],
       ![coordinateRow159, coordinateRow160, coordinateRow28, coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow168, coordinateRow169, coordinateRow170], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex58 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow155, coordinateRow171, coordinateRow167, coordinateRow158],
       ![coordinateRow159, coordinateRow160, coordinateRow28, coordinateRow161, coordinateRow162, ![(mkRat 1703 6), (mkRat 1703 6), (mkRat 1703 6), (mkRat 1703 6), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2)], coordinateRow172, coordinateRow173, coordinateRow170], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex59 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow174, coordinateRow156, coordinateRow157, coordinateRow158],
       ![coordinateRow159, coordinateRow160, coordinateRow28, coordinateRow161, coordinateRow175, coordinateRow176, ![(mkRat 1324 3), -92, (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, (mkRat 524 3), -92, -92], coordinateRow165, coordinateRow166], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex60 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow174, coordinateRow156, coordinateRow167, coordinateRow158],
       ![coordinateRow159, coordinateRow160, coordinateRow28, coordinateRow161, coordinateRow175, coordinateRow176, coordinateRow61, coordinateRow169, coordinateRow170], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex61 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow174, ![(mkRat 5 136), (mkRat 131 3400), (mkRat 131 3400), (mkRat 131 3400), (mkRat 131 3400), (mkRat 131 850), (mkRat 131 850), (mkRat 131 680), (mkRat 131 425)], coordinateRow157, coordinateRow158],
       ![coordinateRow159, coordinateRow160, coordinateRow28, coordinateRow161, coordinateRow175, ![(mkRat 655 3), -115, -115, -115, -115, (mkRat 655 3), (mkRat 655 3), -115, -115], ![(mkRat (-5627) 6), (mkRat 391 2), (mkRat (-2227) 6), (mkRat (-2227) 6), (mkRat (-2227) 6), (mkRat 391 2), (mkRat (-2227) 6), (mkRat 391 2), (mkRat 391 2)], ![(mkRat 655 2), (mkRat 655 2), (mkRat 655 2), (mkRat 655 2), (mkRat 655 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2)], coordinateRow166], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex62 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow153, coordinateRow177, coordinateRow155, coordinateRow156, coordinateRow157, coordinateRow158],
       ![coordinateRow159, coordinateRow160, coordinateRow28, coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow164, coordinateRow165, coordinateRow166], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex63 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow153, coordinateRow177, coordinateRow155, coordinateRow156, coordinateRow167, coordinateRow158],
       ![coordinateRow159, coordinateRow160, coordinateRow28, coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow168, coordinateRow169, coordinateRow170], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex64 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow153, coordinateRow177, coordinateRow155, coordinateRow171, coordinateRow167, coordinateRow158],
       ![coordinateRow159, coordinateRow160, coordinateRow28, coordinateRow178, coordinateRow179, coordinateRow181, coordinateRow172, coordinateRow173, coordinateRow170], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex65 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow153, coordinateRow177, coordinateRow182, coordinateRow171, coordinateRow167, coordinateRow158],
       ![coordinateRow159, coordinateRow160, coordinateRow28, coordinateRow178, ![(mkRat 1441 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2)], coordinateRow183, coordinateRow184, coordinateRow173, coordinateRow170], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex66 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow185, coordinateRow177, coordinateRow155, coordinateRow156, coordinateRow157, coordinateRow158],
       ![coordinateRow159, coordinateRow160, coordinateRow186, coordinateRow187, coordinateRow188, coordinateRow180, coordinateRow164, coordinateRow165, coordinateRow166], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex67 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow185, coordinateRow177, coordinateRow155, coordinateRow156, coordinateRow167, coordinateRow158],
       ![coordinateRow159, coordinateRow160, coordinateRow186, coordinateRow187, coordinateRow188, coordinateRow180, coordinateRow168, coordinateRow169, coordinateRow170], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow185, coordinateRow177, coordinateRow155, coordinateRow171, coordinateRow167, coordinateRow158],
       ![coordinateRow159, coordinateRow160, coordinateRow186, coordinateRow187, coordinateRow188, coordinateRow181, coordinateRow172, coordinateRow173, coordinateRow170], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow185, coordinateRow177, coordinateRow182, coordinateRow171, coordinateRow167, coordinateRow158],
       ![coordinateRow159, coordinateRow160, coordinateRow186, coordinateRow187, coordinateRow189, coordinateRow183, coordinateRow184, coordinateRow173, coordinateRow170], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow185, coordinateRow190, coordinateRow182, coordinateRow171, coordinateRow167, coordinateRow158],
       ![coordinateRow159, coordinateRow160, coordinateRow186, ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)], coordinateRow191, coordinateRow192, coordinateRow184, coordinateRow173, coordinateRow170], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow150, coordinateRow151, coordinateRow193, coordinateRow185, coordinateRow177, coordinateRow155, coordinateRow156, coordinateRow157, coordinateRow158],
       ![coordinateRow159, coordinateRow194, coordinateRow195, coordinateRow196, coordinateRow188, coordinateRow180, coordinateRow164, coordinateRow165, coordinateRow166], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow150, coordinateRow151, coordinateRow193, coordinateRow185, coordinateRow177, coordinateRow155, coordinateRow156, coordinateRow167, coordinateRow158],
       ![coordinateRow159, coordinateRow194, coordinateRow195, coordinateRow196, coordinateRow188, coordinateRow180, coordinateRow168, coordinateRow169, coordinateRow170], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex73 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow150, coordinateRow151, coordinateRow193, coordinateRow185, coordinateRow177, coordinateRow155, coordinateRow171, coordinateRow167, coordinateRow158],
       ![coordinateRow159, coordinateRow194, coordinateRow195, coordinateRow196, coordinateRow188, coordinateRow181, coordinateRow172, coordinateRow173, coordinateRow170], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow150, coordinateRow151, coordinateRow193, coordinateRow185, coordinateRow177, coordinateRow182, coordinateRow171, coordinateRow167, coordinateRow158],
       ![coordinateRow159, coordinateRow194, coordinateRow195, coordinateRow196, coordinateRow189, coordinateRow183, coordinateRow184, coordinateRow173, coordinateRow170], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow150, coordinateRow151, coordinateRow193, coordinateRow185, coordinateRow190, coordinateRow182, coordinateRow171, coordinateRow167, coordinateRow158],
       ![coordinateRow159, coordinateRow194, coordinateRow195, ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 993 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)], coordinateRow191, coordinateRow192, coordinateRow184, coordinateRow173, coordinateRow170], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow150, coordinateRow151, coordinateRow193, ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 31 800), (mkRat 121 800), (mkRat 31 200), (mkRat 31 160), (mkRat 49 160)], coordinateRow190, coordinateRow182, coordinateRow171, coordinateRow167, coordinateRow158],
       ![coordinateRow159, coordinateRow194, ![(mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2)], ![92, 92, 92, 92, (mkRat (-524) 3), (mkRat (-1324) 3), 92, 92, 92], coordinateRow14, coordinateRow192, coordinateRow184, coordinateRow173, coordinateRow170], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex77 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow202, coordinateRow203, coordinateRow204, coordinateRow205, coordinateRow206, coordinateRow207, coordinateRow208, coordinateRow209, coordinateRow210],
       ![coordinateRow211, coordinateRow212, coordinateRow213, coordinateRow214, coordinateRow215, coordinateRow216, coordinateRow217, coordinateRow218, coordinateRow219], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex78 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow202, coordinateRow203, coordinateRow204, coordinateRow205, coordinateRow206, coordinateRow207, coordinateRow208, coordinateRow220, coordinateRow210],
       ![coordinateRow211, coordinateRow212, coordinateRow213, coordinateRow214, coordinateRow215, coordinateRow216, coordinateRow221, coordinateRow222, coordinateRow223], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex79 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow202, coordinateRow203, coordinateRow204, coordinateRow205, coordinateRow206, coordinateRow207, coordinateRow224, coordinateRow220, coordinateRow210],
       ![coordinateRow211, coordinateRow212, coordinateRow213, coordinateRow214, coordinateRow215, ![(mkRat 131 4), (mkRat 131 4), (mkRat 131 4), (mkRat 131 4), (mkRat 131 4), (mkRat 131 4), (mkRat (-69) 4), (mkRat (-69) 4), (mkRat (-69) 4)], coordinateRow225, coordinateRow226, coordinateRow223], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex80 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow202, coordinateRow203, coordinateRow204, coordinateRow205, coordinateRow206, coordinateRow227, coordinateRow208, coordinateRow209, coordinateRow210],
       ![coordinateRow211, coordinateRow212, coordinateRow213, coordinateRow214, coordinateRow228, coordinateRow229, ![(mkRat 1441 20), (mkRat 5841 20), (mkRat (-2959) 20), (mkRat 1441 20), (mkRat 1441 20), (mkRat (-759) 20), (mkRat 1441 20), (mkRat (-759) 20), (mkRat (-759) 20)], coordinateRow218, coordinateRow219], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex81 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow202, coordinateRow203, coordinateRow204, coordinateRow205, coordinateRow206, coordinateRow227, coordinateRow208, coordinateRow220, coordinateRow210],
       ![coordinateRow211, coordinateRow212, coordinateRow213, coordinateRow214, coordinateRow228, coordinateRow229, ![(mkRat 1441 20), (mkRat 1441 20), (mkRat 1441 20), (mkRat 1441 20), (mkRat 1441 20), (mkRat 1441 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20)], coordinateRow222, coordinateRow223], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex82 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow202, coordinateRow203, coordinateRow204, coordinateRow205, coordinateRow206, coordinateRow227, ![(mkRat 173 3800), (mkRat 173 3800), (mkRat 193 3800), (mkRat 193 3800), (mkRat 193 3800), (mkRat 193 1900), (mkRat 193 1900), (mkRat 193 760), (mkRat 569 1900)], coordinateRow209, coordinateRow210],
       ![coordinateRow211, coordinateRow212, coordinateRow213, coordinateRow214, coordinateRow228, ![-130, 130, 0, 0, 0, 0, 0, 0, 0], ![(mkRat (-2489) 40), (mkRat (-10089) 40), (mkRat 5111 40), (mkRat (-2489) 40), (mkRat (-2489) 40), (mkRat 1311 40), (mkRat (-2489) 40), (mkRat 1311 40), (mkRat 1311 40)], ![(mkRat 393 8), (mkRat 393 8), (mkRat 393 8), (mkRat 393 8), (mkRat 393 8), (mkRat 393 8), (mkRat (-207) 8), (mkRat (-207) 8), (mkRat (-207) 8)], coordinateRow219], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex83 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow202, coordinateRow203, coordinateRow204, coordinateRow205, coordinateRow230, coordinateRow207, coordinateRow208, coordinateRow209, coordinateRow210],
       ![coordinateRow211, coordinateRow212, coordinateRow213, coordinateRow231, coordinateRow232, coordinateRow233, coordinateRow217, coordinateRow218, coordinateRow219], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex84 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow202, coordinateRow203, coordinateRow204, coordinateRow205, coordinateRow230, coordinateRow207, coordinateRow208, coordinateRow220, coordinateRow210],
       ![coordinateRow211, coordinateRow212, coordinateRow213, coordinateRow231, coordinateRow232, coordinateRow233, coordinateRow221, coordinateRow222, coordinateRow223], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex85 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow202, coordinateRow203, coordinateRow204, coordinateRow205, coordinateRow230, coordinateRow207, coordinateRow224, coordinateRow220, coordinateRow210],
       ![coordinateRow211, coordinateRow212, coordinateRow213, coordinateRow231, coordinateRow232, coordinateRow234, coordinateRow225, coordinateRow226, coordinateRow223], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex86 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow202, coordinateRow203, coordinateRow204, coordinateRow205, coordinateRow230, coordinateRow235, coordinateRow224, coordinateRow220, coordinateRow210],
       ![coordinateRow211, coordinateRow212, coordinateRow213, coordinateRow231, coordinateRow236, coordinateRow237, coordinateRow238, coordinateRow226, coordinateRow223], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 87 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex87 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow202, coordinateRow203, coordinateRow204, coordinateRow239, coordinateRow230, coordinateRow207, coordinateRow208, coordinateRow209, coordinateRow210],
       ![coordinateRow211, coordinateRow212, coordinateRow240, coordinateRow241, coordinateRow242, coordinateRow233, coordinateRow217, coordinateRow218, coordinateRow219], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 88 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex88 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow202, coordinateRow203, coordinateRow204, coordinateRow239, coordinateRow230, coordinateRow207, coordinateRow208, coordinateRow220, coordinateRow210],
       ![coordinateRow211, coordinateRow212, coordinateRow240, coordinateRow241, coordinateRow242, coordinateRow233, coordinateRow221, coordinateRow222, coordinateRow223], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 89 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex89 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow202, coordinateRow203, coordinateRow204, coordinateRow239, coordinateRow230, coordinateRow207, coordinateRow224, coordinateRow220, coordinateRow210],
       ![coordinateRow211, coordinateRow212, coordinateRow240, coordinateRow241, coordinateRow242, coordinateRow234, coordinateRow225, coordinateRow226, coordinateRow223], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 90 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex90 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow202, coordinateRow203, coordinateRow204, coordinateRow239, coordinateRow230, coordinateRow235, coordinateRow224, coordinateRow220, coordinateRow210],
       ![coordinateRow211, coordinateRow212, coordinateRow240, coordinateRow241, coordinateRow243, coordinateRow237, coordinateRow238, coordinateRow226, coordinateRow223], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 91 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex91 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow202, coordinateRow203, coordinateRow204, coordinateRow239, coordinateRow244, coordinateRow235, coordinateRow224, coordinateRow220, coordinateRow210],
       ![coordinateRow211, coordinateRow212, coordinateRow240, coordinateRow236, coordinateRow245, coordinateRow246, coordinateRow238, coordinateRow226, coordinateRow223], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 92 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex92 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow202, coordinateRow203, coordinateRow247, coordinateRow239, coordinateRow230, coordinateRow207, coordinateRow208, coordinateRow209, coordinateRow210],
       ![coordinateRow211, coordinateRow248, coordinateRow249, coordinateRow250, coordinateRow242, coordinateRow233, coordinateRow217, coordinateRow218, coordinateRow219], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 93 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex93 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow202, coordinateRow203, coordinateRow247, coordinateRow239, coordinateRow230, coordinateRow207, coordinateRow208, coordinateRow220, coordinateRow210],
       ![coordinateRow211, coordinateRow248, coordinateRow249, coordinateRow250, coordinateRow242, coordinateRow233, coordinateRow221, coordinateRow222, coordinateRow223], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 94 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex94 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow202, coordinateRow203, coordinateRow247, coordinateRow239, coordinateRow230, coordinateRow207, coordinateRow224, coordinateRow220, coordinateRow210],
       ![coordinateRow211, coordinateRow248, coordinateRow249, coordinateRow250, coordinateRow242, coordinateRow234, coordinateRow225, coordinateRow226, coordinateRow223], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 95 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex95 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow202, coordinateRow203, coordinateRow247, coordinateRow239, coordinateRow230, coordinateRow235, coordinateRow224, coordinateRow220, coordinateRow210],
       ![coordinateRow211, coordinateRow248, coordinateRow249, coordinateRow250, coordinateRow243, coordinateRow237, coordinateRow238, coordinateRow226, coordinateRow223], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 96 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex96 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow202, coordinateRow203, coordinateRow247, coordinateRow239, coordinateRow244, coordinateRow235, coordinateRow224, coordinateRow220, coordinateRow210],
       ![coordinateRow211, coordinateRow248, coordinateRow249, ![(mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-1883) 20), (mkRat 917 20), (mkRat (-483) 20)], coordinateRow245, coordinateRow246, coordinateRow238, coordinateRow226, coordinateRow223], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 97 in the 9-atom cover, part 3. -/
noncomputable def quadratureSimplex97 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow202, coordinateRow203, coordinateRow247, ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 700), (mkRat 79 700), (mkRat 69 280), (mkRat 207 700)], coordinateRow244, coordinateRow235, coordinateRow224, coordinateRow220, coordinateRow210],
       ![coordinateRow211, coordinateRow248, ![(mkRat 393 10), (mkRat 393 10), (mkRat 393 10), (mkRat 393 10), (mkRat 393 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10)], ![(mkRat 483 20), (mkRat 483 20), (mkRat 483 20), (mkRat (-917) 20), (mkRat (-917) 20), (mkRat (-917) 20), (mkRat 1883 20), (mkRat (-917) 20), (mkRat 483 20)], ![0, 0, 0, -80, 80, 0, 0, 0, 0], coordinateRow246, coordinateRow238, coordinateRow226, coordinateRow223], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 3, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(10, (mkRat 500 3))], [(8, (mkRat 800 3))], [(7, 300)], [(9, 300)], [(1, (mkRat 1600 3))], [(0, (mkRat 1000 3))], [(12, (mkRat 1100 3))], [(14, (mkRat 8 3))], [(2, 300)]]
/-- At leaf 1 of the 9-atom cover, part 3, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(10, (mkRat 500 3))], [(8, (mkRat 800 3))], [(7, 300)], [(9, 300)], [(1, (mkRat 1600 3))], [(0, (mkRat 1000 3))], [(15, (mkRat 11 3))], [(14, 4)], [(4, 300)]]
/-- At leaf 2 of the 9-atom cover, part 3, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(10, (mkRat 500 3))], [(8, (mkRat 800 3))], [(7, 300)], [(9, 300)], [(1, (mkRat 1600 3))], [(13, (mkRat 10 3))], [(15, (mkRat 11 3))], [(12, 400)], [(4, 300)]]
/-- At leaf 3 of the 9-atom cover, part 3, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(10, (mkRat 500 3))], [(8, (mkRat 800 3))], [(7, 300)], [(9, 300)], [(15, (mkRat 800 3))], [(13, 3)], [(0, (mkRat 1100 3))], [(12, 400)], [(4, 300)]]
/-- At leaf 4 of the 9-atom cover, part 3, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(10, (mkRat 500 3))], [(8, (mkRat 800 3))], [(7, 300)], [(14, 300)], [(15, (mkRat 1000 3))], [(1, 600)], [(0, (mkRat 1100 3))], [(12, 400)], [(4, 300)]]
/-- At leaf 5 of the 9-atom cover, part 3, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(10, (mkRat 500 3))], [(8, (mkRat 800 3))], [(15, 300)], [(14, (mkRat 1000 3))], [(9, (mkRat 1000 3))], [(1, 600)], [(0, (mkRat 1100 3))], [(12, 400)], [(4, 300)]]
/-- At leaf 6 of the 9-atom cover, part 3, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(10, (mkRat 500 3))], [(3, (mkRat 800 3))], [(15, 300)], [(7, (mkRat 1000 3))], [(9, (mkRat 1000 3))], [(1, 600)], [(0, (mkRat 1100 3))], [(12, 400)], [(4, 300)]]
/-- At leaf 7 of the 9-atom cover, part 3, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(10, (mkRat 500 3))], [(8, (mkRat 800 3))], [(7, 300)], [(9, 300)], [(6, (mkRat 1600 3))], [(11, (mkRat 1000 3))], [(14, (mkRat 8 3))], [(15, 3)], [(12, (mkRat 1700 3))]]
/-- At leaf 8 of the 9-atom cover, part 3, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(10, (mkRat 500 3))], [(8, (mkRat 800 3))], [(7, 300)], [(9, 300)], [(6, (mkRat 1600 3))], [(11, (mkRat 1000 3))], [(4, (mkRat 800 3))], [(15, (mkRat 5 2))], [(2, (mkRat 850 3))]]
/-- At leaf 9 of the 9-atom cover, part 3, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(10, (mkRat 500 3))], [(8, (mkRat 800 3))], [(7, 300)], [(9, 300)], [(6, (mkRat 1600 3))], [(13, (mkRat 10 3))], [(14, (mkRat 11 3))], [(4, 300)], [(12, (mkRat 1700 3))]]
/-- At leaf 10 of the 9-atom cover, part 3, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(10, (mkRat 500 3))], [(8, (mkRat 800 3))], [(7, 300)], [(9, 300)], [(15, (mkRat 800 3))], [(13, 3)], [(11, (mkRat 1100 3))], [(4, 300)], [(12, (mkRat 1700 3))]]
/-- At leaf 11 of the 9-atom cover, part 3, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(10, (mkRat 500 3))], [(8, (mkRat 800 3))], [(7, 300)], [(14, 300)], [(15, (mkRat 1000 3))], [(6, 600)], [(11, (mkRat 1100 3))], [(4, 300)], [(12, (mkRat 1700 3))]]
/-- At leaf 12 of the 9-atom cover, part 3, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(10, (mkRat 500 3))], [(8, (mkRat 800 3))], [(15, 300)], [(14, (mkRat 1000 3))], [(9, (mkRat 1000 3))], [(6, 600)], [(11, (mkRat 1100 3))], [(4, 300)], [(12, (mkRat 1700 3))]]
/-- At leaf 13 of the 9-atom cover, part 3, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(10, (mkRat 500 3))], [(3, (mkRat 800 3))], [(15, 300)], [(7, (mkRat 1000 3))], [(9, (mkRat 1000 3))], [(6, 600)], [(11, (mkRat 1100 3))], [(4, 300)], [(12, (mkRat 1700 3))]]
/-- At leaf 14 of the 9-atom cover, part 3, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(10, (mkRat 500 3))], [(8, (mkRat 800 3))], [(13, 300)], [(9, 300)], [(6, (mkRat 1600 3))], [(11, (mkRat 1400 3))], [(14, (mkRat 8 3))], [(15, 3)], [(0, (mkRat 1700 3))]]
/-- At leaf 15 of the 9-atom cover, part 3, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(10, (mkRat 500 3))], [(8, (mkRat 800 3))], [(13, 300)], [(9, 300)], [(6, (mkRat 1600 3))], [(11, (mkRat 1400 3))], [(4, (mkRat 800 3))], [(15, (mkRat 5 2))], [(2, (mkRat 850 3))]]
/-- At leaf 16 of the 9-atom cover, part 3, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(10, (mkRat 500 3))], [(8, (mkRat 800 3))], [(13, 300)], [(9, 300)], [(6, (mkRat 1600 3))], [(12, (mkRat 7 3))], [(14, (mkRat 8 3))], [(4, 300)], [(0, (mkRat 1700 3))]]
/-- At leaf 17 of the 9-atom cover, part 3, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(10, (mkRat 500 3))], [(5, (mkRat 800 3))], [(9, 300)], [(6, (mkRat 1600 3))], [(13, (mkRat 1300 3))], [(7, (mkRat 1400 3))], [(14, (mkRat 8 3))], [(15, 3)], [(0, (mkRat 1700 3))]]
/-- At leaf 18 of the 9-atom cover, part 3, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(10, (mkRat 500 3))], [(5, (mkRat 800 3))], [(9, 300)], [(6, (mkRat 1600 3))], [(13, (mkRat 1300 3))], [(7, (mkRat 1400 3))], [(4, (mkRat 800 3))], [(15, (mkRat 5 2))], [(2, (mkRat 850 3))]]
/-- At leaf 19 of the 9-atom cover, part 3, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(10, (mkRat 500 3))], [(5, (mkRat 800 3))], [(9, 300)], [(6, (mkRat 1600 3))], [(13, (mkRat 1300 3))], [(15, (mkRat 7 3))], [(14, (mkRat 8 3))], [(4, 300)], [(0, (mkRat 1700 3))]]
/-- At leaf 20 of the 9-atom cover, part 3, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(10, (mkRat 500 3))], [(5, (mkRat 800 3))], [(9, 300)], [(6, (mkRat 1600 3))], [(12, (mkRat 13 6))], [(15, (mkRat 5 2))], [(7, (mkRat 1600 3))], [(4, 300)], [(0, (mkRat 1700 3))]]
/-- At leaf 21 of the 9-atom cover, part 3, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(10, (mkRat 500 3))], [(8, (mkRat 800 3))], [(13, 300)], [(9, 300)], [(15, (mkRat 800 3))], [(12, 3)], [(11, (mkRat 1600 3))], [(4, 300)], [(0, (mkRat 1700 3))]]
/-- At leaf 22 of the 9-atom cover, part 3, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(10, (mkRat 500 3))], [(8, (mkRat 800 3))], [(13, 300)], [(14, 300)], [(15, (mkRat 1000 3))], [(6, 600)], [(11, (mkRat 1600 3))], [(4, 300)], [(0, (mkRat 1700 3))]]
/-- At leaf 23 of the 9-atom cover, part 3, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(10, (mkRat 500 3))], [(8, (mkRat 800 3))], [(15, 300)], [(14, (mkRat 1000 3))], [(9, (mkRat 1000 3))], [(6, 600)], [(11, (mkRat 1600 3))], [(4, 300)], [(0, (mkRat 1700 3))]]
/-- At leaf 24 of the 9-atom cover, part 3, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(10, (mkRat 500 3))], [(3, (mkRat 800 3))], [(15, 300)], [(13, (mkRat 1000 3))], [(9, (mkRat 1000 3))], [(6, 600)], [(11, (mkRat 1600 3))], [(4, 300)], [(0, (mkRat 1700 3))]]
/-- At leaf 25 of the 9-atom cover, part 3, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(10, (mkRat 500 3))], [(5, (mkRat 800 3))], [(9, 300)], [(14, (mkRat 800 3))], [(12, 3)], [(13, 500)], [(7, (mkRat 1600 3))], [(4, 300)], [(0, (mkRat 1700 3))]]
/-- At leaf 26 of the 9-atom cover, part 3, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(10, (mkRat 500 3))], [(5, (mkRat 800 3))], [(15, 300)], [(14, (mkRat 1000 3))], [(6, 600)], [(13, 500)], [(7, (mkRat 1600 3))], [(4, 300)], [(0, (mkRat 1700 3))]]
/-- At leaf 27 of the 9-atom cover, part 3, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(10, (mkRat 500 3))], [(3, (mkRat 800 3))], [(15, 300)], [(9, (mkRat 1000 3))], [(6, 600)], [(13, 500)], [(7, (mkRat 1600 3))], [(4, 300)], [(0, (mkRat 1700 3))]]
/-- At leaf 28 of the 9-atom cover, part 3, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(8, (mkRat 1600 13))], [(7, (mkRat 1400 13))], [(6, (mkRat 1600 13))], [(5, (mkRat 1800 13))], [(3, (mkRat 1600 13))], [(10, (mkRat 1400 13))], [(14, (mkRat 1600 13))], [(13, (mkRat 2200 13))], [(2, (mkRat 3000 13))]]
/-- At leaf 29 of the 9-atom cover, part 3, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(8, (mkRat 1600 13))], [(7, (mkRat 1400 13))], [(6, (mkRat 1600 13))], [(5, (mkRat 1800 13))], [(3, (mkRat 1600 13))], [(15, (mkRat 1400 13))], [(14, (mkRat 2000 13))], [(9, (mkRat 2200 13))], [(2, (mkRat 3000 13))]]
/-- At leaf 30 of the 9-atom cover, part 3, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(8, (mkRat 1600 13))], [(7, (mkRat 1400 13))], [(6, (mkRat 1600 13))], [(5, (mkRat 1800 13))], [(4, (mkRat 1600 13))], [(10, (mkRat 2000 13))], [(9, (mkRat 2200 13))], [(15, (mkRat 2200 13))], [(2, (mkRat 3000 13))]]
/-- At leaf 31 of the 9-atom cover, part 3, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(8, (mkRat 1600 13))], [(7, (mkRat 1400 13))], [(6, (mkRat 1600 13))], [(5, (mkRat 1800 13))], [(3, (mkRat 1600 13))], [(10, (mkRat 1400 13))], [(9, (mkRat 1600 13))], [(13, (mkRat 2400 13))], [(14, (mkRat 3000 13))]]
/-- At leaf 32 of the 9-atom cover, part 3, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(8, (mkRat 1600 13))], [(7, (mkRat 1400 13))], [(6, (mkRat 1600 13))], [(12, (mkRat 1800 13))], [(11, (mkRat 8 13))], [(10, (mkRat 1400 13))], [(15, (mkRat 2800 13))], [(9, (mkRat 1600 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 33 of the 9-atom cover, part 3, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(8, (mkRat 1600 13))], [(7, (mkRat 1400 13))], [(6, (mkRat 1600 13))], [(12, (mkRat 1800 13))], [(3, (mkRat 1600 13))], [(10, (mkRat 1400 13))], [(9, (mkRat 1600 13))], [(15, (mkRat 2400 13))], [(14, (mkRat 3600 13))]]
/-- At leaf 34 of the 9-atom cover, part 3, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(8, (mkRat 1600 13))], [(7, (mkRat 1400 13))], [(13, (mkRat 1600 13))], [(11, (mkRat 8 13))], [(10, (mkRat 1400 13))], [(12, 200)], [(15, (mkRat 2800 13))], [(9, (mkRat 1600 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 35 of the 9-atom cover, part 3, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(8, (mkRat 1600 13))], [(7, (mkRat 1400 13))], [(13, (mkRat 1600 13))], [(11, (mkRat 8 13))], [(10, (mkRat 1400 13))], [(14, 200)], [(9, (mkRat 1600 13))], [(15, (mkRat 3400 13))], [(5, (mkRat 3600 13))]]
/-- At leaf 36 of the 9-atom cover, part 3, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(8, (mkRat 1600 13))], [(7, (mkRat 1400 13))], [(13, (mkRat 1600 13))], [(3, (mkRat 1600 13))], [(10, (mkRat 1400 13))], [(9, (mkRat 1600 13))], [(14, (mkRat 2400 13))], [(12, (mkRat 3400 13))], [(5, (mkRat 3600 13))]]
/-- At leaf 37 of the 9-atom cover, part 3, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(8, (mkRat 1600 13))], [(1, (mkRat 1400 13))], [(13, (mkRat 2400 13))], [(11, (mkRat 8 13))], [(10, (mkRat 1400 13))], [(6, 200)], [(15, (mkRat 2800 13))], [(9, (mkRat 1600 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 38 of the 9-atom cover, part 3, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(8, (mkRat 1600 13))], [(1, (mkRat 1400 13))], [(13, (mkRat 2400 13))], [(11, (mkRat 8 13))], [(10, (mkRat 1400 13))], [(14, 200)], [(9, (mkRat 1600 13))], [(15, (mkRat 3400 13))], [(5, (mkRat 3600 13))]]
/-- At leaf 39 of the 9-atom cover, part 3, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(8, (mkRat 1600 13))], [(1, (mkRat 1400 13))], [(13, (mkRat 2400 13))], [(15, (mkRat 8 13))], [(10, (mkRat 1400 13))], [(9, (mkRat 1600 13))], [(14, (mkRat 2400 13))], [(6, (mkRat 3400 13))], [(5, (mkRat 3600 13))]]
/-- At leaf 40 of the 9-atom cover, part 3, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(8, (mkRat 1600 13))], [(1, (mkRat 1400 13))], [(3, (mkRat 2400 13))], [(10, (mkRat 1400 13))], [(9, (mkRat 1600 13))], [(11, (mkRat 12 13))], [(15, (mkRat 16 13))], [(6, (mkRat 3400 13))], [(5, (mkRat 3600 13))]]
/-- At leaf 41 of the 9-atom cover, part 3, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(0, (mkRat 1600 13))], [(7, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(10, (mkRat 1400 13))], [(3, 200)], [(9, (mkRat 1600 13))], [(13, 1)], [(14, (mkRat 2800 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 42 of the 9-atom cover, part 3, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(0, (mkRat 1600 13))], [(7, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(10, (mkRat 1400 13))], [(3, 200)], [(9, (mkRat 1600 13))], [(11, 1)], [(14, (mkRat 3400 13))], [(5, (mkRat 3600 13))]]
/-- At leaf 43 of the 9-atom cover, part 3, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(0, (mkRat 1600 13))], [(7, (mkRat 1400 13))], [(6, (mkRat 1600 13))], [(14, (mkRat 1800 13))], [(10, (mkRat 1400 13))], [(3, (mkRat 2800 13))], [(9, (mkRat 1600 13))], [(11, (mkRat 14 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 44 of the 9-atom cover, part 3, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(0, (mkRat 1600 13))], [(7, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(10, (mkRat 1400 13))], [(14, 200)], [(13, (mkRat 14 13))], [(9, (mkRat 1600 13))], [(11, (mkRat 14 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 45 of the 9-atom cover, part 3, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(0, (mkRat 1600 13))], [(1, (mkRat 1400 13))], [(12, (mkRat 2400 13))], [(10, (mkRat 1400 13))], [(14, 1)], [(9, (mkRat 1600 13))], [(15, 1)], [(13, (mkRat 2800 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 46 of the 9-atom cover, part 3, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(0, (mkRat 1600 13))], [(1, (mkRat 1400 13))], [(12, (mkRat 2400 13))], [(10, (mkRat 1400 13))], [(6, 200)], [(15, (mkRat 14 13))], [(9, (mkRat 1600 13))], [(11, (mkRat 14 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 47 of the 9-atom cover, part 3, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(0, (mkRat 1600 13))], [(1, (mkRat 1400 13))], [(3, (mkRat 2400 13))], [(10, (mkRat 1400 13))], [(9, (mkRat 1600 13))], [(14, (mkRat 12 13))], [(6, 200)], [(13, (mkRat 2800 13))], [(2, (mkRat 3600 13))]]
/-- At leaf 48 of the 9-atom cover, part 3, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(0, (mkRat 1600 13))], [(1, (mkRat 1400 13))], [(12, (mkRat 2400 13))], [(10, (mkRat 1400 13))], [(15, 1)], [(9, (mkRat 1600 13))], [(11, 1)], [(13, (mkRat 3400 13))], [(5, (mkRat 3600 13))]]
/-- At leaf 49 of the 9-atom cover, part 3, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(0, (mkRat 1600 13))], [(1, (mkRat 1400 13))], [(3, (mkRat 2400 13))], [(10, (mkRat 1400 13))], [(9, (mkRat 1600 13))], [(15, (mkRat 12 13))], [(14, 200)], [(13, (mkRat 3400 13))], [(5, (mkRat 3600 13))]]
/-- At leaf 50 of the 9-atom cover, part 3, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(0, (mkRat 1600 13))], [(1, (mkRat 1400 13))], [(3, (mkRat 2400 13))], [(10, (mkRat 1400 13))], [(9, (mkRat 1600 13))], [(11, (mkRat 12 13))], [(14, (mkRat 3200 13))], [(6, (mkRat 3400 13))], [(5, (mkRat 3600 13))]]
/-- At leaf 51 of the 9-atom cover, part 3, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, (mkRat 800 13))], [(7, (mkRat 1400 13))], [(6, (mkRat 1600 13))], [(5, (mkRat 1800 13))], [(8, (mkRat 1600 13))], [(1, (mkRat 3200 13))], [(0, (mkRat 2000 13))], [(11, (mkRat 2200 13))], [(2, (mkRat 1600 13))]]
/-- At leaf 52 of the 9-atom cover, part 3, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, (mkRat 800 13))], [(7, (mkRat 1400 13))], [(6, (mkRat 1600 13))], [(5, (mkRat 1800 13))], [(8, (mkRat 1600 13))], [(4, (mkRat 3200 13))], [(10, (mkRat 2000 13))], [(2, (mkRat 1600 13))], [(11, (mkRat 3000 13))]]
/-- At leaf 53 of the 9-atom cover, part 3, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, (mkRat 800 13))], [(7, (mkRat 1400 13))], [(6, (mkRat 1600 13))], [(11, (mkRat 1800 13))], [(8, (mkRat 1600 13))], [(4, (mkRat 3200 13))], [(10, (mkRat 2800 13))], [(2, (mkRat 1600 13))], [(0, (mkRat 3000 13))]]
/-- At leaf 54 of the 9-atom cover, part 3, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 800 13))], [(7, (mkRat 1400 13))], [(12, (mkRat 1600 13))], [(8, (mkRat 1600 13))], [(4, (mkRat 3200 13))], [(11, 200)], [(5, (mkRat 2800 13))], [(2, (mkRat 1600 13))], [(0, (mkRat 3000 13))]]
/-- At leaf 55 of the 9-atom cover, part 3, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, (mkRat 800 13))], [(3, (mkRat 1400 13))], [(8, (mkRat 1600 13))], [(4, (mkRat 3200 13))], [(12, (mkRat 2400 13))], [(6, 200)], [(5, (mkRat 2800 13))], [(2, (mkRat 1600 13))], [(0, (mkRat 3000 13))]]
/-- At leaf 56 of the 9-atom cover, part 3, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, 300)], [(8, 300)], [(7, (mkRat 1100 3))], [(6, (mkRat 1300 3))], [(11, 500)], [(12, (mkRat 1300 3))], [(2, (mkRat 800 3))], [(13, 500)], [(0, (mkRat 1600 3))]]
/-- At leaf 57 of the 9-atom cover, part 3, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, 300)], [(8, 300)], [(7, (mkRat 1100 3))], [(6, (mkRat 1300 3))], [(11, 500)], [(12, (mkRat 1300 3))], [(10, (mkRat 4 3))], [(13, 300)], [(1, (mkRat 1600 3))]]
/-- At leaf 58 of the 9-atom cover, part 3, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, 300)], [(8, 300)], [(7, (mkRat 1100 3))], [(6, (mkRat 1300 3))], [(5, 500)], [(12, (mkRat 1000 3))], [(14, (mkRat 4 3))], [(13, 500)], [(0, (mkRat 1600 3))]]
/-- At leaf 59 of the 9-atom cover, part 3, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(9, 300)], [(8, 300)], [(7, (mkRat 1100 3))], [(6, (mkRat 1300 3))], [(5, 500)], [(2, (mkRat 1000 3))], [(14, (mkRat 17 6))], [(3, 500)], [(0, (mkRat 1600 3))]]
/-- At leaf 60 of the 9-atom cover, part 3, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, 300)], [(8, 300)], [(7, (mkRat 1100 3))], [(6, (mkRat 1300 3))], [(5, 500)], [(12, (mkRat 1000 3))], [(3, (mkRat 800 3))], [(13, 300)], [(1, (mkRat 1600 3))]]
/-- At leaf 61 of the 9-atom cover, part 3, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(9, 300)], [(8, 300)], [(7, (mkRat 1100 3))], [(13, (mkRat 1300 3))], [(11, (mkRat 1100 3))], [(5, (mkRat 1300 3))], [(2, (mkRat 800 3))], [(12, 500)], [(0, (mkRat 1600 3))]]
/-- At leaf 62 of the 9-atom cover, part 3, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(9, 300)], [(8, 300)], [(14, (mkRat 1100 3))], [(13, 300)], [(6, (mkRat 1100 3))], [(5, (mkRat 1300 3))], [(2, (mkRat 800 3))], [(12, 500)], [(0, (mkRat 1600 3))]]
/-- At leaf 63 of the 9-atom cover, part 3, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(9, 300)], [(4, 300)], [(14, (mkRat 700 3))], [(7, 300)], [(6, (mkRat 1100 3))], [(5, (mkRat 1300 3))], [(2, (mkRat 800 3))], [(12, 500)], [(0, (mkRat 1600 3))]]
/-- At leaf 64 of the 9-atom cover, part 3, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(9, 300)], [(8, 300)], [(7, (mkRat 1100 3))], [(13, (mkRat 1300 3))], [(11, (mkRat 1100 3))], [(5, (mkRat 1300 3))], [(10, (mkRat 4 3))], [(12, 300)], [(1, (mkRat 1600 3))]]
/-- At leaf 65 of the 9-atom cover, part 3, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(9, 300)], [(8, 300)], [(14, (mkRat 1100 3))], [(13, 300)], [(6, (mkRat 1100 3))], [(5, (mkRat 1300 3))], [(10, (mkRat 4 3))], [(12, 300)], [(1, (mkRat 1600 3))]]
/-- At leaf 66 of the 9-atom cover, part 3, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(9, 300)], [(4, 300)], [(14, (mkRat 700 3))], [(7, 300)], [(6, (mkRat 1100 3))], [(5, (mkRat 1300 3))], [(10, (mkRat 4 3))], [(12, 300)], [(1, (mkRat 1600 3))]]
/-- At leaf 67 of the 9-atom cover, part 3, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, 300)], [(8, 300)], [(7, (mkRat 1100 3))], [(6, (mkRat 1300 3))], [(13, 500)], [(3, (mkRat 1300 3))], [(10, (mkRat 7 3))], [(2, 300)], [(1, (mkRat 1600 3))]]
/-- At leaf 68 of the 9-atom cover, part 3, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(9, 300)], [(8, 300)], [(7, (mkRat 1100 3))], [(12, (mkRat 1300 3))], [(13, (mkRat 1100 3))], [(11, (mkRat 13 6))], [(10, (mkRat 7 3))], [(2, 300)], [(1, (mkRat 1600 3))]]
/-- At leaf 69 of the 9-atom cover, part 3, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(9, 300)], [(8, 300)], [(13, (mkRat 1100 3))], [(12, 300)], [(6, (mkRat 1100 3))], [(11, (mkRat 13 6))], [(10, (mkRat 7 3))], [(2, 300)], [(1, (mkRat 1600 3))]]
/-- At leaf 70 of the 9-atom cover, part 3, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(9, 300)], [(4, 300)], [(13, (mkRat 700 3))], [(7, 300)], [(6, (mkRat 1100 3))], [(11, (mkRat 13 6))], [(10, (mkRat 7 3))], [(2, 300)], [(1, (mkRat 1600 3))]]
/-- At leaf 71 of the 9-atom cover, part 3, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(9, 300)], [(8, 300)], [(7, (mkRat 1100 3))], [(13, (mkRat 1300 3))], [(3, (mkRat 1100 3))], [(11, 2)], [(5, (mkRat 1400 3))], [(2, 300)], [(1, (mkRat 1600 3))]]
/-- At leaf 72 of the 9-atom cover, part 3, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(9, 300)], [(8, 300)], [(12, (mkRat 1100 3))], [(13, 300)], [(14, (mkRat 11 6))], [(11, 2)], [(5, (mkRat 1400 3))], [(2, 300)], [(1, (mkRat 1600 3))]]
/-- At leaf 73 of the 9-atom cover, part 3, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(9, 300)], [(8, 300)], [(12, (mkRat 1100 3))], [(3, 300)], [(14, (mkRat 5 3))], [(6, 400)], [(5, (mkRat 1400 3))], [(2, 300)], [(1, (mkRat 1600 3))]]
/-- At leaf 74 of the 9-atom cover, part 3, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(9, 300)], [(4, 300)], [(12, (mkRat 700 3))], [(7, 300)], [(13, (mkRat 11 6))], [(11, 2)], [(5, (mkRat 1400 3))], [(2, 300)], [(1, (mkRat 1600 3))]]
/-- At leaf 75 of the 9-atom cover, part 3, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(9, 300)], [(4, 300)], [(12, (mkRat 700 3))], [(14, (mkRat 3 2))], [(13, (mkRat 5 3))], [(6, 400)], [(5, (mkRat 1400 3))], [(2, 300)], [(1, (mkRat 1600 3))]]
/-- At leaf 76 of the 9-atom cover, part 3, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(9, 300)], [(4, 300)], [(3, (mkRat 700 3))], [(14, (mkRat 4 3))], [(7, (mkRat 1000 3))], [(6, 400)], [(5, (mkRat 1400 3))], [(2, 300)], [(1, (mkRat 1600 3))]]
/-- At leaf 77 of the 9-atom cover, part 3, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf77 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, 70)], [(8, 80)], [(7, 90)], [(6, 180)], [(11, 70)], [(12, (mkRat 1 4))], [(2, 110)], [(13, 75)], [(0, 85)]]
/-- At leaf 78 of the 9-atom cover, part 3, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf78 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, 70)], [(8, 80)], [(7, 90)], [(6, 180)], [(11, 70)], [(12, (mkRat 1 4))], [(10, 110)], [(13, 120)], [(1, 170)]]
/-- At leaf 79 of the 9-atom cover, part 3, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf79 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, 70)], [(8, 80)], [(7, 90)], [(6, 180)], [(5, 70)], [(12, (mkRat 13 20))], [(14, (mkRat 11 20))], [(13, 75)], [(0, 85)]]
/-- At leaf 80 of the 9-atom cover, part 3, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf80 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(9, 70)], [(8, 80)], [(7, 90)], [(6, 180)], [(5, 70)], [(2, 130)], [(14, (mkRat 19 40))], [(3, 75)], [(0, 85)]]
/-- At leaf 81 of the 9-atom cover, part 3, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf81 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, 70)], [(8, 80)], [(7, 90)], [(6, 180)], [(5, 70)], [(12, (mkRat 13 20))], [(3, 110)], [(13, 120)], [(1, 170)]]
/-- At leaf 82 of the 9-atom cover, part 3, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf82 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(9, 70)], [(8, 80)], [(7, 90)], [(13, 90)], [(11, 70)], [(5, 50)], [(2, 110)], [(12, 75)], [(0, 85)]]
/-- At leaf 83 of the 9-atom cover, part 3, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf83 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(9, 70)], [(8, 80)], [(14, 90)], [(13, 70)], [(6, 140)], [(5, 50)], [(2, 110)], [(12, 75)], [(0, 85)]]
/-- At leaf 84 of the 9-atom cover, part 3, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf84 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(9, 70)], [(4, 80)], [(14, 60)], [(7, 70)], [(6, 140)], [(5, 50)], [(2, 110)], [(12, 75)], [(0, 85)]]
/-- At leaf 85 of the 9-atom cover, part 3, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf85 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(9, 70)], [(8, 80)], [(7, 90)], [(13, 90)], [(11, 70)], [(5, 50)], [(10, 110)], [(12, 120)], [(1, 170)]]
/-- At leaf 86 of the 9-atom cover, part 3, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf86 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(9, 70)], [(8, 80)], [(14, 90)], [(13, 70)], [(6, 140)], [(5, 50)], [(10, 110)], [(12, 120)], [(1, 170)]]
/-- At leaf 87 of the 9-atom cover, part 3, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf87 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(9, 70)], [(4, 80)], [(14, 60)], [(7, 70)], [(6, 140)], [(5, 50)], [(10, 110)], [(12, 120)], [(1, 170)]]
/-- At leaf 88 of the 9-atom cover, part 3, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf88 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, 70)], [(8, 80)], [(7, 90)], [(6, 180)], [(13, 70)], [(3, 50)], [(10, 60)], [(2, 120)], [(1, 170)]]
/-- At leaf 89 of the 9-atom cover, part 3, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf89 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(9, 70)], [(8, 80)], [(7, 90)], [(12, 90)], [(13, 70)], [(11, (mkRat 1 4))], [(10, 60)], [(2, 120)], [(1, 170)]]
/-- At leaf 90 of the 9-atom cover, part 3, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf90 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(9, 70)], [(8, 80)], [(13, 90)], [(12, 70)], [(6, 140)], [(11, (mkRat 1 4))], [(10, 60)], [(2, 120)], [(1, 170)]]
/-- At leaf 91 of the 9-atom cover, part 3, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf91 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(9, 70)], [(4, 80)], [(13, 60)], [(7, 70)], [(6, 140)], [(11, (mkRat 1 4))], [(10, 60)], [(2, 120)], [(1, 170)]]
/-- At leaf 92 of the 9-atom cover, part 3, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf92 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(9, 70)], [(8, 80)], [(7, 90)], [(13, 90)], [(3, 70)], [(11, (mkRat 2 5))], [(5, 60)], [(2, 120)], [(1, 170)]]
/-- At leaf 93 of the 9-atom cover, part 3, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf93 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(9, 70)], [(8, 80)], [(12, 90)], [(13, 70)], [(14, (mkRat 7 20))], [(11, (mkRat 2 5))], [(5, 60)], [(2, 120)], [(1, 170)]]
/-- At leaf 94 of the 9-atom cover, part 3, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf94 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(9, 70)], [(8, 80)], [(12, 90)], [(3, 70)], [(14, (mkRat 2 5))], [(6, 160)], [(5, 60)], [(2, 120)], [(1, 170)]]
/-- At leaf 95 of the 9-atom cover, part 3, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf95 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(9, 70)], [(4, 80)], [(12, 60)], [(7, 70)], [(13, (mkRat 7 20))], [(11, (mkRat 2 5))], [(5, 60)], [(2, 120)], [(1, 170)]]
/-- At leaf 96 of the 9-atom cover, part 3, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf96 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(9, 70)], [(4, 80)], [(12, 60)], [(14, (mkRat 7 20))], [(13, (mkRat 2 5))], [(6, 160)], [(5, 60)], [(2, 120)], [(1, 170)]]
/-- At leaf 97 of the 9-atom cover, part 3, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf97 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(9, 70)], [(4, 80)], [(3, 60)], [(14, (mkRat 7 20))], [(7, 80)], [(6, 160)], [(5, 60)], [(2, 120)], [(1, 170)]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 9-atom cover, part 3. -/
noncomputable def simplexGroup01 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15]
/-- The list of simplices charged together as group 2 of the 9-atom cover, part 3. -/
noncomputable def simplexGroup02 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20, quadratureSimplex21, quadratureSimplex22, quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 32 in the 9-atom cover, part 3. -/
noncomputable def certificate32 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 32, [.gapLower 3, .subset 131, .subset 62, .subset 63, .gapLower 7, .subset 120, .subset 136, .gapLower 4, .subset 91, .gapLower 1, .gapLower 0],
    (simplexGroup01 ++
      simplexGroup02),
    .split coordinateRow64
      (.split coordinateRow65
        (.split ![131, 31, -69, -69, -169, -69, 31, 131, -69]
          (.split ![31, -69, -69, -69, -69, -69, 31, 131, -69]
            (coverLeaf0)
            (.split ![131, 31, -69, -169, -69, -69, 31, 131, -69]
              (coverLeaf1)
              (coverLeaf2)))
          (.split coordinateRow66
            (.split coordinateRow67
              (coverLeaf3)
              (coverLeaf4))
            (.split coordinateRow68
              (coverLeaf5)
              (coverLeaf6))))
        (.split ![-69, -169, -69, 131, -169, -69, 31, 131, -69]
          (.split coordinateRow69
            (.split ![169, 269, 69, -131, 69, 69, -31, -31, -31]
              (coverLeaf7)
              (coverLeaf8))
            (coverLeaf9))
          (.split coordinateRow66
            (.split coordinateRow67
              (coverLeaf10)
              (coverLeaf11))
            (.split coordinateRow68
              (coverLeaf12)
              (coverLeaf13)))))
      (.split coordinateRow69
        (.split coordinateRow70
          (.split coordinateRow71
            (.split coordinateRow72
              (coverLeaf14)
              (coverLeaf15))
            (coverLeaf16))
          (.split coordinateRow71
            (.split coordinateRow72
              (coverLeaf17)
              (coverLeaf18))
            (.split ![31, -69, -69, 131, -69, -269, 31, 131, -69]
              (coverLeaf19)
              (coverLeaf20))))
        (.split coordinateRow70
          (.split coordinateRow73
            (.split coordinateRow74
              (coverLeaf21)
              (coverLeaf22))
            (.split coordinateRow68
              (coverLeaf23)
              (coverLeaf24)))
          (.split coordinateRow74
            (coverLeaf25)
            (.split coordinateRow73
              (coverLeaf26)
              (coverLeaf27)))))⟩
/-- The list of simplices charged together as group 3 of the 9-atom cover, part 3. -/
noncomputable def simplexGroup03 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31, quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36, quadratureSimplex37, quadratureSimplex38, quadratureSimplex39, quadratureSimplex40, quadratureSimplex41, quadratureSimplex42, quadratureSimplex43]
/-- The list of simplices charged together as group 4 of the 9-atom cover, part 3. -/
noncomputable def simplexGroup04 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47, quadratureSimplex48, quadratureSimplex49, quadratureSimplex50]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 33 in the 9-atom cover, part 3. -/
noncomputable def certificate33 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 33, [.subset 103, .subset 120, .gapLower 0, .subset 137, .subset 135, .gapLower 4, .gapLower 5, .subset 59, .subset 257, .gapLower 1, .gapLower 3],
    (simplexGroup03 ++
      simplexGroup04),
    .split coordinateRow122
      (.split coordinateRow70
        (.split ![0, 2, 0, 0, -1, 0, 0, 0, 0]
          (.split ![0, -1, -1, 0, 1, 0, 0, 0, 0]
            (coverLeaf28)
            (.split ![0, -1, -1, 1, 0, 0, 0, 0, 0]
              (coverLeaf29)
              (coverLeaf30)))
          (.split coordinateRow64
            (coverLeaf31)
            (.split coordinateRow128
              (coverLeaf32)
              (coverLeaf33))))
        (.split coordinateRow129
          (.split coordinateRow128
            (.split coordinateRow130
              (coverLeaf34)
              (coverLeaf35))
            (coverLeaf36))
          (.split coordinateRow131
            (.split coordinateRow130
              (coverLeaf37)
              (coverLeaf38))
            (.split coordinateRow132
              (coverLeaf39)
              (coverLeaf40)))))
      (.split coordinateRow129
        (.split coordinateRow133
          (.split coordinateRow130
            (coverLeaf41)
            (coverLeaf42))
          (.split coordinateRow70
            (coverLeaf43)
            (coverLeaf44)))
        (.split coordinateRow130
          (.split coordinateRow132
            (.split coordinateRow133
              (coverLeaf45)
              (coverLeaf46))
            (coverLeaf47))
          (.split coordinateRow131
            (.split coordinateRow132
              (coverLeaf48)
              (coverLeaf49))
            (coverLeaf50))))⟩
/-- The list of simplices charged together as group 5 of the 9-atom cover, part 3. -/
noncomputable def simplexGroup05 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex51, quadratureSimplex52, quadratureSimplex53, quadratureSimplex54, quadratureSimplex55]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 34 in the 9-atom cover, part 3. -/
noncomputable def certificate34 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 34, [.gapLower 3, .subset 131, .gapLower 7, .subset 120, .subset 136, .gapLower 4, .gapLower 5, .subset 59, .gapLower 1, .gapLower 0],
    (simplexGroup05),
    .split coordinateRow64
      (.split coordinateRow65
        (coverLeaf51)
        (coverLeaf52))
      (.split coordinateRow70
        (coverLeaf53)
        (.split coordinateRow129
          (coverLeaf54)
          (coverLeaf55)))⟩
/-- The list of simplices charged together as group 6 of the 9-atom cover, part 3. -/
noncomputable def simplexGroup06 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex56, quadratureSimplex57, quadratureSimplex58, quadratureSimplex59, quadratureSimplex60, quadratureSimplex61, quadratureSimplex62, quadratureSimplex63, quadratureSimplex64, quadratureSimplex65, quadratureSimplex66, quadratureSimplex67, quadratureSimplex68, quadratureSimplex69, quadratureSimplex70, quadratureSimplex71]
/-- The list of simplices charged together as group 7 of the 9-atom cover, part 3. -/
noncomputable def simplexGroup07 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex72, quadratureSimplex73, quadratureSimplex74, quadratureSimplex75, quadratureSimplex76]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 35 in the 9-atom cover, part 3. -/
noncomputable def certificate35 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 35, [.gapLower 5, .gapLower 0, .subset 97, .subset 63, .subset 160, .gapLower 1, .gapLower 2, .gapLower 3, .subset 143, .subset 257],
    (simplexGroup06 ++
      simplexGroup07),
    .split ![69, -131, 69, 69, 69, -331, 69, 69, 69]
      (.split coordinateRow197
        (.split ![-1, 0, -1, -1, -1, 1, 0, 0, 0]
          (.split coordinateRow198
            (coverLeaf56)
            (coverLeaf57))
          (.split coordinateRow198
            (.split ![-331, 69, -131, -131, -131, 69, -131, 69, 69]
              (coverLeaf58)
              (coverLeaf59))
            (coverLeaf60)))
        (.split coordinateRow198
          (.split coordinateRow199
            (coverLeaf61)
            (.split coordinateRow200
              (coverLeaf62)
              (coverLeaf63)))
          (.split coordinateRow199
            (coverLeaf64)
            (.split coordinateRow200
              (coverLeaf65)
              (coverLeaf66)))))
      (.split ![69, 69, -131, 69, 69, -331, 69, 69, 69]
        (.split coordinateRow199
          (.split coordinateRow197
            (coverLeaf67)
            (coverLeaf68))
          (.split coordinateRow200
            (coverLeaf69)
            (coverLeaf70)))
        (.split coordinateRow200
          (.split coordinateRow199
            (coverLeaf71)
            (.split coordinateRow201
              (coverLeaf72)
              (coverLeaf73)))
          (.split coordinateRow201
            (coverLeaf74)
            (.split ![69, 69, 69, 69, -131, -331, 69, 69, 69]
              (coverLeaf75)
              (coverLeaf76)))))⟩
/-- The list of simplices charged together as group 8 of the 9-atom cover, part 3. -/
noncomputable def simplexGroup08 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex77, quadratureSimplex78, quadratureSimplex79, quadratureSimplex80, quadratureSimplex81, quadratureSimplex82, quadratureSimplex83, quadratureSimplex84, quadratureSimplex85, quadratureSimplex86, quadratureSimplex87, quadratureSimplex88, quadratureSimplex89, quadratureSimplex90, quadratureSimplex91, quadratureSimplex92]
/-- The list of simplices charged together as group 9 of the 9-atom cover, part 3. -/
noncomputable def simplexGroup09 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex93, quadratureSimplex94, quadratureSimplex95, quadratureSimplex96, quadratureSimplex97]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 36 in the 9-atom cover, part 3. -/
noncomputable def certificate36 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 36, [.gapLower 5, .gapLower 1, .gapLower 0, .subset 63, .subset 160, .subset 131, .gapLower 2, .gapLower 3, .subset 103, .subset 257],
    (simplexGroup08 ++
      simplexGroup09),
    .split ![1, 1, -2, 0, 0, -1, 1, 0, 0]
      (.split coordinateRow251
        (.split ![-331, -331, 269, -131, -131, 69, -131, 69, 69]
          (.split coordinateRow252
            (coverLeaf77)
            (coverLeaf78))
          (.split coordinateRow252
            (.split ![-131, -531, 269, -131, -131, 69, -131, 69, 69]
              (coverLeaf79)
              (coverLeaf80))
            (coverLeaf81)))
        (.split coordinateRow252
          (.split coordinateRow253
            (coverLeaf82)
            (.split coordinateRow254
              (coverLeaf83)
              (coverLeaf84)))
          (.split coordinateRow253
            (coverLeaf85)
            (.split coordinateRow254
              (coverLeaf86)
              (coverLeaf87)))))
      (.split ![69, 69, -331, 69, 69, -131, 269, -131, 69]
        (.split coordinateRow253
          (.split coordinateRow251
            (coverLeaf88)
            (coverLeaf89))
          (.split coordinateRow254
            (coverLeaf90)
            (coverLeaf91)))
        (.split coordinateRow254
          (.split coordinateRow253
            (coverLeaf92)
            (.split coordinateRow255
              (coverLeaf93)
              (coverLeaf94)))
          (.split coordinateRow255
            (coverLeaf95)
            (.split ![69, 69, 69, -131, -131, -131, 269, -131, 69]
              (coverLeaf96)
              (coverLeaf97)))))⟩

end LeanGoldbach.CubeRootNinePolytopePart03
