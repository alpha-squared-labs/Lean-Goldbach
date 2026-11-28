/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.FoldedSampling
import LeanGoldbach.Gram
import Mathlib.Topology.MetricSpace.CoveringNumbers

/-! Two-height separated sampling and the general-coefficient window (DLV-E48)–(DLV-E57). -/

noncomputable section

open Finset MeasureTheory
open scoped ENNReal NNReal

namespace LeanGoldbach

/-- The range of the general-coefficient window. The fixed margin makes the
choices of the subsequent analytic losses uniform over both heights. -/
structure DualHeightParameters where
  delta : ℝ
  sigma : ℝ
  delta_ge : 1 / 12 ≤ delta
  delta_lt : delta < 1 / 6
  sigma_pos : 0 < sigma
  sigma_gap : 100 * sigma < 1 / 6 - delta

namespace DualHeightParameters
/-- Lower endpoint of the short-factor exponent in the dual-height bilinear window. -/
def lower (p : DualHeightParameters) : ℝ := 2 * p.delta + p.sigma
/-- Upper endpoint of the short-factor exponent in the dual-height bilinear window. -/
def upper (p : DualHeightParameters) : ℝ := 1 / 2 - p.delta - p.sigma
/-- The open bilinear window contains the exponent one third. -/
theorem cubeRoot_mem_window (p : DualHeightParameters) :
    (1 / 3 : ℝ) ∈ Set.Ioo p.lower p.upper := by
  unfold lower upper
  exact ⟨by linarith only [p.sigma_pos, p.sigma_gap],
    by linarith only [p.sigma_pos, p.sigma_gap]⟩
/-- The endpoint window enlarged by a quarter gap lies inside the sampling window. -/
theorem expandedWindow_subset (p : DualHeightParameters) {d gap : ℝ}
    (hδ : p.delta = d - gap) (hσ : p.sigma ≤ 3 * gap / 4) :
    Set.Icc (2 * d - gap / 4) (1 / 2 - d + gap / 4) ⊆ Set.Icc p.lower p.upper := by
  intro t ht
  unfold lower upper
  exact ⟨by linarith only [ht.1, hδ, hσ, p.sigma_pos],
    by linarith only [ht.2, hδ, hσ]⟩
/-- The Type I short-factor cutoff lies below the upper endpoint associated to d. -/
theorem typeILower_lt_endpointUpper (p : DualHeightParameters) {d gap : ℝ}
    (hd : d < 1 / 6) (hδ : p.delta = d - gap) (hσ : p.sigma ≤ gap / 2) :
    1 / 4 + p.delta / 2 + p.sigma < 1 / 2 - d := by
  linarith only [hd, hδ, hσ]
/-- The rank-two exponent has a strictly negative margin. -/
theorem rankTwo_exponent_neg (p : DualHeightParameters) :
    -1 / 2 + 3 * p.delta + p.sigma / 2 < 0 := by
  linarith only [p.sigma_gap, p.sigma_pos]

end DualHeightParameters
/-- Pair of height losses a and b, each between zero and the available saving. -/
structure DualHeightLayer (p : DualHeightParameters) where
  a : ℝ
  b : ℝ
  a_nonneg : 0 ≤ a
  b_nonneg : 0 ≤ b
  a_le_delta : a ≤ p.delta
  b_le_delta : b ≤ p.delta
/-- Signal height at exponent loss a, equal to X raised to 3/4 minus a/2. -/
def Scale.dualHeight (x : Scale) (a : ℝ) : ℝ := x.X ^ (3 / 4 - a / 2)
/-- The signal height is strictly positive at every admissible scale. -/
theorem Scale.dualHeight_pos (x : Scale) (a : ℝ) : 0 < x.dualHeight a :=
  Real.rpow_pos_of_pos (by linarith [x.two_le]) _
/-- Squaring the signal height gives the exponent 3/2 minus a. -/
theorem Scale.dualHeight_sq (x : Scale) (a : ℝ) : x.dualHeight a ^ 2 = x.X ^ (3 / 2 - a) := by
  unfold dualHeight
  rw [pow_two, ← Real.rpow_add (by linarith [x.two_le] : 0 < x.X)]
  congr 1
  ring

namespace DualHeightLayer

variable {p : DualHeightParameters}
/-- Cardinality threshold for samples at the two indicated signal heights. -/
def sampleCutoff (l : DualHeightLayer p) (x : Scale) : ℝ :=
  x.X ^ (1 / 2 - p.delta + l.a + l.b)
/-- Multiplying the cutoff by the squared left height leaves a power depending only on the right loss. -/
theorem sampleCutoff_mul_left_sq (l : DualHeightLayer p) (x : Scale) :
    l.sampleCutoff x * x.dualHeight l.a ^ 2 = x.X ^ (2 - p.delta + l.b) := by
  unfold sampleCutoff
  rw [x.dualHeight_sq, ← Real.rpow_add (by linarith [x.two_le] : 0 < x.X)]
  congr 1
  ring

