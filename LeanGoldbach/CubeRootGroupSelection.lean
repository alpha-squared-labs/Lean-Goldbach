/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootMarkRow

/-! Selection counts and their mixed-radix encoding. -/

open Finset

namespace LeanGoldbach

/-- The counts of a subset within the fibers of a group index. -/
def cubeRootGroupCounts {α β : Type*} [DecidableEq β] (index : α → β)
    (S : Finset α) (i : β) : ℕ :=
  (S.filter fun a => index a = i).card
/-- The sum of the counts in all coordinate groups equals the size of the selected subset. -/
theorem sum_cubeRootGroupCounts {α β : Type*} [Fintype β] [DecidableEq β] (index : α → β)
    (S : Finset α) : (∑ i, cubeRootGroupCounts index S i) = S.card :=
  (card_eq_sum_card_fiberwise (f := index) (s := S) (t := univ) fun a _ => mem_univ (index a)).symm
/-- Each group count is monotone under inclusion of the selected subsets. -/
theorem cubeRootGroupCounts_le {α β : Type*} [DecidableEq β] (index : α → β)
    {S T : Finset α} (hST : S ⊆ T) (i : β) : cubeRootGroupCounts index S i ≤ cubeRootGroupCounts index T i :=
  card_le_card (filter_subset_filter _ hST)
/-- Filtering the union of groupwise selections by one group recovers that group's selection. -/
theorem cubeRootGroupFilter_biUnion {α β : Type*} [DecidableEq α] [Fintype β] [DecidableEq β]
    (index : α → β) (family : β → Finset α) (hFamily : ∀ i a, a ∈ family i → index a = i) (i : β) :
    (univ.biUnion family).filter (fun a => index a = i) = family i := by
  ext a
  simp only [mem_filter, mem_biUnion, mem_univ, true_and]
  constructor
  · rintro ⟨⟨j, hj⟩, hi⟩
    exact ((hFamily j a hj).symm.trans hi) ▸ hj
  · intro ha
    exact ⟨⟨i, ha⟩, hFamily i a ha⟩

/-- Every vector of counts within the group capacities comes from a subset. -/
theorem exists_cubeRootGroupCounts_eq {α β : Type*} [DecidableEq α] [Fintype β] [DecidableEq β]
    (index : α → β) (T : Finset α) (counts : β → ℕ) (hCounts : ∀ i, counts i ≤ cubeRootGroupCounts index T i) :
    ∃ S ⊆ T, cubeRootGroupCounts index S = counts := by
  choose family hSub hCard using fun i => exists_subset_card_eq (hCounts i)
  have hFamily (i : β) (a : α) (ha : a ∈ family i) : index a = i := (mem_filter.mp (hSub i ha)).2
  refine ⟨univ.biUnion family, ?_, ?_⟩
  · intro a ha
    obtain ⟨i, _, hi⟩ := mem_biUnion.mp ha
    exact (mem_filter.mp (hSub i hi)).1
  · funext i
    rw [cubeRootGroupCounts, cubeRootGroupFilter_biUnion index family hFamily, hCard]
/-- Transporting group labels along a size equality leaves the count code unchanged. -/
theorem cubeRootGroupCountCode_cast {g h : ℕ} (e : g = h) (sizes counts : Fin g → ℕ) :
    cubeRootGroupCountCode (fun i => sizes (Fin.cast e.symm i)) (fun i => counts (Fin.cast e.symm i)) =
      cubeRootGroupCountCode sizes counts := by
  cases e
  rfl

/-- Read a group digit at a given index of a mixed-radix key. -/
def cubeRootGroupCountDigit {g : ℕ} (sizes : Fin g → ℕ) (key : ℕ) (i : Fin g) : ℕ :=
  (key / ∏ j with j < i, (sizes j + 1)) % (sizes i + 1)
/-- Each decoded digit is at most its group capacity. -/
theorem cubeRootGroupCountDigit_le {g : ℕ} (sizes : Fin g → ℕ) (key : ℕ) (i : Fin g) :
    cubeRootGroupCountDigit sizes key i ≤ sizes i :=
  Nat.le_of_lt_succ (Nat.mod_lt _ (Nat.succ_pos _))
