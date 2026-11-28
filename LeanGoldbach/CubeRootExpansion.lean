/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootPartition
import LeanGoldbach.CubeRootRoughConvolution

/-! The two finite telescoping expansions of the comparison multiplier. -/

noncomputable section

open Finset
open scoped ContDiff

namespace LeanGoldbach
/-- For each position in a product difference, keep the preceding g-factors and the following f-factors as its weight. -/
private def productDifferenceWeights {ι : Type*} (f g : ι → ℝ) : List ι → List (ι × ℝ)
  | [] => []
  | a :: L => (a, (L.map f).prod) :: (productDifferenceWeights f g L).map (fun t => (t.1, g a * t.2))
/-- Telescoping the weighted single-factor differences gives the difference of the two full products. -/
private theorem sum_productDifferenceWeights {ι : Type*} (f g : ι → ℝ) (L : List ι) :
    ((productDifferenceWeights f g L).map (fun t => (f t.1 - g t.1) * t.2)).sum =
      (L.map f).prod - (L.map g).prod := by
  induction L with
  | nil => simp [productDifferenceWeights]
  | cons a L ih =>
    have hScale (V : List (ι × ℝ)) :
        ((V.map (fun t => (t.1, g a * t.2))).map (fun t => (f t.1 - g t.1) * t.2)).sum =
          g a * (V.map (fun t => (f t.1 - g t.1) * t.2)).sum := by
      induction V with
      | nil => simp
      | cons b V ihV =>
        simp only [List.map_cons, List.sum_cons, ihV]
        ring
    simp only [productDifferenceWeights, List.map_cons, List.prod_cons, List.sum_cons, hScale, ih]
    ring
/-- Each telescoping term is attached to a member of the original list and has a weight between zero and one under the factor bounds. -/
private theorem productDifferenceWeights_mem {ι : Type*} (f g : ι → ℝ) (L : List ι)
    (hf : ∀ a ∈ L, f a ∈ Set.Icc (0 : ℝ) 1) (hg : ∀ a ∈ L, g a ∈ Set.Icc (0 : ℝ) 1) :
    ∀ t ∈ productDifferenceWeights f g L, t.1 ∈ L ∧ t.2 ∈ Set.Icc (0 : ℝ) 1 := by
  have hMul {u v : ℝ} (hu : u ∈ Set.Icc (0 : ℝ) 1) (hv : v ∈ Set.Icc (0 : ℝ) 1) :
      u * v ∈ Set.Icc (0 : ℝ) 1 :=
    ⟨mul_nonneg hu.1 hv.1, (mul_le_mul_of_nonneg_left hv.2 hu.1).trans (by simpa using hu.2)⟩
  have hProd (V : List ι) (hV : ∀ a ∈ V, f a ∈ Set.Icc (0 : ℝ) 1) :
      (V.map f).prod ∈ Set.Icc (0 : ℝ) 1 := by
    induction V with
    | nil => simp
    | cons a V ih =>
      simpa only [List.map_cons, List.prod_cons] using
        hMul (hV a (List.mem_cons_self ..)) (ih (fun b hb => hV b (List.mem_cons_of_mem _ hb)))
  induction L with
  | nil => simp [productDifferenceWeights]
  | cons a L ih =>
    intro t ht
    rw [productDifferenceWeights, List.mem_cons] at ht
    rcases ht with rfl | ht
    · exact ⟨List.mem_cons_self .., hProd L (fun b hb => hf b (List.mem_cons_of_mem _ hb))⟩
    · obtain ⟨q, hq, rfl⟩ := List.mem_map.mp ht
      obtain ⟨hq₁, hq₂⟩ := ih (fun b hb => hf b (List.mem_cons_of_mem _ hb))
        (fun b hb => hg b (List.mem_cons_of_mem _ hb)) q hq
      exact ⟨List.mem_cons_of_mem _ hq₁, hMul (hg a (List.mem_cons_self ..)) hq₂⟩
/-- Taking a finite product after conversion to a list preserves the product over the original finite set. -/
private theorem prod_map_toList_eq {ι : Type*} (s : Finset ι) (f : ι → ℝ) :
    (s.toList.map f).prod = ∏ a ∈ s, f a := by
  rw [← Multiset.prod_coe, ← Multiset.map_coe, Finset.coe_toList]
  rfl

variable {c : CubeRootCase}

