/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part39.Data02

namespace LeanGoldbach.CubeRootNinePolytopePart39

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Affine cut subtree 5 assigning points of row 132 to simplices in the 9-atom cover, part 39. -/
noncomputable def certificate132Cover05 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow131
        (.split coordinateRow139
          (.split coordinateRow140
            (.split coordinateRow141
              (.split coordinateRow134
                (coverLeaf60)
                (.split coordinateRow135
                  (coverLeaf61)
                  (coverLeaf62)))
              (.split coordinateRow129
                (coverLeaf63)
                (coverLeaf64)))
            (.split coordinateRow142
              (.split coordinateRow123
                (coverLeaf65)
                (.split coordinateRow143
                  (coverLeaf66)
                  (coverLeaf67)))
              (.split coordinateRow144
                (.split ![0, 2, 1, 0, 0, -1, 0, 0, 0]
                  (coverLeaf68)
                  (coverLeaf69))
                (coverLeaf70))))
          (.split coordinateRow140
            (.split coordinateRow141
              (.split ![0, 1, -1, -1, 1, 0, 0, 0, 0]
                (coverLeaf71)
                (coverLeaf72))
              (.split coordinateRow134
                (.split coordinateRow129
                  (coverLeaf73)
                  (coverLeaf74))
                (coverLeaf75)))
            (.split coordinateRow123
              (.split coordinateRow144
                (.split ![0, 2, 0, -1, 0, 0, 0, 0, 0]
                  (coverLeaf76)
                  (coverLeaf77))
                (coverLeaf78))
              (.split coordinateRow142
                (.split coordinateRow143
                  (coverLeaf79)
                  (coverLeaf80))
                (coverLeaf81)))))
        (.split coordinateRow119
          (.split coordinateRow126
            (.split coordinateRow140
              (.split coordinateRow141
                (.split coordinateRow127
                  (coverLeaf82)
                  (coverLeaf83))
                (.split coordinateRow129
                  (coverLeaf84)
                  (coverLeaf85)))
              (.split coordinateRow123
                (coverLeaf86)
                (.split coordinateRow143
                  (coverLeaf87)
                  (coverLeaf88))))
            (.split coordinateRow144
              (.split coordinateRow140
                (coverLeaf89)
                (coverLeaf90))
              (.split ![69, -131, -131, 269, 69, -131, 69, -131, 69]
                (coverLeaf91)
                (coverLeaf92))))
          (.split coordinateRow140
            (.split coordinateRow127
              (.split ![0, -1, 0, -2, 1, 1, 0, 0, 0]
                (coverLeaf93)
                (coverLeaf94))
              (.split coordinateRow141
                (coverLeaf95)
                (.split coordinateRow129
                  (coverLeaf96)
                  (coverLeaf97))))
            (.split coordinateRow126
              (.split coordinateRow123
                (coverLeaf98)
                (.split coordinateRow143
                  (coverLeaf99)
                  (coverLeaf100)))
              (.split coordinateRow136
                (.split coordinateRow144
                  (coverLeaf101)
                  (coverLeaf102))
                (coverLeaf103)))))
/-- Affine cut subtree 1 assigning points of row 132 to simplices in the 9-atom cover, part 39. -/
noncomputable def certificate132Cover01 : CubeRootPolytopeCutTree 8 := .split certificate132Cut01 certificate132Cover02 certificate132Cover05
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 132 in the 9-atom cover, part 39. -/
noncomputable def certificate132 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 132, [.subset 135, .gapLower 5, .subset 137, .gapLower 3, .gapLower 0, .subset 160, .gapLower 1, .subset 99, .subset 57, .subset 47, .subset 104, .gapLower 7],
    (simplexGroup01 ++
      simplexGroup02 ++
      simplexGroup03 ++
      simplexGroup04 ++
      simplexGroup05 ++
      simplexGroup06),
    certificate132Cover01⟩
/-- The list of simplices charged together as group 7 of the 9-atom cover, part 39. -/
noncomputable def simplexGroup07 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex84, quadratureSimplex85, quadratureSimplex86]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 133 in the 9-atom cover, part 39. -/
noncomputable def certificate133 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 133, [.subset 97, .subset 160, .gapLower 5, .subset 140, .gapLower 7, .subset 45, .gapLower 3, .gapLower 2, .subset 135, .gapLower 0],
    (simplexGroup07),
    .split ![0, 0, 1, 1, 0, 0, -1, 0, 0]
      (.split coordinateRow139
        (coverLeaf104)
        (coverLeaf105))
      (coverLeaf106)⟩
/-- The list of simplices charged together as group 8 of the 9-atom cover, part 39. -/
noncomputable def simplexGroup08 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex87, quadratureSimplex88, quadratureSimplex89, quadratureSimplex90, quadratureSimplex91, quadratureSimplex92, quadratureSimplex93, quadratureSimplex94, quadratureSimplex95, quadratureSimplex96, quadratureSimplex97, quadratureSimplex98, quadratureSimplex99, quadratureSimplex100, quadratureSimplex101]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 134 in the 9-atom cover, part 39. -/
noncomputable def certificate134 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 134, [.gapLower 5, .subset 145, .subset 135, .gapLower 2, .gapLower 1, .gapLower 0, .subset 160, .subset 47, .subset 51, .gapLower 7, .subset 97],
    (simplexGroup08),
    .split ![0, 0, 1, 0, 0, 1, 0, -1, 0]
      (.split ![0, 0, 0, -1, 0, -1, 0, 1, 0]
        (.split coordinateRow204
          (.split coordinateRow137
            (coverLeaf107)
            (coverLeaf108))
          (.split coordinateRow205
            (coverLeaf109)
            (coverLeaf110)))
        (.split coordinateRow204
          (.split coordinateRow137
            (coverLeaf111)
            (.split ![0, 1, 0, -1, 0, -1, 1, 0, 0]
              (coverLeaf112)
              (coverLeaf113)))
          (.split coordinateRow205
            (coverLeaf114)
            (coverLeaf115))))
      (.split ![0, 1, 0, 0, 0, 1, 0, -1, 0]
        (.split coordinateRow204
          (coverLeaf116)
          (.split coordinateRow205
            (coverLeaf117)
            (coverLeaf118)))
        (.split ![-1, 1, 0, 0, 0, 1, -1, 0, 0]
          (coverLeaf119)
          (.split ![-131, 269, 69, 69, 69, 69, -131, -131, 69]
            (coverLeaf120)
            (coverLeaf121))))⟩
/-- The list of simplices charged together as group 9 of the 9-atom cover, part 39. -/
noncomputable def simplexGroup09 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex102, quadratureSimplex103, quadratureSimplex104, quadratureSimplex105, quadratureSimplex106]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 135 in the 9-atom cover, part 39. -/
noncomputable def certificate135 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 135, [.subset 47, .gapLower 6, .subset 71, .subset 60, .gapLower 2, .gapLower 7, .gapLower 1, .gapLower 3, .subset 96, .gapLower 0],
    (simplexGroup09),
    .split ![-131, -131, -131, 269, 69, 269, 69, -331, 69]
      (.split ![131, 131, 131, 131, -69, 131, 331, -469, -69]
        (coverLeaf122)
        (coverLeaf123))
      (.split ![-131, -131, 69, 69, 69, 269, 69, -331, 69]
        (coverLeaf124)
        (.split ![-131, -131, 69, 69, 69, 269, 69, -131, -131]
          (coverLeaf125)
          (coverLeaf126)))⟩

end LeanGoldbach.CubeRootNinePolytopePart39
