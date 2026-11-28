/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part16.Data02

namespace LeanGoldbach.CubeRootNinePolytopePart16

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 66 in the 9-atom cover, part 16. -/
noncomputable def certificate66 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 66, [.subset 112, .subset 63, .gapLower 1, .subset 83, .gapLower 0, .subset 192, .subset 79, .gapLower 2, .gapLower 4, .gapLower 6, .subset 257],
    (simplexGroup01 ++
      simplexGroup02 ++
      simplexGroup03),
    .split ![69, 69, -131, 269, -131, 269, -331, 69, 69]
      (.split coordinateRow70
        (.split coordinateRow71
          (.split coordinateRow72
            (.split coordinateRow73
              (coverLeaf0)
              (coverLeaf1))
            (.split coordinateRow74
              (coverLeaf2)
              (coverLeaf3)))
          (.split coordinateRow75
            (.split coordinateRow72
              (coverLeaf4)
              (.split coordinateRow74
                (coverLeaf5)
                (coverLeaf6)))
            (.split coordinateRow72
              (coverLeaf7)
              (.split coordinateRow74
                (coverLeaf8)
                (coverLeaf9)))))
        (.split coordinateRow76
          (.split coordinateRow73
            (.split coordinateRow75
              (coverLeaf10)
              (coverLeaf11))
            (.split coordinateRow71
              (coverLeaf12)
              (coverLeaf13)))
          (.split coordinateRow75
            (.split coordinateRow71
              (coverLeaf14)
              (coverLeaf15))
            (.split coordinateRow73
              (coverLeaf16)
              (coverLeaf17)))))
      (.split coordinateRow72
        (.split coordinateRow70
          (.split coordinateRow77
            (coverLeaf18)
            (.split coordinateRow78
              (coverLeaf19)
              (coverLeaf20)))
          (.split coordinateRow76
            (.split coordinateRow77
              (coverLeaf21)
              (.split coordinateRow78
                (coverLeaf22)
                (coverLeaf23)))
            (.split coordinateRow77
              (coverLeaf24)
              (.split coordinateRow78
                (coverLeaf25)
                (coverLeaf26)))))
        (.split coordinateRow74
          (.split coordinateRow77
            (.split coordinateRow79
              (coverLeaf27)
              (coverLeaf28))
            (.split coordinateRow78
              (coverLeaf29)
              (coverLeaf30)))
          (.split coordinateRow79
            (.split coordinateRow77
              (coverLeaf31)
              (coverLeaf32))
            (.split coordinateRow78
              (coverLeaf33)
              (coverLeaf34)))))⟩
