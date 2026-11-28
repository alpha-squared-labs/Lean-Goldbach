/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootClosedRegionCertificate

/-! Closed inequalities for actual exponent groups and their means. -/

noncomputable section

open Finset

namespace LeanGoldbach.CubeRootMeanInequalities

variable {g k : ℕ}

/-- Decode the selection counts in the mixed radices of the group sizes.
Consecutive group means are separated by at least the window width. -/
def ofGroupSizes (sizes : Fin (g + 1) → ℕ) : CubeRootMeanInequalities g where
  multiplicity := sizes
  selected key i :=
    (key / ∏ j ∈ (univ : Finset (Fin (g + 1))).filter (fun j => j < i), (sizes j + 1)) % (sizes i + 1)
  gapUnits := 7
/-- Computes a block sum of group means from one representative and multiplicity per group. -/
private theorem sum_groupMean_eq_block {β : Type*} (group : Fin k → β)
    (index : Fin k → Fin (g + 1)) (representative : Fin (g + 1) → Fin k)
    (hRep : ∀ a, group (representative (index a)) = group a)
    (θ : Fin k → ℝ) (S : Finset (Fin k)) (count : Fin (g + 1) → ℕ)
    (hCount : ∀ i, count i = (S.filter fun a => index a = i).card) :
    (∑ i, (count i : ℝ) * cubeRootGroupMean group θ (representative i)) =
      roughBlockScale (cubeRootGroupMean group θ) S := by
  rw [roughBlockScale, ← Finset.sum_fiberwise S index (cubeRootGroupMean group θ)]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [hCount i, ← nsmul_eq_mul, ← Finset.sum_const]
  refine Finset.sum_congr rfl fun a ha => ?_
  exact cubeRootGroupMean_eq_of_group_eq group θ ((Finset.mem_filter.mp ha).2 ▸ hRep a)
/-- A uniform separation between the two coordinate groups gives the same separation between their means. -/
private theorem groupMean_gap {β : Type*} (group : Fin k → β) (θ : Fin k → ℝ)
    (a b : Fin k) (gap : ℝ)
    (hGap : ∀ i j, group i = group a → group j = group b → gap + θ i ≤ θ j) :
    gap + cubeRootGroupMean group θ a ≤ cubeRootGroupMean group θ b := by
  classical
  let G := cubeRootGroupPerms group
  have hG : 0 < (Fintype.card G : ℝ) := by positivity
  change gap + (∑ ρ : G, θ (ρ.val a)) / Fintype.card G ≤
    (∑ ρ : G, θ (ρ.val b)) / Fintype.card G
  apply (le_div_iff₀ hG).mpr
  rw [add_mul, div_mul_cancel₀ _ hG.ne']
  calc
    _ = (∑ ρ : G, (gap + θ (ρ.val a))) := by
      rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_comm gap]
    _ ≤ _ := Finset.sum_le_sum (s := (univ : Finset G)) fun ρ _ => hGap _ _ (ρ.property a) (ρ.property b)

/-- The finite group averages satisfy the weighted base inequalities when
every pair across an adjacent group boundary has the required gap. -/
theorem base_holds_for_groupMean {β : Type*} (f : CubeRootMeanInequalities g) (p : CubeRootParameters .saving31Over200)
    (group : Fin k → β) (index : Fin k → Fin (g + 1)) (representative : Fin (g + 1) → Fin k)
    (hRep : ∀ a, group (representative (index a)) = group a) (θ : Fin k → ℝ)
    {short : Finset (Finset (Fin k))} (hRegion : cubeRootGroupMean group θ ∈ cubeRootClosedRegion p short)
    (hCapacity : ∀ i, f.multiplicity i = (univ.filter fun a => index a = i).card)
    (hGap : ∀ i : Fin g, ∀ a b : Fin k, group a = group (representative i.castSucc) →
      group b = group (representative i.succ) →
      (f.gapUnits : ℝ) / 200 + θ a ≤ θ b)
    {row : ℕ} (hRow : (base g).testBit row = true) :
    f.inequalities.Holds 200 (fun i => cubeRootGroupMean group θ (representative i)) row := by
  refine f.base_holds _ ?_ ?_ (fun i => ?_) ?_ hRow
  · simpa only [show p.width = 7 / 200 by
      norm_num [CubeRootParameters.width, CubeRootParameters.lower, CubeRootParameters.upper, CubeRootCase.endpoint]]
      using (hRegion.1 (representative 0)).1
  · simpa only [show p.lower = 31 / 100 by norm_num [CubeRootParameters.lower, CubeRootCase.endpoint]]
      using (hRegion.1 (representative (Fin.last g))).2
  · exact groupMean_gap group θ (representative i.castSucc) (representative i.succ) _
      (hGap i)
  · exact (sum_groupMean_eq_block group index representative hRep θ univ f.multiplicity hCapacity).trans hRegion.2.2.1

