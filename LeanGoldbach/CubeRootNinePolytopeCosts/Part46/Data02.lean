/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part46.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart46

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow158, coordinateRow103, coordinateRow104, coordinateRow133, coordinateRow119, coordinateRow123],
       ![coordinateRow109, coordinateRow110, coordinateRow159, coordinateRow160, coordinateRow112, ![-300, 300, 0, -900, 300, -300, -300, 600, 300], ![(mkRat 1441 6), (mkRat (-2959) 6), (mkRat (-253) 2), (mkRat 1947 2), (mkRat (-2959) 6), (mkRat 1441 6), (mkRat 3641 6), (mkRat (-5159) 6), (mkRat (-253) 2)], coordinateRow138, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow158, coordinateRow103, coordinateRow133, coordinateRow148, coordinateRow119, coordinateRow123],
       ![coordinateRow109, coordinateRow110, coordinateRow159, coordinateRow160, ![(mkRat (-807) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-1407) 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat (-207) 2), (mkRat 993 2), (mkRat 393 2)], coordinateRow156, ![(mkRat 1100 3), (mkRat (-1100) 3), 0, 1100, (mkRat (-1100) 3), (mkRat 1100 3), (mkRat 1100 3), (mkRat (-2200) 3), (mkRat (-1100) 3)], coordinateRow138, coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow158, coordinateRow133, coordinateRow148, coordinateRow119, coordinateRow162, coordinateRow123],
       ![coordinateRow109, coordinateRow110, coordinateRow159, ![131, 131, 131, -69, 131, -269, -69, -69, 131], coordinateRow156, coordinateRow163, coordinateRow138, ![(mkRat 1076 3), (mkRat (-524) 3), (mkRat (-524) 3), (mkRat 1876 3), (mkRat (-524) 3), (mkRat 1076 3), 92, (mkRat (-1324) 3), (mkRat (-524) 3)], coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex73 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow164, coordinateRow103, coordinateRow104, coordinateRow105, coordinateRow106, coordinateRow128],
       ![coordinateRow109, coordinateRow110, coordinateRow165, coordinateRow166, coordinateRow112, coordinateRow124, coordinateRow125, coordinateRow129, ![500, 0, 0, 500, 0, 0, -500, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow164, coordinateRow103, coordinateRow104, coordinateRow105, coordinateRow106, coordinateRow117],
       ![coordinateRow109, coordinateRow110, coordinateRow165, coordinateRow166, coordinateRow112, coordinateRow113, coordinateRow114, coordinateRow118, ![(mkRat (-2000) 3), 0, 0, (mkRat (-2000) 3), 0, 0, (mkRat 2000 3), 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow164, coordinateRow103, coordinateRow104, coordinateRow106, coordinateRow144, coordinateRow117],
       ![coordinateRow109, coordinateRow110, coordinateRow165, coordinateRow166, coordinateRow140, coordinateRow113, coordinateRow118, ![-500, 0, 0, 0, -500, 0, 500, 0, 0], coordinateRow145], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow102, coordinateRow164, coordinateRow158, coordinateRow103, coordinateRow104, coordinateRow105, coordinateRow128],
       ![coordinateRow109, coordinateRow110, coordinateRow165, ![(mkRat (-393) 2), (mkRat 807 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2), (mkRat 207 2)], coordinateRow160, coordinateRow112, coordinateRow124, coordinateRow125, ![0, 0, 0, 0, 0, 0, -500, 500, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex77 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow167, coordinateRow102, coordinateRow133, coordinateRow139, coordinateRow148, coordinateRow119, coordinateRow107],
       ![coordinateRow109, coordinateRow168, coordinateRow169, coordinateRow111, coordinateRow150, coordinateRow151, coordinateRow170, coordinateRow138, coordinateRow122], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex78 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow167, coordinateRow102, coordinateRow133, coordinateRow139, coordinateRow119, coordinateRow107, coordinateRow108],
       ![coordinateRow109, coordinateRow168, coordinateRow169, coordinateRow111, coordinateRow150, coordinateRow171, coordinateRow172, coordinateRow122, coordinateRow173], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex79 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow167, coordinateRow102, coordinateRow133, coordinateRow148, coordinateRow119, coordinateRow107, coordinateRow123],
       ![coordinateRow109, coordinateRow168, coordinateRow169, coordinateRow111, coordinateRow156, coordinateRow163, coordinateRow138, coordinateRow132, coordinateRow127], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex80 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow167, coordinateRow102, coordinateRow133, coordinateRow148, coordinateRow119, coordinateRow162, coordinateRow123],
       ![coordinateRow109, coordinateRow168, coordinateRow169, coordinateRow159, coordinateRow156, coordinateRow163, coordinateRow138, ![(mkRat 1600 3), 0, 0, (mkRat 1600 3), 0, 0, 0, (mkRat (-1600) 3), 0], coordinateRow161], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex81 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow103, coordinateRow104, coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow108],
       ![coordinateRow87, coordinateRow110, coordinateRow175, coordinateRow112, coordinateRow113, coordinateRow114, coordinateRow115, ![(mkRat 2317 3), -161, -161, 1239, (mkRat 917 3), (mkRat 917 3), (mkRat (-3283) 3), -161, -161], coordinateRow116], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex82 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow103, coordinateRow104, coordinateRow105, coordinateRow106, coordinateRow108, coordinateRow117],
       ![coordinateRow87, coordinateRow110, coordinateRow175, coordinateRow112, coordinateRow113, coordinateRow114, coordinateRow176, coordinateRow177, ![(mkRat (-1655) 3), 115, 115, -885, (mkRat (-655) 3), (mkRat (-655) 3), (mkRat 2345 3), 115, 115]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex83 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow103, coordinateRow104, coordinateRow105, coordinateRow119, coordinateRow107, coordinateRow108],
       ![coordinateRow87, coordinateRow110, coordinateRow175, coordinateRow112, coordinateRow113, coordinateRow120, coordinateRow121, coordinateRow178, coordinateRow116], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex84 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow103, coordinateRow104, coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow123],
       ![coordinateRow87, coordinateRow110, coordinateRow175, coordinateRow112, coordinateRow124, coordinateRow125, coordinateRow126, ![(mkRat (-3283) 3), -161, -161, (mkRat (-1883) 3), (mkRat 917 3), (mkRat 917 3), (mkRat 2317 3), -161, -161], coordinateRow127], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex85 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow103, coordinateRow104, coordinateRow105, coordinateRow106, coordinateRow128, coordinateRow123],
       ![coordinateRow87, coordinateRow110, coordinateRow175, coordinateRow112, coordinateRow124, coordinateRow125, ![-400, 400, 0, 0, 0, 0, 0, 0, 0], ![(mkRat 2345 4), (mkRat 345 4), (mkRat 345 4), (mkRat 1345 4), (mkRat (-655) 4), (mkRat (-655) 4), (mkRat (-1655) 4), (mkRat 345 4), (mkRat 345 4)], ![(mkRat (-437) 4), (mkRat (-437) 4), (mkRat (-437) 4), (mkRat 2489 12), (mkRat 2489 12), (mkRat 2489 12), (mkRat (-437) 4), (mkRat (-437) 4), (mkRat (-437) 4)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex86 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow103, coordinateRow104, coordinateRow105, coordinateRow119, coordinateRow107, coordinateRow123],
       ![coordinateRow87, coordinateRow110, coordinateRow175, coordinateRow112, coordinateRow124, coordinateRow130, coordinateRow131, coordinateRow179, coordinateRow127], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 87 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex87 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow103, coordinateRow104, coordinateRow133, coordinateRow119, coordinateRow107, coordinateRow108],
       ![coordinateRow87, coordinateRow110, coordinateRow175, coordinateRow112, coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow178, coordinateRow116], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 88 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex88 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow103, coordinateRow104, coordinateRow133, coordinateRow119, coordinateRow107, coordinateRow123],
       ![coordinateRow87, coordinateRow110, coordinateRow175, coordinateRow112, coordinateRow134, coordinateRow137, coordinateRow138, coordinateRow179, coordinateRow127], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 89 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex89 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow103, coordinateRow104, coordinateRow139, coordinateRow106, coordinateRow107, coordinateRow108],
       ![coordinateRow87, coordinateRow110, coordinateRow175, coordinateRow140, coordinateRow113, coordinateRow141, coordinateRow142, ![(mkRat 917 3), -161, -161, 1239, -161, (mkRat 917 3), (mkRat (-1883) 3), -161, -161], coordinateRow143], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 90 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex90 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow103, coordinateRow104, coordinateRow139, coordinateRow106, coordinateRow108, coordinateRow117],
       ![coordinateRow87, coordinateRow110, coordinateRow175, coordinateRow140, coordinateRow113, coordinateRow141, coordinateRow176, ![262, -138, -138, 262, 662, 262, -538, -138, -138], ![(mkRat (-655) 3), 115, 115, -885, 115, (mkRat (-655) 3), (mkRat 1345 3), 115, 115]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 91 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex91 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow103, coordinateRow104, coordinateRow139, coordinateRow106, coordinateRow144, coordinateRow117],
       ![coordinateRow87, coordinateRow110, coordinateRow175, coordinateRow140, coordinateRow113, coordinateRow180, coordinateRow176, ![(mkRat (-655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat (-1655) 2), (mkRat (-655) 2), (mkRat 1345 2), (mkRat 345 2), (mkRat 345 2)], coordinateRow145], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 92 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex92 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow103, coordinateRow104, coordinateRow133, coordinateRow139, coordinateRow107, coordinateRow108],
       ![coordinateRow87, coordinateRow110, coordinateRow175, coordinateRow140, coordinateRow146, coordinateRow147, coordinateRow141, coordinateRow178, coordinateRow143], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 93 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex93 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow103, coordinateRow133, coordinateRow139, coordinateRow148, coordinateRow119, coordinateRow107],
       ![coordinateRow87, coordinateRow110, coordinateRow175, coordinateRow149, coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow138, coordinateRow178], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 94 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex94 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow103, coordinateRow133, coordinateRow139, coordinateRow119, coordinateRow107, coordinateRow108],
       ![coordinateRow87, coordinateRow110, coordinateRow175, coordinateRow149, coordinateRow150, coordinateRow153, coordinateRow154, coordinateRow178, coordinateRow155], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 95 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex95 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow103, coordinateRow133, coordinateRow148, coordinateRow119, coordinateRow107, coordinateRow123],
       ![coordinateRow87, coordinateRow110, coordinateRow175, coordinateRow149, coordinateRow156, coordinateRow157, coordinateRow138, coordinateRow179, coordinateRow127], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 96 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex96 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow181, coordinateRow103, coordinateRow104, coordinateRow105, coordinateRow119, coordinateRow108],
       ![coordinateRow87, coordinateRow110, coordinateRow182, coordinateRow183, coordinateRow184, coordinateRow113, ![(mkRat 161 2), (mkRat 161 2), (mkRat 161 2), (mkRat (-1239) 2), (mkRat 1883 6), (mkRat (-917) 6), (mkRat 161 2), (mkRat 161 2), (mkRat 161 2)], ![(mkRat 993 2), (mkRat (-1407) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)], coordinateRow185], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 97 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex97 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow181, coordinateRow103, coordinateRow104, coordinateRow105, coordinateRow108, coordinateRow117],
       ![coordinateRow87, coordinateRow110, coordinateRow182, coordinateRow183, coordinateRow184, coordinateRow113, ![(mkRat 1400 3), (mkRat (-1400) 3), 0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0, 0], coordinateRow177, ![(mkRat (-1655) 3), (mkRat 2345 3), 115, (mkRat (-655) 3), (mkRat (-655) 3), (mkRat (-655) 3), 115, 115, 115]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 98 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex98 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow181, coordinateRow103, coordinateRow104, coordinateRow133, coordinateRow119, coordinateRow108],
       ![coordinateRow87, coordinateRow110, coordinateRow182, coordinateRow183, coordinateRow184, ![300, 0, 0, -600, 300, -300, 0, 0, 300], ![(mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1947 2), (mkRat (-2959) 6), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2)], ![600, -600, 0, -600, 600, 0, 0, 0, 0], coordinateRow185], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 99 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex99 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow181, coordinateRow103, coordinateRow104, coordinateRow139, coordinateRow144, coordinateRow117],
       ![coordinateRow87, coordinateRow110, coordinateRow182, coordinateRow183, coordinateRow140, coordinateRow113, coordinateRow180, ![(mkRat (-655) 2), (mkRat 1345 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-1655) 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2)], coordinateRow145], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 100 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex100 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow181, coordinateRow103, coordinateRow104, coordinateRow139, coordinateRow108, coordinateRow117],
       ![coordinateRow87, coordinateRow110, coordinateRow182, coordinateRow183, coordinateRow140, coordinateRow113, coordinateRow186, ![262, -538, -138, -138, 662, 262, -138, -138, -138], ![(mkRat (-655) 3), (mkRat 1345 3), 115, (mkRat (-1655) 3), 115, (mkRat (-655) 3), 115, 115, 115]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 101 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex101 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow181, coordinateRow103, coordinateRow104, coordinateRow133, coordinateRow139, coordinateRow108],
       ![coordinateRow87, coordinateRow110, coordinateRow182, coordinateRow183, coordinateRow140, coordinateRow146, coordinateRow147, coordinateRow186, coordinateRow143], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 102 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex102 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow181, coordinateRow103, coordinateRow133, coordinateRow139, coordinateRow148, coordinateRow119],
       ![coordinateRow87, coordinateRow110, coordinateRow182, coordinateRow183, coordinateRow149, coordinateRow150, coordinateRow187, coordinateRow152, coordinateRow138], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 103 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex103 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow181, coordinateRow103, coordinateRow133, coordinateRow139, coordinateRow119, coordinateRow108],
       ![coordinateRow87, coordinateRow110, coordinateRow182, coordinateRow183, coordinateRow149, coordinateRow150, ![(mkRat (-1700) 3), 0, 0, (mkRat 3400 3), (mkRat (-1700) 3), (mkRat 1700 3), 0, 0, (mkRat (-1700) 3)], coordinateRow154, coordinateRow155], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 104 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex104 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow181, coordinateRow104, coordinateRow105, coordinateRow188, coordinateRow108, coordinateRow117],
       ![coordinateRow87, coordinateRow110, coordinateRow182, coordinateRow189, coordinateRow113, coordinateRow190, coordinateRow191, ![-276, 124, 124, 924, 124, 124, -276, -276, -276], ![(mkRat (-1310) 3), (mkRat 1690 3), (mkRat (-310) 3), -770, (mkRat (-310) 3), (mkRat (-310) 3), 230, 230, 230]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 105 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex105 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow181, coordinateRow104, coordinateRow105, coordinateRow188, coordinateRow117, ![(mkRat 131 3400), (mkRat 131 3400), (mkRat 131 1700), (mkRat 387 3400), (mkRat 393 3400), (mkRat 393 3400), (mkRat 131 850), (mkRat 131 850), (mkRat 131 680)]],
       ![coordinateRow87, coordinateRow110, coordinateRow182, coordinateRow189, coordinateRow113, coordinateRow190, ![(mkRat (-437) 2), (mkRat (-437) 2), (mkRat (-437) 2), (mkRat 2489 6), (mkRat 2489 6), (mkRat 2489 6), (mkRat (-437) 2), (mkRat (-437) 2), (mkRat (-437) 2)], ![(mkRat (-2000) 3), (mkRat 2000 3), 0, 0, 0, 0, 0, 0, 0], ![391, (mkRat (-527) 3), (mkRat (-527) 3), -1309, (mkRat (-527) 3), (mkRat (-527) 3), 391, 391, 391]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 106 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex106 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow181, coordinateRow104, coordinateRow105, coordinateRow119, coordinateRow188, coordinateRow108],
       ![coordinateRow87, coordinateRow110, coordinateRow182, coordinateRow189, coordinateRow113, ![0, (mkRat 700 3), (mkRat 700 3), (mkRat (-700) 3), (mkRat 700 3), (mkRat (-700) 3), 0, 0, 0], ![393, -507, 93, 693, 93, 93, -207, -207, -207], coordinateRow191, coordinateRow185], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 107 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex107 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow181, coordinateRow104, coordinateRow133, coordinateRow119, coordinateRow188, coordinateRow108],
       ![coordinateRow87, coordinateRow110, coordinateRow182, coordinateRow189, coordinateRow149, ![0, (mkRat (-1100) 3), (mkRat (-1100) 3), (mkRat 1100 3), (mkRat (-1100) 3), (mkRat 1100 3), 0, 0, 0], coordinateRow172, coordinateRow191, coordinateRow185], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 108 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex108 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow181, coordinateRow167, coordinateRow133, coordinateRow139, coordinateRow148, coordinateRow119],
       ![coordinateRow87, coordinateRow168, coordinateRow182, coordinateRow183, coordinateRow169, coordinateRow150, coordinateRow187, coordinateRow170, coordinateRow138], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 109 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex109 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow181, coordinateRow167, coordinateRow133, coordinateRow139, coordinateRow119, coordinateRow108],
       ![coordinateRow87, coordinateRow168, coordinateRow182, coordinateRow183, coordinateRow169, coordinateRow150, ![(mkRat (-391) 2), (mkRat 2227 6), (mkRat 2227 6), (mkRat 5627 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2)], coordinateRow172, coordinateRow173], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 110 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex110 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow181, coordinateRow167, coordinateRow133, coordinateRow119, coordinateRow188, coordinateRow108],
       ![coordinateRow87, coordinateRow168, coordinateRow182, coordinateRow189, coordinateRow169, coordinateRow150, coordinateRow172, coordinateRow191, coordinateRow185], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 111 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex111 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow167, coordinateRow133, coordinateRow139, coordinateRow148, coordinateRow119, coordinateRow107],
       ![coordinateRow87, coordinateRow168, coordinateRow175, coordinateRow169, coordinateRow150, coordinateRow151, coordinateRow170, coordinateRow138, coordinateRow178], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 112 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex112 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow167, coordinateRow133, coordinateRow139, coordinateRow119, coordinateRow107, coordinateRow108],
       ![coordinateRow87, coordinateRow168, coordinateRow175, coordinateRow169, coordinateRow150, coordinateRow171, coordinateRow172, coordinateRow178, coordinateRow173], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 113 in the 9-atom cover, part 46. -/
