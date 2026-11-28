/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootRowBoundaryDensity
import LeanGoldbach.CubeRootHighRowCompensation
import LeanGoldbach.CubeRootCertifiedProjections
import LeanGoldbach.CubeRootQuarticCompensationDensity

/-! Install marks with proved compensation bounds, preserving the other
selected rows and the discrete positive cover. -/

noncomputable section

open Finset

namespace LeanGoldbach

variable {p : CubeRootParameters .saving31Over200} {η : ℝ} {hη : 0 < η} {part : RoughLogPart}
/-- Every row of either sign has at most 26 atoms. -/
private theorem signed_arity_le_26 {d : ℕ} {r : CubeRoot31MarkRow} (hs : (d,r) ∈ cubeRoot31SignedRows part) :
    d+1 ≤ 26 := by
  obtain ⟨hArity, hr, _⟩ := cubeRoot31SignedRows_mem hs
  by_contra! h
  have hx : d+1 = 27 ∨ d+1 = 28 := by omega
  rcases hx with he | he <;> rw [he] at hr <;> simp [cubeRoot31MarkRows] at hr
/-- The compensation mark for a four-atom negative row given by the quartic weight. -/
private def quarticRowMark {d : ℕ} {r : CubeRoot31MarkRow} (hd : d = 3)
    (hr : r ∈ cubeRoot31MarkRows (d+1)) : CubeRoot31RowMark p hη .negative d r := by
  subst d
  exact ⟨cubeRootQuarticMarkWeight p, cubeRootQuarticMarkWeight_nonneg p, .quartic,
    eventually_cubeRoot31_selectedQuarticRow_covers hr p hη⟩
/-- Identifies the weight of the constructed quartic row mark. -/
private theorem quarticRowMark_mark {d : ℕ} {r : CubeRoot31MarkRow} (hd : d = 3)
    (hr : r ∈ cubeRoot31MarkRows (d+1)) : (quarticRowMark (p := p) (hη := hη) hd hr).mark = cubeRootQuarticMarkWeight p := by
  subst d
  rfl
/-- Expresses a mode's mark-density budget in trillionths using its row's compensation units. -/
private theorem row_mark_units (W : CubeRoot31RowMarks p hη part) (i : Fin (cubeRoot31SignedRows part).length) :
    W.side.markDensityBound i = (((cubeRoot31SignedRows part).get i).2.compensationUnits : ℝ) / 10^12 :=
  dite_eq_left i.isLt
/-- Selects negative compensation marks from the quartic and projection certificates at the arities they cover. -/
private def negativePaidMarks (Q : CubeRoot31RowMarks p hη .negative) (hCells : CubeRoot31ClosedCellsCover p)
    (hGap : p.gap ≤ 1/10^30) :
    CubeRoot31RowMarks p hη .negative := fun i =>
  let a := (cubeRoot31SignedRows .negative).get i
  let hs := (cubeRoot31SignedRows .negative).get_mem i
  if h4 : a.1 = 3 then quarticRowMark h4 (cubeRoot31SignedRows_mem hs).2.1
  else if hk : a.1+1 ∈ Icc 19 25 then (cubeRoot31_highRow_exists_mark_density p hη hCells hs hk).choose
  else if hm : a.1+1 ∈ cubeRoot31PaidProjectionArities then (cubeRoot31_projectedRow_exists_mark_density hCells hGap hη hs hm).choose
  else Q i
/-- Converts central logarithmic-scale estimates into eventual compensation bounds for the nonfinal rows. -/
private theorem remainingModeCaps_of_central (V : CubeRoot31RowMarks p hη part) {τ : ℝ}
    (hPaid : ∀ i : Fin (cubeRoot31SignedRows part).length,
      ((cubeRoot31SignedRows part).get i).1 ≠ 25 → ∀ (x : Scale) {u : ℝ}, 1 < u →
      |Real.log u / Real.log x.X - 1| ≤ p.gap / 8 →
      cubeRootMarkedDensity x p (V i).mark u ≤ (V.side.markDensityBound i + τ) * dampedPositiveDensity x u) :
    CubeRoot31RemainingModeCaps V τ := by
  obtain ⟨Y, _, hCentral⟩ := eventually_cubeRootCentralLogScale p
  refine ⟨Y, fun x u hx hLo hHi i hd => ?_⟩
  obtain ⟨hu, hScale⟩ := hCentral x u hx hLo hHi
  rw [V.side_mark_at i]
  exact hPaid i hd x hu hScale
