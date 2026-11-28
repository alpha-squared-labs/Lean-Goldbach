/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part45.Data02

namespace LeanGoldbach.CubeRootNinePolytopePart45

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- At leaf 115 of the 9-atom cover, part 45, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf115 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(9, (mkRat 1100 3))], [(10, 200)], [(15, 300)], [(14, (mkRat 700 3))], [(7, 300)], [(5, 300)], [(12, (mkRat 7 3))], [(4, 600)], [(11, (mkRat 17 6))]]
/-- At leaf 116 of the 9-atom cover, part 45, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf116 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(3, (mkRat 1100 3))], [(10, 200)], [(15, 300)], [(8, (mkRat 700 3))], [(7, 300)], [(5, 300)], [(12, (mkRat 7 3))], [(4, 600)], [(11, (mkRat 17 6))]]
/-- At leaf 117 of the 9-atom cover, part 45, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf117 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(9, (mkRat 1100 3))], [(10, 200)], [(8, 300)], [(7, 300)], [(13, (mkRat 1100 3))], [(14, (mkRat 3 2))], [(12, 2)], [(4, 600)], [(1, (mkRat 1700 3))]]
/-- At leaf 118 of the 9-atom cover, part 45, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf118 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(9, (mkRat 1100 3))], [(10, 200)], [(8, 300)], [(7, 300)], [(6, (mkRat 1100 3))], [(12, 2)], [(4, 600)], [(14, (mkRat 19 6))], [(2, (mkRat 1700 3))]]
/-- At leaf 119 of the 9-atom cover, part 45, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf119 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(9, (mkRat 1100 3))], [(10, 200)], [(14, 300)], [(13, (mkRat 700 3))], [(7, 300)], [(6, 300)], [(12, 2)], [(4, 600)], [(1, (mkRat 1700 3))]]
/-- At leaf 120 of the 9-atom cover, part 45, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf120 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(3, (mkRat 1100 3))], [(10, 200)], [(14, 300)], [(8, (mkRat 700 3))], [(7, 300)], [(6, 300)], [(12, 2)], [(4, 600)], [(1, (mkRat 1700 3))]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 9-atom cover, part 45. -/
noncomputable def simplexGroup01 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 159 in the 9-atom cover, part 45. -/
noncomputable def certificate159 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 159, [.gapLower 4, .gapLower 2, .subset 52, .subset 261, .subset 272, .subset 29, .gapLower 5, .gapLower 6, .subset 51, .gapLower 0],
    (simplexGroup01),
    .split coordinateRow24
      (.split ![0, 0, -1, 0, -1, 0, 0, 0, 1]
        (coverLeaf0)
        (.split ![0, 0, -1, 0, 0, -1, 0, 0, 1]
          (coverLeaf1)
          (coverLeaf2)))
      (.split ![0, 0, 1, -1, -1, 1, 0, 0, 0]
        (coverLeaf3)
        (.split ![69, 69, 69, -131, -331, 69, 69, 69, 69]
          (coverLeaf4)
          (coverLeaf5)))⟩
/-- The list of simplices charged together as group 2 of the 9-atom cover, part 45. -/
noncomputable def simplexGroup02 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 160 in the 9-atom cover, part 45. -/
noncomputable def certificate160 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 160, [.gapLower 3, .subset 263, .subset 56, .gapLower 4, .subset 264, .gapLower 5, .subset 31, .gapLower 1, .gapLower 0, .subset 137],
    (simplexGroup02),
    .split coordinateRow53
      (.split coordinateRow54
        (coverLeaf6)
        (coverLeaf7))
      (.split coordinateRow55
        (coverLeaf8)
        (coverLeaf9))⟩
