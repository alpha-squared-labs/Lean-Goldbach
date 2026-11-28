/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootCofactorTable

/-! Packed prefix certificates for the integer cofactor recurrence. -/

namespace LeanGoldbach

open Finset

/-- One integer table. Successive prefixes occupy successive 44-bit fields. -/
structure CubeRootCofactorPrefixCertificate where
  bands : List (ℕ × ℕ)
  data : ℕ
  left : ℕ
  right : ℕ
  cap : ℕ

namespace CubeRootCofactorPrefixCertificate
/-- Decode the ith 44-bit cumulative total from a cofactor certificate. -/
def total (c : CubeRootCofactorPrefixCertificate) (i : ℕ) : ℕ :=
  Nat.land (Nat.shiftRight c.data (i * 44)) (2^44-1)
/-- Compute one cofactor-grid entry from the single-atom term and the certified prefix differences. -/
private def entry (c : CubeRootCofactorPrefixCertificate) (scale i : ℕ) : ℕ :=
  let single := if c.bands.any (fun b => decide (b.1 ≤ i) && decide (i < b.2)) then scale else 0
  let convolution := (c.bands.map (fun b => c.total (i+1-b.1)-c.total (i-b.2))).sum
  (single + convolution + (i-1)) / i
/-- Check the recurrence between consecutive stored prefix totals up to the requested index. -/
private def checkRows (c : CubeRootCofactorPrefixCertificate) (scale : ℕ) : ℕ → Bool
  | 0 => true
  | i+1 => decide (c.total (i+1) = c.total i + c.entry scale i) && c.checkRows scale i
/-- Check the cap on each prefix increment at or above the specified left endpoint. -/
private def checkCaps (c : CubeRootCofactorPrefixCertificate) : ℕ → Bool
  | 0 => true
  | i+1 => (decide (i < c.left) || decide (c.total (i+1)-c.total i ≤ c.cap)) && c.checkCaps i

/-- Check the first prefix, each recurrence row and the cap on the requested span. -/
def check (c : CubeRootCofactorPrefixCertificate) (scale : ℕ) : Bool :=
  decide c.bands.Nodup && c.bands.all (fun b => decide (1 ≤ b.1)) && decide (c.total 0 = 0) &&
    c.checkRows scale c.right && c.checkCaps c.right
/-- A successful row check gives the prefix recurrence at every checked index. -/
private theorem checkRows_sound (c : CubeRootCofactorPrefixCertificate) (scale : ℕ) {r : ℕ}
    (h : c.checkRows scale r = true) {i : ℕ} (hi : i < r) :
    c.total (i+1) = c.total i + c.entry scale i := by
  induction r with
  | zero => omega
  | succ r ih =>
    have h' := Bool.and_eq_true_iff.mp h
    by_cases he : i = r
    · subst i
      exact of_decide_eq_true h'.1
    · exact ih h'.2 (by omega)
/-- A successful cap check bounds every increment in its certified interval. -/
private theorem checkCaps_sound (c : CubeRootCofactorPrefixCertificate) {r : ℕ}
    (h : c.checkCaps r = true) {i : ℕ} (hi : i < r) (hl : c.left ≤ i) : c.total (i+1)-c.total i ≤ c.cap := by
  induction r with
  | zero => omega
  | succ r ih =>
    rcases Bool.and_eq_true_iff.mp h with ⟨h₁,h₂⟩
    by_cases he : i = r
    · subst i
      simp only [decide_eq_false (not_lt_of_ge hl), Bool.false_or, decide_eq_true_eq] at h₁
      exact h₁
    · exact ih h₂ (by omega)
