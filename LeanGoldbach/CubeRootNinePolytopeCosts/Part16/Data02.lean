/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part16.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart16

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex34 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow1, coordinateRow66, coordinateRow60, coordinateRow58, coordinateRow46, coordinateRow30, coordinateRow19, coordinateRow7],
       ![coordinateRow9, coordinateRow67, coordinateRow68, ![(mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat (-552) 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat 1048 13), (mkRat (-552) 13), (mkRat (-552) 13)], coordinateRow65, coordinateRow59, coordinateRow48, coordinateRow33, coordinateRow44], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex35 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow83, coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow92, coordinateRow93, coordinateRow94, ![-262, -262, -662, 138, -262, -262, 138, 138, 138], coordinateRow95, coordinateRow96], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex36 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow83, coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow97, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow92, coordinateRow93, coordinateRow94, ![-262, -262, -662, 138, 138, 138, -262, 138, 138], coordinateRow98, coordinateRow99], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex37 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow83, coordinateRow84, coordinateRow85, coordinateRow100, coordinateRow87, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow92, coordinateRow93, coordinateRow101, ![(mkRat 1441 6), (mkRat 1441 6), (mkRat 3641 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2)], coordinateRow102, coordinateRow96], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex38 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow83, coordinateRow84, coordinateRow85, coordinateRow100, coordinateRow103, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow92, coordinateRow93, coordinateRow101, coordinateRow95, coordinateRow104, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex39 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow83, coordinateRow84, coordinateRow85, coordinateRow106, coordinateRow97, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow92, coordinateRow93, coordinateRow107, ![(mkRat 655 3), (mkRat 655 3), (mkRat 1655 3), -115, -115, -115, (mkRat 655 3), -115, -115], coordinateRow108, coordinateRow99], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex40 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow83, coordinateRow84, coordinateRow85, coordinateRow106, coordinateRow103, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow92, coordinateRow93, coordinateRow107, coordinateRow98, coordinateRow109, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex41 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow83, coordinateRow84, coordinateRow110, coordinateRow100, coordinateRow87, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow92, coordinateRow111, coordinateRow112, coordinateRow113, coordinateRow102, coordinateRow96], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex42 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow83, coordinateRow84, coordinateRow110, coordinateRow100, coordinateRow103, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow92, coordinateRow111, coordinateRow112, coordinateRow114, coordinateRow104, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex43 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow83, coordinateRow84, coordinateRow110, coordinateRow115, coordinateRow103, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow92, coordinateRow111, ![0, 0, 0, 0, (mkRat 1600 3), (mkRat 1600 3), (mkRat (-1600) 3), 0, 0], coordinateRow116, coordinateRow117, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex44 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow83, coordinateRow84, coordinateRow118, coordinateRow106, coordinateRow97, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow92, coordinateRow119, coordinateRow120, coordinateRow121, coordinateRow108, coordinateRow99], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex45 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow83, coordinateRow84, coordinateRow118, coordinateRow106, coordinateRow103, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow92, coordinateRow119, coordinateRow120, coordinateRow122, coordinateRow109, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex46 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow83, coordinateRow84, coordinateRow118, coordinateRow115, coordinateRow103, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow92, coordinateRow119, ![0, 0, 0, 0, -500, -500, 500, 0, 0], coordinateRow123, coordinateRow117, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex47 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow83, coordinateRow124, coordinateRow110, coordinateRow100, coordinateRow87, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow113, coordinateRow102, coordinateRow96], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex48 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow83, coordinateRow124, coordinateRow110, coordinateRow100, coordinateRow103, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow114, coordinateRow104, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex49 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow83, coordinateRow124, coordinateRow110, coordinateRow115, coordinateRow103, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow125, coordinateRow126, coordinateRow128, coordinateRow116, coordinateRow117, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex50 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow83, coordinateRow124, coordinateRow129, coordinateRow115, coordinateRow103, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow125, ![0, 0, 0, 0, (mkRat 800 3), (mkRat 800 3), (mkRat (-800) 3), 0, 0], coordinateRow130, coordinateRow131, coordinateRow117, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex51 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow83, coordinateRow132, coordinateRow118, coordinateRow106, coordinateRow97, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow133, coordinateRow134, coordinateRow135, coordinateRow121, coordinateRow108, coordinateRow99], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex52 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow83, coordinateRow132, coordinateRow118, coordinateRow106, coordinateRow103, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow133, coordinateRow134, coordinateRow135, coordinateRow122, coordinateRow109, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex53 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow83, coordinateRow132, coordinateRow118, coordinateRow115, coordinateRow103, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow133, coordinateRow134, coordinateRow136, coordinateRow123, coordinateRow117, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex54 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow83, coordinateRow132, coordinateRow129, coordinateRow115, coordinateRow103, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow133, ![0, 0, 0, 0, (mkRat (-700) 3), (mkRat (-700) 3), (mkRat 700 3), 0, 0], coordinateRow137, coordinateRow131, coordinateRow117, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex55 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow138, coordinateRow124, coordinateRow110, coordinateRow100, coordinateRow87, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow127, coordinateRow113, coordinateRow102, coordinateRow96], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex56 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow138, coordinateRow124, coordinateRow110, coordinateRow100, coordinateRow103, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow127, coordinateRow114, coordinateRow104, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex57 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow138, coordinateRow124, coordinateRow110, coordinateRow115, coordinateRow103, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow128, coordinateRow116, coordinateRow117, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex58 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow138, coordinateRow124, coordinateRow129, coordinateRow115, coordinateRow103, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow139, coordinateRow140, coordinateRow142, coordinateRow130, coordinateRow131, coordinateRow117, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex59 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow138, coordinateRow143, coordinateRow129, coordinateRow115, coordinateRow103, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow139, coordinateRow144, coordinateRow145, coordinateRow146, coordinateRow131, coordinateRow117, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex60 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow147, coordinateRow132, coordinateRow118, coordinateRow106, coordinateRow97, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow148, coordinateRow149, coordinateRow150, coordinateRow135, coordinateRow121, coordinateRow108, coordinateRow99], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex61 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow147, coordinateRow132, coordinateRow118, coordinateRow106, coordinateRow103, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow148, coordinateRow149, coordinateRow150, coordinateRow135, coordinateRow122, coordinateRow109, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex62 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow147, coordinateRow132, coordinateRow118, coordinateRow115, coordinateRow103, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow148, coordinateRow149, coordinateRow150, coordinateRow136, coordinateRow123, coordinateRow117, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex63 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow147, coordinateRow132, coordinateRow129, coordinateRow115, coordinateRow103, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow148, coordinateRow149, ![(mkRat (-700) 3), (mkRat (-700) 3), 0, 0, (mkRat (-700) 3), (mkRat (-700) 3), 0, 0, (mkRat 700 3)], coordinateRow137, coordinateRow131, coordinateRow117, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex64 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow82, coordinateRow147, coordinateRow143, coordinateRow129, coordinateRow115, coordinateRow103, coordinateRow88],
       ![coordinateRow89, coordinateRow90, coordinateRow148, ![0, 0, 0, 0, (mkRat (-800) 3), (mkRat (-800) 3), (mkRat 800 3), 0, 0], ![(mkRat 700 3), (mkRat 700 3), 0, 0, (mkRat 700 3), (mkRat 700 3), 0, 0, (mkRat (-700) 3)], coordinateRow146, coordinateRow131, coordinateRow117, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex65 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow151, coordinateRow138, coordinateRow124, coordinateRow110, coordinateRow100, coordinateRow87, coordinateRow88],
       ![coordinateRow89, coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow141, coordinateRow127, coordinateRow113, coordinateRow102, coordinateRow96], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex66 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow151, coordinateRow138, coordinateRow124, coordinateRow110, coordinateRow100, coordinateRow103, coordinateRow88],
       ![coordinateRow89, coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow141, coordinateRow127, coordinateRow114, coordinateRow104, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex67 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow151, coordinateRow138, coordinateRow124, coordinateRow110, coordinateRow115, coordinateRow103, coordinateRow88],
       ![coordinateRow89, coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow141, coordinateRow128, coordinateRow116, coordinateRow117, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow151, coordinateRow138, coordinateRow124, coordinateRow129, coordinateRow115, coordinateRow103, coordinateRow88],
       ![coordinateRow89, coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow142, coordinateRow130, coordinateRow131, coordinateRow117, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow81, coordinateRow151, coordinateRow138, coordinateRow143, coordinateRow129, coordinateRow115, coordinateRow103, coordinateRow88],
       ![coordinateRow89, coordinateRow152, coordinateRow153, coordinateRow155, coordinateRow145, coordinateRow146, coordinateRow131, coordinateRow117, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow156, coordinateRow151, coordinateRow138, coordinateRow124, coordinateRow110, coordinateRow100, coordinateRow87, coordinateRow88],
       ![coordinateRow157, coordinateRow158, coordinateRow159, coordinateRow154, coordinateRow141, coordinateRow127, coordinateRow113, coordinateRow102, coordinateRow96], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow156, coordinateRow151, coordinateRow138, coordinateRow124, coordinateRow110, coordinateRow100, coordinateRow103, coordinateRow88],
       ![coordinateRow157, coordinateRow158, coordinateRow159, coordinateRow154, coordinateRow141, coordinateRow127, coordinateRow114, coordinateRow104, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow156, coordinateRow151, coordinateRow138, coordinateRow124, coordinateRow110, coordinateRow115, coordinateRow103, coordinateRow88],
       ![coordinateRow157, coordinateRow158, coordinateRow159, coordinateRow154, coordinateRow141, coordinateRow128, coordinateRow116, coordinateRow117, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex73 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow156, coordinateRow151, coordinateRow138, coordinateRow124, coordinateRow129, coordinateRow115, coordinateRow103, coordinateRow88],
       ![coordinateRow157, coordinateRow158, coordinateRow159, coordinateRow154, coordinateRow142, coordinateRow130, coordinateRow131, coordinateRow117, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow80, coordinateRow156, coordinateRow151, coordinateRow138, coordinateRow143, coordinateRow129, coordinateRow115, coordinateRow103, coordinateRow88],
       ![coordinateRow157, coordinateRow158, coordinateRow159, coordinateRow155, coordinateRow145, coordinateRow146, coordinateRow131, coordinateRow117, coordinateRow105], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow174, coordinateRow175, coordinateRow176, coordinateRow177],
       ![coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow182, coordinateRow183, ![(mkRat 524 3), (mkRat (-1076) 3), (mkRat 524 3), (mkRat 524 3), (mkRat 1324 3), (mkRat 524 3), -92, -92, -92], coordinateRow184, coordinateRow185], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow174, coordinateRow175, coordinateRow186, coordinateRow177],
       ![coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow182, coordinateRow183, ![(mkRat (-1076) 3), (mkRat (-1076) 3), (mkRat 524 3), (mkRat 524 3), 708, (mkRat 524 3), -92, -92, -92], coordinateRow187, coordinateRow188], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex77 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow174, coordinateRow189, coordinateRow176, coordinateRow177],
       ![coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow182, coordinateRow190, ![(mkRat (-917) 3), (mkRat 1883 3), (mkRat (-917) 3), (mkRat (-917) 3), (mkRat (-2317) 3), (mkRat (-917) 3), 161, 161, 161], ![(mkRat (-3497) 6), (mkRat (-3497) 6), (mkRat 1703 6), (mkRat 1703 6), (mkRat 2301 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2)], coordinateRow185], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex78 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow174, coordinateRow189, coordinateRow191, coordinateRow177],
       ![coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow182, coordinateRow190, ![(mkRat (-2800) 3), 0, 0, 0, (mkRat 1400 3), 0, 0, 0, 0], ![(mkRat 1345 3), (mkRat 1345 3), (mkRat (-655) 3), (mkRat (-655) 3), -885, (mkRat (-655) 3), 115, 115, 115], coordinateRow99], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex79 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow174, coordinateRow192, coordinateRow186, coordinateRow177],
       ![coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow182, coordinateRow193, ![(mkRat 1345 4), (mkRat 1345 4), (mkRat (-655) 4), (mkRat (-655) 4), (mkRat (-2655) 4), (mkRat (-655) 4), (mkRat 345 4), (mkRat 345 4), (mkRat 345 4)], coordinateRow194, coordinateRow188], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex80 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow174, coordinateRow192, coordinateRow191, coordinateRow177],
       ![coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow182, coordinateRow193, ![1000, 0, 0, 0, -500, 0, 0, 0, 0], coordinateRow195, coordinateRow99], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex81 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow196, coordinateRow175, coordinateRow176, coordinateRow177],
       ![coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow98, coordinateRow197, coordinateRow198, coordinateRow184, coordinateRow185], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex82 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow196, coordinateRow175, coordinateRow186, coordinateRow177],
       ![coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow98, coordinateRow197, coordinateRow199, coordinateRow187, coordinateRow188], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex83 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow200, coordinateRow173, coordinateRow192, coordinateRow186, coordinateRow177],
       ![coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow201, coordinateRow202, coordinateRow182, coordinateRow203, coordinateRow194, coordinateRow188], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex84 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow200, coordinateRow173, coordinateRow192, coordinateRow191, coordinateRow177],
       ![coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow201, coordinateRow202, coordinateRow182, coordinateRow204, coordinateRow195, coordinateRow99], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex85 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow200, coordinateRow173, coordinateRow196, coordinateRow186, coordinateRow177],
       ![coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow201, coordinateRow202, ![(mkRat (-1345) 3), -115, -115, (mkRat 655 3), (mkRat 655 3), (mkRat (-1345) 3), (mkRat 1655 3), -115, -115], ![(mkRat 807 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat (-993) 2), (mkRat 207 2), (mkRat 207 2)], coordinateRow205, coordinateRow188], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex86 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow200, coordinateRow206, coordinateRow196, coordinateRow186, coordinateRow177],
       ![coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow201, ![(mkRat 1076 3), 92, 92, (mkRat (-524) 3), -708, (mkRat (-524) 3), 92, 92, 92], ![(mkRat 1883 6), (mkRat 161 2), (mkRat 161 2), (mkRat (-917) 6), (mkRat (-917) 6), (mkRat 1883 6), (mkRat (-2317) 6), (mkRat 161 2), (mkRat 161 2)], coordinateRow207, coordinateRow205, coordinateRow188], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 87 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex87 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow208, coordinateRow196, coordinateRow175, coordinateRow176, coordinateRow177],
       ![coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow209, coordinateRow144, coordinateRow207, coordinateRow198, coordinateRow184, coordinateRow185], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 88 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex88 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow208, coordinateRow196, coordinateRow175, coordinateRow186, coordinateRow177],
       ![coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow209, coordinateRow144, coordinateRow207, coordinateRow199, coordinateRow187, coordinateRow188], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 89 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex89 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow208, coordinateRow206, coordinateRow196, coordinateRow186, coordinateRow177],
       ![coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow209, ![(mkRat (-807) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 1593 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)], coordinateRow210, coordinateRow207, coordinateRow205, coordinateRow188], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 90 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex90 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow174, coordinateRow175, coordinateRow211, coordinateRow212],
       ![coordinateRow178, coordinateRow179, coordinateRow213, coordinateRow181, coordinateRow182, coordinateRow214, ![(mkRat 1324 3), (mkRat 1324 3), (mkRat 524 3), (mkRat 524 3), -92, (mkRat 524 3), -92, -92, -92], coordinateRow215, coordinateRow127], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 91 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex91 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow174, coordinateRow175, coordinateRow176, coordinateRow212],
       ![coordinateRow178, coordinateRow179, coordinateRow213, coordinateRow181, coordinateRow182, coordinateRow214, ![(mkRat 1324 3), -92, (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, -92, -92], coordinateRow216, coordinateRow217], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 92 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex92 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow174, coordinateRow218, coordinateRow211, coordinateRow212],
       ![coordinateRow178, coordinateRow179, coordinateRow213, coordinateRow181, coordinateRow182, coordinateRow219, ![-662, -662, -262, -262, 138, -262, 138, 138, 138], coordinateRow220, coordinateRow127], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 93 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex93 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow174, coordinateRow218, coordinateRow221, coordinateRow212],
       ![coordinateRow178, coordinateRow179, coordinateRow213, coordinateRow181, coordinateRow182, coordinateRow219, ![0, -800, 0, 0, 400, 0, 0, 0, 0], coordinateRow222, coordinateRow223], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 94 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex94 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow174, coordinateRow189, coordinateRow176, coordinateRow212],
       ![coordinateRow178, coordinateRow179, coordinateRow213, coordinateRow181, coordinateRow182, coordinateRow190, ![(mkRat (-2317) 3), 161, (mkRat (-917) 3), (mkRat (-917) 3), (mkRat (-917) 3), (mkRat (-917) 3), 161, 161, 161], ![(mkRat 4303 6), (mkRat 4303 6), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2), (mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2)], coordinateRow217], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 95 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex95 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow174, coordinateRow189, coordinateRow221, coordinateRow212],
       ![coordinateRow178, coordinateRow179, coordinateRow213, coordinateRow181, coordinateRow182, coordinateRow190, ![0, (mkRat 2800 3), 0, 0, (mkRat (-1400) 3), 0, 0, 0, 0], ![(mkRat (-5627) 6), (mkRat (-5627) 6), (mkRat (-2227) 6), (mkRat (-2227) 6), (mkRat 391 2), (mkRat (-2227) 6), (mkRat 391 2), (mkRat 391 2), (mkRat 391 2)], coordinateRow223], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 96 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex96 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow196, coordinateRow175, coordinateRow211, coordinateRow212],
       ![coordinateRow178, coordinateRow179, coordinateRow213, coordinateRow181, coordinateRow224, coordinateRow225, coordinateRow226, coordinateRow215, coordinateRow127], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 97 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex97 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow196, coordinateRow175, coordinateRow176, coordinateRow212],
       ![coordinateRow178, coordinateRow179, coordinateRow213, coordinateRow181, coordinateRow224, coordinateRow225, coordinateRow198, coordinateRow216, coordinateRow217], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 98 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex98 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow196, coordinateRow227, coordinateRow211, coordinateRow212],
       ![coordinateRow178, coordinateRow179, coordinateRow213, coordinateRow181, coordinateRow224, ![(mkRat 993 2), (mkRat 993 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)], coordinateRow228, coordinateRow229, coordinateRow127], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 99 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex99 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow230, coordinateRow218, coordinateRow211, coordinateRow212],
       ![coordinateRow178, coordinateRow179, coordinateRow213, coordinateRow181, coordinateRow231, coordinateRow232, ![-400, 0, -400, 0, 0, -400, 400, 0, 0], coordinateRow220, coordinateRow127], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 100 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex100 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow230, coordinateRow218, coordinateRow221, coordinateRow212],
       ![coordinateRow178, coordinateRow179, coordinateRow213, coordinateRow181, coordinateRow231, coordinateRow232, ![262, -138, -138, 262, 262, -138, 262, -138, -138], coordinateRow222, coordinateRow223], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 101 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex101 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow230, coordinateRow227, coordinateRow211, coordinateRow212],
       ![coordinateRow178, coordinateRow179, coordinateRow213, coordinateRow181, coordinateRow231, ![(mkRat (-4303) 6), (mkRat (-4303) 6), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat 299 2), (mkRat 299 2), (mkRat 299 2)], ![400, 0, 400, 0, 0, 400, -400, 0, 0], coordinateRow229, coordinateRow127], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 102 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex102 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow208, coordinateRow196, coordinateRow175, coordinateRow211, coordinateRow212],
       ![coordinateRow178, coordinateRow179, coordinateRow213, coordinateRow233, coordinateRow234, coordinateRow207, coordinateRow226, coordinateRow215, coordinateRow127], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 103 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex103 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow208, coordinateRow196, coordinateRow175, coordinateRow176, coordinateRow212],
       ![coordinateRow178, coordinateRow179, coordinateRow213, coordinateRow233, coordinateRow234, coordinateRow207, coordinateRow198, coordinateRow216, coordinateRow217], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 104 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex104 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow172, coordinateRow208, coordinateRow196, coordinateRow227, coordinateRow211, coordinateRow212],
       ![coordinateRow178, coordinateRow179, coordinateRow213, coordinateRow233, coordinateRow234, coordinateRow96, coordinateRow228, coordinateRow229, coordinateRow127], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 105 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex105 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow235, coordinateRow208, coordinateRow196, coordinateRow175, coordinateRow176, coordinateRow177],
       ![coordinateRow178, coordinateRow179, coordinateRow236, coordinateRow237, coordinateRow238, coordinateRow207, coordinateRow198, coordinateRow184, coordinateRow185], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 106 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex106 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow235, coordinateRow208, coordinateRow196, coordinateRow175, coordinateRow186, coordinateRow177],
       ![coordinateRow178, coordinateRow179, coordinateRow236, coordinateRow237, coordinateRow238, coordinateRow207, coordinateRow199, coordinateRow187, coordinateRow188], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 107 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex107 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow235, coordinateRow208, coordinateRow206, coordinateRow196, coordinateRow186, coordinateRow177],
       ![coordinateRow178, coordinateRow179, coordinateRow236, coordinateRow237, coordinateRow239, coordinateRow210, coordinateRow207, coordinateRow205, coordinateRow188], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 108 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex108 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow235, coordinateRow208, coordinateRow196, coordinateRow175, coordinateRow211, coordinateRow212],
       ![coordinateRow178, coordinateRow179, coordinateRow236, coordinateRow240, coordinateRow238, coordinateRow207, coordinateRow226, coordinateRow215, coordinateRow127], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 109 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex109 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow235, coordinateRow208, coordinateRow196, coordinateRow175, coordinateRow176, coordinateRow212],
       ![coordinateRow178, coordinateRow179, coordinateRow236, coordinateRow240, coordinateRow238, coordinateRow207, coordinateRow198, coordinateRow216, coordinateRow217], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 110 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex110 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow235, coordinateRow208, coordinateRow196, coordinateRow227, coordinateRow211, coordinateRow212],
       ![coordinateRow178, coordinateRow179, coordinateRow236, coordinateRow240, coordinateRow238, coordinateRow96, coordinateRow228, coordinateRow229, coordinateRow127], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 111 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex111 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow241, coordinateRow235, coordinateRow208, coordinateRow196, coordinateRow175, coordinateRow176, coordinateRow177],
       ![coordinateRow178, coordinateRow242, coordinateRow243, coordinateRow244, coordinateRow238, coordinateRow207, coordinateRow198, coordinateRow184, coordinateRow185], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 112 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex112 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow241, coordinateRow235, coordinateRow208, coordinateRow196, coordinateRow175, coordinateRow186, coordinateRow177],
       ![coordinateRow178, coordinateRow242, coordinateRow243, coordinateRow244, coordinateRow238, coordinateRow207, coordinateRow199, coordinateRow187, coordinateRow188], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 113 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex113 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow241, coordinateRow235, coordinateRow208, coordinateRow206, coordinateRow196, coordinateRow186, coordinateRow177],
       ![coordinateRow178, coordinateRow242, coordinateRow243, coordinateRow244, coordinateRow239, coordinateRow210, coordinateRow207, coordinateRow205, coordinateRow188], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 114 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex114 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow241, coordinateRow235, coordinateRow208, coordinateRow196, coordinateRow175, coordinateRow211, coordinateRow212],
       ![coordinateRow178, coordinateRow242, coordinateRow243, coordinateRow245, coordinateRow238, coordinateRow207, coordinateRow226, coordinateRow215, coordinateRow127], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 115 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex115 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow241, coordinateRow235, coordinateRow208, coordinateRow196, coordinateRow175, coordinateRow176, coordinateRow212],
       ![coordinateRow178, coordinateRow242, coordinateRow243, coordinateRow245, coordinateRow238, coordinateRow207, coordinateRow198, coordinateRow216, coordinateRow217], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 116 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex116 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow241, coordinateRow235, coordinateRow208, coordinateRow196, coordinateRow227, coordinateRow211, coordinateRow212],
       ![coordinateRow178, coordinateRow242, coordinateRow243, coordinateRow245, coordinateRow238, coordinateRow96, coordinateRow228, coordinateRow229, coordinateRow127], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 117 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex117 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow200, coordinateRow173, coordinateRow246, coordinateRow192, coordinateRow186, coordinateRow177],
       ![coordinateRow247, coordinateRow179, coordinateRow180, coordinateRow248, coordinateRow182, coordinateRow249, coordinateRow203, coordinateRow194, coordinateRow188], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 118 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex118 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow200, coordinateRow173, coordinateRow246, coordinateRow192, coordinateRow191, coordinateRow177],
       ![coordinateRow247, coordinateRow179, coordinateRow180, coordinateRow248, coordinateRow182, coordinateRow249, coordinateRow204, coordinateRow195, coordinateRow99], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 119 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex119 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow200, coordinateRow173, coordinateRow246, coordinateRow186, coordinateRow177, coordinateRow250],
       ![coordinateRow247, coordinateRow179, coordinateRow180, coordinateRow248, coordinateRow182, ![0, 500, -500, 0, 0, -1000, 500, 0, 0], coordinateRow205, coordinateRow188, ![(mkRat 1883 3), (mkRat (-917) 3), (mkRat 1883 3), (mkRat (-917) 3), (mkRat (-917) 3), (mkRat 1883 3), (mkRat (-2317) 3), 161, 161]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 120 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex120 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow200, coordinateRow173, coordinateRow196, coordinateRow186, coordinateRow177, coordinateRow250],
       ![coordinateRow247, coordinateRow179, coordinateRow180, coordinateRow248, ![0, 0, 0, 0, 0, (mkRat (-2000) 3), (mkRat 1000 3), 0, 0], ![0, -300, 300, 0, 0, 600, -300, 0, 0], coordinateRow205, coordinateRow188, coordinateRow251], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 121 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex121 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow200, coordinateRow206, coordinateRow196, coordinateRow186, coordinateRow177, coordinateRow250],
       ![coordinateRow247, coordinateRow179, coordinateRow180, ![0, 0, 0, 0, (mkRat (-1600) 3), 0, (mkRat 800 3), 0, 0], ![0, 0, 0, 0, 0, (mkRat 1400 3), (mkRat (-700) 3), 0, 0], coordinateRow207, coordinateRow205, coordinateRow188, coordinateRow251], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 122 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex122 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow171, coordinateRow235, coordinateRow206, coordinateRow196, coordinateRow186, coordinateRow177, coordinateRow250],
       ![coordinateRow247, coordinateRow179, coordinateRow236, coordinateRow237, coordinateRow252, coordinateRow207, coordinateRow205, coordinateRow188, coordinateRow251], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 123 in the 9-atom cover, part 16. -/