/-- Classifies every signed row below arity 26 into the quartic, paid-projection or high-arity cases. -/
private theorem nonfinal_row_arities {d : ℕ} {r : CubeRoot31MarkRow} (hs : (d,r) ∈ cubeRoot31SignedRows part)
    (hLast : d ≠ 25) : d = 3 ∨ d+1 ∈ cubeRoot31PaidProjectionArities ∨ d+1 ∈ Icc 19 25 := by
  obtain ⟨_, hr, _⟩ := cubeRoot31SignedRows_mem hs
  have hMax := signed_arity_le_26 hs
  have hMin : 3 ≤ d := by
    by_contra! h
    interval_cases d <;> simp [cubeRoot31MarkRows] at hr
  simp only [cubeRoot31PaidProjectionArities, mem_Icc]
  omega
/-- Replaces the damped rough window in a budget with slack by the damped positive density. -/
private theorem budget_damped (x : Scale) {u b τ : ℝ} (hu : 1 < u) (hb : 0 ≤ b) (hτ : 0 ≤ τ) :
    (b + τ) * (x.damping u * roughProductWindow x u) ≤ (b + τ) * dampedPositiveDensity x u := by
  rw [dampedPositiveDensity, ite_eq_left (zero_lt_one.trans hu)]
  exact mul_le_mul_of_nonneg_left (mul_le_of_le_one_right (Real.exp_nonneg _) (Real.smoothTransition.le_one _))
    (add_nonneg hb hτ)
/-- Bounds a damped high-arity window contribution by the positive density with the allowed slack. -/
private theorem high_damped (x : Scale) {u b τ : ℝ} (hu : 1 < u) (hb : 0 ≤ b) (hτ : 0 ≤ τ) :
    (x.damping u * roughProductWindow x u) * b ≤ (b + τ) * dampedPositiveDensity x u := by
  rw [mul_comm]
  exact (mul_le_mul_of_nonneg_right (le_add_of_nonneg_right hτ) (mul_nonneg (Real.exp_nonneg _)
    (Real.smoothTransition.nonneg _))).trans (budget_damped x hu hb hτ)
