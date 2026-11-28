/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootClosedRegionCertificate
import LeanGoldbach.CubeRootMarkRow
import LeanGoldbach.CubeRootPartitionRecurrence
import Mathlib.Combinatorics.Colex

/-! Closed-region certificates for the labelled layers of the 31/200 table. -/

noncomputable section

open Finset

namespace LeanGoldbach.CubeRootLabelledRegionCertificate
/-- Subset of coordinate labels represented by a binary key. -/
def block (k key : ℕ) : Finset (Fin k) :=
  univ.filter fun i => key.testBit i.val
/-- Binary key formed from the labels in a subset. -/
private def code {k : ℕ} (S : Finset (Fin k)) : ℕ :=
  ∑ i ∈ S, 2 ^ i.val
/-- A k-coordinate subset has a key below two to the kth power. -/
private theorem code_lt {k : ℕ} (S : Finset (Fin k)) : code S < 2 ^ k := by
  calc
    _ ≤ ∑ i : Fin k, 2 ^ i.val :=
      sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun _ _ _ => Nat.zero_le _)
    _ = 2 ^ k - 1 := by rw [Fin.sum_univ_eq_sum_range, Nat.geomSum_eq (by decide : 2 ≤ 2)]; simp
    _ < _ := Nat.sub_lt (by positivity) (by decide)
/-- The full subset has all k low bits set. -/
private theorem code_univ (k : ℕ) : code (univ : Finset (Fin k)) = 2 ^ k - 1 := by
  rw [code, Fin.sum_univ_eq_sum_range, Nat.geomSum_eq (by decide : 2 ≤ 2)]
  simp
/-- Decoding the key of a labelled subset recovers the subset. -/
private theorem block_code {k : ℕ} (S : Finset (Fin k)) : block k (code S) = S := by
  have h : (code S).bitIndices.toFinset = S.map Fin.valEmbedding := by
    simpa only [Finset.sum_map, code, Fin.valEmbedding_apply] using
      toFinset_bitIndices_sum_two_pow (S.map Fin.valEmbedding)
  ext i
  simp only [block, mem_filter, mem_univ, true_and]
  rw [← Nat.mem_bitIndices, ← List.mem_toFinset, h, Finset.mem_map]
  exact ⟨fun ⟨j, hj, he⟩ => (Fin.val_injective he) ▸ hj, fun hi => ⟨i, hi, rfl⟩⟩
/-- Short-block pattern extracted from the encoded bit table. -/
def pattern (k bits : ℕ) : Finset (Finset (Fin k)) :=
  (cubeRootNonemptyBlocks k).filter (fun S => bits.testBit (code S))
/-- For an ungrouped row the bit table gives exactly the row's decoded pattern. -/
theorem pattern_eq_row (r : CubeRoot31MarkRow) (hr : r.groupSizes = []) (k : ℕ) :
    pattern k r.shortBits = r.pattern k := by
  have hCode (S : Finset (Fin k)) : r.shortBlock S = r.shortBits.testBit (code S) := by
    unfold CubeRoot31MarkRow.shortBlock CubeRoot31MarkRow.blockCode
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
      _ = code S := by
        rw [← Fin.sum_univ_eq_sum_range]
        simp [f, code]
  simp only [pattern, CubeRoot31MarkRow.pattern, hCode]
/-- Specializes the group inequalities to single labelled coordinates with zero intergroup slack. -/
def meanInequalities (g : ℕ) : CubeRootMeanInequalities g where
  multiplicity := fun _ => 1
  selected key i := (key.testBit i.val).toNat
  gapUnits := 0
/-- Each labelled inequality's block value equals the sum over the subset decoded by its key. -/
private theorem blockValue_eq (g : ℕ) (θ : Fin (g + 1) → ℝ) (key : ℕ) :
    (meanInequalities g).blockValue θ key = roughBlockScale θ (block (g + 1) key) := by
  rw [CubeRootMeanInequalities.blockValue, roughBlockScale, block, Finset.sum_filter]
  refine Finset.sum_congr rfl fun i _ => ?_
  by_cases h : key.testBit i.val = true <;> simp [meanInequalities, h]
/-- Evaluates the width and the endpoints at the 31/200 saving. -/
private theorem window_parameters (p : CubeRootParameters .saving31Over200) :
    p.width = 7 / 200 ∧ p.lower = 31 / 100 ∧ p.upper = 69 / 200 := by
  norm_num [CubeRootParameters.width, CubeRootParameters.lower, CubeRootParameters.upper, CubeRootCase.endpoint]
