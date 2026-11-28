/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import Statements
import LeanGoldbach.Vendored.RamanujanSum

/-! The circle, the two sums in the comparison, and the two sets of even centers. -/

noncomputable section

open Finset MeasureTheory
open scoped ArithmeticFunction.Moebius ArithmeticFunction.vonMangoldt ArithmeticFunction.zeta
  BigOperators Real

namespace LeanGoldbach
/-- Frequencies are evaluated on the additive circle ℝ/ℤ. -/
abbrev Circle := UnitAddCircle
/-- The normalized Haar measure used for circle integrals. -/
def circleMeasure : Measure Circle :=
  @AddCircle.haarAddCircle 1 ⟨by norm_num⟩
/-- The whole circle has measure one in the chosen normalization. -/
instance : IsProbabilityMeasure circleMeasure := by
  unfold circleMeasure
  infer_instance
/-- The additive exponential exp(2πit) on the real line. -/
def e (t : ℝ) : ℂ :=
  Complex.exp (2 * (Real.pi : ℂ) * Complex.I * (t : ℂ))
/-- The integer Fourier character at a point of the circle. -/
def frequency (n : ℤ) (θ : Circle) : ℂ := fourier n θ
/-- Every integer Fourier character has absolute value one. -/
@[simp] theorem norm_frequency (n : ℤ) (θ : Circle) : ‖frequency n θ‖ = 1 :=
  _root_.Circle.norm_coe _
/-- Subtracting a circle point multiplies by the character of the opposite frequency there. -/
theorem frequency_sub (n : ℤ) (θ v : Circle) :
    frequency n (θ - v) = frequency n θ * frequency (-n) v := by
  simp only [frequency, fourier_apply, sub_eq_add_neg, smul_add, smul_neg, AddCircle.toCircle_add,
    ← neg_smul, _root_.Circle.coe_mul]
/-- Distinct circle frequencies are orthogonal and each has squared norm one. -/
theorem integral_frequency_mul (m n : ℤ) :
    (∫ θ, frequency (-n) θ * frequency m θ ∂circleMeasure) = if n = m then 1 else 0 := by
  let : Fact (0 < (1 : ℝ)) := ⟨by norm_num⟩
  simpa [fourierCoeff, smul_eq_mul, frequency, circleMeasure, Pi.single_apply, eq_comm] using
    congrFun (fourierCoeff_fourier (T := 1) m) n
/-- The Fourier coefficient of a signal at the natural frequency N. -/
def coefficient (f : Circle → ℂ) (N : ℕ) : ℂ :=
  ∫ θ, f θ * frequency (-(N : ℤ)) θ ∂circleMeasure
/-- Extract all terms of a finite Fourier sum with prescribed integer frequency. -/
theorem fourierCoeff_finset_frequency [Fact (0 < (1 : ℝ))] {ι : Type*}
    (S : Finset ι) (a : ι → ℂ) (k : ι → ℤ) (m : ℤ) :
    fourierCoeff (fun θ : Circle => ∑ i ∈ S, a i * frequency (k i) θ) m =
      ∑ i ∈ S, if m = k i then a i else 0 := by
  have hcont (i : ι) : Continuous (fun θ : Circle => frequency (-m) θ * (a i * frequency (k i) θ)) :=
    (fourier (-m)).continuous.mul (continuous_const.mul (fourier (k i)).continuous)
  change (∫ θ, frequency (-m) θ * (∑ i ∈ S, a i * frequency (k i) θ) ∂circleMeasure) = _
  simp_rw [Finset.mul_sum]
  rw [integral_finsetSum S (fun i _ => (hcont i).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))]
  apply Finset.sum_congr rfl
  intro i _
  simp_rw [show ∀ θ : Circle,
    frequency (-m) θ * (a i * frequency (k i) θ) = a i * (frequency (-m) θ * frequency (k i) θ)
    from fun θ => by ring, integral_const_mul, integral_frequency_mul]
  split_ifs <;> simp
