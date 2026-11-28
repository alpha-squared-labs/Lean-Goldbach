/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootGroupWindows
import LeanGoldbach.CubeRootPartitionRecurrence

/-! Restrictions on high-dimensional cells at the 31/200 endpoint. -/

noncomputable section

open Finset

namespace LeanGoldbach
/-- A block of at least nine coordinates reaches the upper window endpoint under the closed-region assumptions. -/
private theorem cubeRoot31_upper_le_block_of_nine (p : CubeRootParameters .saving31Over200)
    {k : ℕ} {short : Finset (Finset (Fin k))} {θ : Fin k → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short)
    {S : Finset (Fin k)} (hCard : S.card = 9) : p.upper ≤ roughBlockScale θ S := by
  have hNonempty : S.Nonempty := card_pos.mp (by omega)
  have hMin : (9 : ℝ) * p.width ≤ roughBlockScale θ S := by
    simpa only [roughBlockScale, sum_const, nsmul_eq_mul, hCard, Nat.cast_ofNat] using
      sum_le_sum (s := S) (fun i _ => (hθ.1 i).1)
  have hStrict : p.lower < 9 * p.width := by
    norm_num [CubeRootParameters.lower, CubeRootParameters.width, CubeRootParameters.upper, CubeRootCase.endpoint]
  have hSide := hθ.2.2.2 S (mem_cubeRootNonemptyBlocks.mpr hNonempty)
  split_ifs at hSide with h
  · exact False.elim ((hStrict.trans_le hMin).not_ge hSide)
  · exact hSide

/-- Averaging the inequality for each nine-subset gives a lower bound
proportional to the exact cardinality, also for a nonmultiple of nine. -/
theorem cubeRoot31_block_average_lower (p : CubeRootParameters .saving31Over200)
    {k : ℕ} {short : Finset (Finset (Fin k))} {θ : Fin k → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short)
    {S : Finset (Fin k)} (hS : 9 ≤ S.card) : (S.card : ℝ) * p.upper ≤ 9 * roughBlockScale θ S := by
  suffices H : ∀ n, ∀ S : Finset (Fin k), S.card = n → 9 ≤ n →
      (n : ℝ) * p.upper ≤ 9 * roughBlockScale θ S from H _ S rfl hS
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro S hc hn
    rcases hn.eq_or_lt with he | hgt
    · rw [← he] at hc ⊢
      simpa only [Nat.cast_ofNat] using
        mul_le_mul_of_nonneg_left (cubeRoot31_upper_le_block_of_nine p hθ hc) (by norm_num : (0:ℝ) ≤ 9)
    have hBound (i : Fin k) (hi : i ∈ S) : ((n : ℝ) - 1) * p.upper ≤
        9 * (roughBlockScale θ S - θ i) := by
      have hCard : (S.erase i).card = n - 1 := (card_erase_of_mem hi).trans (by rw [hc])
      have h := ih (n-1) (by omega) (S.erase i) hCard (by omega)
      rwa [Nat.cast_sub (by omega : 1 ≤ n), Nat.cast_one,
        show roughBlockScale θ (S.erase i) = roughBlockScale θ S - θ i from sum_erase_eq_sub hi] at h
    have hSum := sum_le_sum hBound
    rw [sum_const, nsmul_eq_mul, hc, ← mul_sum, sum_sub_distrib, sum_const, nsmul_eq_mul, hc] at hSum
    have hPos : (0 : ℝ) < n - 1 := sub_pos.mpr (by exact_mod_cast (show 1 < n by omega))
    apply (mul_le_mul_iff_of_pos_left hPos).mp
    change _ ≤ 9 * ((n : ℝ) * roughBlockScale θ S - roughBlockScale θ S) at hSum
    linarith only [hSum]
