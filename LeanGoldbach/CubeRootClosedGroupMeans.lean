/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootGroupMeanCertificate

/-! Group means on closed regions, including equality at a group boundary. -/

noncomputable section

open Finset
open Classical

namespace LeanGoldbach
/-- The mass of a block at group means equals its average over permutations within the groups. -/
private theorem groupMean_block_average {k : ℕ} (group : Fin k → ℕ) (θ : Fin k → ℝ)
    (S : Finset (Fin k)) :
    roughBlockScale (cubeRootGroupMean group θ) S =
      (∑ ρ : cubeRootGroupPerms group, roughBlockScale θ (S.map ρ.val.toEmbedding)) /
        Fintype.card (cubeRootGroupPerms group) := by
  classical
  unfold roughBlockScale cubeRootGroupMean
  simp only [← sum_div, sum_map, Equiv.coe_toEmbedding]
  rw [sum_comm]

/-- Averaging over permutations within each ordered group preserves the
closed constraints when the transpositions preserve the block tags. -/
theorem cubeRootGroupMean_mem_region_of_swaps {c : CubeRootCase} (p : CubeRootParameters c) {k : ℕ}
    {short : Finset (Finset (Fin k))} {θ : Fin k → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short)
    (group : Fin k → ℕ) (hMono : Monotone group)
    (hSwap : ∀ i j, group i = group j → Equiv.swap i j ∈ cubeRootPatternStabilizer short) :
    cubeRootGroupMean group θ ∈ cubeRootClosedRegion p short := by
  classical
  let G := cubeRootGroupPerms group
  have hG : 0 < (Fintype.card G : ℝ) := by positivity
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro i
    change p.width ≤ (∑ ρ : G, θ (ρ.val i)) / Fintype.card G ∧
      (∑ ρ : G, θ (ρ.val i)) / Fintype.card G ≤ p.lower
    constructor
    · apply (le_div_iff₀ hG).mpr
      simpa [mul_comm] using Finset.sum_le_sum (s := (univ : Finset G)) (fun ρ _ => (hθ.1 (ρ.val i)).1)
    · apply (div_le_iff₀ hG).mpr
      simpa [mul_comm] using Finset.sum_le_sum (s := (univ : Finset G)) (fun ρ _ => (hθ.1 (ρ.val i)).2)
  · intro i j hij
    rcases (hMono hij).eq_or_lt with he | hl
    · exact (cubeRootGroupMean_eq_of_group_eq group θ he).le
    · apply div_le_div_of_nonneg_right _ hG.le
      refine Finset.sum_le_sum fun (ρ : G) _ => hθ.2.1 ?_
      by_contra! h
      have hReverse := hMono h.le
      rw [ρ.property j, ρ.property i] at hReverse
      exact hl.not_ge hReverse
  · change roughBlockScale (cubeRootGroupMean group θ) univ = 1
    rw [groupMean_block_average]
    simp [roughBlockScale, hθ.2.2.1, ne_of_gt hG, G]
  · intro S hS
    rw [groupMean_block_average]
    have hSame (ρ : G) : S.map ρ.val.toEmbedding ∈ short ↔ S ∈ short := by
      apply cubeRoot_sameGroupCounts_iff group short hSwap
      intro b
      simp only [filter_map, Function.comp_def, Equiv.coe_toEmbedding, card_map]
      have hGroup (i : Fin k) : group (ρ.val i) = group i := ρ.property i
      simp only [hGroup]
    have hSide (ρ : G) := hθ.2.2.2 (S.map ρ.val.toEmbedding)
      (mem_cubeRootNonemptyBlocks.mpr (mem_cubeRootNonemptyBlocks.mp hS).map)
    split_ifs with h
    · apply (div_le_iff₀ hG).mpr
      have hSum := Finset.sum_le_sum (s := (univ : Finset G)) (fun ρ _ =>
        show roughBlockScale θ (S.map ρ.val.toEmbedding) ≤ p.lower from
          by simpa only [ite_eq_left ((hSame ρ).mpr h)] using hSide ρ)
      simpa [mul_comm, G] using hSum
    · apply (le_div_iff₀ hG).mpr
      have hSum := Finset.sum_le_sum (s := (univ : Finset G)) (fun ρ _ =>
        show p.upper ≤ roughBlockScale θ (S.map ρ.val.toEmbedding) from
          by simpa only [ite_eq_right (fun h' => h ((hSame ρ).mp h'))] using hSide ρ)
      simpa [mul_comm, G] using hSum

