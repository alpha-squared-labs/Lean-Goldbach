/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.SquareError
import LeanGoldbach.SingularSeries
import LeanGoldbach.QuarticDensity

/-! The binary main term, coefficient comparison, and the two conclusions of (DLV-E13). -/

noncomputable section

open Finset MeasureTheory
open scoped ArithmeticFunction.vonMangoldt BigOperators

namespace LeanGoldbach

/- Archived historical estimate. /-- The two coefficients of the major-arc references after extending the real-line integrals. -/
theorem majorArcReference_coefficients (hGRH : DirichletLZerosOnLine) (s : Savings) :
    ∃ c C X₀ : ℝ, 0 < c ∧ 0 < C ∧ 2 ≤ X₀ ∧
      ∀ (x : Scale) (N : ℕ), X₀ ≤ x.X → x.X < (N : ℝ) → (N : ℝ) ≤ 2 * x.X →
        ‖coefficient (mangoldtMajorSquare x) N -
          ((N * x.damping N * singularSeries N : ℝ) : ℂ)‖ ≤ C * x.X ^ (1 - c) ∧
        ‖coefficient (quarticMajorSquare x s) N -
          ((densityConvolution x s N * singularSeries N : ℝ) : ℂ)‖ ≤ C * x.X ^ (1 - c) := by
  sorry -/
/-- The binary additive convolution of two von Mangoldt weights at N. -/
def mangoldtGoldbachWeight (N : ℕ) : ℝ :=
  ∑ p ∈ Ioo 0 N, Λ p * Λ (N - p)
