/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part16.Data02

namespace LeanGoldbach.CubeRootEightPolytopePart16

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 97 in the 8-atom cover, part 16. -/
def certificate97 : CubeRootPolytopeSimplexCertificate 7 :=
  ⟨rowAt 97, [.subset 73, .subset 71, .subset 43, .subset 131, .subset 96, .subset 29, .subset 44, .subset 39, .subset 70, .subset 132, .gapLower 0, .gapLower 3],
    (simplexGroup01 ++
      simplexGroup02 ++
      simplexGroup03 ++
      simplexGroup04),
    .split ![69, 269, 69, 69, -131, 69, 69, -131]
      (.split coordinateRow101
        (.split ![131, -69, 131, 131, -69, -269, -69, 131]
          (.split ![-131, 69, -131, 69, -131, 269, 69, -131]
            (.split ![69, 269, -131, 69, -131, 269, 269, -331]
              (.split coordinateRow102
                (coverLeaf0)
                (coverLeaf1))
              (.split coordinateRow103
                (coverLeaf2)
                (coverLeaf3)))
            (.split coordinateRow102
              (.split coordinateRow103
                (coverLeaf4)
                (coverLeaf5))
              (coverLeaf6)))
          (.split coordinateRow104
            (.split coordinateRow103
              (.split coordinateRow102
                (coverLeaf7)
                (coverLeaf8))
              (.split coordinateRow105
                (coverLeaf9)
                (coverLeaf10)))
            (.split coordinateRow105
              (.split coordinateRow103
                (coverLeaf11)
                (coverLeaf12))
              (.split coordinateRow106
                (coverLeaf13)
                (coverLeaf14)))))
        (.split ![-1, -1, 0, 0, 1, 1, -1, 0]
          (.split coordinateRow103
            (.split coordinateRow107
              (.split coordinateRow108
                (coverLeaf15)
                (coverLeaf16))
              (coverLeaf17))
            (.split ![1, 1, 1, 2, -1, 0, 0, -1]
              (.split coordinateRow107
                (coverLeaf18)
                (coverLeaf19))
              (.split coordinateRow108
                (coverLeaf20)
                (coverLeaf21))))
          (.split coordinateRow107
            (.split coordinateRow108
              (.split coordinateRow109
                (coverLeaf22)
                (coverLeaf23))
              (.split coordinateRow105
                (coverLeaf24)
                (.split coordinateRow106
                  (coverLeaf25)
                  (coverLeaf26))))
            (.split ![-69, -269, 131, 331, 131, 131, -269, -69]
              (coverLeaf27)
              (.split coordinateRow109
                (coverLeaf28)
                (coverLeaf29))))))
      (.split coordinateRow110
        (.split coordinateRow111
          (.split coordinateRow105
            (.split coordinateRow104
              (.split ![-31, 169, -31, -31, -31, 169, 69, -131]
                (coverLeaf30)
                (coverLeaf31))
              (coverLeaf32))
            (.split coordinateRow106
              (coverLeaf33)
              (coverLeaf34)))
          (.split coordinateRow101
            (.split ![69, 269, 269, -131, -131, -331, -131, 269]
              (.split coordinateRow112
                (coverLeaf35)
                (.split coordinateRow107
                  (coverLeaf36)
                  (coverLeaf37)))
              (.split coordinateRow104
                (coverLeaf38)
                (.split coordinateRow113
                  (coverLeaf39)
                  (coverLeaf40))))
            (.split coordinateRow108
              (.split coordinateRow107
                (.split ![69, 269, 269, 269, -131, 69, -131, -131]
                  (coverLeaf41)
                  (coverLeaf42))
                (coverLeaf43))
              (.split coordinateRow113
                (coverLeaf44)
                (coverLeaf45)))))
        (.split ![131, -69, -69, -69, -69, -269, 131, 131]
          (.split coordinateRow111
            (.split coordinateRow105
              (.split coordinateRow104
                (.split coordinateRow114
                  (coverLeaf46)
                  (coverLeaf47))
                (coverLeaf48))
              (.split coordinateRow106
                (coverLeaf49)
                (coverLeaf50)))
            (.split coordinateRow114
              (.split coordinateRow107
                (coverLeaf51)
                (coverLeaf52))
              (.split coordinateRow104
                (coverLeaf53)
                (coverLeaf54))))
          (.split coordinateRow107
            (.split coordinateRow104
              (.split coordinateRow101
                (.split coordinateRow112
                  (coverLeaf55)
                  (coverLeaf56))
                (coverLeaf57))
              (.split coordinateRow108
                (coverLeaf58)
                (.split ![131, -69, -269, -69, -69, -69, 331, -69]
                  (coverLeaf59)
                  (coverLeaf60))))
            (.split coordinateRow101
              (coverLeaf61)
              (coverLeaf62)))))⟩
