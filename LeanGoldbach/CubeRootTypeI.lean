/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootMoments
import LeanGoldbach.QuarticComparison

/-! Type I boxes on the actual two-height samples of (DLV-E48). -/

noncomputable section

open Finset

namespace LeanGoldbach
/-- Outer summation limit, outer coefficients, inner interval endpoints and inner weights for a Type I sum. -/
structure CubeRootTypeIBox where
  M : ℕ
  outerCoefficient : ℕ → ℂ
  lo : ℕ → ℕ
  hi : ℕ → ℕ
  weight : ℕ → ℕ → ℂ
/-- Damped exponential sum over the outer coefficient and its prescribed inner interval. -/
def CubeRootTypeIBox.value (b : CubeRootTypeIBox) (x : Scale) (θ : Circle) : ℂ :=
  ∑ m ∈ Icc 1 b.M, b.outerCoefficient m *
    ∑ j ∈ Ioc (b.lo m) (b.hi m),
      b.weight m j * (x.damping (m * j : ℕ) : ℂ) * frequency (↑(m * j : ℕ)) θ
/-- Bounds on the outer coefficients and the inner weights' endpoint size and total variation. -/
def CubeRootTypeIBox.WeightsBounded (b : CubeRootTypeIBox) (x : Scale) (B : ℕ) (η : ℝ) : Prop :=
  ∀ m ∈ Icc 1 b.M, ‖b.outerCoefficient m‖ ≤ x.X ^ η ∧
    ‖b.weight m (b.hi m)‖ +
      (∑ j ∈ Ico 1 (b.hi m), ‖b.weight m (j + 1) - b.weight m j‖) ≤ x.log ^ B
/-- Identifies evaluation at a real phase with the sum of the Type I inner sums. -/
theorem CubeRootTypeIBox.value_coe (b : CubeRootTypeIBox) (x : Scale) (α : ℝ) :
    b.value x (α : Circle) =
      ∑ m ∈ Icc 1 b.M, b.outerCoefficient m * typeIInnerSum x α m (b.lo m) (b.hi m) (b.weight m) := by
  have hFrequency (n : ℕ) : frequency (n : ℤ) (α : Circle) = e (α * n) := by
    simp only [frequency, fourier_coe_apply, Complex.ofReal_one, div_one, e]
    congr 1
    push_cast
    ring
  simp only [CubeRootTypeIBox.value, typeIInnerSum, hFrequency]

namespace DualHeightSamples