/-- The contribution of a full pair of height windows, before logarithmic losses. -/
theorem sampleCutoff_mul_heights_sq_div (l : DualHeightLayer p) (x : Scale) :
    l.sampleCutoff x * x.dualHeight l.a ^ 2 * x.dualHeight l.b ^ 2 / x.X =
      x.X ^ (5 / 2 - p.delta) := by
  have hX : 0 < x.X := by linarith [x.two_le]
  rw [l.sampleCutoff_mul_left_sq, x.dualHeight_sq, ← Real.rpow_add hX,
    ← Real.rpow_sub_one hX.ne']
  congr 1
  ring
/-- The smaller exponent loss corresponds to the larger of the two signal heights. -/
theorem dualHeight_min (l : DualHeightLayer p) (x : Scale) :
    x.dualHeight (min l.a l.b) = max (x.dualHeight l.a) (x.dualHeight l.b) := by
  have hX : 1 ≤ x.X := by linarith [x.two_le]
  unfold Scale.dualHeight
  rcases le_total l.a l.b with h | h
  · rw [min_eq_left h, max_eq_left]
    exact Real.rpow_le_rpow_of_exponent_le hX (by linarith)
  · rw [min_eq_right h, max_eq_right]
    exact Real.rpow_le_rpow_of_exponent_le hX (by linarith)
/-- The nondividing rank-one contribution gains at least half the window margin in its exponent. -/
theorem rankOne_nondividing_exponent_le (l : DualHeightLayer p) {θ v j : ℝ}
    (hθ : p.lower ≤ θ) (hv : 0 ≤ v) (hj : 0 ≤ j) :
    p.delta + min l.a l.b - l.b - θ / 2 - 3 * v / 2 - j / 2 ≤ -p.sigma / 2 := by
  unfold DualHeightParameters.lower at hθ
  linarith only [hθ, hv, hj, min_le_right l.a l.b]
/-- Compares the Type I denominator exponent with the left signal height on the admissible block. -/
theorem typeI_exponent_le (l : DualHeightLayer p) {γ η : ℝ}
    (hγ : γ ≤ p.delta - max l.a l.b + η) :
    1 / 2 + γ ≤ 3 / 4 - l.a / 2 - (1 / 4 - p.delta) + η := by
  linarith only [hγ, l.a_nonneg, le_max_left l.a l.b]

end DualHeightLayer
/-- The doubly dividing rank-one exponent gains the full window margin. -/
theorem DualHeightParameters.rankOne_doubleDividing_exponent_le (p : DualHeightParameters)
    {θ : ℝ} (hθ : p.lower ≤ θ) :
    3 * p.delta / 2 - θ ≤ -p.delta / 2 - p.sigma := by
  unfold DualHeightParameters.lower at hθ
  linarith

/-- Actual separated points on the minor arcs with an assigned Dirichlet
representation. A denominator may occur at several different points. -/
structure DualHeightSamples (x : Scale) (p : DualHeightParameters) (ι : Type*) where
  layer : DualHeightLayer p
  indices : Finset ι
  point : ι → Circle
  denominator : ι → ℕ
  numerator : ι → ℕ
  offset : ι → ℝ
  minor : ∀ i ∈ indices, point i ∈ x.minorArcs
  separated : ∀ i ∈ indices, ∀ j ∈ indices, i ≠ j → 1 / x.X ≤ ‖point i - point j‖
  dirichlet : ∀ i ∈ indices, denominator i ∈ Icc 1 x.D ∧
    numerator i ∈ reducedNumerators (denominator i) ∧
      |offset i| ≤ x.dirichletRadius (denominator i) ∧
        point i = arcPoint (denominator i) (numerator i) (offset i)

namespace DualHeightSamples

variable {x : Scale} {p : DualHeightParameters} {ι : Type*}
/-- Samples whose Dirichlet denominator equals the given q. -/
def denominatorFiber (S : DualHeightSamples x p ι) (q : ℕ) : Finset ι :=
  S.indices.filter (fun i => S.denominator i = q)
/-- Samples whose multiple by k lies within distance z of zero on the circle. -/
def foldedFiber (S : DualHeightSamples x p ι) (k : ℕ) (z : ℝ) : Finset ι := by
  classical
  exact S.indices.filter (fun i => ‖k • S.point i‖ ≤ z)
/-- Both signals reach half of their respective layer heights at every sample. -/
def largeAtSamples (S : DualHeightSamples x p ι) (f g : Circle → ℂ) : Prop :=
  ∀ i ∈ S.indices, x.dualHeight S.layer.a / 2 ≤ ‖f (S.point i)‖ ∧
    x.dualHeight S.layer.b / 2 ≤ ‖g (S.point i)‖
/-- All sample denominators lie in the same dyadic block of size X raised to 1/2 minus γ. -/
def inDenominatorBlock (S : DualHeightSamples x p ι) (γ : ℝ) : Prop :=
  ∀ i ∈ S.indices, x.X ^ (1 / 2 - γ) ≤ (S.denominator i : ℝ) ∧
    (S.denominator i : ℝ) < 2 * x.X ^ (1 / 2 - γ)
/-- Separation bounds the overlap of width-w neighborhoods by twice the rounded scaled width plus one. -/
theorem neighborhoodMultiplicity (S : DualHeightSamples x p ι)
    (I : Finset ι) (hI : I ⊆ S.indices) (w : ℝ) (α : Circle) :
    arcMultiplicity I S.point w α ≤ 2 * ⌈x.X * w⌉₊ + 1 := by
  have hX : 0 < x.X := by linarith [x.two_le]
  have hm := arcMultiplicity_le_of_separated I S.point w (1 / x.X) (one_div_pos.mpr hX)
    (fun i hi j hj hij => S.separated i (hI hi) j (hI hj) hij) α
  rw [div_div_eq_mul_div, div_one, mul_comm w x.X] at hm
  exact hm
/-- A neighborhood of a sample lifts to an enlarged arc about a rational of its denominator. -/
theorem dirichletNeighborhood_mem_lift (S : DualHeightSamples x p ι)
    {i : ι} (hi : i ∈ S.indices) {w : ℝ} {α : Circle}
    (hα : α ∈ centeredArc (S.point i) w) :
    ∃ a ∈ range (S.denominator i),
      α ∈ centeredArc (rationalPoint (S.denominator i) a)
        (x.dirichletRadius (S.denominator i) + w) := by
  obtain ⟨_, ha, hβ, hpoint⟩ := S.dirichlet i hi
  obtain ⟨v, hv, hαeq⟩ := hα
  refine ⟨S.numerator i, (Finset.mem_filter.mp ha).1, S.offset i + v,
    (abs_add_le _ _).trans (add_le_add hβ hv), ?_⟩
  rw [hαeq, hpoint, arcPoint, AddCircle.coe_add, add_assoc]

/-- A sum of lower bounds for local error mass can be paid by the same folded
density when many samples have a common denominator. -/
theorem card_mul_le_of_errorMass (S : DualHeightSamples x p ι)
    (I : Finset ι) (hI : I ⊆ S.indices) (w : ℝ) {K : ℝ} (hK : 0 ≤ K)
    {G : Circle → ℝ} (hG : Integrable G circleMeasure) (hG₀ : ∀ θ, 0 ≤ G θ)
    (hMass : ∀ i ∈ I, x.dualHeight (min S.layer.a S.layer.b) ^ 2 ≤
      K * ∫ θ in centeredArc (S.point i) w, G θ ∂circleMeasure) :
    (I.card : ℝ) * x.dualHeight (min S.layer.a S.layer.b) ^ 2 ≤
      K * ((2 * (⌈x.X * w⌉₊ : ℝ) + 1) * ∫ θ, G θ ∂circleMeasure) := by
  let U := 2 * ⌈x.X * w⌉₊ + 1
  have hCover := sum_setIntegral_le_of_multiplicity I (fun i => centeredArc (S.point i) w) U
    (fun i _ => by
      rw [centeredArc_eq_closedBall]
      exact Metric.isClosed_closedBall.measurableSet)
    hG hG₀ (S.neighborhoodMultiplicity I hI w)
  calc
    _ = ∑ _ ∈ I, x.dualHeight (min S.layer.a S.layer.b) ^ 2 := by simp
    _ ≤ ∑ i ∈ I, K * ∫ θ in centeredArc (S.point i) w, G θ ∂circleMeasure :=
      Finset.sum_le_sum hMass
    _ = K * ∑ i ∈ I, ∫ θ in centeredArc (S.point i) w, G θ ∂circleMeasure := by
      rw [Finset.mul_sum]
    _ ≤ _ := by
      simpa only [U, Nat.cast_add, Nat.cast_one, Nat.cast_mul, Nat.cast_ofNat] using
        mul_le_mul_of_nonneg_left hCover hK
/-- A bound on each denominator fibre bounds the total number of samples in the block. -/
theorem card_le_of_denominatorMultiplicity (S : DualHeightSamples x p ι)
    {γ η C : ℝ} (hC : 0 ≤ C) (hblock : S.inDenominatorBlock γ)
    (hcount : ∀ q, ((S.denominatorFiber q).card : ℝ) ≤ C * x.X ^ (min S.layer.a S.layer.b + η)) :
    (S.indices.card : ℝ) ≤ 2 * C * x.X ^ (1 / 2 - γ + min S.layer.a S.layer.b + η) := by
  let Q := x.X ^ (1 / 2 - γ)
  let J := Icc 1 ⌊2 * Q⌋₊
  have hX : 0 < x.X := by linarith [x.two_le]
  have hMap : Set.MapsTo S.denominator ↑S.indices ↑J := by
    intro i hi
    refine Finset.mem_Icc.mpr ⟨(Finset.mem_Icc.mp (S.dirichlet i hi).1).1, ?_⟩
    exact Nat.le_floor (hblock i hi).2.le
  have hFibers : (S.indices.card : ℝ) = ∑ q ∈ J, ((S.denominatorFiber q).card : ℝ) := by
    simpa only [denominatorFiber, Finset.sum_const, nsmul_eq_mul, mul_one] using
      (Finset.sum_fiberwise_of_maps_to hMap (fun _ => (1 : ℝ))).symm
  have hJ : (J.card : ℝ) ≤ 2 * Q := by
    simpa [J, Nat.card_Icc] using
      (Nat.floor_le (by dsimp [Q]; positivity : 0 ≤ 2 * Q))
  calc
    _ = _ := hFibers
    _ ≤ ∑ _ ∈ J, C * x.X ^ (min S.layer.a S.layer.b + η) :=
      Finset.sum_le_sum (fun q _ => hcount q)
    _ = (J.card : ℝ) * (C * x.X ^ (min S.layer.a S.layer.b + η)) := by
      rw [Finset.sum_const, nsmul_eq_mul]
    _ ≤ (2 * Q) * (C * x.X ^ (min S.layer.a S.layer.b + η)) :=
      mul_le_mul_of_nonneg_right hJ (by positivity)
    _ = _ := by
      dsimp [Q]
      rw [show 1 / 2 - γ + min S.layer.a S.layer.b + η =
        (1 / 2 - γ) + (min S.layer.a S.layer.b + η) by ring,
        Real.rpow_add hX (1 / 2 - γ) (min S.layer.a S.layer.b + η)]
      ring

/-- In a block that reaches the simultaneous large-value cutoff, denominator
multiplicity forces the block to stay close to the square-root scale. -/
theorem denominatorSaving_le (S : DualHeightSamples x p ι) {γ η ε C : ℝ}
    (hC : 0 ≤ C) (hconst : 2 * C ≤ x.X ^ ε) (hblock : S.inDenominatorBlock γ)
    (hcount : ∀ q, ((S.denominatorFiber q).card : ℝ) ≤ C * x.X ^ (min S.layer.a S.layer.b + η))
    (hcard : S.layer.sampleCutoff x ≤ (S.indices.card : ℝ)) :
    γ ≤ p.delta - max S.layer.a S.layer.b + η + ε := by
  have hX : 1 < x.X := by linarith [x.two_le]
  have hPower := hcard.trans ((S.card_le_of_denominatorMultiplicity hC hblock hcount).trans
    (mul_le_mul_of_nonneg_right hconst (Real.rpow_nonneg (zero_lt_one.trans hX).le _)))
  rw [← Real.rpow_add (zero_lt_one.trans hX), DualHeightLayer.sampleCutoff] at hPower
  have h := (Real.rpow_le_rpow_left_iff hX).mp hPower
  linarith only [h, min_add_max S.layer.a S.layer.b]

end DualHeightSamples

/-- The two geometric counts in (DLV-E48). -/
def DualHeightSampleBound {x : Scale} {p : DualHeightParameters} {ι : Type*}
    (S : DualHeightSamples x p ι) (η C : ℝ) : Prop :=
  (∀ q : ℕ, ((S.denominatorFiber q).card : ℝ) ≤
    C * x.X ^ (min S.layer.a S.layer.b + η)) ∧
  (∀ (k : ℕ) (z : ℝ), 1 ≤ k → (k : ℝ) ≤ x.X → 0 ≤ z → z ≤ 1 / 2 →
    ((S.foldedFiber k z).card : ℝ) ≤
      C * x.X ^ (1 / 2 + min S.layer.a S.layer.b + η) * (z + k / x.X))
/-- Uniform bounds for every sufficiently large scale and every simultaneous large-value sample family. -/
def HasDualHeightSampleBounds (p : DualHeightParameters) (f g : ArcSignal) : Prop :=
  ∀ η : ℝ, 0 < η → ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧
    ∀ (x : Scale) {ι : Type} (S : DualHeightSamples x p ι),
      X₀ ≤ x.X → S.largeAtSamples (f.value x) (g.value x) → DualHeightSampleBound S η C
/-- The short side of a bilinear box belongs to the prescribed power window. -/
def BilinearBox.cubeRootWindow (b : BilinearBox) (x : Scale) (p : DualHeightParameters) : Prop :=
  x.X ^ p.lower ≤ b.M ∧ b.M ≤ x.X ^ p.upper
/-- The size condition on the short factor is equivalent to a closed interval for its logarithmic exponent. -/
theorem BilinearBox.cubeRootWindow_iff (b : BilinearBox) (x : Scale) (p : DualHeightParameters) :
    b.cubeRootWindow x p ↔ Real.log b.M / Real.log x.X ∈ Set.Icc p.lower p.upper := by
  have hX : 1 < x.X := by linarith [x.two_le]
  have hM : 0 < b.M := zero_lt_one.trans_le b.one_le_M
  have hlogX : 0 < Real.log x.X := Real.log_pos hX
  have hmul : Real.log x.X * (Real.log b.M / Real.log x.X) = Real.log b.M := by
    field_simp [hlogX.ne']
  have hMp : x.X ^ (Real.log b.M / Real.log x.X) = b.M := by
    rw [Real.rpow_def_of_pos (zero_lt_one.trans hX), hmul, Real.exp_log hM]
  change (x.X ^ p.lower ≤ b.M ∧ b.M ≤ x.X ^ p.upper) ↔ _
  conv_lhs => rw [← hMp, Real.rpow_le_rpow_left_iff hX, Real.rpow_le_rpow_left_iff hX]
  rfl
/-- The admissible short factor is smaller than the denominator scale by a fixed power. -/
theorem BilinearBox.cubeRootWindow_short_le_block (b : BilinearBox) (x : Scale)
    (p : DualHeightParameters) (hb : b.cubeRootWindow x p) {γ : ℝ}
    (hγ : γ ≤ p.delta + p.sigma / 2) :
    b.M ≤ x.X ^ (1 / 2 - γ - p.sigma / 2) :=
  hb.2.trans (Real.rpow_le_rpow_of_exponent_le (by linarith [x.two_le])
    (by unfold DualHeightParameters.upper; linarith))

/-- The analytic estimate in (DLV-E57), including the small-product-scale case.
The two coefficient sequences are fixed across all the samples. -/
def HasCubeRootBilinearEstimate (p : DualHeightParameters) : Prop :=
  ∃ η ρ : ℝ, 0 < η ∧ 0 < ρ ∧ ∀ C₁ : ℝ, 0 < C₁ →
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧
      ∀ (x : Scale) {ι : Type} (S : DualHeightSamples x p ι) (b : BilinearBox)
        (c w : ℕ → ℂ) (γ : ℝ), X₀ ≤ x.X → S.inDenominatorBlock γ →
        S.layer.sampleCutoff x ≤ (S.indices.card : ℝ) → DualHeightSampleBound S η C₁ →
        b.productScale ≤ x.X * x.log ^ 2 → b.CoefficientsBounded c w (x.X ^ η) →
        (p.delta - S.layer.b + p.sigma < b.deficit x ∨ b.cubeRootWindow x p) →
          (∑ i ∈ S.indices, ‖b.exponentialSum x c w (S.point i)‖) ≤
            C * S.indices.card * x.dualHeight S.layer.a * x.X ^ (-ρ)

/-- A maximal separated subset gives a covering by arcs of radius \(1/X\). -/
theorem circleMeasureReal_le_of_separatedCard (x : Scale) (E : Set Circle) {R : ℝ}
    (hcard : ∀ I : Finset Circle, (↑I : Set Circle) ⊆ E →
      (∀ i ∈ I, ∀ j ∈ I, i ≠ j → 1 / x.X ≤ ‖i - j‖) → (I.card : ℝ) ≤ R) :
    circleMeasure.real E ≤ 2 * R / x.X := by
  classical
  have hX : 0 < x.X := by linarith [x.two_le]
  let r : ℝ≥0 := ⟨1 / x.X, (one_div_pos.mpr hX).le⟩
  have hrReal : (r : ℝ≥0∞).toReal = 1 / x.X := by
    change (r : ℝ≥0∞).toReal = (r : ℝ)
    rw [ENNReal.coe_toReal]
  have hr : r ≠ 0 := by
    intro he
    exact (one_div_pos.mpr hX).ne' (congrArg NNReal.toReal he)
  have ht : TotallyBounded E := isCompact_univ.totallyBounded.subset (Set.subset_univ E)
  obtain ⟨U, _, hU, hCoverU⟩ := Metric.exists_finite_isCover_of_totallyBounded
    (div_ne_zero hr (by norm_num : (2 : ℝ≥0) ≠ 0)) ht
  have hTwo : 2 * (r / 2) = r := by
    apply Subtype.ext
    change 2 * ((r : ℝ) / 2) = r
    ring
  have hPack : Metric.packingNumber r E ≠ ⊤ := by
    have h := (Metric.packingNumber_two_mul_le_externalCoveringNumber (r / 2) E).trans
      hCoverU.externalCoveringNumber_le_encard
    rw [hTwo] at h
    exact (h.trans_lt (Set.encard_lt_top_iff.mpr hU)).ne
  let V := Metric.maximalSeparatedSet r E
  have hV : V.Finite := Set.encard_ne_top_iff.mp (by
    dsimp [V]
    rwa [Metric.encard_maximalSeparatedSet hPack])
  let I := hV.toFinset
  have hISub : (↑I : Set Circle) ⊆ E := by
    simpa only [I, Set.Finite.coe_toFinset] using Metric.maximalSeparatedSet_subset (ε := r) (A := E)
  have hsep : Metric.IsSeparated r V := Metric.isSeparated_maximalSeparatedSet
  have hIcard := hcard I hISub (fun i hi j hj hij => by
    have hiV : i ∈ V := hV.mem_toFinset.mp hi
    have hjV : j ∈ V := hV.mem_toFinset.mp hj
    have hd := ENNReal.toReal_mono (edist_ne_top i j) (hsep hiV hjV hij).le
    rwa [hrReal, ← dist_edist i j, dist_eq_norm] at hd)
  have hcover : E ⊆ ⋃ θ ∈ I, Metric.closedBall θ (1 / x.X) := by
    intro α hα
    obtain ⟨θ, hθ, hd⟩ := Metric.isCover_maximalSeparatedSet hPack hα
    have hdist := ENNReal.toReal_mono ENNReal.coe_ne_top hd
    refine Set.mem_iUnion.mpr ⟨θ, Set.mem_iUnion.mpr ⟨hV.mem_toFinset.mpr hθ, ?_⟩⟩
    rwa [hrReal, ← dist_edist α θ] at hdist
  have hVolume : (volume : Measure Circle) = circleMeasure := by
    rw [AddCircle.volume_eq_smul_haarAddCircle]
    simp [circleMeasure]
  have hBall (θ : Circle) : circleMeasure.real (Metric.closedBall θ (1 / x.X)) = 2 / x.X := by
    have hsmall : 2 * (1 / x.X) ≤ 1 := by rw [mul_one_div, div_le_iff₀ hX]; linarith [x.two_le]
    unfold Measure.real
    rw [← hVolume, AddCircle.volume_closedBall, min_eq_right hsmall, mul_one_div,
      ENNReal.toReal_ofReal (by positivity)]
  calc
    _ ≤ ∑ θ ∈ I, circleMeasure.real (Metric.closedBall θ (1 / x.X)) :=
      (measureReal_mono (μ := circleMeasure) hcover (measure_ne_top _ _)).trans
        (measureReal_biUnion_finset_le I _)
    _ = (I.card : ℝ) * (2 / x.X) := by simp only [hBall, Finset.sum_const, nsmul_eq_mul]
    _ ≤ R * (2 / x.X) := mul_le_mul_of_nonneg_right hIcard (by positivity)
    _ = _ := by ring

/-- (DLV-E49) for a simultaneous height window on one denominator block. -/
theorem DualHeightLayer.squareIntegral_le_of_separatedCard {p : DualHeightParameters}
    (l : DualHeightLayer p) (x : Scale) {E : Set Circle} (hE : MeasurableSet E)
    (f g : Circle → ℂ) {C : ℝ}
    (hf : ∀ θ ∈ E, ‖f θ‖ ≤ 2 * x.dualHeight l.a)
    (hg : ∀ θ ∈ E, ‖g θ‖ ≤ 2 * x.dualHeight l.b)
    (hcard : ∀ I : Finset Circle, (↑I : Set Circle) ⊆ E →
      (∀ i ∈ I, ∀ j ∈ I, i ≠ j → 1 / x.X ≤ ‖i - j‖) →
        (I.card : ℝ) ≤ C * l.sampleCutoff x) :
    squareIntegral (fun θ => f θ * g θ) E ≤ 32 * C * x.X ^ (5 / 2 - p.delta) := by
  have hmf := circleMeasureReal_le_of_separatedCard x E hcard
  let D := 16 * x.dualHeight l.a ^ 2 * x.dualHeight l.b ^ 2
  have hD : 0 ≤ D := by dsimp [D]; positivity
  have hPoint (θ : Circle) (hθ : θ ∈ E) : ‖f θ * g θ‖ ^ 2 ≤ D := by
    rw [norm_mul]
    calc
      _ ≤ (2 * x.dualHeight l.a * (2 * x.dualHeight l.b)) ^ 2 :=
        pow_le_pow_left₀ (by positivity)
          (mul_le_mul (hf θ hθ) (hg θ hθ) (norm_nonneg _)
            (mul_nonneg (by norm_num) (x.dualHeight_pos _).le)) _
      _ = _ := by dsimp [D]; ring
  have hIntegral : squareIntegral (fun θ => f θ * g θ) E ≤ D * circleMeasure.real E := by
    have h := integral_mono_of_nonneg (μ := circleMeasure.restrict E)
      (Filter.Eventually.of_forall (fun θ => sq_nonneg ‖f θ * g θ‖))
      (integrable_const D) ((ae_restrict_mem hE).mono hPoint)
    rw [← show (∫ θ in E, D ∂circleMeasure) = D * circleMeasure.real E from by
      rw [setIntegral_const, smul_eq_mul, mul_comm]]
    exact h
  calc
    _ ≤ D * circleMeasure.real E := hIntegral
    _ ≤ D * (2 * (C * l.sampleCutoff x) / x.X) := mul_le_mul_of_nonneg_left hmf hD
    _ = 32 * C * (l.sampleCutoff x * x.dualHeight l.a ^ 2 * x.dualHeight l.b ^ 2 / x.X) := by
      dsimp [D]
      ring
    _ = _ := by rw [l.sampleCutoff_mul_heights_sq_div]
/-- The local arc estimates give a pointwise quadratic-in-scale bound on the signal. -/
private theorem arcBounds_norm_le_scale_sq {x : Scale} {f : Circle → ℂ} {ref : ℕ → ℝ → ℂ}
    {η C : ℝ} (hη : η ≤ 1) (hC : 0 < C) (h : ArcBounds x f ref η C) (θ : Circle) :
    ‖f θ‖ ≤ (2 * C + 1) * x.X ^ (2 : ℕ) := by
  let β := circleRepresentative θ
  let H := 1 + x.X * |β|
  have hX : 0 < x.X := by linarith [x.two_le]
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hβ : |β| ≤ 1 / 2 := by
    dsimp [β]
    rw [abs_circleRepresentative]
    simpa using AddCircle.norm_le_half_period (x := θ) (1 : ℝ) one_ne_zero
  have hH : 1 ≤ H := le_add_of_nonneg_right (mul_nonneg hX.le (abs_nonneg β))
  have hHX : H ≤ x.X := by
    have hm := mul_le_mul_of_nonneg_left hβ hX.le
    dsimp [H]
    linarith only [hm, x.two_le]
  have hPow : x.X ^ (1 + η) ≤ x.X ^ (2 : ℕ) := by
    rw [← Real.rpow_natCast]
    exact Real.rpow_le_rpow_of_exponent_le hX₁ (by push_cast; linarith)
  have hRef : ‖ref 1 β‖ ≤ C * x.X ^ (2 : ℕ) :=
    (h.reference_le le_rfl (by push_cast; linarith [x.two_le])
      (hβ.trans (by norm_num))).trans
      ((div_le_self (by positivity) (by simpa [H] using hH)).trans
        (mul_le_mul_of_nonneg_left hPow hC.le))
  have hθ : arcPoint 1 0 β = θ := by simp [arcPoint, rationalPoint, β]
  have hSq := (h 1 H le_rfl (by push_cast; linarith [x.two_le]) hH).2.1
    0 (by simp [reducedNumerators]) β ⟨hβ.trans (by norm_num), le_rfl, by linarith⟩
  rw [arcError, hθ, Nat.cast_one, mul_one] at hSq
  have hError : ‖f θ - ref 1 β‖ ≤ (C + 1) * x.X ^ (2 : ℕ) := by
    apply (sq_le_sq₀ (norm_nonneg _) (by positivity)).mp
    calc
      _ ≤ C * x.X ^ (1 + η) * H := hSq
      _ ≤ C * x.X ^ (2 : ℕ) * x.X := by gcongr
      _ ≤ (C + 1) * (C + 1) * (x.X ^ (2 : ℕ) * x.X ^ (2 : ℕ)) := by
        have hP : x.X ≤ x.X ^ (2 : ℕ) := by
          nlinarith only [mul_le_mul_of_nonneg_left hX₁ hX.le]
        calc
          _ ≤ C * x.X ^ (2 : ℕ) * x.X ^ (2 : ℕ) := mul_le_mul_of_nonneg_left hP (by positivity)
          _ = C * (x.X ^ (2 : ℕ) * x.X ^ (2 : ℕ)) := by ring
          _ ≤ _ := mul_le_mul_of_nonneg_right (by nlinarith only [hC, sq_nonneg C]) (by positivity)
      _ = _ := by ring
  calc
    _ ≤ ‖f θ - ref 1 β‖ + ‖ref 1 β‖ := by
      conv_lhs => rw [← sub_add_cancel (f θ) (ref 1 β)]
      exact norm_add_le _ _
    _ ≤ _ := by linarith only [hRef, hError]

set_option maxHeartbeats 600000 in
/-- A minor-arc sample at either height is charged to any folded error
density whose lifted arcs cover its enlarged neighborhood. -/
theorem minorArc_foldedErrorMass (p : DualHeightParameters) (f : ArcSignal)
    (hArc : f.HasArcBounds) (hApprox : f.HasSamplingTruncation) {κ : ℝ}
    (hκ : 0 < κ) (hκ₀ : κ ≤ 1 / 256) (hGap : 8 * κ ≤ 1 / 6 - p.delta) :
    ∃ A X₀ : ℝ, 0 < A ∧ 16 ≤ X₀ ∧ ∀ (x : Scale), X₀ ≤ x.X →
      x.X ^ (-1 + κ) ≤ 1 / 12 ∧
      ∀ (d : ℕ) (Δ : ℝ), 1 ≤ d → (d : ℝ) ≤ x.X → 1 / x.X ≤ Δ → Δ < 1 / 2 →
        let G := foldedErrorDensity (f.value x) (f.reference x) d Δ
        Integrable G circleMeasure ∧ (∫ θ, G θ ∂circleMeasure) ≤ A * x.X ^ (1 + κ) * d * Δ ∧
          ∀ (θ : Circle) (u : ℝ), θ ∈ x.minorArcs → u ≤ p.delta →
            x.dualHeight u / 2 ≤ ‖f.value x θ‖ →
            (∀ v ∈ centeredArc θ (x.X ^ (-1 + κ)), ∃ a ∈ range d,
              v ∈ centeredArc (rationalPoint d a) Δ) →
            x.dualHeight u ^ 2 ≤ A * x.X ^ (1 + 3 * κ) *
              ∫ v in centeredArc θ (x.X ^ (-1 + κ)), G v ∂circleMeasure := by
  let D : ℕ := ⌈5 / κ⌉₊ + 1
  have hD : 5 + κ ≤ κ * (D : ℝ) := by
    have h := (div_le_iff₀ hκ).mp (Nat.le_ceil (5 / κ))
    dsimp [D]
    push_cast
    linarith only [h]
  obtain ⟨C, X₁, hC, _, hBounds⟩ := hArc (κ / 2) (by positivity)
  obtain ⟨B, hB, hTrunc⟩ := hApprox
  obtain ⟨J, hJ, hDecay⟩ := reproducingKernel_decay D
  obtain ⟨P, hP, hEnergy⟩ := foldedErrorDensity_integral κ C hκ hC
  obtain ⟨X₂, _, hLog⟩ := Scale.eventually_log_pow_le_rpow 2 κ hκ
  let M₀ := 2 * C + 1 + B
  let B₀ := 1 + B + 2 * J * (4 * C + B) + M₀ * J * (2 : ℝ) ^ D
  have hSmallAtTop := ((tendsto_rpow_neg_atTop (by positivity : 0 < κ / 2)).const_mul B₀).eventually_le_const
    (show B₀ * 0 < 1 / 12 by simp)
  obtain ⟨X₃, hSmall⟩ := Filter.eventually_atTop.mp hSmallAtTop
  let X₀ := max 16 (max X₁ (max X₂ (max X₃ (Real.exp 1))))
  let A := max P (72 * J ^ 2)
  refine ⟨A, X₀, hP.trans_le (le_max_left _ _), le_max_left _ _, ?_⟩
  intro x hx
  have hx₁ : max X₁ (max X₂ (max X₃ (Real.exp 1))) ≤ x.X := (le_max_right _ _).trans hx
  have hx₂ : max X₂ (max X₃ (Real.exp 1)) ≤ x.X := (le_max_right _ _).trans hx₁
  have hx₃ : max X₃ (Real.exp 1) ≤ x.X := (le_max_right _ _).trans hx₂
  have hArcAt := hBounds x ((le_max_left _ _).trans hx₁)
  have hlog := hLog x ((le_max_left _ _).trans hx₂)
  have hsmall := hSmall x.X ((le_max_left _ _).trans hx₃)
  have hX : 0 < x.X := by linarith [x.two_le]
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hlog₁ : 1 ≤ x.log := by
    unfold Scale.log
    have hl : Real.exp 1 ≤ 2 * x.X := by
      linarith only [(le_max_right X₃ (Real.exp 1)).trans hx₃, x.two_le]
    simpa only [Real.log_exp] using (Real.log_le_log (Real.exp_pos _) hl)
  have hlog₂ : 1 ≤ x.log ^ 2 := one_le_pow₀ hlog₁
  obtain ⟨c, hc⟩ := hTrunc x
  let N := x.H0
  let w := x.X ^ (-1 + κ)
  let K := J * (N : ℝ)
  let R := (4 * C + B) * x.X ^ (2 / 3 + κ + κ / 2)
  let M := M₀ * x.X ^ (2 : ℕ)
  let L := J * (2 : ℝ) ^ D * x.X ^ (-4 : ℝ)
  have hw : 0 < w := Real.rpow_pos_of_pos hX _
  have hW : w = x.X ^ κ / x.X := by
    dsimp [w]
    rw [← Real.rpow_sub_one hX.ne']
    congr 1
    ring
  have hNlo : x.X / 2 ≤ (N : ℝ) := by
    have hf := Nat.lt_floor_add_one (x.X * x.log ^ 2)
    have hle := le_mul_of_one_le_right hX.le hlog₂
    exact le_of_lt (by dsimp [N, Scale.H0]; linarith only [hf, hle, x.two_le])
  have hN : 1 ≤ N := by
    have hh : (1 : ℝ) ≤ (N : ℝ) := (by linarith only [x.two_le] : 1 ≤ x.X / 2).trans hNlo
    exact_mod_cast hh
  have hNhi : (N : ℝ) ≤ x.X ^ (1 + κ) := by
    rw [Real.rpow_add hX 1 κ, Real.rpow_one]
    exact (Nat.floor_le (by positivity)).trans (mul_le_mul_of_nonneg_left hlog hX.le)
  have hK : 0 < K := mul_pos hJ (Nat.cast_pos.mpr hN)
  have hKK : K ≤ J * x.X ^ (1 + κ) := mul_le_mul_of_nonneg_left hNhi hJ.le
  have hSmallOf (E : ℝ) (he : E ≤ B₀) : E * x.X ^ (-(κ / 2)) ≤ 1 / 12 :=
    (mul_le_mul_of_nonneg_right he (Real.rpow_nonneg hX.le _)).trans hsmall
  have h₁ : 0 ≤ 2 * J * (4 * C + B) := by positivity
  have h₂ : 0 ≤ M₀ * J * (2 : ℝ) ^ D := by dsimp [M₀]; positivity
  have hwSmall : w ≤ 1 / 12 := by
    have hle : w ≤ x.X ^ (-(κ / 2)) :=
      Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith only [hκ₀])
    have hs : x.X ^ (-(κ / 2)) ≤ 1 / 12 := by
      simpa only [one_mul] using hSmallOf 1 (by dsimp [B₀]; linarith only [hB, h₁, h₂])
    exact hle.trans hs
  have hTruncSmall : B / x.X ≤ 1 / 12 := by
    rw [div_eq_mul_inv, ← Real.rpow_neg_one]
    refine (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hX₁
      (by linarith only [hκ₀])) hB.le).trans (hSmallOf B ?_)
    dsimp [B₀]
    linarith only [h₁, h₂]
  have hpoly (θ : Circle) : ‖trigPolynomial N c θ‖ ≤ M := by
    have hval := arcBounds_norm_le_scale_sq (show κ / 2 ≤ 1 by linarith only [hκ₀]) hC hArcAt θ
    have htrunc : ‖trigPolynomial N c θ‖ - ‖f.value x θ‖ ≤ B / x.X :=
      (norm_sub_norm_le _ _).trans (by rw [norm_sub_rev]; exact hc θ)
    have hb : B / x.X ≤ B * x.X ^ (2 : ℕ) := (div_le_self hB.le hX₁).trans
      (le_mul_of_one_le_right hB.le (one_le_pow₀ hX₁))
    dsimp [M, M₀]
    linarith only [hval, htrunc, hb]
  have hKernel (θ : Circle) : ‖reproducingKernel N θ‖ ≤ K := by
    refine (hDecay N θ hN).trans (div_le_self (by positivity) ?_)
    exact one_le_pow₀ (le_add_of_nonneg_right (by positivity))
  have hFar (θ : Circle) (hθ : w < ‖θ‖) : ‖reproducingKernel N θ‖ ≤ L := by
    have hBase : x.X ^ κ / 2 ≤ 1 + (N : ℝ) * ‖θ‖ := by
      have hw_eq : (x.X / 2) * w = x.X ^ κ / 2 := by rw [hW]; field_simp
      have hm := mul_le_mul hNlo hθ.le hw.le (Nat.cast_nonneg N)
      linarith only [hm, hw_eq]
    calc
      _ ≤ J * N / (1 + (N : ℝ) * ‖θ‖) ^ D := hDecay N θ hN
      _ ≤ J * x.X ^ (1 + κ) / (x.X ^ κ / 2) ^ D := by
        apply div_le_div₀ (by positivity)
        · exact mul_le_mul_of_nonneg_left hNhi hJ.le
        · positivity
        · exact pow_le_pow_left₀ (by positivity) hBase _
      _ = J * (2 : ℝ) ^ D * x.X ^ (1 + κ - κ * (D : ℝ)) := by
        rw [div_pow, ← Real.rpow_natCast (x.X ^ κ), ← Real.rpow_mul hX.le,
          Real.rpow_sub hX]
        field_simp
      _ ≤ _ := mul_le_mul_of_nonneg_left
        (Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith only [hD])) (by positivity)
  have hTail : M * L ≤ 1 / 12 := by
    calc
      _ = (M₀ * J * (2 : ℝ) ^ D) * x.X ^ (-2 : ℝ) := by
        dsimp [M, L]
        rw [← Real.rpow_natCast, show ((2 : ℕ) : ℝ) = 2 by norm_num,
          show (-2 : ℝ) = 2 + (-4) by ring, Real.rpow_add hX 2 (-4)]
        ring
      _ ≤ (M₀ * J * (2 : ℝ) ^ D) * x.X ^ (-(κ / 2)) :=
        mul_le_mul_of_nonneg_left
          (Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith only [hκ₀])) h₂
      _ ≤ _ := hSmallOf _ (by dsimp [B₀]; linarith only [hB, h₁])
  have hRef : (2 * w) * K * R ≤ x.dualHeight p.delta / 12 := by
    have hp : 2 / 3 + 7 * κ / 2 ≤ 3 / 4 - p.delta / 2 - κ / 2 := by
      linarith only [hGap]
    calc
      _ ≤ (2 * w) * (J * x.X ^ (1 + κ)) * R :=
        mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hKK (by positivity)) (by
          dsimp [R]
          positivity)
      _ = (2 * J * (4 * C + B)) * x.X ^ (2 / 3 + 7 * κ / 2) := by
        dsimp [w, R]
        rw [show 2 / 3 + 7 * κ / 2 = ((-1 + κ) + (1 + κ)) + (2 / 3 + κ + κ / 2) by ring,
          Real.rpow_add hX ((-1 + κ) + (1 + κ)) (2 / 3 + κ + κ / 2),
          Real.rpow_add hX (-1 + κ) (1 + κ)]
        ring
      _ ≤ (2 * J * (4 * C + B)) * x.X ^ (3 / 4 - p.delta / 2 - κ / 2) :=
        mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hX₁ hp) h₁
      _ = (2 * J * (4 * C + B) * x.X ^ (-(κ / 2))) * x.dualHeight p.delta := by
        unfold Scale.dualHeight
        rw [sub_eq_add_neg, Real.rpow_add hX]
        ring
      _ ≤ _ := by
        have hs := mul_le_mul_of_nonneg_right
          (hSmallOf (2 * J * (4 * C + B)) (by dsimp [B₀]; linarith only [hB, h₂]))
          (x.dualHeight_pos p.delta).le
        linarith only [hs]
  have hKScale : K ^ 2 * w ≤ J ^ 2 * x.X ^ (1 + 3 * κ) := by
    calc
      _ ≤ (J * x.X ^ (1 + κ)) ^ 2 * w := by gcongr
      _ = _ := by
        dsimp [w]
        rw [mul_pow, ← Real.rpow_natCast (x.X ^ (1 + κ)), ← Real.rpow_mul hX.le,
          show 1 + 3 * κ = (1 + κ) * ((2 : ℕ) : ℝ) + (-1 + κ) by push_cast; ring,
          Real.rpow_add hX ((1 + κ) * ((2 : ℕ) : ℝ)) (-1 + κ)]
        ring
  refine ⟨hwSmall, fun d Δ hd hdX hΔlo hΔhi => ?_⟩
  let G := foldedErrorDensity (f.value x) (f.reference x) d Δ
  obtain ⟨hG, hGbound⟩ := hEnergy x (f.value x) (f.reference x) (f.continuous_value x).measurable
    (f.measurable_reference x) hArcAt d Δ hd hdX hΔlo hΔhi
  have hΔ₀ : 0 ≤ Δ := (one_div_nonneg.mpr hX.le).trans hΔlo
  refine ⟨hG, hGbound.trans (by gcongr; exact le_max_left _ _), ?_⟩
  intro θ u hMinor hu hLarge hCover
  let H := x.dualHeight u
  have hH : 0 < H := x.dualHeight_pos _
  have hH₁ : 1 ≤ H :=
    Real.one_le_rpow hX₁ (by linarith only [hu, p.delta_lt])
  have hHeight : x.dualHeight p.delta ≤ H :=
    Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith only [hu])
  have hbig : H / 3 ≤ ‖trigPolynomial N c θ‖ := by
    have h := (norm_sub_norm_le (f.value x θ) (trigPolynomial N c θ)).trans (hc θ)
    linarith only [h, hLarge, hTruncSmall, hH₁]
  have hmass : H ^ 2 ≤ 72 * K ^ 2 * w * ∫ v in centeredArc θ w, G v ∂circleMeasure := by
    apply foldedLocalErrorMass hN c θ hw (hwSmall.trans_lt (by norm_num)) hH hK
      (by dsimp [M, M₀]; positivity) (by positivity) hbig hpoly hKernel hFar
      (hRef.trans (div_le_div_of_nonneg_right hHeight (by norm_num)))
      (hTail.trans (by linarith only [hH₁])) hG
    intro v hv
    obtain ⟨a, ha, hvLift⟩ := hCover v hv
    obtain ⟨q, b, β, hq, hqd, hb, hβ, hvEq, hErr⟩ :=
      foldedErrorDensity_of_mem_lift (f := f.value x) (ref := f.reference x) hd ha hΔhi hvLift
    have hqX : (q : ℝ) ≤ 2 * x.X := (Nat.cast_le.mpr hqd).trans (hdX.trans (by linarith))
    have hRef' := reference_le_near_minorArc hArcAt hC hκ.le hMinor hv hq hqX hb
      (hβ.trans (hΔhi.le.trans (by norm_num))) hvEq
    have hTail' : B / x.X ≤ B * x.X ^ (2 / 3 + κ + κ / 2) := by
      rw [div_eq_mul_inv, ← Real.rpow_neg_one]
      exact mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hX₁
        (by linarith only [hκ])) hB.le
    have hDiff : ‖trigPolynomial N c v‖ - ‖f.value x v‖ ≤ B / x.X :=
      (norm_sub_norm_le (trigPolynomial N c v) (f.value x v)).trans
        (by rw [norm_sub_rev]; exact hc v)
    have hAdd : ‖f.value x v‖ ≤ ‖f.value x v - f.reference x q β‖ + ‖f.reference x q β‖ := by
      conv_lhs => rw [← sub_add_cancel (f.value x v) (f.reference x q β)]
      exact norm_add_le _ _
    refine ⟨_, ?_, hErr⟩
    dsimp [R]
    linarith only [hDiff, hRef', hTail', hAdd]
  refine hmass.trans (mul_le_mul_of_nonneg_right ?_
    (integral_nonneg (foldedErrorDensity_nonneg _ _ _ _)))
  calc
    _ = 72 * (K ^ 2 * w) := by ring
    _ ≤ 72 * (J ^ 2 * x.X ^ (1 + 3 * κ)) :=
      mul_le_mul_of_nonneg_left hKScale (by norm_num)
    _ = (72 * J ^ 2) * x.X ^ (1 + 3 * κ) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_right (le_max_right _ _) (Real.rpow_nonneg hX.le _)
