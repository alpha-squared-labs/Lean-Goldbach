/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part33.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart33

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex31 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow4, coordinateRow56, coordinateRow40, coordinateRow45],
       ![coordinateRow67, coordinateRow68, coordinateRow10, coordinateRow57, coordinateRow41, coordinateRow13, coordinateRow58, coordinateRow46, ![131, -69, -69, -69, 131, -69, -69, 131, -69]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex32 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow66, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow24, coordinateRow70, coordinateRow20, coordinateRow29],
       ![coordinateRow67, ![(mkRat 1400 13), (mkRat 1400 13), (mkRat 1400 13), 0, (mkRat 1400 13), 0, 0, (mkRat (-1400) 13), 0], coordinateRow10, coordinateRow11, coordinateRow30, coordinateRow71, ![0, (mkRat (-1600) 13), (mkRat (-1600) 13), 0, (mkRat (-1600) 13), 0, (mkRat 1600 13), 0, 0], coordinateRow38, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex33 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow72, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow24, coordinateRow20, coordinateRow16, coordinateRow8],
       ![coordinateRow73, coordinateRow74, coordinateRow10, coordinateRow11, coordinateRow12, coordinateRow71, coordinateRow27, coordinateRow23, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex34 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow72, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow24, coordinateRow20, coordinateRow16, coordinateRow29],
       ![coordinateRow73, coordinateRow74, coordinateRow10, coordinateRow11, coordinateRow30, coordinateRow71, coordinateRow38, coordinateRow37, coordinateRow35], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex35 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow72, coordinateRow1, coordinateRow2, coordinateRow24, coordinateRow20, coordinateRow16, coordinateRow52, coordinateRow8],
       ![coordinateRow73, coordinateRow74, coordinateRow10, coordinateRow49, coordinateRow71, coordinateRow27, coordinateRow23, coordinateRow55, coordinateRow54], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex36 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow72, coordinateRow1, coordinateRow24, coordinateRow20, coordinateRow16, coordinateRow63, coordinateRow52, coordinateRow8],
       ![coordinateRow73, coordinateRow74, coordinateRow61, coordinateRow71, coordinateRow27, coordinateRow23, coordinateRow65, coordinateRow64, coordinateRow54], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex37 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow0, coordinateRow72, coordinateRow1, coordinateRow2, coordinateRow3, coordinateRow24, coordinateRow70, coordinateRow20, coordinateRow29],
       ![coordinateRow73, ![(mkRat (-1800) 13), (mkRat (-1800) 13), (mkRat (-1800) 13), 0, (mkRat (-1800) 13), 0, 0, (mkRat 1800 13), 0], coordinateRow10, coordinateRow11, coordinateRow30, coordinateRow71, ![(mkRat 1600 13), 0, 0, 0, 0, 0, (mkRat 1600 13), (mkRat (-1600) 13), 0], coordinateRow38, coordinateRow15], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex38 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow92],
       ![coordinateRow93, coordinateRow94, coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, ![0, 140, 140, 0, -140, 0, 0, 0, 0], ![(mkRat 276 5), (mkRat (-1324) 5), (mkRat 276 5), (mkRat 276 5), (mkRat 1076 5), (mkRat 276 5), (mkRat (-524) 5), (mkRat (-524) 5), (mkRat 276 5)], coordinateRow99], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex39 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow90, coordinateRow92, coordinateRow100],
       ![coordinateRow93, coordinateRow94, coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow98, coordinateRow101, coordinateRow102, ![(mkRat (-207) 4), (mkRat 993 4), (mkRat (-207) 4), (mkRat (-207) 4), (mkRat (-807) 4), (mkRat (-207) 4), (mkRat 393 4), (mkRat 393 4), (mkRat (-207) 4)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex40 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow103, coordinateRow90, coordinateRow100],
       ![coordinateRow93, coordinateRow94, coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow104, ![0, 200, 0, 0, -100, 0, 0, 0, 0], coordinateRow101, ![(mkRat (-207) 4), (mkRat (-207) 4), (mkRat (-207) 4), (mkRat (-207) 4), (mkRat (-207) 4), (mkRat (-207) 4), (mkRat 393 4), (mkRat 393 4), (mkRat (-207) 4)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex41 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow103, coordinateRow105, coordinateRow100],
       ![coordinateRow93, coordinateRow94, coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow104, coordinateRow106, ![(mkRat (-759) 20), (mkRat 1441 20), (mkRat (-2959) 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat (-759) 20), (mkRat 1441 20), (mkRat 1441 20), (mkRat (-759) 20)], coordinateRow107], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex42 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow108, coordinateRow92, coordinateRow100],
       ![coordinateRow93, coordinateRow94, coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow109, ![(mkRat (-897) 20), (mkRat 1703 20), (mkRat (-3497) 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat 1703 20), (mkRat 1703 20), (mkRat (-897) 20)], coordinateRow102, coordinateRow110], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex43 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow108, coordinateRow105, coordinateRow100],
       ![coordinateRow93, coordinateRow94, coordinateRow95, coordinateRow96, coordinateRow97, coordinateRow109, ![(mkRat (-897) 20), (mkRat (-3497) 20), (mkRat (-3497) 20), (mkRat (-897) 20), (mkRat 1703 20), (mkRat (-897) 20), (mkRat 1703 20), (mkRat 1703 20), (mkRat (-897) 20)], coordinateRow111, coordinateRow107], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex44 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow112, coordinateRow108, coordinateRow92, coordinateRow100],
       ![coordinateRow93, coordinateRow94, coordinateRow95, coordinateRow96, coordinateRow113, coordinateRow114, coordinateRow115, coordinateRow102, coordinateRow110], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex45 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow112, coordinateRow108, coordinateRow105, coordinateRow100],
       ![coordinateRow93, coordinateRow94, coordinateRow95, coordinateRow96, coordinateRow113, coordinateRow114, coordinateRow116, coordinateRow111, coordinateRow107], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex46 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow117, coordinateRow118, coordinateRow92],
       ![coordinateRow93, coordinateRow94, coordinateRow95, coordinateRow119, coordinateRow97, coordinateRow98, ![(mkRat 207 5), (mkRat (-993) 5), (mkRat 207 5), (mkRat 207 5), (mkRat 807 5), (mkRat 207 5), (mkRat (-393) 5), (mkRat (-393) 5), (mkRat 207 5)], ![(mkRat (-897) 20), (mkRat (-897) 20), (mkRat (-6097) 20), (mkRat (-897) 20), (mkRat 1703 20), (mkRat (-897) 20), (mkRat 1703 20), (mkRat 1703 20), (mkRat (-897) 20)], coordinateRow120], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex47 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow117, coordinateRow91, coordinateRow92],
       ![coordinateRow93, coordinateRow94, coordinateRow95, coordinateRow119, coordinateRow97, coordinateRow98, ![0, -240, -240, 0, 240, 0, 0, 0, 0], ![(mkRat 276 5), (mkRat 276 5), (mkRat 1876 5), (mkRat 276 5), (mkRat (-524) 5), (mkRat 276 5), (mkRat (-524) 5), (mkRat (-524) 5), (mkRat 276 5)], coordinateRow99], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex48 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow108, coordinateRow118, coordinateRow92],
       ![coordinateRow93, coordinateRow94, coordinateRow95, coordinateRow119, coordinateRow97, coordinateRow121, coordinateRow122, coordinateRow123, coordinateRow120], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex49 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow112, coordinateRow108, coordinateRow118, coordinateRow92],
       ![coordinateRow93, coordinateRow94, coordinateRow95, coordinateRow119, coordinateRow124, coordinateRow125, coordinateRow115, coordinateRow123, coordinateRow120], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex50 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow126, coordinateRow112, coordinateRow108, coordinateRow92, coordinateRow100],
       ![coordinateRow93, coordinateRow94, coordinateRow95, coordinateRow127, coordinateRow128, coordinateRow129, coordinateRow115, coordinateRow102, coordinateRow110], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex51 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow126, coordinateRow112, coordinateRow108, coordinateRow105, coordinateRow100],
       ![coordinateRow93, coordinateRow94, coordinateRow95, coordinateRow127, coordinateRow128, coordinateRow129, coordinateRow116, coordinateRow111, coordinateRow107], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex52 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow126, coordinateRow112, coordinateRow108, coordinateRow118, coordinateRow92],
       ![coordinateRow93, coordinateRow94, coordinateRow95, coordinateRow127, coordinateRow130, coordinateRow129, coordinateRow115, coordinateRow123, coordinateRow120], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex53 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow131, coordinateRow117, coordinateRow118],
       ![coordinateRow93, coordinateRow94, coordinateRow132, coordinateRow119, coordinateRow97, coordinateRow98, ![0, 0, -300, 0, 150, 0, 0, 0, 0], coordinateRow133, coordinateRow134], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex54 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow131, coordinateRow135, coordinateRow118],
       ![coordinateRow93, coordinateRow94, coordinateRow132, coordinateRow119, coordinateRow97, coordinateRow98, ![(mkRat 207 4), (mkRat (-993) 4), (mkRat 207 4), (mkRat 207 4), (mkRat 807 4), (mkRat 207 4), (mkRat (-393) 4), (mkRat (-393) 4), (mkRat 207 4)], coordinateRow136, coordinateRow137], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex55 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow89, coordinateRow108, coordinateRow135, coordinateRow118],
       ![coordinateRow93, coordinateRow94, coordinateRow132, coordinateRow119, coordinateRow97, coordinateRow121, coordinateRow122, coordinateRow138, coordinateRow137], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex56 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow112, coordinateRow108, coordinateRow135, coordinateRow118],
       ![coordinateRow93, coordinateRow94, coordinateRow132, coordinateRow119, coordinateRow124, coordinateRow125, coordinateRow115, coordinateRow138, coordinateRow137], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex57 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow126, coordinateRow112, coordinateRow108, coordinateRow135, coordinateRow118],
       ![coordinateRow93, coordinateRow94, coordinateRow132, coordinateRow127, coordinateRow130, coordinateRow129, coordinateRow115, coordinateRow138, coordinateRow137], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex58 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow103, coordinateRow90, coordinateRow100, coordinateRow139],
       ![coordinateRow93, coordinateRow140, coordinateRow95, coordinateRow96, coordinateRow141, coordinateRow142, coordinateRow143, coordinateRow144, coordinateRow145], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex59 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow103, coordinateRow90, coordinateRow146, coordinateRow139],
       ![coordinateRow93, coordinateRow140, coordinateRow95, coordinateRow96, coordinateRow141, coordinateRow142, coordinateRow147, ![(mkRat 807 5), (mkRat 807 5), (mkRat 207 5), (mkRat 207 5), (mkRat (-393) 5), (mkRat 207 5), (mkRat (-393) 5), (mkRat (-393) 5), (mkRat 207 5)], coordinateRow134], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex60 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow103, coordinateRow105, coordinateRow100, coordinateRow139],
       ![coordinateRow93, coordinateRow140, coordinateRow95, coordinateRow96, coordinateRow141, coordinateRow106, coordinateRow148, coordinateRow107, coordinateRow145], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex61 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow88, coordinateRow112, coordinateRow105, coordinateRow100, coordinateRow139],
       ![coordinateRow93, coordinateRow140, coordinateRow95, coordinateRow96, coordinateRow113, ![(mkRat (-138) 5), (mkRat (-538) 5), (mkRat (-538) 5), (mkRat (-138) 5), (mkRat 262 5), (mkRat (-138) 5), (mkRat 262 5), (mkRat 262 5), (mkRat (-138) 5)], coordinateRow149, coordinateRow107, coordinateRow145], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex62 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow126, coordinateRow112, coordinateRow105, coordinateRow100, coordinateRow139],
       ![coordinateRow93, coordinateRow140, coordinateRow95, coordinateRow127, coordinateRow128, coordinateRow150, coordinateRow149, coordinateRow107, coordinateRow145], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex63 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow126, coordinateRow151, coordinateRow152, coordinateRow112, coordinateRow108, coordinateRow118],
       ![coordinateRow153, coordinateRow94, coordinateRow95, coordinateRow154, ![0, 0, 70, 0, -70, -70, 70, 0, 0], coordinateRow138, coordinateRow129, coordinateRow115, coordinateRow137], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex64 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow126, coordinateRow151, coordinateRow112, coordinateRow108, coordinateRow118, coordinateRow92],
       ![coordinateRow153, coordinateRow94, coordinateRow95, coordinateRow154, coordinateRow155, coordinateRow129, coordinateRow115, coordinateRow123, coordinateRow120], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex65 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow126, coordinateRow151, coordinateRow112, coordinateRow108, coordinateRow92, coordinateRow100],
       ![coordinateRow153, coordinateRow94, coordinateRow95, coordinateRow156, coordinateRow155, coordinateRow129, coordinateRow115, coordinateRow102, coordinateRow110], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex66 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow126, coordinateRow151, coordinateRow112, coordinateRow108, coordinateRow105, coordinateRow100],
       ![coordinateRow153, coordinateRow94, coordinateRow95, coordinateRow156, coordinateRow155, coordinateRow129, coordinateRow116, coordinateRow111, coordinateRow107], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex67 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow126, coordinateRow152, coordinateRow112, coordinateRow108, coordinateRow135, coordinateRow118],
       ![coordinateRow153, coordinateRow94, ![0, 0, 0, 70, -70, -70, 70, 0, 0], coordinateRow154, ![0, 0, -160, 0, 0, -160, 160, 0, 0], coordinateRow129, coordinateRow115, ![0, 0, -160, 0, 160, 160, -160, 0, 0], coordinateRow137], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow126, coordinateRow151, coordinateRow112, coordinateRow105, coordinateRow100, coordinateRow139],
       ![coordinateRow153, coordinateRow140, coordinateRow95, coordinateRow156, coordinateRow155, coordinateRow150, coordinateRow149, coordinateRow107, coordinateRow145], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow126, coordinateRow151, coordinateRow105, coordinateRow100, coordinateRow157, coordinateRow139],
       ![coordinateRow153, coordinateRow140, coordinateRow95, coordinateRow156, ![-70, -70, -70, 0, 0, 0, 70, 0, 0], coordinateRow149, coordinateRow107, coordinateRow158, coordinateRow159], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow87, coordinateRow160, coordinateRow88, coordinateRow89, coordinateRow131, coordinateRow117, coordinateRow118],
       ![coordinateRow161, coordinateRow94, coordinateRow119, coordinateRow162, coordinateRow97, coordinateRow98, ![0, 0, -150, 150, 0, 0, 0, 0, 0], coordinateRow133, coordinateRow134], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow87, coordinateRow160, coordinateRow88, coordinateRow89, coordinateRow131, coordinateRow135, coordinateRow118],
       ![coordinateRow161, coordinateRow94, coordinateRow119, coordinateRow162, coordinateRow97, coordinateRow98, ![(mkRat 207 4), (mkRat (-993) 4), (mkRat 807 4), (mkRat 807 4), (mkRat 207 4), (mkRat 207 4), (mkRat (-393) 4), (mkRat (-393) 4), (mkRat 207 4)], coordinateRow136, coordinateRow137], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow87, coordinateRow160, coordinateRow88, coordinateRow89, coordinateRow108, coordinateRow135, coordinateRow118],
       ![coordinateRow161, coordinateRow94, coordinateRow119, coordinateRow162, coordinateRow97, ![(mkRat (-393) 5), (mkRat (-393) 5), (mkRat 807 5), (mkRat 807 5), (mkRat 207 5), (mkRat 207 5), (mkRat (-393) 5), (mkRat (-393) 5), (mkRat 207 5)], ![(mkRat (-897) 20), (mkRat 4303 20), (mkRat (-3497) 20), (mkRat (-3497) 20), (mkRat (-897) 20), (mkRat (-897) 20), (mkRat 1703 20), (mkRat 1703 20), (mkRat (-897) 20)], coordinateRow163, coordinateRow137], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex73 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow87, coordinateRow160, coordinateRow88, coordinateRow112, coordinateRow108, coordinateRow135, coordinateRow118],
       ![coordinateRow161, coordinateRow94, coordinateRow119, coordinateRow162, ![(mkRat (-917) 20), (mkRat (-917) 20), (mkRat 1883 20), (mkRat 1883 20), (mkRat (-917) 20), (mkRat 1883 20), (mkRat (-917) 20), (mkRat (-917) 20), (mkRat 483 20)], ![(mkRat 262 5), (mkRat 262 5), (mkRat (-538) 5), (mkRat (-538) 5), (mkRat (-138) 5), (mkRat (-138) 5), (mkRat 262 5), (mkRat 262 5), (mkRat (-138) 5)], coordinateRow115, coordinateRow163, coordinateRow137], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow87, coordinateRow160, coordinateRow152, coordinateRow112, coordinateRow108, coordinateRow135, coordinateRow118],
       ![coordinateRow161, coordinateRow94, coordinateRow119, ![(mkRat (-917) 20), (mkRat (-917) 20), (mkRat (-917) 20), (mkRat (-917) 20), (mkRat 1883 20), (mkRat 1883 20), (mkRat (-917) 20), (mkRat (-917) 20), (mkRat 483 20)], ![(mkRat 262 5), (mkRat 262 5), (mkRat (-538) 5), (mkRat (-538) 5), (mkRat 262 5), (mkRat (-538) 5), (mkRat 262 5), (mkRat 262 5), (mkRat (-138) 5)], coordinateRow129, coordinateRow115, coordinateRow163, coordinateRow137], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow87, coordinateRow126, coordinateRow152, coordinateRow112, coordinateRow108, coordinateRow135, coordinateRow118],
       ![coordinateRow161, coordinateRow94, ![0, 0, 0, -60, 60, 60, -60, 0, 0], ![(mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-1883) 20), (mkRat (-1883) 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20)], ![0, 0, -160, -160, 160, 0, 0, 0, 0], coordinateRow129, coordinateRow115, coordinateRow163, coordinateRow137], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow103, coordinateRow90, coordinateRow164, coordinateRow157, coordinateRow139],
       ![coordinateRow165, coordinateRow140, coordinateRow95, coordinateRow96, coordinateRow142, coordinateRow147, ![(mkRat 2959 20), (mkRat 2959 20), (mkRat 759 20), (mkRat 759 20), (mkRat (-1441) 20), (mkRat 759 20), (mkRat (-1441) 20), (mkRat (-1441) 20), (mkRat 759 20)], ![(mkRat (-207) 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat (-207) 5), (mkRat 393 5), (mkRat (-807) 5), (mkRat 393 5), (mkRat 393 5), (mkRat (-207) 5)], coordinateRow159], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex77 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow103, coordinateRow90, coordinateRow164, coordinateRow146, coordinateRow139],
       ![coordinateRow165, coordinateRow140, coordinateRow95, coordinateRow96, coordinateRow142, coordinateRow147, ![110, 110, 0, 0, 0, -110, 0, 0, 0], ![(mkRat 207 5), (mkRat 207 5), (mkRat 207 5), (mkRat 207 5), (mkRat (-393) 5), (mkRat 807 5), (mkRat (-393) 5), (mkRat (-393) 5), (mkRat 207 5)], coordinateRow134], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex78 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow103, coordinateRow90, coordinateRow100, coordinateRow157, coordinateRow139],
       ![coordinateRow165, coordinateRow140, coordinateRow95, coordinateRow96, coordinateRow142, coordinateRow143, coordinateRow144, coordinateRow158, coordinateRow159], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex79 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow103, coordinateRow105, coordinateRow100, coordinateRow157, coordinateRow139],
       ![coordinateRow165, coordinateRow140, coordinateRow95, coordinateRow96, coordinateRow106, coordinateRow148, coordinateRow107, coordinateRow158, coordinateRow159], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex80 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow87, coordinateRow126, coordinateRow105, coordinateRow100, coordinateRow157, coordinateRow139],
       ![coordinateRow165, coordinateRow140, coordinateRow95, ![60, 60, 60, 0, 0, 0, -60, 0, 0], ![(mkRat (-483) 20), (mkRat (-1883) 20), (mkRat (-1883) 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20)], coordinateRow149, coordinateRow107, coordinateRow158, coordinateRow159], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex81 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow182, coordinateRow183, coordinateRow184, coordinateRow185, coordinateRow186, coordinateRow187],
       ![coordinateRow188, coordinateRow189, coordinateRow95, coordinateRow97, coordinateRow190, ![(mkRat 393 10), (mkRat 393 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat 993 10), (mkRat (-207) 10), (mkRat 993 10), (mkRat (-1407) 10), (mkRat (-207) 10)], coordinateRow191, ![(mkRat (-917) 20), (mkRat (-917) 20), (mkRat (-917) 20), (mkRat 483 20), (mkRat (-2317) 20), (mkRat 483 20), (mkRat (-2317) 20), (mkRat 1883 20), (mkRat 1883 20)], coordinateRow115], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex82 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow182, coordinateRow183, coordinateRow184, coordinateRow185, coordinateRow187, coordinateRow192],
       ![coordinateRow188, coordinateRow189, coordinateRow95, coordinateRow97, coordinateRow190, coordinateRow193, coordinateRow191, ![(mkRat (-4303) 20), (mkRat 897 20), (mkRat (-1703) 20), (mkRat 897 20), (mkRat (-4303) 20), (mkRat 897 20), (mkRat (-4303) 20), (mkRat 3497 20), (mkRat 3497 20)], ![(mkRat 393 5), (mkRat 393 5), (mkRat 393 5), (mkRat (-207) 5), (mkRat 993 5), (mkRat (-207) 5), (mkRat 993 5), (mkRat (-807) 5), (mkRat (-807) 5)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex83 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow182, coordinateRow183, coordinateRow185, coordinateRow186, coordinateRow187, coordinateRow194],
       ![coordinateRow188, coordinateRow189, coordinateRow95, coordinateRow97, ![(mkRat 393 10), (mkRat 393 10), (mkRat 393 10), (mkRat (-207) 10), (mkRat 993 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10), (mkRat (-207) 10)], coordinateRow191, coordinateRow195, coordinateRow115, ![(mkRat (-917) 20), (mkRat (-917) 20), (mkRat (-917) 20), (mkRat 483 20), (mkRat (-2317) 20), (mkRat 483 20), (mkRat (-2317) 20), (mkRat 3283 20), (mkRat 483 20)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex84 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow182, coordinateRow185, coordinateRow186, ![(mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 19 400), (mkRat 19 200), (mkRat 43 400), (mkRat 81 400), (mkRat 81 400), (mkRat 81 400)], coordinateRow187, coordinateRow194],
       ![coordinateRow188, coordinateRow189, coordinateRow95, ![(mkRat 917 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat (-483) 20), (mkRat (-483) 20)], coordinateRow191, coordinateRow195, ![(mkRat (-262) 5), (mkRat (-262) 5), (mkRat (-262) 5), (mkRat 138 5), (mkRat (-662) 5), (mkRat 138 5), (mkRat 138 5), (mkRat 138 5), (mkRat 138 5)], coordinateRow115, ![0, 0, 0, 0, 0, 0, -140, 140, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex85 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow196, coordinateRow182, coordinateRow183, coordinateRow184, coordinateRow185, coordinateRow192],
       ![coordinateRow188, ![(mkRat (-138) 5), (mkRat (-138) 5), (mkRat (-538) 5), (mkRat (-138) 5), (mkRat (-138) 5), (mkRat (-138) 5), (mkRat (-138) 5), (mkRat 262 5), (mkRat 262 5)], coordinateRow95, ![(mkRat 2317 20), (mkRat (-483) 20), (mkRat 917 20), (mkRat (-483) 20), (mkRat 2317 20), (mkRat (-483) 20), (mkRat 2317 20), (mkRat (-1883) 20), (mkRat (-1883) 20)], coordinateRow97, coordinateRow190, coordinateRow193, coordinateRow191, coordinateRow98], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex86 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow179, coordinateRow181, coordinateRow197, coordinateRow182, coordinateRow183, coordinateRow184, coordinateRow185, coordinateRow198, ![(mkRat 69 1400), (mkRat 69 1400), (mkRat 79 1400), (mkRat 79 1400), (mkRat 69 700), (mkRat 69 700), (mkRat 69 350), (mkRat 69 350), (mkRat 69 350)]],
       ![coordinateRow199, coordinateRow95, coordinateRow200, coordinateRow97, coordinateRow190, coordinateRow193, ![-69, -69, -69, -69, 31, -69, 31, 31, 31], ![-160, 160, 0, 0, 0, 0, 0, 0, 0], ![(mkRat 483 5), (mkRat (-217) 5), (mkRat 1183 5), (mkRat 483 5), (mkRat (-217) 5), (mkRat 483 5), (mkRat (-217) 5), (mkRat (-217) 5), (mkRat (-217) 5)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 87 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex87 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow179, coordinateRow181, coordinateRow197, coordinateRow182, coordinateRow183, coordinateRow184, coordinateRow185, coordinateRow198, coordinateRow192],
       ![coordinateRow199, coordinateRow95, coordinateRow200, coordinateRow97, coordinateRow190, coordinateRow193, coordinateRow191, ![(mkRat (-248) 5), (mkRat 552 5), (mkRat 1352 5), (mkRat 552 5), (mkRat (-248) 5), (mkRat 552 5), (mkRat (-248) 5), (mkRat (-248) 5), (mkRat (-248) 5)], ![(mkRat (-414) 5), (mkRat 186 5), (mkRat (-1014) 5), (mkRat (-414) 5), (mkRat 186 5), (mkRat (-414) 5), (mkRat 186 5), (mkRat 186 5), (mkRat 186 5)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 88 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex88 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow179, coordinateRow181, coordinateRow197, coordinateRow196, coordinateRow182, coordinateRow183, coordinateRow184, coordinateRow185, coordinateRow192],
       ![coordinateRow199, coordinateRow95, ![(mkRat 621 10), (mkRat 621 10), (mkRat 2421 10), (mkRat 621 10), (mkRat 621 10), (mkRat 621 10), (mkRat 621 10), (mkRat (-1179) 10), (mkRat (-1179) 10)], ![(mkRat 217 5), (mkRat (-483) 5), (mkRat (-1183) 5), (mkRat (-483) 5), (mkRat 217 5), (mkRat (-483) 5), (mkRat 217 5), (mkRat 217 5), (mkRat 217 5)], coordinateRow97, coordinateRow190, coordinateRow193, coordinateRow191, coordinateRow98], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 89 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex89 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow201, coordinateRow202, coordinateRow203, coordinateRow204, coordinateRow205, coordinateRow206, coordinateRow207, coordinateRow208, coordinateRow209],
       ![coordinateRow210, coordinateRow211, coordinateRow212, coordinateRow213, coordinateRow214, coordinateRow215, ![(mkRat (-917) 3), (mkRat (-2317) 3), (mkRat (-917) 3), 161, 161, (mkRat (-917) 3), 161, 161, 161], ![(mkRat 1441 6), (mkRat 1441 6), (mkRat 3641 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat (-253) 2)], coordinateRow216], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 90 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex90 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow201, coordinateRow202, coordinateRow203, coordinateRow204, coordinateRow205, coordinateRow206, coordinateRow207, ![(mkRat 3 80), (mkRat 3 80), (mkRat 3 80), (mkRat 1 25), (mkRat 31 400), (mkRat 77 400), (mkRat 77 400), (mkRat 77 400), (mkRat 77 400)], coordinateRow209],
       ![coordinateRow210, coordinateRow211, coordinateRow212, coordinateRow213, coordinateRow214, coordinateRow215, ![0, (mkRat (-1400) 3), (mkRat 1400 3), 0, 0, 0, 0, 0, 0], ![-262, -262, -662, 138, 138, -262, 138, 138, 138], ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 91 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex91 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow201, coordinateRow202, coordinateRow203, coordinateRow204, coordinateRow205, coordinateRow206, coordinateRow217, coordinateRow208, coordinateRow209],
       ![coordinateRow210, coordinateRow211, coordinateRow212, coordinateRow213, coordinateRow214, ![0, -300, -300, 0, 300, 0, 0, 0, 0], coordinateRow218, coordinateRow219, coordinateRow216], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 92 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex92 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow201, coordinateRow202, ![(mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 11 280), (mkRat 13 175), (mkRat 269 1400), (mkRat 269 1400), (mkRat 269 1400), (mkRat 269 1400)], coordinateRow203, coordinateRow204, coordinateRow205, coordinateRow217, coordinateRow208, coordinateRow209],
       ![![(mkRat 310 3), -230, -230, -230, (mkRat 310 3), (mkRat 310 3), (mkRat 310 3), (mkRat 310 3), -230], coordinateRow211, ![0, (mkRat 700 3), (mkRat 700 3), 0, (mkRat (-700) 3), 0, 0, 0, 0], coordinateRow212, coordinateRow213, coordinateRow214, coordinateRow220, coordinateRow219, coordinateRow216], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 93 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex93 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow221, coordinateRow222, coordinateRow223, coordinateRow224, coordinateRow225, coordinateRow226, coordinateRow227, coordinateRow228, coordinateRow229],
       ![coordinateRow230, coordinateRow231, coordinateRow232, coordinateRow233, coordinateRow214, coordinateRow234, coordinateRow235, ![(mkRat (-2000) 3), 0, (mkRat 2000 3), 0, 0, (mkRat 2000 3), (mkRat (-2000) 3), 0, 0], coordinateRow236], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 94 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex94 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow221, coordinateRow222, coordinateRow223, coordinateRow224, coordinateRow225, coordinateRow226, coordinateRow227, coordinateRow229, coordinateRow237],
       ![coordinateRow230, coordinateRow231, coordinateRow232, coordinateRow233, coordinateRow214, coordinateRow234, coordinateRow238, coordinateRow239, ![(mkRat 1700 3), 0, (mkRat (-1700) 3), 0, 0, (mkRat (-1700) 3), (mkRat 1700 3), 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 95 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex95 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow221, coordinateRow222, coordinateRow223, coordinateRow224, coordinateRow225, coordinateRow226, coordinateRow240, coordinateRow227, coordinateRow228],
       ![coordinateRow230, coordinateRow231, coordinateRow232, coordinateRow233, coordinateRow214, coordinateRow241, coordinateRow242, coordinateRow235, coordinateRow243], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 96 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex96 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow221, coordinateRow222, coordinateRow223, coordinateRow224, coordinateRow244, coordinateRow225, coordinateRow226, coordinateRow240, coordinateRow228],
       ![coordinateRow230, coordinateRow231, coordinateRow232, coordinateRow245, coordinateRow246, coordinateRow214, coordinateRow241, coordinateRow242, ![(mkRat 1310 3), (mkRat (-2690) 3), -230, -230, -230, -230, (mkRat 1310 3), (mkRat 1310 3), -230]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 97 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex97 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow221, coordinateRow222, coordinateRow223, coordinateRow224, coordinateRow244, coordinateRow225, coordinateRow226, coordinateRow228, coordinateRow229],
       ![coordinateRow230, coordinateRow231, coordinateRow232, coordinateRow245, coordinateRow246, coordinateRow214, coordinateRow234, coordinateRow247, coordinateRow236], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 98 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex98 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow221, coordinateRow222, coordinateRow223, coordinateRow224, coordinateRow244, coordinateRow225, ![(mkRat 83 2200), (mkRat 89 2200), (mkRat 89 2200), (mkRat 83 1100), (mkRat 51 440), (mkRat 169 1100), (mkRat 169 1100), (mkRat 421 2200), (mkRat 421 2200)], coordinateRow226, coordinateRow240],
       ![coordinateRow230, coordinateRow231, ![(mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2), (mkRat (-161) 2), (mkRat 917 6), (mkRat (-161) 2)], coordinateRow245, ![0, -300, 300, 0, 0, 0, 0, 0, 0], coordinateRow214, ![(mkRat (-1441) 6), (mkRat 2959 6), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2), (mkRat 253 2), (mkRat (-1441) 6), (mkRat (-1441) 6), (mkRat 253 2)], coordinateRow241, ![(mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat (-345) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 99 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex99 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow221, coordinateRow222, coordinateRow224, coordinateRow225, coordinateRow248, coordinateRow226, coordinateRow227, coordinateRow228, coordinateRow229],
       ![coordinateRow230, coordinateRow220, coordinateRow249, coordinateRow214, coordinateRow250, coordinateRow234, coordinateRow251, ![(mkRat (-2000) 3), (mkRat (-2000) 3), (mkRat 2000 3), 0, (mkRat (-2000) 3), (mkRat 2000 3), 0, 0, 0], coordinateRow252], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 100 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex100 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow221, coordinateRow222, coordinateRow224, coordinateRow225, coordinateRow248, coordinateRow226, coordinateRow227, coordinateRow229, coordinateRow237],
       ![coordinateRow230, coordinateRow220, coordinateRow249, coordinateRow214, coordinateRow250, coordinateRow234, coordinateRow238, coordinateRow239, ![(mkRat 1700 3), (mkRat 1700 3), (mkRat (-1700) 3), 0, (mkRat 1700 3), (mkRat (-1700) 3), 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 101 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex101 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow221, coordinateRow222, coordinateRow224, coordinateRow225, coordinateRow248, coordinateRow226, coordinateRow240, coordinateRow227, coordinateRow228],
       ![coordinateRow230, coordinateRow220, coordinateRow249, coordinateRow214, coordinateRow250, coordinateRow253, coordinateRow254, coordinateRow251, coordinateRow243], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 102 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex102 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow221, coordinateRow222, coordinateRow224, coordinateRow225, coordinateRow248, coordinateRow255, coordinateRow240, coordinateRow227, coordinateRow228],
       ![coordinateRow230, coordinateRow220, coordinateRow249, coordinateRow214, coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow251, coordinateRow243], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 103 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex103 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow221, coordinateRow222, coordinateRow224, coordinateRow244, coordinateRow225, coordinateRow248, coordinateRow226, coordinateRow240, coordinateRow228],
       ![coordinateRow230, coordinateRow220, coordinateRow245, coordinateRow259, coordinateRow214, coordinateRow250, coordinateRow253, coordinateRow254, coordinateRow260], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 104 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex104 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow221, coordinateRow222, coordinateRow224, coordinateRow244, coordinateRow225, coordinateRow248, coordinateRow226, coordinateRow228, coordinateRow229],
       ![coordinateRow230, coordinateRow220, coordinateRow245, coordinateRow259, coordinateRow214, coordinateRow250, coordinateRow234, coordinateRow247, coordinateRow252], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 105 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex105 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow221, coordinateRow222, coordinateRow224, coordinateRow244, coordinateRow225, coordinateRow248, coordinateRow255, coordinateRow240, coordinateRow228],
       ![coordinateRow230, coordinateRow220, coordinateRow245, coordinateRow259, coordinateRow214, coordinateRow256, coordinateRow257, coordinateRow258, coordinateRow260], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 106 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex106 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow221, coordinateRow222, coordinateRow223, coordinateRow225, coordinateRow248, coordinateRow226, coordinateRow227, coordinateRow228, coordinateRow229],
       ![coordinateRow230, coordinateRow261, coordinateRow262, coordinateRow214, coordinateRow263, coordinateRow234, coordinateRow264, ![(mkRat (-2000) 3), (mkRat (-2000) 3), 0, (mkRat (-2000) 3), 0, (mkRat 2000 3), 0, 0, 0], ![(mkRat 1900 3), 0, (mkRat 1900 3), (mkRat 1900 3), 0, (mkRat (-1900) 3), 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 107 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex107 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow221, coordinateRow222, coordinateRow223, coordinateRow225, coordinateRow248, coordinateRow226, coordinateRow227, coordinateRow229, coordinateRow237],
       ![coordinateRow230, coordinateRow261, coordinateRow262, coordinateRow214, coordinateRow263, coordinateRow234, coordinateRow238, coordinateRow239, ![(mkRat 1700 3), (mkRat 1700 3), 0, (mkRat 1700 3), 0, (mkRat (-1700) 3), 0, 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 108 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex108 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow221, coordinateRow222, coordinateRow223, coordinateRow225, coordinateRow248, coordinateRow226, coordinateRow240, coordinateRow227, coordinateRow228],
       ![coordinateRow230, coordinateRow261, coordinateRow262, coordinateRow214, coordinateRow263, ![0, (mkRat 1400 3), (mkRat 1400 3), (mkRat 1400 3), 0, (mkRat (-1400) 3), 0, 0, 0], ![-500, 0, -500, -500, 0, 500, 0, 0, 0], coordinateRow264, coordinateRow243], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 109 in the 9-atom cover, part 33. -/
noncomputable def quadratureSimplex109 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow221, coordinateRow222, coordinateRow223, coordinateRow225, coordinateRow248, coordinateRow255, coordinateRow240, coordinateRow227, coordinateRow228],
       ![coordinateRow230, coordinateRow261, coordinateRow262, coordinateRow214, coordinateRow256, ![0, (mkRat (-1000) 3), (mkRat (-1000) 3), (mkRat (-1000) 3), 0, (mkRat 1000 3), 0, 0, 0], coordinateRow258, coordinateRow264, coordinateRow243], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 33, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(17, (mkRat 6 13))], [(12, (mkRat 1400 13))], [(1, (mkRat 1600 13))], [(7, (mkRat 2800 13))], [(15, (mkRat 7 13))], [(14, (mkRat 8 13))]]