/-- In a 26-coordinate closed cell every exponent lies between 7/200 and 1/24. -/
theorem cubeRoot31_region26_coordinate (p : CubeRootParameters .saving31Over200)
    {short : Finset (Finset (Fin 26))} {θ : Fin 26 → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short) (i : Fin 26) :
    θ i ∈ Set.Icc (7/200) (1/24) := by
  have hW : p.width = 7/200 := by
    norm_num [CubeRootParameters.width, CubeRootParameters.upper, CubeRootParameters.lower, CubeRootCase.endpoint]
  refine ⟨hW ▸ (hθ.1 i).1, ?_⟩
  have hc : (univ.erase i).card = 25 := by simp
  have h := cubeRoot31_block_average_lower p hθ (S := univ.erase i) (by omega)
  rw [hc] at h
  have hSum : roughBlockScale θ (univ.erase i) + θ i = 1 := (sum_erase_add univ θ (mem_univ i)).trans hθ.2.2.1
  norm_num [CubeRootParameters.upper, CubeRootCase.endpoint] at h
  linarith only [h, hSum]

/-- Each disjoint group of nine atoms costs at least B in normalized mass. -/
theorem cubeRoot31_block_lower_of_card (p : CubeRootParameters .saving31Over200)
    {k : ℕ} {short : Finset (Finset (Fin k))} {θ : Fin k → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short)
    (m : ℕ) (S : Finset (Fin k)) (hm : 9*m ≤ S.card) : (m : ℝ) * p.upper ≤ roughBlockScale θ S := by
  induction m generalizing S with
  | zero =>
    simpa only [roughBlockScale, Nat.cast_zero, zero_mul] using
      sum_nonneg (s := S) (fun i _ => (by linarith only [p.width_bounds.1] : 0 ≤ p.width).trans ((hθ.1 i).1))
  | succ m ih =>
    obtain ⟨T, hTS, hCard⟩ := exists_subset_card_eq (show 9 ≤ S.card by omega)
    have hCount : 9*m ≤ (S \ T).card := by rw [card_sdiff_of_subset hTS, hCard]; omega
    have hTotal : roughBlockScale θ (S \ T) + roughBlockScale θ T = roughBlockScale θ S := sum_sdiff hTS
    rw [Nat.cast_succ, add_mul, one_mul, ← hTotal]
    exact add_le_add (ih _ hCount) (cubeRoot31_upper_le_block_of_nine p hθ hCard)

/-- The two empty top levels in the row table are impossible even on the
closed region, since three nine-atom blocks would have total mass at least 3B. -/
theorem cubeRoot31_region_card_le_26 (p : CubeRootParameters .saving31Over200)
    {k : ℕ} {short : Finset (Finset (Fin k))} (h : (cubeRootClosedRegion p short).Nonempty) : k ≤ 26 := by
  obtain ⟨θ, hθ⟩ := h
  by_contra! hLarge
  have h := cubeRoot31_block_lower_of_card p hθ 3 univ (by simpa using (show 27 ≤ k by omega))
  change 3 * p.upper ≤ ∑ i, θ i at h
  rw [hθ.2.2.1] at h
  norm_num [CubeRootParameters.upper, CubeRootCase.endpoint] at h

/-- At the top nonempty level the block's cardinality alone decides its tag.
The complement of any block of size at most eight contains two groups of nine. -/
theorem cubeRoot31_region26_short_iff (p : CubeRootParameters .saving31Over200)
    {short : Finset (Finset (Fin 26))} {θ : Fin 26 → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short)
    {S : Finset (Fin 26)} (hS : S.Nonempty) : S ∈ short ↔ S.card ≤ 8 := by
  have hSide := hθ.2.2.2 S (mem_cubeRootNonemptyBlocks.mpr hS)
  have hGap : p.lower < p.upper := by norm_num [CubeRootParameters.upper, CubeRootParameters.lower, CubeRootCase.endpoint]
  constructor
  · intro h
    rw [ite_eq_left h] at hSide
    by_contra! hCard
    have hLong := cubeRoot31_block_lower_of_card p hθ 1 S (by omega)
    rw [Nat.cast_one, one_mul] at hLong
    exact hGap.not_ge (hLong.trans hSide)
  · intro hCard
    by_contra h
    rw [ite_eq_right h] at hSide
    have hComp := cubeRoot31_block_lower_of_card p hθ 2 (univ \ S) (by
      rw [card_sdiff_of_subset (subset_univ S), card_univ, Fintype.card_fin]
      omega)
    have hSum : roughBlockScale θ (univ \ S) + roughBlockScale θ S = 1 :=
      (sum_sdiff (f := θ) (subset_univ S)).trans hθ.2.2.1
    norm_num [CubeRootParameters.upper, CubeRootCase.endpoint] at hSide hComp
    linarith only [hComp, hSide, hSum]
