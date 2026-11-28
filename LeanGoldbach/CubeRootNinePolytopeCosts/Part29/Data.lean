/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part29.Data02

namespace LeanGoldbach.CubeRootNinePolytopePart29

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Affine cut subtree 2 assigning points of row 97 to simplices in the 9-atom cover, part 29. -/
noncomputable def certificate97Cover02 : CubeRootPolytopeCutTree 8 :=
  .split ![31, -169, -69, 131, -69, -169, 31, 31, 31]
        (.split coordinateRow102
          (.split ![69, 69, 69, -131, 169, 69, -31, -31, -31]
            (.split ![31, -169, -69, 131, -169, -69, 31, 31, 31]
              (.split coordinateRow103
                (coverLeaf0)
                (.split ![169, 169, 69, -131, 69, 69, -31, -31, -31]
                  (coverLeaf1)
                  (coverLeaf2)))
              (.split coordinateRow104
                (coverLeaf3)
                (coverLeaf4)))
            (.split ![-1, -1, 0, -1, 2, 0, 0, 0, 0]
              (coverLeaf5)
              (.split ![-31, -31, 69, -131, 269, 69, -31, -31, -31]
                (coverLeaf6)
                (coverLeaf7))))
          (.split coordinateRow105
            (.split ![-269, -69, -69, 31, 31, -69, 31, 31, 31]
              (.split ![-269, -69, -69, -69, 131, -69, 31, 31, 31]
                (coverLeaf8)
                (coverLeaf9))
              (.split coordinateRow103
                (coverLeaf10)
                (coverLeaf11)))
            (.split coordinateRow106
              (.split coordinateRow107
                (coverLeaf12)
                (.split coordinateRow108
                  (coverLeaf13)
                  (coverLeaf14)))
              (.split coordinateRow108
                (.split coordinateRow107
                  (coverLeaf15)
                  (coverLeaf16))
                (.split coordinateRow109
                  (coverLeaf17)
                  (coverLeaf18))))))
        (.split ![169, 169, 69, -31, -131, 169, -31, -131, 69]
          (.split coordinateRow110
            (.split coordinateRow104
              (.split coordinateRow111
                (coverLeaf19)
                (coverLeaf20))
              (.split coordinateRow111
                (coverLeaf21)
                (.split ![-169, -169, -69, 131, 31, -169, 31, 131, -69]
                  (coverLeaf22)
                  (coverLeaf23))))
            (.split ![-69, -69, -69, 131, 31, -69, -69, 131, -69]
              (.split ![69, 69, 69, -31, -131, 69, 69, -131, 69]
                (coverLeaf24)
                (.split coordinateRow112
                  (coverLeaf25)
                  (coverLeaf26)))
              (.split coordinateRow104
                (coverLeaf27)
                (coverLeaf28))))
          (.split coordinateRow103
            (.split ![-169, -169, -69, 31, 31, -69, 31, -69, 131]
              (.split coordinateRow109
                (coverLeaf29)
                (coverLeaf30))
              (.split coordinateRow106
                (coverLeaf31)
                (coverLeaf32)))
            (.split coordinateRow111
              (.split coordinateRow102
                (.split coordinateRow104
                  (coverLeaf33)
                  (coverLeaf34))
                (.split coordinateRow105
                  (coverLeaf35)
                  (coverLeaf36)))
              (.split coordinateRow110
                (.split ![169, 169, 69, -31, -31, 69, -31, -131, 69]
                  (coverLeaf37)
                  (coverLeaf38))
                (.split coordinateRow112
                  (coverLeaf39)
                  (coverLeaf40))))))
