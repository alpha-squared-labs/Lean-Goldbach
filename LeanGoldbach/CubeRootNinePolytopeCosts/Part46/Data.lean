/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part46.Data02

namespace LeanGoldbach.CubeRootNinePolytopePart46

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Affine cut subtree 3 assigning points of row 167 to simplices in the 9-atom cover, part 46. -/
noncomputable def certificate167Cover03 : CubeRootPolytopeCutTree 8 :=
  .split ![0, -1, 0, -1, 0, 0, 1, 0, 0]
        (.split coordinateRow192
          (.split coordinateRow193
            (.split coordinateRow194
              (.split coordinateRow195
                (.split ![-331, 69, 69, -531, -131, -131, 469, 69, 69]
                  (coverLeaf89)
                  (coverLeaf90))
                (coverLeaf91))
              (.split ![-131, 69, 69, -531, 69, -131, 269, 69, 69]
                (coverLeaf92)
                (.split ![-131, 69, 69, -131, -331, -131, 269, 69, 69]
                  (coverLeaf93)
                  (coverLeaf94))))
            (.split coordinateRow197
              (.split coordinateRow198
                (.split coordinateRow194
                  (.split coordinateRow199
                    (coverLeaf95)
                    (coverLeaf96))
                  (coverLeaf97))
                (.split coordinateRow200
                  (coverLeaf98)
                  (.split coordinateRow201
                    (coverLeaf99)
                    (coverLeaf100))))
              (.split coordinateRow202
                (coverLeaf101)
                (coverLeaf102))))
          (.split coordinateRow204
            (.split coordinateRow203
              (.split ![469, 69, 69, 269, -131, -131, -331, 69, 69]
                (coverLeaf103)
                (coverLeaf104))
              (coverLeaf105))
            (.split coordinateRow198
              (coverLeaf106)
              (.split coordinateRow197
                (coverLeaf107)
                (coverLeaf108)))))
        (.split ![69, -131, -131, -331, 69, 69, 69, 69, 69]
          (.split coordinateRow200
            (.split ![-1, 1, 0, 1, -1, 0, 0, 0, 0]
              (.split coordinateRow205
                (.split ![-331, 469, 69, -131, -131, -131, 69, 69, 69]
                  (coverLeaf109)
                  (coverLeaf110))
                (coverLeaf111))
              (.split coordinateRow193
                (.split ![131, -269, -69, -69, 331, 131, -69, -69, -69]
                  (coverLeaf112)
                  (coverLeaf113))
                (coverLeaf114)))
            (.split coordinateRow197
              (.split ![-1, 0, 0, 2, -1, 1, 0, 0, -1]
                (.split coordinateRow205
                  (coverLeaf115)
                  (coverLeaf116))
                (.split coordinateRow201
                  (coverLeaf117)
                  (coverLeaf118)))
              (.split coordinateRow202
                (coverLeaf119)
                (coverLeaf120))))
          (.split ![131, -169, 31, 231, 31, 31, -69, -69, -69]
            (.split ![69, -31, -31, -231, -31, -31, 69, 69, 69]
              (coverLeaf121)
              (coverLeaf122))
            (.split coordinateRow197
              (.split ![0, -1, -1, 1, -1, 1, 0, 0, 0]
                (coverLeaf123)
                (coverLeaf124))
              (coverLeaf125))))
/-- Affine cut subtree 1 assigning points of row 167 to simplices in the 9-atom cover, part 46. -/
noncomputable def certificate167Cover01 : CubeRootPolytopeCutTree 8 := .split certificate167Cut01 certificate167Cover02 certificate167Cover03
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 167 in the 9-atom cover, part 46. -/
noncomputable def certificate167 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 167, [.subset 56, .subset 29, .subset 265, .gapLower 6, .subset 320, .gapLower 3, .subset 263, .subset 193, .gapLower 0, .subset 75, .subset 76, .gapLower 4],
    (simplexGroup05 ++
      simplexGroup06 ++
      simplexGroup07 ++
      simplexGroup08),
    certificate167Cover01⟩

end LeanGoldbach.CubeRootNinePolytopePart46
