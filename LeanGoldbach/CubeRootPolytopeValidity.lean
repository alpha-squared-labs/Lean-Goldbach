/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex

/-! Check polytope quadrature using the checked vertex inverse and the
determinant relation for midpoint subdivisions. Pivoted rational elimination
computes the determinant of each original simplex. -/

open Finset Matrix

namespace LeanGoldbach
/-- Schur complement after pivoting at the last diagonal entry. -/
private def schurMinor {n : ℕ} (M : Matrix (Fin (n+1)) (Fin (n+1)) ℚ) : Matrix (Fin n) (Fin n) ℚ :=
  Matrix.of fun i j =>
    M i.castSucc j.castSucc - M i.castSucc (Fin.last n) / M (Fin.last n) (Fin.last n) * M (Fin.last n) j.castSucc
/-- Multiplying the Schur-complement determinant by the last pivot recovers the matrix determinant. -/
private theorem schurMinor_det {n : ℕ} (M : Matrix (Fin (n+1)) (Fin (n+1)) ℚ)
    (h : M (Fin.last n) (Fin.last n) ≠ 0) :
    M (Fin.last n) (Fin.last n) * (schurMinor M).det = M.det := by
  let e (i : Fin (n+1)) : ℚ := if i = Fin.last n then 1 else 0
  let u (i : Fin (n+1)) : ℚ := if i = Fin.last n then 0 else -(M i (Fin.last n) / M (Fin.last n) (Fin.last n))
  let Q := 1 + vecMulVec u e
  let N := Q * M
  have hQ : Q.det = 1 := by
    dsimp only [Q]
    rw [vecMulVec_eq Unit, det_one_add_replicateCol_mul_replicateRow]
    simp only [dotProduct, e, ite_mul, one_mul, zero_mul, sum_ite_eq', mem_univ, ite_true]
    simp [u]
  have hN (i j : Fin (n+1)) : N i j = M i j + u i * M (Fin.last n) j := by
    simp [N, Q, Matrix.add_mul, Matrix.vecMulVec_mul, Matrix.vecMulVec_apply, Matrix.vecMul,
      dotProduct, e, ite_mul]
  have hDetN : N.det = M.det := by simp [N, Matrix.det_mul, hQ]
  have hMinor : N.submatrix (Fin.last n).succAbove (Fin.last n).succAbove = schurMinor M := by
    ext i j
    simp [hN, u, schurMinor, Fin.castSucc_ne_last, sub_eq_add_neg]
  have hColumn (i : Fin (n+1)) (hi : i ≠ Fin.last n) : N i (Fin.last n) = 0 := by
    rw [hN]
    simp [u, hi, div_mul_cancel₀ _ h]
  have hEven : (-1 : ℚ) ^ ((Fin.last n : ℕ) + (Fin.last n : ℕ)) = 1 := by
    simp only [Fin.val_last]
    rw [← two_mul, pow_mul]
    norm_num
  rw [← hDetN, Matrix.det_succ_column N (Fin.last n),
    Finset.sum_eq_single (Fin.last n) (fun i _ hi => by simp [hColumn i hi]) (by simp)]
  rw [hEven, hMinor, hN]
  simp [u]
/-- Computes the rational determinant recursively by pivoting and eliminating the final coordinate. -/
private def gaussianDet : (n : ℕ) → Matrix (Fin n) (Fin n) ℚ → ℚ
  | 0, _ => 1
  | n+1, M =>
    match (List.finRange (n+1)).reverse.find? (fun i => decide (M i (Fin.last n) ≠ 0)) with
    | none => 0
    | some pivot =>
      let S := M.submatrix (Equiv.swap pivot (Fin.last n)) id
      (if pivot = Fin.last n then 1 else -1) *
        (S (Fin.last n) (Fin.last n) * gaussianDet n (schurMinor S))
/-- The Gaussian-elimination computation agrees with the matrix determinant. -/
private theorem gaussianDet_eq (n : ℕ) (M : Matrix (Fin n) (Fin n) ℚ) : gaussianDet n M = M.det := by
  induction n with
  | zero => simp [gaussianDet]
  | succ n ih =>
    rw [gaussianDet]
    split
    next hNone =>
      symm
      apply Matrix.det_eq_zero_of_column_eq_zero (Fin.last n)
      intro i
      simpa using List.find?_eq_none.mp hNone i (by simp)
    next i hSome =>
      let S := M.submatrix (Equiv.swap i (Fin.last n)) id
      have hi : M i (Fin.last n) ≠ 0 := by
        simpa using List.find?_some hSome
      have hS : S (Fin.last n) (Fin.last n) ≠ 0 := by
        simpa [S, Equiv.swap_apply_right] using hi
      change (if i = Fin.last n then 1 else -1) *
        (S (Fin.last n) (Fin.last n) * gaussianDet n (schurMinor S)) = M.det
      rw [ih, schurMinor_det S hS]
      have hs : S.det = (if i = Fin.last n then 1 else -1) * M.det := by
        dsimp [S]
        rw [Matrix.det_permute, Equiv.Perm.sign_swap']
        split_ifs <;> simp
      rw [hs]
      split_ifs <;> ring

end LeanGoldbach

namespace LeanGoldbach.CubeRootPolytopeSimplex
/-- The verified barycentric vertex relations force a nonzero projected determinant. -/
private theorem geometry_det_ne_zero {d : ℕ} (s : CubeRootPolytopeSimplex d) (h : s.geometry) :
    cubeRootProjectedVertexDet s.vertices ≠ 0 := by
  let V : Matrix (Fin (d+1)) (Fin (d+1)) ℚ := of fun i j => s.vertices j i
  let B : Matrix (Fin (d+1)) (Fin (d+1)) ℚ := of s.barycentric
  have hVB : V * B = 1 := by
    ext i j
    simpa only [Matrix.mul_apply, V, B, Matrix.of_apply, Matrix.one_apply, mul_comm] using h.2.2 j i
  have hBV : B * V = 1 := mul_eq_one_comm.mp hVB
  let M := cubeRootVertexMatrix (fun j (i : Fin d) => s.vertices j i.castSucc)
  let N : Matrix (Fin d) (Fin d) ℚ := of fun i j =>
    s.barycentric i.castSucc j.castSucc - s.barycentric i.castSucc (Fin.last d)
  have hMass (j : Fin d) :
      (∑ i : Fin d, (s.vertices j.castSucc i.castSucc - s.vertices (Fin.last d) i.castSucc)) =
        -(s.vertices j.castSucc (Fin.last d) - s.vertices (Fin.last d) (Fin.last d)) := by
    have hDiff : (∑ i, (s.vertices j.castSucc i - s.vertices (Fin.last d) i)) = 0 := by
      rw [sum_sub_distrib, h.1, h.1, sub_self]
    rw [Fin.sum_univ_castSucc] at hDiff
    linarith only [hDiff]
  have hNM : N * M = 1 := by
    ext i j
    change (∑ l : Fin d, (s.barycentric i.castSucc l.castSucc - s.barycentric i.castSucc (Fin.last d)) *
      (s.vertices j.castSucc l.castSucc - s.vertices (Fin.last d) l.castSucc)) = _
    calc
      _ = ∑ l, s.barycentric i.castSucc l * (s.vertices j.castSucc l - s.vertices (Fin.last d) l) := by
        simp only [Fin.sum_univ_castSucc, sub_mul, sum_sub_distrib, ← mul_sum, hMass, mul_neg, sub_neg_eq_add]
      _ = (B * V) i.castSucc j.castSucc - (B * V) i.castSucc (Fin.last d) := by
        simp only [Matrix.mul_apply, B, V, Matrix.of_apply, mul_sub, sum_sub_distrib]
      _ = _ := by simp [hBV, Matrix.one_apply, Fin.castSucc_ne_last]
  intro hZero
  change M.det = 0 at hZero
  have hDet := congrArg Matrix.det hNM
  rw [Matrix.det_mul, Matrix.det_one, hZero, mul_zero] at hDet
  exact zero_ne_one hDet

/-- Identifies the projected cell-simplex determinant with the common vertex determinant. -/
private theorem projectedDet_eq {d : ℕ} (v : Fin (d+1) → Fin (d+1) → ℚ) :
    CubeRootCellSimplex.projectedDet v = cubeRootProjectedVertexDet v := by
  let M := cubeRootVertexMatrix (fun j (i : Fin d) => v j i.castSucc)
  change BirdDet.birdDet d (.ofFn fun i : Fin (d*d) => M i.divNat i.modNat) = M.det
  rw [← BirdDet.det_eq_birdDet _ Array.size_ofFn, Matrix.ofArray_ofFn]
/-- Recursively adds the vertex integration costs of the two midpoint children at each split. -/
private def splitCost {d : ℕ} (edge : ℕ → Fin (d+1) × Fin (d+1)) :
    ℕ → ℕ → ℚ → (Fin (d+1) → Fin (d+1) → ℚ) → ℚ
  | 0, _, D, v => |D| * (∑ j, ∏ i, (v j i)⁻¹) / ((d+1).factorial : ℚ)
  | depth+1, n, D, v =>
    let (a,b) := edge n
    let childDet := if a = b then D else D/2
    splitCost edge depth (2*n+1) childDet (cubeRootMidpointReplace v a b) +
      splitCost edge depth (2*n+2) childDet (cubeRootMidpointReplace v b a)
/-- A nontrivial midpoint replacement halves the determinant while a repeated vertex leaves it unchanged. -/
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
/-- Harmonic integration cost obtained from the determinant and reciprocal products at the vertices. -/
private def vertexCost {d : ℕ} (v : Fin (d+1) → Fin (d+1) → ℚ) : ℚ :=
  |CubeRootCellSimplex.projectedDet v| * (∑ j, ∏ i, (v j i)⁻¹) / ((d+1).factorial : ℚ)
/-- The recursive determinant budget is the sum of the vertex costs of the nondegenerate pieces. -/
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
/-- Initializes the midpoint budget with the determinant obtained by Gaussian elimination. -/
private def midpointUpper {d : ℕ} (s : CubeRootPolytopeSimplex d) : ℚ :=
  splitCost (fun n => s.edges[n]?.getD (0,0)) s.depth 0
    (gaussianDet d (cubeRootVertexMatrix fun j (i : Fin d) => s.vertices j i.castSucc)) s.vertices
/-- The checked rational geometry gives simplex validity and identifies its budget with the midpoint computation. -/
private theorem geometry_valid_and_upper {d : ℕ} (s : CubeRootPolytopeSimplex d) (h : s.geometry) :
    s.valid = true ∧ s.upper = s.midpointUpper := by
  have hn : CubeRootCellSimplex.projectedDet s.vertices ≠ 0 := by
    rw [projectedDet_eq]
    exact s.geometry_det_ne_zero h
  obtain ⟨hPieces, hSum⟩ := splitCost_spec (fun n => s.edges[n]?.getD (0,0)) s.depth 0 s.vertices hn
  refine ⟨?_, ?_⟩
  · rw [CubeRootPolytopeSimplex.valid, decide_eq_true h, Bool.true_and]
    exact List.all_eq_true.mpr (fun v hv => decide_eq_true (hPieces v hv))
  · unfold midpointUpper
    rw [gaussianDet_eq]
    change s.upper = splitCost (fun n => s.edges[n]?.getD (0,0)) s.depth 0
      (cubeRootProjectedVertexDet s.vertices) s.vertices
    rw [← projectedDet_eq]
    exact hSum

end LeanGoldbach.CubeRootPolytopeSimplex

namespace LeanGoldbach.CubeRootPolytopeSimplexCertificate

variable {d : ℕ}

/-- Verify the cover and direct budget using the simplex inverse and midpoint determinants. -/
def check (C : CubeRootPolytopeSimplexCertificate d) : Bool :=
  C.simplices.all (fun s => decide s.geometry) &&
    C.tree.check C.simplices (C.constraints.map fun c i => (c.coefficient C.row i : ℚ) - (c.rhsUnits C.row : ℚ)/200) &&
    decide (|(C.row.coefficient : ℚ)| * (C.simplices.map (·.midpointUpper)).sum ≤ (C.row.directUnits : ℚ)/10^12)
/-- The numerical simplex and cover checks establish validity of the polytope certificate. -/
theorem valid_of_check {C : CubeRootPolytopeSimplexCertificate d} (h : C.check = true) : C.valid = true := by
  simp only [check, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at h
  have hSimplex (s) (hs : s ∈ C.simplices) := s.geometry_valid_and_upper (h.1.1 s hs)
  have hUpper : C.simplices.map CubeRootPolytopeSimplex.upper =
    C.simplices.map CubeRootPolytopeSimplex.midpointUpper :=
    List.map_congr_left fun s hs => (hSimplex s hs).2
  simp only [valid, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq, hUpper]
  exact ⟨⟨fun s hs => (hSimplex s hs).1, h.1.2⟩, h.2⟩
/-- Passing all list checks establishes validity of every polytope certificate in the list. -/
theorem all_valid_of_check {C : List (CubeRootPolytopeSimplexCertificate d)} (h : C.all check = true) :
    C.all valid = true :=
  List.all_eq_true.mpr (fun s hs => s.valid_of_check (List.all_eq_true.mp h s hs))

end LeanGoldbach.CubeRootPolytopeSimplexCertificate
