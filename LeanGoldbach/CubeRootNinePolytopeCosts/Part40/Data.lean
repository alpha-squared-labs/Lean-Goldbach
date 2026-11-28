/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part40.Data02

namespace LeanGoldbach.CubeRootNinePolytopePart40

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- List of simplex covers with affine cuts for the 9-atom rows in part 40, block 1. -/
noncomputable def cubeRootNineDirectPolytopesPart40Block1 : List (CubeRootPolytopeSimplexCertificate 8) := [
  ⟨rowAt 142, [.subset 31, .subset 43, .subset 97, .gapLower 5, .gapLower 0, .subset 265, .gapLower 1, .gapLower 3, .subset 288, .gapLower 6, .subset 263],
    [
      quadratureSimplex61,
      quadratureSimplex62,
      quadratureSimplex63,
      quadratureSimplex64,
      quadratureSimplex65,
      quadratureSimplex66,
      quadratureSimplex67,
      quadratureSimplex68,
      quadratureSimplex69,
      quadratureSimplex70,
      quadratureSimplex71,
      quadratureSimplex72
    ],
    .split ![1, 0, 0, 0, 1, -1, 0, 0, 0]
      (.split ![131, 131, -269, 131, -269, 331, -69, -69, -69]
        (.split coordinateRow192
          (.split coordinateRow193
            (coverLeaf64)
            (.split coordinateRow194
              (coverLeaf65)
              (coverLeaf66)))
          (.split ![-131, -131, 269, -131, 269, -131, -131, 69, 69]
            (coverLeaf67)
            (.split ![-131, 69, 69, -131, 269, -131, -131, 69, 69]
              (coverLeaf68)
              (coverLeaf69))))
        (.split coordinateRow193
          (.split ![0, 0, -1, 0, -1, 1, 0, 0, 0]
            (coverLeaf70)
            (coverLeaf71))
          (coverLeaf72)))
      (.split ![1, 0, 0, 1, 0, -1, 0, 0, 0]
        (.split coordinateRow192
          (.split coordinateRow194
            (coverLeaf73)
            (coverLeaf74))
          (coverLeaf75))
        (.split ![69, -131, 69, 69, 69, -331, 69, 69, 69]
          (.split ![131, -69, -69, -69, -69, 331, -69, -69, -69]
            (coverLeaf76)
            (coverLeaf77))
          (coverLeaf78)))⟩,
  ⟨rowAt 143, [.gapLower 5, .subset 27, .gapLower 0, .subset 29, .subset 43, .gapLower 6, .subset 97, .gapLower 3, .gapLower 7, .subset 44, .subset 263],
    [
      quadratureSimplex73,
      quadratureSimplex74,
      quadratureSimplex75,
      quadratureSimplex76,
      quadratureSimplex77,
      quadratureSimplex78,
      quadratureSimplex79,
      quadratureSimplex80,
      quadratureSimplex81,
      quadratureSimplex82,
      quadratureSimplex83,
      quadratureSimplex84,
      quadratureSimplex85,
      quadratureSimplex86,
      quadratureSimplex87,
      quadratureSimplex88,
      quadratureSimplex89,
      quadratureSimplex90
    ],
    .split ![-1, 0, 1, 1, 0, 0, -1, 0, 0]
      (.split ![131, -69, 131, 331, -69, 131, -269, -69, -69]
        (.split ![-331, 69, 69, -131, 69, -131, 69, 69, 69]
          (.split coordinateRow226
            (coverLeaf79)
            (coverLeaf80))
          (.split coordinateRow226
            (coverLeaf81)
            (.split ![-1, 0, 1, 1, 0, -1, 0, 0, 0]
              (coverLeaf82)
              (coverLeaf83))))
        (.split ![-69, -69, 331, 531, -69, 331, -669, -69, -69]
          (.split ![-131, 69, -131, -331, 69, -331, 469, 69, 69]
            (coverLeaf84)
            (coverLeaf85))
          (.split ![-69, -69, 331, 531, -69, 331, -269, -469, -69]
            (coverLeaf86)
            (.split ![-69, -69, 331, 531, -69, 331, -269, -269, -269]
              (coverLeaf87)
              (coverLeaf88)))))
      (.split ![-531, 69, 269, 69, 69, -131, -131, 69, 69]
        (.split ![531, -69, -269, -69, -69, 331, 331, -469, -69]
          (.split ![-531, 69, 269, 69, 69, -331, 69, 69, 69]
            (coverLeaf89)
            (coverLeaf90))
          (.split coordinateRow225
            (coverLeaf91)
            (coverLeaf92)))
        (.split ![131, 331, -269, -69, -69, 331, -69, -69, -69]
          (.split ![-331, -131, 269, 69, 69, -131, -131, 69, 69]
            (coverLeaf93)
            (.split ![1, -1, 0, 0, 0, -1, 1, 0, 0]
              (coverLeaf94)
              (coverLeaf95)))
          (.split coordinateRow226
            (.split ![-531, 69, 269, 69, 69, 69, -331, 69, 69]
              (coverLeaf96)
              (coverLeaf97))
            (coverLeaf98))))⟩,
  ⟨rowAt 144, [.subset 27, .gapLower 7, .gapLower 0, .gapLower 3, .subset 137, .gapLower 4, .subset 384, .gapLower 1, .gapLower 5, .subset 263],
    [
      quadratureSimplex91,
      quadratureSimplex92,
      quadratureSimplex93,
      quadratureSimplex94
    ],
    .split ![331, -69, -69, 131, 131, -69, -69, 131, -269]
      (.split ![131, 131, -69, 131, 131, -69, -69, 131, -269]
        (coverLeaf99)
        (coverLeaf100))
      (.split ![331, -69, -69, 331, -69, -69, -69, 131, -269]
        (coverLeaf101)
        (coverLeaf102))⟩,
  ⟨rowAt 146, [.subset 112, .subset 53, .gapLower 0, .subset 31, .gapLower 2, .gapLower 5, .gapLower 6, .gapLower 4, .subset 257, .subset 195],
    [
      quadratureSimplex95,
      quadratureSimplex96,
      quadratureSimplex97,
      quadratureSimplex98
    ],
    .split coordinateRow261
      (.split ![-331, 69, -131, -131, -131, 69, 69, 69, 69]
        (coverLeaf103)
        (coverLeaf104))
      (.split ![69, 69, 69, 69, -131, -331, 69, 69, 69]
        (coverLeaf105)
        (coverLeaf106))⟩]

end LeanGoldbach.CubeRootNinePolytopePart40
