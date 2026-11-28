/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part55.Data02

namespace LeanGoldbach.CubeRootNinePolytopePart55

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- At leaf 105 of the 9-atom cover, part 55, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf105 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(9, (mkRat 2600 27))], [(5, (mkRat 400 9))], [(10, (mkRat 400 9))], [(2, (mkRat 800 9))], [(13, (mkRat 2200 27))], [(8, (mkRat 800 27))], [(7, (mkRat 400 9))], [(6, (mkRat 1600 27))], [(12, (mkRat 2000 27))]]
/-- At leaf 106 of the 9-atom cover, part 55, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf106 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(9, (mkRat 2600 27))], [(5, (mkRat 400 9))], [(10, (mkRat 400 9))], [(14, (mkRat 800 9))], [(8, (mkRat 800 27))], [(7, (mkRat 400 9))], [(6, (mkRat 1600 27))], [(3, (mkRat 2000 27))], [(13, (mkRat 2200 27))]]
/-- At leaf 107 of the 9-atom cover, part 55, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf107 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(4, (mkRat 2600 27))], [(5, (mkRat 400 9))], [(10, (mkRat 400 9))], [(8, (mkRat 800 27))], [(7, (mkRat 400 9))], [(6, (mkRat 1600 27))], [(14, (mkRat 800 9))], [(3, (mkRat 2000 27))], [(2, (mkRat 2200 27))]]
/-- At leaf 108 of the 9-atom cover, part 55, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf108 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(8, (mkRat 500 3))], [(11, (mkRat 400 3))], [(12, 300)], [(7, (mkRat 1400 3))], [(10, 300)], [(4, 300)], [(13, (mkRat 11 6))], [(15, (mkRat 13 6))], [(14, (mkRat 7 2))]]
/-- At leaf 109 of the 9-atom cover, part 55, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf109 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(8, (mkRat 500 3))], [(11, (mkRat 400 3))], [(9, 300)], [(7, (mkRat 1400 3))], [(10, 300)], [(4, 300)], [(13, (mkRat 11 6))], [(15, (mkRat 17 6))], [(2, 700)]]
/-- At leaf 110 of the 9-atom cover, part 55, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf110 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(8, (mkRat 500 3))], [(11, (mkRat 400 3))], [(12, 300)], [(7, (mkRat 1400 3))], [(15, (mkRat 3 2))], [(4, 300)], [(3, (mkRat 1100 3))], [(2, (mkRat 1300 3))], [(14, 2)]]
/-- At leaf 111 of the 9-atom cover, part 55, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf111 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(8, (mkRat 500 3))], [(11, (mkRat 400 3))], [(12, 300)], [(16, (mkRat 1400 3))], [(4, 300)], [(3, (mkRat 1100 3))], [(15, (mkRat 17 6))], [(2, (mkRat 1300 3))], [(10, 400)]]
/-- At leaf 112 of the 9-atom cover, part 55, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf112 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(8, (mkRat 500 3))], [(1, (mkRat 400 3))], [(12, 300)], [(16, (mkRat 700 3))], [(4, 300)], [(3, (mkRat 1100 3))], [(7, (mkRat 1700 3))], [(2, (mkRat 1300 3))], [(10, 400)]]
/-- At leaf 113 of the 9-atom cover, part 55, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf113 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(8, (mkRat 500 3))], [(11, (mkRat 400 3))], [(12, 300)], [(7, (mkRat 1400 3))], [(10, 300)], [(6, 300)], [(14, (mkRat 13 6))], [(13, (mkRat 19 6))], [(3, 700)]]
/-- At leaf 114 of the 9-atom cover, part 55, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf114 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(8, (mkRat 500 3))], [(11, (mkRat 400 3))], [(9, 300)], [(7, (mkRat 1400 3))], [(10, 300)], [(6, 300)], [(13, (mkRat 5 2))], [(15, (mkRat 1700 3))], [(2, 700)]]
/-- At leaf 115 of the 9-atom cover, part 55, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf115 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(8, (mkRat 500 3))], [(11, (mkRat 400 3))], [(9, 300)], [(7, (mkRat 1400 3))], [(10, 300)], [(6, 300)], [(14, (mkRat 5 2))], [(15, (mkRat 1900 3))], [(3, 700)]]
/-- At leaf 116 of the 9-atom cover, part 55, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf116 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(5, (mkRat 500 3))], [(11, (mkRat 400 3))], [(7, (mkRat 1400 3))], [(10, 300)], [(12, 300)], [(4, 300)], [(15, (mkRat 11 6))], [(9, (mkRat 1300 3))], [(14, (mkRat 7 2))]]
/-- At leaf 117 of the 9-atom cover, part 55, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf117 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(5, (mkRat 500 3))], [(11, (mkRat 400 3))], [(7, (mkRat 1400 3))], [(10, 300)], [(12, 300)], [(6, 300)], [(9, (mkRat 1300 3))], [(15, (mkRat 19 6))], [(3, 700)]]
/-- At leaf 118 of the 9-atom cover, part 55, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf118 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(5, (mkRat 500 3))], [(11, (mkRat 400 3))], [(7, (mkRat 1400 3))], [(15, (mkRat 3 2))], [(12, 300)], [(4, 300)], [(3, (mkRat 1100 3))], [(13, (mkRat 1300 3))], [(14, 2)]]
/-- At leaf 119 of the 9-atom cover, part 55, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf119 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(5, (mkRat 500 3))], [(11, (mkRat 400 3))], [(16, (mkRat 1400 3))], [(12, 300)], [(4, 300)], [(3, (mkRat 1100 3))], [(15, (mkRat 17 6))], [(13, (mkRat 1300 3))], [(10, 400)]]
/-- At leaf 120 of the 9-atom cover, part 55, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf120 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(5, (mkRat 500 3))], [(1, (mkRat 400 3))], [(12, 300)], [(16, (mkRat 700 3))], [(4, 300)], [(3, (mkRat 1100 3))], [(7, (mkRat 1700 3))], [(13, (mkRat 1300 3))], [(10, 400)]]
/-- At leaf 121 of the 9-atom cover, part 55, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf121 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(5, (mkRat 500 3))], [(11, (mkRat 400 3))], [(14, (mkRat 1400 3))], [(2, 300)], [(4, 300)], [(3, (mkRat 1100 3))], [(15, (mkRat 17 6))], [(10, 400)], [(13, (mkRat 1300 3))]]
/-- At leaf 122 of the 9-atom cover, part 55, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf122 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(5, (mkRat 500 3))], [(11, (mkRat 400 3))], [(0, (mkRat 1400 3))], [(15, (mkRat 3 2))], [(2, 300)], [(4, 300)], [(3, (mkRat 1100 3))], [(9, 400)], [(13, (mkRat 1300 3))]]
/-- At leaf 123 of the 9-atom cover, part 55, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf123 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(5, (mkRat 500 3))], [(1, (mkRat 400 3))], [(2, 300)], [(14, (mkRat 700 3))], [(4, 300)], [(3, (mkRat 1100 3))], [(0, (mkRat 1700 3))], [(10, 400)], [(13, (mkRat 1300 3))]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 9-atom cover, part 55. -/
noncomputable def simplexGroup01 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 210 in the 9-atom cover, part 55. -/
noncomputable def certificate210 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 210, [.subset 31, .gapLower 2, .subset 192, .subset 46, .gapLower 1, .subset 134, .subset 98, .gapLower 3, .subset 71, .gapLower 7, .subset 161],
    (simplexGroup01),
    .split coordinateRow24
      (.split coordinateRow25
        (.split ![0, 0, 0, 2, 0, 0, -1, 0, 0]
          (coverLeaf0)
          (coverLeaf1))
        (coverLeaf2))
      (.split ![0, 1, 1, 0, 0, 0, -1, 0, 0]
        (.split ![0, 0, -2, 0, 0, 0, 1, 0, 0]
          (coverLeaf3)
          (coverLeaf4))
        (coverLeaf5))⟩
