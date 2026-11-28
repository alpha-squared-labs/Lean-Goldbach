/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootMarkRegions

/-! The distinguished-label recursion for the partition multipliers of the region table. -/

noncomputable section

open Finset

namespace LeanGoldbach

section Partitions

variable {ι : Type*} [DecidableEq ι]

/-- Restore the complementary block after restricting a partition to its complement. -/
def restorePartitionBlock {T : Finset ι} (S : Finset ι) (P : Finpartition (T \ S)) :
    Finpartition T := P.extendOfLE sdiff_subset
/-- Restoring a deleted block inserts it into the collection of partition parts. -/
theorem restorePartitionBlock_parts {T : Finset ι} (S : Finset ι) (hST : S ⊆ T) (hS : S.Nonempty)
    (P : Finpartition (T \ S)) : (restorePartitionBlock S P).parts = insert S P.parts := by
  have hLt : T \ S < T := by
    refine lt_of_le_of_ne sdiff_subset ?_
    obtain ⟨i, hi⟩ := hS
    intro h
    exact (mem_sdiff.mp (show i ∈ T \ S from h.symm ▸ hST hi)).2 hi
  rw [restorePartitionBlock, Finpartition.parts_extendOfLE_of_lt P hLt,
    Finset.sdiff_sdiff_eq_self hST]
/-- Avoiding a whole partition block removes that part from the collection. -/
theorem avoidPartitionBlock_parts {T : Finset ι} (P : Finpartition T) (S : Finset ι) (hS : S ∈ P.parts) :
    (P.avoid S).parts = P.parts.erase S := by
  ext T
  rw [Finpartition.mem_avoid]
  constructor
  · rintro ⟨B, hB, hNot, rfl⟩
    have hNe : B ≠ S := fun h => hNot (h ▸ Finset.Subset.refl S)
    have hDisjoint : Disjoint B S := P.disjoint hB hS hNe
    rw [Finset.sdiff_eq_self_of_disjoint hDisjoint]
    exact mem_erase.mpr ⟨hNe, hB⟩
  · intro hT
    obtain ⟨hNe, hT⟩ := mem_erase.mp hT
    have hDisjoint := P.disjoint hT hS hNe
    have hNot : ¬ T ⊆ S := by
      obtain ⟨i, hi⟩ := P.nonempty_of_mem_parts hT
      exact fun h => (Finset.disjoint_left.mp hDisjoint hi) (h hi)
    exact ⟨T, hT, hNot, Finset.sdiff_eq_self_of_disjoint hDisjoint⟩
/-- The deleted block is distinct from every part of the remaining partition. -/
theorem restorePartitionBlock_notMem {T : Finset ι} (S : Finset ι) (hS : S.Nonempty)
    (P : Finpartition (T \ S)) : S ∉ P.parts := by
  obtain ⟨i, hi⟩ := hS
  exact fun h => (mem_sdiff.mp (P.le h hi)).2 hi