/-- The singleton block in the stated closed-region configuration is short. -/
private theorem singleton_short (p : CubeRootParameters .saving31Over200)
    {k : ℕ} {short : Finset (Finset (Fin k))} {θ : Fin k → ℝ}
    (hθ : θ ∈ cubeRootClosedRegion p short) {S : Finset (Fin k)} (hCard : S.card = 1) : S ∈ short := by
  obtain ⟨i, rfl⟩ := Finset.card_eq_one.mp hCard
  by_contra hLong
  have hSide := hθ.2.2.2 {i} (mem_cubeRootNonemptyBlocks.mpr (Finset.singleton_nonempty i))
  simp only [ite_eq_right hLong, roughBlockScale, Finset.sum_singleton, (window_parameters p).2.2] at hSide
  have hTop := (hθ.1 i).2
  rw [(window_parameters p).2.1] at hTop
  linarith only [hSide, hTop]
/-- Blocks satisfying the indicated large-cardinality condition cannot be short. -/
private theorem large_not_short (p : CubeRootParameters .saving31Over200)
    {k : ℕ} {short : Finset (Finset (Fin k))} {θ : Fin k → ℝ}
    (hθ : θ ∈ cubeRootClosedRegion p short) {S : Finset (Fin k)} (hS : S.Nonempty)
    (hCard : k ≤ S.card + 2 ∨ 9 ≤ S.card) : S ∉ short := by
  intro hShort
  have hSide := hθ.2.2.2 S (mem_cubeRootNonemptyBlocks.mpr hS)
  rw [ite_eq_left hShort, (window_parameters p).2.1] at hSide
  rcases hCard with hLarge | hLarge
  · let T : Finset (Fin k) := univ \ S
    have hT : T.card ≤ 2 := by
      dsimp only [T]
      rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ, Fintype.card_fin]
      omega
    have hTReal : (T.card : ℝ) ≤ 2 := by exact_mod_cast hT
    have hSum : roughBlockScale θ T + roughBlockScale θ S = 1 :=
      (Finset.sum_sdiff (Finset.subset_univ S)).trans hθ.2.2.1
    have hTBound : roughBlockScale θ T ≤ 2 * (31 / 100) := by
      calc
        _ ≤ ∑ _ ∈ T, p.lower := Finset.sum_le_sum (fun i _ => (hθ.1 i).2)
        _ = (T.card : ℝ) * (31 / 100) := by
          rw [(window_parameters p).2.1, Finset.sum_const, nsmul_eq_mul]
        _ ≤ _ := mul_le_mul_of_nonneg_right hTReal (by norm_num)
    linarith only [hSide, hSum, hTBound]
  · have hSReal : (9 : ℝ) ≤ S.card := by exact_mod_cast hLarge
    have hLower : (9 : ℝ) * (7 / 200) ≤ roughBlockScale θ S := by
      calc
        _ ≤ (S.card : ℝ) * (7 / 200) := mul_le_mul_of_nonneg_right hSReal (by norm_num)
        _ = ∑ _ ∈ S, p.width := by
          rw [(window_parameters p).1, Finset.sum_const, nsmul_eq_mul]
        _ ≤ _ := Finset.sum_le_sum (fun i _ => (hθ.1 i).1)
    linarith only [hSide, hLower]
/-- Tests whether a binary key selects a nonempty labelled subset. -/
def isKey (g key : ℕ) : Bool := decide (block (g + 1) key).Nonempty
/-- Checks that the active leaf inequalities determine all required short and long block flags. -/
def checkLeafSigns (g active bits : ℕ) : Bool :=
  (List.range (2 ^ (g + 1))).all fun key =>
    let n := (block (g + 1) key).card
    if 2 ≤ n ∧ n + 3 ≤ g + 1 ∧ n ≤ 8 then
      active.testBit (if bits.testBit key then CubeRootMeanInequalities.shortRow g key
        else CubeRootMeanInequalities.longRow g key)
    else bits.testBit key == (n == 1)
