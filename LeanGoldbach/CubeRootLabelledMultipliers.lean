/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPartitionRecurrence
import LeanGoldbach.CubeRootMarkRowsData
import Mathlib.Combinatorics.Colex
import Mathlib.Data.Nat.Digits.Defs
import Mathlib.Tactic.Eval

/-! Evaluation of the signed coefficients of the labelled rows. -/

open Finset

namespace LeanGoldbach.CubeRoot31MarkRow
/-- Integer indicator of a nonempty subset that this row declares short. -/
private def blockWeight (r : CubeRoot31MarkRow) {k : ℕ} (S : Finset (Fin k)) : ℤ :=
  if S.Nonempty ∧ r.shortBlock S then 1 else 0
/-- Identifies the row's partition multiplier with its partition-log coefficient on all labels. -/
private theorem multiplier_eq_log (r : CubeRoot31MarkRow) (k : ℕ) :
    cubeRootPatternMultiplier (r.pattern k) = partitionLogCoefficient r.blockWeight (univ : Finset (Fin k)) := by
  simp only [cubeRootPatternMultiplier, partitionLogCoefficient, blockWeight, pattern, mem_filter,
    mem_cubeRootNonemptyBlocks]
  rfl
/-- Bitmask obtained by setting the bit of each selected label. -/
private def labelMask {k : ℕ} (S : Finset (Fin k)) : ℕ := ∑ i ∈ S, 2 ^ i.val
/-- Decodes the low k bits of an integer as a subset of k labels. -/
private def maskLabels (k t : ℕ) : Finset (Fin k) := univ.filter (fun i => t.testBit i.val)
/-- Membership of a label is exactly the corresponding set bit. -/
private theorem mem_maskLabels {k t : ℕ} {i : Fin k} : i ∈ maskLabels k t ↔ t.testBit i.val = true := by
  simp [maskLabels]
/-- The bitmask of k labels uses fewer than k+1 binary places. -/
private theorem labelMask_lt {k : ℕ} (S : Finset (Fin k)) : labelMask S < 2 ^ k := by
  calc
    _ ≤ ∑ i : Fin k, 2 ^ i.val := sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun _ _ _ => Nat.zero_le _)
    _ = 2 ^ k - 1 := by rw [Fin.sum_univ_eq_sum_range, Nat.geomSum_eq (by decide : 2 ≤ 2)]; simp
    _ < _ := Nat.sub_lt (by positivity) (by decide)
/-- Decoding a subset's mask recovers the subset. -/
private theorem maskLabels_labelMask {k : ℕ} (S : Finset (Fin k)) : maskLabels k (labelMask S) = S := by
  have h : (labelMask S).bitIndices.toFinset = S.map Fin.valEmbedding := by
    simpa only [Finset.sum_map, labelMask, Fin.valEmbedding_apply] using
      toFinset_bitIndices_sum_two_pow (S.map Fin.valEmbedding)
  ext i
  rw [mem_maskLabels, ← Nat.mem_bitIndices, ← List.mem_toFinset, h, Finset.mem_map]
  exact ⟨fun ⟨j, hj, he⟩ => (Fin.val_injective he) ▸ hj, fun hi => ⟨i, hi, rfl⟩⟩
/-- Re-encoding a mask within range recovers the integer mask. -/
private theorem labelMask_maskLabels {k t : ℕ} (ht : t < 2 ^ k) : labelMask (maskLabels k t) = t := by
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases hi : i < k
  · have h := Finset.ext_iff.mp (maskLabels_labelMask (maskLabels k t)) ⟨i, hi⟩
    simp only [mem_maskLabels] at h
    exact Bool.eq_iff_iff.mpr h
  · have hb : 2 ^ k ≤ 2 ^ i := Nat.pow_le_pow_right (by decide) (Nat.le_of_not_gt hi)
    rw [Nat.testBit_lt_two_pow ((labelMask_lt _).trans_le hb), Nat.testBit_lt_two_pow (ht.trans_le hb)]
/-- Within the valid range only mask zero decodes to the empty set. -/
private theorem maskLabels_empty_iff {k t : ℕ} (ht : t < 2 ^ k) : maskLabels k t = ∅ ↔ t = 0 := by
  refine ⟨fun h => ?_, fun h => by ext i; simp [h, mem_maskLabels]⟩
  rw [← labelMask_maskLabels ht, h, labelMask, sum_empty]
/-- Bitwise inclusion of two masks is equivalent to inclusion of their decoded subsets. -/
private theorem and_eq_iff_maskLabels_subset {k s t : ℕ} (hs : s < 2 ^ k) :
    s &&& t = s ↔ maskLabels k s ⊆ maskLabels k t := by
  constructor
  · intro h i hi
    have hBit := congrArg (fun x : ℕ => x.testBit i.val) h
    simp only [Nat.testBit_and, mem_maskLabels.mp hi, Bool.true_and] at hBit
    exact mem_maskLabels.mpr hBit
  · intro h
    apply Nat.eq_of_testBit_eq
    intro i
    rw [Nat.testBit_and]
    cases hBit : s.testBit i with
    | false => simp
    | true =>
      have hi : i < k := lt_of_not_ge fun hi => by
        rw [Nat.testBit_lt_two_pow (hs.trans_le (Nat.pow_le_pow_right (by decide) hi))] at hBit
        contradiction
      simp only [Bool.true_and]
      let j : Fin k := ⟨i, hi⟩
      exact mem_maskLabels.mp (h (show j ∈ maskLabels k s from mem_maskLabels.mpr hBit))
