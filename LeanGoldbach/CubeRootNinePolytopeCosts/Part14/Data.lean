/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part14.Data02

namespace LeanGoldbach.CubeRootNinePolytopePart14

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- At leaf 117 of the 9-atom cover, part 14, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf117 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(8, 60)], [(11, 70)], [(9, 70)], [(1, 140)], [(4, 110)], [(13, 150)], [(0, 160)], [(5, 70)], [(10, 170)]]
/-- At leaf 118 of the 9-atom cover, part 14, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf118 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(8, 60)], [(11, 70)], [(9, 70)], [(1, 140)], [(13, 110)], [(0, 120)], [(5, 70)], [(12, 130)], [(3, 170)]]
/-- At leaf 119 of the 9-atom cover, part 14, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf119 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(8, 60)], [(7, 70)], [(9, 70)], [(1, 140)], [(13, 80)], [(14, 120)], [(5, 70)], [(12, 130)], [(3, 170)]]
/-- At leaf 120 of the 9-atom cover, part 14, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf120 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(8, 60)], [(7, 70)], [(9, 70)], [(1, 140)], [(0, 80)], [(14, 90)], [(5, 70)], [(4, 130)], [(3, 170)]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 9-atom cover, part 14. -/
noncomputable def simplexGroup01 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15]
/-- The list of simplices charged together as group 2 of the 9-atom cover, part 14. -/
noncomputable def simplexGroup02 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20, quadratureSimplex21, quadratureSimplex22, quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27, quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31]
/-- The list of simplices charged together as group 3 of the 9-atom cover, part 14. -/
noncomputable def simplexGroup03 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36, quadratureSimplex37]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 54 in the 9-atom cover, part 14. -/
noncomputable def certificate54 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 54, [.subset 272, .gapLower 0, .gapLower 5, .subset 51, .subset 160, .subset 145, .gapLower 1, .subset 143, .gapLower 2, .subset 263, .subset 97],
    (simplexGroup01 ++
      simplexGroup02 ++
      simplexGroup03),
    .split ![-131, 269, 69, 69, 69, -131, 69, -131, 69]
      (.split coordinateRow74
        (.split coordinateRow75
          (.split coordinateRow76
            (coverLeaf0)
            (.split coordinateRow77
              (coverLeaf1)
              (coverLeaf2)))
          (.split coordinateRow78
            (.split coordinateRow79
              (coverLeaf3)
              (coverLeaf4))
            (.split coordinateRow80
              (coverLeaf5)
              (coverLeaf6))))
        (.split ![0, -1, 0, 0, -1, 1, 0, 0, 0]
          (.split coordinateRow75
            (.split coordinateRow76
              (coverLeaf7)
              (.split coordinateRow77
                (coverLeaf8)
                (coverLeaf9)))
            (.split coordinateRow78
              (coverLeaf10)
              (.split coordinateRow80
                (coverLeaf11)
                (coverLeaf12))))
          (.split coordinateRow78
            (.split coordinateRow76
              (coverLeaf13)
              (.split ![0, -1, 0, 0, 0, 0, 0, -1, 1]
                (coverLeaf14)
                (coverLeaf15)))
            (.split coordinateRow80
              (coverLeaf16)
              (coverLeaf17)))))
      (.split ![131, -69, -269, -69, 131, -69, -69, -69, 131]
        (.split coordinateRow81
          (.split coordinateRow74
            (.split coordinateRow76
              (.split coordinateRow77
                (coverLeaf18)
                (coverLeaf19))
              (coverLeaf20))
            (.split coordinateRow76
              (.split coordinateRow77
                (coverLeaf21)
                (coverLeaf22))
              (coverLeaf23)))
          (.split ![0, 0, 0, 0, 1, 0, -1, -1, 1]
            (.split coordinateRow77
              (coverLeaf24)
              (coverLeaf25))
            (.split coordinateRow76
              (coverLeaf26)
              (coverLeaf27))))
        (.split coordinateRow78
          (.split coordinateRow79
            (.split coordinateRow74
              (coverLeaf28)
              (coverLeaf29))
            (.split coordinateRow81
              (coverLeaf30)
              (coverLeaf31)))
          (.split coordinateRow80
            (.split coordinateRow74
              (.split coordinateRow81
                (coverLeaf32)
                (coverLeaf33))
              (coverLeaf34))
            (.split coordinateRow74
              (.split coordinateRow81
                (coverLeaf35)
                (coverLeaf36))
              (coverLeaf37)))))⟩