noncomputable def quadratureSimplex113 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow100, coordinateRow101, coordinateRow174, coordinateRow167, coordinateRow133, coordinateRow148, coordinateRow119, coordinateRow107, coordinateRow123],
       ![coordinateRow87, coordinateRow168, coordinateRow175, coordinateRow169, coordinateRow156, coordinateRow163, coordinateRow138, coordinateRow179, coordinateRow127], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 46, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(10, 70)], [(11, 70)], [(4, 70)], [(8, 70)], [(13, (mkRat 7 20))], [(1, 140)], [(15, 100)], [(17, (mkRat 3 10))], [(3, 100)]]
/-- At leaf 1 of the 9-atom cover, part 46, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(10, 70)], [(11, 70)], [(4, 70)], [(8, 70)], [(13, (mkRat 7 20))], [(1, 140)], [(16, (mkRat 1 2))], [(17, (mkRat 7 10))], [(14, (mkRat 1 2))]]
/-- At leaf 2 of the 9-atom cover, part 46, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(10, 70)], [(11, 70)], [(4, 70)], [(8, 70)], [(13, (mkRat 7 20))], [(17, (mkRat 7 20))], [(16, (mkRat 11 20))], [(15, 140)], [(14, (mkRat 1 2))]]
/-- At leaf 3 of the 9-atom cover, part 46, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(10, 70)], [(11, 70)], [(4, 70)], [(5, 70)], [(17, (mkRat 11 20))], [(13, (mkRat 7 20))], [(1, 220)], [(15, 140)], [(14, (mkRat 1 2))]]
/-- At leaf 4 of the 9-atom cover, part 46, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(6, 70)], [(11, 70)], [(4, 70)], [(8, 70)], [(15, 90)], [(13, (mkRat 7 20))], [(16, (mkRat 7 20))], [(17, (mkRat 11 20))], [(12, (mkRat 1 2))]]
/-- At leaf 5 of the 9-atom cover, part 46, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(6, 70)], [(11, 70)], [(4, 70)], [(8, 70)], [(15, 90)], [(13, (mkRat 7 20))], [(1, 140)], [(17, (mkRat 3 10))], [(3, 100)]]
/-- At leaf 6 of the 9-atom cover, part 46, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(6, 70)], [(11, 70)], [(4, 70)], [(8, 70)], [(17, (mkRat 9 20))], [(13, (mkRat 7 20))], [(16, (mkRat 13 20))], [(1, 220)], [(12, (mkRat 1 2))]]
/-- At leaf 7 of the 9-atom cover, part 46, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(6, 70)], [(11, 70)], [(4, 70)], [(5, 70)], [(17, (mkRat 11 20))], [(13, (mkRat 7 20))], [(15, 130)], [(1, 220)], [(12, (mkRat 1 2))]]
/-- At leaf 8 of the 9-atom cover, part 46, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(10, 70)], [(11, 70)], [(4, 70)], [(8, 70)], [(13, (mkRat 7 20))], [(15, (mkRat 7 20))], [(17, 110)], [(12, (mkRat 7 20))], [(14, (mkRat 2 5))]]
/-- At leaf 9 of the 9-atom cover, part 46, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(10, 70)], [(11, 70)], [(4, 70)], [(8, 70)], [(13, (mkRat 7 20))], [(16, (mkRat 7 20))], [(17, 100)], [(18, (mkRat 7 20))], [(14, (mkRat 2 5))]]
/-- At leaf 10 of the 9-atom cover, part 46, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(10, 70)], [(11, 70)], [(4, 70)], [(8, 70)], [(13, (mkRat 7 20))], [(16, (mkRat 7 20))], [(12, (mkRat 1 4))], [(18, (mkRat 3 10))], [(3, 160)]]
/-- At leaf 11 of the 9-atom cover, part 46, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(10, 70)], [(11, 70)], [(4, 70)], [(8, 70)], [(2, 140)], [(15, (mkRat 1 2))], [(3, 140)], [(17, (mkRat 11 20))], [(1, 130)]]
/-- At leaf 12 of the 9-atom cover, part 46, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(10, 70)], [(11, 70)], [(4, 70)], [(8, 70)], [(2, 140)], [(15, (mkRat 1 2))], [(18, (mkRat 7 10))], [(17, (mkRat 4 5))], [(16, (mkRat 13 20))]]
/-- At leaf 13 of the 9-atom cover, part 46, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(10, 70)], [(11, 70)], [(4, 70)], [(8, 70)], [(2, 140)], [(12, (mkRat 1 4)), (16, (mkRat 1 4))], [(18, (mkRat 3 5))], [(3, 160)], [(16, (mkRat 13 20))]]
/-- At leaf 14 of the 9-atom cover, part 46, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(10, 70)], [(11, 70)], [(4, 70)], [(5, 70)], [(15, (mkRat 11 20))], [(2, 140)], [(17, (mkRat 7 10))], [(16, (mkRat 11 20))], [(1, 130)]]
/-- At leaf 15 of the 9-atom cover, part 46, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(10, 70)], [(11, 70)], [(4, 70)], [(5, 70)], [(3, 110)], [(2, 140)], [(1, 110), (12, (mkRat 11 20))], [(1, 130)], [(17, (mkRat 19 20))]]
/-- At leaf 16 of the 9-atom cover, part 46, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(10, 70)], [(11, 70)], [(4, 70)], [(5, 70)], [(15, (mkRat 11 20))], [(13, (mkRat 7 20))], [(17, (mkRat 11 20))], [(12, (mkRat 7 20))], [(14, (mkRat 2 5))]]
/-- At leaf 17 of the 9-atom cover, part 46, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(10, 70)], [(11, 70)], [(4, 70)], [(5, 70)], [(15, (mkRat 11 20))], [(2, 140)], [(12, (mkRat 7 20)), (17, (mkRat 7 20))], [(16, (mkRat 4 5))], [(17, (mkRat 13 20))]]
/-- At leaf 18 of the 9-atom cover, part 46, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(10, 70)], [(0, 70)], [(4, 70)], [(13, (mkRat 3 10))], [(8, 70)], [(1, 140)], [(15, 100)], [(17, (mkRat 3 5))], [(3, 100)]]
/-- At leaf 19 of the 9-atom cover, part 46, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(10, 70)], [(0, 70)], [(4, 70)], [(13, (mkRat 3 10))], [(8, 70)], [(1, 140)], [(18, 1)], [(17, (mkRat 7 5))], [(16, 1)]]
/-- At leaf 20 of the 9-atom cover, part 46, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(10, 70)], [(0, 70)], [(4, 70)], [(13, (mkRat 3 10))], [(8, 70)], [(14, (mkRat 7 10))], [(18, (mkRat 11 10))], [(15, 140)], [(16, 1)]]
/-- At leaf 21 of the 9-atom cover, part 46, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(10, 70)], [(0, 70)], [(4, 70)], [(13, (mkRat 3 10))], [(8, 70)], [(14, (mkRat 7 10))], [(17, 110)], [(7, 140)], [(16, (mkRat 4 5))]]
/-- At leaf 22 of the 9-atom cover, part 46, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(10, 70)], [(0, 70)], [(4, 70)], [(13, (mkRat 3 10))], [(8, 70)], [(2, 140)], [(17, 100)], [(18, (mkRat 7 10))], [(16, (mkRat 4 5))]]
/-- At leaf 23 of the 9-atom cover, part 46, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(10, 70)], [(0, 70)], [(4, 70)], [(13, (mkRat 3 10))], [(8, 70)], [(2, 140)], [(7, 100)], [(18, (mkRat 3 5))], [(3, 160)]]
/-- At leaf 24 of the 9-atom cover, part 46, these witnesses imply membership in simplex 48 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 48 ![[(6, 70)], [(0, 70)], [(4, 70)], [(13, (mkRat 3 10))], [(8, 70)], [(15, 90)], [(16, (mkRat 7 10))], [(17, (mkRat 11 10))], [(7, 200)]]
/-- At leaf 25 of the 9-atom cover, part 46, these witnesses imply membership in simplex 49 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 49 ![[(6, 70)], [(0, 70)], [(4, 70)], [(13, (mkRat 3 10))], [(8, 70)], [(15, 90)], [(1, 140)], [(17, (mkRat 3 5))], [(3, 100)]]
/-- At leaf 26 of the 9-atom cover, part 46, these witnesses imply membership in simplex 50 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 50 ![[(6, 70)], [(0, 70)], [(4, 70)], [(13, (mkRat 3 10))], [(8, 70)], [(14, (mkRat 9 10))], [(16, (mkRat 13 10))], [(1, 220)], [(7, 200)]]
/-- At leaf 27 of the 9-atom cover, part 46, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(10, 70)], [(0, 70)], [(4, 70)], [(13, (mkRat 3 10))], [(15, (mkRat 7 10))], [(14, (mkRat 11 10))], [(1, 220)], [(16, 140)], [(17, 1)]]
/-- At leaf 28 of the 9-atom cover, part 46, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(10, 70)], [(0, 70)], [(4, 70)], [(13, (mkRat 3 10))], [(15, (mkRat 7 10))], [(14, (mkRat 11 10))], [(2, 220)], [(7, 140)], [(17, (mkRat 4 5))]]
/-- At leaf 29 of the 9-atom cover, part 46, these witnesses imply membership in simplex 51 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 51 ![[(6, 70)], [(0, 70)], [(4, 70)], [(13, (mkRat 3 10))], [(15, (mkRat 7 10))], [(14, (mkRat 11 10))], [(16, 130)], [(1, 220)], [(7, 200)]]
/-- At leaf 30 of the 9-atom cover, part 46, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(10, 70)], [(0, 70)], [(4, 70)], [(5, 60)], [(15, 1)], [(8, 110)], [(1, 220)], [(16, 140)], [(17, 1)]]
/-- At leaf 31 of the 9-atom cover, part 46, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(10, 70)], [(0, 70)], [(4, 70)], [(5, 60)], [(15, 1)], [(8, 110)], [(2, 220)], [(7, 140)], [(17, (mkRat 4 5))]]
/-- At leaf 32 of the 9-atom cover, part 46, these witnesses imply membership in simplex 52 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 52 ![[(6, 70)], [(0, 70)], [(4, 70)], [(5, 60)], [(15, 1)], [(8, 110)], [(16, 130)], [(1, 220)], [(7, 200)]]
/-- At leaf 33 of the 9-atom cover, part 46, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(10, 70)], [(11, 70)], [(4, 70)], [(8, 70)], [(7, 140)], [(13, (mkRat 7 20))], [(15, (mkRat 11 20))], [(17, (mkRat 4 5))], [(12, (mkRat 13 20))]]
/-- At leaf 34 of the 9-atom cover, part 46, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(10, 70)], [(11, 70)], [(4, 70)], [(8, 70)], [(7, 140)], [(13, (mkRat 7 20))], [(16, (mkRat 11 20))], [(14, 130)], [(17, (mkRat 19 20))]]
/-- At leaf 35 of the 9-atom cover, part 46, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(10, 70)], [(11, 70)], [(4, 70)], [(8, 70)], [(7, 140)], [(17, (mkRat 7 10))], [(14, 130)], [(16, (mkRat 3 4))], [(3, 190)]]
/-- At leaf 36 of the 9-atom cover, part 46, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(10, 70)], [(11, 70)], [(9, 70)], [(8, 70)], [(7, 140)], [(14, 130)], [(13, (mkRat 3 4))], [(17, (mkRat 23 20))], [(3, 190)]]
/-- At leaf 37 of the 9-atom cover, part 46, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(10, 70)], [(11, 70)], [(4, 70)], [(8, 70)], [(2, 140)], [(13, (mkRat 1 2))], [(3, 140)], [(17, (mkRat 11 20))], [(1, 130)]]
/-- At leaf 38 of the 9-atom cover, part 46, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(10, 70)], [(11, 70)], [(4, 70)], [(8, 70)], [(2, 140)], [(13, (mkRat 1 2))], [(16, (mkRat 7 10))], [(17, (mkRat 4 5))], [(12, (mkRat 13 20)), (15, (mkRat 13 30)), (16, (mkRat 13 30))]]
/-- At leaf 39 of the 9-atom cover, part 46, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(10, 70)], [(11, 70)], [(4, 70)], [(8, 70)], [(7, 140)], [(17, 140)], [(15, (mkRat 3 5))], [(3, 160)], [(12, (mkRat 13 20))]]
/-- At leaf 40 of the 9-atom cover, part 46, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(10, 70)], [(11, 70)], [(4, 70)], [(8, 70)], [(2, 140)], [(17, 100)], [(16, (mkRat 3 5))], [(3, 160)], [(12, (mkRat 13 20)), (17, 260)]]
/-- At leaf 41 of the 9-atom cover, part 46, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(6, 70)], [(11, 70)], [(4, 70)], [(8, 70)], [(14, 90)], [(7, 140)], [(16, (mkRat 7 20))], [(17, (mkRat 11 20))], [(12, (mkRat 19 20))]]
/-- At leaf 42 of the 9-atom cover, part 46, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(6, 70)], [(11, 70)], [(4, 70)], [(8, 70)], [(14, 90)], [(7, 140)], [(15, (mkRat 7 10))], [(17, (mkRat 3 4))], [(3, 190)]]
/-- At leaf 43 of the 9-atom cover, part 46, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(6, 70)], [(11, 70)], [(4, 70)], [(8, 70)], [(13, (mkRat 9 20))], [(7, 140)], [(16, (mkRat 13 20))], [(15, (mkRat 11 10))], [(12, (mkRat 19 20))]]
/-- At leaf 44 of the 9-atom cover, part 46, these witnesses imply membership in simplex 47 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 47 ![[(6, 70)], [(11, 70)], [(9, 70)], [(8, 70)], [(14, 90)], [(7, 140)], [(16, (mkRat 3 4))], [(15, (mkRat 23 20))], [(3, 190)]]
/-- At leaf 45 of the 9-atom cover, part 46, these witnesses imply membership in simplex 45 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 45 ![[(6, 70)], [(11, 70)], [(9, 70)], [(8, 70)], [(13, (mkRat 9 20))], [(15, (mkRat 17 20))], [(7, 140)], [(17, 130)], [(1, 190)]]
/-- At leaf 46 of the 9-atom cover, part 46, these witnesses imply membership in simplex 46 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 46 ![[(6, 70)], [(11, 70)], [(9, 70)], [(8, 70)], [(13, (mkRat 9 20))], [(16, (mkRat 17 20))], [(7, 140)], [(17, 230)], [(3, 190)]]
/-- At leaf 47 of the 9-atom cover, part 46, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(10, 70)], [(11, 70)], [(4, 70)], [(5, 70)], [(13, (mkRat 11 20))], [(7, 140)], [(15, 220)], [(17, (mkRat 4 5))], [(12, (mkRat 13 20))]]
/-- At leaf 48 of the 9-atom cover, part 46, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(10, 70)], [(11, 70)], [(4, 70)], [(5, 70)], [(13, (mkRat 11 20))], [(7, 140)], [(14, (mkRat 11 10))], [(16, 130)], [(17, (mkRat 19 20))]]
/-- At leaf 49 of the 9-atom cover, part 46, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(6, 70)], [(11, 70)], [(4, 70)], [(5, 70)], [(13, (mkRat 11 20))], [(7, 140)], [(16, 130)], [(14, (mkRat 11 10))], [(12, (mkRat 19 20))]]
/-- At leaf 50 of the 9-atom cover, part 46, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(10, 70)], [(11, 70)], [(4, 70)], [(5, 70)], [(13, (mkRat 11 20))], [(2, 140)], [(17, (mkRat 7 10))], [(16, (mkRat 11 20))], [(1, 130)]]
/-- At leaf 51 of the 9-atom cover, part 46, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(10, 70)], [(11, 70)], [(4, 70)], [(5, 70)], [(3, 110)], [(2, 140)], [(14, (mkRat 11 20))], [(1, 130)], [(17, (mkRat 19 20))]]
/-- At leaf 52 of the 9-atom cover, part 46, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(10, 70)], [(11, 70)], [(4, 70)], [(5, 70)], [(13, (mkRat 11 20))], [(2, 140)], [(15, 140)], [(16, (mkRat 4 5))], [(12, (mkRat 13 20)), (15, 260)]]
/-- At leaf 53 of the 9-atom cover, part 46, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(10, 70)], [(11, 70)], [(9, 70)], [(5, 70)], [(13, (mkRat 11 20))], [(7, 140)], [(15, 130)], [(14, (mkRat 23 20))], [(17, (mkRat 19 20))]]
/-- At leaf 54 of the 9-atom cover, part 46, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(10, 70)], [(11, 70)], [(9, 70)], [(5, 70)], [(3, 110)], [(7, 140)], [(17, (mkRat 3 4))], [(15, 130)], [(16, 230)]]
/-- At leaf 55 of the 9-atom cover, part 46, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(10, 70)], [(11, 70)], [(9, 70)], [(5, 70)], [(3, 110)], [(2, 140)], [(14, (mkRat 3 4))], [(1, 130)], [(16, 190)]]
/-- At leaf 56 of the 9-atom cover, part 46, these witnesses imply membership in simplex 42 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 42 ![[(6, 70)], [(11, 70)], [(9, 70)], [(5, 70)], [(13, (mkRat 11 20))], [(14, (mkRat 17 20))], [(7, 140)], [(17, (mkRat 13 20))], [(1, 190)]]
/-- At leaf 57 of the 9-atom cover, part 46, these witnesses imply membership in simplex 43 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 43 ![[(6, 70)], [(11, 70)], [(9, 70)], [(5, 70)], [(13, (mkRat 11 20))], [(15, 170)], [(7, 140)], [(17, (mkRat 23 20))], [(16, (mkRat 19 20))]]
/-- At leaf 58 of the 9-atom cover, part 46, these witnesses imply membership in simplex 44 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 44 ![[(6, 70)], [(11, 70)], [(9, 70)], [(5, 70)], [(3, 110)], [(15, 170)], [(7, 140)], [(16, (mkRat 3 4))], [(1, 230)]]
/-- At leaf 59 of the 9-atom cover, part 46, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(7, 200)], [(11, (mkRat 700 3))], [(12, (mkRat 1100 3))], [(10, 300)], [(2, 300)], [(15, (mkRat 1400 3))], [(17, 2)], [(16, (mkRat 7 3))], [(13, 800)]]
/-- At leaf 60 of the 9-atom cover, part 46, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(7, 200)], [(11, (mkRat 700 3))], [(12, (mkRat 1100 3))], [(10, 300)], [(2, 300)], [(14, (mkRat 7 6)), (15, (mkRat 700 3))], [(17, (mkRat 3 2))], [(3, (mkRat 1400 3))], [(13, 800)]]
/-- At leaf 61 of the 9-atom cover, part 46, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(7, 200)], [(11, (mkRat 700 3))], [(12, (mkRat 1100 3))], [(10, 300)], [(2, 300)], [(15, (mkRat 1400 3))], [(3, 400)], [(17, 2)], [(16, (mkRat 5 3))]]
/-- At leaf 62 of the 9-atom cover, part 46, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(7, 200)], [(11, (mkRat 700 3))], [(0, (mkRat 1100 3))], [(17, (mkRat 3 2))], [(10, 300)], [(2, 300)], [(15, (mkRat 1400 3))], [(3, 400)], [(13, (mkRat 2000 3))]]
/-- At leaf 63 of the 9-atom cover, part 46, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(7, 200)], [(11, (mkRat 700 3))], [(12, (mkRat 1100 3))], [(1, 300)], [(2, 300)], [(15, (mkRat 1700 3))], [(14, 2)], [(17, (mkRat 7 3))], [(5, 800)]]
/-- At leaf 64 of the 9-atom cover, part 46, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(7, 200)], [(11, (mkRat 700 3))], [(12, (mkRat 1100 3))], [(1, 300)], [(2, 300)], [(15, (mkRat 1700 3))], [(3, 400)], [(16, 2)], [(17, (mkRat 5 3))]]
/-- At leaf 65 of the 9-atom cover, part 46, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(7, 200)], [(11, (mkRat 700 3))], [(12, (mkRat 1100 3))], [(1, 300)], [(2, 300)], [(17, (mkRat 17 6))], [(3, 400)], [(16, (mkRat 5 2))], [(5, (mkRat 2000 3))]]
/-- At leaf 66 of the 9-atom cover, part 46, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(7, 200)], [(11, (mkRat 700 3))], [(0, (mkRat 1100 3))], [(17, (mkRat 3 2))], [(1, 300)], [(2, 300)], [(3, 400)], [(15, 500)], [(5, (mkRat 2000 3))]]
/-- At leaf 67 of the 9-atom cover, part 46, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(7, 200)], [(11, (mkRat 700 3))], [(12, (mkRat 1100 3))], [(10, 300)], [(2, 300)], [(18, (mkRat 7 6))], [(14, (mkRat 3 2)), (17, 300)], [(3, (mkRat 1400 3))], [(13, 800)]]
/-- At leaf 68 of the 9-atom cover, part 46, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(7, 200)], [(11, (mkRat 700 3))], [(12, (mkRat 1100 3))], [(10, 300)], [(16, 300)], [(18, (mkRat 11 6))], [(17, 600)], [(3, (mkRat 1400 3))], [(13, 800)]]
/-- At leaf 69 of the 9-atom cover, part 46, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(7, 200)], [(11, (mkRat 700 3))], [(12, (mkRat 1100 3))], [(1, 300)], [(16, 300), (17, 300)], [(14, (mkRat 11 6))], [(17, (mkRat 1700 3))], [(3, (mkRat 1400 3))], [(5, 800)]]
/-- At leaf 70 of the 9-atom cover, part 46, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(7, 200)], [(11, (mkRat 700 3))], [(12, (mkRat 1100 3))], [(1, 300)], [(17, 300)], [(14, (mkRat 11 6))], [(16, (mkRat 1700 3)), (17, (mkRat 1700 3))], [(3, (mkRat 1400 3))], [(5, 800)]]
/-- At leaf 71 of the 9-atom cover, part 46, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(7, 200)], [(11, (mkRat 700 3))], [(12, (mkRat 1100 3))], [(15, (mkRat 3 2))], [(2, (mkRat 1100 3))], [(13, (mkRat 1700 3))], [(18, (mkRat 1100 3))], [(5, 600)], [(3, (mkRat 1400 3))]]
/-- At leaf 72 of the 9-atom cover, part 46, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(7, 200)], [(11, (mkRat 700 3))], [(12, (mkRat 1100 3))], [(15, (mkRat 3 2))], [(2, (mkRat 1100 3))], [(16, (mkRat 1700 3))], [(17, 600)], [(3, (mkRat 1400 3))], [(18, 800)]]
/-- At leaf 73 of the 9-atom cover, part 46, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(7, 200)], [(6, (mkRat 700 3))], [(15, (mkRat 3 2))], [(12, (mkRat 1100 3))], [(2, (mkRat 1100 3))], [(13, (mkRat 1700 3))], [(16, (mkRat 11 6))], [(5, 600)], [(3, (mkRat 1400 3))]]
/-- At leaf 74 of the 9-atom cover, part 46, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(7, 200)], [(6, (mkRat 700 3))], [(15, (mkRat 3 2))], [(12, (mkRat 1100 3))], [(2, (mkRat 1100 3))], [(10, (mkRat 1700 3))], [(1, 600)], [(3, (mkRat 1400 3))], [(16, 4)]]
/-- At leaf 75 of the 9-atom cover, part 46, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(7, 200)], [(11, (mkRat 700 3))], [(12, (mkRat 1100 3))], [(10, 300)], [(4, 300)], [(5, (mkRat 1400 3))], [(15, 2)], [(17, (mkRat 7 3))], [(13, (mkRat 1900 3))]]
/-- At leaf 76 of the 9-atom cover, part 46, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(7, 200)], [(11, (mkRat 700 3))], [(12, (mkRat 1100 3))], [(10, 300)], [(4, 300)], [(5, (mkRat 1400 3))], [(14, 400)], [(17, (mkRat 5 4))], [(16, (mkRat 19 12))]]
/-- At leaf 77 of the 9-atom cover, part 46, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf77 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(7, 200)], [(11, (mkRat 700 3))], [(0, (mkRat 1100 3))], [(16, (mkRat 3 2))], [(10, 300)], [(4, 300)], [(5, (mkRat 1400 3))], [(14, 400)], [(13, 500)]]
/-- At leaf 78 of the 9-atom cover, part 46, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf78 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(7, 200)], [(11, (mkRat 700 3))], [(12, (mkRat 1100 3))], [(10, 300)], [(4, 300)], [(17, (mkRat 7 6))], [(15, (mkRat 3 2))], [(14, (mkRat 1400 3))], [(13, (mkRat 1900 3))]]
/-- At leaf 79 of the 9-atom cover, part 46, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf79 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(7, 200)], [(11, (mkRat 700 3))], [(12, (mkRat 1100 3))], [(10, 300)], [(16, 300)], [(17, (mkRat 11 6))], [(5, 600)], [(14, (mkRat 1400 3))], [(13, (mkRat 1900 3))]]
/-- At leaf 80 of the 9-atom cover, part 46, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf80 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(7, 200)], [(11, (mkRat 700 3))], [(12, (mkRat 1100 3))], [(17, (mkRat 3 2))], [(4, (mkRat 1100 3))], [(16, (mkRat 1100 3))], [(5, 600)], [(14, (mkRat 1400 3))], [(13, (mkRat 1900 3))]]
/-- At leaf 81 of the 9-atom cover, part 46, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf81 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(7, 200)], [(6, (mkRat 700 3))], [(17, (mkRat 3 2))], [(12, (mkRat 1100 3))], [(4, (mkRat 1100 3))], [(10, (mkRat 1100 3))], [(5, 600)], [(14, (mkRat 1400 3))], [(13, (mkRat 1900 3))]]
/-- At leaf 82 of the 9-atom cover, part 46, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf82 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(7, 200)], [(11, (mkRat 700 3))], [(8, (mkRat 1100 3))], [(14, 400)], [(10, 300)], [(4, 300)], [(15, (mkRat 7 6))], [(16, (mkRat 3 2))], [(3, (mkRat 1900 3))]]
/-- At leaf 83 of the 9-atom cover, part 46, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf83 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(7, 200)], [(11, (mkRat 700 3))], [(8, (mkRat 1100 3))], [(14, 400)], [(10, 300)], [(4, 300)], [(5, (mkRat 1400 3))], [(16, (mkRat 5 4))], [(17, (mkRat 19 12))]]
/-- At leaf 84 of the 9-atom cover, part 46, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf84 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(7, 200)], [(11, (mkRat 700 3))], [(0, (mkRat 1100 3))], [(17, (mkRat 3 2))], [(14, 400)], [(10, 300)], [(4, 300)], [(5, (mkRat 1400 3))], [(3, 500)]]
/-- At leaf 85 of the 9-atom cover, part 46, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf85 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(7, 200)], [(11, (mkRat 700 3))], [(8, (mkRat 1100 3))], [(14, 400)], [(10, 300)], [(17, 300)], [(15, (mkRat 11 6))], [(5, 600)], [(3, (mkRat 1900 3))]]
/-- At leaf 86 of the 9-atom cover, part 46, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf86 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(7, 200)], [(11, (mkRat 700 3))], [(8, (mkRat 1100 3))], [(14, 400)], [(16, (mkRat 3 2))], [(4, (mkRat 1100 3))], [(17, (mkRat 1100 3))], [(5, 600)], [(3, (mkRat 1900 3))]]
/-- At leaf 87 of the 9-atom cover, part 46, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf87 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(7, 200)], [(11, (mkRat 700 3))], [(8, (mkRat 1100 3))], [(17, 1)], [(4, (mkRat 1100 3))], [(10, (mkRat 1100 3))], [(5, 600)], [(16, (mkRat 4 3))], [(3, (mkRat 1900 3))]]
/-- At leaf 88 of the 9-atom cover, part 46, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf88 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(7, 200)], [(6, (mkRat 700 3))], [(17, (mkRat 3 2))], [(8, (mkRat 1100 3))], [(4, (mkRat 1100 3))], [(10, (mkRat 1100 3))], [(5, 600)], [(14, (mkRat 1600 3))], [(3, (mkRat 1900 3))]]
/-- At leaf 89 of the 9-atom cover, part 46, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf89 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(9, 200)], [(11, (mkRat 700 3))], [(12, 300)], [(10, 300)], [(2, 300)], [(16, (mkRat 1400 3))], [(17, 2)], [(18, (mkRat 7 3))], [(14, 800)]]
/-- At leaf 90 of the 9-atom cover, part 46, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf90 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(9, 200)], [(11, (mkRat 700 3))], [(12, 300)], [(10, 300)], [(2, 300)], [(16, (mkRat 1400 3))], [(13, 400)], [(0, 400)], [(18, (mkRat 5 3))]]
/-- At leaf 91 of the 9-atom cover, part 46, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf91 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(9, 200)], [(11, (mkRat 700 3))], [(12, 300)], [(10, 300)], [(2, 300)], [(15, (mkRat 7 6)), (16, (mkRat 700 3))], [(17, (mkRat 3 2))], [(13, (mkRat 1400 3))], [(14, 800)]]
/-- At leaf 92 of the 9-atom cover, part 46, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf92 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(9, 200)], [(11, (mkRat 700 3))], [(12, 300)], [(1, 300)], [(2, 300)], [(16, (mkRat 1700 3))], [(15, 2)], [(17, (mkRat 7 3))], [(5, 800)]]
/-- At leaf 93 of the 9-atom cover, part 46, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf93 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(9, 200)], [(11, (mkRat 700 3))], [(12, 300)], [(1, 300)], [(2, 300)], [(16, (mkRat 1700 3))], [(13, 400)], [(18, 2)], [(17, (mkRat 5 3))]]
/-- At leaf 94 of the 9-atom cover, part 46, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf94 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(9, 200)], [(11, (mkRat 700 3))], [(12, 300)], [(1, 300)], [(2, 300)], [(0, (mkRat 1700 3))], [(13, 400)], [(18, (mkRat 5 2))], [(5, (mkRat 2000 3))]]
/-- At leaf 95 of the 9-atom cover, part 46, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf95 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(9, 200)], [(11, (mkRat 700 3))], [(12, 300)], [(10, 300)], [(2, 300)], [(19, (mkRat 7 6))], [(15, (mkRat 3 2)), (18, 300)], [(13, (mkRat 1400 3))], [(14, 800)]]
/-- At leaf 96 of the 9-atom cover, part 46, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf96 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(9, 200)], [(11, (mkRat 700 3))], [(12, 300)], [(10, 300)], [(17, 300)], [(19, (mkRat 11 6))], [(18, 600)], [(13, (mkRat 1400 3))], [(14, 800)]]
/-- At leaf 97 of the 9-atom cover, part 46, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf97 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(9, 200)], [(11, (mkRat 700 3))], [(12, 300)], [(1, 300)], [(17, 300), (18, 300)], [(15, (mkRat 11 6))], [(18, (mkRat 1700 3))], [(13, (mkRat 1400 3))], [(5, 800)]]
/-- At leaf 98 of the 9-atom cover, part 46, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf98 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(9, 200)], [(11, (mkRat 700 3))], [(12, 300)], [(1, 300)], [(18, 300)], [(15, (mkRat 11 6))], [(17, (mkRat 1700 3)), (18, (mkRat 1700 3))], [(13, (mkRat 1400 3))], [(5, 800)]]
/-- At leaf 99 of the 9-atom cover, part 46, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf99 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(9, 200)], [(11, (mkRat 700 3))], [(12, 300)], [(16, (mkRat 3 2))], [(2, (mkRat 1100 3))], [(14, (mkRat 1700 3))], [(19, (mkRat 1100 3))], [(5, 600)], [(13, (mkRat 1400 3))]]
/-- At leaf 100 of the 9-atom cover, part 46, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf100 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(9, 200)], [(11, (mkRat 700 3))], [(12, 300)], [(16, (mkRat 3 2))], [(2, (mkRat 1100 3))], [(17, (mkRat 1700 3))], [(18, 600)], [(13, (mkRat 1400 3))], [(19, 800)]]
/-- At leaf 101 of the 9-atom cover, part 46, these witnesses imply membership in simplex 58 from the active inequalities. -/
noncomputable def coverLeaf101 : CubeRootPolytopeCutTree 8 :=
  .simplex 58 ![[(9, 200)], [(6, (mkRat 700 3))], [(12, 300)], [(16, (mkRat 3 2))], [(2, (mkRat 1100 3))], [(14, (mkRat 1700 3))], [(17, (mkRat 11 6))], [(5, 600)], [(13, (mkRat 1400 3))]]