/-- A passing leaf sign check identifies the whole short-block pattern at a point satisfying the active inequalities. -/
private theorem leafSigns_sound (p : CubeRootParameters .saving31Over200)
    {g : ℕ} {short : Finset (Finset (Fin (g + 1)))} (hValid : short ∈ cubeRootBlockPatterns (g + 1))
    {θ : Fin (g + 1) → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short) (active bits : ℕ)
    (hActive : ∀ r, active.testBit r = true → (meanInequalities g).inequalities.Holds 200 θ r)
    (hCheck : checkLeafSigns g active bits = true) : short = pattern (g + 1) bits := by
  ext S
  by_cases hS : S.Nonempty
  · let key := code S
    have hDecode : block (g + 1) key = S := block_code S
    have hSeen := List.all_eq_true.mp hCheck key (List.mem_range.mpr (code_lt S))
    rw [hDecode] at hSeen
    have hSide := hθ.2.2.2 S (mem_cubeRootNonemptyBlocks.mpr hS)
    simp only [pattern, Finset.mem_filter, mem_cubeRootNonemptyBlocks, hS, true_and]
    change S ∈ short ↔ bits.testBit key = true
    by_cases hSize : 2 ≤ S.card ∧ S.card + 3 ≤ g + 1 ∧ S.card ≤ 8
    · rw [ite_eq_left hSize] at hSeen
      have hCut := hActive _ hSeen
      by_cases hBit : bits.testBit key = true
      · simp only [hBit, ite_true] at hCut
        have hSmall := ((meanInequalities g).shortRow_iff θ key).mp hCut
        rw [blockValue_eq, hDecode] at hSmall
        have hShort : S ∈ short := by
          by_contra hLong
          rw [ite_eq_right hLong, (window_parameters p).2.2] at hSide
          linarith only [hSmall, hSide]
        exact iff_of_true hShort hBit
      · simp only [ite_eq_right hBit] at hCut
        have hLarge := ((meanInequalities g).longRow_iff θ key).mp hCut
        rw [blockValue_eq, hDecode] at hLarge
        have hLong : S ∉ short := by
          intro hShort
          rw [ite_eq_left hShort, (window_parameters p).2.1] at hSide
          linarith only [hLarge, hSide]
        exact iff_of_false hLong hBit
    · rw [ite_eq_right hSize, beq_iff_eq] at hSeen
      rw [hSeen, beq_iff_eq]
      by_cases hOne : S.card = 1
      · exact iff_of_true (singleton_short p hθ hOne) hOne
      · have hPos := Finset.card_pos.mpr hS
        exact iff_of_false (large_not_short p hθ hS (by omega)) hOne
  · have hNo : S ∉ short := fun h => hS (mem_cubeRootNonemptyBlocks.mp (mem_powerset.mp hValid h))
    simp only [pattern, Finset.mem_filter, mem_cubeRootNonemptyBlocks, hNo, hS, false_and]
/-- Validates the labelled decision tree with its short/long inequalities and certified leaf outcomes. -/
def check (g : ℕ) (accept : ℕ → Bool) (tree : ClosedRegionDecisionTree) : Bool :=
  tree.check (meanInequalities g).inequalities (CubeRootMeanInequalities.shortRow g)
    (CubeRootMeanInequalities.longRow g) (isKey g) (fun active bits => checkLeafSigns g active bits && accept bits)
    (CubeRootMeanInequalities.base g)

/-- A verified tree classifies every point of the labelled closed region,
including points where an inequality is attained. -/
theorem exists_pattern_of_check (p : CubeRootParameters .saving31Over200)
    {g : ℕ} {short : Finset (Finset (Fin (g + 1)))} (hValid : short ∈ cubeRootBlockPatterns (g + 1))
    {θ : Fin (g + 1) → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short)
    (accept : ℕ → Bool) (tree : ClosedRegionDecisionTree) (hCheck : check g accept tree = true) :
    ∃ bits, accept bits = true ∧ short = pattern (g + 1) bits := by
  let f := meanInequalities g
  have hBase : ∀ r, (CubeRootMeanInequalities.base g).testBit r = true → f.inequalities.Holds 200 θ r := by
    intro r hr
    refine f.base_holds θ ?_ ?_ (fun j => ?_) ?_ hr
    · simpa only [← (window_parameters p).1] using (hθ.1 0).1
    · simpa only [← (window_parameters p).2.1] using (hθ.1 (Fin.last g)).2
    · simpa [f, meanInequalities] using hθ.2.1 j.castSucc_le_succ
    · simpa [f, meanInequalities] using hθ.2.2.1
  refine ClosedRegionDecisionTree.sound f.inequalities (by norm_num : (0 : ℝ) < 200) θ
    (CubeRootMeanInequalities.shortRow g) (CubeRootMeanInequalities.longRow g) (isKey g)
    (fun active bits => checkLeafSigns g active bits && accept bits) ?_ ?_ tree _ hBase hCheck
  · intro key hKey
    have hNonempty : (block (g + 1) key).Nonempty := by simpa only [isKey, decide_eq_true_eq] using hKey
    have hSide := hθ.2.2.2 (block (g + 1) key) (mem_cubeRootNonemptyBlocks.mpr hNonempty)
    by_cases h : block (g + 1) key ∈ short
    · rw [ite_eq_left h, (window_parameters p).2.1, ← blockValue_eq g θ key] at hSide
      exact Or.inl ((f.shortRow_iff θ key).mpr hSide)
    · rw [ite_eq_right h, (window_parameters p).2.2, ← blockValue_eq g θ key] at hSide
      exact Or.inr ((f.longRow_iff θ key).mpr hSide)
  · intro active bits hActive hLeaf
    simp only [Bool.and_eq_true] at hLeaf
    exact ⟨bits, hLeaf.2, leafSigns_sound p hValid hθ active bits hActive hLeaf.1⟩