variable {x : Scale} {p : DualHeightParameters} {ι : Type*}
/-- The denominator, short length and reciprocal-denominator costs together save half the margin against the sample height. -/
private theorem typeI_budget_le (S : DualHeightSamples x p ι) {γ η A : ℝ}
    (hA : 0 ≤ A) (hη : η ≤ p.sigma / 8) (hConstant : 2 * A ≤ x.X ^ (p.sigma / 8))
    (hBlock : S.inDenominatorBlock γ) (hCard : S.layer.sampleCutoff x ≤ (S.indices.card : ℝ))
    (hSamples : DualHeightSampleBound S η A) {M : ℕ}
    (hM : (M : ℝ) ≤ x.X ^ (3 / 4 - p.delta / 2 - p.sigma / 2)) {i : ι} (hi : i ∈ S.indices) :
    x.X / (S.denominator i : ℝ) + M + S.denominator i ≤
      3 * x.X ^ (3 / 4 - S.layer.a / 2 - p.sigma / 2) := by
  let r := 3 / 4 - S.layer.a / 2 - p.sigma / 2
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hX : 0 < x.X := zero_lt_one.trans_le hX₁
  have hγ := S.denominatorSaving_le hA hConstant hBlock hSamples.1 hCard
  have hExponent := S.layer.typeI_exponent_le
    (show γ ≤ p.delta - max S.layer.a S.layer.b + (η + p.sigma / 8) by linarith only [hγ])
  have hqLower := (hBlock i hi).1
  have hqUpper : (S.denominator i : ℝ) ≤ x.D := Nat.cast_le.mpr (mem_Icc.mp (S.dirichlet i hi).1).2
  have hDiv : x.X / (S.denominator i : ℝ) ≤ x.X ^ r := calc
    _ ≤ x.X / x.X ^ (1 / 2 - γ) :=
      div_le_div_of_nonneg_left hX.le (Real.rpow_pos_of_pos hX _) hqLower
    _ = x.X ^ (1 : ℝ) / x.X ^ (1 / 2 - γ) := by rw [Real.rpow_one]
    _ = x.X ^ (1 / 2 + γ) := by rw [← Real.rpow_sub hX]; congr 1; ring
    _ ≤ _ := Real.rpow_le_rpow_of_exponent_le hX₁ (by
      dsimp only [r]
      linarith only [hExponent, hη, p.delta_lt, p.sigma_pos, p.sigma_gap])
  have hM' : (M : ℝ) ≤ x.X ^ r := hM.trans (Real.rpow_le_rpow_of_exponent_le hX₁
    (by dsimp only [r]; linarith only [S.layer.a_le_delta]))
  have hq' : (S.denominator i : ℝ) ≤ x.X ^ r := calc
    _ ≤ Real.sqrt x.X := hqUpper.trans x.D_le_sqrt
    _ = x.X ^ (1 / 2 : ℝ) := Real.sqrt_eq_rpow _
    _ ≤ _ := Real.rpow_le_rpow_of_exponent_le hX₁ (by
      dsimp only [r]
      linarith only [S.layer.a_le_delta, p.delta_lt, p.sigma_pos, p.sigma_gap])
  change _ ≤ 3 * x.X ^ r
  linarith only [hDiv, hM', hq']

end DualHeightSamples

