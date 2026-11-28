/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootTableSimplex
import LeanGoldbach.CubeRootPolytopeSimplex
/-! Lower bounds for products of selected coordinates on certified cells. -/

noncomputable section
open Finset
namespace LeanGoldbach
/-- A lower bound for a product of selected positive coordinates at every vertex holds throughout their convex hull. -/
private theorem vertex_product_le {d : ℕ} (v : Fin (d+1) → Fin (d+1) → ℚ) (J : Finset (Fin (d+1)))
    (hPos : ∀ k i, 0 < v k i) {b : ℚ} (hB : ∀ k, b ≤ ∏ j ∈ J, v k j)
    {a : Fin (d+1) → ℝ} (ha : a ∈ convexHull ℝ (Set.range fun k i => (v k i : ℝ))) :
    (b:ℝ) ≤ ∏ j ∈ J, a j := by
  let V (k i : Fin (d+1)) : ℝ := v k i
  obtain ⟨w,hw,hOne,hVec⟩ := (mem_convexHull_range_iff_weights V a).mp ha
  have hCoord (i) : ∑ k, w k * V k i = a i := by
    simpa only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul] using congrFun hVec i
  have hv (k i) : 0 < V k i := Rat.cast_pos.mpr (hPos k i)
  have haPos (i) : 0 < a i := by
    rw [← hCoord]
    obtain ⟨k,hk⟩ : ∃ k, 0 < w k := by
      by_contra! h
      have := sum_nonpos (s := univ) (fun k _ => h k)
      linarith only [this,hOne]
    exact sum_pos' (fun k _ => mul_nonneg (hw k) (hv k i).le) ⟨k,mem_univ _,mul_pos hk (hv k i)⟩
  by_cases hb : 0 < (b:ℝ)
  swap
  · exact (le_of_not_gt hb).trans (prod_nonneg fun j _ => (haPos j).le)
  have hJ (i : Fin (d+1)) : (∑ k, w k * Real.log (V k i)) ≤ Real.log (a i) := by
    have h := strictConcaveOn_log_Ioi.concaveOn.le_map_sum (t := univ) (w := w) (p := fun k => V k i)
      (fun k _ => hw k) hOne (fun k _ => hv k i)
    simpa only [smul_eq_mul, hCoord] using h
  have hMin (k) : Real.log b ≤ ∑ j ∈ J, Real.log (V k j) := by
    have h' : (b:ℝ) ≤ ∏ j ∈ J, V k j := by unfold V; exact_mod_cast hB k
    simpa only [Real.log_prod (fun j _ => (hv k j).ne')] using Real.log_le_log hb h'
  have h : Real.log b ≤ Real.log (∏ j ∈ J, a j) := calc
    _ = ∑ k, w k * Real.log b := by rw [← sum_mul,hOne,one_mul]
    _ ≤ ∑ k, w k * ∑ j ∈ J, Real.log (V k j) := sum_le_sum fun k _ => mul_le_mul_of_nonneg_left (hMin k) (hw k)
    _ = ∑ j ∈ J, ∑ k, w k * Real.log (V k j) := by simp_rw [mul_sum]; exact sum_comm
    _ ≤ ∑ j ∈ J, Real.log (a j) := sum_le_sum fun j _ => hJ j
    _ = _ := (Real.log_prod fun j _ => (haPos j).ne').symm
  exact (Real.log_le_log_iff hb (prod_pos fun j _ => haPos j)).mp h

/-- Both kinds of direct certificate provide vertices for the product lower bound. -/
inductive CubeRootCellVertexSource (d : ℕ)
  | simplex (s : CubeRootTableSimplex d)
  | polytope (s : CubeRootPolytopeSimplexCertificate d)

namespace CubeRootCellVertexSource

variable {d : ℕ}
/-- The table row to which the simplex or polytope vertex certificate belongs. -/
def row : CubeRootCellVertexSource d → CubeRoot31MarkRow
  | .simplex s => s.row
  | .polytope s => s.row
/-- Runs the validity check supplied by the simplex or polytope certificate. -/
def valid : CubeRootCellVertexSource d → Bool
  | .simplex s => s.valid
  | .polytope s => s.valid
/-- Checks a proposed coordinate-product floor at every vertex of every simplex in the certificate. -/
def checkFloor (C : CubeRootCellVertexSource d) (J : Finset (Fin (d+1))) (b : ℚ) : Bool :=
  let test (v : Fin (d+1) → Fin (d+1) → ℚ) := (List.finRange (d+1)).all (fun k => decide (b ≤ ∏ i ∈ J, v k i))
  match C with
  | .simplex s => test s.simplex.vertices
  | .polytope s => s.simplices.all (fun t => test t.vertices)
/-- Transfers the checked vertex-product floor to all points of the closed row cell. -/
theorem product_le_of_check (C : CubeRootCellVertexSource d) (J : Finset (Fin (d+1))) (b : ℚ)
    (hValid : C.valid = true) (hCheck : C.checkFloor J b = true) (p : CubeRootParameters .saving31Over200)
    {θ : Fin (d+1) → ℝ} (hθ : θ ∈ C.row.cell d p 0) : (b:ℝ) ≤ ∏ j ∈ J, θ j := by
  cases C with
  | simplex s =>
    have hh : s.simplex.checkHull s.row := of_decide_eq_true (Bool.and_eq_true_iff.mp hValid).1
    apply vertex_product_le s.simplex.vertices J hh.2.1 _ (s.simplex.cell_subset_hull s.row hh p hθ)
    exact fun k => of_decide_eq_true (List.all_eq_true.mp hCheck k (List.mem_finRange k))
  | polytope C =>
    change C.valid = true at hValid
    change θ ∈ C.row.cell d p 0 at hθ
    simp only [CubeRootPolytopeSimplexCertificate.valid, Bool.and_eq_true, List.all_eq_true] at hValid
    have hRegion := C.row.cell_subset d p 0 hθ
    have hCover := C.tree.check_cover C.simplices hValid.1.1 _ hValid.1.2
      (fun i => (by linarith only [p.width_bounds.1] : 0 ≤ p.width).trans (hRegion.1 i).1) hRegion.2.2.1
    obtain ⟨S,hS,h⟩ := hCover (by
      intro f hf
      obtain ⟨c,_,rfl⟩ := List.mem_map.mp hf
      simp only [CubeRootCellForm.evaluate,Rat.cast_sub,Rat.cast_intCast,Rat.cast_div,Rat.cast_ofNat,
        sub_mul,sum_sub_distrib,← mul_sum,hRegion.2.2.1,mul_one]
      exact sub_nonpos.mpr (c.holds C.row p hθ))
    apply vertex_product_le S.vertices J (S.valid_geometry (hValid.1.1 S hS)).2.1 _ h
    exact fun k => of_decide_eq_true (List.all_eq_true.mp (List.all_eq_true.mp hCheck S hS) k (List.mem_finRange k))

/-- A product certificate for an explicit enumeration of distinct labels. -/
def checkLabels (C : CubeRootCellVertexSource d) {n : ℕ} (label : Fin n → Fin (d+1)) (b : ℚ) : Bool :=
  decide (Function.Injective label) && C.checkFloor (univ.image label) b
/-- Transfers the vertex-product floor to a product indexed by an injective list of coordinate labels. -/
theorem product_le_of_checkLabels (C : CubeRootCellVertexSource d) (hValid : C.valid = true)
    {n : ℕ} (label : Fin n → Fin (d+1)) (b : ℚ) (hc : C.checkLabels label b = true)
    (p : CubeRootParameters .saving31Over200) {θ : Fin (d+1) → ℝ} (hθ : θ ∈ C.row.cell d p 0) :
    (b : ℝ) ≤ ∏ i, θ (label i) := by
  obtain ⟨hInj,hCheck⟩ := Bool.and_eq_true_iff.mp hc
  have h := C.product_le_of_check _ _ hValid hCheck p hθ
  have hin : Function.Injective label := of_decide_eq_true hInj
  rwa [prod_image hin.injOn] at h

end CubeRootCellVertexSource
end LeanGoldbach