/-- Integer indicator of a nonempty block with its short bit set. -/
private def blockWeight {k : ℕ} (bits : ℕ) (S : Finset (Fin k)) : ℤ :=
  if S.Nonempty ∧ bits.testBit (code S) then 1 else 0
/-- Decodes one signed entry of the fixed-width packed logarithm table. -/
private def logTableEntry (width packed key : ℕ) : ℤ :=
  (↑((packed >>> (width * key)) % (2 ^ width)) : ℤ) - (↑((2 : ℕ) ^ (width - 1)) : ℤ)
/-- Checks the anchored partition-log recurrence for one labelled block. -/
private def checkLogTableBlock {k : ℕ} (bits width packed : ℕ) (T : Finset (Fin k)) : Bool :=
  if h : T.Nonempty then decide (
    logTableEntry width packed (code T) = blockWeight bits T -
      ∑ S ∈ (T.erase (T.min' h)).powerset.erase ∅,
        blockWeight bits S * logTableEntry width packed (code (T \ S)))
  else true

/-- Check a proposed partition-logarithm table against the integer recurrence. -/
def checkLogTable (k bits width packed : ℕ) (expected : ℤ) : Bool :=
  (logTableEntry width packed (2 ^ k - 1) == expected) &&
    (List.range (2 ^ k)).all (fun key => checkLogTableBlock bits width packed (block k key))
/-- The verified recurrence table gives the requested multiplier for the entire labelled pattern. -/
theorem multiplier_eq_of_checkLogTable {k bits width packed : ℕ} {expected : ℤ} (hk : 0 < k)
    (hCheck : checkLogTable k bits width packed expected = true) :
    cubeRootPatternMultiplier (pattern k bits) = expected := by
  simp only [checkLogTable, Bool.and_eq_true, beq_iff_eq, List.all_eq_true] at hCheck
  obtain ⟨hFull, hEntries⟩ := hCheck
  let f : Finset (Fin k) → ℤ := blockWeight bits
  let V (T : Finset (Fin k)) : ℤ := logTableEntry width packed (code T)
  have hRec (T : Finset (Fin k)) (hT : T.Nonempty) :
      V T = f T - ∑ S ∈ (T.erase (T.min' hT)).powerset.erase ∅, f S * V (T \ S) := by
    have h := hEntries (code T) (List.mem_range.mpr (code_lt T))
    simpa only [block_code, checkLogTableBlock, dite_eq_left hT, decide_eq_true_eq, f, V] using h
  have hEval (T : Finset (Fin k)) : T.Nonempty → partitionLogCoefficient f T = V T := by
    refine T.strongInductionOn (p := fun U => U.Nonempty → partitionLogCoefficient f U = V U) ?_
    intro U ih hU
    rw [partitionLogCoefficient_recurrence f (Finset.min'_mem U hU), hRec U hU]
    congr 1
    refine Finset.sum_congr rfl fun S hS => ?_
    obtain ⟨hNe, hMem⟩ := Finset.mem_erase.mp hS
    have hSub := Finset.mem_powerset.mp hMem
    have hRem : (U \ S).Nonempty := ⟨U.min' hU, Finset.mem_sdiff.mpr ⟨Finset.min'_mem U hU,
      fun h => (Finset.mem_erase.mp (hSub h)).1 rfl⟩⟩
    have hLess : U \ S ⊂ U := by
      obtain ⟨i, hi⟩ := Finset.nonempty_iff_ne_empty.mpr hNe
      exact (Finset.ssubset_iff_of_subset Finset.sdiff_subset).mpr
        ⟨i, Finset.mem_of_mem_erase (hSub hi), fun h => (Finset.mem_sdiff.mp h).2 hi⟩
    rw [ih _ hLess hRem]
  have : Nonempty (Fin k) := ⟨⟨0, hk⟩⟩
  calc
    _ = partitionLogCoefficient f (univ : Finset (Fin k)) := by
      simp only [cubeRootPatternMultiplier, partitionLogCoefficient, blockWeight, f, pattern, Finset.mem_filter,
        mem_cubeRootNonemptyBlocks]
      rfl
    _ = V univ := hEval _ Finset.univ_nonempty
    _ = _ := by simpa only [V, code_univ] using hFull

end LeanGoldbach.CubeRootLabelledRegionCertificate
