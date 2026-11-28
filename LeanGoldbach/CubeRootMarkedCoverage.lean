/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootOrderedModes

/-! Marked cofactor coverage for the actual squarefree frequencies in (DLV-E58). -/

noncomputable section

open Finset
open scoped ContDiff

namespace LeanGoldbach

variable {c : CubeRootCase}
/-- Roughness exponent for the unmarked cofactor, a quarter gap below the full width. -/
def CubeRootParameters.compensationRoughExponent (p : CubeRootParameters c) : ℝ :=
  p.width - p.gap / 4
/-- The compensation exponent is strictly between the basic roughness exponent and the window width. -/
theorem CubeRootParameters.compensationRoughExponent_bounds (p : CubeRootParameters c) :
    p.roughExponent < p.compensationRoughExponent ∧ p.compensationRoughExponent < p.width := by
  unfold CubeRootParameters.compensationRoughExponent CubeRootParameters.roughExponent
  exact ⟨by linarith only [min_le_right (1 / 40 : ℝ) (p.width / 2), p.width_bounds.1, p.gap_lt],
    by linarith only [p.gap_pos]⟩
/-- The coordinate reaches the plateau above twice the compensation roughness cutoff. -/
private theorem cubeRootCompensation_primePlateau (x : Scale) (p : CubeRootParameters c)
    {t : ℝ} (ht : 0 < t) (hPow : 2 ≤ x.X ^ (p.gap / 8))
    (hScale : p.width - p.gap / 8 ≤ roughAtomScale x t) : 2 * x.X ^ p.compensationRoughExponent ≤ t := by
  have hX₁ : 1 < x.X := by linarith only [x.two_le]
  have hX : 0 < x.X := zero_lt_one.trans hX₁
  have hExp : x.X ^ roughAtomScale x t = t := by
    unfold roughAtomScale
    rw [Real.rpow_def_of_pos hX, mul_div_cancel₀ _ (Real.log_pos hX₁).ne', Real.exp_log ht]
  calc
    _ ≤ x.X ^ (p.gap / 8) * x.X ^ p.compensationRoughExponent :=
      mul_le_mul_of_nonneg_right hPow (Real.rpow_nonneg hX.le _)
    _ = x.X ^ (p.width - p.gap / 8) := by
      rw [← Real.rpow_add hX]
      exact congrArg (fun v : ℝ => x.X ^ v) (by unfold CubeRootParameters.compensationRoughExponent; ring)
    _ ≤ _ := (Real.rpow_le_rpow_of_exponent_le hX₁.le hScale).trans_eq hExp
/-- At most two coordinates bounded by a have block scale at most twice a. -/
private theorem scale_le_of_card_le {k : ℕ} {θ : Fin k → ℝ} {a : ℝ} (ha : 0 ≤ a)
    (hθ : ∀ i, θ i ≤ a) {S : Finset (Fin k)} (hS : S.card ≤ 2) : roughBlockScale θ S ≤ 2 * a := by
  calc
    _ ≤ ∑ _i ∈ S, a := sum_le_sum (fun i _ => hθ i)
    _ = (S.card : ℝ) * a := by rw [sum_const, nsmul_eq_mul]
    _ ≤ _ := mul_le_mul_of_nonneg_right (by exact_mod_cast hS) ha
/-- When only singleton blocks can contribute, the partition multiplier equals the signed factorial. -/
theorem roughPartitionMultiplier_eq_singletons {k : ℕ} (θ : Fin k → ℝ) (w : ℝ → ℝ)
    (hWindow : ∀ S : Finset (Fin k), S.Nonempty → w (roughBlockScale θ S) = if S.card = 1 then 1 else 0) :
    roughPartitionMultiplier θ w = (-1 : ℝ) ^ (k - 1) * ((k - 1).factorial : ℝ) := by
  classical
  let P₀ : Finpartition (Finset.univ : Finset (Fin k)) := ⊥
  unfold roughPartitionMultiplier
  rw [sum_eq_single P₀]
  · have hCard : P₀.parts.card = k := by rw [Finpartition.card_bot, card_univ, Fintype.card_fin]
    have hProd : ∏ S ∈ P₀.parts, w (roughBlockScale θ S) = 1 := by
      apply prod_eq_one
      intro S hS
      obtain ⟨i, _, rfl⟩ := Finpartition.mem_bot_iff.mp hS
      simp only [hWindow {i} (singleton_nonempty i), card_singleton, ite_true]
    rw [hCard, hProd, mul_one]
  · intro P _ hP
    have hBad : ∃ S ∈ P.parts, S.card ≠ 1 := by
      by_contra! h
      apply hP
      apply bot_unique
      intro S hS
      obtain ⟨i, rfl⟩ := card_eq_one.mp (h S hS)
      exact ⟨{i}, Finpartition.mem_bot_iff.mpr ⟨i, mem_univ _, rfl⟩, Subset.rfl⟩
    obtain ⟨S, hS, hBad⟩ := hBad
    have hZero := hWindow S (P.nonempty_of_mem_parts hS)
    rw [ite_eq_right hBad] at hZero
    rw [prod_eq_zero hS hZero, mul_zero]
  · exact (not_not_intro (mem_univ _)).elim
/-- The quartic configuration with only singleton blocks has signed multiplier minus six. -/
theorem cubeRootQuarticMultiplier_eq_neg_six (p : CubeRootParameters c) {absolute normalized : Fin 4 → ℝ}
    (hSurvive : cubeRootDeletionProduct p absolute ≠ 0) (hSum : (∑ i, normalized i) = 1)
    (hClose : ∀ S : Finset (Fin 4), S.Nonempty →
      |roughBlockScale absolute S - roughBlockScale normalized S| ≤ p.gap / 8)
    (hCoords : ∀ i, normalized i ∈ Set.Ioo p.width p.lower) :
    roughPartitionMultiplier absolute (cubeRootBlockWindow p) = -6 := by
  classical
  rw [roughPartitionMultiplier_eq_singletons]
  · norm_num
  intro S hS
  rw [(cubeRootSurvivingBlock_normalized_side p hSurvive hS (hClose S hS)).2]
  by_cases hCard : S.card = 1
  · obtain ⟨i, rfl⟩ := card_eq_one.mp hCard
    have hi := (hCoords i).2
    simp only [roughBlockScale, sum_singleton, card_singleton, ite_true, ite_eq_left hi]
  · have hSmall : ((Finset.univ : Finset (Fin 4)) \ S).card ≤ 2 := by
      have h₁ : 0 < S.card := card_pos.mpr hS
      have h₂ := card_sdiff_add_card_eq_card (subset_univ S)
      simp only [card_univ, Fintype.card_fin] at h₂
      omega
    have hA : 0 ≤ p.lower := by unfold CubeRootParameters.lower; linarith only [c.endpoint_bounds.1]
    have hRest := scale_le_of_card_le hA (fun i => (hCoords i).2.le) hSmall
    have hTotal : roughBlockScale normalized (Finset.univ \ S) + roughBlockScale normalized S = 1 :=
      (sum_sdiff (subset_univ S)).trans hSum
    have hCut : p.lower ≤ roughBlockScale normalized S := by
      unfold CubeRootParameters.lower at hRest ⊢
      linarith only [hRest, hTotal, c.endpoint_bounds.2]
    rw [ite_eq_right (not_lt.mpr hCut), ite_eq_right hCard]

/-- Among the six unordered pairs, at least one in each complementary pair has sum at least one half. -/
theorem cubeRootQuarticMarkedPairs_card {θ : Fin 4 → ℝ} (hSum : (∑ i, θ i) = 1) :
    3 ≤ (((Finset.univ : Finset (Fin 4)).powersetCard 2).filter
      (fun I => 1 / 2 ≤ roughBlockScale θ I)).card := by
  classical
  let pairs := (Finset.univ : Finset (Fin 4)).powersetCard 2
  let heavy := pairs.filter (fun I => 1 / 2 ≤ roughBlockScale θ I)
  let light := pairs \ heavy
  let other (I : Finset (Fin 4)) := Finset.univ \ I
  have hMap : Set.MapsTo other ↑light ↑heavy := by
    intro I hI
    obtain ⟨hPair, hLight⟩ := mem_sdiff.mp hI
    have hCard := (mem_powersetCard.mp hPair).2
    have hOther : (other I).card = 2 := by
      have h := card_sdiff_add_card_eq_card (subset_univ I)
      change (other I).card + I.card = (Finset.univ : Finset (Fin 4)).card at h
      simp only [card_univ, Fintype.card_fin] at h
      omega
    have hLt : roughBlockScale θ I < 1 / 2 := lt_of_not_ge (fun h => hLight (mem_filter.mpr ⟨hPair, h⟩))
    have hOtherSum : roughBlockScale θ (other I) + roughBlockScale θ I = 1 :=
      (sum_sdiff (subset_univ I)).trans hSum
    exact mem_filter.mpr ⟨mem_powersetCard.mpr ⟨subset_univ _, hOther⟩, by linarith only [hOtherSum, hLt]⟩
  have hInj : Set.InjOn other ↑light := by
    intro I _ J _ hEq
    have hInv (K : Finset (Fin 4)) : other (other K) = K := Finset.sdiff_sdiff_eq_self (subset_univ _)
    rw [← hInv I, ← hInv J, hEq]
  have hCount : light.card ≤ heavy.card := card_le_card_of_injOn other hMap hInj
  have hTotal : light.card + heavy.card = 6 := by
    rw [card_sdiff_add_card_eq_card (filter_subset _ _)]
    norm_num [pairs, card_powersetCard]
    decide
  change 3 ≤ heavy.card
  omega
/-- Smooth pair-marking weight for compensating the negative four-coordinate term. -/
def cubeRootQuarticMarkWeight (p : CubeRootParameters c)
    (k : ℕ) (I : Finset (Fin k)) (absolute : Fin k → ℝ) : ℝ :=
  if I.card = 2 then 2 * groupedLowerCut p.gap (1 / 2) (roughBlockScale absolute I) *
    ∏ i ∈ I, groupedLowerCut p.gap (-p.lower) (-absolute i) else 0
/-- The quartic pair-marking weight is nonnegative. -/
theorem cubeRootQuarticMarkWeight_nonneg (p : CubeRootParameters c)
    (k : ℕ) (I : Finset (Fin k)) (absolute : Fin k → ℝ) : 0 ≤ cubeRootQuarticMarkWeight p k I absolute := by
  unfold cubeRootQuarticMarkWeight
  split_ifs
  · exact mul_nonneg (mul_nonneg (by norm_num) (Real.smoothTransition.nonneg _))
      (prod_nonneg (fun _ _ => Real.smoothTransition.nonneg _))
  · exact le_rfl
/-- The quartic pair-marking weight is smooth in its coordinates. -/
theorem contDiff_cubeRootQuarticMarkWeight (p : CubeRootParameters c) (k : ℕ) (I : Finset (Fin k)) :
    ContDiff ℝ ∞ (cubeRootQuarticMarkWeight p k I) := by
  change ContDiff ℝ ∞ (fun θ => cubeRootQuarticMarkWeight p k I θ)
  unfold cubeRootQuarticMarkWeight
  split_ifs
  · have hSum : ContDiff ℝ ∞ (fun θ : Fin k → ℝ => roughBlockScale θ I) :=
      ContDiff.sum (fun i _ => contDiff_apply ℝ _ i)
    have hLower (cutoff : ℝ) : ContDiff ℝ ∞ (groupedLowerCut p.gap cutoff) := by
      unfold groupedLowerCut
      exact Real.smoothTransition.contDiff.comp ((contDiff_id.sub contDiff_const).div_const _)
    exact (contDiff_const.mul ((hLower (1 / 2)).comp hSum)).mul
      (contDiff_prod (fun i _ => (hLower (-p.lower)).comp (contDiff_apply ℝ _ i).neg))
  · exact contDiff_const
/-- The admissible quartic pair marks have total weight at least six, covering the negative multiplicity. -/
theorem cubeRootQuarticMarkWeight_sum_ge_six (p : CubeRootParameters c) {absolute normalized : Fin 4 → ℝ}
    (hSum : (∑ i, normalized i) = 1)
    (hClose : ∀ S : Finset (Fin 4), S.Nonempty →
      |roughBlockScale absolute S - roughBlockScale normalized S| ≤ p.gap / 8)
    (hCoords : ∀ i, normalized i ≤ p.lower) :
    6 ≤ ∑ I ∈ (groupedMarkSets 4 .compensation).filter
      (fun I => p.upper - p.gap / 8 ≤ roughBlockScale absolute (Finset.univ \ I)),
        cubeRootQuarticMarkWeight p 4 I absolute := by
  classical
  let heavy := ((Finset.univ : Finset (Fin 4)).powersetCard 2).filter (fun I => 1 / 2 ≤ roughBlockScale normalized I)
  let long := (groupedMarkSets 4 .compensation).filter
    (fun I => p.upper - p.gap / 8 ≤ roughBlockScale absolute (Finset.univ \ I))
  have hCard (I : Finset (Fin 4)) (hI : I ∈ heavy) : I.card = 2 := (mem_powersetCard.mp (mem_filter.mp hI).1).2
  have hLong : heavy ⊆ long := by
    intro I hI
    have hN := hCard I hI
    have hNonempty : I.Nonempty := card_pos.mp (by omega)
    have hProper : I ≠ (Finset.univ : Finset (Fin 4)) := by
      intro h
      simp [h] at hN
    have hComp : ((Finset.univ : Finset (Fin 4)) \ I).Nonempty := by
      apply card_pos.mp
      have h := card_sdiff_add_card_eq_card (subset_univ I)
      simp only [card_univ, Fintype.card_fin] at h
      omega
    have hA : 0 ≤ p.lower := by unfold CubeRootParameters.lower; linarith only [c.endpoint_bounds.1]
    have hBound := scale_le_of_card_le hA hCoords hN.le
    have hRest : roughBlockScale normalized (Finset.univ \ I) + roughBlockScale normalized I = 1 :=
      (sum_sdiff (subset_univ I)).trans hSum
    have hMargin : p.upper < 1 - 2 * p.lower := by
      unfold CubeRootParameters.upper CubeRootParameters.lower
      linarith only [c.endpoint_bounds.2]
    have hAbs := (abs_le.mp (hClose _ hComp)).1
    refine mem_filter.mpr ⟨?_, by linarith only [hBound, hRest, hMargin, hAbs]⟩
    exact mem_erase.mpr ⟨hProper, mem_erase.mpr ⟨hNonempty.ne_empty, mem_powerset.mpr (subset_univ _)⟩⟩
  have hWeight (I : Finset (Fin 4)) (hI : I ∈ heavy) : cubeRootQuarticMarkWeight p 4 I absolute = 2 := by
    have hN := hCard I hI
    have hNonempty : I.Nonempty := card_pos.mp (by omega)
    have hLarge := (mem_filter.mp hI).2
    have hLo := (abs_le.mp (hClose I hNonempty)).1
    have hEach (i : Fin 4) : absolute i ≤ p.lower + p.gap / 8 := by
      have h := (abs_le.mp (hClose {i} (singleton_nonempty i))).2
      simp only [roughBlockScale, sum_singleton] at h
      linarith only [h, hCoords i]
    unfold cubeRootQuarticMarkWeight
    rw [ite_eq_left hN, groupedLowerCut_eq_one p.gap_pos (by linarith only [hLo, hLarge]), mul_one]
    rw [prod_eq_one (fun i _ => groupedLowerCut_eq_one p.gap_pos (by linarith only [hEach i])), mul_one]
  calc
    _ ≤ (heavy.card : ℝ) * 2 := by
      have h : (3 : ℝ) ≤ heavy.card := by exact_mod_cast cubeRootQuarticMarkedPairs_card hSum
      linarith only [h]
    _ = ∑ I ∈ heavy, cubeRootQuarticMarkWeight p 4 I absolute := by simp only [sum_congr rfl hWeight, sum_const, nsmul_eq_mul]
    _ ≤ _ := sum_le_sum_of_subset_of_nonneg hLong (fun I _ _ => cubeRootQuarticMarkWeight_nonneg p _ I _)
/-- Indicator selecting exactly the four-coordinate mode. -/
def cubeRootQuarticWindow (k : ℕ) (_ : Fin k → ℕ) (_ : Fin k → ℝ) : ℝ := if k = 4 then 1 else 0

/-- The two-mark compensation dominates the actual quartic negative coefficient. -/
theorem eventually_cubeRootQuarticCompensation_covers (p : CubeRootParameters c) :
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) →
      (n : ℝ) ≤ 2 * x.X → Squarefree n →
      cubeRootWindowCoefficient x p .negative cubeRootQuarticWindow n ≤
        cubeRootMarkedCoefficient x p p.compensationRoughExponent (cubeRootQuarticMarkWeight p) n := by
  obtain ⟨Y₁, hY₁, hLog⟩ := eventually_cubeRootCentralLogScale p
  obtain ⟨Y₂, hY₂⟩ := Filter.eventually_atTop.mp
    ((tendsto_rpow_atTop (div_pos p.gap_pos (by norm_num : (0 : ℝ) < 8))).eventually_ge_atTop (2 : ℝ))
  refine ⟨max Y₁ Y₂, hY₁.trans (le_max_left _ _), ?_⟩
  intro x n hx hlo hhi hSq
  obtain ⟨hn, hLogScale⟩ := hLog x n ((le_max_left _ _).trans hx) hlo hhi
  refine cubeRootWindowCoefficient_le_markedCoefficient x p .negative p.compensationRoughExponent
    (fun k _ _ => by unfold cubeRootQuarticWindow; split_ifs <;> norm_num)
    (cubeRootQuarticMarkWeight_nonneg p) hSq ?_
  intro k hk j hj a ha t absolute hActive hWindow
  have hk₄ : k = 4 := by
    by_contra h
    simp [cubeRootQuarticWindow, h] at hWindow
  have hExponent := roughAtomTuples_exponents_eq_one_of_squarefree hj ha hSq
  have ht : (∏ i, t i) = (n : ℝ) := by
    dsimp only [t]
    rw [← Nat.cast_prod]
    exact congrArg (fun u : ℕ => (u : ℝ)) (mem_filter.mp ha).2
  have haPrime (i) : (a i).Prime := (mem_filter.mp (Fintype.mem_piFinset.mp (mem_filter.mp ha).1 i)).2
  have htEq (i) : t i = (a i : ℝ) := by simp only [t, hExponent, pow_one]
  have hPositive (i) : 1 ≤ t i := htEq i ▸ (by exact_mod_cast (haPrime i).one_lt.le)
  obtain ⟨hSurvive, hSum, hClose, hCoordinates⟩ :=
    cubeRootActiveTuple_coordinates x p .negative t ht hn hPositive hLogScale hActive
  subst k
  refine ⟨?_, ?_⟩
  · intro i
    have hLo := (abs_le.mp (hClose {i} (singleton_nonempty i))).1
    simp only [roughBlockScale, sum_singleton] at hLo
    have hi : p.width - p.gap / 8 ≤ absolute i := by linarith only [hLo, (hCoordinates i).1]
    rw [← htEq i]
    exact cubeRootCompensation_primePlateau x p (zero_lt_one.trans_le (hPositive i))
      (hY₂ x.X ((le_max_right _ _).trans hx)) hi
  · rw [cubeRootQuarticMultiplier_eq_neg_six p hSurvive hSum hClose hCoordinates]
    have h := cubeRootQuarticMarkWeight_sum_ge_six p hSum hClose (fun i => (hCoordinates i).2.le)
    simpa [cubeRootQuarticWindow, RoughLogPart.multiplier] using h
