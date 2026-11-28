/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part51.Data06

namespace LeanGoldbach.CubeRootNinePolytopePart51

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Affine cut subtree 25 assigning points of row 193 to simplices in the 9-atom cover, part 51. -/
noncomputable def certificate193Cover25 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow376
                (.split ![-1, 0, 0, -1, 0, 1, 0, 0, 0]
                  (.split coordinateRow390
                    (.split ![-2, 0, -1, -1, 1, 1, 0, 0, 0]
                      (.split ![2, 0, 1, 1, 0, -2, 0, 0, 0]
                        (coverLeaf390)
                        (coverLeaf391))
                      (coverLeaf392))
                    (.split coordinateRow385
                      (coverLeaf393)
                      (coverLeaf394)))
                  (.split coordinateRow347
                    (.split coordinateRow345
                      (.split coordinateRow385
                        (coverLeaf395)
                        (.split coordinateRow386
                          (coverLeaf396)
                          (coverLeaf397)))
                      (.split ![-1, 0, 1, -2, 0, 1, 0, 0, 0]
                        (coverLeaf398)
                        (coverLeaf399)))
                    (.split coordinateRow350
                      (.split coordinateRow329
                        (coverLeaf400)
                        (coverLeaf401))
                      (.split coordinateRow385
                        (coverLeaf402)
                        (coverLeaf403)))))
                (.split coordinateRow390
                  (.split coordinateRow406
                    (.split coordinateRow404
                      (.split ![-2, 0, 1, 3, -1, -1, 0, 0, 0]
                        (coverLeaf404)
                        (coverLeaf405))
                      (coverLeaf406))
                    (.split coordinateRow392
                      (.split coordinateRow401
                        (coverLeaf407)
                        (coverLeaf408))
                      (coverLeaf409)))
                  (.split coordinateRow385
                    (.split coordinateRow398
                      (coverLeaf410)
                      (.split coordinateRow400
                        (coverLeaf411)
                        (coverLeaf412)))
                    (.split coordinateRow406
                      (coverLeaf413)
                      (coverLeaf414))))
/-- Affine cut subtree 26 assigning points of row 193 to simplices in the 9-atom cover, part 51. -/
noncomputable def certificate193Cover26 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow366
                (.split coordinateRow385
                  (.split coordinateRow375
                    (.split coordinateRow337
                      (.split coordinateRow367
                        (coverLeaf415)
                        (coverLeaf416))
                      (.split coordinateRow347
                        (coverLeaf417)
                        (coverLeaf418)))
                    (.split coordinateRow379
                      (.split coordinateRow381
                        (coverLeaf419)
                        (coverLeaf420))
                      (coverLeaf421)))
                  (.split coordinateRow337
                    (.split coordinateRow367
                      (.split coordinateRow345
                        (.split coordinateRow386
                          (coverLeaf422)
                          (coverLeaf423))
                        (coverLeaf424))
                      (.split coordinateRow338
                        (coverLeaf425)
                        (.split coordinateRow369
                          (coverLeaf426)
                          (coverLeaf427))))
                    (.split coordinateRow347
                      (.split coordinateRow345
                        (.split coordinateRow386
                          (coverLeaf428)
                          (coverLeaf429))
                        (coverLeaf430))
                      (.split coordinateRow375
                        (.split coordinateRow350
                          (coverLeaf431)
                          (coverLeaf432))
                        (.split coordinateRow381
                          (coverLeaf433)
                          (coverLeaf434))))))
                (.split coordinateRow379
                  (.split coordinateRow337
                    (.split coordinateRow380
                      (coverLeaf435)
                      (.split coordinateRow381
                        (coverLeaf436)
                        (coverLeaf437)))
                    (.split coordinateRow381
                      (coverLeaf438)
                      (coverLeaf439)))
                  (.split coordinateRow387
                    (.split coordinateRow337
                      (coverLeaf440)
                      (coverLeaf441))
                    (.split coordinateRow380
                      (coverLeaf442)
                      (coverLeaf443))))