/-- The list of simplices charged together as group 4 of the 9-atom cover, part 16. -/
noncomputable def simplexGroup04 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex35, quadratureSimplex36, quadratureSimplex37, quadratureSimplex38, quadratureSimplex39, quadratureSimplex40, quadratureSimplex41, quadratureSimplex42, quadratureSimplex43, quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47, quadratureSimplex48, quadratureSimplex49, quadratureSimplex50]
/-- The list of simplices charged together as group 5 of the 9-atom cover, part 16. -/
noncomputable def simplexGroup05 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex51, quadratureSimplex52, quadratureSimplex53, quadratureSimplex54, quadratureSimplex55, quadratureSimplex56, quadratureSimplex57, quadratureSimplex58, quadratureSimplex59, quadratureSimplex60, quadratureSimplex61, quadratureSimplex62, quadratureSimplex63, quadratureSimplex64, quadratureSimplex65, quadratureSimplex66]
/-- The list of simplices charged together as group 6 of the 9-atom cover, part 16. -/
noncomputable def simplexGroup06 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex67, quadratureSimplex68, quadratureSimplex69, quadratureSimplex70, quadratureSimplex71, quadratureSimplex72, quadratureSimplex73, quadratureSimplex74]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 67 in the 9-atom cover, part 16. -/
noncomputable def certificate67 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 67, [.subset 79, .subset 63, .gapLower 2, .gapLower 1, .gapLower 0, .subset 259, .subset 62, .subset 272, .subset 83, .gapLower 6, .subset 97],
    (simplexGroup04 ++
      simplexGroup05 ++
      simplexGroup06),
    .split coordinateRow137
      (.split coordinateRow160
        (.split coordinateRow161
          (.split coordinateRow162
            (.split coordinateRow163
              (coverLeaf35)
              (coverLeaf36))
            (.split coordinateRow164
              (coverLeaf37)
              (coverLeaf38)))
          (.split coordinateRow163
            (.split coordinateRow164
              (coverLeaf39)
              (coverLeaf40))
            (.split coordinateRow162
              (coverLeaf41)
              (coverLeaf42))))
        (.split coordinateRow164
          (.split coordinateRow162
            (.split coordinateRow130
              (coverLeaf43)
              (.split coordinateRow165
                (coverLeaf44)
                (coverLeaf45)))
            (.split coordinateRow130
              (coverLeaf46)
              (.split coordinateRow165
                (coverLeaf47)
                (coverLeaf48))))
          (.split coordinateRow130
            (.split coordinateRow163
              (coverLeaf49)
              (coverLeaf50))
            (.split coordinateRow165
              (coverLeaf51)
              (coverLeaf52)))))
      (.split coordinateRow130
        (.split coordinateRow166
          (.split coordinateRow167
            (.split coordinateRow161
              (coverLeaf53)
              (.split coordinateRow160
                (coverLeaf54)
                (coverLeaf55)))
            (.split coordinateRow161
              (coverLeaf56)
              (.split coordinateRow160
                (coverLeaf57)
                (coverLeaf58))))
          (.split coordinateRow168
            (.split coordinateRow161
              (coverLeaf59)
              (.split coordinateRow160
                (coverLeaf60)
                (coverLeaf61)))
            (.split coordinateRow161
              (coverLeaf62)
              (.split coordinateRow160
                (coverLeaf63)
                (coverLeaf64)))))
        (.split coordinateRow165
          (.split coordinateRow167
            (.split coordinateRow163
              (coverLeaf65)
              (coverLeaf66))
            (.split coordinateRow166
              (coverLeaf67)
              (.split coordinateRow168
                (coverLeaf68)
                (coverLeaf69))))
          (.split coordinateRow163
            (.split coordinateRow166
              (coverLeaf70)
              (.split coordinateRow168
                (coverLeaf71)
                (coverLeaf72)))
            (.split coordinateRow167
              (coverLeaf73)
              (coverLeaf74)))))⟩
/-- The list of simplices charged together as group 7 of the 9-atom cover, part 16. -/
noncomputable def simplexGroup07 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex75, quadratureSimplex76, quadratureSimplex77, quadratureSimplex78, quadratureSimplex79, quadratureSimplex80, quadratureSimplex81, quadratureSimplex82, quadratureSimplex83, quadratureSimplex84, quadratureSimplex85, quadratureSimplex86, quadratureSimplex87, quadratureSimplex88, quadratureSimplex89, quadratureSimplex90]
/-- The list of simplices charged together as group 8 of the 9-atom cover, part 16. -/
noncomputable def simplexGroup08 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex91, quadratureSimplex92, quadratureSimplex93, quadratureSimplex94, quadratureSimplex95, quadratureSimplex96, quadratureSimplex97, quadratureSimplex98, quadratureSimplex99, quadratureSimplex100, quadratureSimplex101, quadratureSimplex102, quadratureSimplex103, quadratureSimplex104, quadratureSimplex105, quadratureSimplex106]
/-- The list of simplices charged together as group 9 of the 9-atom cover, part 16. -/
noncomputable def simplexGroup09 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex107, quadratureSimplex108, quadratureSimplex109, quadratureSimplex110, quadratureSimplex111, quadratureSimplex112, quadratureSimplex113, quadratureSimplex114, quadratureSimplex115, quadratureSimplex116, quadratureSimplex117, quadratureSimplex118, quadratureSimplex119, quadratureSimplex120, quadratureSimplex121, quadratureSimplex122]
/-- The list of simplices charged together as group 10 of the 9-atom cover, part 16. -/
noncomputable def simplexGroup10 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex123]
/-- Affine form for split 1 of table row 68 in the 9-atom cover, part 16, with opposite signs on the two branches. -/
noncomputable def certificate68Cut01 : CubeRootCellForm 8 :=
  ![2, 0, 0, 0, -1, 0, 0, 0, 0]