/-- A long free coordinate in a Type I box saves a fixed power of the scale at
every sample in a denominator block meeting the simultaneous sample cutoff. -/
theorem hasCubeRootTypeIBoxBound (p : DualHeightParameters) (B : ℕ) :
    ∃ η₀ C : ℝ, 0 < η₀ ∧ 0 < C ∧ ∀ (η A : ℝ), η ≤ η₀ → 0 < A →
      ∃ X₀ : ℝ, 2 ≤ X₀ ∧ ∀ (x : Scale) {ι : Type} (S : DualHeightSamples x p ι) (γ : ℝ),
        X₀ ≤ x.X → S.inDenominatorBlock γ → S.layer.sampleCutoff x ≤ (S.indices.card : ℝ) →
        DualHeightSampleBound S η A → ∀ (b : CubeRootTypeIBox),
          (b.M : ℝ) ≤ x.X ^ (3 / 4 - p.delta / 2 - p.sigma / 2) → b.WeightsBounded x B η →
          ∀ i ∈ S.indices, ‖b.value x (S.point i)‖ ≤
            C * x.dualHeight S.layer.a * x.X ^ (-(3 * p.sigma / 8)) := by
  have hσ : 0 < p.sigma / 8 := div_pos p.sigma_pos (by norm_num)
  obtain ⟨ζ, D, hζ, hD, hTypeI⟩ := smoothedTypeI_bound B (p.sigma / 8) hσ
  refine ⟨min ζ (p.sigma / 8), 3 * D, lt_min hζ hσ, by positivity, ?_⟩
  intro η A hη hA
  obtain ⟨Y, hY⟩ := Filter.eventually_atTop.mp ((tendsto_rpow_atTop hσ).eventually_ge_atTop (2 * A))
  refine ⟨max 2 (max Y (Real.exp 1)), le_max_left _ _, ?_⟩
  intro x ι S γ hx hBlock hCard hSamples b hM hw i hi
  let q := S.denominator i
  let a := S.numerator i
  let α := (a : ℝ) / q + S.offset i
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hX : 0 < x.X := zero_lt_one.trans_le hX₁
  have hxY := (le_max_left Y (Real.exp 1)).trans ((le_max_right _ _).trans hx)
  have hxExp := (le_max_right Y (Real.exp 1)).trans ((le_max_right _ _).trans hx)
  have hLog : 1 ≤ x.log := by
    unfold Scale.log
    simpa only [Real.log_exp] using Real.log_le_log (Real.exp_pos 1) (by linarith : Real.exp 1 ≤ 2 * x.X)
  have hMH : b.M ≤ x.H0 := by
    apply Nat.le_floor
    calc
      _ ≤ x.X ^ (3 / 4 - p.delta / 2 - p.sigma / 2) := hM
      _ ≤ x.X ^ (1 : ℝ) :=
        Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith only [p.delta_ge, p.sigma_pos])
      _ = x.X := Real.rpow_one _
      _ ≤ _ := le_mul_of_one_le_right hX.le (one_le_pow₀ hLog)
  obtain ⟨hq, ha, hOffset, hPoint⟩ := S.dirichlet i hi
  obtain ⟨hq₁, hqD⟩ := mem_Icc.mp hq
  have hq₀ : (0 : ℝ) < q := Nat.cast_pos.mpr hq₁
  have hCoprime : Int.gcd (a : ℤ) (q : ℤ) = 1 := by
    rw [Int.gcd_natCast_natCast]
    exact (mem_filter.mp ha).2.gcd_eq_one
  have hRadius : x.dirichletRadius q ≤ 1 / (q : ℝ) ^ 2 := by
    unfold Scale.dirichletRadius
    apply one_div_le_one_div_of_le (sq_pos_of_pos hq₀)
    rw [pow_two]
    exact mul_le_mul_of_nonneg_left (Nat.cast_le.mpr hqD) hq₀.le
  have hα : |α - ((a : ℤ) : ℝ) / q| ≤ 1 / (q : ℝ) ^ 2 := by
    dsimp only [α]
    rw [Int.cast_natCast, add_sub_cancel_left]
    exact hOffset.trans hRadius
  have hLift : S.point i = (α : Circle) := by
    simpa only [α, a, q, arcPoint, rationalPoint, AddCircle.coe_add] using hPoint
  have hWeights (m : ℕ) (hm : m ∈ Icc 1 b.M) :
      ‖b.outerCoefficient m‖ ≤ x.X ^ ζ ∧
        ‖b.weight m (b.hi m)‖ + (∑ j ∈ Ico 1 (b.hi m), ‖b.weight m (j + 1) - b.weight m j‖) ≤ x.log ^ B :=
    ⟨(hw m hm).1.trans (Real.rpow_le_rpow_of_exponent_le hX₁ (hη.trans (min_le_left _ _))), (hw m hm).2⟩
  rw [hLift, CubeRootTypeIBox.value_coe]
  calc
    _ ≤ D * x.X ^ (p.sigma / 8) * (x.X / q + b.M + q) :=
      hTypeI x α a q b.M b.outerCoefficient b.lo b.hi b.weight hq₁ hqD hMH hCoprime hα hWeights
    _ ≤ D * x.X ^ (p.sigma / 8) * (3 * x.X ^ (3 / 4 - S.layer.a / 2 - p.sigma / 2)) :=
      mul_le_mul_of_nonneg_left (S.typeI_budget_le hA.le (hη.trans (min_le_right _ _)) (hY x.X hxY)
        hBlock hCard hSamples hM hi) (by positivity)
    _ = _ := by
      unfold Scale.dualHeight
      have hPower : x.X ^ (p.sigma / 8) * x.X ^ (3 / 4 - S.layer.a / 2 - p.sigma / 2) =
          x.X ^ (3 / 4 - S.layer.a / 2) * x.X ^ (-(3 * p.sigma / 8)) := by
        rw [← Real.rpow_add hX, ← Real.rpow_add hX]
        congr 1
        ring
      linear_combination 3 * D * hPower