/-- Bounds the number of separated samples in a folded arc by the mass and its width. -/
private theorem DualHeightSamples.card_le_of_foldedMass {x : Scale} {p : DualHeightParameters}
    {ι : Type*} (S : DualHeightSamples x p ι) (I : Finset ι) (hI : I ⊆ S.indices)
    {κ A Δ : ℝ} (hκ : 0 ≤ κ) (hA : 0 ≤ A) (d : ℕ)
    {G : Circle → ℝ} (hG : Integrable G circleMeasure) (hG₀ : ∀ θ, 0 ≤ G θ)
    (hEnergy : (∫ θ, G θ ∂circleMeasure) ≤ A * x.X ^ (1 + κ) * d * Δ)
    (hMass : ∀ i ∈ I, x.dualHeight (min S.layer.a S.layer.b) ^ 2 ≤
      A * x.X ^ (1 + 3 * κ) *
        ∫ θ in centeredArc (S.point i) (x.X ^ (-1 + κ)), G θ ∂circleMeasure) :
    (I.card : ℝ) ≤ 5 * A ^ 2 * x.X ^ (1 / 2 + min S.layer.a S.layer.b + 5 * κ) * ((d : ℝ) * Δ) := by
  have hX : 0 < x.X := by linarith [x.two_le]
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hU : 2 * (⌈x.X * x.X ^ (-1 + κ)⌉₊ : ℝ) + 1 ≤ 5 * x.X ^ κ := by
    have heq : x.X * x.X ^ (-1 + κ) = x.X ^ κ := by
      rw [mul_comm x.X (x.X ^ (-1 + κ)), ← Real.rpow_add_one hX.ne']
      congr 1
      ring
    have hceil := Nat.ceil_lt_add_one (Real.rpow_nonneg hX.le κ)
    rw [heq]
    linarith only [hceil, Real.one_le_rpow hX₁ hκ]
  have hCount := S.card_mul_le_of_errorMass I hI _ (by positivity : 0 ≤ A * x.X ^ (1 + 3 * κ))
    hG hG₀ hMass
  let H := x.dualHeight (min S.layer.a S.layer.b)
  have hCount' : (I.card : ℝ) * H ^ 2 ≤ 5 * A ^ 2 * x.X ^ (2 + 5 * κ) * ((d : ℝ) * Δ) := by
    refine hCount.trans ?_
    calc
      _ ≤ (A * x.X ^ (1 + 3 * κ)) * ((5 * x.X ^ κ) * (A * x.X ^ (1 + κ) * d * Δ)) := by
        gcongr
        exact integral_nonneg hG₀
      _ = _ := by
        rw [show 2 + 5 * κ = ((1 + 3 * κ) + κ) + (1 + κ) by ring,
          Real.rpow_add hX ((1 + 3 * κ) + κ) (1 + κ), Real.rpow_add hX (1 + 3 * κ) κ]
        ring
  refine le_of_mul_le_mul_right (hCount'.trans_eq ?_) (sq_pos_of_pos (x.dualHeight_pos _))
  dsimp only [H]
  rw [x.dualHeight_sq, show 2 + 5 * κ =
      (1 / 2 + min S.layer.a S.layer.b + 5 * κ) + (3 / 2 - min S.layer.a S.layer.b) by ring,
    Real.rpow_add hX]
  ring
/-- Controls the enlarged Dirichlet radius uniformly within a dyadic denominator block. -/
private theorem dirichletRadius_widened_bounds (x : Scale) (hX₀ : 16 ≤ x.X)
    {q : ℕ} (hq : q ∈ Icc 1 x.D) {κ : ℝ} (hκ : 0 ≤ κ) (hw : x.X ^ (-1 + κ) ≤ 1 / 12) :
    let Δ := x.dirichletRadius q + x.X ^ (-1 + κ)
    1 / x.X ≤ Δ ∧ Δ < 1 / 2 ∧ (q : ℝ) * Δ ≤ 3 * x.X ^ (-1 / 2 + κ) := by
  have hX : 0 < x.X := by linarith
  have hX₁ : 1 ≤ x.X := by linarith
  have hq₁ : (1 : ℝ) ≤ q := by exact_mod_cast (Finset.mem_Icc.mp hq).1
  have hqD : (q : ℝ) ≤ x.D := by exact_mod_cast (Finset.mem_Icc.mp hq).2
  have hqR : 0 < (q : ℝ) := zero_lt_one.trans_le hq₁
  have hD : 0 < (x.D : ℝ) := by exact_mod_cast x.D_pos
  have hD₄ : (4 : ℝ) ≤ x.D := by
    have h : 4 ≤ x.D := Nat.le_floor (by
      have h := Real.sqrt_le_sqrt hX₀
      rwa [show Real.sqrt 16 = 4 by
        rw [show (16 : ℝ) = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]] at h)
    exact_mod_cast h
  have hProd₄ : (4 : ℝ) ≤ (q : ℝ) * x.D :=
    hD₄.trans (le_mul_of_one_le_left hD.le hq₁)
  have hProdX : (q : ℝ) * x.D ≤ x.X := by
    calc
      _ ≤ (x.D : ℝ) ^ 2 := by rw [pow_two]; exact mul_le_mul_of_nonneg_right hqD hD.le
      _ ≤ _ := (pow_le_pow_left₀ hD.le x.D_le_sqrt 2).trans_eq (Real.sq_sqrt hX.le)
  have hLo : 1 / x.X ≤ x.dirichletRadius q :=
    one_div_le_one_div_of_le (mul_pos hqR hD) hProdX
  have hHi : x.dirichletRadius q ≤ 1 / 4 :=
    one_div_le_one_div_of_le (by norm_num) hProd₄
  refine ⟨hLo.trans (le_add_of_nonneg_right (Real.rpow_nonneg hX.le _)), by linarith, ?_⟩
  have hRecip : 1 / (x.D : ℝ) ≤ 2 * x.X ^ (-1 / 2 : ℝ) := by
    rw [show (-1 / 2 : ℝ) = -(1 / 2) by ring, Real.rpow_neg hX.le, ← Real.sqrt_eq_rpow,
      ← div_eq_mul_inv]
    exact (div_le_div_iff₀ hD (Real.sqrt_pos.mpr hX)).mpr
      (by simpa only [one_mul] using x.sqrt_le_two_mul_D)
  have hWide : (q : ℝ) * x.X ^ (-1 + κ) ≤ x.X ^ (-1 / 2 + κ) := by
    calc
      _ ≤ Real.sqrt x.X * x.X ^ (-1 + κ) :=
        mul_le_mul_of_nonneg_right (hqD.trans x.D_le_sqrt) (Real.rpow_nonneg hX.le _)
      _ = _ := by rw [Real.sqrt_eq_rpow, ← Real.rpow_add hX]; congr 1; ring
  have hRadius : (q : ℝ) * x.dirichletRadius q = 1 / x.D := by
    unfold Scale.dirichletRadius
    field_simp
  rw [mul_add, hRadius]
  have hPow : x.X ^ (-1 / 2 : ℝ) ≤ x.X ^ (-1 / 2 + κ) :=
    Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith)
  linarith only [hRecip, hWide, hPow]

/-- In the large-radius regime, the two lifts of the half-width one quarter
cover the circle and keep the same bound for the integrated error. -/
private theorem DualHeightSamples.foldedFiber_lifts {x : Scale} {p : DualHeightParameters}
    {ι : Type*} (S : DualHeightSamples x p ι) (hX₀ : 16 ≤ x.X)
    {κ : ℝ} (hκ : 0 ≤ κ) {k : ℕ} (hk : 1 ≤ k) (hkX : (k : ℝ) ≤ x.X) {z : ℝ} (hz : 0 ≤ z) :
    ∃ (d : ℕ) (Δ : ℝ), 1 ≤ d ∧ (d : ℝ) ≤ x.X ∧ 1 / x.X ≤ Δ ∧ Δ < 1 / 2 ∧
      (d : ℝ) * Δ ≤ (z + k / x.X) * x.X ^ κ ∧
      ∀ i ∈ S.foldedFiber k z, ∀ v ∈ centeredArc (S.point i) (x.X ^ (-1 + κ)),
        ∃ a ∈ range d, v ∈ centeredArc (rationalPoint d a) Δ := by
  classical
  let w := x.X ^ (-1 + κ)
  have hX : 0 < x.X := by linarith
  have hX₁ : 1 ≤ x.X := by linarith
  have hk₁ : (1 : ℝ) ≤ k := by exact_mod_cast hk
  have hkR : 0 < (k : ℝ) := zero_lt_one.trans_le hk₁
  have hPow := Real.one_le_rpow hX₁ hκ
  have hw : 0 < w := Real.rpow_pos_of_pos hX _
  have hwLo : 1 / x.X ≤ w := by
    rw [one_div, ← Real.rpow_neg_one]
    exact Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith)
  have hWide : z + (k : ℝ) * w ≤ (z + k / x.X) * x.X ^ κ := by
    have hZ := le_mul_of_one_le_right hz hPow
    have hw_eq : w = x.X ^ κ / x.X := by
      dsimp [w]
      rw [← Real.rpow_sub_one hX.ne']
      congr 1
      ring
    rw [hw_eq]
    calc
      _ ≤ z * x.X ^ κ + (k : ℝ) * (x.X ^ κ / x.X) := add_le_add hZ le_rfl
      _ = _ := by ring
  by_cases hSmall : z + (k : ℝ) * w < 1 / 2
  · let Δ := z / (k : ℝ) + w
    have hExact : (k : ℝ) * Δ = z + (k : ℝ) * w := by dsimp [Δ]; field_simp
    have hΔ : Δ < 1 / 2 := by
      have h := le_mul_of_one_le_left (by dsimp [Δ]; positivity : 0 ≤ Δ) hk₁
      rw [← hExact] at hSmall
      exact h.trans_lt hSmall
    refine ⟨k, Δ, hk, hkX, hwLo.trans (le_add_of_nonneg_left (div_nonneg hz hkR.le)),
      hΔ, hExact ▸ hWide, ?_⟩
    intro i hi v hv
    exact foldedNeighborhood_mem_lift hk (Finset.mem_filter.mp hi).2 hv
  · have hLarge := le_of_not_gt hSmall
    refine ⟨2, 1 / 4, by norm_num, by norm_num; linarith,
      by rw [div_le_iff₀ hX]; linarith, by norm_num, ?_, ?_⟩
    · have h := hLarge.trans hWide
      norm_num
      linarith only [h]
    · intro i hi v _
      have hm : ‖(2 : ℕ) • v‖ ≤ (1 : ℝ) / 2 := by
        simpa using AddCircle.norm_le_half_period (x := (2 : ℕ) • v) (1 : ℝ) one_ne_zero
      exact mem_centeredFold_lift (by decide : 0 < (2 : ℕ)) v (by
        rw [show ((2 : ℕ) : ℝ) * (1 / 4 : ℝ) = 1 / 2 by norm_num]
        exact hm)

set_option maxHeartbeats 600000 in
/-- A single signal large at the greater of the two layer heights supplies the sample bound. -/ private theorem dualHeightSampleBounds_single (p : DualHeightParameters) (f : ArcSignal)
    (hArc : f.HasArcBounds) (hApprox : f.HasSamplingTruncation) (ε : ℝ) (hε : 0 < ε) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ (x : Scale) {ι : Type} (S : DualHeightSamples x p ι),
      X₀ ≤ x.X →
      (∀ i ∈ S.indices, x.dualHeight (min S.layer.a S.layer.b) / 2 ≤ ‖f.value x (S.point i)‖) →
        DualHeightSampleBound S ε C := by
  classical
  let κ := min (ε / 6) (min (1 / 256 : ℝ) ((1 / 6 - p.delta) / 8))
  have hκ : 0 < κ := lt_min (by positivity) (lt_min (by norm_num) (by linarith [p.delta_lt]))
  have hκ₀ : κ ≤ 1 / 256 := (min_le_right _ _).trans (min_le_left _ _)
  have hκGap : 8 * κ ≤ 1 / 6 - p.delta := by
    have h := (min_le_right (ε / 6) _).trans (min_le_right (1 / 256 : ℝ) ((1 / 6 - p.delta) / 8))
    linarith only [h]
  have hκE : 6 * κ ≤ ε := by
    have h : κ ≤ ε / 6 := min_le_left _ _
    linarith
  obtain ⟨A, X₀, hA, hX₀, hAt⟩ := minorArc_foldedErrorMass p f hArc hApprox hκ hκ₀ hκGap
  let C := 15 * A ^ 2
  refine ⟨C, X₀, by dsimp [C]; positivity, by linarith, ?_⟩
  intro x ι S hx hLarge
  let w := x.X ^ (-1 + κ)
  let u := min S.layer.a S.layer.b
  have hX : 0 < x.X := by linarith [x.two_le]
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hx₀ : 16 ≤ x.X := hX₀.trans hx
  have hu : u ≤ p.delta := (min_le_left _ _).trans S.layer.a_le_delta
  obtain ⟨hw, hAt⟩ := hAt x hx
  have hCount (I : Finset ι) (hI : I ⊆ S.indices) (d : ℕ) (Δ : ℝ) (hd : 1 ≤ d)
      (hdX : (d : ℝ) ≤ x.X) (hΔlo : 1 / x.X ≤ Δ) (hΔhi : Δ < 1 / 2)
      (hCover : ∀ i ∈ I, ∀ v ∈ centeredArc (S.point i) w, ∃ a ∈ range d,
        v ∈ centeredArc (rationalPoint d a) Δ) :
      (I.card : ℝ) ≤ 5 * A ^ 2 * x.X ^ (1 / 2 + u + 5 * κ) * ((d : ℝ) * Δ) := by
    obtain ⟨hG, hEnergy, hMass⟩ := hAt d Δ hd hdX hΔlo hΔhi
    exact S.card_le_of_foldedMass I hI hκ.le hA.le d
      hG (foldedErrorDensity_nonneg _ _ _ _) hEnergy
      (fun i hi => hMass (S.point i) u (S.minor i (hI hi)) hu (hLarge i (hI hi)) (hCover i hi))
  constructor
  · intro q
    let I := S.denominatorFiber q
    rcases I.eq_empty_or_nonempty with hEmpty | ⟨i, hi⟩
    · simp only [show S.denominatorFiber q = ∅ from hEmpty, Finset.card_empty, Nat.cast_zero]
      exact mul_nonneg (by dsimp [C]; positivity) (Real.rpow_nonneg hX.le _)
    have hI : I ⊆ S.indices := Finset.filter_subset _ _
    have hq : q ∈ Icc 1 x.D := (Finset.mem_filter.mp hi).2 ▸ (S.dirichlet i (hI hi)).1
    let Δ := x.dirichletRadius q + w
    have hqX : (q : ℝ) ≤ x.X :=
      (Nat.cast_le.mpr (Finset.mem_Icc.mp hq).2).trans (x.D_le_sqrt.trans x.sqrt_le_X)
    obtain ⟨hΔlo, hΔhi, hWidth⟩ := dirichletRadius_widened_bounds x hx₀ hq hκ.le hw
    have hCover (j : ι) (hj : j ∈ I) (v : Circle) (hv : v ∈ centeredArc (S.point j) w) :
        ∃ a ∈ range q, v ∈ centeredArc (rationalPoint q a) Δ := by
      have h := S.dirichletNeighborhood_mem_lift (hI hj) hv
      rwa [(Finset.mem_filter.mp hj).2] at h
    calc
      _ ≤ 5 * A ^ 2 * x.X ^ (1 / 2 + u + 5 * κ) * ((q : ℝ) * Δ) :=
        hCount I hI q Δ (Finset.mem_Icc.mp hq).1 hqX hΔlo hΔhi hCover
      _ ≤ 5 * A ^ 2 * x.X ^ (1 / 2 + u + 5 * κ) * (3 * x.X ^ (-1 / 2 + κ)) :=
        mul_le_mul_of_nonneg_left hWidth (by positivity)
      _ = C * x.X ^ (u + 6 * κ) := by
        dsimp [C]
        rw [show u + 6 * κ = (1 / 2 + u + 5 * κ) + (-1 / 2 + κ) by ring,
          Real.rpow_add hX (1 / 2 + u + 5 * κ) (-1 / 2 + κ)]
        ring
      _ ≤ _ := mul_le_mul_of_nonneg_left
        (Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith only [hκE])) (by dsimp [C]; positivity)
  · intro k z hk hkX hz hz'
    let I := S.foldedFiber k z
    have hI : I ⊆ S.indices := Finset.filter_subset _ _
    obtain ⟨d, Δ, hd, hdX, hΔlo, hΔhi, hWidth, hCover⟩ :=
      S.foldedFiber_lifts hx₀ hκ.le hk hkX hz
    calc
      _ ≤ 5 * A ^ 2 * x.X ^ (1 / 2 + u + 5 * κ) * ((d : ℝ) * Δ) :=
        hCount I hI d Δ hd hdX hΔlo hΔhi hCover
      _ ≤ 5 * A ^ 2 * x.X ^ (1 / 2 + u + 5 * κ) * ((z + k / x.X) * x.X ^ κ) :=
        mul_le_mul_of_nonneg_left hWidth (by positivity)
      _ = 5 * A ^ 2 * x.X ^ (1 / 2 + u + 6 * κ) * (z + k / x.X) := by
        rw [show 1 / 2 + u + 6 * κ = (1 / 2 + u + 5 * κ) + κ by ring,
          Real.rpow_add hX (1 / 2 + u + 5 * κ) κ]
        ring
      _ ≤ _ := by
        apply mul_le_mul_of_nonneg_right _ (by positivity)
        exact mul_le_mul (by dsimp [C]; nlinarith only [sq_nonneg A])
          (Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith only [hκE]))
          (Real.rpow_nonneg hX.le _) (by dsimp [C]; positivity)