/-- At leaf 102 of the 9-atom cover, part 46, these witnesses imply membership in simplex 59 from the active inequalities. -/
noncomputable def coverLeaf102 : CubeRootPolytopeCutTree 8 :=
  .simplex 59 ![[(9, 200)], [(6, (mkRat 700 3))], [(12, 300)], [(16, (mkRat 3 2))], [(2, (mkRat 1100 3))], [(10, (mkRat 1700 3))], [(1, 600)], [(13, (mkRat 1400 3))], [(17, 4)]]
/-- At leaf 103 of the 9-atom cover, part 46, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf103 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(9, 200)], [(11, (mkRat 700 3))], [(12, 300)], [(10, 300)], [(4, 300)], [(5, (mkRat 1400 3))], [(16, 2)], [(17, (mkRat 7 3))], [(14, (mkRat 1900 3))]]
/-- At leaf 104 of the 9-atom cover, part 46, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf104 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(9, 200)], [(11, (mkRat 700 3))], [(12, 300)], [(10, 300)], [(4, 300)], [(5, (mkRat 1400 3))], [(8, 400)], [(17, (mkRat 5 4))], [(0, (mkRat 950 3))]]
/-- At leaf 105 of the 9-atom cover, part 46, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf105 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(9, 200)], [(11, (mkRat 700 3))], [(12, 300)], [(10, 300)], [(4, 300)], [(15, (mkRat 7 6))], [(16, (mkRat 3 2))], [(8, (mkRat 1400 3))], [(14, (mkRat 1900 3))]]
/-- At leaf 106 of the 9-atom cover, part 46, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf106 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(9, 200)], [(11, (mkRat 700 3))], [(12, 300)], [(10, 300)], [(16, 300)], [(15, (mkRat 11 6))], [(5, 600)], [(8, (mkRat 1400 3))], [(14, (mkRat 1900 3))]]
/-- At leaf 107 of the 9-atom cover, part 46, these witnesses imply membership in simplex 42 from the active inequalities. -/
noncomputable def coverLeaf107 : CubeRootPolytopeCutTree 8 :=
  .simplex 42 ![[(9, 200)], [(11, (mkRat 700 3))], [(12, 300)], [(17, (mkRat 3 2))], [(4, (mkRat 1100 3))], [(16, (mkRat 1100 3))], [(5, 600)], [(8, (mkRat 1400 3))], [(14, (mkRat 1900 3))]]