/-- The list of simplices charged together as group 2 of the 9-atom cover, part 55. -/
noncomputable def simplexGroup02 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15, quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20, quadratureSimplex21]
/-- The list of simplices charged together as group 3 of the 9-atom cover, part 55. -/
noncomputable def simplexGroup03 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex22, quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27, quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31, quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36, quadratureSimplex37]
/-- The list of simplices charged together as group 4 of the 9-atom cover, part 55. -/
noncomputable def simplexGroup04 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex38, quadratureSimplex39, quadratureSimplex40, quadratureSimplex41, quadratureSimplex42, quadratureSimplex43, quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47, quadratureSimplex48, quadratureSimplex49, quadratureSimplex50, quadratureSimplex51]
/-- Affine form for split 1 of table row 211 in the 9-atom cover, part 55, with opposite signs on the two branches. -/
noncomputable def certificate211Cut01 : CubeRootCellForm 8 :=
  ![0, 0, 0, -2, 0, 0, 0, 1, 0]
/-- Affine cut subtree 2 assigning points of row 211 to simplices in the 9-atom cover, part 55. -/
noncomputable def certificate211Cover02 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow93
        (.split coordinateRow94
          (.split coordinateRow95
            (.split ![131, 331, -269, -269, -69, -69, 131, 131, -69]
              (.split ![-131, -331, 469, 69, 69, 69, -131, -131, 69]
                (coverLeaf6)
                (coverLeaf7))
              (.split ![131, 331, 131, -669, -69, -69, 131, 131, -69]
                (coverLeaf8)
                (coverLeaf9)))
            (.split coordinateRow96
              (coverLeaf10)
              (.split coordinateRow97
                (coverLeaf11)
                (coverLeaf12))))
          (.split coordinateRow98
            (.split ![0, 0, 2, 0, 0, 0, 0, -1, 0]
              (coverLeaf13)
              (.split ![-131, -131, 69, 69, 69, 69, -131, -31, 69]
                (coverLeaf14)
                (coverLeaf15)))
            (.split coordinateRow99
              (coverLeaf16)
              (.split coordinateRow97
                (coverLeaf17)
                (coverLeaf18)))))
        (.split ![-69, 131, -269, -269, -69, 131, 131, 131, -69]
          (.split ![-69, -269, -69, -69, -69, 131, 131, 131, -69]
            (coverLeaf19)
            (.split ![-69, 131, -469, -69, -69, 131, 131, 131, -69]
              (coverLeaf20)
              (coverLeaf21)))
          (.split coordinateRow100
            (.split ![-69, 131, 131, -669, -69, 131, 131, 131, -69]
              (coverLeaf22)
              (coverLeaf23))
            (coverLeaf24)))
