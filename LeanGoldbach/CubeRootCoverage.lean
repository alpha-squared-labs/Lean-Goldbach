/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootArcs
import LeanGoldbach.CubeRootDensity
import LeanGoldbach.GroupedCoverage

/-! From central squarefree mode coverage to the discrete signed coefficient in (DLV-E58). -/

noncomputable section

open Finset Finset.HasAntidiagonal MeasureTheory

namespace LeanGoldbach

/-- A signal with nonnegative weights on the common truncated frequency interval. -/
structure CubeRootFiniteExpansion (signal : ArcSignal) where
  weight : Scale → ℕ → ℝ
  nonneg : ∀ x n, 0 ≤ weight x n
  value_eq : ∀ (x : Scale) (α : Circle), signal.value x α =
    ∑ n ∈ Icc 1 x.H0, (weight x n : ℂ) * frequency n α

namespace CubeRootFiniteExpansion

variable {f g : ArcSignal}
/-- A finite expansion with the stated frequency support gives a valid sampling truncation. -/
theorem hasSamplingTruncation (e : CubeRootFiniteExpansion f) : f.HasSamplingTruncation :=
  f.hasSamplingTruncation_of_positiveSum (fun x => ⟨fun n => (e.weight x n : ℂ), e.value_eq x⟩)
/-- The expansion weight at n, extended by zero outside the finite frequency range. -/
def coeff (e : CubeRootFiniteExpansion f) (x : Scale) (n : ℕ) : ℝ :=
  if n ∈ Icc 1 x.H0 then e.weight x n else 0
/-- Every coefficient obtained from a nonnegative finite expansion is nonnegative. -/
theorem coeff_nonneg (e : CubeRootFiniteExpansion f) (x : Scale) (n : ℕ) : 0 ≤ e.coeff x n := by
  unfold coeff
  split_ifs
  · exact e.nonneg x n
  · exact le_rfl
/-- The zero-frequency coefficient of this positive-frequency expansion vanishes. -/
@[simp] theorem coeff_zero (e : CubeRootFiniteExpansion f) (x : Scale) : e.coeff x 0 = 0 := by
  simp [coeff]
