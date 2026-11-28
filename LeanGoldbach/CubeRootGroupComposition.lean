/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootClosedGroupMeans
import LeanGoldbach.CubeRootGroupWindows
import LeanGoldbach.CubeRootGroupSelection
import Mathlib.Combinatorics.Enumerative.Composition

/-! Ordered compositions of the coordinate labels at the closed window cuts. -/

noncomputable section

open Finset

namespace LeanGoldbach

/-- The positive sizes of the consecutive groups, with a cut at each gap
strictly exceeding the chosen threshold. -/
def cubeRootGapComposition {k : ℕ} (threshold : ℝ) (θ : Fin (k + 1) → ℝ) :
    Composition (k + 1) :=
  let cuts := (univ : Finset (Fin k)).filter fun a => threshold < θ a.succ - θ a.castSucc
  ((compositionAsSetEquiv (k + 1)).symm cuts).toComposition
/-- The gap composition has a boundary exactly where consecutive coordinates differ by more than the threshold. -/
private theorem cubeRootGapComposition_mem_boundaries {k : ℕ} (threshold : ℝ)
    (θ : Fin (k + 1) → ℝ) (a : Fin k) :
    a.succ.castSucc ∈ (cubeRootGapComposition threshold θ).boundaries ↔
      threshold < θ a.succ - θ a.castSucc := by
  rw [cubeRootGapComposition, CompositionAsSet.toComposition_boundaries]
  simp [compositionAsSetEquiv, ← Fin.ext_iff]
/-- Two positions have increasing composition indices exactly when a cut lies between them. -/
private theorem composition_index_lt_iff_cut {k : ℕ} (c : Composition (k + 1))
    (i j : Fin (k + 1)) :
    c.index i < c.index j ↔ ∃ a : Fin k,
      i < a.succ ∧ a.succ ≤ j ∧ a.succ.castSucc ∈ c.boundaries := by
  constructor
  · intro h
    let b := c.sizeUpTo ((c.index i : ℕ) + 1)
    have hi : i.val < b := c.lt_sizeUpTo_index_succ i
    have hj : b ≤ j.val :=
      (c.monotone_sizeUpTo (Nat.succ_le_of_lt h)).trans (c.sizeUpTo_index_le j)
    let a : Fin k := ⟨b - 1, by have := j.isLt; omega⟩
    have ha : a.succ.val = b := by simp only [a, Fin.val_succ]; omega
    refine ⟨a, Fin.lt_def.mpr (ha ▸ hi), Fin.le_iff_val_le_val.mpr (ha ▸ hj), ?_⟩
    apply Finset.mem_map.mpr
    exact ⟨(c.index i).succ, mem_univ _, Fin.ext ha.symm⟩
  · rintro ⟨a, hia, haj, hab⟩
    obtain ⟨b, _, hb⟩ := Finset.mem_map.mp hab
    have hb' : c.sizeUpTo b = a.succ.val := congrArg Fin.val hb
    have hi : i.val < c.sizeUpTo b := hb' ▸ hia
    have hj : c.sizeUpTo b ≤ j.val := hb' ▸ haj
    have h₁ : (c.index i : ℕ) < b.val := by
      by_contra! h
      exact hi.not_ge ((c.monotone_sizeUpTo h).trans (c.sizeUpTo_index_le i))
    have h₂ : b.val ≤ (c.index j : ℕ) := by
      by_contra! h
      exact (c.lt_sizeUpTo_index_succ j).not_ge ((c.monotone_sizeUpTo h).trans hj)
    exact h₁.trans_le h₂