/-- Affine cut subtree 3 assigning points of row 97 to simplices in the 9-atom cover, part 29. -/
noncomputable def certificate97Cover03 : CubeRootPolytopeCutTree 8 :=
  .split ![331, 131, -69, -69, -69, -69, -69, 131, -69]
        (.split ![0, 0, 0, -2, 0, 0, 1, -1, 1]
          (.split ![1, -1, 0, 2, 0, 0, -1, 1, -1]
            (.split coordinateRow113
              (.split ![131, 331, -69, -469, -69, -69, 131, -69, 131]
                (coverLeaf41)
                (coverLeaf42))
              (coverLeaf43))
            (.split coordinateRow114
              (.split coordinateRow115
                (coverLeaf44)
                (coverLeaf45))
              (coverLeaf46)))
          (.split coordinateRow113
            (.split coordinateRow116
              (.split coordinateRow117
                (coverLeaf47)
                (coverLeaf48))
              (.split coordinateRow118
                (coverLeaf49)
                (coverLeaf50)))
            (.split coordinateRow116
              (.split coordinateRow117
                (coverLeaf51)
                (coverLeaf52))
              (.split coordinateRow118
                (coverLeaf53)
                (coverLeaf54)))))
        (.split ![331, 131, -69, 131, -269, -69, -69, 131, -69]
          (.split coordinateRow119
            (.split coordinateRow114
              (.split coordinateRow115
                (coverLeaf55)
                (coverLeaf56))
              (coverLeaf57))
            (.split ![331, 131, -69, 131, -169, 31, -169, 231, -169]
              (.split coordinateRow116
                (coverLeaf58)
                (.split coordinateRow118
                  (coverLeaf59)
                  (coverLeaf60)))
              (.split ![431, 31, -69, 131, -69, -69, -169, 231, -169]
                (.split ![-331, -131, 69, -131, 69, 69, 169, -231, 169]
                  (coverLeaf61)
                  (coverLeaf62))
                (.split ![531, -69, -69, 331, -69, -69, -269, 331, -269]
                  (coverLeaf63)
                  (coverLeaf64)))))
          (.split ![-231, -231, 69, -131, 469, 69, -31, -31, -31]
            (.split ![331, 131, -69, 131, -369, -169, 31, 31, 31]
              (.split ![331, 131, -69, 131, -469, -69, 31, 31, 31]
                (coverLeaf65)
                (coverLeaf66))
              (.split coordinateRow118
                (.split ![331, 131, -69, 131, -369, -169, 31, 131, -69]
                  (coverLeaf67)
                  (coverLeaf68))
                (coverLeaf69)))
            (.split coordinateRow115
              (.split coordinateRow114
                (coverLeaf70)
                (coverLeaf71))
              (.split ![-231, -231, 69, -31, 369, 69, -31, -31, -31]
                (coverLeaf72)
                (.split coordinateRow119
                  (coverLeaf73)
                  (coverLeaf74))))))
/-- Affine cut subtree 1 assigning points of row 97 to simplices in the 9-atom cover, part 29. -/
noncomputable def certificate97Cover01 : CubeRootPolytopeCutTree 8 := .split certificate97Cut01 certificate97Cover02 certificate97Cover03
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 97 in the 9-atom cover, part 29. -/
noncomputable def certificate97 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 97, [.subset 135, .subset 60, .subset 71, .gapLower 3, .subset 55, .subset 59, .subset 137, .subset 75, .gapLower 4, .gapLower 0, .gapLower 7, .subset 88, .gapLower 1],
    (simplexGroup01 ++
      simplexGroup02 ++
      simplexGroup03 ++
      simplexGroup04),
    certificate97Cover01⟩
/-- The list of simplices charged together as group 5 of the 9-atom cover, part 29. -/
noncomputable def simplexGroup05 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex62, quadratureSimplex63, quadratureSimplex64, quadratureSimplex65, quadratureSimplex66, quadratureSimplex67, quadratureSimplex68, quadratureSimplex69, quadratureSimplex70, quadratureSimplex71, quadratureSimplex72, quadratureSimplex73, quadratureSimplex74, quadratureSimplex75, quadratureSimplex76, quadratureSimplex77]
/-- The list of simplices charged together as group 6 of the 9-atom cover, part 29. -/
noncomputable def simplexGroup06 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex78, quadratureSimplex79, quadratureSimplex80, quadratureSimplex81, quadratureSimplex82, quadratureSimplex83, quadratureSimplex84, quadratureSimplex85, quadratureSimplex86, quadratureSimplex87, quadratureSimplex88, quadratureSimplex89, quadratureSimplex90, quadratureSimplex91, quadratureSimplex92, quadratureSimplex93]
/-- The list of simplices charged together as group 7 of the 9-atom cover, part 29. -/
noncomputable def simplexGroup07 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex94, quadratureSimplex95, quadratureSimplex96, quadratureSimplex97]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 98 in the 9-atom cover, part 29. -/
noncomputable def certificate98 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 98, [.gapLower 6, .subset 47, .gapLower 2, .gapLower 1, .subset 56, .subset 51, .subset 81, .subset 79, .gapLower 7, .subset 96, .gapLower 0],
    (simplexGroup05 ++
      simplexGroup06 ++
      simplexGroup07),
    .split ![-69, -69, -69, -269, -69, -69, -69, 131, 131]
      (.split coordinateRow188
        (.split coordinateRow189
          (.split ![69, 269, 69, 69, 69, 69, 69, -131, -131]
            (.split coordinateRow190
              (coverLeaf75)
              (coverLeaf76))
            (.split coordinateRow191
              (coverLeaf77)
              (coverLeaf78)))
          (.split coordinateRow190
            (.split coordinateRow192
              (coverLeaf79)
              (coverLeaf80))
            (coverLeaf81)))
        (.split coordinateRow193
          (.split coordinateRow194
            (.split coordinateRow192
              (coverLeaf82)
              (coverLeaf83))
            (.split coordinateRow189
              (coverLeaf84)
              (coverLeaf85)))
          (.split coordinateRow194
            (.split coordinateRow192
              (coverLeaf86)
              (coverLeaf87))
            (.split coordinateRow189
              (coverLeaf88)
              (.split coordinateRow195
                (coverLeaf89)
                (coverLeaf90))))))
      (.split coordinateRow192
        (.split coordinateRow193
          (.split coordinateRow196
            (.split coordinateRow194
              (coverLeaf91)
              (coverLeaf92))
            (.split coordinateRow188
              (coverLeaf93)
              (coverLeaf94)))
          (.split coordinateRow194
            (.split coordinateRow197
              (.split coordinateRow196
                (coverLeaf95)
                (coverLeaf96))
              (coverLeaf97))
            (.split coordinateRow195
              (.split coordinateRow197
                (coverLeaf98)
                (coverLeaf99))
              (coverLeaf100))))
        (.split coordinateRow193
          (.split coordinateRow188
            (.split coordinateRow190
              (.split coordinateRow198
                (coverLeaf101)
                (coverLeaf102))
              (coverLeaf103))
            (.split coordinateRow196
              (coverLeaf104)
              (.split coordinateRow198
                (coverLeaf105)
                (coverLeaf106))))
          (.split coordinateRow196
            (.split coordinateRow197
              (coverLeaf107)
              (coverLeaf108))
            (.split coordinateRow198
              (coverLeaf109)
              (coverLeaf110)))))⟩