/-- For a closed tuple, cut at every adjacent gap of at least the window
width. Within a group, the block tags are invariant under permutations. -/
theorem exists_cubeRootClosedGroupMean {c : CubeRootCase} (p : CubeRootParameters c) {k : ℕ}
    {short : Finset (Finset (Fin (k + 1)))} {θ : Fin (k + 1) → ℝ}
    (hθ : θ ∈ cubeRootClosedRegion p short) :
    ∃ threshold : ℝ, threshold < p.width ∧
      (∀ a : Fin k, threshold < θ a.succ - θ a.castSucc ↔ p.width ≤ θ a.succ - θ a.castSucc) ∧
      (∀ i j, cubeRootCoordinateGroup threshold θ i < cubeRootCoordinateGroup threshold θ j →
        p.width + θ i ≤ θ j) ∧
      (∀ i j, cubeRootCoordinateGroup threshold θ i = cubeRootCoordinateGroup threshold θ j →
        Equiv.swap i j ∈ cubeRootPatternStabilizer short) ∧
      cubeRootGroupMean (cubeRootCoordinateGroup threshold θ) θ ∈ cubeRootClosedRegion p short := by
  classical
  let diff (a : Fin k) := θ a.succ - θ a.castSucc
  let small := insert (0 : ℝ) (((univ : Finset (Fin k)).image diff).filter (fun u => u < p.width))
  have hSmall : small.Nonempty := ⟨0, mem_insert_self _ _⟩
  let m := small.max' hSmall
  have hm : m < p.width := by
    rcases Finset.mem_insert.mp (Finset.max'_mem small hSmall) with h | h
    · have hp := p.width_bounds.1
      linarith only [h, hp]
    · exact (Finset.mem_filter.mp h).2
  let t := (m + p.width) / 2
  have ht : t < p.width := by unfold t; linarith only [hm]
  have htm : m ≤ t := by unfold t; linarith only [hm]
  have hCut (a : Fin k) : t < diff a ↔ p.width ≤ diff a := by
    constructor
    · intro h
      by_contra! ha
      have hMem : diff a ∈ small := Finset.mem_insert_of_mem (Finset.mem_filter.mpr
        ⟨Finset.mem_image_of_mem _ (Finset.mem_univ _), ha⟩)
      exact h.not_ge ((Finset.le_max' small _ hMem).trans htm)
    · exact ht.trans_le
  let group := cubeRootCoordinateGroup t θ
  have hGap (i j : Fin (k + 1)) (hGroups : group i < group j) : p.width + θ i ≤ θ j := by
    let cuts (u : Fin (k + 1)) := (univ : Finset (Fin k)).filter (fun a => a.succ ≤ u ∧ t < diff a)
    have hNot : ¬ cuts j ⊆ cuts i := fun hSub => hGroups.not_ge (Finset.card_le_card hSub)
    obtain ⟨a, ha, hMiss⟩ := Finset.not_subset.mp hNot
    obtain ⟨haj, haCut⟩ := (Finset.mem_filter.mp ha).2
    have hai : ¬ a.succ ≤ i := fun h => hMiss (Finset.mem_filter.mpr ⟨Finset.mem_univ _, h, haCut⟩)
    have hi : i ≤ a.castSucc := Fin.le_iff_val_le_val.mpr (Nat.le_of_lt_succ (lt_of_not_ge hai))
    have hd : p.width ≤ θ a.succ - θ a.castSucc := (hCut a).mp haCut
    linarith only [hθ.2.1 hi, hθ.2.1 haj, hd]
  have hSwap (i j : Fin (k + 1)) (h : group i = group j) :
      Equiv.swap i j ∈ cubeRootPatternStabilizer short := by
    have hConnect := cubeRootCoordinateGroup_connected hθ.2.1 h
    clear h
    induction hConnect with
    | rel a b hNear => exact cubeRootClosedRegion_swap_preserves p hθ (hNear.trans_lt ht)
    | refl a => rw [Equiv.swap_self]; exact (cubeRootPatternStabilizer short).one_mem
    | symm a b _ ih => simpa only [Equiv.swap_comm b a] using ih
    | trans a b d _ _ ih₁ ih₂ => exact SubmonoidClass.swap_mem_trans _ ih₁ ih₂
  exact ⟨t, ht, hCut, hGap, hSwap, cubeRootGroupMean_mem_region_of_swaps p hθ group
    (cubeRootCoordinateGroup_monotone t θ) hSwap⟩

end LeanGoldbach
