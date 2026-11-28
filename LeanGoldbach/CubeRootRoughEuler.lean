/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.GroupedLog

/-! The common smooth Euler weights for the cube-root comparison and its long rough factors. -/

noncomputable section

open Finset
open scoped ArithmeticFunction.Moebius ArithmeticFunction.zeta

namespace LeanGoldbach
/-- The part of the smooth prime cutoff assigned to small primes. -/
def cubeRootSmallPrimeWeight (y : ℝ) (a : ℕ) : ℝ := 1 - groupedPrimeWindow y a
/-- The small-prime cutoff has nonnegative weight. -/
theorem cubeRootSmallPrimeWeight_nonneg (y : ℝ) (a : ℕ) : 0 ≤ cubeRootSmallPrimeWeight y a :=
  sub_nonneg.mpr (Real.smoothTransition.le_one _)
/-- Each small-prime weight is at most one. -/
theorem cubeRootSmallPrimeWeight_le_one (y : ℝ) (a : ℕ) : cubeRootSmallPrimeWeight y a ≤ 1 :=
  sub_le_self _ (Real.smoothTransition.nonneg _)
/-- Primes up to the cutoff receive full small-prime weight. -/
theorem cubeRootSmallPrimeWeight_eq_one_of_le {y : ℝ} (hy : 0 < y) {a : ℕ} (ha : (a : ℝ) ≤ y) :
    cubeRootSmallPrimeWeight y a = 1 := by
  have h := (div_le_one hy).mpr ha
  simp [cubeRootSmallPrimeWeight, groupedPrimeWindow, Real.smoothTransition.zero_of_nonpos (sub_nonpos.mpr h)]
/-- The small-prime weight vanishes from twice the cutoff onwards. -/
theorem cubeRootSmallPrimeWeight_eq_zero_of_two_mul_le {y : ℝ} (hy : 0 < y) {a : ℕ} (ha : 2 * y ≤ (a : ℝ)) :
    cubeRootSmallPrimeWeight y a = 0 := by
  have h : 2 ≤ (a : ℝ) / y := (le_div_iff₀ hy).mpr ha
  simp [cubeRootSmallPrimeWeight, groupedPrimeWindow, Real.smoothTransition.one_of_one_le (by linarith only [h] :
    1 ≤ (a : ℝ) / y - 1)]

/-- The coefficient of the smooth local convolution logarithm in (DLV-E32). -/
def cubeRootEulerPrimePowerWeight (y : ℝ) (a j : ℕ) : ℝ :=
  (1 - cubeRootSmallPrimeWeight y a ^ j) / (j : ℝ)
/-- The Euler factor assigns a nonnegative weight to each prime power. -/
theorem cubeRootEulerPrimePowerWeight_nonneg (y : ℝ) (a j : ℕ) :
    0 ≤ cubeRootEulerPrimePowerWeight y a j :=
  div_nonneg (sub_nonneg.mpr (pow_le_one₀ (cubeRootSmallPrimeWeight_nonneg y a)
    (cubeRootSmallPrimeWeight_le_one y a))) (Nat.cast_nonneg _)
/-- A positive prime-power exponent gives an Euler weight at most one. -/
theorem cubeRootEulerPrimePowerWeight_le_one (y : ℝ) (a : ℕ) {j : ℕ} (hj : 0 < j) :
    cubeRootEulerPrimePowerWeight y a j ≤ 1 := by
  unfold cubeRootEulerPrimePowerWeight
  apply (div_le_one (Nat.cast_pos.mpr hj)).mpr
  exact (sub_le_self _ (pow_nonneg (cubeRootSmallPrimeWeight_nonneg y a) _)).trans
    (Nat.one_le_cast.mpr hj)
/-- The first Euler coefficient recovers the smooth prime window. -/
@[simp] theorem cubeRootEulerPrimePowerWeight_one (y : ℝ) (a : ℕ) :
    cubeRootEulerPrimePowerWeight y a 1 = groupedPrimeWindow y a := by
  simp [cubeRootEulerPrimePowerWeight, cubeRootSmallPrimeWeight]