/-- At leaf 108 of the 9-atom cover, part 46, these witnesses imply membership in simplex 60 from the active inequalities. -/
noncomputable def coverLeaf108 : CubeRootPolytopeCutTree 8 :=
  .simplex 60 ![[(9, 200)], [(6, (mkRat 700 3))], [(12, 300)], [(17, (mkRat 3 2))], [(4, (mkRat 1100 3))], [(10, (mkRat 1100 3))], [(5, 600)], [(8, (mkRat 1400 3))], [(14, (mkRat 1900 3))]]
/-- At leaf 109 of the 9-atom cover, part 46, these witnesses imply membership in simplex 43 from the active inequalities. -/
noncomputable def coverLeaf109 : CubeRootPolytopeCutTree 8 :=
  .simplex 43 ![[(9, 200)], [(11, (mkRat 700 3))], [(3, 300)], [(13, 400)], [(14, (mkRat 3 2))], [(2, 300)], [(17, (mkRat 7 6))], [(18, (mkRat 3 2))], [(8, 800)]]
/-- At leaf 110 of the 9-atom cover, part 46, these witnesses imply membership in simplex 44 from the active inequalities. -/
noncomputable def coverLeaf110 : CubeRootPolytopeCutTree 8 :=
  .simplex 44 ![[(9, 200)], [(11, (mkRat 700 3))], [(3, 300)], [(13, 400)], [(14, (mkRat 3 2))], [(2, 300)], [(16, (mkRat 1400 3))], [(0, 400)], [(18, (mkRat 5 3))]]
