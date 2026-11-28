/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPartitionRecurrence
import LeanGoldbach.CubeRootGroupSelection

/-! The partition logarithm computed from the size of each group. -/

open Finset

namespace LeanGoldbach
/-- A nonempty coordinate subset has a nonzero vector of group counts. -/
private theorem groupCounts_ne_zero {α β : Type*} [DecidableEq β] (index : α → β)
    {S : Finset α} (hS : S.Nonempty) : cubeRootGroupCounts index S ≠ 0 := by
  intro h
  obtain ⟨a, ha⟩ := hS
  have hPos : 0 < cubeRootGroupCounts index S (index a) := card_pos.mpr ⟨a, mem_filter.mpr ⟨ha, rfl⟩⟩
  simp [h] at hPos
/-- Removing a selected subset subtracts its vector of group counts. -/
private theorem groupCounts_sdiff {α β : Type*} [DecidableEq α] [DecidableEq β] (index : α → β)
    {T S : Finset α} (hSub : S ⊆ T) :
    cubeRootGroupCounts index (T \ S) = cubeRootGroupCounts index T - cubeRootGroupCounts index S := by
  funext j
  have hFilter : (T \ S).filter (fun a => index a = j) =
      T.filter (fun a => index a = j) \ S.filter (fun a => index a = j) := by
    ext a
    simp only [mem_filter, mem_sdiff]
    tauto
  simp only [cubeRootGroupCounts, Pi.sub_apply, hFilter, card_sdiff_of_subset (filter_subset_filter _ hSub)]
/-- Removing a single label decreases exactly its own group's count by one. -/
private theorem groupCounts_erase {α β : Type*} [DecidableEq α] [DecidableEq β] (index : α → β)
    {T : Finset α} {a : α} (ha : a ∈ T) (j : β) :
    cubeRootGroupCounts index (T.erase a) j = cubeRootGroupCounts index T j - if j = index a then 1 else 0 := by
  rw [← sdiff_singleton_eq_erase, groupCounts_sdiff index (singleton_subset_iff.mpr ha)]
  by_cases h : j = index a
  · subst j
    simp [cubeRootGroupCounts, Finset.filter_singleton]
  · simp [cubeRootGroupCounts, Finset.filter_singleton, h, Ne.symm h]
/-- Counts nonempty subsets with a given group-count vector by a product of binomial coefficients under the stated nonzero condition. -/
private theorem cardinality_groupCounts_fiber {α β : Type*} [DecidableEq α] [Fintype β] [DecidableEq β]
    (index : α → β) (A : Finset α) (counts : β → ℕ) (hCounts : counts ≠ 0) :
    ((A.powerset.erase ∅).filter fun S => cubeRootGroupCounts index S = counts).card =
      ∏ i, (cubeRootGroupCounts index A i).choose (counts i) := by
  classical
  let choices := Fintype.piFinset fun i => (A.filter (fun a => index a = i)).powersetCard (counts i)
  have hCard : choices.card = ∏ i, (cubeRootGroupCounts index A i).choose (counts i) := by
    simp [choices, cubeRootGroupCounts, Fintype.card_piFinset, card_powersetCard]
  rw [← hCard]
  refine card_bij (fun S _ i => S.filter (fun a => index a = i)) ?_ ?_ ?_
  · intro S hS
    obtain ⟨hPower, hCount⟩ := mem_filter.mp hS
    have hSub := mem_powerset.mp (mem_of_mem_erase hPower)
    exact Fintype.mem_piFinset.mpr fun i =>
      mem_powersetCard.mpr ⟨filter_subset_filter _ hSub, congrFun hCount i⟩
  · intro S _ T _ he
    ext a
    simpa only [mem_filter, and_true] using
      Iff.of_eq (congrArg (fun f : β → Finset α => a ∈ f (index a)) he)
  · intro family hFamily
    have hEach (i : β) := mem_powersetCard.mp (Fintype.mem_piFinset.mp hFamily i)
    let S := univ.biUnion family
    have hFiber (i : β) : S.filter (fun a => index a = i) = family i :=
      cubeRootGroupFilter_biUnion index family (fun j _ ha => (mem_filter.mp ((hEach j).1 ha)).2) i
    have hSub : S ⊆ A := by
      intro a ha
      obtain ⟨i, _, hi⟩ := mem_biUnion.mp ha
      exact (mem_filter.mp ((hEach i).1 hi)).1
    have hSize : cubeRootGroupCounts index S = counts := by
      funext i
      exact (congrArg Finset.card (hFiber i)).trans (hEach i).2
    have hNe : S ≠ ∅ := by
      intro h
      apply hCounts
      rw [← hSize, h]
      funext i
      simp [cubeRootGroupCounts]
    exact ⟨S, mem_filter.mpr ⟨mem_erase.mpr ⟨hNe, mem_powerset.mpr hSub⟩, hSize⟩, funext hFiber⟩