/-- The list of simplices charged together as group 3 of the 9-atom cover, part 45. -/
noncomputable def simplexGroup03 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15, quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20, quadratureSimplex21, quadratureSimplex22]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 161 in the 9-atom cover, part 45. -/
noncomputable def certificate161 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 161, [.subset 135, .gapLower 0, .subset 152, .subset 57, .gapLower 4, .subset 31, .subset 139, .subset 257, .gapLower 1, .gapLower 5, .gapLower 3],
    (simplexGroup03),
    .split ![-1, -1, 0, 0, 1, 0, 0, 0, 0]
      (.split ![1, 1, 0, 0, 0, -1, 0, 0, 0]
        (.split coordinateRow93
          (coverLeaf10)
          (.split coordinateRow94
            (coverLeaf11)
            (coverLeaf12)))
        (.split ![269, 69, 69, -131, -131, -331, 69, 69, 69]
          (.split ![2, 0, 0, 0, 0, -1, 0, 0, 0]
            (coverLeaf13)
            (coverLeaf14))
          (.split ![269, 69, 69, -131, -131, -131, -131, 69, 69]
            (coverLeaf15)
            (coverLeaf16))))
      (.split coordinateRow94
        (.split coordinateRow93
          (coverLeaf17)
          (.split coordinateRow95
            (coverLeaf18)
            (coverLeaf19)))
        (.split ![69, -131, 69, -131, -331, 69, 69, 69, 69]
          (.split coordinateRow95
            (coverLeaf20)
            (coverLeaf21))
          (coverLeaf22)))⟩
/-- The list of simplices charged together as group 4 of the 9-atom cover, part 45. -/
noncomputable def simplexGroup04 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27, quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31, quadratureSimplex32]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 162 in the 9-atom cover, part 45. -/
noncomputable def certificate162 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 162, [.subset 259, .gapLower 4, .subset 102, .subset 31, .gapLower 1, .subset 139, .subset 56, .gapLower 5, .gapLower 0, .gapLower 3],
    (simplexGroup04),
    .split ![-1, -1, -1, 0, 0, 1, 0, 0, 0]
      (.split ![69, 69, 269, -131, 69, -131, 69, -131, 69]
        (.split coordinateRow128
          (.split coordinateRow129
            (coverLeaf23)
            (coverLeaf24))
          (coverLeaf25))
        (.split coordinateRow129
          (coverLeaf26)
          (.split coordinateRow123
            (coverLeaf27)
            (coverLeaf28))))
      (.split coordinateRow128
        (.split coordinateRow129
          (coverLeaf29)
          (coverLeaf30))
        (.split ![-131, -31, -31, -31, -31, 169, 69, -31, -31]
          (coverLeaf31)
          (coverLeaf32)))⟩
/-- The list of simplices charged together as group 5 of the 9-atom cover, part 45. -/
noncomputable def simplexGroup05 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 163 in the 9-atom cover, part 45. -/
noncomputable def certificate163 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 163, [.gapLower 3, .subset 261, .subset 56, .gapLower 4, .subset 264, .subset 29, .gapLower 5, .subset 139, .gapLower 0, .subset 140],
    (simplexGroup05),
    .split coordinateRow53
      (.split coordinateRow54
        (coverLeaf33)
        (coverLeaf34))
      (.split coordinateRow55
        (coverLeaf35)
        (coverLeaf36))⟩
/-- The list of simplices charged together as group 6 of the 9-atom cover, part 45. -/
noncomputable def simplexGroup06 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex37, quadratureSimplex38, quadratureSimplex39, quadratureSimplex40, quadratureSimplex41, quadratureSimplex42, quadratureSimplex43, quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47, quadratureSimplex48, quadratureSimplex49, quadratureSimplex50, quadratureSimplex51, quadratureSimplex52]
/-- The list of simplices charged together as group 7 of the 9-atom cover, part 45. -/
noncomputable def simplexGroup07 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex53, quadratureSimplex54, quadratureSimplex55, quadratureSimplex56, quadratureSimplex57, quadratureSimplex58, quadratureSimplex59, quadratureSimplex60, quadratureSimplex61, quadratureSimplex62, quadratureSimplex63, quadratureSimplex64, quadratureSimplex65, quadratureSimplex66, quadratureSimplex67, quadratureSimplex68]
/-- The list of simplices charged together as group 8 of the 9-atom cover, part 45. -/
noncomputable def simplexGroup08 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex69, quadratureSimplex70, quadratureSimplex71, quadratureSimplex72, quadratureSimplex73, quadratureSimplex74, quadratureSimplex75, quadratureSimplex76, quadratureSimplex77, quadratureSimplex78, quadratureSimplex79, quadratureSimplex80, quadratureSimplex81, quadratureSimplex82, quadratureSimplex83, quadratureSimplex84]
/-- The list of simplices charged together as group 9 of the 9-atom cover, part 45. -/
noncomputable def simplexGroup09 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex85, quadratureSimplex86, quadratureSimplex87, quadratureSimplex88, quadratureSimplex89, quadratureSimplex90, quadratureSimplex91, quadratureSimplex92, quadratureSimplex93, quadratureSimplex94, quadratureSimplex95, quadratureSimplex96]
/-- Affine form for split 1 of table row 164 in the 9-atom cover, part 45, with opposite signs on the two branches. -/
noncomputable def certificate164Cut01 : CubeRootCellForm 8 :=
  ![-1, 0, 0, -1, 1, 0, 0, 0, 0]
