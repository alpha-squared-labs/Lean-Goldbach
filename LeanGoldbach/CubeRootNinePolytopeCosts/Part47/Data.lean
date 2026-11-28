/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part47.Data02

namespace LeanGoldbach.CubeRootNinePolytopePart47

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- At leaf 105 of the 9-atom cover, part 47, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf105 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, (mkRat 400 3))], [(1, (mkRat 1000 3))], [(8, 300)], [(7, (mkRat 800 3))], [(5, 600)], [(4, 500)], [(10, 400)], [(6, (mkRat 500 3))], [(11, (mkRat 1300 3))]]
/-- At leaf 106 of the 9-atom cover, part 47, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf106 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, (mkRat 400 3))], [(2, (mkRat 1000 3))], [(8, 300)], [(7, (mkRat 800 3))], [(5, 600)], [(4, 500)], [(3, 400)], [(6, (mkRat 500 3))], [(11, 300)]]
/-- At leaf 107 of the 9-atom cover, part 47, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf107 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, (mkRat 400 3))], [(1, (mkRat 1000 3))], [(8, 300)], [(7, (mkRat 800 3))], [(5, 600)], [(11, 500)], [(6, (mkRat 500 3))], [(10, (mkRat 1600 3))], [(3, (mkRat 1300 3))]]
/-- At leaf 108 of the 9-atom cover, part 47, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf108 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, (mkRat 400 3))], [(1, (mkRat 1000 3))], [(8, 300)], [(7, (mkRat 800 3))], [(12, 600)], [(6, (mkRat 500 3))], [(11, (mkRat 1900 3))], [(4, (mkRat 1600 3))], [(3, (mkRat 1300 3))]]
/-- At leaf 109 of the 9-atom cover, part 47, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf109 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 400 3))], [(1, (mkRat 1000 3))], [(8, 300)], [(0, (mkRat 800 3))], [(12, 300)], [(6, (mkRat 500 3))], [(5, (mkRat 1900 3))], [(4, (mkRat 1600 3))], [(3, (mkRat 1300 3))]]
/-- At leaf 110 of the 9-atom cover, part 47, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf110 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(4, 70)], [(10, 70)], [(9, 70)], [(11, 130)], [(5, 60)], [(12, 140)], [(13, 180)], [(14, 150)], [(1, 160)]]
/-- At leaf 111 of the 9-atom cover, part 47, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf111 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(4, 70)], [(10, 70)], [(9, 70)], [(11, 130)], [(5, 60)], [(12, 140)], [(15, 180)], [(14, 190)], [(2, 160)]]
/-- At leaf 112 of the 9-atom cover, part 47, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf112 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(4, 70)], [(10, 70)], [(9, 70)], [(11, 130)], [(5, 60)], [(7, 140)], [(15, 150)], [(13, 190)], [(2, 160)]]
/-- At leaf 113 of the 9-atom cover, part 47, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf113 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(4, 70)], [(10, 70)], [(9, 70)], [(3, 130)], [(13, 100)], [(5, 60)], [(12, 140)], [(14, 150)], [(1, 160)]]
/-- At leaf 114 of the 9-atom cover, part 47, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf114 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(4, 70)], [(10, 70)], [(9, 70)], [(3, 130)], [(13, 100)], [(5, 60)], [(7, 140)], [(14, 150)], [(15, 160)]]
/-- At leaf 115 of the 9-atom cover, part 47, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf115 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(4, 70)], [(10, 70)], [(0, 70)], [(15, 160)], [(3, 130)], [(2, 100)], [(5, 60)], [(7, 140)], [(1, 150)]]
/-- At leaf 116 of the 9-atom cover, part 47, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf116 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(4, 70)], [(10, 70)], [(9, 70)], [(11, 130)], [(6, 60)], [(12, 70)], [(14, 180)], [(13, 150)], [(1, 160)]]
/-- At leaf 117 of the 9-atom cover, part 47, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf117 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(4, 70)], [(10, 70)], [(9, 70)], [(3, 130)], [(14, 100)], [(6, 60)], [(12, 70)], [(7, 150)], [(1, 160)]]
/-- At leaf 118 of the 9-atom cover, part 47, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf118 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(4, 70)], [(10, 70)], [(9, 70)], [(11, 130)], [(6, 60)], [(12, 70)], [(7, 180)], [(13, 190)], [(14, 160)]]
/-- At leaf 119 of the 9-atom cover, part 47, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf119 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(4, 70)], [(10, 70)], [(9, 70)], [(11, 130)], [(6, 60)], [(2, 70)], [(7, 180)], [(14, 100)], [(1, 190)]]
/-- At leaf 120 of the 9-atom cover, part 47, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf120 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(8, 70)], [(10, 70)], [(9, 70)], [(11, 40)], [(12, (mkRat 3 10))], [(13, 140)], [(3, 180)], [(14, 150)], [(1, 160)]]
/-- At leaf 121 of the 9-atom cover, part 47, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf121 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(8, 70)], [(10, 70)], [(9, 70)], [(11, 40)], [(12, (mkRat 3 10))], [(13, 140)], [(15, 180)], [(14, 190)], [(2, 160)]]
/-- At leaf 122 of the 9-atom cover, part 47, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf122 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(8, 70)], [(10, 70)], [(9, 70)], [(11, 40)], [(12, (mkRat 3 10))], [(7, 140)], [(15, 150)], [(3, 190)], [(2, 160)]]
/-- At leaf 123 of the 9-atom cover, part 47, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf123 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(8, 70)], [(10, 70)], [(9, 70)], [(11, 40)], [(6, 60)], [(13, 70)], [(3, 180)], [(14, 150)], [(1, 160)]]
/-- At leaf 124 of the 9-atom cover, part 47, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf124 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(8, 70)], [(10, 70)], [(9, 70)], [(11, 40)], [(6, 60)], [(13, 70)], [(7, 180)], [(14, 190)], [(15, 160)]]
/-- At leaf 125 of the 9-atom cover, part 47, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf125 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(8, 70)], [(10, 70)], [(9, 70)], [(11, 40)], [(6, 60)], [(2, 70)], [(7, 180)], [(15, 100)], [(1, 190)]]
/-- At leaf 126 of the 9-atom cover, part 47, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf126 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(8, 70)], [(10, 70)], [(9, 70)], [(5, 40)], [(6, 140)], [(12, (mkRat 3 5))], [(3, 180)], [(14, 150)], [(1, 160)]]
/-- At leaf 127 of the 9-atom cover, part 47, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf127 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(8, 70)], [(10, 70)], [(9, 70)], [(5, 40)], [(6, 140)], [(12, (mkRat 3 5))], [(13, 180)], [(14, 190)], [(2, 160)]]
/-- At leaf 128 of the 9-atom cover, part 47, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf128 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(8, 70)], [(10, 70)], [(9, 70)], [(5, 40)], [(6, 140)], [(14, (mkRat 3 5))], [(13, 130)], [(3, 190)], [(2, 160)]]
/-- At leaf 129 of the 9-atom cover, part 47, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf129 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(8, 70)], [(10, 70)], [(9, 70)], [(5, 40)], [(7, 140)], [(14, (mkRat 3 4))], [(12, (mkRat 13 20))], [(3, 190)], [(2, 160)]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 9-atom cover, part 47. -/
noncomputable def simplexGroup01 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15]
/-- The list of simplices charged together as group 2 of the 9-atom cover, part 47. -/
noncomputable def simplexGroup02 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20, quadratureSimplex21, quadratureSimplex22, quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27, quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31]
/-- The list of simplices charged together as group 3 of the 9-atom cover, part 47. -/
noncomputable def simplexGroup03 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36, quadratureSimplex37, quadratureSimplex38, quadratureSimplex39, quadratureSimplex40, quadratureSimplex41, quadratureSimplex42, quadratureSimplex43, quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47]
/-- The list of simplices charged together as group 4 of the 9-atom cover, part 47. -/
noncomputable def simplexGroup04 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex48, quadratureSimplex49, quadratureSimplex50, quadratureSimplex51, quadratureSimplex52, quadratureSimplex53, quadratureSimplex54]
/-- Affine form for split 1 of table row 168 in the 9-atom cover, part 47, with opposite signs on the two branches. -/
noncomputable def certificate168Cut01 : CubeRootCellForm 8 :=
  ![0, 0, 0, -1, -1, 0, 0, 0, 1]
