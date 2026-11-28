/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part42.Data02

namespace LeanGoldbach.CubeRootNinePolytopePart42

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Affine cut subtree 2 assigning points of row 153 to simplices in the 9-atom cover, part 42. -/
noncomputable def certificate153Cover02 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow208
        (.split ![1, 0, 0, 0, 1, 0, 0, -1, 0]
          (.split coordinateRow209
            (.split coordinateRow210
              (.split ![331, -69, 131, 131, 131, -69, 131, -269, -69]
                (coverLeaf72)
                (coverLeaf73))
              (.split coordinateRow211
                (coverLeaf74)
                (coverLeaf75)))
            (.split coordinateRow212
              (.split ![131, -69, 131, -69, 331, -69, 131, -269, -69]
                (coverLeaf76)
                (coverLeaf77))
              (coverLeaf78)))
          (.split coordinateRow213
            (.split ![269, 69, 69, -131, 69, 69, -131, -131, 69]
              (.split ![269, 69, -131, 69, 69, 69, -131, -131, 69]
                (coverLeaf79)
                (.split coordinateRow214
                  (coverLeaf80)
                  (coverLeaf81)))
              (.split coordinateRow214
                (coverLeaf82)
                (.split coordinateRow215
                  (coverLeaf83)
                  (coverLeaf84))))
            (.split coordinateRow209
              (coverLeaf85)
              (.split coordinateRow216
                (coverLeaf86)
                (coverLeaf87)))))
        (.split ![0, 0, -1, 0, 2, 0, 0, -1, 0]
          (.split ![1, -1, 1, 0, -2, 0, 0, 1, 0]
            (.split ![23, 23, 23, 23, -177, 23, 23, 23, 23]
              (.split ![-69, -69, -69, -69, 531, -69, 131, -269, -69]
                (coverLeaf88)
                (coverLeaf89))
              (.split ![69, 69, 69, 69, -331, -131, 69, 69, 69]
                (coverLeaf90)
                (coverLeaf91)))
            (.split ![-131, 269, -131, 69, -131, 69, 69, -131, 69]
              (.split coordinateRow217
                (coverLeaf92)
                (coverLeaf93))
              (.split ![-131, 269, -131, 69, 69, -131, 69, -131, 69]
                (coverLeaf94)
                (coverLeaf95))))
          (.split coordinateRow213
            (.split coordinateRow214
              (coverLeaf96)
              (.split coordinateRow215
                (coverLeaf97)
                (coverLeaf98)))
            (.split coordinateRow216
              (coverLeaf99)
              (coverLeaf100))))
/-- Affine cut subtree 3 assigning points of row 153 to simplices in the 9-atom cover, part 42. -/
noncomputable def certificate153Cover03 : CubeRootPolytopeCutTree 8 :=
  .split ![0, -1, 0, 0, -1, 0, 1, 0, 0]
        (.split coordinateRow209
          (.split coordinateRow210
            (.split ![331, -269, 131, 131, -69, -69, 131, -69, -69]
              (coverLeaf101)
              (coverLeaf102))
            (.split coordinateRow211
              (coverLeaf103)
              (coverLeaf104)))
          (.split coordinateRow208
            (.split coordinateRow212
              (.split coordinateRow217
                (coverLeaf105)
                (coverLeaf106))
              (coverLeaf107))
            (.split coordinateRow212
              (.split coordinateRow217
                (coverLeaf108)
                (coverLeaf109))
              (coverLeaf110))))
        (.split coordinateRow208
          (.split coordinateRow209
            (.split coordinateRow210
              (coverLeaf111)
              (.split coordinateRow211
                (coverLeaf112)
                (coverLeaf113)))
            (.split coordinateRow212
              (coverLeaf114)
              (.split coordinateRow218
                (coverLeaf115)
                (coverLeaf116))))
          (.split coordinateRow218
            (.split coordinateRow212
              (coverLeaf117)
              (coverLeaf118))
            (.split ![69, -131, 69, -131, -331, 69, 69, 69, 69]
              (coverLeaf119)
              (coverLeaf120))))
/-- Affine cut subtree 1 assigning points of row 153 to simplices in the 9-atom cover, part 42. -/
noncomputable def certificate153Cover01 : CubeRootPolytopeCutTree 8 := .split certificate153Cut01 certificate153Cover02 certificate153Cover03
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 153 in the 9-atom cover, part 42. -/
noncomputable def certificate153 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 153, [.subset 77, .subset 51, .gapLower 4, .subset 193, .gapLower 2, .subset 261, .subset 31, .subset 53, .subset 83, .subset 272, .subset 84, .gapLower 0, .gapLower 6],
    (simplexGroup06 ++
      simplexGroup07 ++
      simplexGroup08),
    certificate153Cover01⟩

end LeanGoldbach.CubeRootNinePolytopePart42
