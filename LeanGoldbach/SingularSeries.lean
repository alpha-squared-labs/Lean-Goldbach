/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.Basic
import LeanGoldbach.Vendored.DivisorBounds
import LeanGoldbach.Vendored.OneSubOneDivSq

/-! Absolute convergence, the tail estimate, and the positive even binary main term. -/

noncomputable section

open Filter Finset
open scoped ArithmeticFunction.Moebius BigOperators Topology

namespace LeanGoldbach
/-- The totient times the number of divisors bounds a positive integer from above. -/
private theorem le_totient_mul_card_divisors (n : ℕ) (hn : n ≠ 0) :
    n ≤ n.totient * n.divisors.card := by
  have hφ : n.totient = ∏ p ∈ n.primeFactors, p ^ (n.factorization p - 1) * (p - 1) := by
    rw [Nat.totient_eq_prod_factorization hn, Nat.prod_primeFactors_prod_factorization]
    rfl
  rw [hφ, Nat.card_divisors hn, ← Finset.prod_mul_distrib]
  calc
    n = ∏ p ∈ n.primeFactors, p ^ n.factorization p := Nat.prod_primeFactors_pow_factorization hn
    _ ≤ ∏ p ∈ n.primeFactors, p ^ (n.factorization p - 1) * (p - 1) * (n.factorization p + 1) := by
      apply Finset.prod_le_prod
      intro p hp
      have hprime := Nat.prime_of_mem_primeFactors hp
      have hk := hprime.factorization_pos_of_dvd hn (Nat.dvd_of_mem_primeFactors hp)
      have h₁ : p ≤ (p - 1) * (n.factorization p + 1) := by
        have hp2 := hprime.two_le
        calc
          p ≤ (p - 1) * 2 := by omega
          _ ≤ (p - 1) * (n.factorization p + 1) := Nat.mul_le_mul_left _ (by omega)
      rw [mul_assoc]
      calc
        p ^ n.factorization p = p ^ (n.factorization p - 1) * p := by
          rw [← pow_succ, Nat.sub_add_cancel (by omega)]
        _ ≤ _ := Nat.mul_le_mul_left _ h₁