/-- With all blocks allowed, the partition logarithm cancels every tuple with at least two atoms. -/
theorem roughPartitionMultiplier_one_eq_zero {k : ℕ} (hk : 2 ≤ k) (θ : Fin k → ℝ) :
    roughPartitionMultiplier θ (fun _ => 1) = 0 := by
  classical
  let i : Fin k := ⟨0, by omega⟩
  let j : Fin k := ⟨1, by omega⟩
  have hj : j ≠ i := by intro h; have := congrArg Fin.val h; dsimp [i, j] at this; omega
  exact partitionLog_cancel_atom i (fun _ : Finset (Fin k) => 1)
    ⟨j, mem_sdiff.mpr ⟨mem_univ _, by simpa using hj⟩⟩ rfl (fun _ _ _ => rfl)
/-- For one coordinate the partition-log multiplier with constant unit block window equals one. -/
private theorem roughPartitionMultiplier_one_eq_one (θ : Fin 1 → ℝ) :
    roughPartitionMultiplier θ (fun _ => 1) = 1 := by
  let P₀ : Finpartition (univ : Finset (Fin 1)) := ⊥
  have hP (P : Finpartition (univ : Finset (Fin 1))) : P = P₀ := by
    apply bot_unique
    intro S hS
    obtain ⟨j, _⟩ := P.nonempty_of_mem_parts hS
    refine ⟨{j}, Finpartition.mem_bot_iff.mpr ⟨j, mem_univ _, rfl⟩, ?_⟩
    exact fun i _ => mem_singleton.mpr (Subsingleton.elim i j)
  unfold roughPartitionMultiplier
  rw [Finset.sum_eq_single_of_mem P₀ (mem_univ _)]
  · have hCard : P₀.parts.card = 1 := by simp [P₀]
    simp [hCard]
  · intro P _ hne
    exact (hne (hP P)).elim

/-- The block window only changes above the lower endpoint of its transition. -/
theorem cubeRootBlockWindow_eq_one (p : CubeRootParameters c) {t : ℝ}
    (h : t ≤ p.lower + p.width / 3) : cubeRootBlockWindow p t = 1 := by
  have hw : 0 < p.width / 3 := by linarith [p.width_bounds.1]
  unfold cubeRootBlockWindow
  apply Real.smoothTransition.one_of_one_le
  exact (le_div_iff₀ hw).mpr (by linarith)

/-- Any nonzero deletion factor lies in the expanded bilinear interval. -/
theorem cubeRootDeletionFactor_support (p : CubeRootParameters c) {t : ℝ}
    (h : groupedInterval p.gap p.lower p.upper t ≠ 0) :
    t ∈ Set.Ioo (p.lower - p.gap / 4) (p.upper + p.gap / 4) := by
  obtain ⟨h₁, h₂⟩ := mul_ne_zero_iff.mp h
  exact ⟨groupedLowerCut_lt_of_ne_zero p.gap_pos h₁,
    by linarith [groupedLowerCut_lt_of_ne_zero p.gap_pos h₂]⟩

/-- Block weights in the difference of the uncut and cut partition logarithms. -/
def blockOmissionWeights (p : CubeRootParameters c) {k : ℕ} (θ : Fin k → ℝ)
    (P : Finpartition (Finset.univ : Finset (Fin k))) : List (Finset (Fin k) × ℝ) :=
  productDifferenceWeights (fun _ => 1) (fun S => cubeRootBlockWindow p (roughBlockScale θ S)) P.parts.toList

/-- Weights for the difference between the full truncated logarithm and the deleted one. -/
def deletionOmissionWeights (p : CubeRootParameters c) {k : ℕ} (θ : Fin k → ℝ) :
    List (Finset (Fin k) × ℝ) :=
  productDifferenceWeights (fun _ => 1) (fun S => 1 - groupedInterval p.gap p.lower p.upper (roughBlockScale θ S))
    ((Finset.univ : Finset (Fin k)).powerset.erase ∅).toList
/-- Each omitted block belongs to the partition and has its residual weight in the unit interval. -/
theorem blockOmissionWeights_mem (p : CubeRootParameters c) {k : ℕ} (θ : Fin k → ℝ)
    (P : Finpartition (Finset.univ : Finset (Fin k))) {t : Finset (Fin k) × ℝ}
    (ht : t ∈ blockOmissionWeights p θ P) : t.1 ∈ P.parts ∧ t.2 ∈ Set.Icc (0 : ℝ) 1 := by
  have h := productDifferenceWeights_mem (fun _ => 1) (fun S => cubeRootBlockWindow p (roughBlockScale θ S))
    P.parts.toList (fun _ _ => by norm_num) (fun _ _ =>
      ⟨Real.smoothTransition.nonneg _, Real.smoothTransition.le_one _⟩) t ht
  exact ⟨Finset.mem_toList.mp h.1, h.2⟩