/-- The first digit is the remainder modulo the first capacity plus one. -/
theorem cubeRootGroupCountDigit_zero {g : ℕ} (sizes : Fin (g + 1) → ℕ) (key : ℕ) :
    cubeRootGroupCountDigit sizes key 0 = key % (sizes 0 + 1) := by
  simp only [cubeRootGroupCountDigit, Fin.not_lt_zero, filter_false, prod_empty, Nat.div_one]
/-- Later digits are decoded from the quotient after removing the first digit. -/
theorem cubeRootGroupCountDigit_succ {g : ℕ} (sizes : Fin (g + 1) → ℕ) (key : ℕ) (i : Fin g) :
    cubeRootGroupCountDigit sizes key i.succ =
      cubeRootGroupCountDigit (fun j => sizes j.succ) (key / (sizes 0 + 1)) i := by
  have hPrefix : (∏ j with j < i.succ, (sizes j + 1)) =
      (sizes 0 + 1) * ∏ j with j < i, (sizes j.succ + 1) := by
    simp only [Finset.prod_filter, Fin.prod_univ_succ, Fin.succ_pos, ite_true, Fin.succ_lt_succ_iff]
  simp only [cubeRootGroupCountDigit, hPrefix, Nat.div_div_eq_div_mul]
/-- Decoding an admissible count vector's code recovers each of its entries. -/
theorem cubeRootGroupCountDigit_code {g : ℕ} (sizes counts : Fin g → ℕ)
    (hCounts : ∀ i, counts i ≤ sizes i) (i : Fin g) :
    cubeRootGroupCountDigit sizes (cubeRootGroupCountCode sizes counts) i = counts i := by
  induction g with
  | zero => exact i.elim0
  | succ g ih =>
    cases i using Fin.cases with
    | zero =>
      rw [cubeRootGroupCountDigit_zero, cubeRootGroupCountCode_succ, Nat.add_mul_mod_self_left]
      exact Nat.mod_eq_of_lt (Nat.lt_succ_of_le (hCounts 0))
    | succ i =>
      rw [cubeRootGroupCountDigit_succ, cubeRootGroupCountCode_succ,
        Nat.add_mul_div_left _ _ (Nat.succ_pos _), Nat.div_eq_of_lt (Nat.lt_succ_of_le (hCounts 0)), zero_add]
      exact ih _ _ (fun j => hCounts j.succ) i

/-- The number of possible keys includes the empty selection. -/
def cubeRootGroupKeyLimit {g : ℕ} (sizes : Fin g → ℕ) : ℕ :=
  ∏ i, (sizes i + 1)
/-- Every admissible count vector has a code below the mixed-radix key limit. -/
theorem cubeRootGroupCountCode_lt {g : ℕ} (sizes counts : Fin g → ℕ) (hCounts : ∀ i, counts i ≤ sizes i) :
    cubeRootGroupCountCode sizes counts < cubeRootGroupKeyLimit sizes := by
  induction g with
  | zero => simp [cubeRootGroupCountCode, cubeRootGroupKeyLimit]
  | succ g ih =>
    rw [cubeRootGroupCountCode_succ, cubeRootGroupKeyLimit, Fin.prod_univ_succ]
    let key := cubeRootGroupCountCode (fun i : Fin g => sizes i.succ) (fun i => counts i.succ)
    change counts 0 + (sizes 0 + 1) * key < (sizes 0 + 1) * cubeRootGroupKeyLimit (fun i => sizes i.succ)
    have hKey : key + 1 ≤ cubeRootGroupKeyLimit (fun i : Fin g => sizes i.succ) :=
      Nat.succ_le_of_lt (ih _ _ fun i => hCounts i.succ)
    calc
      _ < (sizes 0 + 1) + (sizes 0 + 1) * key := Nat.add_lt_add_right (Nat.lt_succ_of_le (hCounts 0)) _
      _ = (sizes 0 + 1) * (key + 1) := by ring
      _ ≤ _ := Nat.mul_le_mul_left _ hKey
