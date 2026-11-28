/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part45.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart45

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex15 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow60, coordinateRow83, coordinateRow61, coordinateRow81, coordinateRow79],
       ![coordinateRow65, coordinateRow66, coordinateRow67, ![(mkRat (-1883) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20)], coordinateRow80, ![(mkRat 2959 20), (mkRat 759 20), (mkRat 759 20), (mkRat (-1441) 20), (mkRat (-1441) 20), (mkRat (-3641) 20), (mkRat 759 20), (mkRat 759 20), (mkRat 759 20)], coordinateRow70, coordinateRow84, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex16 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow61, coordinateRow85, coordinateRow86, coordinateRow64, coordinateRow73],
       ![coordinateRow65, coordinateRow66, coordinateRow87, coordinateRow68, coordinateRow77, coordinateRow88, ![(mkRat (-621) 20), (mkRat 1179 20), (mkRat (-621) 20), (mkRat 1179 20), (mkRat 2979 20), (mkRat (-621) 20), (mkRat (-621) 20), (mkRat (-621) 20), (mkRat (-621) 20)], coordinateRow75, coordinateRow89], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex17 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow61, coordinateRow85, coordinateRow86, coordinateRow64, coordinateRow90],
       ![coordinateRow65, coordinateRow66, coordinateRow87, coordinateRow68, coordinateRow77, coordinateRow88, ![(mkRat 1179 20), (mkRat (-621) 20), (mkRat (-621) 20), (mkRat 1179 20), (mkRat 1179 20), (mkRat 1179 20), (mkRat (-621) 20), (mkRat (-621) 20), (mkRat (-621) 20)], coordinateRow91, coordinateRow92], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex18 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow61, coordinateRow85, coordinateRow76, coordinateRow64, coordinateRow73],
       ![coordinateRow65, coordinateRow66, coordinateRow87, coordinateRow68, coordinateRow77, ![-100, -100, 0, 0, 100, 0, 0, 0, 0], ![(mkRat 207 4), (mkRat (-393) 4), (mkRat 207 4), (mkRat (-393) 4), (mkRat (-993) 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4)], coordinateRow75, coordinateRow78], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex19 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow61, coordinateRow62, coordinateRow86, coordinateRow64, coordinateRow73],
       ![coordinateRow65, coordinateRow66, coordinateRow87, coordinateRow68, coordinateRow70, coordinateRow74, ![-90, -90, 0, 0, 90, 0, 0, 0, 0], coordinateRow75, coordinateRow89], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex20 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow61, coordinateRow62, coordinateRow86, coordinateRow64, coordinateRow90],
       ![coordinateRow65, coordinateRow66, coordinateRow87, coordinateRow68, coordinateRow70, coordinateRow74, ![0, -180, 0, 0, 0, 90, 0, 0, 0], coordinateRow91, coordinateRow92], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex21 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow59, coordinateRow61, coordinateRow62, coordinateRow63, coordinateRow64, coordinateRow90],
       ![coordinateRow65, coordinateRow66, coordinateRow87, coordinateRow68, coordinateRow70, coordinateRow71, coordinateRow72, coordinateRow91, ![-130, -130, 0, 0, 130, 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex22 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow56, coordinateRow57, coordinateRow58, coordinateRow60, coordinateRow83, coordinateRow61, ![(mkRat 117 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 107 1100), (mkRat 107 1100), (mkRat 107 1100), (mkRat 107 1100), (mkRat 331 2200), (mkRat 331 1100)], coordinateRow81, coordinateRow79],
       ![![(mkRat (-483) 10), (mkRat (-483) 10), (mkRat (-483) 10), (mkRat 217 10), (mkRat 217 10), (mkRat 217 10), (mkRat 217 10), (mkRat (-483) 10), (mkRat 217 10)], coordinateRow66, coordinateRow67, coordinateRow80, ![0, 0, 0, 0, 0, -110, 110, 0, 0], coordinateRow70, ![(mkRat 2959 20), (mkRat 759 20), (mkRat 759 20), (mkRat (-1441) 20), (mkRat (-1441) 20), (mkRat (-1441) 20), (mkRat (-1441) 20), (mkRat 759 20), (mkRat 759 20)], coordinateRow84, coordinateRow82], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex23 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow103, coordinateRow104],
       ![coordinateRow105, coordinateRow106, coordinateRow35, coordinateRow39, coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow110, coordinateRow111], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex24 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow112, coordinateRow104],
       ![coordinateRow105, coordinateRow106, coordinateRow35, coordinateRow39, coordinateRow107, coordinateRow108, coordinateRow113, coordinateRow114, coordinateRow49], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex25 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow101, coordinateRow115, coordinateRow103, coordinateRow104],
       ![coordinateRow105, coordinateRow106, coordinateRow35, coordinateRow39, coordinateRow107, coordinateRow116, coordinateRow117, coordinateRow118, coordinateRow111], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex26 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow119, coordinateRow102, coordinateRow103, coordinateRow104],
       ![coordinateRow105, coordinateRow106, coordinateRow35, coordinateRow39, coordinateRow120, coordinateRow121, ![124, -276, -276, 124, 124, -276, -276, 124, 124], coordinateRow110, coordinateRow111], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex27 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow119, coordinateRow102, coordinateRow112, coordinateRow104],
       ![coordinateRow105, coordinateRow106, coordinateRow35, coordinateRow39, coordinateRow120, coordinateRow121, ![-138, -538, -138, 262, -138, 262, -138, 262, -138], coordinateRow114, coordinateRow49], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex28 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow100, coordinateRow119, ![(mkRat 1 25), (mkRat 1 25), (mkRat 1 25), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 3 20), (mkRat 27 100)], coordinateRow112, coordinateRow104],
       ![coordinateRow105, coordinateRow106, coordinateRow35, coordinateRow39, coordinateRow120, coordinateRow122, coordinateRow123, coordinateRow116, coordinateRow49], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex29 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow96, coordinateRow124, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow101, coordinateRow102, coordinateRow103, coordinateRow104],
       ![coordinateRow125, coordinateRow126, coordinateRow106, coordinateRow35, coordinateRow39, coordinateRow127, coordinateRow109, coordinateRow110, coordinateRow111], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex30 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow96, coordinateRow124, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow101, coordinateRow102, coordinateRow112, coordinateRow104],
       ![coordinateRow125, coordinateRow126, coordinateRow106, coordinateRow35, coordinateRow39, coordinateRow127, coordinateRow113, coordinateRow114, coordinateRow49], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex31 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow96, coordinateRow124, coordinateRow97, coordinateRow98, coordinateRow99, coordinateRow101, coordinateRow115, coordinateRow103, coordinateRow104],
       ![coordinateRow125, coordinateRow126, coordinateRow106, coordinateRow35, coordinateRow39, ![393, 93, 93, 93, 93, -507, -207, 93, 93], coordinateRow117, coordinateRow118, coordinateRow111], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex32 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow96, coordinateRow124, coordinateRow97, coordinateRow98, coordinateRow99, ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 200), (mkRat 7 60), (mkRat 7 60), (mkRat 23 150), (mkRat 161 600)], coordinateRow115, coordinateRow103, coordinateRow104],
       ![coordinateRow125, ![(mkRat 341 3), -253, -253, (mkRat 341 3), (mkRat 341 3), -253, -253, (mkRat 341 3), (mkRat 341 3)], coordinateRow106, coordinateRow35, coordinateRow39, ![-786, -186, -186, -186, -186, 1014, 414, -186, -186], ![(mkRat 1048 3), (mkRat 1048 3), -184, (mkRat 1048 3), -184, -184, -184, (mkRat 1048 3), -184], coordinateRow118, coordinateRow111], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex33 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow133, coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow138],
       ![coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow120, coordinateRow39, coordinateRow38, coordinateRow40, coordinateRow41, coordinateRow42], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex34 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow133, coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow142, coordinateRow138],
       ![coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow120, coordinateRow39, coordinateRow38, coordinateRow44, coordinateRow45, coordinateRow46], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex35 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow133, coordinateRow134, coordinateRow135, ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 300), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 150), (mkRat 7 30)], coordinateRow137, coordinateRow138],
       ![coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow120, coordinateRow39, coordinateRow47, coordinateRow48, coordinateRow49, coordinateRow42], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex36 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow133, coordinateRow134, ![(mkRat 31 800), (mkRat 31 800), (mkRat 31 400), (mkRat 93 800), (mkRat 93 800), (mkRat 93 800), (mkRat 93 800), (mkRat 121 800), (mkRat 183 800)], coordinateRow135, coordinateRow136, coordinateRow142],
       ![coordinateRow139, coordinateRow140, ![131, -69, 131, -69, -69, -69, -69, -69, 131], coordinateRow120, coordinateRow39, coordinateRow51, coordinateRow38, coordinateRow44, coordinateRow52], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex37 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow147, coordinateRow148, coordinateRow149, coordinateRow150, coordinateRow151],
       ![coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow10, coordinateRow155, coordinateRow156, ![(mkRat 2000 13), (mkRat (-2000) 13), 0, (mkRat 2000 13), 0, (mkRat 2000 13), 0, 0, (mkRat (-2000) 13)], coordinateRow157, coordinateRow158], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex38 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow147, coordinateRow148, coordinateRow149, coordinateRow159, coordinateRow151],
       ![coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow10, coordinateRow155, coordinateRow156, coordinateRow160, coordinateRow161, coordinateRow162], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex39 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow147, coordinateRow148, coordinateRow163, coordinateRow150, coordinateRow151],
       ![coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow10, coordinateRow155, coordinateRow164, ![(mkRat (-2200) 13), (mkRat 2200 13), 0, (mkRat (-2200) 13), 0, (mkRat (-2200) 13), 0, 0, (mkRat 2200 13)], coordinateRow165, coordinateRow158], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex40 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow147, coordinateRow148, coordinateRow163, coordinateRow151, coordinateRow166],
       ![coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow10, coordinateRow155, coordinateRow164, coordinateRow167, coordinateRow168, coordinateRow169], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex41 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow147, coordinateRow148, coordinateRow159, coordinateRow170, coordinateRow166],
       ![coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow10, coordinateRow155, coordinateRow171, coordinateRow172, ![(mkRat 3400 13), (mkRat (-3400) 13), 0, (mkRat (-3400) 13), (mkRat (-3400) 13), 0, 0, 0, (mkRat 3400 13)], coordinateRow173], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex42 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow147, coordinateRow148, coordinateRow159, coordinateRow151, coordinateRow166],
       ![coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow10, coordinateRow155, coordinateRow171, coordinateRow161, coordinateRow174, coordinateRow169], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex43 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow147, coordinateRow175, coordinateRow149, coordinateRow150, coordinateRow151],
       ![coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow10, coordinateRow176, coordinateRow177, coordinateRow178, coordinateRow157, coordinateRow158], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex44 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow147, coordinateRow175, coordinateRow149, coordinateRow159, coordinateRow151],
       ![coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow10, coordinateRow176, coordinateRow177, coordinateRow179, coordinateRow161, coordinateRow162], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex45 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow147, coordinateRow175, coordinateRow159, coordinateRow180, coordinateRow151],
       ![coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow10, coordinateRow176, coordinateRow16, coordinateRow181, coordinateRow182, coordinateRow162], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex46 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow147, coordinateRow159, coordinateRow180, coordinateRow183, coordinateRow166],
       ![coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow10, coordinateRow184, coordinateRow181, ![0, (mkRat 3400 13), (mkRat (-3400) 13), (mkRat 3400 13), 0, (mkRat 3400 13), 0, 0, (mkRat (-3400) 13)], coordinateRow185, coordinateRow173], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex47 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow147, coordinateRow159, coordinateRow180, coordinateRow151, coordinateRow166],
       ![coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow10, coordinateRow184, coordinateRow181, coordinateRow182, coordinateRow174, coordinateRow169], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex48 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow147, coordinateRow159, coordinateRow170, coordinateRow183, coordinateRow166],
       ![coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow10, coordinateRow184, coordinateRow172, ![0, (mkRat (-3400) 13), (mkRat 3400 13), (mkRat (-3400) 13), 0, (mkRat (-3400) 13), 0, 0, (mkRat 3400 13)], coordinateRow186, coordinateRow173], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex49 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow175, coordinateRow187, coordinateRow149, coordinateRow150, coordinateRow151],
       ![coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow188, coordinateRow189, coordinateRow190, coordinateRow178, coordinateRow157, coordinateRow158], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex50 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow175, coordinateRow187, coordinateRow149, coordinateRow159, coordinateRow151],
       ![coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow188, coordinateRow189, coordinateRow190, coordinateRow179, coordinateRow161, coordinateRow162], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex51 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow175, coordinateRow187, coordinateRow191, coordinateRow159, coordinateRow151],
       ![coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow188, coordinateRow189, ![(mkRat (-1400) 13), 0, 0, 0, (mkRat 2800 13), 0, 0, 0, (mkRat (-1400) 13)], ![(mkRat 3200 13), 0, (mkRat (-3200) 13), 0, (mkRat (-3200) 13), (mkRat 3200 13), 0, 0, 0], coordinateRow181, coordinateRow162], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex52 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow175, coordinateRow191, coordinateRow159, coordinateRow180, coordinateRow151],
       ![coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow188, coordinateRow16, ![0, 0, (mkRat (-3200) 13), 0, (mkRat 3200 13), (mkRat 3200 13), 0, 0, (mkRat (-3200) 13)], coordinateRow181, ![(mkRat 3400 13), 0, 0, 0, (mkRat (-6800) 13), 0, 0, 0, (mkRat 3400 13)], coordinateRow162], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex53 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow191, coordinateRow159, coordinateRow180, coordinateRow183, coordinateRow166],
       ![coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow192, coordinateRow193, coordinateRow181, ![0, (mkRat 3400 13), 0, (mkRat 6800 13), 0, 0, 0, 0, (mkRat (-3400) 13)], coordinateRow185, coordinateRow173], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex54 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow191, coordinateRow159, coordinateRow180, coordinateRow151, coordinateRow166],
       ![coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow192, coordinateRow193, coordinateRow181, ![(mkRat 3400 13), 0, 0, (mkRat 3400 13), (mkRat (-3400) 13), 0, 0, 0, 0], coordinateRow174, coordinateRow169], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex55 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow191, coordinateRow159, coordinateRow170, coordinateRow183, coordinateRow166],
       ![coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow192, coordinateRow193, coordinateRow194, coordinateRow195, coordinateRow196, coordinateRow173], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex56 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow191, coordinateRow197, coordinateRow170, coordinateRow183, coordinateRow166],
       ![coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow192, coordinateRow198, coordinateRow199, coordinateRow200, coordinateRow196, coordinateRow173], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex57 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow148, coordinateRow201, coordinateRow163, coordinateRow150, coordinateRow151],
       ![coordinateRow152, coordinateRow202, coordinateRow154, coordinateRow10, coordinateRow164, coordinateRow203, ![0, (mkRat 2200 13), 0, 0, (mkRat (-2200) 13), (mkRat (-2200) 13), 0, 0, (mkRat 2200 13)], coordinateRow165, coordinateRow158], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex58 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow148, coordinateRow201, coordinateRow163, coordinateRow151, coordinateRow166],
       ![coordinateRow152, coordinateRow202, coordinateRow154, coordinateRow10, coordinateRow164, coordinateRow203, coordinateRow204, coordinateRow168, coordinateRow169], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex59 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow148, coordinateRow201, coordinateRow163, coordinateRow205, coordinateRow166],
       ![coordinateRow152, coordinateRow202, coordinateRow154, coordinateRow10, coordinateRow164, coordinateRow206, coordinateRow204, coordinateRow207, coordinateRow208], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex60 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow148, coordinateRow201, coordinateRow159, coordinateRow170, coordinateRow166],
       ![coordinateRow152, coordinateRow202, coordinateRow154, coordinateRow10, coordinateRow209, coordinateRow203, coordinateRow172, coordinateRow195, coordinateRow210], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex61 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow148, coordinateRow201, coordinateRow159, coordinateRow151, coordinateRow166],
       ![coordinateRow152, coordinateRow202, coordinateRow154, coordinateRow10, coordinateRow209, coordinateRow203, coordinateRow211, coordinateRow212, coordinateRow169], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex62 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow148, coordinateRow201, coordinateRow205, coordinateRow170, coordinateRow166],
       ![coordinateRow152, coordinateRow202, coordinateRow154, coordinateRow10, coordinateRow209, coordinateRow206, coordinateRow207, coordinateRow213, coordinateRow210], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex63 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow148, coordinateRow201, coordinateRow149, coordinateRow150, coordinateRow151],
       ![coordinateRow152, coordinateRow202, coordinateRow154, coordinateRow10, coordinateRow214, coordinateRow203, ![0, (mkRat (-2000) 13), 0, 0, (mkRat 2000 13), (mkRat 2000 13), 0, 0, (mkRat (-2000) 13)], coordinateRow215, coordinateRow158], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex64 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow148, coordinateRow201, coordinateRow149, coordinateRow159, coordinateRow151],
       ![coordinateRow152, coordinateRow202, coordinateRow154, coordinateRow10, coordinateRow214, coordinateRow203, coordinateRow160, coordinateRow211, coordinateRow216], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex65 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow201, coordinateRow191, coordinateRow159, coordinateRow170, coordinateRow166],
       ![coordinateRow152, coordinateRow202, coordinateRow154, coordinateRow192, coordinateRow203, coordinateRow193, coordinateRow194, coordinateRow195, coordinateRow210], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex66 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow201, coordinateRow191, coordinateRow159, coordinateRow151, coordinateRow166],
       ![coordinateRow152, coordinateRow202, coordinateRow154, coordinateRow192, coordinateRow203, coordinateRow193, coordinateRow181, coordinateRow212, coordinateRow169], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex67 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow201, coordinateRow191, coordinateRow197, coordinateRow170, coordinateRow166],
       ![coordinateRow152, coordinateRow202, coordinateRow154, coordinateRow192, coordinateRow203, coordinateRow198, coordinateRow199, coordinateRow200, coordinateRow210], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow201, coordinateRow205, coordinateRow197, coordinateRow170, coordinateRow166],
       ![coordinateRow152, coordinateRow202, coordinateRow154, coordinateRow192, coordinateRow206, coordinateRow207, coordinateRow217, coordinateRow200, coordinateRow210], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow201, coordinateRow187, coordinateRow149, coordinateRow150, coordinateRow151],
       ![coordinateRow152, coordinateRow202, coordinateRow154, coordinateRow188, coordinateRow203, coordinateRow190, coordinateRow178, coordinateRow215, coordinateRow158], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow201, coordinateRow187, coordinateRow149, coordinateRow159, coordinateRow151],
       ![coordinateRow152, coordinateRow202, coordinateRow154, coordinateRow188, coordinateRow203, coordinateRow190, ![0, 0, (mkRat 2000 13), (mkRat 2000 13), 0, (mkRat (-2000) 13), 0, 0, 0], coordinateRow211, coordinateRow216], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow201, coordinateRow187, coordinateRow191, coordinateRow159, coordinateRow151],
       ![coordinateRow152, coordinateRow202, coordinateRow154, coordinateRow188, coordinateRow203, coordinateRow218, coordinateRow193, coordinateRow181, coordinateRow216], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow219, coordinateRow147, coordinateRow148, coordinateRow163, coordinateRow166],
       ![coordinateRow152, coordinateRow220, coordinateRow154, coordinateRow10, coordinateRow221, coordinateRow155, coordinateRow164, coordinateRow167, coordinateRow208], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex73 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow219, coordinateRow147, coordinateRow148, coordinateRow170, coordinateRow166],
       ![coordinateRow152, coordinateRow220, coordinateRow154, coordinateRow10, coordinateRow221, coordinateRow155, coordinateRow171, ![(mkRat 3400 13), (mkRat (-3400) 13), 0, 0, (mkRat (-3400) 13), (mkRat 3400 13), 0, 0, 0], coordinateRow173], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow219, coordinateRow147, coordinateRow170, coordinateRow183, coordinateRow166],
       ![coordinateRow152, coordinateRow220, coordinateRow154, coordinateRow10, coordinateRow221, coordinateRow184, coordinateRow200, coordinateRow186, coordinateRow173], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow219, coordinateRow148, coordinateRow163, coordinateRow205, coordinateRow166],
       ![coordinateRow152, coordinateRow220, coordinateRow154, coordinateRow10, coordinateRow222, coordinateRow164, coordinateRow204, coordinateRow223, coordinateRow208], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow219, coordinateRow148, coordinateRow205, coordinateRow170, coordinateRow166],
       ![coordinateRow152, coordinateRow220, coordinateRow154, coordinateRow10, coordinateRow222, coordinateRow209, coordinateRow223, coordinateRow213, coordinateRow210], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex77 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow219, coordinateRow205, coordinateRow197, coordinateRow170, coordinateRow166],
       ![coordinateRow152, coordinateRow220, coordinateRow154, coordinateRow192, coordinateRow222, coordinateRow223, coordinateRow217, coordinateRow200, coordinateRow210], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex78 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow219, coordinateRow197, coordinateRow170, coordinateRow183, coordinateRow166],
       ![coordinateRow152, coordinateRow220, coordinateRow154, coordinateRow192, coordinateRow221, coordinateRow217, coordinateRow200, coordinateRow196, coordinateRow173], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex79 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow224, coordinateRow201, coordinateRow225, coordinateRow159, coordinateRow170],
       ![coordinateRow226, coordinateRow202, coordinateRow154, coordinateRow192, coordinateRow227, coordinateRow228, ![0, (mkRat (-4000) 13), (mkRat 4000 13), 0, (mkRat 4000 13), (mkRat (-4000) 13), 0, 0, 0], coordinateRow172, coordinateRow229], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex80 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow224, coordinateRow201, coordinateRow225, coordinateRow230, coordinateRow170],
       ![coordinateRow226, coordinateRow202, coordinateRow154, coordinateRow192, coordinateRow227, coordinateRow228, ![0, (mkRat (-4000) 13), (mkRat 4000 13), (mkRat 4000 13), (mkRat 4000 13), 0, 0, 0, (mkRat (-4000) 13)], coordinateRow231, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex81 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow224, coordinateRow201, coordinateRow205, coordinateRow230, coordinateRow170],
       ![coordinateRow226, coordinateRow202, coordinateRow154, coordinateRow192, coordinateRow227, ![(mkRat (-3000) 13), 0, (mkRat 3000 13), (mkRat 3000 13), (mkRat 3000 13), 0, 0, 0, (mkRat (-3000) 13)], ![0, 200, -200, -200, -200, 0, 0, 0, 200], coordinateRow232, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex82 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow224, coordinateRow201, coordinateRow191, coordinateRow159, coordinateRow170],
       ![coordinateRow226, coordinateRow202, coordinateRow154, coordinateRow192, coordinateRow233, coordinateRow228, coordinateRow234, ![0, (mkRat (-3800) 13), (mkRat 3800 13), (mkRat 3800 13), (mkRat 3800 13), 0, 0, 0, (mkRat (-3800) 13)], coordinateRow229], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex83 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow224, coordinateRow201, coordinateRow191, coordinateRow197, coordinateRow170],
       ![coordinateRow226, coordinateRow202, coordinateRow154, coordinateRow192, coordinateRow233, coordinateRow228, coordinateRow198, ![0, (mkRat 2800 13), (mkRat (-2800) 13), (mkRat (-2800) 13), (mkRat (-2800) 13), 0, 0, 0, (mkRat 2800 13)], coordinateRow200], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex84 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow224, coordinateRow201, coordinateRow205, coordinateRow197, coordinateRow170],
       ![coordinateRow226, coordinateRow202, coordinateRow154, coordinateRow192, coordinateRow233, ![(mkRat (-3000) 13), (mkRat 3000 13), 0, (mkRat 3000 13), 0, (mkRat 3000 13), 0, 0, (mkRat (-3000) 13)], coordinateRow207, coordinateRow235, coordinateRow200], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex85 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow224, coordinateRow205, coordinateRow236, coordinateRow230, coordinateRow170],
       ![coordinateRow226, coordinateRow202, coordinateRow154, coordinateRow192, coordinateRow237, coordinateRow35, ![(mkRat 3000 13), 0, (mkRat (-3000) 13), (mkRat (-3000) 13), (mkRat (-3000) 13), 0, 0, 0, (mkRat 3000 13)], coordinateRow232, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex86 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow224, coordinateRow205, coordinateRow236, coordinateRow197, coordinateRow170],
       ![coordinateRow226, coordinateRow202, coordinateRow154, coordinateRow192, coordinateRow237, coordinateRow35, ![(mkRat 3000 13), (mkRat (-3000) 13), 0, (mkRat (-3000) 13), 0, (mkRat (-3000) 13), 0, 0, (mkRat 3000 13)], coordinateRow235, coordinateRow200], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 87 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex87 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow148, coordinateRow201, coordinateRow225, coordinateRow159, coordinateRow170],
       ![coordinateRow226, coordinateRow202, coordinateRow154, coordinateRow10, coordinateRow209, coordinateRow228, coordinateRow238, coordinateRow172, coordinateRow229], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 88 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex88 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow148, coordinateRow201, coordinateRow225, coordinateRow230, coordinateRow170],
       ![coordinateRow226, coordinateRow202, coordinateRow154, coordinateRow10, coordinateRow209, coordinateRow228, ![0, (mkRat (-4000) 13), 0, 0, (mkRat 4000 13), (mkRat 4000 13), 0, 0, (mkRat (-4000) 13)], coordinateRow231, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 89 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex89 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow148, coordinateRow201, coordinateRow205, coordinateRow230, coordinateRow170],
       ![coordinateRow226, coordinateRow202, coordinateRow154, coordinateRow10, coordinateRow209, coordinateRow206, ![0, 200, 0, 0, -200, -200, 0, 0, 200], coordinateRow239, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 90 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex90 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow148, coordinateRow201, coordinateRow225, coordinateRow149, coordinateRow159],
       ![coordinateRow226, coordinateRow202, coordinateRow154, coordinateRow10, coordinateRow214, coordinateRow228, coordinateRow238, coordinateRow160, coordinateRow14], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 91 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex91 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow224, coordinateRow201, coordinateRow187, coordinateRow149, coordinateRow159],
       ![coordinateRow226, coordinateRow202, coordinateRow154, coordinateRow188, coordinateRow233, coordinateRow228, ![0, (mkRat 1400 13), (mkRat (-1400) 13), (mkRat 1400 13), 0, (mkRat 1400 13), 0, 0, (mkRat (-1400) 13)], ![0, (mkRat (-2000) 13), (mkRat 2000 13), 0, (mkRat 2000 13), (mkRat (-2000) 13), 0, 0, 0], coordinateRow14], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 92 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex92 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow224, coordinateRow201, coordinateRow187, coordinateRow191, coordinateRow159],
       ![coordinateRow226, coordinateRow202, coordinateRow154, coordinateRow188, coordinateRow233, coordinateRow228, coordinateRow218, coordinateRow234, coordinateRow181], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 93 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex93 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow224, coordinateRow201, coordinateRow225, coordinateRow149, coordinateRow159],
       ![coordinateRow226, coordinateRow202, coordinateRow154, coordinateRow188, ![0, 0, (mkRat (-3400) 13), 0, (mkRat 3400 13), (mkRat 3400 13), 0, 0, (mkRat (-3400) 13)], coordinateRow228, ![0, (mkRat (-4000) 13), (mkRat 4000 13), (mkRat (-4000) 13), 0, (mkRat (-4000) 13), 0, 0, (mkRat 4000 13)], coordinateRow160, coordinateRow14], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 94 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex94 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow219, coordinateRow205, coordinateRow236, coordinateRow230, coordinateRow170],
       ![coordinateRow226, coordinateRow220, coordinateRow154, coordinateRow192, coordinateRow222, coordinateRow35, ![0, 0, (mkRat (-3000) 13), (mkRat (-3000) 13), 0, (mkRat 3000 13), 0, 0, 0], coordinateRow232, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 95 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex95 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow219, coordinateRow205, coordinateRow236, coordinateRow197, coordinateRow170],
       ![coordinateRow226, coordinateRow220, coordinateRow154, coordinateRow192, coordinateRow222, coordinateRow35, ![0, (mkRat (-3000) 13), 0, (mkRat (-3000) 13), (mkRat 3000 13), 0, 0, 0, 0], coordinateRow235, coordinateRow200], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 96 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex96 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow143, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow219, coordinateRow148, coordinateRow205, coordinateRow230, coordinateRow170],
       ![coordinateRow226, coordinateRow220, coordinateRow154, coordinateRow10, coordinateRow222, coordinateRow209, coordinateRow35, coordinateRow239, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 97 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex97 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow253, coordinateRow254, coordinateRow255, coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow259, coordinateRow260, coordinateRow261],
       ![coordinateRow38, coordinateRow35, coordinateRow262, coordinateRow263, coordinateRow264, coordinateRow265, ![0, (mkRat (-700) 3), (mkRat 700 3), (mkRat (-1400) 3), 0, 0, 0, 0, (mkRat 700 3)], coordinateRow266, coordinateRow267], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 98 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex98 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow253, coordinateRow254, coordinateRow255, coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow259, coordinateRow261, coordinateRow268],
       ![coordinateRow38, coordinateRow35, coordinateRow262, coordinateRow263, coordinateRow264, coordinateRow265, ![(mkRat 917 3), 539, (mkRat 217 3), (mkRat 917 3), -161, -161, -161, -161, (mkRat 217 3)], coordinateRow269, coordinateRow270], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 99 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex99 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow253, coordinateRow254, coordinateRow255, coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow271, coordinateRow260, coordinateRow261],
       ![coordinateRow38, coordinateRow35, coordinateRow262, coordinateRow263, coordinateRow264, coordinateRow272, ![0, (mkRat 800 3), (mkRat (-800) 3), (mkRat 1600 3), 0, 0, 0, 0, (mkRat (-800) 3)], coordinateRow50, coordinateRow267], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 100 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex100 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow253, coordinateRow254, coordinateRow255, coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow261, coordinateRow273, coordinateRow268],
       ![coordinateRow38, coordinateRow35, coordinateRow262, coordinateRow263, coordinateRow264, ![393, 993, -207, 393, 393, -207, -207, -207, -207], coordinateRow269, ![(mkRat (-2489) 3), -1463, (mkRat (-589) 3), (mkRat (-2489) 3), 437, 437, 437, 437, (mkRat (-589) 3)], coordinateRow274], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 101 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex101 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow253, coordinateRow254, coordinateRow255, coordinateRow256, coordinateRow257, coordinateRow275, coordinateRow259, coordinateRow260, coordinateRow261],
       ![coordinateRow38, coordinateRow35, coordinateRow262, coordinateRow263, coordinateRow276, coordinateRow277, coordinateRow278, coordinateRow266, coordinateRow267], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 102 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex102 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow253, coordinateRow254, coordinateRow255, coordinateRow256, coordinateRow257, coordinateRow275, coordinateRow259, coordinateRow261, coordinateRow268],
       ![coordinateRow38, coordinateRow35, coordinateRow262, coordinateRow263, coordinateRow276, coordinateRow277, coordinateRow279, coordinateRow269, coordinateRow270], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 103 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex103 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow253, coordinateRow254, coordinateRow255, coordinateRow256, coordinateRow257, coordinateRow275, coordinateRow280, coordinateRow261, coordinateRow268],
       ![coordinateRow38, coordinateRow35, coordinateRow262, coordinateRow263, coordinateRow276, ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2)], coordinateRow281, coordinateRow269, coordinateRow42], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 104 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex104 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow253, coordinateRow254, coordinateRow255, coordinateRow256, coordinateRow257, coordinateRow280, coordinateRow261, coordinateRow273, coordinateRow268],
       ![coordinateRow38, coordinateRow35, coordinateRow262, coordinateRow263, ![(mkRat 1441 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2)], coordinateRow281, coordinateRow269, ![(mkRat (-2489) 6), (mkRat (-2489) 6), (mkRat (-2489) 6), (mkRat (-2489) 6), (mkRat 5111 6), (mkRat 437 2), (mkRat 437 2), (mkRat 437 2), (mkRat (-2489) 6)], coordinateRow274], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 105 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex105 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow253, coordinateRow254, coordinateRow255, coordinateRow256, coordinateRow282, coordinateRow257, coordinateRow258, coordinateRow259, coordinateRow260],
       ![coordinateRow38, coordinateRow35, coordinateRow262, coordinateRow283, coordinateRow284, coordinateRow264, ![(mkRat 393 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 993 2), (mkRat (-207) 2), (mkRat 993 2), (mkRat (-207) 2), (mkRat (-807) 2)], ![(mkRat (-917) 6), (mkRat (-917) 6), (mkRat 1883 6), (mkRat (-2317) 6), (mkRat 161 2), (mkRat 161 2), (mkRat (-2317) 6), (mkRat 161 2), (mkRat 1883 6)], coordinateRow285], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 106 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex106 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow253, coordinateRow254, coordinateRow255, coordinateRow256, coordinateRow282, coordinateRow257, coordinateRow258, coordinateRow271, coordinateRow260],
       ![coordinateRow38, coordinateRow35, coordinateRow262, coordinateRow283, coordinateRow284, coordinateRow264, coordinateRow272, ![(mkRat 524 3), (mkRat 524 3), (mkRat (-1076) 3), (mkRat 1324 3), -92, -92, (mkRat 1324 3), -92, (mkRat (-1076) 3)], coordinateRow50], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 107 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex107 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow253, coordinateRow254, coordinateRow255, coordinateRow256, coordinateRow282, coordinateRow257, coordinateRow275, coordinateRow259, coordinateRow260],
       ![coordinateRow38, coordinateRow35, coordinateRow262, coordinateRow283, coordinateRow284, ![(mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 3641 6), (mkRat (-253) 2), (mkRat 3641 6), (mkRat (-253) 2), (mkRat (-2959) 6)], ![(mkRat (-393) 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat 207 2), (mkRat (-993) 2), (mkRat 207 2), (mkRat (-993) 2), (mkRat 207 2), (mkRat 807 2)], coordinateRow278, coordinateRow285], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 108 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex108 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow253, coordinateRow254, coordinateRow255, coordinateRow256, coordinateRow282, coordinateRow286, coordinateRow275, coordinateRow259, coordinateRow260],
       ![coordinateRow38, coordinateRow35, coordinateRow262, coordinateRow283, ![0, 0, 0, 0, (mkRat 1600 3), 0, 0, 0, (mkRat (-800) 3)], coordinateRow287, coordinateRow122, coordinateRow278, coordinateRow285], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 109 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex109 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow253, coordinateRow254, coordinateRow255, coordinateRow288, coordinateRow256, coordinateRow275, coordinateRow259, coordinateRow260, coordinateRow261],
       ![coordinateRow38, coordinateRow35, coordinateRow289, coordinateRow290, coordinateRow263, coordinateRow122, coordinateRow278, coordinateRow266, coordinateRow267], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 110 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex110 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow253, coordinateRow254, coordinateRow255, coordinateRow288, coordinateRow256, coordinateRow275, coordinateRow259, coordinateRow261, coordinateRow268],
       ![coordinateRow38, coordinateRow35, coordinateRow289, coordinateRow290, coordinateRow263, coordinateRow122, coordinateRow279, coordinateRow269, coordinateRow270], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 111 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex111 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow253, coordinateRow254, coordinateRow255, coordinateRow288, coordinateRow256, coordinateRow275, coordinateRow280, coordinateRow261, coordinateRow268],
       ![coordinateRow38, coordinateRow35, coordinateRow289, coordinateRow290, coordinateRow263, coordinateRow291, coordinateRow281, coordinateRow269, coordinateRow42], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 112 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex112 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow253, coordinateRow254, coordinateRow255, coordinateRow288, coordinateRow256, coordinateRow286, coordinateRow275, coordinateRow259, coordinateRow260],
       ![coordinateRow38, coordinateRow35, coordinateRow289, coordinateRow290, coordinateRow283, coordinateRow292, coordinateRow122, coordinateRow278, coordinateRow285], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 113 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex113 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow253, coordinateRow254, coordinateRow293, coordinateRow288, coordinateRow256, coordinateRow275, coordinateRow259, coordinateRow260, coordinateRow261],
       ![coordinateRow47, coordinateRow35, coordinateRow48, coordinateRow294, coordinateRow263, coordinateRow122, coordinateRow278, coordinateRow266, coordinateRow267], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 114 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex114 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow253, coordinateRow254, coordinateRow293, coordinateRow288, coordinateRow256, coordinateRow275, coordinateRow259, coordinateRow261, coordinateRow268],
       ![coordinateRow47, coordinateRow35, coordinateRow48, coordinateRow294, coordinateRow263, coordinateRow122, coordinateRow279, coordinateRow269, coordinateRow270], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 115 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex115 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow253, coordinateRow254, coordinateRow293, coordinateRow288, coordinateRow256, coordinateRow275, coordinateRow280, coordinateRow261, coordinateRow268],
       ![coordinateRow47, coordinateRow35, coordinateRow48, coordinateRow294, coordinateRow263, coordinateRow291, coordinateRow281, coordinateRow269, coordinateRow42], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 116 in the 9-atom cover, part 45. -/