/-- Affine cut subtree 2 assigning points of row 168 to simplices in the 9-atom cover, part 47. -/
noncomputable def certificate168Cover02 : CubeRootPolytopeCutTree 8 :=
  .split ![1, 0, 0, 1, 0, -1, 0, 0, 0]
        (.split coordinateRow92
          (.split ![-331, -131, 69, -231, 169, 69, 69, 69, -31]
            (.split coordinateRow93
              (.split coordinateRow94
                (coverLeaf0)
                (coverLeaf1))
              (.split coordinateRow95
                (coverLeaf2)
                (coverLeaf3)))
            (.split ![-131, -331, 69, -131, 269, -131, 269, 69, -131]
              (coverLeaf4)
              (.split coordinateRow95
                (.split coordinateRow96
                  (coverLeaf5)
                  (coverLeaf6))
                (.split coordinateRow97
                  (coverLeaf7)
                  (coverLeaf8)))))
          (.split ![-131, -131, -131, -131, 269, 69, 69, 69, -131]
            (.split coordinateRow96
              (.split coordinateRow93
                (coverLeaf9)
                (.split coordinateRow95
                  (coverLeaf10)
                  (coverLeaf11)))
              (.split coordinateRow98
                (.split coordinateRow97
                  (coverLeaf12)
                  (coverLeaf13))
                (coverLeaf14)))
            (.split coordinateRow98
              (.split coordinateRow93
                (coverLeaf15)
                (.split coordinateRow95
                  (.split coordinateRow96
                    (coverLeaf16)
                    (coverLeaf17))
                  (.split coordinateRow97
                    (coverLeaf18)
                    (coverLeaf19))))
              (.split ![0, 1, -1, 1, 1, 0, 0, 0, -1]
                (coverLeaf20)
                (coverLeaf21)))))
        (.split ![269, -131, -131, 269, 269, -331, 69, 69, -131]
          (.split coordinateRow99
            (.split coordinateRow94
              (coverLeaf22)
              (.split coordinateRow100
                (coverLeaf23)
                (coverLeaf24)))
            (.split coordinateRow101
              (.split coordinateRow100
                (.split ![69, -131, 69, 169, 169, -331, 69, 69, -31]
                  (coverLeaf25)
                  (coverLeaf26))
                (coverLeaf27))
              (.split coordinateRow102
                (coverLeaf28)
                (.split coordinateRow103
                  (coverLeaf29)
                  (coverLeaf30)))))
          (.split coordinateRow101
            (.split coordinateRow99
              (.split coordinateRow104
                (coverLeaf31)
                (coverLeaf32))
              (.split coordinateRow104
                (coverLeaf33)
                (coverLeaf34)))
            (.split coordinateRow103
              (.split coordinateRow102
                (coverLeaf35)
                (coverLeaf36))
              (.split ![131, 131, -269, 131, 131, 331, -69, -69, -269]
                (coverLeaf37)
                (.split ![131, 131, -269, 331, -69, 331, -69, -69, -269]
                  (coverLeaf38)
                  (coverLeaf39))))))
