/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootLargeRegions
import LeanGoldbach.CubeRootGroupMeanCertificate

/-! The closed 25-atom cell and its distinguished largest coordinate. -/

noncomputable section

open Finset

namespace LeanGoldbach
/-- Records the width and two subset-sum thresholds for the 25-atom calculation. -/
private theorem region25_parameters (p : CubeRootParameters .saving31Over200) :
    p.width = 7 / 200 ∧ p.lower = 31 / 100 ∧ p.upper = 69 / 200 := by
  norm_num [CubeRootParameters.width, CubeRootParameters.lower, CubeRootParameters.upper, CubeRootCase.endpoint]
/-- One of the three consecutive blocks of eight among the first 24 coordinates. -/
private def region25EightBlock (i : Fin 3) : Finset (Fin 25) :=
  univ.filter fun j => 8 * i.val ≤ j.val ∧ j.val < 8 * (i.val + 1)
/-- The largest coordinate in a feasible 25-atom pattern is at least seven hundredths. -/
theorem cubeRoot31_region25_last_ge (p : CubeRootParameters .saving31Over200)
    {short : Finset (Finset (Fin 25))} {θ : Fin 25 → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short) :
    (7 : ℝ) / 100 ≤ θ (Fin.last 24) := by
  by_contra! hLast
  obtain ⟨hWidth, hLower, hUpper⟩ := region25_parameters p
  have hlo (i : Fin 25) : (7 : ℝ) / 200 ≤ θ i := by rw [← hWidth]; exact (hθ.1 i).1
  have hhi (i : Fin 25) : θ i ≤ θ (Fin.last 24) := hθ.2.1 (Fin.le_last i)
  have hSwap (i j : Fin 25) : Equiv.swap i j ∈ cubeRootPatternStabilizer short := by
    apply cubeRootClosedRegion_swap_preserves p hθ
    rw [hWidth, abs_lt]
    constructor <;> linarith only [hlo i, hlo j, hhi i, hhi j, hLast]
  have hCard : ∀ i : Fin 3, (region25EightBlock i).card = 8 := by decide +kernel
  have hSame (i : Fin 3) : region25EightBlock i ∈ short ↔ region25EightBlock 0 ∈ short := by
    apply cubeRoot_sameGroupCounts_iff (fun _ : Fin 25 => ()) short (fun a b _ => hSwap a b)
    intro a
    cases a
    simp [hCard]
  have hDisjoint01 : Disjoint (region25EightBlock 0) (region25EightBlock 1) := by decide +kernel
  have hDisjoint2 : Disjoint (region25EightBlock 0 ∪ region25EightBlock 1) (region25EightBlock 2) := by decide +kernel
  have hUnion : (region25EightBlock 0 ∪ region25EightBlock 1) ∪ region25EightBlock 2 =
      (univ : Finset (Fin 25)).erase (Fin.last 24) := by decide +kernel
  have hSum : roughBlockScale θ (region25EightBlock 0) + roughBlockScale θ (region25EightBlock 1) +
      roughBlockScale θ (region25EightBlock 2) + θ (Fin.last 24) = 1 := by
    unfold roughBlockScale
    rw [← Finset.sum_union hDisjoint01, ← Finset.sum_union hDisjoint2, hUnion]
    exact (Finset.sum_erase_add univ θ (mem_univ _)).trans hθ.2.2.1
  have hSide (i : Fin 3) := hθ.2.2.2 (region25EightBlock i)
    (mem_cubeRootNonemptyBlocks.mpr (card_pos.mp (by rw [hCard]; decide)))
  by_cases h0 : region25EightBlock 0 ∈ short
  · have h1 := (hSame 1).mpr h0
    have h2 := (hSame 2).mpr h0
    have h0' := hSide 0
    have h1' := hSide 1
    have h2' := hSide 2
    rw [ite_eq_left h0, hLower] at h0'
    rw [ite_eq_left h1, hLower] at h1'
    rw [ite_eq_left h2, hLower] at h2'
    linarith only [h0', h1', h2', hSum, hLast]
  · have h1 : region25EightBlock 1 ∉ short := fun h => h0 ((hSame 1).mp h)
    have h2 : region25EightBlock 2 ∉ short := fun h => h0 ((hSame 2).mp h)
    have h0' := hSide 0
    have h1' := hSide 1
    have h2' := hSide 2
    rw [ite_eq_right h0, hUpper] at h0'
    rw [ite_eq_right h1, hUpper] at h1'
    rw [ite_eq_right h2, hUpper] at h2'
    linarith only [h0', h1', h2', hSum, hlo (Fin.last 24)]
/-- Every coordinate except the largest in a feasible 25-atom pattern is at most 29/600. -/
theorem cubeRoot31_region25_nonlast_le (p : CubeRootParameters .saving31Over200)
    {short : Finset (Finset (Fin 25))} {θ : Fin 25 → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short)
    {i : Fin 25} (hi : i ≠ Fin.last 24) : θ i ≤ (29 : ℝ) / 600 := by
  let S : Finset (Fin 25) := {i, Fin.last 24}
  let T : Finset (Fin 25) := univ \ S
  have hNot : i ∉ ({Fin.last 24} : Finset (Fin 25)) := fun h => hi (mem_singleton.mp h)
  have hSCard : S.card = 2 := by
    change (insert i ({Fin.last 24} : Finset (Fin 25))).card = 2
    rw [card_insert_of_notMem hNot, card_singleton]
  have hCard : T.card = 23 := by
    change (univ \ S).card = 23
    rw [card_sdiff_of_subset (subset_univ S), card_univ, Fintype.card_fin, hSCard]
  have hBound := cubeRoot31_block_average_lower p hθ (S := T) (by simp [hCard])
  rw [hCard, (region25_parameters p).2.2] at hBound
  have hSum : roughBlockScale θ T + (θ i + θ (Fin.last 24)) = 1 := by
    have hPair : roughBlockScale θ S = θ i + θ (Fin.last 24) := by
      change ∑ j ∈ insert i {Fin.last 24}, θ j = _
      rw [Finset.sum_insert hNot, Finset.sum_singleton]
    rw [← hPair]
    exact (Finset.sum_sdiff (subset_univ S)).trans hθ.2.2.1
  linarith only [hBound, hSum, cubeRoot31_region25_last_ge p hθ]
/-- Classifies nonempty short subsets by size and by whether they contain the last coordinate. -/
theorem cubeRoot31_region25_short_iff (p : CubeRootParameters .saving31Over200)
    {short : Finset (Finset (Fin 25))} {θ : Fin 25 → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short)
    {S : Finset (Fin 25)} (hS : S.Nonempty) :
    S ∈ short ↔ S.card ≤ 7 ∨ (S.card = 8 ∧ Fin.last 24 ∉ S) := by
  obtain ⟨hWidth, hLower, hUpper⟩ := region25_parameters p
  have hSide := hθ.2.2.2 S (mem_cubeRootNonemptyBlocks.mpr hS)
  have hShort (h : roughBlockScale θ S < 69 / 200) : S ∈ short := by
    by_contra hL
    rw [ite_eq_right hL, hUpper] at hSide
    exact h.not_ge hSide
  have hLong (h : 31 / 100 < roughBlockScale θ S) : S ∉ short := by
    intro hS'
    rw [ite_eq_left hS', hLower] at hSide
    exact h.not_ge hSide
  by_cases h7 : S.card ≤ 7
  · let T : Finset (Fin 25) := univ \ S
    have hT : 18 ≤ T.card := by
      change 18 ≤ (univ \ S).card
      rw [card_sdiff_of_subset (subset_univ S), card_univ, Fintype.card_fin]
      omega
    have hCard : (18 : ℝ) ≤ T.card := by exact_mod_cast hT
    have hBound := cubeRoot31_block_average_lower p hθ (S := T) (by omega)
    rw [hUpper] at hBound
    have hMul := mul_le_mul_of_nonneg_right hCard (by norm_num : (0 : ℝ) ≤ 69 / 200)
    have hSum : roughBlockScale θ T + roughBlockScale θ S = 1 :=
      (Finset.sum_sdiff (subset_univ S)).trans hθ.2.2.1
    exact iff_of_true (hShort (by linarith only [hBound, hMul, hSum])) (Or.inl h7)
  by_cases h8 : S.card = 8
  · by_cases hL : Fin.last 24 ∈ S
    · have hRest : (S.erase (Fin.last 24)).card = 7 := by rw [card_erase_of_mem hL, h8]
      have hBound : (7 : ℝ) * (7 / 200) ≤ roughBlockScale θ (S.erase (Fin.last 24)) := by
        simpa only [roughBlockScale, hWidth, sum_const, nsmul_eq_mul, hRest, Nat.cast_ofNat] using
          Finset.sum_le_sum (s := S.erase (Fin.last 24)) (fun i _ => (hθ.1 i).1)
      have hSum : roughBlockScale θ (S.erase (Fin.last 24)) + θ (Fin.last 24) = roughBlockScale θ S :=
        Finset.sum_erase_add S θ hL
      have hL' := hLong (by linarith only [hBound, hSum, cubeRoot31_region25_last_ge p hθ])
      exact iff_of_false hL' (fun h => h.elim h7 (fun h => h.2 hL))
    · let T : Finset (Fin 25) := univ \ insert (Fin.last 24) S
      have hCard : T.card = 16 := by
        change (univ \ insert (Fin.last 24) S).card = 16
        rw [card_sdiff_of_subset (subset_univ _), card_univ, Fintype.card_fin, card_insert_of_notMem hL, h8]
      have hBound := cubeRoot31_block_average_lower p hθ (S := T) (by simp [hCard])
      rw [hCard, hUpper] at hBound
      have hSum : roughBlockScale θ T + (θ (Fin.last 24) + roughBlockScale θ S) = 1 := by
        have h := (Finset.sum_sdiff (f := θ) (subset_univ (insert (Fin.last 24) S))).trans hθ.2.2.1
        simpa only [T, roughBlockScale, Finset.sum_insert hL] using h
      exact iff_of_true (hShort (by linarith only [hBound, hSum, cubeRoot31_region25_last_ge p hθ]))
        (Or.inr ⟨h8, hL⟩)
  · have hBound := cubeRoot31_block_lower_of_card p hθ 1 S (by omega)
    have hL' := hLong (by norm_num [hUpper] at hBound; linarith only [hBound])
    exact iff_of_false hL' (by simp [h7, h8])

/-- An eight-block changes side when its largest selected label moves from
the penultimate to the final coordinate. -/
theorem cubeRoot31_region25_last_gap (p : CubeRootParameters .saving31Over200)
    {short : Finset (Finset (Fin 25))} {θ : Fin 25 → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short) :
    p.width ≤ θ (Fin.last 24) - θ (23 : Fin 25) := by
  let S : Finset (Fin 25) := {0, 1, 2, 3, 4, 5, 6}
  let T := insert (23 : Fin 25) S
  let U := insert (Fin.last 24) S
  have hS23 : (23 : Fin 25) ∉ S := by decide +kernel
  have hSL : Fin.last 24 ∉ S := by decide +kernel
  have hT : T ∈ short := (cubeRoot31_region25_short_iff p hθ (by decide +kernel : T.Nonempty)).mpr
    (Or.inr ⟨by decide +kernel, by decide +kernel⟩)
  have hU : U ∉ short := by
    intro h
    have h' := (cubeRoot31_region25_short_iff p hθ (by decide +kernel : U.Nonempty)).mp h
    have hNo : ¬ (U.card ≤ 7 ∨ U.card = 8 ∧ Fin.last 24 ∉ U) := by decide +kernel
    exact hNo h'
  have hTBound := hθ.2.2.2 T (mem_cubeRootNonemptyBlocks.mpr (by decide +kernel))
  have hUBound := hθ.2.2.2 U (mem_cubeRootNonemptyBlocks.mpr (by decide +kernel))
  rw [ite_eq_left hT] at hTBound
  rw [ite_eq_right hU] at hUBound
  simp only [T, roughBlockScale, Finset.sum_insert hS23] at hTBound
  simp only [U, roughBlockScale, Finset.sum_insert hSL] at hUBound
  have hWidth : p.width = p.upper - p.lower := rfl
  linarith only [hTBound, hUBound, hWidth]
/-- Computes a subset's grouped code when the final coordinate forms its own singleton group. -/
private theorem lastSingleton_blockCode {k : ℕ} (r : CubeRoot31MarkRow) (hGroup : r.groupSizes = [k, 1])
    (S : Finset (Fin (k + 1))) :
    r.blockCode (k + 1) (fun j => if h : j < k + 1 then decide ((⟨j, h⟩ : Fin (k + 1)) ∈ S) else false) =
      (S.erase (Fin.last k)).card + (k + 1) * (if Fin.last k ∈ S then 1 else 0) := by
  let selected (j : ℕ) := if h : j < k + 1 then decide ((⟨j, h⟩ : Fin (k + 1)) ∈ S) else false
  have hLow : ((List.range k).filter selected).length = (S.erase (Fin.last k)).card := by
    rw [← List.toFinset_card_of_nodup (List.nodup_range.filter selected),
      ← card_map (f := Fin.valEmbedding) (s := S.erase (Fin.last k))]
    congr 1
    ext j
    by_cases hj : j < k
    · have hj' : j < k + 1 := hj.trans (Nat.lt_succ_self k)
      simp only [List.mem_toFinset, List.mem_filter, List.mem_range, hj, true_and, selected,
        dite_eq_left hj', decide_eq_true_eq, Finset.mem_map]
      constructor
      · intro h
        refine ⟨⟨j, hj'⟩, Finset.mem_erase.mpr ⟨?_, h⟩, rfl⟩
        intro he
        exact hj.ne (congrArg Fin.val he)
      · rintro ⟨i, hi, he⟩
        exact (Fin.ext he : i = ⟨j, hj'⟩) ▸ (Finset.mem_erase.mp hi).2
    · constructor
      · intro h
        exact (hj (List.mem_range.mp (List.mem_filter.mp (List.mem_toFinset.mp h)).1)).elim
      · intro h
        obtain ⟨i, hi, he⟩ := Finset.mem_map.mp h
        have hval : i.val = j := he
        have hi' : i.val < k + 1 := i.isLt
        have hEq : i = Fin.last k := Fin.ext (by change i.val = k; omega)
        exact ((Finset.mem_erase.mp hi).1 hEq).elim
  have hHigh : ((List.range 1).filter (fun j => selected (k + j))).length =
      (if Fin.last k ∈ S then 1 else 0) := by
    have hLast : selected k = decide (Fin.last k ∈ S) := by simp [selected, Fin.last]
    rw [List.range_one]
    by_cases h : Fin.last k ∈ S <;> simp [hLast, h]
  change r.blockCode (k + 1) selected = _
  unfold CubeRoot31MarkRow.blockCode
  rw [hGroup]
  rw [ite_eq_right (by simp : ¬ ([k, 1] : List ℕ).isEmpty = true)]
  change ((List.range k).filter (fun j => selected (0 + j))).length +
    (k + 1) * (((List.range 1).filter (fun j => selected ((0 + k) + j))).length + 2 * 0) = _
  simp only [zero_add, mul_zero, add_zero, hLow, hHigh]
/-- Reads the group sizes, short-subset mask and integer coefficient of the tabulated 25-atom row. -/
private theorem region25_rowData {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 25) :
    r.groupSizes = [24, 1] ∧ r.shortBits = 4261413374 ∧ r.coefficient = -725058201582 := by
  simp only [cubeRoot31MarkRows, List.mem_singleton] at hr
  subst r
  decide +kernel
/-- Decodes the 25-atom row as the short subsets of size at most seven and the eight-element subsets avoiding the last coordinate. -/
private theorem region25_row_short_iff {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 25)
    {S : Finset (Fin 25)} (hS : S.Nonempty) :
    S ∈ r.pattern 25 ↔ S.card ≤ 7 ∨ (S.card = 8 ∧ Fin.last 24 ∉ S) := by
  obtain ⟨hGroup, hBits, _⟩ := region25_rowData hr
  have hCheck : ∀ (n : Fin 25) (b : Bool), (4261413374 : ℕ).testBit (n.val + 25 * b.toNat) = true ↔
      0 < n.val + b.toNat ∧ (n.val + b.toNat ≤ 7 ∨ (n.val + b.toNat = 8 ∧ b = false)) := by
    decide +kernel
  have hlt : (S.erase (Fin.last 24)).card < 25 :=
    (Finset.card_le_card (s := S.erase (Fin.last 24)) (t := univ.erase (Fin.last 24))
      (Finset.erase_subset_erase _ (subset_univ S))).trans_lt (by simp [card_erase_of_mem])
  let n : Fin 25 := ⟨(S.erase (Fin.last 24)).card, hlt⟩
  have hPos : 0 < S.card := Finset.card_pos.mpr hS
  simp only [CubeRoot31MarkRow.pattern, Finset.mem_filter, mem_cubeRootNonemptyBlocks, hS, true_and,
    CubeRoot31MarkRow.shortBlock, lastSingleton_blockCode r hGroup, hBits]
  by_cases h : Fin.last 24 ∈ S
  · have hCard : n.val + 1 = S.card := card_erase_add_one h
    have hCase := hCheck n true
    simp only [Bool.toNat_true, hCard, Nat.mul_one, Bool.true_eq_false, and_false, or_false,
      hPos, true_and] at hCase
    rw [ite_eq_left h]
    simpa only [Nat.mul_one, not_true_eq_false, h, and_false, or_false, n] using hCase
  · have hCard : n.val = S.card := by dsimp only [n]; rw [Finset.erase_eq_of_notMem h]
    have hCase := hCheck n false
    simp only [Bool.toNat_false, mul_zero, add_zero, hCard, hPos, true_and, and_true] at hCase
    rw [ite_eq_right h, Finset.erase_eq_of_notMem h]
    simpa only [mul_zero, add_zero, h, not_false_eq_true, and_true] using hCase
/-- Identifies the short pattern of a feasible 25-atom point with the tabulated row pattern. -/
theorem cubeRoot31_region25_pattern (p : CubeRootParameters .saving31Over200)
    {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 25)
    {short : Finset (Finset (Fin 25))} (hValid : short ∈ cubeRootBlockPatterns 25)
    {θ : Fin 25 → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short) : short = r.pattern 25 := by
  ext S
  by_cases hS : S.Nonempty
  · exact (cubeRoot31_region25_short_iff p hθ hS).trans (region25_row_short_iff hr hS).symm
  · have hNo : S ∉ short := fun h => hS (mem_cubeRootNonemptyBlocks.mp (mem_powerset.mp hValid h))
    simp only [CubeRoot31MarkRow.pattern, mem_filter, mem_cubeRootNonemptyBlocks, hNo, hS, false_and]
/-- Places each feasible 25-atom point in the closed cell of the tabulated row. -/
theorem cubeRoot31_region25_mem_cell (p : CubeRootParameters .saving31Over200)
    {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 25)
    {short : Finset (Finset (Fin 25))} (hValid : short ∈ cubeRootBlockPatterns 25)
    {θ : Fin 25 → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short) : θ ∈ r.cell 24 p 0 := by
  have hGroup := (region25_rowData hr).1
  have hEnds : r.groupEnds 24 = {Fin.last 23} := by
    unfold CubeRoot31MarkRow.groupEnds
    rw [hGroup]
    decide +kernel
  rw [CubeRoot31MarkRow.cell, ite_eq_right (by simp [hGroup]), hEnds]
  refine ⟨cubeRoot31_region25_pattern p hr hValid hθ ▸ hθ, fun a => ?_⟩
  by_cases h : a = Fin.last 23
  · subst a
    have hGap := cubeRoot31_region25_last_gap p hθ
    have hNext : (Fin.last 23).succ = Fin.last 24 := by decide +kernel
    have hPrev : (Fin.last 23).castSucc = (23 : Fin 25) := by decide +kernel
    simpa only [cubeRootGroupGap, Finset.mem_singleton, ite_true, hNext, hPrev] using sub_nonneg.mpr hGap
  · have hNot : a.succ ≠ Fin.last 24 := fun hEq => h (Fin.ext (by
      have hv := congrArg Fin.val hEq
      change a.val + 1 = 24 at hv
      change a.val = 23
      omega))
    have hUp := cubeRoot31_region25_nonlast_le p hθ hNot
    have hLow := (hθ.1 a.castSucc).1
    rw [(region25_parameters p).1] at hLow
    simp only [cubeRootGroupGap, Finset.mem_singleton, ite_eq_right h, (region25_parameters p).1]
    linarith only [hUp, hLow]

/-- For a single distinguished label, keep that label in the recurrence and
sum over the cardinality of the blocks removed from the other labels. -/
theorem partitionLogCoefficient_of_card_with_anchor {ι : Type*} [DecidableEq ι]
    (anchor : ι) (ordinary anchored value : ℕ → ℤ) {K : ℕ} (hOrdinary : ordinary 0 = 0)
    (hValue : ∀ n, 0 < n → n ≤ K → value n = anchored n -
      ∑ j ∈ range n, ((n - 1).choose j : ℤ) * (ordinary j * value (n - j)))
    {T : Finset ι} (hAnchor : anchor ∈ T) (hCard : T.card ≤ K) :
    partitionLogCoefficient (fun S => if anchor ∈ S then anchored S.card else ordinary S.card) T =
      value T.card := by
  suffices h :
      ∀ n, ∀ U : Finset ι, U.card = n → anchor ∈ U → n ≤ K →
        partitionLogCoefficient (fun S => if anchor ∈ S then anchored S.card else ordinary S.card) U =
          value n from h _ T rfl hAnchor hCard
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro U hCardU hU hK
    have hn : 0 < n := hCardU ▸ card_pos.mpr ⟨anchor, hU⟩
    have hCount := card_erase_of_mem hU
    rw [hCardU] at hCount
    rw [partitionLogCoefficient_recurrence _ hU, hValue n hn hK, ite_eq_left hU, hCardU]
    congr 1
    let F (j : ℕ) := ordinary j * value (n - j)
    calc
      _ = ∑ S ∈ (U.erase anchor).powerset.erase ∅, F S.card := by
        refine sum_congr rfl fun S hS => ?_
        obtain ⟨hNe, hSub⟩ := mem_erase.mp hS
        have hSubset := (mem_powerset.mp hSub).trans (erase_subset _ _)
        have hPos := card_pos.mpr (nonempty_iff_ne_empty.mpr hNe)
        have hCardDiff : (U \ S).card = n - S.card := by rw [card_sdiff_of_subset hSubset, hCardU]
        have hSmall : (U \ S).card < n := by omega
        have hNot : anchor ∉ S := fun h => (mem_erase.mp (mem_powerset.mp hSub h)).1 rfl
        have hKeep : anchor ∈ U \ S := mem_sdiff.mpr ⟨hU, hNot⟩
        rw [ite_eq_right hNot, ih _ hSmall _ rfl hKeep (by omega), hCardDiff]
      _ = ∑ S ∈ (U.erase anchor).powerset, F S.card :=
        sum_erase _ (by simp [F, hOrdinary])
      _ = _ := by
        rw [sum_powerset]
        simp_rw [sum_powersetCard _ _ F]
        simp [F, hCount, Nat.sub_add_cancel hn]
/-- The indicator of the admissible ordinary block sizes from one through eight. -/
private def region25_ordinaryWeight (n : ℕ) : ℤ := if 0 < n ∧ n ≤ 8 then 1 else 0
/-- The indicator of the admissible block sizes from one through seven when the block contains the last coordinate. -/
private def region25_anchoredWeight (n : ℕ) : ℤ := if 0 < n ∧ n ≤ 7 then 1 else 0
/-- Integer values of the anchored logarithmic recurrence through arity 25. -/
private def region25_logValues : List ℤ :=
  [0, 1, 0, 0, 0, 0, 0, 0, -1, 7, -27, 75, -165, 297, -429, 429, 0, -12870, 350064, -5513508,
    61523748, -540411300, 3965787540, -25223073876, 142403365962, -725058201582]
/-- Returns a tabulated logarithmic coefficient, with zero as the value outside the table. -/
private def region25_logValue (n : ℕ) : ℤ := region25_logValues[n]?.getD 0
/-- Checks the anchored logarithmic recurrence at all positive indices through 25. -/
private theorem region25_logCheck : ∀ n : Fin 26, 0 < n.val →
    region25_logValue n = region25_anchoredWeight n -
      ∑ j ∈ range n.val, ((n.val - 1).choose j : ℤ) * (region25_ordinaryWeight j * region25_logValue (n.val - j)) := by
  decide +kernel
/-- Identifies the logarithmic multiplier of the 25-atom row with its stored integer coefficient. -/
theorem cubeRoot31_region25_multiplier {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 25) :
    cubeRootPatternMultiplier (r.pattern 25) = r.coefficient := by
  have hWeight (S : Finset (Fin 25)) :
      (if S ∈ r.pattern 25 then (1 : ℤ) else 0) =
        if Fin.last 24 ∈ S then region25_anchoredWeight S.card else region25_ordinaryWeight S.card := by
    by_cases hS : S.Nonempty
    · have hPos := card_pos.mpr hS
      simp only [region25_row_short_iff hr hS]
      by_cases h : Fin.last 24 ∈ S
      · simp only [h, not_true_eq_false, and_false, or_false, ite_true, region25_anchoredWeight, hPos, true_and]
      · simp only [h, not_false_eq_true, and_true, ite_false, region25_ordinaryWeight, hPos, true_and]
        simp only [show S.card ≤ 7 ∨ S.card = 8 ↔ S.card ≤ 8 by omega]
    · obtain rfl := not_nonempty_iff_eq_empty.mp hS
      simp [CubeRoot31MarkRow.pattern, mem_cubeRootNonemptyBlocks, region25_ordinaryWeight]
  change partitionLogCoefficient (fun S => if S ∈ r.pattern 25 then 1 else 0)
    (univ : Finset (Fin 25)) = _
  simp_rw [hWeight]
  rw [partitionLogCoefficient_of_card_with_anchor (Fin.last 24) region25_ordinaryWeight
    region25_anchoredWeight region25_logValue (K := 25) (by decide)
    (fun n hn hK => region25_logCheck ⟨n, by omega⟩ hn) (T := univ) (mem_univ _) (by simp),
    card_univ, Fintype.card_fin, (region25_rowData hr).2.2]
  decide +kernel
/-- Exhausts the feasible 25-atom case by a table row carrying the point, its short pattern and its multiplier. -/
theorem cubeRoot31_region25_exhaustive (p : CubeRootParameters .saving31Over200)
    {short : Finset (Finset (Fin 25))} (hValid : short ∈ cubeRootBlockPatterns 25)
    {θ : Fin 25 → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short) :
    ∃ r ∈ cubeRoot31MarkRows 25, short = r.pattern 25 ∧
      cubeRootPatternMultiplier short = r.coefficient ∧ θ ∈ r.cell 24 p 0 := by
  obtain ⟨r, hr⟩ : ∃ r, r ∈ cubeRoot31MarkRows 25 := ⟨_, List.mem_cons_self⟩
  have hPattern := cubeRoot31_region25_pattern p hr hValid hθ
  refine ⟨r, hr, hPattern, ?_, cubeRoot31_region25_mem_cell p hr hValid hθ⟩
  rw [hPattern, cubeRoot31_region25_multiplier hr]

end LeanGoldbach