/-- The list of simplices charged together as group 5 of the 8-atom cover, part 16. -/
def simplexGroup05 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex60, quadratureSimplex61, quadratureSimplex62, quadratureSimplex63, quadratureSimplex64, quadratureSimplex65, quadratureSimplex66, quadratureSimplex67, quadratureSimplex68, quadratureSimplex69, quadratureSimplex70, quadratureSimplex71, quadratureSimplex72, quadratureSimplex73, quadratureSimplex74, quadratureSimplex75]
/-- The list of simplices charged together as group 6 of the 8-atom cover, part 16. -/
def simplexGroup06 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex76, quadratureSimplex77, quadratureSimplex78, quadratureSimplex79, quadratureSimplex80, quadratureSimplex81, quadratureSimplex82, quadratureSimplex83]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 98 in the 8-atom cover, part 16. -/
def certificate98 : CubeRootPolytopeSimplexCertificate 7 :=
  ⟨rowAt 98, [.subset 73, .subset 71, .gapLower 4, .subset 27, .subset 39, .gapLower 1, .subset 44, .gapLower 6, .subset 48, .gapLower 0],
    (simplexGroup05 ++
      simplexGroup06),
    .split ![-1, -1, 0, -1, 0, 1, 0, 0]
      (.split ![-1, -1, 0, -1, 0, 1, -1, 1]
        (.split ![69, 269, 69, 69, -31, -31, 69, -131]
          (.split coordinateRow169
            (coverLeaf63)
            (.split coordinateRow170
              (coverLeaf64)
              (coverLeaf65)))
          (.split coordinateRow110
            (coverLeaf66)
            (.split ![131, -69, -69, 131, 31, -169, 131, -69]
              (coverLeaf67)
              (coverLeaf68))))
        (.split coordinateRow170
          (.split coordinateRow169
            (.split coordinateRow110
              (coverLeaf69)
              (coverLeaf70))
            (.split coordinateRow171
              (coverLeaf71)
              (coverLeaf72)))
          (.split coordinateRow171
            (coverLeaf73)
            (.split coordinateRow172
              (coverLeaf74)
              (coverLeaf75)))))
      (.split coordinateRow170
        (.split coordinateRow169
          (.split coordinateRow110
            (coverLeaf76)
            (coverLeaf77))
          (.split coordinateRow171
            (coverLeaf78)
            (.split coordinateRow173
              (coverLeaf79)
              (coverLeaf80))))
        (.split coordinateRow173
          (.split coordinateRow171
            (coverLeaf81)
            (.split coordinateRow172
              (coverLeaf82)
              (coverLeaf83)))
          (.split ![-131, -131, 269, -131, 69, 69, 69, -131]
            (.split coordinateRow172
              (coverLeaf84)
              (coverLeaf85))
            (coverLeaf86))))⟩
