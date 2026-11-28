/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootCellLinearBounds
import LeanGoldbach.CubeRootMidpointDeterminant
import Mathlib.LinearAlgebra.Matrix.Determinant.Bird.Correctness

/-! Turning rational facets and simplex vertices into direct-density bounds
for an actual ordered table cell. -/

noncomputable section

open Finset MeasureTheory

namespace LeanGoldbach

/-- Candidate vertices, facet constraints, rational scales and midpoint subdivision edges.
The hull check verifies normalization, nonnegative scales and coordinate reconstruction. -/
structure CubeRootCellSimplex (d : ℕ) where
  vertices : Fin (d+1) → Fin (d+1) → ℚ
  facets : Fin (d+1) → CubeRootCellConstraint d
  scales : Fin (d+1) → ℚ
  edges : List (Fin (d+1) × Fin (d+1))

namespace CubeRootCellSimplex

variable {d : ℕ}
/-- Barycentric coefficient obtained from the slack in the facet inequality and its scale. -/
def dual (s : CubeRootCellSimplex d) (r : CubeRoot31MarkRow) (v j : Fin (d+1)) : ℚ :=
  let c := s.facets v
  s.scales v * ((c.rhsUnits r : ℚ) / 200 - c.coefficient r j)
/-- Check vertex normalization and positivity, nonnegative facet scales and reconstruction of the coordinate vectors. -/
def checkHull (s : CubeRootCellSimplex d) (r : CubeRoot31MarkRow) : Prop :=
  (∀ v, ∑ j, s.vertices v j = 1) ∧ (∀ v j, 0 < s.vertices v j) ∧ (∀ v, 0 ≤ s.scales v) ∧
    ∀ j i, ∑ v, s.dual r v j * s.vertices v i = if i = j then 1 else 0
/-- The rational conditions that certify a simplex hull are decidable. -/
instance (s : CubeRootCellSimplex d) (r : CubeRoot31MarkRow) : Decidable (s.checkHull r) := by
  unfold checkHull
  infer_instance
/-- A passing hull check places every point of the row cell in the real convex hull of the listed vertices. -/
theorem cell_subset_hull (s : CubeRootCellSimplex d) (r : CubeRoot31MarkRow)
    (h : s.checkHull r) (p : CubeRootParameters .saving31Over200) :
    r.cell d p 0 ⊆ convexHull ℝ (Set.range fun v j => (s.vertices v j : ℝ)) := by
  intro θ hθ
  let V (v i : Fin (d+1)) : ℝ := s.vertices v i
  let w (v : Fin (d+1)) := ∑ j, (s.dual r v j : ℝ) * θ j
  have hMass (v) : ∑ j, V v j = 1 := by dsimp [V]; exact_mod_cast h.1 v
  have hθSum := (r.cell_subset d p 0 hθ).2.2.1
  have hW (v) : 0 ≤ w v := by
    let c := s.facets v
    have hLin := c.holds r p hθ
    have hEval : w v = (s.scales v : ℝ) * ((c.rhsUnits r : ℝ) / 200 -
        ∑ j, (c.coefficient r j : ℝ) * θ j) := by
      simp only [w, dual, Rat.cast_mul, Rat.cast_sub, Rat.cast_div, Rat.cast_ofNat, Rat.cast_intCast,
        mul_assoc, sub_mul, sum_sub_distrib, ← mul_sum, hθSum, mul_one, c]
    rw [hEval]
    exact mul_nonneg (by exact_mod_cast h.2.2.1 v) (sub_nonneg.mpr hLin)
  have hInv (j i : Fin (d+1)) : ∑ v, (s.dual r v j : ℝ) * V v i = if i = j then 1 else 0 := by
    have e := congrArg (fun z : ℚ => (z : ℝ)) (h.2.2.2 j i)
    simpa [V, apply_ite] using e
  have hEval (i) : ∑ v, w v * V v i = θ i := by
    simp only [w, sum_mul]
    rw [sum_comm]
    simp_rw [mul_right_comm _ (θ _) (V _ _), ← sum_mul, hInv]
    simp
  have hTotal : ∑ v, w v = 1 := calc
    _ = ∑ v, ∑ i, w v * V v i := by simp only [← mul_sum, hMass, mul_one]
    _ = ∑ i, θ i := by rw [sum_comm]; simp only [hEval]
    _ = _ := hθSum
  apply (mem_convexHull_range_iff_weights V θ).mpr
  exact ⟨w, hW, hTotal, funext fun i => by simpa [Finset.sum_apply, Pi.smul_apply] using hEval i⟩