/-- A strict increase of coordinate group is equivalent to an intervening gap above threshold. -/
private theorem coordinateGroup_lt_iff_cut {k : ℕ} (threshold : ℝ) (θ : Fin (k + 1) → ℝ)
    (i j : Fin (k + 1)) :
    cubeRootCoordinateGroup threshold θ i < cubeRootCoordinateGroup threshold θ j ↔
      ∃ a : Fin k, i < a.succ ∧ a.succ ≤ j ∧ threshold < θ a.succ - θ a.castSucc := by
  let cuts (u : Fin (k + 1)) := (univ : Finset (Fin k)).filter
    (fun a => a.succ ≤ u ∧ threshold < θ a.succ - θ a.castSucc)
  constructor
  · intro h
    obtain ⟨a, ha, hMiss⟩ := Finset.not_subset.mp
      (show ¬ cuts j ⊆ cuts i from fun hSub => h.not_ge (card_le_card hSub))
    obtain ⟨haj, hGap⟩ := (mem_filter.mp ha).2
    refine ⟨a, lt_of_not_ge fun hai => hMiss (mem_filter.mpr ⟨mem_univ _, hai, hGap⟩), haj, hGap⟩
  · rintro ⟨a, hia, haj, hGap⟩
    have hSub : cuts i ⊆ cuts j := by
      intro b hb
      obtain ⟨_, hbi, hCut⟩ := mem_filter.mp hb
      exact mem_filter.mpr ⟨mem_univ _, hbi.trans (hia.le.trans haj), hCut⟩
    apply card_lt_card
    exact (ssubset_iff_of_subset hSub).mpr ⟨a, mem_filter.mpr ⟨mem_univ _, haj, hGap⟩,
      fun ha => hia.not_ge (mem_filter.mp ha).2.1⟩

/-- The composition and the coordinate-group count give the same ordering
of the groups. -/
theorem cubeRootGapComposition_index_lt {k : ℕ} (threshold : ℝ) (θ : Fin (k + 1) → ℝ)
    (i j : Fin (k + 1)) :
    (cubeRootGapComposition threshold θ).index i < (cubeRootGapComposition threshold θ).index j ↔
      cubeRootCoordinateGroup threshold θ i < cubeRootCoordinateGroup threshold θ j := by
  rw [composition_index_lt_iff_cut, coordinateGroup_lt_iff_cut]
  simp only [cubeRootGapComposition_mem_boundaries]
/-- The gap composition and the coordinate-group map induce the same equality of labels. -/
theorem cubeRootGapComposition_index_eq {k : ℕ} (threshold : ℝ) (θ : Fin (k + 1) → ℝ)
    (i j : Fin (k + 1)) :
    (cubeRootGapComposition threshold θ).index i = (cubeRootGapComposition threshold θ).index j ↔
      cubeRootCoordinateGroup threshold θ i = cubeRootCoordinateGroup threshold θ j := by
  simp only [le_antisymm_iff, ← not_lt, cubeRootGapComposition_index_lt]

/-- The group sizes determine the cuts of a tabulated row even when the
original tuple is on a closed boundary. -/
theorem cubeRootGapComposition_mem_cell {k : ℕ} (p : CubeRootParameters .saving31Over200)
    (r : CubeRoot31MarkRow) {threshold : ℝ} {θ : Fin (k + 1) → ℝ}
    (hSize : r.groupSizes = (cubeRootGapComposition threshold θ).blocks)
    (hCut : ∀ a : Fin k, threshold < θ a.succ - θ a.castSucc ↔
      p.width ≤ θ a.succ - θ a.castSucc)
    (hRegion : θ ∈ cubeRootClosedRegion p (r.pattern (k + 1))) : θ ∈ r.cell k p 0 := by
  let c := cubeRootGapComposition threshold θ
  have hNotNil : r.groupSizes ≠ [] := by
    intro h
    rw [hSize] at h
    exact (Nat.succ_ne_zero _) ((Composition.blocks_eq_nil _).mp h)
  rw [CubeRoot31MarkRow.cell, ite_eq_right hNotNil]
  refine ⟨hRegion, fun a => ?_⟩
  have hEnd : a ∈ r.groupEnds k ↔ a.succ.castSucc ∈ c.boundaries := by
    simp only [CubeRoot31MarkRow.groupEnds, mem_filter, mem_univ, true_and, hSize,
      Composition.boundaries, mem_map]
    constructor
    · intro h
      obtain ⟨i, hi, he⟩ := List.mem_iff_getElem.mp h
      refine ⟨⟨i, by simpa only [List.length_scanl, Composition.blocks_length] using hi⟩, Fin.ext ?_⟩
      rw [List.getElem_scanl, ← List.sum_eq_foldl] at he
      exact he
    · rintro ⟨i, hi⟩
      refine List.mem_iff_getElem.mpr ⟨i.val, by simpa only [List.length_scanl, Composition.blocks_length] using i.isLt, ?_⟩
      rw [List.getElem_scanl, ← List.sum_eq_foldl]
      exact congrArg Fin.val hi
  rw [cubeRootGapComposition_mem_boundaries, hCut] at hEnd
  unfold cubeRootGroupGap
  split_ifs with ha
  · exact sub_nonneg.mpr (hEnd.mp ha)
  · exact sub_nonneg.mpr (le_of_lt (lt_of_not_ge fun h => ha (hEnd.mpr h)))