/-- For large central squarefree integers, quartic compensation marks cover the ordered quartic contribution. -/
theorem eventually_cubeRootOrderedQuarticCompensation_covers (p : CubeRootParameters c)
    {short : Finset (Finset (Fin 4))} (hShort : short ∈ cubeRootBlockPatterns 4) :
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) →
      (n : ℝ) ≤ 2 * x.X → Squarefree n →
      cubeRootWindowCoefficient x p .negative (cubeRootOrderedRegionWindow p short) n ≤
        cubeRootMarkedCoefficient x p p.compensationRoughExponent (cubeRootQuarticMarkWeight p) n := by
  obtain ⟨Y, hY, hCover⟩ := eventually_cubeRootQuarticCompensation_covers p
  refine ⟨Y, hY, fun x n hx hlo hhi hSq => (cubeRootWindowCoefficient_le_of_window_le x p .negative ?_ n).trans
    (hCover x n hx hlo hhi hSq)⟩
  intro k j θ
  by_cases hk : k = 4
  · subst k
    simpa only [cubeRootOrderedRegionWindow_same, cubeRootQuarticWindow, ite_true] using
      cubeRootOrderedPatternWindow_le_one p hShort θ
  · simp [cubeRootOrderedRegionWindow, cubeRootQuarticWindow, hk]