noncomputable def quadratureSimplex123 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow169, coordinateRow170, coordinateRow241, coordinateRow235, coordinateRow206, coordinateRow196, coordinateRow186, coordinateRow177, coordinateRow250],
       ![coordinateRow247, coordinateRow242, coordinateRow243, coordinateRow244, coordinateRow252, coordinateRow207, coordinateRow205, coordinateRow188, coordinateRow251], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 16, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 1800 13))], [(7, (mkRat 2200 13))], [(4, 200)], [(3, (mkRat 2800 13))], [(13, (mkRat 9 13))], [(15, (mkRat 1600 13))], [(14, (mkRat 10 13))]]
/-- At leaf 1 of the 9-atom cover, part 16, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 1800 13))], [(7, (mkRat 2200 13))], [(4, 200)], [(3, (mkRat 2800 13))], [(12, (mkRat 9 13))], [(15, (mkRat 2200 13))], [(1, (mkRat 2000 13))]]
/-- At leaf 2 of the 9-atom cover, part 16, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 1800 13))], [(15, (mkRat 11 13))], [(14, (mkRat 9 13))], [(4, 200)], [(3, (mkRat 2800 13))], [(13, (mkRat 9 13))], [(1, (mkRat 1600 13))]]
/-- At leaf 3 of the 9-atom cover, part 16, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(0, (mkRat 1800 13))], [(15, (mkRat 7 13))], [(7, (mkRat 1800 13))], [(4, 200)], [(3, (mkRat 2800 13))], [(13, (mkRat 9 13))], [(1, (mkRat 1600 13))]]
/-- At leaf 4 of the 9-atom cover, part 16, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 1800 13))], [(7, (mkRat 2200 13))], [(4, 200)], [(14, (mkRat 7 13))], [(13, (mkRat 6 13))], [(12, (mkRat 8 13))], [(15, (mkRat 10 13))]]
/-- At leaf 5 of the 9-atom cover, part 16, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 1800 13))], [(16, (mkRat 11 13))], [(15, (mkRat 9 13))], [(4, 200)], [(14, (mkRat 7 13))], [(13, (mkRat 6 13))], [(2, (mkRat 3200 13))]]
/-- At leaf 6 of the 9-atom cover, part 16, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(0, (mkRat 1800 13))], [(16, (mkRat 7 13))], [(7, (mkRat 1800 13))], [(4, 200)], [(14, (mkRat 7 13))], [(13, (mkRat 6 13))], [(2, (mkRat 3200 13))]]
/-- At leaf 7 of the 9-atom cover, part 16, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 1800 13))], [(7, (mkRat 2200 13))], [(11, 1)], [(14, (mkRat 12 13))], [(3, (mkRat 2400 13))], [(12, (mkRat 8 13))], [(15, (mkRat 10 13))]]
/-- At leaf 8 of the 9-atom cover, part 16, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 1800 13))], [(16, (mkRat 11 13))], [(15, (mkRat 9 13))], [(11, 1)], [(14, (mkRat 12 13))], [(3, (mkRat 2400 13))], [(2, (mkRat 3200 13))]]
/-- At leaf 9 of the 9-atom cover, part 16, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(0, (mkRat 1800 13))], [(16, (mkRat 7 13))], [(7, (mkRat 1800 13))], [(11, 1)], [(14, (mkRat 12 13))], [(3, (mkRat 2400 13))], [(2, (mkRat 3200 13))]]
/-- At leaf 10 of the 9-atom cover, part 16, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 1800 13))], [(7, (mkRat 2200 13))], [(4, 200)], [(15, (mkRat 7 13))], [(14, (mkRat 1200 13))], [(12, (mkRat 8 13))], [(2, (mkRat 4000 13))]]
/-- At leaf 11 of the 9-atom cover, part 16, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 1800 13))], [(7, (mkRat 2200 13))], [(11, 1)], [(15, (mkRat 12 13))], [(13, (mkRat 6 13))], [(12, (mkRat 8 13))], [(2, (mkRat 4000 13))]]
/-- At leaf 12 of the 9-atom cover, part 16, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 1800 13))], [(7, (mkRat 2200 13))], [(4, 200)], [(13, (mkRat 7 13))], [(12, (mkRat 9 13))], [(15, (mkRat 11 13))], [(1, (mkRat 2000 13))]]
/-- At leaf 13 of the 9-atom cover, part 16, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 1800 13))], [(7, (mkRat 2200 13))], [(4, 200)], [(13, (mkRat 7 13))], [(14, (mkRat 1800 13))], [(15, (mkRat 8 13))], [(2, (mkRat 4000 13))]]
/-- At leaf 14 of the 9-atom cover, part 16, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 1800 13))], [(7, (mkRat 2200 13))], [(6, 200)], [(13, (mkRat 15 13))], [(3, (mkRat 3600 13))], [(15, (mkRat 11 13))], [(1, (mkRat 2000 13))]]
/-- At leaf 15 of the 9-atom cover, part 16, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 1800 13))], [(7, (mkRat 2200 13))], [(6, 200)], [(13, (mkRat 15 13))], [(14, (mkRat 9 13))], [(15, (mkRat 8 13))], [(2, (mkRat 4000 13))]]
/-- At leaf 16 of the 9-atom cover, part 16, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 1800 13))], [(7, (mkRat 2200 13))], [(11, 1)], [(15, (mkRat 2400 13))], [(13, (mkRat 14 13))], [(3, (mkRat 3200 13))], [(2, (mkRat 4000 13))]]
/-- At leaf 17 of the 9-atom cover, part 16, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 1800 13))], [(7, (mkRat 2200 13))], [(6, 200)], [(15, (mkRat 3000 13))], [(14, (mkRat 14 13))], [(3, (mkRat 3200 13))], [(2, (mkRat 4000 13))]]
/-- At leaf 18 of the 9-atom cover, part 16, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 1800 13))], [(14, (mkRat 11 13))], [(11, (mkRat 10 13))], [(4, (mkRat 2400 13))], [(3, (mkRat 2400 13))], [(13, (mkRat 8 13))], [(12, (mkRat 10 13))]]
/-- At leaf 19 of the 9-atom cover, part 16, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(15, (mkRat 9 13))], [(14, (mkRat 8 13))], [(7, (mkRat 2000 13))], [(4, (mkRat 2400 13))], [(3, (mkRat 2400 13))], [(13, (mkRat 8 13))], [(12, (mkRat 10 13))]]
/-- At leaf 20 of the 9-atom cover, part 16, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(10, (mkRat 1600 13))], [(5, (mkRat 1600 13))], [(15, (mkRat 7 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2000 13))], [(4, (mkRat 2400 13))], [(3, (mkRat 2400 13))], [(13, (mkRat 8 13))], [(12, (mkRat 10 13))]]
/-- At leaf 21 of the 9-atom cover, part 16, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 1800 13))], [(15, (mkRat 11 13))], [(11, (mkRat 10 13))], [(4, (mkRat 2400 13))], [(14, (mkRat 6 13))], [(13, (mkRat 8 13))], [(2, (mkRat 4000 13))]]
/-- At leaf 22 of the 9-atom cover, part 16, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(16, (mkRat 9 13))], [(15, (mkRat 8 13))], [(7, (mkRat 2000 13))], [(4, (mkRat 2400 13))], [(14, (mkRat 6 13))], [(13, (mkRat 8 13))], [(2, (mkRat 4000 13))]]
/-- At leaf 23 of the 9-atom cover, part 16, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(10, (mkRat 1600 13))], [(5, (mkRat 1600 13))], [(16, (mkRat 7 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2000 13))], [(4, (mkRat 2400 13))], [(14, (mkRat 6 13))], [(13, (mkRat 8 13))], [(2, (mkRat 4000 13))]]
/-- At leaf 24 of the 9-atom cover, part 16, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 1800 13))], [(15, (mkRat 11 13))], [(11, (mkRat 10 13))], [(6, (mkRat 2400 13))], [(14, (mkRat 14 13))], [(3, (mkRat 3200 13))], [(2, (mkRat 4000 13))]]
/-- At leaf 25 of the 9-atom cover, part 16, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(16, (mkRat 9 13))], [(15, (mkRat 8 13))], [(7, (mkRat 2000 13))], [(6, (mkRat 2400 13))], [(14, (mkRat 14 13))], [(3, (mkRat 3200 13))], [(2, (mkRat 4000 13))]]
/-- At leaf 26 of the 9-atom cover, part 16, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(10, (mkRat 1600 13))], [(5, (mkRat 1600 13))], [(16, (mkRat 7 13))], [(8, (mkRat 1600 13))], [(7, (mkRat 2000 13))], [(6, (mkRat 2400 13))], [(14, (mkRat 14 13))], [(3, (mkRat 3200 13))], [(2, (mkRat 4000 13))]]
/-- At leaf 27 of the 9-atom cover, part 16, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 1800 13))], [(13, (mkRat 11 13))], [(15, (mkRat 1800 13))], [(11, (mkRat 8 13))], [(4, (mkRat 2400 13))], [(3, (mkRat 2400 13))], [(2, (mkRat 3200 13))]]
/-- At leaf 28 of the 9-atom cover, part 16, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(8, (mkRat 1800 13))], [(14, (mkRat 11 13))], [(15, (mkRat 2000 13))], [(12, (mkRat 8 13))], [(4, (mkRat 2400 13))], [(3, (mkRat 2400 13))], [(2, (mkRat 3200 13))]]
/-- At leaf 29 of the 9-atom cover, part 16, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(15, (mkRat 9 13))], [(14, (mkRat 8 13))], [(13, (mkRat 10 13))], [(12, (mkRat 8 13))], [(4, (mkRat 2400 13))], [(3, (mkRat 2400 13))], [(2, (mkRat 3200 13))]]
/-- At leaf 30 of the 9-atom cover, part 16, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(10, (mkRat 1600 13))], [(5, (mkRat 1600 13))], [(15, (mkRat 7 13))], [(8, (mkRat 1600 13))], [(13, (mkRat 10 13))], [(12, (mkRat 8 13))], [(4, (mkRat 2400 13))], [(3, (mkRat 2400 13))], [(2, (mkRat 3200 13))]]
/-- At leaf 31 of the 9-atom cover, part 16, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(0, (mkRat 1800 13))], [(13, (mkRat 7 13))], [(15, (mkRat 9 13))], [(11, (mkRat 8 13))], [(4, (mkRat 2400 13))], [(3, (mkRat 2400 13))], [(2, (mkRat 3200 13))]]
/-- At leaf 32 of the 9-atom cover, part 16, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(0, (mkRat 1800 13))], [(14, (mkRat 1400 13))], [(15, (mkRat 6 13))], [(7, (mkRat 1600 13))], [(4, (mkRat 2400 13))], [(3, (mkRat 2400 13))], [(2, (mkRat 3200 13))]]
/-- At leaf 33 of the 9-atom cover, part 16, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(10, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(15, (mkRat 9 13))], [(14, (mkRat 1600 13))], [(13, (mkRat 6 13))], [(7, (mkRat 1600 13))], [(4, (mkRat 2400 13))], [(3, (mkRat 2400 13))], [(2, (mkRat 3200 13))]]
/-- At leaf 34 of the 9-atom cover, part 16, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(10, (mkRat 1600 13))], [(5, (mkRat 1600 13))], [(15, (mkRat 7 13))], [(0, (mkRat 1600 13))], [(13, (mkRat 6 13))], [(7, (mkRat 1600 13))], [(4, (mkRat 2400 13))], [(3, (mkRat 2400 13))], [(2, (mkRat 3200 13))]]
/-- At leaf 35 of the 9-atom cover, part 16, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(10, (mkRat 1000 3))], [(9, 300)], [(8, (mkRat 1000 3))], [(5, 300)], [(4, (mkRat 1700 3))], [(3, 800)], [(14, 2)], [(15, (mkRat 1100 3))], [(0, 300)]]
/-- At leaf 36 of the 9-atom cover, part 16, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(10, (mkRat 1000 3))], [(9, 300)], [(8, (mkRat 1000 3))], [(5, 300)], [(4, (mkRat 1700 3))], [(3, 800)], [(13, 2)], [(15, (mkRat 1000 3))], [(1, 300)]]
/-- At leaf 37 of the 9-atom cover, part 16, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(10, (mkRat 1000 3))], [(9, 300)], [(8, (mkRat 1000 3))], [(5, 300)], [(4, (mkRat 1700 3))], [(15, 2)], [(14, (mkRat 11 6))], [(13, (mkRat 11 6))], [(0, 300)]]
/-- At leaf 38 of the 9-atom cover, part 16, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(10, (mkRat 1000 3))], [(9, 300)], [(8, (mkRat 1000 3))], [(5, 300)], [(11, (mkRat 17 6))], [(15, (mkRat 8 3))], [(3, (mkRat 2200 3))], [(13, (mkRat 11 6))], [(0, 300)]]
/-- At leaf 39 of the 9-atom cover, part 16, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(10, (mkRat 1000 3))], [(9, 300)], [(8, (mkRat 1000 3))], [(5, 300)], [(4, (mkRat 1700 3))], [(15, 2)], [(14, (mkRat 1100 3))], [(13, (mkRat 3 2))], [(2, 300)]]
/-- At leaf 40 of the 9-atom cover, part 16, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(10, (mkRat 1000 3))], [(9, 300)], [(8, (mkRat 1000 3))], [(5, 300)], [(11, (mkRat 17 6))], [(15, (mkRat 8 3))], [(12, (mkRat 11 6))], [(13, (mkRat 3 2))], [(2, 300)]]
/-- At leaf 41 of the 9-atom cover, part 16, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(10, (mkRat 1000 3))], [(9, 300)], [(8, (mkRat 1000 3))], [(5, 300)], [(4, (mkRat 1700 3))], [(12, 2)], [(13, (mkRat 5 3))], [(15, (mkRat 5 3))], [(1, 300)]]
/-- At leaf 42 of the 9-atom cover, part 16, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(10, (mkRat 1000 3))], [(9, 300)], [(8, (mkRat 1000 3))], [(5, 300)], [(4, (mkRat 1700 3))], [(12, 2)], [(14, (mkRat 1000 3))], [(15, (mkRat 3 2))], [(2, 300)]]
/-- At leaf 43 of the 9-atom cover, part 16, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(10, (mkRat 1000 3))], [(9, 300)], [(8, (mkRat 1000 3))], [(5, 300)], [(15, (mkRat 17 6))], [(12, (mkRat 5 2))], [(3, (mkRat 2000 3))], [(14, (mkRat 5 3))], [(1, 300)]]
/-- At leaf 44 of the 9-atom cover, part 16, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(10, (mkRat 1000 3))], [(9, 300)], [(8, (mkRat 1000 3))], [(16, 300)], [(15, (mkRat 7 6))], [(4, 500)], [(3, (mkRat 2000 3))], [(14, (mkRat 5 3))], [(1, 300)]]
/-- At leaf 45 of the 9-atom cover, part 16, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(10, (mkRat 1000 3))], [(9, 300)], [(7, (mkRat 1000 3))], [(16, (mkRat 800 3))], [(5, (mkRat 700 3))], [(4, 500)], [(3, (mkRat 2000 3))], [(14, (mkRat 5 3))], [(1, 300)]]
/-- At leaf 46 of the 9-atom cover, part 16, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(10, (mkRat 1000 3))], [(9, 300)], [(8, (mkRat 1000 3))], [(5, 300)], [(15, (mkRat 17 6))], [(12, (mkRat 5 2))], [(13, (mkRat 5 3))], [(14, (mkRat 3 2))], [(2, 300)]]
/-- At leaf 47 of the 9-atom cover, part 16, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(10, (mkRat 1000 3))], [(9, 300)], [(8, (mkRat 1000 3))], [(16, 300)], [(15, (mkRat 7 6))], [(4, 500)], [(13, (mkRat 5 3))], [(14, (mkRat 3 2))], [(2, 300)]]
/-- At leaf 48 of the 9-atom cover, part 16, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(10, (mkRat 1000 3))], [(9, 300)], [(7, (mkRat 1000 3))], [(16, (mkRat 800 3))], [(5, (mkRat 700 3))], [(4, 500)], [(13, (mkRat 5 3))], [(14, (mkRat 3 2))], [(2, 300)]]
/-- At leaf 49 of the 9-atom cover, part 16, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(10, (mkRat 1000 3))], [(9, 300)], [(8, (mkRat 1000 3))], [(5, 300)], [(11, (mkRat 17 6))], [(15, (mkRat 1600 3))], [(12, (mkRat 7 3))], [(3, 600)], [(2, 300)]]
/-- At leaf 50 of the 9-atom cover, part 16, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(10, (mkRat 1000 3))], [(9, 300)], [(8, (mkRat 1000 3))], [(5, 300)], [(14, (mkRat 17 6))], [(15, 500)], [(13, (mkRat 7 3))], [(3, 600)], [(2, 300)]]
/-- At leaf 51 of the 9-atom cover, part 16, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(10, (mkRat 1000 3))], [(9, 300)], [(8, (mkRat 1000 3))], [(15, 300)], [(14, (mkRat 7 6))], [(11, (mkRat 5 2))], [(13, (mkRat 7 3))], [(3, 600)], [(2, 300)]]
/-- At leaf 52 of the 9-atom cover, part 16, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(10, (mkRat 1000 3))], [(9, 300)], [(7, (mkRat 1000 3))], [(15, (mkRat 800 3))], [(5, (mkRat 700 3))], [(11, (mkRat 5 2))], [(13, (mkRat 7 3))], [(3, 600)], [(2, 300)]]
/-- At leaf 53 of the 9-atom cover, part 16, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(10, (mkRat 1000 3))], [(9, 300)], [(8, (mkRat 1000 3))], [(14, 300)], [(11, (mkRat 4 3))], [(4, (mkRat 1600 3))], [(3, (mkRat 2200 3))], [(15, (mkRat 11 6))], [(0, 300)]]
/-- At leaf 54 of the 9-atom cover, part 16, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(10, (mkRat 1000 3))], [(9, 300)], [(8, (mkRat 1000 3))], [(14, 300)], [(11, (mkRat 4 3))], [(4, (mkRat 1600 3))], [(16, (mkRat 11 6))], [(15, (mkRat 3 2))], [(2, 300)]]
/-- At leaf 55 of the 9-atom cover, part 16, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(10, (mkRat 1000 3))], [(9, 300)], [(8, (mkRat 1000 3))], [(14, 300)], [(11, (mkRat 4 3))], [(12, (mkRat 8 3))], [(16, (mkRat 7 3))], [(3, 600)], [(2, 300)]]
/-- At leaf 56 of the 9-atom cover, part 16, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(10, (mkRat 1000 3))], [(9, 300)], [(13, (mkRat 5 3))], [(14, 300)], [(5, (mkRat 800 3))], [(4, (mkRat 1600 3))], [(3, (mkRat 2200 3))], [(15, (mkRat 11 6))], [(0, 300)]]
/-- At leaf 57 of the 9-atom cover, part 16, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(10, (mkRat 1000 3))], [(9, 300)], [(13, (mkRat 5 3))], [(14, 300)], [(5, (mkRat 800 3))], [(4, (mkRat 1600 3))], [(16, (mkRat 11 6))], [(15, (mkRat 3 2))], [(2, 300)]]
/-- At leaf 58 of the 9-atom cover, part 16, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(10, (mkRat 1000 3))], [(9, 300)], [(13, (mkRat 5 3))], [(14, 300)], [(5, (mkRat 800 3))], [(12, (mkRat 8 3))], [(16, (mkRat 7 3))], [(3, 600)], [(2, 300)]]
/-- At leaf 59 of the 9-atom cover, part 16, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(10, (mkRat 1000 3))], [(14, (mkRat 3 2))], [(13, (mkRat 4 3))], [(8, 300)], [(5, (mkRat 800 3))], [(4, (mkRat 1600 3))], [(3, (mkRat 2200 3))], [(15, (mkRat 11 6))], [(0, 300)]]
/-- At leaf 60 of the 9-atom cover, part 16, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(10, (mkRat 1000 3))], [(14, (mkRat 3 2))], [(13, (mkRat 4 3))], [(8, 300)], [(5, (mkRat 800 3))], [(4, (mkRat 1600 3))], [(16, (mkRat 11 6))], [(15, (mkRat 3 2))], [(2, 300)]]
/-- At leaf 61 of the 9-atom cover, part 16, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(10, (mkRat 1000 3))], [(14, (mkRat 3 2))], [(13, (mkRat 4 3))], [(8, 300)], [(5, (mkRat 800 3))], [(12, (mkRat 8 3))], [(16, (mkRat 7 3))], [(3, 600)], [(2, 300)]]
/-- At leaf 62 of the 9-atom cover, part 16, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(6, (mkRat 1000 3))], [(14, (mkRat 3 2))], [(9, (mkRat 800 3))], [(8, 300)], [(5, (mkRat 800 3))], [(4, (mkRat 1600 3))], [(3, (mkRat 2200 3))], [(15, (mkRat 11 6))], [(0, 300)]]
/-- At leaf 63 of the 9-atom cover, part 16, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(6, (mkRat 1000 3))], [(14, (mkRat 3 2))], [(9, (mkRat 800 3))], [(8, 300)], [(5, (mkRat 800 3))], [(4, (mkRat 1600 3))], [(16, (mkRat 11 6))], [(15, (mkRat 3 2))], [(2, 300)]]
/-- At leaf 64 of the 9-atom cover, part 16, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(6, (mkRat 1000 3))], [(14, (mkRat 3 2))], [(9, (mkRat 800 3))], [(8, 300)], [(5, (mkRat 800 3))], [(12, (mkRat 8 3))], [(16, (mkRat 7 3))], [(3, 600)], [(2, 300)]]
/-- At leaf 65 of the 9-atom cover, part 16, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(10, (mkRat 1000 3))], [(9, 300)], [(8, (mkRat 1000 3))], [(14, 300)], [(15, (mkRat 800 3))], [(12, 1)], [(4, (mkRat 1400 3))], [(3, 600)], [(2, 300)]]
/-- At leaf 66 of the 9-atom cover, part 16, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(10, (mkRat 1000 3))], [(9, 300)], [(8, (mkRat 1000 3))], [(13, 300)], [(15, (mkRat 700 3))], [(11, 1)], [(4, (mkRat 1400 3))], [(3, 600)], [(2, 300)]]
/-- At leaf 67 of the 9-atom cover, part 16, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(10, (mkRat 1000 3))], [(9, 300)], [(15, (mkRat 5 3))], [(14, 300)], [(13, (mkRat 800 3))], [(12, 1)], [(4, (mkRat 1400 3))], [(3, 600)], [(2, 300)]]
/-- At leaf 68 of the 9-atom cover, part 16, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(10, (mkRat 1000 3))], [(16, (mkRat 3 2))], [(15, (mkRat 4 3))], [(8, 300)], [(13, (mkRat 800 3))], [(12, 1)], [(4, (mkRat 1400 3))], [(3, 600)], [(2, 300)]]
/-- At leaf 69 of the 9-atom cover, part 16, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(6, (mkRat 1000 3))], [(16, (mkRat 3 2))], [(9, (mkRat 800 3))], [(8, 300)], [(13, (mkRat 800 3))], [(12, 1)], [(4, (mkRat 1400 3))], [(3, 600)], [(2, 300)]]
/-- At leaf 70 of the 9-atom cover, part 16, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(10, (mkRat 1000 3))], [(9, 300)], [(15, (mkRat 5 3))], [(14, 300)], [(13, (mkRat 700 3))], [(5, 200)], [(4, (mkRat 1400 3))], [(3, 600)], [(2, 300)]]
/-- At leaf 71 of the 9-atom cover, part 16, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(10, (mkRat 1000 3))], [(16, (mkRat 3 2))], [(15, (mkRat 4 3))], [(7, 300)], [(13, (mkRat 700 3))], [(5, 200)], [(4, (mkRat 1400 3))], [(3, 600)], [(2, 300)]]
/-- At leaf 72 of the 9-atom cover, part 16, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(6, (mkRat 1000 3))], [(16, (mkRat 3 2))], [(9, (mkRat 800 3))], [(7, 300)], [(13, (mkRat 700 3))], [(5, 200)], [(4, (mkRat 1400 3))], [(3, 600)], [(2, 300)]]
/-- At leaf 73 of the 9-atom cover, part 16, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(10, (mkRat 1000 3))], [(9, 300)], [(7, (mkRat 1000 3))], [(13, (mkRat 800 3))], [(15, (mkRat 700 3))], [(11, 1)], [(4, (mkRat 1400 3))], [(3, 600)], [(2, 300)]]
/-- At leaf 74 of the 9-atom cover, part 16, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(10, (mkRat 1000 3))], [(9, 300)], [(7, (mkRat 1000 3))], [(14, (mkRat 800 3))], [(15, (mkRat 700 3))], [(5, 200)], [(4, (mkRat 1400 3))], [(3, 600)], [(2, 300)]]
/-- At leaf 75 of the 9-atom cover, part 16, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(3, 300)], [(11, (mkRat 800 3))], [(2, 300)], [(10, (mkRat 1000 3))], [(9, (mkRat 1000 3))], [(15, 300)], [(16, (mkRat 4 3))], [(13, (mkRat 1100 3))], [(4, (mkRat 1600 3))]]
/-- At leaf 76 of the 9-atom cover, part 16, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(3, 300)], [(11, (mkRat 800 3))], [(2, 300)], [(10, (mkRat 1000 3))], [(9, (mkRat 1000 3))], [(14, (mkRat 3 2))], [(16, 2)], [(17, (mkRat 11 6))], [(4, (mkRat 1600 3))]]
/-- At leaf 77 of the 9-atom cover, part 16, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf77 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(3, 300)], [(11, (mkRat 800 3))], [(2, 300)], [(10, (mkRat 1000 3))], [(9, (mkRat 1000 3))], [(14, (mkRat 3 2))], [(13, 400)], [(17, (mkRat 17 6))], [(0, (mkRat 1600 3))]]
/-- At leaf 78 of the 9-atom cover, part 16, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf78 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(3, 300)], [(11, (mkRat 800 3))], [(2, 300)], [(10, (mkRat 1000 3))], [(17, (mkRat 1000 3))], [(15, 300)], [(14, (mkRat 4 3))], [(13, (mkRat 1100 3))], [(4, (mkRat 1600 3))]]
/-- At leaf 79 of the 9-atom cover, part 16, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf79 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(3, 300)], [(11, (mkRat 800 3))], [(2, 300)], [(16, (mkRat 1000 3))], [(17, 300)], [(9, 300)], [(14, (mkRat 4 3))], [(13, (mkRat 1100 3))], [(4, (mkRat 1600 3))]]
/-- At leaf 80 of the 9-atom cover, part 16, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf80 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(3, 300)], [(11, (mkRat 800 3))], [(17, (mkRat 3 2))], [(16, (mkRat 800 3))], [(10, 300)], [(9, 300)], [(14, (mkRat 4 3))], [(13, (mkRat 1100 3))], [(4, (mkRat 1600 3))]]
/-- At leaf 81 of the 9-atom cover, part 16, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf81 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(3, 300)], [(7, (mkRat 800 3))], [(17, (mkRat 7 6))], [(2, (mkRat 800 3))], [(10, 300)], [(9, 300)], [(14, (mkRat 4 3))], [(13, (mkRat 1100 3))], [(4, (mkRat 1600 3))]]
/-- At leaf 82 of the 9-atom cover, part 16, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf82 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(3, 300)], [(11, (mkRat 800 3))], [(2, 300)], [(10, (mkRat 1000 3))], [(17, (mkRat 1000 3))], [(15, (mkRat 3 2))], [(14, 2)], [(8, (mkRat 1100 3))], [(4, (mkRat 1600 3))]]
/-- At leaf 83 of the 9-atom cover, part 16, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf83 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(3, 300)], [(11, (mkRat 800 3))], [(2, 300)], [(16, (mkRat 1000 3))], [(17, 300)], [(1, 300)], [(14, 2)], [(8, (mkRat 1100 3))], [(4, (mkRat 1600 3))]]
/-- At leaf 84 of the 9-atom cover, part 16, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf84 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(3, 300)], [(11, (mkRat 800 3))], [(17, (mkRat 3 2))], [(16, (mkRat 800 3))], [(10, 300)], [(1, 300)], [(14, 2)], [(8, (mkRat 1100 3))], [(4, (mkRat 1600 3))]]
/-- At leaf 85 of the 9-atom cover, part 16, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf85 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(3, 300)], [(7, (mkRat 800 3))], [(17, (mkRat 7 6))], [(2, (mkRat 800 3))], [(10, 300)], [(1, 300)], [(14, 2)], [(8, (mkRat 1100 3))], [(4, (mkRat 1600 3))]]
/-- At leaf 86 of the 9-atom cover, part 16, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf86 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(3, 300)], [(11, (mkRat 800 3))], [(2, 300)], [(10, (mkRat 1000 3))], [(1, (mkRat 1000 3))], [(14, (mkRat 13 6))], [(16, 400)], [(17, (mkRat 11 6))], [(4, (mkRat 1600 3))]]
/-- At leaf 87 of the 9-atom cover, part 16, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf87 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(3, 300)], [(11, (mkRat 800 3))], [(2, 300)], [(10, (mkRat 1000 3))], [(1, (mkRat 1000 3))], [(14, (mkRat 13 6))], [(8, 400)], [(17, (mkRat 17 6))], [(0, (mkRat 1600 3))]]
/-- At leaf 88 of the 9-atom cover, part 16, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf88 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(3, 300)], [(11, (mkRat 800 3))], [(2, 300)], [(10, (mkRat 1000 3))], [(1, (mkRat 1000 3))], [(15, (mkRat 13 6))], [(16, 400)], [(8, (mkRat 1100 3))], [(4, (mkRat 1600 3))]]
/-- At leaf 89 of the 9-atom cover, part 16, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf89 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(3, 300)], [(11, (mkRat 800 3))], [(6, 300)], [(10, (mkRat 1000 3))], [(9, (mkRat 1000 3))], [(15, 300)], [(16, (mkRat 4 3))], [(12, (mkRat 1300 3))], [(14, 600)]]
/-- At leaf 90 of the 9-atom cover, part 16, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf90 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(3, 300)], [(11, (mkRat 800 3))], [(6, 300)], [(10, (mkRat 1000 3))], [(9, (mkRat 1000 3))], [(8, 300)], [(16, (mkRat 7 3))], [(17, (mkRat 13 6))], [(14, 600)]]
/-- At leaf 91 of the 9-atom cover, part 16, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf91 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(3, 300)], [(11, (mkRat 800 3))], [(6, 300)], [(10, (mkRat 1000 3))], [(9, (mkRat 1000 3))], [(8, 300)], [(12, (mkRat 1400 3))], [(17, (mkRat 5 3))], [(0, 300)]]
/-- At leaf 92 of the 9-atom cover, part 16, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf92 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(3, 300)], [(11, (mkRat 800 3))], [(6, 300)], [(10, (mkRat 1000 3))], [(17, (mkRat 1000 3))], [(15, 300)], [(8, (mkRat 800 3))], [(12, (mkRat 1300 3))], [(14, 600)]]
/-- At leaf 93 of the 9-atom cover, part 16, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf93 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(3, 300)], [(11, (mkRat 800 3))], [(6, 300)], [(16, (mkRat 1000 3))], [(17, 300)], [(9, 300)], [(8, (mkRat 800 3))], [(12, (mkRat 1300 3))], [(14, 600)]]
/-- At leaf 94 of the 9-atom cover, part 16, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf94 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(3, 300)], [(11, (mkRat 800 3))], [(17, (mkRat 3 2))], [(16, (mkRat 800 3))], [(10, 300)], [(9, 300)], [(8, (mkRat 800 3))], [(12, (mkRat 1300 3))], [(14, 600)]]
/-- At leaf 95 of the 9-atom cover, part 16, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf95 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(3, 300)], [(7, (mkRat 800 3))], [(17, (mkRat 7 6))], [(6, (mkRat 800 3))], [(10, 300)], [(9, 300)], [(8, (mkRat 800 3))], [(12, (mkRat 1300 3))], [(14, 600)]]
/-- At leaf 96 of the 9-atom cover, part 16, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf96 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(3, 300)], [(11, (mkRat 800 3))], [(2, 300)], [(10, (mkRat 1000 3))], [(9, (mkRat 1000 3))], [(15, 300)], [(17, (mkRat 4 3))], [(13, (mkRat 1300 3))], [(14, (mkRat 1600 3))]]
/-- At leaf 97 of the 9-atom cover, part 16, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf97 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(3, 300)], [(11, (mkRat 800 3))], [(2, 300)], [(10, (mkRat 1000 3))], [(9, (mkRat 1000 3))], [(8, 300)], [(17, (mkRat 7 3))], [(16, (mkRat 13 6))], [(14, (mkRat 1600 3))]]
/-- At leaf 98 of the 9-atom cover, part 16, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf98 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(3, 300)], [(11, (mkRat 800 3))], [(2, 300)], [(10, (mkRat 1000 3))], [(9, (mkRat 1000 3))], [(8, 300)], [(13, (mkRat 1400 3))], [(16, (mkRat 17 6))], [(0, (mkRat 1600 3))]]
/-- At leaf 99 of the 9-atom cover, part 16, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf99 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(3, 300)], [(11, (mkRat 800 3))], [(2, 300)], [(10, (mkRat 1000 3))], [(17, (mkRat 1000 3))], [(15, 300)], [(8, (mkRat 800 3))], [(13, (mkRat 1300 3))], [(14, (mkRat 1600 3))]]
/-- At leaf 100 of the 9-atom cover, part 16, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf100 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(3, 300)], [(11, (mkRat 800 3))], [(2, 300)], [(16, (mkRat 1000 3))], [(17, 300)], [(9, 300)], [(8, (mkRat 800 3))], [(13, (mkRat 1300 3))], [(14, (mkRat 1600 3))]]
/-- At leaf 101 of the 9-atom cover, part 16, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf101 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(3, 300)], [(11, (mkRat 800 3))], [(17, (mkRat 3 2))], [(16, (mkRat 800 3))], [(10, 300)], [(9, 300)], [(8, (mkRat 800 3))], [(13, (mkRat 1300 3))], [(14, (mkRat 1600 3))]]
/-- At leaf 102 of the 9-atom cover, part 16, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf102 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(3, 300)], [(7, (mkRat 800 3))], [(17, (mkRat 7 6))], [(2, (mkRat 800 3))], [(10, 300)], [(9, 300)], [(8, (mkRat 800 3))], [(13, (mkRat 1300 3))], [(14, (mkRat 1600 3))]]
/-- At leaf 103 of the 9-atom cover, part 16, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf103 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(3, 300)], [(11, (mkRat 800 3))], [(6, 300)], [(10, (mkRat 1000 3))], [(9, (mkRat 1000 3))], [(17, 300)], [(16, (mkRat 4 3))], [(12, (mkRat 1300 3))], [(4, 600)]]
/-- At leaf 104 of the 9-atom cover, part 16, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf104 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(3, 300)], [(11, (mkRat 800 3))], [(6, 300)], [(10, (mkRat 1000 3))], [(13, (mkRat 1000 3))], [(17, 300)], [(15, (mkRat 4 3))], [(12, (mkRat 1300 3))], [(4, 600)]]
/-- At leaf 105 of the 9-atom cover, part 16, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf105 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(3, 300)], [(11, (mkRat 800 3))], [(6, 300)], [(10, (mkRat 1000 3))], [(9, (mkRat 1000 3))], [(15, (mkRat 3 2))], [(16, (mkRat 5 4))], [(17, (mkRat 13 12))], [(4, 600)]]
/-- At leaf 106 of the 9-atom cover, part 16, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf106 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(3, 300)], [(11, (mkRat 800 3))], [(6, 300)], [(10, (mkRat 1000 3))], [(9, (mkRat 1000 3))], [(15, (mkRat 3 2))], [(12, 500)], [(17, (mkRat 5 3))], [(0, 300)]]
/-- At leaf 107 of the 9-atom cover, part 16, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf107 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(3, 300)], [(11, (mkRat 800 3))], [(6, 300)], [(14, (mkRat 5 3))], [(15, (mkRat 8 3))], [(9, (mkRat 1000 3))], [(16, (mkRat 5 4))], [(17, (mkRat 13 12))], [(4, 600)]]
/-- At leaf 108 of the 9-atom cover, part 16, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf108 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(3, 300)], [(11, (mkRat 800 3))], [(6, 300)], [(14, (mkRat 5 3))], [(15, (mkRat 8 3))], [(9, (mkRat 1000 3))], [(8, 500)], [(17, (mkRat 5 3))], [(0, 300)]]
/-- At leaf 109 of the 9-atom cover, part 16, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf109 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(3, 300)], [(11, (mkRat 800 3))], [(6, 300)], [(14, (mkRat 5 3))], [(15, (mkRat 8 3))], [(17, (mkRat 5 3))], [(16, (mkRat 3 2))], [(8, (mkRat 1300 3))], [(4, 600)]]
/-- At leaf 110 of the 9-atom cover, part 16, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf110 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(3, 300)], [(11, (mkRat 800 3))], [(6, 300)], [(14, (mkRat 5 3))], [(13, (mkRat 1600 3)), (17, (mkRat 4 3))], [(17, (mkRat 7 6))], [(9, 300)], [(8, (mkRat 1300 3))], [(4, 600)]]
/-- At leaf 111 of the 9-atom cover, part 16, these witnesses imply membership in simplex 42 from the active inequalities. -/
noncomputable def coverLeaf111 : CubeRootPolytopeCutTree 8 :=
  .simplex 42 ![[(5, 300)], [(11, (mkRat 800 3))], [(6, 300)], [(10, (mkRat 1600 3))], [(9, (mkRat 1000 3))], [(14, (mkRat 5 2))], [(15, (mkRat 5 4))], [(16, (mkRat 13 12))], [(4, 600)]]