/-- The coefficient at a natural centre sums precisely the finite terms at that frequency. -/
theorem coefficient_finset_frequency {ι : Type*} (S : Finset ι) (a : ι → ℂ) (k : ι → ℤ) (N : ℕ) :
    coefficient (fun θ => ∑ i ∈ S, a i * frequency (k i) θ) N =
      ∑ i ∈ S, if (N : ℤ) = k i then a i else 0 := by
  let : Fact (0 < (1 : ℝ)) := ⟨by norm_num⟩
  simpa only [coefficient, fourierCoeff, smul_eq_mul, frequency, circleMeasure, mul_comm] using
    fourierCoeff_finset_frequency S a k (N : ℤ)
/-- The Fourier coefficient of an absolutely summable one-sided series is its indexed term at a nonnegative frequency and zero at a negative frequency. -/
theorem fourierCoeff_tsum_nat_frequency [Fact (0 < (1 : ℝ))]
    (a : ℕ → ℂ) (ha : Summable fun n => ‖a n‖) (m : ℤ) :
    fourierCoeff (fun θ : Circle => ∑' n : ℕ, a n * frequency n θ) m =
      if 0 ≤ m then a m.toNat else 0 := by
  let F (n : ℕ) (θ : Circle) := a n * (frequency (-m) θ * frequency n θ)
  have hrewrite (θ : Circle) : frequency (-m) θ * (∑' n : ℕ, a n * frequency n θ) =
      ∑' n, F n θ := by
    rw [← tsum_mul_left]
    apply tsum_congr
    intro n
    unfold F
    ring
  have hF (n : ℕ) : Integrable (F n) circleMeasure :=
    (continuous_const.mul ((fourier (-m)).continuous.mul (fourier (n : ℤ)).continuous)).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  have hn (n : ℕ) : (∫ θ, ‖F n θ‖ ∂circleMeasure) = ‖a n‖ := by
    simp [F]
  change (∫ θ, frequency (-m) θ * (∑' n : ℕ, a n * frequency n θ) ∂circleMeasure) = _
  simp_rw [hrewrite]
  rw [← integral_tsum_of_summable_integral_norm hF (by simpa only [hn] using ha)]
  simp_rw [F, integral_const_mul, integral_frequency_mul]
  by_cases hm : 0 ≤ m
  · have he := Int.toNat_of_nonneg hm
    rw [ite_eq_left hm, tsum_eq_single m.toNat]
    · simp [he]
    · intro n hn
      have hne : m ≠ (n : ℤ) := fun h => hn (by simp [h])
      simp [hne]
  · have hne (n : ℕ) : m ≠ (n : ℤ) := by omega
    simp [hm, hne]
/-- Recover the Nth term of an absolutely summable one-sided Fourier series. -/
theorem coefficient_tsum_frequency (a : ℕ → ℂ) (ha : Summable fun n => ‖a n‖) (N : ℕ) :
    coefficient (fun θ => ∑' n : ℕ, a n * frequency n θ) N = a N := by
  let : Fact (0 < (1 : ℝ)) := ⟨by norm_num⟩
  simpa only [coefficient, fourierCoeff, smul_eq_mul, frequency, circleMeasure, mul_comm,
    Nat.cast_nonneg, ite_true, Int.toNat_natCast] using
    fourierCoeff_tsum_nat_frequency a ha (N : ℤ)
/-- The integral of the squared absolute value on the specified set of frequencies. -/
def squareIntegral (f : Circle → ℂ) (E : Set Circle) : ℝ :=
  ∫ θ in E, ‖f θ‖ ^ 2 ∂circleMeasure
/-- The image of the rational a/q in the additive circle. -/
def rationalPoint (q a : ℕ) : Circle :=
  ((((a : ℝ) / (q : ℝ)) : ℝ) : Circle)
/-- The point on the arc at real offset β from a/q. -/
def arcPoint (q a : ℕ) (β : ℝ) : Circle :=
  rationalPoint q a + (β : Circle)
/-- The closed arc consisting of offsets of absolute value at most the given radius. -/
def centeredArc (θ : Circle) (radius : ℝ) : Set Circle :=
  {α | ∃ β : ℝ, |β| ≤ radius ∧ α = θ + (β : Circle)}
/-- The preimage of a frequency set under multiplication by the folding factor d. -/
def foldedSet (d : ℕ) (E : Set Circle) : Set Circle := {α | d • α ∈ E}
/-- The representatives below q that are coprime to q. -/
def reducedNumerators (q : ℕ) : Finset ℕ :=
  (range q).filter (fun a => a.Coprime q)
/-- The number of reduced numerators equals Euler's totient. -/
@[simp] theorem reducedNumerators_card (q : ℕ) : (reducedNumerators q).card = q.totient := by
  rw [Nat.totient_eq_card_coprime, reducedNumerators]
  congr 1
  exact Finset.filter_congr (fun a _ => Nat.coprime_comm)

/-- The height and Gram estimates are used for both comparison polynomials. -/
structure SamplingParameters where
  delta : ℝ
  sigma : ℝ
  delta_gt : 1 / 16 < delta
  delta_lt : delta < 1 / 8
  sigma_pos : 0 < sigma
  sigma_small : 1000 * sigma < delta
  sigma_gap : 1000 * sigma < 1 / 8 - delta

namespace SamplingParameters
/-- The sampling saving exponent is strictly positive. -/
theorem delta_pos (s : SamplingParameters) : 0 < s.delta := by linarith [s.delta_gt]
/-- Lower exponent of the admissible bilinear scale window at a given height deficit. -/
def lowerBoxExponent (s : SamplingParameters) (deficit : ℝ) : ℝ :=
  1 / 4 + s.delta - (3 / 2) * deficit + s.sigma
/-- Upper exponent of the admissible bilinear scale window. -/
def upperBoxExponent (s : SamplingParameters) : ℝ := 1 / 2 - s.delta - s.sigma

end SamplingParameters

/-- The bounds specific to the four-prime comparison in (DLV-E10). -/
structure Savings where
  delta : ℝ
  sigma : ℝ
  delta_gt : 1 / 16 < delta
  delta_lt : delta < 1 / 14
  sigma_pos : 0 < sigma
  sigma_small : 1000 * sigma < delta
  sigma_gap : 1000 * sigma < 1 / 14 - delta

namespace Savings
/-- The saving exponent in the quartic comparison is positive. -/
theorem delta_pos (s : Savings) : 0 < s.delta := by linarith [s.delta_gt]
/-- Use the quartic saving and margin as admissible sampling parameters. -/
def sampling (s : Savings) : SamplingParameters :=
  ⟨s.delta, s.sigma, s.delta_gt, s.delta_lt.trans (by norm_num), s.sigma_pos, s.sigma_small,
    s.sigma_gap.trans (by linarith)⟩
/-- Quartic savings supply the parameters required by the sampling estimates. -/
instance : Coe Savings SamplingParameters := ⟨sampling⟩
/-- Lower cutoff exponent for prime coordinates in the quartic comparison. -/
def lowerPrimeExponent (s : Savings) : ℝ := 1 / 4 - 3 * s.delta / 2 - 3 * s.sigma
/-- Upper cutoff exponent for prime coordinates in the quartic comparison. -/
def upperPrimeExponent (s : Savings) : ℝ := 1 / 4 + s.delta + 2 * s.sigma
/-- Exponent bounding the cofactor in the integer comparison. -/
def cofactorExponent (s : Savings) : ℝ := 4 * s.delta / 3 + 2 * s.sigma
/-- Cofactor cutoff exponent used when replacing the integer coordinates by primes. -/
def primeCofactorExponent (s : Savings) : ℝ := 4 * s.delta / 3 + 4 * s.sigma
/-- Cutoff exponent for the large free variable in the sampled decomposition. -/
def largeFreeExponent (s : Savings) : ℝ := 1 / 4 + s.delta / 2 + s.sigma
/-- Lower bilinear box exponent for the quartic comparison at a given height deficit. -/
def lowerBoxExponent (s : Savings) (deficit : ℝ) : ℝ :=
  1 / 4 + s.delta - (3 / 2) * deficit + s.sigma
/-- Upper bilinear box exponent for the quartic comparison. -/
def upperBoxExponent (s : Savings) : ℝ := 1 / 2 - s.delta - s.sigma

end Savings

/-- The height parameter (a) of (DLV-E8). The comparison polynomial is fixed across these layers. -/
structure HeightLayer (s : SamplingParameters) where
  a : ℝ
  a_nonneg : 0 ≤ a
  a_le_delta : a ≤ s.delta

namespace HeightLayer
/-- The lowest sampling height corresponds to the full saving as deficit. -/
def lowest (s : SamplingParameters) : HeightLayer s := ⟨s.delta, s.delta_pos.le, le_rfl⟩
/-- The highest sampling height has zero deficit. -/
def highest (s : SamplingParameters) : HeightLayer s := ⟨0, le_rfl, s.delta_pos.le⟩
/-- The exponent saved in the denominator cutoff after accounting for the height deficit. -/
def denominatorSaving {s : SamplingParameters} (layer : HeightLayer s) : ℝ := s.delta - layer.a

end HeightLayer
/-- A real dyadic scale X together with its lower bound X ≥ 2. -/
structure Scale where
  X : ℝ
  two_le : 2 ≤ X

namespace Scale
/-- The logarithmic factor log(2X) at a dyadic scale. -/
def log (x : Scale) : ℝ := Real.log (2 * x.X)
/-- Every fixed power of log(2X) is eventually bounded by X to any positive power. -/
theorem eventually_log_pow_le_rpow (n : ℕ) (ε : ℝ) (hε : 0 < ε) :
    ∃ X₀ : ℝ, 2 ≤ X₀ ∧ ∀ x : Scale, X₀ ≤ x.X → x.log ^ n ≤ x.X ^ ε := by
  have hs := (isLittleO_log_rpow_rpow_atTop (n : ℝ) hε).def
    (Real.rpow_pos_of_pos (by norm_num : (0 : ℝ) < 2) (-ε))
  obtain ⟨Y, hY⟩ := Filter.eventually_atTop.mp hs
  refine ⟨max 2 Y, le_max_left _ _, fun x hx => ?_⟩
  have hX : 0 < x.X := by linarith [x.two_le]
  have h := hY (2 * x.X) ((le_max_right _ _).trans (by linarith))
  rw [Real.rpow_natCast, Real.norm_of_nonneg (pow_nonneg (Real.log_nonneg (by linarith [x.two_le])) _),
    Real.norm_of_nonneg (Real.rpow_nonneg (by positivity) _),
    Real.mul_rpow (by norm_num) hX.le, ← mul_assoc, ← Real.rpow_add (by norm_num : (0 : ℝ) < 2),
    neg_add_cancel, Real.rpow_zero, one_mul] at h
  exact h
/-- The integer part of √X used as the Dirichlet approximation level. -/
def D (x : Scale) : ℕ := ⌊Real.sqrt x.X⌋₊
/-- The integer cutoff at X log²(2X) for truncating the smoothed sums. -/
def H0 (x : Scale) : ℕ := ⌊x.X * x.log ^ 2⌋₊
/-- The major-arc denominator cutoff at the integer part of the cube root of X. -/
def Q0 (x : Scale) : ℕ := ⌊x.X ^ (1 / 3 : ℝ)⌋₊
/-- The small-denominator cutoff at the integer part of X to the power 1/8. -/
def Qs (x : Scale) : ℕ := ⌊x.X ^ (1 / 8 : ℝ)⌋₊
/-- Maximum sampled denominator at this height layer and scale. -/
def sampleDenominatorCutoff (x : Scale) {s : SamplingParameters} (layer : HeightLayer s) : ℝ :=
  x.X ^ (1 / 2 - layer.denominatorSaving)
/-- The size threshold X to the power 3/4 − a/2 for a sampled signal. -/
def sampleHeight (x : Scale) {s : SamplingParameters} (layer : HeightLayer s) : ℝ :=
  x.X ^ (3 / 4 - layer.a / 2)
/-- Squaring the sample threshold gives exponent 3/2 − a. -/
theorem sampleHeight_sq (x : Scale) {s : SamplingParameters} (layer : HeightLayer s) :
    x.sampleHeight layer ^ 2 = x.X ^ (3 / 2 - layer.a) := by
  have hX : 0 ≤ x.X := by linarith [x.two_le]
  rw [sampleHeight, ← Real.rpow_mul_natCast hX]
  congr 1
  push_cast
  ring
/-- The squared height times its denominator cutoff is X to the power 2 − δ on every layer. -/
theorem sampleHeight_sq_mul_cutoff (x : Scale) {s : SamplingParameters} (layer : HeightLayer s) :
    x.sampleHeight layer ^ 2 * x.sampleDenominatorCutoff layer = x.X ^ (2 - s.delta) := by
  have hX : 0 < x.X := by linarith [x.two_le]
  rw [sampleHeight_sq, sampleDenominatorCutoff, HeightLayer.denominatorSaving, ← Real.rpow_add hX]
  congr 1
  ring
/-- Every height between the lowest and highest thresholds is realized by a layer. -/
theorem exists_sampleHeight (x : Scale) (s : SamplingParameters) {H : ℝ}
    (hlo : x.sampleHeight (HeightLayer.lowest s) ≤ H)
    (hhi : H ≤ x.sampleHeight (HeightLayer.highest s)) :
    ∃ layer : HeightLayer s, x.sampleHeight layer = H := by
  have hX : 1 < x.X := by linarith [x.two_le]
  have hX₀ := zero_lt_one.trans hX
  have hlog := Real.log_pos hX
  have hLo : 0 < x.sampleHeight (HeightLayer.lowest s) := Real.rpow_pos_of_pos hX₀ _
  have hH := hLo.trans_le hlo
  have hlogLo := Real.log_le_log hLo hlo
  have hlogHi := Real.log_le_log hH hhi
  simp only [sampleHeight, HeightLayer.lowest, HeightLayer.highest, Real.log_rpow hX₀] at hlogLo hlogHi
  let a := 3 / 2 - 2 * (Real.log H / Real.log x.X)
  have hlo' : 3 / 4 - s.delta / 2 ≤ Real.log H / Real.log x.X :=
    (le_div_iff₀ hlog).2 (by linarith)
  have hhi' : Real.log H / Real.log x.X ≤ 3 / 4 := (div_le_iff₀ hlog).2 (by linarith)
  refine ⟨⟨a, by dsimp [a]; linarith, by dsimp [a]; linarith⟩, ?_⟩
  change x.X ^ (3 / 4 - a / 2) = H
  have hexp : 3 / 4 - a / 2 = Real.log H / Real.log x.X := by dsimp [a]; ring
  have hmul : Real.log x.X * (Real.log H / Real.log x.X) = Real.log H := by
    field_simp [hlog.ne']
  rw [hexp, Real.rpow_def_of_pos hX₀, hmul, Real.exp_log hH]
/-- The lower prime-coordinate cutoff at scale X. -/
def L0 (x : Scale) (s : Savings) : ℝ := x.X ^ s.lowerPrimeExponent
/-- The upper prime-coordinate cutoff at scale X. -/
def L1 (x : Scale) (s : Savings) : ℝ := x.X ^ s.upperPrimeExponent
/-- The cofactor cutoff at scale X. -/
def C0 (x : Scale) (s : Savings) : ℝ := x.X ^ s.cofactorExponent
/-- The exponential weight exp(−t/X). -/
def damping (x : Scale) (t : ℝ) : ℝ := Real.exp (-t / x.X)
/-- The damping weight sends addition of arguments to multiplication. -/
theorem damping_add (x : Scale) (t u : ℝ) : x.damping (t + u) = x.damping t * x.damping u := by
  unfold damping
  rw [← Real.exp_add]
  congr 1
  ring
/-- Radius of the Dirichlet approximation arc at denominator q. -/
def dirichletRadius (x : Scale) (q : ℕ) : ℝ := 1 / ((q : ℝ) * x.D)
/-- Radius of a major arc with denominator q. -/
def majorRadius (x : Scale) (q : ℕ) : ℝ := (x.Q0 : ℝ) / ((q : ℝ) * x.X)
/-- Union of the major arcs over reduced fractions with denominator up to Q₀. -/
def majorArcs (x : Scale) : Set Circle :=
  {α | ∃ q ∈ Icc 1 x.Q0, ∃ a ∈ reducedNumerators q,
    α ∈ centeredArc (rationalPoint q a) (x.majorRadius q)}
/-- The complement of the major arcs in the whole circle. -/
def minorArcs (x : Scale) : Set Circle := x.majorArcsᶜ

end Scale
/-- N is the sum of two primes, with equal summands allowed. -/
def HasGoldbachRepresentation (N : ℕ) : Prop :=
  ∃ p q : ℕ, p.Prime ∧ q.Prime ∧ p + q = N
/-- Sum of log p · log q over all ordered prime pairs with p + q = N. -/
def goldbachWeight (N : ℕ) : ℝ :=
  ∑ p ∈ (Ioo 0 N).filter (fun p => p.Prime ∧ (N - p).Prime),
    Real.log p * Real.log (N - p : ℕ)
/-- The modulus-q Ramanujan contribution to the binary Goldbach singular series. -/
def singularTerm (N q : ℕ) : ℝ :=
  (↑(μ q) : ℝ) ^ 2 * (TauCeti.ramanujanSum q (N : ℤ)).re / (q.totient : ℝ) ^ 2
/-- The sum of the Ramanujan contributions over all moduli. -/
def singularSeries (N : ℕ) : ℝ := ∑' q : ℕ, singularTerm N q
/-- Local Euler factor of the binary singular series according to whether p divides N. -/
def binaryEulerFactor (N p : ℕ) : ℝ :=
  if p ∣ N then 1 + 1 / ((p : ℝ) - 1) else 1 - 1 / ((p : ℝ) - 1) ^ 2
/-- The prime-pair weight is strictly below the fraction ρ of the singular-series main term. -/
def LowRepresentationAt (ρ : ℝ) (N : ℕ) : Prop :=
  goldbachWeight N < ρ * N * singularSeries N
/-- Low representation at the historical four-fifths threshold. -/
abbrev LowRepresentation := LowRepresentationAt (4 / 5)
/-- All even centres from 4 through X with no Goldbach representation. -/
def exceptionalEvenNumbers (X : ℝ) : Finset ℕ := by
  classical
  exact (Icc 4 ⌊X⌋₊).filter (fun N => Even N ∧ ¬ HasGoldbachRepresentation N)
/-- All even centres from 4 through X below the prescribed representation threshold. -/
def lowRepresentationEvenNumbersAt (ρ X : ℝ) : Finset ℕ := by
  classical
  exact (Icc 4 ⌊X⌋₊).filter (fun N => Even N ∧ LowRepresentationAt ρ N)
/-- Low-representation even centres in the dyadic interval (X, 2X]. -/
def dyadicLowRepresentationEvenNumbersAt (ρ X : ℝ) : Finset ℕ :=
  lowRepresentationEvenNumbersAt ρ (2 * X) \ lowRepresentationEvenNumbersAt ρ X
/-- Cumulative set of low-representation centres at the four-fifths threshold. -/
abbrev lowRepresentationEvenNumbers := lowRepresentationEvenNumbersAt (4 / 5)
/-- Dyadic set of low-representation centres at the four-fifths threshold. -/
abbrev dyadicLowRepresentationEvenNumbers := dyadicLowRepresentationEvenNumbersAt (4 / 5)
/-- Number of even centres from 4 through X with no prime-pair representation. -/
def exceptionCount (X : ℝ) : ℕ := (exceptionalEvenNumbers X).card
/-- Number of even centres from 4 through X below the fraction ρ of the main term. -/
def lowRepresentationCountAt (ρ X : ℝ) : ℕ := (lowRepresentationEvenNumbersAt ρ X).card
/-- Cumulative low-representation count at the four-fifths threshold. -/
abbrev lowRepresentationCount := lowRepresentationCountAt (4 / 5)
/-- Exponentially damped Fourier series of the von Mangoldt function. -/
def smoothedMangoldt (x : Scale) (θ : Circle) : ℂ :=
  ∑' n : ℕ, ((Λ n * x.damping n : ℝ) : ℂ) * frequency n θ
/-- The exponentially damped von Mangoldt coefficients are summable. -/
theorem summable_mangoldtDamped (x : Scale) : Summable fun n : ℕ => Λ n * x.damping n := by
  have hX : 0 < x.X := by linarith [x.two_le]
  have hexp := Real.summable_pow_mul_exp_neg_nat_mul 1 (inv_pos.mpr hX)
  have hterm (n : ℕ) : (n : ℝ) ^ 1 * Real.exp (-x.X⁻¹ * n) = n * x.damping n := by
    rw [pow_one, Scale.damping]
    congr 2
    ring
  exact (show Summable fun n : ℕ => (n : ℝ) * x.damping n by simpa only [hterm] using hexp).of_nonneg_of_le
    (fun _ => mul_nonneg ArithmeticFunction.vonMangoldt_nonneg (Real.exp_nonneg _))
    (fun _ => mul_le_mul_of_nonneg_right
      (ArithmeticFunction.vonMangoldt_le_log.trans (Real.log_le_self (Nat.cast_nonneg _))) (Real.exp_nonneg _))
/-- The damped von Mangoldt Fourier sum is continuous on the circle. -/
theorem continuous_smoothedMangoldt (x : Scale) : Continuous (smoothedMangoldt x) := by
  unfold smoothedMangoldt
  apply continuous_tsum (u := fun n : ℕ => Λ n * x.damping n)
  · intro n
    exact continuous_const.mul (fourier (n : ℤ)).continuous
  · exact summable_mangoldtDamped x
  · intro n θ
    have h : 0 ≤ Λ n * x.damping n :=
      mul_nonneg ArithmeticFunction.vonMangoldt_nonneg (Real.exp_nonneg _)
    rw [norm_mul, norm_frequency, mul_one, Complex.norm_of_nonneg h]
/-- Truncate the damped von Mangoldt Fourier sum at H₀. -/
def truncatedMangoldt (x : Scale) (θ : Circle) : ℂ :=
  ∑ n ∈ Icc 1 x.H0, ((Λ n * x.damping n : ℝ) : ℂ) * frequency n θ
/-- Smooth weight cutting a prime coordinate off between L₀ and L₁. -/
def primeWeight (x : Scale) (s : Savings) (t : ℝ) : ℝ :=
  Real.smoothTransition (t / x.L0 s - 1) * Real.smoothTransition (2 - 2 * t / x.L1 s)
/-- The prime-coordinate weight is nonnegative. -/
theorem primeWeight_nonneg (x : Scale) (s : Savings) (t : ℝ) : 0 ≤ primeWeight x s t :=
  mul_nonneg (Real.smoothTransition.nonneg _) (Real.smoothTransition.nonneg _)
/-- The prime-coordinate weight is bounded above by one. -/
theorem primeWeight_le_one (x : Scale) (s : Savings) (t : ℝ) : primeWeight x s t ≤ 1 := by
  unfold primeWeight
  exact (mul_le_mul_of_nonneg_right (Real.smoothTransition.le_one _)
    (Real.smoothTransition.nonneg _)).trans (by simpa using Real.smoothTransition.le_one _)
/-- Every coordinate with nonzero prime weight belongs to the cutoff interval. -/
theorem primeWeight_mem_support (x : Scale) (s : Savings) {t : ℝ} (ht : primeWeight x s t ≠ 0) :
    t ∈ Set.Icc (x.L0 s) (x.L1 s) := by
  have hX : 0 < x.X := by linarith [x.two_le]
  have hL : 0 < x.L0 s := Real.rpow_pos_of_pos hX _
  have hU : 0 < x.L1 s := Real.rpow_pos_of_pos hX _
  unfold primeWeight at ht
  have hlo : 0 < t / x.L0 s - 1 := lt_of_not_ge (fun h =>
    (mul_ne_zero_iff.mp ht).1 (Real.smoothTransition.zero_of_nonpos h))
  have hhi : 0 < 2 - 2 * t / x.L1 s := lt_of_not_ge (fun h =>
    (mul_ne_zero_iff.mp ht).2 (Real.smoothTransition.zero_of_nonpos h))
  refine ⟨?_, ?_⟩
  · simpa only [one_mul] using (le_div_iff₀ hL).mp (show 1 ≤ t / x.L0 s by linarith)
  · have h := (div_le_iff₀ hU).mp (show 2 * t / x.L1 s ≤ 2 by linarith)
    linarith
/-- An ordered tuple of four natural-number coordinates. -/
abbrev FourTuple := Fin 4 → ℕ
/-- Product of the four coordinates of a tuple. -/
def tupleProduct (p : FourTuple) : ℕ := ∏ i, p i
/-- Ordered prime quadruples with every coordinate up to the upper cutoff. -/
def primeTuples (x : Scale) (s : Savings) : Finset FourTuple :=
  Fintype.piFinset (fun _ : Fin 4 => (Icc 2 ⌊x.L1 s⌋₊).filter Nat.Prime)
/-- The signed, damped Fourier sum over four weighted prime coordinates. -/
def quarticPrimeSum (x : Scale) (s : Savings) (θ : Circle) : ℂ :=
  -(1 / 4 : ℂ) * ∑ p ∈ primeTuples x s,
    let n := tupleProduct p
    ((Real.log n * x.damping n * ∏ i, primeWeight x s (p i) : ℝ) : ℂ) * frequency n θ
/-- The finite quartic prime comparison is continuous on the circle. -/
theorem continuous_quarticPrimeSum (x : Scale) (s : Savings) : Continuous (quarticPrimeSum x s) :=
  continuous_const.mul (continuous_finsetSum _ (fun _ _ => continuous_const.mul (fourier _).continuous))
/-- The Möbius arithmetic function with real values. -/
def moebiusReal : ArithmeticFunction ℝ :=
  (ArithmeticFunction.moebius : ArithmeticFunction ℤ)
/-- Ordered integer quadruples in the prime-coordinate cutoff interval. -/
def integerTuples (x : Scale) (s : Savings) : Finset FourTuple :=
  Fintype.piFinset (fun _ : Fin 4 => Ioc ⌊x.L0 s⌋₊ ⌊x.L1 s⌋₊)
/-- The quartic integer comparison with a Möbius-weighted cofactor and product cutoff H₀. -/
def quarticIntegerSum (x : Scale) (s : Savings) (θ : Circle) : ℂ :=
  -(1 / 4 : ℂ) * ∑ b ∈ Icc 1 ⌊x.C0 s⌋₊,
    ∑ p ∈ (integerTuples x s).filter (fun p => b * tupleProduct p ≤ x.H0),
      let n := b * tupleProduct p
      ((((moebiusReal ^ 4) b) * Real.log n * x.damping n : ℝ) : ℂ) * frequency n θ

/-- Real part of the Laplace parameter is positive on the scales in use. -/
def laplaceZ (x : Scale) (β : ℝ) : ℂ :=
  (x.X⁻¹ : ℝ) - 2 * (Real.pi : ℂ) * Complex.I * (β : ℂ)
/-- Principal-character Gauss factor μ(q)/φ(q). -/
def gaussPrincipal (q : ℕ) : ℂ := ((↑(μ q) : ℤ) : ℂ) / (q.totient : ℂ)
/-- Principal major-arc reference for the damped von Mangoldt sum. -/
def mangoldtReference (x : Scale) (q : ℕ) (β : ℝ) : ℂ :=
  gaussPrincipal q / laplaceZ x β
/-- The Mangoldt reference is continuous in the real arc offset. -/
theorem continuous_mangoldtReference (x : Scale) (q : ℕ) : Continuous (mangoldtReference x q) := by
  have hX : 0 < x.X := by linarith [x.two_le]
  have hZ : Continuous (laplaceZ x) := by unfold laplaceZ; fun_prop
  apply continuous_const.div hZ
  intro β hβ
  have h := congrArg Complex.re hβ
  simp [laplaceZ, Complex.mul_re, Complex.mul_im, hX.ne'] at h

/-- Use the unique arc offset when the supplied arcs are disjoint and have radius less than one half. -/
def piecewiseReference (bound : ℕ) (radius : ℕ → ℝ) (ref : ℕ → ℝ → ℂ)
    (θ : Circle) : ℂ := by
  classical
  exact ∑ q ∈ Icc 1 bound, ∑ a ∈ reducedNumerators q,
    if h : ∃ β : ℝ, |β| ≤ radius q ∧ θ = arcPoint q a β
    then ref q (Classical.choose h) else 0
/-- Difference between a circle signal on the rational arc and its reference value. -/
def arcError (f : Circle → ℂ) (ref : ℕ → ℝ → ℂ) (q a : ℕ) (β : ℝ) : ℂ :=
  f (arcPoint q a β) - ref q β

end LeanGoldbach
