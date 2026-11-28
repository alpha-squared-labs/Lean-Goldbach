/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part42.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart42

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex62 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow107, coordinateRow3, coordinateRow6, coordinateRow52, coordinateRow113, coordinateRow56],
       ![coordinateRow108, coordinateRow10, coordinateRow11, coordinateRow114, coordinateRow53, coordinateRow15, coordinateRow57, coordinateRow115, ![0, 0, 0, 0, (mkRat 1900 3), 0, 0, (mkRat 1900 3), (mkRat (-1900) 3)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex63 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow100, coordinateRow107, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow28],
       ![coordinateRow108, coordinateRow101, coordinateRow11, coordinateRow102, coordinateRow109, coordinateRow12, coordinateRow29, coordinateRow15, ![(mkRat (-391) 2), (mkRat (-4573) 6), (mkRat 2227 6), (mkRat (-4573) 6), (mkRat 2227 6), (mkRat 2227 6), (mkRat (-391) 2), (mkRat 2227 6), (mkRat (-391) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex64 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow100, coordinateRow107, coordinateRow3, coordinateRow4, coordinateRow6, coordinateRow17],
       ![coordinateRow108, coordinateRow101, coordinateRow11, coordinateRow102, coordinateRow109, coordinateRow12, coordinateRow87, coordinateRow104, coordinateRow111], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex65 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow100, coordinateRow107, coordinateRow3, coordinateRow6, coordinateRow52, coordinateRow28],
       ![coordinateRow108, coordinateRow101, coordinateRow11, coordinateRow102, coordinateRow109, coordinateRow53, coordinateRow15, coordinateRow54, ![(mkRat (-391) 2), (mkRat 2227 6), (mkRat 2227 6), (mkRat 2227 6), (mkRat 2227 6), (mkRat (-4573) 6), (mkRat (-391) 2), (mkRat 2227 6), (mkRat (-391) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex66 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow100, coordinateRow107, coordinateRow3, coordinateRow6, coordinateRow52, coordinateRow113],
       ![coordinateRow108, coordinateRow101, coordinateRow11, coordinateRow102, coordinateRow114, coordinateRow53, coordinateRow15, ![-253, -253, (mkRat 1441 3), -253, (mkRat 1441 3), -253, -253, (mkRat 1441 3), -253], coordinateRow115], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex67 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow100, coordinateRow107, coordinateRow3, coordinateRow4, coordinateRow80, coordinateRow17],
       ![coordinateRow108, coordinateRow101, coordinateRow11, coordinateRow105, coordinateRow109, coordinateRow12, coordinateRow87, coordinateRow106, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow107, coordinateRow3, coordinateRow4, coordinateRow70, coordinateRow7, coordinateRow17],
       ![coordinateRow108, coordinateRow71, coordinateRow11, coordinateRow109, coordinateRow12, coordinateRow13, coordinateRow72, coordinateRow110, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow2, coordinateRow107, coordinateRow3, coordinateRow4, coordinateRow70, coordinateRow80, coordinateRow17],
       ![coordinateRow108, coordinateRow71, coordinateRow11, coordinateRow109, coordinateRow12, coordinateRow87, coordinateRow81, coordinateRow83, coordinateRow21], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow142, coordinateRow143],
       ![coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow15, coordinateRow147, coordinateRow148, coordinateRow149, ![-662, 138, -262, -262, -262, 138, -262, 538, 138], coordinateRow150], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow151, coordinateRow143],
       ![coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow15, coordinateRow147, coordinateRow148, coordinateRow152, ![(mkRat 3641 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-2959) 6), (mkRat (-253) 2)], coordinateRow153], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow154, coordinateRow142, coordinateRow143],
       ![coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow15, coordinateRow147, coordinateRow155, coordinateRow156, coordinateRow157, coordinateRow150], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex73 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow138, coordinateRow139, coordinateRow158, coordinateRow154, coordinateRow142, coordinateRow143],
       ![coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow15, coordinateRow159, coordinateRow160, coordinateRow161, coordinateRow157, coordinateRow150], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow138, coordinateRow140, coordinateRow141, coordinateRow142, coordinateRow162, coordinateRow143],
       ![coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow163, coordinateRow148, coordinateRow164, ![-262, 138, -262, 138, -662, 138, -262, 538, 138], coordinateRow165, coordinateRow166], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow138, coordinateRow140, coordinateRow141, coordinateRow162, coordinateRow151, coordinateRow143],
       ![coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow163, coordinateRow148, coordinateRow152, coordinateRow165, ![(mkRat 1441 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat 3641 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-2959) 6), (mkRat (-253) 2)], coordinateRow153], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow138, coordinateRow140, coordinateRow154, coordinateRow142, coordinateRow162, coordinateRow143],
       ![coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow163, coordinateRow167, coordinateRow168, coordinateRow157, coordinateRow165, coordinateRow166], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex77 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow169, coordinateRow170],
       ![coordinateRow144, coordinateRow145, coordinateRow75, coordinateRow15, ![(mkRat (-3497) 6), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2)], coordinateRow148, coordinateRow152, coordinateRow171, ![(mkRat 1048 3), -184, (mkRat 1048 3), (mkRat 1048 3), -184, -184, (mkRat 1048 3), -184, -184]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex78 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow170, coordinateRow151],
       ![coordinateRow144, coordinateRow145, coordinateRow75, coordinateRow15, coordinateRow147, coordinateRow148, coordinateRow152, ![(mkRat 1600 3), 0, 0, 0, (mkRat 1600 3), 0, 0, (mkRat (-1600) 3), 0], coordinateRow172], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex79 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow138, coordinateRow140, coordinateRow141, coordinateRow173, coordinateRow170, coordinateRow151],
       ![coordinateRow144, coordinateRow145, coordinateRow75, coordinateRow163, coordinateRow148, coordinateRow152, ![(mkRat 1400 3), 0, 0, (mkRat 1400 3), (mkRat (-1400) 3), 0, 0, 0, 0], coordinateRow174, coordinateRow172], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex80 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow138, coordinateRow140, coordinateRow141, coordinateRow173, coordinateRow162, coordinateRow151],
       ![coordinateRow144, coordinateRow145, coordinateRow75, coordinateRow163, coordinateRow148, coordinateRow152, ![(mkRat 1400 3), 0, 0, 0, (mkRat 1400 3), 0, 0, (mkRat (-1400) 3), 0], coordinateRow175, coordinateRow176], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex81 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow138, coordinateRow140, coordinateRow141, coordinateRow169, coordinateRow173, coordinateRow170],
       ![coordinateRow144, coordinateRow145, coordinateRow75, coordinateRow177, coordinateRow148, coordinateRow152, coordinateRow171, ![(mkRat 1883 3), 161, (mkRat (-917) 3), 161, 161, 161, (mkRat (-917) 3), (mkRat (-917) 3), 161], coordinateRow178], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex82 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow138, coordinateRow140, coordinateRow141, coordinateRow169, coordinateRow173, coordinateRow179],
       ![coordinateRow144, coordinateRow145, coordinateRow75, coordinateRow177, coordinateRow148, coordinateRow152, coordinateRow180, ![(mkRat 917 3), -161, (mkRat 917 3), (mkRat 917 3), -161, -161, (mkRat 917 3), -161, -161], coordinateRow181], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex83 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow182, coordinateRow137, coordinateRow140, coordinateRow141, coordinateRow142, coordinateRow162, coordinateRow143],
       ![coordinateRow144, coordinateRow183, coordinateRow184, coordinateRow185, coordinateRow148, ![-92, -92, -92, -92, 708, -92, -92, -92, -92], ![138, 138, 138, 138, -1062, 138, -262, 538, 138], coordinateRow37, coordinateRow166], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex84 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow182, coordinateRow137, coordinateRow140, coordinateRow141, coordinateRow162, coordinateRow151, coordinateRow143],
       ![coordinateRow144, coordinateRow183, coordinateRow184, coordinateRow185, coordinateRow148, coordinateRow152, coordinateRow37, ![(mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1947 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-2959) 6), (mkRat (-253) 2)], ![0, 0, 500, 0, -1000, 0, 0, 500, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex85 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow182, coordinateRow137, coordinateRow140, coordinateRow154, coordinateRow142, coordinateRow162, coordinateRow143],
       ![coordinateRow144, coordinateRow183, coordinateRow184, coordinateRow185, ![(mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 993 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)], ![(mkRat 299 2), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2), (mkRat (-2301) 2), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2)], coordinateRow157, coordinateRow37, coordinateRow166], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex86 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow182, coordinateRow137, coordinateRow140, coordinateRow141, coordinateRow173, coordinateRow170, coordinateRow151],
       ![coordinateRow144, coordinateRow183, coordinateRow184, coordinateRow75, coordinateRow148, coordinateRow152, coordinateRow21, coordinateRow174, coordinateRow172], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 87 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex87 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow182, coordinateRow137, coordinateRow140, coordinateRow141, coordinateRow173, coordinateRow162, coordinateRow151],
       ![coordinateRow144, coordinateRow183, coordinateRow184, coordinateRow75, coordinateRow148, coordinateRow152, ![0, 0, (mkRat (-1400) 3), 0, (mkRat 2800 3), 0, 0, (mkRat (-1400) 3), 0], coordinateRow175, coordinateRow176], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 88 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex88 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow182, coordinateRow186, coordinateRow140, coordinateRow141, coordinateRow142, coordinateRow162, coordinateRow143],
       ![coordinateRow144, coordinateRow183, coordinateRow187, coordinateRow188, coordinateRow148, ![(mkRat 524 3), (mkRat (-1076) 3), (mkRat 524 3), -92, (mkRat 524 3), -92, -92, (mkRat 524 3), -92], coordinateRow189, coordinateRow37, coordinateRow166], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 89 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex89 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow182, coordinateRow186, coordinateRow140, coordinateRow141, coordinateRow162, coordinateRow151, coordinateRow143],
       ![coordinateRow144, coordinateRow183, coordinateRow187, coordinateRow188, coordinateRow148, coordinateRow152, coordinateRow37, coordinateRow190, coordinateRow51], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 90 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex90 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow182, coordinateRow186, coordinateRow140, coordinateRow154, coordinateRow142, coordinateRow162, coordinateRow143],
       ![coordinateRow144, coordinateRow183, coordinateRow187, coordinateRow188, ![(mkRat 393 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2)], ![(mkRat (-1703) 6), (mkRat 3497 6), (mkRat (-1703) 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2)], coordinateRow157, coordinateRow37, coordinateRow166], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 91 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex91 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow182, coordinateRow186, coordinateRow137, coordinateRow154, coordinateRow142, coordinateRow162, coordinateRow143],
       ![coordinateRow144, coordinateRow183, ![262, -138, 262, -138, 262, 262, -138, -138, -138], ![(mkRat 161 2), (mkRat 161 2), (mkRat 161 2), (mkRat 161 2), (mkRat (-2317) 6), (mkRat (-917) 6), (mkRat 161 2), (mkRat 161 2), (mkRat 161 2)], ![(mkRat (-393) 2), (mkRat 807 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 207 2)], coordinateRow161, coordinateRow157, coordinateRow37, coordinateRow166], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 92 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex92 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow182, coordinateRow137, coordinateRow140, coordinateRow141, coordinateRow169, coordinateRow173, coordinateRow170],
       ![coordinateRow144, coordinateRow191, coordinateRow192, coordinateRow75, coordinateRow148, coordinateRow152, coordinateRow171, coordinateRow21, coordinateRow178], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 93 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex93 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow182, coordinateRow137, coordinateRow140, coordinateRow141, coordinateRow169, coordinateRow173, coordinateRow179],
       ![coordinateRow144, coordinateRow191, coordinateRow192, coordinateRow75, coordinateRow148, coordinateRow152, coordinateRow180, ![-322, -322, (mkRat 434 3), (mkRat 1834 3), -322, -322, (mkRat 1834 3), (mkRat 434 3), -322], coordinateRow181], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 94 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex94 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow182, coordinateRow137, coordinateRow140, coordinateRow141, ![(mkRat 11 280), (mkRat 11 280), (mkRat 107 1400), (mkRat 107 1400), (mkRat 81 700), (mkRat 81 700), (mkRat 107 700), (mkRat 107 700), (mkRat 81 350)], coordinateRow169, coordinateRow179],
       ![coordinateRow144, coordinateRow191, ![262, -138, 262, 262, -138, -138, 262, -138, -138], coordinateRow75, coordinateRow148, coordinateRow152, ![322, 322, (mkRat (-434) 3), (mkRat (-1834) 3), 322, 322, (mkRat (-1834) 3), (mkRat (-434) 3), 322], coordinateRow180, ![0, 0, (mkRat (-1600) 3), (mkRat 1600 3), 0, 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 95 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex95 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow193, coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow142, coordinateRow143],
       ![coordinateRow194, coordinateRow145, coordinateRow195, coordinateRow15, coordinateRow147, coordinateRow148, coordinateRow149, ![-662, 538, -262, -262, 138, 138, -262, 138, 138], coordinateRow150], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 96 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex96 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow193, coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow151, coordinateRow143],
       ![coordinateRow194, coordinateRow145, coordinateRow195, coordinateRow15, coordinateRow147, coordinateRow148, coordinateRow196, ![(mkRat 3641 6), (mkRat (-2959) 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2)], coordinateRow51], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 97 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex97 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow193, coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow154, coordinateRow142, coordinateRow143],
       ![coordinateRow194, coordinateRow145, coordinateRow195, coordinateRow15, coordinateRow147, coordinateRow155, coordinateRow156, coordinateRow197, coordinateRow150], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 98 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex98 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow193, coordinateRow138, coordinateRow139, coordinateRow158, coordinateRow154, coordinateRow142, coordinateRow143],
       ![coordinateRow194, coordinateRow145, coordinateRow195, coordinateRow15, coordinateRow159, coordinateRow160, coordinateRow161, coordinateRow197, coordinateRow150], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 99 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex99 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow193, coordinateRow138, coordinateRow140, coordinateRow141, coordinateRow142, coordinateRow162, coordinateRow143],
       ![coordinateRow194, coordinateRow145, coordinateRow195, coordinateRow163, coordinateRow148, coordinateRow164, coordinateRow189, coordinateRow165, coordinateRow166], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 100 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex100 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow193, coordinateRow138, coordinateRow140, coordinateRow141, coordinateRow162, coordinateRow151, coordinateRow143],
       ![coordinateRow194, coordinateRow145, coordinateRow195, coordinateRow163, coordinateRow148, coordinateRow196, coordinateRow165, coordinateRow190, coordinateRow51], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 101 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex101 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow193, coordinateRow138, coordinateRow140, coordinateRow154, coordinateRow142, coordinateRow162, coordinateRow143],
       ![coordinateRow194, coordinateRow145, coordinateRow195, coordinateRow163, coordinateRow167, coordinateRow168, coordinateRow197, coordinateRow165, coordinateRow166], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 102 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex102 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow193, coordinateRow138, coordinateRow198, coordinateRow139, coordinateRow140, coordinateRow154, coordinateRow143],
       ![coordinateRow194, coordinateRow145, coordinateRow199, coordinateRow15, coordinateRow200, coordinateRow147, coordinateRow155, coordinateRow156, coordinateRow201], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 103 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex103 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow193, coordinateRow138, coordinateRow198, coordinateRow139, coordinateRow140, coordinateRow151, coordinateRow143],
       ![coordinateRow194, coordinateRow145, coordinateRow199, coordinateRow15, coordinateRow200, coordinateRow147, coordinateRow148, ![(mkRat 3641 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2)], coordinateRow51], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 104 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex104 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow193, coordinateRow138, coordinateRow198, coordinateRow139, coordinateRow158, coordinateRow154, coordinateRow143],
       ![coordinateRow194, coordinateRow145, coordinateRow199, coordinateRow15, coordinateRow200, coordinateRow159, coordinateRow160, coordinateRow161, coordinateRow201], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 105 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex105 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow193, coordinateRow138, coordinateRow198, coordinateRow140, coordinateRow154, coordinateRow162, coordinateRow143],
       ![coordinateRow194, coordinateRow145, coordinateRow199, coordinateRow163, coordinateRow200, coordinateRow167, coordinateRow168, coordinateRow165, coordinateRow202], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 106 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex106 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow193, coordinateRow138, coordinateRow198, coordinateRow140, coordinateRow162, coordinateRow151, coordinateRow143],
       ![coordinateRow194, coordinateRow145, coordinateRow199, coordinateRow163, coordinateRow200, coordinateRow148, coordinateRow165, coordinateRow203, coordinateRow51], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 107 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex107 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow193, coordinateRow138, coordinateRow198, coordinateRow140, coordinateRow154, coordinateRow162, coordinateRow204],
       ![coordinateRow194, coordinateRow145, coordinateRow199, coordinateRow163, coordinateRow205, coordinateRow167, coordinateRow114, ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)], coordinateRow206], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 108 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex108 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow193, coordinateRow186, coordinateRow198, coordinateRow140, coordinateRow154, coordinateRow162, coordinateRow143],
       ![coordinateRow194, coordinateRow183, coordinateRow199, coordinateRow207, coordinateRow200, coordinateRow167, coordinateRow168, coordinateRow37, coordinateRow202], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 109 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex109 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow193, coordinateRow186, coordinateRow198, coordinateRow140, coordinateRow162, coordinateRow151, coordinateRow143],
       ![coordinateRow194, coordinateRow183, coordinateRow199, coordinateRow207, coordinateRow200, coordinateRow148, coordinateRow37, coordinateRow203, coordinateRow51], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 110 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex110 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow193, coordinateRow186, coordinateRow198, coordinateRow140, coordinateRow154, coordinateRow162, coordinateRow204],
       ![coordinateRow194, coordinateRow183, coordinateRow199, coordinateRow207, coordinateRow205, coordinateRow167, coordinateRow114, ![(mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 993 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)], coordinateRow206], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 111 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex111 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow193, coordinateRow186, coordinateRow198, coordinateRow140, coordinateRow154, ![(mkRat 131 3400), (mkRat 131 3400), (mkRat 131 1700), (mkRat 131 1700), (mkRat 387 3400), (mkRat 393 3400), (mkRat 131 850), (mkRat 131 850), (mkRat 393 1700)], coordinateRow204],
       ![coordinateRow194, coordinateRow183, coordinateRow199, ![(mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2)], coordinateRow205, coordinateRow167, coordinateRow114, ![(mkRat 391 2), (mkRat (-2227) 6), (mkRat 391 2), (mkRat (-2227) 6), (mkRat (-5627) 6), (mkRat 391 2), (mkRat 391 2), (mkRat 391 2), (mkRat 391 2)], ![0, 0, (mkRat (-1900) 3), (mkRat 1900 3), 0, 0, 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 112 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex112 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow193, coordinateRow186, coordinateRow140, coordinateRow141, coordinateRow142, coordinateRow162, coordinateRow143],
       ![coordinateRow194, coordinateRow183, coordinateRow195, coordinateRow207, coordinateRow148, coordinateRow164, coordinateRow189, coordinateRow37, coordinateRow166], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 113 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex113 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow193, coordinateRow186, coordinateRow140, coordinateRow141, coordinateRow162, coordinateRow151, coordinateRow143],
       ![coordinateRow194, coordinateRow183, coordinateRow195, coordinateRow207, coordinateRow148, coordinateRow196, coordinateRow37, coordinateRow190, coordinateRow51], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 114 in the 9-atom cover, part 42. -/
