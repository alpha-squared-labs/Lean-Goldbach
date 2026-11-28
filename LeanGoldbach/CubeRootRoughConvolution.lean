/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootRoughEuler

/-! The arithmetic convolution exponential of the smooth rough Euler factor. -/

noncomputable section

open Finset

namespace LeanGoldbach
/-- Arithmetic function supported on prime powers with the prime-power Euler weights. -/
def cubeRootEulerAtom (y : ℝ) : ArithmeticFunction ℝ :=
  ⟨fun n => if IsPrimePow n then cubeRootEulerPrimePowerWeight y n.minFac (n.factorization n.minFac) else 0,
    by simp [not_isPrimePow_zero]⟩
/-- The Euler atom has zero coefficient at one. -/
@[simp] theorem cubeRootEulerAtom_one (y : ℝ) : cubeRootEulerAtom y 1 = 0 := by
  simp [cubeRootEulerAtom, not_isPrimePow_one]
/-- Evaluating the Euler atom at a positive power of a prime recovers its local weight. -/
theorem cubeRootEulerAtom_prime_pow (y : ℝ) {p k : ℕ} (hp : p.Prime) (hk : 0 < k) :
    cubeRootEulerAtom y (p ^ k) = cubeRootEulerPrimePowerWeight y p k := by
  have hPrimePow : IsPrimePow (p ^ k) := (isPrimePow_nat_iff _).mpr ⟨p, k, hp, hk, rfl⟩
  simp [cubeRootEulerAtom, hPrimePow, hp.pow_minFac hk.ne', Nat.factorization_pow, hp.factorization]
/-- A nonzero Euler atom comes from a positive power of a prime above the cutoff. -/
theorem cubeRootEulerAtom_support {y : ℝ} (hy : 0 < y) {n : ℕ}
    (hn : cubeRootEulerAtom y n ≠ 0) : ∃ p k : ℕ, p.Prime ∧ 0 < k ∧ p ^ k = n ∧ y < (p : ℝ) := by
  have hPrimePow : IsPrimePow n := by
    by_contra! h
    exact hn (by simp [cubeRootEulerAtom, h])
  obtain ⟨p, k, hp, hk, rfl⟩ := (isPrimePow_nat_iff _).mp hPrimePow
  refine ⟨p, k, hp, hk, rfl, lt_of_not_ge fun hpY => ?_⟩
  exact hn ((cubeRootEulerAtom_prime_pow y hp hk).trans (cubeRootEulerPrimePowerWeight_eq_zero_of_le hy hpY k))
/-- The rough integer weight factors over coprime products. -/
theorem cubeRootRoughWeight_isMultiplicative (y : ℝ) : (cubeRootRoughWeight y).IsMultiplicative :=
  ArithmeticFunction.IsMultiplicative.prodPrimeFactors _
/-- The weighted Möbius divisor coefficient factors over coprime products. -/
theorem cubeRootRoughDivisorWeight_isMultiplicative (y : ℝ) : (cubeRootRoughDivisorWeight y).IsMultiplicative :=
  ArithmeticFunction.isMultiplicative_moebius.intCast.pmul (ArithmeticFunction.IsMultiplicative.prodPrimeFactors _)

/-- Multiplying the rough Euler factor by `log n` agrees with convolution by
the logarithmic weights of its prime-power atoms. -/
theorem cubeRootRoughWeight_logDerivative (y : ℝ) (n : ℕ) :
    Real.log n * cubeRootRoughWeight y n =
      ∑ d ∈ n.divisors, Real.log d * cubeRootEulerAtom y d * cubeRootRoughWeight y (n / d) := by
  let R := cubeRootRoughWeight y
  let A := cubeRootEulerAtom y
  have hR := cubeRootRoughWeight_isMultiplicative y
  have hFilter (m : ℕ) : (∑ d ∈ m.divisors, Real.log d * A d * R (m / d)) =
      ∑ d ∈ m.divisors with IsPrimePow d, Real.log d * A d * R (m / d) := by
    rw [Finset.sum_filter]
    refine Finset.sum_congr rfl fun d _ => ?_
    by_cases h : IsPrimePow d
    · simp only [ite_eq_left h]
    · simp [A, cubeRootEulerAtom, h]
  change Real.log n * R n = _
  induction n using Nat.recOnPrimeCoprime with
  | zero => simp
  | prime_pow p k hp =>
    rw [Nat.sum_divisors_prime_pow hp]
    have hI : range (k + 1) = insert 0 (Icc 1 k) := by
      ext j
      simp only [mem_range, mem_insert, mem_Icc]
      omega
    rw [hI, Finset.sum_insert (by simp), pow_zero]
    simp only [Nat.cast_one, Real.log_one, zero_mul, zero_add, Nat.cast_pow, Real.log_pow]
    cases k with
    | zero => simp
    | succ k =>
      let K := k + 1
      change (K : ℝ) * Real.log p * R (p ^ K) =
        ∑ j ∈ Icc 1 K, (j : ℝ) * Real.log p * A (p ^ j) * R (p ^ K / p ^ j)
      calc
        _ = Real.log p * ((K : ℝ) * R (p ^ K)) := by ring
        _ = Real.log p * (∑ j ∈ Icc 1 K,
            (j : ℝ) * cubeRootEulerPrimePowerWeight y p j * R (p ^ (K - j))) := by
          rw [cubeRootEulerPrimePowerWeight_logDerivative y hp (by dsimp [K]; omega)]
        _ = _ := by
          rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun j hj => ?_
          obtain ⟨hj₁, hjK⟩ := mem_Icc.mp hj
          rw [Nat.pow_div hjK hp.pos, show A (p ^ j) = cubeRootEulerPrimePowerWeight y p j from
            cubeRootEulerAtom_prime_pow y hp hj₁]
          ring
  | coprime a b ha hb hab iha ihb =>
    rw [hFilter] at iha ihb ⊢
    rw [Nat.cast_mul, Real.log_mul (Nat.cast_ne_zero.mpr (by omega)) (Nat.cast_ne_zero.mpr (by omega)),
      hR.map_mul_of_coprime hab, Nat.mul_divisors_filter_prime_pow hab, Finset.filter_union,
      Finset.sum_union (Nat.disjoint_divisors_filter_isPrimePow hab)]
    have hRewrite {u v : ℕ} (h : u.Coprime v) :
        (∑ d ∈ u.divisors with IsPrimePow d, Real.log d * A d * R (u * v / d)) =
          (∑ d ∈ u.divisors with IsPrimePow d, Real.log d * A d * R (u / d)) * R v := by
      rw [Finset.sum_mul]
      refine Finset.sum_congr rfl fun d hd => ?_
      have hdvd := Nat.dvd_of_mem_divisors (mem_filter.mp hd).1
      rw [Nat.mul_comm u v, Nat.mul_div_assoc v hdvd,
        hR.map_mul_of_coprime (Nat.Coprime.coprime_dvd_left (Nat.div_dvd_of_dvd hdvd) h).symm]
      ring
    rw [hRewrite hab, Nat.mul_comm a b, hRewrite hab.symm, ← iha, ← ihb]
    ring
/-- Logarithmic derivation of the Dirichlet convolution algebra, multiplying the coefficient at n by log n. -/
private def arithmeticLogDerivation : Derivation ℝ (ArithmeticFunction ℝ) (ArithmeticFunction ℝ) where
  toLinearMap :=
    { toFun := fun f => ArithmeticFunction.log.pmul f
      map_add' := fun f g => by ext n; simp [ArithmeticFunction.pmul_apply, mul_add]
      map_smul' := fun r f => by ext n; simp [ArithmeticFunction.pmul_apply, smul_eq_mul]; ring }
  map_one_eq_zero' := by
    ext n
    by_cases hn : n = 1 <;> simp [ArithmeticFunction.pmul_apply, hn]
  leibniz' := fun f g => by
    change ArithmeticFunction.log.pmul (f * g) = f * ArithmeticFunction.log.pmul g + g * ArithmeticFunction.log.pmul f
    rw [mul_comm g]
    ext n
    simp only [ArithmeticFunction.pmul_apply, ArithmeticFunction.log_apply, ArithmeticFunction.mul_apply,
      ArithmeticFunction.add_apply, Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun t ht => ?_
    obtain ⟨hProd, hn⟩ := Nat.mem_divisorsAntidiagonal.mp ht
    have hPos : t.1 ≠ 0 ∧ t.2 ≠ 0 := mul_ne_zero_iff.mp (hProd.symm ▸ hn)
    rw [← hProd, Nat.cast_mul, Real.log_mul (Nat.cast_ne_zero.mpr hPos.1) (Nat.cast_ne_zero.mpr hPos.2)]
    ring
/-- Evaluates the logarithmic derivation coefficient by coefficient. -/
private theorem arithmeticLogDerivation_apply (f : ArithmeticFunction ℝ) (n : ℕ) :
    arithmeticLogDerivation f n = Real.log n * f n := rfl
/-- Truncated convolution exponential of the Euler atom through order K. -/
def cubeRootRoughExp (y : ℝ) (K : ℕ) : ArithmeticFunction ℝ :=
  ∑ j ∈ range (K + 1), ((j.factorial : ℝ)⁻¹ : ℝ) • cubeRootEulerAtom y ^ j
/-- Evaluates the truncated exponential as a factorial-weighted sum of convolution powers. -/
theorem cubeRootRoughExp_apply (y : ℝ) (K n : ℕ) :
    cubeRootRoughExp y K n = ∑ k ∈ range (K + 1), (k.factorial : ℝ)⁻¹ * (cubeRootEulerAtom y ^ k) n := by
  let ev : ArithmeticFunction ℝ →+ ℝ :=
    { toFun := fun f => f n
      map_zero' := rfl
      map_add' := fun _ _ => rfl }
  unfold cubeRootRoughExp
  change ev _ = _
  rw [map_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  exact ArithmeticFunction.smul_map _ _ _
/-- The exponential truncated at order zero is the convolution unit. -/
@[simp] theorem cubeRootRoughExp_zero (y : ℝ) : cubeRootRoughExp y 0 = 1 := by
  simp [cubeRootRoughExp]
/-- Increasing the truncation by one adds just the next factorial-weighted convolution power. -/
private theorem cubeRootRoughExp_succ (y : ℝ) (K : ℕ) :
    cubeRootRoughExp y (K + 1) = cubeRootRoughExp y K +
      (((K + 1).factorial : ℝ)⁻¹ : ℝ) • cubeRootEulerAtom y ^ (K + 1) := by
  exact Finset.sum_range_succ _ _
/-- Differentiating the exponential through order K+1 gives the differentiated atom times the truncation through K. -/
private theorem arithmeticLogDerivation_roughExp_succ (y : ℝ) (K : ℕ) :
    arithmeticLogDerivation (cubeRootRoughExp y (K + 1)) =
      arithmeticLogDerivation (cubeRootEulerAtom y) * cubeRootRoughExp y K := by
  let A := cubeRootEulerAtom y
  let D := arithmeticLogDerivation
  change D (∑ j ∈ range (K + 1 + 1), ((j.factorial : ℝ)⁻¹ : ℝ) • A ^ j) =
    D A * ∑ j ∈ range (K + 1), ((j.factorial : ℝ)⁻¹ : ℝ) • A ^ j
  rw [Finset.sum_range_succ', map_add, map_sum, Finset.mul_sum]
  simp only [Nat.factorial_zero, Nat.cast_one, inv_one, pow_zero, one_smul, Derivation.map_one_eq_zero, add_zero]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [show D (((j + 1).factorial : ℝ)⁻¹ • A ^ (j + 1)) =
    (((j + 1).factorial : ℝ)⁻¹ • D (A ^ (j + 1))) from D.toLinearMap.map_smul _ _,
    D.leibniz_pow, Nat.add_sub_cancel, Nat.factorial_succ, Nat.cast_mul,
    ← Nat.cast_smul_eq_nsmul ℝ, smul_smul, smul_eq_mul, mul_comm (A ^ j), mul_smul_comm]
  congr 1
  have h₁ : ((j + 1 : ℕ) : ℝ) ≠ 0 := by positivity
  have h₂ : (j.factorial : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)
  field_simp
/-- Nonzero coefficients of the kth convolution power occur only at integers at least y to the kth power. -/
private theorem cubeRootEulerAtom_pow_support {y : ℝ} (hy : 1 ≤ y) (k : ℕ) {n : ℕ}
    (hn : (cubeRootEulerAtom y ^ k) n ≠ 0) : y ^ k ≤ (n : ℝ) := by
  induction k generalizing n with
  | zero =>
    rw [pow_zero] at hn ⊢
    by_cases h : n = 1
    · simp [h]
    · simp [h] at hn
  | succ k ih =>
    rw [pow_succ, ArithmeticFunction.mul_apply] at hn
    obtain ⟨t, ht, hTerm⟩ := Finset.exists_ne_zero_of_sum_ne_zero hn
    have hN := (Nat.mem_divisorsAntidiagonal.mp ht).1
    have hL := ih (mul_ne_zero_iff.mp hTerm).1
    obtain ⟨q, j, hq, hj, hR, hqy⟩ := cubeRootEulerAtom_support (zero_lt_one.trans_le hy) (mul_ne_zero_iff.mp hTerm).2
    have hPow : q ≤ t.2 := by
      rw [← hR]
      exact Nat.le_of_dvd (pow_pos hq.pos _) (dvd_pow_self _ hj.ne')
    rw [pow_succ, ← hN, Nat.cast_mul]
    exact mul_le_mul hL (hqy.le.trans (Nat.cast_le.mpr hPow)) (by positivity) (Nat.cast_nonneg _)
/-- The coefficient at one in the truncated exponential is one. -/
@[simp] theorem cubeRootRoughExp_one (y : ℝ) (K : ℕ) : cubeRootRoughExp y K 1 = 1 := by
  induction K with
  | zero => simp
  | succ K ih =>
    simp only [cubeRootRoughExp_succ, ArithmeticFunction.add_apply, ih, ArithmeticFunction.smul_map,
      pow_succ, ArithmeticFunction.mul_apply_one, cubeRootEulerAtom_one, mul_zero, smul_zero, add_zero]
/-- The first omitted logarithmic convolution term vanishes below its product cutoff. -/
private theorem arithmeticLogDerivation_mul_atomPow_apply_eq_zero {y : ℝ} (hy : 1 ≤ y) (K : ℕ)
    {n : ℕ} (hCut : (n : ℝ) < y ^ (K + 1)) :
    (arithmeticLogDerivation (cubeRootEulerAtom y) * cubeRootEulerAtom y ^ K) n = 0 := by
  rw [ArithmeticFunction.mul_apply]
  apply Finset.sum_eq_zero
  intro t ht
  rw [arithmeticLogDerivation_apply]
  by_contra! h
  have hL : y ≤ (t.1 : ℝ) := by
    simpa only [pow_one] using cubeRootEulerAtom_pow_support hy 1
      (show (cubeRootEulerAtom y ^ 1) t.1 ≠ 0 by
        simpa only [pow_one] using (mul_ne_zero_iff.mp (mul_ne_zero_iff.mp h).1).2)
  have hR := cubeRootEulerAtom_pow_support hy K (mul_ne_zero_iff.mp h).2
  apply hCut.not_ge
  rw [pow_succ, mul_comm, ← (Nat.mem_divisorsAntidiagonal.mp ht).1, Nat.cast_mul]
  exact mul_le_mul hL hR (pow_nonneg (zero_le_one.trans hy) _) (Nat.cast_nonneg _)
/-- Below the product cutoff the logarithmic derivative obeys the exponential identity at fixed truncation. -/
private theorem arithmeticLogDerivation_roughExp_apply {y : ℝ} (hy : 1 ≤ y) (K : ℕ)
    {n : ℕ} (hCut : (n : ℝ) < y ^ (K + 1)) :
    arithmeticLogDerivation (cubeRootRoughExp y K) n =
      (arithmeticLogDerivation (cubeRootEulerAtom y) * cubeRootRoughExp y K) n := by
  cases K with
  | zero =>
    rw [cubeRootRoughExp_zero, Derivation.map_one_eq_zero, ArithmeticFunction.zero_apply]
    simpa only [pow_zero] using (arithmeticLogDerivation_mul_atomPow_apply_eq_zero hy 0 hCut).symm
  | succ K =>
    let D := arithmeticLogDerivation (cubeRootEulerAtom y)
    rw [arithmeticLogDerivation_roughExp_succ]
    change (D * cubeRootRoughExp y K) n = (D * cubeRootRoughExp y (K + 1)) n
    rw [cubeRootRoughExp_succ, mul_add, mul_smul_comm, ArithmeticFunction.add_apply, ArithmeticFunction.smul_map,
      arithmeticLogDerivation_mul_atomPow_apply_eq_zero hy (K + 1) hCut, smul_zero, add_zero]

/-- On coefficients below the first possible term of degree `K + 1`, the
truncated arithmetic convolution exponential is the actual rough weight. -/
theorem cubeRootRoughExp_eq_weight_of_lt {y : ℝ} (hy : 1 ≤ y) (K : ℕ) {n : ℕ}
    (hCut : (n : ℝ) < y ^ (K + 1)) : cubeRootRoughExp y K n = cubeRootRoughWeight y n := by
  let E := cubeRootRoughExp y K
  let R := cubeRootRoughWeight y
  let A := cubeRootEulerAtom y
  let D := arithmeticLogDerivation
  have hDerivR : D R = D A * R := by
    ext m
    rw [ArithmeticFunction.mul_apply, Nat.sum_divisorsAntidiagonal (fun d e => (D A) d * R e)]
    simp only [D, arithmeticLogDerivation_apply]
    exact cubeRootRoughWeight_logDerivative y m
  change E n = R n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hn₀ : n = 0
    · simp [hn₀]
    by_cases hn₁ : n = 1
    · simpa only [hn₁, E, cubeRootRoughExp_one] using (cubeRootRoughWeight_isMultiplicative y).map_one.symm
    have hn : 1 < n := by omega
    have hDerivE : D E n = (D A * E) n := arithmeticLogDerivation_roughExp_apply hy K hCut
    have hMul : (D A * E) n = (D A * R) n := by
      rw [ArithmeticFunction.mul_apply, ArithmeticFunction.mul_apply]
      refine Finset.sum_congr rfl fun t ht => ?_
      by_cases h₁ : t.1 = 1
      · simp only [D, arithmeticLogDerivation_apply, h₁, Nat.cast_one, Real.log_one, zero_mul]
      · obtain ⟨hProd, hN⟩ := Nat.mem_divisorsAntidiagonal.mp ht
        have hPos : t.1 ≠ 0 ∧ t.2 ≠ 0 := mul_ne_zero_iff.mp (hProd.symm ▸ hN)
        have hLt : t.2 < n := by
          calc
            _ = 1 * t.2 := (one_mul _).symm
            _ < t.1 * t.2 := Nat.mul_lt_mul_of_pos_right (by omega : 1 < t.1) (Nat.pos_of_ne_zero hPos.2)
            _ = n := hProd
        rw [ih _ hLt ((Nat.cast_lt.mpr hLt).trans hCut)]
    have hEq := hDerivE.trans (hMul.trans (congrArg (fun f : ArithmeticFunction ℝ => f n) hDerivR.symm))
    exact mul_left_cancel₀ (Real.log_pos (Nat.one_lt_cast.mpr hn)).ne' hEq
/-- Ordered k-tuples of divisors whose product equals the indicated integer. -/
def orderedDivisorTuples (k n : ℕ) : Finset (Fin k → ℕ) :=
  (Fintype.piFinset (fun _ : Fin k => n.divisors)).filter (fun t => ∏ i, t i = n)
/-- An ordered tuple occurs exactly when its product is the given nonzero integer. -/
theorem mem_orderedDivisorTuples {k n : ℕ} {t : Fin k → ℕ} :
    t ∈ orderedDivisorTuples k n ↔ n ≠ 0 ∧ (∏ i, t i) = n := by
  constructor
  · intro ht
    obtain ⟨hEach, hN⟩ := mem_filter.mp ht
    refine ⟨?_, hN⟩
    rw [← hN]
    exact Finset.prod_ne_zero_iff.mpr (fun i _ => (Nat.pos_of_mem_divisors (Fintype.mem_piFinset.mp hEach i)).ne')
  · rintro ⟨hn, hN⟩
    refine mem_filter.mpr ⟨Fintype.mem_piFinset.mpr (fun i => Nat.mem_divisors.mpr ⟨?_, hn⟩), hN⟩
    rw [← hN]
    exact Finset.dvd_prod_of_mem t (mem_univ i)

/-- The ordered factors in a finite Dirichlet convolution, keeping each
coordinate label even when some of the integer factors coincide. -/
theorem arithmeticFunction_prod_apply_orderedDivisorTuples {k : ℕ} (F : Fin k → ArithmeticFunction ℝ) (n : ℕ) :
    (∏ i, F i) n = ∑ t ∈ orderedDivisorTuples k n, ∏ i, F i (t i) := by
  induction k generalizing n with
  | zero =>
    simp only [Fin.prod_univ_zero]
    by_cases hn : n = 1
    · subst n
      have hT : orderedDivisorTuples 0 1 = univ := Finset.eq_univ_of_forall (fun t => by
        simp [mem_orderedDivisorTuples])
      simp [hT]
    · have hT : orderedDivisorTuples 0 n = ∅ := Finset.eq_empty_iff_forall_notMem.mpr (fun t ht => by
        simpa only [Fin.prod_univ_zero, eq_comm (a := 1), hn] using (mem_orderedDivisorTuples.mp ht).2)
      simp [hT, hn]
  | succ k ih =>
    rw [Fin.prod_univ_succ, ArithmeticFunction.mul_apply]
    simp_rw [ih]
    let S := n.divisorsAntidiagonal.sigma (fun a => orderedDivisorTuples k a.2)
    let toTuple (s : Σ _a : ℕ × ℕ, Fin k → ℕ) : Fin (k + 1) → ℕ := Fin.cons s.1.1 s.2
    let fromTuple (t : Fin (k + 1) → ℕ) : Σ a : ℕ × ℕ, Fin k → ℕ :=
      ⟨(t 0, ∏ i : Fin k, t i.succ), fun i => t i.succ⟩
    calc
      _ = ∑ s ∈ S, F 0 s.1.1 * ∏ i : Fin k, F i.succ (s.2 i) := by
        simp only [S, Finset.mul_sum, Finset.sum_sigma]
      _ = _ := by
        refine Finset.sum_bij' (fun s _ => toTuple s) (fun t _ => fromTuple t) ?_ ?_ ?_ ?_ ?_
        · intro s hs
          obtain ⟨ha, ht⟩ := mem_sigma.mp hs
          obtain ⟨hN, hn⟩ := Nat.mem_divisorsAntidiagonal.mp ha
          have hTail := (mem_orderedDivisorTuples.mp ht).2
          apply mem_orderedDivisorTuples.mpr
          refine ⟨hn, ?_⟩
          simpa only [toTuple, Fin.prod_univ_succ, Fin.cons_zero, Fin.cons_succ, hTail] using hN
        · intro t ht
          obtain ⟨hn, hN⟩ := mem_orderedDivisorTuples.mp ht
          rw [Fin.prod_univ_succ] at hN
          apply mem_sigma.mpr
          refine ⟨Nat.mem_divisorsAntidiagonal.mpr ⟨hN, hn⟩,
            mem_orderedDivisorTuples.mpr ⟨(mul_ne_zero_iff.mp (hN.symm ▸ hn)).2, rfl⟩⟩
        · intro s hs
          have hTail := (mem_orderedDivisorTuples.mp (mem_sigma.mp hs).2).2
          refine Sigma.ext (by simp only [fromTuple, toTuple, Fin.cons_zero, Fin.cons_succ, hTail, Prod.mk.eta]) ?_
          exact heq_of_eq (by funext i; simp [fromTuple, toTuple])
        · intro t _
          funext i
          refine Fin.cases ?_ (fun j => ?_) i <;> simp [toTuple, fromTuple]
        · intro s _
          simp only [toTuple, Fin.prod_univ_succ, Fin.cons_zero, Fin.cons_succ]
/-- Expands a convolution power of the Euler atom over ordered factorizations. -/
theorem cubeRootEulerAtom_pow_eq_orderedDivisorTuples (y : ℝ) (k n : ℕ) :
    (cubeRootEulerAtom y ^ k) n = ∑ t ∈ orderedDivisorTuples k n, ∏ i, cubeRootEulerAtom y (t i) := by
  simpa only [Finset.prod_const, Finset.card_univ, Fintype.card_fin] using
    arithmeticFunction_prod_apply_orderedDivisorTuples (fun _ : Fin k => cubeRootEulerAtom y) n
/-- The least prime factor and its multiplicity recover any integer carrying a nonzero Euler atom. -/
private theorem cubeRootEulerAtom_data {y : ℝ} (hy : 0 < y) {n : ℕ} (hn : cubeRootEulerAtom y n ≠ 0) :
    n.minFac.Prime ∧ 0 < n.factorization n.minFac ∧ n.minFac ^ n.factorization n.minFac = n ∧
      y < (n.minFac : ℝ) := by
  obtain ⟨a, j, ha, hj, rfl, hyA⟩ := cubeRootEulerAtom_support hy hn
  simp [ha.pow_minFac hj.ne', Nat.factorization_pow, ha, hj, hyA]

/-- Recover the labelled prime powers with coordinatewise Euler cutoffs, while
retaining an arbitrary multiplier on the product coordinates. -/
theorem sum_orderedDivisorTuples_eq_roughAtomTuples (x : Scale) {y : ℝ} (hy : 1 ≤ y) (K k n : ℕ)
    (hn : n ≤ x.H0) (hCut : (n : ℝ) < y ^ (K + 1))
    (cutoff : Fin k → ℝ) (hY : ∀ i, y ≤ cutoff i) (weight : (Fin k → ℕ) → ℝ) :
    (∑ t ∈ orderedDivisorTuples k n, weight t * ∏ i, cubeRootEulerAtom (cutoff i) (t i)) =
      ∑ j ∈ roughExponents k K, ∑ a ∈ roughAtomTuples x j n,
        weight (fun i => a i ^ j i) * ∏ i, cubeRootEulerPrimePowerWeight (cutoff i) (a i) (j i) := by
  classical
  let F := Fin k → ℕ
  let A (i : Fin k) := cubeRootEulerAtom (cutoff i)
  let T := (orderedDivisorTuples k n).filter (fun t => ∀ i, A i (t i) ≠ 0)
  let U := ((roughExponents k K).sigma (fun j => roughAtomTuples x j n)).filter
    (fun t => ∀ i, cubeRootEulerPrimePowerWeight (cutoff i) (t.2 i) (t.1 i) ≠ 0)
  let split (t : F) : Σ _ : F, F := ⟨fun i => (t i).factorization (t i).minFac, fun i => (t i).minFac⟩
  let join (t : Σ _ : F, F) : F := fun i => t.2 i ^ t.1 i
  let W (t : Σ _ : F, F) := weight (join t) * ∏ i, cubeRootEulerPrimePowerWeight (cutoff i) (t.2 i) (t.1 i)
  have hT (t : F) (ht : t ∈ T) (i : Fin k) :=
    cubeRootEulerAtom_data ((zero_lt_one.trans_le hy).trans_le (hY i)) ((mem_filter.mp ht).2 i)
  have hUexp (t : Σ _ : F, F) (ht : t ∈ U) (i : Fin k) : 1 ≤ t.1 i :=
    (mem_Icc.mp (Fintype.mem_piFinset.mp (mem_filter.mp (mem_sigma.mp (mem_filter.mp ht).1).1).1 i)).1
  have hUprime (t : Σ _ : F, F) (ht : t ∈ U) (i : Fin k) : (t.2 i).Prime :=
    (mem_filter.mp (Fintype.mem_piFinset.mp (mem_filter.mp (mem_sigma.mp (mem_filter.mp ht).1).2).1 i)).2
  have hBound (t : F) (ht : t ∈ T) : (∑ i, (split t).1 i) ≤ K := by
    have hN := (mem_orderedDivisorTuples.mp (mem_filter.mp ht).1).2
    have hPow : y ^ (∑ i, (split t).1 i) ≤ (n : ℝ) := calc
      _ = ∏ i, y ^ (split t).1 i := Finset.prod_pow_eq_pow_sum _ _ _ |>.symm
      _ ≤ ∏ i, ((join (split t) i : ℕ) : ℝ) := by
        apply Finset.prod_le_prod₀ (fun _ _ => pow_nonneg (zero_le_one.trans hy) _)
        intro i _
        rw [show join (split t) i = (t i).minFac ^ (split t).1 i from rfl, Nat.cast_pow]
        exact pow_le_pow_left₀ (zero_le_one.trans hy) ((hY i).trans (hT t ht i).2.2.2.le) _
      _ = (n : ℝ) := by
        simp only [join, split, (hT t ht _).2.2.1]
        exact_mod_cast hN
    by_contra! hK
    exact hCut.not_ge ((pow_le_pow_right₀ hy (show K + 1 ≤ ∑ i, (split t).1 i by omega)).trans hPow)
  calc
    _ = ∑ t ∈ T, weight t * ∏ i, A i (t i) := by
      symm
      apply Finset.sum_subset (Finset.filter_subset _ _)
      intro t ht hNot
      have h : ¬ ∀ i, A i (t i) ≠ 0 := fun h => hNot (mem_filter.mpr ⟨ht, h⟩)
      obtain ⟨i, hi⟩ := not_forall.mp h
      exact mul_eq_zero_of_right _ (Finset.prod_eq_zero (mem_univ i) (not_ne_iff.mp hi))

    _ = ∑ t ∈ U, W t := by
      refine Finset.sum_bij' (fun t _ => split t) (fun t _ => join t) ?_ ?_ ?_ ?_ ?_
      · intro t ht
        have hM := mem_orderedDivisorTuples.mp (mem_filter.mp ht).1
        have hSum := hBound t ht
        have hCoord (i : Fin k) : (split t).2 i ^ (split t).1 i = t i := (hT t ht i).2.2.1
        refine mem_filter.mpr ⟨mem_sigma.mpr ⟨mem_filter.mpr ⟨Fintype.mem_piFinset.mpr (fun i =>
          mem_Icc.mpr ⟨(hT t ht i).2.1, (Finset.single_le_sum (f := fun i => (split t).1 i)
            (fun _ _ => Nat.zero_le _) (mem_univ i)).trans hSum⟩), hSum⟩, ?_⟩, ?_⟩
        · refine mem_filter.mpr ⟨Fintype.mem_piFinset.mpr (fun i => mem_filter.mpr ⟨mem_Icc.mpr ⟨
            (hT t ht i).1.two_le, ?_⟩, (hT t ht i).1⟩), ?_⟩
          · have hPow : (split t).2 i ≤ (split t).2 i ^ (split t).1 i := Nat.le_of_dvd
              (pow_pos (hT t ht i).1.pos _) (dvd_pow_self _ (hT t ht i).2.1.ne')
            have htN : t i ≤ n := Nat.le_of_dvd (Nat.pos_of_ne_zero hM.1)
              (hM.2 ▸ Finset.dvd_prod_of_mem t (mem_univ i))
            exact (hPow.trans ((hCoord i).le.trans htN)).trans hn
          · simp_rw [hCoord]
            exact hM.2
        · intro i hi
          have h' := cubeRootEulerAtom_prime_pow (cutoff i) (hT t ht i).1 (hT t ht i).2.1
          exact (mem_filter.mp ht).2 i ((hCoord i) ▸ h'.trans hi)
      · intro t ht
        have hEq : (∏ i, join t i) = n := (mem_filter.mp (mem_sigma.mp (mem_filter.mp ht).1).2).2
        refine mem_filter.mpr ⟨mem_orderedDivisorTuples.mpr ⟨?_, hEq⟩, ?_⟩
        · rw [← hEq]
          exact Finset.prod_ne_zero_iff.mpr (fun i _ => pow_ne_zero _ (hUprime t ht i).ne_zero)
        · intro i
          rw [show join t i = t.2 i ^ t.1 i from rfl,
            cubeRootEulerAtom_prime_pow (cutoff i) (hUprime t ht i) (hUexp t ht i)]
          exact (mem_filter.mp ht).2 i
      · intro t ht
        funext i
        exact (hT t ht i).2.2.1
      · intro t ht
        have hMin (i : Fin k) : (join t i).minFac = t.2 i :=
          (hUprime t ht i).pow_minFac (Nat.ne_of_gt (hUexp t ht i))
        refine Sigma.ext (funext fun i => ?_) (heq_of_eq (funext hMin))
        change (join t i).factorization (join t i).minFac = t.1 i
        rw [hMin]
        simp [join, Nat.factorization_pow, (hUprime t ht i).factorization]
      · intro t ht
        have hJoin : join (split t) = t := funext (fun i => (hT t ht i).2.2.1)
        change weight t * (∏ i, A i (t i)) =
          weight (join (split t)) * ∏ i, cubeRootEulerPrimePowerWeight (cutoff i) ((split t).2 i) ((split t).1 i)
        rw [hJoin]
        refine congrArg (fun z : ℝ => weight t * z) (Finset.prod_congr rfl (fun i _ => ?_))
        rw [← show (split t).2 i ^ (split t).1 i = t i from (hT t ht i).2.2.1]
        exact cubeRootEulerAtom_prime_pow (cutoff i) (hT t ht i).1 (hT t ht i).2.1
    _ = _ := by
      rw [Finset.sum_sigma' (roughExponents k K) (fun j => roughAtomTuples x j n)
        (fun j a => weight (fun i => a i ^ j i) * ∏ i, cubeRootEulerPrimePowerWeight (cutoff i) (a i) (j i))]
      apply Finset.sum_subset (Finset.filter_subset _ _)
      intro t ht hNot
      have h : ¬ ∀ i, cubeRootEulerPrimePowerWeight (cutoff i) (t.2 i) (t.1 i) ≠ 0 := fun h =>
        hNot (mem_filter.mpr ⟨ht, h⟩)
      obtain ⟨i, hi⟩ := not_forall.mp h
      exact mul_eq_zero_of_right _ (Finset.prod_eq_zero (mem_univ i) (not_ne_iff.mp hi))

/-- The ordered factors in a convolution power recover the bottom primes and
exponents of the actual comparison sum. -/
theorem cubeRootEulerAtom_pow_eq_roughAtomTuples (x : Scale) {y : ℝ} (hy : 1 ≤ y) (K k n : ℕ)
    (hn : n ≤ x.H0) (hCut : (n : ℝ) < y ^ (K + 1)) :
    (cubeRootEulerAtom y ^ k) n = ∑ j ∈ roughExponents k K, ∑ a ∈ roughAtomTuples x j n,
      ∏ i, cubeRootEulerPrimePowerWeight y (a i) (j i) := by
  rw [cubeRootEulerAtom_pow_eq_orderedDivisorTuples]
  simpa only [one_mul] using
    sum_orderedDivisorTuples_eq_roughAtomTuples x hy K k n hn hCut (fun _ => y) (fun _ => le_rfl) (fun _ => 1)

/-- The cofactor atom sum recovers the same rough Euler weight used in the
divisor expansion, including repeated primes and the empty factorization. -/
theorem cubeRootRoughWeight_eq_atomTupleExp (x : Scale) {y : ℝ} (hy : 1 ≤ y) (K n : ℕ)
    (hn : n ≤ x.H0) (hCut : (n : ℝ) < y ^ (K + 1)) :
    cubeRootRoughWeight y n = ∑ k ∈ range (K + 1), ((k.factorial : ℝ)⁻¹) *
      ∑ j ∈ roughExponents k K, ∑ a ∈ roughAtomTuples x j n, ∏ i,
        cubeRootEulerPrimePowerWeight y (a i) (j i) := by
  rw [← cubeRootRoughExp_eq_weight_of_lt hy K hCut, cubeRootRoughExp_apply]
  exact Finset.sum_congr rfl fun k _ => by
    rw [cubeRootEulerAtom_pow_eq_roughAtomTuples x hy K k n hn hCut]
/-- For large scales the Fourier coefficient cutoff lies below the first omitted rough product. -/
theorem Scale.eventually_H0_lt_roughPower (z : ℝ) (K : ℕ) (hExponent : 1 < z * ((K : ℝ) + 1)) :
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale), Y ≤ x.X → (x.H0 : ℝ) < (x.X ^ z) ^ (K + 1) := by
  let η := (z * ((K : ℝ) + 1) - 1) / 2
  have hη : 0 < η := by dsimp only [η]; linarith only [hExponent]
  obtain ⟨Y, hY, hLog⟩ := Scale.eventually_log_pow_le_rpow 2 η hη
  refine ⟨Y, hY, fun x hx => ?_⟩
  have hX : 1 < x.X := by linarith [x.two_le]
  have hX₀ : 0 < x.X := zero_lt_one.trans hX
  calc
    _ ≤ x.X * x.log ^ 2 := Nat.floor_le (by positivity)
    _ ≤ x.X * x.X ^ η := mul_le_mul_of_nonneg_left (hLog x hx) hX₀.le
    _ = x.X ^ (1 + η) := by rw [Real.rpow_add hX₀, Real.rpow_one]
    _ < x.X ^ (z * ((K : ℝ) + 1)) := Real.rpow_lt_rpow_of_exponent_lt hX (by dsimp only [η]; linarith)
    _ = _ := by rw [← Nat.cast_succ, Real.rpow_mul_natCast hX₀.le]

/-- Split a labelled tuple into two products, with the residual tuple
retaining its own ordered-factorization sum. -/
theorem sum_orderedDivisorTuples_add {R : Type*} [AddCommMonoid R] (k l n : ℕ)
    (F : (Fin (k + l) → ℕ) → R) :
    (∑ t ∈ orderedDivisorTuples (k + l) n, F t) =
      ∑ r ∈ n.divisorsAntidiagonal, ∑ b ∈ orderedDivisorTuples k r.1,
        ∑ a ∈ orderedDivisorTuples l r.2, F (Fin.append b a) := by
  let K := Fin k → ℕ
  let L := Fin l → ℕ
  let S := n.divisorsAntidiagonal.sigma fun r => orderedDivisorTuples k r.1 ×ˢ orderedDivisorTuples l r.2
  let left (t : Fin (k + l) → ℕ) : K := fun i => t (Fin.castAdd l i)
  let right (t : Fin (k + l) → ℕ) : L := fun i => t (Fin.natAdd k i)
  let split (t : Fin (k + l) → ℕ) : Σ _a : ℕ × ℕ, K × L :=
    ⟨(∏ i, left t i, ∏ i, right t i), left t, right t⟩
  let join (s : Σ _a : ℕ × ℕ, K × L) : Fin (k + l) → ℕ := Fin.append s.2.1 s.2.2
  calc
    _ = ∑ s ∈ S, F (join s) := by
      refine Finset.sum_bij' (fun t _ => split t) (fun s _ => join s) ?_ ?_ ?_ ?_ ?_
      · intro t ht
        obtain ⟨hn, hN⟩ := mem_orderedDivisorTuples.mp ht
        rw [Fin.prod_univ_add] at hN
        have hNE : (∏ i, left t i) ≠ 0 ∧ (∏ i, right t i) ≠ 0 := mul_ne_zero_iff.mp (hN.symm ▸ hn)
        exact mem_sigma.mpr ⟨Nat.mem_divisorsAntidiagonal.mpr ⟨hN, hn⟩, mem_product.mpr
          ⟨mem_orderedDivisorTuples.mpr ⟨hNE.1, rfl⟩, mem_orderedDivisorTuples.mpr ⟨hNE.2, rfl⟩⟩⟩
      · intro s hs
        obtain ⟨hN, hn⟩ := Nat.mem_divisorsAntidiagonal.mp (mem_sigma.mp hs).1
        obtain ⟨hL, hR⟩ := mem_product.mp (mem_sigma.mp hs).2
        apply mem_orderedDivisorTuples.mpr
        refine ⟨hn, ?_⟩
        simpa only [join, Fin.prod_univ_add, Fin.append_left, Fin.append_right,
          (mem_orderedDivisorTuples.mp hL).2, (mem_orderedDivisorTuples.mp hR).2] using hN
      · intro t _
        funext i
        refine Fin.addCases (fun j => ?_) (fun j => ?_) i <;> simp [join, split, left, right]
      · intro s hs
        obtain ⟨hL, hR⟩ := mem_product.mp (mem_sigma.mp hs).2
        refine Sigma.ext (by simp only [split, left, right, join, Fin.append_left, Fin.append_right,
          (mem_orderedDivisorTuples.mp hL).2, (mem_orderedDivisorTuples.mp hR).2, Prod.mk.eta]) ?_
        exact heq_of_eq (Prod.ext (by funext i; simp [split, left, join]) (by funext i; simp [split, right, join]))
      · intro t _
        congr 1
        funext i
        refine Fin.addCases (fun j => ?_) (fun j => ?_) i <;> simp [join, split, left, right]
    _ = _ := by simp only [S, join, Finset.sum_sigma, Finset.sum_product]
/-- Reindexing the tuple coordinates preserves the sum over ordered factorizations. -/
theorem sum_orderedDivisorTuples_reindex {R : Type*} [AddCommMonoid R] {k l n : ℕ}
    (e : Fin k ≃ Fin l) (F : (Fin l → ℕ) → R) :
    (∑ t ∈ orderedDivisorTuples l n, F t) = ∑ t ∈ orderedDivisorTuples k n, F (t ∘ e.symm) := by
  refine Finset.sum_bij' (fun t _ => t ∘ e) (fun t _ => t ∘ e.symm) ?_ ?_ ?_ ?_ ?_
  · intro t ht
    obtain ⟨hn, hN⟩ := mem_orderedDivisorTuples.mp ht
    exact mem_orderedDivisorTuples.mpr ⟨hn, (e.prod_comp t).trans hN⟩
  · intro t ht
    obtain ⟨hn, hN⟩ := mem_orderedDivisorTuples.mp ht
    exact mem_orderedDivisorTuples.mpr ⟨hn, (e.symm.prod_comp t).trans hN⟩
  · intro t _
    ext i
    simp
  · intro t _
    ext i
    simp
  · intro t _
    congr 1
    funext i
    simp

/-- For a fixed block of marked labels, summing the ordered atoms of the
complement with its factorial recovers the undivided smooth rough weight.
The mark weight can depend on the product of the entire complement. -/
theorem sum_orderedDivisorTuples_collect_roughCofactor {y : ℝ} (hy : 1 ≤ y) (k K n : ℕ)
    (hCut : (n : ℝ) < y ^ (K + 1)) (W : (Fin k → ℕ) → ℕ → ℝ) :
    (∑ l ∈ range (K + 1), (l.factorial : ℝ)⁻¹ * ∑ t ∈ orderedDivisorTuples (k + l) n,
      W (fun i => t (Fin.castAdd l i)) (∏ i : Fin l, t (Fin.natAdd k i)) *
        ∏ i : Fin l, cubeRootEulerAtom y (t (Fin.natAdd k i))) =
    ∑ q ∈ n.divisorsAntidiagonal, ∑ a ∈ orderedDivisorTuples k q.1, W a q.2 * cubeRootRoughWeight y q.2 := by
  calc
    _ = ∑ l ∈ range (K + 1), (l.factorial : ℝ)⁻¹ * ∑ q ∈ n.divisorsAntidiagonal,
        ∑ a ∈ orderedDivisorTuples k q.1, W a q.2 * (cubeRootEulerAtom y ^ l) q.2 := by
      refine Finset.sum_congr rfl fun l _ => congrArg (fun v : ℝ => (l.factorial : ℝ)⁻¹ * v) ?_
      rw [sum_orderedDivisorTuples_add k l n]
      refine Finset.sum_congr rfl fun q _ => Finset.sum_congr rfl fun a _ => ?_
      rw [cubeRootEulerAtom_pow_eq_orderedDivisorTuples, Finset.mul_sum]
      refine Finset.sum_congr rfl fun b hb => ?_
      simp only [Fin.append_left, Fin.append_right, (mem_orderedDivisorTuples.mp hb).2]
    _ = ∑ q ∈ n.divisorsAntidiagonal, ∑ a ∈ orderedDivisorTuples k q.1, W a q.2 * cubeRootRoughExp y K q.2 := by
      simp_rw [cubeRootRoughExp_apply, Finset.mul_sum]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun q _ => ?_
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun _ _ => by ring
    _ = _ := by
      refine Finset.sum_congr rfl fun q hq => Finset.sum_congr rfl fun a _ => ?_
      obtain ⟨hN, hn⟩ := Nat.mem_divisorsAntidiagonal.mp hq
      have hqN : q.2 ≤ n := Nat.le_of_dvd (Nat.pos_of_ne_zero hn) ⟨q.1, hN.symm.trans (Nat.mul_comm _ _)⟩
      rw [cubeRootRoughExp_eq_weight_of_lt hy K ((Nat.cast_le.mpr hqN).trans_lt hCut)]

end LeanGoldbach
