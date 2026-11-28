/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part33.Data02

namespace LeanGoldbach.CubeRootNinePolytopePart33

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 105 in the 9-atom cover, part 33. -/
noncomputable def certificate105 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 105, [.subset 79, .subset 83, .subset 145, .subset 135, .subset 55, .subset 47, .subset 60, .gapLower 0, .subset 160, .gapLower 1, .gapLower 2, .subset 97, .gapLower 7],
    (simplexGroup01 ++
      simplexGroup02 ++
      simplexGroup03),
    .split ![131, -69, -269, -69, -69, -69, 331, -269, 131]
      (.split coordinateRow33
        (.split coordinateRow42
          (.split coordinateRow75
            (.split coordinateRow76
              (coverLeaf0)
              (.split coordinateRow77
                (coverLeaf1)
                (coverLeaf2)))
            (.split coordinateRow77
              (coverLeaf3)
              (.split ![-1, 0, -3, 0, 0, 0, 1, -1, 1]
                (coverLeaf4)
                (coverLeaf5))))
          (.split coordinateRow76
            (.split coordinateRow78
              (coverLeaf6)
              (coverLeaf7))
            (.split coordinateRow75
              (coverLeaf8)
              (coverLeaf9))))
        (.split coordinateRow69
          (.split coordinateRow42
            (.split coordinateRow78
              (coverLeaf10)
              (coverLeaf11))
            (.split coordinateRow79
              (.split coordinateRow80
                (coverLeaf12)
                (coverLeaf13))
              (coverLeaf14)))
          (.split coordinateRow81
            (.split coordinateRow47
              (.split ![-269, -69, -269, -69, -69, -69, -69, 131, 131]
                (coverLeaf15)
                (coverLeaf16))
              (.split coordinateRow79
                (coverLeaf17)
                (coverLeaf18)))
            (.split coordinateRow79
              (.split coordinateRow59
                (coverLeaf19)
                (coverLeaf20))
              (coverLeaf21)))))
      (.split ![0, -1, -1, 0, -1, 0, 1, -1, 1]
        (.split coordinateRow79
          (.split coordinateRow78
            (.split coordinateRow76
              (coverLeaf22)
              (.split coordinateRow75
                (coverLeaf23)
                (coverLeaf24)))
            (.split coordinateRow33
              (.split coordinateRow82
                (coverLeaf25)
                (coverLeaf26))
              (coverLeaf27)))
          (.split coordinateRow80
            (.split coordinateRow82
              (coverLeaf28)
              (coverLeaf29))
            (.split coordinateRow69
              (coverLeaf30)
              (.split coordinateRow81
                (coverLeaf31)
                (coverLeaf32)))))
        (.split coordinateRow78
          (.split coordinateRow83
            (.split coordinateRow76
              (coverLeaf33)
              (.split coordinateRow75
                (coverLeaf34)
                (coverLeaf35)))
            (.split coordinateRow76
              (coverLeaf36)
              (.split coordinateRow75
                (coverLeaf37)
                (coverLeaf38))))
          (.split coordinateRow83
            (.split coordinateRow79
              (coverLeaf39)
              (coverLeaf40))
            (.split coordinateRow79
              (coverLeaf41)
              (.split ![-1, -1, -1, 0, -1, 0, 0, 1, 0]
                (coverLeaf42)
                (coverLeaf43))))))⟩