/-- Add the weights of two finite expansions to expand the sum signal. -/
def add (e : CubeRootFiniteExpansion f) (e' : CubeRootFiniteExpansion g) :
    CubeRootFiniteExpansion (f.add g) where
  weight x n := e.weight x n + e'.weight x n
  nonneg x n := add_nonneg (e.nonneg x n) (e'.nonneg x n)
  value_eq x α := by
    rw [ArcSignal.add_value, e.value_eq, e'.value_eq]
    simp only [Complex.ofReal_add, add_mul, Finset.sum_add_distrib]
/-- The coefficient of the added expansion is the sum of the two coefficients. -/
@[simp] theorem coeff_add (e : CubeRootFiniteExpansion f) (e' : CubeRootFiniteExpansion g) (x : Scale) (n : ℕ) :
    (e.add e').coeff x n = e.coeff x n + e'.coeff x n := by
  unfold coeff add
  split_ifs <;> simp
/-- Sum the weights of finitely many expansions to obtain an expansion of their signal sum. -/
def finsetSum {ι : Type*} (s : Finset ι) {signals : ι → ArcSignal}
    (e : ∀ i, CubeRootFiniteExpansion (signals i)) : CubeRootFiniteExpansion (ArcSignal.finsetSum s signals) where
  weight x n := ∑ i ∈ s, (e i).weight x n
  nonneg x n := Finset.sum_nonneg (fun i _ => (e i).nonneg x n)
  value_eq x α := by
    change (∑ i ∈ s, (signals i).value x α) = _
    simp_rw [show ∀ i, (signals i).value x α = _ from fun i => (e i).value_eq x α]
    rw [Finset.sum_comm]
    push_cast
    simp_rw [Finset.sum_mul]
/-- Taking a coefficient commutes with the finite sum of expansions. -/
@[simp] theorem coeff_finsetSum {ι : Type*} (s : Finset ι) {signals : ι → ArcSignal}
    (e : ∀ i, CubeRootFiniteExpansion (signals i)) (x : Scale) (n : ℕ) :
    (finsetSum s e).coeff x n = ∑ i ∈ s, (e i).coeff x n := by
  unfold coeff finsetSum
  split_ifs <;> simp
/-- Recover the value of a signal by summing its zero-extended coefficients against the circle characters. -/
private theorem value_eq_tsum (e : CubeRootFiniteExpansion f) (x : Scale) (α : Circle) :
    f.value x α = ∑' n, (e.coeff x n : ℂ) * frequency n α := by
  rw [e.value_eq, tsum_eq_sum (s := Icc 1 x.H0) (fun n hn => by simp [coeff, hn])]
  exact Finset.sum_congr rfl (fun n hn => by simp [coeff, hn])
/-- The norms of the zero-extended coefficients form a summable sequence. -/
private theorem summable_norm_coeff (e : CubeRootFiniteExpansion f) (x : Scale) :
    Summable fun n => ‖(e.coeff x n : ℂ)‖ :=
  summable_of_hasFiniteSupport ((Icc 1 x.H0).finite_toSet.subset (fun n hn => by
    by_contra! h
    change n ∉ Icc 1 x.H0 at h
    exact hn (by simp [coeff, h])))
/-- The real Fourier coefficient at N of a product is the sum of the coefficient products over pairs adding to N. -/
theorem mul_coefficient_re (e : CubeRootFiniteExpansion f) (e' : CubeRootFiniteExpansion g)
    (x : Scale) (N : ℕ) :
    (coefficient (fun α => f.value x α * g.value x α) N).re =
      ∑ ab ∈ antidiagonal N, e.coeff x ab.1 * e'.coeff x ab.2 := by
  simp_rw [e.value_eq_tsum, e'.value_eq_tsum]
  rw [coefficient_mul_tsum_frequency _ _ (e.summable_norm_coeff x) (e'.summable_norm_coeff x), Complex.re_sum]
  simp only [← Complex.ofReal_mul, Complex.ofReal_re]
/-- The real Fourier coefficients of the square of a signal with nonnegative weights are nonnegative. -/
theorem square_coefficient_nonneg (e : CubeRootFiniteExpansion f) (x : Scale) (N : ℕ) :
    0 ≤ (coefficient (fun α => f.value x α ^ 2) N).re := by
  simp only [pow_two, e.mul_coefficient_re e]
  exact Finset.sum_nonneg fun ab _ => mul_nonneg (e.coeff_nonneg x ab.1) (e.coeff_nonneg x ab.2)

end CubeRootFiniteExpansion

/-- The six families of real coefficient weights for the paired comparison. -/
structure CubeRootDiscreteExpansion {ι κ : Type*} (m : CubeRootComparison ι κ) where
  positive : ∀ i, CubeRootFiniteExpansion (m.positive i)
  negative : ∀ j, CubeRootFiniteExpansion (m.negative j)
  positiveCompensation : ∀ i, CubeRootFiniteExpansion (m.positiveCompensation i)
  negativeCompensation : ∀ j, CubeRootFiniteExpansion (m.negativeCompensation j)
  positiveBoundary : CubeRootFiniteExpansion m.positiveBoundary
  negativeBoundary : CubeRootFiniteExpansion m.negativeBoundary

namespace CubeRootDiscreteExpansion

variable {ι κ : Type*} {m : CubeRootComparison ι κ}
/-- Expansion of the positive comparison sum, including its boundary component. -/
def positiveSum (e : CubeRootDiscreteExpansion m) : CubeRootFiniteExpansion m.positiveSum :=
  (CubeRootFiniteExpansion.finsetSum m.positiveModes e.positive).add e.positiveBoundary
/-- Expansion of the negative comparison sum, including its boundary component. -/
def negativeSum (e : CubeRootDiscreteExpansion m) : CubeRootFiniteExpansion m.negativeSum :=
  (CubeRootFiniteExpansion.finsetSum m.negativeModes e.negative).add e.negativeBoundary
/-- Finite expansion formed from the compensation terms of all positive modes. -/
def positiveCompensationSum (e : CubeRootDiscreteExpansion m) : CubeRootFiniteExpansion m.positiveCompensationSum :=
  CubeRootFiniteExpansion.finsetSum m.positiveModes e.positiveCompensation
/-- Finite expansion formed from the compensation terms of all negative modes. -/
def negativeCompensationSum (e : CubeRootDiscreteExpansion m) : CubeRootFiniteExpansion m.negativeCompensationSum :=
  CubeRootFiniteExpansion.finsetSum m.negativeModes e.negativeCompensation
/-- The signed comparison admits a sampling truncation from its two finite expansions. -/
theorem comparison_hasSamplingTruncation (e : CubeRootDiscreteExpansion m) : m.comparisonSignal.HasSamplingTruncation :=
  e.positiveSum.hasSamplingTruncation.sub e.negativeSum.hasSamplingTruncation
/-- The expansions furnish a sampling truncation for each factor of a selected cross term. -/
theorem cross_hasSamplingTruncation (e : CubeRootDiscreteExpansion m) (k : (ι × κ) ⊕ Bool) :
    (m.crossFactors k).1.HasSamplingTruncation ∧ (m.crossFactors k).2.HasSamplingTruncation := by
  rcases k with ⟨i, j⟩ | (⟨⟩ | ⟨⟩)
  · change (m.crossPair i j).1.HasSamplingTruncation ∧ (m.crossPair i j).2.HasSamplingTruncation
    unfold CubeRootComparison.crossPair
    split_ifs
    · exact ⟨(e.positiveCompensation i).hasSamplingTruncation, (e.negative j).hasSamplingTruncation⟩
    · exact ⟨(e.negativeCompensation j).hasSamplingTruncation, (e.positive i).hasSamplingTruncation⟩
  · exact ⟨e.positiveCompensationSum.hasSamplingTruncation, e.negativeBoundary.hasSamplingTruncation⟩
  · exact ⟨e.negativeCompensationSum.hasSamplingTruncation, e.positiveBoundary.hasSamplingTruncation⟩
/-- Read the positive coefficient as the sum over positive modes plus the boundary coefficient. -/
theorem positiveSum_coeff (e : CubeRootDiscreteExpansion m) (x : Scale) (n : ℕ) :
    e.positiveSum.coeff x n = (∑ i ∈ m.positiveModes, (e.positive i).coeff x n) + e.positiveBoundary.coeff x n :=
  (CubeRootFiniteExpansion.coeff_add (CubeRootFiniteExpansion.finsetSum m.positiveModes e.positive)
    e.positiveBoundary x n).trans
    (congrArg (fun t => t + e.positiveBoundary.coeff x n)
      (CubeRootFiniteExpansion.coeff_finsetSum m.positiveModes e.positive x n))
/-- Read the negative coefficient as the sum over negative modes plus the boundary coefficient. -/
theorem negativeSum_coeff (e : CubeRootDiscreteExpansion m) (x : Scale) (n : ℕ) :
    e.negativeSum.coeff x n = (∑ j ∈ m.negativeModes, (e.negative j).coeff x n) + e.negativeBoundary.coeff x n :=
  (CubeRootFiniteExpansion.coeff_add (CubeRootFiniteExpansion.finsetSum m.negativeModes e.negative)
    e.negativeBoundary x n).trans
    (congrArg (fun t => t + e.negativeBoundary.coeff x n)
      (CubeRootFiniteExpansion.coeff_finsetSum m.negativeModes e.negative x n))
/-- The coefficient of the positive compensation sum is the sum of its individual mode coefficients. -/
theorem positiveCompensationSum_coeff (e : CubeRootDiscreteExpansion m) (x : Scale) (n : ℕ) :
    e.positiveCompensationSum.coeff x n = ∑ i ∈ m.positiveModes, (e.positiveCompensation i).coeff x n :=
  CubeRootFiniteExpansion.coeff_finsetSum m.positiveModes e.positiveCompensation x n
/-- The coefficient of the negative compensation sum is the sum of its individual mode coefficients. -/
theorem negativeCompensationSum_coeff (e : CubeRootDiscreteExpansion m) (x : Scale) (n : ℕ) :
    e.negativeCompensationSum.coeff x n = ∑ j ∈ m.negativeModes, (e.negativeCompensation j).coeff x n :=
  CubeRootFiniteExpansion.coeff_finsetSum m.negativeModes e.negativeCompensation x n

/-- The projected cross weights, with positive modes at the first addend. -/
def crossWeight (e : CubeRootDiscreteExpansion m) (x : Scale) (a b : ℕ) : ℝ :=
  cubeRootPairedCompensation m.positiveModes m.negativeModes m.positiveDensityBound
    m.positiveCompensationDensityBound m.negativeDensityBound m.negativeCompensationDensityBound
    (fun i => (e.positive i).coeff x a) (fun i => (e.positiveCompensation i).coeff x a)
    (fun j => (e.negative j).coeff x b) (fun j => (e.negativeCompensation j).coeff x b) +
  e.positiveCompensationSum.coeff x a * e.negativeBoundary.coeff x b +
  e.positiveBoundary.coeff x a * e.negativeCompensationSum.coeff x b
/-- The selected cross weight of a pair of integer arguments is nonnegative. -/
theorem crossWeight_nonneg (e : CubeRootDiscreteExpansion m) (x : Scale) (a b : ℕ) :
    0 ≤ e.crossWeight x a b := by
  unfold crossWeight cubeRootPairedCompensation
  refine add_nonneg (add_nonneg (Finset.sum_nonneg (fun i _ => Finset.sum_nonneg (fun j _ => ?_)))
    (mul_nonneg (e.positiveCompensationSum.coeff_nonneg x a) (e.negativeBoundary.coeff_nonneg x b)))
    (mul_nonneg (e.positiveBoundary.coeff_nonneg x a) (e.negativeCompensationSum.coeff_nonneg x b))
  unfold cubeRootModePairProduct
  split_ifs
  · exact mul_nonneg ((e.positiveCompensation i).coeff_nonneg x a) ((e.negative j).coeff_nonneg x b)
  · exact mul_nonneg ((e.positive i).coeff_nonneg x a) ((e.negativeCompensation j).coeff_nonneg x b)

/-- Central mode domination. The total positive compensation also covers the positive boundary. -/
def CentralCover (e : CubeRootDiscreteExpansion m) (x : Scale) (n : ℕ) : Prop :=
  (∀ i ∈ m.positiveModes, (e.positive i).coeff x n ≤ (e.positiveCompensation i).coeff x n) ∧
  (∀ j ∈ m.negativeModes, (e.negative j).coeff x n ≤ (e.negativeCompensation j).coeff x n) ∧
  e.positiveSum.coeff x n ≤ e.positiveCompensationSum.coeff x n
/-- Under the coverage hypotheses the selected cross weight dominates the raw positive–negative coefficient product. -/
theorem crossWeight_covers (e : CubeRootDiscreteExpansion m) (x : Scale) {a b : ℕ}
    (ha : e.CentralCover x a) (hb : e.CentralCover x b) :
    e.positiveSum.coeff x a * e.negativeSum.coeff x b ≤ e.crossWeight x a b := by
  have hReg := cubeRootPairedCompensation_covers (positiveModes := m.positiveModes)
    (negativeModes := m.negativeModes) m.positiveDensityBound m.positiveCompensationDensityBound
    m.negativeDensityBound m.negativeCompensationDensityBound
    (fun i hi => ⟨(e.positive i).coeff_nonneg x a, ha.1 i hi⟩)
    (fun j hj => ⟨(e.negative j).coeff_nonneg x b, hb.2.1 j hj⟩)
  have hRight := mul_le_mul_of_nonneg_right ha.2.2 (e.negativeBoundary.coeff_nonneg x b)
  have hNeg : (∑ j ∈ m.negativeModes, (e.negative j).coeff x b) ≤ e.negativeCompensationSum.coeff x b := by
    rw [e.negativeCompensationSum_coeff]
    exact Finset.sum_le_sum hb.2.1
  have hLeft := mul_le_mul_of_nonneg_left hNeg (e.positiveBoundary.coeff_nonneg x a)
  calc
    _ = (∑ i ∈ m.positiveModes, (e.positive i).coeff x a) * (∑ j ∈ m.negativeModes, (e.negative j).coeff x b) +
        e.positiveSum.coeff x a * e.negativeBoundary.coeff x b +
        e.positiveBoundary.coeff x a * (∑ j ∈ m.negativeModes, (e.negative j).coeff x b) := by
      rw [e.positiveSum_coeff, e.negativeSum_coeff]
      ring
    _ ≤ _ := add_le_add (add_le_add hReg hRight) hLeft
/-- Taking a circle Fourier coefficient commutes with a finite sum of continuous signals. -/
private theorem coefficient_finsetSum_of_continuous {ν : Type*} (s : Finset ν)
    (signals : ν → Circle → ℂ) (N : ℕ) (h : ∀ i ∈ s, Continuous (signals i)) :
    coefficient (fun α => ∑ i ∈ s, signals i α) N = ∑ i ∈ s, coefficient (signals i) N := by
  unfold coefficient
  simp_rw [Finset.sum_mul]
  exact integral_finsetSum s fun i hi =>
    ((h i hi).mul (fourier (-(N : ℤ))).continuous).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)

/-- The selected sign cross term has the ordinary additive convolution of the mode weights. -/
theorem crossTerm_coefficient_re (e : CubeRootDiscreteExpansion m) (x : Scale) (N : ℕ) :
    (coefficient (m.crossTerm x) N).re = ∑ ab ∈ antidiagonal N, e.crossWeight x ab.1 ab.2 := by
  let modePair (i : ι) (j : κ) (α : Circle) := (m.crossPair i j).1.value x α * (m.crossPair i j).2.value x α
  let modeWeight (i : ι) (j : κ) (ab : ℕ × ℕ) :=
    cubeRootModePairProduct (m.positiveDensityBound i) (m.positiveCompensationDensityBound i)
      (m.negativeDensityBound j) (m.negativeCompensationDensityBound j)
      ((e.positive i).coeff x ab.1) ((e.positiveCompensation i).coeff x ab.1)
      ((e.negative j).coeff x ab.2) ((e.negativeCompensation j).coeff x ab.2)
  have hPair (i : ι) (j : κ) :
      (coefficient (modePair i j) N).re = ∑ ab ∈ antidiagonal N, modeWeight i j ab := by
    unfold modePair modeWeight CubeRootComparison.crossPair cubeRootModePairProduct
    split_ifs
    · exact (e.positiveCompensation i).mul_coefficient_re (e.negative j) x N
    · rw [show (fun α => (m.negativeCompensation j).value x α * (m.positive i).value x α) =
          (fun α => (m.positive i).value x α * (m.negativeCompensation j).value x α)
        from funext (fun α => mul_comm _ _)]
      exact (e.positive i).mul_coefficient_re (e.negativeCompensation j) x N
  have hModeCont (i : ι) (j : κ) : Continuous (modePair i j) :=
    ((m.crossPair i j).1.continuous_value x).mul ((m.crossPair i j).2.continuous_value x)
  let interiors (α : Circle) := ∑ i ∈ m.positiveModes, ∑ j ∈ m.negativeModes, modePair i j α
  let left (α : Circle) := m.positiveCompensationSum.value x α * m.negativeBoundary.value x α
  let right (α : Circle) := m.positiveBoundary.value x α * m.negativeCompensationSum.value x α
  have hInt {f : Circle → ℂ} (hf : Continuous f) : Integrable f circleMeasure :=
    hf.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hInteriors : Continuous interiors := continuous_finsetSum _ (fun i _ =>
    continuous_finsetSum _ (fun j _ => hModeCont i j))
  have hLeft : Continuous left :=
    (m.positiveCompensationSum.continuous_value x).mul (m.negativeBoundary.continuous_value x)
  have hRight : Continuous right :=
    (m.positiveBoundary.continuous_value x).mul (m.negativeCompensationSum.continuous_value x)
  have hInteriorsCoeff : (coefficient interiors N).re =
      ∑ ab ∈ antidiagonal N, ∑ i ∈ m.positiveModes, ∑ j ∈ m.negativeModes, modeWeight i j ab := by
    calc
      _ = ∑ i ∈ m.positiveModes, ∑ j ∈ m.negativeModes, ∑ ab ∈ antidiagonal N, modeWeight i j ab := by
        unfold interiors
        rw [coefficient_finsetSum_of_continuous _ _ N
          (fun i _ => continuous_finsetSum _ (fun j _ => hModeCont i j)), Complex.re_sum]
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [coefficient_finsetSum_of_continuous _ _ N (fun j _ => hModeCont i j), Complex.re_sum]
        exact Finset.sum_congr rfl (fun j _ => hPair i j)
      _ = ∑ i ∈ m.positiveModes, ∑ ab ∈ antidiagonal N, ∑ j ∈ m.negativeModes, modeWeight i j ab :=
        Finset.sum_congr rfl (fun i _ => Finset.sum_comm)
      _ = _ := Finset.sum_comm
  have hEq : m.crossTerm x = fun α => interiors α + left α + right α :=
    funext (m.crossTerm_eq_sum x)
  have hFirst : Integrable (fun α => interiors α + left α) circleMeasure := (hInt hInteriors).add (hInt hLeft)
  rw [hEq, coefficient_add_of_integrable hFirst (hInt hRight),
    coefficient_add_of_integrable (hInt hInteriors) (hInt hLeft)]
  simp only [Complex.add_re, hInteriorsCoeff]
  unfold left right
  rw [e.positiveCompensationSum.mul_coefficient_re e.negativeBoundary,
    e.positiveBoundary.mul_coefficient_re e.negativeCompensationSum,
    ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  rfl

/-- The direct coefficient bounds, support, and central domination imply the
lower bound for the adjustment coefficient in `CubeRootDiscreteCoverage`. -/
theorem eventually_adjustment_coefficient_lower (e : CubeRootDiscreteExpansion m)
    {z C Y : ℝ} (hz : 0 < z) (hC : 0 ≤ C) (hY : 2 ≤ Y)
    (hBound : ∀ (x : Scale) (n : ℕ), Y ≤ x.X → (n : ℝ) ≤ 2 * x.X →
      e.positiveSum.coeff x n ≤ C * x.log ∧ e.negativeSum.coeff x n ≤ C * x.log)
    (hPrime : ∀ (x : Scale) (n : ℕ), Y ≤ x.X → (n : ℝ) ≤ 2 * x.X →
      (0 < e.positiveSum.coeff x n ∨ 0 < e.negativeSum.coeff x n) →
      ∀ q : ℕ, q.Prime → q ∣ n → x.X ^ z < (q : ℝ))
    (hCover : ∀ (x : Scale) (n : ℕ), Y ≤ x.X → x.X / x.log ^ 8 ≤ (n : ℝ) →
      (n : ℝ) ≤ 2 * x.X → Squarefree n → e.CentralCover x n) :
    ∀ ε : ℝ, 0 < ε → ∃ X₀ : ℝ, 2 ≤ X₀ ∧ ∀ (x : Scale) (N : ℕ), X₀ ≤ x.X →
      x.X < (N : ℝ) → (N : ℝ) ≤ 2 * x.X → Even N →
      -ε * x.X ≤ (coefficient (fun α => m.comparisonSignal.value x α ^ 2 + 2 * m.crossTerm x α) N).re := by
  classical
  intro ε hε
  obtain ⟨Z, _, hBudget⟩ := eventually_groupedCoverageBudget_le (C := C) hz (half_pos hε)
  refine ⟨max Y Z, hY.trans (le_max_left _ _), ?_⟩
  intro x N hx _ hN _
  have hxY := (le_max_left Y Z).trans hx
  obtain ⟨hCut, hBudget'⟩ := hBudget x ((le_max_right Y Z).trans hx)
  have hxPos : 0 < x.X := by linarith only [x.two_le]
  have hLog : 0 ≤ x.log := Real.log_nonneg (by linarith only [x.two_le])
  let badAddends := groupedBadAddends N (groupedSmallAddendCutoff x) ⌈x.X ^ z⌉₊
  let badPairs := groupedBadAddendPairs N (groupedSmallAddendCutoff x) ⌈x.X ^ z⌉₊
  let U (n : ℕ) := e.positiveSum.coeff x n
  let S (n : ℕ) := e.negativeSum.coeff x n
  have hBoundWeight (n : ℕ) (hn : n ≤ N) : U n ≤ C * x.log ∧ S n ≤ C * x.log :=
    hBound x n hxY ((Nat.cast_le.mpr hn).trans hN)
  have hGood (n : ℕ) (hn : n ≤ N) (hnBad : n ∉ badAddends) (hnPos : 0 < U n ∨ 0 < S n) :
      e.CentralCover x n := by
    have hn₀ : 0 < n := by
      by_contra! hn₀
      obtain rfl : n = 0 := by omega
      simp [U, S] at hnPos
    have hnN := mem_Icc.mpr ⟨hn₀, hn⟩
    have hWindow : x.X / x.log ^ 8 ≤ (n : ℝ) := by
      by_contra! hSmall
      exact hnBad (mem_groupedBadAddends_iff.mpr ⟨hnN, Or.inl (Nat.le_floor hSmall.le)⟩)
    have hnX := (Nat.cast_le.mpr hn).trans hN
    have hSquarefree : Squarefree n := by
      by_contra hs
      rw [Nat.squarefree_iff_prime_squarefree] at hs
      push Not at hs
      obtain ⟨q, hq, hqdiv⟩ := hs
      have hqLarge := hPrime x n hxY hnX hnPos q hq ((dvd_mul_right q q).trans hqdiv)
      exact hnBad (mem_groupedBadAddends_iff.mpr ⟨hnN, Or.inr
        ⟨q, Nat.ceil_le.mpr hqLarge.le, by simpa only [pow_two] using hqdiv⟩⟩)
    exact hCover x n hxY hWindow hnX hSquarefree
  have hTerm (ab : ℕ × ℕ) (hab : ab ∈ antidiagonal N) :
      U ab.1 * S ab.2 - e.crossWeight x ab.1 ab.2 ≤ if ab ∈ badPairs then (C * x.log) ^ 2 else 0 := by
    have hsum := mem_antidiagonal.mp hab
    have ha : ab.1 ≤ N := by omega
    have hb : ab.2 ≤ N := by omega
    have hu₀ : 0 ≤ U ab.1 := e.positiveSum.coeff_nonneg x ab.1
    have hs₀ : 0 ≤ S ab.2 := e.negativeSum.coeff_nonneg x ab.2
    have hCross₀ := e.crossWeight_nonneg x ab.1 ab.2
    by_cases hBad : ab ∈ badPairs
    · rw [ite_eq_left hBad, pow_two]
      exact (sub_le_self _ hCross₀).trans (mul_le_mul (hBoundWeight ab.1 ha).1
        (hBoundWeight ab.2 hb).2 hs₀ (mul_nonneg hC hLog))
    · rw [ite_eq_right hBad, sub_nonpos]
      by_cases hPos : 0 < U ab.1 * S ab.2
      · have hA : ab.1 ∉ badAddends := fun h => hBad (mem_filter.mpr ⟨hab, Or.inl h⟩)
        have hB : ab.2 ∉ badAddends := fun h => hBad (mem_filter.mpr ⟨hab, Or.inr h⟩)
        exact e.crossWeight_covers x (hGood ab.1 ha hA (Or.inl (pos_of_mul_pos_left hPos hs₀)))
          (hGood ab.2 hb hB (Or.inr (pos_of_mul_pos_right hPos hu₀)))
      · exact (le_of_not_gt hPos).trans hCross₀
  have hTail : (badPairs.card : ℝ) * (C * x.log) ^ 2 ≤ (ε / 2) * x.X := by
    have hFloor : (groupedSmallAddendCutoff x : ℝ) ≤ x.X / x.log ^ 8 := Nat.floor_le (by positivity)
    have hCard := card_groupedBadAddendPairs_le (small := groupedSmallAddendCutoff x) hxPos hCut hN
    have hCard' : (badPairs.card : ℝ) ≤ 2 * (x.X / x.log ^ 8 + 4 * x.X ^ (1 - z)) :=
      hCard.trans (mul_le_mul_of_nonneg_left (add_le_add hFloor le_rfl) (by norm_num))
    exact (mul_le_mul_of_nonneg_right hCard' (sq_nonneg _)).trans hBudget'
  have hDifference : (coefficient (fun α => m.positiveSum.value x α * m.negativeSum.value x α) N).re -
      (coefficient (m.crossTerm x) N).re ≤ (ε / 2) * x.X := by
    rw [e.positiveSum.mul_coefficient_re e.negativeSum, e.crossTerm_coefficient_re, ← Finset.sum_sub_distrib]
    calc
      _ ≤ ∑ ab ∈ antidiagonal N, if ab ∈ badPairs then (C * x.log) ^ 2 else 0 := Finset.sum_le_sum hTerm
      _ ≤ (badPairs.card : ℝ) * (C * x.log) ^ 2 := by
        rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul]
        exact mul_le_mul_of_nonneg_right
          (Nat.cast_le.mpr (Finset.card_le_card (fun ab hab => (mem_filter.mp hab).2))) (sq_nonneg _)
      _ ≤ _ := hTail
  have hSigned := m.signedSquare_coefficient_le x N (e.positiveSum.square_coefficient_nonneg x N)
    (e.negativeSum.square_coefficient_nonneg x N)
  let adj (α : Circle) := m.comparisonSignal.value x α ^ 2 + 2 * m.crossTerm x α
  have hAdj : Continuous adj := ((m.comparisonSignal.continuous_value x).pow 2).add
    (continuous_const.mul (m.continuous_crossTerm x))
  have hInt {f : Circle → ℂ} (hf : Continuous f) : Integrable f circleMeasure :=
    hf.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hF : Integrable (fun α => smoothedMangoldt x α ^ 2) circleMeasure :=
    hInt ((continuous_smoothedMangoldt x).pow 2)
  have hEq : m.signedSquare x = fun α => smoothedMangoldt x α ^ 2 - adj α := rfl
  rw [hEq, coefficient_sub_of_integrable hF (hInt hAdj), Complex.sub_re] at hSigned
  change -ε * x.X ≤ (coefficient adj N).re
  linarith only [hSigned, hDifference]

end CubeRootDiscreteExpansion

end LeanGoldbach