noncomputable def quadratureSimplex114 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow135, coordinateRow136, coordinateRow193, coordinateRow186, coordinateRow140, coordinateRow154, coordinateRow142, coordinateRow162, coordinateRow143],
       ![coordinateRow194, coordinateRow183, coordinateRow195, coordinateRow207, coordinateRow167, coordinateRow168, coordinateRow197, coordinateRow37, coordinateRow166], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 42, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(12, (mkRat 800 3))], [(6, 200)], [(9, 300)], [(0, (mkRat 800 3))], [(7, (mkRat 2000 3))], [(16, (mkRat 3 2))], [(11, (mkRat 1100 3))], [(18, (mkRat 17 6))], [(14, (mkRat 1400 3))]]
/-- At leaf 1 of the 9-atom cover, part 42, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(12, (mkRat 800 3))], [(6, 200)], [(9, 300)], [(0, (mkRat 800 3))], [(15, (mkRat 2000 3))], [(16, (mkRat 3 2))], [(11, (mkRat 1100 3))], [(18, (mkRat 17 6))], [(17, (mkRat 7 3))]]
/-- At leaf 2 of the 9-atom cover, part 42, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(12, (mkRat 800 3))], [(6, 200)], [(9, 300)], [(0, (mkRat 800 3))], [(15, (mkRat 2000 3))], [(18, 300)], [(11, (mkRat 1100 3))], [(17, 2)], [(14, (mkRat 1700 3))]]
/-- At leaf 3 of the 9-atom cover, part 42, these witnesses imply membership in simplex 43 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 43 ![[(12, (mkRat 800 3))], [(2, 200)], [(9, 300)], [(18, 300)], [(0, (mkRat 800 3))], [(15, (mkRat 2000 3))], [(11, (mkRat 1100 3))], [(16, 2)], [(14, (mkRat 1700 3))]]
/-- At leaf 4 of the 9-atom cover, part 42, these witnesses imply membership in simplex 57 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 57 ![[(8, (mkRat 800 3))], [(6, 200)], [(9, 300)], [(16, (mkRat 13 6))], [(0, (mkRat 800 3))], [(7, (mkRat 2000 3))], [(11, (mkRat 1100 3))], [(18, (mkRat 17 6))], [(19, (mkRat 7 3))]]
/-- At leaf 5 of the 9-atom cover, part 42, these witnesses imply membership in simplex 58 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 58 ![[(8, (mkRat 800 3))], [(6, 200)], [(9, 300)], [(16, (mkRat 13 6))], [(0, (mkRat 800 3))], [(7, (mkRat 2000 3))], [(13, (mkRat 11 6))], [(17, (mkRat 1700 3))], [(19, (mkRat 7 3))]]
/-- At leaf 6 of the 9-atom cover, part 42, these witnesses imply membership in simplex 59 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 59 ![[(8, (mkRat 800 3))], [(6, 200)], [(9, 300)], [(16, (mkRat 13 6))], [(0, (mkRat 800 3))], [(15, (mkRat 2000 3))], [(11, (mkRat 1100 3))], [(18, (mkRat 17 6))], [(17, (mkRat 1400 3))]]
/-- At leaf 7 of the 9-atom cover, part 42, these witnesses imply membership in simplex 63 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 63 ![[(8, (mkRat 800 3))], [(2, 200)], [(9, 300)], [(17, 300)], [(16, (mkRat 13 6))], [(0, (mkRat 800 3))], [(15, (mkRat 2000 3))], [(11, (mkRat 1100 3))], [(18, (mkRat 17 6))]]
/-- At leaf 8 of the 9-atom cover, part 42, these witnesses imply membership in simplex 64 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 64 ![[(8, (mkRat 800 3))], [(2, 200)], [(9, 300)], [(17, 300)], [(16, (mkRat 13 6))], [(0, (mkRat 800 3))], [(3, (mkRat 2000 3))], [(13, (mkRat 11 6))], [(18, (mkRat 7 3))]]
/-- At leaf 9 of the 9-atom cover, part 42, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(12, (mkRat 800 3))], [(6, 200)], [(9, 300)], [(5, (mkRat 800 3))], [(16, (mkRat 3 2))], [(11, (mkRat 1100 3))], [(15, (mkRat 2200 3))], [(18, (mkRat 17 6))], [(17, (mkRat 7 3))]]
/-- At leaf 10 of the 9-atom cover, part 42, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(12, (mkRat 800 3))], [(6, 200)], [(9, 300)], [(5, (mkRat 800 3))], [(16, (mkRat 3 2))], [(11, (mkRat 1100 3))], [(7, (mkRat 2200 3))], [(10, (mkRat 1400 3))], [(18, (mkRat 19 6))]]
/-- At leaf 11 of the 9-atom cover, part 42, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(12, (mkRat 800 3))], [(6, 200)], [(9, 300)], [(5, (mkRat 800 3))], [(18, 300)], [(11, (mkRat 1100 3))], [(17, 2)], [(15, (mkRat 2200 3))], [(10, (mkRat 1700 3))]]
/-- At leaf 12 of the 9-atom cover, part 42, these witnesses imply membership in simplex 47 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 47 ![[(12, (mkRat 800 3))], [(2, 200)], [(9, 300)], [(18, 300)], [(5, (mkRat 800 3))], [(11, (mkRat 1100 3))], [(16, 2)], [(15, (mkRat 2200 3))], [(10, (mkRat 1700 3))]]
/-- At leaf 13 of the 9-atom cover, part 42, these witnesses imply membership in simplex 60 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 60 ![[(8, (mkRat 800 3))], [(6, 200)], [(9, 300)], [(16, (mkRat 13 6))], [(5, (mkRat 800 3))], [(11, (mkRat 1100 3))], [(15, (mkRat 2200 3))], [(18, (mkRat 17 6))], [(17, (mkRat 1400 3))]]
/-- At leaf 14 of the 9-atom cover, part 42, these witnesses imply membership in simplex 61 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 61 ![[(8, (mkRat 800 3))], [(6, 200)], [(9, 300)], [(16, (mkRat 13 6))], [(5, (mkRat 800 3))], [(11, (mkRat 1100 3))], [(7, (mkRat 2200 3))], [(19, (mkRat 7 3))], [(18, (mkRat 19 6))]]
/-- At leaf 15 of the 9-atom cover, part 42, these witnesses imply membership in simplex 62 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 62 ![[(8, (mkRat 800 3))], [(6, 200)], [(9, 300)], [(10, (mkRat 1300 3))], [(5, (mkRat 800 3))], [(11, (mkRat 1100 3))], [(7, (mkRat 2200 3))], [(19, 3)], [(17, (mkRat 1900 3))]]
/-- At leaf 16 of the 9-atom cover, part 42, these witnesses imply membership in simplex 65 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 65 ![[(8, (mkRat 800 3))], [(2, 200)], [(9, 300)], [(17, 300)], [(16, (mkRat 13 6))], [(5, (mkRat 800 3))], [(11, (mkRat 1100 3))], [(15, (mkRat 2200 3))], [(18, (mkRat 17 6))]]
/-- At leaf 17 of the 9-atom cover, part 42, these witnesses imply membership in simplex 66 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 66 ![[(8, (mkRat 800 3))], [(2, 200)], [(9, 300)], [(17, 300)], [(10, (mkRat 1300 3))], [(5, (mkRat 800 3))], [(11, (mkRat 1100 3))], [(3, (mkRat 2200 3))], [(18, 3)]]
/-- At leaf 18 of the 9-atom cover, part 42, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(12, (mkRat 800 3))], [(6, 200)], [(9, 300)], [(0, (mkRat 800 3))], [(7, (mkRat 2000 3))], [(18, (mkRat 3 2))], [(19, (mkRat 1100 3))], [(17, (mkRat 17 6))], [(14, (mkRat 1400 3))]]
/-- At leaf 19 of the 9-atom cover, part 42, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(12, (mkRat 800 3))], [(6, 200)], [(9, 300)], [(0, (mkRat 800 3))], [(7, (mkRat 2000 3))], [(13, (mkRat 3 2))], [(19, 400)], [(17, (mkRat 17 6))], [(11, (mkRat 1400 3))]]
/-- At leaf 20 of the 9-atom cover, part 42, these witnesses imply membership in simplex 58 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 58 ![[(8, (mkRat 800 3))], [(6, 200)], [(9, 300)], [(18, (mkRat 13 6))], [(0, (mkRat 800 3))], [(7, (mkRat 2000 3))], [(13, (mkRat 11 6))], [(16, (mkRat 1700 3))], [(14, (mkRat 1400 3)), (18, (mkRat 7 3))]]
/-- At leaf 21 of the 9-atom cover, part 42, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(12, (mkRat 800 3))], [(6, 200)], [(9, 300)], [(0, (mkRat 800 3))], [(7, (mkRat 2000 3))], [(13, (mkRat 3 2))], [(18, 2)], [(17, (mkRat 3 2))], [(19, (mkRat 7 3))]]
/-- At leaf 22 of the 9-atom cover, part 42, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(12, (mkRat 800 3))], [(6, 200)], [(9, 300)], [(0, (mkRat 800 3))], [(15, (mkRat 2000 3))], [(13, (mkRat 3 2))], [(18, 2)], [(11, 300)], [(19, (mkRat 5 2))]]
/-- At leaf 23 of the 9-atom cover, part 42, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(12, (mkRat 800 3))], [(6, 200)], [(9, 300)], [(0, (mkRat 800 3))], [(7, (mkRat 2000 3))], [(16, 300)], [(18, (mkRat 11 6))], [(17, (mkRat 3 2))], [(19, (mkRat 14 3))]]
/-- At leaf 24 of the 9-atom cover, part 42, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(12, (mkRat 800 3))], [(6, 200)], [(9, 300)], [(0, (mkRat 800 3))], [(15, (mkRat 2000 3))], [(16, 300)], [(18, 2)], [(11, 300)], [(20, 500)]]
/-- At leaf 25 of the 9-atom cover, part 42, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(12, (mkRat 800 3))], [(6, 200)], [(9, 300)], [(0, (mkRat 800 3))], [(10, (mkRat 1000 3))], [(16, 300)], [(20, (mkRat 550 3))], [(19, 2)], [(14, 150)]]
/-- At leaf 26 of the 9-atom cover, part 42, these witnesses imply membership in simplex 45 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 45 ![[(12, (mkRat 800 3))], [(2, 200)], [(9, 300)], [(16, 300)], [(0, (mkRat 800 3))], [(15, (mkRat 2000 3))], [(13, 2)], [(11, 300)], [(18, 500)]]
/-- At leaf 27 of the 9-atom cover, part 42, these witnesses imply membership in simplex 44 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 44 ![[(12, (mkRat 800 3))], [(2, 200)], [(9, 300)], [(16, 300)], [(0, (mkRat 800 3))], [(10, (mkRat 1000 3))], [(18, (mkRat 550 3))], [(17, 2)], [(14, 150)]]
/-- At leaf 28 of the 9-atom cover, part 42, these witnesses imply membership in simplex 46 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 46 ![[(12, (mkRat 800 3))], [(2, 200)], [(9, 300)], [(16, 300)], [(0, (mkRat 800 3))], [(3, (mkRat 2000 3))], [(13, (mkRat 11 6))], [(18, (mkRat 3 2))], [(17, (mkRat 14 3))]]
/-- At leaf 29 of the 9-atom cover, part 42, these witnesses imply membership in simplex 64 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 64 ![[(8, (mkRat 800 3))], [(2, 200)], [(9, 300)], [(16, 300)], [(18, (mkRat 13 6))], [(0, (mkRat 800 3))], [(3, (mkRat 2000 3))], [(13, (mkRat 11 6))], [(14, (mkRat 700 3)), (17, (mkRat 7 3))]]
/-- At leaf 30 of the 9-atom cover, part 42, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(12, (mkRat 800 3))], [(6, 200)], [(9, 300)], [(17, (mkRat 4 3))], [(13, (mkRat 3 2))], [(10, 400)], [(18, (mkRat 5 2))], [(11, 300)], [(7, 600)]]
/-- At leaf 31 of the 9-atom cover, part 42, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(12, (mkRat 800 3))], [(6, 200)], [(9, 300)], [(17, (mkRat 4 3))], [(13, (mkRat 3 2))], [(16, 2)], [(11, 300)], [(15, 600)], [(18, (mkRat 5 2))]]
/-- At leaf 32 of the 9-atom cover, part 42, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(12, (mkRat 800 3))], [(6, 200)], [(1, 300)], [(13, (mkRat 3 2))], [(17, (mkRat 8 3))], [(10, 400)], [(18, 500)], [(11, 300)], [(7, 600)]]
/-- At leaf 33 of the 9-atom cover, part 42, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(12, (mkRat 800 3))], [(6, 200)], [(1, 300)], [(13, (mkRat 3 2))], [(17, (mkRat 8 3))], [(19, 400)], [(11, 300)], [(0, 600)], [(18, 500)]]
/-- At leaf 34 of the 9-atom cover, part 42, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(12, (mkRat 800 3))], [(6, 200)], [(1, 300)], [(13, (mkRat 3 2))], [(16, (mkRat 8 3))], [(19, (mkRat 1900 3))], [(11, 300)], [(0, 600)], [(10, 500)]]
/-- At leaf 35 of the 9-atom cover, part 42, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(12, (mkRat 800 3))], [(6, 200)], [(9, 300)], [(18, (mkRat 4 3))], [(17, 300)], [(16, 2)], [(11, 300)], [(15, 600)], [(10, 500)]]
/-- At leaf 36 of the 9-atom cover, part 42, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(12, (mkRat 800 3))], [(6, 200)], [(1, 300)], [(17, 300)], [(16, 2)], [(18, (mkRat 19 6))], [(11, 300)], [(0, 600)], [(10, 500)]]
/-- At leaf 37 of the 9-atom cover, part 42, these witnesses imply membership in simplex 48 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 48 ![[(12, (mkRat 800 3))], [(2, 200)], [(9, 300)], [(17, 300)], [(18, (mkRat 4 3))], [(13, 2)], [(11, 300)], [(15, 600)], [(10, 500)]]
/-- At leaf 38 of the 9-atom cover, part 42, these witnesses imply membership in simplex 56 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 56 ![[(12, (mkRat 800 3))], [(2, 200)], [(1, 300)], [(17, 300)], [(13, 2)], [(18, (mkRat 19 6))], [(11, 300)], [(0, 600)], [(10, 500)]]
/-- At leaf 39 of the 9-atom cover, part 42, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(12, (mkRat 800 3))], [(4, 200)], [(9, 300)], [(0, (mkRat 800 3))], [(7, (mkRat 2000 3))], [(13, (mkRat 3 2))], [(18, 2)], [(17, (mkRat 17 6))], [(11, (mkRat 1400 3))]]
/-- At leaf 40 of the 9-atom cover, part 42, these witnesses imply membership in simplex 68 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 68 ![[(8, (mkRat 800 3))], [(4, 200)], [(9, 300)], [(18, (mkRat 13 6))], [(0, (mkRat 800 3))], [(7, (mkRat 2000 3))], [(13, (mkRat 3 2))], [(16, (mkRat 1700 3))], [(11, (mkRat 1400 3))]]
/-- At leaf 41 of the 9-atom cover, part 42, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(12, (mkRat 800 3))], [(4, 200)], [(9, 300)], [(0, (mkRat 800 3))], [(7, (mkRat 2000 3))], [(13, (mkRat 3 2))], [(16, 400)], [(17, (mkRat 3 2))], [(18, (mkRat 7 3))]]
/-- At leaf 42 of the 9-atom cover, part 42, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(12, (mkRat 800 3))], [(4, 200)], [(9, 300)], [(0, (mkRat 800 3))], [(15, (mkRat 2000 3))], [(13, (mkRat 3 2))], [(16, 400)], [(11, 300)], [(18, (mkRat 5 2))]]
/-- At leaf 43 of the 9-atom cover, part 42, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(12, (mkRat 800 3))], [(4, 200)], [(9, 300)], [(0, (mkRat 800 3))], [(15, (mkRat 2000 3))], [(17, (mkRat 3 2))], [(11, 300)], [(19, (mkRat 5 2))], [(16, 400)]]
/-- At leaf 44 of the 9-atom cover, part 42, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(12, (mkRat 800 3))], [(4, 200)], [(9, 300)], [(0, (mkRat 800 3))], [(3, (mkRat 2000 3))], [(17, (mkRat 3 2))], [(18, (mkRat 3 2))], [(16, 400)], [(19, (mkRat 7 3))]]
/-- At leaf 45 of the 9-atom cover, part 42, these witnesses imply membership in simplex 69 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 69 ![[(8, (mkRat 800 3))], [(4, 200)], [(9, 300)], [(18, (mkRat 13 6))], [(0, (mkRat 800 3))], [(3, (mkRat 2000 3))], [(17, (mkRat 3 2))], [(16, 400)], [(11, (mkRat 1400 3))]]
/-- At leaf 46 of the 9-atom cover, part 42, these witnesses imply membership in simplex 49 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 49 ![[(12, (mkRat 800 3))], [(2, 200)], [(9, 300)], [(17, (mkRat 3 2))], [(0, (mkRat 800 3))], [(15, (mkRat 2000 3))], [(11, 300)], [(19, (mkRat 5 2))], [(13, 2)]]
/-- At leaf 47 of the 9-atom cover, part 42, these witnesses imply membership in simplex 50 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 50 ![[(12, (mkRat 800 3))], [(2, 200)], [(9, 300)], [(17, (mkRat 3 2))], [(0, (mkRat 800 3))], [(3, (mkRat 2000 3))], [(18, (mkRat 3 2))], [(13, 2)], [(19, (mkRat 7 3))]]
/-- At leaf 48 of the 9-atom cover, part 42, these witnesses imply membership in simplex 67 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 67 ![[(8, (mkRat 800 3))], [(2, 200)], [(9, 300)], [(17, (mkRat 3 2))], [(18, (mkRat 13 6))], [(0, (mkRat 800 3))], [(3, (mkRat 2000 3))], [(13, 2)], [(11, (mkRat 1400 3))]]
/-- At leaf 49 of the 9-atom cover, part 42, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(12, (mkRat 800 3))], [(4, 200)], [(9, 300)], [(14, (mkRat 4 3))], [(13, (mkRat 3 2))], [(16, 2)], [(18, (mkRat 5 2))], [(11, 300)], [(7, 600)]]
/-- At leaf 50 of the 9-atom cover, part 42, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(12, (mkRat 800 3))], [(4, 200)], [(9, 300)], [(14, (mkRat 4 3))], [(13, (mkRat 3 2))], [(17, 400)], [(11, 300)], [(15, 600)], [(18, (mkRat 5 2))]]
/-- At leaf 51 of the 9-atom cover, part 42, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(12, (mkRat 800 3))], [(4, 200)], [(9, 300)], [(14, (mkRat 4 3))], [(18, (mkRat 3 2))], [(11, 300)], [(15, 600)], [(16, (mkRat 5 2))], [(17, 400)]]
/-- At leaf 52 of the 9-atom cover, part 42, these witnesses imply membership in simplex 51 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 51 ![[(12, (mkRat 800 3))], [(2, 200)], [(9, 300)], [(18, (mkRat 3 2))], [(14, (mkRat 4 3))], [(11, 300)], [(15, 600)], [(16, (mkRat 5 2))], [(13, 2)]]
/-- At leaf 53 of the 9-atom cover, part 42, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(12, (mkRat 800 3))], [(4, 200)], [(9, 300)], [(14, (mkRat 4 3))], [(10, 300)], [(17, (mkRat 5 2))], [(11, 300)], [(18, 6)], [(16, (mkRat 5 2))]]
/-- At leaf 54 of the 9-atom cover, part 42, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(12, (mkRat 800 3))], [(4, 200)], [(9, 300)], [(14, (mkRat 4 3))], [(10, 300)], [(3, 500)], [(11, 300)], [(18, 4)], [(7, 500)]]
/-- At leaf 55 of the 9-atom cover, part 42, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(12, (mkRat 800 3))], [(4, 200)], [(9, 300)], [(14, (mkRat 4 3))], [(18, (mkRat 3 2))], [(11, 300)], [(3, 600)], [(17, 2)], [(16, (mkRat 5 2))]]
/-- At leaf 56 of the 9-atom cover, part 42, these witnesses imply membership in simplex 52 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 52 ![[(12, (mkRat 800 3))], [(2, 200)], [(9, 300)], [(18, (mkRat 3 2))], [(14, (mkRat 4 3))], [(11, 300)], [(3, 600)], [(10, 400)], [(16, (mkRat 5 2))]]
/-- At leaf 57 of the 9-atom cover, part 42, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(12, (mkRat 800 3))], [(4, 200)], [(1, 300)], [(14, (mkRat 13 6))], [(18, 300)], [(17, 400)], [(16, 500)], [(11, 300)], [(7, 600)]]
/-- At leaf 58 of the 9-atom cover, part 42, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(12, (mkRat 800 3))], [(4, 200)], [(1, 300)], [(13, (mkRat 13 6))], [(18, (mkRat 1600 3))], [(10, 400)], [(16, 500)], [(11, 300)], [(7, 600)]]
/-- At leaf 59 of the 9-atom cover, part 42, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(12, (mkRat 800 3))], [(4, 200)], [(1, 300)], [(14, (mkRat 13 6))], [(10, 300)], [(16, 500)], [(11, 300)], [(18, 3)], [(17, 500)]]
/-- At leaf 60 of the 9-atom cover, part 42, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(12, (mkRat 800 3))], [(4, 200)], [(1, 300)], [(14, (mkRat 13 6))], [(10, 300)], [(3, 500)], [(11, 300)], [(18, 2)], [(7, 500)]]
/-- At leaf 61 of the 9-atom cover, part 42, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(12, (mkRat 800 3))], [(4, 200)], [(1, 300)], [(14, (mkRat 13 6))], [(18, 300)], [(17, 400)], [(11, 300)], [(0, 600)], [(16, 500)]]
/-- At leaf 62 of the 9-atom cover, part 42, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(12, (mkRat 800 3))], [(4, 200)], [(1, 300)], [(13, (mkRat 13 6))], [(18, (mkRat 1600 3))], [(15, 400)], [(11, 300)], [(0, 600)], [(16, 500)]]
/-- At leaf 63 of the 9-atom cover, part 42, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(12, (mkRat 800 3))], [(4, 200)], [(1, 300)], [(14, (mkRat 13 6))], [(15, 300)], [(11, 300)], [(0, 600)], [(18, 500)], [(17, 400)]]
/-- At leaf 64 of the 9-atom cover, part 42, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(12, (mkRat 800 3))], [(4, 200)], [(1, 300)], [(14, (mkRat 13 6))], [(15, 300)], [(11, 300)], [(3, 600)], [(16, 400)], [(18, 500)]]
/-- At leaf 65 of the 9-atom cover, part 42, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(12, (mkRat 800 3))], [(4, 200)], [(1, 300)], [(13, (mkRat 13 6))], [(18, (mkRat 1600 3))], [(15, (mkRat 1900 3))], [(11, 300)], [(0, 600)], [(10, 500)]]
/-- At leaf 66 of the 9-atom cover, part 42, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(12, (mkRat 800 3))], [(4, 200)], [(1, 300)], [(16, (mkRat 13 6))], [(15, (mkRat 1900 3))], [(11, 300)], [(0, 600)], [(17, 500)], [(18, 400)]]
/-- At leaf 67 of the 9-atom cover, part 42, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(12, (mkRat 800 3))], [(4, 200)], [(1, 300)], [(16, (mkRat 13 6))], [(15, (mkRat 1900 3))], [(11, 300)], [(18, 3)], [(10, 400)], [(17, 500)]]
/-- At leaf 68 of the 9-atom cover, part 42, these witnesses imply membership in simplex 42 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 42 ![[(12, (mkRat 800 3))], [(4, 200)], [(1, 300)], [(16, (mkRat 13 6))], [(3, (mkRat 1900 3))], [(11, 300)], [(10, 400)], [(18, (mkRat 8 3))], [(0, 500)]]
/-- At leaf 69 of the 9-atom cover, part 42, these witnesses imply membership in simplex 53 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 53 ![[(12, (mkRat 800 3))], [(2, 200)], [(1, 300)], [(16, (mkRat 3 2))], [(14, (mkRat 19 6))], [(11, 300)], [(0, 600)], [(17, (mkRat 5 2))], [(13, 2)]]
/-- At leaf 70 of the 9-atom cover, part 42, these witnesses imply membership in simplex 54 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 54 ![[(12, (mkRat 800 3))], [(2, 200)], [(1, 300)], [(16, (mkRat 3 2))], [(14, (mkRat 19 6))], [(11, 300)], [(18, 6)], [(10, 400)], [(17, (mkRat 5 2))]]
/-- At leaf 71 of the 9-atom cover, part 42, these witnesses imply membership in simplex 55 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 55 ![[(12, (mkRat 800 3))], [(2, 200)], [(1, 300)], [(16, (mkRat 3 2))], [(3, (mkRat 1900 3))], [(11, 300)], [(10, 400)], [(18, (mkRat 16 3))], [(0, 500)]]
/-- At leaf 72 of the 9-atom cover, part 42, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(3, 200)], [(5, 300)], [(13, 300)], [(4, (mkRat 1100 3))], [(16, (mkRat 1300 3))], [(2, 300)], [(17, (mkRat 4 3))], [(18, 2)], [(0, 500)]]
/-- At leaf 73 of the 9-atom cover, part 42, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(3, 200)], [(5, 300)], [(13, 300)], [(4, (mkRat 1100 3))], [(16, (mkRat 1300 3))], [(2, 300)], [(12, (mkRat 800 3))], [(18, (mkRat 11 6))], [(15, 500)]]
/-- At leaf 74 of the 9-atom cover, part 42, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(3, 200)], [(5, 300)], [(13, 300)], [(4, (mkRat 1100 3))], [(16, (mkRat 1300 3))], [(18, (mkRat 3 2))], [(17, (mkRat 13 6))], [(12, 400)], [(0, 500)]]
/-- At leaf 75 of the 9-atom cover, part 42, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(3, 200)], [(5, 300)], [(13, 300)], [(4, (mkRat 1100 3))], [(7, (mkRat 1300 3))], [(18, (mkRat 17 6))], [(2, (mkRat 1300 3))], [(12, 400)], [(0, 500)]]
/-- At leaf 76 of the 9-atom cover, part 42, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(3, 200)], [(5, 300)], [(13, 300)], [(14, (mkRat 1100 3))], [(2, 300)], [(17, (mkRat 4 3))], [(18, 2)], [(16, 300)], [(10, 500)]]
/-- At leaf 77 of the 9-atom cover, part 42, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf77 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(3, 200)], [(5, 300)], [(13, 300)], [(14, (mkRat 1100 3))], [(2, 300)], [(12, (mkRat 800 3))], [(16, 300)], [(18, (mkRat 11 6))], [(15, 500)]]
/-- At leaf 78 of the 9-atom cover, part 42, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf78 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(3, 200)], [(5, 300)], [(13, 300)], [(14, (mkRat 1100 3))], [(7, 300)], [(17, (mkRat 13 6))], [(12, 400)], [(16, 300)], [(10, 500)]]
/-- At leaf 79 of the 9-atom cover, part 42, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf79 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(3, 200)], [(5, 300)], [(11, 300)], [(4, (mkRat 1100 3))], [(18, (mkRat 13 6))], [(2, 300)], [(12, (mkRat 800 3))], [(16, 3)], [(0, (mkRat 1600 3))]]
/-- At leaf 80 of the 9-atom cover, part 42, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf80 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(3, 200)], [(5, 300)], [(11, 300)], [(17, (mkRat 11 6))], [(2, 300)], [(12, (mkRat 800 3))], [(16, 3)], [(18, (mkRat 7 3))], [(19, (mkRat 16 3))]]
/-- At leaf 81 of the 9-atom cover, part 42, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf81 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(3, 200)], [(5, 300)], [(11, 300)], [(17, (mkRat 11 6))], [(2, 300)], [(12, (mkRat 800 3))], [(10, 600)], [(0, (mkRat 1400 3))], [(19, (mkRat 16 3))]]
/-- At leaf 82 of the 9-atom cover, part 42, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf82 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(3, 200)], [(1, 300)], [(17, 2)], [(11, 300)], [(2, 300)], [(12, (mkRat 800 3))], [(16, 3)], [(4, (mkRat 1400 3))], [(18, (mkRat 16 3))]]
/-- At leaf 83 of the 9-atom cover, part 42, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf83 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(3, 200)], [(1, 300)], [(17, 2)], [(11, 300)], [(2, 300)], [(12, (mkRat 800 3))], [(10, 600)], [(19, (mkRat 14 3))], [(18, (mkRat 16 3))]]
/-- At leaf 84 of the 9-atom cover, part 42, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf84 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(3, 200)], [(1, 300)], [(0, 400)], [(11, 300)], [(2, 300)], [(12, (mkRat 800 3))], [(19, (mkRat 14 3))], [(10, 600)], [(4, (mkRat 1600 3))]]
/-- At leaf 85 of the 9-atom cover, part 42, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf85 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(3, 200)], [(5, 300)], [(11, 300)], [(4, (mkRat 1100 3))], [(17, (mkRat 1300 3))], [(2, 300)], [(12, (mkRat 800 3))], [(15, (mkRat 1600 3))], [(16, (mkRat 11 6))]]
/-- At leaf 86 of the 9-atom cover, part 42, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf86 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(3, 200)], [(5, 300)], [(11, 300)], [(14, (mkRat 1100 3))], [(2, 300)], [(12, (mkRat 800 3))], [(17, (mkRat 1400 3))], [(18, (mkRat 1600 3))], [(16, (mkRat 11 6))]]
/-- At leaf 87 of the 9-atom cover, part 42, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf87 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(3, 200)], [(5, 300)], [(11, 300)], [(14, (mkRat 1100 3))], [(2, 300)], [(12, (mkRat 800 3))], [(15, (mkRat 1400 3))], [(18, 300)], [(10, (mkRat 1100 3))]]
/-- At leaf 88 of the 9-atom cover, part 42, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf88 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(3, 200)], [(9, 300)], [(14, 400)], [(16, 300)], [(2, 300)], [(17, 4)], [(18, 2)], [(4, 300)], [(10, 500)]]
/-- At leaf 89 of the 9-atom cover, part 42, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf89 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(3, 200)], [(9, 300)], [(14, 400)], [(16, 300)], [(2, 300)], [(12, (mkRat 800 3))], [(4, 300)], [(18, (mkRat 11 6))], [(15, 500)]]
/-- At leaf 90 of the 9-atom cover, part 42, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf90 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(3, 200)], [(9, 300)], [(14, 400)], [(16, 300)], [(18, (mkRat 3 2))], [(17, (mkRat 13 2))], [(12, 400)], [(4, 300)], [(10, 500)]]
/-- At leaf 91 of the 9-atom cover, part 42, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf91 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(3, 200)], [(9, 300)], [(7, 400)], [(18, (mkRat 7 6))], [(16, 300), (18, (mkRat 3 2))], [(2, (mkRat 1300 3))], [(12, 400)], [(4, 300)], [(10, 500)]]
/-- At leaf 92 of the 9-atom cover, part 42, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf92 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(3, 200)], [(9, 300)], [(13, 400)], [(16, (mkRat 700 3))], [(2, 300)], [(17, (mkRat 4 3))], [(18, 2)], [(4, 300)], [(10, 500)]]
/-- At leaf 93 of the 9-atom cover, part 42, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf93 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(3, 200)], [(9, 300)], [(13, 400)], [(16, (mkRat 700 3))], [(2, 300)], [(12, (mkRat 800 3))], [(4, 300)], [(18, (mkRat 11 6))], [(11, 500)]]
/-- At leaf 94 of the 9-atom cover, part 42, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf94 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(3, 200)], [(9, 300)], [(13, 400)], [(16, (mkRat 700 3))], [(18, (mkRat 3 2))], [(17, (mkRat 13 6))], [(12, 400)], [(4, 300)], [(10, 500)]]
/-- At leaf 95 of the 9-atom cover, part 42, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf95 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(3, 200)], [(9, 300)], [(7, 400)], [(16, (mkRat 700 3)), (18, (mkRat 7 6))], [(18, (mkRat 3 2))], [(2, (mkRat 1300 3))], [(12, 400)], [(4, 300)], [(10, 500)]]
/-- At leaf 96 of the 9-atom cover, part 42, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf96 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(3, 200)], [(1, 300)], [(14, 400), (16, 2)], [(11, 300)], [(2, 300)], [(12, (mkRat 800 3))], [(16, 3)], [(4, (mkRat 1400 3))], [(17, (mkRat 16 3))]]
/-- At leaf 97 of the 9-atom cover, part 42, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf97 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(3, 200)], [(1, 300)], [(10, 400), (14, 400), (17, 4)], [(11, 300)], [(2, 300)], [(12, (mkRat 800 3))], [(10, 600)], [(18, (mkRat 14 3))], [(17, (mkRat 16 3))]]
/-- At leaf 98 of the 9-atom cover, part 42, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf98 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(3, 200)], [(1, 300)], [(0, 400)], [(11, 300)], [(2, 300)], [(12, (mkRat 800 3))], [(18, (mkRat 14 3))], [(10, 600)], [(4, (mkRat 1600 3))]]
/-- At leaf 99 of the 9-atom cover, part 42, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf99 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(3, 200)], [(9, 300)], [(14, 400)], [(11, 300)], [(2, 300)], [(12, (mkRat 800 3))], [(4, (mkRat 1400 3))], [(17, (mkRat 1600 3))], [(16, (mkRat 11 6))]]
/-- At leaf 100 of the 9-atom cover, part 42, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf100 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(3, 200)], [(9, 300)], [(14, 400)], [(11, 300)], [(2, 300)], [(12, (mkRat 800 3))], [(15, (mkRat 1400 3))], [(17, 300)], [(10, (mkRat 1100 3))]]
/-- At leaf 101 of the 9-atom cover, part 42, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf101 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(8, 200)], [(5, 300)], [(13, 300)], [(4, (mkRat 1100 3))], [(15, (mkRat 1300 3))], [(2, 300)], [(16, (mkRat 4 3))], [(17, 2)], [(0, 500)]]
/-- At leaf 102 of the 9-atom cover, part 42, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf102 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(8, 200)], [(5, 300)], [(13, 300)], [(4, (mkRat 1100 3))], [(15, (mkRat 1300 3))], [(2, 300)], [(14, (mkRat 800 3))], [(17, (mkRat 11 6))], [(11, 500)]]
/-- At leaf 103 of the 9-atom cover, part 42, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf103 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(8, 200)], [(5, 300)], [(13, 300)], [(4, (mkRat 1100 3))], [(15, (mkRat 1300 3))], [(17, (mkRat 3 2))], [(16, (mkRat 13 6))], [(14, 400)], [(0, 500)]]
/-- At leaf 104 of the 9-atom cover, part 42, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf104 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(8, 200)], [(5, 300)], [(13, 300)], [(4, (mkRat 1100 3))], [(7, (mkRat 1300 3))], [(17, (mkRat 17 6))], [(2, (mkRat 1300 3))], [(14, 400)], [(0, 500)]]
/-- At leaf 105 of the 9-atom cover, part 42, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf105 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(8, 200)], [(5, 300)], [(13, 300)], [(16, (mkRat 1100 3))], [(2, 300)], [(17, (mkRat 4 3))], [(18, 2)], [(15, 300)], [(10, 500)]]
/-- At leaf 106 of the 9-atom cover, part 42, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf106 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(8, 200)], [(5, 300)], [(13, 300)], [(16, (mkRat 1100 3))], [(2, 300)], [(14, (mkRat 800 3))], [(15, 300)], [(18, (mkRat 11 6))], [(11, 500)]]
/-- At leaf 107 of the 9-atom cover, part 42, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf107 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(8, 200)], [(5, 300)], [(13, 300)], [(16, (mkRat 1100 3))], [(7, 300)], [(17, (mkRat 13 6))], [(14, 400)], [(15, 300)], [(10, 500)]]
/-- At leaf 108 of the 9-atom cover, part 42, these witnesses imply membership in simplex 42 from the active inequalities. -/
noncomputable def coverLeaf108 : CubeRootPolytopeCutTree 8 :=
  .simplex 42 ![[(8, 200)], [(9, 300)], [(13, 300)], [(16, (mkRat 700 3))], [(2, 300)], [(17, (mkRat 4 3))], [(18, 2)], [(4, 300)], [(10, 500)]]