/-- With a single group the code of a subset is just its cardinality. -/
private theorem singleGroupCode_card (r : CubeRoot31MarkRow) (k : ℕ) (hg : r.groupSizes = [k])
    (S : Finset (Fin k)) :
    r.blockCode k (fun j => if h : j < k then decide (⟨j,h⟩ ∈ S) else false) = S.card := by
  let selected (j : ℕ) := if h : j < k then decide ((⟨j,h⟩ : Fin k) ∈ S) else false
  have hCode : r.blockCode k selected = ((List.range k).filter selected).length := by
    unfold CubeRoot31MarkRow.blockCode
    rw [hg]
    change (((List.range k).filter (fun j => selected (0 + j))).length + (k + 1) * 0) = _
    simp
  rw [hCode, ← List.toFinset_card_of_nodup (List.nodup_range.filter selected), ← card_map (f := Fin.valEmbedding) (s := S)]
  congr 1
  ext j
  by_cases hj : j < k
  · simp [selected, hj, Finset.mem_map]
    exact ⟨fun h => ⟨⟨j,hj⟩, h, rfl⟩, fun ⟨a, ha, he⟩ => (Fin.ext he : a = ⟨j,hj⟩) ▸ ha⟩
  · have hNot : j ∉ S.map Fin.valEmbedding := by
      rintro h
      obtain ⟨a, _, he⟩ := mem_map.mp h
      exact hj (he ▸ a.isLt)
    simp [selected, hj, hNot]
/-- The last row has a single group of size 26 and short-block bitmap 510. -/
private theorem lastRow_data {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 26) :
    r.groupSizes = [26] ∧ r.shortBits = 510 := by
  simp only [cubeRoot31MarkRows, List.mem_singleton] at hr
  subst r
  exact ⟨rfl, rfl⟩
/-- The last row flags exactly the nonempty blocks with at most eight labels as short. -/
private theorem lastRow_mem_iff {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 26)
    (S : Finset (Fin 26)) : S ∈ r.pattern 26 ↔ 0 < S.card ∧ S.card ≤ 8 := by
  have hBits : ∀ n : Fin 27, (510 : ℕ).testBit n = true ↔ 0 < n.val ∧ n.val ≤ 8 := by decide +kernel
  have hCard : S.card < 27 := Nat.lt_succ_of_le (card_le_univ S)
  simp only [CubeRoot31MarkRow.pattern, mem_filter, mem_cubeRootNonemptyBlocks, ← card_pos,
    CubeRoot31MarkRow.shortBlock, (lastRow_data hr).2, singleGroupCode_card r _ (lastRow_data hr).1 S,
    hBits ⟨S.card, hCard⟩, and_self_left]
/-- Every 26-coordinate closed-region pattern equals the pattern of the specified last row. -/
theorem cubeRoot31_region26_pattern (p : CubeRootParameters .saving31Over200)
    {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 26)
    {short : Finset (Finset (Fin 26))} (hValid : short ∈ cubeRootBlockPatterns 26)
    {θ : Fin 26 → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short) : short = r.pattern 26 := by
  ext S
  rw [lastRow_mem_iff hr]
  by_cases hS : S.Nonempty
  · simp [card_pos.mpr hS, cubeRoot31_region26_short_iff p hθ hS]
  · have hNot : S ∉ short := fun h => hS (mem_cubeRootNonemptyBlocks.mp (mem_powerset.mp hValid h))
    simp [hNot, mt card_pos.mp hS]