/-- Affine cut subtree 24 assigning points of row 193 to simplices in the 9-atom cover, part 51. -/
noncomputable def certificate193Cover24 : CubeRootPolytopeCutTree 8 := .split certificate193Cut24 certificate193Cover25 certificate193Cover26
/-- Affine cut subtree 20 assigning points of row 193 to simplices in the 9-atom cover, part 51. -/
noncomputable def certificate193Cover20 : CubeRootPolytopeCutTree 8 := .split certificate193Cut20 certificate193Cover21 certificate193Cover24
/-- Affine cut subtree 16 assigning points of row 193 to simplices in the 9-atom cover, part 51. -/
noncomputable def certificate193Cover16 : CubeRootPolytopeCutTree 8 := .split certificate193Cut16 certificate193Cover17 certificate193Cover20
/-- Affine form for split 27 of table row 193 in the 9-atom cover, part 51, with opposite signs on the two branches. -/
noncomputable def certificate193Cut27 : CubeRootCellForm 8 :=
  coordinateRow366
/-- Affine cut subtree 28 assigning points of row 193 to simplices in the 9-atom cover, part 51. -/
noncomputable def certificate193Cover28 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow390
            (.split coordinateRow407
              (.split coordinateRow365
                (.split coordinateRow408
                  (.split coordinateRow409
                    (coverLeaf444)
                    (.split ![2, 0, 1, -1, 2, 0, -2, 0, 0]
                      (coverLeaf445)
                      (coverLeaf446)))
                  (.split coordinateRow334
                    (.split coordinateRow335
                      (coverLeaf447)
                      (coverLeaf448))
                    (coverLeaf449)))
                (.split coordinateRow374
                  (.split coordinateRow410
                    (.split coordinateRow411
                      (coverLeaf450)
                      (coverLeaf451))
                    (coverLeaf452))
                  (.split coordinateRow404
                    (coverLeaf453)
                    (.split coordinateRow412
                      (coverLeaf454)
                      (coverLeaf455)))))
              (.split coordinateRow413
                (.split coordinateRow374
                  (.split coordinateRow410
                    (.split coordinateRow411
                      (coverLeaf456)
                      (coverLeaf457))
                    (coverLeaf458))
                  (.split coordinateRow404
                    (coverLeaf459)
                    (.split coordinateRow412
                      (coverLeaf460)
                      (coverLeaf461))))
                (.split coordinateRow414
                  (.split coordinateRow392
                    (.split ![0, 0, 0, -1, -2, 0, 2, 1, -1]
                      (coverLeaf462)
                      (coverLeaf463))
                    (coverLeaf464))
                  (.split coordinateRow395
                    (.split coordinateRow392
                      (coverLeaf465)
                      (coverLeaf466))
                    (.split ![-69, -69, 31, -169, -69, -69, 131, 131, -69]
                      (coverLeaf467)
                      (coverLeaf468))))))
            (.split coordinateRow409
              (.split coordinateRow334
                (.split coordinateRow351
                  (.split coordinateRow335
                    (.split coordinateRow336
                      (coverLeaf469)
                      (coverLeaf470))
                    (coverLeaf471))
                  (.split coordinateRow355
                    (coverLeaf472)
                    (coverLeaf473)))
                (.split coordinateRow385
                  (.split coordinateRow355
                    (coverLeaf474)
                    (coverLeaf475))
                  (coverLeaf476)))
              (.split coordinateRow385
                (.split ![2, 2, 1, 0, -2, 0, 0, 0, 0]
                  (.split coordinateRow374
                    (coverLeaf477)
                    (coverLeaf478))
                  (.split coordinateRow414
                    (.split coordinateRow355
                      (.split coordinateRow407
                        (coverLeaf479)
                        (coverLeaf480))
                      (.split ![2, 2, 1, 0, -2, 0, 0, 1, -1]
                        (coverLeaf481)
                        (coverLeaf482)))
                    (coverLeaf483)))
                (.split coordinateRow413
                  (.split coordinateRow365
                    (coverLeaf484)
                    (.split coordinateRow374
                      (coverLeaf485)
                      (coverLeaf486)))
                  (.split coordinateRow407
                    (coverLeaf487)
                    (.split coordinateRow414
                      (coverLeaf488)
                      (coverLeaf489))))))