/-- Affine cut subtree 3 assigning points of row 211 to simplices in the 9-atom cover, part 55. -/
noncomputable def certificate211Cover03 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow96
        (.split coordinateRow93
          (.split coordinateRow101
            (.split ![131, 331, 131, -269, -69, -69, 131, -69, -69]
              (.split coordinateRow94
                (coverLeaf25)
                (coverLeaf26))
              (.split coordinateRow95
                (coverLeaf27)
                (coverLeaf28)))
            (.split ![131, 331, 131, -69, 131, -69, 131, -269, -69]
              (.split coordinateRow94
                (.split ![-131, -331, 69, -131, -131, 69, -131, 269, 69]
                  (coverLeaf29)
                  (coverLeaf30))
                (coverLeaf31))
              (.split coordinateRow95
                (coverLeaf32)
                (coverLeaf33))))
          (.split coordinateRow101
            (.split coordinateRow100
              (coverLeaf34)
              (.split ![-69, 131, 131, -269, -69, 131, 131, -69, -69]
                (coverLeaf35)
                (coverLeaf36)))
            (.split ![-69, 131, 131, -69, 131, 131, 131, -269, -69]
              (.split ![69, -131, 69, -131, -131, -131, -131, 269, 69]
                (coverLeaf37)
                (coverLeaf38))
              (.split coordinateRow100
                (coverLeaf39)
                (coverLeaf40)))))
        (.split coordinateRow97
          (.split coordinateRow101
            (.split ![-131, -131, -331, 269, 69, 69, 69, -131, 69]
              (.split ![131, 131, 331, -269, -69, -69, 131, -69, -69]
                (coverLeaf41)
                (coverLeaf42))
              (coverLeaf43))
            (.split ![-131, -131, -331, 69, -131, 69, 69, 69, 69]
              (.split ![131, 131, 331, -69, 131, -69, 131, -269, -69]
                (.split coordinateRow102
                  (coverLeaf44)
                  (coverLeaf45))
                (coverLeaf46))
              (.split coordinateRow102
                (coverLeaf47)
                (coverLeaf48))))
          (.split coordinateRow101
            (.split coordinateRow99
              (coverLeaf49)
              (.split ![0, 0, 0, -2, 0, 0, 1, 0, 0]
                (coverLeaf50)
                (coverLeaf51)))
            (.split ![0, 0, 1, 0, -1, 0, -1, 1, 0]
              (.split ![0, 0, 0, -1, 1, 0, 1, -1, 0]
                (coverLeaf52)
                (coverLeaf53))
              (.split coordinateRow99
                (coverLeaf54)
                (coverLeaf55)))))
/-- Affine cut subtree 1 assigning points of row 211 to simplices in the 9-atom cover, part 55. -/
noncomputable def certificate211Cover01 : CubeRootPolytopeCutTree 8 := .split certificate211Cut01 certificate211Cover02 certificate211Cover03
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 211 in the 9-atom cover, part 55. -/
noncomputable def certificate211 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 211, [.subset 31, .subset 71, .subset 193, .subset 98, .gapLower 2, .gapLower 3, .gapLower 1, .subset 46, .subset 259, .subset 161, .gapLower 6, .subset 288, .subset 57],
    (simplexGroup02 ++
      simplexGroup03 ++
      simplexGroup04),
    certificate211Cover01⟩