/-- At leaf 109 of the 9-atom cover, part 42, these witnesses imply membership in simplex 43 from the active inequalities. -/
noncomputable def coverLeaf109 : CubeRootPolytopeCutTree 8 :=
  .simplex 43 ![[(8, 200)], [(9, 300)], [(13, 300)], [(16, (mkRat 700 3))], [(2, 300)], [(14, (mkRat 800 3))], [(4, 300)], [(18, (mkRat 11 6))], [(11, 500)]]
/-- At leaf 110 of the 9-atom cover, part 42, these witnesses imply membership in simplex 44 from the active inequalities. -/
noncomputable def coverLeaf110 : CubeRootPolytopeCutTree 8 :=
  .simplex 44 ![[(8, 200)], [(9, 300)], [(13, 300)], [(16, (mkRat 700 3))], [(7, 300)], [(17, (mkRat 13 6))], [(14, 400)], [(4, 300)], [(10, 500)]]
/-- At leaf 111 of the 9-atom cover, part 42, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf111 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(8, 200)], [(5, 300)], [(12, 300)], [(4, (mkRat 1100 3))], [(14, 400)], [(16, (mkRat 1300 3))], [(2, 300)], [(17, (mkRat 11 6))], [(11, 500)]]
/-- At leaf 112 of the 9-atom cover, part 42, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf112 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(8, 200)], [(5, 300)], [(12, 300)], [(4, (mkRat 1100 3))], [(14, 400)], [(16, (mkRat 1300 3))], [(18, (mkRat 3 2))], [(17, (mkRat 13 6))], [(6, 500)]]
/-- At leaf 113 of the 9-atom cover, part 42, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf113 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(8, 200)], [(5, 300)], [(12, 300)], [(4, (mkRat 1100 3))], [(14, 400)], [(7, (mkRat 1300 3))], [(18, (mkRat 17 6))], [(2, (mkRat 1300 3))], [(6, 500)]]
/-- At leaf 114 of the 9-atom cover, part 42, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf114 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(8, 200)], [(5, 300)], [(12, 300)], [(15, (mkRat 1100 3))], [(14, 400)], [(2, 300)], [(16, 300)], [(17, (mkRat 11 6))], [(11, 500)]]
/-- At leaf 115 of the 9-atom cover, part 42, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf115 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(8, 200)], [(5, 300)], [(12, 300)], [(15, (mkRat 1100 3))], [(14, 400)], [(7, 300)], [(17, (mkRat 13 6))], [(16, 300)], [(18, (mkRat 5 2))]]
/-- At leaf 116 of the 9-atom cover, part 42, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf116 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(8, 200)], [(5, 300)], [(12, 300)], [(15, (mkRat 1100 3))], [(10, 400)], [(7, 300)], [(11, (mkRat 1300 3))], [(6, 300)], [(18, (mkRat 19 6))]]
/-- At leaf 117 of the 9-atom cover, part 42, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf117 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(8, 200)], [(9, 300)], [(12, 300)], [(15, (mkRat 700 3))], [(14, 400)], [(2, 300)], [(4, 300)], [(17, (mkRat 11 6))], [(11, 500)]]
/-- At leaf 118 of the 9-atom cover, part 42, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf118 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(8, 200)], [(9, 300)], [(12, 300)], [(15, (mkRat 700 3))], [(14, 400)], [(7, 300)], [(17, (mkRat 13 6))], [(4, 300)], [(16, (mkRat 5 2))]]
/-- At leaf 119 of the 9-atom cover, part 42, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf119 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(8, 200)], [(9, 300)], [(12, 300)], [(15, (mkRat 700 3))], [(10, 400)], [(7, 300)], [(11, (mkRat 1300 3))], [(17, (mkRat 3 2))], [(16, (mkRat 19 6))]]
/-- At leaf 120 of the 9-atom cover, part 42, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf120 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(8, 200)], [(9, 300)], [(12, 300)], [(6, (mkRat 700 3))], [(10, 400)], [(7, 300)], [(11, (mkRat 1300 3))], [(17, (mkRat 17 6))], [(4, (mkRat 1900 3))]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 9-atom cover, part 42. -/
noncomputable def simplexGroup01 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15]
/-- The list of simplices charged together as group 2 of the 9-atom cover, part 42. -/
noncomputable def simplexGroup02 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20, quadratureSimplex21, quadratureSimplex22, quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27, quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31]
/-- The list of simplices charged together as group 3 of the 9-atom cover, part 42. -/
noncomputable def simplexGroup03 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36, quadratureSimplex37, quadratureSimplex38, quadratureSimplex39, quadratureSimplex40, quadratureSimplex41, quadratureSimplex42, quadratureSimplex43, quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47]
/-- The list of simplices charged together as group 4 of the 9-atom cover, part 42. -/
noncomputable def simplexGroup04 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex48, quadratureSimplex49, quadratureSimplex50, quadratureSimplex51, quadratureSimplex52, quadratureSimplex53, quadratureSimplex54, quadratureSimplex55, quadratureSimplex56, quadratureSimplex57, quadratureSimplex58, quadratureSimplex59, quadratureSimplex60, quadratureSimplex61, quadratureSimplex62, quadratureSimplex63]
/-- The list of simplices charged together as group 5 of the 9-atom cover, part 42. -/
noncomputable def simplexGroup05 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex64, quadratureSimplex65, quadratureSimplex66, quadratureSimplex67, quadratureSimplex68, quadratureSimplex69]
/-- Affine form for split 1 of table row 152 in the 9-atom cover, part 42, with opposite signs on the two branches. -/
noncomputable def certificate152Cut01 : CubeRootCellForm 8 :=
  ![69, 269, 69, 69, -131, -131, 69, -131, 69]
