/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootEightPolytopeCosts.Part24.Data01

namespace LeanGoldbach.CubeRootEightPolytopePart24

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- At leaf 39 of the 8-atom cover, part 24, these witnesses imply membership in simplex 4 from the active inequalities. -/
def coverLeaf39 : CubeRootPolytopeCutTree 7 :=
  .simplex 4 ![[(7, (mkRat 700 3))], [(8, (mkRat 500 3))], [(5, (mkRat 1000 3))], [(6, (mkRat 500 3))], [(3, 400)], [(12, 3), (13, (mkRat 3 2))], [(13, (mkRat 4 3))], [(0, (mkRat 1100 3))]]
/-- At leaf 40 of the 8-atom cover, part 24, these witnesses imply membership in simplex 2 from the active inequalities. -/
def coverLeaf40 : CubeRootPolytopeCutTree 7 :=
  .simplex 2 ![[(7, (mkRat 700 3))], [(8, (mkRat 500 3))], [(5, (mkRat 1000 3))], [(6, (mkRat 500 3))], [(11, 2)], [(2, (mkRat 800 3))], [(13, (mkRat 14 3))], [(10, (mkRat 17 6))]]
/-- At leaf 41 of the 8-atom cover, part 24, these witnesses imply membership in simplex 3 from the active inequalities. -/
def coverLeaf41 : CubeRootPolytopeCutTree 7 :=
  .simplex 3 ![[(7, (mkRat 700 3))], [(8, (mkRat 500 3))], [(5, (mkRat 1000 3))], [(6, (mkRat 500 3))], [(11, 2)], [(12, (mkRat 8 3))], [(14, (mkRat 17 6))], [(13, (mkRat 11 3))]]
/-- At leaf 42 of the 8-atom cover, part 24, these witnesses imply membership in simplex 4 from the active inequalities. -/
def coverLeaf42 : CubeRootPolytopeCutTree 7 :=
  .simplex 4 ![[(7, (mkRat 700 3))], [(8, (mkRat 500 3))], [(5, (mkRat 1000 3))], [(6, (mkRat 500 3))], [(3, 400)], [(14, (mkRat 3 2))], [(12, (mkRat 8 3)), (14, (mkRat 4 3))], [(0, (mkRat 1100 3))]]
/-- At leaf 43 of the 8-atom cover, part 24, these witnesses imply membership in simplex 5 from the active inequalities. -/
def coverLeaf43 : CubeRootPolytopeCutTree 7 :=
  .simplex 5 ![[(7, (mkRat 700 3))], [(8, (mkRat 500 3))], [(5, (mkRat 1000 3))], [(13, (mkRat 5 6))], [(2, (mkRat 800 3))], [(11, (mkRat 7 6))], [(12, (mkRat 7 3))], [(10, (mkRat 17 6))]]
/-- At leaf 44 of the 8-atom cover, part 24, these witnesses imply membership in simplex 11 from the active inequalities. -/
def coverLeaf44 : CubeRootPolytopeCutTree 7 :=
  .simplex 11 ![[(7, (mkRat 700 3))], [(8, (mkRat 500 3))], [(14, (mkRat 5 6))], [(2, (mkRat 800 3))], [(13, (mkRat 7 6))], [(6, (mkRat 700 3))], [(12, (mkRat 7 3))], [(10, (mkRat 17 6))]]
/-- At leaf 45 of the 8-atom cover, part 24, these witnesses imply membership in simplex 24 from the active inequalities. -/
def coverLeaf45 : CubeRootPolytopeCutTree 7 :=
  .simplex 24 ![[(9, (mkRat 700 3))], [(8, (mkRat 500 3))], [(2, (mkRat 800 3))], [(14, (mkRat 3 2))], [(5, (mkRat 1400 3))], [(6, (mkRat 700 3))], [(12, (mkRat 7 3))], [(10, (mkRat 17 6))]]
/-- At leaf 46 of the 8-atom cover, part 24, these witnesses imply membership in simplex 6 from the active inequalities. -/
def coverLeaf46 : CubeRootPolytopeCutTree 7 :=
  .simplex 6 ![[(7, (mkRat 700 3))], [(8, (mkRat 500 3))], [(5, (mkRat 1000 3))], [(13, (mkRat 5 6))], [(4, (mkRat 800 3))], [(11, (mkRat 7 6))], [(3, (mkRat 1700 3))], [(12, (mkRat 11 6))]]