/-- Translate a short or long labelled block to its corresponding
group-count inequality. -/
theorem blockRow_holds_for_groupMean {β : Type*} (f : CubeRootMeanInequalities g) (p : CubeRootParameters .saving31Over200)
    (group : Fin k → β) (index : Fin k → Fin (g + 1)) (representative : Fin (g + 1) → Fin k)
    (hRep : ∀ a, group (representative (index a)) = group a) (θ : Fin k → ℝ)
    {short : Finset (Finset (Fin k))} (hRegion : cubeRootGroupMean group θ ∈ cubeRootClosedRegion p short)
    {S : Finset (Fin k)} (hS : S.Nonempty) (key : ℕ)
    (hCount : ∀ i, f.selected key i = (S.filter fun a => index a = i).card) :
    f.inequalities.Holds 200 (fun i => cubeRootGroupMean group θ (representative i))
      (if S ∈ short then shortRow g key else longRow g key) := by
  have hSide := hRegion.2.2.2 S (mem_cubeRootNonemptyBlocks.mpr hS)
  have hValue : f.blockValue (fun i => cubeRootGroupMean group θ (representative i)) key =
      roughBlockScale (cubeRootGroupMean group θ) S :=
    sum_groupMean_eq_block group index representative hRep θ S (f.selected key) hCount
  split_ifs with hs
  · rw [f.shortRow_iff, hValue]
    simpa only [ite_eq_left hs, show p.lower = 31 / 100 by norm_num [CubeRootParameters.lower, CubeRootCase.endpoint]]
      using hSide
  · rw [f.longRow_iff, hValue]
    simpa only [ite_eq_right hs, show p.upper = 69 / 200 by norm_num [CubeRootParameters.upper, CubeRootCase.endpoint]]
      using hSide

end LeanGoldbach.CubeRootMeanInequalities

namespace LeanGoldbach

/-- Swapping two coordinates at distance strictly less than the window width
preserves the block tags on the whole closed region. -/
theorem cubeRootClosedRegion_swap_preserves {c : CubeRootCase} (p : CubeRootParameters c) {k : ℕ}
    {short : Finset (Finset (Fin k))} {θ : Fin k → ℝ} (hθ : θ ∈ cubeRootClosedRegion p short)
    {i j : Fin k} (hNear : |θ i - θ j| < p.width) :
    Equiv.swap i j ∈ cubeRootPatternStabilizer short := by
  intro S
  by_cases hS : S.Nonempty
  swap
  · simp [Finset.not_nonempty_iff_eq_empty.mp hS]
  let T := S.map (Equiv.swap i j).toEmbedding
  have hT : T.Nonempty := hS.map
  have hDelta : |roughBlockScale θ T - roughBlockScale θ S| < p.width := by
    by_cases hij : i = j
    · subst j
      simpa [T] using hNear
    have hDiff (a : Fin k) : θ (Equiv.swap i j a) - θ a =
        (if i = a then θ j - θ i else 0) + (if j = a then θ i - θ j else 0) := by
      by_cases ha : i = a
      · subst a; simp [Ne.symm hij]
      by_cases hb : j = a
      · subst a; simp [hij]
      simp [Equiv.swap_apply_of_ne_of_ne (Ne.symm ha) (Ne.symm hb), ha, hb]
    simp only [T, roughBlockScale, Finset.sum_map, Equiv.coe_toEmbedding, ← Finset.sum_sub_distrib,
      hDiff, Finset.sum_add_distrib, Finset.sum_ite_eq]
    by_cases hi : i ∈ S <;> by_cases hj : j ∈ S <;> simp [hi, hj, abs_sub_comm (θ j) (θ i), hNear] <;>
      exact lt_of_le_of_lt (abs_nonneg _) hNear
  have hWidth : p.width = p.upper - p.lower := rfl
  have hBounds := abs_lt.mp hDelta
  have hSideS := hθ.2.2.2 S (mem_cubeRootNonemptyBlocks.mpr hS)
  have hSideT := hθ.2.2.2 T (mem_cubeRootNonemptyBlocks.mpr hT)
  change T ∈ short ↔ S ∈ short
  by_cases h₁ : S ∈ short <;> by_cases h₂ : T ∈ short <;> simp [h₁, h₂] at hSideS hSideT ⊢ <;>
    linarith only [hWidth, hBounds.1, hBounds.2, hSideS, hSideT]

/-- Any two coordinates in distinct ordered groups span one of the separating
gaps used by the closed mean constraints. -/
theorem cubeRootCoordinateGroup_gap_of_lt {k : ℕ} {w : ℝ} {θ : Fin (k + 1) → ℝ}
    (hOrder : Monotone θ) {i j : Fin (k + 1)}
    (hGroups : cubeRootCoordinateGroup w θ i < cubeRootCoordinateGroup w θ j) :
    w + θ i < θ j := by
  let cuts (u : Fin (k + 1)) := (univ : Finset (Fin k)).filter
    (fun a => a.succ ≤ u ∧ w < θ a.succ - θ a.castSucc)
  have hNot : ¬ cuts j ⊆ cuts i := fun hSub =>
    hGroups.not_ge (Finset.card_le_card hSub)
  obtain ⟨a, ha, hMiss⟩ := Finset.not_subset.mp hNot
  obtain ⟨haj, hGap⟩ := (Finset.mem_filter.mp ha).2
  have hai : ¬ a.succ ≤ i := fun h => hMiss (Finset.mem_filter.mpr ⟨Finset.mem_univ _, h, hGap⟩)
  have hi : i ≤ a.castSucc := Fin.le_iff_val_le_val.mpr (Nat.le_of_lt_succ (lt_of_not_ge hai))
  linarith only [hOrder hi, hOrder haj, hGap]

end LeanGoldbach