/-- Constructs positive neighborhoods and negative marks satisfying the nonfinal compensation bounds under the quartic density estimate. -/
theorem cubeRoot31_install_paid_compensation (hη : 0 < η) (hCells : CubeRoot31ClosedCellsCover p)
    (hGap : p.gap ≤ 1/10^30) {τ : ℝ} (hτ : 0 ≤ τ) (hQuartic : ∀ (x : Scale) {u : ℝ}, 1 < u → |Real.log u / Real.log x.X - 1| ≤ p.gap / 8 →
      cubeRootMarkedDensity x p (cubeRootQuarticMarkWeight p) u ≤ (649921640306 / 10^12 + τ) * (x.damping u * roughProductWindow x u)) :
    ∃ (V : CubeRoot31PositiveNeighborhoods p) (T : CubeRoot31RowMarks p hη .negative),
      CubeRoot31RemainingModeCaps (V.rowMarks hη) τ ∧ CubeRoot31RemainingModeCaps T τ := by
  let U : CubeRoot31PositiveNeighborhoods p := fun _ => ⟨Set.univ, isOpen_univ, Set.subset_univ _, 1, zero_lt_one⟩
  let Q := (cubeRoot31RowMarks_nonempty p hη .negative).some
  let V := (U.withCertifiedProjections hCells hGap).withHighRows hCells
  let T := negativePaidMarks Q hCells hGap
  refine ⟨V, T, remainingModeCaps_of_central _ ?_, remainingModeCaps_of_central _ ?_⟩
  · intro i hd x u hu hScale
    let a := (cubeRoot31SignedRows .positive).get i
    have hs : (a.1,a.2) ∈ cubeRoot31SignedRows .positive := (cubeRoot31SignedRows .positive).get_mem i
    have hUnits : (V.rowMarks hη).side.markDensityBound i = (a.2.compensationUnits : ℝ) / 10^12 := row_mark_units _ i
    rw [hUnits]
    rcases nonfinal_row_arities hs hd with h4 | hm | hk
    · obtain ⟨_, hr, hSign⟩ := cubeRoot31SignedRows_mem hs
      rw [h4] at hr
      change 0 < a.2.coefficient at hSign
      have hAll : (cubeRoot31MarkRows 4).all (fun r => decide (r.coefficient < 0)) = true := by decide +kernel
      have hNeg' := of_decide_eq_true ((List.all_eq_true.mp hAll) _ hr)
      omega
    · have hn : a.1+1 ∉ Icc 19 25 := by simp only [cubeRoot31PaidProjectionArities, mem_Icc] at hm ⊢; omega
      have hMark : (V.rowMarks hη i).mark = ((U.withCertifiedProjections hCells hGap).rowMarks hη i).mark := by
        dsimp only [a] at hn
        simp only [V, CubeRoot31PositiveNeighborhoods.rowMarks, CubeRoot31PositiveNeighborhoods.withHighRows, dite_eq_right hn]
      rw [hMark]
      exact (U.certifiedProjections_density hCells hGap hη i hm x hu hScale).trans (high_damped x hu (by positivity) hτ)
    · exact ((U.withCertifiedProjections hCells hGap).highRows_density hCells hη i hk x hu hScale).trans (high_damped x hu (by positivity) hτ)
  · intro i hd x u hu hScale
    let a := (cubeRoot31SignedRows .negative).get i
    have hs : (a.1,a.2) ∈ cubeRoot31SignedRows .negative := (cubeRoot31SignedRows .negative).get_mem i
    have hUnits : T.side.markDensityBound i = (a.2.compensationUnits : ℝ) / 10^12 := row_mark_units _ i
    rw [hUnits]
    rcases nonfinal_row_arities hs hd with h4 | hm | hk
    · have hr := (cubeRoot31SignedRows_mem hs).2.1
      have hCap : a.2.compensationUnits = 649921640306 := by
        rw [h4] at hr
        simp only [cubeRoot31MarkRows, List.mem_singleton] at hr
        rw [hr]
      have hMark : (T i).mark = cubeRootQuarticMarkWeight p := by
        dsimp only [a] at h4
        simp only [T, negativePaidMarks, dite_eq_left h4, quarticRowMark_mark]
      rw [hMark, hCap]
      exact (hQuartic x hu hScale).trans (budget_damped x hu (by positivity) hτ)
    · have h4 : a.1 ≠ 3 := by simp only [cubeRoot31PaidProjectionArities, mem_Icc] at hm; omega
      have hn : a.1+1 ∉ Icc 19 25 := by simp only [cubeRoot31PaidProjectionArities, mem_Icc] at hm ⊢; omega
      have hMark : T i = (cubeRoot31_projectedRow_exists_mark_density hCells hGap hη hs hm).choose := by
        dsimp only [a] at h4 hn hm
        simp only [T, negativePaidMarks, dite_eq_right h4, dite_eq_right hn, dite_eq_left hm]
      rw [hMark]
      exact ((cubeRoot31_projectedRow_exists_mark_density hCells hGap hη hs hm).choose_spec x u hu hScale).trans
        (high_damped x hu (by positivity) hτ)
    · have h4 : a.1 ≠ 3 := by have := (mem_Icc.mp hk).1; omega
      have hMark : T i = (cubeRoot31_highRow_exists_mark_density p hη hCells hs hk).choose := by
        dsimp only [a] at h4 hk
        simp only [T, negativePaidMarks, dite_eq_right h4, dite_eq_left hk]
      rw [hMark]
      exact ((cubeRoot31_highRow_exists_mark_density p hη hCells hs hk).choose_spec x u hu hScale).trans
        (high_damped x hu (by positivity) hτ)

end LeanGoldbach