/-- Affine cut subtree 2 assigning points of row 152 to simplices in the 9-atom cover, part 42. -/
noncomputable def certificate152Cover02 : CubeRootPolytopeCutTree 8 :=
  .split ![1, 1, 0, 2, 0, -2, 0, 0, 0]
        (.split ![0, -1, 0, -1, 0, 1, 0, 0, 0]
          (.split coordinateRow116
            (.split coordinateRow117
              (.split coordinateRow118
                (coverLeaf0)
                (coverLeaf1))
              (.split coordinateRow119
                (coverLeaf2)
                (coverLeaf3)))
            (.split coordinateRow119
              (.split coordinateRow118
                (.split coordinateRow120
                  (coverLeaf4)
                  (coverLeaf5))
                (coverLeaf6))
              (.split coordinateRow120
                (coverLeaf7)
                (coverLeaf8))))
          (.split coordinateRow116
            (.split coordinateRow117
              (.split coordinateRow121
                (coverLeaf9)
                (coverLeaf10))
              (.split coordinateRow119
                (coverLeaf11)
                (coverLeaf12)))
            (.split coordinateRow119
              (.split coordinateRow121
                (coverLeaf13)
                (.split coordinateRow122
                  (coverLeaf14)
                  (coverLeaf15)))
              (.split coordinateRow122
                (coverLeaf16)
                (coverLeaf17)))))
        (.split coordinateRow123
          (.split coordinateRow119
            (.split coordinateRow117
              (.split coordinateRow116
                (.split ![1, 1, 1, 1, 0, -2, 0, 0, 0]
                  (coverLeaf18)
                  (coverLeaf19))
                (coverLeaf20))
              (.split coordinateRow124
                (.split coordinateRow125
                  (coverLeaf21)
                  (coverLeaf22))
                (.split ![31, -169, 131, -69, -69, -69, -69, -69, 131]
                  (coverLeaf23)
                  (.split coordinateRow126
                    (coverLeaf24)
                    (coverLeaf25)))))
            (.split ![-31, 169, -131, 69, -131, 69, 69, -131, 69]
              (.split coordinateRow126
                (coverLeaf26)
                (coverLeaf27))
              (.split coordinateRow116
                (coverLeaf28)
                (coverLeaf29))))
          (.split coordinateRow124
            (.split coordinateRow127
              (.split coordinateRow128
                (coverLeaf30)
                (coverLeaf31))
              (.split coordinateRow129
                (coverLeaf32)
                (.split coordinateRow130
                  (coverLeaf33)
                  (coverLeaf34))))
            (.split coordinateRow119
              (.split coordinateRow127
                (coverLeaf35)
                (coverLeaf36))
              (.split coordinateRow127
                (coverLeaf37)
                (coverLeaf38)))))
