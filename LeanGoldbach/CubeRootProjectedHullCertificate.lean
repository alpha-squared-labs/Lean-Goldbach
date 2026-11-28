/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPolytopeSimplex
import LeanGoldbach.CubeRootProjectedSimplexMass
import LeanGoldbach.CubeRootMarkedBoxCertificate

/-! Cover the actual mark projection by rational simplices. The extra
coordinate of each vertex is its residual mass and does not enter the
harmonic weight of the projection. -/

noncomputable section
open Finset MeasureTheory
namespace LeanGoldbach
/-- Facet inequality in projected coordinates together with its certificate on the original cell. -/
structure CubeRootProjectionFacet (d m : ℕ) where
  form : Fin (m+1) → ℚ
  dual : CubeRootCellDual d

namespace CubeRootProjectionFacet

variable {d m : ℕ} (s : CubeRootProjectionFacet d m) (label : Fin m → Fin (d+1))
/-- Pulls a facet back through the labelled projection and the dependent last coordinate. -/
def pullback (j : Fin (d+1)) : ℚ :=
  s.form (Fin.last m) + ∑ i, if label i = j then s.form i.castSucc - s.form (Fin.last m) else 0
/-- Checks the pulled-back linear form against the row dual with nonpositive upper bound. -/
def valid (r : CubeRoot31MarkRow) : Bool :=
  s.dual.check r (s.pullback label) && decide (s.dual.bound r ≤ 0)
/-- The checked facet holds on the lifted marked projection of each point in the row. -/
theorem holds {r : CubeRoot31MarkRow} (h : s.valid label r = true)
    (p : CubeRootParameters .saving31Over200) {θ : Fin (d+1) → ℝ} (hθ : θ ∈ r.cell d p 0) :
    CubeRootCellForm.evaluate s.form (cubeRootSimplexLift 1 (fun i => θ (label i))) ≤ 0 := by
  obtain ⟨hc, hb⟩ := Bool.and_eq_true_iff.mp h
  have hBound := (s.dual.sound r _ hc p hθ).trans (Rat.cast_nonpos.mpr (of_decide_eq_true hb))
  have hSum := (r.cell_subset d p 0 hθ).2.2.1
  have he : ∑ j, ((s.pullback label j : ℚ) : ℝ) * θ j =
      CubeRootCellForm.evaluate s.form (cubeRootSimplexLift 1 (fun i => θ (label i))) := by
    unfold pullback CubeRootCellForm.evaluate
    push_cast
    simp only [add_mul, Finset.sum_mul, Finset.sum_add_distrib, ← Finset.mul_sum, hSum, mul_one]
    rw [Finset.sum_comm]
    simp only [apply_ite (fun z : ℚ => (z : ℝ)), Rat.cast_sub, Rat.cast_zero, ite_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ, ite_true]
    rw [Fin.sum_univ_castSucc]
    simp only [cubeRootSimplexLift, Fin.snoc_last, Fin.snoc_castSucc, sub_mul, Finset.sum_sub_distrib,
      ← Finset.mul_sum]
    ring
  exact he ▸ hBound

end CubeRootProjectionFacet
/-- Marked labels, facet inequalities, covering cut tree and simplices for the projected hull of one row. -/
structure CubeRootProjectedHullCertificate (d : ℕ) where
  row : CubeRoot31MarkRow
  label : Fin (row.marks (d+1)).card → Fin (d+1)
  facets : List (CubeRootProjectionFacet d (row.marks (d+1)).card)
  simplices : List (CubeRootPolytopeSimplex (row.marks (d+1)).card)
  tree : CubeRootPolytopeCutTree (row.marks (d+1)).card

namespace CubeRootProjectedHullCertificate

variable {d : ℕ} (s : CubeRootProjectedHullCertificate d)
/-- Projected simplices obtained from every leaf of the prescribed midpoint subdivision. -/
private def simplexLeaves {m : ℕ} (v : CubeRootPolytopeSimplex m) : List (CubeRootProjectionVertices m) :=
  (cubeRootSimplexSubdivision (fun n => v.edges[n]?.getD (0,0)) v.depth 0 v.vertices).map
    (fun u j (i : Fin m) => u j i.castSucc)