/-- Prime powers based below the cutoff have zero Euler weight. -/
theorem cubeRootEulerPrimePowerWeight_eq_zero_of_le {y : ℝ} (hy : 0 < y) {a : ℕ}
    (ha : (a : ℝ) ≤ y) (j : ℕ) : cubeRootEulerPrimePowerWeight y a j = 0 := by
  simp [cubeRootEulerPrimePowerWeight, cubeRootSmallPrimeWeight_eq_one_of_le hy ha]
/-- For a prime at least twice the cutoff the first Euler coefficient is one. -/
theorem cubeRootEulerPrimePowerWeight_one_eq_one_of_two_mul_le {y : ℝ} (hy : 0 < y)
    {a : ℕ} (ha : 2 * y ≤ (a : ℝ)) : cubeRootEulerPrimePowerWeight y a 1 = 1 := by
  simp only [cubeRootEulerPrimePowerWeight, cubeRootSmallPrimeWeight_eq_zero_of_two_mul_le hy ha]
  norm_num

/-- The old and Euler weights differ only on higher powers in the smooth transition. -/
theorem groupedPrimePowerWeight_sub_cubeRootEulerPrimePowerWeight {y : ℝ} (hy : 0 < y) (a j : ℕ) :
    groupedPrimePowerWeight y a j - cubeRootEulerPrimePowerWeight y a j =
      if 1 < j ∧ y < (a : ℝ) then cubeRootSmallPrimeWeight y a ^ j / (j : ℝ) else 0 := by
  by_cases hj₀ : j = 0
  · simp [hj₀, groupedPrimePowerWeight, cubeRootEulerPrimePowerWeight]
  by_cases hj₁ : j = 1
  · simp [hj₁, groupedPrimePowerWeight]
  have hj₂ : 1 < j := by omega
  by_cases ha : y < (a : ℝ)
  · simp only [groupedPrimePowerWeight, ite_eq_right hj₁, ite_eq_left ha,
      ite_eq_left (show 1 < j ∧ y < (a : ℝ) from ⟨hj₂, ha⟩),
      cubeRootEulerPrimePowerWeight, ← sub_div, sub_sub_cancel]
  · simp [groupedPrimePowerWeight, hj₁, ha, cubeRootEulerPrimePowerWeight_eq_zero_of_le hy (le_of_not_gt ha)]

/-- The smooth Möbius coefficient on the small-prime divisor in (DLV-E32). -/
def cubeRootRoughDivisorWeight (y : ℝ) : ArithmeticFunction ℝ :=
  moebiusReal.pmul (ArithmeticFunction.prodPrimeFactors (fun a => cubeRootSmallPrimeWeight y a))

/-- The nonnegative smooth rough weight before the marked cofactor is opened. -/
def cubeRootRoughWeight (y : ℝ) : ArithmeticFunction ℝ :=
  ArithmeticFunction.prodPrimeFactors (fun a => groupedPrimeWindow y a)
/-- Evaluates the rough divisor coefficient as a weighted Möbius product. -/
theorem cubeRootRoughDivisorWeight_apply {y : ℝ} {d : ℕ} (hd : d ≠ 0) :
    cubeRootRoughDivisorWeight y d = moebiusReal d * ∏ a ∈ d.primeFactors, cubeRootSmallPrimeWeight y a := by
  rw [cubeRootRoughDivisorWeight, ArithmeticFunction.pmul_apply, ArithmeticFunction.prodPrimeFactors_apply hd]
/-- A divisor with nonzero rough coefficient is squarefree. -/
theorem cubeRootRoughDivisorWeight_squarefree_of_ne_zero {y : ℝ} {d : ℕ}
    (hd : cubeRootRoughDivisorWeight y d ≠ 0) : Squarefree d := by
  unfold cubeRootRoughDivisorWeight at hd
  rw [ArithmeticFunction.pmul_apply, moebiusReal, ArithmeticFunction.intCoe_apply] at hd
  exact ArithmeticFunction.moebius_ne_zero_iff_squarefree.mp (by exact_mod_cast (mul_ne_zero_iff.mp hd).1)
/-- Every prime factor of a supported divisor lies below twice the cutoff. -/
theorem cubeRootRoughDivisorWeight_prime_lt {y : ℝ} (hy : 0 < y) {d a : ℕ}
    (hd : cubeRootRoughDivisorWeight y d ≠ 0) (ha : a ∈ d.primeFactors) :
    (a : ℝ) < 2 * y := by
  apply lt_of_not_ge
  intro h
  have hD := (cubeRootRoughDivisorWeight_squarefree_of_ne_zero hd).ne_zero
  rw [cubeRootRoughDivisorWeight_apply hD,
    Finset.prod_eq_zero ha (cubeRootSmallPrimeWeight_eq_zero_of_two_mul_le hy h), mul_zero] at hd
  exact hd rfl