/-- At leaf 111 of the 9-atom cover, part 46, these witnesses imply membership in simplex 45 from the active inequalities. -/
noncomputable def coverLeaf111 : CubeRootPolytopeCutTree 8 :=
  .simplex 45 ![[(9, 200)], [(11, (mkRat 700 3))], [(3, 300)], [(13, 400)], [(14, (mkRat 3 2))], [(15, 300), (16, 300)], [(17, (mkRat 11 6))], [(16, 600)], [(8, 800)]]
/-- At leaf 112 of the 9-atom cover, part 46, these witnesses imply membership in simplex 46 from the active inequalities. -/
noncomputable def coverLeaf112 : CubeRootPolytopeCutTree 8 :=
  .simplex 46 ![[(9, 200)], [(11, (mkRat 700 3))], [(3, 300)], [(13, 400)], [(1, 300)], [(2, 300)], [(0, (mkRat 1700 3))], [(18, (mkRat 5 2))], [(5, (mkRat 2000 3))]]
/-- At leaf 113 of the 9-atom cover, part 46, these witnesses imply membership in simplex 47 from the active inequalities. -/
noncomputable def coverLeaf113 : CubeRootPolytopeCutTree 8 :=
  .simplex 47 ![[(9, 200)], [(11, (mkRat 700 3))], [(3, 300)], [(13, 400)], [(1, 300)], [(2, 300)], [(16, (mkRat 1700 3))], [(18, 2)], [(17, (mkRat 5 3))]]