/-- A closed region with no points contributes no central coefficient. -/
theorem eventually_cubeRootOrderedRegionCoefficient_eq_zero_of_empty (p : CubeRootParameters c) {m : ℕ}
    {short : Finset (Finset (Fin m))} (hEmpty : ¬ (cubeRootClosedRegion p short).Nonempty) :
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) →
      (n : ℝ) ≤ 2 * x.X → ∀ part : RoughLogPart,
      cubeRootWindowCoefficient x p part (cubeRootOrderedRegionWindow p short) n = 0 := by
  obtain ⟨Y, hY, hLog⟩ := eventually_cubeRootCentralLogScale p
  refine ⟨Y, hY, ?_⟩
  intro x n hx hlo hhi part
  obtain ⟨hn, hRatio⟩ := hLog x n hx hlo hhi
  unfold cubeRootWindowCoefficient
  refine Finset.sum_eq_zero (fun k hk => Finset.sum_eq_zero (fun j _ => Finset.sum_eq_zero fun a ha => ?_))
  let t (i : Fin k) : ℝ := (a i ^ j i : ℕ)
  let absolute (i : Fin k) := roughAtomScale x (t i)
  let window := cubeRootOrderedRegionWindow p short k j absolute
  change (cubeRootPartTupleWeight x p part t * _) * window = 0
  by_cases hw : window = 0
  · rw [hw, mul_zero]
  by_cases htW : cubeRootPartTupleWeight x p part t = 0
  · rw [htW, zero_mul, zero_mul]
  have hk' : k = m := by
    by_contra h
    apply hw
    simp [window, cubeRootOrderedRegionWindow, h]
  subst k
  have ht : (∏ i, t i) = (n : ℝ) := by
    dsimp only [t]
    rw [← Nat.cast_prod]
    exact congrArg (fun u : ℕ => (u : ℝ)) (mem_filter.mp ha).2
  have hPositive (i : Fin m) : 1 ≤ t i := by
    have hPrime := (mem_filter.mp (Fintype.mem_piFinset.mp (mem_filter.mp ha).1 i)).2
    change (1 : ℝ) ≤ (a i ^ j i : ℕ)
    exact_mod_cast (show (1 : ℕ) ≤ a i ^ j i from one_le_pow₀ hPrime.one_lt.le)
  have hActive : 0 < cubeRootPartTupleWeight x p part t := lt_of_le_of_ne
    (cubeRootPartTupleWeight_nonneg x p part t (ht.symm ▸ hn.le)) (Ne.symm htW)
  have hSelect : 0 < cubeRootOrderedPatternWindow p short absolute := by
    change cubeRootOrderedRegionWindow p short m j absolute ≠ 0 at hw
    rw [cubeRootOrderedRegionWindow_same] at hw
    exact lt_of_le_of_ne (cubeRootOrderedPatternWindow_nonneg p short absolute) (Ne.symm hw)
  let normalized (i : Fin m) := Real.log (t i) / Real.log (n : ℝ)
  let s := Real.log (n : ℝ) / Real.log x.X
  have hLogX : 0 < Real.log x.X := Real.log_pos (by linarith only [x.two_le])
  have hs : 0 < s := div_pos (Real.log_pos hn) hLogX
  have hAbsolute : absolute = s • normalized := by
    funext i
    change Real.log (t i) / Real.log x.X = (Real.log (n : ℝ) / Real.log x.X) * (Real.log (t i) / Real.log (n : ℝ))
    field_simp [hLogX.ne', (Real.log_pos hn).ne']
  obtain ⟨hSurvive, hSum, hClose, hCoords⟩ := cubeRootActiveTuple_coordinates x p part t ht hn hPositive hRatio hActive
  obtain ⟨ρ, hRegion, _⟩ := cubeRootOrderedPatternWindow_region p (mem_Icc.mp hk).2 hs hAbsolute hSurvive hClose
    (fun i => Set.Ioo_subset_Icc_self (hCoords i)) hSum hSelect
  exact (hEmpty ⟨normalized ∘ ρ, hRegion⟩).elim