/-- Affine cut subtree 2 assigning points of row 164 to simplices in the 9-atom cover, part 45. -/
noncomputable def certificate164Cover02 : CubeRootPolytopeCutTree 8 :=
  .split ![1, 0, -1, 0, -1, 1, 0, 0, 0]
        (.split ![1, -1, 0, 0, -1, 1, 0, 0, 0]
          (.split ![-1, 1, 0, -1, 0, -1, 0, 0, 1]
            (.split coordinateRow240
              (coverLeaf37)
              (.split coordinateRow241
                (coverLeaf38)
                (coverLeaf39)))
            (.split coordinateRow24
              (coverLeaf40)
              (.split coordinateRow242
                (coverLeaf41)
                (coverLeaf42))))
          (.split coordinateRow24
            (.split coordinateRow240
              (coverLeaf43)
              (.split coordinateRow241
                (coverLeaf44)
                (coverLeaf45)))
            (.split coordinateRow242
              (.split coordinateRow243
                (coverLeaf46)
                (coverLeaf47))
              (coverLeaf48))))
        (.split coordinateRow243
          (.split coordinateRow244
            (.split coordinateRow242
              (.split coordinateRow245
                (coverLeaf49)
                (coverLeaf50))
              (coverLeaf51))
            (.split coordinateRow246
              (.split coordinateRow247
                (coverLeaf52)
                (coverLeaf53))
              (.split coordinateRow242
                (coverLeaf54)
                (coverLeaf55))))
          (.split coordinateRow24
            (.split coordinateRow241
              (coverLeaf56)
              (.split ![1, 0, 0, 0, -2, 0, 0, 0, 1]
                (coverLeaf57)
                (coverLeaf58)))
            (.split coordinateRow244
              (coverLeaf59)
              (coverLeaf60))))
/-- Affine cut subtree 3 assigning points of row 164 to simplices in the 9-atom cover, part 45. -/
noncomputable def certificate164Cover03 : CubeRootPolytopeCutTree 8 :=
  .split ![0, -1, 0, -1, 1, 0, 0, 0, 0]
        (.split coordinateRow247
          (.split coordinateRow24
            (.split coordinateRow241
              (.split coordinateRow248
                (coverLeaf61)
                (.split coordinateRow249
                  (coverLeaf62)
                  (coverLeaf63)))
              (.split coordinateRow244
                (.split coordinateRow249
                  (coverLeaf64)
                  (coverLeaf65))
                (coverLeaf66)))
            (.split coordinateRow242
              (.split coordinateRow244
                (.split coordinateRow249
                  (coverLeaf67)
                  (coverLeaf68))
                (coverLeaf69))
              (.split coordinateRow250
                (coverLeaf70)
                (coverLeaf71))))
          (.split coordinateRow244
            (.split coordinateRow249
              (.split coordinateRow250
                (coverLeaf72)
                (coverLeaf73))
              (.split coordinateRow242
                (coverLeaf74)
                (.split coordinateRow250
                  (coverLeaf75)
                  (coverLeaf76))))
            (.split coordinateRow242
              (.split coordinateRow246
                (coverLeaf77)
                (coverLeaf78))
              (.split coordinateRow250
                (coverLeaf79)
                (coverLeaf80)))))
        (.split coordinateRow242
          (.split coordinateRow24
            (.split coordinateRow245
              (.split coordinateRow251
                (coverLeaf81)
                (coverLeaf82))
              (.split coordinateRow241
                (coverLeaf83)
                (coverLeaf84)))
            (.split coordinateRow251
              (.split coordinateRow244
                (coverLeaf85)
                (coverLeaf86))
              (.split coordinateRow252
                (coverLeaf87)
                (coverLeaf88))))
          (.split ![1, 0, -1, -1, -1, 0, 0, 0, 1]
            (.split coordinateRow244
              (.split coordinateRow248
                (.split coordinateRow250
                  (coverLeaf89)
                  (coverLeaf90))
                (coverLeaf91))
              (.split coordinateRow251
                (.split coordinateRow252
                  (coverLeaf92)
                  (coverLeaf93))
                (coverLeaf94)))
            (.split coordinateRow250
              (.split coordinateRow251
                (coverLeaf95)
                (.split ![1, -1, 0, -1, 0, -1, 0, 0, 1]
                  (coverLeaf96)
                  (coverLeaf97)))
              (.split coordinateRow244
                (coverLeaf98)
                (.split coordinateRow251
                  (coverLeaf99)
                  (coverLeaf100))))))