/-- The sampling inequality persists when its multiplicative constant is increased. -/
theorem DualHeightSampleBound.mono_const {x : Scale} {p : DualHeightParameters} {ι : Type*}
    {S : DualHeightSamples x p ι} {ε C D : ℝ} (h : DualHeightSampleBound S ε C) (hCD : C ≤ D) :
    DualHeightSampleBound S ε D := by
  have hX : 0 < x.X := by linarith [x.two_le]
  refine ⟨fun q => (h.1 q).trans (mul_le_mul_of_nonneg_right hCD (Real.rpow_nonneg hX.le _)),
    fun k z hk hkX hz hz' => (h.2 k z hk hkX hz hz').trans ?_⟩
  exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hCD (Real.rpow_nonneg hX.le _)) (by positivity)

/-- Both counts in (DLV-E48), uniformly over the height of each signal. -/
theorem hasDualHeightSampleBounds_of_samplingTruncation (p : DualHeightParameters) (f g : ArcSignal)
    (hf : f.HasArcBounds) (hg : g.HasArcBounds)
    (hfTrunc : f.HasSamplingTruncation) (hgTrunc : g.HasSamplingTruncation) :
    HasDualHeightSampleBounds p f g := by
  intro ε hε
  obtain ⟨C, X₁, hC, hX₁, hF⟩ := dualHeightSampleBounds_single p f hf hfTrunc ε hε
  obtain ⟨D, X₂, hD, _, hG⟩ := dualHeightSampleBounds_single p g hg hgTrunc ε hε
  refine ⟨max C D, max X₁ X₂, hC.trans_le (le_max_left _ _), hX₁.trans (le_max_left _ _), ?_⟩
  intro x ι S hx hLarge
  rcases le_total S.layer.a S.layer.b with h | h
  · refine (hF x S ((le_max_left _ _).trans hx) ?_).mono_const (le_max_left _ _)
    intro i hi
    simpa only [min_eq_left h] using (hLarge i hi).1
  · refine (hG x S ((le_max_right _ _).trans hx) ?_).mono_const (le_max_right _ _)
    intro i hi
    simpa only [min_eq_right h] using (hLarge i hi).2

end LeanGoldbach