/-- Affine cut subtree 3 assigning points of row 168 to simplices in the 9-atom cover, part 47. -/
noncomputable def certificate168Cover03 : CubeRootPolytopeCutTree 8 :=
  .split ![1, 0, 0, 0, -1, -1, 0, 0, 1]
        (.split coordinateRow98
          (.split ![-531, 69, 69, 69, 469, 69, 69, 69, -331]
            (.split coordinateRow93
              (coverLeaf40)
              (coverLeaf41))
            (.split ![-531, 69, 69, 69, 469, 269, -131, 69, -331]
              (.split coordinateRow105
                (coverLeaf42)
                (coverLeaf43))
              (.split coordinateRow97
                (coverLeaf44)
                (coverLeaf45))))
          (.split coordinateRow92
            (.split coordinateRow105
              (.split coordinateRow106
                (coverLeaf46)
                (coverLeaf47))
              (.split coordinateRow106
                (coverLeaf48)
                (coverLeaf49)))
            (.split coordinateRow106
              (coverLeaf50)
              (.split ![0, 1, -1, -1, -1, 0, 0, 0, 1]
                (coverLeaf51)
                (coverLeaf52)))))
        (.split coordinateRow102
          (.split coordinateRow99
            (.split ![131, 131, -269, -69, -69, 331, -69, -69, -69]
              (coverLeaf53)
              (.split ![131, 131, -269, 131, -269, 331, -69, -69, -69]
                (coverLeaf54)
                (coverLeaf55)))
            (.split coordinateRow101
              (coverLeaf56)
              (coverLeaf57)))
          (.split ![269, -331, 69, -331, -331, -331, 69, 69, 469]
            (.split coordinateRow99
              (.split ![131, -69, -69, 331, 331, 331, -69, -69, -469]
                (coverLeaf58)
                (coverLeaf59))
              (coverLeaf60))
            (.split ![269, -131, -131, -331, -331, -331, 69, 69, 469]
              (coverLeaf61)
              (.split ![269, -131, -131, -131, -531, -331, 69, 69, 469]
                (coverLeaf62)
                (coverLeaf63)))))