/-- The list of simplices charged together as group 4 of the 9-atom cover, part 14. -/
noncomputable def simplexGroup04 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex38, quadratureSimplex39, quadratureSimplex40, quadratureSimplex41, quadratureSimplex42, quadratureSimplex43, quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47, quadratureSimplex48]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 55 in the 9-atom cover, part 14. -/
noncomputable def certificate55 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 55, [.gapLower 0, .subset 143, .gapLower 5, .subset 79, .subset 51, .subset 142, .gapLower 2, .gapLower 1, .gapLower 4, .subset 259, .subset 145],
    (simplexGroup04),
    .split ![1, 1, 0, 0, 1, -1, 0, 1, -1]
      (.split ![0, -2, 0, 0, 0, 0, 0, -1, 1]
        (.split ![0, 2, 0, 0, 1, -1, 0, 1, -1]
          (coverLeaf38)
          (coverLeaf39))
        (.split ![0, -2, 1, -1, 0, 0, 0, -1, 1]
          (coverLeaf40)
          (.split ![0, 0, -1, -1, 0, 0, 0, -1, 1]
            (coverLeaf41)
            (coverLeaf42))))
      (.split coordinateRow114
        (.split ![69, 269, 69, 69, 69, -131, 69, 69, -131]
          (coverLeaf43)
          (.split coordinateRow111
            (coverLeaf44)
            (coverLeaf45)))
        (.split ![-1, 1, 0, 0, 0, 1, -1, 0, 0]
          (coverLeaf46)
          (.split ![-31, 169, 69, 69, -31, 69, -31, -31, -31]
            (coverLeaf47)
            (coverLeaf48))))⟩
/-- The list of simplices charged together as group 5 of the 9-atom cover, part 14. -/
noncomputable def simplexGroup05 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex49, quadratureSimplex50, quadratureSimplex51, quadratureSimplex52, quadratureSimplex53, quadratureSimplex54, quadratureSimplex55, quadratureSimplex56, quadratureSimplex57, quadratureSimplex58, quadratureSimplex59, quadratureSimplex60, quadratureSimplex61, quadratureSimplex62, quadratureSimplex63, quadratureSimplex64]
/-- The list of simplices charged together as group 6 of the 9-atom cover, part 14. -/
noncomputable def simplexGroup06 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex65, quadratureSimplex66, quadratureSimplex67, quadratureSimplex68, quadratureSimplex69, quadratureSimplex70, quadratureSimplex71, quadratureSimplex72, quadratureSimplex73, quadratureSimplex74, quadratureSimplex75, quadratureSimplex76]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 56 in the 9-atom cover, part 14. -/
noncomputable def certificate56 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 56, [.subset 264, .subset 139, .gapLower 5, .subset 259, .gapLower 1, .gapLower 0, .subset 79, .subset 112, .subset 57, .subset 55, .subset 145, .gapLower 4],
    (simplexGroup05 ++
      simplexGroup06),
    .split ![1, 0, 0, 1, 0, -1, 0, 0, 0]
      (.split ![131, -69, -269, 131, -69, -69, -69, -69, 131]
        (.split ![131, -269, -69, 131, -69, -69, -69, -69, 131]
          (.split ![-131, 69, 69, -131, -31, 169, 69, -31, -31]
            (.split ![131, -69, -69, 331, -69, -269, -69, -69, 131]
              (coverLeaf49)
              (coverLeaf50))
            (.split coordinateRow173
              (coverLeaf51)
              (coverLeaf52)))
          (.split coordinateRow173
            (.split coordinateRow174
              (coverLeaf53)
              (coverLeaf54))
            (coverLeaf55)))
        (.split coordinateRow174
          (.split coordinateRow173
            (.split coordinateRow175
              (coverLeaf56)
              (coverLeaf57))
            (.split coordinateRow175
              (coverLeaf58)
              (coverLeaf59)))
          (.split coordinateRow175
            (.split coordinateRow176
              (coverLeaf60)
              (coverLeaf61))
            (.split coordinateRow177
              (coverLeaf62)
              (coverLeaf63)))))
      (.split ![69, 69, 69, 69, -131, -331, 69, 69, 69]
        (.split ![-69, -69, -269, -69, -69, 131, -69, -69, 131]
          (.split coordinateRow111
            (coverLeaf64)
            (.split ![-69, -269, -69, -69, -69, 131, -69, -69, 131]
              (coverLeaf65)
              (coverLeaf66)))
          (.split coordinateRow175
            (.split coordinateRow176
              (coverLeaf67)
              (coverLeaf68))
            (.split coordinateRow177
              (coverLeaf69)
              (coverLeaf70))))
        (.split coordinateRow111
          (.split coordinateRow178
            (.split ![1, 0, 0, 0, 1, 1, 0, 0, -1]
              (coverLeaf71)
              (coverLeaf72))
            (.split coordinateRow175
              (coverLeaf73)
              (coverLeaf74)))
          (.split coordinateRow175
            (.split coordinateRow178
              (coverLeaf75)
              (.split coordinateRow179
                (coverLeaf76)
                (coverLeaf77)))
            (.split coordinateRow179
              (coverLeaf78)
              (.split ![269, 69, -131, 69, -131, -331, 69, 69, 69]
                (coverLeaf79)
                (coverLeaf80))))))⟩