/-- The absolute rough divisor coefficient is bounded by one. -/
theorem abs_cubeRootRoughDivisorWeight_le_one (y : ℝ) (d : ℕ) : |cubeRootRoughDivisorWeight y d| ≤ 1 := by
  rcases Nat.eq_zero_or_pos d with rfl | hd
  · simp
  rw [cubeRootRoughDivisorWeight_apply hd.ne', abs_mul]
  have hμ : |moebiusReal d| ≤ 1 := by
    rw [moebiusReal, ArithmeticFunction.intCoe_apply]
    exact_mod_cast ArithmeticFunction.abs_moebius_le_one (n := d)
  have h₀ : 0 ≤ ∏ a ∈ d.primeFactors, cubeRootSmallPrimeWeight y a :=
    Finset.prod_nonneg fun a _ => cubeRootSmallPrimeWeight_nonneg y a
  rw [abs_of_nonneg h₀]
  exact (mul_le_mul hμ (Finset.prod_le_one₀ (fun a _ => cubeRootSmallPrimeWeight_nonneg y a)
    (fun a _ => cubeRootSmallPrimeWeight_le_one y a)) h₀ (by norm_num)).trans_eq (one_mul _)
/-- On a prime the rough divisor coefficient is the negative small-prime weight. -/
private theorem cubeRootRoughDivisorWeight_prime (y : ℝ) {a : ℕ} (ha : a.Prime) :
    cubeRootRoughDivisorWeight y a = -cubeRootSmallPrimeWeight y a := by
  simp [cubeRootRoughDivisorWeight_apply ha.ne_zero, moebiusReal, ha,
    ArithmeticFunction.moebius_apply_prime ha]
/-- Higher powers of a prime contribute zero to the rough divisor coefficients. -/
private theorem cubeRootRoughDivisorWeight_prime_pow_eq_zero (y : ℝ) {a j : ℕ} (ha : a.Prime)
    (hj : 1 < j) : cubeRootRoughDivisorWeight y (a ^ j) = 0 := by
  rw [cubeRootRoughDivisorWeight_apply (pow_ne_zero _ ha.ne_zero), moebiusReal, ArithmeticFunction.intCoe_apply,
    ArithmeticFunction.moebius_apply_prime_pow ha (by omega), ite_eq_right (by omega)]
  simp
/-- The rough weight is the sum of the sieve coefficients over all divisors. -/
theorem cubeRootRoughWeight_eq_divisorSum (y : ℝ) (n : ℕ) :
    cubeRootRoughWeight y n = ∑ d ∈ n.divisors, cubeRootRoughDivisorWeight y d := by
  let R := cubeRootRoughWeight y
  let B := cubeRootRoughDivisorWeight y
  have hR : R.IsMultiplicative := ArithmeticFunction.IsMultiplicative.prodPrimeFactors _
  have hB : B.IsMultiplicative := ArithmeticFunction.isMultiplicative_moebius.intCast.pmul
    (ArithmeticFunction.IsMultiplicative.prodPrimeFactors _)
  have hProduct : R = B * (ζ : ArithmeticFunction ℝ) := by
    apply (ArithmeticFunction.IsMultiplicative.eq_iff_eq_on_prime_powers R hR _
      (hB.mul ArithmeticFunction.isMultiplicative_zeta.natCast)).mpr
    intro a j ha
    rcases Nat.eq_zero_or_pos j with rfl | hj
    · rw [pow_zero, hR.map_one, (hB.mul ArithmeticFunction.isMultiplicative_zeta.natCast).map_one]
    rw [ArithmeticFunction.coe_mul_zeta_apply, Nat.sum_divisors_prime_pow ha]
    have hSet : range (j + 1) = insert 0 (insert 1 (Icc 2 j)) := by
      ext k
      simp only [mem_range, mem_insert, mem_Icc]
      omega
    rw [hSet, Finset.sum_insert (by simp), Finset.sum_insert (by simp)]
    have hTail : (∑ k ∈ Icc 2 j, B (a ^ k)) = 0 := Finset.sum_eq_zero fun k hk =>
      cubeRootRoughDivisorWeight_prime_pow_eq_zero y ha ((Finset.mem_Icc.mp hk).1)
    rw [hTail, add_zero, pow_zero, hB.map_one, pow_one, cubeRootRoughDivisorWeight_prime y ha]
    dsimp only [R, cubeRootRoughWeight]
    rw [ArithmeticFunction.prodPrimeFactors_apply (pow_ne_zero _ ha.ne_zero),
      Nat.primeFactors_pow _ hj.ne', ha.primeFactors, Finset.prod_singleton]
    simp [cubeRootSmallPrimeWeight]
  rw [show cubeRootRoughWeight y = B * (ζ : ArithmeticFunction ℝ) from hProduct,
    ArithmeticFunction.coe_mul_zeta_apply]
/-- On positive powers of a prime the rough weight equals the prime window. -/
private theorem cubeRootRoughWeight_prime_pow (y : ℝ) {a j : ℕ} (ha : a.Prime) (hj : 0 < j) :
    cubeRootRoughWeight y (a ^ j) = groupedPrimeWindow y a := by
  rw [cubeRootRoughWeight, ArithmeticFunction.prodPrimeFactors_apply (pow_ne_zero _ ha.ne_zero),
    Nat.primeFactors_pow _ hj.ne', ha.primeFactors, Finset.prod_singleton]

/-- The coefficients of the smooth power weights satisfy the local logarithmic
derivative identity for the same rough Euler factor. -/
theorem cubeRootEulerPrimePowerWeight_logDerivative (y : ℝ) {a k : ℕ} (ha : a.Prime) (hk : 1 ≤ k) :
    (∑ j ∈ Icc 1 k, (j : ℝ) * cubeRootEulerPrimePowerWeight y a j * cubeRootRoughWeight y (a ^ (k - j))) =
      (k : ℝ) * cubeRootRoughWeight y (a ^ k) := by
  let b := cubeRootSmallPrimeWeight y a
  have hR : groupedPrimeWindow y a = 1 - b := by simp [b, cubeRootSmallPrimeWeight]
  have hLog (j : ℕ) (hj : 1 ≤ j) : (j : ℝ) * cubeRootEulerPrimePowerWeight y a j = 1 - b ^ j := by
    rw [cubeRootEulerPrimePowerWeight, mul_comm, div_mul_cancel₀ _ (Nat.cast_pos.mpr hj).ne']
  have hGeom : (∑ j ∈ Ico 1 k, b ^ j) * (1 - b) = b - b ^ k := by
    simpa only [pow_one] using geom_sum_Ico_mul_neg b hk
  have hSet : Icc 1 k = insert k (Ico 1 k) := by
    ext j
    simp only [mem_Icc, mem_insert, mem_Ico]
    omega
  have hTail :
      (∑ j ∈ Ico 1 k, (j : ℝ) * cubeRootEulerPrimePowerWeight y a j * cubeRootRoughWeight y (a ^ (k - j))) =
        ((k : ℝ) - 1) * (1 - b) - (b - b ^ k) := by
    calc
      _ = (∑ j ∈ Ico 1 k, (1 - b ^ j)) * (1 - b) := by
        rw [Finset.sum_mul]
        refine Finset.sum_congr rfl fun j hj => ?_
        obtain ⟨hj₁, hj₂⟩ := Finset.mem_Ico.mp hj
        rw [hLog j hj₁, cubeRootRoughWeight_prime_pow y ha (Nat.sub_pos_of_lt hj₂), hR]
      _ = _ := by
        rw [Finset.sum_sub_distrib, Finset.sum_const, nsmul_eq_mul, mul_one, Nat.card_Ico,
          Nat.cast_sub hk, Nat.cast_one, sub_mul, hGeom]
  have hOne : cubeRootRoughWeight y 1 = 1 := (ArithmeticFunction.IsMultiplicative.prodPrimeFactors
    (fun p => groupedPrimeWindow y p)).map_one
  rw [hSet, Finset.sum_insert (by simp), hTail, Nat.sub_self, pow_zero, hOne, mul_one,
    hLog k hk, cubeRootRoughWeight_prime_pow y ha hk, hR]
  ring

end LeanGoldbach