/-- At leaf 112 of the 9-atom cover, part 16, these witnesses imply membership in simplex 43 from the active inequalities. -/
noncomputable def coverLeaf112 : CubeRootPolytopeCutTree 8 :=
  .simplex 43 ![[(5, 300)], [(11, (mkRat 800 3))], [(6, 300)], [(10, (mkRat 1600 3))], [(9, (mkRat 1000 3))], [(14, (mkRat 5 2))], [(8, 500)], [(16, (mkRat 5 3))], [(0, 300)]]
/-- At leaf 113 of the 9-atom cover, part 16, these witnesses imply membership in simplex 44 from the active inequalities. -/
noncomputable def coverLeaf113 : CubeRootPolytopeCutTree 8 :=
  .simplex 44 ![[(5, 300)], [(11, (mkRat 800 3))], [(6, 300)], [(10, (mkRat 1600 3))], [(9, (mkRat 1000 3))], [(16, 500)], [(8, (mkRat 1300 3))], [(4, 600)], [(15, (mkRat 7 3))]]
/-- At leaf 114 of the 9-atom cover, part 16, these witnesses imply membership in simplex 45 from the active inequalities. -/
noncomputable def coverLeaf114 : CubeRootPolytopeCutTree 8 :=
  .simplex 45 ![[(5, 300)], [(11, (mkRat 800 3))], [(6, 300)], [(10, (mkRat 1600 3))], [(17, (mkRat 1000 3))], [(16, 300)], [(8, (mkRat 1300 3))], [(4, 600)], [(14, (mkRat 7 3))]]