/-- Each deletion omission selects a nonempty coordinate subset and has residual weight between zero and one. -/
theorem deletionOmissionWeights_mem (p : CubeRootParameters c) {k : ℕ} (θ : Fin k → ℝ)
    {t : Finset (Fin k) × ℝ} (ht : t ∈ deletionOmissionWeights p θ) :
    t.1.Nonempty ∧ t.2 ∈ Set.Icc (0 : ℝ) 1 := by
  have h := productDifferenceWeights_mem (fun _ => 1)
    (fun S => 1 - groupedInterval p.gap p.lower p.upper (roughBlockScale θ S))
    ((Finset.univ : Finset (Fin k)).powerset.erase ∅).toList (fun _ _ => by norm_num) (fun S _ => by
      obtain ⟨h₁, h₂⟩ := groupedInterval_mem_Icc p.gap p.lower p.upper (roughBlockScale θ S)
      exact ⟨sub_nonneg.mpr h₂, sub_le_self _ h₁⟩) t ht
  exact ⟨Finset.nonempty_iff_ne_empty.mpr (mem_erase.mp (Finset.mem_toList.mp h.1)).1, h.2⟩
/-- Summing the interval-weighted omissions gives one minus the full deletion product. -/
theorem deletionOmissionWeights_sum_eq_one_sub (p : CubeRootParameters c) {k : ℕ} (θ : Fin k → ℝ) :
    (((deletionOmissionWeights p θ).map (fun t =>
      groupedInterval p.gap p.lower p.upper (roughBlockScale θ t.1) * t.2)).sum) = 1 - cubeRootDeletionProduct p θ := by
  have h := sum_productDifferenceWeights (fun _ => 1)
    (fun S => 1 - groupedInterval p.gap p.lower p.upper (roughBlockScale θ S))
    ((Finset.univ : Finset (Fin k)).powerset.erase ∅).toList
  simpa only [sub_sub_cancel, prod_map_toList_eq, Finset.prod_const_one, deletionOmissionWeights,
    cubeRootDeletionProduct] using h

/-- The comparison difference has an exact expansion into omitted long blocks
and omitted subset products inside the bilinear window. -/
theorem cubeRootMultiplierDifference_telescope (p : CubeRootParameters c) {k : ℕ} (θ : Fin k → ℝ) :
    roughPartitionMultiplier θ (fun _ => 1) - cubeRootDeletionProduct p θ *
      roughPartitionMultiplier θ (cubeRootBlockWindow p) =
      (∑ P : Finpartition (Finset.univ : Finset (Fin k)),
        ((-1 : ℝ) ^ (P.parts.card - 1) * ((P.parts.card - 1).factorial : ℝ)) *
          ((blockOmissionWeights p θ P).map (fun t =>
            (1 - cubeRootBlockWindow p (roughBlockScale θ t.1)) * t.2)).sum) +
      (((deletionOmissionWeights p θ).map (fun t =>
          groupedInterval p.gap p.lower p.upper (roughBlockScale θ t.1) * t.2)).sum) *
        roughPartitionMultiplier θ (cubeRootBlockWindow p) := by
  have hBlock (P : Finpartition (Finset.univ : Finset (Fin k))) :
      ((blockOmissionWeights p θ P).map (fun t => (1 - cubeRootBlockWindow p (roughBlockScale θ t.1)) * t.2)).sum =
        (1 - ∏ S ∈ P.parts, cubeRootBlockWindow p (roughBlockScale θ S)) := by
    have h := sum_productDifferenceWeights (fun _ => 1)
      (fun S => cubeRootBlockWindow p (roughBlockScale θ S)) P.parts.toList
    simpa only [blockOmissionWeights, prod_map_toList_eq, Finset.prod_const_one] using h
  simp_rw [hBlock]
  rw [deletionOmissionWeights_sum_eq_one_sub, roughPartitionMultiplier, roughPartitionMultiplier]
  simp only [Finset.prod_const_one]
  simp_rw [mul_sub, mul_one]
  rw [Finset.sum_sub_distrib]
  ring