/-- Affine cut subtree 1 assigning points of row 168 to simplices in the 9-atom cover, part 47. -/
noncomputable def certificate168Cover01 : CubeRootPolytopeCutTree 8 := .split certificate168Cut01 certificate168Cover02 certificate168Cover03
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 168 in the 9-atom cover, part 47. -/
noncomputable def certificate168 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 168, [.subset 31, .gapLower 5, .gapLower 0, .subset 263, .subset 56, .subset 97, .subset 43, .subset 265, .subset 288, .gapLower 1, .gapLower 3, .gapLower 6],
    (simplexGroup01 ++
      simplexGroup02 ++
      simplexGroup03 ++
      simplexGroup04),
    certificate168Cover01⟩
/-- The list of simplices charged together as group 5 of the 9-atom cover, part 47. -/
noncomputable def simplexGroup05 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex55, quadratureSimplex56, quadratureSimplex57, quadratureSimplex58, quadratureSimplex59, quadratureSimplex60, quadratureSimplex61]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 169 in the 9-atom cover, part 47. -/
noncomputable def certificate169 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 169, [.subset 263, .gapLower 4, .gapLower 3, .subset 27, .subset 262, .gapLower 1, .gapLower 5, .gapLower 6, .subset 264, .gapLower 0],
    (simplexGroup05),
    .split ![-131, -131, 269, 69, -131, -531, 69, 69, 269]
      (.split ![131, 131, 131, -69, 531, -669, -69, -69, 131]
        (coverLeaf64)
        (.split ![131, 131, 131, 331, 131, -669, -69, -69, 131]
          (coverLeaf65)
          (coverLeaf66)))
      (.split ![-131, 69, 69, 69, -131, -131, -331, 69, 269]
        (.split ![-131, 69, 69, 69, -131, -531, 69, 69, 269]
          (coverLeaf67)
          (coverLeaf68))
        (.split ![-131, 69, 69, 69, -131, -131, -131, -131, 269]
          (coverLeaf69)
          (coverLeaf70)))⟩
