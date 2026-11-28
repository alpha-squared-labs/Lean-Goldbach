/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part15.Data02

namespace LeanGoldbach.CubeRootNinePolytopePart15

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 62 in the 9-atom cover, part 15. -/
noncomputable def certificate62 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 62, [.gapLower 4, .subset 55, .subset 60, .gapLower 7, .subset 135, .subset 144, .gapLower 1, .gapLower 2, .subset 83, .gapLower 0],
    (simplexGroup07),
    .split ![131, 131, 131, -69, 331, -69, -69, 131, -269]
      (.split ![-131, -131, -131, 69, -331, 69, 69, 69, 69]
        (coverLeaf90)
        (coverLeaf91))
      (.split ![1, 1, 1, 0, 1, 0, 0, 0, -1]
        (coverLeaf92)
        (.split ![69, 69, 69, 69, 269, 69, 69, -131, -131]
          (coverLeaf93)
          (coverLeaf94)))⟩
/-- The list of simplices charged together as group 8 of the 9-atom cover, part 15. -/
noncomputable def simplexGroup08 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex91, quadratureSimplex92, quadratureSimplex93, quadratureSimplex94, quadratureSimplex95, quadratureSimplex96, quadratureSimplex97]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 64 in the 9-atom cover, part 15. -/
noncomputable def certificate64 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 64, [.subset 259, .subset 63, .subset 62, .gapLower 1, .gapLower 2, .gapLower 3, .gapLower 6, .subset 79, .subset 96, .gapLower 0],
    (simplexGroup08),
    .split ![0, 1, 1, 0, 1, 1, 0, 0, -1]
      (.split ![0, 1, 0, 1, 1, 1, 0, 0, -1]
        (.split ![0, 0, -1, -1, -1, -1, 0, 0, 1]
          (coverLeaf95)
          (coverLeaf96))
        (coverLeaf97))
      (.split ![0, 1, 1, 1, 0, 1, 1, -1, -1]
        (.split ![0, 1, 1, 1, 0, 1, 0, 0, -1]
          (coverLeaf98)
          (coverLeaf99))
        (.split ![-131, 69, 69, 69, 69, 269, 69, -131, -131]
          (coverLeaf100)
          (coverLeaf101)))⟩
/-- The list of simplices charged together as group 9 of the 9-atom cover, part 15. -/
noncomputable def simplexGroup09 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex98, quadratureSimplex99, quadratureSimplex100, quadratureSimplex101, quadratureSimplex102, quadratureSimplex103, quadratureSimplex104]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 65 in the 9-atom cover, part 15. -/
noncomputable def certificate65 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 65, [.subset 63, .gapLower 0, .subset 97, .subset 192, .gapLower 1, .gapLower 2, .gapLower 3, .gapLower 6, .subset 79, .subset 257],
    (simplexGroup09),
    .split ![1, 1, 0, 1, 1, 0, -1, 0, 0]
      (.split ![331, -69, 131, 131, 131, 131, -69, -69, -69]
        (coverLeaf102)
        (.split ![1, 0, 1, 1, 1, 0, -1, 0, 0]
          (coverLeaf103)
          (coverLeaf104)))
      (.split ![1, 1, 1, 1, 0, 0, -1, 0, 0]
        (.split ![1, 1, 1, 0, 1, 0, -1, 0, 0]
          (coverLeaf105)
          (coverLeaf106))
        (.split ![1, 1, 1, 1, 0, 0, 0, -1, 0]
          (coverLeaf107)
          (coverLeaf108)))⟩

end LeanGoldbach.CubeRootNinePolytopePart15