/-- For a submask, exclusive-or removes its selected labels from the larger mask. -/
private theorem maskLabels_xor {k s t : ℕ} (hSub : maskLabels k s ⊆ maskLabels k t) :
    maskLabels k (t ^^^ s) = maskLabels k t \ maskLabels k s := by
  ext i
  by_cases h : s.testBit i.val = true
  · simp [mem_sdiff, mem_maskLabels, h, mem_maskLabels.mp (hSub (mem_maskLabels.mpr h))]
  · have h' : s.testBit i.val = false := Bool.eq_false_iff.mpr h
    simp [mem_sdiff, mem_maskLabels, h']
/-- Labels decoded after reserving position zero for the distinguished coordinate. -/
private def tailLabels (k t : ℕ) : Finset (Fin (k + 1)) := (maskLabels k t).map (Fin.succEmb k)
/-- Decoded tail labels together with the distinguished label zero. -/
private def firstLabels (k t : ℕ) : Finset (Fin (k + 1)) := insert 0 (tailLabels k t)
/-- Shifting tail labels leaves the distinguished label absent. -/
private theorem zero_notMem_tailLabels (k t : ℕ) : 0 ∉ tailLabels k t := by
  simp [tailLabels]
/-- Removing label zero from the anchored set leaves the decoded tail. -/
private theorem firstLabels_erase_zero (k t : ℕ) : (firstLabels k t).erase 0 = tailLabels k t :=
  erase_insert (zero_notMem_tailLabels k t)
/-- Reserving the first bit doubles the tail mask. -/
private theorem tailLabels_mask {k t : ℕ} (ht : t < 2 ^ k) : labelMask (tailLabels k t) = 2 * t := by
  unfold tailLabels labelMask
  rw [sum_map]
  change (∑ i ∈ maskLabels k t, (2 : ℕ) ^ (i.val + 1)) = 2 * t
  simp_rw [pow_succ, ← sum_mul]
  change labelMask (maskLabels k t) * 2 = 2 * t
  rw [labelMask_maskLabels ht, mul_comm]
/-- The mask of the anchored set is twice the tail mask plus one. -/
private theorem firstLabels_mask {k t : ℕ} (ht : t < 2 ^ k) : labelMask (firstLabels k t) = 2 * t + 1 := by
  unfold firstLabels labelMask
  rw [sum_insert (zero_notMem_tailLabels k t)]
  change 1 + labelMask (tailLabels k t) = _
  rw [tailLabels_mask ht, add_comm]
/-- On an ungrouped row the short flag is indexed directly by the label mask. -/
private theorem shortBlock_labelMask (r : CubeRoot31MarkRow) (hr : r.groupSizes = [])
    {k : ℕ} (S : Finset (Fin k)) : r.shortBlock S = r.shortBits.testBit (labelMask S) := by
  unfold shortBlock blockCode
  simp only [hr, List.isEmpty_nil, ite_true]
  congr 1
  let f (i : ℕ) := if h : i < k then if (⟨i, h⟩ : Fin k) ∈ S then 2 ^ i else 0 else 0
  calc
    _ = ((List.range k).map f).sum := by
      congr 1
      apply List.map_congr_left
      intro i hi
      simp [f, List.mem_range.mp hi]
    _ = ∑ i ∈ range k, f i := by
      rw [← List.toFinset_range]
      exact (List.sum_toFinset f List.nodup_range).symm
    _ = labelMask S := by
      rw [← Fin.sum_univ_eq_sum_range]
      simp [f, labelMask]
/-- Removing a decoded tail subset from an anchored set takes the exclusive-or of the tail masks. -/
private theorem firstLabels_sdiff {k s t : ℕ} (hSub : maskLabels k s ⊆ maskLabels k t) :
    firstLabels k t \ tailLabels k s = firstLabels k (t ^^^ s) := by
  rw [firstLabels, insert_sdiff_of_notMem _ (zero_notMem_tailLabels k s)]
  unfold firstLabels tailLabels
  rw [← Finset.map_sdiff, maskLabels_xor hSub]
/-- Adding a submask to its exclusive-or complement restores the original mask. -/
private theorem xor_add_of_subset {k s t : ℕ} (hs : s < 2 ^ k) (ht : t < 2 ^ k)
    (hSub : maskLabels k s ⊆ maskLabels k t) : (t ^^^ s) + s = t := by
  have h := sum_sdiff hSub (f := fun i : Fin k => (2 : ℕ) ^ i.val)
  change labelMask (maskLabels k t \ maskLabels k s) + labelMask (maskLabels k s) = labelMask (maskLabels k t) at h
  rwa [← maskLabels_xor hSub, labelMask_maskLabels (Nat.xor_lt_two_pow ht hs), labelMask_maskLabels hs,
    labelMask_maskLabels ht] at h
/-- Removing a nonempty submask gives a strictly smaller mask for recursion. -/
private theorem xor_lt_of_subset {k s t : ℕ} (hs : s < 2 ^ k) (ht : t < 2 ^ k) (hs₀ : s ≠ 0)
    (hSub : maskLabels k s ⊆ maskLabels k t) : t ^^^ s < t := by
  have h := xor_add_of_subset hs ht hSub
  omega
/-- All nonzero submasks of the given k-bit tail. -/
private def submaskSet (k t : ℕ) : Finset ℕ :=
  (range (2 ^ k)).filter (fun s => s ≠ 0 ∧ s &&& t = s)
/-- Characterizes candidate recurrence terms by nonzero submask inclusion. -/
private theorem mem_submaskSet {k s t : ℕ} : s ∈ submaskSet k t ↔ s < 2 ^ k ∧ s ≠ 0 ∧ s &&& t = s := by
  simp [submaskSet]
/-- Summation over nonzero submasks equals summation over the nonempty subsets of tail labels. -/
private theorem submaskSet_sum {k t : ℕ} (F : Finset (Fin (k + 1)) → ℤ) :
    (∑ s ∈ submaskSet k t, F (tailLabels k s)) = ∑ S ∈ (tailLabels k t).powerset.erase ∅, F S := by
  classical
  refine sum_bij (fun s _ => tailLabels k s) ?_ ?_ ?_ (fun _ _ => rfl)
  · intro s hs
    obtain ⟨hRange, hNonzero, hSub⟩ := mem_submaskSet.mp hs
    exact mem_erase.mpr ⟨fun h => hNonzero ((maskLabels_empty_iff hRange).mp (map_eq_empty.mp h)),
      mem_powerset.mpr (map_subset_map.mpr ((and_eq_iff_maskLabels_subset hRange).mp hSub))⟩
  · intro s hs u hu h
    have hm := congrArg (labelMask : Finset (Fin (k + 1)) → ℕ) h
    rw [tailLabels_mask (mem_submaskSet.mp hs).1, tailLabels_mask (mem_submaskSet.mp hu).1] at hm
    omega
  · intro S hS
    obtain ⟨hNonempty, hMem⟩ := mem_erase.mp hS
    have hSub := mem_powerset.mp hMem
    let U := (maskLabels k t).filter (fun i => i.succ ∈ S)
    have hMap : U.map (Fin.succEmb k) = S := by
      ext i
      constructor
      · rintro hi
        obtain ⟨j, hj, rfl⟩ := mem_map.mp hi
        exact (mem_filter.mp hj).2
      · intro hi
        obtain ⟨j, hj, rfl⟩ := mem_map.mp (hSub hi)
        exact mem_map.mpr ⟨j, mem_filter.mpr ⟨hj, hi⟩, rfl⟩
    have hMask := labelMask_lt U
    have hU : maskLabels k (labelMask U) = U := maskLabels_labelMask U
    refine ⟨labelMask U, mem_submaskSet.mpr ⟨hMask, ?_, ?_⟩, ?_⟩
    · intro h
      have hEmpty : U = ∅ := hU ▸ (maskLabels_empty_iff hMask).mpr h
      exact hNonempty (hMap.symm.trans (by simp [hEmpty]))
    · exact (and_eq_iff_maskLabels_subset hMask).mpr (hU.symm ▸ filter_subset _ _)
    · simpa only [tailLabels, hU] using hMap
/-- Integer-valued indicator of the short flag at a given row mask. -/
private def maskWeight (r : CubeRoot31MarkRow) (s : ℕ) : ℤ := if r.shortBits.testBit s then 1 else 0
/-- Identifies the tail block's weight with the flag at the even, shifted mask. -/
private theorem blockWeight_tailLabels {r : CubeRoot31MarkRow} (hr : r.groupSizes = []) {k s : ℕ}
    (hs : s < 2 ^ k) (hs₀ : s ≠ 0) : r.blockWeight (tailLabels k s) = r.maskWeight (2 * s) := by
  have hNonempty : (tailLabels k s).Nonempty := nonempty_iff_ne_empty.mpr fun h =>
    hs₀ ((maskLabels_empty_iff hs).mp (map_eq_empty.mp h))
  simp [blockWeight, shortBlock_labelMask r hr, tailLabels_mask hs, hNonempty, maskWeight]
/-- The logarithmic coefficient of an anchored set satisfies a recurrence over its nonempty tail submasks. -/
private theorem log_firstLabels_eq {r : CubeRoot31MarkRow} (hr : r.groupSizes = []) {k t : ℕ} (ht : t < 2 ^ k) :
    partitionLogCoefficient r.blockWeight (firstLabels k t) = r.maskWeight (2 * t + 1) -
      ∑ s ∈ submaskSet k t, r.maskWeight (2 * s) *
        partitionLogCoefficient r.blockWeight (firstLabels k (t ^^^ s)) := by
  have h0 : (0 : Fin (k + 1)) ∈ firstLabels k t := mem_insert_self _ _
  rw [partitionLogCoefficient_recurrence _ h0, firstLabels_erase_zero, ← submaskSet_sum]
  congr 1
  · have hNonempty : (firstLabels k t).Nonempty := ⟨0, h0⟩
    simp [blockWeight, shortBlock_labelMask r hr, firstLabels_mask ht, hNonempty, maskWeight]
  · refine sum_congr rfl fun s hs => ?_
    obtain ⟨hRange, hNonzero, hSub⟩ := mem_submaskSet.mp hs
    rw [blockWeight_tailLabels hr hRange hNonzero, firstLabels_sdiff ((and_eq_iff_maskLabels_subset hRange).mp hSub)]
/-- Selecting the full tail together with the anchor yields all labels. -/
private theorem firstLabels_last (k : ℕ) : firstLabels k (2 ^ k - 1) = univ := by
  ext i
  refine Fin.cases ?_ (fun j => ?_) i
  · simp [firstLabels]
  · simp only [firstLabels, tailLabels, mem_insert, Fin.succ_ne_zero, false_or, mem_univ, iff_true]
    exact mem_map.mpr ⟨j, mem_maskLabels.mpr (by simp [j.isLt]), rfl⟩
/-- Enumerates the nonzero tail masks whose blocks are short in the given row. -/
private def allowedTailMasks (r : CubeRoot31MarkRow) (k : ℕ) : List ℕ :=
  (List.range (2 ^ k)).filter fun s => s != 0 && r.shortBits.testBit (2 * s)
/-- Computes one anchored logarithmic recurrence value from previously evaluated complementary masks. -/
private def maskStep (r : CubeRoot31MarkRow) (allowed : List ℕ) (value : ℕ → ℤ) (t : ℕ) : ℤ :=
  r.maskWeight (2 * t + 1) -
    allowed.foldl (fun n s => n + if s &&& t == s then value (t ^^^ s) else 0) 0
/-- An additive list fold equals the initial value plus the sum of the mapped summands. -/
private theorem foldl_add_eq_sum {R : Type} [AddCommMonoid R] (l : List ℕ) (f : ℕ → R) (n : R) :
    l.foldl (fun a s => a + f s) n = n + (l.map f).sum := by
  induction l generalizing n with
  | nil => simp
  | cons a l ih => simp [ih, add_assoc]
/-- Rewrites the executable mask step as the signed sum over its finite set of submasks. -/
private theorem maskStep_eq_sum (r : CubeRoot31MarkRow) (k t : ℕ) (value : ℕ → ℤ) :
    r.maskStep (r.allowedTailMasks k) value t =
      r.maskWeight (2 * t + 1) - ∑ s ∈ submaskSet k t, r.maskWeight (2 * s) * value (t ^^^ s) := by
  unfold maskStep
  congr 1
  unfold allowedTailMasks
  rw [foldl_add_eq_sum, zero_add, ← List.sum_toFinset _ (List.nodup_range.filter _)]
  simp only [List.toFinset_filter, List.toFinset_range, submaskSet, sum_filter]
  refine sum_congr rfl fun s _ => ?_
  by_cases hs : s = 0 <;> by_cases ht : s &&& t = s <;> cases h : r.shortBits.testBit (2 * s) <;>
    simp [hs, ht, h, maskWeight]

/-- Compute candidate values in increasing mask order. The distinguished
label is retained, so the table only needs masks on the remaining labels. -/
private def proposeTable (r : CubeRoot31MarkRow) (k : ℕ) : Array ℤ :=
  let allowed := r.allowedTailMasks k
  (List.range (2 ^ k)).foldl (fun table t =>
    table.push (r.maskStep allowed (fun s => table[s]!) t)) #[]

/-- Store the candidate table compactly for the kernel check. Each digit is
decoded as a signed value, and the check tests the integer recurrence. -/
private def packedDigit (packed t : ℕ) : ℕ := (packed >>> (20 * t)) % (2 ^ 20)
/-- Decodes a signed recurrence entry by subtracting the table's 1024 offset. -/
private def tableDigit (packed t : ℕ) : ℤ := (packedDigit packed t : ℤ) - 1024
/-- Proposes a packed table of logarithmic recurrence values for each row. -/
private def proposeTables (k : ℕ) (rows : List CubeRoot31MarkRow) : List ℕ :=
  rows.map fun r =>
    (r.proposeTable k).toList.foldr (fun v n => (v + 1024).toNat + (n <<< 20)) 0
/-- Checks the ungrouped row's terminal multiplier and all the intermediate recurrence equations. -/
private def verifyTable (k : ℕ) (r : CubeRoot31MarkRow) (packed : ℕ) : Bool :=
  let allowed := r.allowedTailMasks k
  (r.groupSizes.isEmpty && tableDigit packed (2 ^ k - 1) == r.coefficient) &&
    (List.range (2 ^ k)).all fun t => tableDigit packed t == r.maskStep allowed (tableDigit packed) t
/-- A row passing every recurrence check has exactly its recorded integer multiplier. -/
private theorem verifyTable_sound {k : ℕ} {r : CubeRoot31MarkRow} {packed : ℕ}
    (h : verifyTable k r packed = true) : cubeRootPatternMultiplier (r.pattern (k + 1)) = r.coefficient := by
  simp only [verifyTable, Bool.and_eq_true, beq_iff_eq] at h
  obtain ⟨⟨hLabelled, hLast⟩, hTable⟩ := h
  have hGroup := List.isEmpty_iff.mp hLabelled
  have hCorrect (t : ℕ) (ht : t < 2 ^ k) : tableDigit packed t =
      partitionLogCoefficient r.blockWeight (firstLabels k t) := by
    induction t using Nat.strong_induction_on with
    | h t ih =>
      have hStep := beq_iff_eq.mp ((List.all_eq_true.mp hTable) t (List.mem_range.mpr ht))
      rw [hStep, maskStep_eq_sum, log_firstLabels_eq hGroup ht]
      congr 1
      refine sum_congr rfl fun s hs => ?_
      obtain ⟨hRange, hNonzero, hSub⟩ := mem_submaskSet.mp hs
      have hlt := xor_lt_of_subset hRange ht hNonzero ((and_eq_iff_maskLabels_subset hRange).mp hSub)
      rw [ih _ hlt (hlt.trans ht)]
  have h := hCorrect (2 ^ k - 1) (Nat.sub_lt (by positivity) (by decide))
  rw [firstLabels_last, hLast] at h
  exact (multiplier_eq_log r (k + 1)).trans h.symm
/-- Checks the row and table lists in parallel, requiring equal lengths. -/
private def verifyRows (check : CubeRoot31MarkRow → ℕ → Bool) : List CubeRoot31MarkRow → List ℕ → Bool
  | [], [] => true
  | r :: rows, p :: tables => check r p && verifyRows check rows tables
  | _, _ => false
/-- Every row in a successfully checked list has a corresponding passing table. -/
private theorem verifyRows_of_mem {check : CubeRoot31MarkRow → ℕ → Bool}
    {rows : List CubeRoot31MarkRow} {tables : List ℕ} (h : verifyRows check rows tables = true)
    {r : CubeRoot31MarkRow} (hr : r ∈ rows) : ∃ p, check r p = true := by
  induction rows generalizing tables with
  | nil => simp at hr
  | cons row rows ih =>
    cases tables with
    | nil => simp [verifyRows] at h
    | cons p tables =>
      simp only [verifyRows, Bool.and_eq_true] at h
      obtain ⟨hRow, hRest⟩ := h
      rcases List.mem_cons.mp hr with rfl | hr
      · exact ⟨p, hRow⟩
      · exact ih hRest hr
/-- Packs the first K natural digits in radix two to the twentieth power. -/
private def encodeDigits (K : ℕ) (digit : ℕ → ℕ) : ℕ := Nat.ofDigits (2 ^ 20) ((List.range K).map digit)
/-- Expands the packed integer as a finite positional sum. -/
private theorem encodeDigits_eq_sum (K : ℕ) (digit : ℕ → ℕ) :
    encodeDigits K digit = ∑ i ∈ range K, digit i * (2 ^ 20 : ℕ) ^ i := by
  induction K with
  | zero => simp [encodeDigits]
  | succ K ih =>
    rw [encodeDigits, List.range_succ, List.map_append, Nat.ofDigits_append, sum_range_succ, ← encodeDigits, ih]
    simp [mul_comm]
/-- Equal digit values throughout the encoding range give the same packed integer. -/
private theorem encodeDigits_congr {K : ℕ} {u v : ℕ → ℕ} (h : ∀ i < K, u i = v i) :
    encodeDigits K u = encodeDigits K v := by
  simp only [encodeDigits_eq_sum]
  exact sum_congr rfl fun i hi => by rw [h i (mem_range.mp hi)]
/-- Packing is additive on the digit functions in this positional-sum identity. -/
private theorem encodeDigits_add (K : ℕ) (u v : ℕ → ℕ) :
    encodeDigits K (fun i => u i + v i) = encodeDigits K u + encodeDigits K v := by
  simp only [encodeDigits_eq_sum, add_mul, sum_add_distrib]
/-- Reading a packed valid digit recovers it within range and gives zero beyond the final lane. -/
private theorem packedDigit_encodeDigits {K : ℕ} {u : ℕ → ℕ} (h : ∀ i < K, u i < 2 ^ 20) (i : ℕ) :
    packedDigit (encodeDigits K u) i = if i < K then u i else 0 := by
  have hpos : 0 < (2 ^ 20 : ℕ) := by decide
  let D := (List.range K).map u
  have hD : ∀ x ∈ D, x < 2 ^ 20 := by
    intro x hx
    obtain ⟨j, hj, rfl⟩ := List.mem_map.mp hx
    exact h j (List.mem_range.mp hj)
  rw [packedDigit, Nat.shiftRight_eq_div_pow, pow_mul]
  change Nat.ofDigits (2 ^ 20) D / (2 ^ 20) ^ i % (2 ^ 20) = _
  rw [Nat.ofDigits_div_pow_eq_ofDigits_drop _ hpos _ hD]
  have hMod := Nat.ofDigits_mod_pow_eq_ofDigits_take 1 hpos (D.drop i)
    (fun x hx => hD x (List.mem_of_mem_drop hx))
  rw [pow_one] at hMod
  rw [hMod]
  by_cases hi : i < K
  · have hLen : i < D.length := by simpa [D] using hi
    rw [ite_eq_left hi, List.take_one_drop_eq_of_lt_length hLen]
    simp [D, List.getElem_range]
  · have hDrop : D.drop i = [] := List.drop_eq_nil_of_le (by simpa [D] using Nat.le_of_not_gt hi)
    simp [hDrop, hi]
/-- Bounds an encoding with K valid lanes by the Kth power of the radix. -/
private theorem encodeDigits_lt {K : ℕ} {u : ℕ → ℕ} (h : ∀ i < K, u i < 2 ^ 20) :
    encodeDigits K u < (2 ^ 20 : ℕ) ^ K := by
  unfold encodeDigits
  have hD : ∀ d ∈ (List.range K).map u, d < 2 ^ 20 := by
    intro d hd
    obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hd
    exact h i (List.mem_range.mp hi)
  simpa only [List.length_map, List.length_range] using Nat.ofDigits_lt_base_pow_length (by decide) hD
/-- Relates a bit inside a twenty-bit lane to the corresponding absolute bit of the packed integer. -/
private theorem packedDigit_testBit (p i j : ℕ) :
    (packedDigit p i).testBit j = (decide (j < 20) && p.testBit (20 * i + j)) := by
  rw [packedDigit, Nat.testBit_mod_two_pow, Nat.testBit_shiftRight]
/-- Reading a lane commutes with bitwise intersection. -/
private theorem packedDigit_and (p q i : ℕ) :
    packedDigit (p &&& q) i = packedDigit p i &&& packedDigit q i := by
  apply Nat.eq_of_testBit_eq
  intro j
  simp only [packedDigit_testBit, Nat.testBit_and]
  cases decide (j < 20) <;> simp
/-- Shifting by a multiple of twenty bits translates the lane index. -/
private theorem packedDigit_shift (p s i : ℕ) :
    packedDigit (p <<< (20 * s)) i = if s ≤ i then packedDigit p (i - s) else 0 := by
  apply Nat.eq_of_testBit_eq
  intro j
  by_cases hj : j < 20
  · rw [packedDigit_testBit, decide_eq_true_eq.mpr hj, Bool.true_and, Nat.testBit_shiftLeft]
    by_cases hs : s ≤ i
    · have he : 20 * s ≤ 20 * i + j := by omega
      have hIdx : 20 * i + j - 20 * s = 20 * (i - s) + j := by omega
      simp only [ite_eq_left hs, decide_eq_true_eq.mpr he, Bool.true_and, hIdx, packedDigit_testBit,
        decide_eq_true_eq.mpr hj]
    · have he : ¬ 20 * s ≤ 20 * i + j := by omega
      simp [hs, he]
  · by_cases hs : s ≤ i <;> simp [hs, packedDigit_testBit, hj]
/-- A zero lane has no set bits within its twenty-bit range. -/
private theorem bits_false_of_packedDigit_zero {p i j : ℕ} (h : packedDigit p i = 0) (hj : j < 20) :
    p.testBit (20 * i + j) = false := by
  simpa [packedDigit_testBit, hj] using congrArg (·.testBit j) h
/-- Vanishing of high lanes gives the size bound for the packed integer. -/
private theorem lt_lane_bound_of_packedDigit_zero {p K : ℕ} (h : ∀ i ≥ K, packedDigit p i = 0) :
    p < (2 ^ 20 : ℕ) ^ K := by
  by_contra! hLarge
  rw [← pow_mul] at hLarge
  obtain ⟨j, hj, hBit⟩ := Nat.exists_ge_and_testBit_of_ge_two_pow hLarge
  have hK : K ≤ j / 20 := by omega
  have hMod : j % 20 < 20 := Nat.mod_lt _ (by decide)
  have hDiv : 20 * (j / 20) + j % 20 = j := Nat.div_add_mod j 20
  have hf := bits_false_of_packedDigit_zero (h _ hK) hMod
  rw [hDiv, hBit] at hf
  contradiction
/-- Each extracted twenty-bit lane is strictly less than its radix. -/
private theorem packedDigit_lt (p i : ℕ) : packedDigit p i < 2 ^ 20 := Nat.mod_lt _ (by decide)
/-- Re-encoding the lanes of an integer within range recovers that integer. -/
private theorem encodeDigits_packedDigit {K p : ℕ} (hp : p < (2 ^ 20 : ℕ) ^ K) :
    encodeDigits K (packedDigit p) = p := by
  apply Nat.eq_of_testBit_eq
  intro j
  let i := j / 20
  let b := j % 20
  have hb : b < 20 := Nat.mod_lt _ (by decide)
  have hj : 20 * i + b = j := Nat.div_add_mod j 20
  by_cases hi : i < K
  · have hEq := packedDigit_encodeDigits (K := K) (fun i _ => packedDigit_lt p i) i
    simp only [ite_eq_left hi] at hEq
    simpa [packedDigit_testBit, hb, hj] using congrArg (·.testBit b) hEq
  · have he : 2 ^ (20 * K) ≤ (2 : ℕ) ^ j := Nat.pow_le_pow_right (by decide) (by dsimp [i] at hi; omega)
    have h1 : encodeDigits K (packedDigit p) < 2 ^ j :=
      (encodeDigits_lt (fun i _ => packedDigit_lt p i)).trans_le (by rwa [← pow_mul])
    have h2 : p < 2 ^ j := hp.trans_le (by rwa [← pow_mul])
    rw [Nat.testBit_lt_two_pow h1, Nat.testBit_lt_two_pow h2]
/-- Exclusive-or equals addition when the masks have no set bit in common. -/
private theorem xor_eq_add_of_disjoint {k s t : ℕ} (hs : s < 2 ^ k) (ht : t < 2 ^ k) (h : s &&& t = 0) :
    s ^^^ t = s + t := by
  have hDisj : Disjoint (maskLabels k s) (maskLabels k t) := by
    refine Finset.disjoint_left.mpr (fun i hi hj => ?_)
    have hb := congrArg (·.testBit i.val) h
    simp [Nat.testBit_and, mem_maskLabels.mp hi, mem_maskLabels.mp hj] at hb
  have hXor : maskLabels k (s ^^^ t) = maskLabels k s ∪ maskLabels k t := by
    ext i
    cases hi : s.testBit i.val <;> cases hj : t.testBit i.val <;>
      simp [mem_maskLabels, mem_union, hi, hj]
    exact Finset.disjoint_left.mp hDisj (mem_maskLabels.mpr hi) (mem_maskLabels.mpr hj)
  have hSum := sum_union hDisj (f := fun i : Fin k => (2 : ℕ) ^ i.val)
  change labelMask (maskLabels k s ∪ maskLabels k t) = labelMask (maskLabels k s) + labelMask (maskLabels k t) at hSum
  rwa [← hXor, labelMask_maskLabels (Nat.xor_lt_two_pow hs ht), labelMask_maskLabels hs,
    labelMask_maskLabels ht] at hSum
/-- Subtracting a submask leaves its disjoint exclusive-or complement. -/
private theorem submask_eq_sub_and_disjoint {k s t : ℕ} (hs : s < 2 ^ k) (ht : t < 2 ^ k)
    (hSub : s &&& t = s) : t - s = t ^^^ s ∧ (t - s) &&& s = 0 := by
  have hEq := xor_add_of_subset hs ht ((and_eq_iff_maskLabels_subset hs).mp hSub)
  have he : t - s = t ^^^ s := by omega
  refine ⟨he, ?_⟩
  rw [he, Nat.and_xor_distrib_right, Nat.and_comm t s, hSub, Nat.and_self, Nat.xor_self]
/-- Lane mask selecting tail indices disjoint from a given submask. -/
private def contributionMask (K s : ℕ) : ℕ :=
  encodeDigits K (fun t => if t &&& s == 0 then 2 ^ 20 - 1 else 0)
/-- Masks and shifts the packed table to align contributions of one submask. -/
private def packedContribution (p mask s : ℕ) : ℕ := (p &&& mask) <<< (20 * s)
/-- Evaluates a shifted contribution at a lane by reading the complementary submask. -/
private theorem packedDigit_contribution {k s : ℕ} (hs : s < 2 ^ k) (p t : ℕ) :
    packedDigit (packedContribution p (contributionMask (2 ^ k) s) s) t =
      if t < 2 ^ k ∧ s &&& t = s then packedDigit p (t ^^^ s) else 0 := by
  have hMask (i : ℕ) : packedDigit (contributionMask (2 ^ k) s) i =
      if i < 2 ^ k then (if i &&& s == 0 then 2 ^ 20 - 1 else 0) else 0 :=
    packedDigit_encodeDigits (fun i _ => by split_ifs <;> decide) i
  rw [packedContribution, packedDigit_shift]
  by_cases hSub : t < 2 ^ k ∧ s &&& t = s
  · obtain ⟨ht, hAnd⟩ := hSub
    have hle : s ≤ t := hAnd ▸ Nat.and_le_right
    obtain ⟨he, hd⟩ := submask_eq_sub_and_disjoint hs ht hAnd
    have hDiff : t - s < 2 ^ k := (Nat.sub_le ..).trans_lt ht
    simp only [ite_eq_left hle, ht, hAnd, and_self, packedDigit_and, hMask, ite_eq_left hDiff,
      hd, beq_self_eq_true, ite_true]
    rw [Nat.and_two_pow_sub_one_of_lt_two_pow (packedDigit_lt _ _), he]
  · rw [ite_eq_right hSub]
    by_cases hle : s ≤ t
    · rw [ite_eq_left hle, packedDigit_and, hMask]
      by_cases hDiff : t - s < 2 ^ k ∧ (t - s) &&& s = 0
      · have h := xor_eq_add_of_disjoint hDiff.1 hs hDiff.2
        have ht : t < 2 ^ k := by
          have hXor := Nat.xor_lt_two_pow hDiff.1 hs
          omega
        exact (hSub ⟨ht, by
          have he : t - s = t ^^^ s := by
            have hCancel : ((t - s) ^^^ s) ^^^ s = t - s := by
              rw [Nat.xor_assoc, Nat.xor_self, Nat.xor_zero]
            have hEq : (t - s) ^^^ s = t := by omega
            rw [hEq] at hCancel
            exact hCancel.symm
          have hd := hDiff.2
          rw [he, Nat.and_xor_distrib_right, Nat.and_comm t s, Nat.and_self] at hd
          have hEq := congrArg (fun n : ℕ => n ^^^ s) hd
          simpa only [Nat.xor_assoc, Nat.xor_self, Nat.xor_zero, Nat.zero_xor] using hEq⟩).elim
      · by_cases hi : t - s < 2 ^ k
        · have hn : (t - s) &&& s ≠ 0 := fun h => hDiff ⟨hi, h⟩
          simp [hi, hn]
        · simp [hi]
    · exact ite_eq_right hle
/-- Identifies the complete shifted contribution with the encoding of its lane-by-lane values. -/
private theorem packedContribution_eq_encode {k s : ℕ} (hs : s < 2 ^ k) (p : ℕ) :
    packedContribution p (contributionMask (2 ^ k) s) s =
      encodeDigits (2 ^ k) (fun t => if s &&& t = s then packedDigit p (t ^^^ s) else 0) := by
  have hBound : packedContribution p (contributionMask (2 ^ k) s) s < (2 ^ 20 : ℕ) ^ (2 ^ k) :=
    lt_lane_bound_of_packedDigit_zero (fun i hi => by simp [packedDigit_contribution hs, Nat.not_lt_of_ge hi])
  rw [← encodeDigits_packedDigit hBound]
  refine encodeDigits_congr fun i hi => ?_
  simp [packedDigit_contribution hs, hi]
/-- Precomputed list of contribution masks for all k-bit submasks. -/
private def maskCandidates (k : ℕ) : List ℕ := (List.range (2 ^ k)).map (contributionMask (2 ^ k))
/-- Accumulates all allowed submask shifts into the original packed table. -/
private def packedFold (masks : List ℕ) (allowed : List ℕ) (p : ℕ) : ℕ :=
  allowed.foldl (fun n s => n + packedContribution p masks[s]! s) p
/-- Natural-number version of the row's zero-or-one short flag. -/
private def natMaskWeight (r : CubeRoot31MarkRow) (s : ℕ) : ℕ := (r.shortBits.testBit s).toNat
/-- The natural mask weight is at most one. -/
private theorem natMaskWeight_le_one (r : CubeRoot31MarkRow) (s : ℕ) : r.natMaskWeight s ≤ 1 := by
  unfold natMaskWeight
  cases r.shortBits.testBit s <;> decide
/-- Casting the natural flag to integers recovers the signed-table mask weight. -/
private theorem natMaskWeight_cast (r : CubeRoot31MarkRow) (s : ℕ) :
    (r.natMaskWeight s : ℤ) = r.maskWeight s := by
  unfold natMaskWeight maskWeight
  cases r.shortBits.testBit s <;> rfl
/-- Sum of the permitted tail-submask contributions to a single table entry. -/
private def digitSum (r : CubeRoot31MarkRow) (k p t : ℕ) : ℕ :=
  ∑ s ∈ submaskSet k t, r.natMaskWeight (2 * s) * packedDigit p (t ^^^ s)
/-- Identifies the packed accumulation with the encoding of the entrywise recurrence sums. -/
private theorem packedFold_eq_encode (r : CubeRoot31MarkRow) (k p : ℕ) (hp : p < (2 ^ 20 : ℕ) ^ (2 ^ k)) :
    packedFold (maskCandidates k) (r.allowedTailMasks k) p =
      encodeDigits (2 ^ k) (fun t => packedDigit p t + r.digitSum k p t) := by
  unfold packedFold allowedTailMasks
  rw [foldl_add_eq_sum, ← List.sum_toFinset _ (List.nodup_range.filter _), List.toFinset_filter, List.toFinset_range,
    encodeDigits_add, encodeDigits_packedDigit hp]
  congr 1
  let C := (range (2 ^ k)).filter (fun s => s != 0 && r.shortBits.testBit (2 * s))
  let D (s t : ℕ) := if s &&& t = s then packedDigit p (t ^^^ s) else 0
  calc
    _ = ∑ s ∈ C, encodeDigits (2 ^ k) (D s) := by
      refine sum_congr rfl fun s hs => ?_
      have hRange := mem_range.mp (mem_filter.mp hs).1
      have hMask : (maskCandidates k)[s]! = contributionMask (2 ^ k) s := by
        simp [maskCandidates, List.getElem!_eq_getElem?_getD, List.getElem?_range hRange]
      rw [hMask, packedContribution_eq_encode hRange]
    _ = encodeDigits (2 ^ k) (fun t => ∑ s ∈ C, D s t) := by
      simp only [encodeDigits_eq_sum, sum_mul]
      exact sum_comm
    _ = _ := by
      refine encodeDigits_congr fun t _ => ?_
      simp only [C, D, submaskSet, digitSum, sum_filter]
      refine sum_congr rfl fun s _ => ?_
      by_cases hs : s = 0 <;> by_cases ht : s &&& t = s <;> cases hb : r.shortBits.testBit (2 * s) <;>
        simp [hs, ht, hb, natMaskWeight]
/-- Bounds each submask sum by the number of masks times the maximal allowed input digit. -/
private theorem digitSum_le (r : CubeRoot31MarkRow) (k p t : ℕ) (ht : t < 2 ^ k)
    (hP : ∀ i < 2 ^ k, packedDigit p i ≤ 2047) : r.digitSum k p t ≤ 2 ^ k * 2047 := by
  calc
    _ ≤ ∑ s ∈ submaskSet k t, 2047 := by
      refine sum_le_sum fun s hs => ?_
      have hs' := (mem_submaskSet.mp hs).1
      exact (mul_le_of_le_one_left (Nat.zero_le _) (natMaskWeight_le_one r _)).trans
        (hP _ (Nat.xor_lt_two_pow ht hs'))
    _ ≤ _ := by
      simp only [sum_const, nsmul_eq_mul]
      exact Nat.mul_le_mul_right _ (by simpa [submaskSet] using card_le_card (filter_subset _ (range (2 ^ k))))
/-- Checks the anchored recurrence and terminal row coefficient using packed arithmetic. -/
private def verifyPackedRow (k : ℕ) (masks : List ℕ) (r : CubeRoot31MarkRow) (p : ℕ) : Bool :=
  let K := 2 ^ k
  let allowed := r.allowedTailMasks k
  let background := encodeDigits K (fun _ => 1024)
  let weights := encodeDigits K (fun t => r.natMaskWeight (2 * t + 1))
  ((r.groupSizes.isEmpty && tableDigit p (K - 1) == r.coefficient) &&
    p &&& encodeDigits K (fun _ => 2047) == p) &&
      packedFold masks allowed p == weights + packedFold masks allowed background
/-- A passing packed check implies that every entry passes the individual recurrence check. -/
private theorem verifyPackedRow_sound {k : ℕ} (hk : k ≤ 8) {r : CubeRoot31MarkRow} {p : ℕ}
    (h : verifyPackedRow k (maskCandidates k) r p = true) : verifyTable k r p = true := by
  simp only [verifyPackedRow, Bool.and_eq_true, beq_iff_eq] at h
  obtain ⟨⟨⟨hLabelled, hFinal⟩, hSmall⟩, hPacked⟩ := h
  let Q := encodeDigits (2 ^ k) (fun _ => 1024)
  have hQBound : Q < (2 ^ 20 : ℕ) ^ (2 ^ k) := encodeDigits_lt (fun _ _ => by decide)
  have hQDigit {i : ℕ} (hi : i < 2 ^ k) : packedDigit Q i = 1024 := by
    dsimp only [Q]
    rw [packedDigit_encodeDigits (fun _ _ => by decide), ite_eq_left hi]
  have hPBound : p < (2 ^ 20 : ℕ) ^ (2 ^ k) :=
    (hSmall ▸ Nat.and_le_right).trans_lt (encodeDigits_lt (fun _ _ => by decide))
  have hPDigit (i : ℕ) (hi : i < 2 ^ k) : packedDigit p i ≤ 2047 := by
    have he := congrArg (fun n => packedDigit n i) hSmall
    rw [packedDigit_and, packedDigit_encodeDigits (fun _ _ => by decide), ite_eq_left hi] at he
    exact he ▸ Nat.and_le_right
  have hCount : 2 ^ k ≤ 256 := Nat.pow_le_pow_right (by decide) hk
  rw [packedFold_eq_encode r k p hPBound, packedFold_eq_encode r k Q hQBound, ← encodeDigits_add] at hPacked
  simp only [verifyTable, Bool.and_eq_true, beq_iff_eq]
  refine ⟨⟨hLabelled, hFinal⟩, List.all_eq_true.mpr (fun t ht => ?_)⟩
  have ht' := List.mem_range.mp ht
  have hL (i : ℕ) (hi : i < 2 ^ k) : packedDigit p i + r.digitSum k p i < 2 ^ 20 := by
    have hd := hPDigit i hi
    have hSum := digitSum_le r k p i hi hPDigit
    omega
  have hR (i : ℕ) (hi : i < 2 ^ k) :
      r.natMaskWeight (2 * i + 1) + (packedDigit Q i + r.digitSum k Q i) < 2 ^ 20 := by
    have hW := natMaskWeight_le_one r (2 * i + 1)
    have hSum := digitSum_le r k Q i hi (fun j hj => (hQDigit hj).trans_le (by decide))
    rw [hQDigit hi]
    omega
  have hCell := congrArg (fun n => packedDigit n t) hPacked
  rw [packedDigit_encodeDigits hL, packedDigit_encodeDigits hR, ite_eq_left ht', ite_eq_left ht'] at hCell
  have hCast := congrArg (fun n : ℕ => (n : ℤ)) hCell
  simp only [Nat.cast_add, digitSum, Nat.cast_sum, Nat.cast_mul, natMaskWeight_cast] at hCast
  have hBackground : (∑ s ∈ submaskSet k t, r.maskWeight (2 * s) * (packedDigit Q (t ^^^ s) : ℤ)) =
      ∑ s ∈ submaskSet k t, r.maskWeight (2 * s) * 1024 := by
    refine sum_congr rfl fun s hs => ?_
    rw [hQDigit (Nat.xor_lt_two_pow ht' (mem_submaskSet.mp hs).1)]
    rfl
  rw [hQDigit ht', hBackground] at hCast
  apply beq_iff_eq.mpr
  rw [maskStep_eq_sum]
  simp only [tableDigit, mul_sub, sum_sub_distrib]
  omega
/-- Verifying the packed row list gives the true labelled partition multiplier for each row. -/
private theorem verifyPackedRows_sound {k : ℕ} (hk : k ≤ 8) {masks rows tables}
    (hMasks : masks = maskCandidates k) (h : verifyRows (verifyPackedRow k masks) rows tables = true)
    {r : CubeRoot31MarkRow} (hr : r ∈ rows) : cubeRootPatternMultiplier (r.pattern (k + 1)) = r.coefficient := by
  obtain ⟨p, hp⟩ := verifyRows_of_mem h hr
  rw [hMasks] at hp
  exact verifyTable_sound (verifyPackedRow_sound hk hp)

-- Evaluation supplies candidate integers. The kernel checks the masks, digit
-- bounds, packed recurrence identity and recorded coefficient of every row.
set_option maxRecDepth 8192 in
/-- Precomputed bit masks for the supported tail arities five through eight. -/ private def labelledMasks : ℕ → List ℕ
  | 5 => eval% maskCandidates 5
  | 6 => eval% maskCandidates 6
  | 7 => eval% maskCandidates 7
  | 8 => eval% maskCandidates 8
  | _ => []

set_option maxRecDepth 8192 in
/-- Precomputed packed recurrence tables for the six- through nine-coordinate rows. -/ private def labelledTables : ℕ → List ℕ
  | 5 => eval% proposeTables 5 (cubeRoot31MarkRows 6)
  | 6 => eval% proposeTables 6 (cubeRoot31MarkRows 7)
  | 7 => eval% proposeTables 7 (cubeRoot31MarkRows 8)
  | 8 => eval% proposeTables 8 (cubeRoot31MarkRows 9)
  | _ => []

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
/-- Certifies the precomputed masks and the packed recurrence checks for the tabulated labelled rows. -/ private theorem labelledRowEvaluations (k : ℕ) (hLower : 5 ≤ k) (hUpper : k ≤ 8) :
    labelledMasks k = maskCandidates k ∧
      verifyRows (verifyPackedRow k (labelledMasks k)) (cubeRoot31MarkRows (k + 1)) (labelledTables k) = true := by
  interval_cases k <;> decide +kernel

/-- Each row in the labelled six- through nine-factor layers records the
signed multiplier of its actual short-block pattern. -/
theorem labelled_multiplier {k : ℕ} (hLower : 6 ≤ k) (hUpper : k ≤ 9) {r : CubeRoot31MarkRow}
    (hr : r ∈ cubeRoot31MarkRows k) : cubeRootPatternMultiplier (r.pattern k) = r.coefficient := by
  cases k with
  | zero => omega
  | succ k =>
    have hUpper' : k ≤ 8 := by omega
    obtain ⟨hMasks, hRows⟩ := labelledRowEvaluations k (by omega) hUpper'
    exact verifyPackedRows_sound hUpper' hMasks hRows hr

/-- The 29 labelled six-factor rows record the actual signed multipliers. -/
theorem six_multiplier {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 6) :
    cubeRootPatternMultiplier (r.pattern 6) = r.coefficient := labelled_multiplier (by decide) (by decide) hr

/-- The 132 labelled seven-factor rows record the actual signed multipliers. -/
theorem seven_multiplier {r : CubeRoot31MarkRow} (hr : r ∈ cubeRoot31MarkRows 7) :
    cubeRootPatternMultiplier (r.pattern 7) = r.coefficient := labelled_multiplier (by decide) (by decide) hr

end LeanGoldbach.CubeRoot31MarkRow