/-- The list of simplices charged together as group 6 of the 9-atom cover, part 47. -/
noncomputable def simplexGroup06 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex62, quadratureSimplex63, quadratureSimplex64, quadratureSimplex65, quadratureSimplex66, quadratureSimplex67, quadratureSimplex68, quadratureSimplex69, quadratureSimplex70, quadratureSimplex71, quadratureSimplex72, quadratureSimplex73, quadratureSimplex74, quadratureSimplex75, quadratureSimplex76, quadratureSimplex77]
/-- The list of simplices charged together as group 7 of the 9-atom cover, part 47. -/
noncomputable def simplexGroup07 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex78, quadratureSimplex79, quadratureSimplex80]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 170 in the 9-atom cover, part 47. -/
noncomputable def certificate170 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 170, [.subset 262, .subset 135, .gapLower 4, .gapLower 3, .subset 265, .subset 263, .gapLower 0, .gapLower 5, .gapLower 6, .subset 27, .subset 28],
    (simplexGroup06 ++
      simplexGroup07),
    .split ![-31, 169, 69, -31, -31, -31, -31, 69, -31]
      (.split ![-69, -269, -69, -69, 531, -269, 131, -69, -69]
        (.split coordinateRow176
          (.split ![69, 269, 69, 69, -131, -131, -131, 69, 69]
            (coverLeaf71)
            (coverLeaf72))
          (.split coordinateRow177
            (coverLeaf73)
            (.split coordinateRow178
              (coverLeaf74)
              (coverLeaf75))))
        (.split ![-1, -1, 0, 1, 1, -1, 1, 0, -1]
          (.split ![-69, -269, -69, 331, 131, -269, 131, -69, -69]
            (coverLeaf76)
            (coverLeaf77))
          (.split ![-1, -1, 0, 1, 1, 0, 0, 0, -1]
            (coverLeaf78)
            (coverLeaf79))))
      (.split ![-131, 69, 69, -131, -131, 269, 69, 69, -131]
        (.split coordinateRow178
          (.split coordinateRow177
            (coverLeaf80)
            (.split coordinateRow179
              (coverLeaf81)
              (coverLeaf82)))
          (.split coordinateRow179
            (coverLeaf83)
            (.split ![131, -69, -69, 131, 131, -69, -69, -269, 131]
              (coverLeaf84)
              (coverLeaf85))))
        (.split coordinateRow177
          (.split coordinateRow176
            (coverLeaf86)
            (coverLeaf87))
          (.split coordinateRow178
            (coverLeaf88)
            (coverLeaf89))))⟩
/-- The list of simplices charged together as group 8 of the 9-atom cover, part 47. -/
noncomputable def simplexGroup08 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex81, quadratureSimplex82, quadratureSimplex83, quadratureSimplex84]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 171 in the 9-atom cover, part 47. -/
noncomputable def certificate171 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 171, [.subset 259, .gapLower 4, .gapLower 3, .subset 56, .subset 27, .subset 264, .gapLower 5, .gapLower 6, .gapLower 1, .gapLower 0],
    (simplexGroup08),
    .split ![0, 0, 0, -1, 0, -1, 0, 0, 1]
      (.split ![0, 0, 0, 1, 1, 0, 0, 0, -1]
        (coverLeaf90)
        (coverLeaf91))
      (.split ![0, 0, 0, 0, -1, -1, 0, 0, 1]
        (coverLeaf92)
        (coverLeaf93))⟩
/-- The list of simplices charged together as group 9 of the 9-atom cover, part 47. -/
noncomputable def simplexGroup09 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex85, quadratureSimplex86, quadratureSimplex87, quadratureSimplex88, quadratureSimplex89]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 177 in the 9-atom cover, part 47. -/
noncomputable def certificate177 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 177, [.gapLower 2, .subset 60, .subset 259, .subset 31, .gapLower 3, .gapLower 4, .subset 260, .gapLower 5, .gapLower 0, .subset 133],
    (simplexGroup09),
    .split ![-69, -69, 331, 131, -69, 131, -69, -69, -69]
      (.split ![69, 69, -331, 69, -131, -131, 69, 69, 69]
        (coverLeaf94)
        (coverLeaf95))
      (.split ![-69, -69, 331, 131, 131, -69, -69, -69, -69]
        (coverLeaf96)
        (.split ![0, 0, 1, 1, 1, 0, 0, 0, -1]
          (coverLeaf97)
          (coverLeaf98)))⟩
/-- The list of simplices charged together as group 10 of the 9-atom cover, part 47. -/
noncomputable def simplexGroup10 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex90, quadratureSimplex91, quadratureSimplex92, quadratureSimplex93, quadratureSimplex94, quadratureSimplex95]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 178 in the 9-atom cover, part 47. -/
noncomputable def certificate178 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 178, [.subset 194, .subset 78, .gapLower 3, .subset 135, .subset 193, .gapLower 2, .subset 31, .gapLower 4, .subset 113, .gapLower 1, .subset 257],
    (simplexGroup10),
    .split ![0, 0, 0, -1, -1, 0, 0, 1, 0]
      (.split ![-69, 131, 131, -269, -69, -69, 131, 131, -69]
        (coverLeaf99)
        (.split ![-69, 131, 131, -69, -269, -69, 131, 131, -69]
          (coverLeaf100)
          (coverLeaf101)))
      (.split ![0, 0, 0, 0, -2, 0, 0, 1, 0]
        (coverLeaf102)
        (.split ![0, 0, 0, 0, -1, -1, 0, 1, 0]
          (coverLeaf103)
          (coverLeaf104)))⟩