/-- Extract the Nth coefficient of a product of two absolutely summable one-sided Fourier series by summing on the antidiagonal. -/
theorem coefficient_mul_tsum_frequency (a b : ℕ → ℂ)
    (ha : Summable fun n => ‖a n‖) (hb : Summable fun n => ‖b n‖) (N : ℕ) :
    coefficient (fun θ => (∑' n : ℕ, a n * frequency n θ) * (∑' n : ℕ, b n * frequency n θ)) N =
      ∑ ij ∈ Finset.HasAntidiagonal.antidiagonal N, a ij.1 * b ij.2 := by
  let d (k : ℕ) := ∑ ij ∈ Finset.HasAntidiagonal.antidiagonal k, a ij.1 * b ij.2
  have hd := summable_norm_sum_mul_antidiagonal_of_summable_norm ha hb
  have hseries (θ : Circle) :
      (∑' n : ℕ, a n * frequency n θ) * (∑' n : ℕ, b n * frequency n θ) =
        ∑' k, d k * frequency k θ := by
    have haθ : Summable fun n => ‖a n * frequency n θ‖ := by simpa [norm_mul] using ha
    have hbθ : Summable fun n => ‖b n * frequency n θ‖ := by simpa [norm_mul] using hb
    rw [tsum_mul_tsum_eq_tsum_sum_antidiagonal_of_summable_norm haθ hbθ]
    apply tsum_congr
    intro k
    rw [show d k = ∑ ij ∈ Finset.HasAntidiagonal.antidiagonal k, a ij.1 * b ij.2 from rfl, Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro ij hij
    have hsum := Finset.HasAntidiagonal.mem_antidiagonal.mp hij
    have hfreq : frequency k θ = frequency ij.1 θ * frequency ij.2 θ := by
      rw [← hsum, Nat.cast_add]
      exact fourier_add
    rw [hfreq]
    ring
  simp_rw [hseries]
  exact coefficient_tsum_frequency d hd N
/-- The Nth coefficient of the squared Mangoldt signal is the damped binary Mangoldt convolution. -/
theorem mangoldtSquare_coefficient (x : Scale) (N : ℕ) :
    coefficient (fun θ => smoothedMangoldt x θ ^ 2) N =
      ((x.damping N * mangoldtGoldbachWeight N : ℝ) : ℂ) := by
  let a (n : ℕ) : ℂ := ((Λ n * x.damping n : ℝ) : ℂ)
  have ha : Summable fun n => ‖a n‖ := by
    have hn (n : ℕ) : ‖a n‖ = Λ n * x.damping n :=
      Complex.norm_of_nonneg (mul_nonneg ArithmeticFunction.vonMangoldt_nonneg (Real.exp_nonneg _))
    simpa only [hn] using summable_mangoldtDamped x
  change coefficient (fun θ => (∑' n : ℕ, a n * frequency n θ) ^ 2) N = _
  rw [show (fun θ : Circle => (∑' n : ℕ, a n * frequency n θ) ^ 2) =
    (fun θ : Circle => (∑' n : ℕ, a n * frequency n θ) * (∑' n : ℕ, a n * frequency n θ))
    from funext fun θ => pow_two _, coefficient_mul_tsum_frequency a a ha ha]
  rw [Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
  let r (i : ℕ) := Λ i * Λ (N - i)
  have hsum : (∑ i ∈ range (N + 1), r i) = ∑ i ∈ Ioo 0 N, r i := by
    symm
    apply Finset.sum_subset
    · intro i hi
      have hi' := Finset.mem_Ioo.mp hi
      exact Finset.mem_range.mpr (by omega)
    · intro i hi hin
      have hi' := Finset.mem_range.mp hi
      have hzero : i = 0 ∨ i = N := by
        by_contra! h
        exact hin (Finset.mem_Ioo.mpr ⟨by omega, by omega⟩)
      rcases hzero with rfl | rfl <;> simp [r]
  rw [show mangoldtGoldbachWeight N = ∑ i ∈ Ioo 0 N, r i from rfl, ← hsum]
  push_cast
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i hi
  have hiN : i ≤ N := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
  have hd : x.damping i * x.damping (N - i : ℕ) = x.damping N := by
    rw [← x.damping_add, ← Nat.cast_add, Nat.add_sub_of_le hiN]
  rw [← Complex.ofReal_mul, ← Complex.ofReal_mul]
  congr 1
  change Λ i * x.damping i * (Λ (N - i) * x.damping (N - i : ℕ)) =
    x.damping N * (Λ i * Λ (N - i))
  rw [← hd]
  ring
/-- Nonprime prime powers among the natural numbers up to N. -/
private def higherPrimePowers (N : ℕ) : Finset ℕ := by
  classical
  exact (Icc 0 N).filter (fun n => ¬n.Prime ∧ IsPrimePow n)
/-- Bound the number of higher prime powers relevant to a dyadic centre by a square-root term. -/
private theorem higherPrimePowers_card (x : Scale) (N : ℕ) (hN : (N : ℝ) ≤ 2 * x.X) :
    ((higherPrimePowers N).card : ℝ) ≤ 2 * Real.sqrt x.X * (x.log / Real.log 2) := by
  classical
  let P := Icc 1 ⌊Real.sqrt (2 * x.X)⌋₊
  let K := Icc 1 ⌊x.log / Real.log 2⌋₊
  let A := (P ×ˢ K).image (fun pk => pk.1 ^ pk.2)
  have hX : 0 < x.X := by linarith [x.two_le]
  have hL : 0 < x.log := Real.log_pos (by linarith [x.two_le])
  have hlog₂ : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hsub : higherPrimePowers N ⊆ A := by
    intro n hn
    obtain ⟨hnN, hnprime, hpow⟩ := Finset.mem_filter.mp hn
    obtain ⟨p, k, hp, hk, rfl⟩ := (isPrimePow_nat_iff n).mp hpow
    have hk₂ : 2 ≤ k := by
      by_contra! hk'
      have : k = 1 := by omega
      subst k
      exact hnprime (by simpa using hp)
    have hpn : ((p ^ k : ℕ) : ℝ) ≤ 2 * x.X := by
      have h := (Finset.mem_Icc.mp hnN).2
      exact (show ((p ^ k : ℕ) : ℝ) ≤ N by exact_mod_cast h).trans hN
    have hpR : 1 ≤ (p : ℝ) := by exact_mod_cast hp.one_lt.le
    have hp₂ : (2 : ℝ) ≤ p := by exact_mod_cast hp.two_le
    have hpsqrt : (p : ℝ) ≤ Real.sqrt (2 * x.X) := by
      apply Real.le_sqrt_of_sq_le
      exact (pow_le_pow_right₀ hpR hk₂).trans (by simpa only [Nat.cast_pow] using hpn)
    have hklog : (k : ℝ) ≤ x.log / Real.log 2 := by
      apply (le_div_iff₀ hlog₂).2
      have hkbase : (2 : ℝ) ^ k ≤ 2 * x.X :=
        (pow_le_pow_left₀ (by norm_num) hp₂ k).trans (by simpa only [Nat.cast_pow] using hpn)
      have h := Real.log_le_log (by positivity : 0 < (2 : ℝ) ^ k) hkbase
      simpa only [Real.log_pow, Scale.log] using h
    exact Finset.mem_image.mpr ⟨(p, k), Finset.mem_product.mpr
      ⟨Finset.mem_Icc.mpr ⟨hp.one_lt.le, Nat.le_floor hpsqrt⟩,
        Finset.mem_Icc.mpr ⟨hk, Nat.le_floor hklog⟩⟩, rfl⟩
  have hcard : (higherPrimePowers N).card ≤ ⌊Real.sqrt (2 * x.X)⌋₊ * ⌊x.log / Real.log 2⌋₊ := by
    calc
      _ ≤ A.card := Finset.card_le_card hsub
      _ ≤ (P ×ˢ K).card := Finset.card_image_le
      _ = _ := by simp [P, K, Finset.card_product, Nat.card_Icc]
  have hsqrt : Real.sqrt (2 * x.X) ≤ 2 * Real.sqrt x.X := by
    rw [Real.sqrt_mul (by norm_num : 0 ≤ (2 : ℝ))]
    apply mul_le_mul_of_nonneg_right _ (Real.sqrt_nonneg _)
    calc
      _ ≤ Real.sqrt 4 := Real.sqrt_le_sqrt (by norm_num)
      _ = 2 := by norm_num
  have h := (show ((higherPrimePowers N).card : ℝ) ≤
      ((⌊Real.sqrt (2 * x.X)⌋₊ : ℕ) : ℝ) * ((⌊x.log / Real.log 2⌋₊ : ℕ) : ℝ) by exact_mod_cast hcard)
  refine h.trans (mul_le_mul ?_ ?_ (Nat.cast_nonneg _) (by positivity))
  · exact (Nat.floor_le (Real.sqrt_nonneg _)).trans hsqrt
  · exact Nat.floor_le (div_nonneg hL.le hlog₂.le)
/-- Removing higher prime powers from the Mangoldt convolution costs O(√X log³(2X)) uniformly on the dyadic range. -/
theorem primePowers_weightError :
    ∃ C : ℝ, 0 < C ∧ ∀ (x : Scale) (N : ℕ), (N : ℝ) ≤ 2 * x.X →
      0 ≤ mangoldtGoldbachWeight N - goldbachWeight N ∧
      mangoldtGoldbachWeight N - goldbachWeight N ≤ C * Real.sqrt x.X * x.log ^ 3 := by
  classical
  have hlog₂ : 0 < Real.log 2 := Real.log_pos (by norm_num)
  refine ⟨4 / Real.log 2, by positivity, ?_⟩
  intro x N hN
  let A := Ioo 0 N
  let P := higherPrimePowers N
  let B := A.filter (fun n => n ∈ P ∨ N - n ∈ P)
  let r (n : ℕ) := Λ n * Λ (N - n)
  have hmem (n : ℕ) (hn : n ≤ N) : n ∈ P ↔ ¬n.Prime ∧ IsPrimePow n := by
    simp [P, higherPrimePowers, hn]
  have herr : mangoldtGoldbachWeight N - goldbachWeight N = ∑ n ∈ B, r n := by
    unfold mangoldtGoldbachWeight goldbachWeight B
    rw [Finset.sum_filter, ← Finset.sum_sub_distrib, Finset.sum_filter]
    refine Finset.sum_congr rfl (fun n hn => ?_)
    have hnN : n ≤ N := (Finset.mem_Ioo.mp hn).2.le
    simp only [hmem _ hnN, hmem _ (Nat.sub_le N n)]
    change r n - (if n.Prime ∧ (N - n).Prime then Real.log n * Real.log (N - n : ℕ) else 0) = _
    by_cases hprime : n.Prime ∧ (N - n).Prime
    · simp [hprime, r, ArithmeticFunction.vonMangoldt_apply_prime]
    · rw [ite_eq_right hprime, sub_zero]
      split_ifs with hp
      · rfl
      · have hzero (m : ℕ) (hm : ¬m.Prime) (hnpp : ¬(¬m.Prime ∧ IsPrimePow m)) : Λ m = 0 :=
          ArithmeticFunction.vonMangoldt_eq_zero_iff.mpr (fun hpp => hnpp ⟨hm, hpp⟩)
        rcases not_and_or.mp hprime with hnprime | hnprime
        · simp [r, hzero n hnprime (fun h => hp (Or.inl h))]
        · simp [r, hzero (N - n) hnprime (fun h => hp (Or.inr h))]
  have hr (n : ℕ) : 0 ≤ r n := mul_nonneg ArithmeticFunction.vonMangoldt_nonneg ArithmeticFunction.vonMangoldt_nonneg
  have hB : B.card ≤ 2 * P.card := by
    let C := P ∪ P.image (fun u => N - u)
    have hsub : B ⊆ C := by
      intro n hn
      obtain ⟨hnA, hnB⟩ := Finset.mem_filter.mp hn
      apply Finset.mem_union.mpr
      refine hnB.imp_right (fun h => Finset.mem_image.mpr ⟨N - n, h, ?_⟩)
      exact Nat.sub_sub_self ((Finset.mem_Ioo.mp hnA).2.le)
    calc
      _ ≤ C.card := Finset.card_le_card hsub
      _ ≤ P.card + (P.image fun u => N - u).card := Finset.card_union_le _ _
      _ ≤ _ := by have h := Finset.card_image_le (s := P) (f := fun u => N - u); omega
  rw [herr]
  refine ⟨Finset.sum_nonneg (fun n _ => hr n), ?_⟩
  have hL : 0 ≤ x.log := Real.log_nonneg (by linarith [x.two_le])
  have hΛ (n : ℕ) (hn : n ≤ N) : Λ n ≤ x.log := by
    by_cases hn₀ : n = 0
    · simp [hn₀, hL]
    · exact ArithmeticFunction.vonMangoldt_le_log.trans (Real.log_le_log (by positivity)
        ((show (n : ℝ) ≤ N by exact_mod_cast hn).trans hN))
  calc
    _ ≤ ∑ _ ∈ B, x.log ^ 2 := by
      apply Finset.sum_le_sum
      intro n hn
      have hnN := (Finset.mem_Ioo.mp (Finset.mem_filter.mp hn).1).2.le
      rw [pow_two]
      exact mul_le_mul (hΛ n hnN) (hΛ (N - n) (Nat.sub_le ..)) ArithmeticFunction.vonMangoldt_nonneg hL
    _ = (B.card : ℝ) * x.log ^ 2 := by simp [nsmul_eq_mul]
    _ ≤ (2 * (2 * Real.sqrt x.X * (x.log / Real.log 2))) * x.log ^ 2 := by
      apply mul_le_mul_of_nonneg_right _ (sq_nonneg _)
      have hBc : (B.card : ℝ) ≤ 2 * (P.card : ℝ) := by exact_mod_cast hB
      exact hBc.trans (mul_le_mul_of_nonneg_left (higherPrimePowers_card x N hN) (by norm_num))
    _ = _ := by ring
/-- The square of the quartic prime comparison has nonnegative real Fourier coefficients. -/
theorem quarticPrimeSquare_coefficient_nonnegative (x : Scale) (s : Savings) (N : ℕ) :
    let z := coefficient (fun θ => quarticPrimeSum x s θ ^ 2) N
    0 ≤ z.re ∧ z.im = 0 := by
  classical
  let S := primeTuples x s
  let w (p : FourTuple) : ℝ := -(1 / 4 : ℝ) *
    (Real.log (tupleProduct p) * x.damping (tupleProduct p) * ∏ i, primeWeight x s (p i))
  have hw (p : FourTuple) : w p ≤ 0 := by
    have h := Finset.prod_nonneg (fun i (_ : i ∈ (univ : Finset (Fin 4))) => primeWeight_nonneg x s (p i))
    unfold w
    exact mul_nonpos_of_nonpos_of_nonneg (by norm_num) (mul_nonneg
      (mul_nonneg (Real.log_natCast_nonneg _) (Real.exp_nonneg _)) h)
  have hpoly (θ : Circle) : quarticPrimeSum x s θ = ∑ p ∈ S, (w p : ℂ) * frequency (tupleProduct p) θ := by
    unfold quarticPrimeSum
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro p _
    unfold w
    push_cast
    ring
  have hsq (θ : Circle) : quarticPrimeSum x s θ ^ 2 = ∑ pq ∈ S ×ˢ S,
      ((w pq.1 * w pq.2 : ℝ) : ℂ) * frequency ((tupleProduct pq.1 : ℤ) + tupleProduct pq.2) θ := by
    rw [hpoly, pow_two, Finset.sum_mul_sum, Finset.sum_product]
    apply Finset.sum_congr rfl
    intro p _
    apply Finset.sum_congr rfl
    intro q _
    rw [show frequency ((tupleProduct p : ℤ) + tupleProduct q) θ = _ from fourier_add]
    simp only [frequency]
    push_cast
    ring
  dsimp only
  simp_rw [hsq, coefficient_finset_frequency, Complex.re_sum, Complex.im_sum]
  constructor
  · apply Finset.sum_nonneg
    intro pq _
    split_ifs
    · exact mul_nonneg_of_nonpos_of_nonpos (hw _) (hw _)
    · simp
  · exact Finset.sum_eq_zero fun pq _ => by split_ifs <;> simp
/-- Multiplication by a circle character preserves integrability. -/
private theorem integrable_mul_frequency {f : Circle → ℂ} (hf : Integrable f circleMeasure) (n : ℤ) :
    Integrable (fun θ => f θ * frequency n θ) circleMeasure :=
  hf.mul_bdd (fourier n).continuous.aestronglyMeasurable
    (Filter.Eventually.of_forall (fun θ => (norm_frequency n θ).le))
/-- Fourier coefficients respect subtraction of integrable signals. -/
theorem coefficient_sub_of_integrable {f g : Circle → ℂ}
    (hf : Integrable f circleMeasure) (hg : Integrable g circleMeasure) (N : ℕ) :
    coefficient (fun θ => f θ - g θ) N = coefficient f N - coefficient g N := by
  simp_rw [coefficient, sub_mul]
  exact integral_sub (integrable_mul_frequency hf _) (integrable_mul_frequency hg _)
/-- Fourier coefficients respect addition of integrable signals. -/
theorem coefficient_add_of_integrable {f g : Circle → ℂ}
    (hf : Integrable f circleMeasure) (hg : Integrable g circleMeasure) (N : ℕ) :
    coefficient (fun θ => f θ + g θ) N = coefficient f N + coefficient g N := by
  simp_rw [coefficient, add_mul]
  exact integral_add (integrable_mul_frequency hf _) (integrable_mul_frequency hg _)
/-- A constant complex factor pulls out of a Fourier coefficient. -/
theorem coefficient_const_mul (f : Circle → ℂ) (z : ℂ) (N : ℕ) :
    coefficient (fun θ => z * f θ) N = z * coefficient f N := by
  simp_rw [coefficient, mul_assoc, integral_const_mul]

/- Archived historical estimate. theorem lowRepresentation_errorCoefficient (hGRH : DirichletLZerosOnLine) (s : Savings) :
    ∃ c X₀ : ℝ, 0 < c ∧ 2 ≤ X₀ ∧
      ∀ (x : Scale) (N : ℕ), X₀ ≤ x.X → N ∈ dyadicLowRepresentationEvenNumbers x.X →
        (coefficient (circleError x s) N).re ≤ -c * x.X := by
  classical
  obtain ⟨c, C, Y, hc, hC, _, hReferences⟩ := majorArcReference_coefficients hGRH s
  obtain ⟨P, hP, hPowers⟩ := primePowers_weightError
  obtain ⟨cS, hcS, hSeries⟩ := binarySingularSeries_evenLowerBound
  obtain ⟨A, YA, hA, _, hArcF⟩ := mangoldt_arcBounds hGRH 1 zero_lt_one
  obtain ⟨B, YB, hB, _, hArcT⟩ := quartic_arcBounds hGRH s 1 zero_lt_one
  obtain ⟨Z, _, hLog⟩ := Scale.eventually_log_pow_le_rpow 3 (1 / 4) (by norm_num)
  let gap := (1 / 5 - densityConstant ^ 2) * (Real.exp (-2) * cS)
  have hDensityGap : 0 < 1 / 5 - densityConstant ^ 2 := by linarith [densityConstant_margin]
  have hgap : 0 < gap := mul_pos hDensityGap (mul_pos (Real.exp_pos _) hcS)
  let loss := min c (1 / 4 : ℝ)
  have hLoss : 0 < loss := lt_min hc (by norm_num)
  have hSmall : ∀ᶠ X : ℝ in Filter.atTop, (2 * C + P) * X ^ (-loss) < gap / 2 :=
    ((tendsto_rpow_neg_atTop hLoss).const_mul (2 * C + P)).eventually_lt_const
      (by simpa using (half_pos hgap))
  obtain ⟨W, hW⟩ := Filter.eventually_atTop.mp hSmall
  refine ⟨gap / 2, max 16 (max Y (max YA (max YB (max Z W)))), by positivity,
    (by norm_num : (2 : ℝ) ≤ 16).trans (le_max_left _ _), ?_⟩
  intro x N hx hN
  simp only [max_le_iff] at hx
  obtain ⟨hx₁₆, hxY, hxA, hxB, hxZ, hxW⟩ := hx
  have hX : 0 < x.X := by linarith [x.two_le]
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  obtain ⟨hIn, hOut⟩ := Finset.mem_sdiff.mp hN
  obtain ⟨hInterval, hEven, hLow⟩ := Finset.mem_filter.mp hIn
  obtain ⟨hN₄, hFloor⟩ := Finset.mem_Icc.mp hInterval
  have hNhi : (N : ℝ) ≤ 2 * x.X := (Nat.le_floor_iff (by positivity)).mp hFloor
  have hNlo : x.X < (N : ℝ) := by
    by_contra! hle
    exact hOut (Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨hN₄, Nat.le_floor hle⟩, hEven, hLow⟩)
  have hFM : Integrable (mangoldtMajorSquare x) circleMeasure := memLp_one_iff_integrable.mp
    (majorSquare_memLp x hx₁₆ hA (fun q => (continuous_mangoldtReference x q).measurable) (hArcF x hxA) 1)
  have hTM : Integrable (quarticMajorSquare x s) circleMeasure := memLp_one_iff_integrable.mp
    (majorSquare_memLp x hx₁₆ hB (measurable_quarticReference x s) (hArcT x hxB) 1)
  have hSqInt (f : Circle → ℂ) (hf : Continuous f) : Integrable (fun θ => f θ ^ 2) circleMeasure :=
    (hf.pow 2).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hF := hSqInt _ (continuous_smoothedMangoldt x)
  have hT := hSqInt _ (continuous_quarticPrimeSum x s)
  have hRe : (coefficient (circleError x s) N).re =
      x.damping N * mangoldtGoldbachWeight N - (coefficient (fun θ => quarticPrimeSum x s θ ^ 2) N).re -
        ((coefficient (mangoldtMajorSquare x) N).re - (coefficient (quarticMajorSquare x s) N).re) := by
    have h₁ : coefficient (circleError x s) N = coefficient (squareDifference x s) N -
        coefficient (fun θ => mangoldtMajorSquare x θ - quarticMajorSquare x s θ) N :=
      coefficient_sub_of_integrable (hF.sub hT) (hFM.sub hTM) N
    have h₂ : coefficient (squareDifference x s) N = coefficient (fun θ => smoothedMangoldt x θ ^ 2) N -
        coefficient (fun θ => quarticPrimeSum x s θ ^ 2) N := coefficient_sub_of_integrable hF hT N
    rw [h₁, h₂, coefficient_sub_of_integrable hFM hTM, mangoldtSquare_coefficient]
    simp only [Complex.sub_re, Complex.ofReal_re]
  obtain ⟨hMr, hTr⟩ := hReferences x N hxY hNlo hNhi
  have hMlo : N * x.damping N * singularSeries N - C * x.X ^ (1 - c) ≤
      (coefficient (mangoldtMajorSquare x) N).re := by
    have h := (Complex.abs_re_le_norm _).trans hMr
    simp only [Complex.sub_re, Complex.ofReal_re] at h
    linarith only [h, neg_le_abs ((coefficient (mangoldtMajorSquare x) N).re - N * x.damping N * singularSeries N)]
  have hThi : (coefficient (quarticMajorSquare x s) N).re ≤
      densityConvolution x s N * singularSeries N + C * x.X ^ (1 - c) := by
    have h := (Complex.abs_re_le_norm _).trans hTr
    simp only [Complex.sub_re, Complex.ofReal_re] at h
    linarith only [h, le_abs_self ((coefficient (quarticMajorSquare x s) N).re - densityConvolution x s N * singularSeries N)]
  have hT₀ := (quarticPrimeSquare_coefficient_nonnegative x s N).1
  have hD₀ : 0 ≤ x.damping N := Real.exp_nonneg _
  have hD₁ : x.damping N ≤ 1 := Real.exp_le_one_iff.mpr
    (div_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr (Nat.cast_nonneg N)) hX.le)
  have hSmallPower : C * x.X ^ (1 - c) ≤ C * x.X ^ (1 - loss) :=
    mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith [min_le_left c (1 / 4 : ℝ)])) hC.le
  have hSmallPrime : x.damping N * (mangoldtGoldbachWeight N - goldbachWeight N) ≤
      P * x.X ^ (1 - loss) := by
    obtain ⟨hE₀, hE⟩ := hPowers x N hNhi
    calc
      _ ≤ mangoldtGoldbachWeight N - goldbachWeight N := mul_le_of_le_one_left hE₀ hD₁
      _ ≤ P * Real.sqrt x.X * x.log ^ 3 := hE
      _ ≤ P * Real.sqrt x.X * x.X ^ (1 / 4 : ℝ) := mul_le_mul_of_nonneg_left (hLog x hxZ) (by positivity)
      _ = P * x.X ^ (3 / 4 : ℝ) := by
        rw [Real.sqrt_eq_rpow, mul_assoc, ← Real.rpow_add hX]
        norm_num
      _ ≤ _ := mul_le_mul_of_nonneg_left
        (Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith [min_le_right c (1 / 4 : ℝ)])) hP.le
  have hS := hSeries N hN₄ hEven
  have hS₀ := hcS.le.trans hS
  have hConv := mul_le_mul_of_nonneg_right
    (quarticDensity_convolution_bound x s N (Nat.cast_nonneg _)).2 hS₀
  have hGold := mul_le_mul_of_nonneg_left (show goldbachWeight N ≤ (4 / 5) * N * singularSeries N from hLow.le) hD₀
  have hNegative : (coefficient (circleError x s) N).re ≤
      -(1 / 5 - densityConstant ^ 2) * (N * x.damping N * singularSeries N) + (2 * C + P) * x.X ^ (1 - loss) := by
    rw [hRe]
    linarith only [hMlo, hThi, hT₀, hSmallPower, hSmallPrime, hConv, hGold]
  have hD₂ : Real.exp (-2) ≤ x.damping N := by
    apply Real.exp_le_exp.mpr
    rw [le_div_iff₀ hX]
    linarith
  have hMain : x.X * (Real.exp (-2) * cS) ≤ N * x.damping N * singularSeries N := by
    rw [← mul_assoc]
    exact mul_le_mul (mul_le_mul hNlo.le hD₂ (Real.exp_nonneg _) (Nat.cast_nonneg _)) hS hcS.le
      (by positivity)
  have hErr : (2 * C + P) * x.X ^ (1 - loss) ≤ (gap / 2) * x.X := by
    rw [sub_eq_add_neg, Real.rpow_add hX 1, Real.rpow_one]
    calc
      _ = ((2 * C + P) * x.X ^ (-loss)) * x.X := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right (hW x.X hxW).le hX.le
  have hScaled := mul_le_mul_of_nonneg_left hMain hDensityGap.le
  unfold gap at hErr ⊢
  linarith only [hNegative, hScaled, hErr] -/
/-- The sum of squared coefficients over any finite set of centres is bounded by the full L² energy. -/
theorem besselForCenters (f : Circle → ℂ) (hf : MemLp f 2 circleMeasure) (centers : Finset ℕ) :
    (∑ N ∈ centers, ‖coefficient f N‖ ^ 2) ≤ squareIntegral f Set.univ := by
  let : Fact (0 < (1 : ℝ)) := ⟨by norm_num⟩
  let g := hf.toLp f
  have hcoe : (g : Circle → ℂ) =ᵐ[circleMeasure] f := hf.coeFn_toLp
  have hfourier (N : ℕ) : coefficient f N = fourierCoeff g (N : ℤ) := by
    rw [congrFun (fourierCoeff_congr_ae hcoe) (N : ℤ)]
    simp only [coefficient, fourierCoeff, frequency, smul_eq_mul, mul_comm, circleMeasure]
  let castInt : ℕ ↪ ℤ := ⟨Int.ofNat, fun _ _ h => Int.ofNat.inj h⟩
  have h := hasSum_sq_fourierCoeff g
  calc
    (∑ N ∈ centers, ‖coefficient f N‖ ^ 2) =
        ∑ N ∈ centers.map castInt, ‖fourierCoeff g N‖ ^ 2 := by
          rw [Finset.sum_map]
          exact Finset.sum_congr rfl fun N _ => by rw [hfourier]; rfl
    _ ≤ ∑' N : ℤ, ‖fourierCoeff g N‖ ^ 2 :=
        h.summable.sum_le_tsum _ (fun _ _ => sq_nonneg _)
    _ = ∫ t : Circle, ‖g t‖ ^ 2 ∂circleMeasure := h.tsum_eq
    _ = squareIntegral f Set.univ := by
          rw [squareIntegral, Measure.restrict_univ]
          apply integral_congr_ae
          filter_upwards [hcoe] with t ht
          rw [ht]
/-- Convert a lower bound for the error coefficient on every low centre and a full L² bound into a dyadic count. -/
theorem dyadicLowRepresentationCount_of_squareError (ρ δ ε : ℝ)
    (E : Scale → Circle → ℂ)
    (hCoefficient : ∃ c X₀ : ℝ, 0 < c ∧ 2 ≤ X₀ ∧
      ∀ (x : Scale) (N : ℕ), X₀ ≤ x.X →
        N ∈ dyadicLowRepresentationEvenNumbersAt ρ x.X →
        (coefficient (E x) N).re ≤ -c * x.X)
    (hError : ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ x : Scale, X₀ ≤ x.X →
      MemLp (E x) 2 circleMeasure ∧ squareIntegral (E x) Set.univ ≤ C * x.X ^ (5 / 2 - δ + ε)) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ X : ℝ, X₀ ≤ X →
      ((dyadicLowRepresentationEvenNumbersAt ρ X).card : ℝ) ≤ C * X ^ (1 / 2 - δ + ε) := by
  obtain ⟨c, Y, hc, hY, hCoefficient⟩ := hCoefficient
  obtain ⟨C, Z, hC, hZ, hError⟩ := hError
  refine ⟨C / c ^ 2, max Y Z, by positivity, hY.trans (le_max_left _ _), fun X hX => ?_⟩
  have hX2 := hY.trans (le_max_left Y Z |>.trans hX)
  let x : Scale := ⟨X, hX2⟩
  let D := dyadicLowRepresentationEvenNumbersAt ρ X
  have hpos : 0 < X := by linarith
  have hnorm : ∀ N ∈ D, c * X ≤ ‖coefficient (E x) N‖ := by
    intro N hN
    have h := hCoefficient x N ((le_max_left _ _).trans hX) hN
    exact (by linarith [neg_le_abs (coefficient (E x) N).re] :
      c * X ≤ |(coefficient (E x) N).re|).trans (Complex.abs_re_le_norm _)
  obtain ⟨hLp, hBound⟩ := hError x ((le_max_right _ _).trans hX)
  have hCount :
      (D.card : ℝ) * (c * X) ^ 2 ≤ C * X ^ (5 / 2 - δ + ε) := calc
    (D.card : ℝ) * (c * X) ^ 2 = ∑ N ∈ D, (c * X) ^ 2 := by
      rw [Finset.sum_const, nsmul_eq_mul]
    _ ≤ ∑ N ∈ D, ‖coefficient (E x) N‖ ^ 2 :=
      Finset.sum_le_sum fun N hN => pow_le_pow_left₀ (by positivity) (hnorm N hN) 2
    _ ≤ squareIntegral (E x) Set.univ := besselForCenters _ hLp D
    _ ≤ C * X ^ (5 / 2 - δ + ε) := hBound
  have hrpow :
      X ^ (5 / 2 - δ + ε) = X ^ (1 / 2 - δ + ε) * X ^ (2 : ℕ) := by
    rw [show 5 / 2 - δ + ε = (1 / 2 - δ + ε) + 2 by ring,
      Real.rpow_add hpos, Real.rpow_ofNat]
  apply (le_of_mul_le_mul_right (a := (c * X) ^ 2) ?_ (by positivity))
  change (D.card : ℝ) * (c * X) ^ 2 ≤ (C / c ^ 2 * X ^ (1 / 2 - δ + ε)) * (c * X) ^ 2
  refine hCount.trans_eq ?_
  rw [hrpow]
  field_simp

/- Archived historical estimate. theorem dyadicLowRepresentationCount_bound (hGRH : DirichletLZerosOnLine) (s : Savings)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ (X : ℝ), X₀ ≤ X →
      ((dyadicLowRepresentationEvenNumbers X).card : ℝ) ≤ C * X ^ (1 / 2 - s.delta + ε) :=
  dyadicLowRepresentationCount_of_squareError (4 / 5) s.delta ε (fun x => circleError x s)
    (lowRepresentation_errorCoefficient hGRH s) (wholeCircleSquareError hGRH s ε hε) -/
/-- Enlarging the upper endpoint can only add centres to the low-representation set. -/
private theorem lowRepresentationEvenNumbersAt_mono (ρ : ℝ) : Monotone (lowRepresentationEvenNumbersAt ρ) := by
  intro X Y hXY N hN
  simp only [lowRepresentationEvenNumbersAt, Finset.mem_filter, Finset.mem_Icc] at hN ⊢
  exact ⟨⟨hN.1.1, hN.1.2.trans (Nat.floor_mono hXY)⟩, hN.2⟩
/-- Sum the dyadic count bounds for a fixed threshold to obtain a cumulative bound at the same positive exponent. -/
theorem dyadicLowRepresentationAt_summation (ρ γ : ℝ) (hγ : 0 < γ)
    (hDyadic : ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ X : ℝ, X₀ ≤ X →
      ((dyadicLowRepresentationEvenNumbersAt ρ X).card : ℝ) ≤ C * X ^ γ) :
    ∃ C : ℝ, 0 < C ∧ ∀ X : ℝ, 2 ≤ X → (lowRepresentationCountAt ρ X : ℝ) ≤ C * X ^ γ := by
  classical
  obtain ⟨A, X₀, hA, hX₀, hDyadic⟩ := hDyadic
  have hgap : 0 < (2 : ℝ) ^ γ - 1 := sub_pos.2 (Real.one_lt_rpow (by norm_num) hγ)
  let C := max (2 * X₀) (A / ((2 : ℝ) ^ γ - 1))
  have hC₀ : 2 * X₀ ≤ C := le_max_left _ _
  have hC : 0 < C := by linarith
  have hCA : A ≤ C * ((2 : ℝ) ^ γ - 1) := (div_le_iff₀ hgap).1 (le_max_right _ _)
  refine ⟨C, hC, ?_⟩
  have hAll (k : ℕ) : ∀ X : ℝ, 2 ≤ X → ⌊X⌋₊ = k →
      (lowRepresentationCountAt ρ X : ℝ) ≤ C * X ^ γ := by
    induction k using Nat.strong_induction_on with
    | h k ih =>
      intro X hX hk
      have hxpos : 0 < X := by linarith
      by_cases hsmall : X ≤ 2 * X₀
      · have hcard : lowRepresentationCountAt ρ X ≤ ⌊X⌋₊ := calc
          _ ≤ (Icc 4 ⌊X⌋₊).card :=
            Finset.card_le_card (Finset.filter_subset _ _)
          _ ≤ _ := by rw [Nat.card_Icc]; omega
        calc
          _ ≤ (⌊X⌋₊ : ℝ) := by exact_mod_cast hcard
          _ ≤ X := Nat.floor_le hxpos.le
          _ ≤ C := hsmall.trans hC₀
          _ ≤ _ := by
            have h1 := Real.one_le_rpow (show 1 ≤ X by linarith) hγ.le
            nlinarith
      · have hlarge : 2 * X₀ < X := lt_of_not_ge hsmall
        have hHalf : X₀ ≤ X / 2 := by linarith
        have hfloor : ⌊X / 2⌋₊ < k := by
          rw [← hk]
          have h₁ := Nat.floor_le (show 0 ≤ X / 2 by positivity)
          have h₂ := Nat.lt_floor_add_one X
          exact_mod_cast (show (⌊X / 2⌋₊ : ℝ) < (⌊X⌋₊ : ℝ) by linarith)
        have hHalfCount := ih ⌊X / 2⌋₊ hfloor (X / 2) (hX₀.trans hHalf) rfl
        have hSet := lowRepresentationEvenNumbersAt_mono ρ (show X / 2 ≤ X by linarith)
        have hCdiff : ((dyadicLowRepresentationEvenNumbersAt ρ (X / 2)).card : ℝ) +
            lowRepresentationCountAt ρ (X / 2) = lowRepresentationCountAt ρ X := by
          unfold dyadicLowRepresentationEvenNumbersAt lowRepresentationCountAt
          rw [show 2 * (X / 2) = X by ring]
          exact_mod_cast Finset.card_sdiff_add_card_eq_card hSet
        have heq : X ^ γ = (2 : ℝ) ^ γ * (X / 2) ^ γ := by
          rw [← Real.mul_rpow (by norm_num : 0 ≤ (2 : ℝ)) (by positivity)]
          rw [show 2 * (X / 2) = X by ring]
        calc
          (lowRepresentationCountAt ρ X : ℝ) =
              ((dyadicLowRepresentationEvenNumbersAt ρ (X / 2)).card : ℝ) +
                lowRepresentationCountAt ρ (X / 2) := hCdiff.symm
          _ ≤ A * (X / 2) ^ γ + C * (X / 2) ^ γ :=
            add_le_add (hDyadic _ hHalf) hHalfCount
          _ = (A + C) * (X / 2) ^ γ := by ring
          _ ≤ (C * (2 : ℝ) ^ γ) * (X / 2) ^ γ :=
            mul_le_mul_of_nonneg_right (by linarith) (Real.rpow_nonneg (by positivity) _)
          _ = C * X ^ γ := by rw [heq]; ring
  exact fun X hX => hAll ⌊X⌋₊ X hX rfl
/-- Sum dyadic low-count bounds at the four-fifths threshold. -/
theorem dyadicLowRepresentation_summation (γ : ℝ) (hγ : 0 < γ)
    (hDyadic : ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ X : ℝ, X₀ ≤ X →
      ((dyadicLowRepresentationEvenNumbers X).card : ℝ) ≤ C * X ^ γ) :
    ∃ C : ℝ, 0 < C ∧ ∀ X : ℝ, 2 ≤ X → (lowRepresentationCount X : ℝ) ≤ C * X ^ γ :=
  dyadicLowRepresentationAt_summation (4 / 5) γ hγ hDyadic
/-- Choose admissible quartic parameters for which the counting exponent approaches 3/7. -/
theorem savings_approach_endpoint (ε : ℝ) (hε : 0 < ε) :
    ∃ (s : Savings) (η : ℝ), 0 < η ∧ 1 / 2 - s.delta + η ≤ 3 / 7 + ε := by
  let gap := min (ε / 4) (1 / 224 : ℝ)
  have hgap : 0 < gap := lt_min (by positivity) (by norm_num)
  have hgap_le : gap ≤ (1 / 224 : ℝ) := min_le_right _ _
  have hgap_eps : gap ≤ ε / 4 := min_le_left _ _
  let δ := (1 / 14 : ℝ) - gap
  have hδ_gt : 1 / 16 < δ := by dsimp [δ]; linarith
  have hδ : 0 < δ := by dsimp [δ]; linarith
  let σ := min (δ / 2000) (gap / 2000)
  have hσ : 0 < σ := lt_min (by positivity) (by positivity)
  have hσ_δ : σ ≤ δ / 2000 := min_le_left _ _
  have hσ_gap : σ ≤ gap / 2000 := min_le_right _ _
  refine ⟨⟨δ, σ, hδ_gt, ?_, hσ, ?_, ?_⟩, ε / 2, by positivity, ?_⟩
  · dsimp [δ]; linarith
  · linarith
  · dsimp [δ]; linarith
  · dsimp [δ]; linarith
/-- The logarithmically weighted prime-pair sum vanishes when N has no Goldbach representation. -/
theorem noRepresentation_weight_zero (N : ℕ) (h : ¬ HasGoldbachRepresentation N) :
    goldbachWeight N = 0 := by
  have hempty : ((Ioo 0 N).filter (fun p => p.Prime ∧ (N - p).Prime)) = ∅ := by
    apply Finset.eq_empty_iff_forall_notMem.2
    intro p hp
    obtain ⟨hpInterval, hpPrime, hqPrime⟩ := Finset.mem_filter.mp hp
    exact h ⟨p, N - p, hpPrime, hqPrime, Nat.add_sub_of_le (Finset.mem_Ioo.mp hpInterval).2.le⟩
  simp [goldbachWeight, hempty]
/-- Every unrepresented even centre contributes to the cumulative low count at any positive threshold. -/
theorem exceptionCount_le_lowRepresentationCountAt (ρ : ℝ) (hρ : 0 < ρ) (X : ℝ) :
    exceptionCount X ≤ lowRepresentationCountAt ρ X := by
  obtain ⟨c, hc, hpos⟩ := binarySingularSeries_evenLowerBound
  apply Finset.card_le_card
  intro N hN
  simp only [exceptionalEvenNumbers, lowRepresentationEvenNumbersAt, Finset.mem_filter, Finset.mem_Icc] at hN ⊢
  refine ⟨hN.1, hN.2.1, ?_⟩
  unfold LowRepresentationAt
  rw [noRepresentation_weight_zero N hN.2.2]
  have hS := hc.trans_le (hpos N hN.1.1 hN.2.1)
  have hNreal : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  positivity
/-- Dominate the unrepresented count by the low count at the four-fifths threshold. -/
theorem exceptionCount_le_lowRepresentationCount (X : ℝ) :
    exceptionCount X ≤ lowRepresentationCount X :=
  exceptionCount_le_lowRepresentationCountAt (4 / 5) (by norm_num) X

/- Archived historical estimate. /-- (DLV-E13). Count the centers with less than four fifths of the weighted binary main term. -/
theorem lowRepresentationCount_bound_threeSevenths (hGRH : DirichletLZerosOnLine) (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ X : ℝ, 2 ≤ X →
      (lowRepresentationCount X : ℝ) ≤ C * X ^ (3 / 7 + ε) := by
  obtain ⟨s, η, hη, hexp⟩ := savings_approach_endpoint ε hε
  have hδ := s.delta_lt
  obtain ⟨C, hC, hbound⟩ := dyadicLowRepresentation_summation (1 / 2 - s.delta + η)
    (by linarith) (dyadicLowRepresentationCount_bound hGRH s η hη)
  refine ⟨C, hC, fun X hX => (hbound X hX).trans ?_⟩
  exact mul_le_mul_of_nonneg_left
    (Real.rpow_le_rpow_of_exponent_le (show 1 ≤ X by linarith) hexp) hC.le -/

/- Archived historical estimate. /-- (DLV-E13). Count every even integer without a two-prime representation. -/
theorem exceptionCount_bound_threeSevenths (hGRH : DirichletLZerosOnLine) (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ X : ℝ, 2 ≤ X →
      (exceptionCount X : ℝ) ≤ C * X ^ (3 / 7 + ε) := by
  obtain ⟨C, hC, h⟩ := lowRepresentationCount_bound_threeSevenths hGRH ε hε
  exact ⟨C, hC, fun X hX => (Nat.cast_le.mpr (exceptionCount_le_lowRepresentationCount X)).trans
    (h X hX)⟩ -/

end LeanGoldbach