/-- At leaf 1 of the 9-atom cover, part 33, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(16, (mkRat 11 13))], [(12, (mkRat 1400 13))], [(1, (mkRat 1600 13))], [(7, (mkRat 2800 13))], [(17, (mkRat 20 13))], [(18, (mkRat 1400 13))], [(6, (mkRat 1600 13))]]
/-- At leaf 2 of the 9-atom cover, part 33, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(16, (mkRat 11 13))], [(12, (mkRat 1400 13))], [(1, (mkRat 1600 13))], [(7, (mkRat 2800 13))], [(15, (mkRat 20 13))], [(18, (mkRat 4200 13))], [(3, (mkRat 3200 13))]]
/-- At leaf 3 of the 9-atom cover, part 33, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(11, (mkRat 1600 13))], [(0, (mkRat 1600 13))], [(12, (mkRat 1400 13))], [(1, (mkRat 1600 13))], [(7, (mkRat 2800 13))], [(16, (mkRat 17 13))], [(9, (mkRat 4000 13))], [(17, (mkRat 1400 13))], [(6, (mkRat 1600 13))]]
/-- At leaf 4 of the 9-atom cover, part 33, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(11, (mkRat 1600 13))], [(0, (mkRat 1600 13))], [(12, (mkRat 1400 13))], [(1, (mkRat 1600 13))], [(7, (mkRat 2800 13))], [(16, (mkRat 17 13))], [(18, (mkRat 4000 13))], [(17, (mkRat 4200 13))], [(3, (mkRat 3200 13))]]
/-- At leaf 5 of the 9-atom cover, part 33, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(11, (mkRat 1600 13))], [(0, (mkRat 1600 13))], [(12, (mkRat 1400 13))], [(1, (mkRat 1600 13))], [(7, (mkRat 2800 13))], [(15, (mkRat 17 13))], [(18, (mkRat 3600 13))], [(9, (mkRat 4200 13))], [(3, (mkRat 3200 13))]]
/-- At leaf 6 of the 9-atom cover, part 33, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(16, (mkRat 6 13))], [(12, (mkRat 1400 13))], [(1, (mkRat 1600 13))], [(13, (mkRat 14 13))], [(15, (mkRat 15 13))], [(17, (mkRat 3200 13))]]
/-- At leaf 7 of the 9-atom cover, part 33, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(3, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(2, (mkRat 1600 13))], [(13, (mkRat 14 13)), (17, (mkRat 2800 13))], [(14, (mkRat 15 13))], [(17, (mkRat 2800 13))]]
/-- At leaf 8 of the 9-atom cover, part 33, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(17, (mkRat 11 13))], [(12, (mkRat 1400 13))], [(1, (mkRat 1600 13))], [(13, (mkRat 14 13))], [(15, (mkRat 15 13))], [(16, (mkRat 21 13))], [(3, (mkRat 3200 13))]]
/-- At leaf 9 of the 9-atom cover, part 33, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(11, (mkRat 1600 13))], [(0, (mkRat 1600 13))], [(12, (mkRat 1400 13))], [(1, (mkRat 1600 13))], [(13, (mkRat 14 13))], [(15, (mkRat 15 13))], [(17, (mkRat 18 13))], [(9, (mkRat 4200 13))], [(3, (mkRat 3200 13))]]
/-- At leaf 10 of the 9-atom cover, part 33, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(6, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(1, (mkRat 1600 13))], [(15, (mkRat 14 13)), (17, (mkRat 2800 13))], [(17, (mkRat 2800 13))], [(14, (mkRat 19 13))]]
/-- At leaf 11 of the 9-atom cover, part 33, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(6, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(2, (mkRat 1600 13))], [(15, (mkRat 14 13))], [(16, (mkRat 19 13))], [(17, (mkRat 3600 13))]]
/-- At leaf 12 of the 9-atom cover, part 33, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(3, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(2, (mkRat 1600 13))], [(17, (mkRat 2800 13))], [(14, 1)], [(18, (mkRat 14 13))]]
/-- At leaf 13 of the 9-atom cover, part 33, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(6, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(2, (mkRat 1600 13))], [(17, (mkRat 2800 13))], [(16, 1)], [(18, (mkRat 18 13))]]
/-- At leaf 14 of the 9-atom cover, part 33, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(8, (mkRat 1600 13))], [(17, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(6, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(2, (mkRat 1600 13))], [(15, 1)], [(13, (mkRat 18 13)), (17, (mkRat 3600 13))]]
/-- At leaf 15 of the 9-atom cover, part 33, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(6, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(16, (mkRat 16 13))], [(15, (mkRat 14 13))], [(17, (mkRat 19 13))], [(18, (mkRat 18 13))]]
/-- At leaf 16 of the 9-atom cover, part 33, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(6, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(1, (mkRat 1600 13))], [(18, (mkRat 14 13))], [(15, (mkRat 14 13)), (18, (mkRat 14 13))], [(14, (mkRat 19 13))]]
/-- At leaf 17 of the 9-atom cover, part 33, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(6, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(16, (mkRat 16 13))], [(18, (mkRat 2800 13))], [(7, (mkRat 3600 13))], [(17, 1)]]
/-- At leaf 18 of the 9-atom cover, part 33, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(8, (mkRat 1600 13))], [(18, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(6, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(16, (mkRat 16 13))], [(7, (mkRat 3600 13))], [(15, 1)]]
/-- At leaf 19 of the 9-atom cover, part 33, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(5, (mkRat 2200 13))], [(6, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(16, (mkRat 32 13))], [(2, (mkRat 2800 13))], [(18, (mkRat 19 13))], [(1, (mkRat 3600 13))]]
/-- At leaf 20 of the 9-atom cover, part 33, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(5, (mkRat 2200 13))], [(6, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(16, (mkRat 32 13))], [(17, (mkRat 2800 13))], [(7, (mkRat 3600 13))], [(18, 1)]]
/-- At leaf 21 of the 9-atom cover, part 33, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(8, (mkRat 1600 13))], [(17, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(5, (mkRat 2200 13))], [(6, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(16, (mkRat 32 13))], [(7, (mkRat 3600 13))], [(2, 200)]]
/-- At leaf 22 of the 9-atom cover, part 33, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(17, (mkRat 6 13))], [(12, (mkRat 1400 13))], [(14, (mkRat 1600 13))], [(13, (mkRat 9 13))], [(7, (mkRat 3000 13))], [(16, (mkRat 3200 13))]]
/-- At leaf 23 of the 9-atom cover, part 33, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(18, (mkRat 11 13))], [(12, (mkRat 1400 13))], [(14, (mkRat 1600 13))], [(13, (mkRat 9 13))], [(7, (mkRat 3000 13))], [(17, (mkRat 21 13))], [(3, (mkRat 3200 13))]]
/-- At leaf 24 of the 9-atom cover, part 33, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(11, (mkRat 1600 13))], [(0, (mkRat 1600 13))], [(12, (mkRat 1400 13))], [(14, (mkRat 1600 13))], [(13, (mkRat 9 13))], [(7, (mkRat 3000 13))], [(18, (mkRat 18 13))], [(9, (mkRat 4200 13))], [(3, (mkRat 3200 13))]]
/-- At leaf 25 of the 9-atom cover, part 33, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(3, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(2, (mkRat 1600 13))], [(18, (mkRat 14 13))], [(17, (mkRat 15 13))], [(16, (mkRat 2800 13))]]
/-- At leaf 26 of the 9-atom cover, part 33, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(3, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(14, (mkRat 1600 13))], [(18, (mkRat 9 13))], [(15, (mkRat 3000 13))], [(16, (mkRat 2800 13))]]
/-- At leaf 27 of the 9-atom cover, part 33, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(3, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(2, (mkRat 1600 13))], [(15, (mkRat 2800 13))], [(17, 1)], [(13, (mkRat 14 13)), (15, (mkRat 2800 13))]]
/-- At leaf 28 of the 9-atom cover, part 33, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(8, (mkRat 1600 13))], [(15, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(3, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(2, (mkRat 1600 13))], [(17, 1)], [(16, (mkRat 14 13))]]
/-- At leaf 29 of the 9-atom cover, part 33, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(8, (mkRat 1600 13))], [(15, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(3, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(14, (mkRat 1600 13))], [(17, (mkRat 9 13))], [(7, (mkRat 2800 13))]]
/-- At leaf 30 of the 9-atom cover, part 33, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(8, (mkRat 1600 13))], [(15, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(6, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(2, (mkRat 1600 13))], [(17, 1)], [(16, (mkRat 18 13))]]
/-- At leaf 31 of the 9-atom cover, part 33, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(8, (mkRat 1600 13))], [(15, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(6, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(18, (mkRat 16 13))], [(7, (mkRat 3600 13))], [(17, 1)]]
/-- At leaf 32 of the 9-atom cover, part 33, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(8, (mkRat 1600 13))], [(15, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(5, (mkRat 2200 13))], [(6, (mkRat 1200 13))], [(12, (mkRat 1400 13))], [(18, (mkRat 32 13))], [(7, (mkRat 3600 13))], [(2, 200)]]
/-- At leaf 33 of the 9-atom cover, part 33, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(17, (mkRat 6 13))], [(16, (mkRat 1400 13))], [(14, (mkRat 1600 13))], [(1, (mkRat 1800 13))], [(7, (mkRat 3000 13))], [(15, (mkRat 3200 13))]]
/-- At leaf 34 of the 9-atom cover, part 33, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(18, (mkRat 11 13))], [(16, (mkRat 1400 13))], [(14, (mkRat 1600 13))], [(1, (mkRat 1800 13))], [(7, (mkRat 3000 13))], [(17, (mkRat 21 13))], [(3, (mkRat 3200 13))]]
/-- At leaf 35 of the 9-atom cover, part 33, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(11, (mkRat 1600 13))], [(0, (mkRat 1600 13))], [(16, (mkRat 1400 13))], [(14, (mkRat 1600 13))], [(1, (mkRat 1800 13))], [(7, (mkRat 3000 13))], [(18, (mkRat 18 13))], [(9, (mkRat 4200 13))], [(3, (mkRat 3200 13))]]
/-- At leaf 36 of the 9-atom cover, part 33, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(4, (mkRat 1600 13))], [(16, (mkRat 1800 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(17, (mkRat 6 13))], [(12, (mkRat 1600 13))], [(1, (mkRat 1800 13))], [(7, (mkRat 3000 13))], [(15, (mkRat 3200 13))]]
/-- At leaf 37 of the 9-atom cover, part 33, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(4, (mkRat 1600 13))], [(16, (mkRat 1800 13))], [(10, (mkRat 1600 13))], [(18, (mkRat 11 13))], [(12, (mkRat 1600 13))], [(1, (mkRat 1800 13))], [(7, (mkRat 3000 13))], [(17, (mkRat 21 13))], [(3, (mkRat 3200 13))]]
/-- At leaf 38 of the 9-atom cover, part 33, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(4, (mkRat 1600 13))], [(16, (mkRat 1800 13))], [(0, (mkRat 1600 13))], [(12, (mkRat 1600 13))], [(1, (mkRat 1800 13))], [(7, (mkRat 3000 13))], [(18, (mkRat 18 13))], [(9, (mkRat 4200 13))], [(3, (mkRat 3200 13))]]
/-- At leaf 39 of the 9-atom cover, part 33, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(11, (mkRat 1600 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(3, (mkRat 1200 13))], [(16, (mkRat 1400 13))], [(14, (mkRat 1600 13))], [(2, (mkRat 1800 13))], [(17, (mkRat 3000 13))], [(15, (mkRat 2800 13))]]
/-- At leaf 40 of the 9-atom cover, part 33, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(8, (mkRat 1600 13))], [(17, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(3, (mkRat 1200 13))], [(16, (mkRat 1400 13))], [(14, (mkRat 1600 13))], [(2, (mkRat 1800 13))], [(7, (mkRat 2800 13))]]
/-- At leaf 41 of the 9-atom cover, part 33, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(4, (mkRat 1600 13))], [(16, (mkRat 1800 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(3, (mkRat 1200 13))], [(12, (mkRat 1600 13))], [(2, (mkRat 1800 13))], [(17, (mkRat 3000 13))], [(15, (mkRat 2800 13))]]
/-- At leaf 42 of the 9-atom cover, part 33, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(8, (mkRat 1600 13))], [(18, (mkRat 1400 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(3, (mkRat 1200 13))], [(12, (mkRat 1600 13))], [(16, (mkRat 1600 13))], [(2, (mkRat 1800 13))], [(7, (mkRat 2800 13))]]
/-- At leaf 43 of the 9-atom cover, part 33, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(4, (mkRat 1600 13))], [(18, (mkRat 1800 13))], [(10, (mkRat 1600 13))], [(9, (mkRat 2200 13))], [(3, (mkRat 1200 13))], [(12, (mkRat 1600 13))], [(17, (mkRat 1600 13))], [(2, (mkRat 1800 13))], [(7, (mkRat 2800 13))]]
/-- At leaf 44 of the 9-atom cover, part 33, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(6, 60)], [(2, 70)], [(12, 70)], [(11, 60)], [(3, 70)], [(8, 120)], [(13, 140)], [(17, (mkRat 4 5))], [(4, 170)]]
/-- At leaf 45 of the 9-atom cover, part 33, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(6, 60)], [(2, 70)], [(12, 70)], [(11, 60)], [(3, 70)], [(8, 120)], [(18, (mkRat 7 10))], [(15, 170)], [(17, (mkRat 3 4))]]
/-- At leaf 46 of the 9-atom cover, part 33, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(6, 60)], [(2, 70)], [(12, 70)], [(11, 60)], [(3, 70)], [(16, (mkRat 3 5))], [(18, (mkRat 13 20))], [(15, 170)], [(13, 150)]]
/-- At leaf 47 of the 9-atom cover, part 33, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(6, 60)], [(2, 70)], [(12, 70)], [(11, 60)], [(17, (mkRat 7 20))], [(16, (mkRat 2 5))], [(8, 130)], [(15, 170)], [(13, 150)]]
/-- At leaf 48 of the 9-atom cover, part 33, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(6, 60)], [(2, 70)], [(12, 70)], [(18, 60)], [(17, (mkRat 7 20))], [(3, 80)], [(8, 130)], [(15, 170)], [(13, 150)]]
/-- At leaf 49 of the 9-atom cover, part 33, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(5, 60)], [(2, 70)], [(12, 70)], [(11, 70)], [(18, 70)], [(3, 80)], [(8, 130)], [(15, 170)], [(13, 150)]]
/-- At leaf 50 of the 9-atom cover, part 33, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(6, 60)], [(2, 70)], [(12, 70)], [(11, 60)], [(3, 70)], [(14, 120)], [(15, 100)], [(17, (mkRat 7 10))], [(4, 150)]]
/-- At leaf 51 of the 9-atom cover, part 33, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(6, 60)], [(2, 70)], [(12, 70)], [(11, 60)], [(3, 70)], [(14, 120)], [(18, (mkRat 1 2))], [(17, (mkRat 11 20))], [(7, 150)]]
/-- At leaf 52 of the 9-atom cover, part 33, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(6, 60)], [(2, 70)], [(12, 70)], [(11, 60)], [(3, 70)], [(16, (mkRat 3 5))], [(18, (mkRat 13 20))], [(15, 110)], [(7, 150)]]
/-- At leaf 53 of the 9-atom cover, part 33, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(6, 60)], [(2, 70)], [(12, 70)], [(11, 60)], [(17, (mkRat 7 20))], [(16, (mkRat 2 5))], [(14, 130)], [(15, 110)], [(7, 150)]]
/-- At leaf 54 of the 9-atom cover, part 33, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(6, 60)], [(2, 70)], [(12, 70)], [(18, 60)], [(17, (mkRat 7 20))], [(3, 80)], [(14, 130)], [(15, 110)], [(7, 150)]]
/-- At leaf 55 of the 9-atom cover, part 33, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(5, 60)], [(2, 70)], [(12, 70)], [(11, 70)], [(18, 70)], [(3, 80)], [(14, 130)], [(15, 110)], [(7, 150)]]
/-- At leaf 56 of the 9-atom cover, part 33, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(6, 60)], [(10, 70)], [(12, 70)], [(11, 60)], [(15, 70)], [(8, 100)], [(17, (mkRat 7 10))], [(18, (mkRat 3 4))], [(14, 130)]]
/-- At leaf 57 of the 9-atom cover, part 33, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(6, 60)], [(10, 70)], [(12, 70)], [(11, 60)], [(15, 70)], [(8, 100)], [(7, 140)], [(18, (mkRat 3 5))], [(4, 130)]]
/-- At leaf 58 of the 9-atom cover, part 33, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(6, 60)], [(10, 70)], [(12, 70)], [(11, 60)], [(15, 70)], [(16, (mkRat 1 2))], [(17, (mkRat 11 20))], [(7, 150)], [(14, 130)]]
/-- At leaf 59 of the 9-atom cover, part 33, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(6, 60)], [(10, 70)], [(12, 70)], [(11, 60)], [(17, (mkRat 7 20))], [(16, (mkRat 2 5))], [(8, 110)], [(7, 150)], [(14, 130)]]
/-- At leaf 60 of the 9-atom cover, part 33, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(6, 60)], [(10, 70)], [(12, 70)], [(18, 60)], [(17, (mkRat 7 20))], [(15, 80)], [(8, 110)], [(7, 150)], [(14, 130)]]
/-- At leaf 61 of the 9-atom cover, part 33, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(5, 60)], [(10, 70)], [(12, 70)], [(11, 70)], [(18, 70)], [(15, 80)], [(8, 110)], [(7, 150)], [(14, 130)]]
/-- At leaf 62 of the 9-atom cover, part 33, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(9, 60)], [(10, 70)], [(12, 70)], [(11, 60)], [(8, 100)], [(16, (mkRat 7 10))], [(17, (mkRat 3 4))], [(15, 120)], [(3, 130)]]
/-- At leaf 63 of the 9-atom cover, part 33, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(9, 60)], [(10, 70)], [(12, 70)], [(11, 60)], [(8, 100)], [(7, 140)], [(17, (mkRat 11 20))], [(18, (mkRat 3 5))], [(3, 130)]]
/-- At leaf 64 of the 9-atom cover, part 33, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(9, 60)], [(10, 70)], [(12, 70)], [(11, 60)], [(8, 100)], [(7, 140)], [(15, 110)], [(18, (mkRat 3 5))], [(4, 130)]]
/-- At leaf 65 of the 9-atom cover, part 33, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(9, 60)], [(10, 70)], [(12, 70)], [(11, 60)], [(17, (mkRat 1 2))], [(16, (mkRat 11 20))], [(7, 150)], [(15, 120)], [(3, 130)]]
/-- At leaf 66 of the 9-atom cover, part 33, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(5, 60)], [(10, 70)], [(12, 70)], [(11, 70)], [(18, 70)], [(8, 110)], [(7, 150)], [(15, 120)], [(3, 130)]]
/-- At leaf 67 of the 9-atom cover, part 33, these witnesses imply membership in simplex 42 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 42 ![[(9, 60)], [(10, 70)], [(12, 70)], [(18, 60)], [(17, (mkRat 7 20))], [(8, 110)], [(7, 150)], [(15, 120)], [(3, 130)]]
/-- At leaf 68 of the 9-atom cover, part 33, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(6, 60)], [(2, 70)], [(12, 70)], [(1, 60)], [(3, 70)], [(8, 120)], [(17, (mkRat 3 5))], [(18, (mkRat 13 20))], [(16, 170)]]
/-- At leaf 69 of the 9-atom cover, part 33, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(6, 60)], [(2, 70)], [(12, 70)], [(1, 60)], [(3, 70)], [(8, 120)], [(13, 240)], [(18, (mkRat 4 5))], [(4, 170)]]
/-- At leaf 70 of the 9-atom cover, part 33, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(6, 60)], [(2, 70)], [(12, 70)], [(1, 60)], [(3, 70)], [(14, (mkRat 3 5))], [(17, (mkRat 13 20))], [(13, 260)], [(16, 170)]]
/-- At leaf 71 of the 9-atom cover, part 33, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(6, 60)], [(2, 70)], [(15, 70)], [(1, 60)], [(3, 70)], [(8, 120)], [(16, 150)], [(18, (mkRat 3 5))], [(4, 130)]]
/-- At leaf 72 of the 9-atom cover, part 33, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(6, 60)], [(2, 70)], [(15, 70)], [(1, 60)], [(3, 70)], [(8, 120)], [(17, (mkRat 3 4))], [(18, (mkRat 4 5))], [(7, 260)]]
/-- At leaf 73 of the 9-atom cover, part 33, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(6, 60)], [(2, 70)], [(15, 70)], [(1, 60)], [(3, 70)], [(14, (mkRat 3 5))], [(17, (mkRat 13 20))], [(16, 160)], [(7, 260)]]
/-- At leaf 74 of the 9-atom cover, part 33, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(0, 60)], [(2, 70)], [(1, 60)], [(15, 140)], [(3, 70)], [(8, 120)], [(12, 150)], [(17, (mkRat 3 5))], [(4, 130)]]
/-- At leaf 75 of the 9-atom cover, part 33, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(0, 60)], [(2, 70)], [(1, 60)], [(15, 140)], [(3, 70)], [(8, 120)], [(16, (mkRat 3 4))], [(17, (mkRat 4 5))], [(7, 260)]]
/-- At leaf 76 of the 9-atom cover, part 33, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(0, 60)], [(2, 70)], [(1, 60)], [(15, 140)], [(3, 70)], [(17, (mkRat 3 5))], [(16, (mkRat 13 20))], [(12, 160)], [(7, 260)]]
/-- At leaf 77 of the 9-atom cover, part 33, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf77 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(0, 60)], [(2, 70)], [(1, 60)], [(15, 140)], [(18, (mkRat 7 20))], [(17, (mkRat 2 5))], [(8, 130)], [(12, 160)], [(7, 260)]]
/-- At leaf 78 of the 9-atom cover, part 33, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf78 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(0, 60)], [(2, 70)], [(1, 60)], [(3, 70), (14, (mkRat 7 10)), (17, (mkRat 7 20))], [(18, (mkRat 2 5))], [(3, 80)], [(8, 130)], [(12, 160)], [(7, 260)]]
/-- At leaf 79 of the 9-atom cover, part 33, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf79 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(6, 60)], [(2, 70)], [(12, 70)], [(1, 60)], [(16, (mkRat 7 20))], [(14, (mkRat 2 5))], [(8, 130)], [(13, 260)], [(15, 170)]]
/-- At leaf 80 of the 9-atom cover, part 33, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf80 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(6, 60)], [(2, 70)], [(12, 70)], [(17, 60)], [(16, (mkRat 7 20))], [(3, 80)], [(8, 130)], [(13, 260)], [(15, 170)]]
/-- At leaf 81 of the 9-atom cover, part 33, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf81 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(5, 60)], [(2, 70)], [(12, 70)], [(1, 70)], [(17, 70)], [(3, 80)], [(8, 130)], [(13, 260)], [(15, 170)]]
/-- At leaf 82 of the 9-atom cover, part 33, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf82 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(6, 60)], [(2, 70)], [(17, 70)], [(1, 60)], [(16, (mkRat 7 20))], [(14, (mkRat 2 5))], [(8, 130)], [(15, 160)], [(7, 260)]]
/-- At leaf 83 of the 9-atom cover, part 33, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf83 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(0, 60)], [(2, 70)], [(1, 60)], [(17, 140)], [(18, (mkRat 7 20))], [(14, (mkRat 2 5)), (17, 80)], [(8, 130)], [(12, 160)], [(7, 260)]]
/-- At leaf 84 of the 9-atom cover, part 33, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf84 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(0, 60)], [(2, 70)], [(1, 60)], [(16, (mkRat 7 10)), (18, (mkRat 7 20))], [(18, (mkRat 2 5))], [(3, 80)], [(8, 130)], [(12, 160)], [(7, 260)]]
/-- At leaf 85 of the 9-atom cover, part 33, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf85 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(6, 60)], [(2, 70)], [(17, 70), (18, 70)], [(18, 60)], [(16, (mkRat 7 20))], [(3, 80)], [(8, 130)], [(15, 160)], [(7, 260)]]
/-- At leaf 86 of the 9-atom cover, part 33, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf86 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(5, 60)], [(2, 70)], [(12, 70)], [(1, 70)], [(19, 70)], [(15, 160)], [(3, 80)], [(8, 130)], [(7, 260)]]
/-- At leaf 87 of the 9-atom cover, part 33, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf87 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(5, 60)], [(2, 70)], [(17, 70)], [(1, 70)], [(18, 160)], [(3, 80)], [(8, 130)], [(19, 160)], [(7, 260)]]
/-- At leaf 88 of the 9-atom cover, part 33, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf88 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(6, 60)], [(2, 70)], [(18, 70)], [(17, 60), (18, 60)], [(16, (mkRat 7 20))], [(3, 80)], [(8, 130)], [(15, 160)], [(7, 260)]]
/-- At leaf 89 of the 9-atom cover, part 33, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf89 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(0, 60)], [(2, 70)], [(1, 60)], [(19, (mkRat 7 20))], [(16, (mkRat 2 5)), (18, 80)], [(3, 80)], [(8, 130)], [(12, 160)], [(7, 260)]]
/-- At leaf 90 of the 9-atom cover, part 33, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf90 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(0, 60)], [(2, 70)], [(17, 60)], [(19, (mkRat 7 20))], [(18, 160)], [(3, 80)], [(8, 130)], [(12, 160)], [(7, 260)]]
/-- At leaf 91 of the 9-atom cover, part 33, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf91 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(3, 50)], [(9, 160)], [(10, 70)], [(7, 70)], [(6, 120)], [(12, (mkRat 3 10))], [(4, 100)], [(13, (mkRat 7 20))], [(1, 130)]]
/-- At leaf 92 of the 9-atom cover, part 33, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf92 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(3, 50)], [(9, 160)], [(10, 70)], [(7, 70)], [(6, 120)], [(8, 60)], [(4, 100)], [(11, (mkRat 13 20))], [(13, (mkRat 3 5))]]
/-- At leaf 93 of the 9-atom cover, part 33, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf93 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(3, 50)], [(9, 160)], [(10, 70)], [(7, 70)], [(13, (mkRat 3 10))], [(4, 100)], [(8, 70)], [(1, 130)], [(12, (mkRat 7 20))]]
/-- At leaf 94 of the 9-atom cover, part 33, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf94 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(3, 50)], [(9, 160)], [(10, 70)], [(0, 70)], [(4, 100)], [(8, 70)], [(13, (mkRat 2 5))], [(1, 130)], [(6, 140)]]
/-- At leaf 95 of the 9-atom cover, part 33, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf95 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(5, 50)], [(10, 70)], [(9, 180)], [(7, 70)], [(6, 120)], [(8, 60)], [(2, 100)], [(1, 160)], [(13, (mkRat 7 5))]]
/-- At leaf 96 of the 9-atom cover, part 33, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf96 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(5, 50)], [(10, 70)], [(9, 180)], [(7, 70)], [(6, 120)], [(8, 60)], [(4, 100)], [(12, (mkRat 8 5))], [(13, (mkRat 6 5))]]
/-- At leaf 97 of the 9-atom cover, part 33, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf97 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(3, 50)], [(13, (mkRat 2 5))], [(10, 70)], [(11, (mkRat 7 20))], [(7, 70)], [(6, 120)], [(8, 60)], [(4, 100)], [(1, 120)]]
/-- At leaf 98 of the 9-atom cover, part 33, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf98 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(5, 50)], [(10, 70)], [(13, (mkRat 9 10))], [(12, (mkRat 7 5))], [(7, 70)], [(6, 120)], [(8, 60)], [(4, 100)], [(1, 120)]]
/-- At leaf 99 of the 9-atom cover, part 33, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf99 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(8, (mkRat 1000 3))], [(9, (mkRat 700 3))], [(7, (mkRat 700 3))], [(6, (mkRat 800 3))], [(5, 300)], [(4, 300)], [(10, (mkRat 7 3))], [(11, (mkRat 11 6))], [(0, 300)]]
/-- At leaf 100 of the 9-atom cover, part 33, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf100 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(8, (mkRat 1000 3))], [(9, (mkRat 700 3))], [(7, (mkRat 700 3))], [(6, (mkRat 800 3))], [(5, 300)], [(4, 300)], [(3, (mkRat 1400 3))], [(11, 2)], [(1, 300)]]
/-- At leaf 101 of the 9-atom cover, part 33, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf101 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(8, (mkRat 1000 3))], [(9, (mkRat 700 3))], [(7, (mkRat 700 3))], [(6, (mkRat 800 3))], [(5, 300)], [(11, 300)], [(10, 1)], [(3, (mkRat 1100 3))], [(0, 300)]]
/-- At leaf 102 of the 9-atom cover, part 33, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf102 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(2, (mkRat 1000 3))], [(9, (mkRat 700 3))], [(11, (mkRat 700 3))], [(7, (mkRat 700 3))], [(6, (mkRat 800 3))], [(5, 300)], [(4, 200)], [(3, (mkRat 1100 3))], [(0, 300)]]
/-- At leaf 103 of the 9-atom cover, part 33, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf103 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(10, (mkRat 200 3))], [(6, 200)], [(11, (mkRat 700 3))], [(12, (mkRat 700 3))], [(9, 300)], [(5, (mkRat 1400 3))], [(13, 3)], [(14, (mkRat 2000 3))], [(15, (mkRat 1900 3))]]
/-- At leaf 104 of the 9-atom cover, part 33, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf104 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(10, (mkRat 200 3))], [(6, 200)], [(11, (mkRat 700 3))], [(12, (mkRat 700 3))], [(9, 300)], [(1, (mkRat 1400 3))], [(15, 500)], [(13, 3)], [(3, (mkRat 2000 3))]]
/-- At leaf 105 of the 9-atom cover, part 33, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf105 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(10, (mkRat 200 3))], [(6, 200)], [(11, (mkRat 700 3))], [(12, (mkRat 700 3))], [(9, 300)], [(5, (mkRat 1400 3))], [(4, 600)], [(3, (mkRat 1900 3))], [(14, (mkRat 1700 3))]]
/-- At leaf 106 of the 9-atom cover, part 33, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf106 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(10, (mkRat 200 3))], [(6, 200)], [(11, (mkRat 700 3))], [(2, (mkRat 700 3))], [(13, (mkRat 3 2))], [(9, 300)], [(5, (mkRat 1400 3))], [(4, (mkRat 2000 3))], [(14, (mkRat 1900 3))]]
/-- At leaf 107 of the 9-atom cover, part 33, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf107 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(10, (mkRat 200 3))], [(6, 200)], [(11, (mkRat 700 3))], [(2, (mkRat 700 3))], [(13, (mkRat 3 2))], [(9, 300)], [(1, (mkRat 1400 3))], [(14, 500)], [(15, (mkRat 10 3))]]
/-- At leaf 108 of the 9-atom cover, part 33, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf108 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(10, (mkRat 200 3))], [(6, 200)], [(0, (mkRat 700 3))], [(2, (mkRat 700 3))], [(3, 300)], [(9, 300)], [(15, (mkRat 11 6))], [(1, (mkRat 1400 3))], [(4, 500)]]
/-- At leaf 109 of the 9-atom cover, part 33, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf109 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(10, (mkRat 200 3))], [(7, 200)], [(11, (mkRat 700 3)), (12, (mkRat 700 3))], [(9, 300)], [(12, 300)], [(5, (mkRat 1400 3))], [(2, 600)], [(14, (mkRat 2000 3))], [(13, (mkRat 1900 3))]]
/-- At leaf 110 of the 9-atom cover, part 33, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf110 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(10, (mkRat 200 3))], [(7, 200)], [(11, (mkRat 700 3)), (12, (mkRat 700 3))], [(9, 300)], [(12, 300)], [(5, (mkRat 1400 3))], [(4, 600)], [(3, (mkRat 1900 3))], [(14, (mkRat 1700 3))]]
/-- At leaf 111 of the 9-atom cover, part 33, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf111 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(10, (mkRat 200 3))], [(7, 200)], [(11, (mkRat 700 3)), (12, (mkRat 700 3))], [(9, 300)], [(12, 300)], [(14, (mkRat 1400 3))], [(13, 500)], [(2, 600)], [(3, (mkRat 2000 3))]]
/-- At leaf 112 of the 9-atom cover, part 33, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf112 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(10, (mkRat 200 3))], [(7, 200)], [(11, (mkRat 700 3)), (12, (mkRat 700 3))], [(9, 300)], [(1, 300)], [(14, (mkRat 1000 3))], [(5, 500)], [(2, 600)], [(3, (mkRat 2000 3))]]
/-- At leaf 113 of the 9-atom cover, part 33, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf113 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(10, (mkRat 200 3))], [(8, 200)], [(12, (mkRat 700 3))], [(9, 300)], [(11, 300)], [(5, (mkRat 1400 3))], [(13, 3)], [(15, (mkRat 2000 3))], [(14, (mkRat 1900 3))]]
/-- At leaf 114 of the 9-atom cover, part 33, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf114 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(10, (mkRat 200 3))], [(8, 200)], [(12, (mkRat 700 3))], [(9, 300)], [(11, 300)], [(5, (mkRat 1400 3))], [(4, 600)], [(3, (mkRat 1900 3))], [(15, (mkRat 1700 3))]]
/-- At leaf 115 of the 9-atom cover, part 33, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf115 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(10, (mkRat 200 3))], [(8, 200)], [(12, (mkRat 700 3))], [(9, 300)], [(11, 300)], [(15, (mkRat 1400 3))], [(14, 500)], [(13, 3)], [(3, (mkRat 2000 3))]]
/-- At leaf 116 of the 9-atom cover, part 33, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf116 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(10, (mkRat 200 3))], [(8, 200)], [(12, (mkRat 700 3))], [(9, 300)], [(1, 300)], [(15, (mkRat 1000 3))], [(5, 500)], [(13, 3)], [(3, (mkRat 2000 3))]]
/-- At leaf 117 of the 9-atom cover, part 33, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf117 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(10, (mkRat 200 3))], [(8, 200)], [(2, (mkRat 700 3))], [(13, (mkRat 3 2))], [(9, 300)], [(11, 300)], [(5, (mkRat 1400 3))], [(4, (mkRat 2000 3))], [(14, (mkRat 1900 3))]]
/-- At leaf 118 of the 9-atom cover, part 33, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf118 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(10, (mkRat 200 3))], [(8, 200)], [(2, (mkRat 700 3))], [(13, (mkRat 3 2))], [(9, 300)], [(11, 300)], [(15, (mkRat 1400 3))], [(14, 500)], [(0, (mkRat 2000 3))]]
/-- At leaf 119 of the 9-atom cover, part 33, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf119 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(10, (mkRat 200 3))], [(8, 200)], [(2, (mkRat 700 3))], [(13, (mkRat 3 2))], [(9, 300)], [(1, 300)], [(15, (mkRat 1000 3))], [(5, 500)], [(0, (mkRat 2000 3))]]
/-- At leaf 120 of the 9-atom cover, part 33, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf120 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(10, (mkRat 200 3))], [(7, 200)], [(12, (mkRat 700 3))], [(9, 300)], [(11, 300), (12, 300)], [(5, (mkRat 1400 3))], [(2, 600)], [(14, (mkRat 2000 3))], [(13, (mkRat 1900 3))]]
/-- At leaf 121 of the 9-atom cover, part 33, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf121 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(10, (mkRat 200 3))], [(7, 200)], [(12, (mkRat 700 3))], [(9, 300)], [(11, 300), (12, 300)], [(5, (mkRat 1400 3))], [(4, 600)], [(3, (mkRat 1900 3))], [(14, (mkRat 1700 3))]]
/-- At leaf 122 of the 9-atom cover, part 33, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf122 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(10, (mkRat 200 3))], [(7, 200)], [(12, (mkRat 700 3))], [(9, 300)], [(11, 300), (12, 300)], [(14, (mkRat 1400 3))], [(13, 500)], [(2, 600)], [(3, (mkRat 2000 3))]]
/-- At leaf 123 of the 9-atom cover, part 33, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf123 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(10, (mkRat 200 3))], [(7, 200)], [(12, (mkRat 700 3))], [(9, 300)], [(1, 300)], [(14, (mkRat 1000 3))], [(5, 500)], [(2, 600)], [(3, (mkRat 2000 3))]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 9-atom cover, part 33. -/
noncomputable def simplexGroup01 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15]
/-- The list of simplices charged together as group 2 of the 9-atom cover, part 33. -/
noncomputable def simplexGroup02 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20, quadratureSimplex21, quadratureSimplex22, quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27, quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31]
/-- The list of simplices charged together as group 3 of the 9-atom cover, part 33. -/
noncomputable def simplexGroup03 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36, quadratureSimplex37]

end LeanGoldbach.CubeRootNinePolytopePart33