/-- Bird's division-free determinant on the row-major displacement matrix. -/
private def determinant (k : ℕ) (M : Matrix (Fin k) (Fin k) ℚ) : ℚ :=
  BirdDet.birdDet k (.ofFn fun i : Fin (k*k) => M i.divNat i.modNat)
/-- The executable determinant calculation equals the mathematical matrix determinant. -/
private theorem determinant_eq (k : ℕ) (M : Matrix (Fin k) (Fin k) ℚ) : determinant k M = M.det := by
  unfold determinant
  rw [← BirdDet.det_eq_birdDet _ Array.size_ofFn, Matrix.ofArray_ofFn]
/-- Compute the determinant of the simplex after omitting the last barycentric coordinate. -/
def projectedDet (v : Fin (d+1) → Fin (d+1) → ℚ) : ℚ :=
  determinant d (cubeRootVertexMatrix (fun j (i : Fin d) => v j i.castSucc))
/-- The computed projected determinant agrees with the geometric determinant used in integration. -/
private theorem projectedDet_eq (v : Fin (d+1) → Fin (d+1) → ℚ) : projectedDet v = cubeRootProjectedVertexDet v :=
  determinant_eq _ _

/-- Propagate the determinant through a binary tree of midpoint splits. -/
private def splitCost (edge : ℕ → Fin (d+1) × Fin (d+1)) :
    ℕ → ℕ → ℚ → (Fin (d+1) → Fin (d+1) → ℚ) → ℚ
  | 0, _, D, v => |D| * (∑ j, ∏ i, (v j i)⁻¹) / ((d+1).factorial : ℚ)
  | depth+1, n, D, v =>
    let (a,b) := edge n
    let childDet := if a = b then D else D/2
    splitCost edge depth (2*n+1) childDet (cubeRootMidpointReplace v a b) +
      splitCost edge depth (2*n+2) childDet (cubeRootMidpointReplace v b a)