/-- At leaf 114 of the 9-atom cover, part 46, these witnesses imply membership in simplex 48 from the active inequalities. -/
noncomputable def coverLeaf114 : CubeRootPolytopeCutTree 8 :=
  .simplex 48 ![[(9, 200)], [(11, (mkRat 700 3))], [(3, 300)], [(13, 400)], [(1, 300)], [(15, 300)], [(17, (mkRat 11 6))], [(16, (mkRat 1700 3))], [(5, 800)]]
/-- At leaf 115 of the 9-atom cover, part 46, these witnesses imply membership in simplex 43 from the active inequalities. -/
noncomputable def coverLeaf115 : CubeRootPolytopeCutTree 8 :=
  .simplex 43 ![[(9, 200)], [(11, (mkRat 700 3))], [(3, 300)], [(13, 400)], [(14, (mkRat 3 2))], [(2, 300)], [(18, (mkRat 7 6))], [(2, 300), (15, 600), (17, 300)], [(8, 800)]]
/-- At leaf 116 of the 9-atom cover, part 46, these witnesses imply membership in simplex 45 from the active inequalities. -/
noncomputable def coverLeaf116 : CubeRootPolytopeCutTree 8 :=
  .simplex 45 ![[(9, 200)], [(11, (mkRat 700 3))], [(3, 300)], [(13, 400)], [(14, (mkRat 3 2))], [(17, 300)], [(18, (mkRat 11 6))], [(15, 600), (17, 600)], [(8, 800)]]