/-- Sum over a partition with one distinguished block by choosing the block
and a partition of its complement. -/
theorem sum_partition_blocks {R : Type*} [AddCommMonoid R] (T : Finset ι)
    (F : Finpartition T → Finset ι → R) :
    (∑ P : Finpartition T, ∑ S ∈ P.parts, F P S) =
      ∑ S ∈ T.powerset.erase ∅, ∑ Q : Finpartition (T \ S),
        F (restorePartitionBlock S Q) S := by
  rw [Finset.sum_sigma' _ _ F, Finset.sum_sigma' _ _ (fun S Q => F (restorePartitionBlock S Q) S)]
  refine Finset.sum_bij' (fun a _ => ⟨a.2, a.1.avoid a.2⟩) (fun a _ => ⟨restorePartitionBlock a.1 a.2, a.1⟩)
    ?_ ?_ ?_ ?_ ?_
  · intro a ha
    have h := (mem_sigma.mp ha).2
    exact mem_sigma.mpr ⟨mem_erase.mpr ⟨a.1.ne_empty h, mem_powerset.mpr (a.1.le h)⟩, mem_univ _⟩
  · intro a ha
    have hS := nonempty_iff_ne_empty.mpr (mem_erase.mp (mem_sigma.mp ha).1).1
    exact mem_sigma.mpr ⟨mem_univ _, by rw [restorePartitionBlock_parts _ (mem_powerset.mp (mem_of_mem_erase (mem_sigma.mp ha).1)) hS]; exact mem_insert_self _ _⟩
  · rintro ⟨P, S⟩ hp
    have hS := (mem_sigma.mp hp).2
    have hEq : restorePartitionBlock S (P.avoid S) = P := by
      apply Finpartition.ext
      rw [restorePartitionBlock_parts _ (P.le hS) (P.nonempty_of_mem_parts hS), avoidPartitionBlock_parts P S hS, Finset.insert_erase hS]
    change (⟨restorePartitionBlock S (P.avoid S), S⟩ : Σ _ : Finpartition T, Finset ι) = _
    rw [hEq]
  · rintro ⟨S, Q⟩ hq
    have hS := nonempty_iff_ne_empty.mpr (mem_erase.mp (mem_sigma.mp hq).1).1
    have hST : S ⊆ T := mem_powerset.mp (mem_of_mem_erase (mem_sigma.mp hq).1)
    have hMem : S ∈ (restorePartitionBlock S Q).parts := by rw [restorePartitionBlock_parts _ hST hS]; exact mem_insert_self _ _
    have hEq : (restorePartitionBlock S Q).avoid S = Q := by
      apply Finpartition.ext
      rw [avoidPartitionBlock_parts _ S hMem, restorePartitionBlock_parts _ hST hS, Finset.erase_insert (restorePartitionBlock_notMem S hS Q)]
    change (⟨S, (restorePartitionBlock S Q).avoid S⟩ : Σ S : Finset ι, Finpartition (T \ S)) = _
    rw [hEq]
  · rintro ⟨P, S⟩ hp
    have hS := (mem_sigma.mp hp).2
    have hEq : restorePartitionBlock S (P.avoid S) = P := by
      apply Finpartition.ext
      rw [restorePartitionBlock_parts _ (P.le hS) (P.nonempty_of_mem_parts hS), avoidPartitionBlock_parts P S hS, Finset.insert_erase hS]
    change F P S = F (restorePartitionBlock S (P.avoid S)) S
    rw [hEq]
/-- Signed factorial weight for an m-block term in the convolution logarithm. -/
private def partitionLogFactor (m : ℕ) : ℤ :=
  (-1 : ℤ) ^ (m - 1) * (m - 1).factorial

/-- Partition logarithm on a subset of the labels. -/
def partitionLogCoefficient (f : Finset ι → ℤ) (T : Finset ι) : ℤ :=
  ∑ P : Finpartition T, partitionLogFactor P.parts.card * ∏ B ∈ P.parts, f B
/-- Gives the one-step cancellation identity for adjacent signed factorial weights. -/
private theorem partitionLogFactor_step {m : ℕ} (hm : 0 < m) :
    ((m - 1 : ℕ) : ℤ) * partitionLogFactor (m - 1) + partitionLogFactor m =
      if m = 1 then 1 else 0 := by
  cases m with
  | zero => omega
  | succ n =>
    cases n with
    | zero => decide
    | succ n =>
      simp [partitionLogFactor, Nat.factorial_succ, pow_succ]
      ring