/-- At leaf 115 of the 9-atom cover, part 16, these witnesses imply membership in simplex 46 from the active inequalities. -/
noncomputable def coverLeaf115 : CubeRootPolytopeCutTree 8 :=
  .simplex 46 ![[(5, 300)], [(11, (mkRat 800 3))], [(6, 300)], [(10, (mkRat 800 3)), (13, (mkRat 800 3))], [(17, (mkRat 700 3))], [(9, 300)], [(8, (mkRat 1300 3))], [(4, 600)], [(14, (mkRat 7 3))]]
/-- At leaf 116 of the 9-atom cover, part 16, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf116 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(3, 300)], [(11, (mkRat 800 3))], [(6, 300)], [(16, (mkRat 5 3))], [(15, (mkRat 4 3))], [(13, (mkRat 1400 3)), (15, (mkRat 7 6))], [(9, 300)], [(8, (mkRat 1300 3))], [(4, 600)]]
/-- At leaf 117 of the 9-atom cover, part 16, these witnesses imply membership in simplex 46 from the active inequalities. -/
noncomputable def coverLeaf117 : CubeRootPolytopeCutTree 8 :=
  .simplex 46 ![[(5, 300)], [(11, (mkRat 800 3))], [(6, 300)], [(14, (mkRat 800 3))], [(10, (mkRat 700 3)), (13, (mkRat 700 3))], [(9, 300)], [(8, (mkRat 1300 3))], [(4, 600)], [(16, (mkRat 7 3))]]