/-- The empty selection has code zero. -/
@[simp] theorem cubeRootGroupCountCode_zero {g : ℕ} (sizes : Fin g → ℕ) :
    cubeRootGroupCountCode sizes 0 = 0 := by
  induction g with
  | zero => rfl
  | succ g ih =>
    rw [cubeRootGroupCountCode_succ]
    change 0 + (sizes 0 + 1) * cubeRootGroupCountCode (fun i : Fin g => sizes i.succ) 0 = 0
    simp only [ih, Nat.mul_zero, Nat.zero_add]
/-- The zero key decodes to the zero count vector. -/
@[simp] theorem cubeRootGroupCountDigit_zero_key {g : ℕ} (sizes : Fin g → ℕ) :
    cubeRootGroupCountDigit sizes 0 = 0 := by
  funext i
  simp [cubeRootGroupCountDigit]
/-- Re-encoding the digits of a key within range recovers the key. -/
theorem cubeRootGroupCountCode_digit {g : ℕ} (sizes : Fin g → ℕ) (key : ℕ)
    (hKey : key < cubeRootGroupKeyLimit sizes) :
    cubeRootGroupCountCode sizes (cubeRootGroupCountDigit sizes key) = key := by
  induction g generalizing key with
  | zero =>
    have h0 : key = 0 := by simpa [cubeRootGroupKeyLimit, Fin.prod_univ_zero] using hKey
    subst key
    simp only [cubeRootGroupCountDigit_zero_key, cubeRootGroupCountCode_zero]
  | succ g ih =>
    let rest (i : Fin g) := sizes i.succ
    have hRest : key / (sizes 0 + 1) < cubeRootGroupKeyLimit rest := by
      apply (Nat.div_lt_iff_lt_mul (Nat.succ_pos (sizes 0))).mpr
      simpa only [cubeRootGroupKeyLimit, Fin.prod_univ_succ, mul_comm, rest] using hKey
    rw [cubeRootGroupCountCode_succ, cubeRootGroupCountDigit_zero,
      funext (cubeRootGroupCountDigit_succ sizes key), ih rest _ hRest, Nat.mod_add_div]
/-- Componentwise addition of the indicated counts adds their mixed-radix codes. -/
private theorem groupCountCode_add {g : ℕ} (sizes counts picks : Fin g → ℕ) :
    cubeRootGroupCountCode sizes (counts + picks) =
      cubeRootGroupCountCode sizes counts + cubeRootGroupCountCode sizes picks := by
  induction g with
  | zero => simp [cubeRootGroupCountCode]
  | succ g ih =>
    simp only [cubeRootGroupCountCode_succ, Pi.add_apply]
    have hTail := ih (fun i => sizes i.succ) (fun i => counts i.succ) (fun i => picks i.succ)
    rw [show cubeRootGroupCountCode (fun i : Fin g => sizes i.succ) (fun i => counts i.succ + picks i.succ) =
      cubeRootGroupCountCode (fun i : Fin g => sizes i.succ) (fun i => counts i.succ) +
        cubeRootGroupCountCode (fun i : Fin g => sizes i.succ) (fun i => picks i.succ) from hTail]
    ring
/-- Removing a sub-selection subtracts its mixed-radix code from that of the original selection. -/
theorem cubeRootGroupCountCode_sub {g : ℕ} (sizes counts picks : Fin g → ℕ) (h : ∀ i, picks i ≤ counts i) :
    cubeRootGroupCountCode sizes (counts - picks) =
      cubeRootGroupCountCode sizes counts - cubeRootGroupCountCode sizes picks := by
  have hSum : counts - picks + picks = counts := funext fun i => Nat.sub_add_cancel (h i)
  have hCode := groupCountCode_add sizes (counts - picks) picks
  rw [hSum] at hCode
  omega

end LeanGoldbach