/-- A marked plateau covers a refinement of an ordered region if the refined
window selects the compact subregion at sufficiently small changes of scale. -/
theorem eventually_cubeRootOrderedSubregionCompensation_covers (p : CubeRootParameters c) {m : ℕ}
    {short : Finset (Finset (Fin m))} (hShort : short ∈ cubeRootBlockPatterns m)
    {K : Set (Fin m → ℝ)} (hK : IsCompact K) (hSub : K ⊆ cubeRootClosedRegion p short)
    (window : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ)
    (hNonneg : ∀ k j θ, 0 ≤ window k j θ)
    (hWindow_le : ∀ k j θ, window k j θ ≤ cubeRootOrderedRegionWindow p short k j θ)
    {tolerance : ℝ} (hTolerance : 0 < tolerance)
    (hSelect : ∀ θ ∈ cubeRootClosedRegion p short, ∀ (ρ : Equiv.Perm (Fin m)) (j : Fin m → ℕ) (s : ℝ),
      |s - 1| ≤ tolerance → 0 < window m j ((s • θ) ∘ ρ) → θ ∈ K)
    (I : Finset (Fin m)) (hI : I.Nonempty) (hProper : I ≠ Finset.univ)
    (hLong : ∀ θ ∈ K, p.upper ≤ roughBlockScale θ (Finset.univ \ I))
    (U : Set (Fin I.card → ℝ)) (hOpen : IsOpen U)
    (hInside : ∀ θ ∈ K, cubeRootMarkProjection I θ ∈ U) :
    ∃ plateau : (Fin I.card → ℝ) → ℝ, ContDiff ℝ ∞ plateau ∧
      (∀ a, plateau a ∈ Set.Icc 0 1) ∧
      (∀ a, plateau a ≠ 0 → a ∈ U ∧ (∑ i, a i) < 1 - p.lower) ∧
      ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) →
        (n : ℝ) ≤ 2 * x.X → Squarefree n → ∀ part : RoughLogPart,
        cubeRootWindowCoefficient x p part window n ≤
          cubeRootMarkedCoefficient x p p.compensationRoughExponent
            (cubeRootProjectedMarkWeight (fun a => part.multiplier (cubeRootPatternMultiplier short : ℝ) * plateau a)) n := by
  obtain ⟨η, hη, plateau, hSmooth, hRange, hOne, hSupport⟩ :=
    exists_cubeRootScaledMarkPlateau p I hK (fun _ hθ => (hSub hθ).2.2.1) hLong U hOpen hInside
  let δ := min η (min tolerance (p.gap / 8))
  have hTol : 0 < δ := lt_min hη (lt_min hTolerance (div_pos p.gap_pos (by norm_num)))
  have hδ₁ : δ ≤ η := min_le_left _ _
  have hδ₂ : δ ≤ tolerance := (min_le_right _ _).trans (min_le_left _ _)
  have hδ₃ : δ ≤ p.gap / 8 := (min_le_right _ _).trans (min_le_right _ _)
  have hSmall : δ < 1 := hδ₃.trans_lt (by linarith only [p.gap_lt])
  obtain ⟨Y₁, hY₁, hLog⟩ := eventually_cubeRootCentralLogScale_of_pos hTol hSmall
  obtain ⟨Y₂, hPow⟩ := Filter.eventually_atTop.mp
    ((tendsto_rpow_atTop (div_pos p.gap_pos (by norm_num : (0 : ℝ) < 8))).eventually_ge_atTop (2 : ℝ))
  refine ⟨plateau, hSmooth, hRange, hSupport, max Y₁ Y₂, hY₁.trans (le_max_left _ _), ?_⟩
  intro x n hx hlo hhi hSq part
  obtain ⟨hn, hLogScale⟩ := hLog x n ((le_max_left _ _).trans hx) hlo hhi
  let C := part.multiplier (cubeRootPatternMultiplier short : ℝ)
  let weight := fun a => C * plateau a
  have hC : 0 ≤ C := part.multiplier_nonneg _
  have hWeight (a) : 0 ≤ weight a := mul_nonneg hC (hRange a).1
  refine cubeRootWindowCoefficient_le_markedCoefficient x p part p.compensationRoughExponent
    hNonneg (cubeRootProjectedMarkWeight_nonneg hWeight) hSq ?_
  intro k hk j hj a ha t absolute hActive hWindow
  have hWindow' : 0 < cubeRootOrderedRegionWindow p short k j absolute := hWindow.trans_le (hWindow_le _ _ _)
  have hDim : k = m := by
    by_contra h
    simp [cubeRootOrderedRegionWindow, h] at hWindow'
  subst k
  rw [cubeRootOrderedRegionWindow_same] at hWindow'
  have hJ := roughAtomTuples_exponents_eq_one_of_squarefree hj ha hSq
  have htEq (i : Fin m) : t i = (a i : ℝ) := by simp [t, hJ]
  have hPositive (i : Fin m) : 1 ≤ t i := by
    rw [htEq i]
    have hi := (mem_filter.mp (Fintype.mem_piFinset.mp (mem_filter.mp ha).1 i)).2
    exact_mod_cast hi.one_lt.le
  have ht : (∏ i, t i) = (n : ℝ) := by
    dsimp only [t]
    rw [← Nat.cast_prod]
    exact congrArg (fun u : ℕ => (u : ℝ)) (mem_filter.mp ha).2
  let normalized (i : Fin m) := Real.log (t i) / Real.log (n : ℝ)
  let s := Real.log (n : ℝ) / Real.log x.X
  have hLogX : 0 < Real.log x.X := Real.log_pos (by linarith only [x.two_le])
  have hs : 0 < s := div_pos (Real.log_pos hn) hLogX
  have hAbsolute : absolute = s • normalized := by
    funext i
    change Real.log (t i) / Real.log x.X = (Real.log (n : ℝ) / Real.log x.X) * (Real.log (t i) / Real.log (n : ℝ))
    field_simp [hLogX.ne', (Real.log_pos hn).ne']
  obtain ⟨hSurvive, hSum, hClose, hCoords⟩ := cubeRootActiveTuple_coordinates x p part t ht hn hPositive
    (hLogScale.trans hδ₃) hActive
  obtain ⟨ρ, hRegion, hMultiplier⟩ := cubeRootOrderedPatternWindow_region p (mem_Icc.mp hk).2 hs hAbsolute hSurvive hClose
    (fun i => Set.Ioo_subset_Icc_self (hCoords i)) hSum hWindow'
  have hSelected : normalized ∘ ρ ∈ K := by
    apply hSelect _ hRegion ρ.symm j s (hLogScale.trans hδ₂)
    have hOriginal : (s • (normalized ∘ ρ)) ∘ ρ.symm = absolute := by
      rw [hAbsolute]
      funext i
      simp [Function.comp_def]
    rwa [hOriginal]
  refine ⟨?_, ?_⟩
  · intro i
    have hLo := (abs_le.mp (hClose {i} (singleton_nonempty i))).1
    simp only [roughBlockScale, sum_singleton] at hLo
    have hi : p.width - p.gap / 8 ≤ absolute i := by linarith only [hLo, (hCoords i).1]
    rw [← htEq i]
    exact cubeRootCompensation_primePlateau x p (zero_lt_one.trans_le (hPositive i))
      (hPow x.X ((le_max_right _ _).trans hx)) hi
  · have hPlateau : plateau (cubeRootMarkProjection I (absolute ∘ ρ)) = 1 := by
      rw [hAbsolute]
      change plateau (s • cubeRootMarkProjection I (normalized ∘ ρ)) = 1
      exact hOne _ hSelected s (hLogScale.trans hδ₁)
    have hOneWindow : window m j absolute ≤ 1 := (hWindow_le _ _ _).trans
      ((cubeRootOrderedRegionWindow_same p short j absolute).trans_le (cubeRootOrderedPatternWindow_le_one p hShort _))
    rw [hMultiplier]
    calc
      _ ≤ C := mul_le_of_le_one_right hC hOneWindow
      _ = weight (cubeRootMarkProjection I (absolute ∘ ρ)) := by simp [weight, hPlateau]
      _ ≤ _ := cubeRootProjectedMark_le_of_long p hI hProper (I.orderIsoOfFin rfl).toEquiv ρ
        (hLong _ hSelected) hClose hWeight