/-- Affine cut subtree 3 assigning points of row 152 to simplices in the 9-atom cover, part 42. -/
noncomputable def certificate152Cover03 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow127
        (.split coordinateRow123
          (.split coordinateRow119
            (.split coordinateRow117
              (.split coordinateRow116
                (coverLeaf39)
                (coverLeaf40))
              (.split coordinateRow125
                (coverLeaf41)
                (coverLeaf42)))
            (.split coordinateRow124
              (.split coordinateRow116
                (.split coordinateRow131
                  (coverLeaf43)
                  (coverLeaf44))
                (coverLeaf45))
              (.split coordinateRow116
                (.split coordinateRow131
                  (coverLeaf46)
                  (coverLeaf47))
                (coverLeaf48))))
          (.split coordinateRow132
            (.split coordinateRow119
              (.split coordinateRow128
                (coverLeaf49)
                (coverLeaf50))
              (.split coordinateRow124
                (coverLeaf51)
                (coverLeaf52)))
            (.split coordinateRow128
              (.split ![169, 69, -31, 69, -31, -31, 69, -31, -31]
                (coverLeaf53)
                (coverLeaf54))
              (.split coordinateRow124
                (coverLeaf55)
                (coverLeaf56)))))
        (.split coordinateRow130
          (.split coordinateRow129
            (.split coordinateRow133
              (.split coordinateRow134
                (coverLeaf57)
                (coverLeaf58))
              (.split ![269, 69, -131, 69, 69, 269, 69, -131, -131]
                (coverLeaf59)
                (coverLeaf60)))
            (.split coordinateRow119
              (.split coordinateRow134
                (coverLeaf61)
                (coverLeaf62))
              (.split coordinateRow133
                (coverLeaf63)
                (coverLeaf64))))
          (.split coordinateRow124
            (.split ![1, -1, 0, 0, -1, 0, 0, -1, 1]
              (.split coordinateRow119
                (coverLeaf65)
                (coverLeaf66))
              (.split ![69, -131, -131, 69, -331, -131, 69, -131, 269]
                (coverLeaf67)
                (coverLeaf68)))
            (.split coordinateRow132
              (coverLeaf69)
              (.split ![69, 69, -31, 69, -131, -131, 69, -31, 69]
                (coverLeaf70)
                (coverLeaf71)))))