/-- Strip a nonempty block not containing a fixed label. This is the integer
recurrence used to compute the multipliers of the rational certificate. -/
theorem partitionLogCoefficient_recurrence (f : Finset ι → ℤ) {T : Finset ι} {i : ι} (hi : i ∈ T) :
    partitionLogCoefficient f T = f T -
      ∑ S ∈ (T.erase i).powerset.erase ∅, f S * partitionLogCoefficient f (T \ S) := by
  classical
  let base := Finpartition.indiscrete (show T ≠ ⊥ from (show T.Nonempty from ⟨i,hi⟩).ne_empty)
  let G (P : Finpartition T) (S : Finset ι) : ℤ :=
    if i ∈ S then 0 else partitionLogFactor (P.parts.card - 1) * ∏ B ∈ P.parts, f B
  have hLocal (P : Finpartition T) :
      (∑ S ∈ P.parts, G P S) + partitionLogFactor P.parts.card * (∏ B ∈ P.parts, f B) =
        if P = base then f T else 0 := by
    obtain ⟨B, ⟨hB, hiB⟩, hUnique⟩ := P.existsUnique_mem hi
    have he (S : Finset ι) (hS : S ∈ P.parts) : i ∈ S ↔ S = B :=
      ⟨fun hiS => hUnique S ⟨hS, hiS⟩, fun h => h ▸ hiB⟩
    have hFilter : P.parts.filter (fun S => i ∉ S) = P.parts.erase B := by
      ext S
      by_cases hS : S ∈ P.parts <;> simp [hS, he, and_comm]
    have hSum : (∑ S ∈ P.parts, G P S) =
        ((P.parts.card - 1 : ℕ) : ℤ) * (partitionLogFactor (P.parts.card - 1) * ∏ B ∈ P.parts, f B) := by
      simp only [G, ← ite_not (i ∈ _) _ _ , ← Finset.sum_filter, hFilter, sum_const,
        card_erase_of_mem hB, nsmul_eq_mul]
    rw [hSum, ← mul_assoc, ← add_mul, partitionLogFactor_step (card_pos.mpr ⟨B,hB⟩)]
    by_cases hOne : P.parts.card = 1
    · obtain ⟨A, hA⟩ := card_eq_one.mp hOne
      have hAT := P.sup_parts
      rw [hA, sup_singleton, id_eq] at hAT
      subst A
      have hBase : P = base := Finpartition.ext hA
      simp [hBase, base]
    · have hNot : P ≠ base := fun h => hOne (by simp [h, base])
      simp [hOne, hNot]
  let nonempty := T.powerset.erase ∅
  have hSet : nonempty.filter (fun S => i ∉ S) = (T.erase i).powerset.erase ∅ := by
    ext S
    simp only [nonempty, mem_filter, mem_erase, mem_powerset]
    constructor
    · rintro ⟨⟨hS, hST⟩, hn⟩
      exact ⟨hS, fun j hj => mem_erase.mpr ⟨fun h => hn (h ▸ hj), hST hj⟩⟩
    · rintro ⟨hS, hST⟩
      exact ⟨⟨hS, hST.trans (erase_subset _ _)⟩, fun h => (mem_erase.mp (hST h)).1 rfl⟩
  have hTotal : (∑ P : Finpartition T, ∑ S ∈ P.parts, G P S) =
      ∑ S ∈ (T.erase i).powerset.erase ∅, f S * partitionLogCoefficient f (T \ S) := by
    rw [sum_partition_blocks, ← hSet, Finset.sum_filter]
    refine sum_congr rfl fun S hS => ?_
    obtain ⟨hn, hST⟩ := mem_erase.mp hS
    have hn' := nonempty_iff_ne_empty.mpr hn
    by_cases h : i ∈ S
    · simp [G, h]
    · simp only [G, h, ite_false, not_false_eq_true, ite_true, partitionLogCoefficient, Finset.mul_sum]
      refine sum_congr rfl fun Q _ => ?_
      rw [restorePartitionBlock_parts _ (mem_powerset.mp hST) hn', card_insert_of_notMem (restorePartitionBlock_notMem _ hn' Q),
        prod_insert (restorePartitionBlock_notMem _ hn' Q), Nat.add_sub_cancel]
      ring
  have h := Finset.sum_congr (s₁ := (univ : Finset (Finpartition T))) rfl (fun P _ => hLocal P)
  simp only [Finset.sum_add_distrib, hTotal, Finset.sum_ite_eq', mem_univ, ite_true] at h
  change _ + partitionLogCoefficient f T = f T at h
  rw [add_comm] at h
  exact eq_sub_of_add_eq h

/-- Evaluate the labelled recursion by removing blocks that avoid the least
remaining label. The depth bounds the number of remaining labels. -/
def partitionLogEval [LinearOrder ι] (f : Finset ι → ℤ) : ℕ → Finset ι → ℤ
  | 0, _ => 0
  | d + 1, T =>
    if h : T.Nonempty then
      f T - ∑ S ∈ (T.erase (T.min' h)).powerset.erase ∅,
        if f S = 0 then 0 else f S * partitionLogEval f d (T \ S)
    else 0
/-- A sufficiently deep recursive evaluation computes the signed partition-log coefficient. -/
theorem partitionLogEval_eq [LinearOrder ι] (f : Finset ι → ℤ) (d : ℕ) (T : Finset ι)
    (hT : T.Nonempty) (hd : T.card ≤ d) : partitionLogEval f d T = partitionLogCoefficient f T := by
  induction d generalizing T with
  | zero => exact False.elim ((card_pos.mpr hT).not_ge hd)
  | succ d ih =>
    rw [partitionLogEval, dite_eq_left hT, partitionLogCoefficient_recurrence f (min'_mem T hT)]
    congr 1
    refine sum_congr rfl fun S hS => ?_
    by_cases h : f S = 0
    · simp [h]
    rw [ite_eq_right h]
    obtain ⟨hNe, hSub⟩ := mem_erase.mp hS
    have hST := (mem_powerset.mp hSub).trans (erase_subset _ _)
    have hRem : (T \ S).Nonempty := ⟨T.min' hT, mem_sdiff.mpr ⟨min'_mem T hT,
      fun hi => (mem_erase.mp (mem_powerset.mp hSub hi)).1 rfl⟩⟩
    have hc := card_pos.mpr (nonempty_iff_ne_empty.mpr hNe)
    rw [ih _ hRem (by rw [card_sdiff_of_subset hST]; omega)]

/-- For a cardinality-dependent pattern the subset recursion reduces to a
binomial recursion in one variable. Only the values up to the size of T matter. -/
theorem partitionLogCoefficient_of_card (g L : ℕ → ℤ) {K : ℕ} (hg : g 0 = 0)
    (hL : ∀ n, 0 < n → n ≤ K → L n = g n -
      ∑ j ∈ range n, ((n-1).choose j : ℤ) * (g j * L (n-j)))
    {T : Finset ι} (hT : T.Nonempty) (hK : T.card ≤ K) :
    partitionLogCoefficient (fun S => g S.card) T = L T.card := by
  suffices H : ∀ n, ∀ T : Finset ι, T.card = n → T.Nonempty → n ≤ K →
      partitionLogCoefficient (fun S => g S.card) T = L n from H _ _ rfl hT hK
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro T hcT hT hK
    obtain ⟨i, hi⟩ := hT
    have hn : 0 < n := hcT ▸ card_pos.mpr ⟨i,hi⟩
    have hCount := card_erase_of_mem hi
    rw [hcT] at hCount
    rw [partitionLogCoefficient_recurrence _ hi, hL n hn hK, hcT]
    congr 1
    let F (j : ℕ) := g j * L (n-j)
    calc
      _ = ∑ S ∈ (T.erase i).powerset.erase ∅, F S.card := by
        refine sum_congr rfl fun S hS => ?_
        obtain ⟨hNe, hSub⟩ := mem_erase.mp hS
        have hST := (mem_powerset.mp hSub).trans (erase_subset _ _)
        have hPos := card_pos.mpr (nonempty_iff_ne_empty.mpr hNe)
        have hc : (T \ S).card = n - S.card := by rw [card_sdiff_of_subset hST, hcT]
        have hSmall : (T \ S).card < n := by omega
        have hRem : (T \ S).Nonempty := ⟨i, mem_sdiff.mpr ⟨hi, fun h => (mem_erase.mp (mem_powerset.mp hSub h)).1 rfl⟩⟩
        change g S.card * _ = g S.card * L (n-S.card)
        rw [ih _ hSmall _ rfl hRem (by omega), hc]
      _ = ∑ S ∈ (T.erase i).powerset, F S.card :=
        sum_erase _ (by simp [F, hg])
      _ = _ := by
        rw [sum_powerset]
        simp_rw [sum_powersetCard _ _ F]
        simp [F, hCount, Nat.sub_add_cancel hn]

end Partitions

end LeanGoldbach