/-- Affine cut subtree 1 assigning points of row 164 to simplices in the 9-atom cover, part 45. -/
noncomputable def certificate164Cover01 : CubeRootPolytopeCutTree 8 := .split certificate164Cut01 certificate164Cover02 certificate164Cover03
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 164 in the 9-atom cover, part 45. -/
noncomputable def certificate164 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 164, [.gapLower 4, .subset 139, .gapLower 0, .subset 263, .subset 56, .subset 265, .gapLower 1, .subset 51, .subset 272, .subset 145, .subset 31, .gapLower 5],
    (simplexGroup06 ++
      simplexGroup07 ++
      simplexGroup08 ++
      simplexGroup09),
    certificate164Cover01⟩
/-- The list of simplices charged together as group 10 of the 9-atom cover, part 45. -/
noncomputable def simplexGroup10 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex97, quadratureSimplex98, quadratureSimplex99, quadratureSimplex100, quadratureSimplex101, quadratureSimplex102, quadratureSimplex103, quadratureSimplex104, quadratureSimplex105, quadratureSimplex106, quadratureSimplex107, quadratureSimplex108, quadratureSimplex109, quadratureSimplex110, quadratureSimplex111, quadratureSimplex112]
/-- The list of simplices charged together as group 11 of the 9-atom cover, part 45. -/
noncomputable def simplexGroup11 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex113, quadratureSimplex114, quadratureSimplex115, quadratureSimplex116]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 165 in the 9-atom cover, part 45. -/
noncomputable def certificate165 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 165, [.subset 193, .gapLower 3, .subset 263, .subset 56, .subset 75, .gapLower 1, .subset 31, .gapLower 6, .gapLower 4, .subset 264, .gapLower 0],
    (simplexGroup10 ++
      simplexGroup11),
    .split ![-131, -331, 69, -331, 69, 69, 69, 69, 69]
      (.split coordinateRow292
        (.split coordinateRow295
          (.split ![0, 1, -1, 2, 0, 0, 0, 0, -1]
            (coverLeaf101)
            (coverLeaf102))
          (.split coordinateRow296
            (coverLeaf103)
            (.split coordinateRow54
              (coverLeaf104)
              (coverLeaf105))))
        (.split coordinateRow287
          (.split ![-131, -131, 269, 69, -331, 69, -331, 69, 269]
            (.split ![131, 131, -269, 331, -69, -69, 331, -69, -269]
              (coverLeaf106)
              (coverLeaf107))
            (coverLeaf108))
          (.split coordinateRow296
            (coverLeaf109)
            (.split coordinateRow54
              (coverLeaf110)
              (coverLeaf111)))))
      (.split coordinateRow94
        (.split coordinateRow295
          (.split ![-131, -231, -31, -131, 69, 69, 69, 69, -31]
            (coverLeaf112)
            (coverLeaf113))
          (.split coordinateRow296
            (coverLeaf114)
            (.split coordinateRow54
              (coverLeaf115)
              (coverLeaf116))))
        (.split coordinateRow296
          (.split ![-131, -131, -131, -131, 269, 69, 69, 69, -131]
            (coverLeaf117)
            (coverLeaf118))
          (.split coordinateRow54
            (coverLeaf119)
            (coverLeaf120))))⟩

end LeanGoldbach.CubeRootNinePolytopePart45