/-- The list of simplices charged together as group 7 of the 9-atom cover, part 14. -/
noncomputable def simplexGroup07 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex77, quadratureSimplex78, quadratureSimplex79, quadratureSimplex80, quadratureSimplex81, quadratureSimplex82, quadratureSimplex83, quadratureSimplex84, quadratureSimplex85, quadratureSimplex86, quadratureSimplex87, quadratureSimplex88, quadratureSimplex89, quadratureSimplex90, quadratureSimplex91, quadratureSimplex92]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 57 in the 9-atom cover, part 14. -/
noncomputable def certificate57 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 57, [.gapLower 0, .subset 135, .gapLower 5, .subset 55, .subset 79, .subset 113, .subset 145, .gapLower 1, .gapLower 4, .subset 257, .gapLower 2],
    (simplexGroup07),
    .split ![269, -131, 269, 69, -131, -131, 69, -131, 69]
      (.split coordinateRow225
        (.split coordinateRow226
          (.split ![-2, 1, -1, 0, 0, 1, 0, 0, 0]
            (coverLeaf81)
            (coverLeaf82))
          (.split coordinateRow227
            (coverLeaf83)
            (coverLeaf84)))
        (.split coordinateRow228
          (coverLeaf85)
          (.split coordinateRow229
            (coverLeaf86)
            (coverLeaf87))))
      (.split ![269, 69, 69, 69, -131, -131, 69, -131, 69]
        (.split coordinateRow228
          (.split coordinateRow229
            (coverLeaf88)
            (coverLeaf89))
          (.split coordinateRow225
            (coverLeaf90)
            (coverLeaf91)))
        (.split coordinateRow228
          (.split coordinateRow229
            (.split ![2, -1, -1, 0, 0, -1, 1, 0, 0]
              (coverLeaf92)
              (coverLeaf93))
            (coverLeaf94))
          (.split coordinateRow225
            (coverLeaf95)
            (coverLeaf96))))⟩
/-- The list of simplices charged together as group 8 of the 9-atom cover, part 14. -/
noncomputable def simplexGroup08 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex93, quadratureSimplex94, quadratureSimplex95, quadratureSimplex96]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 58 in the 9-atom cover, part 14. -/
noncomputable def certificate58 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 58, [.subset 259, .subset 135, .gapLower 5, .subset 55, .gapLower 4, .subset 144, .gapLower 1, .gapLower 0, .gapLower 2, .subset 112],
    (simplexGroup08),
    .split ![0, 0, 0, 0, -1, 0, -1, 1, 0]
      (.split coordinateRow242
        (coverLeaf97)
        (coverLeaf98))
      (.split ![0, 0, 0, 0, 0, -1, -1, 1, 0]
        (coverLeaf99)
        (coverLeaf100))⟩
/-- The list of simplices charged together as group 9 of the 9-atom cover, part 14. -/
noncomputable def simplexGroup09 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex97, quadratureSimplex98, quadratureSimplex99, quadratureSimplex100, quadratureSimplex101, quadratureSimplex102, quadratureSimplex103, quadratureSimplex104, quadratureSimplex105, quadratureSimplex106, quadratureSimplex107, quadratureSimplex108, quadratureSimplex109, quadratureSimplex110, quadratureSimplex111, quadratureSimplex112]
/-- The list of simplices charged together as group 10 of the 9-atom cover, part 14. -/
noncomputable def simplexGroup10 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex113, quadratureSimplex114, quadratureSimplex115, quadratureSimplex116]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 59 in the 9-atom cover, part 14. -/
noncomputable def certificate59 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 59, [.gapLower 4, .subset 131, .subset 144, .gapLower 1, .gapLower 0, .gapLower 7, .subset 113, .gapLower 5, .subset 55, .gapLower 2],
    (simplexGroup09 ++
      simplexGroup10),
    .split ![-1, -1, 0, 0, 1, 0, 0, 0, 0]
      (.split ![0, 1, -1, 0, -1, 1, 0, 0, 0]
        (.split coordinateRow289
          (.split ![0, -1, 1, 0, 1, 0, -1, 0, 0]
            (coverLeaf101)
            (coverLeaf102))
          (.split coordinateRow290
            (coverLeaf103)
            (coverLeaf104)))
        (.split coordinateRow290
          (.split coordinateRow289
            (coverLeaf105)
            (.split coordinateRow291
              (coverLeaf106)
              (coverLeaf107)))
          (.split coordinateRow291
            (coverLeaf108)
            (.split coordinateRow226
              (coverLeaf109)
              (coverLeaf110)))))
      (.split coordinateRow290
        (.split coordinateRow292
          (.split coordinateRow293
            (coverLeaf111)
            (coverLeaf112))
          (.split ![1, 0, 1, 0, 0, 0, -1, 0, 0]
            (coverLeaf113)
            (coverLeaf114)))
        (.split coordinateRow293
          (.split coordinateRow292
            (.split coordinateRow226
              (coverLeaf115)
              (coverLeaf116))
            (coverLeaf117))
          (.split coordinateRow226
            (coverLeaf118)
            (.split coordinateRow227
              (coverLeaf119)
              (coverLeaf120)))))⟩

end LeanGoldbach.CubeRootNinePolytopePart14