/-- Identifies the selected labels in one composition block with the selected positions in its local indexing. -/
private theorem composition_filter_eq {n : ℕ} (c : Composition n) (S : Finset (Fin n)) (i : Fin c.length) :
    S.filter (fun a => c.index a = i) =
      ((univ : Finset (Fin (c.blocksFun i))).filter (fun j => c.embedding i j ∈ S)).map
        (c.embedding i).toEmbedding := by
  ext a
  constructor
  · intro ha
    obtain ⟨ha, hIndex⟩ := mem_filter.mp ha
    obtain ⟨j, hj⟩ := c.mem_range_embedding_iff'.mpr hIndex.symm
    exact mem_map.mpr ⟨j, mem_filter.mpr ⟨mem_univ _, hj ▸ ha⟩, hj⟩
  · intro ha
    obtain ⟨j, hj, rfl⟩ := mem_map.mp ha
    exact mem_filter.mpr ⟨(mem_filter.mp hj).2, c.index_embedding i j⟩
/-- Counting all labels in a composition block recovers its block size. -/
theorem cubeRootGroupCounts_composition_univ {n : ℕ} (c : Composition n) (i : Fin c.length) :
    cubeRootGroupCounts c.index univ i = c.blocksFun i := by
  rw [cubeRootGroupCounts, composition_filter_eq]
  simp

/-- The first label in each positive block of the composition. -/
def cubeRootCompositionRepresentative {n : ℕ} (c : Composition n) (i : Fin c.length) : Fin n :=
  c.embedding i ⟨0, c.blocks_pos (c.blocksFun_mem_blocks i)⟩
/-- The chosen representative belongs to its specified composition block. -/
@[simp] theorem cubeRootCompositionRepresentative_index {n : ℕ} (c : Composition n) (i : Fin c.length) :
    c.index (cubeRootCompositionRepresentative c i) = i :=
  c.index_embedding _ _

/-- The mass required by the minimum coordinate and the ordered group gaps,
in units of the window width. -/
def cubeRootWeightedGroupSize (rank : ℕ) : List ℕ → ℕ
  | [] => 0
  | size :: rest => rank * size + cubeRootWeightedGroupSize (rank + 1) rest
/-- The rank times total multiplicity bounds the weighted group size from below. -/
private theorem mul_sum_le_weightedGroupSize (sizes : List ℕ) (rank : ℕ) :
    rank * sizes.sum ≤ cubeRootWeightedGroupSize rank sizes := by
  induction sizes generalizing rank with
  | nil => simp [cubeRootWeightedGroupSize]
  | cons size rest ih =>
    rw [List.sum_cons, Nat.mul_add, cubeRootWeightedGroupSize]
    exact Nat.add_le_add_left ((Nat.mul_le_mul_right rest.sum (Nat.le_succ rank)).trans (ih (rank + 1))) _
/-- Writes the weighted group size as a sum of group multiplicities times their ranks. -/
private theorem weightedGroupSize_ofFn {g : ℕ} (rank : ℕ) (sizes : Fin g → ℕ) :
    cubeRootWeightedGroupSize rank (List.ofFn sizes) = ∑ i, (rank + i.val) * sizes i := by
  induction g generalizing rank with
  | zero => simp [cubeRootWeightedGroupSize, Fin.sum_univ_zero]
  | succ g ih =>
    rw [List.ofFn_succ, cubeRootWeightedGroupSize, Fin.sum_univ_succ, ih]
    simp only [Fin.val_zero, add_zero, Fin.val_succ, Nat.add_right_comm, Nat.add_assoc]