/-- The list of simplices charged together as group 5 of the 9-atom cover, part 55. -/
noncomputable def simplexGroup05 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex52, quadratureSimplex53, quadratureSimplex54, quadratureSimplex55, quadratureSimplex56]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 213 in the 9-atom cover, part 55. -/
noncomputable def certificate213 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 213, [.gapLower 6, .subset 31, .subset 45, .subset 192, .subset 97, .gapLower 3, .gapLower 2, .subset 71, .subset 76, .gapLower 7, .gapLower 0],
    (simplexGroup05),
    .split coordinateRow124
      (.split coordinateRow24
        (coverLeaf56)
        (.split coordinateRow98
          (coverLeaf57)
          (coverLeaf58)))
      (.split coordinateRow25
        (coverLeaf59)
        (coverLeaf60))⟩
/-- The list of simplices charged together as group 6 of the 9-atom cover, part 55. -/
noncomputable def simplexGroup06 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex57, quadratureSimplex58, quadratureSimplex59, quadratureSimplex60, quadratureSimplex61, quadratureSimplex62, quadratureSimplex63, quadratureSimplex64, quadratureSimplex65, quadratureSimplex66, quadratureSimplex67, quadratureSimplex68, quadratureSimplex69, quadratureSimplex70, quadratureSimplex71, quadratureSimplex72]
/-- The list of simplices charged together as group 7 of the 9-atom cover, part 55. -/
noncomputable def simplexGroup07 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex73, quadratureSimplex74, quadratureSimplex75, quadratureSimplex76]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 214 in the 9-atom cover, part 55. -/
noncomputable def certificate214 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 214, [.subset 193, .gapLower 3, .gapLower 2, .subset 71, .subset 51, .gapLower 0, .gapLower 7, .subset 28, .gapLower 4, .gapLower 6],
    (simplexGroup06 ++
      simplexGroup07),
    .split coordinateRow163
      (.split ![-31, -31, -31, 69, 169, 69, -131, -31, -31]
        (.split ![31, 31, 31, -69, -169, -69, 131, 131, -69]
          (.split coordinateRow171
            (.split coordinateRow172
              (coverLeaf61)
              (coverLeaf62))
            (coverLeaf63))
          (.split coordinateRow172
            (coverLeaf64)
            (.split coordinateRow173
              (coverLeaf65)
              (coverLeaf66))))
        (.split coordinateRow171
          (.split coordinateRow172
            (coverLeaf67)
            (coverLeaf68))
          (.split ![-31, -31, 69, -31, 169, 69, -131, -31, -31]
            (coverLeaf69)
            (coverLeaf70))))
      (.split coordinateRow172
        (.split ![-131, -131, 69, -131, 69, 69, -131, -131, 269]
          (.split coordinateRow174
            (coverLeaf71)
            (coverLeaf72))
          (.split coordinateRow175
            (coverLeaf73)
            (coverLeaf74)))
        (.split coordinateRow173
          (.split coordinateRow174
            (.split coordinateRow175
              (coverLeaf75)
              (coverLeaf76))
            (coverLeaf77))
          (.split coordinateRow175
            (coverLeaf78)
            (.split coordinateRow170
              (coverLeaf79)
              (coverLeaf80)))))⟩
/-- The list of simplices charged together as group 8 of the 9-atom cover, part 55. -/
noncomputable def simplexGroup08 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex77, quadratureSimplex78, quadratureSimplex79, quadratureSimplex80, quadratureSimplex81, quadratureSimplex82, quadratureSimplex83, quadratureSimplex84, quadratureSimplex85, quadratureSimplex86, quadratureSimplex87, quadratureSimplex88, quadratureSimplex89, quadratureSimplex90, quadratureSimplex91]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 215 in the 9-atom cover, part 55. -/
noncomputable def certificate215 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 215, [.gapLower 6, .subset 29, .subset 261, .subset 320, .gapLower 0, .gapLower 3, .gapLower 2, .subset 193, .subset 76, .subset 71, .gapLower 4],
    (simplexGroup08),
    .split ![131, -69, 331, 131, -69, -69, -69, -69, -69]
      (.split ![131, -69, 331, -69, 131, -69, -69, -69, -69]
        (.split coordinateRow218
          (.split ![-1, 1, 0, 1, -1, 0, 0, 0, 0]
            (coverLeaf81)
            (coverLeaf82))
          (.split coordinateRow219
            (coverLeaf83)
            (.split coordinateRow220
              (coverLeaf84)
              (coverLeaf85))))
        (.split coordinateRow219
          (.split coordinateRow218
            (coverLeaf86)
            (coverLeaf87))
          (.split coordinateRow220
            (coverLeaf88)
            (coverLeaf89))))
      (.split coordinateRow220
        (.split ![1, -1, 0, 0, 0, 0, -1, 1, 0]
          (coverLeaf90)
          (.split coordinateRow221
            (coverLeaf91)
            (coverLeaf92)))
        (.split coordinateRow221
          (coverLeaf93)
          (.split ![-1, 0, -1, 0, 0, 0, 0, 1, 0]
            (coverLeaf94)
            (coverLeaf95))))⟩
