/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootCoverage

/-! The nonnegative frequency weights of the cube-root logarithm in (DLV-E59). -/

noncomputable section

open Finset

namespace LeanGoldbach

variable {c : CubeRootCase}
/-- All deletion factors together have a weight between zero and one. -/
theorem cubeRootDeletionProduct_mem_unitInterval (p : CubeRootParameters c) {k : ℕ} (θ : Fin k → ℝ) :
    cubeRootDeletionProduct p θ ∈ Set.Icc 0 1 := by
  unfold cubeRootDeletionProduct
  apply product_mem_unitInterval
  intro S _
  have h := groupedInterval_mem_Icc p.gap p.lower p.upper (roughBlockScale θ S)
  exact ⟨sub_nonneg.mpr h.2, sub_le_self _ h.1⟩

/-- The sign weights have a smooth expression wherever the deletion product survives. -/
theorem cubeRootPartition_weight_eq_smooth (p : CubeRootParameters c) {k : ℕ} (θ : Fin k → ℝ)
    (part : RoughLogPart) :
    cubeRootDeletionProduct p θ * part.multiplier (roughPartitionMultiplier θ (cubeRootBlockWindow p)) =
      cubeRootDeletionProduct p θ * part.smoothMultiplier (roughPartitionMultiplier θ (cubeRootBlockWindow p)) := by
  by_cases hP : cubeRootDeletionProduct p θ = 0
  · simp [hP]
  obtain ⟨z, hz⟩ := cubeRootPartitionMultiplier_integer p θ hP
  have h (j : ℤ) : max (j : ℝ) 0 = (j : ℝ) * Real.smoothTransition (2 * ((j : ℝ) - 1 / 4)) := by
    by_cases hj : j ≤ 0
    · have hj' : (j : ℝ) ≤ 0 := by exact_mod_cast hj
      rw [max_eq_right hj', Real.smoothTransition.zero_of_nonpos (by linarith only [hj'] :
        2 * ((j : ℝ) - 1 / 4) ≤ 0), mul_zero]
    · have hj' : 1 ≤ (j : ℝ) := by exact_mod_cast (show (1 : ℤ) ≤ j by omega)
      rw [max_eq_left (by linarith only [hj'] : (0 : ℝ) ≤ j),
        Real.smoothTransition.one_of_one_le (by linarith only [hj'] : 1 ≤ 2 * ((j : ℝ) - 1 / 4)), mul_one]
  rw [hz]
  congr 1
  cases part
  · exact h z
  · simpa only [Int.cast_neg, RoughLogPart.multiplier, RoughLogPart.smoothMultiplier] using h (-z)

/-- The positive or negative part of the partition multiplier with the common smooth weights. -/
def cubeRootPartTupleWeight (x : Scale) (p : CubeRootParameters c) (part : RoughLogPart)
    {k : ℕ} (t : Fin k → ℝ) : ℝ :=
  let n := ∏ i, t i
  let θ := fun i => roughAtomScale x (t i)
  Real.log n * x.damping n * roughProductWindow x n *
    (cubeRootDeletionProduct p θ * part.multiplier (roughPartitionMultiplier θ (cubeRootBlockWindow p))) /
    (k.factorial : ℝ)
/-- Separates the signed logarithmic tuple weight into positive and negative parts. -/
theorem cubeRootLogTupleWeight_eq_parts (x : Scale) (p : CubeRootParameters c) {k : ℕ} (t : Fin k → ℝ) :
    cubeRootLogTupleWeight x p t =
      cubeRootPartTupleWeight x p .positive t - cubeRootPartTupleWeight x p .negative t := by
  simp only [cubeRootLogTupleWeight, cubeRootPartTupleWeight]
  rw [← sub_div, ← mul_sub, ← mul_sub, roughPartitionMultiplier_signed]
/-- Each sign part gives a nonnegative tuple weight. -/
theorem cubeRootPartTupleWeight_nonneg (x : Scale) (p : CubeRootParameters c) (part : RoughLogPart)
    {k : ℕ} (t : Fin k → ℝ) (hn : 1 ≤ ∏ i, t i) : 0 ≤ cubeRootPartTupleWeight x p part t := by
  unfold cubeRootPartTupleWeight
  exact div_nonneg (mul_nonneg
    (mul_nonneg (mul_nonneg (Real.log_nonneg hn) (Real.exp_nonneg _)) (Real.smoothTransition.nonneg _))
    (mul_nonneg (cubeRootDeletionProduct_mem_unitInterval p _).1 (part.multiplier_nonneg _))) (Nat.cast_nonneg _)

/-- Restrict a sign weight by a mode window on the prime powers and their exponents. -/
def cubeRootWindowCoefficient (x : Scale) (p : CubeRootParameters c) (part : RoughLogPart)
    (window : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ) (n : ℕ) : ℝ :=
  ∑ k ∈ Icc 1 groupedMaxAtoms, ∑ j ∈ roughExponents k groupedMaxAtoms, ∑ a ∈ roughAtomTuples x j n,
    (cubeRootPartTupleWeight x p part (fun i => (a i ^ j i : ℕ)) *
      ∏ i, cubeRootEulerPrimePowerWeight (x.X ^ p.roughExponent) (a i) (j i)) *
      window k j (fun i => roughAtomScale x (a i ^ j i : ℕ))
/-- A nonnegative window gives nonnegative arithmetic coefficients. -/
theorem cubeRootWindowCoefficient_nonneg (x : Scale) (p : CubeRootParameters c) (part : RoughLogPart)
    {window : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ}
    (hWindow : ∀ k j θ, 0 ≤ window k j θ) (n : ℕ) : 0 ≤ cubeRootWindowCoefficient x p part window n := by
  unfold cubeRootWindowCoefficient
  refine Finset.sum_nonneg (fun k _ => Finset.sum_nonneg (fun j _ => Finset.sum_nonneg fun a ha => ?_))
  have hPrime (i : Fin k) : (a i).Prime :=
    (mem_filter.mp (Fintype.mem_piFinset.mp (mem_filter.mp ha).1 i)).2
  have hn : 1 ≤ ∏ i, (((a i ^ j i : ℕ) : ℝ)) := by
    refine Finset.one_le_prod₀ fun i _ => ?_
    rw [Nat.cast_pow]
    exact one_le_pow₀ (by exact_mod_cast (hPrime i).one_lt.le)
  exact mul_nonneg (mul_nonneg (cubeRootPartTupleWeight_nonneg x p part _ hn)
    (Finset.prod_nonneg fun _ _ => cubeRootEulerPrimePowerWeight_nonneg _ _ _)) (hWindow _ _ _)
/-- Increasing a window pointwise increases the corresponding arithmetic coefficient. -/
theorem cubeRootWindowCoefficient_le_of_window_le (x : Scale) (p : CubeRootParameters c) (part : RoughLogPart)
    {window₁ window₂ : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ}
    (hWindow : ∀ k j θ, window₁ k j θ ≤ window₂ k j θ) (n : ℕ) :
    cubeRootWindowCoefficient x p part window₁ n ≤ cubeRootWindowCoefficient x p part window₂ n := by
  unfold cubeRootWindowCoefficient
  refine Finset.sum_le_sum fun k _ => Finset.sum_le_sum fun j _ => Finset.sum_le_sum fun a ha => ?_
  have ht : (1 : ℝ) ≤ ∏ i, ((a i ^ j i : ℕ) : ℝ) := by
    refine Finset.one_le_prod₀ fun i _ => ?_
    have hPrime := (mem_filter.mp (Fintype.mem_piFinset.mp (mem_filter.mp ha).1 i)).2
    exact_mod_cast (show (1 : ℕ) ≤ a i ^ j i from one_le_pow₀ hPrime.one_lt.le)
  exact mul_le_mul_of_nonneg_left (hWindow _ _ _) (mul_nonneg (cubeRootPartTupleWeight_nonneg x p part _ ht)
    (Finset.prod_nonneg fun _ _ => cubeRootEulerPrimePowerWeight_nonneg _ _ _))

/-- The nonnegative frequency weights, splitting the multiplier tuple by tuple. -/
def cubeRootPartCoefficient (x : Scale) (p : CubeRootParameters c) (part : RoughLogPart) (n : ℕ) : ℝ :=
  cubeRootWindowCoefficient x p part (fun _ _ _ => 1) n
/-- The arithmetic coefficient of either sign part is nonnegative. -/
theorem cubeRootPartCoefficient_nonneg (x : Scale) (p : CubeRootParameters c) (part : RoughLogPart) (n : ℕ) :
    0 ≤ cubeRootPartCoefficient x p part n :=
  cubeRootWindowCoefficient_nonneg x p part (fun _ _ _ => zero_le_one) n
/-- Adding windows adds their arithmetic coefficients. -/
private theorem cubeRootWindowCoefficient_add (x : Scale) (p : CubeRootParameters c) (part : RoughLogPart)
    (first second : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ) (n : ℕ) :
    cubeRootWindowCoefficient x p part (fun k j θ => first k j θ + second k j θ) n =
      cubeRootWindowCoefficient x p part first n + cubeRootWindowCoefficient x p part second n := by
  simp only [cubeRootWindowCoefficient, mul_add, Finset.sum_add_distrib]
/-- Taking a finite sum of windows commutes with formation of the arithmetic coefficient. -/
theorem cubeRootWindowCoefficient_sum {ι : Type*} (x : Scale) (p : CubeRootParameters c)
    (part : RoughLogPart) (modes : Finset ι) (windows : ι → ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ)
    (n : ℕ) : cubeRootWindowCoefficient x p part (fun k j θ => ∑ i ∈ modes, windows i k j θ) n =
      ∑ i ∈ modes, cubeRootWindowCoefficient x p part (windows i) n := by
  unfold cubeRootWindowCoefficient
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm (s := modes)]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [Finset.sum_comm (s := modes)]
  exact Finset.sum_congr rfl (fun j _ => Finset.sum_comm)

/-- A partition of unity on the tuples gives an exact decomposition into mode and boundary coefficients. -/
theorem cubeRootWindowCoefficients_sum_boundary_eq {ι : Type*} (x : Scale) (p : CubeRootParameters c)
    (part : RoughLogPart) (modes : Finset ι) (windows : ι → ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ)
    (boundary : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ)
    (hPartition : ∀ k j θ, (∑ i ∈ modes, windows i k j θ) + boundary k j θ = 1) (n : ℕ) :
    (∑ i ∈ modes, cubeRootWindowCoefficient x p part (windows i) n) +
      cubeRootWindowCoefficient x p part boundary n = cubeRootPartCoefficient x p part n := by
  rw [← cubeRootWindowCoefficient_sum, ← cubeRootWindowCoefficient_add]
  exact congrArg (fun w => cubeRootWindowCoefficient x p part w n) (funext fun k =>
    funext fun j => funext (hPartition k j))
/-- The logarithmic coefficient is the difference between its two nonnegative parts. -/
theorem cubeRootLogCoefficient_eq_parts (x : Scale) (p : CubeRootParameters c) (n : ℕ) :
    cubeRootLogCoefficient x p n = cubeRootPartCoefficient x p .positive n - cubeRootPartCoefficient x p .negative n := by
  rw [cubeRootLogCoefficient_eq_tupleSum]
  unfold cubeRootPartCoefficient cubeRootWindowCoefficient
  simp only [mul_one]
  simp_rw [← Finset.sum_sub_distrib, ← sub_mul, ← cubeRootLogTupleWeight_eq_parts]
/-- Fourier sum of the arithmetic coefficients from one sign part. -/
def cubeRootPartSum (x : Scale) (p : CubeRootParameters c) (part : RoughLogPart) (α : Circle) : ℂ :=
  ∑ n ∈ Icc 1 x.H0, (cubeRootPartCoefficient x p part n : ℂ) * frequency n α
/-- The logarithmic signal is the difference of the two sign-part Fourier sums. -/
theorem cubeRootLogSignal_value_eq_parts (x : Scale) (p : CubeRootParameters c) (α : Circle) :
    (cubeRootLogSignal p).value x α = cubeRootPartSum x p .positive α - cubeRootPartSum x p .negative α := by
  change cubeRootLogSum x p α = _
  unfold cubeRootLogSum cubeRootPartSum
  simp_rw [← Finset.sum_sub_distrib, ← sub_mul, ← Complex.ofReal_sub, ← cubeRootLogCoefficient_eq_parts]

/-- A signal with the specified reference and sign-part value has the canonical finite expansion. -/
def cubeRootPartExpansion (p : CubeRootParameters c) (part : RoughLogPart) (s : ArcSignal)
    (hValue : ∀ x α, s.value x α = cubeRootPartSum x p part α) : CubeRootFiniteExpansion s where
  weight x n := cubeRootPartCoefficient x p part n
  nonneg x n := cubeRootPartCoefficient_nonneg x p part n
  value_eq x α := hValue x α

/-- Every prime factor of a surviving sign coefficient is above the ordinary roughness cutoff. -/
theorem cubeRootPartCoefficient_primeDivisor_gt (x : Scale) (p : CubeRootParameters c) (part : RoughLogPart)
    {n q : ℕ} (hCoeff : 0 < cubeRootPartCoefficient x p part n) (hq : q.Prime) (hd : q ∣ n) :
    x.X ^ p.roughExponent < (q : ℝ) := by
  by_contra! hSmall
  apply hCoeff.ne'
  unfold cubeRootPartCoefficient cubeRootWindowCoefficient
  simp only [mul_one]
  refine Finset.sum_eq_zero (fun k _ => Finset.sum_eq_zero (fun j _ => Finset.sum_eq_zero fun a ha => ?_))
  obtain ⟨i, hi⟩ := roughAtomTuples_primeDivisor ha hq hd
  have hWeight : cubeRootEulerPrimePowerWeight (x.X ^ p.roughExponent) (a i) (j i) = 0 := by
    rw [hi]
    exact cubeRootEulerPrimePowerWeight_eq_zero_of_le
      (Real.rpow_pos_of_pos (by linarith only [x.two_le]) _) hSmall (j i)
  rw [Finset.prod_eq_zero (Finset.mem_univ i) hWeight, mul_zero]
/-- Bounds the sign-part tuple weight by the logarithm of the product times the arity budget. -/
private theorem cubeRootPartTupleWeight_le_realLog (x : Scale) (p : CubeRootParameters c) (part : RoughLogPart)
    {k : ℕ} (t : Fin k → ℝ) {n : ℝ} (hn : (∏ i, t i) = n) (hn₁ : 1 ≤ n) :
    cubeRootPartTupleWeight x p part t ≤ Real.log n * groupedPartitionBudget k := by
  let θ (i : Fin k) := roughAtomScale x (t i)
  let C := roughPartitionMultiplier θ (cubeRootBlockWindow p)
  have hX : 0 < x.X := by linarith only [x.two_le]
  have hDamping : x.damping n * roughProductWindow x n ∈ Set.Icc (0 : ℝ) 1 := by
    have hD : x.damping n ≤ 1 := Real.exp_le_one_iff.mpr
      (div_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr (zero_le_one.trans hn₁)) hX.le)
    exact ⟨mul_nonneg (Real.exp_nonneg _) (Real.smoothTransition.nonneg _),
      (mul_le_of_le_one_right (Real.exp_nonneg _) (Real.smoothTransition.le_one _)).trans hD⟩
  have hAvoid := cubeRootDeletionProduct_mem_unitInterval p θ
  have hMultiplier : part.multiplier C ≤ groupedPartitionBudget k := by
    have hAbs : |C| ≤ groupedPartitionBudget k := roughPartitionMultiplier_abs_le_of_unitInterval θ
      (fun _ => ⟨Real.smoothTransition.nonneg _, Real.smoothTransition.le_one _⟩)
    cases part
    · exact max_le ((le_abs_self _).trans hAbs) (groupedPartitionBudget_nonneg _)
    · exact max_le ((neg_le_abs _).trans hAbs) (groupedPartitionBudget_nonneg _)
  have hLog := Real.log_nonneg hn₁
  unfold cubeRootPartTupleWeight
  simp only [hn]
  change (Real.log n * x.damping n * roughProductWindow x n) *
    (cubeRootDeletionProduct p θ * part.multiplier C) / (k.factorial : ℝ) ≤ _
  rw [mul_assoc (Real.log n)]
  have hPart := part.multiplier_nonneg C
  refine (div_le_self (mul_nonneg (mul_nonneg hLog hDamping.1) (mul_nonneg hAvoid.1 hPart))
    (by exact_mod_cast Nat.factorial_pos k)).trans ?_
  have hA := mul_le_of_le_one_left hPart hAvoid.2
  have hD := mul_le_of_le_one_right hLog hDamping.2
  exact mul_le_mul hD (hA.trans hMultiplier) (mul_nonneg hAvoid.1 hPart) hLog
/-- Specializes the logarithmic tuple-weight bound to integer coordinates in the factorization sum. -/
private theorem cubeRootPartTupleWeight_le_log (x : Scale) (p : CubeRootParameters c) (part : RoughLogPart)
    {k n : ℕ} (t : Fin k → ℝ) (hn : (∏ i, t i) = (n : ℝ)) :
    cubeRootPartTupleWeight x p part t ≤ Real.log n * groupedPartitionBudget k := by
  by_cases hn₀ : n = 0
  · simp [cubeRootPartTupleWeight, hn, hn₀]
  · exact cubeRootPartTupleWeight_le_realLog x p part t hn (by exact_mod_cast Nat.one_le_iff_ne_zero.mpr hn₀)

/-- The product cutoff bounds the undivided part weight on the positive tuple measures. -/
theorem cubeRootPartTupleWeight_bounded (x : Scale) (p : CubeRootParameters c) (part : RoughLogPart)
    (k : ℕ) :
    ∃ B : ℝ, 0 ≤ B ∧ ∀ t : Fin k → ℝ, 1 ≤ ∏ i, t i →
      0 ≤ cubeRootPartTupleWeight x p part t ∧ cubeRootPartTupleWeight x p part t ≤ B := by
  let H := x.X * x.log ^ 2
  have hX : 0 < x.X := by linarith [x.two_le]
  have hLog : 0 < x.log := Real.log_pos (by linarith [x.two_le])
  have hH : 0 < H := mul_pos hX (sq_pos_of_pos hLog)
  let B := Real.log (max 1 H) * groupedPartitionBudget k
  have hB : 0 ≤ B := mul_nonneg (Real.log_nonneg (le_max_left _ _)) (groupedPartitionBudget_nonneg _)
  refine ⟨B, hB, fun t ht => ⟨cubeRootPartTupleWeight_nonneg x p part t ht, ?_⟩⟩
  let n := ∏ i, t i
  by_cases hProd : n ≤ H
  · exact (cubeRootPartTupleWeight_le_realLog x p part t rfl ht).trans
      (mul_le_mul_of_nonneg_right
        (Real.log_le_log (zero_lt_one.trans_le ht) (hProd.trans (le_max_right _ _)))
        (groupedPartitionBudget_nonneg _))
  · have hCut : roughProductWindow x n = 0 := by
      unfold roughProductWindow
      apply Real.smoothTransition.zero_of_nonpos
      have h := one_le_div hH |>.mpr (le_of_not_ge hProd)
      rw [mul_div_assoc]
      linarith
    unfold cubeRootPartTupleWeight
    change Real.log n * x.damping n * roughProductWindow x n *
      (cubeRootDeletionProduct p _ * part.multiplier (roughPartitionMultiplier _ (cubeRootBlockWindow p))) /
      (k.factorial : ℝ) ≤ B
    rw [hCut, mul_zero, zero_mul, zero_div]
    exact hB

/-- Both direct sign coefficients satisfy the same uniform logarithmic bound. -/
theorem cubeRootPartCoefficient_le_log :
    ∃ C : ℝ, 0 < C ∧ ∀ (x : Scale) {c : CubeRootCase} (p : CubeRootParameters c) (part : RoughLogPart) (n : ℕ),
      cubeRootPartCoefficient x p part n ≤ C * Real.log n := by
  let budget (k : ℕ) : ℝ := ((roughExponents k groupedMaxAtoms).card : ℝ) * ((k ^ k : ℕ) : ℝ) *
    groupedPartitionBudget k
  let sizes := Icc 1 groupedMaxAtoms
  refine ⟨1 + ∑ k ∈ sizes, budget k, ?_, ?_⟩
  · have h : 0 ≤ ∑ k ∈ sizes, budget k :=
      Finset.sum_nonneg fun k _ => mul_nonneg (by positivity) (groupedPartitionBudget_nonneg k)
    linarith only [h]
  intro x c p part n
  have hLog := Real.log_natCast_nonneg n
  unfold cubeRootPartCoefficient cubeRootWindowCoefficient
  simp only [mul_one]
  calc
    _ ≤ ∑ k ∈ sizes, budget k * Real.log n := by
      apply Finset.sum_le_sum
      intro k _
      have hTerm (j : Fin k → ℕ) (hj : j ∈ roughExponents k groupedMaxAtoms) :
          (∑ a ∈ roughAtomTuples x j n, cubeRootPartTupleWeight x p part (fun i => (a i ^ j i : ℕ)) *
            ∏ i, cubeRootEulerPrimePowerWeight (x.X ^ p.roughExponent) (a i) (j i)) ≤
          ((k ^ k : ℕ) : ℝ) * (Real.log n * groupedPartitionBudget k) := by
        have hExp (i : Fin k) : 0 < j i := (mem_Icc.mp (Fintype.mem_piFinset.mp (mem_filter.mp hj).1 i)).1
        have hB : 0 ≤ Real.log n * groupedPartitionBudget k := mul_nonneg hLog (groupedPartitionBudget_nonneg k)
        refine (Finset.sum_le_sum (g := fun _ => Real.log n * groupedPartitionBudget k) fun a ha => ?_).trans ?_
        · have hN : (∏ i, ((a i ^ j i : ℕ) : ℝ)) = (n : ℝ) := by exact_mod_cast (mem_filter.mp ha).2
          have hProd := product_mem_unitInterval Finset.univ
            (fun i => cubeRootEulerPrimePowerWeight (x.X ^ p.roughExponent) (a i) (j i))
            (fun i _ => ⟨cubeRootEulerPrimePowerWeight_nonneg _ _ _, cubeRootEulerPrimePowerWeight_le_one _ _ (hExp i)⟩)
          have hWeight := cubeRootPartTupleWeight_le_log x p part _ hN
          exact (mul_le_mul_of_nonneg_right hWeight hProd.1).trans (mul_le_of_le_one_right hB hProd.2)
        · rw [Finset.sum_const, nsmul_eq_mul]
          exact mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (roughAtomTuples_card_le x hExp)) hB
      simpa only [Finset.sum_const, nsmul_eq_mul, budget, mul_assoc, mul_comm (Real.log n)] using
        (Finset.sum_le_sum hTerm)
    _ ≤ _ := by
      rw [← Finset.sum_mul]
      exact mul_le_mul_of_nonneg_right (by linarith) hLog

/-- A partition of the genuine sign weights supplies the size and support conditions. -/
theorem CubeRootDiscreteExpansion.centralBounds_of_partBounds {ι κ : Type*}
    {m : CubeRootComparison ι κ} (e : CubeRootDiscreteExpansion m) (p : CubeRootParameters c)
    {Y : ℝ}
    (hParts : ∀ (x : Scale) (n : ℕ), Y ≤ x.X → (n : ℝ) ≤ 2 * x.X →
      e.positiveSum.coeff x n ≤ cubeRootPartCoefficient x p .positive n ∧
      e.negativeSum.coeff x n ≤ cubeRootPartCoefficient x p .negative n) :
    ∃ C : ℝ, 0 ≤ C ∧
      (∀ (x : Scale) (n : ℕ), Y ≤ x.X → (n : ℝ) ≤ 2 * x.X →
        e.positiveSum.coeff x n ≤ C * x.log ∧ e.negativeSum.coeff x n ≤ C * x.log) ∧
      (∀ (x : Scale) (n : ℕ), Y ≤ x.X → (n : ℝ) ≤ 2 * x.X →
        0 < e.positiveSum.coeff x n ∨ 0 < e.negativeSum.coeff x n →
        ∀ q : ℕ, q.Prime → q ∣ n → x.X ^ p.roughExponent < (q : ℝ)) := by
  obtain ⟨C, hC, hLog⟩ := cubeRootPartCoefficient_le_log
  refine ⟨C, hC.le, ?_, ?_⟩
  · intro x n hx hn
    have hSize : Real.log (n : ℝ) ≤ x.log := by
      by_cases h₀ : n = 0
      · subst n
        simp only [Nat.cast_zero, Real.log_zero]
        exact Real.log_nonneg (by linarith only [x.two_le])
      · exact Real.log_le_log (Nat.cast_pos.mpr (Nat.pos_of_ne_zero h₀)) hn
    have hBound (part : RoughLogPart) : cubeRootPartCoefficient x p part n ≤ C * x.log :=
      (hLog x p part n).trans (mul_le_mul_of_nonneg_left hSize hC.le)
    exact ⟨(hParts x n hx hn).1.trans (hBound .positive), (hParts x n hx hn).2.trans (hBound .negative)⟩
  · intro x n hx hn hPos q hq hDiv
    rcases hPos with hPos | hNeg
    · exact cubeRootPartCoefficient_primeDivisor_gt x p .positive
        (hPos.trans_le (hParts x n hx hn).1) hq hDiv
    · exact cubeRootPartCoefficient_primeDivisor_gt x p .negative
        (hNeg.trans_le (hParts x n hx hn).2) hq hDiv
/-- Bounds the comparison coefficient from below on large dyadic even centres using the two sign-part estimates. -/
theorem CubeRootDiscreteExpansion.eventually_adjustment_coefficient_lower_of_partBounds {ι κ : Type*}
    {m : CubeRootComparison ι κ} (e : CubeRootDiscreteExpansion m) (p : CubeRootParameters c)
    {Y : ℝ} (hY : 2 ≤ Y)
    (hParts : ∀ (x : Scale) (n : ℕ), Y ≤ x.X → (n : ℝ) ≤ 2 * x.X →
      e.positiveSum.coeff x n ≤ cubeRootPartCoefficient x p .positive n ∧
      e.negativeSum.coeff x n ≤ cubeRootPartCoefficient x p .negative n)
    (hCover : ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) →
      (n : ℝ) ≤ 2 * x.X → Squarefree n → e.CentralCover x n) :
    ∀ ε : ℝ, 0 < ε → ∃ X₀ : ℝ, 2 ≤ X₀ ∧ ∀ (x : Scale) (N : ℕ), X₀ ≤ x.X →
      x.X < (N : ℝ) → (N : ℝ) ≤ 2 * x.X → Even N →
      -ε * x.X ≤ (coefficient (fun α => m.comparisonSignal.value x α ^ 2 + 2 * m.crossTerm x α) N).re := by
  obtain ⟨_, hC, hBound, hPrime⟩ := e.centralBounds_of_partBounds p hParts
  exact e.eventually_adjustment_coefficient_lower p.roughExponent_pos hC hY hBound hPrime hCover

/-- The same logarithmic and deletion weights as the direct tuple, before choosing its multiplier. -/
def cubeRootTupleBaseWeight (x : Scale) (p : CubeRootParameters c) {k : ℕ} (t : Fin k → ℝ) : ℝ :=
  let n := ∏ i, t i
  Real.log n * x.damping n * roughProductWindow x n *
    cubeRootDeletionProduct p (fun i => roughAtomScale x (t i)) / (k.factorial : ℝ)
/-- The base tuple weight before insertion of the partition multiplier is nonnegative. -/
theorem cubeRootTupleBaseWeight_nonneg (x : Scale) (p : CubeRootParameters c) {k : ℕ}
    (t : Fin k → ℝ) (hn : 1 ≤ ∏ i, t i) : 0 ≤ cubeRootTupleBaseWeight x p t := by
  unfold cubeRootTupleBaseWeight
  exact div_nonneg (mul_nonneg (mul_nonneg (mul_nonneg (Real.log_nonneg hn) (Real.exp_nonneg _))
    (Real.smoothTransition.nonneg _)) (cubeRootDeletionProduct_mem_unitInterval p _).1) (Nat.cast_nonneg _)
/-- Factors a sign-part tuple weight into its base amplitude and the sign part of the partition multiplier. -/
theorem cubeRootPartTupleWeight_eq_base_mul (x : Scale) (p : CubeRootParameters c) (part : RoughLogPart)
    {k : ℕ} (t : Fin k → ℝ) :
    cubeRootPartTupleWeight x p part t = cubeRootTupleBaseWeight x p t *
      part.multiplier (roughPartitionMultiplier (fun i => roughAtomScale x (t i)) (cubeRootBlockWindow p)) := by
  unfold cubeRootPartTupleWeight cubeRootTupleBaseWeight
  ring

/-- The marked coordinates are ordinary primes and the complementary product is long. -/
def cubeRootMarkedMultiplier (p : CubeRootParameters c)
    (markWeight : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ)
    {k : ℕ} (I : Finset (Fin k)) (j : Fin k → ℕ) (θ : Fin k → ℝ) : ℝ := by
  classical
  exact if ∀ i ∈ I, j i = 1 then
    markWeight k I θ * groupedLowerCut p.gap p.upper (roughBlockScale θ (Finset.univ \ I)) else 0
/-- Base tuple weight multiplied by the chosen marked-subset multiplier. -/
def cubeRootMarkedTupleWeight (x : Scale) (p : CubeRootParameters c)
    (markWeight : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ)
    {k : ℕ} (I : Finset (Fin k)) (j : Fin k → ℕ) (t : Fin k → ℝ) : ℝ :=
  cubeRootTupleBaseWeight x p t *
    cubeRootMarkedMultiplier p markWeight I j (fun i => roughAtomScale x (t i))
/-- Nonnegative marking weights give a nonnegative marked tuple weight. -/
theorem cubeRootMarkedTupleWeight_nonneg (x : Scale) (p : CubeRootParameters c)
    {markWeight : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ}
    (hMark : ∀ k I θ, 0 ≤ markWeight k I θ) {k : ℕ} (I : Finset (Fin k)) (j : Fin k → ℕ)
    (t : Fin k → ℝ) (hn : 1 ≤ ∏ i, t i) : 0 ≤ cubeRootMarkedTupleWeight x p markWeight I j t := by
  refine mul_nonneg (cubeRootTupleBaseWeight_nonneg x p t hn) ?_
  unfold cubeRootMarkedMultiplier
  split_ifs
  · exact mul_nonneg (hMark _ _ _) (Real.smoothTransition.nonneg _)
  · exact le_rfl
/-- Coordinate cutoff using the rough exponent on marked coordinates and exponent z on the remaining ones. -/
def cubeRootMarkedCutoff (x : Scale) (p : CubeRootParameters c) (z : ℝ)
    {k : ℕ} (I : Finset (Fin k)) (i : Fin k) : ℝ :=
  x.X ^ (if i ∈ I then p.roughExponent else z)

/-- The compensation coefficient with marked prime labels and a rough unmarked cofactor. -/
def cubeRootMarkedCoefficient (x : Scale) (p : CubeRootParameters c) (z : ℝ)
    (markWeight : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ) (n : ℕ) : ℝ :=
  ∑ k ∈ Icc 1 groupedMaxAtoms, ∑ j ∈ roughExponents k groupedMaxAtoms, ∑ a ∈ roughAtomTuples x j n,
    ∑ I ∈ groupedMarkSets k .compensation,
      cubeRootMarkedTupleWeight x p markWeight I j (fun i => (a i ^ j i : ℕ)) *
        ∏ i, cubeRootEulerPrimePowerWeight (cubeRootMarkedCutoff x p z I i) (a i) (j i)
/-- Each base in an admissible rough prime-power tuple is prime. -/
private theorem roughAtomTuples_prime' {x : Scale} {k n : ℕ} {j a : Fin k → ℕ}
    (ha : a ∈ roughAtomTuples x j n) (i : Fin k) : (a i).Prime :=
  (mem_filter.mp (Fintype.mem_piFinset.mp (mem_filter.mp ha).1 i)).2
/-- The product of the prime powers in an admissible tuple is at least one. -/
private theorem roughAtomTuples_one_le_cast_product {x : Scale} {k n : ℕ} {j a : Fin k → ℕ}
    (ha : a ∈ roughAtomTuples x j n) : (1 : ℝ) ≤ ∏ i, ((a i ^ j i : ℕ) : ℝ) := by
  refine Finset.one_le_prod₀ (fun i _ => ?_)
  rw [Nat.cast_pow]
  exact one_le_pow₀ (by exact_mod_cast (roughAtomTuples_prime' ha i).one_lt.le)
/-- Nonnegative marking weights give nonnegative marked arithmetic coefficients. -/
theorem cubeRootMarkedCoefficient_nonneg (x : Scale) (p : CubeRootParameters c) (z : ℝ)
    {markWeight : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ}
    (hMark : ∀ k I θ, 0 ≤ markWeight k I θ) (n : ℕ) : 0 ≤ cubeRootMarkedCoefficient x p z markWeight n := by
  unfold cubeRootMarkedCoefficient
  refine sum_nonneg (fun k _ => sum_nonneg (fun j _ => sum_nonneg fun a ha => sum_nonneg fun I _ => ?_))
  exact mul_nonneg (cubeRootMarkedTupleWeight_nonneg x p hMark I j _ (roughAtomTuples_one_le_cast_product ha))
    (prod_nonneg fun i _ => cubeRootEulerPrimePowerWeight_nonneg _ _ _)

/-- Squarefree products in the tuple sum can only use first powers. -/
theorem roughAtomTuples_exponents_eq_one_of_squarefree {x : Scale} {k n : ℕ} {j a : Fin k → ℕ}
    (hj : j ∈ roughExponents k groupedMaxAtoms) (ha : a ∈ roughAtomTuples x j n) (hn : Squarefree n) :
    ∀ i, j i = 1 := by
  rw [Nat.squarefree_iff_prime_squarefree] at hn
  have hProd : (∏ i, a i ^ j i) = n := (mem_filter.mp ha).2
  intro i
  have h₁ : 1 ≤ j i := (mem_Icc.mp (Fintype.mem_piFinset.mp (mem_filter.mp hj).1 i)).1
  by_contra h
  have h₂ : 2 ≤ j i := by omega
  have hDiv : a i ^ 2 ∣ n := (pow_dvd_pow _ h₂).trans
    (hProd ▸ Finset.dvd_prod_of_mem (fun t => a t ^ j t) (mem_univ i))
  exact hn (a i) (roughAtomTuples_prime' ha i) (by simpa only [pow_two] using hDiv)

/-- A marked plateau may cover a tuple by several choices of labels. The
same deletion product remains in both frequency coefficients. -/
theorem cubeRootWindowCoefficient_le_markedCoefficient (x : Scale) (p : CubeRootParameters c)
    (part : RoughLogPart) (z : ℝ)
    {window : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ}
    {markWeight : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ}
    (hWindow : ∀ k j θ, 0 ≤ window k j θ) (hMark : ∀ k I θ, 0 ≤ markWeight k I θ)
    {n : ℕ} (hn : Squarefree n)
    (hCover : ∀ k ∈ Icc 1 groupedMaxAtoms, ∀ j ∈ roughExponents k groupedMaxAtoms,
      ∀ a ∈ roughAtomTuples x j n,
        let t (i : Fin k) : ℝ := (a i ^ j i : ℕ)
        let θ (i : Fin k) := roughAtomScale x (t i)
        0 < cubeRootPartTupleWeight x p part t → 0 < window k j θ →
        (∀ i, 2 * x.X ^ z ≤ (a i : ℝ)) ∧
        part.multiplier (roughPartitionMultiplier θ (cubeRootBlockWindow p)) * window k j θ ≤
          ∑ I ∈ (groupedMarkSets k .compensation).filter
            (fun I => p.upper - p.gap / 8 ≤ roughBlockScale θ (Finset.univ \ I)), markWeight k I θ) :
    cubeRootWindowCoefficient x p part window n ≤ cubeRootMarkedCoefficient x p z markWeight n := by
  classical
  unfold cubeRootWindowCoefficient cubeRootMarkedCoefficient
  refine sum_le_sum (fun k hk => sum_le_sum (fun j hj => sum_le_sum fun a ha => ?_))
  let t (i : Fin k) : ℝ := (a i ^ j i : ℕ)
  let θ (i : Fin k) := roughAtomScale x (t i)
  let A := ∏ i, cubeRootEulerPrimePowerWeight (x.X ^ p.roughExponent) (a i) (j i)
  let B := cubeRootTupleBaseWeight x p t
  let C := part.multiplier (roughPartitionMultiplier θ (cubeRootBlockWindow p))
  let w := window k j θ
  let allMarks := groupedMarkSets k .compensation
  let longMarks := allMarks.filter (fun I => p.upper - p.gap / 8 ≤ roughBlockScale θ (Finset.univ \ I))
  let term (I : Finset (Fin k)) := cubeRootMarkedTupleWeight x p markWeight I j t *
    ∏ i, cubeRootEulerPrimePowerWeight (cubeRootMarkedCutoff x p z I i) (a i) (j i)
  change (cubeRootPartTupleWeight x p part t * A) * w ≤ ∑ I ∈ allMarks, term I
  have ht := roughAtomTuples_one_le_cast_product ha
  have hBase := cubeRootTupleBaseWeight_nonneg x p t ht
  have hA : 0 ≤ A := prod_nonneg (fun i _ => cubeRootEulerPrimePowerWeight_nonneg _ _ _)
  have hTermNonneg (I : Finset (Fin k)) : 0 ≤ term I :=
    mul_nonneg (cubeRootMarkedTupleWeight_nonneg x p hMark I j t ht)
      (prod_nonneg fun i _ => cubeRootEulerPrimePowerWeight_nonneg _ _ _)
  have hActiveNonneg := cubeRootPartTupleWeight_nonneg x p part t ht
  by_cases hActive : 0 < cubeRootPartTupleWeight x p part t
  swap
  · rw [le_antisymm (not_lt.mp hActive) hActiveNonneg, zero_mul, zero_mul]
    exact sum_nonneg (fun I _ => hTermNonneg I)
  by_cases hw : 0 < w
  swap
  · rw [le_antisymm (not_lt.mp hw) (hWindow _ _ _), mul_zero]
    exact sum_nonneg (fun I _ => hTermNonneg I)
  obtain ⟨hPrimePlateau, hWeighting⟩ := hCover k hk j hj a ha hActive hw
  have hJ := roughAtomTuples_exponents_eq_one_of_squarefree hj ha hn
  have hMarker (I : Finset (Fin k)) (hI : I ∈ longMarks) :
      cubeRootMarkedTupleWeight x p markWeight I j t = B * markWeight k I θ := by
    have hLong := groupedLowerCut_eq_one p.gap_pos (mem_filter.mp hI).2
    unfold cubeRootMarkedTupleWeight cubeRootMarkedMultiplier
    change B * (if ∀ i ∈ I, j i = 1 then markWeight k I θ *
      groupedLowerCut p.gap p.upper (roughBlockScale θ (Finset.univ \ I)) else 0) = _
    rw [ite_eq_left (fun i _ => hJ i), hLong, mul_one]
  have hAtom (I : Finset (Fin k)) : A ≤
      ∏ i, cubeRootEulerPrimePowerWeight (cubeRootMarkedCutoff x p z I i) (a i) (j i) := by
    apply prod_le_prod₀ (fun i _ => cubeRootEulerPrimePowerWeight_nonneg _ _ _)
    intro i _
    unfold cubeRootMarkedCutoff
    split_ifs
    · exact le_rfl
    · rw [hJ i, cubeRootEulerPrimePowerWeight_one_eq_one_of_two_mul_le
        (Real.rpow_pos_of_pos (by linarith [x.two_le]) _) (hPrimePlateau i)]
      exact cubeRootEulerPrimePowerWeight_le_one _ _ (by decide)
  calc
    _ = (B * A) * (C * w) := by rw [cubeRootPartTupleWeight_eq_base_mul]; dsimp only [B, C]; ring
    _ ≤ (B * A) * ∑ I ∈ longMarks, markWeight k I θ := mul_le_mul_of_nonneg_left hWeighting (mul_nonneg hBase hA)
    _ = ∑ I ∈ longMarks, (B * markWeight k I θ) * A := by rw [mul_sum]; exact sum_congr rfl (fun I _ => by ring)
    _ ≤ ∑ I ∈ longMarks, term I := sum_le_sum (fun I hI => by
      unfold term
      rw [hMarker I hI]
      exact mul_le_mul_of_nonneg_left (hAtom I) (mul_nonneg hBase (hMark _ _ _)))
    _ ≤ _ := sum_le_sum_of_subset_of_nonneg (filter_subset _ _) (fun I _ _ => hTermNonneg I)
/-- The map from positive tuple scales to their logarithmic coordinates is measurable. -/
private theorem measurable_cubeRootAbsoluteCoordinates (x : Scale) (k : ℕ) :
    Measurable (fun t : Fin k → ℝ => fun i : Fin k => roughAtomScale x (t i)) := by
  refine Measurable.of_eval (fun i => ?_)
  exact (Real.measurable_log.comp (measurable_pi_apply i)).div_const _
/-- The sum of logarithmic coordinates in a fixed block is measurable. -/
private theorem measurable_cubeRootBlockScale (x : Scale) {k : ℕ} (S : Finset (Fin k)) :
    Measurable (fun t : Fin k → ℝ => roughBlockScale (fun i => roughAtomScale x (t i)) S) := by
  unfold roughBlockScale
  exact Finset.measurable_sum _ (fun i _ => (Real.measurable_log.comp (measurable_pi_apply i)).div_const _)
/-- The base tuple amplitude is measurable. -/
theorem measurable_cubeRootTupleBaseWeight (x : Scale) (p : CubeRootParameters c) (k : ℕ) :
    Measurable (cubeRootTupleBaseWeight x p (k := k)) := by
  let n (t : Fin k → ℝ) := ∏ i, t i
  have hn : Measurable n := Finset.measurable_fun_prod _ (fun i _ => measurable_pi_apply i)
  have hd : Continuous x.damping := by unfold Scale.damping; fun_prop
  have hw : Continuous (roughProductWindow x) := by unfold roughProductWindow; fun_prop
  have hψ : Continuous (groupedInterval p.gap p.lower p.upper) := by
    unfold groupedInterval groupedLowerCut
    fun_prop
  have hP : Measurable (fun t : Fin k → ℝ => cubeRootDeletionProduct p (fun i => roughAtomScale x (t i))) := by
    unfold cubeRootDeletionProduct
    exact Finset.measurable_fun_prod _ (fun S _ => measurable_const.sub (hψ.measurable.comp
      (measurable_cubeRootBlockScale x S)))
  exact ((((Real.measurable_log.comp hn).mul (hd.measurable.comp hn)).mul (hw.measurable.comp hn)).mul hP).div_const _
/-- Both sign parts of the logarithmic tuple weight are measurable. -/
theorem measurable_cubeRootPartTupleWeight (x : Scale) (p : CubeRootParameters c)
    (part : RoughLogPart) (k : ℕ) : Measurable (cubeRootPartTupleWeight x p part (k := k)) := by
  have hWindow : Continuous (cubeRootBlockWindow p) := by unfold cubeRootBlockWindow; fun_prop
  have hC : Measurable (fun t : Fin k → ℝ =>
      roughPartitionMultiplier (fun i => roughAtomScale x (t i)) (cubeRootBlockWindow p)) := by
    unfold roughPartitionMultiplier
    exact Finset.measurable_sum _ (fun π _ => (Finset.measurable_fun_prod _
      (fun S _ => hWindow.measurable.comp (measurable_cubeRootBlockScale x S))).const_mul _)
  change Measurable (fun t : Fin k → ℝ => cubeRootPartTupleWeight x p part t)
  simp_rw [cubeRootPartTupleWeight_eq_base_mul]
  apply (measurable_cubeRootTupleBaseWeight x p k).mul
  cases part
  · exact hC.max measurable_const
  · exact hC.neg.max measurable_const
/-- Measurability of the marking weight gives measurability of the marked tuple amplitude. -/
theorem measurable_cubeRootMarkedTupleWeight (x : Scale) (p : CubeRootParameters c)
    {markWeight : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ} {k : ℕ}
    (I : Finset (Fin k)) (j : Fin k → ℕ) (hMark : Measurable (markWeight k I)) :
    Measurable (cubeRootMarkedTupleWeight x p markWeight I j) := by
  unfold cubeRootMarkedTupleWeight
  apply (measurable_cubeRootTupleBaseWeight x p k).mul
  unfold cubeRootMarkedMultiplier
  by_cases h : ∀ i ∈ I, j i = 1
  · simp only [ite_eq_left h]
    have hLong : Continuous (groupedLowerCut p.gap p.upper) := by unfold groupedLowerCut; fun_prop
    exact (hMark.comp (measurable_cubeRootAbsoluteCoordinates x k)).mul
      (hLong.measurable.comp (measurable_cubeRootBlockScale x (Finset.univ \ I)))
  · simp only [ite_eq_right h]
    exact measurable_const
/-- Tuple amplitude obtained by inserting the specified window into a sign part. -/
def cubeRootWindowTupleWeight (x : Scale) (p : CubeRootParameters c) (part : RoughLogPart)
    (window : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ) {k : ℕ} (j : Fin k → ℕ) (t : Fin k → ℝ) : ℝ :=
  cubeRootPartTupleWeight x p part t * window k j (fun i => roughAtomScale x (t i))
/-- Expands a window coefficient as a sum of windowed prime-power tuple weights. -/
theorem cubeRootWindowCoefficient_eq_weightedTupleSum (x : Scale) (p : CubeRootParameters c)
    (part : RoughLogPart) (window : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ) (n : ℕ) :
    cubeRootWindowCoefficient x p part window n =
      ∑ k ∈ Icc 1 groupedMaxAtoms, ∑ j ∈ roughExponents k groupedMaxAtoms, ∑ a ∈ roughAtomTuples x j n,
        cubeRootWindowTupleWeight x p part window j (fun i => (a i ^ j i : ℕ)) *
          ∏ i, cubeRootEulerPrimePowerWeight (x.X ^ p.roughExponent) (a i) (j i) := by
  unfold cubeRootWindowCoefficient cubeRootWindowTupleWeight
  exact sum_congr rfl (fun _ _ => sum_congr rfl (fun _ _ => sum_congr rfl (fun _ _ => by ring)))
/-- Measurability of the window gives measurability of the windowed tuple amplitude. -/
theorem measurable_cubeRootWindowTupleWeight (x : Scale) (p : CubeRootParameters c)
    (part : RoughLogPart) {window : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ} {k : ℕ} (j : Fin k → ℕ)
    (hWindow : Measurable (window k j)) : Measurable (cubeRootWindowTupleWeight x p part window j) :=
  (measurable_cubeRootPartTupleWeight x p part k).mul (hWindow.comp (measurable_cubeRootAbsoluteCoordinates x k))

/-- Local and full continuous references for the same direct frequency weights. -/
def cubeRootWindowReference (x : Scale) (p : CubeRootParameters c) (part : RoughLogPart)
    (window : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ) (q : ℕ) (β : ℝ) : ℂ :=
  ∑ k ∈ Icc 1 groupedMaxAtoms, ∑ j ∈ roughExponents k groupedMaxAtoms,
    cubeRootWeightedTupleReference x (fun _ => x.X ^ p.roughExponent) j
      (cubeRootWindowTupleWeight x p part window j) q β
/-- Continuous reference obtained by summing the windowed tuple references at the common rough cutoff. -/
def cubeRootWindowContinuousReference (x : Scale) (p : CubeRootParameters c) (part : RoughLogPart)
    (window : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ) (β : ℝ) : ℂ :=
  ∑ k ∈ Icc 1 groupedMaxAtoms,
    cubeRootContinuousTupleReference x (fun _ : Fin k => x.X ^ p.roughExponent)
      (cubeRootWindowTupleWeight x p part window (fun _ => 1)) β
/-- The windowed arc reference is measurable in the frequency variable. -/
theorem measurable_cubeRootWindowReference (x : Scale) (p : CubeRootParameters c) (part : RoughLogPart)
    {window : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ}
    (hWindow : ∀ k j, Measurable (window k j)) (q : ℕ) : Measurable (cubeRootWindowReference x p part window q) := by
  unfold cubeRootWindowReference
  exact Finset.measurable_sum _ (fun k _ => Finset.measurable_sum _ (fun j _ =>
    measurable_cubeRootWeightedTupleReference x _ j (measurable_cubeRootWindowTupleWeight x p part j (hWindow k j)) q))

/-- Local and full continuous references for a marked cofactor, with cutoffs attached to its labels. -/
def cubeRootMarkedReference (x : Scale) (p : CubeRootParameters c) (z : ℝ)
    (markWeight : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ) (q : ℕ) (β : ℝ) : ℂ :=
  ∑ k ∈ Icc 1 groupedMaxAtoms, ∑ j ∈ roughExponents k groupedMaxAtoms,
    ∑ I ∈ groupedMarkSets k .compensation,
      cubeRootWeightedTupleReference x (cubeRootMarkedCutoff x p z I) j
        (cubeRootMarkedTupleWeight x p markWeight I j) q β
/-- Continuous reference summed over arities and marked subsets with their coordinate-specific cutoffs. -/
def cubeRootMarkedContinuousReference (x : Scale) (p : CubeRootParameters c) (z : ℝ)
    (markWeight : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ) (β : ℝ) : ℂ :=
  ∑ k ∈ Icc 1 groupedMaxAtoms, ∑ I ∈ groupedMarkSets k .compensation,
    cubeRootContinuousTupleReference x (cubeRootMarkedCutoff x p z I)
      (cubeRootMarkedTupleWeight x p markWeight I (fun _ => 1)) β
/-- The marked arc reference is measurable in the frequency variable. -/
theorem measurable_cubeRootMarkedReference (x : Scale) (p : CubeRootParameters c) (z : ℝ)
    {markWeight : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ}
    (hMark : ∀ k I, Measurable (markWeight k I)) (q : ℕ) : Measurable (cubeRootMarkedReference x p z markWeight q) := by
  unfold cubeRootMarkedReference
  exact Finset.measurable_sum _ (fun k _ => Finset.measurable_sum _ (fun j _ => Finset.measurable_sum _ (fun I _ =>
    measurable_cubeRootWeightedTupleReference x _ j (measurable_cubeRootMarkedTupleWeight x p I j (hMark k I)) q)))

/-- The finite signal of any prescribed frequency weights and its local real-axis reference. -/
def cubeRootCoefficientSignal (W : Scale → ℕ → ℝ) (ref : Scale → ℕ → ℝ → ℂ)
    (hRef : ∀ x q, Measurable (ref x q)) : ArcSignal where
  value x α := ∑ n ∈ Icc 1 x.H0, (W x n : ℂ) * frequency n α
  reference := ref
  continuous_value _ := continuous_finsetSum _ (fun n _ => continuous_const.mul (fourier (n : ℤ)).continuous)
  measurable_reference := hRef
/-- Realizes the coefficient signal as a finite weighted Fourier expansion. -/
def cubeRootCoefficientExpansion (W : Scale → ℕ → ℝ) (hW : ∀ x n, 0 ≤ W x n)
    (ref : Scale → ℕ → ℝ → ℂ) (hRef : ∀ x q, Measurable (ref x q)) :
    CubeRootFiniteExpansion (cubeRootCoefficientSignal W ref hRef) where
  weight := W
  nonneg := hW
  value_eq _ _ := rfl

end LeanGoldbach
