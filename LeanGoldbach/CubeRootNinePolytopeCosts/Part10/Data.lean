/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part10.Data02

namespace LeanGoldbach.CubeRootNinePolytopePart10

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Affine form for split 1 of table row 46 in the 9-atom cover, part 10, with opposite signs on the two branches. -/
noncomputable def certificate46Cut01 : CubeRootCellForm 8 :=
  ![131, 31, -269, -69, -69, -69, 31, 131, -69]
/-- Affine cut subtree 2 assigning points of row 46 to simplices in the 9-atom cover, part 10. -/
noncomputable def certificate46Cover02 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow204
        (.split coordinateRow205
          (.split ![231, 131, -69, -69, -269, -69, 31, 131, -69]
            (.split ![231, 131, -69, -69, -269, -69, 31, 31, 31]
              (.split coordinateRow87
                (.split coordinateRow206
                  (coverLeaf44)
                  (coverLeaf45))
                (coverLeaf46))
              (.split coordinateRow87
                (.split coordinateRow206
                  (coverLeaf47)
                  (coverLeaf48))
                (coverLeaf49)))
            (.split coordinateRow207
              (.split coordinateRow206
                (.split coordinateRow87
                  (coverLeaf50)
                  (coverLeaf51))
                (.split ![231, 131, -69, -69, -69, -269, 31, 131, -69]
                  (coverLeaf52)
                  (coverLeaf53)))
              (.split coordinateRow208
                (.split coordinateRow87
                  (coverLeaf54)
                  (coverLeaf55))
                (.split coordinateRow206
                  (coverLeaf56)
                  (coverLeaf57)))))
          (.split coordinateRow87
            (.split coordinateRow209
              (.split coordinateRow210
                (coverLeaf58)
                (coverLeaf59))
              (.split coordinateRow211
                (coverLeaf60)
                (.split coordinateRow208
                  (coverLeaf61)
                  (coverLeaf62))))
            (.split coordinateRow86
              (.split coordinateRow209
                (.split coordinateRow210
                  (coverLeaf63)
                  (coverLeaf64))
                (.split coordinateRow211
                  (coverLeaf65)
                  (coverLeaf66)))
              (.split coordinateRow210
                (coverLeaf67)
                (.split ![131, 31, -269, -69, -69, -69, 31, 31, 31]
                  (coverLeaf68)
                  (coverLeaf69))))))
        (.split coordinateRow212
          (.split coordinateRow213
            (.split ![31, -69, -69, -69, 131, -269, 31, 131, -69]
              (.split coordinateRow214
                (coverLeaf70)
                (coverLeaf71))
              (.split coordinateRow207
                (coverLeaf72)
                (coverLeaf73)))
            (.split coordinateRow207
              (.split coordinateRow214
                (coverLeaf74)
                (coverLeaf75))
              (.split ![31, 31, -169, -69, 31, -169, 31, 131, -69]
                (coverLeaf76)
                (coverLeaf77))))
          (.split coordinateRow87
            (.split coordinateRow215
              (.split coordinateRow166
                (coverLeaf78)
                (coverLeaf79))
              (.split coordinateRow216
                (coverLeaf80)
                (coverLeaf81)))
            (.split coordinateRow217
              (.split coordinateRow195
                (coverLeaf82)
                (coverLeaf83))
              (.split coordinateRow218
                (coverLeaf84)
                (coverLeaf85)))))
/-- Affine cut subtree 3 assigning points of row 46 to simplices in the 9-atom cover, part 10. -/
noncomputable def certificate46Cover03 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow204
        (.split coordinateRow205
          (.split coordinateRow87
            (.split coordinateRow206
              (.split coordinateRow219
                (coverLeaf86)
                (.split coordinateRow220
                  (coverLeaf87)
                  (coverLeaf88)))
              (.split coordinateRow219
                (coverLeaf89)
                (.split coordinateRow220
                  (coverLeaf90)
                  (coverLeaf91))))
            (.split coordinateRow221
              (.split coordinateRow208
                (coverLeaf92)
                (coverLeaf93))
              (.split coordinateRow222
                (coverLeaf94)
                (coverLeaf95))))
          (.split coordinateRow86
            (.split coordinateRow87
              (.split coordinateRow219
                (coverLeaf96)
                (.split coordinateRow220
                  (coverLeaf97)
                  (coverLeaf98)))
              (.split coordinateRow221
                (.split coordinateRow208
                  (coverLeaf99)
                  (coverLeaf100))
                (.split coordinateRow222
                  (coverLeaf101)
                  (coverLeaf102))))
            (.split coordinateRow208
              (.split coordinateRow211
                (coverLeaf103)
                (coverLeaf104))
              (.split coordinateRow221
                (coverLeaf105)
                (.split coordinateRow222
                  (coverLeaf106)
                  (coverLeaf107))))))
        (.split ![-69, -169, -269, -69, 131, -69, 31, 131, -69]
          (.split coordinateRow87
            (.split coordinateRow216
              (.split coordinateRow215
                (.split coordinateRow166
                  (coverLeaf108)
                  (coverLeaf109))
                (coverLeaf110))
              (.split coordinateRow212
                (.split coordinateRow213
                  (coverLeaf111)
                  (coverLeaf112))
                (.split ![-69, 31, -69, -69, 131, -269, 31, 131, -69]
                  (coverLeaf113)
                  (coverLeaf114))))
            (.split coordinateRow217
              (.split coordinateRow195
                (coverLeaf115)
                (coverLeaf116))
              (.split coordinateRow218
                (coverLeaf117)
                (coverLeaf118))))
          (.split coordinateRow212
            (.split coordinateRow213
              (.split coordinateRow219
                (coverLeaf119)
                (.split coordinateRow220
                  (coverLeaf120)
                  (coverLeaf121)))
              (.split coordinateRow219
                (coverLeaf122)
                (.split coordinateRow220
                  (coverLeaf123)
                  (coverLeaf124))))
            (.split coordinateRow87
              (.split coordinateRow219
                (coverLeaf125)
                (.split coordinateRow220
                  (coverLeaf126)
                  (coverLeaf127)))
              (.split coordinateRow221
                (.split ![-69, -69, -169, -69, 131, -169, 31, 131, -69]
                  (coverLeaf128)
                  (coverLeaf129))
                (.split coordinateRow222
                  (coverLeaf130)
                  (coverLeaf131))))))
/-- Affine cut subtree 1 assigning points of row 46 to simplices in the 9-atom cover, part 10. -/
noncomputable def certificate46Cover01 : CubeRootPolytopeCutTree 8 := .split certificate46Cut01 certificate46Cover02 certificate46Cover03
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 46 in the 9-atom cover, part 10. -/
noncomputable def certificate46 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 46, [.gapLower 4, .subset 131, .subset 62, .subset 63, .subset 144, .gapLower 1, .gapLower 0, .gapLower 7, .subset 113, .subset 87, .gapLower 2],
    (simplexGroup04 ++
      simplexGroup05 ++
      simplexGroup06 ++
      simplexGroup07 ++
      simplexGroup08),
    certificate46Cover01⟩

end LeanGoldbach.CubeRootNinePolytopePart10