/-- At leaf 47 of the 8-atom cover, part 24, these witnesses imply membership in simplex 12 from the active inequalities. -/
def coverLeaf47 : CubeRootPolytopeCutTree 7 :=
  .simplex 12 ![[(7, (mkRat 700 3))], [(8, (mkRat 500 3))], [(14, (mkRat 5 6))], [(4, (mkRat 800 3))], [(13, (mkRat 7 6))], [(6, (mkRat 700 3))], [(3, (mkRat 1700 3))], [(12, (mkRat 11 6))]]
/-- At leaf 48 of the 8-atom cover, part 24, these witnesses imply membership in simplex 25 from the active inequalities. -/
def coverLeaf48 : CubeRootPolytopeCutTree 7 :=
  .simplex 25 ![[(9, (mkRat 700 3))], [(8, (mkRat 500 3))], [(4, (mkRat 800 3))], [(14, (mkRat 3 2))], [(5, (mkRat 1400 3))], [(6, (mkRat 700 3))], [(3, (mkRat 1700 3))], [(12, (mkRat 11 6))]]
/-- At leaf 49 of the 8-atom cover, part 24, these witnesses imply membership in simplex 7 from the active inequalities. -/
def coverLeaf49 : CubeRootPolytopeCutTree 7 :=
  .simplex 7 ![[(7, (mkRat 700 3))], [(8, (mkRat 500 3))], [(11, (mkRat 1000 3))], [(6, (mkRat 500 3))], [(10, (mkRat 3 2))], [(13, 400)], [(2, (mkRat 800 3))], [(0, (mkRat 1400 3))]]