/-- Arithmetic coefficient of the damped logarithmic tuple expansion for a specified multiplier on log coordinates. -/
def cubeRootLogCoefficientOfMultiplier (x : Scale) (p : CubeRootParameters c)
    (multiplier : ∀ k : ℕ, (Fin k → ℝ) → ℝ) (n : ℕ) : ℝ :=
  ∑ k ∈ Icc 1 groupedMaxAtoms, ∑ j ∈ roughExponents k groupedMaxAtoms,
    ∑ a ∈ roughAtomTuples x j n,
      let θ := fun i => roughAtomScale x ((a i ^ j i : ℕ) : ℝ)
      Real.log n * x.damping n * roughProductWindow x n * multiplier k θ / (k.factorial : ℝ) *
        ∏ i, cubeRootEulerPrimePowerWeight (x.X ^ p.roughExponent) (a i) (j i)
/-- Signed partition-log contribution omitted when a block exceeds the block window. -/
def cubeRootLongBlockOmissionMultiplier (p : CubeRootParameters c) {k : ℕ} (θ : Fin k → ℝ) : ℝ :=
  ∑ P : Finpartition (univ : Finset (Fin k)),
    ((-1 : ℝ) ^ (P.parts.card - 1) * ((P.parts.card - 1).factorial : ℝ)) *
      ((blockOmissionWeights p θ P).map (fun t =>
        (1 - cubeRootBlockWindow p (roughBlockScale θ t.1)) * t.2)).sum
/-- Contribution removed by the deletion windows in the logarithmic partition expansion. -/
def cubeRootDeletionOmissionMultiplier (p : CubeRootParameters c) {k : ℕ} (θ : Fin k → ℝ) : ℝ :=
  (((deletionOmissionWeights p θ).map (fun t =>
    groupedInterval p.gap p.lower p.upper (roughBlockScale θ t.1) * t.2)).sum) *
      roughPartitionMultiplier θ (cubeRootBlockWindow p)
/-- Damped, product-windowed logarithmic Euler coefficient before the partition and deletion cuts. -/
def cubeRootUncutLogCoefficient (x : Scale) (p : CubeRootParameters c) (n : ℕ) : ℝ :=
  Real.log n * x.damping n * roughProductWindow x n * cubeRootEulerAtom (x.X ^ p.roughExponent) n

/-- On the retained degree range, the full partition logarithm is exactly the
Euler prime-power sum, with the same smooth product cutoff. -/
theorem cubeRootUncutLogCoefficient_eq_tupleSum (x : Scale) (p : CubeRootParameters c) (n : ℕ)
    (hn : n ≤ x.H0) (hCut : (n : ℝ) < (x.X ^ p.roughExponent) ^ (groupedMaxAtoms + 1)) :
    cubeRootUncutLogCoefficient x p n =
      cubeRootLogCoefficientOfMultiplier x p (fun _ θ => roughPartitionMultiplier θ (fun _ => 1)) n := by
  have hy : 1 ≤ x.X ^ p.roughExponent :=
    Real.one_le_rpow (by linarith [x.two_le]) p.roughExponent_pos.le
  unfold cubeRootUncutLogCoefficient cubeRootLogCoefficientOfMultiplier
  rw [Finset.sum_eq_single_of_mem 1 (by norm_num [groupedMaxAtoms])]
  · simp only [roughPartitionMultiplier_one_eq_one, Nat.factorial_one, Nat.cast_one, mul_one, div_one,
      ← Finset.mul_sum]
    rw [← cubeRootEulerAtom_pow_eq_roughAtomTuples x hy groupedMaxAtoms 1 n hn hCut, pow_one]
  · intro k hk hk₁
    have hk₂ : 2 ≤ k := by have := (mem_Icc.mp hk).1; omega
    simp only [roughPartitionMultiplier_one_eq_zero hk₂, mul_zero, zero_div, zero_mul, Finset.sum_const_zero]

