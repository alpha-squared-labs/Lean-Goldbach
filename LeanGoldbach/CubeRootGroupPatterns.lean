/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootOrderedModes
import Mathlib.GroupTheory.Perm.ClosureSwap

/-! Short blocks and consecutive exponent groups in (DLV-E58). -/

noncomputable section

open Finset

namespace LeanGoldbach

/-- The permutations of labels preserving the short-block predicate. -/
def cubeRootPatternStabilizer {k : ℕ} (short : Finset (Finset (Fin k))) : Submonoid (Equiv.Perm (Fin k)) where
  carrier := {ρ | ∀ S : Finset (Fin k), S.map ρ.toEmbedding ∈ short ↔ S ∈ short}
  one_mem' := by
    intro S
    change S.map (Function.Embedding.refl _) ∈ short ↔ S ∈ short
    rw [map_refl]
  mul_mem' {ρ σ} hρ hσ := by
    intro S
    have h := (hρ (S.map σ.toEmbedding)).trans (hσ S)
    rwa [Finset.map_map] at h
/-- Exchanging two labels changes a block scale by at most their coordinate difference. -/
private theorem roughBlockScale_swap_sub_le {k : ℕ} (θ : Fin k → ℝ) (i j : Fin k) (S : Finset (Fin k)) :
    |roughBlockScale θ (S.map (Equiv.swap i j).toEmbedding) - roughBlockScale θ S| ≤ |θ i - θ j| := by
  by_cases hij : i = j
  · subst j
    simp
  have hDiff (a : Fin k) : θ (Equiv.swap i j a) - θ a =
      (if i = a then θ j - θ i else 0) + (if j = a then θ i - θ j else 0) := by
    by_cases h : i = a
    · subst a
      simp [(Ne.symm hij)]
    by_cases h' : j = a
    · subst a
      simp [hij]
    simp [Equiv.swap_apply_of_ne_of_ne (Ne.symm h) (Ne.symm h'), h, h']
  simp only [roughBlockScale, Finset.sum_map, Equiv.coe_toEmbedding, ← Finset.sum_sub_distrib,
    hDiff, Finset.sum_add_distrib, Finset.sum_ite_eq]
  by_cases hi : i ∈ S <;> by_cases hj : j ∈ S <;> simp [hi, hj, abs_sub_comm (θ j) (θ i)]

/-- Moving one label a distance at most the deletion-window width cannot
change the side of a strictly surviving subset sum. -/
theorem cubeRoot_close_swap_mem_stabilizer {c : CubeRootCase} (p : CubeRootParameters c) {k : ℕ}
    {short : Finset (Finset (Fin k))} {θ : Fin k → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short)
    (hStrict : ∀ S : Finset (Fin k), S.Nonempty →
      roughBlockScale θ S < p.lower ∨ p.upper < roughBlockScale θ S)
    {i j : Fin k} (hNear : |θ i - θ j| ≤ p.width) : Equiv.swap i j ∈ cubeRootPatternStabilizer short := by
  intro S
  by_cases hS : S.Nonempty
  swap
  · simp [Finset.not_nonempty_iff_eq_empty.mp hS]
  let T := S.map (Equiv.swap i j).toEmbedding
  have hT : T.Nonempty := hS.map
  have hBound := abs_le.mp ((roughBlockScale_swap_sub_le θ i j S).trans hNear)
  change -p.width ≤ roughBlockScale θ T - roughBlockScale θ S ∧
    roughBlockScale θ T - roughBlockScale θ S ≤ p.width at hBound
  have hWidth : p.width = p.upper - p.lower := rfl
  have hGap : p.lower < p.upper := by linarith only [p.width_bounds.1, hWidth]
  have hs := hθ.2.2.2 S (mem_cubeRootNonemptyBlocks.mpr hS)
  have ht := hθ.2.2.2 T (mem_cubeRootNonemptyBlocks.mpr hT)
  change T ∈ short ↔ S ∈ short
  by_cases h₁ : S ∈ short <;> by_cases h₂ : T ∈ short <;> simp [h₁,h₂] at hs ht ⊢
  · rcases hStrict S hS with h | h <;> linarith only [hs, ht, h, hBound.2, hWidth, hGap]
  · rcases hStrict T hT with h | h <;> linarith only [hs, ht, h, hBound.1, hWidth, hGap]

/-- Within each connected group of nearby coordinates, every transposition
preserves the short-block pattern. -/
theorem cubeRoot_group_swap_mem_stabilizer {c : CubeRootCase} (p : CubeRootParameters c) {k : ℕ}
    {short : Finset (Finset (Fin k))} {θ : Fin k → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short)
    (hStrict : ∀ S : Finset (Fin k), S.Nonempty →
      roughBlockScale θ S < p.lower ∨ p.upper < roughBlockScale θ S)
    {i j : Fin k} (hChain : Relation.EqvGen (fun a b => |θ a - θ b| ≤ p.width) i j) :
    Equiv.swap i j ∈ cubeRootPatternStabilizer short := by
  induction hChain with
  | rel a b h => exact cubeRoot_close_swap_mem_stabilizer p hθ hStrict h
  | refl a => rw [Equiv.swap_self]; exact (cubeRootPatternStabilizer short).one_mem
  | symm a b h ih => simpa only [Equiv.swap_comm b a] using ih
  | trans a b d h₁ h₂ ih₁ ih₂ => exact SubmonoidClass.swap_mem_trans _ ih₁ ih₂
/-- Finds a label in the other selection that can replace the given label within the same group. -/
private theorem exists_group_exchange {β : Type*} [DecidableEq β] {k : ℕ}
    (group : Fin k → β) {S T : Finset (Fin k)} {i : Fin k} (hi : i ∈ S) (hit : i ∉ T)
    (hCount : (S.filter (fun a => group a = group i)).card = (T.filter (fun a => group a = group i)).card) :
    ∃ j ∈ T, j ∉ S ∧ group j = group i := by
  by_contra! hn
  have hSub : T.filter (fun a => group a = group i) ⊆ S.filter (fun a => group a = group i) := by
    intro j hj
    obtain ⟨hj, hg⟩ := mem_filter.mp hj
    exact mem_filter.mpr ⟨by_contra fun h => hn j hj h hg, hg⟩
  have hStrict := (ssubset_iff_of_subset hSub).mpr ⟨i, mem_filter.mpr ⟨hi, rfl⟩, fun h => hit (mem_filter.mp h).1⟩
  exact (not_lt_of_ge hCount.le) (card_lt_card hStrict)

/-- Subsets with the same number of labels from each group have the same
short/long tag, provided transpositions within each group preserve the tag. -/
theorem cubeRoot_sameGroupCounts_iff {β : Type*} [DecidableEq β] {k : ℕ}
    (group : Fin k → β) (short : Finset (Finset (Fin k)))
    (hSwap : ∀ i j, group i = group j → Equiv.swap i j ∈ cubeRootPatternStabilizer short)
    (S T : Finset (Fin k))
    (hCounts : ∀ b, (S.filter (fun i => group i = b)).card = (T.filter (fun i => group i = b)).card) :
    S ∈ short ↔ T ∈ short := by
  classical
  by_cases hSub : S ⊆ T
  · suffices T ⊆ S by rw [hSub.antisymm this]
    intro a ha
    by_contra h
    obtain ⟨j, hj, hMiss, _⟩ := exists_group_exchange group ha h (hCounts (group a)).symm
    exact hMiss (hSub hj)
  obtain ⟨i, hi, hit⟩ := not_subset.mp hSub
  obtain ⟨j, hj, hjs, hg⟩ := exists_group_exchange group hi hit (hCounts (group i))
  let e := Equiv.swap i j
  let S' := S.map e.toEmbedding
  have hMem (a : Fin k) : a ∈ S' ↔ e a ∈ S := by
    simpa only [S', e, Equiv.symm_swap] using (mem_map_equiv (f := e) (s := S) (b := a))
  have hGroup (a : Fin k) : group (e a) = group a := by
    by_cases ha : a = i
    · subst a; simpa [e] using hg
    by_cases ha' : a = j
    · subst a; simpa [e] using hg.symm
    rw [show e a = a from Equiv.swap_apply_of_ne_of_ne ha ha']
  have hCounts' (b : β) : (S'.filter (fun i => group i = b)).card = (T.filter (fun i => group i = b)).card := by
    simpa only [S', filter_map, Function.comp_def, Equiv.coe_toEmbedding, hGroup, card_map] using hCounts b
  have hSS : S' \ T ⊂ S \ T := by
    apply (ssubset_iff_of_subset ?_).mpr ⟨i, mem_sdiff.mpr ⟨hi, hit⟩, ?_⟩
    · intro a ha
      obtain ⟨hA, hAT⟩ := mem_sdiff.mp ha
      have hAS := (hMem a).mp hA
      by_cases h : a = i
      · subst a; exact (hjs (by simpa [e] using hAS)).elim
      have h' : a ≠ j := fun he => hAT (he ▸ hj)
      exact mem_sdiff.mpr ⟨by rwa [show e a = a from Equiv.swap_apply_of_ne_of_ne h h'] at hAS, hAT⟩
    · intro h
      exact hjs (by simpa [e] using (hMem i).mp (mem_sdiff.mp h).1)
  exact ((hSwap i j hg.symm : ∀ B, B.map e.toEmbedding ∈ short ↔ B ∈ short) S).symm.trans
    (cubeRoot_sameGroupCounts_iff group short hSwap S' T hCounts')
termination_by (S \ T).card
decreasing_by exact card_lt_card hSS

/-- Group index of a coordinate obtained by counting preceding adjacent gaps strictly greater than w.
A gap equal to this supplied threshold stays inside its group. -/
def cubeRootCoordinateGroup {k : ℕ} (w : ℝ) (θ : Fin (k + 1) → ℝ) (i : Fin (k + 1)) : ℕ :=
  ((univ : Finset (Fin k)).filter fun a => a.succ ≤ i ∧ w < θ a.succ - θ a.castSucc).card
/-- Coordinate group indices increase weakly along the ordered label sequence. -/
theorem cubeRootCoordinateGroup_monotone {k : ℕ} (w : ℝ) (θ : Fin (k + 1) → ℝ) :
    Monotone (cubeRootCoordinateGroup w θ) := by
  intro i j hij
  apply card_le_card
  intro a ha
  obtain ⟨hu, h, hGap⟩ := mem_filter.mp ha
  exact mem_filter.mpr ⟨hu, h.trans hij, hGap⟩
/-- A sufficiently large adjacent coordinate gap strictly increases the group index. -/
private theorem cubeRootCoordinateGroup_gap_increases {k : ℕ} {w : ℝ} {θ : Fin (k + 1) → ℝ} (a : Fin k)
    (hGap : w < θ a.succ - θ a.castSucc) :
    cubeRootCoordinateGroup w θ a.castSucc < cubeRootCoordinateGroup w θ a.succ := by
  apply card_lt_card
  refine (ssubset_iff_of_subset ?_).mpr ⟨a, mem_filter.mpr ⟨mem_univ _, le_rfl, hGap⟩,
    fun h => (not_le_of_gt a.castSucc_lt_succ) (mem_filter.mp h).2.1⟩
  intro b hb
  obtain ⟨hu, h, hGap'⟩ := mem_filter.mp hb
  exact mem_filter.mpr ⟨hu, h.trans a.castSucc_le_succ, hGap'⟩
/-- Labels in the same group are connected by a chain of coordinate differences within the width bound. -/
theorem cubeRootCoordinateGroup_connected {k : ℕ} {w : ℝ} {θ : Fin (k + 1) → ℝ}
    (hOrder : Monotone θ) {i j : Fin (k + 1)}
    (hGroup : cubeRootCoordinateGroup w θ i = cubeRootCoordinateGroup w θ j) :
    Relation.EqvGen (fun a b => |θ a - θ b| ≤ w) i j := by
  let group := cubeRootCoordinateGroup w θ
  have hMono : Monotone group := cubeRootCoordinateGroup_monotone w θ
  have hOrdered (j : Fin (k + 1)) : ∀ i ≤ j, group i = group j →
      Relation.EqvGen (fun a b => |θ a - θ b| ≤ w) i j := by
    induction j using Fin.induction with
    | zero =>
      intro i hi _
      rw [show i = 0 from le_antisymm hi (Fin.zero_le _)]
      exact .refl _
    | succ a ih =>
      intro i hi hg
      by_cases he : i = a.succ
      · subst i
        exact .refl _
      have hPrev : i ≤ a.castSucc := by
        have h := lt_of_le_of_ne hi he
        exact Fin.le_iff_val_le_val.mpr (Nat.le_of_lt_succ h)
      have hgPrev : group i = group a.castSucc :=
        (hMono hPrev).antisymm ((hMono a.castSucc_le_succ).trans hg.ge)
      have hNear : θ a.succ - θ a.castSucc ≤ w := by
        by_contra! h
        have hh := cubeRootCoordinateGroup_gap_increases a h
        exact hh.ne (hgPrev.symm.trans hg)
      exact .trans _ _ _ (ih _ hPrev hgPrev) (.rel _ _ (by
        simpa [abs_of_nonpos (sub_nonpos.mpr (hOrder a.castSucc_le_succ))] using hNear))
  rcases le_total i j with h | h
  · exact hOrdered j i h hGroup
  · exact .symm _ _ (hOrdered i j h hGroup.symm)

/-- The original surviving tuple has the short/long classification computed
from the group selection counts alone. -/
theorem cubeRoot_surviving_groupCounts_iff {c : CubeRootCase} (p : CubeRootParameters c) {k : ℕ}
    {short : Finset (Finset (Fin (k + 1)))} {absolute θ : Fin (k + 1) → ℝ}
    (hθ : θ ∈ cubeRootClosedRegion p short) (hSurvive : cubeRootDeletionProduct p absolute ≠ 0)
    (hClose : ∀ S : Finset (Fin (k + 1)), S.Nonempty →
      |roughBlockScale absolute S - roughBlockScale θ S| ≤ p.gap / 8)
    (S T : Finset (Fin (k + 1)))
    (hCounts : ∀ b, (S.filter (fun i => cubeRootCoordinateGroup p.width θ i = b)).card =
      (T.filter (fun i => cubeRootCoordinateGroup p.width θ i = b)).card) :
    S ∈ short ↔ T ∈ short :=
  cubeRoot_sameGroupCounts_iff _ short (fun _ _ h => cubeRoot_group_swap_mem_stabilizer p hθ
    (fun A hA => (cubeRootSurvivingBlock_normalized_side p hSurvive hA (hClose A hA)).1)
    (cubeRootCoordinateGroup_connected hθ.2.1 h)) S T hCounts

/-- Relabelings that preserve each exponent group. -/
def cubeRootGroupPerms {k : ℕ} {β : Type*} (group : Fin k → β) : Subgroup (Equiv.Perm (Fin k)) where
  carrier := {ρ | ∀ i, group (ρ i) = group i}
  one_mem' := fun _ => rfl
  mul_mem' {ρ σ} hρ hσ := fun i => (hρ (σ i)).trans (hσ i)
  inv_mem' {ρ} hρ := fun i => by simpa using (hρ (ρ.symm i)).symm

open Classical
/-- Mean coordinate under all permutations that preserve the prescribed groups. -/
def cubeRootGroupMean {k : ℕ} {β : Type*} (group : Fin k → β) (θ : Fin k → ℝ) (i : Fin k) : ℝ :=
  (∑ ρ : cubeRootGroupPerms group, θ (ρ.val i)) / Fintype.card (cubeRootGroupPerms group)
/-- Coordinates belonging to the same group have equal group means. -/
theorem cubeRootGroupMean_eq_of_group_eq {k : ℕ} {β : Type*} (group : Fin k → β) (θ : Fin k → ℝ)
    {i j : Fin k} (hg : group i = group j) : cubeRootGroupMean group θ i = cubeRootGroupMean group θ j := by
  classical
  let σ : cubeRootGroupPerms group := ⟨Equiv.swap i j, fun a => by
    by_cases h : a = i
    · subst a; simpa using hg.symm
    by_cases h' : a = j
    · subst a; simpa using hg
    rw [Equiv.swap_apply_of_ne_of_ne h h']⟩
  have hPerm (ρ : cubeRootGroupPerms group) :
      θ ((Equiv.mulRight σ ρ : cubeRootGroupPerms group).val i) = θ (ρ.val j) := by
    change θ (ρ.val (Equiv.swap i j i)) = θ (ρ.val j)
    rw [Equiv.swap_apply_left]
  unfold cubeRootGroupMean
  rw [← Equiv.sum_comp (Equiv.mulRight σ) (fun ρ : cubeRootGroupPerms group => θ (ρ.val i)), sum_congr rfl (fun ρ _ => hPerm ρ)]
/-- The block sum of group means equals the average of the permuted block sums. -/
private theorem cubeRootGroupMean_block {k : ℕ} {β : Type*} (group : Fin k → β) (θ : Fin k → ℝ)
    (S : Finset (Fin k)) :
    roughBlockScale (cubeRootGroupMean group θ) S =
      (∑ ρ : cubeRootGroupPerms group, roughBlockScale θ (S.map ρ.val.toEmbedding)) /
        Fintype.card (cubeRootGroupPerms group) := by
  classical
  unfold roughBlockScale cubeRootGroupMean
  simp only [← sum_div, sum_map, Equiv.coe_toEmbedding]
  rw [sum_comm]

/-- The symmetrized coordinate is the arithmetic mean of the actual coordinates
in its group. -/
theorem cubeRootGroupMean_eq_average {k : ℕ} {β : Type*} [DecidableEq β] (group : Fin k → β)
    (θ : Fin k → ℝ) (i : Fin k) :
    let F := univ.filter (fun j => group j = group i)
    cubeRootGroupMean group θ i = roughBlockScale θ F / F.card := by
  classical
  intro F
  have hF (ρ : cubeRootGroupPerms group) : F.map ρ.val.toEmbedding = F := by
    ext j
    simp only [mem_map_equiv, F, mem_filter, mem_univ, true_and]
    rw [show group (ρ.val.symm j) = group j by simpa using (ρ.property (ρ.val.symm j)).symm]
  have hMass := cubeRootGroupMean_block group θ F
  simp only [hF, sum_const, card_univ, nsmul_eq_mul,
    mul_div_cancel_left₀ _ (by positivity : (Fintype.card (cubeRootGroupPerms group) : ℝ) ≠ 0)] at hMass
  have hEq (j : Fin k) (hj : j ∈ F) : cubeRootGroupMean group θ j = cubeRootGroupMean group θ i :=
    cubeRootGroupMean_eq_of_group_eq group θ (mem_filter.mp hj).2
  unfold roughBlockScale at hMass
  rw [sum_congr rfl hEq, sum_const, nsmul_eq_mul] at hMass
  have hFpos : 0 < F.card := card_pos.mpr ⟨i, mem_filter.mpr ⟨mem_univ _, rfl⟩⟩
  exact (eq_div_iff (Nat.cast_ne_zero.mpr hFpos.ne')).mpr ((mul_comm _ _).trans hMass)
/-- A finite group average stays within common lower and upper bounds on its summands. -/
private theorem cubeRootGroupMean_bounds {G : Type*} [Fintype G] [Nonempty G] (f : G → ℝ) {l u : ℝ}
    (hl : ∀ g, l ≤ f g) (hu : ∀ g, f g ≤ u) :
    l ≤ (∑ g, f g) / Fintype.card G ∧ (∑ g, f g) / Fintype.card G ≤ u := by
  have hn : 0 < (Fintype.card G : ℝ) := by positivity
  constructor
  · apply (le_div_iff₀ hn).mpr
    simpa [mul_comm] using sum_le_sum (s := (univ : Finset G)) (fun g _ => hl g)
  · apply (div_le_iff₀ hn).mpr
    simpa [mul_comm] using sum_le_sum (s := (univ : Finset G)) (fun g _ => hu g)

/-- Passing from an ordered tuple to its group means preserves every short
and long block inequality, and the weighted simplex equation. -/
theorem cubeRootGroupMean_mem_region {c : CubeRootCase} (p : CubeRootParameters c) {k : ℕ}
    {short : Finset (Finset (Fin (k + 1)))} {absolute θ : Fin (k + 1) → ℝ}
    (hθ : θ ∈ cubeRootClosedRegion p short) (hSurvive : cubeRootDeletionProduct p absolute ≠ 0)
    (hClose : ∀ S : Finset (Fin (k + 1)), S.Nonempty →
      |roughBlockScale absolute S - roughBlockScale θ S| ≤ p.gap / 8) :
    cubeRootGroupMean (cubeRootCoordinateGroup p.width θ) θ ∈ cubeRootClosedRegion p short := by
  classical
  let group := cubeRootCoordinateGroup p.width θ
  let G := cubeRootGroupPerms group
  have hn : 0 < (Fintype.card G : ℝ) := by positivity
  refine ⟨fun i => cubeRootGroupMean_bounds (fun ρ : G => θ (ρ.val i))
    (fun ρ => (hθ.1 _).1) (fun ρ => (hθ.1 _).2), ?_, ?_, ?_⟩
  · intro i j hij
    rcases (cubeRootCoordinateGroup_monotone p.width θ hij).eq_or_lt with he | hl
    · exact (cubeRootGroupMean_eq_of_group_eq group θ he).le
    · apply div_le_div_of_nonneg_right _ hn.le
      refine sum_le_sum fun ρ _ => hθ.2.1 ?_
      by_contra! h
      have hReverse := cubeRootCoordinateGroup_monotone p.width θ h.le
      rw [ρ.property j, ρ.property i] at hReverse
      exact hl.not_ge hReverse
  · change roughBlockScale (cubeRootGroupMean group θ) univ = 1
    rw [cubeRootGroupMean_block]
    simp [roughBlockScale, hθ.2.2.1, ne_of_gt hn, G]
  · intro S hS
    rw [cubeRootGroupMean_block]
    have hSame (ρ : G) : S.map ρ.val.toEmbedding ∈ short ↔ S ∈ short := by
      apply cubeRoot_surviving_groupCounts_iff p hθ hSurvive hClose
      intro b
      simp only [filter_map, Function.comp_def, Equiv.coe_toEmbedding, card_map]
      change (S.filter (fun i => group (ρ.val i) = b)).card = (S.filter (fun i => group i = b)).card
      have hg (i : Fin (k + 1)) : group (ρ.val i) = group i := ρ.property i
      simp only [hg]
    have hSide (ρ : G) := hθ.2.2.2 (S.map ρ.val.toEmbedding)
      (mem_cubeRootNonemptyBlocks.mpr (mem_cubeRootNonemptyBlocks.mp hS).map)
    split_ifs with hs
    · apply (div_le_iff₀ hn).mpr
      have h := sum_le_sum (s := (univ : Finset G)) (fun ρ _ => show roughBlockScale θ (S.map ρ.val.toEmbedding) ≤ p.lower
        from by simpa only [ite_eq_left ((hSame ρ).mpr hs)] using hSide ρ)
      simpa [mul_comm, G] using h
    · apply (le_div_iff₀ hn).mpr
      have h := sum_le_sum (s := (univ : Finset G)) (fun ρ _ => show p.upper ≤ roughBlockScale θ (S.map ρ.val.toEmbedding)
        from by simpa only [ite_eq_right (fun h => hs ((hSame ρ).mp h))] using hSide ρ)
      simpa [mul_comm, G] using h

end LeanGoldbach