/-- At leaf 118 of the 9-atom cover, part 16, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf118 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(3, 300)], [(11, (mkRat 800 3))], [(6, 300)], [(14, (mkRat 1000 3))], [(13, 300)], [(9, 300)], [(16, (mkRat 4 3))], [(12, (mkRat 1300 3))], [(4, 600)]]
/-- At leaf 119 of the 9-atom cover, part 16, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf119 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(3, 300)], [(11, (mkRat 800 3))], [(6, 300)], [(14, (mkRat 1000 3))], [(15, (mkRat 3 2))], [(16, (mkRat 7 3))], [(9, 300)], [(8, (mkRat 1300 3))], [(4, 600)]]
/-- At leaf 120 of the 9-atom cover, part 16, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf120 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(3, 300)], [(11, (mkRat 800 3))], [(15, (mkRat 3 2))], [(14, (mkRat 800 3))], [(10, 300)], [(9, 300)], [(16, (mkRat 4 3))], [(12, (mkRat 1300 3))], [(4, 600)]]
/-- At leaf 121 of the 9-atom cover, part 16, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf121 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(3, 300)], [(11, (mkRat 800 3))], [(15, (mkRat 3 2))], [(14, (mkRat 800 3))], [(17, (mkRat 3 2))], [(16, (mkRat 7 3))], [(9, 300)], [(8, (mkRat 1300 3))], [(4, 600)]]
/-- At leaf 122 of the 9-atom cover, part 16, these witnesses imply membership in simplex 47 from the active inequalities. -/
noncomputable def coverLeaf122 : CubeRootPolytopeCutTree 8 :=
  .simplex 47 ![[(5, 300)], [(11, (mkRat 800 3))], [(15, (mkRat 3 2))], [(14, (mkRat 800 3))], [(10, (mkRat 1400 3))], [(9, 300)], [(8, (mkRat 1300 3))], [(4, 600)], [(17, (mkRat 7 3))]]
