/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part55.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart55

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 10 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex10 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow28, coordinateRow29, coordinateRow30, coordinateRow33, coordinateRow46, coordinateRow34, coordinateRow42],
       ![coordinateRow35, coordinateRow36, coordinateRow17, coordinateRow37, coordinateRow47, coordinateRow48, ![(mkRat (-1310) 3), (mkRat (-3310) 3), (mkRat (-1310) 3), (mkRat (-1310) 3), 230, 230, (mkRat (-1310) 3), (mkRat 2690 3), 230], coordinateRow40, coordinateRow49], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 11 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex11 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow28, coordinateRow29, coordinateRow50, coordinateRow30, coordinateRow32, coordinateRow33, coordinateRow34],
       ![coordinateRow35, coordinateRow36, coordinateRow17, coordinateRow51, coordinateRow52, coordinateRow38, ![0, 0, 600, 600, 0, 0, 0, -600, 0], ![0, 0, -1000, 0, 0, 0, 0, 500, 0], coordinateRow53], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 12 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex12 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow28, coordinateRow29, coordinateRow50, coordinateRow30, coordinateRow32, coordinateRow41, coordinateRow34],
       ![coordinateRow35, coordinateRow36, coordinateRow17, coordinateRow51, coordinateRow52, coordinateRow38, coordinateRow22, ![0, 0, (mkRat 2300 3), 0, 0, 0, 0, (mkRat (-1150) 3), 0], ![(mkRat 2227 6), (mkRat 2227 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6), (mkRat 527 6), (mkRat (-391) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 13 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex13 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow28, coordinateRow29, coordinateRow50, coordinateRow30, coordinateRow33, coordinateRow46, coordinateRow34],
       ![coordinateRow35, coordinateRow36, coordinateRow17, coordinateRow51, coordinateRow52, coordinateRow54, coordinateRow48, ![0, 0, (mkRat (-2000) 3), (mkRat (-2000) 3), 0, 0, 0, (mkRat 2000 3), 0], coordinateRow53], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 14 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex14 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow28, coordinateRow29, coordinateRow50, coordinateRow30, coordinateRow32, ![(mkRat 31 800), (mkRat 121 1600), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 93 800), (mkRat 49 320), (mkRat 49 320), (mkRat 369 1600)], coordinateRow41],
       ![coordinateRow35, coordinateRow36, coordinateRow17, coordinateRow51, ![(mkRat 1703 6), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2)], coordinateRow38, coordinateRow22, ![(mkRat (-2096) 3), (mkRat (-2096) 3), 368, 368, 368, 368, (mkRat (-2096) 3), (mkRat (-496) 3), 368], ![(mkRat 3013 6), (mkRat 3013 6), (mkRat 3013 6), (mkRat (-529) 2), (mkRat (-529) 2), (mkRat (-529) 2), (mkRat 3013 6), (mkRat (-529) 2), (mkRat (-529) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 15 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex15 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow28, coordinateRow29, coordinateRow50, coordinateRow55, coordinateRow33, coordinateRow46, coordinateRow42],
       ![coordinateRow35, coordinateRow36, coordinateRow17, coordinateRow56, coordinateRow57, ![(mkRat (-917) 2), (mkRat (-917) 2), (mkRat (-2317) 2), (mkRat (-917) 2), (mkRat 483 2), (mkRat 483 2), (mkRat 483 2), (mkRat 483 2), (mkRat 483 2)], coordinateRow48, coordinateRow58, coordinateRow59], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 16 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex16 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow28, coordinateRow29, coordinateRow50, coordinateRow33, coordinateRow46, coordinateRow34, coordinateRow42],
       ![coordinateRow35, coordinateRow36, coordinateRow17, coordinateRow56, coordinateRow60, coordinateRow48, coordinateRow58, coordinateRow61, coordinateRow62], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 17 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex17 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow28, coordinateRow29, coordinateRow50, coordinateRow63, coordinateRow64, coordinateRow46, coordinateRow42],
       ![coordinateRow35, coordinateRow36, coordinateRow65, coordinateRow56, coordinateRow57, coordinateRow66, ![(mkRat 917 3), (mkRat 917 3), (mkRat 2317 3), (mkRat (-1883) 3), -161, -161, -161, (mkRat 917 3), -161], ![(mkRat (-1310) 3), (mkRat (-1310) 3), (mkRat (-3310) 3), (mkRat 2690 3), 230, 230, (mkRat (-1310) 3), 230, 230], coordinateRow59], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 18 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex18 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow28, coordinateRow29, coordinateRow50, coordinateRow63, coordinateRow64, coordinateRow67, coordinateRow42],
       ![coordinateRow35, coordinateRow36, coordinateRow65, coordinateRow56, coordinateRow57, coordinateRow66, coordinateRow68, ![(mkRat 2489 6), (mkRat 2489 6), (mkRat 6289 6), (mkRat (-5111) 6), (mkRat (-437) 2), (mkRat (-437) 2), (mkRat 2489 6), (mkRat (-437) 2), (mkRat (-437) 2)], coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 19 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex19 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow28, coordinateRow29, coordinateRow50, coordinateRow63, coordinateRow55, coordinateRow46, coordinateRow42],
       ![coordinateRow35, coordinateRow36, coordinateRow65, coordinateRow56, coordinateRow57, ![0, 0, 0, -1000, 0, 0, 0, 500, 0], ![(mkRat (-917) 2), (mkRat (-917) 2), (mkRat (-2317) 2), (mkRat 1883 2), (mkRat 483 2), (mkRat 483 2), (mkRat 483 2), (mkRat (-917) 2), (mkRat 483 2)], coordinateRow58, coordinateRow59], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 20 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex20 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow28, coordinateRow29, coordinateRow50, coordinateRow64, coordinateRow46, coordinateRow34, coordinateRow42],
       ![coordinateRow35, coordinateRow36, coordinateRow65, coordinateRow56, coordinateRow60, coordinateRow69, ![0, 0, 0, (mkRat 4000 3), 0, 0, (mkRat (-2000) 3), 0, 0], coordinateRow61, coordinateRow62], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 21 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex21 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow28, coordinateRow29, coordinateRow50, coordinateRow64, coordinateRow34, coordinateRow67, coordinateRow42],
       ![coordinateRow35, coordinateRow36, coordinateRow65, coordinateRow56, coordinateRow60, coordinateRow68, coordinateRow61, ![0, 0, 0, (mkRat (-3800) 3), 0, 0, (mkRat 1900 3), 0, 0], coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 22 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex22 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow28, coordinateRow29, coordinateRow30, coordinateRow64, coordinateRow46, coordinateRow34, coordinateRow42],
       ![coordinateRow35, coordinateRow36, coordinateRow65, coordinateRow37, coordinateRow47, coordinateRow69, ![(mkRat (-1310) 3), (mkRat (-3310) 3), (mkRat (-1310) 3), (mkRat 2690 3), 230, 230, (mkRat (-1310) 3), 230, 230], coordinateRow40, coordinateRow49], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 23 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex23 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow28, coordinateRow29, coordinateRow30, coordinateRow64, coordinateRow34, coordinateRow67, coordinateRow42],
       ![coordinateRow35, coordinateRow36, coordinateRow65, coordinateRow37, coordinateRow47, coordinateRow70, coordinateRow40, ![(mkRat 2489 6), (mkRat 6289 6), (mkRat 2489 6), (mkRat (-5111) 6), (mkRat (-437) 2), (mkRat (-437) 2), (mkRat 2489 6), (mkRat (-437) 2), (mkRat (-437) 2)], coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 24 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex24 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow28, coordinateRow29, coordinateRow30, coordinateRow43, coordinateRow34, coordinateRow67, coordinateRow42],
       ![coordinateRow35, coordinateRow36, coordinateRow65, coordinateRow37, coordinateRow38, coordinateRow71, coordinateRow40, coordinateRow72, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 25 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex25 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow28, coordinateRow29, coordinateRow50, coordinateRow30, coordinateRow64, coordinateRow46, coordinateRow34],
       ![coordinateRow35, coordinateRow36, coordinateRow65, coordinateRow51, coordinateRow52, coordinateRow54, coordinateRow69, coordinateRow73, coordinateRow53], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 26 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex26 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow28, coordinateRow30, coordinateRow31, coordinateRow32, coordinateRow41, ![(mkRat 1 25), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 31 400), (mkRat 23 200), (mkRat 61 400), (mkRat 61 400), (mkRat 23 100)], coordinateRow74],
       ![coordinateRow35, coordinateRow75, coordinateRow17, coordinateRow38, coordinateRow76, coordinateRow22, ![0, (mkRat (-2300) 3), (mkRat 2300 3), 0, 0, 0, 0, 0, 0], ![138, 538, 138, 138, 138, -262, -262, -262, 138], ![(mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 27 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex27 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow28, coordinateRow30, coordinateRow31, coordinateRow32, coordinateRow41, coordinateRow74, coordinateRow34],
       ![coordinateRow35, coordinateRow75, coordinateRow17, coordinateRow38, coordinateRow76, coordinateRow22, ![(mkRat 529 4), (mkRat (-3013) 12), (mkRat 10787 12), (mkRat 529 4), (mkRat 529 4), (mkRat (-3013) 12), (mkRat (-3013) 12), (mkRat (-3013) 12), (mkRat 529 4)], coordinateRow77, ![(mkRat (-391) 4), (mkRat (-4573) 12), (mkRat (-391) 4), (mkRat (-391) 4), (mkRat (-391) 4), (mkRat 2227 12), (mkRat 2227 12), (mkRat 2227 12), (mkRat (-391) 4)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 28 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex28 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow28, coordinateRow30, coordinateRow31, coordinateRow32, coordinateRow33, coordinateRow74, coordinateRow34],
       ![coordinateRow35, coordinateRow75, coordinateRow17, coordinateRow38, coordinateRow76, ![207, -393, 807, 807, 207, -393, -393, -393, 207], ![(mkRat (-345) 2), (mkRat 655 2), (mkRat (-2345) 2), (mkRat (-345) 2), (mkRat (-345) 2), (mkRat 655 2), (mkRat 655 2), (mkRat 655 2), (mkRat (-345) 2)], coordinateRow77, coordinateRow40], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 29 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex29 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow28, coordinateRow30, coordinateRow31, coordinateRow33, coordinateRow74, coordinateRow34, coordinateRow42],
       ![coordinateRow35, coordinateRow75, coordinateRow17, coordinateRow38, ![-92, (mkRat 524 3), (mkRat 524 3), (mkRat 524 3), -92, (mkRat 524 3), (mkRat 524 3), (mkRat (-1076) 3), -92], ![(mkRat 345 4), (mkRat (-655) 4), (mkRat (-655) 4), (mkRat 3345 4), (mkRat 345 4), (mkRat (-655) 4), (mkRat (-655) 4), (mkRat (-655) 4), (mkRat 345 4)], coordinateRow77, coordinateRow40, ![(mkRat (-575) 4), (mkRat 3275 12), (mkRat (-6725) 12), (mkRat (-6725) 12), (mkRat (-575) 4), (mkRat 3275 12), (mkRat 3275 12), (mkRat 3275 12), (mkRat (-575) 4)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 30 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex30 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow28, coordinateRow30, coordinateRow31, coordinateRow74, coordinateRow43, coordinateRow34, coordinateRow42],
       ![coordinateRow35, coordinateRow75, coordinateRow17, coordinateRow38, coordinateRow44, coordinateRow77, ![(mkRat (-299) 2), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-2899) 2), (mkRat (-299) 2), (mkRat 1703 6), (mkRat 1703 6), (mkRat 1703 6), (mkRat (-299) 2)], coordinateRow40, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 31 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex31 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow28, coordinateRow30, coordinateRow33, coordinateRow46, coordinateRow74, coordinateRow34, coordinateRow42],
       ![coordinateRow35, coordinateRow75, coordinateRow17, coordinateRow78, coordinateRow48, ![230, (mkRat (-1310) 3), (mkRat (-1310) 3), (mkRat (-1310) 3), 230, (mkRat (-1310) 3), (mkRat (-1310) 3), (mkRat 2690 3), 230], coordinateRow77, coordinateRow40, coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 32 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex32 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow28, coordinateRow30, coordinateRow64, coordinateRow46, coordinateRow74, coordinateRow34, coordinateRow42],
       ![coordinateRow35, coordinateRow75, coordinateRow65, coordinateRow78, coordinateRow69, ![230, (mkRat (-1310) 3), (mkRat (-1310) 3), (mkRat 2690 3), 230, (mkRat (-1310) 3), (mkRat (-1310) 3), 230, 230], coordinateRow77, coordinateRow40, coordinateRow79], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 33 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex33 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow28, coordinateRow30, coordinateRow64, coordinateRow74, coordinateRow34, coordinateRow67, coordinateRow42],
       ![coordinateRow35, coordinateRow75, coordinateRow65, coordinateRow78, coordinateRow80, coordinateRow77, coordinateRow40, ![(mkRat (-437) 2), (mkRat 2489 6), (mkRat 2489 6), (mkRat (-5111) 6), (mkRat (-437) 2), (mkRat 2489 6), (mkRat 2489 6), (mkRat (-437) 2), (mkRat (-437) 2)], coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 34 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex34 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow28, coordinateRow30, coordinateRow74, coordinateRow43, coordinateRow34, coordinateRow67, coordinateRow42],
       ![coordinateRow35, coordinateRow75, coordinateRow65, coordinateRow38, coordinateRow77, coordinateRow81, coordinateRow40, coordinateRow72, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 35 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex35 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow29, coordinateRow50, coordinateRow63, coordinateRow82, coordinateRow64, coordinateRow46, coordinateRow42],
       ![coordinateRow83, coordinateRow36, coordinateRow56, coordinateRow57, coordinateRow66, coordinateRow84, coordinateRow85, ![(mkRat (-1310) 3), (mkRat (-1310) 3), (mkRat (-3310) 3), 230, (mkRat (-1310) 3), 230, (mkRat (-1310) 3), (mkRat 2690 3), 230], coordinateRow86], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 36 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex36 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow29, coordinateRow50, coordinateRow63, coordinateRow82, coordinateRow64, coordinateRow67, coordinateRow42],
       ![coordinateRow83, coordinateRow36, coordinateRow56, coordinateRow57, coordinateRow66, coordinateRow84, coordinateRow68, ![(mkRat 2489 6), (mkRat 2489 6), (mkRat 6289 6), (mkRat (-437) 2), (mkRat 2489 6), (mkRat (-437) 2), (mkRat 2489 6), (mkRat (-5111) 6), (mkRat (-437) 2)], coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 37 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex37 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow29, coordinateRow50, coordinateRow63, coordinateRow82, coordinateRow87, coordinateRow64, coordinateRow46],
       ![coordinateRow83, coordinateRow36, coordinateRow56, coordinateRow57, coordinateRow66, coordinateRow88, coordinateRow89, coordinateRow85, coordinateRow73], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 38 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex38 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow29, coordinateRow50, coordinateRow63, coordinateRow55, coordinateRow82, coordinateRow87, coordinateRow46],
       ![coordinateRow83, coordinateRow36, coordinateRow56, coordinateRow57, coordinateRow90, coordinateRow91, coordinateRow88, coordinateRow89, ![(mkRat 1310 3), (mkRat 1310 3), (mkRat 1310 3), (mkRat 1310 3), (mkRat 1310 3), -230, -230, -230, -230]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 39 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex39 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow29, coordinateRow50, coordinateRow63, coordinateRow55, coordinateRow82, coordinateRow46, coordinateRow42],
       ![coordinateRow83, coordinateRow36, coordinateRow56, coordinateRow57, coordinateRow90, coordinateRow91, coordinateRow84, coordinateRow58, coordinateRow86], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 40 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex40 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow29, coordinateRow50, coordinateRow82, coordinateRow64, coordinateRow46, coordinateRow34, coordinateRow42],
       ![coordinateRow83, coordinateRow36, coordinateRow56, coordinateRow60, coordinateRow84, coordinateRow18, ![0, 0, 0, (mkRat 2000 3), (mkRat (-2000) 3), 0, (mkRat (-2000) 3), (mkRat 2000 3), 0], coordinateRow61, ![0, 0, (mkRat (-2500) 3), 0, (mkRat 2500 3), 0, (mkRat 2500 3), (mkRat (-2500) 3), 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 41 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex41 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow29, coordinateRow50, coordinateRow82, coordinateRow64, coordinateRow34, coordinateRow67, coordinateRow42],
       ![coordinateRow83, coordinateRow36, coordinateRow56, coordinateRow60, coordinateRow84, coordinateRow68, coordinateRow61, ![0, 0, 0, (mkRat (-1900) 3), (mkRat 1900 3), 0, (mkRat 1900 3), (mkRat (-1900) 3), 0], coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 42 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex42 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow29, coordinateRow50, coordinateRow82, coordinateRow87, coordinateRow64, coordinateRow46, coordinateRow34],
       ![coordinateRow83, coordinateRow36, coordinateRow56, coordinateRow60, ![0, 0, (mkRat (-1400) 3), (mkRat (-1400) 3), 0, 0, (mkRat 1400 3), 0, 0], ![0, 0, 300, 0, -300, 0, -300, 300, 0], coordinateRow18, coordinateRow73, coordinateRow61], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 43 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex43 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow29, coordinateRow82, coordinateRow30, coordinateRow64, coordinateRow46, coordinateRow34, coordinateRow42],
       ![coordinateRow83, coordinateRow36, coordinateRow37, coordinateRow84, coordinateRow47, coordinateRow18, ![(mkRat (-1310) 3), (mkRat (-3310) 3), (mkRat (-1310) 3), 230, (mkRat (-1310) 3), 230, (mkRat (-1310) 3), (mkRat 2690 3), 230], coordinateRow40, ![(mkRat 3275 6), (mkRat 8275 6), (mkRat (-575) 2), (mkRat 3275 6), (mkRat 3275 6), (mkRat (-575) 2), (mkRat 3275 6), (mkRat (-6725) 6), (mkRat (-575) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 44 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex44 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow29, coordinateRow82, coordinateRow30, coordinateRow64, coordinateRow34, coordinateRow67, coordinateRow42],
       ![coordinateRow83, coordinateRow36, coordinateRow37, coordinateRow84, coordinateRow47, coordinateRow70, coordinateRow40, ![(mkRat 2489 6), (mkRat 6289 6), (mkRat 2489 6), (mkRat (-437) 2), (mkRat 2489 6), (mkRat (-437) 2), (mkRat 2489 6), (mkRat (-5111) 6), (mkRat (-437) 2)], coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 45 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex45 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow29, coordinateRow82, coordinateRow30, coordinateRow43, coordinateRow34, coordinateRow67, coordinateRow42],
       ![coordinateRow83, coordinateRow36, coordinateRow37, coordinateRow84, coordinateRow38, coordinateRow71, coordinateRow40, coordinateRow92, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 46 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex46 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow29, coordinateRow82, coordinateRow87, coordinateRow30, coordinateRow64, coordinateRow46, coordinateRow34],
       ![coordinateRow83, coordinateRow36, coordinateRow37, ![(mkRat 917 3), (mkRat 2317 3), -161, -161, -161, -161, (mkRat 917 3), -161, -161], ![(mkRat (-393) 2), (mkRat (-993) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat 207 2)], coordinateRow47, coordinateRow18, coordinateRow73, coordinateRow40], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 47 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex47 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow29, coordinateRow50, coordinateRow87, coordinateRow30, coordinateRow64, coordinateRow46, coordinateRow34],
       ![coordinateRow83, coordinateRow36, coordinateRow51, coordinateRow52, ![0, 0, 0, -300, -300, 0, 0, 300, 0], coordinateRow54, coordinateRow18, coordinateRow73, coordinateRow53], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 48 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex48 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow82, coordinateRow30, coordinateRow64, coordinateRow46, coordinateRow74, coordinateRow34, coordinateRow42],
       ![coordinateRow83, coordinateRow75, coordinateRow84, coordinateRow78, coordinateRow18, ![230, (mkRat (-1310) 3), (mkRat (-1310) 3), 230, (mkRat (-1310) 3), (mkRat (-1310) 3), (mkRat (-1310) 3), (mkRat 2690 3), 230], coordinateRow77, coordinateRow40, ![(mkRat (-575) 2), (mkRat 3275 6), (mkRat (-575) 2), (mkRat 3275 6), (mkRat 3275 6), (mkRat 3275 6), (mkRat 3275 6), (mkRat (-6725) 6), (mkRat (-575) 2)]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 49 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex49 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow82, coordinateRow30, coordinateRow64, coordinateRow74, coordinateRow34, coordinateRow67, coordinateRow42],
       ![coordinateRow83, coordinateRow75, coordinateRow84, coordinateRow78, coordinateRow80, coordinateRow77, coordinateRow40, ![(mkRat (-437) 2), (mkRat 2489 6), (mkRat 2489 6), (mkRat (-437) 2), (mkRat 2489 6), (mkRat 2489 6), (mkRat 2489 6), (mkRat (-5111) 6), (mkRat (-437) 2)], coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 50 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex50 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow82, coordinateRow30, coordinateRow74, coordinateRow43, coordinateRow34, coordinateRow67, coordinateRow42],
       ![coordinateRow83, coordinateRow75, coordinateRow84, coordinateRow38, coordinateRow77, coordinateRow81, coordinateRow40, coordinateRow92, coordinateRow45], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 51 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex51 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow26, coordinateRow27, coordinateRow82, coordinateRow87, coordinateRow30, coordinateRow64, coordinateRow46, coordinateRow74, coordinateRow34],
       ![coordinateRow83, coordinateRow75, ![-161, (mkRat 917 3), -161, -161, -161, (mkRat 917 3), (mkRat 917 3), -161, -161], ![(mkRat 207 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat 207 2)], coordinateRow78, coordinateRow18, coordinateRow73, coordinateRow77, coordinateRow40], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 52 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex52 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow103, coordinateRow104, coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow110, coordinateRow111],
       ![coordinateRow112, coordinateRow113, coordinateRow114, coordinateRow115, coordinateRow116, ![0, 0, (mkRat 1600 13), 0, (mkRat 1600 13), 0, (mkRat (-1600) 13), 0, 0], coordinateRow117, coordinateRow118, ![0, 0, (mkRat (-3400) 13), (mkRat (-3400) 13), 0, 0, (mkRat 3400 13), 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 53 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex53 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow103, coordinateRow104, coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow109, coordinateRow110, coordinateRow119, coordinateRow111],
       ![coordinateRow112, coordinateRow113, coordinateRow114, coordinateRow115, ![0, 0, 0, (mkRat 1200 13), (mkRat 1200 13), 0, (mkRat (-1200) 13), 0, 0], coordinateRow117, coordinateRow118, ![0, 0, (mkRat (-3000) 13), 0, (mkRat (-3000) 13), 0, (mkRat 3000 13), 0, 0], coordinateRow120], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 54 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex54 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow103, coordinateRow104, coordinateRow105, coordinateRow106, coordinateRow109, ![(mkRat 9 200), (mkRat 9 200), (mkRat 17 200), (mkRat 17 200), (mkRat 17 200), (mkRat 13 100), (mkRat 7 40), (mkRat 7 40), (mkRat 7 40)], coordinateRow110, coordinateRow119, coordinateRow111],
       ![coordinateRow112, coordinateRow113, coordinateRow114, ![(mkRat 524 13), (mkRat 524 13), (mkRat 524 13), (mkRat 524 13), (mkRat 524 13), (mkRat (-276) 13), (mkRat (-276) 13), (mkRat (-276) 13), (mkRat (-276) 13)], coordinateRow117, ![0, 0, 0, -200, -200, 0, 200, 0, 0], coordinateRow118, ![0, 0, (mkRat (-3000) 13), (mkRat 3000 13), 0, 0, 0, 0, 0], coordinateRow120], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 55 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex55 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow103, coordinateRow104, coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow108, coordinateRow109, ![(mkRat 83 2000), (mkRat 83 2000), (mkRat 179 2000), (mkRat 179 2000), (mkRat 179 2000), (mkRat 131 1000), (mkRat 69 400), (mkRat 69 400), (mkRat 69 400)], coordinateRow121],
       ![coordinateRow122, coordinateRow113, ![(mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat (-759) 13), (mkRat 1441 13), (mkRat 1441 13), (mkRat (-759) 13)], coordinateRow115, coordinateRow116, coordinateRow123, coordinateRow117, ![0, 0, (mkRat 2000 13), (mkRat 2000 13), 0, 0, 0, (mkRat (-2000) 13), 0], ![0, 0, 0, 0, 0, 0, (mkRat (-3000) 13), (mkRat 3000 13), 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 56 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex56 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow103, coordinateRow104, coordinateRow105, coordinateRow106, coordinateRow107, coordinateRow108, coordinateRow109, coordinateRow110, coordinateRow121],
       ![coordinateRow122, coordinateRow113, coordinateRow114, coordinateRow115, coordinateRow116, coordinateRow123, coordinateRow117, ![0, 0, (mkRat (-3200) 13), (mkRat (-3200) 13), 0, 0, 0, (mkRat 3200 13), 0], ![0, 0, (mkRat 3000 13), (mkRat 3000 13), 0, 0, (mkRat (-3000) 13), 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 57 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex57 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow129, coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow133],
       ![coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow138, coordinateRow139, coordinateRow140, coordinateRow141, coordinateRow142], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 58 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex58 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow129, coordinateRow130, coordinateRow131, coordinateRow143, coordinateRow133],
       ![coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow138, coordinateRow139, coordinateRow144, coordinateRow145, coordinateRow146], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 59 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex59 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow129, coordinateRow130, coordinateRow147, coordinateRow132, coordinateRow133],
       ![coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow138, coordinateRow148, coordinateRow149, coordinateRow150, coordinateRow142], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 60 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex60 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow129, coordinateRow151, coordinateRow131, coordinateRow132, coordinateRow133],
       ![coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow152, coordinateRow153, coordinateRow154, coordinateRow141, coordinateRow142], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 61 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex61 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow129, coordinateRow151, coordinateRow131, coordinateRow143, coordinateRow133],
       ![coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow152, coordinateRow153, coordinateRow155, coordinateRow145, coordinateRow146], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 62 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex62 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow129, coordinateRow151, coordinateRow156, coordinateRow143, coordinateRow133],
       ![coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow137, coordinateRow152, ![-300, 300, 0, 0, 0, 0, 0, 0, 0], coordinateRow157, coordinateRow154, coordinateRow146], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 63 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex63 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow158, coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow133],
       ![coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow88, coordinateRow159, coordinateRow160, coordinateRow140, coordinateRow141, coordinateRow142], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 64 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex64 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow158, coordinateRow130, coordinateRow131, coordinateRow143, coordinateRow133],
       ![coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow88, coordinateRow159, coordinateRow160, coordinateRow144, coordinateRow145, coordinateRow146], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 65 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex65 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow158, coordinateRow130, coordinateRow147, coordinateRow132, coordinateRow133],
       ![coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow88, coordinateRow159, ![(mkRat 434 3), (mkRat 434 3), -322, (mkRat 434 3), (mkRat (-2366) 3), -322, (mkRat 1834 3), (mkRat 434 3), (mkRat 434 3)], coordinateRow149, coordinateRow150, coordinateRow142], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 66 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex66 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow128, coordinateRow158, ![(mkRat 23 600), (mkRat 23 600), (mkRat 23 200), (mkRat 23 200), (mkRat 7 60), (mkRat 7 60), (mkRat 23 150), (mkRat 23 150), (mkRat 23 150)], coordinateRow147, coordinateRow132, coordinateRow133],
       ![coordinateRow134, coordinateRow135, coordinateRow136, coordinateRow88, ![0, 0, (mkRat (-1600) 3), (mkRat 1600 3), 0, 0, 0, 0, 0], ![-186, -186, 414, -186, 1014, 414, -786, -186, -186], ![0, 0, 0, 0, 0, 0, 0, (mkRat (-1600) 3), (mkRat 1600 3)], coordinateRow150, coordinateRow142], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex67 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow161, coordinateRow129, coordinateRow130, coordinateRow131, coordinateRow132, coordinateRow133],
       ![coordinateRow134, coordinateRow135, coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow165, ![(mkRat 1441 6), (mkRat 1441 6), (mkRat (-253) 2), (mkRat 1441 6), (mkRat (-253) 2), (mkRat (-253) 2), (mkRat 1441 6), (mkRat 1441 6), (mkRat (-2959) 6)], coordinateRow141, coordinateRow142], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow161, coordinateRow129, coordinateRow130, coordinateRow131, coordinateRow143, coordinateRow133],
       ![coordinateRow134, coordinateRow135, coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow165, ![(mkRat (-1441) 6), (mkRat 2959 6), (mkRat 253 2), (mkRat 253 2), (mkRat 2959 6), (mkRat 253 2), (mkRat (-1441) 6), (mkRat (-1441) 6), (mkRat (-1441) 6)], coordinateRow145, coordinateRow146], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow161, coordinateRow129, coordinateRow130, coordinateRow147, coordinateRow132, coordinateRow133],
       ![coordinateRow134, coordinateRow135, coordinateRow162, coordinateRow163, coordinateRow164, coordinateRow148, ![(mkRat (-1048) 3), (mkRat (-1048) 3), 184, (mkRat (-1048) 3), 184, 184, (mkRat (-1048) 3), (mkRat (-1048) 3), (mkRat 2152 3)], ![(mkRat (-1703) 6), (mkRat 3497 6), (mkRat 299 2), (mkRat 299 2), (mkRat 3497 6), (mkRat 299 2), (mkRat (-1703) 6), (mkRat (-1703) 6), (mkRat (-1703) 6)], coordinateRow142], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow161, coordinateRow129, coordinateRow151, coordinateRow131, coordinateRow132, coordinateRow133],
       ![coordinateRow134, coordinateRow135, coordinateRow162, coordinateRow163, coordinateRow152, coordinateRow166, coordinateRow154, coordinateRow141, coordinateRow142], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow161, coordinateRow129, coordinateRow151, coordinateRow131, coordinateRow143, coordinateRow133],
       ![coordinateRow134, coordinateRow135, coordinateRow162, coordinateRow163, coordinateRow152, coordinateRow166, coordinateRow155, coordinateRow145, coordinateRow146], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow161, coordinateRow129, coordinateRow151, coordinateRow156, coordinateRow143, coordinateRow133],
       ![coordinateRow134, coordinateRow135, coordinateRow162, coordinateRow163, coordinateRow152, ![(mkRat (-393) 2), (mkRat 807 2), (mkRat 207 2), (mkRat 207 2), (mkRat 807 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat (-393) 2)], coordinateRow157, coordinateRow154, coordinateRow146], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex73 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow161, coordinateRow167, coordinateRow129, coordinateRow130, coordinateRow147, coordinateRow133],
       ![coordinateRow134, coordinateRow135, coordinateRow162, coordinateRow168, coordinateRow169, coordinateRow164, coordinateRow148, ![(mkRat (-2096) 3), 368, 368, (mkRat (-496) 3), (mkRat 2704 3), 368, (mkRat (-2096) 3), (mkRat (-2096) 3), 368], coordinateRow142], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow161, coordinateRow167, coordinateRow129, coordinateRow130, coordinateRow143, coordinateRow133],
       ![coordinateRow134, coordinateRow135, coordinateRow162, coordinateRow168, coordinateRow169, coordinateRow164, ![(mkRat (-1834) 3), 322, (mkRat (-434) 3), 322, (mkRat 2366 3), 322, (mkRat (-1834) 3), (mkRat (-1834) 3), 322], coordinateRow145, coordinateRow146], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow161, coordinateRow167, coordinateRow129, coordinateRow156, coordinateRow143, coordinateRow133],
       ![coordinateRow134, coordinateRow135, coordinateRow162, coordinateRow168, coordinateRow169, ![-262, 538, 138, 138, 538, 138, -262, -662, 138], coordinateRow157, coordinateRow154, coordinateRow146], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow125, coordinateRow126, coordinateRow127, coordinateRow161, coordinateRow167, ![(mkRat 3 80), (mkRat 3 80), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 23 200), (mkRat 31 200), (mkRat 31 200), (mkRat 31 200)], coordinateRow156, coordinateRow143, coordinateRow133],
       ![coordinateRow134, coordinateRow135, coordinateRow162, coordinateRow168, coordinateRow13, coordinateRow170, ![(mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2)], coordinateRow154, coordinateRow146], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex77 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow176, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow182, coordinateRow183, coordinateRow184],
       ![coordinateRow185, coordinateRow186, coordinateRow187, coordinateRow188, coordinateRow189, coordinateRow190, ![(mkRat (-1703) 20), (mkRat 897 20), (mkRat (-4303) 20), (mkRat 897 20), (mkRat (-1703) 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20)], ![150, -150, 0, -150, 150, 0, 0, 0, 0], coordinateRow191], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex78 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow176, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow182, coordinateRow192, coordinateRow184],
       ![coordinateRow185, coordinateRow186, coordinateRow187, coordinateRow188, coordinateRow189, coordinateRow190, ![(mkRat 897 20), (mkRat (-1703) 20), (mkRat (-4303) 20), (mkRat (-1703) 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20), (mkRat 897 20)], ![-160, 160, 0, 160, -160, 0, 0, 0, 0], coordinateRow193], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex79 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow176, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow194, coordinateRow183, coordinateRow184],
       ![coordinateRow185, coordinateRow186, coordinateRow187, coordinateRow188, coordinateRow189, coordinateRow195, coordinateRow196, ![(mkRat 207 4), (mkRat (-393) 4), (mkRat (-993) 4), (mkRat (-393) 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4), (mkRat 207 4)], coordinateRow191], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex80 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow176, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow194, coordinateRow197, coordinateRow184],
       ![coordinateRow185, coordinateRow186, coordinateRow187, coordinateRow188, coordinateRow198, coordinateRow195, coordinateRow196, coordinateRow199, coordinateRow200], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex81 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow176, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow197, coordinateRow192, coordinateRow184],
       ![coordinateRow185, coordinateRow186, coordinateRow187, coordinateRow188, coordinateRow198, coordinateRow190, coordinateRow199, coordinateRow201, coordinateRow193], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex82 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow176, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow181, coordinateRow202, coordinateRow203, coordinateRow194, coordinateRow197],
       ![coordinateRow185, coordinateRow186, coordinateRow204, coordinateRow188, coordinateRow195, ![-130, 130, 0, 0, 0, 0, 130, -130, 0], coordinateRow205, coordinateRow206, coordinateRow207], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex83 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow176, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow181, coordinateRow202, coordinateRow194, coordinateRow197, coordinateRow184],
       ![coordinateRow185, coordinateRow186, coordinateRow204, coordinateRow188, coordinateRow195, coordinateRow208, coordinateRow196, coordinateRow207, coordinateRow200], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex84 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow176, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow181, coordinateRow202, coordinateRow197, coordinateRow192, coordinateRow184],
       ![coordinateRow185, coordinateRow186, coordinateRow204, coordinateRow188, coordinateRow190, coordinateRow208, coordinateRow207, coordinateRow201, coordinateRow193], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex85 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow176, coordinateRow177, coordinateRow178, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow203, coordinateRow194, coordinateRow197],
       ![coordinateRow185, coordinateRow186, ![-100, 0, -100, 0, 0, 0, 100, 0, 0], coordinateRow188, ![70, -70, 0, 0, 0, 0, -70, 70, 0], coordinateRow195, coordinateRow205, coordinateRow206, coordinateRow209], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex86 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow176, coordinateRow177, coordinateRow179, coordinateRow210, coordinateRow181, coordinateRow202, coordinateRow203, coordinateRow194, coordinateRow197],
       ![coordinateRow185, coordinateRow211, coordinateRow188, coordinateRow212, coordinateRow195, ![-130, 0, -130, 0, 0, 0, 130, 0, 0], coordinateRow205, coordinateRow206, coordinateRow207], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 87 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex87 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow176, coordinateRow177, coordinateRow179, coordinateRow210, coordinateRow181, coordinateRow202, coordinateRow194, coordinateRow197, coordinateRow184],
       ![coordinateRow185, coordinateRow211, coordinateRow188, coordinateRow212, coordinateRow195, coordinateRow213, coordinateRow196, coordinateRow207, coordinateRow200], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 88 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex88 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow176, coordinateRow177, coordinateRow179, coordinateRow210, coordinateRow181, coordinateRow202, coordinateRow197, coordinateRow192, coordinateRow184],
       ![coordinateRow185, coordinateRow211, coordinateRow188, coordinateRow212, coordinateRow190, coordinateRow213, coordinateRow207, coordinateRow201, coordinateRow193], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 89 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex89 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow176, coordinateRow177, coordinateRow179, coordinateRow210, ![(mkRat 11 200), (mkRat 11 200), (mkRat 1 10), (mkRat 1 10), (mkRat 1 10), (mkRat 1 10), (mkRat 29 200), (mkRat 29 200), (mkRat 1 5)], coordinateRow181, coordinateRow203, coordinateRow194, coordinateRow214],
       ![coordinateRow215, coordinateRow211, coordinateRow188, ![-70, 70, 0, 0, 0, 0, 0, 0, 0], ![100, 0, 100, 0, 0, 0, 0, -100, 0], coordinateRow195, coordinateRow216, coordinateRow206, ![0, 0, 0, 0, 0, 0, -130, 130, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 90 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex90 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow176, coordinateRow177, coordinateRow179, coordinateRow210, coordinateRow181, coordinateRow203, coordinateRow194, coordinateRow197, coordinateRow214],
       ![coordinateRow215, coordinateRow211, coordinateRow188, coordinateRow212, coordinateRow195, coordinateRow216, coordinateRow206, ![-100, 0, -100, 0, 0, 0, 0, 100, 0], coordinateRow217], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 91 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex91 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow176, coordinateRow177, coordinateRow179, coordinateRow180, coordinateRow181, coordinateRow203, coordinateRow194, coordinateRow197, coordinateRow214],
       ![coordinateRow215, coordinateRow186, coordinateRow188, ![0, -70, -70, 0, 0, 0, 0, 70, 0], coordinateRow195, coordinateRow216, coordinateRow206, coordinateRow209, coordinateRow217], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 92 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex92 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow222, coordinateRow223, coordinateRow224, coordinateRow225, coordinateRow226, coordinateRow227, coordinateRow228, coordinateRow229, coordinateRow230],
       ![coordinateRow231, coordinateRow11, coordinateRow232, coordinateRow233, coordinateRow234, coordinateRow235, ![(mkRat 262 9), (mkRat 662 9), (mkRat (-46) 3), (mkRat 262 9), (mkRat (-46) 3), (mkRat 262 9), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3)], coordinateRow236, coordinateRow237], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 93 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex93 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow222, coordinateRow223, coordinateRow224, coordinateRow225, coordinateRow226, coordinateRow227, coordinateRow228, coordinateRow238, coordinateRow230],
       ![coordinateRow231, coordinateRow11, coordinateRow232, coordinateRow233, coordinateRow234, coordinateRow235, ![(mkRat 262 9), (mkRat 262 9), (mkRat 262 9), (mkRat 262 9), (mkRat 262 9), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3), (mkRat (-46) 3)], coordinateRow239, coordinateRow240], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 94 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex94 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow222, coordinateRow223, coordinateRow224, coordinateRow225, coordinateRow226, coordinateRow227, ![(mkRat 47 880), (mkRat 47 880), (mkRat 131 2200), (mkRat 131 2200), (mkRat 131 1100), (mkRat 131 1100), (mkRat 393 2200), (mkRat 393 2200), (mkRat 393 2200)], coordinateRow229, coordinateRow230],
       ![coordinateRow231, coordinateRow11, coordinateRow232, coordinateRow233, ![0, 0, (mkRat (-4000) 27), (mkRat 4000 27), 0, 0, 0, 0, 0], coordinateRow235, ![(mkRat (-2882) 27), (mkRat (-7282) 27), (mkRat 506 9), (mkRat (-2882) 27), (mkRat 506 9), (mkRat (-2882) 27), (mkRat 506 9), (mkRat 506 9), (mkRat 506 9)], ![(mkRat 1048 27), (mkRat 1048 27), (mkRat 1048 27), (mkRat 1048 27), (mkRat 1048 27), (mkRat (-184) 9), (mkRat (-184) 9), (mkRat (-184) 9), (mkRat (-184) 9)], coordinateRow237], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 95 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex95 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow222, coordinateRow223, coordinateRow224, coordinateRow225, coordinateRow227, coordinateRow241, coordinateRow228, coordinateRow229, coordinateRow230],
       ![coordinateRow231, coordinateRow242, coordinateRow232, coordinateRow233, coordinateRow235, coordinateRow243, coordinateRow244, coordinateRow236, coordinateRow237], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 96 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex96 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow222, coordinateRow223, coordinateRow224, coordinateRow225, coordinateRow227, coordinateRow241, coordinateRow228, coordinateRow238, coordinateRow230],
       ![coordinateRow231, coordinateRow242, coordinateRow232, coordinateRow233, coordinateRow235, coordinateRow243, ![0, (mkRat (-400) 9), 0, (mkRat 400 9), (mkRat 400 9), (mkRat (-400) 9), 0, 0, 0], coordinateRow239, coordinateRow240], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 97 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex97 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow222, coordinateRow223, coordinateRow224, coordinateRow225, coordinateRow227, coordinateRow241, coordinateRow245, coordinateRow238, coordinateRow230],
       ![coordinateRow231, coordinateRow242, coordinateRow232, coordinateRow233, coordinateRow235, coordinateRow246, ![0, (mkRat 2200 27), 0, (mkRat (-2200) 27), (mkRat (-2200) 27), (mkRat 2200 27), 0, 0, 0], coordinateRow247, coordinateRow240], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 98 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex98 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow222, coordinateRow248, coordinateRow224, coordinateRow225, coordinateRow227, coordinateRow241, coordinateRow228, coordinateRow229, coordinateRow230],
       ![coordinateRow249, coordinateRow250, coordinateRow232, coordinateRow233, coordinateRow235, coordinateRow251, coordinateRow244, ![0, 0, (mkRat 1600 27), 0, (mkRat 1600 27), 0, (mkRat (-1600) 27), 0, 0], ![0, (mkRat (-1000) 9), 0, 0, (mkRat (-1000) 9), 0, (mkRat 1000 9), 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 99 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex99 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow222, coordinateRow248, coordinateRow224, coordinateRow225, coordinateRow227, coordinateRow241, coordinateRow228, coordinateRow238, coordinateRow230],
       ![coordinateRow249, coordinateRow250, coordinateRow232, coordinateRow233, coordinateRow235, coordinateRow251, ![0, 0, 0, (mkRat 400 9), (mkRat 400 9), 0, (mkRat (-400) 9), 0, 0], ![0, 0, (mkRat (-2600) 27), 0, (mkRat (-2600) 27), 0, (mkRat 2600 27), 0, 0], coordinateRow240], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 100 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex100 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow222, coordinateRow248, coordinateRow224, coordinateRow225, coordinateRow227, coordinateRow241, coordinateRow245, coordinateRow238, coordinateRow230],
       ![coordinateRow249, coordinateRow250, coordinateRow232, coordinateRow233, coordinateRow235, coordinateRow246, ![0, 0, 0, (mkRat (-2200) 27), (mkRat (-2200) 27), 0, (mkRat 2200 27), 0, 0], coordinateRow247, coordinateRow240], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 101 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex101 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow222, coordinateRow248, coordinateRow224, coordinateRow225, coordinateRow227, coordinateRow241, coordinateRow228, coordinateRow229, coordinateRow252],
       ![coordinateRow249, coordinateRow253, coordinateRow232, coordinateRow233, ![(mkRat (-2200) 27), 0, 0, 0, (mkRat (-2200) 27), 0, (mkRat 2200 27), 0, 0], coordinateRow251, coordinateRow244, coordinateRow254, ![0, (mkRat 2000 27), 0, 0, (mkRat 2000 27), 0, (mkRat (-2000) 27), 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 102 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex102 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow222, coordinateRow248, coordinateRow224, coordinateRow225, coordinateRow241, coordinateRow228, coordinateRow229, coordinateRow252, coordinateRow255],
       ![coordinateRow249, coordinateRow253, coordinateRow232, ![(mkRat (-800) 9), 0, 0, 0, (mkRat (-800) 9), 0, 0, (mkRat 800 9), 0], coordinateRow251, coordinateRow244, coordinateRow254, coordinateRow256, ![(mkRat 2200 27), 0, 0, 0, (mkRat 2200 27), 0, (mkRat (-2200) 27), 0, 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 103 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex103 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow222, coordinateRow248, coordinateRow224, coordinateRow241, coordinateRow228, coordinateRow229, ![(mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 23 400), (mkRat 101 800), (mkRat 101 800), (mkRat 69 400), (mkRat 69 400), (mkRat 69 400)], coordinateRow252, coordinateRow255],
       ![![(mkRat (-299) 9), (mkRat (-299) 9), (mkRat (-299) 9), (mkRat (-299) 9), (mkRat (-299) 9), (mkRat (-299) 9), (mkRat 1703 27), (mkRat 1703 27), (mkRat (-299) 9)], coordinateRow253, coordinateRow232, coordinateRow251, coordinateRow244, coordinateRow254, ![(mkRat 800 9), 0, 0, 0, (mkRat 800 9), 0, 0, (mkRat (-800) 9), 0], coordinateRow256, ![0, 0, 0, 0, 0, 0, (mkRat (-2200) 27), (mkRat 2200 27), 0]], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 104 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex104 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow258, coordinateRow259, coordinateRow260, coordinateRow261, coordinateRow262, coordinateRow263, coordinateRow264, coordinateRow265, coordinateRow266],
       ![coordinateRow267, coordinateRow11, coordinateRow268, coordinateRow269, coordinateRow270, coordinateRow271, coordinateRow272, coordinateRow273, coordinateRow274], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 105 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex105 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow258, coordinateRow259, coordinateRow260, coordinateRow261, coordinateRow262, coordinateRow263, coordinateRow265, coordinateRow275, coordinateRow266],
       ![coordinateRow267, coordinateRow11, coordinateRow268, coordinateRow269, coordinateRow270, coordinateRow276, coordinateRow273, coordinateRow277, coordinateRow278], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 106 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex106 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow258, coordinateRow259, coordinateRow260, coordinateRow261, coordinateRow262, coordinateRow263, coordinateRow264, coordinateRow265, coordinateRow279],
       ![coordinateRow267, coordinateRow11, coordinateRow268, coordinateRow269, coordinateRow280, coordinateRow271, coordinateRow23, coordinateRow281, coordinateRow282], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 107 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex107 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow258, coordinateRow259, coordinateRow260, coordinateRow261, coordinateRow263, coordinateRow264, coordinateRow283, coordinateRow265, coordinateRow279],
       ![coordinateRow267, coordinateRow11, coordinateRow268, coordinateRow284, coordinateRow271, coordinateRow23, coordinateRow285, coordinateRow281, coordinateRow286], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 108 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex108 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow258, coordinateRow259, coordinateRow260, coordinateRow261, coordinateRow262, coordinateRow263, coordinateRow287, coordinateRow288, coordinateRow266],
       ![coordinateRow267, coordinateRow11, coordinateRow289, coordinateRow269, coordinateRow270, coordinateRow276, ![(mkRat 345 2), (mkRat (-655) 2), (mkRat (-1655) 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2)], ![0, (mkRat (-1700) 3), (mkRat 1700 3), 0, (mkRat 1700 3), (mkRat (-1700) 3), 0, 0, 0], coordinateRow290], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 109 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex109 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow258, coordinateRow259, coordinateRow260, coordinateRow261, coordinateRow262, coordinateRow263, coordinateRow287, coordinateRow275, coordinateRow266],
       ![coordinateRow267, coordinateRow11, coordinateRow289, coordinateRow269, coordinateRow270, coordinateRow276, ![(mkRat 345 2), (mkRat (-1655) 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat (-655) 2), (mkRat 345 2), (mkRat 345 2), (mkRat 345 2)], ![0, (mkRat 1900 3), (mkRat (-1900) 3), 0, (mkRat (-1900) 3), (mkRat 1900 3), 0, 0, 0], coordinateRow278], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 110 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex110 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow258, coordinateRow259, coordinateRow260, coordinateRow261, coordinateRow262, coordinateRow263, coordinateRow264, coordinateRow288, coordinateRow266],
       ![coordinateRow267, coordinateRow11, coordinateRow289, coordinateRow269, coordinateRow270, coordinateRow271, coordinateRow272, ![(mkRat 391 2), (mkRat (-5627) 6), (mkRat (-2227) 6), (mkRat 391 2), (mkRat 391 2), (mkRat (-2227) 6), (mkRat 391 2), (mkRat 391 2), (mkRat 391 2)], coordinateRow290], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 111 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex111 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow258, coordinateRow259, coordinateRow260, coordinateRow291, coordinateRow263, coordinateRow264, coordinateRow283, coordinateRow265, coordinateRow279],
       ![coordinateRow267, coordinateRow292, coordinateRow268, coordinateRow293, coordinateRow271, coordinateRow23, coordinateRow294, coordinateRow281, coordinateRow286], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 112 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex112 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow258, coordinateRow259, coordinateRow261, coordinateRow262, coordinateRow295, coordinateRow263, coordinateRow264, coordinateRow265, coordinateRow266],
       ![coordinateRow296, coordinateRow11, coordinateRow269, coordinateRow270, coordinateRow297, coordinateRow271, coordinateRow272, coordinateRow298, coordinateRow274], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 113 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex113 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow258, coordinateRow259, coordinateRow261, coordinateRow262, coordinateRow295, coordinateRow263, coordinateRow265, coordinateRow275, coordinateRow266],
       ![coordinateRow296, coordinateRow11, coordinateRow269, coordinateRow270, coordinateRow297, coordinateRow276, coordinateRow298, coordinateRow277, coordinateRow278], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 114 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex114 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow258, coordinateRow259, coordinateRow261, coordinateRow262, coordinateRow295, coordinateRow263, coordinateRow264, coordinateRow265, coordinateRow279],
       ![coordinateRow296, coordinateRow11, coordinateRow269, coordinateRow280, coordinateRow297, coordinateRow271, coordinateRow23, coordinateRow299, coordinateRow282], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 115 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex115 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow258, coordinateRow259, coordinateRow261, coordinateRow295, coordinateRow263, coordinateRow264, coordinateRow283, coordinateRow265, coordinateRow279],
       ![coordinateRow296, coordinateRow11, coordinateRow284, coordinateRow297, coordinateRow271, coordinateRow23, coordinateRow285, coordinateRow299, coordinateRow286], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 116 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex116 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow258, coordinateRow259, coordinateRow261, coordinateRow295, coordinateRow263, coordinateRow264, coordinateRow283, coordinateRow279, coordinateRow300],
       ![coordinateRow296, coordinateRow11, coordinateRow284, coordinateRow135, coordinateRow271, coordinateRow23, ![(mkRat (-391) 2), (mkRat 2227 6), (mkRat 2227 6), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6), (mkRat (-4573) 6), (mkRat 2227 6)], coordinateRow286, coordinateRow301], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 117 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex117 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow258, coordinateRow259, coordinateRow261, coordinateRow262, coordinateRow295, coordinateRow263, coordinateRow264, coordinateRow279, coordinateRow300],
       ![coordinateRow296, coordinateRow11, ![-161, -161, -161, -161, -161, -161, (mkRat 917 3), -161, (mkRat 917 3)], ![(mkRat 207 2), (mkRat (-393) 2), (mkRat (-393) 2), (mkRat 207 2), (mkRat 207 2), (mkRat 207 2), (mkRat (-393) 2), (mkRat 807 2), (mkRat (-393) 2)], coordinateRow135, coordinateRow271, coordinateRow23, ![-138, 262, 262, -138, -138, -138, -138, -138, 262], coordinateRow301], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 118 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex118 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow258, coordinateRow259, coordinateRow295, coordinateRow291, coordinateRow263, coordinateRow264, coordinateRow283, coordinateRow265, coordinateRow279],
       ![coordinateRow296, coordinateRow292, coordinateRow297, coordinateRow293, coordinateRow271, coordinateRow23, coordinateRow294, coordinateRow299, coordinateRow286], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 119 in the 9-atom cover, part 55. -/