/-- The unique row at 26 atoms has no separating gap. Every consecutive
coordinate gap stays at least 1/200 from the cutting threshold. -/
theorem cubeRoot31_region26_mem_core (p : CubeRootParameters .saving31Over200)
    {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 26)
    {short : Finset (Finset (Fin 26))} (hValid : short ∈ cubeRootBlockPatterns 26)
    {θ : Fin 26 → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short) :
    θ ∈ r.cell 25 p (1/200) := by
  have hg := (lastRow_data hr).1
  have hRegion := cubeRoot31_region26_pattern p hr hValid hθ
  have hEnds : r.groupEnds 25 = ∅ := by
    ext a
    simp [CubeRoot31MarkRow.groupEnds, hg, a.isLt.ne]
  change θ ∈ (if r.groupSizes = [] then _ else _)
  rw [ite_eq_right (by simp [hg]), hEnds]
  refine ⟨hRegion ▸ hθ, fun a => ?_⟩
  have hMax := (cubeRoot31_region26_coordinate p hθ a.succ).2
  have hMin := (cubeRoot31_region26_coordinate p hθ a.castSucc).1
  simp only [cubeRootGroupGap, notMem_empty, ite_false]
  norm_num [CubeRootParameters.width, CubeRootParameters.lower, CubeRootParameters.upper, CubeRootCase.endpoint]
  linarith only [hMin, hMax]
/-- Cardinality-dependent short-block weight for the unique 26-coordinate pattern. -/
private def lastRowWeight (n : ℕ) : ℤ := if 0 < n ∧ n ≤ 8 then 1 else 0
/-- Tabulated signed logarithmic multipliers through size twenty-six for the last row. -/
private def lastRowLogValues : List ℤ :=
  [0, 1, 0, 0, 0, 0, 0, 0, 0, -1, 9, -45, 165, -495, 1287, -3003, 6435, -12870, 0, 787644,
    -14965236, 191222460, -1920538620, 16187396940, -119055103596, 784375408674, -4716980032050]
/-- Looks up the signed logarithmic multiplier at the indicated subset size. -/
private def lastRowLogValue (n : ℕ) : ℤ := lastRowLogValues[n]?.getD 0
/-- Checks all positive entries through size twenty-six against the anchored binomial recurrence. -/
private theorem lastRowLog_check : ∀ n : Fin 27, 0 < n.val →
    lastRowLogValue n = lastRowWeight n -
      ∑ j ∈ range n.val, ((n.val-1).choose j : ℤ) * (lastRowWeight j * lastRowLogValue (n.val-j)) := by
  decide +kernel

/-- The binomial recursion recovers the signed multiplier of the unique
26-atom row without enumerating partitions of 26 labels. -/
theorem cubeRoot31_region26_multiplier {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 26) :
    cubeRootPatternMultiplier (r.pattern 26) = r.coefficient := by
  have hW (S : Finset (Fin 26)) : (if S ∈ r.pattern 26 then (1 : ℤ) else 0) = lastRowWeight S.card := by
    simp only [lastRow_mem_iff hr, lastRowWeight]
  have hRec := partitionLogCoefficient_of_card (ι := Fin 26) lastRowWeight lastRowLogValue
    (K := 26) (by decide) (fun n hn hK => lastRowLog_check ⟨n, by omega⟩ hn)
    (T := univ) univ_nonempty (by simp)
  unfold cubeRootPatternMultiplier
  simp_rw [hW]
  change partitionLogCoefficient (fun S => lastRowWeight S.card) (univ : Finset (Fin 26)) = _
  rw [hRec]
  simp only [cubeRoot31MarkRows, List.mem_singleton] at hr
  subst r
  decide +kernel

end LeanGoldbach
