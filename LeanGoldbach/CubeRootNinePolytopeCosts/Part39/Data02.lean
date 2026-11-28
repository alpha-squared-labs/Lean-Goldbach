/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part39.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart39

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex59 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow75, coordinateRow5, coordinateRow6, coordinateRow42, coordinateRow51, coordinateRow59, coordinateRow23],
       ![coordinateRow103, coordinateRow104, coordinateRow78, coordinateRow55, coordinateRow15, coordinateRow65, coordinateRow106, coordinateRow67, coordinateRow49], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex60 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow75, coordinateRow5, coordinateRow6, coordinateRow42, coordinateRow33, coordinateRow34, coordinateRow53],
       ![coordinateRow103, coordinateRow104, coordinateRow78, coordinateRow83, coordinateRow15, coordinateRow56, coordinateRow37, ![0, (mkRat (-4800) 13), (mkRat (-2400) 13), 0, 0, (mkRat 2400 13), 0, 0, 0], coordinateRow107], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex61 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow75, coordinateRow5, coordinateRow6, coordinateRow42, coordinateRow33, coordinateRow52, coordinateRow53],
       ![coordinateRow103, coordinateRow104, coordinateRow78, coordinateRow83, coordinateRow15, coordinateRow56, ![(mkRat (-3000) 13), (mkRat (-3000) 13), (mkRat (-3000) 13), 0, 0, (mkRat 3000 13), 0, 0, 0], ![0, (mkRat 8400 13), (mkRat 4200 13), 0, 0, (mkRat (-4200) 13), 0, 0, 0], coordinateRow58], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex62 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow75, coordinateRow6, coordinateRow42, coordinateRow88, coordinateRow51, coordinateRow52, coordinateRow53],
       ![coordinateRow103, coordinateRow104, coordinateRow108, coordinateRow15, coordinateRow56, coordinateRow109, coordinateRow91, coordinateRow57, coordinateRow58], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex63 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow75, coordinateRow6, coordinateRow42, coordinateRow88, coordinateRow51, coordinateRow52, coordinateRow59],
       ![coordinateRow103, coordinateRow104, coordinateRow108, coordinateRow15, coordinateRow56, coordinateRow109, coordinateRow92, coordinateRow61, coordinateRow62], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex64 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow75, coordinateRow6, coordinateRow42, coordinateRow88, coordinateRow93, coordinateRow52, coordinateRow53],
       ![coordinateRow103, coordinateRow104, coordinateRow108, coordinateRow15, coordinateRow56, ![(mkRat 2800 13), (mkRat 2800 13), (mkRat 2800 13), 0, 0, (mkRat (-2800) 13), 0, 0, 0], coordinateRow94, coordinateRow57, coordinateRow95], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex65 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow75, coordinateRow6, coordinateRow42, coordinateRow88, coordinateRow51, coordinateRow59, coordinateRow23],
       ![coordinateRow103, coordinateRow104, coordinateRow108, coordinateRow15, coordinateRow65, coordinateRow109, coordinateRow92, coordinateRow67, coordinateRow49], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex66 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow75, coordinateRow96, coordinateRow6, coordinateRow42, coordinateRow33, coordinateRow34, coordinateRow53],
       ![coordinateRow103, coordinateRow104, coordinateRow97, coordinateRow98, coordinateRow15, coordinateRow56, coordinateRow37, ![0, (mkRat (-4800) 13), 0, (mkRat 2400 13), 0, 0, 0, 0, 0], coordinateRow107], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex67 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow75, coordinateRow96, coordinateRow6, coordinateRow42, coordinateRow33, coordinateRow52, coordinateRow53],
       ![coordinateRow103, coordinateRow104, coordinateRow97, coordinateRow98, coordinateRow15, coordinateRow56, ![(mkRat (-3000) 13), (mkRat (-3000) 13), 0, (mkRat 3000 13), 0, 0, 0, 0, 0], ![0, (mkRat 8400 13), 0, (mkRat (-4200) 13), 0, 0, 0, 0, 0], coordinateRow95], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow75, coordinateRow96, coordinateRow6, coordinateRow42, coordinateRow93, coordinateRow52, coordinateRow53],
       ![coordinateRow103, coordinateRow104, coordinateRow97, ![(mkRat (-1800) 13), (mkRat (-1800) 13), (mkRat (-1800) 13), 0, 0, (mkRat 1800 13), 0, 0, 0], coordinateRow15, coordinateRow56, ![(mkRat 3000 13), (mkRat 3000 13), 0, (mkRat (-3000) 13), 0, 0, 0, 0, 0], coordinateRow57, coordinateRow95], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow75, coordinateRow5, coordinateRow6, coordinateRow42, coordinateRow33, coordinateRow17],
       ![coordinateRow103, coordinateRow10, coordinateRow110, coordinateRow78, coordinateRow26, coordinateRow15, coordinateRow111, coordinateRow39, ![0, (mkRat 2800 13), 0, (mkRat 2800 13), 0, (mkRat (-2800) 13), 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow75, coordinateRow5, coordinateRow6, coordinateRow42, coordinateRow17, coordinateRow23],
       ![coordinateRow103, coordinateRow10, coordinateRow110, coordinateRow78, coordinateRow26, coordinateRow15, ![(mkRat (-1104) 13), (mkRat 2096 13), (mkRat 2096 13), (mkRat (-4304) 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13), (mkRat 2096 13), (mkRat (-1104) 13)], coordinateRow28, coordinateRow49], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow75, coordinateRow5, coordinateRow6, coordinateRow42, coordinateRow33, coordinateRow34],
       ![coordinateRow103, coordinateRow10, coordinateRow110, coordinateRow78, coordinateRow83, coordinateRow15, coordinateRow111, coordinateRow37, coordinateRow38], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow75, coordinateRow96, coordinateRow6, coordinateRow42, coordinateRow33, coordinateRow34],
       ![coordinateRow103, coordinateRow10, coordinateRow110, coordinateRow97, coordinateRow98, coordinateRow15, coordinateRow111, coordinateRow37, ![0, (mkRat (-2400) 13), (mkRat 2400 13), 0, 0, 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex73 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow75, coordinateRow5, coordinateRow6, coordinateRow17, coordinateRow27, coordinateRow23],
       ![coordinateRow103, coordinateRow10, coordinateRow11, coordinateRow78, coordinateRow26, coordinateRow15, coordinateRow28, ![(mkRat 1173 13), (mkRat (-2227) 13), (mkRat (-2227) 13), (mkRat 4573 13), (mkRat 1173 13), (mkRat (-2227) 13), (mkRat 1173 13), (mkRat (-2227) 13), (mkRat 1173 13)], coordinateRow29], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow74, coordinateRow6, coordinateRow42, coordinateRow7, coordinateRow51, coordinateRow52, coordinateRow53],
       ![coordinateRow112, coordinateRow113, coordinateRow114, coordinateRow15, coordinateRow56, coordinateRow45, ![0, 0, 0, 0, 0, (mkRat (-3400) 13), (mkRat 3400 13), 0, 0], coordinateRow57, coordinateRow58], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow74, coordinateRow6, coordinateRow42, coordinateRow7, coordinateRow51, coordinateRow52, coordinateRow59],
       ![coordinateRow112, coordinateRow113, coordinateRow114, coordinateRow15, coordinateRow56, coordinateRow45, coordinateRow115, coordinateRow61, coordinateRow62], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow74, coordinateRow6, coordinateRow42, coordinateRow7, coordinateRow8, coordinateRow52, coordinateRow59],
       ![coordinateRow112, coordinateRow113, coordinateRow114, coordinateRow15, coordinateRow56, coordinateRow31, coordinateRow116, coordinateRow61, ![0, 0, 0, 0, 0, (mkRat (-4000) 13), (mkRat 4000 13), 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex77 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow74, coordinateRow6, coordinateRow42, coordinateRow7, coordinateRow8, coordinateRow59, coordinateRow23],
       ![coordinateRow112, coordinateRow113, coordinateRow114, coordinateRow15, coordinateRow65, coordinateRow31, coordinateRow116, ![(mkRat (-4000) 13), 0, 0, (mkRat (-4000) 13), 0, 0, (mkRat 4000 13), 0, 0], coordinateRow49], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex78 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow74, coordinateRow6, coordinateRow42, coordinateRow7, coordinateRow51, coordinateRow59, coordinateRow23],
       ![coordinateRow112, coordinateRow113, coordinateRow114, coordinateRow15, coordinateRow65, coordinateRow45, coordinateRow115, coordinateRow67, coordinateRow49], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex79 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow74, coordinateRow6, coordinateRow42, coordinateRow88, coordinateRow51, coordinateRow52, coordinateRow53],
       ![coordinateRow112, coordinateRow113, coordinateRow117, coordinateRow15, coordinateRow56, coordinateRow118, coordinateRow91, coordinateRow57, coordinateRow58], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex80 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow74, coordinateRow6, coordinateRow42, coordinateRow88, coordinateRow51, coordinateRow52, coordinateRow59],
       ![coordinateRow112, coordinateRow113, coordinateRow117, coordinateRow15, coordinateRow56, coordinateRow118, coordinateRow92, coordinateRow61, coordinateRow62], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex81 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow74, coordinateRow6, coordinateRow42, coordinateRow88, coordinateRow93, coordinateRow52, coordinateRow53],
       ![coordinateRow112, coordinateRow113, coordinateRow117, coordinateRow15, coordinateRow56, coordinateRow22, coordinateRow94, coordinateRow57, coordinateRow95], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex82 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow74, coordinateRow6, coordinateRow42, coordinateRow88, coordinateRow51, coordinateRow59, coordinateRow23],
       ![coordinateRow112, coordinateRow113, coordinateRow117, coordinateRow15, coordinateRow65, coordinateRow118, coordinateRow92, coordinateRow67, coordinateRow49], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex83 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow74, coordinateRow6, coordinateRow42, coordinateRow7, coordinateRow8, coordinateRow30, coordinateRow23],
       ![coordinateRow112, coordinateRow10, coordinateRow114, coordinateRow15, coordinateRow65, coordinateRow31, coordinateRow16, coordinateRow50, coordinateRow32], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex84 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow145, coordinateRow146, coordinateRow147, coordinateRow148, coordinateRow149, coordinateRow150, coordinateRow151, coordinateRow152, coordinateRow153],
       ![coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow157, coordinateRow158, coordinateRow159, coordinateRow160, ![0, 0, -300, -300, 0, 0, 300, 0, 0], ![0, 0, 400, 400, 0, -400, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex85 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow145, coordinateRow146, coordinateRow147, coordinateRow148, coordinateRow149, coordinateRow150, coordinateRow151, coordinateRow152, ![(mkRat 19 500), (mkRat 19 500), (mkRat 19 250), (mkRat 19 250), (mkRat 19 250), (mkRat 31 200), (mkRat 31 200), (mkRat 193 1000), (mkRat 193 1000)]],
       ![coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow157, coordinateRow158, ![(mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2)], coordinateRow160, ![0, 0, 0, 0, 0, -300, 300, 0, 0], ![0, 0, (mkRat (-1000) 3), (mkRat (-1000) 3), 0, (mkRat 1000 3), 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex86 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow145, coordinateRow146, coordinateRow147, coordinateRow148, coordinateRow149, ![(mkRat 83 2200), (mkRat 83 2200), (mkRat 43 550), (mkRat 43 550), (mkRat 43 550), (mkRat 169 1100), (mkRat 169 1100), (mkRat 421 2200), (mkRat 421 2200)], coordinateRow150, coordinateRow151, coordinateRow153],
       ![![(mkRat 524 3), -92, -92, -92, -92, (mkRat 524 3), (mkRat 524 3), -92, -92], coordinateRow155, coordinateRow156, coordinateRow157, coordinateRow158, ![0, 0, (mkRat 1100 3), (mkRat 1100 3), 0, 0, (mkRat (-1100) 3), 0, 0], coordinateRow159, coordinateRow160, ![0, 0, 0, 0, 0, -400, 400, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 87 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex87 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow165, coordinateRow166, coordinateRow167, coordinateRow168, coordinateRow169],
       ![coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow174, coordinateRow175, ![0, 0, -160, 0, 0, -160, 0, 160, 0], coordinateRow176, coordinateRow177], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 88 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex88 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow165, coordinateRow166, coordinateRow167, coordinateRow169, coordinateRow178],
       ![coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow174, coordinateRow175, ![0, -160, 0, 0, 0, 0, -160, 160, 0], coordinateRow179, coordinateRow180], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 89 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex89 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow165, coordinateRow166, coordinateRow181, coordinateRow169, coordinateRow178],
       ![coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow174, coordinateRow182, coordinateRow183, coordinateRow179, coordinateRow184], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 90 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex90 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow185, coordinateRow165, coordinateRow166, coordinateRow168, coordinateRow169],
       ![coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow186, coordinateRow187, coordinateRow174, coordinateRow175, ![0, -180, 0, 0, 0, 0, -180, 180, 0], coordinateRow177], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 91 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex91 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow185, coordinateRow165, coordinateRow166, coordinateRow181, coordinateRow169],
       ![coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow186, coordinateRow187, coordinateRow174, coordinateRow182, coordinateRow183, coordinateRow188], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 92 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex92 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow165, coordinateRow166, coordinateRow189, coordinateRow167, coordinateRow168, coordinateRow169],
       ![coordinateRow170, coordinateRow171, coordinateRow190, coordinateRow174, coordinateRow175, coordinateRow191, ![0, 0, -160, 160, 0, 0, 0, 0, 0], coordinateRow176, coordinateRow177], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 93 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex93 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow165, coordinateRow166, coordinateRow189, coordinateRow167, coordinateRow169, coordinateRow178],
       ![coordinateRow170, coordinateRow171, coordinateRow190, coordinateRow174, coordinateRow175, coordinateRow191, ![0, -160, 0, 160, 0, 160, -160, 0, 0], coordinateRow179, coordinateRow180], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 94 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex94 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow165, coordinateRow166, coordinateRow189, coordinateRow169, coordinateRow178, coordinateRow192],
       ![coordinateRow170, coordinateRow171, coordinateRow190, coordinateRow174, coordinateRow175, ![0, -140, 0, 0, 0, 0, -140, 140, 0], coordinateRow179, coordinateRow193, ![0, 130, 0, -130, 0, -130, 130, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 95 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex95 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow165, coordinateRow166, coordinateRow181, coordinateRow169, coordinateRow178, coordinateRow192],
       ![coordinateRow170, coordinateRow171, coordinateRow190, coordinateRow174, coordinateRow182, coordinateRow183, coordinateRow179, coordinateRow193, coordinateRow194], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 96 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex96 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow195, coordinateRow185, coordinateRow165, coordinateRow181, coordinateRow169],
       ![coordinateRow170, coordinateRow196, coordinateRow172, coordinateRow186, coordinateRow197, coordinateRow187, coordinateRow174, coordinateRow198, coordinateRow188], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 97 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex97 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow195, coordinateRow165, coordinateRow181, coordinateRow169, coordinateRow178],
       ![coordinateRow170, coordinateRow196, coordinateRow172, coordinateRow173, coordinateRow197, coordinateRow174, coordinateRow198, coordinateRow179, coordinateRow184], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 98 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex98 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow161, coordinateRow162, coordinateRow163, coordinateRow195, coordinateRow165, coordinateRow181, coordinateRow169, coordinateRow178, coordinateRow192],
       ![coordinateRow170, coordinateRow196, coordinateRow190, coordinateRow197, coordinateRow174, coordinateRow198, coordinateRow179, coordinateRow193, coordinateRow194], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 99 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex99 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow161, coordinateRow199, coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow195, coordinateRow185, coordinateRow165, coordinateRow181],
       ![coordinateRow200, coordinateRow201, coordinateRow196, coordinateRow172, coordinateRow186, ![70, -70, 0, 0, 0, -70, 70, 0, 0], coordinateRow202, coordinateRow174, coordinateRow198], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 100 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex100 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow161, coordinateRow199, coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow185, coordinateRow165, coordinateRow166, coordinateRow181],
       ![coordinateRow200, coordinateRow201, ![(mkRat 262 5), (mkRat (-538) 5), (mkRat (-138) 5), (mkRat (-138) 5), (mkRat (-138) 5), (mkRat (-138) 5), (mkRat 262 5), (mkRat 262 5), (mkRat (-138) 5)], coordinateRow172, coordinateRow186, coordinateRow202, coordinateRow174, ![-130, 130, 0, 0, 0, 130, -130, 0, 0], coordinateRow203], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 101 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex101 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow161, coordinateRow199, coordinateRow163, coordinateRow164, coordinateRow185, coordinateRow165, ![(mkRat 97 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 117 2200), (mkRat 117 1100), (mkRat 331 2200), (mkRat 331 2200), (mkRat 107 550), (mkRat 107 550)], coordinateRow166, coordinateRow181],
       ![coordinateRow200, ![(mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10)], coordinateRow172, coordinateRow186, coordinateRow202, coordinateRow174, ![(mkRat (-1441) 20), (mkRat 2959 20), (mkRat 759 20), (mkRat 759 20), (mkRat 759 20), (mkRat 759 20), (mkRat (-1441) 20), (mkRat (-1441) 20), (mkRat 759 20)], ![(mkRat (-897) 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat 1703 20), (mkRat (-897) 20), (mkRat 1703 20), (mkRat (-897) 20)], coordinateRow203], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 102 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex102 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow206, coordinateRow207, coordinateRow208, coordinateRow209, coordinateRow210, coordinateRow211, coordinateRow212, ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 207 1400), (mkRat 69 350), (mkRat 143 700), (mkRat 143 700)], coordinateRow213],
       ![coordinateRow214, coordinateRow215, coordinateRow216, coordinateRow217, coordinateRow174, coordinateRow193, ![(mkRat 1703 20), (mkRat 1703 20), (mkRat 1703 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat 1703 20), (mkRat (-897) 20), (mkRat (-897) 20)], ![(mkRat (-917) 20), (mkRat (-917) 20), (mkRat (-917) 20), (mkRat (-917) 20), (mkRat 483 20), (mkRat (-917) 20), (mkRat (-2317) 20), (mkRat 3283 20), (mkRat 483 20)], ![(mkRat 393 10), (mkRat 393 10), (mkRat 393 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 103 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex103 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow206, coordinateRow207, coordinateRow208, coordinateRow209, coordinateRow210, coordinateRow211, coordinateRow212, coordinateRow218, coordinateRow213],
       ![coordinateRow214, coordinateRow215, coordinateRow216, coordinateRow217, coordinateRow174, coordinateRow193, ![(mkRat 1703 40), (mkRat 1703 40), (mkRat 1703 40), (mkRat (-3497) 40), (mkRat (-897) 40), (mkRat (-3497) 40), (mkRat (-897) 40), (mkRat 4303 40), (mkRat (-897) 40)], ![(mkRat 1441 40), (mkRat 1441 40), (mkRat 1441 40), (mkRat 1441 40), (mkRat (-759) 40), (mkRat 1441 40), (mkRat 3641 40), (mkRat (-5159) 40), (mkRat (-759) 40)], coordinateRow219], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 104 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex104 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow206, coordinateRow207, coordinateRow208, coordinateRow209, coordinateRow210, coordinateRow211, coordinateRow220, coordinateRow218, coordinateRow213],
       ![coordinateRow214, coordinateRow215, coordinateRow216, coordinateRow217, coordinateRow174, ![(mkRat 393 4), (mkRat 393 4), (mkRat (-207) 4), (mkRat (-207) 4), (mkRat (-207) 4), (mkRat (-807) 4), (mkRat (-207) 4), (mkRat 993 4), (mkRat (-207) 4)], ![(mkRat (-917) 10), (mkRat (-917) 10), (mkRat (-917) 10), (mkRat 1883 10), (mkRat 483 10), (mkRat 1883 10), (mkRat 483 10), (mkRat (-2317) 10), (mkRat 483 10)], coordinateRow221, coordinateRow219], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 105 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex105 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow206, coordinateRow207, coordinateRow208, coordinateRow209, coordinateRow210, coordinateRow222, coordinateRow220, coordinateRow218, coordinateRow213],
       ![coordinateRow214, coordinateRow215, coordinateRow216, coordinateRow217, ![(mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-1883) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat 917 20)], ![(mkRat (-393) 10), (mkRat (-393) 10), (mkRat 207 10), (mkRat 207 10), (mkRat 207 10), (mkRat 807 10), (mkRat 207 10), (mkRat (-993) 10), (mkRat 207 10)], coordinateRow223, coordinateRow221, coordinateRow219], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 106 in the 9-atom cover, part 39. -/