/-- At leaf 50 of the 8-atom cover, part 24, these witnesses imply membership in simplex 8 from the active inequalities. -/
def coverLeaf50 : CubeRootPolytopeCutTree 7 :=
  .simplex 8 ![[(7, (mkRat 700 3))], [(8, (mkRat 500 3))], [(11, (mkRat 1000 3))], [(6, (mkRat 500 3))], [(12, (mkRat 3 2))], [(2, (mkRat 800 3))], [(13, (mkRat 1100 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 51 of the 8-atom cover, part 24, these witnesses imply membership in simplex 9 from the active inequalities. -/
def coverLeaf51 : CubeRootPolytopeCutTree 7 :=
  .simplex 9 ![[(7, (mkRat 700 3))], [(8, (mkRat 500 3))], [(11, (mkRat 1000 3))], [(13, (mkRat 5 6))], [(2, (mkRat 800 3))], [(12, (mkRat 7 6))], [(10, (mkRat 11 6))], [(3, (mkRat 1400 3))]]
/-- At leaf 52 of the 8-atom cover, part 24, these witnesses imply membership in simplex 10 from the active inequalities. -/
def coverLeaf52 : CubeRootPolytopeCutTree 7 :=
  .simplex 10 ![[(7, (mkRat 700 3))], [(8, (mkRat 500 3))], [(14, (mkRat 5 6))], [(2, (mkRat 800 3))], [(13, (mkRat 7 6))], [(6, (mkRat 700 3))], [(10, (mkRat 11 6))], [(3, (mkRat 1400 3))]]
/-- At leaf 53 of the 8-atom cover, part 24, these witnesses imply membership in simplex 23 from the active inequalities. -/
def coverLeaf53 : CubeRootPolytopeCutTree 7 :=
  .simplex 23 ![[(9, (mkRat 700 3))], [(8, (mkRat 500 3))], [(2, (mkRat 800 3))], [(14, (mkRat 3 2))], [(11, (mkRat 1400 3))], [(6, (mkRat 700 3))], [(10, (mkRat 11 6))], [(3, (mkRat 1400 3))]]
/-- At leaf 54 of the 8-atom cover, part 24, these witnesses imply membership in simplex 13 from the active inequalities. -/
def coverLeaf54 : CubeRootPolytopeCutTree 7 :=
  .simplex 13 ![[(7, (mkRat 700 3))], [(1, (mkRat 500 3))], [(6, (mkRat 500 3))], [(13, (mkRat 3 2))], [(2, (mkRat 800 3))], [(14, (mkRat 1300 3))], [(12, (mkRat 1600 3))], [(0, (mkRat 1400 3))]]
/-- At leaf 55 of the 8-atom cover, part 24, these witnesses imply membership in simplex 15 from the active inequalities. -/
def coverLeaf55 : CubeRootPolytopeCutTree 7 :=
  .simplex 15 ![[(7, (mkRat 700 3))], [(1, (mkRat 500 3))], [(6, (mkRat 500 3))], [(5, 300)], [(14, 400)], [(2, (mkRat 800 3))], [(11, (mkRat 1600 3))], [(0, (mkRat 1400 3))]]
/-- At leaf 56 of the 8-atom cover, part 24, these witnesses imply membership in simplex 16 from the active inequalities. -/
def coverLeaf56 : CubeRootPolytopeCutTree 7 :=
  .simplex 16 ![[(7, (mkRat 700 3))], [(1, (mkRat 500 3))], [(14, (mkRat 5 6))], [(2, (mkRat 800 3))], [(13, (mkRat 3 2))], [(5, (mkRat 1300 3))], [(12, (mkRat 1600 3))], [(0, (mkRat 1400 3))]]
/-- At leaf 57 of the 8-atom cover, part 24, these witnesses imply membership in simplex 19 from the active inequalities. -/
def coverLeaf57 : CubeRootPolytopeCutTree 7 :=
  .simplex 19 ![[(9, (mkRat 700 3))], [(1, (mkRat 500 3))], [(2, (mkRat 800 3))], [(14, (mkRat 11 6))], [(6, 300)], [(5, (mkRat 1300 3))], [(12, (mkRat 1600 3))], [(0, (mkRat 1400 3))]]
/-- At leaf 58 of the 8-atom cover, part 24, these witnesses imply membership in simplex 14 from the active inequalities. -/
def coverLeaf58 : CubeRootPolytopeCutTree 7 :=
  .simplex 14 ![[(7, (mkRat 700 3))], [(1, (mkRat 500 3))], [(6, (mkRat 500 3))], [(14, (mkRat 3 2))], [(2, (mkRat 800 3))], [(11, (mkRat 1300 3))], [(12, (mkRat 1100 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 59 of the 8-atom cover, part 24, these witnesses imply membership in simplex 17 from the active inequalities. -/
def coverLeaf59 : CubeRootPolytopeCutTree 7 :=
  .simplex 17 ![[(7, (mkRat 700 3))], [(1, (mkRat 500 3))], [(13, (mkRat 5 6))], [(2, (mkRat 800 3))], [(14, (mkRat 3 2))], [(15, (mkRat 13 6))], [(12, (mkRat 1100 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 60 of the 8-atom cover, part 24, these witnesses imply membership in simplex 18 from the active inequalities. -/
def coverLeaf60 : CubeRootPolytopeCutTree 7 :=
  .simplex 18 ![[(7, (mkRat 700 3))], [(1, (mkRat 500 3))], [(13, (mkRat 5 6))], [(2, (mkRat 800 3))], [(11, 300)], [(15, (mkRat 7 6))], [(5, (mkRat 1100 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 61 of the 8-atom cover, part 24, these witnesses imply membership in simplex 20 from the active inequalities. -/
def coverLeaf61 : CubeRootPolytopeCutTree 7 :=
  .simplex 20 ![[(9, (mkRat 700 3))], [(1, (mkRat 500 3))], [(2, (mkRat 800 3))], [(13, (mkRat 11 6))], [(6, 300)], [(14, (mkRat 13 6))], [(12, (mkRat 1100 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 62 of the 8-atom cover, part 24, these witnesses imply membership in simplex 21 from the active inequalities. -/
def coverLeaf62 : CubeRootPolytopeCutTree 7 :=
  .simplex 21 ![[(9, (mkRat 700 3))], [(1, (mkRat 500 3))], [(2, (mkRat 800 3))], [(13, (mkRat 11 6))], [(15, (mkRat 3 2))], [(14, (mkRat 7 6))], [(5, (mkRat 1100 3))], [(3, (mkRat 1400 3))]]
/-- At leaf 63 of the 8-atom cover, part 24, these witnesses imply membership in simplex 22 from the active inequalities. -/
def coverLeaf63 : CubeRootPolytopeCutTree 7 :=
  .simplex 22 ![[(9, (mkRat 700 3))], [(1, (mkRat 500 3))], [(2, (mkRat 800 3))], [(11, (mkRat 1100 3))], [(15, (mkRat 3 2))], [(6, (mkRat 700 3))], [(5, (mkRat 1100 3))], [(3, (mkRat 1400 3))]]
/-- Retrieves a row of the 8-atom mark table by its bounded index. -/
def rowAt (i : Fin 227) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 8)[i.val]'(i.isLt)
/-- List of simplex covers with affine cuts for the 8-atom rows in part 24, block 0. -/
def cubeRootEightDirectPolytopesPart24Block0 : List (CubeRootPolytopeSimplexCertificate 7) := [
  ⟨rowAt 145, [.gapLower 2, .subset 131, .subset 96, .subset 29, .subset 44, .subset 132, .gapLower 3, .subset 39, .subset 69, .gapLower 0],
    [
      quadratureSimplex0,
      quadratureSimplex1,
      quadratureSimplex2,
      quadratureSimplex3,
      quadratureSimplex4,
      quadratureSimplex5,
      quadratureSimplex6,
      quadratureSimplex7,
      quadratureSimplex8,
      quadratureSimplex9,
      quadratureSimplex10,
      quadratureSimplex11,
      quadratureSimplex12,
      quadratureSimplex13
    ],
    .split ![0, 0, 1, 0, 0, 1, 0, -1]
      (.split ![0, 0, 0, -2, 0, 0, 1, 0]
        (.split coordinateRow35
          (.split ![0, 0, 0, 0, 0, -2, -1, 2]
            (coverLeaf0)
            (.split coordinateRow36
              (coverLeaf1)
              (coverLeaf2)))
          (.split ![0, 0, -2, 0, 0, 0, 1, 0]
            (coverLeaf3)
            (.split ![0, 0, -1, -1, 0, 0, 1, 0]
              (coverLeaf4)
              (coverLeaf5))))
        (.split coordinateRow36
          (.split coordinateRow37
            (coverLeaf6)
            (coverLeaf7))
          (.split coordinateRow37
            (coverLeaf8)
            (coverLeaf9))))
      (.split ![0, 0, 1, -1, -1, 1, 1, -1]
        (.split coordinateRow35
          (.split ![0, 0, -1, 2, 0, -1, -1, 1]
            (coverLeaf10)
            (coverLeaf11))
          (coverLeaf12))
        (.split coordinateRow37
          (coverLeaf13)
          (coverLeaf14)))⟩,
  ⟨rowAt 146, [.gapLower 5, .subset 23, .gapLower 1, .subset 28, .subset 27, .subset 41, .subset 39, .gapLower 6, .subset 48, .gapLower 0],
    [
      quadratureSimplex14,
      quadratureSimplex15,
      quadratureSimplex16,
      quadratureSimplex17,
      quadratureSimplex18,
      quadratureSimplex19,
      quadratureSimplex20,
      quadratureSimplex21,
      quadratureSimplex22,
      quadratureSimplex23,
      quadratureSimplex24,
      quadratureSimplex25,
      quadratureSimplex26,
      quadratureSimplex27,
      quadratureSimplex28,
      quadratureSimplex29
    ],
    .split ![1, 1, 0, 1, 0, -1, 1, -1]
      (.split coordinateRow81
        (.split coordinateRow82
          (.split coordinateRow83
            (coverLeaf15)
            (coverLeaf16))
          (.split coordinateRow84
            (coverLeaf17)
            (coverLeaf18)))
        (.split coordinateRow82
          (.split coordinateRow83
            (coverLeaf19)
            (coverLeaf20))
          (.split coordinateRow84
            (.split ![-131, -131, 269, -131, 69, 269, -131, -131]
              (coverLeaf21)
              (coverLeaf22))
            (coverLeaf23))))
      (.split coordinateRow84
        (.split coordinateRow83
          (coverLeaf24)
          (.split coordinateRow85
            (coverLeaf25)
            (coverLeaf26)))
        (.split coordinateRow86
          (.split coordinateRow85
            (coverLeaf27)
            (coverLeaf28))
          (.split ![-31, 169, 69, -31, 69, -31, -31, -31]
            (coverLeaf29)
            (coverLeaf30))))⟩,
  ⟨rowAt 147, [.gapLower 5, .subset 23, .subset 26, .subset 27, .subset 41, .subset 39, .gapLower 0, .gapLower 6, .subset 48, .subset 28],
    [
      quadratureSimplex30,
      quadratureSimplex31,
      quadratureSimplex32,
      quadratureSimplex33,
      quadratureSimplex34,
      quadratureSimplex35
    ],
    .split coordinateRow85
      (.split ![-1, -1, 0, -1, 0, 1, -1, 1]
        (coverLeaf31)
        (.split coordinateRow81
          (coverLeaf32)
          (coverLeaf33)))
      (.split coordinateRow86
        (coverLeaf34)
        (.split ![31, -169, -69, 31, -69, 31, 31, 31]
          (coverLeaf35)
          (coverLeaf36)))⟩,
  ⟨rowAt 148, [.gapLower 1, .subset 23, .gapLower 6, .gapLower 5, .subset 27, .subset 41, .gapLower 3, .subset 38, .subset 133, .subset 28],
    [
      quadratureSimplex36,
      quadratureSimplex37,
      quadratureSimplex38,
      quadratureSimplex39,
      quadratureSimplex40,
      quadratureSimplex41,
      quadratureSimplex42,
      quadratureSimplex43,
      quadratureSimplex44,
      quadratureSimplex45,
      quadratureSimplex46,
      quadratureSimplex47,
      quadratureSimplex48,
      quadratureSimplex49,
      quadratureSimplex50,
      quadratureSimplex51,
      quadratureSimplex52,
      quadratureSimplex53,
      quadratureSimplex54,
      quadratureSimplex55,
      quadratureSimplex56,
      quadratureSimplex57,
      quadratureSimplex58,
      quadratureSimplex59,
      quadratureSimplex60,
      quadratureSimplex61
    ],
    .split ![131, 131, -69, 131, 131, 131, -69, -269]
      (.split ![131, -69, 131, 131, 131, 331, -269, -269]
        (.split ![131, 31, 31, 131, 131, 131, -169, -169]
          (.split ![131, 131, -69, 131, 131, 131, -269, -69]
            (.split ![0, -1, 1, 0, 0, 0, 1, -1]
              (coverLeaf37)
              (coverLeaf38))
            (coverLeaf39))
          (.split ![-131, -31, -31, -131, -131, -131, 69, 269]
            (coverLeaf40)
            (.split ![-131, 69, -131, -131, -131, -131, 69, 269]
              (coverLeaf41)
              (coverLeaf42))))
        (.split ![-131, -131, 69, -131, -131, 69, -131, 269]
          (.split coordinateRow162
            (coverLeaf43)
            (.split coordinateRow163
              (coverLeaf44)
              (coverLeaf45)))
          (.split coordinateRow162
            (coverLeaf46)
            (.split coordinateRow163
              (coverLeaf47)
              (coverLeaf48)))))
      (.split ![0, 1, 0, 0, 1, 0, 0, -1]
        (.split ![-131, -331, 269, -131, -131, 69, -131, 269]
          (.split coordinateRow164
            (coverLeaf49)
            (coverLeaf50))
          (.split ![-131, -331, 269, 69, -331, 69, -131, 269]
            (coverLeaf51)
            (.split coordinateRow163
              (coverLeaf52)
              (coverLeaf53))))
        (.split coordinateRow164
          (.split coordinateRow165
            (.split ![0, 0, -1, 0, -1, -1, 1, 1]
              (coverLeaf54)
              (coverLeaf55))
            (.split coordinateRow163
              (coverLeaf56)
              (coverLeaf57)))
          (.split coordinateRow163
            (.split coordinateRow165
              (coverLeaf58)
              (.split coordinateRow166
                (coverLeaf59)
                (coverLeaf60)))
            (.split coordinateRow166
              (coverLeaf61)
              (.split ![-131, -131, 269, 69, -131, 69, -131, 69]
                (coverLeaf62)
                (coverLeaf63))))))⟩]

end LeanGoldbach.CubeRootEightPolytopePart24