/-- Total rational harmonic budget summed over the projected simplex leaves. -/
def massCap : ℚ := ((s.simplices.flatMap simplexLeaves).map (·.upper)).sum
/-- Checks mark labels, pulled-back facets, simplex validity and coverage of the projected hull. -/
def valid : Bool :=
  decide (∀ i, s.label i ∈ s.row.marks (d+1)) &&
  decide (∀ i j, i < j → s.label i < s.label j) &&
  s.facets.all (fun f => f.valid s.label s.row) && s.simplices.all (·.valid) &&
  s.tree.check s.simplices (s.facets.map (·.form)) &&
  (s.simplices.flatMap simplexLeaves).all (fun v => decide v.valid)
/-- The verified hull budget bounds the harmonic integral on the actual marked projection. -/
theorem projection_harmonic_le (h : s.valid = true) (p : CubeRootParameters .saving31Over200) :
    (∫ a in cubeRootMarkProjection (s.row.marks (d+1)) '' s.row.cell d p 0, ∏ j, (a j)⁻¹) ≤ (s.massCap : ℝ) := by
  simp only [valid, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true] at h
  obtain ⟨⟨⟨⟨⟨hMem, hMono⟩, hFacets⟩, hS⟩, hTree⟩, hLeaves⟩ := h
  have hLabel := Finset.orderEmbOfFin_unique rfl hMem (show StrictMono s.label from hMono)
  let I := s.row.marks (d+1)
  apply cubeRootProjection_harmonic_le_simplexCover _
    ((s.row.cell_compact d p 0).image (continuous_pi (fun j => continuous_apply (I.orderEmbOfFin rfl j))))
    _ hLeaves
  rintro _ ⟨θ,hθ,rfl⟩
  let a := cubeRootMarkProjection I θ
  let z := cubeRootSimplexLift 1 a
  have hR := s.row.cell_subset d p 0 hθ
  have hn (i) : 0 ≤ θ i := (by linarith only [p.width_bounds.1] : 0 ≤ p.width).trans (hR.1 i).1
  have hPos (j : Fin (I.card+1)) : 0 ≤ z j := by
    refine Fin.lastCases ?_ (fun i => ?_) j
    · simp only [z,a,cubeRootSimplexLift,Fin.snoc_last,cubeRootMarkProjection_sum,sub_nonneg]
      exact (sum_le_sum_of_subset_of_nonneg (subset_univ I) (fun j _ _ => hn j)).trans_eq hR.2.2.1
    · simp only [z,a,cubeRootSimplexLift,Fin.snoc_castSucc,cubeRootMarkProjection, Function.comp_apply]
      exact hn _
  have hRows : ∀ f ∈ s.facets.map (·.form), CubeRootCellForm.evaluate f z ≤ 0 := by
    intro f h
    obtain ⟨F,hF,rfl⟩ := List.mem_map.mp h
    have hh := F.holds s.label (hFacets F hF) p hθ
    rw [hLabel] at hh
    exact hh
  obtain ⟨v,hv,hz⟩ := s.tree.check_cover s.simplices hS _ hTree hPos (cubeRootSimplexLift_sum 1 a) hRows
  obtain ⟨u,hu,huZ⟩ := cubeRootSubdivision_covers (fun n => v.edges[n]?.getD (0,0)) v.depth 0 v.vertices hz
  refine ⟨fun j (i : Fin I.card) => u j i.castSucc, List.mem_flatMap.mpr ⟨v,hv,List.mem_map.mpr ⟨u,hu,rfl⟩⟩, ?_⟩
  have hh := Set.mem_image_of_mem cubeRootSimplexProjection huZ
  rw [cubeRootSimplexProjection_convexHull] at hh
  have hProject : cubeRootSimplexProjection z = a := by
    funext i
    simp [z, cubeRootSimplexProjection, cubeRootSimplexLift]
  rw [hProject] at hh
  exact hh

end CubeRootProjectedHullCertificate
end LeanGoldbach