/-- Both signs of an entire ordered region admit marked compensation. -/
theorem eventually_cubeRootOrderedRegionCompensation_covers (p : CubeRootParameters c) {m : ℕ}
    {short : Finset (Finset (Fin m))} (hShort : short ∈ cubeRootBlockPatterns m)
    (I : Finset (Fin m)) (hI : I.Nonempty) (hProper : I ≠ Finset.univ)
    (hLong : ∀ θ ∈ cubeRootClosedRegion p short, p.upper ≤ roughBlockScale θ (Finset.univ \ I))
    (U : Set (Fin I.card → ℝ)) (hOpen : IsOpen U)
    (hInside : ∀ θ ∈ cubeRootClosedRegion p short, cubeRootMarkProjection I θ ∈ U) :
    ∃ plateau : (Fin I.card → ℝ) → ℝ, ContDiff ℝ ∞ plateau ∧
      (∀ a, plateau a ∈ Set.Icc 0 1) ∧
      (∀ a, plateau a ≠ 0 → a ∈ U ∧ (∑ i, a i) < 1 - p.lower) ∧
      ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) →
        (n : ℝ) ≤ 2 * x.X → Squarefree n → ∀ part : RoughLogPart,
        cubeRootWindowCoefficient x p part (cubeRootOrderedRegionWindow p short) n ≤
          cubeRootMarkedCoefficient x p p.compensationRoughExponent
            (cubeRootProjectedMarkWeight (fun a => part.multiplier (cubeRootPatternMultiplier short : ℝ) * plateau a)) n :=
  eventually_cubeRootOrderedSubregionCompensation_covers p hShort
    (isCompact_cubeRootClosedRegion p short) Set.Subset.rfl (cubeRootOrderedRegionWindow p short)
    (cubeRootOrderedRegionWindow_nonneg p short) (fun _ _ _ => le_rfl) p.gap_pos
    (fun _ hθ _ _ _ _ _ => hθ) I hI hProper hLong U hOpen hInside

end LeanGoldbach