/-- At leaf 117 of the 9-atom cover, part 46, these witnesses imply membership in simplex 49 from the active inequalities. -/
noncomputable def coverLeaf117 : CubeRootPolytopeCutTree 8 :=
  .simplex 49 ![[(9, 200)], [(11, (mkRat 700 3))], [(3, 300)], [(13, 400)], [(16, (mkRat 3 2))], [(2, (mkRat 1100 3))], [(8, (mkRat 1700 3))], [(18, (mkRat 1100 3))], [(5, 600)]]
/-- At leaf 118 of the 9-atom cover, part 46, these witnesses imply membership in simplex 50 from the active inequalities. -/
noncomputable def coverLeaf118 : CubeRootPolytopeCutTree 8 :=
  .simplex 50 ![[(9, 200)], [(11, (mkRat 700 3))], [(3, 300)], [(13, 400)], [(16, (mkRat 3 2))], [(2, (mkRat 1100 3))], [(17, (mkRat 1700 3))], [(15, 600)], [(18, 800)]]
/-- At leaf 119 of the 9-atom cover, part 46, these witnesses imply membership in simplex 55 from the active inequalities. -/
noncomputable def coverLeaf119 : CubeRootPolytopeCutTree 8 :=
  .simplex 55 ![[(9, 200)], [(6, (mkRat 700 3))], [(3, 300)], [(13, 400)], [(16, (mkRat 3 2))], [(2, (mkRat 1100 3))], [(8, (mkRat 1700 3))], [(17, (mkRat 11 6))], [(5, 600)]]
/-- At leaf 120 of the 9-atom cover, part 46, these witnesses imply membership in simplex 56 from the active inequalities. -/
noncomputable def coverLeaf120 : CubeRootPolytopeCutTree 8 :=
  .simplex 56 ![[(9, 200)], [(6, (mkRat 700 3))], [(3, 300)], [(13, 400)], [(16, (mkRat 3 2))], [(2, (mkRat 1100 3))], [(14, (mkRat 17 6))], [(1, 600)], [(17, 4)]]
/-- At leaf 121 of the 9-atom cover, part 46, these witnesses imply membership in simplex 51 from the active inequalities. -/
noncomputable def coverLeaf121 : CubeRootPolytopeCutTree 8 :=
  .simplex 51 ![[(9, 200)], [(11, (mkRat 700 3))], [(3, 300)], [(10, 400)], [(2, 300)], [(1, (mkRat 1400 3))], [(14, (mkRat 19 6))], [(16, 4)], [(15, (mkRat 10 3))]]
/-- At leaf 122 of the 9-atom cover, part 46, these witnesses imply membership in simplex 52 from the active inequalities. -/
noncomputable def coverLeaf122 : CubeRootPolytopeCutTree 8 :=
  .simplex 52 ![[(9, 200)], [(11, (mkRat 700 3))], [(3, 300)], [(10, 400)], [(2, 300)], [(1, (mkRat 1400 3))], [(0, (mkRat 1900 3))], [(8, (mkRat 2000 3))], [(16, (mkRat 17 3))]]
/-- At leaf 123 of the 9-atom cover, part 46, these witnesses imply membership in simplex 53 from the active inequalities. -/
noncomputable def coverLeaf123 : CubeRootPolytopeCutTree 8 :=
  .simplex 53 ![[(9, 200)], [(11, (mkRat 700 3))], [(3, 300)], [(10, 400)], [(2, 300)], [(17, (mkRat 700 3))], [(15, 3)], [(14, (mkRat 19 6))], [(8, 800)]]
/-- At leaf 124 of the 9-atom cover, part 46, these witnesses imply membership in simplex 54 from the active inequalities. -/
noncomputable def coverLeaf124 : CubeRootPolytopeCutTree 8 :=
  .simplex 54 ![[(9, 200)], [(11, (mkRat 700 3))], [(3, 300)], [(10, 400)], [(16, (mkRat 3 2))], [(17, (mkRat 1100 3))], [(1, 600)], [(14, (mkRat 19 6))], [(8, 800)]]
/-- At leaf 125 of the 9-atom cover, part 46, these witnesses imply membership in simplex 57 from the active inequalities. -/
noncomputable def coverLeaf125 : CubeRootPolytopeCutTree 8 :=
  .simplex 57 ![[(9, 200)], [(6, (mkRat 700 3))], [(3, 300)], [(10, 400)], [(16, (mkRat 3 2))], [(2, (mkRat 1100 3))], [(1, 600)], [(14, (mkRat 19 6))], [(8, 800)]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 9-atom cover, part 46. -/
noncomputable def simplexGroup01 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15]
/-- The list of simplices charged together as group 2 of the 9-atom cover, part 46. -/
noncomputable def simplexGroup02 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20, quadratureSimplex21, quadratureSimplex22, quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27, quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31]
/-- The list of simplices charged together as group 3 of the 9-atom cover, part 46. -/
noncomputable def simplexGroup03 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36, quadratureSimplex37, quadratureSimplex38, quadratureSimplex39, quadratureSimplex40, quadratureSimplex41, quadratureSimplex42, quadratureSimplex43, quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47]
/-- The list of simplices charged together as group 4 of the 9-atom cover, part 46. -/
noncomputable def simplexGroup04 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex48, quadratureSimplex49, quadratureSimplex50, quadratureSimplex51, quadratureSimplex52]
/-- Affine form for split 1 of table row 166 in the 9-atom cover, part 46, with opposite signs on the two branches. -/
noncomputable def certificate166Cut01 : CubeRootCellForm 8 :=
  ![-131, -331, 69, -331, 69, 69, 69, 69, 69]