/-- The list of simplices charged together as group 7 of the 8-atom cover, part 16. -/
def simplexGroup07 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex84, quadratureSimplex85, quadratureSimplex86, quadratureSimplex87, quadratureSimplex88, quadratureSimplex89, quadratureSimplex90, quadratureSimplex91, quadratureSimplex92, quadratureSimplex93, quadratureSimplex94, quadratureSimplex95, quadratureSimplex96, quadratureSimplex97, quadratureSimplex98, quadratureSimplex99]
/-- The list of simplices charged together as group 8 of the 8-atom cover, part 16. -/
def simplexGroup08 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex100, quadratureSimplex101, quadratureSimplex102, quadratureSimplex103]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 99 in the 8-atom cover, part 16. -/
def certificate99 : CubeRootPolytopeSimplexCertificate 7 :=
  ⟨rowAt 99, [.subset 49, .gapLower 1, .subset 44, .gapLower 4, .subset 27, .gapLower 6, .subset 72, .subset 71, .gapLower 0],
    (simplexGroup07 ++
      simplexGroup08),
    .split ![-1, -1, 0, 0, -1, 0, 1, 0]
      (.split coordinateRow222
        (.split coordinateRow223
          (.split coordinateRow224
            (coverLeaf87)
            (coverLeaf88))
          (.split coordinateRow170
            (coverLeaf89)
            (coverLeaf90)))
        (.split coordinateRow170
          (.split coordinateRow223
            (coverLeaf91)
            (.split ![131, 131, -269, -69, 331, -69, -69, -69]
              (coverLeaf92)
              (coverLeaf93)))
          (.split coordinateRow225
            (coverLeaf94)
            (.split ![1, 1, 0, 0, 1, 0, 0, -1]
              (coverLeaf95)
              (coverLeaf96)))))
      (.split coordinateRow222
        (.split coordinateRow224
          (.split coordinateRow170
            (coverLeaf97)
            (.split coordinateRow226
              (coverLeaf98)
              (coverLeaf99)))
          (.split coordinateRow170
            (.split coordinateRow226
              (coverLeaf100)
              (coverLeaf101))
            (coverLeaf102)))
        (.split coordinateRow225
          (.split coordinateRow226
            (coverLeaf103)
            (coverLeaf104))
          (.split coordinateRow170
            (coverLeaf105)
            (coverLeaf106))))⟩
/-- The list of simplices charged together as group 9 of the 8-atom cover, part 16. -/
def simplexGroup09 : List (CubeRootPolytopeSimplex 7) :=
  [quadratureSimplex104, quadratureSimplex105, quadratureSimplex106, quadratureSimplex107, quadratureSimplex108, quadratureSimplex109, quadratureSimplex110, quadratureSimplex111, quadratureSimplex112, quadratureSimplex113, quadratureSimplex114, quadratureSimplex115, quadratureSimplex116, quadratureSimplex117, quadratureSimplex118]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 100 in the 8-atom cover, part 16. -/
def certificate100 : CubeRootPolytopeSimplexCertificate 7 :=
  ⟨rowAt 100, [.gapLower 3, .gapLower 1, .subset 27, .subset 28, .gapLower 6, .subset 72, .subset 71, .subset 41, .gapLower 0],
    (simplexGroup09),
    .split ![1, 0, 1, 1, 0, 0, 0, -1]
      (.split ![-131, 69, -131, -331, 69, 69, -131, 269]
        (.split coordinateRow262
          (.split coordinateRow263
            (coverLeaf107)
            (coverLeaf108))
          (coverLeaf109))
        (.split coordinateRow263
          (coverLeaf110)
          (.split coordinateRow107
            (coverLeaf111)
            (coverLeaf112))))
      (.split coordinateRow262
        (.split coordinateRow263
          (.split coordinateRow264
            (coverLeaf113)
            (coverLeaf114))
          (.split coordinateRow264
            (coverLeaf115)
            (coverLeaf116)))
        (.split coordinateRow264
          (.split coordinateRow265
            (coverLeaf117)
            (coverLeaf118))
          (.split coordinateRow265
            (coverLeaf119)
            (.split ![-31, -131, 69, 69, -31, 69, -31, -31]
              (coverLeaf120)
              (coverLeaf121)))))⟩

end LeanGoldbach.CubeRootEightPolytopePart16