noncomputable def quadratureSimplex106 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow206, coordinateRow207, ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 69 1400), (mkRat 227 1400), (mkRat 69 350), (mkRat 69 350), (mkRat 69 350)], coordinateRow208, coordinateRow209, coordinateRow222, coordinateRow220, coordinateRow218, coordinateRow213],
       ![![(mkRat 124 5), (mkRat 124 5), (mkRat (-276) 5), (mkRat (-276) 5), (mkRat (-276) 5), (mkRat (-276) 5), (mkRat 124 5), (mkRat 124 5), (mkRat 124 5)], coordinateRow215, ![(mkRat (-917) 20), (mkRat (-917) 20), (mkRat 483 20), (mkRat 483 20), (mkRat 483 20), (mkRat 1883 20), (mkRat 483 20), (mkRat (-917) 20), (mkRat (-917) 20)], coordinateRow216, coordinateRow217, ![0, 0, 0, 0, 0, 0, 0, -60, 60], coordinateRow223, coordinateRow221, coordinateRow219], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 39, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(7, (mkRat 1400 13))], [(3, (mkRat 1600 13))], [(5, (mkRat 3600 13))], [(13, (mkRat 3200 13))], [(15, (mkRat 10 13))], [(1, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(16, (mkRat 8 13))], [(4, (mkRat 2200 13))]]