/-- Euler's totient dominates every power n^(1−δ) up to a constant depending on δ. -/
private theorem totient_lower_rpow (δ : ℝ) (hδ : 0 < δ) :
    ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, 1 ≤ n →
      (n : ℝ) ^ (1 - δ) ≤ C * n.totient := by
  obtain ⟨C, hC, hdiv⟩ := TauCeti.exists_pos_card_divisors_le_rpow hδ
  refine ⟨C, hC, fun n hn => ?_⟩
  have hn' : 0 < (n : ℝ) := by exact_mod_cast (by omega : 0 < n)
  have hprod : (n : ℝ) ≤ (n.totient : ℝ) * (n.divisors.card : ℝ) := by
    exact_mod_cast le_totient_mul_card_divisors n (by omega)
  have h := hprod.trans (mul_le_mul_of_nonneg_left (hdiv n) (Nat.cast_nonneg _))
  rw [Real.rpow_sub hn', Real.rpow_one]
  exact (div_le_iff₀ (Real.rpow_pos_of_pos hn' δ)).2 (by simpa [mul_assoc, mul_left_comm, mul_comm] using h)
/-- Reciprocal power weight at a modulus. -/
private def inversePower (r : ℝ) (q : ℕ) : ℝ := ((q : ℝ) ^ r)⁻¹
/-- Weight a multiple of d by d times its reciprocal power, and assign zero off the multiples. -/
private def divisorTerm (r : ℝ) (d q : ℕ) : ℝ :=
  if d ∣ q then (d : ℝ) * inversePower r q else 0
/-- Sum the weighted multiples of d by factoring out the contribution of d. -/
private theorem divisorTerm_hasSum (r : ℝ) (hr : 1 < r) (d : ℕ) (hd : 0 < d) :
    HasSum (divisorTerm r d) ((d : ℝ) * inversePower r d * ∑' n : ℕ, inversePower r n) := by
  have hsum : Summable (inversePower r) := Real.summable_nat_rpow_inv.2 hr
  have hinj : Function.Injective (fun n : ℕ => d * n) := fun _ _ h => Nat.mul_left_cancel hd h
  have hz : ∀ n ∉ Set.range (fun m : ℕ => d * m), divisorTerm r d n = 0 := by
    intro n hn
    apply ite_eq_right
    rintro ⟨m, hm⟩
    exact hn ⟨m, hm.symm⟩
  apply (hinj.hasSum_iff hz).1
  convert hsum.hasSum.mul_left ((d : ℝ) * inversePower r d) using 1
  funext n
  simp [divisorTerm, inversePower, Nat.cast_mul, Real.mul_rpow (Nat.cast_nonneg d) (Nat.cast_nonneg n),
    mul_assoc, mul_inv_rev, mul_comm]
/-- Divisor-sum majorant for the gcd-weighted reciprocal power of a modulus. -/
private def gcdMajorant (r : ℝ) (N q : ℕ) : ℝ :=
  ∑ d ∈ N.divisors, divisorTerm r d q
/-- Majorize the gcd-weighted power by summing over the divisors of the centre. -/
private theorem gcd_le_majorant (r : ℝ) (N q : ℕ) (hN : N ≠ 0) :
    (N.gcd q : ℝ) * inversePower r q ≤ gcdMajorant r N q := by
  have hmem : N.gcd q ∈ N.divisors := Nat.mem_divisors.2 ⟨Nat.gcd_dvd_left N q, hN⟩
  simpa only [gcdMajorant, divisorTerm, ite_eq_left (Nat.gcd_dvd_right N q)] using
    (Finset.single_le_sum (f := fun d => divisorTerm r d q)
      (fun d _ => by unfold divisorTerm inversePower; split_ifs <;> positivity) hmem)
/-- Bound the sum of the majorant by the divisor count times a convergent power series. -/
private theorem gcdMajorant_tsum (r : ℝ) (hr : 1 < r) (N : ℕ) :
    Summable (gcdMajorant r N) ∧
      (∑' q : ℕ, gcdMajorant r N q) ≤ (N.divisors.card : ℝ) * (∑' q : ℕ, inversePower r q) := by
  have hd (d : ℕ) (hm : d ∈ N.divisors) := divisorTerm_hasSum r hr d (Nat.pos_of_mem_divisors hm)
  have hp (q : ℕ) : 0 ≤ inversePower r q := by unfold inversePower; positivity
  constructor
  · exact summable_sum (fun d hmem => (hd d hmem).summable)
  · unfold gcdMajorant
    rw [Summable.tsum_finsetSum (fun d hm => (hd d hm).summable), ← nsmul_eq_mul, ← Finset.sum_const]
    refine Finset.sum_le_sum fun d hmem => ?_
    rw [(hd d hmem).tsum_eq]
    have h : (d : ℝ) * inversePower r d ≤ 1 := by
      have hd' : 1 ≤ (d : ℝ) := by exact_mod_cast Nat.pos_of_mem_divisors hmem
      rw [inversePower, ← div_eq_mul_inv, div_le_one (by positivity)]
      calc
        (d : ℝ) = (d : ℝ) ^ (1 : ℝ) := (Real.rpow_one _).symm
        _ ≤ (d : ℝ) ^ r := Real.rpow_le_rpow_of_exponent_le hd' hr.le
    simpa only [one_mul] using mul_le_mul_of_nonneg_right h (tsum_nonneg hp)

/-- Finite sums of the positive Ramanujan majorant are bounded by the divisor count. -/
theorem sum_gcd_div_rpow_le {r : ℝ} (hr : 1 < r) (N : ℕ) (hN : 1 ≤ N) (I : Finset ℕ) :
    (∑ q ∈ I, (N.gcd q : ℝ) / (q : ℝ) ^ r) ≤
      (N.divisors.card : ℝ) * (∑' q : ℕ, ((q : ℝ) ^ r)⁻¹) := by
  obtain ⟨hS, hBound⟩ := gcdMajorant_tsum r hr N
  calc
    _ ≤ ∑ q ∈ I, gcdMajorant r N q := Finset.sum_le_sum fun q _ => by
      simpa only [div_eq_mul_inv, inversePower] using gcd_le_majorant r N q (by omega)
    _ ≤ ∑' q : ℕ, gcdMajorant r N q := hS.sum_le_tsum I fun q _ => by
      refine Finset.sum_nonneg fun d _ => ?_
      unfold divisorTerm inversePower
      split_ifs <;> positivity
    _ ≤ _ := hBound
/-- The zero modulus contributes zero to the singular series. -/
private theorem singularTerm_zero (N : ℕ) : singularTerm N 0 = 0 := by simp [singularTerm]
/-- Bound each Ramanujan term by a gcd factor times q^(−2+2δ). -/
private theorem singularTerm_upper (δ : ℝ) (hδ : 0 < δ) :
    ∃ C : ℝ, 0 < C ∧ ∀ (N q : ℕ), 1 ≤ q →
      |singularTerm N q| ≤ C * (N.gcd q : ℝ) * inversePower (2 - 2 * δ) q := by
  obtain ⟨A, hA, hφ⟩ := totient_lower_rpow δ hδ
  refine ⟨A ^ 2, by positivity, fun N q hq => ?_⟩
  have hq' : 0 < (q : ℝ) := by exact_mod_cast (by omega : 0 < q)
  have hφ' : 0 < (q.totient : ℝ) := by
    exact_mod_cast Nat.totient_pos.2 (by omega : 0 < q)
  have hpow := pow_le_pow_left₀ (Real.rpow_nonneg hq'.le _) (hφ q hq) 2
  have hpow' : (q : ℝ) ^ (2 - 2 * δ) ≤ A ^ 2 * (q.totient : ℝ) ^ 2 := by
    rw [show 2 - 2 * δ = (1 - δ) * (2 : ℕ) by push_cast; ring,
      Real.rpow_mul_natCast hq'.le, ← mul_pow]
    exact hpow
  have hμ : |(μ q : ℝ)| ≤ 1 := by
    exact_mod_cast (ArithmeticFunction.abs_moebius_le_one (n := q))
  have hμsq : |(μ q : ℝ)| ^ 2 ≤ 1 := pow_le_one₀ (abs_nonneg _) hμ
  have hc : |(TauCeti.ramanujanSum q (N : ℤ)).re| ≤ (N.gcd q : ℝ) :=
    (Complex.abs_re_le_norm _).trans (TauCeti.norm_ramanujanSum_le q (N : ℤ))
  rw [singularTerm, abs_div, abs_mul, abs_pow, abs_of_nonneg (sq_nonneg (q.totient : ℝ))]
  calc
    _ ≤ ((N.gcd q : ℝ) / (q.totient : ℝ) ^ 2) := by
      apply div_le_div_of_nonneg_right _ (sq_nonneg _)
      simpa using mul_le_mul hμsq hc (abs_nonneg _) (by norm_num : 0 ≤ (1 : ℝ))
    _ = (N.gcd q : ℝ) * (1 / (q.totient : ℝ) ^ 2) := by ring
    _ ≤ (N.gcd q : ℝ) * (A ^ 2 / (q : ℝ) ^ (2 - 2 * δ)) := by
      refine mul_le_mul_of_nonneg_left ?_ (Nat.cast_nonneg _)
      exact (div_le_div_iff₀ (sq_pos_of_pos hφ') (Real.rpow_pos_of_pos hq' _)).2 (by simpa using hpow')
    _ = _ := by unfold inversePower; rw [div_eq_mul_inv]; ring
/-- The singular series of each positive centre converges absolutely. -/
private theorem singularTerm_summable (N : ℕ) (hN : 1 ≤ N) :
    Summable (fun q => |singularTerm N q|) := by
  obtain ⟨C, hC, hCbound⟩ := singularTerm_upper (1 / 4) (by norm_num)
  apply ((gcdMajorant_tsum (3 / 2) (by norm_num) N).1.mul_left C).of_nonneg_of_le (fun q => abs_nonneg _)
  intro q
  rcases Nat.eq_zero_or_pos q with rfl | hq
  · simp [singularTerm_zero, gcdMajorant, divisorTerm, inversePower, Real.zero_rpow]
  have h := hCbound N q hq
  norm_num at h
  exact h.trans (by
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left (gcd_le_majorant _ _ _ (by omega)) hC.le)
/-- Bound the absolute tail beyond Q by a constant times N^ε/Q^(1−ε). -/
theorem binarySingularSeries_tail (ε : ℝ) (hε : 0 < ε) (hε' : ε < 1 / 2) :
    ∃ C : ℝ, 0 < C ∧ ∀ (N Q : ℕ), 1 ≤ N → 1 ≤ Q →
      (∑' q : ℕ, if Q < q then |singularTerm N q| else 0) ≤
        C * (N : ℝ) ^ ε / (Q : ℝ) ^ (1 - ε) := by
  obtain ⟨A, hA, hAterm⟩ := singularTerm_upper (ε / 4) (by positivity)
  obtain ⟨B, hB, hBterm⟩ := TauCeti.exists_pos_card_divisors_le_rpow hε
  let r := 1 + ε / 2
  let P := ∑' n : ℕ, inversePower r n
  have hr : 1 < r := by dsimp [r]; linarith
  refine ⟨A * B * max 1 P, by positivity, fun N Q hN hQ => ?_⟩
  have hQ' : 0 < (Q : ℝ) := by exact_mod_cast (by omega : 0 < Q)
  have hdec : 0 ≤ 1 - ε := by linarith
  obtain ⟨hS, htail⟩ := gcdMajorant_tsum r hr N
  let c := A * inversePower (1 - ε) Q
  have hc : 0 ≤ c := by unfold c inversePower; positivity
  have hterm (q : ℕ) :
      (if Q < q then |singularTerm N q| else 0) ≤ c * gcdMajorant r N q := by
    split_ifs with hq
    · have hq' : 0 < (q : ℝ) := by exact_mod_cast (by omega : 0 < q)
      have hfactor : inversePower (2 - 2 * (ε / 4)) q = inversePower (1 - ε) q * inversePower r q := by
        unfold inversePower
        rw [show 2 - 2 * (ε / 4) = (1 - ε) + r by dsimp [r]; ring, Real.rpow_add hq', mul_inv_rev, mul_comm]
      have hinv : inversePower (1 - ε) q ≤ inversePower (1 - ε) Q :=
        inv_anti₀ (Real.rpow_pos_of_pos hQ' _) (Real.rpow_le_rpow hQ'.le (by exact_mod_cast hq.le) hdec)
      refine (hAterm N q (by omega)).trans ?_
      rw [hfactor, show c = A * inversePower (1 - ε) Q by rfl]
      calc
        _ = (A * inversePower (1 - ε) q) * ((N.gcd q : ℝ) * inversePower r q) := by ring
        _ ≤ _ := mul_le_mul (mul_le_mul_of_nonneg_left hinv hA.le)
          (gcd_le_majorant _ _ _ (by omega)) (by unfold inversePower; positivity) hc
    · exact mul_nonneg hc (Finset.sum_nonneg fun d _ => by unfold divisorTerm inversePower; split_ifs <;> positivity)
  have hsum := (hS.mul_left c).of_nonneg_of_le (fun q => by split_ifs <;> positivity) hterm
  calc
    _ ≤ ∑' q : ℕ, c * gcdMajorant r N q := hsum.tsum_le_tsum hterm (hS.mul_left c)
    _ ≤ c * ((N.divisors.card : ℝ) * P) := by
      rw [tsum_mul_left]
      exact mul_le_mul_of_nonneg_left htail hc
    _ ≤ c * ((B * (N : ℝ) ^ ε) * max 1 P) := by
      refine mul_le_mul_of_nonneg_left (mul_le_mul (hBterm N) (le_max_right _ _) ?_ (by positivity)) hc
      exact tsum_nonneg fun n => by unfold inversePower; positivity
    _ = _ := by unfold c inversePower; rw [div_eq_mul_inv]; ring
/-- The singular-series summand is multiplicative in coprime moduli. -/
private theorem singularTerm_mul (N : ℕ) {a b : ℕ} (h : a.Coprime b) :
    singularTerm N (a * b) = singularTerm N a * singularTerm N b := by
  rw [singularTerm, Nat.totient_mul h,
    ArithmeticFunction.isMultiplicative_moebius.2 h, TauCeti.ramanujanSum_mul h]
  push_cast
  simp only [Complex.mul_re, TauCeti.ramanujanSum_im, mul_zero, sub_zero]
  unfold singularTerm
  ring
/-- At a prime modulus the summand plus one gives the local Euler factor. -/
private theorem singularTerm_prime (N : ℕ) {p : ℕ} (hp : p.Prime) :
    1 + singularTerm N p = binaryEulerFactor N p := by
  have hp2 := hp.two_le
  have hp₁ : (p : ℝ) - 1 ≠ 0 := by
    have : (2 : ℝ) ≤ (p : ℝ) := by exact_mod_cast hp2
    linarith
  rw [singularTerm, binaryEulerFactor, TauCeti.ramanujanSum_prime hp,
    ArithmeticFunction.moebius_apply_prime hp, Nat.totient_prime hp, Nat.cast_sub (by omega : 1 ≤ p)]
  by_cases h : p ∣ N
  · have h' : (p : ℤ) ∣ (N : ℤ) := by exact_mod_cast h
    simp [h, h']
    field_simp
  · have h' : ¬ (p : ℤ) ∣ (N : ℤ) := by exact_mod_cast h
    simp [h, h', div_eq_mul_inv, sub_eq_add_neg]
/-- Identify the absolutely convergent singular series at a positive centre with its Euler product. -/
theorem binarySingularSeries_eulerProduct (N : ℕ) (hN : 1 ≤ N) :
    Summable (fun q => |singularTerm N q|) ∧
      HasProd (fun p : Nat.Primes => binaryEulerFactor N p) (singularSeries N) := by
  have hs := singularTerm_summable N hN
  have hone : singularTerm N 1 = 1 := by simp [singularTerm, TauCeti.ramanujanSum_one_left]
  refine ⟨hs, ?_⟩
  have hprod : HasProd (fun p : Nat.Primes => ∑' k : ℕ, singularTerm N ((p : ℕ) ^ k))
      (singularSeries N) := EulerProduct.eulerProduct_hasProd (f := singularTerm N) hone
    (fun h => singularTerm_mul N h) (by simpa only [Real.norm_eq_abs] using hs) (singularTerm_zero N)
  have hfactor (p : Nat.Primes) : (∑' k : ℕ, singularTerm N ((p : ℕ) ^ k)) = binaryEulerFactor N p := by
    have hzero (k : ℕ) : singularTerm N ((p : ℕ) ^ (k + 2)) = 0 := by
      simp [singularTerm, ArithmeticFunction.moebius_apply_prime_pow p.prop (by omega : k + 2 ≠ 0),
        show k + 2 ≠ 1 by omega]
    have hp : HasSum (fun k : ℕ => singularTerm N ((p : ℕ) ^ (k + 2))) 0 := by
      simp only [hzero]
      exact hasSum_zero
    have h := ((hasSum_nat_add_iff (f := fun j => singularTerm N ((p : ℕ) ^ j))
      (g := (0 : ℝ)) 2).1 hp).tsum_eq
    simpa only [sum_range_succ, sum_range_zero, add_zero, zero_add, pow_zero, pow_one, hone,
      singularTerm_prime N p.prop] using h
  simpa only [hfactor] using hprod
/-- The singular series has a uniform positive lower bound at all even centres from four onward. -/
theorem binarySingularSeries_evenLowerBound :
    ∃ c : ℝ, 0 < c ∧ ∀ N : ℕ, 4 ≤ N → Even N → c ≤ singularSeries N := by
  refine ⟨1, one_pos, fun N hN hEven => ?_⟩
  let two : Nat.Primes := ⟨2, Nat.prime_two⟩
  have hF2 : binaryEulerFactor N (two : ℕ) = 2 := by
    norm_num [binaryEulerFactor, two, hEven.two_dvd]
  have h3 (p : Nat.Primes) (hp : p ≠ two) : 3 ≤ (p : ℕ) := by
    have hne : (p : ℕ) ≠ 2 := fun h => hp (Subtype.ext h)
    have le := p.prop.two_le
    omega
  have hF (p : Nat.Primes) (hp : p ≠ two) :
      0 ≤ 1 - 1 / (((p : ℕ) - 1 : ℕ) : ℝ) ^ 2 ∧
        1 - 1 / (((p : ℕ) - 1 : ℕ) : ℝ) ^ 2 ≤ binaryEulerFactor N p := by
    have hpos : 1 ≤ (((p : ℕ) - 1 : ℕ) : ℝ) := by
      exact_mod_cast (by have := h3 p hp; omega : 1 ≤ (p : ℕ) - 1)
    refine ⟨(TauCeti.one_sub_one_div_sq_mem_Icc hpos).1, ?_⟩
    rw [Nat.cast_sub (by have := h3 p hp; omega : 1 ≤ (p : ℕ)), Nat.cast_one, binaryEulerFactor]
    split_ifs
    · have hreal : (1 : ℝ) ≤ (p : ℕ) := by exact_mod_cast p.prop.one_lt.le
      have ha : 0 ≤ 1 / ((p : ℕ) - (1 : ℝ)) := by positivity
      have hb : 0 ≤ 1 / ((p : ℕ) - (1 : ℝ)) ^ 2 := by positivity
      linarith
    · rfl
  have hProd := (binarySingularSeries_eulerProduct N (by omega)).2
  refine ge_of_tendsto hProd (eventually_atTop.2 ⟨{two}, fun S hS => ?_⟩)
  rw [← mul_prod_erase S _ (hS (mem_singleton_self _)), hF2]
  have hLower := TauCeti.half_le_prod_one_sub_one_div_sq (K := ℝ) (s := S.erase two)
    (f := fun p : Nat.Primes => (p : ℕ) - 1)
    (fun p _ q _ h => Subtype.ext (by
      change (p : ℕ) - 1 = (q : ℕ) - 1 at h
      have hp := p.prop.two_le
      have hq := q.prop.two_le
      omega))
    (fun p hp => by have := h3 p (ne_of_mem_erase hp); omega)
  have h := hLower.trans (prod_le_prod₀ (fun p hp => (hF p (ne_of_mem_erase hp)).1)
    fun p hp => (hF p (ne_of_mem_erase hp)).2)
  linarith

end LeanGoldbach
