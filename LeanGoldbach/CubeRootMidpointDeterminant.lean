/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootVertexQuadrature
import Mathlib.LinearAlgebra.Matrix.SchurComplement

/-! A midpoint edge split halves the oriented determinant of each child. -/

open Finset Matrix

namespace LeanGoldbach
/-- Free barycentric coordinates of a simplex vertex, with zero representing the last vertex. -/
private def baryUnit {k : ℕ} (a : Fin (k+1)) (i : Fin k) : ℚ :=
  if i.castSucc = a then 1 else 0
/-- Evaluation on a barycentric vertex recovers its difference from the value at the last vertex. -/
private theorem baryUnit_eval {k : ℕ} (a : Fin (k+1)) (f : Fin (k+1) → ℚ) :
    ∑ i : Fin k, (f i.castSucc - f (Fin.last k)) * baryUnit a i = f a - f (Fin.last k) := by
  refine Fin.lastCases ?_ (fun j => ?_) a
  · simp [baryUnit, Fin.castSucc_ne_last]
  · simp [baryUnit, mul_ite]
/-- The sum of free coordinates distinguishes the last vertex from the other vertices. -/
private theorem baryUnit_sum {k : ℕ} (a : Fin (k+1)) :
    ∑ i, baryUnit a i = if a = Fin.last k then 0 else 1 := by
  refine Fin.lastCases ?_ (fun j => ?_) a <;> simp [baryUnit, Fin.castSucc_ne_last]
/-- The rank-one direction for moving a vertex to an edge midpoint has barycentric dot product minus one half. -/
private theorem baryUnit_dot {k : ℕ} (a b : Fin (k+1)) (h : a ≠ b) :
    (fun i => baryUnit a i - if a = Fin.last k then 1 else 0) ⬝ᵥ
      (fun i => (baryUnit b i - baryUnit a i) / 2) = -1/2 := by
  by_cases ha : a = Fin.last k
  · subst a
    have hb : b ≠ Fin.last k := Ne.symm h
    simp only [dotProduct, baryUnit, Fin.castSucc_ne_last, ite_false, ite_true, zero_sub, sub_zero,
      neg_one_mul, sum_neg_distrib, ← sum_div]
    change -((∑ i, baryUnit b i) / 2) = -1/2
    rw [baryUnit_sum, ite_eq_right hb]
    norm_num
  · obtain ⟨j, rfl⟩ := Fin.eq_castSucc_of_ne_last ha
    simp only [dotProduct, baryUnit, Fin.castSucc_ne_last, ite_false, sub_zero, Fin.castSucc_inj, ite_mul,
      one_mul, zero_mul, sum_ite_eq', mem_univ, ite_true, ite_eq_right h]
    norm_num

/-- Changing vertex a to the midpoint of distinct endpoints a and b multiplies
the free-coordinate determinant by one half, including when a is the base vertex. -/
theorem cubeRootProjectedVertexDet_midpoint {k : ℕ} (v : Fin (k+1) → Fin (k+1) → ℚ)
    (a b : Fin (k+1)) (hab : a ≠ b) :
    cubeRootProjectedVertexDet (cubeRootMidpointReplace v a b) = cubeRootProjectedVertexDet v / 2 := by
  let M := cubeRootVertexMatrix (fun j (i : Fin k) => v j i.castSucc)
  let u (j : Fin k) := (baryUnit b j - baryUnit a j)/2
  let z (j : Fin k) := baryUnit a j - if a = Fin.last k then 1 else 0
  have hMv (i : Fin k) : (M *ᵥ u) i = (v b i.castSucc - v a i.castSucc)/2 := by
    change (∑ j, (v j.castSucc i.castSucc - v (Fin.last k) i.castSucc) * ((baryUnit b j - baryUnit a j)/2)) = _
    simp_rw [← mul_div_assoc, mul_sub]
    rw [← sum_div, sum_sub_distrib, baryUnit_eval b (fun j => v j i.castSucc), baryUnit_eval a (fun j => v j i.castSucc)]
    ring
  have hV (j : Fin (k+1)) (i : Fin k) :
      cubeRootMidpointReplace v a b j i.castSucc = v j i.castSucc +
        (v b i.castSucc - v a i.castSucc)/2 * (if j = a then 1 else 0) := by
    by_cases he : j = a
    · subst j
      simp only [cubeRootMidpointReplace, Function.update_self, ite_true, mul_one]
      ring
    · simp [cubeRootMidpointReplace, he]
  have hMatrix : cubeRootVertexMatrix (fun j (i : Fin k) => cubeRootMidpointReplace v a b j i.castSucc) =
      M * (1 + vecMulVec u z) := by
    rw [Matrix.mul_add, Matrix.mul_one, Matrix.mul_vecMulVec]
    ext i j
    change cubeRootMidpointReplace v a b j.castSucc i.castSucc - cubeRootMidpointReplace v a b (Fin.last k) i.castSucc =
      (v j.castSucc i.castSucc - v (Fin.last k) i.castSucc) + (M *ᵥ u) i * z j
    rw [hV, hV, hMv]
    simp only [z, baryUnit, eq_comm (a := a) (b := Fin.last k)]
    ring
  change (cubeRootVertexMatrix _).det = M.det / 2
  rw [hMatrix, Matrix.det_mul, Matrix.vecMulVec_eq Unit, Matrix.det_one_add_replicateCol_mul_replicateRow]
  change M.det * (1 + ((fun i => baryUnit a i - if a = Fin.last k then 1 else 0) ⬝ᵥ
    (fun i => (baryUnit b i - baryUnit a i)/2))) = _
  rw [baryUnit_dot a b hab]
  ring

end LeanGoldbach