/-- At leaf 1 of the 9-atom cover, part 39, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(7, (mkRat 1400 13))], [(3, (mkRat 1600 13))], [(5, (mkRat 3600 13))], [(13, (mkRat 3200 13))], [(15, (mkRat 10 13))], [(17, (mkRat 11 13))], [(11, (mkRat 1600 13))], [(0, (mkRat 2200 13))], [(16, (mkRat 14 13))]]
/-- At leaf 2 of the 9-atom cover, part 39, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(7, (mkRat 1400 13))], [(3, (mkRat 1600 13))], [(5, (mkRat 3600 13))], [(13, (mkRat 3200 13))], [(6, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(17, 1)], [(0, (mkRat 2200 13))], [(1, (mkRat 2800 13))]]
/-- At leaf 3 of the 9-atom cover, part 39, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(7, (mkRat 1400 13))], [(3, (mkRat 1600 13))], [(5, (mkRat 3600 13))], [(17, (mkRat 8 13))], [(16, (mkRat 11 26))], [(11, (mkRat 1600 13))], [(18, (mkRat 4 13))], [(4, (mkRat 2200 13))], [(15, (mkRat 15 26))]]
/-- At leaf 4 of the 9-atom cover, part 39, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(7, (mkRat 1400 13))], [(3, (mkRat 1600 13))], [(5, (mkRat 3600 13))], [(17, (mkRat 8 13))], [(6, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(19, (mkRat 11 26))], [(18, (mkRat 7 13))], [(15, (mkRat 15 26))]]
/-- At leaf 5 of the 9-atom cover, part 39, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(7, (mkRat 1400 13))], [(3, (mkRat 1600 13))], [(5, (mkRat 3600 13))], [(12, (mkRat 3200 13))], [(6, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(19, (mkRat 17 13))], [(0, (mkRat 3000 13))]]
/-- At leaf 6 of the 9-atom cover, part 39, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(7, (mkRat 1400 13))], [(3, (mkRat 1600 13))], [(14, (mkRat 3600 13))], [(6, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(17, (mkRat 16 13))], [(12, (mkRat 2200 13))], [(18, (mkRat 2800 13))], [(13, (mkRat 3000 13))]]
/-- At leaf 7 of the 9-atom cover, part 39, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(7, (mkRat 1400 13))], [(3, (mkRat 1600 13))], [(14, (mkRat 3600 13))], [(16, (mkRat 11 26)), (17, (mkRat 11 26))], [(11, (mkRat 1600 13))], [(17, (mkRat 16 13))], [(18, (mkRat 1600 13))], [(4, (mkRat 2200 13))], [(13, (mkRat 3000 13))]]
/-- At leaf 8 of the 9-atom cover, part 39, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(7, (mkRat 1400 13))], [(3, (mkRat 1600 13))], [(14, (mkRat 3600 13))], [(6, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(6, (mkRat 6400 13)), (16, (mkRat 16 13)), (18, (mkRat 6400 13))], [(12, (mkRat 2200 13))], [(18, (mkRat 2800 13))], [(13, (mkRat 3000 13))]]
/-- At leaf 9 of the 9-atom cover, part 39, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(7, (mkRat 1400 13))], [(3, (mkRat 1600 13))], [(14, (mkRat 3600 13))], [(17, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(16, (mkRat 16 13)), (17, (mkRat 6400 13))], [(18, (mkRat 1600 13))], [(4, (mkRat 2200 13))], [(13, (mkRat 3000 13))]]
/-- At leaf 10 of the 9-atom cover, part 39, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(7, (mkRat 1400 13))], [(3, (mkRat 1600 13))], [(5, (mkRat 3600 13))], [(18, (mkRat 16 13))], [(11, (mkRat 1600 13))], [(6, (mkRat 1600 13))], [(4, (mkRat 2200 13))], [(16, (mkRat 14 13))], [(1, (mkRat 3000 13))]]
/-- At leaf 11 of the 9-atom cover, part 39, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(7, (mkRat 1400 13))], [(3, (mkRat 1600 13))], [(19, (mkRat 3600 13))], [(11, (mkRat 1600 13))], [(18, (mkRat 16 13))], [(6, (mkRat 1600 13))], [(4, (mkRat 2200 13))], [(17, (mkRat 2800 13))], [(1, (mkRat 3000 13))]]
/-- At leaf 12 of the 9-atom cover, part 39, these witnesses imply membership in simplex 83 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 83 ![[(10, (mkRat 1400 13))], [(3, (mkRat 1600 13))], [(19, (mkRat 1000 13))], [(11, (mkRat 1600 13))], [(5, (mkRat 3200 13))], [(6, (mkRat 1600 13))], [(4, (mkRat 2200 13))], [(17, (mkRat 2800 13))], [(1, (mkRat 3000 13))]]
/-- At leaf 13 of the 9-atom cover, part 39, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(7, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(15, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(5, (mkRat 3200 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 3400 13))], [(4, (mkRat 4000 13))], [(13, (mkRat 3000 13))]]
/-- At leaf 14 of the 9-atom cover, part 39, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(7, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(15, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(5, (mkRat 3200 13))], [(18, (mkRat 1600 13))], [(17, (mkRat 2200 13))], [(14, (mkRat 4000 13))], [(13, (mkRat 3000 13))]]
/-- At leaf 15 of the 9-atom cover, part 39, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(7, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(6, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(5, (mkRat 3200 13))], [(12, (mkRat 2200 13))], [(18, (mkRat 2800 13))], [(14, (mkRat 4000 13))], [(13, (mkRat 3000 13))]]
/-- At leaf 16 of the 9-atom cover, part 39, these witnesses imply membership in simplex 46 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 46 ![[(8, (mkRat 1400 13))], [(16, (mkRat 1000 13))], [(15, (mkRat 2200 13)), (16, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(5, (mkRat 3200 13))], [(18, (mkRat 1600 13))], [(17, (mkRat 2200 13))], [(3, (mkRat 4000 13))], [(13, (mkRat 3000 13))]]
/-- At leaf 17 of the 9-atom cover, part 39, these witnesses imply membership in simplex 53 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 53 ![[(8, (mkRat 1400 13))], [(16, (mkRat 1000 13))], [(6, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(5, (mkRat 3200 13))], [(12, (mkRat 2200 13))], [(18, (mkRat 2800 13))], [(3, (mkRat 4000 13))], [(13, (mkRat 3000 13))]]
/-- At leaf 18 of the 9-atom cover, part 39, these witnesses imply membership in simplex 47 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 47 ![[(8, (mkRat 1400 13))], [(16, (mkRat 1000 13))], [(15, (mkRat 2200 13)), (16, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(5, (mkRat 3200 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 3400 13))], [(4, (mkRat 4000 13))], [(13, (mkRat 3000 13))]]
/-- At leaf 19 of the 9-atom cover, part 39, these witnesses imply membership in simplex 46 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 46 ![[(8, (mkRat 1400 13))], [(15, (mkRat 1000 13)), (16, (mkRat 1000 13))], [(16, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(5, (mkRat 3200 13))], [(18, (mkRat 1600 13))], [(17, (mkRat 2200 13))], [(3, (mkRat 4000 13))], [(13, (mkRat 3000 13))]]
/-- At leaf 20 of the 9-atom cover, part 39, these witnesses imply membership in simplex 53 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 53 ![[(8, (mkRat 1400 13))], [(15, (mkRat 1000 13)), (16, (mkRat 1000 13))], [(6, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(5, (mkRat 3200 13))], [(12, (mkRat 2200 13))], [(18, (mkRat 2800 13))], [(3, (mkRat 4000 13))], [(13, (mkRat 3000 13))]]
/-- At leaf 21 of the 9-atom cover, part 39, these witnesses imply membership in simplex 47 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 47 ![[(8, (mkRat 1400 13))], [(15, (mkRat 1000 13)), (16, (mkRat 1000 13))], [(16, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(5, (mkRat 3200 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 3400 13))], [(4, (mkRat 4000 13))], [(13, (mkRat 3000 13))]]
/-- At leaf 22 of the 9-atom cover, part 39, these witnesses imply membership in simplex 78 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 78 ![[(10, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(15, (mkRat 1000 13))], [(11, (mkRat 1600 13))], [(5, (mkRat 3200 13))], [(12, (mkRat 1600 13))], [(18, (mkRat 3400 13))], [(4, (mkRat 4000 13))], [(13, (mkRat 3000 13))]]
/-- At leaf 23 of the 9-atom cover, part 39, these witnesses imply membership in simplex 77 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 77 ![[(10, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(15, (mkRat 1000 13))], [(11, (mkRat 1600 13))], [(5, (mkRat 3200 13))], [(6, (mkRat 1600 13))], [(18, (mkRat 2200 13))], [(17, (mkRat 4000 13))], [(13, (mkRat 3000 13))]]
/-- At leaf 24 of the 9-atom cover, part 39, these witnesses imply membership in simplex 83 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 83 ![[(10, (mkRat 1400 13))], [(3, (mkRat 1600 13))], [(15, (mkRat 1000 13))], [(11, (mkRat 1600 13))], [(5, (mkRat 3200 13))], [(6, (mkRat 1600 13))], [(4, (mkRat 2200 13))], [(17, (mkRat 2800 13))], [(1, (mkRat 3000 13))]]
/-- At leaf 25 of the 9-atom cover, part 39, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(7, (mkRat 1400 13))], [(15, (mkRat 1600 13))], [(17, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(12, (mkRat 1600 13))], [(18, (mkRat 3400 13))], [(4, (mkRat 4200 13))], [(14, (mkRat 3600 13))]]
/-- At leaf 26 of the 9-atom cover, part 39, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(7, (mkRat 1400 13))], [(15, (mkRat 1600 13))], [(1, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(18, (mkRat 3000 13))], [(12, (mkRat 1600 13))], [(16, (mkRat 4200 13))], [(14, (mkRat 3600 13))]]
/-- At leaf 27 of the 9-atom cover, part 39, these witnesses imply membership in simplex 74 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 74 ![[(10, (mkRat 1400 13))], [(15, (mkRat 1600 13)), (17, (mkRat 1600 13))], [(17, (mkRat 1000 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(12, (mkRat 1600 13))], [(1, (mkRat 3400 13))], [(4, (mkRat 4200 13))], [(14, (mkRat 3600 13))]]
/-- At leaf 28 of the 9-atom cover, part 39, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(7, (mkRat 1400 13))], [(3, (mkRat 1600 13))], [(2, (mkRat 3600 13))], [(17, (mkRat 10 13))], [(1, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(4, (mkRat 3000 13))], [(14, (mkRat 2400 13))], [(0, (mkRat 1600 13))]]
/-- At leaf 29 of the 9-atom cover, part 39, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(7, (mkRat 1400 13))], [(3, (mkRat 1600 13))], [(18, (mkRat 3600 13))], [(1, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(17, (mkRat 16 13))], [(4, (mkRat 3000 13))], [(14, (mkRat 2400 13))], [(12, (mkRat 1600 13))]]
/-- At leaf 30 of the 9-atom cover, part 39, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(7, (mkRat 1400 13))], [(15, (mkRat 1600 13))], [(1, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(4, (mkRat 3000 13))], [(16, (mkRat 2400 13))], [(12, (mkRat 1600 13))], [(18, (mkRat 3600 13))]]
/-- At leaf 31 of the 9-atom cover, part 39, these witnesses imply membership in simplex 43 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 43 ![[(8, (mkRat 1400 13))], [(15, (mkRat 1000 13))], [(17, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(12, (mkRat 1600 13))], [(16, (mkRat 3400 13))], [(4, (mkRat 4200 13))], [(14, (mkRat 3600 13))]]
/-- At leaf 32 of the 9-atom cover, part 39, these witnesses imply membership in simplex 74 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 74 ![[(10, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(15, (mkRat 1000 13)), (17, (mkRat 1000 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(12, (mkRat 1600 13))], [(1, (mkRat 3400 13))], [(4, (mkRat 4200 13))], [(14, (mkRat 3600 13))]]
/-- At leaf 33 of the 9-atom cover, part 39, these witnesses imply membership in simplex 50 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 50 ![[(8, (mkRat 1400 13))], [(15, (mkRat 1000 13))], [(1, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(4, (mkRat 3000 13))], [(17, (mkRat 2400 13))], [(12, (mkRat 1600 13))], [(3, (mkRat 3600 13))]]
/-- At leaf 34 of the 9-atom cover, part 39, these witnesses imply membership in simplex 49 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 49 ![[(8, (mkRat 1400 13))], [(15, (mkRat 1000 13))], [(1, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(16, (mkRat 3000 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 4200 13))], [(14, (mkRat 3600 13))]]
/-- At leaf 35 of the 9-atom cover, part 39, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(7, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(17, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(12, (mkRat 1600 13))], [(19, (mkRat 3400 13))], [(13, (mkRat 4200 13))], [(14, (mkRat 4000 13))]]
/-- At leaf 36 of the 9-atom cover, part 39, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(7, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(17, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(18, (mkRat 1600 13))], [(19, (mkRat 2200 13))], [(13, (mkRat 4200 13))], [(15, (mkRat 4000 13))]]
/-- At leaf 37 of the 9-atom cover, part 39, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(7, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(6, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(13, (mkRat 3000 13))], [(12, (mkRat 2200 13))], [(19, (mkRat 2800 13))], [(13, (mkRat 4000 13)), (15, (mkRat 4000 13))]]
/-- At leaf 38 of the 9-atom cover, part 39, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(7, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(6, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(18, (mkRat 3000 13))], [(12, (mkRat 2200 13))], [(19, (mkRat 4200 13))], [(15, (mkRat 4000 13)), (18, (mkRat 4000 13))]]
/-- At leaf 39 of the 9-atom cover, part 39, these witnesses imply membership in simplex 75 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 75 ![[(10, (mkRat 1400 13))], [(16, (mkRat 1600 13)), (17, (mkRat 1600 13))], [(17, (mkRat 1000 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(12, (mkRat 1600 13))], [(18, (mkRat 3400 13))], [(13, (mkRat 4200 13))], [(14, (mkRat 4000 13))]]
/-- At leaf 40 of the 9-atom cover, part 39, these witnesses imply membership in simplex 76 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 76 ![[(10, (mkRat 1400 13))], [(16, (mkRat 1600 13)), (17, (mkRat 1600 13))], [(17, (mkRat 1000 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(6, (mkRat 1600 13))], [(18, (mkRat 2200 13))], [(13, (mkRat 4200 13))], [(1, (mkRat 4000 13))]]
/-- At leaf 41 of the 9-atom cover, part 39, these witnesses imply membership in simplex 45 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 45 ![[(8, (mkRat 1400 13))], [(16, (mkRat 1000 13))], [(17, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(18, (mkRat 1600 13))], [(19, (mkRat 2200 13))], [(13, (mkRat 4200 13))], [(20, (mkRat 4000 13))]]
/-- At leaf 42 of the 9-atom cover, part 39, these witnesses imply membership in simplex 48 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 48 ![[(8, (mkRat 1400 13))], [(16, (mkRat 1000 13))], [(1, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(20, (mkRat 3000 13))], [(18, (mkRat 1600 13)), (20, (mkRat 1600 13))], [(14, (mkRat 2200 13))], [(3, (mkRat 4200 13))]]
/-- At leaf 43 of the 9-atom cover, part 39, these witnesses imply membership in simplex 44 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 44 ![[(8, (mkRat 1400 13))], [(16, (mkRat 1000 13))], [(17, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(12, (mkRat 1600 13))], [(19, (mkRat 3400 13))], [(13, (mkRat 4200 13))], [(14, (mkRat 4000 13))]]
/-- At leaf 44 of the 9-atom cover, part 39, these witnesses imply membership in simplex 48 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 48 ![[(8, (mkRat 1400 13))], [(16, (mkRat 1000 13))], [(1, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(18, (mkRat 3000 13)), (19, (mkRat 3000 13))], [(19, (mkRat 1600 13))], [(14, (mkRat 2200 13))], [(3, (mkRat 4200 13))]]
/-- At leaf 45 of the 9-atom cover, part 39, these witnesses imply membership in simplex 51 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 51 ![[(8, (mkRat 1400 13))], [(16, (mkRat 1000 13))], [(6, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(13, (mkRat 3000 13))], [(12, (mkRat 2200 13))], [(20, (mkRat 2800 13))], [(3, (mkRat 4000 13))]]
/-- At leaf 46 of the 9-atom cover, part 39, these witnesses imply membership in simplex 52 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 52 ![[(8, (mkRat 1400 13))], [(16, (mkRat 1000 13))], [(6, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(18, (mkRat 3000 13))], [(12, (mkRat 2200 13))], [(20, (mkRat 4200 13))], [(19, (mkRat 4000 13))]]
/-- At leaf 47 of the 9-atom cover, part 39, these witnesses imply membership in simplex 75 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 75 ![[(10, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(16, (mkRat 1000 13)), (17, (mkRat 1000 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(12, (mkRat 1600 13))], [(18, (mkRat 3400 13))], [(13, (mkRat 4200 13))], [(14, (mkRat 4000 13))]]
/-- At leaf 48 of the 9-atom cover, part 39, these witnesses imply membership in simplex 76 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 76 ![[(10, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(16, (mkRat 1000 13)), (17, (mkRat 1000 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(6, (mkRat 1600 13))], [(18, (mkRat 2200 13))], [(13, (mkRat 4200 13))], [(1, (mkRat 4000 13))]]
/-- At leaf 49 of the 9-atom cover, part 39, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(7, (mkRat 1400 13))], [(3, (mkRat 1600 13))], [(2, (mkRat 3600 13))], [(17, (mkRat 10 13))], [(1, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(13, (mkRat 3000 13))], [(18, (mkRat 8 13))], [(14, (mkRat 2200 13))]]
/-- At leaf 50 of the 9-atom cover, part 39, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(7, (mkRat 1400 13))], [(3, (mkRat 1600 13))], [(2, (mkRat 3600 13))], [(17, (mkRat 10 13))], [(19, (mkRat 11 13))], [(11, (mkRat 1600 13))], [(13, (mkRat 3000 13))], [(0, (mkRat 2200 13))], [(18, (mkRat 14 13))]]
/-- At leaf 51 of the 9-atom cover, part 39, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(7, (mkRat 1400 13))], [(3, (mkRat 1600 13))], [(2, (mkRat 3600 13))], [(6, (mkRat 2000 13))], [(11, (mkRat 1600 13))], [(13, (mkRat 3000 13))], [(19, 1)], [(0, (mkRat 2200 13))], [(1, (mkRat 2800 13))]]
/-- At leaf 52 of the 9-atom cover, part 39, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(7, (mkRat 1400 13))], [(3, (mkRat 1600 13))], [(16, (mkRat 3600 13))], [(1, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(17, (mkRat 16 13))], [(13, (mkRat 3000 13))], [(18, (mkRat 1600 13))], [(14, (mkRat 2200 13))]]
/-- At leaf 53 of the 9-atom cover, part 39, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(7, (mkRat 1400 13))], [(3, (mkRat 1600 13))], [(16, (mkRat 3600 13))], [(6, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(17, (mkRat 16 13))], [(13, (mkRat 3000 13))], [(12, (mkRat 2200 13))], [(18, (mkRat 2800 13))]]
/-- At leaf 54 of the 9-atom cover, part 39, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(7, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(1, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(15, (mkRat 3000 13))], [(18, (mkRat 1600 13))], [(14, (mkRat 2200 13))], [(16, (mkRat 4200 13))]]
/-- At leaf 55 of the 9-atom cover, part 39, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(7, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(6, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(13, (mkRat 3000 13))], [(12, (mkRat 2200 13))], [(19, (mkRat 2800 13))], [(16, (mkRat 4000 13))]]
/-- At leaf 56 of the 9-atom cover, part 39, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(7, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(6, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(15, (mkRat 3000 13)), (18, (mkRat 3000 13))], [(12, (mkRat 2200 13))], [(19, (mkRat 4200 13))], [(18, (mkRat 4000 13))]]
/-- At leaf 57 of the 9-atom cover, part 39, these witnesses imply membership in simplex 48 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 48 ![[(8, (mkRat 1400 13))], [(17, (mkRat 1000 13))], [(1, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(15, (mkRat 3000 13)), (17, (mkRat 3000 13))], [(18, (mkRat 1600 13))], [(14, (mkRat 2200 13))], [(3, (mkRat 4200 13))]]
/-- At leaf 58 of the 9-atom cover, part 39, these witnesses imply membership in simplex 51 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 51 ![[(8, (mkRat 1400 13))], [(17, (mkRat 1000 13))], [(6, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(13, (mkRat 3000 13))], [(12, (mkRat 2200 13))], [(19, (mkRat 2800 13))], [(3, (mkRat 4000 13))]]
/-- At leaf 59 of the 9-atom cover, part 39, these witnesses imply membership in simplex 52 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 52 ![[(8, (mkRat 1400 13))], [(17, (mkRat 1000 13))], [(6, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(15, (mkRat 3000 13)), (17, (mkRat 3000 13)), (18, (mkRat 3000 13))], [(12, (mkRat 2200 13))], [(19, (mkRat 4200 13))], [(18, (mkRat 4000 13))]]
/-- At leaf 60 of the 9-atom cover, part 39, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(8, (mkRat 1400 13))], [(15, (mkRat 1000 13))], [(12, (mkRat 1600 13))], [(16, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(17, (mkRat 3400 13))], [(4, (mkRat 4200 13))], [(13, (mkRat 3600 13))]]
/-- At leaf 61 of the 9-atom cover, part 39, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(8, (mkRat 1400 13))], [(15, (mkRat 1000 13))], [(12, (mkRat 1600 13))], [(14, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(4, (mkRat 3000 13))], [(18, (mkRat 2400 13))], [(3, (mkRat 3600 13))]]
/-- At leaf 62 of the 9-atom cover, part 39, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(8, (mkRat 1400 13))], [(15, (mkRat 1000 13))], [(12, (mkRat 1600 13))], [(14, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(17, (mkRat 3000 13))], [(18, (mkRat 4200 13))], [(13, (mkRat 3600 13))]]
/-- At leaf 63 of the 9-atom cover, part 39, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(8, (mkRat 1400 13))], [(15, (mkRat 1000 13))], [(17, (mkRat 1600 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(16, (mkRat 2800 13))], [(14, (mkRat 3400 13))], [(4, (mkRat 4200 13))], [(13, (mkRat 3600 13))]]
/-- At leaf 64 of the 9-atom cover, part 39, these witnesses imply membership in simplex 79 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 79 ![[(10, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(15, (mkRat 1000 13)), (17, (mkRat 1000 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(12, (mkRat 2800 13))], [(14, (mkRat 3400 13))], [(4, (mkRat 4200 13))], [(13, (mkRat 3600 13))]]
/-- At leaf 65 of the 9-atom cover, part 39, these witnesses imply membership in simplex 57 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 57 ![[(9, (mkRat 1400 13))], [(15, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(16, (mkRat 3400 13))], [(4, (mkRat 4200 13))], [(13, (mkRat 3600 13))]]
/-- At leaf 66 of the 9-atom cover, part 39, these witnesses imply membership in simplex 62 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 62 ![[(9, (mkRat 1400 13))], [(15, (mkRat 1600 13))], [(18, (mkRat 1600 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(17, (mkRat 2800 13))], [(14, (mkRat 3400 13))], [(4, (mkRat 4200 13))], [(13, (mkRat 3600 13))]]
/-- At leaf 67 of the 9-atom cover, part 39, these witnesses imply membership in simplex 79 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 79 ![[(10, (mkRat 1400 13))], [(15, (mkRat 1600 13)), (18, (mkRat 1600 13))], [(18, (mkRat 1000 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(12, (mkRat 2800 13))], [(14, (mkRat 3400 13))], [(4, (mkRat 4200 13))], [(13, (mkRat 3600 13))]]
/-- At leaf 68 of the 9-atom cover, part 39, these witnesses imply membership in simplex 60 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 60 ![[(9, (mkRat 1400 13))], [(15, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(14, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(4, (mkRat 3000 13))], [(18, (mkRat 2400 13))], [(17, (mkRat 3600 13))]]
/-- At leaf 69 of the 9-atom cover, part 39, these witnesses imply membership in simplex 61 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 61 ![[(9, (mkRat 1400 13))], [(15, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(14, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(16, (mkRat 3000 13))], [(18, (mkRat 4200 13))], [(13, (mkRat 3600 13))]]
/-- At leaf 70 of the 9-atom cover, part 39, these witnesses imply membership in simplex 71 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 71 ![[(9, (mkRat 1400 13))], [(3, (mkRat 1600 13))], [(17, (mkRat 3600 13))], [(12, (mkRat 1600 13))], [(14, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(0, (mkRat 3200 13))], [(4, (mkRat 3000 13))], [(13, (mkRat 2400 13))]]
/-- At leaf 71 of the 9-atom cover, part 39, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(8, (mkRat 1400 13))], [(15, (mkRat 1000 13))], [(1, (mkRat 1600 13))], [(14, (mkRat 1800 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(4, (mkRat 3000 13))], [(17, (mkRat 2400 13))], [(3, (mkRat 3600 13))]]
/-- At leaf 72 of the 9-atom cover, part 39, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(8, (mkRat 1400 13))], [(15, (mkRat 1000 13))], [(1, (mkRat 1600 13))], [(14, (mkRat 1800 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(16, (mkRat 3000 13))], [(17, (mkRat 4200 13))], [(6, (mkRat 3600 13))]]
/-- At leaf 73 of the 9-atom cover, part 39, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(8, (mkRat 1400 13))], [(15, (mkRat 1000 13))], [(18, (mkRat 1600 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(17, (mkRat 2800 13))], [(14, (mkRat 3000 13))], [(4, (mkRat 4200 13))], [(6, (mkRat 3600 13))]]
/-- At leaf 74 of the 9-atom cover, part 39, these witnesses imply membership in simplex 81 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 81 ![[(10, (mkRat 1400 13))], [(18, (mkRat 1600 13))], [(15, (mkRat 1000 13)), (18, (mkRat 1000 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(1, (mkRat 2800 13))], [(14, (mkRat 3000 13))], [(4, (mkRat 4200 13))], [(6, (mkRat 3600 13))]]
/-- At leaf 75 of the 9-atom cover, part 39, these witnesses imply membership in simplex 42 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 42 ![[(8, (mkRat 1400 13))], [(15, (mkRat 1000 13))], [(1, (mkRat 1600 13))], [(17, (mkRat 1800 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(16, (mkRat 3000 13))], [(4, (mkRat 4200 13))], [(6, (mkRat 3600 13))]]
/-- At leaf 76 of the 9-atom cover, part 39, these witnesses imply membership in simplex 66 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 66 ![[(9, (mkRat 1400 13))], [(15, (mkRat 1600 13))], [(1, (mkRat 1600 13))], [(14, (mkRat 1800 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(4, (mkRat 3000 13))], [(18, (mkRat 2400 13))], [(17, (mkRat 3600 13))]]
/-- At leaf 77 of the 9-atom cover, part 39, these witnesses imply membership in simplex 67 from the active inequalities. -/
noncomputable def coverLeaf77 : CubeRootPolytopeCutTree 8 :=
  .simplex 67 ![[(9, (mkRat 1400 13))], [(15, (mkRat 1600 13))], [(1, (mkRat 1600 13))], [(14, (mkRat 1800 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(16, (mkRat 3000 13))], [(18, (mkRat 4200 13))], [(6, (mkRat 3600 13))]]
/-- At leaf 78 of the 9-atom cover, part 39, these witnesses imply membership in simplex 72 from the active inequalities. -/
noncomputable def coverLeaf78 : CubeRootPolytopeCutTree 8 :=
  .simplex 72 ![[(9, (mkRat 1400 13))], [(3, (mkRat 1600 13))], [(17, (mkRat 3600 13))], [(1, (mkRat 1600 13))], [(14, (mkRat 1800 13))], [(11, (mkRat 1600 13))], [(0, (mkRat 3200 13))], [(4, (mkRat 3000 13))], [(6, (mkRat 2400 13))]]
/-- At leaf 79 of the 9-atom cover, part 39, these witnesses imply membership in simplex 64 from the active inequalities. -/
noncomputable def coverLeaf79 : CubeRootPolytopeCutTree 8 :=
  .simplex 64 ![[(9, (mkRat 1400 13))], [(15, (mkRat 1600 13))], [(18, (mkRat 1600 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(17, (mkRat 2800 13))], [(14, (mkRat 3000 13))], [(4, (mkRat 4200 13))], [(6, (mkRat 3600 13))]]
/-- At leaf 80 of the 9-atom cover, part 39, these witnesses imply membership in simplex 81 from the active inequalities. -/
noncomputable def coverLeaf80 : CubeRootPolytopeCutTree 8 :=
  .simplex 81 ![[(10, (mkRat 1400 13))], [(15, (mkRat 1600 13)), (18, (mkRat 1600 13))], [(18, (mkRat 1000 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(1, (mkRat 2800 13))], [(14, (mkRat 3000 13))], [(4, (mkRat 4200 13))], [(6, (mkRat 3600 13))]]
/-- At leaf 81 of the 9-atom cover, part 39, these witnesses imply membership in simplex 68 from the active inequalities. -/
noncomputable def coverLeaf81 : CubeRootPolytopeCutTree 8 :=
  .simplex 68 ![[(9, (mkRat 1400 13))], [(15, (mkRat 1600 13))], [(1, (mkRat 1600 13))], [(17, (mkRat 1800 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(16, (mkRat 3000 13))], [(4, (mkRat 4200 13))], [(6, (mkRat 3600 13))]]
/-- At leaf 82 of the 9-atom cover, part 39, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf82 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(8, (mkRat 1400 13))], [(16, (mkRat 1000 13))], [(12, (mkRat 1600 13))], [(6, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(5, (mkRat 3200 13))], [(18, (mkRat 2800 13))], [(3, (mkRat 4000 13))], [(14, (mkRat 3000 13))]]
/-- At leaf 83 of the 9-atom cover, part 39, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf83 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(8, (mkRat 1400 13))], [(16, (mkRat 1000 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(5, (mkRat 3200 13))], [(18, (mkRat 3400 13))], [(4, (mkRat 4000 13))], [(14, (mkRat 3000 13))]]
/-- At leaf 84 of the 9-atom cover, part 39, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf84 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(8, (mkRat 1400 13))], [(16, (mkRat 1000 13))], [(18, (mkRat 1600 13))], [(11, (mkRat 1600 13))], [(5, (mkRat 3200 13))], [(17, (mkRat 2800 13))], [(6, (mkRat 3400 13))], [(4, (mkRat 4000 13))], [(14, (mkRat 3000 13))]]
/-- At leaf 85 of the 9-atom cover, part 39, these witnesses imply membership in simplex 82 from the active inequalities. -/
noncomputable def coverLeaf85 : CubeRootPolytopeCutTree 8 :=
  .simplex 82 ![[(10, (mkRat 1400 13))], [(18, (mkRat 1600 13))], [(16, (mkRat 1000 13)), (18, (mkRat 1000 13))], [(11, (mkRat 1600 13))], [(5, (mkRat 3200 13))], [(12, (mkRat 2800 13))], [(6, (mkRat 3400 13))], [(4, (mkRat 4000 13))], [(14, (mkRat 3000 13))]]
/-- At leaf 86 of the 9-atom cover, part 39, these witnesses imply membership in simplex 59 from the active inequalities. -/
noncomputable def coverLeaf86 : CubeRootPolytopeCutTree 8 :=
  .simplex 59 ![[(9, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(5, (mkRat 3200 13))], [(15, (mkRat 3400 13))], [(4, (mkRat 4000 13))], [(14, (mkRat 3000 13))]]
/-- At leaf 87 of the 9-atom cover, part 39, these witnesses imply membership in simplex 65 from the active inequalities. -/
noncomputable def coverLeaf87 : CubeRootPolytopeCutTree 8 :=
  .simplex 65 ![[(9, (mkRat 1400 13))], [(16, (mkRat 1600 13))], [(18, (mkRat 1600 13))], [(11, (mkRat 1600 13))], [(5, (mkRat 3200 13))], [(17, (mkRat 2800 13))], [(6, (mkRat 3400 13))], [(4, (mkRat 4000 13))], [(14, (mkRat 3000 13))]]
/-- At leaf 88 of the 9-atom cover, part 39, these witnesses imply membership in simplex 82 from the active inequalities. -/
noncomputable def coverLeaf88 : CubeRootPolytopeCutTree 8 :=
  .simplex 82 ![[(10, (mkRat 1400 13))], [(16, (mkRat 1600 13)), (18, (mkRat 1600 13))], [(18, (mkRat 1000 13))], [(11, (mkRat 1600 13))], [(5, (mkRat 3200 13))], [(12, (mkRat 2800 13))], [(6, (mkRat 3400 13))], [(4, (mkRat 4000 13))], [(14, (mkRat 3000 13))]]
/-- At leaf 89 of the 9-atom cover, part 39, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf89 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(8, (mkRat 1400 13))], [(17, (mkRat 1000 13))], [(12, (mkRat 1600 13))], [(6, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(5, (mkRat 3200 13))], [(15, (mkRat 2800 13)), (17, (mkRat 2800 13))], [(3, (mkRat 4000 13))], [(14, (mkRat 3000 13))]]
/-- At leaf 90 of the 9-atom cover, part 39, these witnesses imply membership in simplex 56 from the active inequalities. -/
noncomputable def coverLeaf90 : CubeRootPolytopeCutTree 8 :=
  .simplex 56 ![[(9, (mkRat 1400 13))], [(17, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(6, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(5, (mkRat 3200 13))], [(15, (mkRat 2800 13))], [(16, (mkRat 4000 13))], [(14, (mkRat 3000 13))]]
/-- At leaf 91 of the 9-atom cover, part 39, these witnesses imply membership in simplex 70 from the active inequalities. -/
noncomputable def coverLeaf91 : CubeRootPolytopeCutTree 8 :=
  .simplex 70 ![[(9, (mkRat 1400 13))], [(3, (mkRat 1600 13))], [(16, (mkRat 3600 13))], [(12, (mkRat 1600 13))], [(6, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(17, (mkRat 16 13))], [(4, (mkRat 2800 13))], [(14, (mkRat 3000 13))]]
/-- At leaf 92 of the 9-atom cover, part 39, these witnesses imply membership in simplex 73 from the active inequalities. -/
noncomputable def coverLeaf92 : CubeRootPolytopeCutTree 8 :=
  .simplex 73 ![[(9, (mkRat 1400 13))], [(3, (mkRat 1600 13))], [(5, (mkRat 3600 13))], [(12, (mkRat 1600 13))], [(6, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(4, (mkRat 2800 13))], [(17, (mkRat 17 13))], [(0, (mkRat 3000 13))]]
/-- At leaf 93 of the 9-atom cover, part 39, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf93 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(8, (mkRat 1400 13))], [(15, (mkRat 1000 13))], [(12, (mkRat 1600 13))], [(6, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(14, (mkRat 3000 13))], [(17, (mkRat 2800 13))], [(3, (mkRat 4000 13))]]
/-- At leaf 94 of the 9-atom cover, part 39, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf94 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(8, (mkRat 1400 13))], [(15, (mkRat 1000 13))], [(12, (mkRat 1600 13))], [(6, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(16, (mkRat 3000 13))], [(17, (mkRat 4200 13))], [(13, (mkRat 4000 13))]]
/-- At leaf 95 of the 9-atom cover, part 39, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf95 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(8, (mkRat 1400 13))], [(15, (mkRat 1000 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(16, (mkRat 3400 13))], [(14, (mkRat 4200 13))], [(13, (mkRat 4000 13))]]
/-- At leaf 96 of the 9-atom cover, part 39, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf96 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(8, (mkRat 1400 13))], [(15, (mkRat 1000 13))], [(18, (mkRat 1600 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(17, (mkRat 2800 13))], [(6, (mkRat 3400 13))], [(14, (mkRat 4200 13))], [(13, (mkRat 4000 13))]]
/-- At leaf 97 of the 9-atom cover, part 39, these witnesses imply membership in simplex 80 from the active inequalities. -/
noncomputable def coverLeaf97 : CubeRootPolytopeCutTree 8 :=
  .simplex 80 ![[(10, (mkRat 1400 13))], [(18, (mkRat 1600 13))], [(15, (mkRat 1000 13)), (18, (mkRat 1000 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(12, (mkRat 2800 13))], [(6, (mkRat 3400 13))], [(14, (mkRat 4200 13))], [(13, (mkRat 4000 13))]]
/-- At leaf 98 of the 9-atom cover, part 39, these witnesses imply membership in simplex 58 from the active inequalities. -/
noncomputable def coverLeaf98 : CubeRootPolytopeCutTree 8 :=
  .simplex 58 ![[(9, (mkRat 1400 13))], [(15, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(16, (mkRat 3400 13))], [(14, (mkRat 4200 13))], [(13, (mkRat 4000 13))]]
/-- At leaf 99 of the 9-atom cover, part 39, these witnesses imply membership in simplex 63 from the active inequalities. -/
noncomputable def coverLeaf99 : CubeRootPolytopeCutTree 8 :=
  .simplex 63 ![[(9, (mkRat 1400 13))], [(15, (mkRat 1600 13))], [(18, (mkRat 1600 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(17, (mkRat 2800 13))], [(6, (mkRat 3400 13))], [(14, (mkRat 4200 13))], [(13, (mkRat 4000 13))]]
/-- At leaf 100 of the 9-atom cover, part 39, these witnesses imply membership in simplex 80 from the active inequalities. -/
noncomputable def coverLeaf100 : CubeRootPolytopeCutTree 8 :=
  .simplex 80 ![[(10, (mkRat 1400 13))], [(15, (mkRat 1600 13)), (18, (mkRat 1600 13))], [(18, (mkRat 1000 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(12, (mkRat 2800 13))], [(6, (mkRat 3400 13))], [(14, (mkRat 4200 13))], [(13, (mkRat 4000 13))]]
/-- At leaf 101 of the 9-atom cover, part 39, these witnesses imply membership in simplex 54 from the active inequalities. -/
noncomputable def coverLeaf101 : CubeRootPolytopeCutTree 8 :=
  .simplex 54 ![[(9, (mkRat 1400 13))], [(15, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(6, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(14, (mkRat 3000 13))], [(17, (mkRat 2800 13))], [(18, (mkRat 4000 13))]]
/-- At leaf 102 of the 9-atom cover, part 39, these witnesses imply membership in simplex 69 from the active inequalities. -/
noncomputable def coverLeaf102 : CubeRootPolytopeCutTree 8 :=
  .simplex 69 ![[(9, (mkRat 1400 13))], [(3, (mkRat 1600 13))], [(18, (mkRat 3600 13))], [(12, (mkRat 1600 13))], [(6, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(0, (mkRat 3200 13))], [(14, (mkRat 3000 13))], [(13, (mkRat 2800 13))]]
/-- At leaf 103 of the 9-atom cover, part 39, these witnesses imply membership in simplex 55 from the active inequalities. -/
noncomputable def coverLeaf103 : CubeRootPolytopeCutTree 8 :=
  .simplex 55 ![[(9, (mkRat 1400 13))], [(15, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(6, (mkRat 2200 13))], [(11, (mkRat 1600 13))], [(2, (mkRat 3200 13))], [(16, (mkRat 3000 13))], [(17, (mkRat 4200 13))], [(13, (mkRat 4000 13))]]
/-- At leaf 104 of the 9-atom cover, part 39, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf104 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(5, (mkRat 800 3))], [(9, (mkRat 400 3))], [(8, (mkRat 500 3))], [(7, (mkRat 700 3))], [(6, 300)], [(1, (mkRat 1300 3))], [(4, 300)], [(10, 300)], [(11, 400)]]
/-- At leaf 105 of the 9-atom cover, part 39, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf105 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(5, (mkRat 800 3))], [(9, (mkRat 400 3))], [(8, (mkRat 500 3))], [(7, (mkRat 700 3))], [(6, 300)], [(3, (mkRat 1300 3))], [(4, 300)], [(2, 300)], [(11, (mkRat 1000 3))]]
/-- At leaf 106 of the 9-atom cover, part 39, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf106 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(0, (mkRat 800 3))], [(9, (mkRat 400 3))], [(8, (mkRat 500 3))], [(7, (mkRat 700 3))], [(6, 300)], [(10, (mkRat 1100 3))], [(1, (mkRat 1300 3))], [(4, 300)], [(2, 400)]]
/-- At leaf 107 of the 9-atom cover, part 39, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf107 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(8, 70)], [(10, 80)], [(2, 50)], [(12, 70)], [(9, 70)], [(5, 130)], [(11, 160)], [(14, 180)], [(0, 170)]]
/-- At leaf 108 of the 9-atom cover, part 39, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf108 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(8, 70)], [(10, 80)], [(2, 50)], [(12, 70)], [(9, 70)], [(5, 130)], [(13, 160)], [(4, 170)], [(14, 150)]]
/-- At leaf 109 of the 9-atom cover, part 39, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf109 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(8, 70)], [(10, 80)], [(2, 50)], [(12, 70)], [(9, 70)], [(14, 130)], [(13, 120)], [(4, 170)], [(11, 150)]]
/-- At leaf 110 of the 9-atom cover, part 39, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf110 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(8, 70)], [(6, 80)], [(2, 50)], [(12, 70)], [(14, 70)], [(9, 70)], [(5, 120)], [(4, 170)], [(11, 150)]]
/-- At leaf 111 of the 9-atom cover, part 39, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf111 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(8, 70)], [(10, 80)], [(7, 50)], [(9, 70)], [(5, 130)], [(12, 140)], [(3, 160)], [(14, 180)], [(0, 170)]]
/-- At leaf 112 of the 9-atom cover, part 39, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf112 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(8, 70)], [(10, 80)], [(7, 50)], [(9, 70)], [(5, 130)], [(12, 140)], [(15, 160)], [(4, 170)], [(14, 150)]]
/-- At leaf 113 of the 9-atom cover, part 39, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf113 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(8, 70)], [(10, 80)], [(7, 50)], [(9, 70)], [(5, 130)], [(13, 140)], [(4, 170)], [(3, 150)], [(15, 130)]]
/-- At leaf 114 of the 9-atom cover, part 39, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf114 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(8, 70)], [(10, 80)], [(7, 50)], [(9, 70)], [(14, 130)], [(13, 120)], [(4, 170)], [(3, 150)], [(12, 130)]]
/-- At leaf 115 of the 9-atom cover, part 39, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf115 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(8, 70)], [(6, 80)], [(7, 50)], [(14, 70)], [(9, 70)], [(5, 120)], [(4, 170)], [(3, 150)], [(12, 130)]]
/-- At leaf 116 of the 9-atom cover, part 39, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf116 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(8, 70)], [(10, 80)], [(2, 50)], [(3, 70)], [(11, 90)], [(9, 70)], [(5, 130)], [(13, 180)], [(0, 170)]]
/-- At leaf 117 of the 9-atom cover, part 39, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf117 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(8, 70)], [(10, 80)], [(2, 50)], [(3, 70)], [(11, 90)], [(9, 70)], [(14, 130)], [(13, 120)], [(12, 170)]]
/-- At leaf 118 of the 9-atom cover, part 39, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf118 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(8, 70)], [(6, 80)], [(2, 50)], [(3, 70)], [(14, 70)], [(11, 90)], [(9, 70)], [(5, 120)], [(12, 170)]]
/-- At leaf 119 of the 9-atom cover, part 39, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf119 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(1, 70)], [(12, 60)], [(6, 80)], [(2, 50)], [(3, 70)], [(13, 70)], [(4, 90)], [(9, 70)], [(5, 120)]]
/-- At leaf 120 of the 9-atom cover, part 39, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf120 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(1, 70)], [(12, 60)], [(14, (mkRat 2 5))], [(2, 50)], [(3, 70)], [(4, 90)], [(9, 70)], [(13, 130)], [(0, 120)]]
/-- At leaf 121 of the 9-atom cover, part 39, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf121 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(1, 70)], [(10, 60)], [(2, 50)], [(3, 70)], [(4, 90)], [(9, 70)], [(14, (mkRat 11 20))], [(6, 130)], [(0, 120)]]
/-- At leaf 122 of the 9-atom cover, part 39, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf122 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(8, 80)], [(9, 50)], [(7, 70)], [(6, 100)], [(5, 70)], [(4, 150)], [(2, 130)], [(11, (mkRat 7 20))], [(0, 60)]]
/-- At leaf 123 of the 9-atom cover, part 39, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf123 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(8, 80)], [(9, 50)], [(7, 70)], [(6, 100)], [(5, 70)], [(4, 150)], [(10, (mkRat 13 40))], [(11, (mkRat 11 40))], [(1, 120)]]
/-- At leaf 124 of the 9-atom cover, part 39, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf124 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(8, 80)], [(9, 50)], [(7, 70)], [(6, 100)], [(5, 70)], [(11, (mkRat 3 4))], [(10, (mkRat 7 10))], [(2, 110)], [(1, 120)]]
/-- At leaf 125 of the 9-atom cover, part 39, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf125 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(8, 80)], [(9, 50)], [(7, 70)], [(6, 100)], [(12, (mkRat 7 20))], [(11, (mkRat 3 10))], [(4, 140)], [(2, 110)], [(1, 120)]]
/-- At leaf 126 of the 9-atom cover, part 39, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf126 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(3, 80)], [(9, 50)], [(12, (mkRat 7 20))], [(7, 70)], [(6, 100)], [(5, 60)], [(4, 140)], [(2, 110)], [(1, 120)]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 9-atom cover, part 39. -/
noncomputable def simplexGroup01 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15]
/-- The list of simplices charged together as group 2 of the 9-atom cover, part 39. -/
noncomputable def simplexGroup02 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20, quadratureSimplex21, quadratureSimplex22, quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27, quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31]
/-- The list of simplices charged together as group 3 of the 9-atom cover, part 39. -/
noncomputable def simplexGroup03 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36, quadratureSimplex37, quadratureSimplex38, quadratureSimplex39, quadratureSimplex40, quadratureSimplex41, quadratureSimplex42, quadratureSimplex43, quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47]
/-- The list of simplices charged together as group 4 of the 9-atom cover, part 39. -/
noncomputable def simplexGroup04 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex48, quadratureSimplex49, quadratureSimplex50, quadratureSimplex51, quadratureSimplex52, quadratureSimplex53, quadratureSimplex54, quadratureSimplex55, quadratureSimplex56, quadratureSimplex57, quadratureSimplex58, quadratureSimplex59, quadratureSimplex60, quadratureSimplex61, quadratureSimplex62, quadratureSimplex63]
/-- The list of simplices charged together as group 5 of the 9-atom cover, part 39. -/
noncomputable def simplexGroup05 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex64, quadratureSimplex65, quadratureSimplex66, quadratureSimplex67, quadratureSimplex68, quadratureSimplex69, quadratureSimplex70, quadratureSimplex71, quadratureSimplex72, quadratureSimplex73, quadratureSimplex74, quadratureSimplex75, quadratureSimplex76, quadratureSimplex77, quadratureSimplex78, quadratureSimplex79]
/-- The list of simplices charged together as group 6 of the 9-atom cover, part 39. -/
noncomputable def simplexGroup06 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex80, quadratureSimplex81, quadratureSimplex82, quadratureSimplex83]
/-- Affine form for split 1 of table row 132 in the 9-atom cover, part 39, with opposite signs on the two branches. -/
noncomputable def certificate132Cut01 : CubeRootCellForm 8 :=
  ![0, 0, -1, -1, 0, 0, 1, 0, 0]
/-- Affine form for split 2 of table row 132 in the 9-atom cover, part 39, with opposite signs on the two branches. -/
noncomputable def certificate132Cut02 : CubeRootCellForm 8 :=
  coordinateRow119
/-- Affine cut subtree 3 assigning points of row 132 to simplices in the 9-atom cover, part 39. -/
noncomputable def certificate132Cover03 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow120
          (.split ![331, 131, -69, -69, -69, -269, 131, 131, -69]
            (.split ![-331, 69, -131, 69, 69, 69, 69, -131, 69]
              (coverLeaf0)
              (.split coordinateRow21
                (coverLeaf1)
                (coverLeaf2)))
            (.split ![331, 131, -69, -69, -69, 131, -269, 131, -69]
              (.split ![-69, 131, -69, -469, -69, 131, 131, 131, -69]
                (.split ![-331, 269, -331, 69, 69, -131, 269, -131, 69]
                  (coverLeaf3)
                  (.split ![69, -131, -331, 69, 69, -131, 269, -131, 69]
                    (coverLeaf4)
                    (coverLeaf5)))
                (.split coordinateRow121
                  (coverLeaf6)
                  (coverLeaf7)))
              (.split coordinateRow122
                (.split coordinateRow121
                  (coverLeaf8)
                  (coverLeaf9))
                (.split ![131, 131, -69, -269, -69, 131, -69, 131, -69]
                  (coverLeaf10)
                  (.split coordinateRow123
                    (coverLeaf11)
                    (coverLeaf12))))))
          (.split coordinateRow123
            (.split coordinateRow124
              (.split coordinateRow125
                (coverLeaf13)
                (.split coordinateRow126
                  (coverLeaf14)
                  (coverLeaf15)))
              (.split coordinateRow127
                (.split coordinateRow128
                  (coverLeaf16)
                  (coverLeaf17))
                (coverLeaf18)))
            (.split coordinateRow129
              (.split coordinateRow127
                (.split coordinateRow128
                  (coverLeaf19)
                  (coverLeaf20))
                (coverLeaf21))
              (.split coordinateRow122
                (.split coordinateRow130
                  (coverLeaf22)
                  (coverLeaf23))
                (coverLeaf24))))
/-- Affine cut subtree 4 assigning points of row 132 to simplices in the 9-atom cover, part 39. -/
noncomputable def certificate132Cover04 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow131
          (.split coordinateRow124
            (.split ![0, -2, 0, 1, 0, 1, -1, 0, 0]
              (.split coordinateRow123
                (.split coordinateRow132
                  (coverLeaf25)
                  (coverLeaf26))
                (coverLeaf27))
              (.split coordinateRow133
                (coverLeaf28)
                (.split coordinateRow120
                  (coverLeaf29)
                  (coverLeaf30))))
            (.split coordinateRow134
              (.split coordinateRow129
                (coverLeaf31)
                (coverLeaf32))
              (.split coordinateRow135
                (coverLeaf33)
                (coverLeaf34))))
          (.split coordinateRow132
            (.split coordinateRow124
              (.split coordinateRow123
                (.split coordinateRow126
                  (.split coordinateRow125
                    (coverLeaf35)
                    (coverLeaf36))
                  (.split coordinateRow136
                    (coverLeaf37)
                    (coverLeaf38)))
                (.split coordinateRow130
                  (coverLeaf39)
                  (coverLeaf40)))
              (.split coordinateRow129
                (.split coordinateRow128
                  (.split coordinateRow127
                    (.split coordinateRow134
                      (coverLeaf41)
                      (coverLeaf42))
                    (coverLeaf43))
                  (.split coordinateRow137
                    (coverLeaf44)
                    (.split coordinateRow138
                      (coverLeaf45)
                      (coverLeaf46))))
                (.split coordinateRow130
                  (coverLeaf47)
                  (coverLeaf48))))
            (.split coordinateRow120
              (.split coordinateRow133
                (.split ![-131, 69, -131, 269, 69, -131, 69, -131, 69]
                  (coverLeaf49)
                  (.split coordinateRow41
                    (coverLeaf50)
                    (coverLeaf51)))
                (.split coordinateRow137
                  (coverLeaf52)
                  (coverLeaf53)))
              (.split coordinateRow124
                (.split coordinateRow137
                  (coverLeaf54)
                  (.split coordinateRow136
                    (coverLeaf55)
                    (coverLeaf56)))
                (.split coordinateRow137
                  (coverLeaf57)
                  (.split coordinateRow138
                    (coverLeaf58)
                    (coverLeaf59))))))
/-- Affine cut subtree 2 assigning points of row 132 to simplices in the 9-atom cover, part 39. -/
noncomputable def certificate132Cover02 : CubeRootPolytopeCutTree 8 := .split certificate132Cut02 certificate132Cover03 certificate132Cover04

end LeanGoldbach.CubeRootNinePolytopePart39