/-- The list of simplices charged together as group 4 of the 9-atom cover, part 33. -/
noncomputable def simplexGroup04 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex38, quadratureSimplex39, quadratureSimplex40, quadratureSimplex41, quadratureSimplex42, quadratureSimplex43, quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47, quadratureSimplex48, quadratureSimplex49, quadratureSimplex50, quadratureSimplex51, quadratureSimplex52, quadratureSimplex53]
/-- The list of simplices charged together as group 5 of the 9-atom cover, part 33. -/
noncomputable def simplexGroup05 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex54, quadratureSimplex55, quadratureSimplex56, quadratureSimplex57, quadratureSimplex58, quadratureSimplex59, quadratureSimplex60, quadratureSimplex61, quadratureSimplex62, quadratureSimplex63, quadratureSimplex64, quadratureSimplex65, quadratureSimplex66, quadratureSimplex67, quadratureSimplex68, quadratureSimplex69]
/-- The list of simplices charged together as group 6 of the 9-atom cover, part 33. -/
noncomputable def simplexGroup06 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex70, quadratureSimplex71, quadratureSimplex72, quadratureSimplex73, quadratureSimplex74, quadratureSimplex75, quadratureSimplex76, quadratureSimplex77, quadratureSimplex78, quadratureSimplex79, quadratureSimplex80]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 106 in the 9-atom cover, part 33. -/
noncomputable def certificate106 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 106, [.subset 79, .subset 135, .subset 259, .gapLower 4, .subset 192, .subset 55, .subset 83, .gapLower 1, .gapLower 0, .subset 112, .subset 272, .subset 145, .gapLower 2],
    (simplexGroup04 ++
      simplexGroup05 ++
      simplexGroup06),
    .split ![0, -1, -1, 0, 1, 0, 0, 0, 0]
      (.split ![1, 1, 0, 0, -1, 0, 0, 0, 0]
        (.split ![0, 2, 0, 0, -1, 0, 0, 0, 0]
          (.split coordinateRow166
            (.split coordinateRow167
              (coverLeaf44)
              (.split coordinateRow168
                (coverLeaf45)
                (coverLeaf46)))
            (.split coordinateRow169
              (coverLeaf47)
              (.split coordinateRow170
                (coverLeaf48)
                (coverLeaf49))))
          (.split coordinateRow166
            (.split coordinateRow168
              (coverLeaf50)
              (.split coordinateRow171
                (coverLeaf51)
                (coverLeaf52)))
            (.split coordinateRow169
              (coverLeaf53)
              (.split coordinateRow170
                (coverLeaf54)
                (coverLeaf55)))))
        (.split ![1, 1, 0, 0, 0, -1, 0, 0, 0]
          (.split coordinateRow171
            (.split coordinateRow172
              (.split coordinateRow173
                (coverLeaf56)
                (coverLeaf57))
              (coverLeaf58))
            (.split coordinateRow169
              (coverLeaf59)
              (.split coordinateRow170
                (coverLeaf60)
                (coverLeaf61))))
          (.split coordinateRow172
            (.split coordinateRow173
              (coverLeaf62)
              (.split ![69, 69, 69, 69, -131, 269, -131, -131, 69]
                (coverLeaf63)
                (coverLeaf64)))
            (.split coordinateRow171
              (coverLeaf65)
              (.split ![1, 1, 1, 0, 0, 0, -1, 0, 0]
                (coverLeaf66)
                (coverLeaf67))))))
      (.split ![131, 131, -69, -69, -269, -69, 131, 131, -69]
        (.split coordinateRow174
          (.split coordinateRow175
            (.split coordinateRow167
              (.split ![69, 69, 469, 69, -131, 69, -131, -131, 69]
                (coverLeaf68)
                (coverLeaf69))
              (coverLeaf70))
            (.split coordinateRow167
              (.split coordinateRow176
                (coverLeaf71)
                (coverLeaf72))
              (coverLeaf73)))
          (.split ![-69, 331, -269, -269, -69, -69, 131, 131, -69]
            (.split coordinateRow176
              (coverLeaf74)
              (coverLeaf75))
            (.split ![131, 131, -269, -269, -69, -69, 131, 131, -69]
              (coverLeaf76)
              (.split coordinateRow177
                (coverLeaf77)
                (coverLeaf78)))))
        (.split coordinateRow175
          (.split coordinateRow178
            (coverLeaf79)
            (.split coordinateRow170
              (coverLeaf80)
              (coverLeaf81)))
          (.split coordinateRow178
            (.split coordinateRow174
              (coverLeaf82)
              (.split coordinateRow177
                (coverLeaf83)
                (coverLeaf84)))
            (.split ![0, 0, 0, -1, 1, 1, -1, 0, 0]
              (.split coordinateRow170
                (coverLeaf85)
                (.split ![0, 0, -1, 0, 1, 1, -1, 0, 0]
                  (coverLeaf86)
                  (coverLeaf87)))
              (.split coordinateRow174
                (coverLeaf88)
                (.split ![131, 131, 131, 131, -269, -269, 131, 131, -69]
                  (coverLeaf89)
                  (coverLeaf90)))))))⟩