/-- The list of simplices charged together as group 11 of the 9-atom cover, part 47. -/
noncomputable def simplexGroup11 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex96, quadratureSimplex97, quadratureSimplex98, quadratureSimplex99, quadratureSimplex100]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 180 in the 9-atom cover, part 47. -/
noncomputable def certificate180 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 180, [.subset 31, .subset 131, .subset 192, .gapLower 1, .gapLower 2, .gapLower 3, .gapLower 7, .subset 78, .gapLower 4, .subset 113],
    (simplexGroup11),
    .split ![-1, 0, -1, 0, 0, 0, 1, 0, 0]
      (.split ![1, 1, 0, 0, 0, 0, -1, 0, 0]
        (coverLeaf105)
        (coverLeaf106))
      (.split ![-1, 0, 0, -1, 0, 0, 1, 0, 0]
        (coverLeaf107)
        (.split ![-1, 0, 0, 0, -1, 0, 1, 0, 0]
          (coverLeaf108)
          (coverLeaf109)))⟩
/-- The list of simplices charged together as group 12 of the 9-atom cover, part 47. -/
noncomputable def simplexGroup12 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex101, quadratureSimplex102, quadratureSimplex103, quadratureSimplex104, quadratureSimplex105, quadratureSimplex106, quadratureSimplex107, quadratureSimplex108, quadratureSimplex109, quadratureSimplex110, quadratureSimplex111, quadratureSimplex112, quadratureSimplex113, quadratureSimplex114, quadratureSimplex115, quadratureSimplex116]
/-- The list of simplices charged together as group 13 of the 9-atom cover, part 47. -/
noncomputable def simplexGroup13 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex117, quadratureSimplex118, quadratureSimplex119, quadratureSimplex120]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 183 in the 9-atom cover, part 47. -/
noncomputable def certificate183 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 183, [.subset 135, .gapLower 3, .gapLower 1, .gapLower 0, .subset 259, .subset 31, .subset 57, .gapLower 4, .subset 264, .subset 137, .gapLower 5],
    (simplexGroup12 ++
      simplexGroup13),
    .split ![1, 1, 0, -1, 0, 0, 0, 0, 0]
      (.split ![0, 1, 1, 0, 0, -1, 0, 0, 0]
        (.split coordinateRow300
          (.split coordinateRow301
            (coverLeaf110)
            (.split coordinateRow302
              (coverLeaf111)
              (coverLeaf112)))
          (.split coordinateRow302
            (coverLeaf113)
            (.split ![0, -1, -1, 1, 0, 0, 0, 0, 0]
              (coverLeaf114)
              (coverLeaf115))))
        (.split ![0, 2, 0, -1, 1, -1, 0, 0, 0]
          (.split coordinateRow300
            (coverLeaf116)
            (coverLeaf117))
          (.split ![0, 2, 0, 0, 0, -1, 0, 0, 0]
            (coverLeaf118)
            (coverLeaf119))))
      (.split ![69, 69, -131, -331, -131, 69, 69, 69, 69]
        (.split ![-1, 0, 1, 1, 0, -1, 0, 0, 0]
          (.split coordinateRow301
            (coverLeaf120)
            (.split coordinateRow303
              (coverLeaf121)
              (coverLeaf122)))
          (.split ![-1, 1, 0, 0, 1, -1, 0, 0, 0]
            (coverLeaf123)
            (.split ![-1, 1, 0, 1, 0, -1, 0, 0, 0]
              (coverLeaf124)
              (coverLeaf125))))
        (.split coordinateRow303
          (.split coordinateRow301
            (coverLeaf126)
            (coverLeaf127))
          (.split ![131, -69, -69, 131, 331, -69, -69, -69, -69]
            (coverLeaf128)
            (coverLeaf129))))⟩

end LeanGoldbach.CubeRootNinePolytopePart47
