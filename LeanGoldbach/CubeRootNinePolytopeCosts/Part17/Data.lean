/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootNinePolytopeCosts.Part17.Data01

namespace LeanGoldbach.CubeRootNinePolytopePart17

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
/-- Vertices, barycentric forms and quadrature subdivision of simplex 67 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex67 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow153, coordinateRow148, coordinateRow136, coordinateRow131, coordinateRow113, coordinateRow102, coordinateRow105],
       ![coordinateRow93, coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow147, coordinateRow140, coordinateRow134, coordinateRow116, coordinateRow129], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 68 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex68 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow153, coordinateRow148, coordinateRow136, coordinateRow131, coordinateRow113, coordinateRow117, coordinateRow105],
       ![coordinateRow93, coordinateRow154, coordinateRow155, coordinateRow156, coordinateRow147, coordinateRow140, coordinateRow135, coordinateRow118, coordinateRow130], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 69 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex69 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow153, coordinateRow148, coordinateRow146, coordinateRow136, coordinateRow131, coordinateRow113, coordinateRow117],
       ![coordinateRow93, coordinateRow154, coordinateRow155, coordinateRow157, coordinateRow152, coordinateRow147, coordinateRow145, coordinateRow135, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 70 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex70 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow158, coordinateRow88, coordinateRow89, coordinateRow90, coordinateRow91, coordinateRow92],
       ![coordinateRow159, coordinateRow13, coordinateRow94, coordinateRow160, coordinateRow96, coordinateRow11, ![(mkRat (-2317) 3), 161, (mkRat (-917) 3), (mkRat (-2317) 3), 161, (mkRat (-917) 3), 161, 161, 161], coordinateRow97, coordinateRow98], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 71 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex71 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow158, coordinateRow88, coordinateRow89, coordinateRow90, coordinateRow99, coordinateRow92],
       ![coordinateRow159, coordinateRow13, coordinateRow94, coordinateRow160, coordinateRow96, coordinateRow11, ![(mkRat (-1400) 3), (mkRat 1400 3), 0, (mkRat 1400 3), (mkRat (-1400) 3), 0, 0, 0, 0], coordinateRow100, coordinateRow101], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 72 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex72 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow158, coordinateRow88, coordinateRow89, coordinateRow102, coordinateRow91, coordinateRow92],
       ![coordinateRow159, coordinateRow13, coordinateRow94, coordinateRow160, coordinateRow96, coordinateRow161, ![(mkRat 993 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat 993 2), (mkRat (-207) 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)], coordinateRow162, coordinateRow98], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 73 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex73 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow158, coordinateRow88, coordinateRow89, coordinateRow102, coordinateRow92, coordinateRow105],
       ![coordinateRow159, coordinateRow13, coordinateRow94, coordinateRow160, coordinateRow96, coordinateRow161, coordinateRow106, coordinateRow163, coordinateRow164], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 74 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex74 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow158, coordinateRow88, coordinateRow89, coordinateRow99, coordinateRow109, coordinateRow105],
       ![coordinateRow159, coordinateRow13, coordinateRow94, coordinateRow160, coordinateRow96, coordinateRow165, coordinateRow166, ![(mkRat 1883 4), (mkRat (-3717) 4), (mkRat (-917) 4), (mkRat (-3717) 4), (mkRat 1883 4), (mkRat (-917) 4), (mkRat 483 4), (mkRat 483 4), (mkRat 483 4)], coordinateRow112], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 75 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex75 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow158, coordinateRow88, coordinateRow89, coordinateRow99, coordinateRow92, coordinateRow105],
       ![coordinateRow159, coordinateRow13, coordinateRow94, coordinateRow160, coordinateRow96, coordinateRow165, coordinateRow100, ![(mkRat (-6187) 12), (mkRat 4071 4), (mkRat 3013 12), (mkRat 4071 4), (mkRat (-6187) 12), (mkRat 3013 12), (mkRat (-529) 4), (mkRat (-529) 4), (mkRat (-529) 4)], coordinateRow164], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 76 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex76 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow158, coordinateRow88, coordinateRow113, coordinateRow102, coordinateRow91, coordinateRow92],
       ![coordinateRow159, coordinateRow13, coordinateRow94, coordinateRow160, coordinateRow167, coordinateRow168, coordinateRow50, coordinateRow162, coordinateRow98], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 77 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex77 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow158, coordinateRow88, coordinateRow113, coordinateRow102, coordinateRow92, coordinateRow105],
       ![coordinateRow159, coordinateRow13, coordinateRow94, coordinateRow160, coordinateRow167, coordinateRow168, coordinateRow169, coordinateRow163, coordinateRow164], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 78 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex78 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow158, coordinateRow88, coordinateRow113, coordinateRow117, coordinateRow92, coordinateRow105],
       ![coordinateRow159, coordinateRow13, coordinateRow94, coordinateRow160, coordinateRow167, coordinateRow18, coordinateRow170, coordinateRow163, coordinateRow119], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 79 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex79 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow158, coordinateRow88, coordinateRow120, coordinateRow99, coordinateRow109, coordinateRow105],
       ![coordinateRow159, coordinateRow13, coordinateRow94, coordinateRow160, coordinateRow171, coordinateRow172, coordinateRow166, coordinateRow123, coordinateRow112], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 80 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex80 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow158, coordinateRow88, coordinateRow120, coordinateRow99, coordinateRow92, coordinateRow105],
       ![coordinateRow159, coordinateRow13, coordinateRow94, coordinateRow160, coordinateRow171, coordinateRow172, coordinateRow173, coordinateRow124, coordinateRow119], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 81 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex81 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow158, coordinateRow88, coordinateRow120, coordinateRow117, coordinateRow92, coordinateRow105],
       ![coordinateRow159, coordinateRow13, coordinateRow94, coordinateRow160, coordinateRow171, coordinateRow15, ![(mkRat 1593 2), (mkRat 393 2), (mkRat (-807) 2), (mkRat 393 2), (mkRat 393 2), (mkRat 393 2), (mkRat (-207) 2), (mkRat (-207) 2), (mkRat (-207) 2)], coordinateRow163, coordinateRow119], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 82 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex82 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow158, coordinateRow174, coordinateRow113, coordinateRow102, coordinateRow91, coordinateRow92],
       ![coordinateRow159, coordinateRow13, coordinateRow94, coordinateRow175, coordinateRow176, coordinateRow134, coordinateRow50, coordinateRow162, coordinateRow98], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 83 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex83 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow158, coordinateRow174, coordinateRow113, coordinateRow102, coordinateRow92, coordinateRow105],
       ![coordinateRow159, coordinateRow13, coordinateRow94, coordinateRow175, coordinateRow176, coordinateRow134, coordinateRow169, coordinateRow163, coordinateRow164], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 84 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex84 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow158, coordinateRow174, coordinateRow113, coordinateRow117, coordinateRow92, coordinateRow105],
       ![coordinateRow159, coordinateRow13, coordinateRow94, coordinateRow175, coordinateRow176, coordinateRow177, coordinateRow170, coordinateRow163, coordinateRow119], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 85 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex85 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow158, coordinateRow174, coordinateRow117, coordinateRow178, coordinateRow92, coordinateRow105],
       ![coordinateRow159, coordinateRow13, coordinateRow94, coordinateRow175, ![(mkRat 655 6), (mkRat 655 6), (mkRat 655 6), (mkRat 885 2), (mkRat (-1345) 6), (mkRat 655 6), (mkRat (-115) 2), (mkRat (-115) 2), (mkRat (-115) 2)], coordinateRow179, coordinateRow180, coordinateRow163, coordinateRow119], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 86 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex86 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow158, coordinateRow120, coordinateRow181, coordinateRow99, coordinateRow109, coordinateRow105],
       ![coordinateRow159, coordinateRow13, coordinateRow94, coordinateRow182, coordinateRow183, coordinateRow184, coordinateRow166, coordinateRow123, coordinateRow112], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 87 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex87 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow158, coordinateRow120, coordinateRow181, coordinateRow99, coordinateRow92, coordinateRow105],
       ![coordinateRow159, coordinateRow13, coordinateRow94, coordinateRow182, coordinateRow183, coordinateRow184, coordinateRow173, coordinateRow124, coordinateRow119], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 88 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex88 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow158, coordinateRow120, coordinateRow181, coordinateRow178, coordinateRow92, coordinateRow105],
       ![coordinateRow159, coordinateRow13, coordinateRow94, coordinateRow182, coordinateRow183, ![(mkRat (-2227) 4), (mkRat 119 12), (mkRat 119 12), (mkRat (-13481) 12), (mkRat 119 12), (mkRat 119 12), (mkRat (-3281) 12), (mkRat 1173 4), (mkRat 1173 4)], ![(mkRat 2655 4), (mkRat 655 4), (mkRat (-1345) 4), (mkRat 655 4), (mkRat 655 4), (mkRat 655 4), (mkRat (-345) 4), (mkRat (-345) 4), (mkRat (-345) 4)], coordinateRow163, coordinateRow119], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 89 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex89 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow158, coordinateRow120, coordinateRow117, coordinateRow178, coordinateRow92, coordinateRow105],
       ![coordinateRow159, coordinateRow13, coordinateRow94, coordinateRow182, coordinateRow15, ![(mkRat 1179 2), (mkRat (-21) 2), (mkRat (-21) 2), (mkRat 2379 2), (mkRat (-21) 2), (mkRat (-21) 2), (mkRat 579 2), (mkRat (-621) 2), (mkRat (-621) 2)], coordinateRow180, coordinateRow163, coordinateRow119], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 90 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex90 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow148, coordinateRow174, coordinateRow113, coordinateRow102, coordinateRow91, coordinateRow92],
       ![coordinateRow159, coordinateRow13, coordinateRow185, coordinateRow186, coordinateRow187, coordinateRow134, coordinateRow50, coordinateRow162, coordinateRow98], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 91 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex91 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow148, coordinateRow174, coordinateRow113, coordinateRow102, coordinateRow92, coordinateRow105],
       ![coordinateRow159, coordinateRow13, coordinateRow185, coordinateRow186, coordinateRow187, coordinateRow134, coordinateRow169, coordinateRow163, coordinateRow164], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 92 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex92 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow148, coordinateRow174, coordinateRow113, coordinateRow117, coordinateRow92, coordinateRow105],
       ![coordinateRow159, coordinateRow13, coordinateRow185, coordinateRow186, coordinateRow187, coordinateRow177, coordinateRow170, coordinateRow163, coordinateRow119], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 93 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex93 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow86, coordinateRow148, coordinateRow174, coordinateRow117, coordinateRow178, coordinateRow92, coordinateRow105],
       ![coordinateRow159, coordinateRow13, coordinateRow185, coordinateRow186, coordinateRow188, coordinateRow179, coordinateRow180, coordinateRow163, coordinateRow119], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 94 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex94 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow153, coordinateRow148, coordinateRow174, coordinateRow113, coordinateRow102, coordinateRow91, coordinateRow92],
       ![coordinateRow159, coordinateRow39, coordinateRow189, coordinateRow156, coordinateRow187, coordinateRow134, coordinateRow50, coordinateRow162, coordinateRow98], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 95 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex95 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow153, coordinateRow148, coordinateRow174, coordinateRow113, coordinateRow102, coordinateRow92, coordinateRow105],
       ![coordinateRow159, coordinateRow39, coordinateRow189, coordinateRow156, coordinateRow187, coordinateRow134, coordinateRow169, coordinateRow163, coordinateRow164], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 96 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex96 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow153, coordinateRow148, coordinateRow174, coordinateRow113, coordinateRow117, coordinateRow92, coordinateRow105],
       ![coordinateRow159, coordinateRow39, coordinateRow189, coordinateRow156, coordinateRow187, coordinateRow177, coordinateRow170, coordinateRow163, coordinateRow119], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 97 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex97 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow85, coordinateRow153, coordinateRow148, coordinateRow174, coordinateRow117, coordinateRow178, coordinateRow92, coordinateRow105],
       ![coordinateRow159, coordinateRow39, coordinateRow189, coordinateRow156, coordinateRow188, coordinateRow179, coordinateRow180, coordinateRow163, coordinateRow119], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 98 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex98 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow190, coordinateRow153, coordinateRow148, coordinateRow136, coordinateRow113, coordinateRow102, coordinateRow91, coordinateRow92],
       ![coordinateRow191, coordinateRow192, coordinateRow37, coordinateRow156, coordinateRow151, coordinateRow134, coordinateRow50, coordinateRow104, coordinateRow98], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 99 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex99 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow190, coordinateRow153, coordinateRow148, coordinateRow136, coordinateRow113, coordinateRow102, coordinateRow92, coordinateRow105],
       ![coordinateRow191, coordinateRow192, coordinateRow37, coordinateRow156, coordinateRow151, coordinateRow134, coordinateRow116, coordinateRow107, coordinateRow108], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 100 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex100 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow190, coordinateRow153, coordinateRow148, coordinateRow136, coordinateRow113, coordinateRow117, coordinateRow92, coordinateRow105],
       ![coordinateRow191, coordinateRow192, coordinateRow37, coordinateRow156, coordinateRow151, coordinateRow135, coordinateRow118, coordinateRow107, coordinateRow119], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 101 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex101 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow190, coordinateRow153, coordinateRow148, coordinateRow136, coordinateRow131, coordinateRow113, coordinateRow102, coordinateRow105],
       ![coordinateRow191, coordinateRow192, coordinateRow37, coordinateRow156, coordinateRow147, coordinateRow140, coordinateRow134, coordinateRow116, coordinateRow129], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 102 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex102 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow190, coordinateRow153, coordinateRow148, coordinateRow136, coordinateRow131, coordinateRow113, coordinateRow117, coordinateRow105],
       ![coordinateRow191, coordinateRow192, coordinateRow37, coordinateRow156, coordinateRow147, coordinateRow140, coordinateRow135, coordinateRow118, coordinateRow130], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 103 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex103 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow190, coordinateRow153, coordinateRow148, coordinateRow146, coordinateRow136, coordinateRow131, coordinateRow113, coordinateRow117],
       ![coordinateRow191, coordinateRow192, coordinateRow37, coordinateRow157, coordinateRow152, coordinateRow147, coordinateRow145, coordinateRow135, coordinateRow19], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 104 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex104 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow190, coordinateRow153, coordinateRow148, coordinateRow174, coordinateRow113, coordinateRow102, coordinateRow91, coordinateRow92],
       ![coordinateRow191, coordinateRow193, coordinateRow37, coordinateRow156, coordinateRow187, coordinateRow134, coordinateRow50, coordinateRow162, coordinateRow98], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 105 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex105 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow190, coordinateRow153, coordinateRow148, coordinateRow174, coordinateRow113, coordinateRow102, coordinateRow92, coordinateRow105],
       ![coordinateRow191, coordinateRow193, coordinateRow37, coordinateRow156, coordinateRow187, coordinateRow134, coordinateRow169, coordinateRow163, coordinateRow164], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 106 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex106 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow190, coordinateRow153, coordinateRow148, coordinateRow174, coordinateRow113, coordinateRow117, coordinateRow92, coordinateRow105],
       ![coordinateRow191, coordinateRow193, coordinateRow37, coordinateRow156, coordinateRow187, coordinateRow177, coordinateRow170, coordinateRow163, coordinateRow119], 0, []⟩