/-- Replacing a vertex by a midpoint halves the projected determinant when the endpoints are distinct. -/
private theorem midpoint_det (v : Fin (d+1) → Fin (d+1) → ℚ) (a b : Fin (d+1)) :
    cubeRootProjectedVertexDet (cubeRootMidpointReplace v a b) =
      if a = b then cubeRootProjectedVertexDet v else cubeRootProjectedVertexDet v / 2 := by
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
/-- The recursive subdivision preserves nondegeneracy and computes the sum of harmonic upper bounds over its leaves. -/
private theorem splitCost_spec (edge : ℕ → Fin (d+1) × Fin (d+1)) (depth n : ℕ)
    (v : Fin (d+1) → Fin (d+1) → ℚ) (hn : cubeRootProjectedVertexDet v ≠ 0) :
    (∀ w ∈ cubeRootSimplexSubdivision edge depth n v, cubeRootProjectedVertexDet w ≠ 0) ∧
    ((cubeRootSimplexSubdivision edge depth n v).map cubeRootHarmonicVertexUpper).sum =
      splitCost edge depth n (cubeRootProjectedVertexDet v) v := by
  induction depth generalizing n v with
  | zero => simp [cubeRootSimplexSubdivision, splitCost, cubeRootHarmonicVertexUpper, hn]
  | succ depth ih =>
    let a := (edge n).1
    let b := (edge n).2
    let D := if a = b then cubeRootProjectedVertexDet v else cubeRootProjectedVertexDet v / 2
    have hn' : D ≠ 0 := by
      dsimp only [D]
      split_ifs
      · exact hn
      · exact div_ne_zero hn (by norm_num)
    have hL : cubeRootProjectedVertexDet (cubeRootMidpointReplace v a b) = D := midpoint_det v a b
    have hR : cubeRootProjectedVertexDet (cubeRootMidpointReplace v b a) = D := by
      rw [midpoint_det]
      by_cases h : a = b
      · simp only [D, ite_eq_left h, ite_eq_left h.symm]
      · simp only [D, ite_eq_right h, ite_eq_right (Ne.symm h)]
    have left := ih (2*n+1) (cubeRootMidpointReplace v a b) (hL ▸ hn')
    have right := ih (2*n+2) (cubeRootMidpointReplace v b a) (hR ▸ hn')
    rw [hL] at left
    rw [hR] at right
    exact ⟨fun w h => (List.mem_append.mp h).elim (left.1 w) (right.1 w), by
      simpa only [cubeRootSimplexSubdivision, List.map_append, List.sum_append, splitCost] using congrArg₂ (·+·) left.2 right.2⟩
/-- Check nondegeneracy and compare the coefficient-weighted subdivision cost with the row's direct budget. -/
def checkCost (s : CubeRootCellSimplex d) (r : CubeRoot31MarkRow) (depth : ℕ) : Prop :=
  let D := projectedDet s.vertices
  D ≠ 0 ∧ |(r.coefficient : ℚ)| * splitCost (fun n => s.edges[n]?.getD (0,0)) depth 0 D s.vertices ≤
    (r.directUnits : ℚ) / 10^12
/-- The nondegeneracy and rational subdivision budget tests are decidable. -/
instance (s : CubeRootCellSimplex d) (r : CubeRoot31MarkRow) (depth : ℕ) : Decidable (s.checkCost r depth) := by
  unfold checkCost
  infer_instance
/-- A verified simplex gives a harmonic integral bound in the trillionth units of the row budget. -/
theorem harmonic_le_units (s : CubeRootCellSimplex d) (r : CubeRoot31MarkRow) (depth : ℕ)
    (hHull : s.checkHull r) (hCost : s.checkCost r depth) (p : CubeRootParameters .saving31Over200) :
    |(r.coefficient : ℝ)| * (∫ a in cubeRootSimplexProjection '' r.cell d p 0, cubeRootSimplexHarmonic 1 a) ≤
      (r.directUnits : ℝ) / 10^12 := by
  have hMono := cubeRootHarmonicIntegral_le_of_hull_subset (fun v j => (s.vertices v j : ℝ))
    (fun v => by exact_mod_cast hHull.1 v) (fun v j => by exact_mod_cast hHull.2.1 v j) (s.cell_subset_hull r hHull p)
  have hDet : cubeRootProjectedVertexDet s.vertices ≠ 0 := projectedDet_eq s.vertices ▸ hCost.1
  have hTree := splitCost_spec (fun n => s.edges[n]?.getD (0,0)) depth 0 s.vertices hDet
  have hQuad := cubeRootHarmonicIntegral_le_subdivision (fun n => s.edges[n]?.getD (0,0)) depth 0 s.vertices
    hHull.1 hHull.2.1 hTree.1
  have hArithmetic := (Rat.cast_le (K := ℝ)).mpr hCost.2
  rw [projectedDet_eq] at hArithmetic
  rw [hTree.2] at hQuad
  simp only [Rat.cast_mul, Rat.cast_abs, Rat.cast_intCast, Rat.cast_div, Rat.cast_pow, Rat.cast_natCast, Rat.cast_ofNat]
    at hArithmetic
  exact (mul_le_mul_of_nonneg_left (hMono.trans hQuad) (abs_nonneg _)).trans hArithmetic

end CubeRootCellSimplex
end LeanGoldbach