/-- Affine cut subtree 2 assigning points of row 166 to simplices in the 9-atom cover, part 46. -/
noncomputable def certificate166Cover02 : CubeRootPolytopeCutTree 8 :=
  .split ![-131, 69, 69, 69, 69, 69, -331, 69, 69]
        (.split ![269, 69, 69, -731, 69, 69, 69, 69, 69]
          (.split coordinateRow88
            (.split ![-131, 69, 69, -531, 69, 69, 69, 69, 69]
              (.split ![69, 269, 69, -731, 69, 69, 69, 69, 69]
                (coverLeaf0)
                (coverLeaf1))
              (.split coordinateRow89
                (coverLeaf2)
                (coverLeaf3)))
            (.split coordinateRow90
              (.split ![331, 131, -69, 331, -69, -69, -69, -69, -69]
                (coverLeaf4)
                (coverLeaf5))
              (.split coordinateRow89
                (coverLeaf6)
                (coverLeaf7))))
          (.split coordinateRow89
            (.split coordinateRow91
              (.split coordinateRow92
                (coverLeaf8)
                (.split ![669, -331, 69, -731, 69, 69, 69, 69, 69]
                  (coverLeaf9)
                  (coverLeaf10)))
              (.split coordinateRow93
                (coverLeaf11)
                (.split coordinateRow94
                  (coverLeaf12)
                  (coverLeaf13))))
            (.split coordinateRow93
              (.split coordinateRow95
                (coverLeaf14)
                (coverLeaf15))
              (.split coordinateRow91
                (coverLeaf16)
                (coverLeaf17)))))
        (.split ![-131, 69, 69, -31, -131, 69, -131, 69, 69]
          (.split coordinateRow88
            (.split coordinateRow96
              (.split ![-31, 169, 69, -331, 69, 69, -131, 69, 69]
                (coverLeaf18)
                (.split ![-131, 69, 69, -231, 69, 69, -131, 69, 69]
                  (coverLeaf19)
                  (coverLeaf20)))
              (.split coordinateRow92
                (coverLeaf21)
                (.split ![269, -131, 69, -331, 69, 69, -131, 69, 69]
                  (coverLeaf22)
                  (coverLeaf23))))
            (.split ![-231, -31, 69, 69, -131, 69, -131, 69, 69]
              (.split ![231, 31, -69, 131, -69, -69, 131, -69, -69]
                (coverLeaf24)
                (coverLeaf25))
              (coverLeaf26)))
          (.split coordinateRow71
            (.split coordinateRow88
              (.split coordinateRow96
                (coverLeaf27)
                (coverLeaf28))
              (coverLeaf29))
            (.split coordinateRow88
              (.split coordinateRow96
                (coverLeaf30)
                (coverLeaf31))
              (coverLeaf32))))
/-- Affine cut subtree 3 assigning points of row 166 to simplices in the 9-atom cover, part 46. -/
noncomputable def certificate166Cover03 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow89
        (.split coordinateRow88
          (.split ![531, 331, -69, 131, -69, -69, -69, -69, -69]
            (.split ![-131, -731, 69, -131, 69, 69, 69, 69, 69]
              (.split coordinateRow97
                (coverLeaf33)
                (coverLeaf34))
              (.split coordinateRow98
                (coverLeaf35)
                (coverLeaf36)))
            (.split coordinateRow94
              (.split coordinateRow93
                (coverLeaf37)
                (coverLeaf38))
              (.split coordinateRow99
                (coverLeaf39)
                (coverLeaf40))))
          (.split coordinateRow98
            (.split coordinateRow90
              (.split ![69, -531, 69, -331, 69, 69, 69, 69, 69]
                (coverLeaf41)
                (coverLeaf42))
              (coverLeaf43))
            (.split coordinateRow90
              (coverLeaf44)
              (.split ![1, -1, 0, -1, 1, 0, 0, 0, 0]
                (coverLeaf45)
                (coverLeaf46)))))
        (.split coordinateRow98
          (.split coordinateRow99
            (.split coordinateRow88
              (.split coordinateRow97
                (coverLeaf47)
                (coverLeaf48))
              (coverLeaf49))
            (.split coordinateRow93
              (.split coordinateRow95
                (coverLeaf50)
                (coverLeaf51))
              (coverLeaf52)))
          (.split coordinateRow88
            (.split coordinateRow99
              (.split coordinateRow95
                (coverLeaf53)
                (coverLeaf54))
              (coverLeaf55))
            (.split coordinateRow95
              (.split ![69, -131, 69, -331, -131, 69, 69, 69, 69]
                (coverLeaf56)
                (coverLeaf57))
              (coverLeaf58))))
/-- Affine cut subtree 1 assigning points of row 166 to simplices in the 9-atom cover, part 46. -/
noncomputable def certificate166Cover01 : CubeRootPolytopeCutTree 8 := .split certificate166Cut01 certificate166Cover02 certificate166Cover03
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 166 in the 9-atom cover, part 46. -/
noncomputable def certificate166 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 166, [.subset 193, .gapLower 3, .subset 88, .gapLower 0, .gapLower 1, .subset 57, .subset 259, .subset 75, .gapLower 4, .subset 31, .subset 264, .gapLower 6],
    (simplexGroup01 ++
      simplexGroup02 ++
      simplexGroup03 ++
      simplexGroup04),
    certificate166Cover01⟩
/-- The list of simplices charged together as group 5 of the 9-atom cover, part 46. -/
noncomputable def simplexGroup05 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex53, quadratureSimplex54, quadratureSimplex55, quadratureSimplex56, quadratureSimplex57, quadratureSimplex58, quadratureSimplex59, quadratureSimplex60, quadratureSimplex61, quadratureSimplex62, quadratureSimplex63, quadratureSimplex64, quadratureSimplex65, quadratureSimplex66, quadratureSimplex67, quadratureSimplex68]
/-- The list of simplices charged together as group 6 of the 9-atom cover, part 46. -/
noncomputable def simplexGroup06 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex69, quadratureSimplex70, quadratureSimplex71, quadratureSimplex72, quadratureSimplex73, quadratureSimplex74, quadratureSimplex75, quadratureSimplex76, quadratureSimplex77, quadratureSimplex78, quadratureSimplex79, quadratureSimplex80, quadratureSimplex81, quadratureSimplex82, quadratureSimplex83, quadratureSimplex84]
/-- The list of simplices charged together as group 7 of the 9-atom cover, part 46. -/
noncomputable def simplexGroup07 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex85, quadratureSimplex86, quadratureSimplex87, quadratureSimplex88, quadratureSimplex89, quadratureSimplex90, quadratureSimplex91, quadratureSimplex92, quadratureSimplex93, quadratureSimplex94, quadratureSimplex95, quadratureSimplex96, quadratureSimplex97, quadratureSimplex98, quadratureSimplex99, quadratureSimplex100]
/-- The list of simplices charged together as group 8 of the 9-atom cover, part 46. -/
noncomputable def simplexGroup08 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex101, quadratureSimplex102, quadratureSimplex103, quadratureSimplex104, quadratureSimplex105, quadratureSimplex106, quadratureSimplex107, quadratureSimplex108, quadratureSimplex109, quadratureSimplex110, quadratureSimplex111, quadratureSimplex112, quadratureSimplex113]
/-- Affine form for split 1 of table row 167 in the 9-atom cover, part 46, with opposite signs on the two branches. -/
noncomputable def certificate167Cut01 : CubeRootCellForm 8 :=
  ![0, -1, 0, -1, 0, 0, 0, 1, 0]
/-- Affine cut subtree 2 assigning points of row 167 to simplices in the 9-atom cover, part 46. -/
noncomputable def certificate167Cover02 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow192
        (.split coordinateRow193
          (.split coordinateRow194
            (.split ![-331, 269, 69, -331, -131, -131, 469, -131, 69]
              (.split coordinateRow195
                (coverLeaf59)
                (coverLeaf60))
              (.split coordinateRow196
                (coverLeaf61)
                (coverLeaf62)))
            (.split ![-131, 269, 69, 69, -331, -131, 269, -131, 69]
              (.split ![-131, 269, 69, -331, 69, -131, 269, -131, 69]
                (coverLeaf63)
                (coverLeaf64))
              (.split coordinateRow196
                (coverLeaf65)
                (coverLeaf66))))
          (.split coordinateRow197
            (.split coordinateRow198
              (.split coordinateRow194
                (.split coordinateRow199
                  (coverLeaf67)
                  (coverLeaf68))
                (coverLeaf69))
              (.split coordinateRow200
                (coverLeaf70)
                (.split coordinateRow201
                  (coverLeaf71)
                  (coverLeaf72))))
            (.split coordinateRow202
              (coverLeaf73)
              (coverLeaf74))))
        (.split ![1, 0, 0, 1, 0, 0, 0, -1, 0]
          (.split coordinateRow203
            (.split coordinateRow196
              (.split ![469, 269, 69, 469, -131, -131, -331, -131, 69]
                (coverLeaf75)
                (coverLeaf76))
              (coverLeaf77))
            (.split coordinateRow198
              (.split coordinateRow204
                (coverLeaf78)
                (coverLeaf79))
              (.split coordinateRow197
                (coverLeaf80)
                (coverLeaf81))))
          (.split ![131, -269, -69, 531, -269, 131, 331, -469, -69]
            (.split ![-131, 269, 69, -131, -131, -131, -331, 469, 69]
              (coverLeaf82)
              (.split ![-131, 269, 69, -131, -131, -131, 69, 69, 69]
                (coverLeaf83)
                (coverLeaf84)))
            (.split ![269, -131, -131, 469, -131, 269, 69, -331, -131]
              (.split ![1, -1, 0, 3, -1, 1, 1, -2, -1]
                (coverLeaf85)
                (coverLeaf86))
              (.split coordinateRow197
                (coverLeaf87)
                (coverLeaf88)))))

end LeanGoldbach.CubeRootNinePolytopePart46