noncomputable def quadratureSimplex119 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow258, coordinateRow259, coordinateRow295, coordinateRow291, coordinateRow263, coordinateRow264, coordinateRow283, coordinateRow279, coordinateRow300],
       ![coordinateRow296, coordinateRow292, coordinateRow135, coordinateRow293, coordinateRow271, coordinateRow23, ![(mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat (-391) 2), (mkRat 2227 6), (mkRat (-391) 2), (mkRat 2227 6)], coordinateRow286, coordinateRow301], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 55, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(3, (mkRat 400 3))], [(10, (mkRat 500 3))], [(8, (mkRat 400 3))], [(12, 300)], [(5, (mkRat 1300 3))], [(9, 300)], [(4, 400)], [(13, (mkRat 1400 3))], [(1, 800)]]
/-- At leaf 1 of the 9-atom cover, part 55, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(3, (mkRat 400 3))], [(10, (mkRat 500 3))], [(8, (mkRat 400 3))], [(7, 300)], [(5, (mkRat 1300 3))], [(9, 300)], [(4, 400)], [(11, 800)], [(13, (mkRat 1900 3))]]
/-- At leaf 2 of the 9-atom cover, part 55, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(3, (mkRat 400 3))], [(10, (mkRat 500 3))], [(0, (mkRat 400 3))], [(5, (mkRat 1300 3))], [(9, 300)], [(12, 300)], [(4, 400)], [(7, (mkRat 1400 3))], [(1, 800)]]
/-- At leaf 3 of the 9-atom cover, part 55, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(6, (mkRat 400 3))], [(10, (mkRat 500 3))], [(8, (mkRat 400 3))], [(7, 300)], [(5, (mkRat 1300 3))], [(9, 300)], [(12, 400)], [(13, (mkRat 1100 3))], [(1, 600)]]
/-- At leaf 4 of the 9-atom cover, part 55, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(6, (mkRat 400 3))], [(10, (mkRat 500 3))], [(8, (mkRat 400 3))], [(7, 300)], [(5, (mkRat 1300 3))], [(9, 300)], [(4, 400)], [(11, 600)], [(13, (mkRat 1900 3))]]
/-- At leaf 5 of the 9-atom cover, part 55, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(6, (mkRat 400 3))], [(10, (mkRat 500 3))], [(8, (mkRat 400 3))], [(7, 300)], [(2, (mkRat 1300 3))], [(9, 300)], [(12, 400)], [(4, (mkRat 1100 3))], [(1, 600)]]
/-- At leaf 6 of the 9-atom cover, part 55, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(12, (mkRat 400 3))], [(8, (mkRat 500 3))], [(5, 300)], [(14, 300)], [(10, (mkRat 800 3))], [(15, (mkRat 8 3))], [(17, 3)], [(18, (mkRat 5 2))], [(6, (mkRat 1700 3))]]
/-- At leaf 7 of the 9-atom cover, part 55, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(12, (mkRat 400 3))], [(8, (mkRat 500 3))], [(5, 300)], [(14, 300)], [(10, (mkRat 800 3))], [(15, (mkRat 8 3))], [(4, 600)], [(18, (mkRat 23 12))], [(2, (mkRat 850 3))]]
/-- At leaf 8 of the 9-atom cover, part 55, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(12, (mkRat 400 3))], [(8, (mkRat 500 3))], [(5, 300)], [(14, 300)], [(10, (mkRat 800 3))], [(16, (mkRat 4 3))], [(18, (mkRat 5 4))], [(6, (mkRat 1700 3))], [(17, (mkRat 25 12))]]
/-- At leaf 9 of the 9-atom cover, part 55, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(12, (mkRat 400 3))], [(8, (mkRat 500 3))], [(5, 300)], [(14, 300)], [(10, (mkRat 800 3))], [(13, (mkRat 1600 3))], [(18, (mkRat 13 6))], [(6, (mkRat 1700 3))], [(4, (mkRat 2500 3))]]
/-- At leaf 10 of the 9-atom cover, part 55, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(12, (mkRat 400 3))], [(8, (mkRat 500 3))], [(5, 300)], [(14, 300)], [(17, (mkRat 4 3))], [(13, 500)], [(16, (mkRat 10 3))], [(6, (mkRat 1700 3))], [(15, (mkRat 25 6))]]
/-- At leaf 11 of the 9-atom cover, part 55, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(12, (mkRat 400 3))], [(8, (mkRat 500 3))], [(5, 300)], [(7, 300)], [(6, (mkRat 1300 3))], [(18, (mkRat 7 2))], [(13, 500)], [(10, (mkRat 2000 3))], [(1, (mkRat 2500 3))]]
/-- At leaf 12 of the 9-atom cover, part 55, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(12, (mkRat 400 3))], [(8, (mkRat 500 3))], [(5, 300)], [(7, 300)], [(17, (mkRat 13 6))], [(13, 500)], [(10, (mkRat 2000 3))], [(18, (mkRat 17 6))], [(15, (mkRat 25 6)), (17, (mkRat 25 6))]]
/-- At leaf 13 of the 9-atom cover, part 55, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(12, (mkRat 400 3))], [(8, (mkRat 500 3))], [(5, 300)], [(3, 300)], [(15, (mkRat 13 6))], [(10, (mkRat 800 3))], [(16, 600)], [(17, 500)], [(1, (mkRat 1700 3))]]
/-- At leaf 14 of the 9-atom cover, part 55, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(12, (mkRat 400 3))], [(8, (mkRat 500 3))], [(5, 300)], [(3, 300)], [(15, (mkRat 13 6))], [(10, (mkRat 800 3))], [(4, 600)], [(17, (mkRat 1150 3))], [(18, (mkRat 17 6))]]
/-- At leaf 15 of the 9-atom cover, part 55, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(12, (mkRat 400 3))], [(8, (mkRat 500 3))], [(5, 300)], [(3, 300)], [(2, (mkRat 1300 3))], [(10, (mkRat 800 3))], [(4, 600)], [(18, (mkRat 16 3))], [(1, (mkRat 2300 3))]]
/-- At leaf 16 of the 9-atom cover, part 55, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(12, (mkRat 400 3))], [(8, (mkRat 500 3))], [(5, 300)], [(3, 300)], [(15, (mkRat 13 6))], [(17, (mkRat 800 3))], [(13, 500)], [(16, (mkRat 2000 3))], [(1, (mkRat 1700 3))]]
/-- At leaf 17 of the 9-atom cover, part 55, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(12, (mkRat 400 3))], [(8, (mkRat 500 3))], [(5, 300)], [(7, 300)], [(6, (mkRat 1300 3))], [(18, (mkRat 7 2))], [(13, 500)], [(10, (mkRat 2000 3))], [(1, (mkRat 2500 3))]]
/-- At leaf 18 of the 9-atom cover, part 55, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(12, (mkRat 400 3))], [(8, (mkRat 500 3))], [(5, 300)], [(7, 300)], [(15, (mkRat 13 6)), (17, (mkRat 1300 3))], [(13, 500)], [(10, (mkRat 2000 3))], [(18, (mkRat 17 6))], [(17, (mkRat 2500 3))]]
/-- At leaf 19 of the 9-atom cover, part 55, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(12, (mkRat 400 3))], [(11, (mkRat 500 3))], [(5, 300)], [(10, (mkRat 800 3))], [(3, (mkRat 1600 3))], [(4, 600)], [(6, (mkRat 2300 3))], [(16, 2)], [(2, 300)]]
/-- At leaf 20 of the 9-atom cover, part 55, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(12, (mkRat 400 3))], [(11, (mkRat 500 3))], [(5, 300)], [(10, (mkRat 800 3))], [(3, (mkRat 1600 3))], [(4, 600)], [(17, (mkRat 23 12))], [(14, 300)], [(16, (mkRat 17 12))]]
/-- At leaf 21 of the 9-atom cover, part 55, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(12, (mkRat 400 3))], [(11, (mkRat 500 3))], [(5, 300)], [(10, (mkRat 800 3))], [(3, (mkRat 1600 3))], [(15, 3)], [(17, (mkRat 5 2))], [(14, 300)], [(6, (mkRat 1700 3))]]
/-- At leaf 22 of the 9-atom cover, part 55, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(12, (mkRat 400 3))], [(11, (mkRat 500 3))], [(5, 300)], [(10, (mkRat 800 3))], [(16, (mkRat 4 3))], [(17, (mkRat 5 4))], [(14, 300)], [(6, (mkRat 1700 3))], [(15, (mkRat 25 12))]]
/-- At leaf 23 of the 9-atom cover, part 55, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(12, (mkRat 400 3))], [(11, (mkRat 500 3))], [(5, 300)], [(10, (mkRat 800 3))], [(13, (mkRat 1600 3))], [(14, 300)], [(17, (mkRat 13 6))], [(6, (mkRat 1700 3))], [(4, (mkRat 2500 3))]]
/-- At leaf 24 of the 9-atom cover, part 55, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(12, (mkRat 400 3))], [(11, (mkRat 500 3))], [(5, 300)], [(7, (mkRat 800 3))], [(13, 500)], [(16, (mkRat 10 3))], [(14, 300)], [(6, (mkRat 1700 3))], [(3, (mkRat 2500 3))]]
/-- At leaf 25 of the 9-atom cover, part 55, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(12, (mkRat 400 3))], [(8, (mkRat 500 3))], [(16, 300)], [(15, 300)], [(14, (mkRat 4 3))], [(13, (mkRat 1400 3))], [(17, (mkRat 10 3))], [(6, (mkRat 1700 3))], [(18, (mkRat 25 6))]]
/-- At leaf 26 of the 9-atom cover, part 55, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(12, (mkRat 400 3))], [(8, (mkRat 500 3))], [(16, 300)], [(3, 300)], [(18, (mkRat 13 6))], [(14, (mkRat 4 3)), (18, (mkRat 4 3))], [(13, (mkRat 1400 3))], [(4, (mkRat 2000 3))], [(1, (mkRat 1700 3))]]
/-- At leaf 27 of the 9-atom cover, part 55, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(12, (mkRat 400 3))], [(8, (mkRat 500 3))], [(16, 300)], [(15, 300)], [(10, (mkRat 800 3))], [(18, (mkRat 13 6))], [(6, (mkRat 1700 3))], [(13, (mkRat 1900 3))], [(4, (mkRat 2500 3))]]
/-- At leaf 28 of the 9-atom cover, part 55, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(12, (mkRat 400 3))], [(8, (mkRat 500 3))], [(16, 300)], [(15, 300)], [(14, (mkRat 4 3))], [(18, (mkRat 7 3))], [(6, (mkRat 1700 3))], [(17, (mkRat 19 6))], [(4, (mkRat 2500 3))]]
/-- At leaf 29 of the 9-atom cover, part 55, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(9, (mkRat 400 3))], [(8, (mkRat 500 3))], [(15, 300)], [(16, (mkRat 1400 3))], [(14, (mkRat 4 3))], [(5, (mkRat 1400 3))], [(17, (mkRat 10 3))], [(6, (mkRat 1700 3))], [(19, (mkRat 25 6))]]
/-- At leaf 30 of the 9-atom cover, part 55, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(9, (mkRat 400 3))], [(8, (mkRat 500 3))], [(15, 300)], [(18, (mkRat 7 3))], [(19, (mkRat 3 2))], [(14, (mkRat 4 3))], [(5, (mkRat 1400 3))], [(4, (mkRat 2000 3))], [(6, (mkRat 1700 3))]]
/-- At leaf 31 of the 9-atom cover, part 55, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(9, (mkRat 400 3))], [(8, (mkRat 500 3))], [(3, 300)], [(18, (mkRat 13 6))], [(16, 300)], [(14, (mkRat 4 3)), (18, (mkRat 4 3))], [(5, (mkRat 1400 3))], [(4, (mkRat 2000 3))], [(1, (mkRat 1700 3))]]
/-- At leaf 32 of the 9-atom cover, part 55, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(9, (mkRat 400 3))], [(8, (mkRat 500 3))], [(15, 300)], [(16, (mkRat 1400 3))], [(10, (mkRat 800 3))], [(18, (mkRat 13 6))], [(6, (mkRat 1700 3))], [(5, (mkRat 1900 3))], [(4, (mkRat 2500 3))]]
/-- At leaf 33 of the 9-atom cover, part 55, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(9, (mkRat 400 3))], [(8, (mkRat 500 3))], [(15, 300)], [(16, (mkRat 1400 3))], [(14, (mkRat 4 3))], [(18, (mkRat 7 3))], [(6, (mkRat 1700 3))], [(17, (mkRat 19 6))], [(4, (mkRat 2500 3))]]
/-- At leaf 34 of the 9-atom cover, part 55, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(12, (mkRat 400 3))], [(11, (mkRat 500 3))], [(16, 300)], [(10, (mkRat 800 3))], [(15, 300)], [(17, (mkRat 13 6))], [(6, (mkRat 1700 3))], [(13, (mkRat 1900 3))], [(4, (mkRat 2500 3))]]
/-- At leaf 35 of the 9-atom cover, part 55, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(12, (mkRat 400 3))], [(11, (mkRat 500 3))], [(16, 300)], [(7, (mkRat 800 3))], [(13, (mkRat 1400 3))], [(18, (mkRat 10 3))], [(15, 300)], [(6, (mkRat 1700 3))], [(3, (mkRat 2500 3))]]
/-- At leaf 36 of the 9-atom cover, part 55, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(12, (mkRat 400 3))], [(11, (mkRat 500 3))], [(16, 300)], [(7, (mkRat 800 3))], [(17, (mkRat 7 3))], [(15, 300)], [(6, (mkRat 1700 3))], [(18, (mkRat 19 6))], [(4, (mkRat 2500 3))]]
/-- At leaf 37 of the 9-atom cover, part 55, these witnesses imply membership in simplex 42 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 42 ![[(9, (mkRat 400 3))], [(11, (mkRat 500 3))], [(16, (mkRat 1400 3))], [(7, (mkRat 800 3))], [(5, (mkRat 1400 3))], [(17, (mkRat 10 3))], [(15, 300)], [(6, (mkRat 1700 3))], [(18, (mkRat 25 6))]]
/-- At leaf 38 of the 9-atom cover, part 55, these witnesses imply membership in simplex 45 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 45 ![[(9, (mkRat 400 3))], [(11, (mkRat 500 3))], [(3, (mkRat 1400 3))], [(18, (mkRat 3 2))], [(7, (mkRat 800 3))], [(5, (mkRat 1400 3))], [(4, (mkRat 2000 3))], [(15, 300)], [(6, (mkRat 1700 3))]]
/-- At leaf 39 of the 9-atom cover, part 55, these witnesses imply membership in simplex 44 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 44 ![[(9, (mkRat 400 3))], [(11, (mkRat 500 3))], [(16, (mkRat 1400 3))], [(10, (mkRat 800 3))], [(15, 300)], [(18, (mkRat 13 6))], [(6, (mkRat 1700 3))], [(5, (mkRat 1900 3))], [(4, (mkRat 2500 3))]]
/-- At leaf 40 of the 9-atom cover, part 55, these witnesses imply membership in simplex 43 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 43 ![[(9, (mkRat 400 3))], [(11, (mkRat 500 3))], [(16, (mkRat 1400 3))], [(7, (mkRat 800 3))], [(18, (mkRat 7 3))], [(15, 300)], [(6, (mkRat 1700 3))], [(17, (mkRat 19 6))], [(4, (mkRat 2500 3))]]
/-- At leaf 41 of the 9-atom cover, part 55, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(12, (mkRat 400 3))], [(8, (mkRat 500 3))], [(16, 300)], [(7, 300)], [(6, (mkRat 1300 3))], [(15, (mkRat 5 2))], [(17, (mkRat 7 3))], [(18, (mkRat 10 3))], [(1, (mkRat 2500 3))]]
/-- At leaf 42 of the 9-atom cover, part 55, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(12, (mkRat 400 3))], [(8, (mkRat 500 3))], [(16, 300)], [(7, 300)], [(6, (mkRat 1300 3))], [(15, (mkRat 5 2))], [(10, (mkRat 1400 3))], [(18, (mkRat 19 6))], [(4, (mkRat 2500 3))]]
/-- At leaf 43 of the 9-atom cover, part 55, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(12, (mkRat 400 3))], [(8, (mkRat 500 3))], [(16, 300)], [(7, 300)], [(6, (mkRat 1300 3))], [(13, 500)], [(17, (mkRat 7 2))], [(10, (mkRat 2000 3))], [(1, (mkRat 2500 3))]]
/-- At leaf 44 of the 9-atom cover, part 55, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(9, (mkRat 400 3))], [(8, (mkRat 500 3))], [(7, 300)], [(6, (mkRat 1300 3))], [(15, (mkRat 5 2))], [(16, (mkRat 1400 3))], [(17, (mkRat 7 3))], [(18, (mkRat 10 3))], [(19, (mkRat 25 6))]]
/-- At leaf 45 of the 9-atom cover, part 55, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(9, (mkRat 400 3))], [(8, (mkRat 500 3))], [(7, 300)], [(6, (mkRat 1300 3))], [(15, (mkRat 5 2))], [(1, (mkRat 1400 3))], [(19, (mkRat 3 2))], [(17, (mkRat 7 3))], [(4, (mkRat 2000 3))]]
/-- At leaf 46 of the 9-atom cover, part 55, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(9, (mkRat 400 3))], [(8, (mkRat 500 3))], [(7, 300)], [(6, (mkRat 1300 3))], [(15, (mkRat 5 2))], [(16, (mkRat 1400 3))], [(10, (mkRat 1400 3))], [(18, (mkRat 19 6))], [(4, (mkRat 2500 3))]]
/-- At leaf 47 of the 9-atom cover, part 55, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(9, (mkRat 400 3))], [(8, (mkRat 500 3))], [(7, 300)], [(6, (mkRat 1300 3))], [(5, 500)], [(17, (mkRat 7 2))], [(16, (mkRat 1400 3))], [(10, (mkRat 2000 3))], [(18, (mkRat 25 6))]]
/-- At leaf 48 of the 9-atom cover, part 55, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(9, (mkRat 400 3))], [(8, (mkRat 500 3))], [(7, 300)], [(6, (mkRat 1300 3))], [(5, 500)], [(17, (mkRat 7 2))], [(1, (mkRat 1400 3))], [(18, (mkRat 3 2))], [(0, (mkRat 2000 3))]]
/-- At leaf 49 of the 9-atom cover, part 55, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(12, (mkRat 400 3))], [(8, (mkRat 500 3))], [(16, 300)], [(3, 300)], [(14, (mkRat 13 6)), (17, (mkRat 1300 3))], [(17, (mkRat 800 3))], [(13, (mkRat 1400 3))], [(4, (mkRat 2000 3))], [(1, (mkRat 1700 3))]]
/-- At leaf 50 of the 9-atom cover, part 55, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(12, (mkRat 400 3))], [(8, (mkRat 500 3))], [(16, 300)], [(7, 300)], [(14, (mkRat 13 6))], [(13, (mkRat 1400 3))], [(18, (mkRat 2000 3))], [(15, (mkRat 17 6))], [(17, (mkRat 2500 3))]]
/-- At leaf 51 of the 9-atom cover, part 55, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(12, (mkRat 400 3))], [(8, (mkRat 500 3))], [(16, 300)], [(7, 300)], [(14, (mkRat 13 6))], [(10, (mkRat 1400 3))], [(15, (mkRat 17 6))], [(18, (mkRat 1900 3))], [(4, (mkRat 2500 3))]]
/-- At leaf 52 of the 9-atom cover, part 55, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(9, (mkRat 400 3))], [(8, (mkRat 500 3))], [(7, 300)], [(14, (mkRat 13 6))], [(16, (mkRat 1400 3))], [(5, (mkRat 1400 3))], [(18, (mkRat 2000 3))], [(15, (mkRat 17 6))], [(17, (mkRat 2500 3))]]
/-- At leaf 53 of the 9-atom cover, part 55, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(9, (mkRat 400 3))], [(8, (mkRat 500 3))], [(7, 300)], [(14, (mkRat 13 6))], [(16, (mkRat 1400 3))], [(10, (mkRat 1400 3))], [(15, (mkRat 17 6))], [(18, (mkRat 1900 3))], [(4, (mkRat 2500 3))]]
/-- At leaf 54 of the 9-atom cover, part 55, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(9, (mkRat 400 3))], [(8, (mkRat 500 3))], [(3, 300)], [(14, (mkRat 13 6)), (18, (mkRat 1300 3))], [(16, 300)], [(18, (mkRat 800 3))], [(5, (mkRat 1400 3))], [(4, (mkRat 2000 3))], [(1, (mkRat 1700 3))]]
/-- At leaf 55 of the 9-atom cover, part 55, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(9, (mkRat 400 3))], [(8, (mkRat 500 3))], [(7, 300)], [(14, (mkRat 13 6))], [(18, (mkRat 1400 3))], [(17, 300)], [(5, (mkRat 1400 3))], [(4, (mkRat 2000 3))], [(15, (mkRat 17 6))]]
/-- At leaf 56 of the 9-atom cover, part 55, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(2, (mkRat 1600 13))], [(10, (mkRat 800 13))], [(8, (mkRat 2200 13))], [(7, (mkRat 800 13))], [(6, (mkRat 1200 13))], [(11, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(0, (mkRat 3200 13))], [(12, (mkRat 3400 13))]]
/-- At leaf 57 of the 9-atom cover, part 55, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(4, (mkRat 1600 13))], [(10, (mkRat 800 13))], [(3, (mkRat 2200 13))], [(7, (mkRat 800 13))], [(6, (mkRat 1200 13))], [(5, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(13, (mkRat 2000 13))], [(0, (mkRat 3000 13))]]
/-- At leaf 58 of the 9-atom cover, part 55, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(4, (mkRat 1600 13))], [(10, (mkRat 800 13))], [(8, (mkRat 2200 13))], [(7, (mkRat 800 13))], [(6, (mkRat 1200 13))], [(5, (mkRat 1600 13))], [(9, (mkRat 1600 13))], [(13, (mkRat 3200 13))], [(12, (mkRat 3000 13))]]
/-- At leaf 59 of the 9-atom cover, part 55, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(2, (mkRat 1600 13))], [(10, (mkRat 800 13))], [(8, (mkRat 2200 13))], [(7, (mkRat 800 13))], [(12, (mkRat 1200 13))], [(9, (mkRat 1600 13))], [(0, (mkRat 3200 13))], [(11, (mkRat 3000 13))], [(5, (mkRat 3400 13))]]
/-- At leaf 60 of the 9-atom cover, part 55, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(2, (mkRat 1600 13))], [(10, (mkRat 800 13))], [(8, (mkRat 2200 13))], [(1, (mkRat 800 13))], [(9, (mkRat 1600 13))], [(12, 200)], [(0, (mkRat 3200 13))], [(6, (mkRat 3000 13))], [(5, (mkRat 3400 13))]]
/-- At leaf 61 of the 9-atom cover, part 55, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, 200)], [(8, 300)], [(4, (mkRat 1100 3))], [(10, (mkRat 7 3))], [(11, 4)], [(12, (mkRat 14 3))], [(13, (mkRat 11 3))], [(14, (mkRat 13 3))], [(0, (mkRat 2600 3))]]
/-- At leaf 62 of the 9-atom cover, part 55, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, 200)], [(8, 300)], [(4, (mkRat 1100 3))], [(10, (mkRat 7 3))], [(11, 4)], [(12, (mkRat 14 3))], [(5, (mkRat 1100 3))], [(14, (mkRat 11 3))], [(1, (mkRat 1300 3))]]
/-- At leaf 63 of the 9-atom cover, part 55, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, 200)], [(8, 300)], [(4, (mkRat 1100 3))], [(10, (mkRat 7 3))], [(11, 4)], [(2, (mkRat 1400 3))], [(13, (mkRat 16 3))], [(5, (mkRat 1300 3))], [(0, (mkRat 2600 3))]]
/-- At leaf 64 of the 9-atom cover, part 55, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, 200)], [(8, 300)], [(4, (mkRat 1100 3))], [(10, (mkRat 7 3))], [(6, 400)], [(12, 3)], [(2, (mkRat 1100 3))], [(13, (mkRat 13 3))], [(0, (mkRat 2600 3))]]
/-- At leaf 65 of the 9-atom cover, part 55, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, 200)], [(8, 300)], [(4, (mkRat 1100 3))], [(10, (mkRat 7 3))], [(6, 400)], [(12, 3)], [(14, (mkRat 11 3))], [(13, (mkRat 11 3))], [(1, (mkRat 1300 3))]]
/-- At leaf 66 of the 9-atom cover, part 55, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(9, 200)], [(8, 300)], [(4, (mkRat 1100 3))], [(10, (mkRat 7 3))], [(6, 400)], [(5, 300)], [(14, 3)], [(2, (mkRat 1100 3))], [(1, (mkRat 1300 3))]]
/-- At leaf 67 of the 9-atom cover, part 55, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(9, 200)], [(8, 300)], [(4, (mkRat 1100 3))], [(3, (mkRat 1400 3))], [(11, (mkRat 16 3))], [(6, (mkRat 1400 3))], [(12, (mkRat 11 3))], [(13, (mkRat 13 3))], [(0, (mkRat 2600 3))]]
/-- At leaf 68 of the 9-atom cover, part 55, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(9, 200)], [(8, 300)], [(4, (mkRat 1100 3))], [(3, (mkRat 1400 3))], [(11, (mkRat 16 3))], [(6, (mkRat 1400 3))], [(5, (mkRat 1100 3))], [(13, (mkRat 11 3))], [(1, (mkRat 1300 3))]]
/-- At leaf 69 of the 9-atom cover, part 55, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(9, 200)], [(8, 300)], [(4, (mkRat 1100 3))], [(3, (mkRat 1400 3))], [(11, (mkRat 16 3))], [(13, (mkRat 14 3))], [(12, (mkRat 16 3))], [(5, (mkRat 1300 3))], [(0, (mkRat 2600 3))]]
/-- At leaf 70 of the 9-atom cover, part 55, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(9, 200)], [(8, 300)], [(4, (mkRat 1100 3))], [(3, (mkRat 1400 3))], [(2, (mkRat 1600 3))], [(13, 6)], [(6, (mkRat 1600 3))], [(5, (mkRat 1300 3))], [(0, (mkRat 2600 3))]]
/-- At leaf 71 of the 9-atom cover, part 55, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(9, 200)], [(8, 300)], [(7, (mkRat 1100 3))], [(10, 1)], [(3, 400)], [(13, (mkRat 7 3))], [(12, (mkRat 11 6))], [(11, (mkRat 13 3))], [(0, (mkRat 2600 3))]]
/-- At leaf 72 of the 9-atom cover, part 55, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(9, 200)], [(8, 300)], [(7, (mkRat 1100 3))], [(10, 1)], [(6, 400)], [(13, (mkRat 3 2))], [(2, (mkRat 1100 3))], [(11, (mkRat 13 3))], [(0, (mkRat 2600 3))]]
/-- At leaf 73 of the 9-atom cover, part 55, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(9, 200)], [(8, 300)], [(7, (mkRat 1100 3))], [(10, 1)], [(3, 400)], [(2, (mkRat 1400 3))], [(12, (mkRat 8 3))], [(13, (mkRat 13 6))], [(0, (mkRat 2600 3))]]
/-- At leaf 74 of the 9-atom cover, part 55, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(9, 200)], [(8, 300)], [(7, (mkRat 1100 3))], [(5, 200)], [(13, (mkRat 3 2))], [(3, 400)], [(2, (mkRat 1400 3))], [(11, (mkRat 16 3))], [(0, (mkRat 2600 3))]]
/-- At leaf 75 of the 9-atom cover, part 55, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(9, 200)], [(8, 300)], [(7, (mkRat 1100 3))], [(10, 1)], [(3, 400)], [(13, (mkRat 7 3))], [(14, (mkRat 11 6))], [(11, (mkRat 11 3))], [(1, (mkRat 1300 3))]]
/-- At leaf 76 of the 9-atom cover, part 55, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(9, 200)], [(8, 300)], [(7, (mkRat 1100 3))], [(5, 200)], [(14, (mkRat 3 2))], [(3, 400)], [(12, (mkRat 14 3))], [(11, (mkRat 11 3))], [(1, (mkRat 1300 3))]]
/-- At leaf 77 of the 9-atom cover, part 55, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf77 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(9, 200)], [(8, 300)], [(7, (mkRat 1100 3))], [(10, 1)], [(6, 400)], [(13, (mkRat 3 2))], [(12, (mkRat 11 3))], [(11, (mkRat 11 3))], [(1, (mkRat 1300 3))]]
/-- At leaf 78 of the 9-atom cover, part 55, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf78 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(9, 200)], [(8, 300)], [(7, (mkRat 1100 3))], [(10, 1)], [(6, 400)], [(13, (mkRat 3 2))], [(12, 3)], [(2, (mkRat 1100 3))], [(1, (mkRat 1300 3))]]
/-- At leaf 79 of the 9-atom cover, part 55, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf79 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(9, 200)], [(8, 300)], [(7, (mkRat 1100 3))], [(5, 200)], [(13, (mkRat 3 2))], [(14, 2)], [(12, 3)], [(2, (mkRat 1100 3))], [(1, (mkRat 1300 3))]]
/-- At leaf 80 of the 9-atom cover, part 55, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf80 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(9, 200)], [(8, 300)], [(7, (mkRat 1100 3))], [(5, 200)], [(6, 300)], [(14, 1)], [(3, 300)], [(2, (mkRat 1100 3))], [(1, (mkRat 1300 3))]]
/-- At leaf 81 of the 9-atom cover, part 55, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf81 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(2, 70)], [(9, 40)], [(8, 100)], [(10, 70)], [(0, 70)], [(1, 120)], [(12, (mkRat 13 20))], [(14, 150)], [(4, 180)]]
/-- At leaf 82 of the 9-atom cover, part 55, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf82 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(2, 70)], [(9, 40)], [(8, 100)], [(10, 70)], [(0, 70)], [(1, 120)], [(13, (mkRat 13 20))], [(14, 160)], [(5, 180)]]
/-- At leaf 83 of the 9-atom cover, part 55, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf83 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(2, 70)], [(9, 40)], [(8, 100)], [(10, 70)], [(14, (mkRat 7 20))], [(1, 120)], [(13, (mkRat 1 2))], [(12, (mkRat 4 5))], [(5, 180)]]
/-- At leaf 84 of the 9-atom cover, part 55, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf84 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(2, 70)], [(9, 40)], [(15, 100)], [(10, 70)], [(1, 120)], [(14, (mkRat 13 20))], [(0, 100)], [(12, (mkRat 4 5))], [(5, 180)]]
/-- At leaf 85 of the 9-atom cover, part 55, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf85 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(2, 70)], [(7, 40)], [(10, 70)], [(15, 70)], [(1, 120)], [(8, 130)], [(0, 100)], [(12, (mkRat 4 5))], [(5, 180)]]
/-- At leaf 86 of the 9-atom cover, part 55, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf86 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(2, 70)], [(9, 40)], [(8, 100)], [(10, 70)], [(0, 70)], [(6, 120)], [(12, (mkRat 7 10))], [(14, (mkRat 3 4))], [(4, 180)]]
/-- At leaf 87 of the 9-atom cover, part 55, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf87 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(2, 70)], [(9, 40)], [(8, 100)], [(10, 70)], [(13, (mkRat 7 20))], [(6, 120)], [(12, (mkRat 7 10))], [(14, (mkRat 1 2))], [(11, (mkRat 9 10))]]
/-- At leaf 88 of the 9-atom cover, part 55, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf88 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(2, 70)], [(9, 40)], [(14, 100)], [(10, 70)], [(6, 120)], [(13, (mkRat 13 20))], [(12, (mkRat 7 10))], [(0, 100)], [(11, (mkRat 9 10))]]
/-- At leaf 89 of the 9-atom cover, part 55, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf89 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(2, 70)], [(7, 40)], [(10, 70)], [(14, 70)], [(6, 120)], [(8, 130)], [(12, (mkRat 7 10))], [(0, 100)], [(11, (mkRat 9 10))]]
/-- At leaf 90 of the 9-atom cover, part 55, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf90 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(2, 70)], [(9, 40)], [(12, 100)], [(10, 70)], [(6, 120)], [(13, 130)], [(11, (mkRat 9 20))], [(5, 140)], [(0, 100)]]
/-- At leaf 91 of the 9-atom cover, part 55, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf91 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(2, 70)], [(9, 40)], [(14, 100)], [(10, 70)], [(13, 70)], [(6, 120)], [(11, (mkRat 9 20))], [(5, 140)], [(4, 100)]]
/-- At leaf 92 of the 9-atom cover, part 55, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf92 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(3, 70)], [(9, 40)], [(10, 70)], [(12, 70)], [(6, 120)], [(8, 90)], [(5, 140)], [(4, 100)], [(14, 130)]]
/-- At leaf 93 of the 9-atom cover, part 55, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf93 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(2, 70)], [(7, 40)], [(10, 70)], [(12, 70)], [(6, 120)], [(13, 130)], [(11, (mkRat 9 20))], [(5, 140)], [(0, 100)]]
/-- At leaf 94 of the 9-atom cover, part 55, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf94 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(3, 70)], [(7, 40)], [(10, 70)], [(4, 70)], [(14, 100)], [(6, 120)], [(8, 90)], [(5, 140)], [(0, 130)]]
/-- At leaf 95 of the 9-atom cover, part 55, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf95 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(3, 70)], [(7, 40)], [(10, 70)], [(12, 70)], [(6, 120)], [(8, 90)], [(5, 140)], [(14, 100)], [(13, 130)]]
/-- At leaf 96 of the 9-atom cover, part 55, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf96 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(1, (mkRat 2600 27))], [(8, (mkRat 400 3))], [(10, (mkRat 400 9))], [(2, (mkRat 800 9))], [(12, (mkRat 20 27))], [(3, (mkRat 2200 27))], [(13, (mkRat 2 9))], [(14, (mkRat 1600 27))], [(5, (mkRat 1000 9))]]
/-- At leaf 97 of the 9-atom cover, part 55, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf97 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(1, (mkRat 2600 27))], [(8, (mkRat 400 3))], [(10, (mkRat 400 9))], [(2, (mkRat 800 9))], [(12, (mkRat 20 27))], [(3, (mkRat 2200 27))], [(0, (mkRat 400 9))], [(14, (mkRat 2600 27))], [(6, (mkRat 1000 9))]]
/-- At leaf 98 of the 9-atom cover, part 55, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf98 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(1, (mkRat 2600 27))], [(8, (mkRat 400 3))], [(10, (mkRat 400 9))], [(2, (mkRat 800 9))], [(7, (mkRat 4000 27))], [(3, (mkRat 2200 27))], [(13, (mkRat 22 27))], [(0, (mkRat 1600 27))], [(5, (mkRat 1000 9))]]
/-- At leaf 99 of the 9-atom cover, part 55, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf99 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(1, (mkRat 2600 27))], [(11, (mkRat 400 3))], [(10, (mkRat 400 9))], [(2, (mkRat 800 9))], [(3, (mkRat 2200 27))], [(12, (mkRat 4 27))], [(7, (mkRat 400 9))], [(13, (mkRat 1600 27))], [(5, (mkRat 1000 9))]]
/-- At leaf 100 of the 9-atom cover, part 55, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf100 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(1, (mkRat 2600 27))], [(11, (mkRat 400 3))], [(10, (mkRat 400 9))], [(2, (mkRat 800 9))], [(3, (mkRat 2200 27))], [(12, (mkRat 4 27))], [(14, (mkRat 400 9))], [(13, (mkRat 2600 27))], [(6, (mkRat 1000 9))]]
/-- At leaf 101 of the 9-atom cover, part 55, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf101 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(1, (mkRat 2600 27))], [(11, (mkRat 400 3))], [(10, (mkRat 400 9))], [(2, (mkRat 800 9))], [(3, (mkRat 2200 27))], [(0, (mkRat 800 27))], [(14, (mkRat 2200 27))], [(7, (mkRat 2600 27))], [(6, (mkRat 1000 9))]]
/-- At leaf 102 of the 9-atom cover, part 55, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf102 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(9, (mkRat 2600 27))], [(11, (mkRat 400 9))], [(10, (mkRat 400 9))], [(2, (mkRat 800 9))], [(3, (mkRat 2200 27))], [(8, (mkRat 800 27))], [(7, (mkRat 400 9))], [(13, (mkRat 1600 27))], [(12, (mkRat 1000 9))]]
/-- At leaf 103 of the 9-atom cover, part 55, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf103 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(9, (mkRat 2600 27))], [(11, (mkRat 400 9))], [(10, (mkRat 400 9))], [(2, (mkRat 800 9))], [(3, (mkRat 2200 27))], [(8, (mkRat 800 27))], [(14, (mkRat 400 9))], [(13, (mkRat 2600 27))], [(6, (mkRat 1000 9))]]
/-- At leaf 104 of the 9-atom cover, part 55, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf104 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(9, (mkRat 2600 27))], [(11, (mkRat 400 9))], [(10, (mkRat 400 9))], [(2, (mkRat 800 9))], [(3, (mkRat 2200 27))], [(0, (mkRat 800 27))], [(14, (mkRat 2200 27))], [(7, (mkRat 2600 27))], [(6, (mkRat 1000 9))]]

end LeanGoldbach.CubeRootNinePolytopePart55