/-- Any ordered grouping of a closed tuple consumes at most 28 window-width
units when each group is charged its rank times its capacity. -/
theorem cubeRootComposition_weight_le {n : ℕ} (c : Composition n) (p : CubeRootParameters .saving31Over200)
    {short : Finset (Finset (Fin n))} {θ : Fin n → ℝ} (hRegion : θ ∈ cubeRootClosedRegion p short)
    (hGap : ∀ i j, c.index i < c.index j → p.width + θ i ≤ θ j) :
    cubeRootWeightedGroupSize 1 c.blocks ≤ 28 := by
  let rep := cubeRootCompositionRepresentative c
  have hRepLo : ∀ (m : ℕ) (i : Fin c.length), i.val = m → ((i.val : ℝ) + 1) * p.width ≤ θ (rep i) := by
    intro m
    induction m with
    | zero =>
      intro i hi
      simpa only [hi, Nat.cast_zero, zero_add, one_mul] using (hRegion.1 (rep i)).1
    | succ m ih =>
      intro i hi
      let j : Fin c.length := ⟨m, by have := i.isLt; omega⟩
      have hji : j < i := by change m < i.val; omega
      have hGap' := hGap (rep j) (rep i) (by simpa only [rep, cubeRootCompositionRepresentative_index] using hji)
      have hLo := ih j rfl
      simp only [hi, show j.val = m from rfl, Nat.cast_succ] at hLo ⊢
      nlinarith only [hGap', hLo]
  have hLo (a : Fin n) : p.width * (((c.index a).val + 1 : ℕ) : ℝ) ≤ θ a := by
    have hFirst : rep (c.index a) ≤ a := by
      simpa only [rep, cubeRootCompositionRepresentative, Fin.le_iff_val_le_val, Composition.coe_embedding,
        add_zero] using c.sizeUpTo_index_le a
    simpa only [Nat.cast_add, Nat.cast_one, mul_comm p.width] using
      (hRepLo (c.index a).val (c.index a) rfl).trans (hRegion.2.1 hFirst)
  have hSum : (∑ a : Fin n, ((c.index a).val + 1)) = cubeRootWeightedGroupSize 1 c.blocks := by
    rw [← c.ofFn_blocksFun, weightedGroupSize_ofFn, ← Finset.sum_fiberwise univ c.index (fun a => (c.index a).val + 1)]
    refine sum_congr rfl fun i _ => ?_
    have hConst (a : Fin n) (ha : a ∈ univ.filter (fun a => c.index a = i)) :
        (c.index a).val + 1 = i.val + 1 := by rw [(mem_filter.mp ha).2]
    rw [sum_congr rfl hConst, sum_const, nsmul_eq_mul]
    change cubeRootGroupCounts c.index univ i * (i.val + 1) = (1 + i.val) * c.blocksFun i
    rw [cubeRootGroupCounts_composition_univ, Nat.add_comm 1, Nat.mul_comm]
  have hMass : p.width * (cubeRootWeightedGroupSize 1 c.blocks : ℝ) ≤ 1 := by
    rw [← hSum, Nat.cast_sum, Finset.mul_sum, ← hRegion.2.2.1]
    exact Finset.sum_le_sum fun a _ => hLo a
  have hWidth : p.width = 7 / 200 := by
    norm_num [CubeRootParameters.width, CubeRootParameters.lower, CubeRootParameters.upper, CubeRootCase.endpoint]
  rw [hWidth] at hMass
  by_contra! h
  have h29 : (29 : ℝ) ≤ cubeRootWeightedGroupSize 1 c.blocks := by exact_mod_cast Nat.succ_le_of_lt h
  linarith only [hMass, h29]

/-- Enumerate ordered positive capacities with the specified total count and
remaining weighted budget. -/
def cubeRootGroupSizeCandidates : ℕ → ℕ → ℕ → ℕ → List (List ℕ)
  | 0, _, _, 0 => [[]]
  | 0, _, _, _ + 1 => []
  | fuel + 1, rank, budget, n =>
    if n = 0 then [[]] else
      if rank * n ≤ budget then
        (List.range n).flatMap fun i =>
          let size := i + 1
          if rank * size ≤ budget then
            (cubeRootGroupSizeCandidates fuel (rank + 1) (budget - rank * size) (n - size)).map ((size :: ·))
          else []
      else []
/-- The candidate enumeration includes a size vector satisfying the prescribed rank, fuel and budget constraints. -/
theorem mem_cubeRootGroupSizeCandidates (sizes : List ℕ) (rank budget fuel : ℕ)
    (hLength : sizes.length ≤ fuel) (hPos : ∀ s ∈ sizes, 0 < s)
    (hWeight : cubeRootWeightedGroupSize rank sizes ≤ budget) :
    sizes ∈ cubeRootGroupSizeCandidates fuel rank budget sizes.sum := by
  induction sizes generalizing rank budget fuel with
  | nil => cases fuel <;> simp [cubeRootGroupSizeCandidates]
  | cons size rest ih =>
    cases fuel with
    | zero => simp at hLength
    | succ fuel =>
      have hSize := hPos size List.mem_cons_self
      have hSum : size + rest.sum ≠ 0 := by omega
      have hBudget : rank * (size + rest.sum) ≤ budget :=
        (mul_sum_le_weightedGroupSize (size :: rest) rank).trans hWeight
      rw [List.sum_cons, cubeRootGroupSizeCandidates, ite_eq_right hSum, ite_eq_left hBudget, List.mem_flatMap]
      refine ⟨size - 1, List.mem_range.mpr (by omega), ?_⟩
      have hCap : rank * size ≤ budget := le_trans (Nat.le_add_right _ _) hWeight
      simp only [Nat.sub_add_cancel (show 1 ≤ size by omega), ite_eq_left hCap, Nat.add_sub_cancel_left,
        List.mem_map]
      refine ⟨rest, ih (rank + 1) (budget - rank * size) fuel (by simpa using hLength)
        (fun s hs => hPos s (List.mem_cons_of_mem _ hs)) ?_, rfl⟩
      simp only [cubeRootWeightedGroupSize] at hWeight
      omega

/-- The row's stored block code uses the actual selection count of each group. -/
theorem cubeRootGroupBlockCode {n : ℕ} (hn : 0 < n) (c : Composition n) (r : CubeRoot31MarkRow)
    (hSizes : r.groupSizes = c.blocks) (S : Finset (Fin n)) :
    r.blockCode n (fun j => if h : j < n then decide ((⟨j, h⟩ : Fin n) ∈ S) else false) =
      cubeRootGroupCountCode c.blocksFun (cubeRootGroupCounts c.index S) := by
  let selected (j : ℕ) := if h : j < n then decide ((⟨j, h⟩ : Fin n) ∈ S) else false
  change r.blockCode n selected = _
  rw [r.blockCode_eq_groupCountCode n selected hSizes
    (fun h => hn.ne' ((Composition.blocks_eq_nil c).mp h))]
  congr 1
  funext i
  change ((List.range (c.blocksFun i)).filter (fun j => selected (c.sizeUpTo i + j))).length = _
  let chosen := (univ : Finset (Fin (c.blocksFun i))).filter (fun j => c.embedding i j ∈ S)
  have hSelected (j : Fin (c.blocksFun i)) :
      selected (c.sizeUpTo i + j.val) = decide (c.embedding i j ∈ S) := by
    rw [show c.sizeUpTo i + j.val = (c.embedding i j).val from (c.coe_embedding i j).symm]
    exact dite_eq_left (c.embedding i j).isLt
  have hList : ((List.range (c.blocksFun i)).filter (fun j => selected (c.sizeUpTo i + j))).toFinset =
      chosen.map Fin.valEmbedding := by
    ext j
    simp only [List.mem_toFinset, List.mem_filter, List.mem_range, mem_map, chosen, mem_filter, mem_univ,
      true_and, Fin.valEmbedding_apply]
    constructor
    · rintro ⟨hj, hPick⟩
      refine ⟨⟨j, hj⟩, ?_, rfl⟩
      simpa only [hSelected ⟨j, hj⟩, decide_eq_true_eq] using hPick
    · rintro ⟨j, hPick, rfl⟩
      exact ⟨j.isLt, (hSelected j).trans (decide_eq_true hPick)⟩
  rw [← List.toFinset_card_of_nodup (List.nodup_range.filter _), hList, card_map, cubeRootGroupCounts,
    composition_filter_eq, card_map]

end LeanGoldbach
