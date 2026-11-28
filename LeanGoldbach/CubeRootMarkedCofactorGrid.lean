/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootIntervalCofactorDensity
import LeanGoldbach.CubeRootCofactorCertificate

/-! A prefix table bounds the surviving cofactor density after clipping any
finite collection of forbidden intervals on the 128-subdivision grid. -/

noncomputable section
open Finset MeasureTheory
namespace LeanGoldbach

namespace CubeRootCofactorPrefixCertificate
/-- Grid spacing for the refined marked cofactor calculation, equal to 7/25600. -/
private abbrev mesh : ℚ := 7/25600
/-- Checks every relevant cell against a listed band, an excluded cut or the initial segment. -/
def coversCuts (c : CubeRootCofactorPrefixCertificate) (cuts : List (ℚ × ℚ)) : Bool :=
  (List.range c.right).all fun i => decide (i < 128) ||
    c.bands.any (fun b => decide (b.1 ≤ i ∧ i < b.2)) ||
    cuts.any (fun q => decide (q.1 ≤ mesh*i ∧ mesh*(i+1) ≤ q.2))
/-- Places each allowed exponent in a cell of the fine grid. -/
private theorem fineCell {x : ℝ} (hx : 0 ≤ x) :
    ∃ i : ℕ, x ∈ cubeRootExponentCell (7/25600) i := by
  let s := (7/25600:ℝ)
  have hs : 0 < s := by norm_num [s]
  let i := ⌊x/s⌋₊
  have hL : (i:ℝ)*s ≤ x := (le_div_iff₀ hs).mp (Nat.floor_le (div_nonneg hx hs.le))
  have hR : x < ((i:ℝ)+1)*s := (div_lt_iff₀ hs).mp (Nat.lt_floor_add_one _)
  exact ⟨i, by simpa only [mul_comm] using hL, by simpa only [Nat.cast_add, Nat.cast_one, mul_comm] using hR⟩
/-- The verified prefix table bounds the residual cofactor density after accounting for excluded intervals and the width error. -/
theorem density_le_of_cuts (c : CubeRootCofactorPrefixCertificate) (cuts : List (ℚ × ℚ))
    (hc : c.check (128*10^10) = true) (hCover : c.coversCuts cuts = true)
    {I : Set ℝ} (hI : MeasurableSet I) {w v : ℝ}
    (hw : w ∈ Set.Icc (7/400) (7/200)) (hl : I ⊆ Set.Ici w)
    (hLong : 7/200 ≤ v) (hRange : (7/25600 : ℝ)*c.left ≤ v ∧ v < (7/25600 : ℝ)*c.right)
    (hTop : ∀ a ∈ I, a ≤ v)
    (hCuts : ∀ a ∈ I, ∀ q ∈ cuts, a ∉ Set.Icc (q.1 : ℝ) (q.2 : ℝ)) (n : ℕ) :
    cubeRootCofactorDensity I n v ≤ (c.cap : ℝ)/350000000 + (400/7)^2*(7/200-w) := by
  let s := (7/25600 : ℝ)
  have hs : 0 < s := by norm_num [s]
  have hBands : ∀ b ∈ c.bands.toFinset, 1 ≤ b.1 := by
    intro b hb
    simp only [check, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at hc
    exact hc.1.1.1.2 b (List.mem_toFinset.mp hb)
  have hG : I ∩ Set.Ici (7/200) ⊆ cubeRootCofactorGridBands s c.bands.toFinset := by
    rintro a ⟨ha,hw'⟩
    change 7/200 ≤ a at hw'
    obtain ⟨i,hL,hR⟩ := fineCell (show 0 ≤ a by linarith only [hw'])
    have hiLow : 128 ≤ i := by
      by_contra! hn
      have h : (i:ℝ)+1 ≤ 128 := by exact_mod_cast hn
      linarith only [hw',hR,h]
    have hiTop : i < c.right := by
      by_contra! hn
      have h : (c.right : ℝ) ≤ i := by exact_mod_cast hn
      linarith only [hL, hTop a ha, hRange.2, h]
    have h := List.all_eq_true.mp hCover i (List.mem_range.mpr hiTop)
    simp only [Bool.or_eq_true, List.any_eq_true, decide_eq_true_eq] at h
    rcases h with (h | ⟨b,hb,h⟩) | ⟨q,hq,h⟩
    · omega
    · simp only [cubeRootCofactorGridBands, Set.mem_iUnion, exists_prop, List.mem_toFinset]
      refine ⟨b,hb, ?_, ?_⟩
      · exact (mul_le_mul_of_nonneg_left (Nat.cast_le.mpr h.1) hs.le).trans hL
      · exact hR.trans_le (mul_le_mul_of_nonneg_left (by exact_mod_cast h.2 : (i:ℝ)+1 ≤ b.2) hs.le)
    · have h₀ := (Rat.cast_le (K := ℝ)).mpr h.1
      have h₁ := (Rat.cast_le (K := ℝ)).mpr h.2
      simp only [mesh, Rat.cast_mul, Rat.cast_natCast, Rat.cast_div, Rat.cast_ofNat,
        Rat.cast_add, Rat.cast_one] at h₀ h₁
      exact (hCuts a ha q hq ⟨h₀.trans hL, hR.le.trans (by simpa only [Nat.cast_add, Nat.cast_one] using h₁)⟩).elim
  obtain ⟨i,hL,hR⟩ := fineCell (show 0 ≤ v by linarith only [hLong])
  have hi : c.left ≤ i ∧ i < c.right := by
    constructor
    · by_contra! hn
      have h : (i:ℝ)+1 ≤ c.left := by exact_mod_cast hn
      linarith only [h, hRange.1, hR]
    · by_contra! hn
      have h : (c.right:ℝ) ≤ i := by exact_mod_cast hn
      linarith only [h, hRange.2, hL]
  have hGrid := cubeRootCofactorDensity_le_clippedGrid hs [] c.bands.toFinset hBands
    (hI.inter measurableSet_Ici) hG (by simp) (divisions := 128) (unit := 10^10) (by decide) (by decide) n i ⟨hL,hR⟩
  have hCap := (Nat.cast_le (α := ℝ)).mpr (c.value_le_of_check hc hi.1 hi.2)
  simp only [cubeRootCofactorClipBands] at hGrid
  norm_num [s] at hGrid
  norm_num only [Nat.reducePow, Nat.reduceMul] at hCap
  have hStrip := cubeRootCofactorDensity_le_cutoff_add_strip hI (by norm_num : (0:ℝ)<7/400) hw.1 hl hw.2 n hLong
  rw [show ((7/400:ℝ)⁻¹) = 400/7 by norm_num] at hStrip
  exact hStrip.trans (add_le_add (hGrid.trans (div_le_div_of_nonneg_right hCap (by norm_num))) le_rfl)

end CubeRootCofactorPrefixCertificate
end LeanGoldbach