/-- The list of simplices charged together as group 9 of the 9-atom cover, part 55. -/
noncomputable def simplexGroup09 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex92, quadratureSimplex93, quadratureSimplex94, quadratureSimplex95, quadratureSimplex96, quadratureSimplex97, quadratureSimplex98, quadratureSimplex99, quadratureSimplex100, quadratureSimplex101, quadratureSimplex102, quadratureSimplex103]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 216 in the 9-atom cover, part 55. -/
noncomputable def certificate216 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 216, [.subset 31, .subset 51, .gapLower 6, .gapLower 0, .subset 192, .gapLower 4, .gapLower 1, .gapLower 2, .subset 71, .subset 81, .gapLower 7],
    (simplexGroup09),
    .split ![0, 1, 0, 0, 0, 1, -1, 0, 0]
      (.split ![131, 331, 131, -69, -69, 131, -69, -69, -69]
        (.split ![-131, -331, 69, -131, 69, -131, 69, 69, 69]
          (.split coordinateRow257
            (coverLeaf96)
            (coverLeaf97))
          (coverLeaf98))
        (.split coordinateRow257
          (coverLeaf99)
          (.split ![0, 1, 0, -1, -1, 1, 0, 0, 0]
            (coverLeaf100)
            (coverLeaf101))))
      (.split ![0, 1, 0, 0, 1, 0, -1, 0, 0]
        (.split coordinateRow124
          (coverLeaf102)
          (.split coordinateRow25
            (coverLeaf103)
            (coverLeaf104)))
        (.split ![1, 0, 0, 0, 1, 0, -1, 0, 0]
          (coverLeaf105)
          (.split ![1, 0, 0, 0, 1, 0, 0, -1, 0]
            (coverLeaf106)
            (coverLeaf107))))⟩
/-- The list of simplices charged together as group 10 of the 9-atom cover, part 55. -/
noncomputable def simplexGroup10 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex104, quadratureSimplex105, quadratureSimplex106, quadratureSimplex107, quadratureSimplex108, quadratureSimplex109, quadratureSimplex110, quadratureSimplex111, quadratureSimplex112, quadratureSimplex113, quadratureSimplex114, quadratureSimplex115, quadratureSimplex116, quadratureSimplex117, quadratureSimplex118, quadratureSimplex119]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 217 in the 9-atom cover, part 55. -/
noncomputable def certificate217 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 217, [.subset 320, .subset 193, .gapLower 4, .gapLower 1, .gapLower 2, .subset 273, .subset 30, .subset 82, .subset 51, .subset 262, .gapLower 6, .subset 71],
    (simplexGroup10),
    .split ![0, 1, 0, 0, 0, 1, 0, 0, -1]
      (.split coordinateRow302
        (.split coordinateRow303
          (.split coordinateRow304
            (coverLeaf108)
            (coverLeaf109))
          (.split coordinateRow305
            (coverLeaf110)
            (.split coordinateRow220
              (coverLeaf111)
              (coverLeaf112))))
        (.split coordinateRow304
          (coverLeaf113)
          (.split coordinateRow257
            (coverLeaf114)
            (coverLeaf115))))
      (.split ![0, 1, 0, 0, 1, 0, 0, 0, -1]
        (.split coordinateRow303
          (.split coordinateRow302
            (coverLeaf116)
            (coverLeaf117))
          (.split coordinateRow305
            (coverLeaf118)
            (.split coordinateRow220
              (coverLeaf119)
              (coverLeaf120))))
        (.split coordinateRow220
          (.split ![69, -131, -131, 69, 69, 69, -131, 269, -131]
            (coverLeaf121)
            (coverLeaf122))
          (coverLeaf123)))⟩

end LeanGoldbach.CubeRootNinePolytopePart55