/-- At leaf 123 of the 9-atom cover, part 16, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf123 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(3, 300)], [(7, (mkRat 800 3))], [(15, (mkRat 7 6))], [(6, (mkRat 800 3))], [(10, 300)], [(9, 300)], [(16, (mkRat 4 3))], [(12, (mkRat 1300 3))], [(4, 600)]]
/-- At leaf 124 of the 9-atom cover, part 16, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf124 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(3, 300)], [(7, (mkRat 800 3))], [(15, (mkRat 7 6))], [(6, (mkRat 800 3))], [(17, (mkRat 3 2))], [(16, (mkRat 7 3))], [(9, 300)], [(8, (mkRat 1300 3))], [(4, 600)]]
/-- At leaf 125 of the 9-atom cover, part 16, these witnesses imply membership in simplex 48 from the active inequalities. -/
noncomputable def coverLeaf125 : CubeRootPolytopeCutTree 8 :=
  .simplex 48 ![[(5, 300)], [(7, (mkRat 800 3))], [(15, (mkRat 7 6))], [(6, (mkRat 800 3))], [(10, (mkRat 1400 3))], [(9, 300)], [(8, (mkRat 1300 3))], [(4, 600)], [(17, (mkRat 7 3))]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 9-atom cover, part 16. -/
noncomputable def simplexGroup01 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15]
/-- The list of simplices charged together as group 2 of the 9-atom cover, part 16. -/
noncomputable def simplexGroup02 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20, quadratureSimplex21, quadratureSimplex22, quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27, quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31]
/-- The list of simplices charged together as group 3 of the 9-atom cover, part 16. -/
noncomputable def simplexGroup03 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex32, quadratureSimplex33, quadratureSimplex34]

end LeanGoldbach.CubeRootNinePolytopePart16