/-- The list of simplices charged together as group 7 of the 9-atom cover, part 33. -/
noncomputable def simplexGroup07 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex81, quadratureSimplex82, quadratureSimplex83, quadratureSimplex84, quadratureSimplex85, quadratureSimplex86, quadratureSimplex87, quadratureSimplex88]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 107 in the 9-atom cover, part 33. -/
noncomputable def certificate107 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 107, [.subset 55, .gapLower 0, .subset 47, .subset 71, .gapLower 1, .subset 60, .gapLower 6, .gapLower 4, .gapLower 7, .subset 81, .gapLower 2],
    (simplexGroup07),
    .split ![331, -69, 131, -69, 331, -69, 331, -269, -269]
      (.split ![-131, -131, -131, 69, -331, 69, -331, 469, 69]
        (.split ![131, 131, 131, -69, 331, -69, 331, -269, -269]
          (coverLeaf91)
          (coverLeaf92))
        (.split ![-131, -131, -131, 69, -331, 69, 69, 69, 69]
          (coverLeaf93)
          (coverLeaf94)))
      (.split ![31, -69, -169, -69, 31, -69, 31, 31, 31]
        (.split ![-69, 31, -169, -69, 31, -69, 31, 31, 31]
          (coverLeaf95)
          (coverLeaf96))
        (.split ![69, 69, 269, 69, 69, 69, 69, -131, -131]
          (coverLeaf97)
          (coverLeaf98)))⟩
/-- The list of simplices charged together as group 8 of the 9-atom cover, part 33. -/
noncomputable def simplexGroup08 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex89, quadratureSimplex90, quadratureSimplex91, quadratureSimplex92]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 108 in the 9-atom cover, part 33. -/
noncomputable def certificate108 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 108, [.gapLower 2, .subset 47, .subset 270, .gapLower 1, .subset 51, .gapLower 7, .gapLower 6, .gapLower 5, .subset 280, .gapLower 0],
    (simplexGroup08),
    .split coordinateRow218
      (.split ![-131, -131, -331, 69, 69, -131, 69, 69, 69]
        (coverLeaf99)
        (coverLeaf100))
      (.split ![0, 1, 1, 0, -1, 0, 0, 0, 0]
        (coverLeaf101)
        (coverLeaf102))⟩
/-- The list of simplices charged together as group 9 of the 9-atom cover, part 33. -/
noncomputable def simplexGroup09 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex93, quadratureSimplex94, quadratureSimplex95, quadratureSimplex96, quadratureSimplex97, quadratureSimplex98, quadratureSimplex99, quadratureSimplex100, quadratureSimplex101, quadratureSimplex102, quadratureSimplex103, quadratureSimplex104, quadratureSimplex105, quadratureSimplex106, quadratureSimplex107, quadratureSimplex108]
/-- The list of simplices charged together as group 10 of the 9-atom cover, part 33. -/
noncomputable def simplexGroup10 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex109]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 110 in the 9-atom cover, part 33. -/
noncomputable def certificate110 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 110, [.subset 145, .gapLower 5, .subset 139, .gapLower 1, .subset 160, .gapLower 0, .subset 97, .subset 47, .subset 51, .gapLower 7, .subset 56],
    (simplexGroup09 ++
      simplexGroup10),
    .split ![0, -1, 0, 0, -1, 0, 1, 0, 0]
      (.split ![0, -1, -1, -1, 0, 0, 1, 0, 0]
        (.split ![-131, 69, 269, 69, 69, 69, -131, -131, 69]
          (.split ![1, 0, -1, 0, 0, -1, 1, 0, 0]
            (.split coordinateRow265
              (coverLeaf103)
              (coverLeaf104))
            (coverLeaf105))
          (.split coordinateRow265
            (coverLeaf106)
            (.split ![-131, 269, 69, 69, 69, 69, -131, -131, 69]
              (coverLeaf107)
              (coverLeaf108))))
        (.split coordinateRow266
          (.split coordinateRow267
            (coverLeaf109)
            (coverLeaf110))
          (.split coordinateRow268
            (coverLeaf111)
            (coverLeaf112))))
      (.split coordinateRow174
        (.split ![-131, -131, 269, 69, -131, 69, 69, -131, 69]
          (.split coordinateRow269
            (.split ![1, 1, -1, 0, 1, -1, 0, 0, 0]
              (coverLeaf113)
              (coverLeaf114))
            (.split coordinateRow270
              (coverLeaf115)
              (coverLeaf116)))
          (.split coordinateRow269
            (coverLeaf117)
            (.split coordinateRow270
              (coverLeaf118)
              (coverLeaf119))))
        (.split coordinateRow266
          (.split coordinateRow267
            (coverLeaf120)
            (coverLeaf121))
          (.split coordinateRow268
            (coverLeaf122)
            (coverLeaf123))))⟩

end LeanGoldbach.CubeRootNinePolytopePart33
