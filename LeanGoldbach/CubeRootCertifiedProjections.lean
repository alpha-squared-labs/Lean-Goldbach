/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootLabelledRowCompensation
import LeanGoldbach.CubeRootLowMarkEstimates
import LeanGoldbach.CubeRootMarkedBoxDensity
import LeanGoldbach.CubeRootBasicCofactorCaps
import LeanGoldbach.CubeRootMarkedBoxBudgets

/-! Smooth weights with the certified compensation budgets for every row of arity five through eighteen. -/

noncomputable section
open Finset
namespace LeanGoldbach

variable {p : CubeRootParameters .saving31Over200}

/-- Arity layers whose actual projection budgets have been checked. -/
def cubeRoot31PaidProjectionArities : Finset ℕ := Icc 5 18
/-- Choose a certified projection neighborhood for an actual row at one of the paid arities. -/
private def certifiedNeighborhood (hCells : CubeRoot31ClosedCellsCover p) (hGap : p.gap ≤ 1/10^30)
    {d : ℕ} {r : CubeRoot31MarkRow} (hk : d+1 ∈ cubeRoot31PaidProjectionArities) (hr : r ∈ cubeRoot31MarkRows (d+1)) :
    CubeRoot31PaidNeighborhood p d r := Classical.choice (by
  obtain ⟨hLo, hHi⟩ := mem_Icc.mp hk
  by_cases hSix : d+1 ≤ 6
  · exact cubeRoot31_lowRow_exists_paidNeighborhood p (mem_Icc.mpr ⟨hLo, hSix⟩) hr hCells hGap
  by_cases hNine : d+1 ≤ 9
  · exact cubeRoot31_labelled_exists_paidNeighborhood (mem_Icc.mpr ⟨by omega, hNine⟩) hr p hCells hGap
      (fun _ hj => cubeRoot31CofactorBucketUnits_le_cap hj)
  obtain ⟨s,rfl,hValid,hBudget⟩ := exists_cubeRootMarkedBoxCertificate_with_budget (mem_Icc.mpr ⟨by omega, hHi⟩) hr
  exact s.exists_paidNeighborhood hValid hBudget (hHi.trans_lt (by decide)) hr p hCells hGap
    (fun _ hj => cubeRoot31CofactorBucketUnits_le_cap hj))
/-- Install the certified projections on the eligible positive rows of a neighborhood family. -/
def CubeRoot31PositiveNeighborhoods.withCertifiedProjections (U : CubeRoot31PositiveNeighborhoods p)
    (hCells : CubeRoot31ClosedCellsCover p) (hGap : p.gap ≤ 1/10^30) : CubeRoot31PositiveNeighborhoods p := fun i =>
  let a := (cubeRoot31SignedRows .positive).get i
  if hk : a.1+1 ∈ cubeRoot31PaidProjectionArities then
    (certifiedNeighborhood hCells hGap hk
      (cubeRoot31SignedRows_mem ((cubeRoot31SignedRows .positive).get_mem i)).2.1).toCubeRoot31ProjectionNeighborhood
  else U i
/-- Bound the marked density of the installed positive projections by their recorded budgets. -/
theorem CubeRoot31PositiveNeighborhoods.certifiedProjections_density (U : CubeRoot31PositiveNeighborhoods p)
    (hCells : CubeRoot31ClosedCellsCover p) (hGap : p.gap ≤ 1/10^30) {η : ℝ} (hη : 0 < η)
    (i : Fin (cubeRoot31SignedRows .positive).length) (hk : ((cubeRoot31SignedRows .positive).get i).1+1 ∈ cubeRoot31PaidProjectionArities)
    (x : Scale) {u : ℝ} (hu : 1 < u) (hScale : |Real.log u / Real.log x.X - 1| ≤ p.gap/8) :
    cubeRootMarkedDensity x p (((U.withCertifiedProjections hCells hGap).rowMarks hη) i).mark u ≤
      (x.damping u * roughProductWindow x u) * ((((cubeRoot31SignedRows .positive).get i).2.compensationUnits : ℝ) / 10^12) := by
  have hs := (cubeRoot31SignedRows .positive).get_mem i
  let V := certifiedNeighborhood hCells hGap hk (cubeRoot31SignedRows_mem hs).2.1
  obtain ⟨w,hSm,hRange,hSupp,_,hMark⟩ := (((U.withCertifiedProjections hCells hGap) i).exists_mark hη hs).choose_spec.1
  change (((U.withCertifiedProjections hCells hGap).rowMarks hη) i).mark = _ at hMark
  rw [hMark]
  apply V.density .positive w hSm hRange _ x hu hScale
  intro a ha
  simpa only [withCertifiedProjections, dite_eq_left hk, V] using (hSupp a ha).1
/-- At each certified projection arity choose a row mark furnishing both coverage and its density bound. -/
theorem cubeRoot31_projectedRow_exists_mark_density (hCells : CubeRoot31ClosedCellsCover p) (hGap : p.gap ≤ 1/10^30)
    {η : ℝ} (hη : 0 < η) {part : RoughLogPart} {d : ℕ} {r : CubeRoot31MarkRow}
    (hs : (d,r) ∈ cubeRoot31SignedRows part) (hk : d+1 ∈ cubeRoot31PaidProjectionArities) :
    ∃ M : CubeRoot31RowMark p hη part d r, ∀ (x : Scale) (u : ℝ), 1 < u →
      |Real.log u / Real.log x.X - 1| ≤ p.gap / 8 → cubeRootMarkedDensity x p M.mark u ≤
        (x.damping u * roughProductWindow x u) * ((r.compensationUnits : ℝ) / 10^12) := by
  obtain ⟨hd,hr,_⟩ := cubeRoot31SignedRows_mem hs
  apply (certifiedNeighborhood hCells hGap hk hr).exists_mark_density hη hs
  intro hz
  have he : d+1 = 4 := (ite_eq_left hz ▸ (cubeRoot31MarkRow_admissible (k := ⟨d+1, hd⟩) hr).2.2).1
  simp only [cubeRoot31PaidProjectionArities, mem_Icc] at hk
  omega

end LeanGoldbach