/-- The total amplitude of a finite Type I expansion costs at most one eighth
of the margin in the pointwise estimate. -/
theorem hasCubeRootTypeIFinsetBound (p : DualHeightParameters) (B : ℕ) :
    ∃ η₀ C : ℝ, 0 < η₀ ∧ 0 < C ∧ ∀ (η A : ℝ), η ≤ η₀ → 0 < A →
      ∃ X₀ : ℝ, 2 ≤ X₀ ∧ ∀ (x : Scale) {ι κ : Type} (S : DualHeightSamples x p ι) (γ : ℝ),
        X₀ ≤ x.X → S.inDenominatorBlock γ → S.layer.sampleCutoff x ≤ (S.indices.card : ℝ) →
        DualHeightSampleBound S η A → ∀ (I : Finset κ) (b : κ → CubeRootTypeIBox) (amplitude : κ → ι → ℂ),
          (∀ k ∈ I, ((b k).M : ℝ) ≤ x.X ^ (3 / 4 - p.delta / 2 - p.sigma / 2) ∧
            (b k).WeightsBounded x B η) →
          (∀ i ∈ S.indices, (∑ k ∈ I, ‖amplitude k i‖) ≤ x.X ^ (p.sigma / 8)) →
          ∀ i ∈ S.indices, ‖∑ k ∈ I, amplitude k i * (b k).value x (S.point i)‖ ≤
            C * x.dualHeight S.layer.a * x.X ^ (-(p.sigma / 4)) := by
  obtain ⟨η₀, C, hη₀, hC, hBox⟩ := hasCubeRootTypeIBoxBound p B
  refine ⟨η₀, C, hη₀, hC, fun η A hη hA => ?_⟩
  obtain ⟨X₀, hX₀, hBound⟩ := hBox η A hη hA
  refine ⟨X₀, hX₀, ?_⟩
  intro x ι κ S γ hx hBlock hCard hSamples I b amplitude hLength hAmplitude i hi
  have hX : 0 < x.X := by linarith [x.two_le]
  let K := C * x.dualHeight S.layer.a * x.X ^ (-(3 * p.sigma / 8))
  have hK : 0 ≤ K := mul_nonneg (mul_nonneg hC.le (x.dualHeight_pos _).le) (Real.rpow_nonneg hX.le _)
  calc
    _ ≤ ∑ k ∈ I, ‖amplitude k i‖ * K := (norm_sum_le _ _).trans (Finset.sum_le_sum fun k hk => by
      rw [norm_mul]
      exact mul_le_mul_of_nonneg_left
        (hBound x S γ hx hBlock hCard hSamples (b k) (hLength k hk).1 (hLength k hk).2 i hi) (norm_nonneg _))
    _ = (∑ k ∈ I, ‖amplitude k i‖) * K := (Finset.sum_mul _ _ _).symm
    _ ≤ x.X ^ (p.sigma / 8) * K := mul_le_mul_of_nonneg_right (hAmplitude i hi) hK
    _ = _ := by
      dsimp only [K]
      rw [mul_comm (x.X ^ (p.sigma / 8)), mul_assoc, ← Real.rpow_add hX]
      congr 2
      ring