/-- Affine cut subtree 2 assigning points of row 68 to simplices in the 9-atom cover, part 16. -/
noncomputable def certificate68Cover02 : CubeRootPolytopeCutTree 8 :=
  .split ![0, 2, 0, 0, -1, 0, 0, 0, 0]
        (.split ![-131, -331, 69, -131, 69, 69, -131, 69, 69]
          (.split coordinateRow253
            (.split coordinateRow254
              (coverLeaf75)
              (.split coordinateRow255
                (coverLeaf76)
                (coverLeaf77)))
            (.split coordinateRow256
              (.split coordinateRow257
                (coverLeaf78)
                (coverLeaf79))
              (.split coordinateRow258
                (coverLeaf80)
                (coverLeaf81))))
          (.split coordinateRow254
            (.split coordinateRow256
              (.split coordinateRow257
                (coverLeaf82)
                (coverLeaf83))
              (.split coordinateRow258
                (coverLeaf84)
                (coverLeaf85)))
            (.split coordinateRow253
              (.split coordinateRow255
                (coverLeaf86)
                (coverLeaf87))
              (coverLeaf88))))
        (.split ![-1, -1, 0, 0, 1, 0, 0, 0, 0]
          (.split coordinateRow259
            (.split ![-131, 269, -131, -131, -331, -131, 69, 69, 69]
              (coverLeaf89)
              (.split coordinateRow260
                (coverLeaf90)
                (coverLeaf91)))
            (.split coordinateRow261
              (.split coordinateRow79
                (coverLeaf92)
                (coverLeaf93))
              (.split coordinateRow258
                (coverLeaf94)
                (coverLeaf95))))
          (.split coordinateRow253
            (.split coordinateRow254
              (.split coordinateRow255
                (coverLeaf96)
                (coverLeaf97))
              (coverLeaf98))
            (.split coordinateRow256
              (.split coordinateRow257
                (coverLeaf99)
                (coverLeaf100))
              (.split coordinateRow258
                (coverLeaf101)
                (coverLeaf102)))))
/-- Affine cut subtree 3 assigning points of row 68 to simplices in the 9-atom cover, part 16. -/
noncomputable def certificate68Cover03 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow79
        (.split coordinateRow262
          (.split coordinateRow263
            (.split coordinateRow260
              (.split coordinateRow259
                (coverLeaf103)
                (coverLeaf104))
              (.split coordinateRow264
                (coverLeaf105)
                (coverLeaf106)))
            (.split coordinateRow265
              (.split coordinateRow264
                (coverLeaf107)
                (coverLeaf108))
              (.split ![269, 69, 69, -131, -131, 269, -331, 69, 69]
                (coverLeaf109)
                (coverLeaf110))))
          (.split coordinateRow265
            (.split coordinateRow264
              (coverLeaf111)
              (coverLeaf112))
            (.split ![0, -1, 1, 0, 0, 2, -1, 0, 0]
              (coverLeaf113)
              (.split ![0, 0, 0, 0, 0, 2, -1, 0, 0]
                (coverLeaf114)
                (coverLeaf115)))))
        (.split coordinateRow261
          (.split ![-269, -69, -69, 131, 531, 131, -69, -69, -69]
            (.split coordinateRow262
              (coverLeaf116)
              (coverLeaf117))
            (.split coordinateRow263
              (coverLeaf118)
              (coverLeaf119)))
          (.split coordinateRow258
            (.split coordinateRow263
              (coverLeaf120)
              (.split coordinateRow262
                (coverLeaf121)
                (coverLeaf122)))
            (.split coordinateRow263
              (coverLeaf123)
              (.split coordinateRow262
                (coverLeaf124)
                (coverLeaf125)))))
/-- Affine cut subtree 1 assigning points of row 68 to simplices in the 9-atom cover, part 16. -/
noncomputable def certificate68Cover01 : CubeRootPolytopeCutTree 8 := .split certificate68Cut01 certificate68Cover02 certificate68Cover03
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 68 in the 9-atom cover, part 16. -/
noncomputable def certificate68 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 68, [.subset 63, .subset 79, .subset 139, .subset 257, .gapLower 0, .subset 135, .subset 152, .subset 192, .subset 89, .gapLower 1, .gapLower 4, .gapLower 3],
    (simplexGroup07 ++
      simplexGroup08 ++
      simplexGroup09 ++
      simplexGroup10),
    certificate68Cover01⟩

end LeanGoldbach.CubeRootNinePolytopePart16
