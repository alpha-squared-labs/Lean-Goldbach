/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootIntegralSimplexGeometry

/-! Independent geometry, determinant and quadrature checks for simplex lists. -/

open Finset

namespace LeanGoldbach.CubeRootPolytopeSimplex
/-- Integer matrix of projected vertex differences after scaling by a common denominator. -/
private def scaledVertexMatrix {d : ℕ} (v : Fin (d+1) → Fin (d+1) → ℚ) (D : ℕ) :
    Matrix (Fin d) (Fin d) ℤ :=
  Matrix.of fun i j => scaledNumerator D (v j.castSucc i.castSucc) -
    scaledNumerator D (v (Fin.last d) i.castSucc)

/-- Compute a free-coordinate determinant after clearing all vertex denominators. -/
def scaledProjectedDet {d : ℕ} (v : Fin (d+1) → Fin (d+1) → ℚ) (D : ℕ) : ℚ :=
  (BirdDet.birdDet d (Array.ofFn fun i : Fin (d*d) => scaledVertexMatrix v D i.divNat i.modNat) : ℤ) /
    (D : ℚ)^d
/-- The determinant recovered from the scaled integer matrix equals the true projected determinant. -/
theorem scaledProjectedDet_eq {d : ℕ} (v : Fin (d+1) → Fin (d+1) → ℚ) (D : ℕ)
    (hD : D ≠ 0) (hV : ∀ j i, (v j i).den ∣ D) :
    scaledProjectedDet v D = cubeRootProjectedVertexDet v := by
  let F := Int.castRingHom ℚ
  let M := cubeRootVertexMatrix (fun j (i : Fin d) => v j i.castSucc)
  have hMatrix : F.mapMatrix (scaledVertexMatrix v D) = (D : ℚ) • M := by
    ext i j
    change ((scaledNumerator D (v j.castSucc i.castSucc) - scaledNumerator D (v (Fin.last d) i.castSucc) : ℤ) : ℚ) =
      (D : ℚ) * (v j.castSucc i.castSucc - v (Fin.last d) i.castSucc)
    simp only [Int.cast_sub, scaledNumerator_eq D _ (hV _ _)]
    ring
  unfold scaledProjectedDet
  rw [← BirdDet.det_eq_birdDet _ Array.size_ofFn, Matrix.ofArray_ofFn]
  change F (scaledVertexMatrix v D).det / (D : ℚ)^d = M.det
  rw [F.map_det, hMatrix, Matrix.det_smul, Fintype.card_fin]
  exact (div_eq_iff (pow_ne_zero _ (Nat.cast_ne_zero.mpr hD))).mpr (mul_comm _ _)
/-- The cell-simplex and projected-vertex definitions of determinant agree. -/
private theorem projectedDet_eq {d : ℕ} (v : Fin (d+1) → Fin (d+1) → ℚ) :
    CubeRootCellSimplex.projectedDet v = cubeRootProjectedVertexDet v := by
  let M := cubeRootVertexMatrix (fun j (i : Fin d) => v j i.castSucc)
  change BirdDet.birdDet d (.ofFn fun i : Fin (d*d) => M i.divNat i.modNat) = M.det
  rw [← BirdDet.det_eq_birdDet _ Array.size_ofFn, Matrix.ofArray_ofFn]
/-- Computes the total harmonic vertex cost recursively along the specified midpoint splits. -/
private def splitCost {d : ℕ} (edge : ℕ → Fin (d+1) × Fin (d+1)) :
    ℕ → ℕ → ℚ → (Fin (d+1) → Fin (d+1) → ℚ) → ℚ
  | 0, _, D, v => |D| * (∑ j, ∏ i, (v j i)⁻¹) / ((d+1).factorial : ℚ)
  | depth+1, n, D, v =>
    let (a,b) := edge n
    let childDet := if a = b then D else D/2
    splitCost edge depth (2*n+1) childDet (cubeRootMidpointReplace v a b) +
      splitCost edge depth (2*n+2) childDet (cubeRootMidpointReplace v b a)