/-- Expand the executable grid entry into the single-band contribution and the sum of prefix differences. -/
private theorem entry_eq (c : CubeRootCofactorPrefixCertificate) (hNd : c.bands.Nodup) (scale i : ℕ) :
    c.entry scale i = (cubeRootCofactorGridSingle c.bands.toFinset i * scale +
      (∑ b ∈ c.bands.toFinset, (c.total (i+1-b.1)-c.total (i-b.2))) + (i-1)) / i := by
  have hSingle :
      (if c.bands.any (fun b => decide (b.1 ≤ i) && decide (i < b.2)) then scale else 0) =
        cubeRootCofactorGridSingle c.bands.toFinset i * scale := by
    have he : c.bands.any (fun b => decide (b.1 ≤ i) && decide (i < b.2)) = true ↔
        (c.bands.toFinset.filter (fun b => b.1 ≤ i ∧ i < b.2)).Nonempty := by
      simp [List.any_eq_true, Finset.Nonempty]
    simp only [cubeRootCofactorGridSingle, ← he]
    split_ifs <;> simp
  have hConv : (c.bands.map (fun b => c.total (i+1-b.1)-c.total (i-b.2))).sum =
      ∑ b ∈ c.bands.toFinset, (c.total (i+1-b.1)-c.total (i-b.2)) := by
    exact (List.sum_toFinset _ hNd).symm
  simp only [entry, hSingle, hConv]
/-- The decoded prefix total equals the sum of the grid values computed from the recurrence. -/
private theorem computedPrefix_eq (c : CubeRootCofactorPrefixCertificate) (hNd : c.bands.Nodup)
    (hB : ∀ b ∈ c.bands, 1 ≤ b.1) (scale : ℕ) (hZero : c.total 0 = 0)
    (hRows : c.checkRows scale c.right = true) {r : ℕ} (hr : r ≤ c.right) :
    (∑ i ∈ Finset.range r, cubeRootCofactorGridValue c.bands.toFinset scale i) = c.total r := by
  induction r using Nat.strong_induction_on with
  | h r ih =>
    cases r with
    | zero => simpa only [Finset.range_zero, Finset.sum_empty] using hZero.symm
    | succ r =>
      rw [Finset.sum_range_succ, ih r (Nat.lt_succ_self _) (by omega), checkRows_sound c scale hRows (by omega : r < c.right)]
      congr 1
      rw [entry_eq c hNd]
      let bnds := c.bands.toFinset
      let totals := cubeRootCofactorGridPrefix bnds scale r
      change (cubeRootCofactorGridSingle bnds r * scale +
        (∑ b ∈ bnds, ((totals[r+1-b.1]?).getD 0 - (totals[r-b.2]?).getD 0)) + (r-1)) / r = _
      have ht : ∀ j ≤ r, (totals[j]?).getD 0 = c.total j := by
        intro j hj
        exact (cubeRootCofactorGridPrefix_get bnds scale hj).trans (ih j (by omega) (by omega))
      have hConv : (∑ b ∈ bnds, ((totals[r+1-b.1]?).getD 0 - (totals[r-b.2]?).getD 0)) =
          ∑ b ∈ bnds, (c.total (r+1-b.1)-c.total (r-b.2)) := by
        refine Finset.sum_congr rfl (fun b hb => ?_)
        have hb₁ := hB b (List.mem_toFinset.mp hb)
        rw [ht _ (by omega), ht _ (by omega)]
      rw [hConv]

/-- A successful integer check bounds every computed value in the span. -/
theorem value_le_of_check (c : CubeRootCofactorPrefixCertificate) {scale : ℕ} (h : c.check scale = true)
    {i : ℕ} (hl : c.left ≤ i) (hr : i < c.right) :
    cubeRootCofactorGridValue c.bands.toFinset scale i ≤ c.cap := by
  simp only [check, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true] at h
  obtain ⟨⟨⟨⟨hNd,hB⟩,hZero⟩,hRows⟩,hCaps⟩ := h
  have h₀ := computedPrefix_eq c hNd hB scale hZero hRows (show i ≤ c.right by omega)
  have h₁ := computedPrefix_eq c hNd hB scale hZero hRows (show i+1 ≤ c.right by omega)
  rw [cubeRootCofactorGridValue_eq_prefix_sub _ _ (show i+1 ≤ i+1 by rfl),
    cubeRootCofactorGridPrefix_get _ _ le_rfl, cubeRootCofactorGridPrefix_get _ _ (Nat.le_succ _), h₀, h₁]
  exact checkCaps_sound c hCaps hr hl

end CubeRootCofactorPrefixCertificate

end LeanGoldbach