/-- All nonzero vectors of group selection counts within the given capacities. -/
def cubeRootGroupSelections {g : ℕ} (capacity : Fin g → ℕ) : Finset (Fin g → ℕ) :=
  (Fintype.piFinset fun i => Iic (capacity i)).erase 0
/-- Admissible group selections are exactly the nonzero vectors bounded by the capacities. -/
theorem mem_cubeRootGroupSelections {g : ℕ} {capacity counts : Fin g → ℕ} :
    counts ∈ cubeRootGroupSelections capacity ↔ counts ≠ 0 ∧ ∀ i, counts i ≤ capacity i := by
  simp only [cubeRootGroupSelections, mem_erase, Fintype.mem_piFinset, mem_Iic]
/-- Reindexes the sum over nonempty group selections by their nonzero mixed-radix keys. -/
private theorem sum_groupSelections_eq_sum_keys {g : ℕ} (capacity : Fin g → ℕ) (f : (Fin g → ℕ) → ℤ) :
    (∑ picks ∈ cubeRootGroupSelections capacity, f picks) =
      ∑ key ∈ (range (cubeRootGroupKeyLimit capacity)).erase 0, f (cubeRootGroupCountDigit capacity key) := by
  symm
  refine sum_bij (fun key _ => cubeRootGroupCountDigit capacity key) ?_ ?_ ?_ (fun _ _ => rfl)
  · intro key hKey
    obtain ⟨hne, hlt⟩ := mem_erase.mp hKey
    refine mem_cubeRootGroupSelections.mpr ⟨?_, cubeRootGroupCountDigit_le capacity key⟩
    intro hZero
    have hCode := cubeRootGroupCountCode_digit capacity key (mem_range.mp hlt)
    rw [hZero, cubeRootGroupCountCode_zero] at hCode
    exact hne hCode.symm
  · intro a ha b hb he
    rw [← cubeRootGroupCountCode_digit capacity a (mem_range.mp (mem_of_mem_erase ha)),
      ← cubeRootGroupCountCode_digit capacity b (mem_range.mp (mem_of_mem_erase hb)), he]
  · intro picks hPicks
    obtain ⟨hne, hCap⟩ := mem_cubeRootGroupSelections.mp hPicks
    let key := cubeRootGroupCountCode capacity picks
    have hDecode : cubeRootGroupCountDigit capacity key = picks := funext (cubeRootGroupCountDigit_code capacity picks hCap)
    refine ⟨key, mem_erase.mpr ⟨?_, mem_range.mpr (cubeRootGroupCountCode_lt capacity picks hCap)⟩, hDecode⟩
    intro hZero
    rw [hZero, cubeRootGroupCountDigit_zero_key] at hDecode
    exact hne hDecode.symm

/-- After one label is reserved as an anchor, its group can supply one fewer
label to a block disjoint from the anchor. -/
def cubeRootGroupAnchorCapacity {g : ℕ} (counts : Fin g → ℕ) (anchor : Fin g) (i : Fin g) : ℕ :=
  counts i - if i = anchor then 1 else 0