/-- Replacing one endpoint of a nontrivial edge by its midpoint halves the projected determinant. -/
private theorem midpoint_det {d : ℕ} (v : Fin (d+1) → Fin (d+1) → ℚ) (a b : Fin (d+1)) :
    CubeRootCellSimplex.projectedDet (cubeRootMidpointReplace v a b) =
      if a = b then CubeRootCellSimplex.projectedDet v else CubeRootCellSimplex.projectedDet v / 2 := by
  simp only [projectedDet_eq]
  split_ifs with h
  · subst b
    have he : cubeRootMidpointReplace v a a = v := by
      funext j i
      by_cases hj : j = a
      · subst j
        simp only [cubeRootMidpointReplace, Function.update_self]
        ring
      · simp [cubeRootMidpointReplace, hj]
    rw [he]
  · exact cubeRootProjectedVertexDet_midpoint v a b h
/-- Determinant-weighted factorial-normalized sum of reciprocal vertex products. -/
private def vertexCost {d : ℕ} (v : Fin (d+1) → Fin (d+1) → ℚ) : ℚ :=
  |CubeRootCellSimplex.projectedDet v| * (∑ j, ∏ i, (v j i)⁻¹) / ((d+1).factorial : ℚ)
/-- The recursive cost is the sum over nondegenerate pieces of the explicit midpoint subdivision. -/
private theorem splitCost_spec {d : ℕ} (edge : ℕ → Fin (d+1) × Fin (d+1)) (depth n : ℕ)
    (v : Fin (d+1) → Fin (d+1) → ℚ) (hn : CubeRootCellSimplex.projectedDet v ≠ 0) :
    (∀ w ∈ cubeRootSimplexSubdivision edge depth n v, CubeRootCellSimplex.projectedDet w ≠ 0) ∧
    ((cubeRootSimplexSubdivision edge depth n v).map vertexCost).sum =
      splitCost edge depth n (CubeRootCellSimplex.projectedDet v) v := by
  induction depth generalizing n v with
  | zero => simp [cubeRootSimplexSubdivision, splitCost, vertexCost, hn]
  | succ depth ih =>
    let a := (edge n).1
    let b := (edge n).2
    let D := if a = b then CubeRootCellSimplex.projectedDet v else CubeRootCellSimplex.projectedDet v / 2
    have hn' : D ≠ 0 := by
      dsimp only [D]
      split_ifs
      · exact hn
      · exact div_ne_zero hn (by norm_num)
    have hL : CubeRootCellSimplex.projectedDet (cubeRootMidpointReplace v a b) = D := midpoint_det v a b
    have hR : CubeRootCellSimplex.projectedDet (cubeRootMidpointReplace v b a) = D := by
      rw [midpoint_det]
      by_cases h : a = b
      · simp only [D, ite_eq_left h, ite_eq_left h.symm]
      · simp only [D, ite_eq_right h, ite_eq_right (Ne.symm h)]
    have left := ih (2*n+1) (cubeRootMidpointReplace v a b) (hL ▸ hn')
    have right := ih (2*n+2) (cubeRootMidpointReplace v b a) (hR ▸ hn')
    rw [hL] at left
    rw [hR] at right
    exact ⟨fun w h => (List.mem_append.mp h).elim (left.1 w) (right.1 w), by
      simpa only [cubeRootSimplexSubdivision, List.map_append, List.sum_append, splitCost] using
        congrArg₂ (·+·) left.2 right.2⟩

/-- Midpoint-subdivision upper bound initialized with the supplied projected determinant. -/
def subdivisionUpper {d : ℕ} (s : CubeRootPolytopeSimplex d) (determinant : ℚ) : ℚ :=
  splitCost (fun n => s.edges[n]?.getD (0,0)) s.depth 0 determinant s.vertices
/-- Scaled geometry and the determinant data give simplex validity and the computed subdivision budget. -/
private theorem valid_and_upper_eq_of_scaled {d : ℕ} (s : CubeRootPolytopeSimplex d) (D : ℕ)
    (hGeom : s.scaledGeometry D) (hDet : scaledProjectedDet s.vertices D ≠ 0) :
    s.valid = true ∧ s.upper = s.subdivisionUpper (scaledProjectedDet s.vertices D) := by
  have hEq : scaledProjectedDet s.vertices D = CubeRootCellSimplex.projectedDet s.vertices := by
    rw [projectedDet_eq]
    exact scaledProjectedDet_eq s.vertices D hGeom.1 (fun j i => (hGeom.2.1 j i).1)
  have hNonzero := hEq ▸ hDet
  obtain ⟨hPieces, hSum⟩ := splitCost_spec (fun n => s.edges[n]?.getD (0,0)) s.depth 0 s.vertices hNonzero
  refine ⟨?_, ?_⟩
  · rw [CubeRootPolytopeSimplex.valid, decide_eq_true (s.geometry_of_scaled hGeom), Bool.true_and]
    exact List.all_eq_true.mpr (fun v hv => decide_eq_true (hPieces v hv))
  · rw [hEq]
    exact hSum
/-- Combines the per-simplex checks into list validity and the total cost paired with its determinant list. -/
theorem list_valid_and_upper_eq {d : ℕ} (S : List (CubeRootPolytopeSimplex d)) (D : ℕ)
    (determinants : List ℚ)
    (hGeom : S.all (fun s => decide (s.scaledGeometry D)) = true)
    (hDet : S.map (fun s => scaledProjectedDet s.vertices D) = determinants)
    (hNonzero : determinants.all (fun q => decide (q ≠ 0)) = true) :
    S.all CubeRootPolytopeSimplex.valid = true ∧
    (S.map (·.upper)).sum = (List.zipWith CubeRootPolytopeSimplex.subdivisionUpper S determinants).sum := by
  subst determinants
  have hEach (s : CubeRootPolytopeSimplex d) (hs : s ∈ S) :
      s.valid = true ∧ s.upper = s.subdivisionUpper (scaledProjectedDet s.vertices D) :=
    s.valid_and_upper_eq_of_scaled D
      (of_decide_eq_true (List.all_eq_true.mp hGeom s hs))
      (of_decide_eq_true (List.all_eq_true.mp hNonzero _ (List.mem_map.mpr ⟨s, hs, rfl⟩)))
  constructor
  · exact List.all_eq_true.mpr fun s hs => (hEach s hs).1
  · rw [List.zipWith_map_right, List.zipWith_self]
    exact congrArg List.sum (List.map_congr_left fun s hs => (hEach s hs).2)

end LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootPolytopeSimplexCertificate
/-- Checks that the cutting tree covers the row using its normalized linear constraints. -/
def coverCheck {d : ℕ} (C : CubeRootPolytopeSimplexCertificate d) : Bool :=
  C.tree.check C.simplices (C.constraints.map fun c i => (c.coefficient C.row i : ℚ) - (c.rhsUnits C.row : ℚ)/200)
/-- Assembles the separately checked simplices, covering tree and cost bound into a valid polytope certificate. -/
theorem valid_of_shards {d : ℕ} {C : CubeRootPolytopeSimplexCertificate d}
    (hGeometry : C.simplices.all CubeRootPolytopeSimplex.valid = true)
    (hCover : C.coverCheck = true)
    (hBudget : |(C.row.coefficient : ℚ)| * (C.simplices.map (·.upper)).sum ≤ (C.row.directUnits : ℚ)/10^12) :
    C.valid = true := by
  change (C.simplices.all CubeRootPolytopeSimplex.valid && C.coverCheck &&
    decide (|(C.row.coefficient : ℚ)| * (C.simplices.map (·.upper)).sum ≤ (C.row.directUnits : ℚ)/10^12)) = true
  simp only [hGeometry, hCover, decide_eq_true hBudget, Bool.and_self]

end LeanGoldbach.CubeRootPolytopeSimplexCertificate