/-- A Type I expansion and an average bound on the remaining first factor are
enough to exclude a full simultaneous large-value block. -/
theorem hasDualHeightExclusion_of_typeIExpansion (p : DualHeightParameters) (B : ℕ) (f g : ArcSignal)
    (hExpand : ∀ (η A : ℝ), 0 < η → 0 < A →
      ∃ Y : ℝ, 2 ≤ Y ∧ ∀ (x : Scale) {ι : Type} (S : DualHeightSamples x p ι) (γ : ℝ),
        Y ≤ x.X → S.inDenominatorBlock γ → S.largeAtSamples (f.value x) (g.value x) →
        S.layer.sampleCutoff x ≤ (S.indices.card : ℝ) → DualHeightSampleBound S η A →
        ∃ (I : Finset ℕ) (b : ℕ → CubeRootTypeIBox) (amplitude : ℕ → ι → ℂ),
          (∀ k ∈ I, ((b k).M : ℝ) ≤ x.X ^ (3 / 4 - p.delta / 2 - p.sigma / 2) ∧
            (b k).WeightsBounded x B η) ∧
          (∀ i ∈ S.indices, (∑ k ∈ I, ‖amplitude k i‖) ≤ x.X ^ (p.sigma / 8)) ∧
          (∑ i ∈ S.indices, ‖f.value x (S.point i) -
            ∑ k ∈ I, amplitude k i * (b k).value x (S.point i)‖) ≤
              (S.indices.card : ℝ) * (x.dualHeight S.layer.a / 4)) :
    HasDualHeightExclusion p f g := by
  obtain ⟨η, C, hη, _, hTypeI⟩ := hasCubeRootTypeIFinsetBound p B
  refine ⟨η, hη, fun A hA => ?_⟩
  obtain ⟨X₀, hX₀, hBox⟩ := hTypeI η A le_rfl hA
  obtain ⟨Y, _, hExpansion⟩ := hExpand η A hη hA
  have hs : 0 < p.sigma / 4 := div_pos p.sigma_pos (by norm_num)
  have hSmall : ∀ᶠ X : ℝ in Filter.atTop, C * X ^ (-(p.sigma / 4)) < 1 / 8 :=
    ((tendsto_rpow_neg_atTop hs).const_mul C).eventually_lt_const (by norm_num)
  obtain ⟨Z, hZ⟩ := Filter.eventually_atTop.mp hSmall
  refine ⟨max X₀ (max Y Z), hX₀.trans (le_max_left _ _), ?_⟩
  intro x ι S γ hx hBlock hLarge hSamples
  by_contra! hCard
  have hx₀ := (le_max_left X₀ (max Y Z)).trans hx
  have hxY := (le_max_left Y Z).trans ((le_max_right X₀ (max Y Z)).trans hx)
  have hxZ := (le_max_right Y Z).trans ((le_max_right X₀ (max Y Z)).trans hx)
  obtain ⟨I, b, amplitude, hLength, hAmplitude, hResidue⟩ :=
    hExpansion x S γ hxY hBlock hLarge hCard hSamples
  let T (i : ι) := ∑ k ∈ I, amplitude k i * (b k).value x (S.point i)
  let H := x.dualHeight S.layer.a
  have hH : 0 < H := x.dualHeight_pos _
  have hCard₀ : (0 : ℝ) < S.indices.card :=
    (Real.rpow_pos_of_pos (by linarith [x.two_le] : 0 < x.X) _).trans_le hCard
  have hLocal (i : ι) (hi : i ∈ S.indices) : ‖T i‖ ≤ H / 8 := calc
    _ ≤ C * H * x.X ^ (-(p.sigma / 4)) := hBox x S γ hx₀ hBlock hCard hSamples I b amplitude
      hLength hAmplitude i hi
    _ = (C * x.X ^ (-(p.sigma / 4))) * H := by ring
    _ ≤ _ := (mul_le_mul_of_nonneg_right (hZ x.X hxZ).le hH.le).trans_eq (by ring)
  have hLower : (S.indices.card : ℝ) * (H / 2) ≤ ∑ i ∈ S.indices, ‖f.value x (S.point i)‖ := by
    rw [← nsmul_eq_mul, ← Finset.sum_const]
    exact Finset.sum_le_sum fun i hi => (hLarge i hi).1
  have hUpper : (∑ i ∈ S.indices, ‖f.value x (S.point i)‖) ≤
      (S.indices.card : ℝ) * (H / 4) + (S.indices.card : ℝ) * (H / 8) := calc
    _ ≤ ∑ i ∈ S.indices, (‖f.value x (S.point i) - T i‖ + H / 8) := by
      refine Finset.sum_le_sum fun i hi => ?_
      have h := norm_add_le (f.value x (S.point i) - T i) (T i)
      rw [sub_add_cancel] at h
      exact h.trans (add_le_add le_rfl (hLocal i hi))
    _ ≤ _ := by
      rw [Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul]
      exact add_le_add hResidue le_rfl
  nlinarith only [hLower.trans hUpper, mul_pos hCard₀ hH]

end LeanGoldbach