/-- Affine cut subtree 1 assigning points of row 152 to simplices in the 9-atom cover, part 42. -/
noncomputable def certificate152Cover01 : CubeRootPolytopeCutTree 8 := .split certificate152Cut01 certificate152Cover02 certificate152Cover03
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 152 in the 9-atom cover, part 42. -/
noncomputable def certificate152 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 152, [.subset 53, .subset 112, .subset 147, .subset 148, .subset 78, .subset 31, .subset 259, .subset 260, .subset 141, .gapLower 5, .gapLower 0, .gapLower 2, .gapLower 4],
    (simplexGroup01 ++
      simplexGroup02 ++
      simplexGroup03 ++
      simplexGroup04 ++
      simplexGroup05),
    certificate152Cover01⟩
/-- The list of simplices charged together as group 6 of the 9-atom cover, part 42. -/
noncomputable def simplexGroup06 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex70, quadratureSimplex71, quadratureSimplex72, quadratureSimplex73, quadratureSimplex74, quadratureSimplex75, quadratureSimplex76, quadratureSimplex77, quadratureSimplex78, quadratureSimplex79, quadratureSimplex80, quadratureSimplex81, quadratureSimplex82, quadratureSimplex83, quadratureSimplex84, quadratureSimplex85]
/-- The list of simplices charged together as group 7 of the 9-atom cover, part 42. -/
noncomputable def simplexGroup07 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex86, quadratureSimplex87, quadratureSimplex88, quadratureSimplex89, quadratureSimplex90, quadratureSimplex91, quadratureSimplex92, quadratureSimplex93, quadratureSimplex94, quadratureSimplex95, quadratureSimplex96, quadratureSimplex97, quadratureSimplex98, quadratureSimplex99, quadratureSimplex100, quadratureSimplex101]
/-- The list of simplices charged together as group 8 of the 9-atom cover, part 42. -/
noncomputable def simplexGroup08 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex102, quadratureSimplex103, quadratureSimplex104, quadratureSimplex105, quadratureSimplex106, quadratureSimplex107, quadratureSimplex108, quadratureSimplex109, quadratureSimplex110, quadratureSimplex111, quadratureSimplex112, quadratureSimplex113, quadratureSimplex114]
/-- Affine form for split 1 of table row 153 in the 9-atom cover, part 42, with opposite signs on the two branches. -/
noncomputable def certificate153Cut01 : CubeRootCellForm 8 :=
  ![0, -1, 0, 0, -1, 0, 0, 1, 0]

end LeanGoldbach.CubeRootNinePolytopePart42