/-- The actual comparison difference has just the long-block and window
deletion terms, after replacing the prime sum by its smooth rough Euler sum. -/
theorem cubeRootUncutLogCoefficient_sub_eq_omissions (x : Scale) (p : CubeRootParameters c)
    (n : ℕ) (hn : n ≤ x.H0) (hCut : (n : ℝ) < (x.X ^ p.roughExponent) ^ (groupedMaxAtoms + 1)) :
    cubeRootUncutLogCoefficient x p n - cubeRootLogCoefficient x p n =
      cubeRootLogCoefficientOfMultiplier x p (fun _ θ => cubeRootLongBlockOmissionMultiplier p θ) n +
      cubeRootLogCoefficientOfMultiplier x p (fun _ θ => cubeRootDeletionOmissionMultiplier p θ) n := by
  rw [cubeRootUncutLogCoefficient_eq_tupleSum x p n hn hCut]
  unfold cubeRootLogCoefficient cubeRootLogCoefficientOfMultiplier
  rw [← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun a _ => ?_
  let θ (i : Fin k) := roughAtomScale x ((a i ^ j i : ℕ) : ℝ)
  have h := cubeRootMultiplierDifference_telescope p θ
  change roughPartitionMultiplier θ (fun _ => 1) - cubeRootDeletionProduct p θ *
    roughPartitionMultiplier θ (cubeRootBlockWindow p) =
    cubeRootLongBlockOmissionMultiplier p θ + cubeRootDeletionOmissionMultiplier p θ at h
  let f := Real.log (n : ℝ) * x.damping n * roughProductWindow x n
  let w := ∏ i, cubeRootEulerPrimePowerWeight (x.X ^ p.roughExponent) (a i) (j i)
  change f * roughPartitionMultiplier θ (fun _ => 1) / (k.factorial : ℝ) * w -
      f * (cubeRootDeletionProduct p θ * roughPartitionMultiplier θ (cubeRootBlockWindow p)) / (k.factorial : ℝ) * w =
    f * cubeRootLongBlockOmissionMultiplier p θ / (k.factorial : ℝ) * w +
      f * cubeRootDeletionOmissionMultiplier p θ / (k.factorial : ℝ) * w
  linear_combination f * (k.factorial : ℝ)⁻¹ * w * h
/-- Finite exponential sum of the uncut logarithmic Euler coefficients. -/
def cubeRootUncutLogSum (x : Scale) (p : CubeRootParameters c) (α : Circle) : ℂ :=
  ∑ n ∈ Icc 1 x.H0, (cubeRootUncutLogCoefficient x p n : ℂ) * frequency n α
/-- Form the finite exponential sum for an arbitrary log-coordinate multiplier. -/
def cubeRootLogSumOfMultiplier (x : Scale) (p : CubeRootParameters c)
    (multiplier : ∀ k : ℕ, (Fin k → ℝ) → ℝ) (α : Circle) : ℂ :=
  ∑ n ∈ Icc 1 x.H0, (cubeRootLogCoefficientOfMultiplier x p multiplier n : ℂ) * frequency n α
/-- At large scales the product of one more rough factor than the maximum arity exceeds the frequency cutoff. -/
theorem CubeRootParameters.eventually_H0_lt_roughPower (p : CubeRootParameters c) {z : ℝ}
    (hz : p.roughExponent ≤ z) :
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ x : Scale, Y ≤ x.X → (x.H0 : ℝ) < (x.X ^ z) ^ (groupedMaxAtoms + 1) := by
  have hExp : 1 < z * ((groupedMaxAtoms : ℝ) + 1) := by
    have hR : (7 / 400 : ℝ) ≤ p.roughExponent := le_min (by norm_num) (by linarith [p.width_bounds.1])
    norm_num [groupedMaxAtoms]
    linarith only [hR, hz]
  exact Scale.eventually_H0_lt_roughPower z groupedMaxAtoms hExp
/-- Decompose the difference between the uncut and cut logarithmic sums into long-block and deletion omissions. -/
theorem eventually_cubeRootUncutLogSum_sub_eq_omissions (p : CubeRootParameters c) :
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale), Y ≤ x.X → ∀ α : Circle,
      cubeRootUncutLogSum x p α - cubeRootLogSum x p α =
        cubeRootLogSumOfMultiplier x p (fun _ θ => cubeRootLongBlockOmissionMultiplier p θ) α +
        cubeRootLogSumOfMultiplier x p (fun _ θ => cubeRootDeletionOmissionMultiplier p θ) α := by
  obtain ⟨Y, hY, hCut⟩ := p.eventually_H0_lt_roughPower le_rfl
  refine ⟨Y, hY, fun x hx α => ?_⟩
  unfold cubeRootUncutLogSum cubeRootLogSum cubeRootLogSumOfMultiplier
  rw [← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun n hn => ?_
  have hn₁ := (mem_Icc.mp hn).2
  rw [← sub_mul, ← add_mul, ← Complex.ofReal_sub, ← Complex.ofReal_add,
    cubeRootUncutLogCoefficient_sub_eq_omissions x p n hn₁ ((Nat.cast_le.mpr hn₁).trans_lt (hCut x hx))]

end LeanGoldbach