/-- The list of simplices charged together as group 8 of the 9-atom cover, part 29. -/
noncomputable def simplexGroup08 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex98, quadratureSimplex99, quadratureSimplex100, quadratureSimplex101, quadratureSimplex102, quadratureSimplex103, quadratureSimplex104, quadratureSimplex105, quadratureSimplex106, quadratureSimplex107, quadratureSimplex108, quadratureSimplex109, quadratureSimplex110, quadratureSimplex111, quadratureSimplex112, quadratureSimplex113]
/-- The list of simplices charged together as group 9 of the 9-atom cover, part 29. -/
noncomputable def simplexGroup09 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex114, quadratureSimplex115, quadratureSimplex116]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 99 in the 9-atom cover, part 29. -/
noncomputable def certificate99 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 99, [.subset 55, .subset 79, .subset 263, .gapLower 1, .gapLower 0, .subset 47, .subset 83, .subset 273, .subset 60, .gapLower 2, .gapLower 6, .subset 96],
    (simplexGroup08 ++
      simplexGroup09),
    .split ![0, 0, -2, 0, 1, 0, 0, 0, 0]
      (.split coordinateRow237
        (.split coordinateRow238
          (.split coordinateRow239
            (coverLeaf111)
            (coverLeaf112))
          (.split ![-31, 69, 169, 69, -31, 69, -31, -31, -31]
            (.split coordinateRow239
              (coverLeaf113)
              (coverLeaf114))
            (.split coordinateRow191
              (coverLeaf115)
              (coverLeaf116))))
        (.split coordinateRow240
          (.split coordinateRow238
            (coverLeaf117)
            (coverLeaf118))
          (.split coordinateRow241
            (.split coordinateRow242
              (coverLeaf119)
              (coverLeaf120))
            (coverLeaf121))))
      (.split ![0, 0, 0, -1, 1, 1, -1, 0, 0]
        (.split coordinateRow240
          (.split coordinateRow239
            (coverLeaf122)
            (.split coordinateRow237
              (coverLeaf123)
              (coverLeaf124)))
          (.split coordinateRow241
            (.split coordinateRow242
              (coverLeaf125)
              (coverLeaf126))
            (.split ![0, 0, -1, 0, 1, 1, -1, 0, 0]
              (coverLeaf127)
              (coverLeaf128))))
        (.split ![0, 0, -1, -1, 1, 0, 0, 0, 0]
          (.split coordinateRow239
            (coverLeaf129)
            (.split coordinateRow237
              (coverLeaf130)
              (coverLeaf131)))
          (.split ![-69, -69, -69, 131, -269, -69, 131, 131, -69]
            (.split ![-31, -31, -31, -31, 169, 69, -31, -31, -31]
              (coverLeaf132)
              (coverLeaf133))
            (.split ![-69, -69, -69, 131, -269, -69, 331, -69, -69]
              (coverLeaf134)
              (coverLeaf135)))))⟩

end LeanGoldbach.CubeRootNinePolytopePart29