/-- Affine cut subtree 29 assigning points of row 193 to simplices in the 9-atom cover, part 51. -/
noncomputable def certificate193Cover29 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow328
            (.split coordinateRow334
              (.split coordinateRow351
                (.split coordinateRow335
                  (.split coordinateRow336
                    (coverLeaf490)
                    (coverLeaf491))
                  (coverLeaf492))
                (.split coordinateRow355
                  (coverLeaf493)
                  (coverLeaf494)))
              (.split coordinateRow390
                (.split coordinateRow365
                  (.split coordinateRow408
                    (coverLeaf495)
                    (coverLeaf496))
                  (.split ![2, 0, 1, 0, 0, 0, -1, 0, 0]
                    (coverLeaf497)
                    (.split ![0, 0, 1, -2, 2, 0, -1, 0, 0]
                      (coverLeaf498)
                      (coverLeaf499))))
                (.split coordinateRow385
                  (.split coordinateRow365
                    (.split coordinateRow355
                      (coverLeaf500)
                      (coverLeaf501))
                    (coverLeaf502))
                  (.split coordinateRow365
                    (coverLeaf503)
                    (coverLeaf504)))))
            (.split coordinateRow365
              (.split coordinateRow370
                (.split coordinateRow336
                  (.split coordinateRow351
                    (coverLeaf505)
                    (coverLeaf506))
                  (.split coordinateRow358
                    (coverLeaf507)
                    (coverLeaf508)))
                (.split coordinateRow358
                  (.split coordinateRow336
                    (coverLeaf509)
                    (.split coordinateRow373
                      (coverLeaf510)
                      (coverLeaf511)))
                  (.split coordinateRow373
                    (coverLeaf512)
                    (coverLeaf513))))
              (.split coordinateRow382
                (.split coordinateRow379
                  (.split coordinateRow336
                    (coverLeaf514)
                    (coverLeaf515))
                  (.split coordinateRow343
                    (coverLeaf516)
                    (coverLeaf517)))
                (.split coordinateRow381
                  (.split coordinateRow336
                    (.split coordinateRow379
                      (coverLeaf518)
                      (coverLeaf519))
                    (coverLeaf520))
                  (.split coordinateRow383
                    (.split coordinateRow384
                      (coverLeaf521)
                      (coverLeaf522))
                    (coverLeaf523)))))
/-- Affine cut subtree 27 assigning points of row 193 to simplices in the 9-atom cover, part 51. -/
noncomputable def certificate193Cover27 : CubeRootPolytopeCutTree 8 := .split certificate193Cut27 certificate193Cover28 certificate193Cover29
/-- Affine cut subtree 15 assigning points of row 193 to simplices in the 9-atom cover, part 51. -/
noncomputable def certificate193Cover15 : CubeRootPolytopeCutTree 8 := .split certificate193Cut15 certificate193Cover16 certificate193Cover27
/-- Affine cut subtree 1 assigning points of row 193 to simplices in the 9-atom cover, part 51. -/
noncomputable def certificate193Cover01 : CubeRootPolytopeCutTree 8 := .split certificate193Cut01 certificate193Cover02 certificate193Cover15
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 193 in the 9-atom cover, part 51. -/
noncomputable def certificate193 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 193, [.subset 75, .subset 31, .subset 145, .subset 53, .subset 140, .subset 135, .gapLower 2, .subset 83, .subset 192, .gapLower 4, .gapLower 0, .subset 77, .subset 84, .gapLower 7],
    (simplexGroup01 ++
      simplexGroup02 ++
      simplexGroup03 ++
      simplexGroup04 ++
      simplexGroup05 ++
      simplexGroup06 ++
      simplexGroup07 ++
      simplexGroup08 ++
      simplexGroup09 ++
      simplexGroup10 ++
      simplexGroup11 ++
      simplexGroup12 ++
      simplexGroup13 ++
      simplexGroup14 ++
      simplexGroup15 ++
      simplexGroup16 ++
      simplexGroup17 ++
      simplexGroup18 ++
      simplexGroup19),
    certificate193Cover01⟩

end LeanGoldbach.CubeRootNinePolytopePart51