/-- The recurrence on count vectors is exactly the labelled partition-logarithm
recurrence after adding the binomial multiplicities of each vector. -/
theorem partitionLogCoefficient_of_groupCounts {k g : ℕ} (index : Fin k → Fin g)
    (weight value : (Fin g → ℕ) → ℤ)
    (hRec : ∀ counts, (∀ i, counts i ≤ cubeRootGroupCounts index univ i) → counts ≠ 0 →
      ∃ anchor, 0 < counts anchor ∧ value counts = weight counts -
        ∑ picks ∈ cubeRootGroupSelections (cubeRootGroupAnchorCapacity counts anchor),
          (↑(∏ i, (cubeRootGroupAnchorCapacity counts anchor i).choose (picks i)) : ℤ) *
            (weight picks * value (counts - picks))) (T : Finset (Fin k)) (hT : T.Nonempty) :
    partitionLogCoefficient (fun S => weight (cubeRootGroupCounts index S)) T =
      value (cubeRootGroupCounts index T) := by
  classical
  refine T.strongInductionOn (p := fun T => T.Nonempty →
    partitionLogCoefficient (fun S => weight (cubeRootGroupCounts index S)) T =
      value (cubeRootGroupCounts index T)) ?_ hT
  intro T ih hT
  let counts := cubeRootGroupCounts index T
  obtain ⟨anchor, hAnchor, hRec'⟩ := hRec counts (cubeRootGroupCounts_le index (subset_univ T))
    (groupCounts_ne_zero index hT)
  obtain ⟨a, ha⟩ := card_pos.mp hAnchor
  obtain ⟨ha, hAnchor⟩ := mem_filter.mp ha
  let A := T.erase a
  let cap := cubeRootGroupAnchorCapacity counts anchor
  have hCap : cubeRootGroupCounts index A = cap := by
    change cubeRootGroupCounts index A = cubeRootGroupAnchorCapacity counts anchor
    rw [← hAnchor]
    exact funext (groupCounts_erase index ha)
  let choices := A.powerset.erase ∅
  have hSub (S : Finset (Fin k)) (hS : S ∈ choices) : S ⊆ A := mem_powerset.mp (mem_of_mem_erase hS)
  have hMaps (S : Finset (Fin k)) (hS : S ∈ choices) :
      cubeRootGroupCounts index S ∈ cubeRootGroupSelections cap := by
    refine mem_cubeRootGroupSelections.mpr ⟨groupCounts_ne_zero index
      (nonempty_iff_ne_empty.mpr (mem_erase.mp hS).1), fun i => ?_⟩
    rw [← hCap]
    exact cubeRootGroupCounts_le index (hSub S hS) i
  rw [partitionLogCoefficient_recurrence _ ha, hRec']
  congr 1
  let summand (S : Finset (Fin k)) := weight (cubeRootGroupCounts index S) *
    value (counts - cubeRootGroupCounts index S)
  calc
    _ = ∑ S ∈ choices, summand S := by
      apply sum_congr rfl
      intro S hS
      have hSA := hSub S hS
      have hST := hSA.trans (erase_subset a T)
      have hLeft : (T \ S).Nonempty :=
        ⟨a, mem_sdiff.mpr ⟨ha, fun h => (mem_erase.mp (hSA h)).1 rfl⟩⟩
      obtain ⟨b, hb⟩ := nonempty_iff_ne_empty.mpr (mem_erase.mp hS).1
      have hLess : T \ S ⊂ T := (ssubset_iff_of_subset sdiff_subset).mpr
        ⟨b, hST hb, fun h => (mem_sdiff.mp h).2 hb⟩
      rw [ih _ hLess hLeft, groupCounts_sdiff index hST]
    _ = ∑ picks ∈ cubeRootGroupSelections cap, ∑ S ∈ choices with cubeRootGroupCounts index S = picks, summand S :=
      (sum_fiberwise_of_maps_to hMaps summand).symm
    _ = _ := by
      apply sum_congr rfl
      intro picks hp
      have hPick : picks ≠ 0 := (mem_cubeRootGroupSelections.mp hp).1
      rw [sum_congr rfl (fun S hS => show summand S = weight picks * value (counts - picks) by
        simp only [summand, (mem_filter.mp hS).2]), sum_const, nsmul_eq_mul,
        cardinality_groupCounts_fiber index A picks hPick, hCap]

/-- The table records short blocks by their mixed-radix keys. -/
def cubeRootGroupedBlockWeight {g : ℕ} (sizes : Fin g → ℕ) (bits : ℕ) (counts : Fin g → ℕ) : ℤ :=
  if 0 < (∑ i, counts i) ∧ bits.testBit (cubeRootGroupCountCode sizes counts) = true then 1 else 0
/-- First group with positive occupancy, used as the anchor of the logarithmic recurrence. -/
private def groupAnchor {g : ℕ} (counts : Fin g → ℕ) : Option (Fin g) :=
  (List.finRange g).find? (fun i => decide (0 < counts i))
/-- Every nonzero occupancy vector has an occupied anchor group. -/
private theorem exists_groupAnchor {g : ℕ} {counts : Fin g → ℕ} (hCounts : counts ≠ 0) :
    ∃ anchor, groupAnchor counts = some anchor ∧ 0 < counts anchor := by
  cases h : groupAnchor counts with
  | none =>
    exfalso
    apply hCounts
    funext i
    have hi := List.find?_eq_none.mp h i (List.mem_finRange i)
    exact Nat.eq_zero_of_not_pos fun hp => hi (decide_eq_true hp)
  | some anchor =>
    have hp := List.find?_some (p := fun i : Fin g => decide (0 < counts i)) h
    exact ⟨anchor, rfl, decide_eq_true_eq.mp hp⟩

/-- Compute the binomial product while reading the total and picked digits.
The anchor is indexed from one, with zero indicating that it has been passed. -/
private def groupBinomialMultiplicity : List ℕ → ℕ → ℕ → ℕ → ℕ
  | [], _, _, _ => 1
  | size :: rest, key, pickKey, anchor =>
    let radix := size + 1
    let capacity := key % radix - if 1 = anchor then 1 else 0
    let picks := pickKey % radix
    if picks ≤ capacity then
      Nat.fast_choose capacity picks * groupBinomialMultiplicity rest (key / radix) (pickKey / radix) (anchor - 1)
    else 0
/-- Expresses the encoded anchor multiplicity as a product of binomial coefficients with the anchor removed. -/
private theorem groupBinomialMultiplicity_eq_prod {g : ℕ} (sizes : Fin g → ℕ) (key pickKey anchor : ℕ) :
    groupBinomialMultiplicity (List.ofFn sizes) key pickKey anchor =
      ∏ i, (cubeRootGroupCountDigit sizes key i - if i.val + 1 = anchor then 1 else 0).choose
        (cubeRootGroupCountDigit sizes pickKey i) := by
  induction g generalizing key pickKey anchor with
  | zero => simp [groupBinomialMultiplicity, Fin.prod_univ_zero]
  | succ g ih =>
    rw [List.ofFn_succ, groupBinomialMultiplicity, Fin.prod_univ_succ, cubeRootGroupCountDigit_zero,
      cubeRootGroupCountDigit_zero]
    let radix := sizes 0 + 1
    let cap := key % radix - if 1 = anchor then 1 else 0
    let picks := pickKey % radix
    have hTail : groupBinomialMultiplicity (List.ofFn fun i : Fin g => sizes i.succ)
        (key / radix) (pickKey / radix) (anchor - 1) =
        ∏ i : Fin g, (cubeRootGroupCountDigit sizes key i.succ - if i.succ.val + 1 = anchor then 1 else 0).choose
          (cubeRootGroupCountDigit sizes pickKey i.succ) := by
      rw [ih]
      apply prod_congr rfl
      intro i _
      have he : i.val + 1 = anchor - 1 ↔ i.succ.val + 1 = anchor := by
        simp only [Fin.val_succ]
        omega
      simp only [cubeRootGroupCountDigit_succ, he, radix]
    change (if picks ≤ cap then Nat.fast_choose cap picks * _ else 0) = cap.choose picks * _
    rw [hTail]
    by_cases h : picks ≤ cap
    · simp only [h, ite_true, ← Nat.choose_eq_fast_choose]
    · simp only [h, ite_false, Nat.choose_eq_zero_of_lt (lt_of_not_ge h), zero_mul]
/-- A nonzero group-count vector has strictly positive total size. -/
private theorem groupCounts_sum_pos {g : ℕ} {counts : Fin g → ℕ} (hne : counts ≠ 0) :
    0 < ∑ i, counts i := by
  by_contra! h
  apply hne
  funext i
  exact Nat.eq_zero_of_le_zero ((single_le_sum (fun _ _ => Nat.zero_le _) (mem_univ i)).trans h)
/-- Nonzero mixed-radix keys flagged as short blocks by the row bitmap. -/
private def groupShortKeys {g : ℕ} (sizes : Fin g → ℕ) (bits : ℕ) : Finset ℕ :=
  ((range (cubeRootGroupKeyLimit sizes)).erase 0).filter fun key => bits.testBit key
/-- Selecting too many labels in any group makes the binomial multiplicity zero. -/
private theorem anchorChoose_prod_zero {g : ℕ} (cap picks : Fin g → ℕ) (h : ¬ ∀ i, picks i ≤ cap i) :
    (∏ i, (cap i).choose (picks i)) = 0 := by
  push Not at h
  obtain ⟨i, hi⟩ := h
  exact prod_eq_zero (mem_univ i) (Nat.choose_eq_zero_of_lt hi)
/-- Reindexes the anchored grouped-log recurrence as a sum over encoded short blocks. -/
private theorem groupRecurrenceSum_eq_shortKeys (sizes : List ℕ) (bits : ℕ) (values : ℕ → ℤ)
    (counts : Fin sizes.length → ℕ) (hCounts : ∀ i, counts i ≤ sizes.get i) (anchor : Fin sizes.length) :
    (∑ picks ∈ cubeRootGroupSelections (cubeRootGroupAnchorCapacity counts anchor),
      (↑(∏ i, (cubeRootGroupAnchorCapacity counts anchor i).choose (picks i)) : ℤ) *
        (cubeRootGroupedBlockWeight sizes.get bits picks * values (cubeRootGroupCountCode sizes.get (counts - picks)))) =
      ∑ pickKey ∈ groupShortKeys sizes.get bits,
        let key := cubeRootGroupCountCode sizes.get counts
        let multiplicity := groupBinomialMultiplicity sizes key pickKey (anchor.val + 1)
        if multiplicity = 0 then 0 else (multiplicity : ℤ) * values (key - pickKey) := by
  let cap := cubeRootGroupAnchorCapacity counts anchor
  let key := cubeRootGroupCountCode sizes.get counts
  have hCap (i) : cap i ≤ counts i := Nat.sub_le _ _
  have hSub : cubeRootGroupSelections cap ⊆ cubeRootGroupSelections sizes.get := by
    intro m hm
    have ⟨hne, hM⟩ := mem_cubeRootGroupSelections.mp hm
    exact mem_cubeRootGroupSelections.mpr ⟨hne, fun i => (hM i).trans ((hCap i).trans (hCounts i))⟩
  rw [sum_subset hSub (fun picks hPick hNot => ?_), sum_groupSelections_eq_sum_keys]
  swap
  · have hne := (mem_cubeRootGroupSelections.mp hPick).1
    have hNo : ¬ ∀ i, picks i ≤ cap i := fun hh => hNot (mem_cubeRootGroupSelections.mpr ⟨hne, hh⟩)
    change (↑(∏ i, (cap i).choose (picks i)) : ℤ) * _ = 0
    simp only [anchorChoose_prod_zero cap picks hNo, Int.natCast_zero, zero_mul]
  rw [groupShortKeys, sum_filter]
  refine sum_congr rfl fun pickKey hp => ?_
  obtain ⟨hpNe, hpLt⟩ := mem_erase.mp hp
  let picks := cubeRootGroupCountDigit sizes.get pickKey
  have hPickCode : cubeRootGroupCountCode sizes.get picks = pickKey :=
    cubeRootGroupCountCode_digit sizes.get pickKey (mem_range.mp hpLt)
  have hpCounts : picks ≠ 0 := by
    intro he
    rw [he, cubeRootGroupCountCode_zero] at hPickCode
    exact hpNe hPickCode.symm
  have hWeight : cubeRootGroupedBlockWeight sizes.get bits picks = (if bits.testBit pickKey then 1 else 0) := by
    simp only [cubeRootGroupedBlockWeight, hPickCode, groupCounts_sum_pos hpCounts, true_and]
  have hDigit : cubeRootGroupCountDigit sizes.get key = counts :=
    funext (cubeRootGroupCountDigit_code sizes.get counts hCounts)
  have hMult : groupBinomialMultiplicity sizes key pickKey (anchor.val + 1) = ∏ i, (cap i).choose (picks i) := by
    have hh := groupBinomialMultiplicity_eq_prod sizes.get key pickKey (anchor.val + 1)
    simpa only [List.ofFn_get, hDigit, Nat.add_right_cancel_iff, ← Fin.ext_iff, cap, cubeRootGroupAnchorCapacity, picks]
      using hh
  change (↑(∏ i, (cap i).choose (picks i)) : ℤ) *
      (cubeRootGroupedBlockWeight sizes.get bits picks * values (cubeRootGroupCountCode sizes.get (counts - picks))) =
      if bits.testBit pickKey then
        (if groupBinomialMultiplicity sizes key pickKey (anchor.val + 1) = 0 then 0 else
          (groupBinomialMultiplicity sizes key pickKey (anchor.val + 1) : ℤ) * values (key - pickKey))
      else 0
  rw [hWeight, hMult]
  by_cases hShort : bits.testBit pickKey = true
  · simp only [hShort, ite_true, one_mul]
    by_cases hCanPick : ∀ i, picks i ≤ cap i
    · rw [cubeRootGroupCountCode_sub sizes.get counts picks (fun i => (hCanPick i).trans (hCap i)), hPickCode]
      split_ifs with hZero
      · simp only [hZero, Int.natCast_zero, zero_mul]
      · rfl
    · simp only [anchorChoose_prod_zero cap picks hCanPick, Int.natCast_zero, zero_mul, ite_true]
  · simp only [hShort, Bool.false_eq_true, ite_false, zero_mul, mul_zero]
/-- List of nonzero short keys enumerated in increasing key order. -/
private def groupShortKeyList {g : ℕ} (sizes : Fin g → ℕ) (bits : ℕ) : List ℕ :=
  (List.range (cubeRootGroupKeyLimit sizes)).filter fun key => decide (key ≠ 0) && bits.testBit key
/-- The finite set of short keys is exactly the set underlying the enumerated list. -/
private theorem groupShortKeys_eq_toFinset {g : ℕ} (sizes : Fin g → ℕ) (bits : ℕ) :
    groupShortKeys sizes bits = (groupShortKeyList sizes bits).toFinset := by
  ext key
  simp only [groupShortKeys, mem_filter, mem_erase, mem_range, groupShortKeyList, List.mem_toFinset,
    List.mem_filter, List.mem_range, Bool.and_eq_true, decide_eq_true_eq, and_assoc]
  exact ⟨fun h => ⟨h.2.1, h.1, h.2.2⟩, fun h => ⟨h.2.1, h.1, h.2.2⟩⟩

/-- Read a signed integer from its fixed-width packed table. -/
def cubeRootPackedGroupLogValue (width packed key : ℕ) : ℤ :=
  (↑((packed >>> (width * key)) % (2 ^ width)) : ℤ) - (↑((2 : ℕ) ^ (width - 1)) : ℤ)

/-- Verify every nonempty count vector using the first available group as its anchor. -/
def checkCubeRootGroupLogTable (sizes : List ℕ) (bits : ℕ) (keys : List ℕ) (values : ℕ → ℤ)
    (expected : ℤ) : Bool :=
  (keys == groupShortKeyList sizes.get bits) &&
  (values (cubeRootGroupCountCode sizes.get sizes.get) == expected) &&
    (List.range (cubeRootGroupKeyLimit sizes.get)).all (fun key =>
      let counts := cubeRootGroupCountDigit sizes.get key
      match groupAnchor counts with
      | none => true
      | some anchor =>
          decide (values key = (if bits.testBit key then 1 else 0) -
            (keys.map fun pickKey =>
              let multiplicity := groupBinomialMultiplicity sizes key pickKey (anchor.val + 1)
              if multiplicity = 0 then 0 else (multiplicity : ℤ) * values (key - pickKey)).sum))
/-- A verified grouped recurrence table gives the integer partition-log multiplier on the full labelled coordinate set. -/
theorem partitionLogCoefficient_eq_of_checkCubeRootGroupLogTable {k : ℕ}
    (sizes : List ℕ) (index : Fin k → Fin sizes.length)
    (hCapacity : cubeRootGroupCounts index univ = sizes.get)
    (hk : 0 < k) {bits : ℕ} {keys : List ℕ} {values : ℕ → ℤ} {expected : ℤ}
    (hCheck : checkCubeRootGroupLogTable sizes bits keys values expected = true) :
    partitionLogCoefficient (fun S => cubeRootGroupedBlockWeight sizes.get bits (cubeRootGroupCounts index S))
      (univ : Finset (Fin k)) = expected := by
  let weight := cubeRootGroupedBlockWeight sizes.get bits
  let value (counts : Fin sizes.length → ℕ) := values (cubeRootGroupCountCode sizes.get counts)
  simp only [checkCubeRootGroupLogTable, Bool.and_eq_true, beq_iff_eq, List.all_eq_true] at hCheck
  have hKeys : keys = groupShortKeyList sizes.get bits := hCheck.1.1
  have hNodup : keys.Nodup := hKeys.symm ▸ (List.nodup_range.filter _)
  have hKeySet : (groupShortKeys sizes.get bits) = keys.toFinset := by rw [hKeys, groupShortKeys_eq_toFinset]
  have hRec (counts : Fin sizes.length → ℕ) (hCounts : ∀ i, counts i ≤ cubeRootGroupCounts index univ i)
      (hne : counts ≠ 0) :
      ∃ anchor : Fin sizes.length, 0 < counts anchor ∧ value counts = weight counts -
        ∑ picks ∈ cubeRootGroupSelections (cubeRootGroupAnchorCapacity counts anchor),
          (↑(∏ i, (cubeRootGroupAnchorCapacity counts anchor i).choose (picks i)) : ℤ) *
            (weight picks * value (counts - picks)) := by
    rw [hCapacity] at hCounts
    let key := cubeRootGroupCountCode sizes.get counts
    have hKey := cubeRootGroupCountCode_lt sizes.get counts hCounts
    have hDigit : cubeRootGroupCountDigit sizes.get key = counts :=
      funext (cubeRootGroupCountDigit_code sizes.get counts hCounts)
    obtain ⟨anchor, ha, haPos⟩ := exists_groupAnchor hne
    have hEntry := hCheck.2 key (List.mem_range.mpr hKey)
    rw [hDigit, ha, decide_eq_true_eq] at hEntry
    refine ⟨anchor, haPos, ?_⟩
    unfold value weight
    rw [groupRecurrenceSum_eq_shortKeys sizes bits values counts hCounts anchor, hKeySet, List.sum_toFinset _ hNodup]
    simp only [cubeRootGroupedBlockWeight, groupCounts_sum_pos hne, true_and]
    exact hEntry
  have hNonempty : (univ : Finset (Fin k)).Nonempty := ⟨⟨0, hk⟩, mem_univ _⟩
  rw [partitionLogCoefficient_of_groupCounts index weight value hRec univ hNonempty, hCapacity]
  exact hCheck.1.2

end LeanGoldbach