noncomputable def quadratureSimplex116 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow253, coordinateRow254, coordinateRow293, coordinateRow288, coordinateRow256, coordinateRow286, coordinateRow275, coordinateRow259, coordinateRow260],
       ![coordinateRow47, coordinateRow35, coordinateRow48, coordinateRow294, coordinateRow283, coordinateRow292, coordinateRow122, coordinateRow278, coordinateRow285], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 45, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, (mkRat 600 13))], [(3, (mkRat 1200 13))], [(8, (mkRat 1000 13))], [(4, (mkRat 2400 13))], [(7, (mkRat 1600 13))], [(6, (mkRat 3200 13))], [(1, (mkRat 1600 13))], [(11, (mkRat 2000 13))], [(0, (mkRat 3800 13))]]
/-- At leaf 1 of the 9-atom cover, part 45, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, (mkRat 600 13))], [(3, (mkRat 1200 13))], [(8, (mkRat 1000 13))], [(4, (mkRat 2400 13))], [(7, (mkRat 1600 13))], [(6, (mkRat 3200 13))], [(10, (mkRat 1600 13))], [(12, (mkRat 3800 13))], [(11, (mkRat 3400 13))]]
/-- At leaf 2 of the 9-atom cover, part 45, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, (mkRat 600 13))], [(3, (mkRat 1200 13))], [(8, (mkRat 1000 13))], [(2, (mkRat 2400 13))], [(7, (mkRat 1600 13))], [(6, (mkRat 3200 13))], [(10, (mkRat 1600 13))], [(12, (mkRat 2000 13))], [(0, (mkRat 3400 13))]]
/-- At leaf 3 of the 9-atom cover, part 45, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 600 13))], [(5, (mkRat 1200 13))], [(8, (mkRat 1000 13))], [(10, (mkRat 1600 13))], [(2, (mkRat 2400 13))], [(7, (mkRat 1600 13))], [(6, (mkRat 3200 13))], [(11, (mkRat 2000 13))], [(0, (mkRat 3400 13))]]
/-- At leaf 4 of the 9-atom cover, part 45, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, (mkRat 600 13))], [(5, (mkRat 1200 13))], [(8, (mkRat 1000 13))], [(10, (mkRat 1600 13))], [(12, (mkRat 12 13))], [(7, (mkRat 1600 13))], [(6, (mkRat 3200 13))], [(11, (mkRat 3800 13))], [(1, (mkRat 3400 13))]]
/-- At leaf 5 of the 9-atom cover, part 45, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(9, (mkRat 600 13))], [(5, (mkRat 1200 13))], [(8, (mkRat 1000 13))], [(4, (mkRat 1600 13))], [(7, (mkRat 1600 13))], [(6, (mkRat 3200 13))], [(12, (mkRat 15 13))], [(2, (mkRat 3800 13))], [(1, (mkRat 3400 13))]]
/-- At leaf 6 of the 9-atom cover, part 45, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, 300)], [(8, 200)], [(7, 100)], [(6, 200)], [(4, (mkRat 1100 3))], [(5, 300)], [(11, 600)], [(10, (mkRat 1600 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 7 of the 9-atom cover, part 45, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, 300)], [(8, 200)], [(7, 100)], [(6, 200)], [(2, (mkRat 1100 3))], [(5, 300)], [(11, 300)], [(3, (mkRat 1600 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 8 of the 9-atom cover, part 45, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, 300)], [(8, 200)], [(7, 100)], [(6, 200)], [(4, (mkRat 1100 3))], [(5, 300)], [(3, 600)], [(10, (mkRat 1900 3))], [(11, (mkRat 1700 3))]]
/-- At leaf 9 of the 9-atom cover, part 45, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, 300)], [(8, 200)], [(7, 100)], [(1, 200)], [(4, (mkRat 1100 3))], [(11, (mkRat 800 3))], [(5, 300)], [(3, 600)], [(0, (mkRat 1900 3))]]
/-- At leaf 10 of the 9-atom cover, part 45, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(7, 70)], [(10, 60)], [(2, 70)], [(9, 70)], [(11, 120)], [(8, 70)], [(3, 60)], [(13, 100)], [(12, 180)]]
/-- At leaf 11 of the 9-atom cover, part 45, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(7, 70)], [(10, 60)], [(2, 70)], [(9, 70)], [(11, 120)], [(8, 70)], [(14, (mkRat 3 10))], [(1, 180)], [(13, 140)]]
/-- At leaf 12 of the 9-atom cover, part 45, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(7, 70)], [(10, 60)], [(2, 70)], [(9, 70)], [(11, 120)], [(5, 70)], [(14, (mkRat 3 4))], [(1, 180)], [(3, 140)]]
/-- At leaf 13 of the 9-atom cover, part 45, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(7, 70)], [(10, 60)], [(2, 70)], [(9, 70)], [(4, 120)], [(8, 70)], [(3, 60)], [(14, 100)], [(12, 140)]]
/-- At leaf 14 of the 9-atom cover, part 45, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(7, 70)], [(10, 60)], [(2, 70)], [(9, 70)], [(4, 120)], [(8, 70)], [(13, (mkRat 3 10))], [(14, 100)], [(1, 140)]]
/-- At leaf 15 of the 9-atom cover, part 45, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(7, 70)], [(10, 60)], [(2, 70)], [(14, (mkRat 7 20))], [(4, 120)], [(13, (mkRat 11 20))], [(8, 70)], [(3, 100)], [(1, 140)]]
/-- At leaf 16 of the 9-atom cover, part 45, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(0, 70)], [(10, 60)], [(2, 70)], [(4, 120)], [(9, 110)], [(8, 70)], [(14, (mkRat 11 20))], [(3, 100)], [(1, 140)]]
/-- At leaf 17 of the 9-atom cover, part 45, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(7, 70)], [(10, 60)], [(6, 70)], [(9, 70)], [(8, 70)], [(3, 60)], [(13, 100)], [(4, 180)], [(11, 130)]]
/-- At leaf 18 of the 9-atom cover, part 45, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(7, 70)], [(10, 60)], [(6, 70)], [(9, 70)], [(8, 70)], [(12, (mkRat 3 10))], [(11, 90)], [(1, 180)], [(14, 140)]]
/-- At leaf 19 of the 9-atom cover, part 45, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(7, 70)], [(10, 60)], [(6, 70)], [(9, 70)], [(8, 70)], [(12, (mkRat 3 10))], [(13, 90)], [(4, 180)], [(14, 130)]]
/-- At leaf 20 of the 9-atom cover, part 45, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(7, 70)], [(10, 60)], [(6, 70)], [(9, 70)], [(5, 70)], [(12, (mkRat 1 2))], [(13, (mkRat 9 20))], [(1, 180)], [(14, 140)]]
/-- At leaf 21 of the 9-atom cover, part 45, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(7, 70)], [(10, 60)], [(6, 70)], [(9, 70)], [(5, 70)], [(12, (mkRat 1 2))], [(3, 90)], [(4, 180)], [(14, 130)]]
/-- At leaf 22 of the 9-atom cover, part 45, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(7, 70)], [(10, 60)], [(6, 70)], [(9, 70)], [(5, 70)], [(11, 100)], [(13, (mkRat 3 4))], [(1, 180)], [(3, 140)]]
/-- At leaf 23 of the 9-atom cover, part 45, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(6, (mkRat 800 3))], [(9, (mkRat 800 3))], [(8, 200)], [(7, 300)], [(10, 200)], [(11, (mkRat 3 2))], [(12, 2)], [(13, (mkRat 19 6))], [(0, (mkRat 1600 3))]]
/-- At leaf 24 of the 9-atom cover, part 45, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(6, (mkRat 800 3))], [(9, (mkRat 800 3))], [(8, 200)], [(7, 300)], [(10, 200)], [(11, (mkRat 3 2))], [(4, 400)], [(13, (mkRat 3 2))], [(1, (mkRat 1600 3))]]
/-- At leaf 25 of the 9-atom cover, part 45, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(6, (mkRat 800 3))], [(9, (mkRat 800 3))], [(8, 200)], [(7, 300)], [(10, 200)], [(2, 300)], [(12, (mkRat 8 3))], [(4, (mkRat 1900 3))], [(0, (mkRat 1600 3))]]
/-- At leaf 26 of the 9-atom cover, part 45, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(6, (mkRat 800 3))], [(9, (mkRat 800 3))], [(8, 200)], [(7, 300)], [(5, 200)], [(11, (mkRat 3 2))], [(2, 400)], [(12, (mkRat 19 6))], [(0, (mkRat 1600 3))]]
/-- At leaf 27 of the 9-atom cover, part 45, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(6, (mkRat 800 3))], [(9, (mkRat 800 3))], [(8, 200)], [(7, 300)], [(5, 200)], [(11, (mkRat 3 2))], [(13, 2)], [(12, (mkRat 3 2))], [(1, (mkRat 1600 3))]]
/-- At leaf 28 of the 9-atom cover, part 45, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(6, (mkRat 800 3))], [(9, (mkRat 800 3))], [(8, 200)], [(7, 300)], [(5, 200)], [(4, 300)], [(13, 1)], [(2, 300)], [(1, (mkRat 1600 3))]]
/-- At leaf 29 of the 9-atom cover, part 45, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(3, (mkRat 800 3))], [(10, (mkRat 1100 3))], [(9, (mkRat 800 3))], [(8, 200)], [(7, 300)], [(5, 300)], [(11, 2)], [(12, (mkRat 19 6))], [(0, (mkRat 1600 3))]]
/-- At leaf 30 of the 9-atom cover, part 45, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(3, (mkRat 800 3))], [(10, (mkRat 1100 3))], [(9, (mkRat 800 3))], [(8, 200)], [(7, 300)], [(5, 300)], [(4, 400)], [(12, (mkRat 3 2))], [(1, (mkRat 1600 3))]]
/-- At leaf 31 of the 9-atom cover, part 45, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(3, (mkRat 800 3))], [(10, (mkRat 1100 3))], [(9, (mkRat 800 3))], [(8, 200)], [(7, 300)], [(12, 3)], [(11, (mkRat 8 3))], [(4, (mkRat 1900 3))], [(0, (mkRat 1600 3))]]
/-- At leaf 32 of the 9-atom cover, part 45, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(3, (mkRat 800 3))], [(2, (mkRat 1100 3))], [(9, (mkRat 800 3))], [(8, 200)], [(7, 300)], [(12, 6)], [(5, (mkRat 1600 3))], [(4, (mkRat 1900 3))], [(0, (mkRat 1600 3))]]
/-- At leaf 33 of the 9-atom cover, part 45, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, 100)], [(8, 100)], [(5, 200)], [(7, 200)], [(6, 300)], [(4, (mkRat 1100 3))], [(11, 600)], [(10, (mkRat 1600 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 34 of the 9-atom cover, part 45, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, 100)], [(8, 100)], [(5, 200)], [(7, 200)], [(6, 300)], [(2, (mkRat 1100 3))], [(11, 300)], [(3, (mkRat 1600 3))], [(0, (mkRat 1700 3))]]
/-- At leaf 35 of the 9-atom cover, part 45, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, 100)], [(8, 100)], [(5, 200)], [(7, 200)], [(6, 300)], [(4, (mkRat 1100 3))], [(3, 600)], [(10, (mkRat 1900 3))], [(11, (mkRat 1700 3))]]
/-- At leaf 36 of the 9-atom cover, part 45, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, 100)], [(8, 100)], [(1, 200)], [(7, 200)], [(6, 300)], [(11, (mkRat 800 3))], [(4, (mkRat 1100 3))], [(3, 600)], [(0, (mkRat 1900 3))]]
/-- At leaf 37 of the 9-atom cover, part 45, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, (mkRat 1600 13))], [(8, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(12, (mkRat 1200 13))], [(16, (mkRat 1600 13))], [(15, (mkRat 2000 13))], [(14, 200)], [(0, (mkRat 4400 13))]]
/-- At leaf 38 of the 9-atom cover, part 45, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(9, (mkRat 1600 13))], [(8, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(17, (mkRat 1200 13))], [(16, (mkRat 1600 13))], [(6, (mkRat 2000 13))], [(14, 200)], [(0, (mkRat 4400 13))]]
/-- At leaf 39 of the 9-atom cover, part 45, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(9, (mkRat 1600 13))], [(8, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 1400 13))], [(6, (mkRat 2000 13))], [(14, 200)], [(0, (mkRat 4400 13))]]
/-- At leaf 40 of the 9-atom cover, part 45, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, (mkRat 1600 13))], [(8, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(12, (mkRat 1200 13))], [(6, (mkRat 1600 13))], [(15, (mkRat 2200 13))], [(16, 200)], [(0, (mkRat 4400 13))]]
/-- At leaf 41 of the 9-atom cover, part 45, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 1600 13))], [(8, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(12, (mkRat 1200 13))], [(6, (mkRat 1600 13))], [(14, (mkRat 2200 13))], [(17, (mkRat 4400 13))], [(16, (mkRat 4000 13))]]
/-- At leaf 42 of the 9-atom cover, part 45, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(9, (mkRat 1600 13))], [(4, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(17, (mkRat 1600 13))], [(12, (mkRat 1200 13))], [(6, (mkRat 1600 13))], [(14, (mkRat 2200 13))], [(0, (mkRat 4000 13))]]
/-- At leaf 43 of the 9-atom cover, part 45, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, (mkRat 1600 13))], [(8, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(12, (mkRat 1200 13))], [(16, (mkRat 1600 13))], [(15, (mkRat 2000 13))], [(14, (mkRat 3800 13))], [(2, (mkRat 4400 13))]]
/-- At leaf 44 of the 9-atom cover, part 45, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(9, (mkRat 1600 13))], [(8, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(17, (mkRat 1200 13))], [(16, (mkRat 1600 13))], [(13, (mkRat 2000 13))], [(14, (mkRat 3800 13))], [(2, (mkRat 4400 13))]]
/-- At leaf 45 of the 9-atom cover, part 45, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(9, (mkRat 1600 13))], [(8, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 1400 13))], [(13, (mkRat 2000 13))], [(14, (mkRat 3800 13))], [(2, (mkRat 4400 13))]]
/-- At leaf 46 of the 9-atom cover, part 45, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, (mkRat 1600 13))], [(8, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(12, (mkRat 1200 13))], [(13, (mkRat 1600 13))], [(16, (mkRat 3800 13))], [(17, (mkRat 3400 13))], [(2, (mkRat 4000 13))]]
/-- At leaf 47 of the 9-atom cover, part 45, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(9, (mkRat 1600 13))], [(8, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(12, (mkRat 1200 13))], [(13, (mkRat 1600 13))], [(14, (mkRat 3800 13))], [(17, (mkRat 4400 13))], [(15, (mkRat 4000 13))]]
/-- At leaf 48 of the 9-atom cover, part 45, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(9, (mkRat 1600 13))], [(4, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(16, (mkRat 1600 13))], [(12, (mkRat 1200 13))], [(13, (mkRat 1600 13))], [(14, (mkRat 3400 13))], [(2, (mkRat 4000 13))]]
/-- At leaf 49 of the 9-atom cover, part 45, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(9, (mkRat 1600 13))], [(8, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(15, (mkRat 1200 13))], [(6, (mkRat 3800 13))], [(17, (mkRat 3400 13))], [(14, (mkRat 3000 13))], [(2, (mkRat 4000 13))]]
/-- At leaf 50 of the 9-atom cover, part 45, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(9, (mkRat 1600 13))], [(8, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(15, (mkRat 1200 13))], [(16, (mkRat 3800 13))], [(17, (mkRat 3400 13))], [(13, (mkRat 3000 13))], [(2, (mkRat 4000 13))]]
/-- At leaf 51 of the 9-atom cover, part 45, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(9, (mkRat 1600 13))], [(4, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(16, (mkRat 1600 13))], [(15, (mkRat 1200 13))], [(6, (mkRat 3400 13))], [(13, (mkRat 3000 13))], [(2, (mkRat 4000 13))]]
/-- At leaf 52 of the 9-atom cover, part 45, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(9, (mkRat 1600 13))], [(8, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(15, (mkRat 3200 13))], [(6, (mkRat 3800 13))], [(17, (mkRat 3400 13))], [(14, (mkRat 3000 13))], [(2, (mkRat 4000 13))]]
/-- At leaf 53 of the 9-atom cover, part 45, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(9, (mkRat 1600 13))], [(8, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(15, (mkRat 3200 13))], [(16, (mkRat 3800 13))], [(17, (mkRat 3400 13))], [(12, (mkRat 3000 13))], [(2, (mkRat 4000 13))]]
/-- At leaf 54 of the 9-atom cover, part 45, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(9, (mkRat 1600 13))], [(8, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(17, (mkRat 3200 13))], [(16, (mkRat 2800 13))], [(6, (mkRat 3400 13))], [(12, (mkRat 3000 13))], [(2, (mkRat 4000 13))]]
/-- At leaf 55 of the 9-atom cover, part 45, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(9, (mkRat 1600 13))], [(4, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(17, (mkRat 1600 13))], [(15, (mkRat 2800 13))], [(6, (mkRat 3400 13))], [(12, (mkRat 3000 13))], [(2, (mkRat 4000 13))]]
/-- At leaf 56 of the 9-atom cover, part 45, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(9, (mkRat 1600 13))], [(8, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(16, (mkRat 1200 13))], [(15, (mkRat 1600 13))], [(6, (mkRat 3800 13))], [(13, (mkRat 3400 13))], [(2, (mkRat 4400 13))]]
/-- At leaf 57 of the 9-atom cover, part 45, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(9, (mkRat 1600 13))], [(8, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 1400 13))], [(13, (mkRat 3200 13))], [(6, (mkRat 3800 13))], [(2, (mkRat 4400 13))]]
/-- At leaf 58 of the 9-atom cover, part 45, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(9, (mkRat 1600 13))], [(8, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(15, (mkRat 1600 13))], [(16, (mkRat 3200 13))], [(6, (mkRat 3800 13))], [(17, (mkRat 3400 13))], [(2, (mkRat 4400 13))]]
/-- At leaf 59 of the 9-atom cover, part 45, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(9, (mkRat 1600 13))], [(8, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(16, (mkRat 1200 13))], [(6, (mkRat 3800 13))], [(13, (mkRat 3400 13))], [(14, (mkRat 4400 13))], [(15, (mkRat 4000 13))]]
/-- At leaf 60 of the 9-atom cover, part 45, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(9, (mkRat 1600 13))], [(8, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(16, (mkRat 3200 13))], [(6, (mkRat 3800 13))], [(12, (mkRat 3400 13))], [(14, (mkRat 4400 13))], [(15, (mkRat 4000 13))]]
/-- At leaf 61 of the 9-atom cover, part 45, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(9, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(6, (mkRat 1600 13))], [(12, (mkRat 3000 13))], [(17, (mkRat 2200 13))], [(15, 200)], [(0, (mkRat 4400 13))]]
/-- At leaf 62 of the 9-atom cover, part 45, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(9, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(16, (mkRat 1600 13))], [(12, (mkRat 3000 13))], [(17, (mkRat 2000 13))], [(18, 200)], [(0, (mkRat 4400 13))]]
/-- At leaf 63 of the 9-atom cover, part 45, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(9, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(16, (mkRat 1600 13))], [(12, (mkRat 3000 13))], [(15, (mkRat 2000 13))], [(18, (mkRat 3800 13))], [(13, (mkRat 4400 13))]]
/-- At leaf 64 of the 9-atom cover, part 45, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(9, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(12, (mkRat 3000 13))], [(16, (mkRat 1400 13))], [(6, (mkRat 2000 13))], [(18, 200)], [(0, (mkRat 4400 13))]]
/-- At leaf 65 of the 9-atom cover, part 45, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(9, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(12, (mkRat 3000 13))], [(16, (mkRat 1400 13))], [(17, (mkRat 2000 13))], [(18, (mkRat 3800 13))], [(13, (mkRat 4400 13))]]
/-- At leaf 66 of the 9-atom cover, part 45, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(9, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(12, (mkRat 3000 13))], [(15, (mkRat 1400 13))], [(17, (mkRat 3200 13))], [(6, (mkRat 3800 13))], [(13, (mkRat 4400 13))]]
/-- At leaf 67 of the 9-atom cover, part 45, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(9, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(6, (mkRat 1600 13))], [(12, (mkRat 3000 13))], [(18, (mkRat 2200 13))], [(16, (mkRat 4400 13))], [(15, (mkRat 4000 13))]]
/-- At leaf 68 of the 9-atom cover, part 45, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(9, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(17, (mkRat 1600 13))], [(12, (mkRat 3000 13))], [(18, (mkRat 3800 13))], [(14, (mkRat 4400 13))], [(15, (mkRat 4000 13))]]
/-- At leaf 69 of the 9-atom cover, part 45, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(9, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(12, (mkRat 3000 13))], [(17, (mkRat 3200 13))], [(6, (mkRat 3800 13))], [(14, (mkRat 4400 13))], [(15, (mkRat 4000 13))]]
/-- At leaf 70 of the 9-atom cover, part 45, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(9, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(6, (mkRat 1600 13))], [(17, (mkRat 3000 13))], [(14, (mkRat 2200 13)), (16, (mkRat 2200 13))], [(16, 200)], [(0, (mkRat 4000 13))]]
/-- At leaf 71 of the 9-atom cover, part 45, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(9, (mkRat 1600 13))], [(4, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(17, (mkRat 1600 13))], [(6, (mkRat 1600 13))], [(14, (mkRat 2200 13)), (16, (mkRat 2200 13))], [(12, 200)], [(0, (mkRat 4000 13))]]
/-- At leaf 72 of the 9-atom cover, part 45, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(9, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(6, (mkRat 1600 13))], [(17, (mkRat 3000 13))], [(16, (mkRat 2200 13))], [(14, 200), (16, 200)], [(0, (mkRat 4000 13))]]
/-- At leaf 73 of the 9-atom cover, part 45, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(9, (mkRat 1600 13))], [(4, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(17, (mkRat 1600 13))], [(6, (mkRat 1600 13))], [(16, (mkRat 2200 13))], [(12, 200)], [(0, (mkRat 4000 13))]]
/-- At leaf 74 of the 9-atom cover, part 45, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(9, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(15, (mkRat 1600 13))], [(12, (mkRat 3000 13))], [(17, (mkRat 3800 13))], [(14, (mkRat 3400 13))], [(13, (mkRat 4000 13))]]
/-- At leaf 75 of the 9-atom cover, part 45, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(9, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(15, (mkRat 1600 13))], [(18, (mkRat 3000 13))], [(17, 200)], [(16, (mkRat 3400 13))], [(13, (mkRat 4000 13))]]
/-- At leaf 76 of the 9-atom cover, part 45, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(9, (mkRat 1600 13))], [(4, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(18, (mkRat 1600 13))], [(15, (mkRat 1600 13))], [(12, 200)], [(16, (mkRat 3400 13))], [(13, (mkRat 4000 13))]]
/-- At leaf 77 of the 9-atom cover, part 45, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf77 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(9, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(12, (mkRat 3000 13))], [(15, (mkRat 3200 13))], [(17, (mkRat 3800 13))], [(14, (mkRat 3400 13))], [(13, (mkRat 4000 13))]]
/-- At leaf 78 of the 9-atom cover, part 45, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf78 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(9, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(12, (mkRat 3000 13))], [(16, (mkRat 3200 13))], [(17, (mkRat 2800 13))], [(6, (mkRat 3400 13))], [(13, (mkRat 4000 13))]]
/-- At leaf 79 of the 9-atom cover, part 45, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf79 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(9, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(17, (mkRat 3000 13))], [(16, 200)], [(15, (mkRat 2800 13))], [(6, (mkRat 3400 13))], [(13, (mkRat 4000 13))]]
/-- At leaf 80 of the 9-atom cover, part 45, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf80 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(9, (mkRat 1600 13))], [(4, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(17, (mkRat 1600 13))], [(12, 200)], [(15, (mkRat 2800 13))], [(6, (mkRat 3400 13))], [(13, (mkRat 4000 13))]]
/-- At leaf 81 of the 9-atom cover, part 45, these witnesses imply membership in simplex 54 from the active inequalities. -/
noncomputable def coverLeaf81 : CubeRootPolytopeCutTree 8 :=
  .simplex 54 ![[(1, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(13, (mkRat 3400 13))], [(2, (mkRat 3000 13))], [(16, (mkRat 1400 13))], [(17, (mkRat 2000 13))], [(0, (mkRat 3800 13))]]
/-- At leaf 82 of the 9-atom cover, part 45, these witnesses imply membership in simplex 55 from the active inequalities. -/
noncomputable def coverLeaf82 : CubeRootPolytopeCutTree 8 :=
  .simplex 55 ![[(1, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(13, (mkRat 3400 13))], [(2, (mkRat 3000 13))], [(15, (mkRat 1400 13))], [(17, (mkRat 3200 13))], [(6, (mkRat 3800 13))]]
/-- At leaf 83 of the 9-atom cover, part 45, these witnesses imply membership in simplex 53 from the active inequalities. -/
noncomputable def coverLeaf83 : CubeRootPolytopeCutTree 8 :=
  .simplex 53 ![[(1, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(17, (mkRat 1600 13))], [(2, (mkRat 3000 13))], [(13, (mkRat 4000 13))], [(15, (mkRat 2000 13))], [(0, (mkRat 3800 13))]]
/-- At leaf 84 of the 9-atom cover, part 45, these witnesses imply membership in simplex 56 from the active inequalities. -/
noncomputable def coverLeaf84 : CubeRootPolytopeCutTree 8 :=
  .simplex 56 ![[(1, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(3, (mkRat 1000 13))], [(17, (mkRat 3400 13))], [(2, (mkRat 3000 13))], [(16, (mkRat 4000 13))], [(15, (mkRat 2000 13))], [(0, (mkRat 3800 13))]]
/-- At leaf 85 of the 9-atom cover, part 45, these witnesses imply membership in simplex 50 from the active inequalities. -/
noncomputable def coverLeaf85 : CubeRootPolytopeCutTree 8 :=
  .simplex 50 ![[(1, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(17, (mkRat 1600 13))], [(2, (mkRat 3000 13))], [(13, (mkRat 4000 13))], [(14, (mkRat 3800 13))], [(15, (mkRat 3400 13))]]
/-- At leaf 86 of the 9-atom cover, part 45, these witnesses imply membership in simplex 42 from the active inequalities. -/
noncomputable def coverLeaf86 : CubeRootPolytopeCutTree 8 :=
  .simplex 42 ![[(1, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(17, (mkRat 3400 13))], [(2, (mkRat 3000 13))], [(16, (mkRat 4000 13))], [(14, (mkRat 3800 13))], [(15, (mkRat 3400 13))]]
/-- At leaf 87 of the 9-atom cover, part 45, these witnesses imply membership in simplex 45 from the active inequalities. -/
noncomputable def coverLeaf87 : CubeRootPolytopeCutTree 8 :=
  .simplex 45 ![[(1, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(13, (mkRat 3400 13))], [(2, (mkRat 3000 13))], [(16, (mkRat 3200 13))], [(17, (mkRat 3800 13))], [(15, (mkRat 3400 13))]]
/-- At leaf 88 of the 9-atom cover, part 45, these witnesses imply membership in simplex 46 from the active inequalities. -/
noncomputable def coverLeaf88 : CubeRootPolytopeCutTree 8 :=
  .simplex 46 ![[(1, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(13, (mkRat 3400 13))], [(2, (mkRat 3000 13))], [(14, (mkRat 3200 13))], [(17, (mkRat 2800 13))], [(6, (mkRat 3400 13))]]
/-- At leaf 89 of the 9-atom cover, part 45, these witnesses imply membership in simplex 52 from the active inequalities. -/
noncomputable def coverLeaf89 : CubeRootPolytopeCutTree 8 :=
  .simplex 52 ![[(1, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(16, (mkRat 1600 13))], [(18, (mkRat 3000 13))], [(17, 200)], [(13, (mkRat 3600 13))], [(0, (mkRat 3400 13))]]
/-- At leaf 90 of the 9-atom cover, part 45, these witnesses imply membership in simplex 59 from the active inequalities. -/
noncomputable def coverLeaf90 : CubeRootPolytopeCutTree 8 :=
  .simplex 59 ![[(1, (mkRat 1600 13))], [(4, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(18, (mkRat 1600 13))], [(16, (mkRat 1600 13))], [(2, 200)], [(13, (mkRat 3600 13))], [(0, (mkRat 3400 13))]]
/-- At leaf 91 of the 9-atom cover, part 45, these witnesses imply membership in simplex 51 from the active inequalities. -/
noncomputable def coverLeaf91 : CubeRootPolytopeCutTree 8 :=
  .simplex 51 ![[(1, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(16, (mkRat 1600 13))], [(2, (mkRat 3000 13))], [(17, (mkRat 4000 13))], [(14, (mkRat 3600 13))], [(0, (mkRat 3400 13))]]
/-- At leaf 92 of the 9-atom cover, part 45, these witnesses imply membership in simplex 43 from the active inequalities. -/
noncomputable def coverLeaf92 : CubeRootPolytopeCutTree 8 :=
  .simplex 43 ![[(1, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(16, (mkRat 3400 13))], [(2, (mkRat 3000 13))], [(18, (mkRat 4000 13))], [(14, (mkRat 3600 13))], [(0, (mkRat 3400 13))]]
/-- At leaf 93 of the 9-atom cover, part 45, these witnesses imply membership in simplex 44 from the active inequalities. -/
noncomputable def coverLeaf93 : CubeRootPolytopeCutTree 8 :=
  .simplex 44 ![[(1, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(16, (mkRat 3400 13))], [(15, (mkRat 3000 13))], [(18, 200)], [(17, (mkRat 3600 13))], [(0, (mkRat 3400 13))]]
/-- At leaf 94 of the 9-atom cover, part 45, these witnesses imply membership in simplex 47 from the active inequalities. -/
noncomputable def coverLeaf94 : CubeRootPolytopeCutTree 8 :=
  .simplex 47 ![[(1, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(13, (mkRat 3400 13))], [(15, (mkRat 3000 13)), (17, (mkRat 3000 13))], [(14, 200)], [(17, (mkRat 2800 13))], [(6, (mkRat 3400 13))]]
/-- At leaf 95 of the 9-atom cover, part 45, these witnesses imply membership in simplex 48 from the active inequalities. -/
noncomputable def coverLeaf95 : CubeRootPolytopeCutTree 8 :=
  .simplex 48 ![[(1, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(16, (mkRat 3400 13))], [(2, 200)], [(15, (mkRat 3000 13))], [(17, (mkRat 3600 13))], [(0, (mkRat 3400 13))]]
/-- At leaf 96 of the 9-atom cover, part 45, these witnesses imply membership in simplex 47 from the active inequalities. -/
noncomputable def coverLeaf96 : CubeRootPolytopeCutTree 8 :=
  .simplex 47 ![[(1, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(13, (mkRat 3400 13))], [(18, (mkRat 3000 13))], [(14, 200)], [(17, (mkRat 2800 13))], [(6, (mkRat 3400 13))]]
/-- At leaf 97 of the 9-atom cover, part 45, these witnesses imply membership in simplex 49 from the active inequalities. -/
noncomputable def coverLeaf97 : CubeRootPolytopeCutTree 8 :=
  .simplex 49 ![[(1, (mkRat 1600 13))], [(5, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(16, (mkRat 3400 13))], [(2, 200)], [(18, (mkRat 3000 13))], [(17, (mkRat 2800 13))], [(6, (mkRat 3400 13))]]
/-- At leaf 98 of the 9-atom cover, part 45, these witnesses imply membership in simplex 59 from the active inequalities. -/
noncomputable def coverLeaf98 : CubeRootPolytopeCutTree 8 :=
  .simplex 59 ![[(1, (mkRat 1600 13))], [(4, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(7, (mkRat 1000 13))], [(16, (mkRat 1600 13))], [(17, (mkRat 1600 13))], [(2, 200)], [(13, (mkRat 3600 13))], [(0, (mkRat 3400 13))]]
/-- At leaf 99 of the 9-atom cover, part 45, these witnesses imply membership in simplex 57 from the active inequalities. -/
noncomputable def coverLeaf99 : CubeRootPolytopeCutTree 8 :=
  .simplex 57 ![[(1, (mkRat 1600 13))], [(4, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(16, (mkRat 1600 13))], [(2, 200)], [(17, (mkRat 3000 13))], [(18, (mkRat 3600 13))], [(0, (mkRat 3400 13))]]
/-- At leaf 100 of the 9-atom cover, part 45, these witnesses imply membership in simplex 58 from the active inequalities. -/
noncomputable def coverLeaf100 : CubeRootPolytopeCutTree 8 :=
  .simplex 58 ![[(1, (mkRat 1600 13))], [(4, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(10, (mkRat 1000 13))], [(16, (mkRat 1600 13))], [(2, 200)], [(13, (mkRat 3000 13))], [(18, (mkRat 2800 13))], [(6, (mkRat 3400 13))]]
/-- At leaf 101 of the 9-atom cover, part 45, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf101 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, (mkRat 1100 3))], [(10, 200)], [(8, 300)], [(7, 300)], [(5, (mkRat 1100 3))], [(13, 300)], [(14, (mkRat 700 3))], [(11, 1)], [(12, (mkRat 3 2))]]
/-- At leaf 102 of the 9-atom cover, part 45, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf102 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, (mkRat 1100 3))], [(10, 200)], [(8, 300)], [(7, 300)], [(5, (mkRat 1100 3))], [(1, 600)], [(14, (mkRat 800 3))], [(2, 200)], [(12, (mkRat 3 2))]]
/-- At leaf 103 of the 9-atom cover, part 45, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf103 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, (mkRat 1100 3))], [(10, 200)], [(8, 300)], [(7, 300)], [(14, (mkRat 1100 3))], [(13, 300)], [(1, (mkRat 1400 3))], [(11, 1)], [(12, (mkRat 3 2))]]
/-- At leaf 104 of the 9-atom cover, part 45, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf104 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(9, (mkRat 1100 3))], [(10, 200)], [(15, 300)], [(14, (mkRat 700 3))], [(7, 300)], [(5, 300)], [(1, (mkRat 1400 3))], [(11, 1)], [(12, (mkRat 3 2))]]
/-- At leaf 105 of the 9-atom cover, part 45, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf105 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(3, (mkRat 1100 3))], [(10, 200)], [(15, 300)], [(8, (mkRat 700 3))], [(7, 300)], [(5, 300)], [(1, (mkRat 1400 3))], [(11, 1)], [(12, (mkRat 3 2))]]
/-- At leaf 106 of the 9-atom cover, part 45, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf106 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(9, (mkRat 1100 3))], [(10, 200)], [(8, 300)], [(0, 300)], [(12, (mkRat 4 3))], [(5, (mkRat 1100 3))], [(14, (mkRat 3 2))], [(15, (mkRat 7 6))], [(4, 400)]]
/-- At leaf 107 of the 9-atom cover, part 45, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf107 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(9, (mkRat 1100 3))], [(10, 200)], [(8, 300)], [(0, 300)], [(12, (mkRat 4 3))], [(5, (mkRat 1100 3))], [(1, 600)], [(15, (mkRat 4 3))], [(2, 200)]]
/-- At leaf 108 of the 9-atom cover, part 45, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf108 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(9, (mkRat 1100 3))], [(10, 200)], [(8, 300)], [(0, 300)], [(12, (mkRat 4 3))], [(13, (mkRat 11 6))], [(14, (mkRat 3 2))], [(1, (mkRat 1400 3))], [(4, 400)]]
/-- At leaf 109 of the 9-atom cover, part 45, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf109 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(9, (mkRat 1100 3))], [(10, 200)], [(8, 300)], [(0, 300)], [(14, (mkRat 800 3))], [(13, 1)], [(5, 300)], [(1, (mkRat 1400 3))], [(4, 400)]]
/-- At leaf 110 of the 9-atom cover, part 45, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf110 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(9, (mkRat 1100 3))], [(10, 200)], [(15, 300)], [(14, (mkRat 700 3))], [(0, 300)], [(12, 1)], [(5, 300)], [(1, (mkRat 1400 3))], [(4, 400)]]
/-- At leaf 111 of the 9-atom cover, part 45, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf111 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(3, (mkRat 1100 3))], [(10, 200)], [(15, 300)], [(8, (mkRat 700 3))], [(0, 300)], [(12, 1)], [(5, 300)], [(1, (mkRat 1400 3))], [(4, 400)]]
/-- At leaf 112 of the 9-atom cover, part 45, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf112 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, (mkRat 1100 3))], [(10, 200)], [(8, 300)], [(7, 300)], [(5, (mkRat 1100 3))], [(13, 300)], [(14, (mkRat 7 3))], [(4, 600)], [(11, (mkRat 17 6))]]
/-- At leaf 113 of the 9-atom cover, part 45, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf113 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 1100 3))], [(10, 200)], [(8, 300)], [(7, 300)], [(5, (mkRat 1100 3))], [(12, 3)], [(4, 600)], [(14, (mkRat 19 3))], [(2, (mkRat 1700 3))]]
/-- At leaf 114 of the 9-atom cover, part 45, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf114 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(9, (mkRat 1100 3))], [(10, 200)], [(8, 300)], [(7, 300)], [(14, (mkRat 1100 3))], [(13, 300)], [(12, (mkRat 7 3))], [(4, 600)], [(11, (mkRat 17 6))]]

end LeanGoldbach.CubeRootNinePolytopePart45
