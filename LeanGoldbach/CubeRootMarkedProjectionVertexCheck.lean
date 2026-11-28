/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootMarkedProjectionCertificate
import LeanGoldbach.CubeRootVertexProduct

/-! Verify the vertex products used at the shell leaves of a marked projection. -/

noncomputable section

open Finset MeasureTheory

namespace LeanGoldbach.CubeRootMarkedProjectionCertificate

/-- Checking bounded blocks suffices to check the full certificate list. -/
theorem all_eq_true_of_blocks {α : Type*} {rows : List α} {check : α → Bool} {size count : ℕ}
    (hSize : 0 < size) (hLen : rows.length ≤ size * count)
    (hBlocks : ∀ i : Fin count, ((rows.drop (size * i.val)).take size).all check = true) :
    rows.all check = true := by
  apply List.all_eq_true.mpr
  intro row hRow
  obtain ⟨i, rfl⟩ := List.mem_iff_get.mp hRow
  have hi : i.val / size < count := (Nat.div_lt_iff_lt_mul hSize).mpr
    (by simpa only [Nat.mul_comm] using i.isLt.trans_le hLen)
  let j : Fin count := ⟨i.val / size, hi⟩
  have hEntry : ((rows.drop (size * j.val)).take size)[i.val % size]? = some (rows.get i) := by
    rw [List.getElem?_take_of_lt (Nat.mod_lt _ hSize), List.getElem?_drop]
    change rows[size * (i.val / size) + i.val % size]? = some (rows.get i)
    rw [Nat.div_add_mod]
    exact List.getElem?_eq_getElem i.isLt
  exact List.all_eq_true.mp (hBlocks j) _ (List.mem_of_getElem? hEntry)

variable {d : ℕ} (s : CubeRootMarkedProjectionCertificate d)
/-- Looks up the optional simplex or polytope supplying the vertices for the marked projection. -/
private def vertexSource (simplices : List (CubeRootTableSimplex d))
    (polytopes : List (CubeRootPolytopeSimplexCertificate d)) : Option (CubeRootCellVertexSource d) :=
  match s.vertexIndex with
  | none => none
  | some (.simplex i) => simplices[i]?.map .simplex
  | some (.polytope i) => polytopes[i]?.map .polytope
/-- Checks a labelled product bound at the vertices of the supplied simplex or polytope and returns false when no source is supplied. -/
private def productCheck (C : Option (CubeRootCellVertexSource d)) : CubeRootProjectionCertificate.ProductCheck d :=
  fun labels P => match C with
    | none => false
    | some c => c.checkLabels labels P
/-- Checks the vertex source against the row and validates the required products for its projection. -/
def productsValid (simplices : List (CubeRootTableSimplex d))
    (polytopes : List (CubeRootPolytopeSimplexCertificate d)) : Bool :=
  let C := s.vertexSource simplices polytopes
  (C.map (fun c => decide (c.row = s.row))).getD s.vertexIndex.isNone &&
    s.projection.checkProducts (productCheck C) s.labels
/-- A vertex source selected from the verified tables is valid. -/
private theorem vertexSource_valid {simplices : List (CubeRootTableSimplex d)}
    {polytopes : List (CubeRootPolytopeSimplexCertificate d)}
    (hS : simplices.all CubeRootTableSimplex.valid = true)
    (hP : polytopes.all CubeRootPolytopeSimplexCertificate.valid = true)
    {C : CubeRootCellVertexSource d} (h : s.vertexSource simplices polytopes = some C) : C.valid = true := by
  cases hIndex : s.vertexIndex with
  | none => simp [vertexSource, hIndex] at h
  | some index =>
    cases index with
    | simplex i =>
      cases hElem : simplices[i]? with
      | none => simp [vertexSource, hIndex, hElem] at h
      | some T =>
        have hEq : CubeRootCellVertexSource.simplex T = C := by simpa [vertexSource, hIndex, hElem] using h
        subst C
        exact List.all_eq_true.mp hS T (List.mem_of_getElem? hElem)
    | polytope i =>
      cases hElem : polytopes[i]? with
      | none => simp [vertexSource, hIndex, hElem] at h
      | some T =>
        have hEq : CubeRootCellVertexSource.polytope T = C := by simpa [vertexSource, hIndex, hElem] using h
        subst C
        exact List.all_eq_true.mp hP T (List.mem_of_getElem? hElem)
/-- Verified vertex products give the harmonic mass bound for the marked projection. -/
theorem projection_harmonic_le_of_vertices (h : s.valid = true) (p : CubeRootParameters .saving31Over200)
    {simplices : List (CubeRootTableSimplex d)} {polytopes : List (CubeRootPolytopeSimplexCertificate d)}
    (hS : simplices.all CubeRootTableSimplex.valid = true) (hP : polytopes.all CubeRootPolytopeSimplexCertificate.valid = true)
    (hProducts : s.productsValid simplices polytopes = true) :
    (∫ a in cubeRootMarkProjection (s.row.marks (d+1)) '' s.row.cell d p 0, ∏ i, (a i)⁻¹) ≤ (s.massCap : ℝ) := by
  have hChecks := Bool.and_eq_true_iff.mp hProducts
  refine s.projection_harmonic_le h p (productCheck (s.vertexSource simplices polytopes)) ?_ hChecks.2
  intro n labels P hCheck θ hθ
  cases hC : s.vertexSource simplices polytopes with
  | none => simp [productCheck, hC] at hCheck
  | some C =>
    have hRow : C.row = s.row := by
      simpa only [hC, Option.map_some, Option.getD_some, decide_eq_true_eq] using hChecks.1
    exact C.product_le_of_checkLabels (s.vertexSource_valid hS hP hC) labels P
      (by simpa only [productCheck, hC] using hCheck) p (by simpa only [hRow] using hθ)

end LeanGoldbach.CubeRootMarkedProjectionCertificate