/-- Vertices, barycentric forms and quadrature subdivision of simplex 107 in the 9-atom cover, part 17. -/
noncomputable def quadratureSimplex107 : CubeRootPolytopeSimplex 8 :=
  ⟨![coordinateRow84, coordinateRow190, coordinateRow153, coordinateRow148, coordinateRow174, coordinateRow117, coordinateRow178, coordinateRow92, coordinateRow105],
       ![coordinateRow191, coordinateRow193, coordinateRow37, coordinateRow156, coordinateRow188, coordinateRow179, coordinateRow180, coordinateRow163, coordinateRow119], 0, []⟩
/-- At leaf 0 of the 9-atom cover, part 17, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf0 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(10, (mkRat 500 3))], [(6, 400)], [(9, (mkRat 1000 3))], [(8, 300)], [(7, (mkRat 1000 3))], [(1, 500)], [(12, 600)], [(14, (mkRat 5 3))], [(2, 300)]]
/-- At leaf 1 of the 9-atom cover, part 17, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf1 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(10, (mkRat 500 3))], [(6, 400)], [(9, (mkRat 1000 3))], [(8, 300)], [(7, (mkRat 1000 3))], [(1, 500)], [(13, (mkRat 3 2))], [(14, (mkRat 4 3))], [(0, 600)]]
/-- At leaf 2 of the 9-atom cover, part 17, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf2 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(10, (mkRat 500 3))], [(6, 400)], [(9, (mkRat 1000 3))], [(8, 300)], [(7, (mkRat 1000 3))], [(14, (mkRat 5 4))], [(13, (mkRat 13 12))], [(12, (mkRat 1600 3))], [(0, 600)]]
/-- At leaf 3 of the 9-atom cover, part 17, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf3 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(10, (mkRat 500 3))], [(6, 400)], [(9, (mkRat 1000 3))], [(8, 300)], [(11, (mkRat 5 3))], [(14, (mkRat 3 2))], [(1, (mkRat 1300 3))], [(12, (mkRat 1600 3))], [(0, 600)]]
/-- At leaf 4 of the 9-atom cover, part 17, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf4 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(10, (mkRat 500 3))], [(6, 400)], [(9, (mkRat 1000 3))], [(8, 300)], [(7, (mkRat 1000 3))], [(5, 500)], [(14, (mkRat 5 3))], [(15, (mkRat 3 2))], [(12, 500)]]
/-- At leaf 5 of the 9-atom cover, part 17, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf5 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(10, (mkRat 500 3))], [(6, 400)], [(9, (mkRat 1000 3))], [(8, 300)], [(7, (mkRat 1000 3))], [(5, 500)], [(13, (mkRat 2000 3))], [(15, (mkRat 17 12))], [(2, 250)]]
/-- At leaf 6 of the 9-atom cover, part 17, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf6 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(10, (mkRat 500 3))], [(6, 400)], [(9, (mkRat 1000 3))], [(8, 300)], [(7, (mkRat 1000 3))], [(15, (mkRat 5 4))], [(14, (mkRat 13 12))], [(13, 600)], [(12, 500)]]
/-- At leaf 7 of the 9-atom cover, part 17, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf7 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(10, (mkRat 500 3))], [(6, 400)], [(9, (mkRat 1000 3))], [(8, 300)], [(11, (mkRat 5 3))], [(15, (mkRat 3 2))], [(5, (mkRat 1300 3))], [(13, 600)], [(12, 500)]]
/-- At leaf 8 of the 9-atom cover, part 17, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf8 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(10, (mkRat 500 3))], [(4, 400)], [(9, (mkRat 1000 3))], [(8, 300)], [(7, (mkRat 1000 3))], [(5, 500)], [(13, 300)], [(15, (mkRat 17 12))], [(2, 250)]]
/-- At leaf 9 of the 9-atom cover, part 17, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf9 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(10, (mkRat 500 3))], [(4, 400)], [(9, (mkRat 1000 3))], [(8, 300)], [(7, (mkRat 1000 3))], [(5, 500)], [(14, (mkRat 3 2))], [(15, (mkRat 4 3))], [(0, 500)]]
/-- At leaf 10 of the 9-atom cover, part 17, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf10 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(10, (mkRat 500 3))], [(4, 400)], [(9, (mkRat 1000 3))], [(8, 300)], [(7, (mkRat 1000 3))], [(15, (mkRat 5 4))], [(14, (mkRat 13 12))], [(13, (mkRat 800 3))], [(0, 500)]]
/-- At leaf 11 of the 9-atom cover, part 17, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf11 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(10, (mkRat 500 3))], [(4, 400)], [(9, (mkRat 1000 3))], [(8, 300)], [(11, (mkRat 5 3)), (13, (mkRat 1000 3))], [(15, (mkRat 3 2))], [(5, (mkRat 1300 3))], [(13, (mkRat 800 3))], [(0, 500)]]
/-- At leaf 12 of the 9-atom cover, part 17, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf12 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(10, (mkRat 500 3))], [(6, 400)], [(9, (mkRat 1000 3))], [(14, (mkRat 3 2))], [(11, (mkRat 4 3))], [(7, 300)], [(1, (mkRat 1300 3))], [(13, (mkRat 1600 3))], [(0, 600)]]
/-- At leaf 13 of the 9-atom cover, part 17, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf13 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(10, (mkRat 500 3))], [(6, 400)], [(15, (mkRat 5 3))], [(14, (mkRat 3 2))], [(8, (mkRat 800 3))], [(7, 300)], [(1, (mkRat 1300 3))], [(13, (mkRat 1600 3))], [(0, 600)]]
/-- At leaf 14 of the 9-atom cover, part 17, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf14 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(10, (mkRat 500 3))], [(3, 400)], [(15, (mkRat 11 6))], [(9, 300)], [(8, (mkRat 800 3))], [(7, 300)], [(1, (mkRat 1300 3))], [(13, (mkRat 1600 3))], [(0, 600)]]
/-- At leaf 15 of the 9-atom cover, part 17, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf15 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(10, (mkRat 500 3))], [(6, 400)], [(9, (mkRat 1000 3))], [(14, (mkRat 3 2))], [(11, (mkRat 4 3))], [(7, 300)], [(5, (mkRat 1300 3))], [(12, 600)], [(13, 500)]]
/-- At leaf 16 of the 9-atom cover, part 17, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf16 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(10, (mkRat 500 3))], [(6, 400)], [(15, (mkRat 5 3))], [(14, (mkRat 3 2))], [(8, (mkRat 800 3))], [(7, 300)], [(5, (mkRat 1300 3))], [(12, 600)], [(13, 500)]]
/-- At leaf 17 of the 9-atom cover, part 17, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf17 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(10, (mkRat 500 3))], [(3, 400)], [(15, (mkRat 11 6))], [(9, 300)], [(8, (mkRat 800 3))], [(7, 300)], [(5, (mkRat 1300 3))], [(12, 600)], [(13, 500)]]
/-- At leaf 18 of the 9-atom cover, part 17, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf18 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(10, (mkRat 500 3))], [(4, 400)], [(9, (mkRat 1000 3))], [(8, 300)], [(7, (mkRat 1000 3))], [(5, 500)], [(14, (mkRat 3 2))], [(5, (mkRat 1600 3)), (7, (mkRat 800 3)), (11, (mkRat 4 3))], [(0, 500)]]
/-- At leaf 19 of the 9-atom cover, part 17, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf19 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(10, (mkRat 500 3))], [(4, 400)], [(9, (mkRat 1000 3))], [(8, 300)], [(7, (mkRat 1000 3))], [(15, (mkRat 5 4))], [(14, (mkRat 13 12))], [(12, (mkRat 800 3))], [(0, 500)]]
/-- At leaf 20 of the 9-atom cover, part 17, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf20 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(10, (mkRat 500 3))], [(4, 400)], [(9, (mkRat 1000 3))], [(8, 300)], [(13, (mkRat 5 3))], [(15, (mkRat 3 2))], [(5, (mkRat 1300 3))], [(12, (mkRat 800 3))], [(0, 500)]]
/-- At leaf 21 of the 9-atom cover, part 17, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf21 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(10, (mkRat 500 3))], [(4, 400)], [(9, (mkRat 1000 3))], [(14, (mkRat 3 2))], [(13, (mkRat 4 3))], [(7, 300)], [(5, (mkRat 1300 3))], [(12, (mkRat 800 3))], [(0, 500)]]
/-- At leaf 22 of the 9-atom cover, part 17, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf22 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(10, (mkRat 500 3))], [(4, 400)], [(15, (mkRat 5 3))], [(14, (mkRat 3 2))], [(8, (mkRat 800 3))], [(7, 300)], [(5, (mkRat 1300 3))], [(12, (mkRat 800 3))], [(0, 500)]]
/-- At leaf 23 of the 9-atom cover, part 17, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf23 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(10, (mkRat 500 3))], [(3, 400)], [(15, (mkRat 11 6))], [(9, 300)], [(8, (mkRat 800 3))], [(7, 300)], [(5, (mkRat 1300 3))], [(12, (mkRat 800 3))], [(0, 500)]]
/-- At leaf 24 of the 9-atom cover, part 17, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf24 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(9, (mkRat 400 9))], [(8, (mkRat 400 9))], [(7, (mkRat 1400 27))], [(6, (mkRat 2800 27))], [(5, (mkRat 1000 9))], [(4, (mkRat 400 9))], [(2, (mkRat 2200 27))], [(11, (mkRat 8 27))], [(0, (mkRat 1400 27))]]
/-- At leaf 25 of the 9-atom cover, part 17, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf25 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(9, (mkRat 400 9))], [(8, (mkRat 400 9))], [(7, (mkRat 1400 27))], [(6, (mkRat 2800 27))], [(5, (mkRat 1000 9))], [(4, (mkRat 400 9))], [(12, (mkRat 11 27))], [(11, (mkRat 10 27))], [(1, (mkRat 2800 27))]]
/-- At leaf 26 of the 9-atom cover, part 17, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf26 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(9, (mkRat 400 9))], [(8, (mkRat 400 9))], [(7, (mkRat 1400 27))], [(6, (mkRat 2800 27))], [(5, (mkRat 1000 9))], [(10, (mkRat 400 9))], [(12, (mkRat 5 27))], [(2, (mkRat 2000 27))], [(1, (mkRat 2800 27))]]
/-- At leaf 27 of the 9-atom cover, part 17, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf27 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(9, (mkRat 400 9))], [(8, (mkRat 400 9))], [(7, (mkRat 1400 27))], [(6, (mkRat 2800 27))], [(12, (mkRat 500 9))], [(10, (mkRat 1300 27))], [(4, (mkRat 1000 27))], [(2, (mkRat 2000 27))], [(1, (mkRat 2800 27))]]
/-- At leaf 28 of the 9-atom cover, part 17, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf28 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(9, (mkRat 400 9))], [(8, (mkRat 400 9))], [(7, (mkRat 1400 27))], [(11, (mkRat 1400 27))], [(12, (mkRat 400 9))], [(5, (mkRat 2600 27))], [(4, (mkRat 1000 27))], [(2, (mkRat 2000 27))], [(1, (mkRat 2800 27))]]
/-- At leaf 29 of the 9-atom cover, part 17, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf29 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(9, (mkRat 400 9))], [(8, (mkRat 400 9))], [(12, (mkRat 1400 27))], [(11, (mkRat 400 9))], [(6, (mkRat 800 9))], [(5, (mkRat 2600 27))], [(4, (mkRat 1000 27))], [(2, (mkRat 2000 27))], [(1, (mkRat 2800 27))]]
/-- At leaf 30 of the 9-atom cover, part 17, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf30 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(9, (mkRat 400 9))], [(3, (mkRat 400 9))], [(12, (mkRat 1000 27))], [(7, (mkRat 400 9))], [(6, (mkRat 800 9))], [(5, (mkRat 2600 27))], [(4, (mkRat 1000 27))], [(2, (mkRat 2000 27))], [(1, (mkRat 2800 27))]]
/-- At leaf 31 of the 9-atom cover, part 17, these witnesses imply membership in simplex 0 from the active inequalities. -/
noncomputable def coverLeaf31 : CubeRootPolytopeCutTree 8 :=
  .simplex 0 ![[(6, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(13, (mkRat 1700 3))], [(8, 300)], [(3, (mkRat 1000 3))], [(17, (mkRat 7 3))], [(14, (mkRat 13 6))], [(1, (mkRat 2300 3))]]
/-- At leaf 32 of the 9-atom cover, part 17, these witnesses imply membership in simplex 2 from the active inequalities. -/
noncomputable def coverLeaf32 : CubeRootPolytopeCutTree 8 :=
  .simplex 2 ![[(6, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(13, (mkRat 1700 3))], [(8, 300)], [(15, (mkRat 5 3))], [(17, (mkRat 3 2))], [(16, (mkRat 1300 3))], [(1, (mkRat 2300 3))]]
/-- At leaf 33 of the 9-atom cover, part 17, these witnesses imply membership in simplex 3 from the active inequalities. -/
noncomputable def coverLeaf33 : CubeRootPolytopeCutTree 8 :=
  .simplex 3 ![[(6, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(13, (mkRat 1700 3))], [(8, 300)], [(15, (mkRat 5 3))], [(14, (mkRat 3 2))], [(17, (mkRat 2300 3))], [(16, (mkRat 1900 3))]]
/-- At leaf 34 of the 9-atom cover, part 17, these witnesses imply membership in simplex 14 from the active inequalities. -/
noncomputable def coverLeaf34 : CubeRootPolytopeCutTree 8 :=
  .simplex 14 ![[(6, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(4, (mkRat 1700 3))], [(17, (mkRat 1300 3))], [(8, 300)], [(15, (mkRat 5 3))], [(14, (mkRat 3 2))], [(1, (mkRat 1900 3))]]
/-- At leaf 35 of the 9-atom cover, part 17, these witnesses imply membership in simplex 6 from the active inequalities. -/
noncomputable def coverLeaf35 : CubeRootPolytopeCutTree 8 :=
  .simplex 6 ![[(6, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(13, (mkRat 1700 3))], [(12, 300)], [(15, (mkRat 4 3))], [(3, 300)], [(17, (mkRat 1300 3))], [(1, (mkRat 2300 3))]]
/-- At leaf 36 of the 9-atom cover, part 17, these witnesses imply membership in simplex 7 from the active inequalities. -/
noncomputable def coverLeaf36 : CubeRootPolytopeCutTree 8 :=
  .simplex 7 ![[(6, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(13, (mkRat 1700 3))], [(12, 300)], [(15, (mkRat 4 3))], [(18, 300)], [(16, (mkRat 2300 3))], [(17, (mkRat 1900 3))]]
/-- At leaf 37 of the 9-atom cover, part 17, these witnesses imply membership in simplex 8 from the active inequalities. -/
noncomputable def coverLeaf37 : CubeRootPolytopeCutTree 8 :=
  .simplex 8 ![[(6, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(13, (mkRat 1700 3))], [(12, 300)], [(14, (mkRat 4 3))], [(18, 600)], [(16, (mkRat 2300 3))], [(3, (mkRat 1900 3))]]
/-- At leaf 38 of the 9-atom cover, part 17, these witnesses imply membership in simplex 12 from the active inequalities. -/
noncomputable def coverLeaf38 : CubeRootPolytopeCutTree 8 :=
  .simplex 12 ![[(6, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(4, (mkRat 1700 3))], [(16, (mkRat 1300 3))], [(12, 300)], [(15, (mkRat 4 3))], [(17, 300)], [(1, (mkRat 1900 3))]]
/-- At leaf 39 of the 9-atom cover, part 17, these witnesses imply membership in simplex 13 from the active inequalities. -/
noncomputable def coverLeaf39 : CubeRootPolytopeCutTree 8 :=
  .simplex 13 ![[(6, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(4, (mkRat 1700 3))], [(16, (mkRat 1300 3))], [(12, 300)], [(14, (mkRat 4 3))], [(17, 600)], [(18, (mkRat 1900 3))]]
/-- At leaf 40 of the 9-atom cover, part 17, these witnesses imply membership in simplex 25 from the active inequalities. -/
noncomputable def coverLeaf40 : CubeRootPolytopeCutTree 8 :=
  .simplex 25 ![[(6, 300)], [(11, (mkRat 1000 3))], [(0, 300)], [(18, 700)], [(4, (mkRat 1700 3))], [(3, (mkRat 1300 3))], [(12, 300)], [(14, (mkRat 4 3))], [(1, 600)]]
/-- At leaf 41 of the 9-atom cover, part 17, these witnesses imply membership in simplex 1 from the active inequalities. -/
noncomputable def coverLeaf41 : CubeRootPolytopeCutTree 8 :=
  .simplex 1 ![[(6, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(13, (mkRat 1700 3))], [(8, 300)], [(3, (mkRat 1000 3))], [(17, (mkRat 1400 3))], [(14, (mkRat 25 12))], [(2, (mkRat 1150 3))]]
/-- At leaf 42 of the 9-atom cover, part 17, these witnesses imply membership in simplex 4 from the active inequalities. -/
noncomputable def coverLeaf42 : CubeRootPolytopeCutTree 8 :=
  .simplex 4 ![[(6, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(13, (mkRat 1700 3))], [(8, 300)], [(16, (mkRat 1000 3))], [(15, (mkRat 2500 3))], [(18, (mkRat 7 4))], [(2, (mkRat 950 3))]]
/-- At leaf 43 of the 9-atom cover, part 17, these witnesses imply membership in simplex 5 from the active inequalities. -/
noncomputable def coverLeaf43 : CubeRootPolytopeCutTree 8 :=
  .simplex 5 ![[(6, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(13, (mkRat 1700 3))], [(8, 300)], [(16, (mkRat 1000 3))], [(14, (mkRat 25 12))], [(18, (mkRat 23 12))], [(17, (mkRat 1900 3))]]
/-- At leaf 44 of the 9-atom cover, part 17, these witnesses imply membership in simplex 9 from the active inequalities. -/
noncomputable def coverLeaf44 : CubeRootPolytopeCutTree 8 :=
  .simplex 9 ![[(6, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(13, (mkRat 1700 3))], [(7, 300)], [(16, (mkRat 2000 3))], [(15, (mkRat 2500 3))], [(17, (mkRat 7 4))], [(2, (mkRat 950 3))]]
/-- At leaf 45 of the 9-atom cover, part 17, these witnesses imply membership in simplex 10 from the active inequalities. -/
noncomputable def coverLeaf45 : CubeRootPolytopeCutTree 8 :=
  .simplex 10 ![[(6, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(13, (mkRat 1700 3))], [(7, 300)], [(16, (mkRat 2000 3))], [(18, (mkRat 25 12))], [(17, (mkRat 23 12))], [(3, (mkRat 1900 3))]]
/-- At leaf 46 of the 9-atom cover, part 17, these witnesses imply membership in simplex 11 from the active inequalities. -/
noncomputable def coverLeaf46 : CubeRootPolytopeCutTree 8 :=
  .simplex 11 ![[(6, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(13, (mkRat 1700 3))], [(7, 300)], [(14, (mkRat 5 3))], [(18, (mkRat 3 2))], [(15, (mkRat 2300 3))], [(3, (mkRat 1900 3))]]
/-- At leaf 47 of the 9-atom cover, part 17, these witnesses imply membership in simplex 15 from the active inequalities. -/
noncomputable def coverLeaf47 : CubeRootPolytopeCutTree 8 :=
  .simplex 15 ![[(6, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(4, (mkRat 1700 3))], [(15, (mkRat 1300 3))], [(8, 300)], [(17, (mkRat 1000 3))], [(14, (mkRat 7 4))], [(2, (mkRat 950 3))]]
/-- At leaf 48 of the 9-atom cover, part 17, these witnesses imply membership in simplex 17 from the active inequalities. -/
noncomputable def coverLeaf48 : CubeRootPolytopeCutTree 8 :=
  .simplex 17 ![[(6, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(4, (mkRat 1700 3))], [(15, (mkRat 1300 3))], [(7, 300)], [(17, (mkRat 2000 3))], [(16, (mkRat 7 4))], [(2, (mkRat 950 3))]]
/-- At leaf 49 of the 9-atom cover, part 17, these witnesses imply membership in simplex 16 from the active inequalities. -/
noncomputable def coverLeaf49 : CubeRootPolytopeCutTree 8 :=
  .simplex 16 ![[(6, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(4, (mkRat 1700 3))], [(15, (mkRat 1300 3))], [(7, 300)], [(14, (mkRat 5 3))], [(16, (mkRat 3 2))], [(17, (mkRat 1900 3))]]
/-- At leaf 50 of the 9-atom cover, part 17, these witnesses imply membership in simplex 26 from the active inequalities. -/
noncomputable def coverLeaf50 : CubeRootPolytopeCutTree 8 :=
  .simplex 26 ![[(6, 300)], [(11, (mkRat 1000 3))], [(0, 300)], [(17, 700)], [(4, (mkRat 1700 3))], [(3, (mkRat 1300 3))], [(7, 300)], [(14, (mkRat 5 3))], [(2, 300)]]
/-- At leaf 51 of the 9-atom cover, part 17, these witnesses imply membership in simplex 42 from the active inequalities. -/
noncomputable def coverLeaf51 : CubeRootPolytopeCutTree 8 :=
  .simplex 42 ![[(9, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(13, 200)], [(8, 300)], [(3, (mkRat 1000 3))], [(17, (mkRat 7 3))], [(14, (mkRat 13 6))], [(1, (mkRat 2300 3))]]
/-- At leaf 52 of the 9-atom cover, part 17, these witnesses imply membership in simplex 44 from the active inequalities. -/
noncomputable def coverLeaf52 : CubeRootPolytopeCutTree 8 :=
  .simplex 44 ![[(9, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(13, 200)], [(8, 300)], [(18, (mkRat 5 3))], [(17, (mkRat 3 2))], [(16, (mkRat 1300 3))], [(1, (mkRat 2300 3))]]
/-- At leaf 53 of the 9-atom cover, part 17, these witnesses imply membership in simplex 48 from the active inequalities. -/
noncomputable def coverLeaf53 : CubeRootPolytopeCutTree 8 :=
  .simplex 48 ![[(9, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(13, 200)], [(15, 300)], [(18, (mkRat 4 3))], [(3, 300)], [(16, (mkRat 1300 3))], [(1, (mkRat 2300 3))]]
/-- At leaf 54 of the 9-atom cover, part 17, these witnesses imply membership in simplex 45 from the active inequalities. -/
noncomputable def coverLeaf54 : CubeRootPolytopeCutTree 8 :=
  .simplex 45 ![[(9, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(13, 200)], [(8, 300)], [(17, (mkRat 5 3))], [(14, (mkRat 3 2))], [(4, (mkRat 2300 3))], [(16, (mkRat 1900 3))]]
/-- At leaf 55 of the 9-atom cover, part 17, these witnesses imply membership in simplex 49 from the active inequalities. -/
noncomputable def coverLeaf55 : CubeRootPolytopeCutTree 8 :=
  .simplex 49 ![[(9, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(13, 200)], [(15, 300)], [(17, (mkRat 4 3))], [(18, 300)], [(4, (mkRat 2300 3))], [(16, (mkRat 1900 3))]]
/-- At leaf 56 of the 9-atom cover, part 17, these witnesses imply membership in simplex 50 from the active inequalities. -/
noncomputable def coverLeaf56 : CubeRootPolytopeCutTree 8 :=
  .simplex 50 ![[(9, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(13, 200)], [(15, 300)], [(14, (mkRat 4 3))], [(18, 600)], [(4, (mkRat 2300 3))], [(3, (mkRat 1900 3))]]
/-- At leaf 57 of the 9-atom cover, part 17, these witnesses imply membership in simplex 54 from the active inequalities. -/
noncomputable def coverLeaf57 : CubeRootPolytopeCutTree 8 :=
  .simplex 54 ![[(9, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(12, 200)], [(15, (mkRat 500 3))], [(8, (mkRat 800 3))], [(3, 300)], [(17, (mkRat 1300 3))], [(1, (mkRat 2300 3))]]
/-- At leaf 58 of the 9-atom cover, part 17, these witnesses imply membership in simplex 55 from the active inequalities. -/
noncomputable def coverLeaf58 : CubeRootPolytopeCutTree 8 :=
  .simplex 55 ![[(9, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(12, 200)], [(15, (mkRat 500 3))], [(8, (mkRat 800 3))], [(16, 300)], [(4, (mkRat 2300 3))], [(17, (mkRat 1900 3))]]
/-- At leaf 59 of the 9-atom cover, part 17, these witnesses imply membership in simplex 56 from the active inequalities. -/
noncomputable def coverLeaf59 : CubeRootPolytopeCutTree 8 :=
  .simplex 56 ![[(9, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(12, 200)], [(15, (mkRat 500 3))], [(17, (mkRat 4 3))], [(16, 600)], [(4, (mkRat 2300 3))], [(3, (mkRat 1900 3))]]
/-- At leaf 60 of the 9-atom cover, part 17, these witnesses imply membership in simplex 57 from the active inequalities. -/
noncomputable def coverLeaf60 : CubeRootPolytopeCutTree 8 :=
  .simplex 57 ![[(9, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(12, 200)], [(14, (mkRat 5 6))], [(8, 600)], [(17, (mkRat 5 2))], [(4, (mkRat 2300 3))], [(3, (mkRat 1900 3))]]
/-- At leaf 61 of the 9-atom cover, part 17, these witnesses imply membership in simplex 43 from the active inequalities. -/
noncomputable def coverLeaf61 : CubeRootPolytopeCutTree 8 :=
  .simplex 43 ![[(9, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(13, 200)], [(8, 300)], [(3, (mkRat 1000 3))], [(17, (mkRat 1400 3))], [(14, (mkRat 25 12))], [(2, (mkRat 1150 3))]]
/-- At leaf 62 of the 9-atom cover, part 17, these witnesses imply membership in simplex 46 from the active inequalities. -/
noncomputable def coverLeaf62 : CubeRootPolytopeCutTree 8 :=
  .simplex 46 ![[(9, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(13, 200)], [(8, 300)], [(16, (mkRat 1000 3))], [(4, (mkRat 2500 3))], [(18, (mkRat 7 4))], [(2, (mkRat 950 3))]]
/-- At leaf 63 of the 9-atom cover, part 17, these witnesses imply membership in simplex 47 from the active inequalities. -/
noncomputable def coverLeaf63 : CubeRootPolytopeCutTree 8 :=
  .simplex 47 ![[(9, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(13, 200)], [(8, 300)], [(16, (mkRat 1000 3))], [(14, (mkRat 25 12))], [(18, (mkRat 23 12))], [(17, (mkRat 1900 3))]]
/-- At leaf 64 of the 9-atom cover, part 17, these witnesses imply membership in simplex 51 from the active inequalities. -/
noncomputable def coverLeaf64 : CubeRootPolytopeCutTree 8 :=
  .simplex 51 ![[(9, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(13, 200)], [(15, (mkRat 3 2))], [(16, (mkRat 2000 3))], [(4, (mkRat 2500 3))], [(17, (mkRat 7 4))], [(2, (mkRat 950 3))]]
/-- At leaf 65 of the 9-atom cover, part 17, these witnesses imply membership in simplex 52 from the active inequalities. -/
noncomputable def coverLeaf65 : CubeRootPolytopeCutTree 8 :=
  .simplex 52 ![[(9, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(13, 200)], [(15, (mkRat 3 2))], [(16, (mkRat 2000 3))], [(18, (mkRat 25 12))], [(17, (mkRat 23 12))], [(3, (mkRat 1900 3))]]
/-- At leaf 66 of the 9-atom cover, part 17, these witnesses imply membership in simplex 53 from the active inequalities. -/
noncomputable def coverLeaf66 : CubeRootPolytopeCutTree 8 :=
  .simplex 53 ![[(9, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(13, 200)], [(15, (mkRat 3 2))], [(14, (mkRat 5 3))], [(18, (mkRat 3 2))], [(4, (mkRat 2300 3))], [(3, (mkRat 1900 3))]]
/-- At leaf 67 of the 9-atom cover, part 17, these witnesses imply membership in simplex 58 from the active inequalities. -/
noncomputable def coverLeaf67 : CubeRootPolytopeCutTree 8 :=
  .simplex 58 ![[(9, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(7, 200)], [(8, (mkRat 2000 3))], [(15, (mkRat 17 6))], [(4, (mkRat 2500 3))], [(17, (mkRat 7 4))], [(2, (mkRat 950 3))]]
/-- At leaf 68 of the 9-atom cover, part 17, these witnesses imply membership in simplex 59 from the active inequalities. -/
noncomputable def coverLeaf68 : CubeRootPolytopeCutTree 8 :=
  .simplex 59 ![[(9, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(7, 200)], [(8, (mkRat 2000 3))], [(15, (mkRat 17 6))], [(16, (mkRat 25 12))], [(17, (mkRat 23 12))], [(3, (mkRat 1900 3))]]
/-- At leaf 69 of the 9-atom cover, part 17, these witnesses imply membership in simplex 60 from the active inequalities. -/
noncomputable def coverLeaf69 : CubeRootPolytopeCutTree 8 :=
  .simplex 60 ![[(9, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(7, 200)], [(8, (mkRat 2000 3))], [(17, (mkRat 17 12))], [(16, (mkRat 5 4))], [(4, (mkRat 2300 3))], [(3, (mkRat 1900 3))]]
/-- At leaf 70 of the 9-atom cover, part 17, these witnesses imply membership in simplex 61 from the active inequalities. -/
noncomputable def coverLeaf70 : CubeRootPolytopeCutTree 8 :=
  .simplex 61 ![[(9, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(7, 200)], [(14, (mkRat 5 3))], [(17, (mkRat 3 2))], [(15, (mkRat 5 2))], [(4, (mkRat 2300 3))], [(3, (mkRat 1900 3))]]
/-- At leaf 71 of the 9-atom cover, part 17, these witnesses imply membership in simplex 20 from the active inequalities. -/
noncomputable def coverLeaf71 : CubeRootPolytopeCutTree 8 :=
  .simplex 20 ![[(6, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(16, (mkRat 1700 3))], [(12, (mkRat 1600 3))], [(8, (mkRat 800 3))], [(3, 300)], [(17, (mkRat 1300 3))], [(1, (mkRat 2300 3))]]
/-- At leaf 72 of the 9-atom cover, part 17, these witnesses imply membership in simplex 21 from the active inequalities. -/
noncomputable def coverLeaf72 : CubeRootPolytopeCutTree 8 :=
  .simplex 21 ![[(6, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(16, (mkRat 1700 3))], [(12, (mkRat 1600 3))], [(8, (mkRat 800 3))], [(18, 300)], [(13, (mkRat 2300 3))], [(17, (mkRat 1900 3))]]
/-- At leaf 73 of the 9-atom cover, part 17, these witnesses imply membership in simplex 22 from the active inequalities. -/
noncomputable def coverLeaf73 : CubeRootPolytopeCutTree 8 :=
  .simplex 22 ![[(6, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(16, (mkRat 1700 3))], [(12, (mkRat 1600 3))], [(7, (mkRat 800 3))], [(18, 600)], [(13, (mkRat 2300 3))], [(3, (mkRat 1900 3))]]
/-- At leaf 74 of the 9-atom cover, part 17, these witnesses imply membership in simplex 30 from the active inequalities. -/
noncomputable def coverLeaf74 : CubeRootPolytopeCutTree 8 :=
  .simplex 30 ![[(6, 300)], [(11, (mkRat 1000 3))], [(15, (mkRat 3 2))], [(16, (mkRat 800 3))], [(14, (mkRat 1600 3))], [(8, (mkRat 800 3))], [(3, 300)], [(17, (mkRat 1300 3))], [(1, (mkRat 2300 3))]]
/-- At leaf 75 of the 9-atom cover, part 17, these witnesses imply membership in simplex 31 from the active inequalities. -/
noncomputable def coverLeaf75 : CubeRootPolytopeCutTree 8 :=
  .simplex 31 ![[(6, 300)], [(11, (mkRat 1000 3))], [(15, (mkRat 3 2))], [(16, (mkRat 800 3))], [(14, (mkRat 1600 3))], [(8, (mkRat 800 3))], [(18, 300)], [(13, (mkRat 2300 3))], [(17, (mkRat 1900 3))]]
/-- At leaf 76 of the 9-atom cover, part 17, these witnesses imply membership in simplex 32 from the active inequalities. -/
noncomputable def coverLeaf76 : CubeRootPolytopeCutTree 8 :=
  .simplex 32 ![[(6, 300)], [(11, (mkRat 1000 3))], [(15, (mkRat 3 2))], [(16, (mkRat 800 3))], [(14, (mkRat 1600 3))], [(7, (mkRat 800 3))], [(18, 600)], [(13, (mkRat 2300 3))], [(3, (mkRat 1900 3))]]
/-- At leaf 77 of the 9-atom cover, part 17, these witnesses imply membership in simplex 36 from the active inequalities. -/
noncomputable def coverLeaf77 : CubeRootPolytopeCutTree 8 :=
  .simplex 36 ![[(6, 300)], [(16, (mkRat 5 3))], [(15, (mkRat 3 2))], [(10, (mkRat 800 3))], [(14, (mkRat 1600 3))], [(8, (mkRat 800 3))], [(3, 300)], [(17, (mkRat 1300 3))], [(1, (mkRat 2300 3))]]
/-- At leaf 78 of the 9-atom cover, part 17, these witnesses imply membership in simplex 37 from the active inequalities. -/
noncomputable def coverLeaf78 : CubeRootPolytopeCutTree 8 :=
  .simplex 37 ![[(6, 300)], [(16, (mkRat 5 3))], [(15, (mkRat 3 2))], [(10, (mkRat 800 3))], [(14, (mkRat 1600 3))], [(8, (mkRat 800 3))], [(18, 300)], [(13, (mkRat 2300 3))], [(17, (mkRat 1900 3))]]
/-- At leaf 79 of the 9-atom cover, part 17, these witnesses imply membership in simplex 38 from the active inequalities. -/
noncomputable def coverLeaf79 : CubeRootPolytopeCutTree 8 :=
  .simplex 38 ![[(6, 300)], [(16, (mkRat 5 3))], [(15, (mkRat 3 2))], [(10, (mkRat 800 3))], [(14, (mkRat 1600 3))], [(7, (mkRat 800 3))], [(18, 600)], [(13, (mkRat 2300 3))], [(3, (mkRat 1900 3))]]
/-- At leaf 80 of the 9-atom cover, part 17, these witnesses imply membership in simplex 70 from the active inequalities. -/
noncomputable def coverLeaf80 : CubeRootPolytopeCutTree 8 :=
  .simplex 70 ![[(5, 300)], [(16, (mkRat 4 3))], [(11, 300)], [(10, (mkRat 800 3))], [(14, (mkRat 1600 3))], [(8, (mkRat 800 3))], [(3, 300)], [(17, (mkRat 1300 3))], [(1, (mkRat 2300 3))]]
/-- At leaf 81 of the 9-atom cover, part 17, these witnesses imply membership in simplex 71 from the active inequalities. -/
noncomputable def coverLeaf81 : CubeRootPolytopeCutTree 8 :=
  .simplex 71 ![[(5, 300)], [(16, (mkRat 4 3))], [(11, 300)], [(10, (mkRat 800 3))], [(14, (mkRat 1600 3))], [(8, (mkRat 800 3))], [(18, 300)], [(13, (mkRat 2300 3))], [(17, (mkRat 1900 3))]]
/-- At leaf 82 of the 9-atom cover, part 17, these witnesses imply membership in simplex 72 from the active inequalities. -/
noncomputable def coverLeaf82 : CubeRootPolytopeCutTree 8 :=
  .simplex 72 ![[(5, 300)], [(16, (mkRat 4 3))], [(11, 300)], [(10, (mkRat 800 3))], [(14, (mkRat 1600 3))], [(7, (mkRat 800 3))], [(18, 600)], [(13, (mkRat 2300 3))], [(3, (mkRat 1900 3))]]
/-- At leaf 83 of the 9-atom cover, part 17, these witnesses imply membership in simplex 62 from the active inequalities. -/
noncomputable def coverLeaf83 : CubeRootPolytopeCutTree 8 :=
  .simplex 62 ![[(9, 300)], [(11, (mkRat 1000 3))], [(17, (mkRat 3 2))], [(12, (mkRat 800 3))], [(14, (mkRat 500 3))], [(8, (mkRat 800 3))], [(3, 300)], [(16, (mkRat 1300 3))], [(1, (mkRat 2300 3))]]
/-- At leaf 84 of the 9-atom cover, part 17, these witnesses imply membership in simplex 66 from the active inequalities. -/
noncomputable def coverLeaf84 : CubeRootPolytopeCutTree 8 :=
  .simplex 66 ![[(9, 300)], [(18, (mkRat 5 3))], [(17, (mkRat 3 2))], [(10, (mkRat 800 3))], [(14, (mkRat 500 3))], [(8, (mkRat 800 3))], [(3, 300)], [(16, (mkRat 1300 3))], [(1, (mkRat 2300 3))]]
/-- At leaf 85 of the 9-atom cover, part 17, these witnesses imply membership in simplex 76 from the active inequalities. -/
noncomputable def coverLeaf85 : CubeRootPolytopeCutTree 8 :=
  .simplex 76 ![[(5, 300)], [(18, (mkRat 4 3))], [(11, 300)], [(10, (mkRat 800 3))], [(14, (mkRat 500 3))], [(8, (mkRat 800 3))], [(3, 300)], [(16, (mkRat 1300 3))], [(1, (mkRat 2300 3))]]
/-- At leaf 86 of the 9-atom cover, part 17, these witnesses imply membership in simplex 63 from the active inequalities. -/
noncomputable def coverLeaf86 : CubeRootPolytopeCutTree 8 :=
  .simplex 63 ![[(9, 300)], [(11, (mkRat 1000 3))], [(17, (mkRat 3 2))], [(12, (mkRat 800 3))], [(14, (mkRat 500 3))], [(8, (mkRat 800 3))], [(15, 300)], [(4, (mkRat 2300 3))], [(16, (mkRat 1900 3))]]
/-- At leaf 87 of the 9-atom cover, part 17, these witnesses imply membership in simplex 67 from the active inequalities. -/
noncomputable def coverLeaf87 : CubeRootPolytopeCutTree 8 :=
  .simplex 67 ![[(9, 300)], [(18, (mkRat 5 3))], [(17, (mkRat 3 2))], [(10, (mkRat 800 3))], [(14, (mkRat 500 3))], [(8, (mkRat 800 3))], [(15, 300)], [(4, (mkRat 2300 3))], [(16, (mkRat 1900 3))]]
/-- At leaf 88 of the 9-atom cover, part 17, these witnesses imply membership in simplex 77 from the active inequalities. -/
noncomputable def coverLeaf88 : CubeRootPolytopeCutTree 8 :=
  .simplex 77 ![[(5, 300)], [(18, (mkRat 4 3))], [(11, 300)], [(10, (mkRat 800 3))], [(14, (mkRat 500 3))], [(8, (mkRat 800 3))], [(15, 300)], [(4, (mkRat 2300 3))], [(16, (mkRat 1900 3))]]
/-- At leaf 89 of the 9-atom cover, part 17, these witnesses imply membership in simplex 64 from the active inequalities. -/
noncomputable def coverLeaf89 : CubeRootPolytopeCutTree 8 :=
  .simplex 64 ![[(9, 300)], [(11, (mkRat 1000 3))], [(17, (mkRat 3 2))], [(12, (mkRat 800 3))], [(14, (mkRat 500 3))], [(16, (mkRat 4 3))], [(15, 600)], [(4, (mkRat 2300 3))], [(3, (mkRat 1900 3))]]
/-- At leaf 90 of the 9-atom cover, part 17, these witnesses imply membership in simplex 68 from the active inequalities. -/
noncomputable def coverLeaf90 : CubeRootPolytopeCutTree 8 :=
  .simplex 68 ![[(9, 300)], [(18, (mkRat 5 3))], [(17, (mkRat 3 2))], [(10, (mkRat 800 3))], [(14, (mkRat 500 3))], [(16, (mkRat 4 3))], [(15, 600)], [(4, (mkRat 2300 3))], [(3, (mkRat 1900 3))]]
/-- At leaf 91 of the 9-atom cover, part 17, these witnesses imply membership in simplex 78 from the active inequalities. -/
noncomputable def coverLeaf91 : CubeRootPolytopeCutTree 8 :=
  .simplex 78 ![[(5, 300)], [(18, (mkRat 4 3))], [(11, 300)], [(10, (mkRat 800 3))], [(14, (mkRat 500 3))], [(16, (mkRat 4 3))], [(15, 600)], [(4, (mkRat 2300 3))], [(3, (mkRat 1900 3))]]
/-- At leaf 92 of the 9-atom cover, part 17, these witnesses imply membership in simplex 65 from the active inequalities. -/
noncomputable def coverLeaf92 : CubeRootPolytopeCutTree 8 :=
  .simplex 65 ![[(9, 300)], [(11, (mkRat 1000 3))], [(17, (mkRat 3 2))], [(12, (mkRat 800 3))], [(7, (mkRat 500 3))], [(8, 600)], [(16, (mkRat 5 2))], [(4, (mkRat 2300 3))], [(3, (mkRat 1900 3))]]
/-- At leaf 93 of the 9-atom cover, part 17, these witnesses imply membership in simplex 69 from the active inequalities. -/
noncomputable def coverLeaf93 : CubeRootPolytopeCutTree 8 :=
  .simplex 69 ![[(9, 300)], [(18, (mkRat 5 3))], [(17, (mkRat 3 2))], [(10, (mkRat 800 3))], [(7, (mkRat 500 3))], [(8, 600)], [(16, (mkRat 5 2))], [(4, (mkRat 2300 3))], [(3, (mkRat 1900 3))]]
/-- At leaf 94 of the 9-atom cover, part 17, these witnesses imply membership in simplex 79 from the active inequalities. -/
noncomputable def coverLeaf94 : CubeRootPolytopeCutTree 8 :=
  .simplex 79 ![[(5, 300)], [(18, (mkRat 4 3))], [(11, 300)], [(10, (mkRat 800 3))], [(7, (mkRat 500 3))], [(8, 600)], [(16, (mkRat 5 2))], [(4, (mkRat 2300 3))], [(3, (mkRat 1900 3))]]
/-- At leaf 95 of the 9-atom cover, part 17, these witnesses imply membership in simplex 18 from the active inequalities. -/
noncomputable def coverLeaf95 : CubeRootPolytopeCutTree 8 :=
  .simplex 18 ![[(6, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(4, (mkRat 1700 3))], [(17, (mkRat 1300 3))], [(12, 400)], [(8, (mkRat 800 3))], [(15, 300)], [(1, (mkRat 1900 3))]]
/-- At leaf 96 of the 9-atom cover, part 17, these witnesses imply membership in simplex 23 from the active inequalities. -/
noncomputable def coverLeaf96 : CubeRootPolytopeCutTree 8 :=
  .simplex 23 ![[(6, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(16, (mkRat 1700 3))], [(17, (mkRat 1600 3))], [(13, 400)], [(8, (mkRat 800 3))], [(15, 300)], [(1, (mkRat 1900 3))]]
/-- At leaf 97 of the 9-atom cover, part 17, these witnesses imply membership in simplex 33 from the active inequalities. -/
noncomputable def coverLeaf97 : CubeRootPolytopeCutTree 8 :=
  .simplex 33 ![[(6, 300)], [(11, (mkRat 1000 3))], [(17, (mkRat 3 2))], [(16, (mkRat 800 3))], [(4, (mkRat 1600 3))], [(13, 400)], [(8, (mkRat 800 3))], [(15, 300)], [(1, (mkRat 1900 3))]]
/-- At leaf 98 of the 9-atom cover, part 17, these witnesses imply membership in simplex 39 from the active inequalities. -/
noncomputable def coverLeaf98 : CubeRootPolytopeCutTree 8 :=
  .simplex 39 ![[(6, 300)], [(18, (mkRat 5 3))], [(17, (mkRat 3 2))], [(10, (mkRat 800 3))], [(4, (mkRat 1600 3))], [(13, 400)], [(8, (mkRat 800 3))], [(15, 300)], [(1, (mkRat 1900 3))]]
/-- At leaf 99 of the 9-atom cover, part 17, these witnesses imply membership in simplex 73 from the active inequalities. -/
noncomputable def coverLeaf99 : CubeRootPolytopeCutTree 8 :=
  .simplex 73 ![[(5, 300)], [(18, (mkRat 4 3))], [(11, 300)], [(10, (mkRat 800 3))], [(4, (mkRat 1600 3))], [(13, 400)], [(8, (mkRat 800 3))], [(15, 300)], [(1, (mkRat 1900 3))]]
/-- At leaf 100 of the 9-atom cover, part 17, these witnesses imply membership in simplex 19 from the active inequalities. -/
noncomputable def coverLeaf100 : CubeRootPolytopeCutTree 8 :=
  .simplex 19 ![[(6, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(4, (mkRat 1700 3))], [(17, (mkRat 1300 3))], [(12, 400)], [(7, (mkRat 800 3))], [(15, 600)], [(14, (mkRat 1900 3))]]
/-- At leaf 101 of the 9-atom cover, part 17, these witnesses imply membership in simplex 24 from the active inequalities. -/
noncomputable def coverLeaf101 : CubeRootPolytopeCutTree 8 :=
  .simplex 24 ![[(6, 300)], [(11, (mkRat 1000 3))], [(10, 300)], [(16, (mkRat 1700 3))], [(17, (mkRat 1600 3))], [(13, 400)], [(7, (mkRat 800 3))], [(15, 600)], [(14, (mkRat 1900 3))]]
/-- At leaf 102 of the 9-atom cover, part 17, these witnesses imply membership in simplex 34 from the active inequalities. -/
noncomputable def coverLeaf102 : CubeRootPolytopeCutTree 8 :=
  .simplex 34 ![[(6, 300)], [(11, (mkRat 1000 3))], [(17, (mkRat 3 2))], [(16, (mkRat 800 3))], [(4, (mkRat 1600 3))], [(13, 400)], [(7, (mkRat 800 3))], [(15, 600)], [(14, (mkRat 1900 3))]]
/-- At leaf 103 of the 9-atom cover, part 17, these witnesses imply membership in simplex 40 from the active inequalities. -/
noncomputable def coverLeaf103 : CubeRootPolytopeCutTree 8 :=
  .simplex 40 ![[(6, 300)], [(18, (mkRat 5 3))], [(17, (mkRat 3 2))], [(10, (mkRat 800 3))], [(4, (mkRat 1600 3))], [(13, 400)], [(7, (mkRat 800 3))], [(15, 600)], [(14, (mkRat 1900 3))]]
/-- At leaf 104 of the 9-atom cover, part 17, these witnesses imply membership in simplex 74 from the active inequalities. -/
noncomputable def coverLeaf104 : CubeRootPolytopeCutTree 8 :=
  .simplex 74 ![[(5, 300)], [(18, (mkRat 4 3))], [(11, 300)], [(10, (mkRat 800 3))], [(4, (mkRat 1600 3))], [(13, 400)], [(7, (mkRat 800 3))], [(15, 600)], [(14, (mkRat 1900 3))]]
/-- At leaf 105 of the 9-atom cover, part 17, these witnesses imply membership in simplex 27 from the active inequalities. -/
noncomputable def coverLeaf105 : CubeRootPolytopeCutTree 8 :=
  .simplex 27 ![[(6, 300)], [(11, (mkRat 1000 3))], [(0, 300)], [(14, 700)], [(4, (mkRat 1700 3))], [(16, (mkRat 1300 3))], [(12, 400)], [(7, (mkRat 800 3))], [(1, 600)]]
/-- At leaf 106 of the 9-atom cover, part 17, these witnesses imply membership in simplex 28 from the active inequalities. -/
noncomputable def coverLeaf106 : CubeRootPolytopeCutTree 8 :=
  .simplex 28 ![[(6, 300)], [(11, (mkRat 1000 3))], [(0, 300)], [(14, 700)], [(17, (mkRat 1700 3))], [(16, (mkRat 1600 3))], [(3, 400)], [(7, (mkRat 800 3))], [(1, 600)]]
/-- At leaf 107 of the 9-atom cover, part 17, these witnesses imply membership in simplex 29 from the active inequalities. -/
noncomputable def coverLeaf107 : CubeRootPolytopeCutTree 8 :=
  .simplex 29 ![[(6, 300)], [(11, (mkRat 1000 3))], [(0, 300)], [(15, 350)], [(17, (mkRat 950 3))], [(4, (mkRat 1600 3))], [(3, 400)], [(7, (mkRat 800 3))], [(1, 600)]]
/-- At leaf 108 of the 9-atom cover, part 17, these witnesses imply membership in simplex 35 from the active inequalities. -/
noncomputable def coverLeaf108 : CubeRootPolytopeCutTree 8 :=
  .simplex 35 ![[(6, 300)], [(11, (mkRat 1000 3))], [(16, (mkRat 3 2))], [(15, (mkRat 800 3))], [(14, (mkRat 1900 3))], [(4, (mkRat 1600 3))], [(3, 400)], [(7, (mkRat 800 3))], [(1, 600)]]
/-- At leaf 109 of the 9-atom cover, part 17, these witnesses imply membership in simplex 41 from the active inequalities. -/
noncomputable def coverLeaf109 : CubeRootPolytopeCutTree 8 :=
  .simplex 41 ![[(6, 300)], [(17, (mkRat 5 3))], [(16, (mkRat 3 2))], [(0, (mkRat 800 3))], [(14, (mkRat 1900 3))], [(4, (mkRat 1600 3))], [(3, 400)], [(7, (mkRat 800 3))], [(1, 600)]]
/-- At leaf 110 of the 9-atom cover, part 17, these witnesses imply membership in simplex 75 from the active inequalities. -/
noncomputable def coverLeaf110 : CubeRootPolytopeCutTree 8 :=
  .simplex 75 ![[(5, 300)], [(17, (mkRat 4 3))], [(11, 300)], [(0, (mkRat 800 3))], [(14, (mkRat 1900 3))], [(4, (mkRat 1600 3))], [(3, 400)], [(7, (mkRat 800 3))], [(1, 600)]]
/-- Retrieves a row of the 9-atom mark table by its bounded index. -/
noncomputable def rowAt (i : Fin 250) : CubeRoot31MarkRow :=
  (cubeRoot31MarkRows 9)[i.val]'(i.isLt)
/-- The list of simplices charged together as group 1 of the 9-atom cover, part 17. -/
noncomputable def simplexGroup01 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex0, quadratureSimplex1, quadratureSimplex2, quadratureSimplex3, quadratureSimplex4, quadratureSimplex5, quadratureSimplex6, quadratureSimplex7, quadratureSimplex8, quadratureSimplex9, quadratureSimplex10, quadratureSimplex11, quadratureSimplex12, quadratureSimplex13, quadratureSimplex14, quadratureSimplex15]
/-- The list of simplices charged together as group 2 of the 9-atom cover, part 17. -/
noncomputable def simplexGroup02 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex16, quadratureSimplex17, quadratureSimplex18, quadratureSimplex19, quadratureSimplex20]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 69 in the 9-atom cover, part 17. -/
noncomputable def certificate69 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 69, [.gapLower 3, .subset 259, .subset 63, .subset 62, .subset 88, .subset 75, .subset 264, .gapLower 4, .gapLower 6, .gapLower 1, .gapLower 0],
    (simplexGroup01 ++
      simplexGroup02),
    .split ![-131, -131, 269, 269, 69, 69, -331, 69, 69]
      (.split coordinateRow51
        (.split ![131, 131, 131, 131, -269, 131, -469, -69, 331]
          (.split coordinateRow52
            (coverLeaf0)
            (coverLeaf1))
          (.split coordinateRow53
            (coverLeaf2)
            (coverLeaf3)))
        (.split coordinateRow54
          (.split coordinateRow52
            (.split ![-131, -131, -131, -531, -131, -131, -331, 69, 469]
              (coverLeaf4)
              (coverLeaf5))
            (.split coordinateRow53
              (coverLeaf6)
              (coverLeaf7)))
          (.split coordinateRow55
            (.split coordinateRow52
              (coverLeaf8)
              (coverLeaf9))
            (.split coordinateRow56
              (coverLeaf10)
              (coverLeaf11)))))
      (.split coordinateRow54
        (.split coordinateRow51
          (.split coordinateRow57
            (coverLeaf12)
            (.split coordinateRow58
              (coverLeaf13)
              (coverLeaf14)))
          (.split coordinateRow57
            (coverLeaf15)
            (.split coordinateRow58
              (coverLeaf16)
              (coverLeaf17))))
        (.split ![-131, -131, 269, 269, 269, 69, -131, 69, -131]
          (.split coordinateRow55
            (coverLeaf18)
            (.split coordinateRow56
              (coverLeaf19)
              (coverLeaf20)))
          (.split ![-131, -131, 269, 269, 269, 69, 69, -131, -131]
            (coverLeaf21)
            (.split ![-131, 69, 69, 269, 269, 69, 69, -131, -131]
              (coverLeaf22)
              (coverLeaf23)))))⟩
/-- The list of simplices charged together as group 3 of the 9-atom cover, part 17. -/
noncomputable def simplexGroup03 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex21, quadratureSimplex22, quadratureSimplex23, quadratureSimplex24, quadratureSimplex25, quadratureSimplex26, quadratureSimplex27]
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 70 in the 9-atom cover, part 17. -/
noncomputable def certificate70 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 70, [.subset 63, .gapLower 1, .gapLower 0, .subset 192, .subset 131, .gapLower 2, .gapLower 3, .gapLower 4, .subset 79, .subset 257],
    (simplexGroup03),
    .split ![1, 1, -1, 1, 1, 1, 0, -1, 0]
      (.split coordinateRow83
        (coverLeaf24)
        (.split ![331, 331, -269, 131, 131, 131, -69, -69, -69]
          (coverLeaf25)
          (coverLeaf26)))
      (.split ![1, 1, 1, 1, -1, 1, 0, -1, 0]
        (.split ![1, 1, 1, -1, 1, 1, 0, -1, 0]
          (coverLeaf27)
          (coverLeaf28))
        (.split ![1, 1, 1, 1, 0, 0, 0, -1, 0]
          (coverLeaf29)
          (coverLeaf30)))⟩
/-- The list of simplices charged together as group 4 of the 9-atom cover, part 17. -/
noncomputable def simplexGroup04 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex28, quadratureSimplex29, quadratureSimplex30, quadratureSimplex31, quadratureSimplex32, quadratureSimplex33, quadratureSimplex34, quadratureSimplex35, quadratureSimplex36, quadratureSimplex37, quadratureSimplex38, quadratureSimplex39, quadratureSimplex40, quadratureSimplex41, quadratureSimplex42, quadratureSimplex43]
/-- The list of simplices charged together as group 5 of the 9-atom cover, part 17. -/
noncomputable def simplexGroup05 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex44, quadratureSimplex45, quadratureSimplex46, quadratureSimplex47, quadratureSimplex48, quadratureSimplex49, quadratureSimplex50, quadratureSimplex51, quadratureSimplex52, quadratureSimplex53, quadratureSimplex54, quadratureSimplex55, quadratureSimplex56, quadratureSimplex57, quadratureSimplex58, quadratureSimplex59]
/-- The list of simplices charged together as group 6 of the 9-atom cover, part 17. -/
noncomputable def simplexGroup06 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex60, quadratureSimplex61, quadratureSimplex62, quadratureSimplex63, quadratureSimplex64, quadratureSimplex65, quadratureSimplex66, quadratureSimplex67, quadratureSimplex68, quadratureSimplex69, quadratureSimplex70, quadratureSimplex71, quadratureSimplex72, quadratureSimplex73, quadratureSimplex74, quadratureSimplex75]
/-- The list of simplices charged together as group 7 of the 9-atom cover, part 17. -/
noncomputable def simplexGroup07 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex76, quadratureSimplex77, quadratureSimplex78, quadratureSimplex79, quadratureSimplex80, quadratureSimplex81, quadratureSimplex82, quadratureSimplex83, quadratureSimplex84, quadratureSimplex85, quadratureSimplex86, quadratureSimplex87, quadratureSimplex88, quadratureSimplex89, quadratureSimplex90, quadratureSimplex91]
/-- The list of simplices charged together as group 8 of the 9-atom cover, part 17. -/
noncomputable def simplexGroup08 : List (CubeRootPolytopeSimplex 8) :=
  [quadratureSimplex92, quadratureSimplex93, quadratureSimplex94, quadratureSimplex95, quadratureSimplex96, quadratureSimplex97, quadratureSimplex98, quadratureSimplex99, quadratureSimplex100, quadratureSimplex101, quadratureSimplex102, quadratureSimplex103, quadratureSimplex104, quadratureSimplex105, quadratureSimplex106, quadratureSimplex107]
/-- Affine form for split 1 of table row 71 in the 9-atom cover, part 17, with opposite signs on the two branches. -/
noncomputable def certificate71Cut01 : CubeRootCellForm 8 :=
  ![0, 0, 0, 2, -1, 1, -1, 0, 0]
/-- Affine cut subtree 2 assigning points of row 71 to simplices in the 9-atom cover, part 17. -/
noncomputable def certificate71Cover02 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow194
        (.split coordinateRow195
          (.split ![131, -69, -69, 531, -69, 131, -69, -69, -69]
            (.split coordinateRow196
              (.split ![131, -269, 131, 531, -69, 131, -69, -69, -69]
                (coverLeaf31)
                (coverLeaf32))
              (.split coordinateRow197
                (coverLeaf33)
                (coverLeaf34)))
            (.split coordinateRow197
              (.split coordinateRow196
                (coverLeaf35)
                (.split coordinateRow198
                  (coverLeaf36)
                  (coverLeaf37)))
              (.split coordinateRow198
                (coverLeaf38)
                (.split coordinateRow199
                  (coverLeaf39)
                  (coverLeaf40)))))
          (.split coordinateRow197
            (.split coordinateRow198
              (.split coordinateRow196
                (coverLeaf41)
                (.split ![131, 931, 131, 131, -269, 131, -69, -69, -69]
                  (coverLeaf42)
                  (coverLeaf43)))
              (.split coordinateRow83
                (coverLeaf44)
                (.split coordinateRow200
                  (coverLeaf45)
                  (coverLeaf46))))
            (.split coordinateRow200
              (.split coordinateRow198
                (coverLeaf47)
                (coverLeaf48))
              (.split coordinateRow199
                (coverLeaf49)
                (coverLeaf50)))))
        (.split coordinateRow195
          (.split coordinateRow201
            (.split coordinateRow202
              (.split ![331, -69, 131, 331, -69, 131, -69, -69, -69]
                (coverLeaf51)
                (.split coordinateRow203
                  (coverLeaf52)
                  (coverLeaf53)))
              (.split coordinateRow203
                (coverLeaf54)
                (.split coordinateRow204
                  (coverLeaf55)
                  (coverLeaf56))))
            (.split coordinateRow204
              (.split coordinateRow202
                (coverLeaf57)
                (coverLeaf58))
              (.split coordinateRow205
                (coverLeaf59)
                (coverLeaf60))))
          (.split coordinateRow205
            (.split coordinateRow204
              (.split coordinateRow202
                (coverLeaf61)
                (.split ![-269, 531, 131, 531, -269, 131, -69, -69, -69]
                  (coverLeaf62)
                  (coverLeaf63)))
              (.split coordinateRow83
                (coverLeaf64)
                (.split coordinateRow206
                  (coverLeaf65)
                  (coverLeaf66))))
            (.split coordinateRow206
              (.split coordinateRow83
                (coverLeaf67)
                (coverLeaf68))
              (.split ![393, -7, -7, 793, -7, -7, 193, -207, -207]
                (coverLeaf69)
                (coverLeaf70)))))
/-- Affine cut subtree 3 assigning points of row 71 to simplices in the 9-atom cover, part 17. -/
noncomputable def certificate71Cover03 : CubeRootPolytopeCutTree 8 :=
  .split coordinateRow197
        (.split coordinateRow194
          (.split coordinateRow207
            (.split coordinateRow201
              (.split coordinateRow196
                (coverLeaf71)
                (.split coordinateRow198
                  (coverLeaf72)
                  (coverLeaf73)))
              (.split coordinateRow196
                (coverLeaf74)
                (.split coordinateRow198
                  (coverLeaf75)
                  (coverLeaf76))))
            (.split coordinateRow208
              (.split coordinateRow196
                (coverLeaf77)
                (.split coordinateRow198
                  (coverLeaf78)
                  (coverLeaf79)))
              (.split coordinateRow196
                (coverLeaf80)
                (.split coordinateRow198
                  (coverLeaf81)
                  (coverLeaf82)))))
          (.split coordinateRow204
            (.split coordinateRow202
              (.split coordinateRow209
                (coverLeaf83)
                (.split coordinateRow58
                  (coverLeaf84)
                  (coverLeaf85)))
              (.split coordinateRow209
                (coverLeaf86)
                (.split coordinateRow58
                  (coverLeaf87)
                  (coverLeaf88))))
            (.split coordinateRow205
              (.split coordinateRow209
                (coverLeaf89)
                (.split coordinateRow58
                  (coverLeaf90)
                  (coverLeaf91)))
              (.split coordinateRow209
                (coverLeaf92)
                (.split coordinateRow58
                  (coverLeaf93)
                  (coverLeaf94))))))
        (.split coordinateRow199
          (.split coordinateRow198
            (.split coordinateRow201
              (.split coordinateRow210
                (coverLeaf95)
                (coverLeaf96))
              (.split coordinateRow207
                (coverLeaf97)
                (.split coordinateRow208
                  (coverLeaf98)
                  (coverLeaf99))))
            (.split coordinateRow201
              (.split coordinateRow210
                (coverLeaf100)
                (coverLeaf101))
              (.split coordinateRow207
                (coverLeaf102)
                (.split coordinateRow208
                  (coverLeaf103)
                  (coverLeaf104)))))
          (.split ![1, 2, 1, 0, -1, 1, -1, 0, 0]
            (.split ![0, 1, -1, 2, -1, 1, -1, 0, 0]
              (coverLeaf105)
              (.split ![1, 0, -1, 2, -1, 1, -1, 0, 0]
                (coverLeaf106)
                (coverLeaf107)))
            (.split coordinateRow207
              (coverLeaf108)
              (.split coordinateRow208
                (coverLeaf109)
                (coverLeaf110)))))
/-- Affine cut subtree 1 assigning points of row 71 to simplices in the 9-atom cover, part 17. -/
noncomputable def certificate71Cover01 : CubeRootPolytopeCutTree 8 := .split certificate71Cut01 certificate71Cover02 certificate71Cover03
/-- Closed-cell constraints, covering simplices and cut tree for the direct-density bound of table row 71 in the 9-atom cover, part 17. -/
noncomputable def certificate71 : CubeRootPolytopeSimplexCertificate 8 :=
  ⟨rowAt 71, [.subset 135, .gapLower 3, .subset 63, .gapLower 1, .gapLower 0, .subset 62, .subset 259, .subset 79, .subset 89, .subset 264, .subset 137, .gapLower 4],
    (simplexGroup04 ++
      simplexGroup05 ++
      simplexGroup06 ++
      simplexGroup07 ++
      simplexGroup08),
    certificate71Cover01⟩

end LeanGoldbach.CubeRootNinePolytopePart17
