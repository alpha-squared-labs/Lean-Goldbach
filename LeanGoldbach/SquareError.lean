/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.QuarticComparison
import LeanGoldbach.ArcMoments
import LeanGoldbach.FoldedSampling

/-! The major and minor parts of the square error in (DLV-E12). -/

noncomputable section

open Finset MeasureTheory
open scoped BigOperators

namespace LeanGoldbach
/-- Some offset at a reduced fraction of denominator q has signal difference above the given height. -/
def hasLargeDifference (x : Scale) (f g : ArcSignal) (height : ℝ) (q : ℕ) : Prop :=
  ∃ a ∈ reducedNumerators q, ∃ β : ℝ, |β| ≤ x.dirichletRadius q ∧
    height < ‖f.value x (arcPoint q a β) - g.value x (arcPoint q a β)‖
/-- Denominators in the dyadic block beyond the layer cutoff carrying a large difference. -/
def largeDifferenceDenominators (x : Scale) (f g : ArcSignal) (s : SamplingParameters) (layer : HeightLayer s) (Q : ℝ) : Finset ℕ := by
  classical
  exact (Icc 1 x.D).filter (fun q =>
    x.sampleDenominatorCutoff layer < (q : ℝ) ∧ Q ≤ (q : ℝ) ∧ (q : ℝ) < 2 * Q ∧
      hasLargeDifference x f g (x.sampleHeight layer) q)
/-- Bound the count of large-difference denominators in one block by the layer cutoff. -/
theorem largeDifferenceDenominators_bound (s : SamplingParameters) (f g : ArcSignal)
    (hFolded : HasFoldedLargeValues s f g) (hApproximation : HasSampleApproximation s f g) :
    ∃ X₀ : ℝ, 2 ≤ X₀ ∧ ∀ (x : Scale) (layer : HeightLayer s) (Q : ℝ),
      X₀ ≤ x.X → x.sampleDenominatorCutoff layer ≤ Q → Q ≤ x.D →
      ((largeDifferenceDenominators x f g s layer Q).card : ℝ) < x.sampleDenominatorCutoff layer := by
  classical
  obtain ⟨η, ρ, hη, hρ, hApprox⟩ := hApproximation
  obtain ⟨C₁, X₁, hC₁, hX₁, hFold⟩ := hFolded η hη
  obtain ⟨C₂, X₂, hC₂, _, hCompare⟩ := hApprox C₁ hC₁
  have hsmall : ∀ᶠ X : ℝ in Filter.atTop, C₂ * X ^ (-ρ) < 1 :=
    (((tendsto_rpow_neg_atTop hρ).const_mul C₂).eventually_lt_const (show C₂ * 0 < 1 by simp))
  obtain ⟨X₃, hX₃⟩ := Filter.eventually_atTop.mp hsmall
  refine ⟨max X₁ (max X₂ X₃), hX₁.trans (le_max_left _ _), ?_⟩
  intro x layer Q hx hQ hQD
  let bad := largeDifferenceDenominators x f g s layer Q
  have hdata : ∀ q ∈ bad, q ≤ x.D ∧ x.sampleDenominatorCutoff layer < (q : ℝ) ∧ Q ≤ (q : ℝ) ∧ (q : ℝ) < 2 * Q ∧
      ∃ a ∈ reducedNumerators q, ∃ β : ℝ, |β| ≤ x.dirichletRadius q ∧
        x.sampleHeight layer < ‖f.value x (arcPoint q a β) - g.value x (arcPoint q a β)‖ := by
    intro q hq
    obtain ⟨hq, hy, hlow, hhigh, hpoint⟩ := Finset.mem_filter.mp hq
    exact ⟨(Finset.mem_Icc.mp hq).2, hy, hlow, hhigh, hpoint⟩
  have hwitness (q : ℕ) : ∃ a : ℕ, ∃ β : ℝ, q ∈ bad → a ∈ reducedNumerators q ∧
      |β| ≤ x.dirichletRadius q ∧
        x.sampleHeight layer < ‖f.value x (arcPoint q a β) - g.value x (arcPoint q a β)‖ := by
    by_cases hq : q ∈ bad
    · obtain ⟨a, ha, β, hβ, hlarge⟩ := (hdata q hq).2.2.2.2
      exact ⟨a, β, fun _ => ⟨ha, hβ, hlarge⟩⟩
    · exact ⟨0, 0, fun h => (hq h).elim⟩
  choose a β hw using hwitness
  let samples : FareySamples x s :=
    { layer := layer
      denominators := bad
      blockScale := Q
      scale_ge := hQ
      scale_le := hQD
      numerator := a
      offset := β
      bounds := fun q hq =>
        let ⟨hD, hY, hlo, hhi, _⟩ := hdata q hq
        ⟨hY, hD, hlo, hhi, (hw q hq).1, (hw q hq).2.1⟩ }
  have hlarge : samples.largeAtSamples (f.value x) (g.value x) := by
    intro q hq
    have hdiff := (hw q hq).2.2
    change x.sampleHeight layer < ‖f.value x (samples.point q) - g.value x (samples.point q)‖ at hdiff
    have htriangle := norm_sub_le (f.value x (samples.point q)) (g.value x (samples.point q))
    have hF := le_max_left ‖f.value x (samples.point q)‖ ‖g.value x (samples.point q)‖
    have hT := le_max_right ‖f.value x (samples.point q)‖ ‖g.value x (samples.point q)‖
    linarith
  change (samples.card : ℝ) < x.sampleDenominatorCutoff layer
  by_contra! hcard
  have hfold := hFold x samples ((le_max_left _ _).trans hx) hlarge
  have hcomp := hCompare x samples ((le_max_left _ _).trans ((le_max_right _ _).trans hx)) hcard hfold
  have hsum : (samples.card : ℝ) * x.sampleHeight layer ≤ samples.errorSum (f.value x) (g.value x) := by
    unfold FareySamples.errorSum FareySamples.card
    rw [show (samples.denominators.card : ℝ) * x.sampleHeight layer = ∑ _ ∈ samples.denominators, x.sampleHeight layer by
      simp [nsmul_eq_mul]]
    exact Finset.sum_le_sum (fun q hq => (hw q hq).2.2.le)
  have hpos : 0 < (samples.card : ℝ) * x.sampleHeight layer := by
    have hX : 0 < x.X := by linarith [x.two_le]
    have hY : 0 < x.sampleDenominatorCutoff layer := Real.rpow_pos_of_pos hX _
    have hK : 0 < x.sampleHeight layer := Real.rpow_pos_of_pos hX _
    exact mul_pos (hY.trans_le hcard) hK
  have hsmallX := hX₃ x.X ((le_max_right _ _).trans ((le_max_right _ _).trans hx))
  have hle : (samples.card : ℝ) * x.sampleHeight layer ≤ ((samples.card : ℝ) * x.sampleHeight layer) * (C₂ * x.X ^ (-ρ)) := by
    convert hsum.trans hcomp using 1
    ring
  exact (not_le_of_gt (mul_lt_of_lt_one_right hpos hsmallX)) hle
/-- All Dirichlet denominators with at least one difference exceeding the given height. -/
def largeDifferenceDenominatorsAtHeight (x : Scale) (f g : ArcSignal) (H : ℝ) : Finset ℕ := by
  classical
  exact (Icc 1 x.D).filter (hasLargeDifference x f g H)

/-- Include the low denominators and sum the high denominators over the dyadic blocks. -/
theorem largeDifferenceDenominatorsAtHeight_bound (s : SamplingParameters) (f g : ArcSignal)
    (hFolded : HasFoldedLargeValues s f g) (hApproximation : HasSampleApproximation s f g) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ (x : Scale) (layer : HeightLayer s), X₀ ≤ x.X →
      ((largeDifferenceDenominatorsAtHeight x f g (x.sampleHeight layer)).card : ℝ) ≤
        C * x.log * x.sampleDenominatorCutoff layer := by
  classical
  obtain ⟨X₀, hX₀, hBlock⟩ := largeDifferenceDenominators_bound s f g hFolded hApproximation
  have hlog₂ : 0 < Real.log 2 := Real.log_pos (by norm_num)
  refine ⟨2 / Real.log 2, X₀, by positivity, hX₀, ?_⟩
  intro x layer hx
  let R := x.sampleDenominatorCutoff layer
  have hX : 1 ≤ x.X := by linarith [x.two_le]
  have hX₀' : 0 < x.X := zero_lt_one.trans_le hX
  have hR : 1 ≤ R := by
    apply Real.one_le_rpow hX
    unfold HeightLayer.denominatorSaving
    linarith [s.delta_lt, layer.a_nonneg]
  have hR₀ : 0 < R := zero_lt_one.trans_le hR
  obtain ⟨k, hk, hcover⟩ := dyadic_cover x.X hX
  let Q (j : ℕ) := R * 2 ^ j
  let B (j : ℕ) := if Q j ≤ (x.D : ℝ) then largeDifferenceDenominators x f g s layer (Q j) else ∅
  let S := Icc 1 ⌊R⌋₊
  let T := (range (k + 1)).biUnion B
  have hsubset : largeDifferenceDenominatorsAtHeight x f g (x.sampleHeight layer) ⊆ S ∪ T := by
    intro q hq
    obtain ⟨hqI, hlarge⟩ := Finset.mem_filter.mp hq
    by_cases hqR : (q : ℝ) ≤ R
    · exact Finset.mem_union_left _ (Finset.mem_Icc.mpr ⟨(Finset.mem_Icc.mp hqI).1, Nat.le_floor hqR⟩)
    have hqD : (q : ℝ) ≤ (x.D : ℝ) := by exact_mod_cast (Finset.mem_Icc.mp hqI).2
    have hqX := (hqD.trans x.D_le_sqrt).trans x.sqrt_le_X
    have hqratio : (q : ℝ) / R ≤ x.X :=
      (div_le_iff₀ hR₀).2 (hqX.trans (le_mul_of_one_le_right hX₀'.le hR))
    obtain ⟨j, hj, hj₁, hj₂⟩ := hcover ((q : ℝ) / R)
      ⟨(le_div_iff₀ hR₀).2 (by linarith), hqratio⟩
    have hqEq : R * ((q : ℝ) / R) = q := by field_simp
    have hQlo : Q j ≤ q := (mul_le_mul_of_nonneg_left hj₁ hR₀.le).trans_eq hqEq
    have hQhi : (q : ℝ) < 2 * Q j := by
      calc
        (q : ℝ) = R * ((q : ℝ) / R) := hqEq.symm
        _ < R * (2 * 2 ^ j) := mul_lt_mul_of_pos_left hj₂ hR₀
        _ = _ := by dsimp [Q]; ring
    have hQD := hQlo.trans hqD
    apply Finset.mem_union_right
    refine Finset.mem_biUnion.mpr ⟨j, hj, ?_⟩
    rw [show B j = largeDifferenceDenominators x f g s layer (Q j) from ite_eq_left hQD]
    exact Finset.mem_filter.mpr ⟨hqI, lt_of_not_ge hqR, hQlo, hQhi, hlarge⟩
  have hS : (S.card : ℝ) ≤ R := by
    have hc : S.card ≤ ⌊R⌋₊ := by dsimp [S]; rw [Nat.card_Icc]; omega
    exact (Nat.cast_le.mpr hc).trans (Nat.floor_le hR₀.le)
  have hT : (T.card : ℝ) ≤ (k + 1 : ℝ) * R := by
    have hcount (j : ℕ) : ((B j).card : ℝ) ≤ R := by
      by_cases hj : Q j ≤ (x.D : ℝ)
      · rw [show B j = largeDifferenceDenominators x f g s layer (Q j) from ite_eq_left hj]
        exact (hBlock x layer (Q j) hx (le_mul_of_one_le_right hR₀.le (one_le_pow₀ (by norm_num))) hj).le
      · simp [B, hj, hR₀.le]
    calc
      _ ≤ (∑ j ∈ range (k + 1), ((B j).card : ℝ)) := by
        exact_mod_cast (Finset.card_biUnion_le (s := range (k + 1)) (t := B))
      _ ≤ ∑ _ ∈ range (k + 1), R := Finset.sum_le_sum (fun j _ => hcount j)
      _ = _ := by simp [nsmul_eq_mul]
  have hlogX : x.log = Real.log 2 + Real.log x.X := by
    rw [Scale.log, Real.log_mul (by norm_num) hX₀'.ne']
  have hklog := Real.log_le_log (by positivity : 0 < (2 : ℝ) ^ k) hk
  rw [Real.log_pow] at hklog
  have hk' : (k + 1 : ℝ) ≤ x.log / Real.log 2 := by
    apply (le_div_iff₀ hlog₂).2
    linarith
  have hlog : 1 ≤ x.log / Real.log 2 := by linarith [Nat.cast_nonneg (α := ℝ) k]
  calc
    _ ≤ (S.card : ℝ) + T.card := by
      exact_mod_cast (Finset.card_le_card hsubset).trans (Finset.card_union_le S T)
    _ ≤ R + (k + 1 : ℝ) * R := add_le_add hS hT
    _ = (1 + (k + 1 : ℝ)) * R := by ring
    _ ≤ ((2 / Real.log 2) * x.log) * R := by
      apply mul_le_mul_of_nonneg_right _ hR₀.le
      linarith [show 2 / Real.log 2 * x.log = 2 * (x.log / Real.log 2) by ring]

/-- The height-squared cost of the large-difference denominators in one layer. -/
theorem largeDifferenceDenominators_heightBudget (s : SamplingParameters) (f g : ArcSignal)
    (hFolded : HasFoldedLargeValues s f g) (hApproximation : HasSampleApproximation s f g) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ (x : Scale) (layer : HeightLayer s), X₀ ≤ x.X →
      x.sampleHeight layer ^ 2 *
          ((largeDifferenceDenominatorsAtHeight x f g (x.sampleHeight layer)).card : ℝ) ≤
        C * x.log * x.X ^ (2 - s.delta) := by
  obtain ⟨C, X₀, hC, hX₀, h⟩ := largeDifferenceDenominatorsAtHeight_bound s f g hFolded hApproximation
  refine ⟨C, X₀, hC, hX₀, fun x layer hx => ?_⟩
  calc
    _ ≤ x.sampleHeight layer ^ 2 * (C * x.log * x.sampleDenominatorCutoff layer) :=
      mul_le_mul_of_nonneg_left (h x layer hx) (sq_nonneg _)
    _ = C * x.log * (x.sampleHeight layer ^ 2 * x.sampleDenominatorCutoff layer) := by ring
    _ = _ := by rw [x.sampleHeight_sq_mul_cutoff layer]
/-- Uniform bound for height squared times the number of large-difference denominators. -/
def HasHeightBudget (s : SamplingParameters) (f g : ArcSignal) : Prop :=
  ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ (x : Scale) (H : ℝ), X₀ ≤ x.X →
    x.sampleHeight (HeightLayer.lowest s) ≤ H → H ≤ x.sampleHeight (HeightLayer.highest s) →
    H ^ 2 * ((largeDifferenceDenominatorsAtHeight x f g H).card : ℝ) ≤
      C * x.log * x.X ^ (2 - s.delta)
/-- The height budget depends only on the difference of the two signals. -/
theorem HasHeightBudget.congr {s : SamplingParameters} {f g f' g' : ArcSignal}
    (h : HasHeightBudget s f g)
    (hDifference : ∀ x θ, f'.value x θ - g'.value x θ = f.value x θ - g.value x θ) :
    HasHeightBudget s f' g' := by
  obtain ⟨C, X₀, hC, hX₀, hCount⟩ := h
  refine ⟨C, X₀, hC, hX₀, fun x H hx hlo hhi => ?_⟩
  have hSame :
      largeDifferenceDenominatorsAtHeight x f' g' H = largeDifferenceDenominatorsAtHeight x f g H := by
    ext q
    simp only [largeDifferenceDenominatorsAtHeight, Finset.mem_filter, hasLargeDifference, hDifference]
  rw [hSame]
  exact hCount x H hx hlo hhi
/-- Deduce the height budget from folded large-value counts and sampled approximation. -/
theorem largeDifferenceDenominators_heightIntervalBudget (s : SamplingParameters) (f g : ArcSignal)
    (hFolded : HasFoldedLargeValues s f g) (hApproximation : HasSampleApproximation s f g) :
    HasHeightBudget s f g := by
  obtain ⟨C, X₀, hC, hX₀, h⟩ := largeDifferenceDenominators_heightBudget s f g hFolded hApproximation
  refine ⟨C, X₀, hC, hX₀, fun x H hx hlo hhi => ?_⟩
  obtain ⟨layer, rfl⟩ := x.exists_sampleHeight s hlo hhi
  exact h x layer hx
/-- Bound the squared norm of a sum by twice the sum of the squares. -/
private theorem norm_add_sq_le_two (z w : ℂ) : ‖z + w‖ ^ 2 ≤ 2 * (‖z‖ ^ 2 + ‖w‖ ^ 2) := by
  refine (pow_le_pow_left₀ (norm_nonneg _) (norm_add_le _ _) 2).trans ?_
  nlinarith [sq_nonneg (‖z‖ - ‖w‖)]
/-- Bound the squared norm of a difference by twice the sum of the squares. -/
private theorem norm_sub_sq_le_two (z w : ℂ) : ‖z - w‖ ^ 2 ≤ 2 * (‖z‖ ^ 2 + ‖w‖ ^ 2) := by
  simpa only [sub_eq_add_neg, norm_neg] using norm_add_sq_le_two z (-w)
/-- A nonnegative bounded measurable real function is integrable on a bounded closed interval. -/
private theorem integrableOn_Icc_of_nonneg_bdd {f : ℝ → ℝ} {l u M : ℝ} (hf : Measurable f)
    (h : ∀ t ∈ Set.Icc l u, 0 ≤ f t ∧ f t ≤ M) : IntegrableOn f (Set.Icc l u) := by
  apply Measure.integrableOn_of_bounded (M := M) (by simp [Real.volume_Icc]) hf.aestronglyMeasurable
  exact (ae_restrict_mem measurableSet_Icc).mono (fun t ht => by
    rw [Real.norm_of_nonneg (h t ht).1]
    exact (h t ht).2)
/-- Assign weights to denominators which control the squared minor-arc differences within the total height budget. -/
private theorem heightWeights (x : Scale) (s : SamplingParameters) (f g : ArcSignal) (η C K : ℝ)
    (hη : 0 ≤ η) (hC : 0 ≤ C) (hK : 0 ≤ K)
    (hlog : x.log ≤ x.X ^ η) (hlog₂ : x.log ^ 2 ≤ x.X ^ η)
    (hcount : ∀ H : ℝ, x.sampleHeight (HeightLayer.lowest s) ≤ H → H ≤ x.sampleHeight (HeightLayer.highest s) →
      H ^ 2 * ((largeDifferenceDenominatorsAtHeight x f g H).card : ℝ) ≤ C * x.log * x.X ^ (2 - s.delta))
    (hSup : ∀ q ∈ Icc 1 x.D, ∀ a ∈ reducedNumerators q, ∀ β ∈ minorArcOffsets x q a,
      ‖f.value x (arcPoint q a β) - g.value x (arcPoint q a β)‖ ^ 2 ≤
        K * x.X ^ (3 / 2 + 2 * η)) :
    ∃ W : ℕ → ℝ, (∀ q, 0 ≤ W q) ∧
      (∑ q ∈ Icc 1 x.D, W q) ≤ (4 + 16 * (C / Real.log 2) + K * C) * x.X ^ (2 - s.delta + 3 * η) ∧
      ∀ q ∈ Icc 1 x.D, ∀ a ∈ reducedNumerators q, ∀ β ∈ minorArcOffsets x q a,
        ‖f.value x (arcPoint q a β) - g.value x (arcPoint q a β)‖ ^ 2 ≤ W q := by
  classical
  let L := x.sampleHeight (HeightLayer.lowest s)
  let U := x.sampleHeight (HeightLayer.highest s)
  let D := Icc 1 x.D
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hX : 0 < x.X := zero_lt_one.trans_le hX₁
  have hL : 0 < L := Real.rpow_pos_of_pos hX _
  have hU : 0 < U := Real.rpow_pos_of_pos hX _
  have hL₂ : L ^ 2 = x.X ^ (3 / 2 - s.delta) := x.sampleHeight_sq (HeightLayer.lowest s)
  have hU₂ : U ^ 2 = x.X ^ (3 / 2 : ℝ) := by
    simpa [U, HeightLayer.highest] using x.sampleHeight_sq (HeightLayer.highest s)
  have hratio : U / L = x.X ^ (s.delta / 2) := by
    dsimp only [U, L, Scale.sampleHeight, HeightLayer.highest, HeightLayer.lowest]
    rw [← Real.rpow_sub hX]
    congr 1
    ring
  have hratio₁ : 1 ≤ U / L := by rw [hratio]; exact Real.one_le_rpow hX₁ (by linarith [s.delta_pos])
  have hratioX : U / L ≤ x.X := calc
    _ = x.X ^ (s.delta / 2) := hratio
    _ ≤ x.X ^ (1 : ℝ) := Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith [s.delta_lt])
    _ = x.X := Real.rpow_one _
  have hLU : L ≤ U := by simpa using (le_div_iff₀ hL).mp hratio₁
  obtain ⟨k, hk, hcover⟩ := dyadic_cover (U / L) hratio₁
  let H (j : ℕ) := L * (2 : ℝ) ^ j
  let w (t : ℝ) (q : ℕ) := if q ∈ largeDifferenceDenominatorsAtHeight x f g t then t ^ 2 else 0
  let W (q : ℕ) := 4 * L ^ 2 + 16 * (∑ j ∈ range (k + 1), w (H j) q) + K * x.X ^ (2 * η) * w U q
  have hw (t : ℝ) (q : ℕ) : 0 ≤ w t q := by unfold w; split_ifs <;> positivity
  have hsumw (q : ℕ) : 0 ≤ ∑ j ∈ range (k + 1), w (H j) q := Finset.sum_nonneg (fun _ _ => hw _ _)
  have htop (q : ℕ) : 0 ≤ K * x.X ^ (2 * η) * w U q := mul_nonneg (by positivity) (hw _ _)
  have hbase (q : ℕ) : 0 ≤ 4 * L ^ 2 + 16 * (∑ j ∈ range (k + 1), w (H j) q) :=
    add_nonneg (by positivity) (mul_nonneg (by norm_num) (hsumw q))
  refine ⟨W, fun q => add_nonneg (hbase q) (htop q), ?_, ?_⟩
  · have hwSum (t : ℝ) : (∑ q ∈ D, w t q) = t ^ 2 * ((largeDifferenceDenominatorsAtHeight x f g t).card : ℝ) := by
      have hfilter : D.filter (fun q => q ∈ largeDifferenceDenominatorsAtHeight x f g t) =
          largeDifferenceDenominatorsAtHeight x f g t := by
        ext q
        simp only [D, largeDifferenceDenominatorsAtHeight, Finset.mem_filter]
        tauto
      dsimp only [w]
      rw [← Finset.sum_filter, hfilter]
      simp [nsmul_eq_mul, mul_comm]
    have hcard : D.card = x.D := by dsimp [D]; rw [Nat.card_Icc]; omega
    have hsum : ∑ q ∈ D, W q = 4 * (L ^ 2 * (x.D : ℝ)) +
        16 * (∑ j ∈ range (k + 1), ∑ q ∈ D, w (H j) q) + K * x.X ^ (2 * η) * (∑ q ∈ D, w U q) := by
      simp only [W, Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_const, nsmul_eq_mul, hcard]
      rw [Finset.sum_comm (s := D) (t := range (k + 1))]
      ring
    have hHt (j : ℕ) (hj : j ∈ range (k + 1)) : L ≤ H j ∧ H j ≤ U := by
      refine ⟨le_mul_of_one_le_right hL.le (one_le_pow₀ (by norm_num)), ?_⟩
      have hp : (2 : ℝ) ^ j ≤ (2 : ℝ) ^ k :=
        pow_le_pow_right₀ (by norm_num) (Nat.le_of_lt_succ (Finset.mem_range.mp hj))
      change L * (2 : ℝ) ^ j ≤ U
      rw [mul_comm]
      exact (le_div_iff₀ hL).mp (hp.trans hk)
    have hlogTwo : 0 < Real.log 2 := Real.log_pos (by norm_num)
    have hklog := Real.log_le_log (by positivity : 0 < (2 : ℝ) ^ k) (hk.trans hratioX)
    rw [Real.log_pow] at hklog
    have hlogX : x.log = Real.log 2 + Real.log x.X := by
      rw [Scale.log, Real.log_mul (by norm_num) hX.ne']
    have hk' : (k + 1 : ℝ) ≤ x.log / Real.log 2 := by
      apply (le_div_iff₀ hlogTwo).2
      linarith
    have hlog₀ : 0 ≤ x.log := Real.log_nonneg (by linarith [x.two_le] : 1 ≤ 2 * x.X)
    let P := x.X ^ (2 - s.delta)
    let P' := x.X ^ (2 - s.delta + 3 * η)
    have hpow (r : ℝ) (hr : r ≤ 3 * η) : P * x.X ^ r ≤ P' := by
      dsimp only [P, P']
      rw [← Real.rpow_add hX]
      exact Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith)
    have hlo : L ^ 2 * (x.D : ℝ) ≤ P' := calc
      _ ≤ L ^ 2 * Real.sqrt x.X := mul_le_mul_of_nonneg_left x.D_le_sqrt (sq_nonneg _)
      _ = P := by rw [hL₂, Real.sqrt_eq_rpow, ← Real.rpow_add hX]; congr 1; ring
      _ ≤ _ := by simpa using hpow 0 (by linarith)
    have hmid : (∑ j ∈ range (k + 1), ∑ q ∈ D, w (H j) q) ≤ (C / Real.log 2) * P' := calc
      _ ≤ ∑ _ ∈ range (k + 1), C * x.log * P := Finset.sum_le_sum fun j hj => by
        rw [hwSum]
        exact hcount _ (hHt j hj).1 (hHt j hj).2
      _ = (k + 1 : ℝ) * (C * x.log * P) := by simp [nsmul_eq_mul]
      _ ≤ (x.log / Real.log 2) * (C * x.log * P) := mul_le_mul_of_nonneg_right hk' (by positivity)
      _ = (C / Real.log 2) * (P * x.log ^ 2) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left
        ((mul_le_mul_of_nonneg_left hlog₂ (by positivity : 0 ≤ P)).trans (hpow η (by linarith))) (by positivity)
    have hhi : K * x.X ^ (2 * η) * (∑ q ∈ D, w U q) ≤ K * C * P' := calc
      _ ≤ K * x.X ^ (2 * η) * (C * x.log * P) := by
        rw [hwSum]
        exact mul_le_mul_of_nonneg_left (hcount U hLU le_rfl) (by positivity)
      _ ≤ K * x.X ^ (2 * η) * (C * x.X ^ η * P) := by gcongr
      _ = K * C * (P * x.X ^ (3 * η)) := by
        rw [show 3 * η = 2 * η + η by ring, Real.rpow_add hX (2 * η) η]
        ring
      _ ≤ _ := mul_le_mul_of_nonneg_left (hpow _ le_rfl) (by positivity)
    rw [hsum]
    calc
      _ ≤ 4 * P' + 16 * ((C / Real.log 2) * P') + K * C * P' :=
        add_le_add (add_le_add (mul_le_mul_of_nonneg_left hlo (by norm_num))
          (mul_le_mul_of_nonneg_left hmid (by norm_num))) hhi
      _ = _ := by dsimp [P']; ring
  · intro q hq a ha β hβ
    let v := ‖f.value x (arcPoint q a β) - g.value x (arcPoint q a β)‖
    have hv₀ : 0 ≤ v := norm_nonneg _
    have hmem (t : ℝ) (ht : t < v) : q ∈ largeDifferenceDenominatorsAtHeight x f g t :=
      Finset.mem_filter.mpr ⟨hq, a, ha, β, hβ.1, ht⟩
    change v ^ 2 ≤ W q
    by_cases hvL : v ≤ 2 * L
    · have hsmall := pow_le_pow_left₀ hv₀ hvL 2
      dsimp only [W]
      nlinarith only [hsmall, hsumw q, htop q]
    by_cases hvU : v ≤ U
    · have ht : v / (2 * L) ∈ Set.Icc 1 (U / L) := by
        refine ⟨(le_div_iff₀ (by positivity)).2 (by linarith), ?_⟩
        calc
          _ ≤ v / L := div_le_div_of_nonneg_left hv₀ hL (by linarith)
          _ ≤ _ := div_le_div_of_nonneg_right hvU hL.le
      obtain ⟨j, hj, hjlo, hjhi⟩ := hcover (v / (2 * L)) ht
      have hlo := (le_div_iff₀ (by positivity : 0 < 2 * L)).mp hjlo
      have hhi := (div_lt_iff₀ (by positivity : 0 < 2 * L)).mp hjhi
      have hjv : H j < v := by
        dsimp [H]
        nlinarith only [hlo, mul_pos hL (show 0 < (2 : ℝ) ^ j by positivity)]
      have hvj : v ≤ 4 * H j := by dsimp [H]; nlinarith only [hhi]
      have hsingle := Finset.single_le_sum (f := fun i => w (H i) q) (fun i _ => hw (H i) q) hj
      rw [show w (H j) q = H j ^ 2 from ite_eq_left (hmem _ hjv)] at hsingle
      dsimp only [W]
      nlinarith only [pow_le_pow_left₀ hv₀ hvj 2, hsingle, sq_nonneg L, htop q]
    · calc
        _ ≤ K * x.X ^ (3 / 2 + 2 * η) := hSup q hq a ha β hβ
        _ = K * x.X ^ (2 * η) * w U q := by
          rw [show w U q = U ^ 2 from ite_eq_left (hmem _ (lt_of_not_ge hvU)), hU₂,
            Real.rpow_add hX (3 / 2) (2 * η)]
          ring
        _ ≤ W q := le_add_of_nonneg_left (hbase q)
/-- Difference of the squares of two circle signals at one scale. -/
def arcSquareDifference (x : Scale) (f g : ArcSignal) (θ : Circle) : ℂ :=
  f.value x θ ^ 2 - g.value x θ ^ 2
/-- Square the local references and assemble them on the major arcs. -/
def arcMajorSquare (x : Scale) (f : ArcSignal) : Circle → ℂ :=
  piecewiseReference x.Q0 x.majorRadius (fun q β => f.reference x q β ^ 2)
/-- Subtract the major-arc reference difference from the actual difference of signal squares. -/
def arcSquareError (x : Scale) (f g : ArcSignal) (θ : Circle) : ℂ :=
  arcSquareDifference x f g θ - (arcMajorSquare x f θ - arcMajorSquare x g θ)
/-- Difference of the squared Mangoldt and quartic prime signals. -/
abbrev squareDifference (x : Scale) (s : Savings) :=
  arcSquareDifference x mangoldtSignal (quarticSignal s)
/-- Piecewise major-arc square of the Mangoldt reference. -/
abbrev mangoldtMajorSquare (x : Scale) := arcMajorSquare x mangoldtSignal
/-- Piecewise major-arc square of the quartic reference. -/
abbrev quarticMajorSquare (x : Scale) (s : Savings) := arcMajorSquare x (quarticSignal s)
/-- Whole-circle error after replacing the two squared signals on the major arcs. -/
abbrev circleError (x : Scale) (s : Savings) := arcSquareError x mangoldtSignal (quarticSignal s)
/-- The piecewise squared major-arc reference belongs to each indicated Lᵖ space. -/
theorem majorSquare_memLp (x : Scale) (hX : 16 ≤ x.X) {f : Circle → ℂ} {ref : ℕ → ℝ → ℂ}
    {ε C : ℝ} (hC : 0 < C) (href : ∀ q, Measurable (ref q)) (h : ArcBounds x f ref ε C)
    (p : ENNReal) :
    MemLp (piecewiseReference x.Q0 x.majorRadius (fun q β => ref q β ^ 2)) p circleMeasure := by
  have hX₀ : 0 < x.X := by linarith
  have hMeas := measurable_piecewiseReference x.Q0 x.majorRadius (fun q β => ref q β ^ 2)
    (fun q hq => x.majorRadius_lt_half hX (Finset.mem_Icc.mp hq).1) (fun q => (href q).pow_const 2)
  apply MemLp.of_bound hMeas.aestronglyMeasurable ((C * x.X ^ (1 + ε)) ^ 2)
  refine Filter.Eventually.of_forall (fun θ => ?_)
  by_cases hθ : θ ∈ x.majorArcs
  · obtain ⟨q, hq, a, ha, β, hβ, rfl⟩ := hθ
    have hq₁ := (Finset.mem_Icc.mp hq).1
    have hq₁' : (1 : ℝ) ≤ q := by exact_mod_cast hq₁
    have hqX : (q : ℝ) ≤ 2 * x.X := by
      calc
        _ ≤ (x.Q0 : ℝ) := by exact_mod_cast (Finset.mem_Icc.mp hq).2
        _ ≤ x.X ^ (1 / 3 : ℝ) := Nat.floor_le (Real.rpow_nonneg hX₀.le _)
        _ ≤ x.X ^ (1 : ℝ) := Real.rpow_le_rpow_of_exponent_le (by linarith) (by norm_num)
        _ ≤ _ := by rw [Real.rpow_one]; linarith
    let H := 1 + x.X * |β|
    have hH : 1 ≤ H := by dsimp [H]; linarith [mul_nonneg hX₀.le (abs_nonneg β)]
    have hBand : β ∈ arcBand x H :=
      ⟨hβ.trans ((x.majorRadius_lt_half hX hq₁).le.trans (by norm_num)), le_rfl, by linarith⟩
    change ‖piecewiseReference x.Q0 x.majorRadius (fun q β => ref q β ^ 2) (arcPoint q a β)‖ ≤ _
    rw [piecewiseReference_eq_of_arcPoint x hX _ hq ha hβ, norm_pow]
    refine pow_le_pow_left₀ (norm_nonneg _) ((h q H hq₁ hqX hH).1 β hBand |>.trans ?_) 2
    exact div_le_self (by positivity) (one_le_mul_of_one_le_of_one_le hq₁' hH)
  · rw [piecewiseReference_eq_zero_of_mem_minorArcs x _ hθ, norm_zero]
    positivity
/-- Arc bounds give Lᵖ membership for the difference-of-squares error on the whole circle. -/
theorem arcSquareError_memLp_of_arcBounds (x : Scale) (f g : ArcSignal) (hX : 16 ≤ x.X)
    {η A B : ℝ} (hA : 0 < A) (hB : 0 < B)
    (hArcF : ArcBounds x (f.value x) (f.reference x) η A)
    (hArcT : ArcBounds x (g.value x) (g.reference x) η B)
    (p : ENNReal) : MemLp (arcSquareError x f g) p circleMeasure := by
  have hMF : MemLp (arcMajorSquare x f) p circleMeasure :=
    majorSquare_memLp x hX hA (f.measurable_reference x) hArcF p
  have hMT : MemLp (arcMajorSquare x g) p circleMeasure :=
    majorSquare_memLp x hX hB (g.measurable_reference x) hArcT p
  have hsquare (f : Circle → ℂ) (hf : Continuous f) : MemLp (fun θ => f θ ^ 2) p circleMeasure :=
    (hf.pow 2).memLp_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  exact ((hsquare _ (f.continuous_value x)).sub (hsquare _ (g.continuous_value x))).sub
    (hMF.sub hMT)
/-- Weight the squared sum of local errors by the squared signal difference at the same offset. -/
def heightErrorIntegrand (x : Scale) (f g : ArcSignal) (q a : ℕ) (β : ℝ) : ℝ :=
  ‖f.value x (arcPoint q a β) - g.value x (arcPoint q a β)‖ ^ 2 *
    ‖arcError (f.value x) (f.reference x) q a β +
      arcError (g.value x) (g.reference x) q a β‖ ^ 2

set_option maxHeartbeats 600000 in
/-- In (DLV-E12), pay the error moment on each height layer using its own denominator budget. -/
theorem minorArc_heightErrorMoment (s : SamplingParameters) (f g : ArcSignal)
    (hLeft : f.HasArcBounds) (hRight : g.HasArcBounds) (hBudget : HasHeightBudget s f g)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ x : Scale, X₀ ≤ x.X →
      (∀ q ∈ Icc 1 x.D, ∀ a ∈ reducedNumerators q,
        IntegrableOn (heightErrorIntegrand x f g q a) (minorArcOffsets x q a)) ∧
      (∑ q ∈ Icc 1 x.D, ∑ a ∈ reducedNumerators q,
        ∫ β in minorArcOffsets x q a, heightErrorIntegrand x f g q a β) ≤
        C * x.X ^ (5 / 2 - s.delta + ε) := by
  let η := ε / 4
  have hη : 0 < η := by dsimp [η]; positivity
  obtain ⟨A, XA, hA, hXA, hArcF⟩ := hLeft η hη
  obtain ⟨B, XB, hB, _, hArcT⟩ := hRight η hη
  obtain ⟨C, XC, hC, _, hCount⟩ := hBudget
  obtain ⟨XL, _, hLog⟩ := Scale.eventually_log_pow_le_rpow 1 η hη
  obtain ⟨XL₂, _, hLog₂⟩ := Scale.eventually_log_pow_le_rpow 2 η hη
  let K := 4 * ((3 * A + 3 * B) + ((2 * A) ^ 2 + (2 * B) ^ 2))
  have hK : 0 < K := by dsimp [K]; positivity
  have hlogTwo : 0 < Real.log 2 := Real.log_pos (by norm_num)
  let C' := 4 + 16 * (C / Real.log 2) + K * C
  refine ⟨12 * (A + B) * C', max XA (max XB (max XC (max XL XL₂))), by dsimp [C']; positivity,
    hXA.trans (le_max_left _ _), ?_⟩
  intro x hx
  simp only [max_le_iff] at hx
  obtain ⟨hxA, hxB, hxC, hxL, hxL₂⟩ := hx
  have hX : 0 < x.X := by linarith [x.two_le]
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  let F := f.value x
  let T := g.value x
  let M := f.reference x
  let V := g.reference x
  have hf : Measurable F := (f.continuous_value x).measurable
  have ht : Measurable T := (g.continuous_value x).measurable
  have hm (q : ℕ) : Measurable (M q) := f.measurable_reference x q
  have hv (q : ℕ) : Measurable (V q) := g.measurable_reference x q
  have hF (q : ℕ) (hq : q ∈ Icc 1 x.D) :=
    arcError_dirichletBounds x F M η A hA hf hm (hArcF x hxA) q (Finset.mem_Icc.mp hq).1 (Finset.mem_Icc.mp hq).2
  have hT (q : ℕ) (hq : q ∈ Icc 1 x.D) :=
    arcError_dirichletBounds x T V η B hB ht hv (hArcT x hxB) q (Finset.mem_Icc.mp hq).1 (Finset.mem_Icc.mp hq).2
  have hsup : ∀ q ∈ Icc 1 x.D, ∀ a ∈ reducedNumerators q, ∀ β ∈ minorArcOffsets x q a,
      ‖F (arcPoint q a β) - T (arcPoint q a β)‖ ^ 2 ≤ K * x.X ^ (3 / 2 + 2 * η) := by
    intro q hq a ha β hβ
    obtain ⟨hq₁, hqD⟩ := Finset.mem_Icc.mp hq
    let eF := arcError F M q a β
    let eT := arcError T V q a β
    have hdecomp : F (arcPoint q a β) - T (arcPoint q a β) = (eF - eT) + (M q β - V q β) := by
      dsimp only [eF, eT, arcError]
      ring
    let Y := x.X ^ (3 / 2 + 2 * η)
    have hPower : x.X ^ (3 / 2 + η) ≤ Y := Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith)
    have hEF : ‖eF‖ ^ 2 ≤ 3 * A * Y := ((hF q hq).1 a ha β hβ.1).trans
      (mul_le_mul_of_nonneg_left hPower (by positivity))
    have hET : ‖eT‖ ^ 2 ≤ 3 * B * Y := ((hT q hq).1 a ha β hβ.1).trans
      (mul_le_mul_of_nonneg_left hPower (by positivity))
    have hSq (z : ℂ) (c : ℝ) (hz : ‖z‖ ≤ 2 * c * x.X ^ (3 / 4 + η)) : ‖z‖ ^ 2 ≤ (2 * c) ^ 2 * Y := by
      refine (pow_le_pow_left₀ (norm_nonneg _) hz 2).trans_eq ?_
      dsimp only [Y]
      rw [mul_pow, ← Real.rpow_mul_natCast hX.le]
      congr 2
      push_cast
      ring
    have hMF := hSq (M q β) A (reference_le_on_minorArc hA (hArcF x hxA) hq₁ hqD ha hβ)
    have hVT := hSq (V q β) B (reference_le_on_minorArc hB (hArcT x hxB) hq₁ hqD ha hβ)
    rw [hdecomp]
    have hpair := norm_add_sq_le_two (eF - eT) (M q β - V q β)
    change ‖(eF - eT) + (M q β - V q β)‖ ^ 2 ≤ K * Y
    dsimp only [K]
    nlinarith only [hpair, norm_sub_sq_le_two eF eT, norm_sub_sq_le_two (M q β) (V q β), hEF, hET, hMF, hVT]
  obtain ⟨W, hW₀, hW, hPoint⟩ := heightWeights x s f g η C K hη.le hC.le hK.le
    (by simpa using hLog x hxL) (hLog₂ x hxL₂) (fun H => hCount x H hxC) hsup
  have hper (q : ℕ) (hq : q ∈ Icc 1 x.D) :
      (∀ a ∈ reducedNumerators q, IntegrableOn (heightErrorIntegrand x f g q a) (minorArcOffsets x q a)) ∧
      (∑ a ∈ reducedNumerators q, ∫ β in minorArcOffsets x q a, heightErrorIntegrand x f g q a β) ≤
        12 * (A + B) * x.X ^ (1 / 2 + η) * W q := by
    let I := Set.Icc (-x.dirichletRadius q) (x.dirichletRadius q)
    let E (a : ℕ) (β : ℝ) := ‖arcError F M q a β‖ ^ 2
    let E' (a : ℕ) (β : ℝ) := ‖arcError T V q a β‖ ^ 2
    have hweight₀ : 0 ≤ 2 * W q := mul_nonneg (by norm_num) (hW₀ q)
    have hterm (a : ℕ) (ha : a ∈ reducedNumerators q) :
        IntegrableOn (heightErrorIntegrand x f g q a) (minorArcOffsets x q a) ∧
        (∫ β in minorArcOffsets x q a, heightErrorIntegrand x f g q a β) ≤
          (2 * W q) * ((∫ β in I, E a β) + ∫ β in I, E' a β) := by
      let J := minorArcOffsets x q a
      have hsub : J ⊆ I := fun _ hb => abs_le.mp hb.1
      have hEF : IntegrableOn (E a) I := integrableOn_Icc_of_nonneg_bdd
        (((hf.comp (continuous_arcPoint q a).measurable).sub (hm q)).norm.pow_const 2)
        (fun β hb => ⟨sq_nonneg _, (hF q hq).1 a ha β (abs_le.mpr hb)⟩)
      have hET : IntegrableOn (E' a) I := integrableOn_Icc_of_nonneg_bdd
        (((ht.comp (continuous_arcPoint q a).measurable).sub (hv q)).norm.pow_const 2)
        (fun β hb => ⟨sq_nonneg _, (hT q hq).1 a ha β (abs_le.mpr hb)⟩)
      have hEI : IntegrableOn (fun β => (2 * W q) * (E a β + E' a β)) I :=
        (hEF.add hET).const_mul (2 * W q)
      have hNonneg (β : ℝ) : 0 ≤ (2 * W q) * (E a β + E' a β) := by
        dsimp only [E, E']; positivity
      have hG₀ (β : ℝ) : 0 ≤ heightErrorIntegrand x f g q a β := by unfold heightErrorIntegrand; positivity
      have hG : Measurable (heightErrorIntegrand x f g q a) := by
        have hφ := (continuous_arcPoint q a).measurable
        exact (((hf.comp hφ).sub (ht.comp hφ)).norm.pow_const 2).mul
          ((((hf.comp hφ).sub (hm q)).add ((ht.comp hφ).sub (hv q))).norm.pow_const 2)
      have hBnd : ∀ᵐ β ∂volume.restrict J, heightErrorIntegrand x f g q a β ≤ (2 * W q) * (E a β + E' a β) :=
        (ae_restrict_mem (measurableSet_minorArcOffsets x q a)).mono (fun β hb => by
          have h := mul_le_mul (hPoint q hq a ha β hb) (norm_add_sq_le_two (arcError F M q a β) (arcError T V q a β))
            (sq_nonneg _) (hW₀ q)
          simpa only [heightErrorIntegrand, E, E', mul_left_comm (W q) 2, mul_assoc] using h)
      refine ⟨(hEI.mono_set hsub).mono' hG.aestronglyMeasurable
        (hBnd.mono (fun β hβ => by simpa only [Real.norm_of_nonneg (hG₀ β)] using hβ)), ?_⟩
      calc
        _ ≤ ∫ β in J, (2 * W q) * (E a β + E' a β) :=
          integral_mono_of_nonneg (Filter.Eventually.of_forall hG₀) (hEI.mono_set hsub) hBnd
        _ ≤ ∫ β in I, (2 * W q) * (E a β + E' a β) := setIntegral_mono_set hEI
          (Filter.Eventually.of_forall hNonneg) (Filter.Eventually.of_forall (fun _ hb => hsub hb))
        _ = _ := by rw [integral_const_mul, integral_add hEF hET]
    refine ⟨fun a ha => (hterm a ha).1, ?_⟩
    calc
      _ ≤ ∑ a ∈ reducedNumerators q, (2 * W q) * ((∫ β in I, E a β) + ∫ β in I, E' a β) :=
        Finset.sum_le_sum (fun a ha => (hterm a ha).2)
      _ ≤ (2 * W q) * (6 * A * x.X ^ (1 / 2 + η) + 6 * B * x.X ^ (1 / 2 + η)) := by
        rw [← Finset.mul_sum, Finset.sum_add_distrib]
        exact mul_le_mul_of_nonneg_left (add_le_add (hF q hq).2 (hT q hq).2) hweight₀
      _ = _ := by ring
  refine ⟨fun q hq => (hper q hq).1, ?_⟩
  calc
    _ ≤ ∑ q ∈ Icc 1 x.D, 12 * (A + B) * x.X ^ (1 / 2 + η) * W q :=
      Finset.sum_le_sum (fun q hq => (hper q hq).2)
    _ ≤ 12 * (A + B) * x.X ^ (1 / 2 + η) * (C' * x.X ^ (2 - s.delta + 3 * η)) := by
      rw [← Finset.mul_sum]
      exact mul_le_mul_of_nonneg_left hW (by positivity)
    _ = _ := by
      rw [show 5 / 2 - s.delta + ε = (1 / 2 + η) + (2 - s.delta + 3 * η) by dsimp [η]; ring,
        Real.rpow_add hX (1 / 2 + η) (2 - s.delta + 3 * η)]
      ring
/-- Bound the squared difference of signal squares by products of local errors and references. -/
private theorem norm_squareDifference_le (F T M V : ℂ) :
    ‖F ^ 2 - T ^ 2‖ ^ 2 ≤
      4 * (‖F - T‖ ^ 2 * ‖(F - M) + (T - V)‖ ^ 2) +
      16 * ((‖F - M‖ ^ 2 + ‖T - V‖ ^ 2) * (‖M‖ ^ 2 + ‖V‖ ^ 2)) +
      8 * (‖M‖ ^ 4 + ‖V‖ ^ 4) := by
  let P := (F - T) * ((F - M) + (T - V))
  let Q := ((F - M) - (T - V)) * (M + V)
  let R := M ^ 2 - V ^ 2
  have h : F ^ 2 - T ^ 2 = P + Q + R := by dsimp [P, Q, R]; ring
  have hP : ‖P‖ ^ 2 = ‖F - T‖ ^ 2 * ‖(F - M) + (T - V)‖ ^ 2 := by
    dsimp only [P]
    rw [norm_mul, mul_pow]
  have hQ : ‖Q‖ ^ 2 ≤ 4 * ((‖F - M‖ ^ 2 + ‖T - V‖ ^ 2) * (‖M‖ ^ 2 + ‖V‖ ^ 2)) := by
    dsimp only [Q]
    rw [norm_mul, mul_pow]
    refine (mul_le_mul (norm_sub_sq_le_two _ _) (norm_add_sq_le_two _ _) (sq_nonneg _) (by positivity)).trans_eq ?_
    ring
  have hR : ‖R‖ ^ 2 ≤ 2 * (‖M‖ ^ 4 + ‖V‖ ^ 4) := calc
    _ ≤ 2 * (‖M ^ 2‖ ^ 2 + ‖V ^ 2‖ ^ 2) := norm_sub_sq_le_two _ _
    _ = _ := by simp only [norm_pow]; ring
  rw [h]
  nlinarith only [norm_add_sq_le_two (P + Q) R, norm_add_sq_le_two P Q, hP, hQ, hR, sq_nonneg ‖R‖]

set_option maxHeartbeats 560000 in
/-- (DLV-E12). The power is for the square of the \(L^2\) norm. -/
theorem minorArcSquareError (s : SamplingParameters) (f g : ArcSignal)
    (hLeft : f.HasArcBounds) (hRight : g.HasArcBounds) (hBudget : HasHeightBudget s f g) (ε : ℝ) (hε : 0 < ε) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ x : Scale, X₀ ≤ x.X →
      squareIntegral (arcSquareDifference x f g) x.minorArcs ≤ C * x.X ^ (5 / 2 - s.delta + ε) := by
  let η := ε / 4
  have hη : 0 < η := by dsimp [η]; positivity
  obtain ⟨H, XH, hH, _, hHeight⟩ := minorArc_heightErrorMoment s f g hLeft hRight hBudget ε hε
  obtain ⟨R, XR, hR, _, hRef⟩ := minorArc_referenceFourthMoment f g hLeft hRight ε hε
  obtain ⟨A, XA, hA, _, hArcF⟩ := hLeft η hη
  obtain ⟨B, XB, hB, _, hArcT⟩ := hRight η hη
  obtain ⟨XL, _, hLog⟩ := Scale.eventually_log_pow_le_rpow 1 η hη
  let K := 4 * (A + B) * (A ^ 2 + B ^ 2)
  have hK : 0 < K := by dsimp [K]; positivity
  refine ⟨4 * H + 16 * K + 8 * R, max 16 (max XH (max XR (max XA (max XB XL)))), by positivity,
    (by norm_num : (2 : ℝ) ≤ 16).trans (le_max_left _ _), ?_⟩
  intro x hx
  simp only [max_le_iff] at hx
  obtain ⟨hx₁₆, hxH, hxR, hxA, hxB, hxL⟩ := hx
  obtain ⟨hIHeight, hHeight⟩ := hHeight x hxH
  obtain ⟨hIRef, hRef⟩ := hRef x hxR
  obtain ⟨hIMix, hMix⟩ := mixedError_moment x f g hη.le (by simpa using hLog x hxL)
    hA hB (hArcF x hxA) (hArcT x hxB)
  let G (θ : Circle) := ‖arcSquareDifference x f g θ‖ ^ 2
  let I (q : ℕ) := Set.Icc (-x.dirichletRadius q) (x.dirichletRadius q)
  have hCon : Continuous G := (((f.continuous_value x).pow 2).sub
    ((g.continuous_value x).pow 2)).norm.pow 2
  have hI : Integrable G circleMeasure := hCon.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hCover : squareIntegral (arcSquareDifference x f g) x.minorArcs ≤
      ∑ q ∈ Icc 1 x.D, ∑ a ∈ reducedNumerators q,
        ∫ β in minorArcOffsets x q a, G (arcPoint q a β) := by
    apply setIntegral_rationalArcCover_le x.D x.dirichletRadius
      (fun q hq => x.dirichletRadius_lt_half hx₁₆ (Finset.mem_Icc.mp hq).1)
      x.measurableSet_majorArcs.compl hI (fun _ => sq_nonneg _)
    intro θ _
    obtain ⟨q, hq, a, ha, β, hβ, hp⟩ := dirichletArcs_cover x θ
    exact ⟨q, hq, a, ha, β, hβ, hp⟩
  have hArc (q : ℕ) (hq : q ∈ Icc 1 x.D) (a : ℕ) (ha : a ∈ reducedNumerators q) :
      (∫ β in minorArcOffsets x q a, G (arcPoint q a β)) ≤
        4 * (∫ β in minorArcOffsets x q a, heightErrorIntegrand x f g q a β) +
        16 * (∫ β in I q, mixedErrorIntegrand x f g q a β) +
        8 * (∫ β in minorArcOffsets x q a, referenceFourthIntegrand x f g q β) := by
    let J := minorArcOffsets x q a
    let F₁ := heightErrorIntegrand x f g q a
    let F₂ := mixedErrorIntegrand x f g q a
    let F₃ := referenceFourthIntegrand x f g q
    have hsub : J ⊆ I q := fun _ hb => abs_le.mp hb.1
    have hI₂ : IntegrableOn F₂ J := (hIMix q hq a ha).mono_set hsub
    have hI₁₂ : IntegrableOn (fun β => 4 * F₁ β + 16 * F₂ β) J :=
      ((hIHeight q hq a ha).const_mul 4).add (hI₂.const_mul 16)
    have hI₃ : IntegrableOn (fun β => 8 * F₃ β) J := (hIRef q hq a ha).const_mul 8
    have hB (β : ℝ) : G (arcPoint q a β) ≤ 4 * F₁ β + 16 * F₂ β + 8 * F₃ β :=
      norm_squareDifference_le (f.value x (arcPoint q a β)) (g.value x (arcPoint q a β))
        (f.reference x q β) (g.reference x q β)
    have hMix_le : (∫ β in J, F₂ β) ≤ ∫ β in I q, F₂ β :=
      setIntegral_mono_set (hIMix q hq a ha)
        (Filter.Eventually.of_forall (fun β => by dsimp [F₂, mixedErrorIntegrand]; positivity))
        (Filter.Eventually.of_forall (fun _ hb => hsub hb))
    calc
      _ ≤ ∫ β in J, 4 * F₁ β + 16 * F₂ β + 8 * F₃ β :=
        integral_mono_of_nonneg (Filter.Eventually.of_forall (fun _ => sq_nonneg _))
          (hI₁₂.add hI₃) (Filter.Eventually.of_forall hB)
      _ = 4 * (∫ β in J, F₁ β) + 16 * (∫ β in J, F₂ β) + 8 * (∫ β in J, F₃ β) := by
        rw [integral_add hI₁₂ hI₃, integral_add ((hIHeight q hq a ha).const_mul 4) (hI₂.const_mul 16)]
        simp_rw [integral_const_mul]
        rfl
      _ ≤ _ := by gcongr
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hMixPow : x.X ^ (2 + 4 * η) ≤ x.X ^ (5 / 2 - s.delta + ε) := by
    apply Real.rpow_le_rpow_of_exponent_le hX₁
    dsimp [η]
    linarith [s.delta_lt]
  have hRefPow : x.X ^ (7 / 3 + ε) ≤ x.X ^ (5 / 2 - s.delta + ε) :=
    Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith [s.delta_lt])
  refine hCover.trans ((Finset.sum_le_sum (fun q hq => Finset.sum_le_sum (hArc q hq))).trans ?_)
  simp only [Finset.sum_add_distrib, ← Finset.mul_sum]
  calc
    _ ≤ 4 * (H * x.X ^ (5 / 2 - s.delta + ε)) + 16 * (K * x.X ^ (5 / 2 - s.delta + ε)) +
          8 * (R * x.X ^ (5 / 2 - s.delta + ε)) :=
      add_le_add (add_le_add (mul_le_mul_of_nonneg_left hHeight (by norm_num))
        (mul_le_mul_of_nonneg_left (hMix.trans (mul_le_mul_of_nonneg_left hMixPow hK.le)) (by norm_num)))
        (mul_le_mul_of_nonneg_left (hRef.trans (mul_le_mul_of_nonneg_left hRefPow hR.le)) (by norm_num))
    _ = _ := by ring
/-- Estimate the error made by replacing each square with the square of its reference. -/
private theorem norm_squareReplacement_le (F T M V : ℂ) :
    ‖(F ^ 2 - T ^ 2) - (M ^ 2 - V ^ 2)‖ ^ 2 ≤
      4 * (‖F - M‖ ^ 4 + ‖T - V‖ ^ 4) +
      16 * ((‖F - M‖ ^ 2 + ‖T - V‖ ^ 2) * (‖M‖ ^ 2 + ‖V‖ ^ 2)) := by
  let P := (F - M) ^ 2 - (T - V) ^ 2
  let Q := (2 : ℂ) * ((F - M) * M - (T - V) * V)
  have h : (F ^ 2 - T ^ 2) - (M ^ 2 - V ^ 2) = P + Q := by dsimp [P, Q]; ring
  have hP : ‖P‖ ^ 2 ≤ 2 * (‖F - M‖ ^ 4 + ‖T - V‖ ^ 4) := calc
    _ ≤ 2 * (‖(F - M) ^ 2‖ ^ 2 + ‖(T - V) ^ 2‖ ^ 2) := norm_sub_sq_le_two _ _
    _ = _ := by simp only [norm_pow]; ring
  have hQ : ‖Q‖ ^ 2 ≤ 8 * (‖F - M‖ ^ 2 * ‖M‖ ^ 2 + ‖T - V‖ ^ 2 * ‖V‖ ^ 2) := calc
    _ = 4 * ‖(F - M) * M - (T - V) * V‖ ^ 2 := by
      dsimp only [Q]
      rw [norm_mul, Complex.norm_two, mul_pow]
      norm_num
    _ ≤ 4 * (2 * (‖(F - M) * M‖ ^ 2 + ‖(T - V) * V‖ ^ 2)) :=
      mul_le_mul_of_nonneg_left (norm_sub_sq_le_two _ _) (by norm_num)
    _ = _ := by simp only [norm_mul, mul_pow]; ring
  rw [h]
  nlinarith only [norm_add_sq_le_two P Q, hP, hQ,
    mul_nonneg (sq_nonneg ‖F - M‖) (sq_nonneg ‖V‖), mul_nonneg (sq_nonneg ‖T - V‖) (sq_nonneg ‖M‖)]
/-- A bounded measurable arc error has an integrable fourth power on the offset interval. -/
private theorem integrableOn_arcError_fourth {f : Circle → ℂ} {ref : ℕ → ℝ → ℂ}
    (hf : Measurable f) {q a : ℕ} (href : Measurable (ref q)) {Δ B : ℝ}
    (h : ∀ β ∈ Set.Icc (-Δ) Δ, ‖arcError f ref q a β‖ ^ 2 ≤ B) :
    IntegrableOn (fun β => ‖arcError f ref q a β‖ ^ 4) (Set.Icc (-Δ) Δ) := by
  apply integrableOn_Icc_of_nonneg_bdd (M := B ^ 2)
    (((hf.comp (continuous_arcPoint q a).measurable).sub href).norm.pow_const 4)
  intro β hβ
  refine ⟨by positivity, ?_⟩
  change ‖arcError f ref q a β‖ ^ 4 ≤ B ^ 2
  rw [show ‖arcError f ref q a β‖ ^ 4 = (‖arcError f ref q a β‖ ^ 2) ^ 2 by ring]
  exact pow_le_pow_left₀ (sq_nonneg _) (h β hβ) 2

set_option maxHeartbeats 560000 in
/-- Bound the major-arc square integral of the replacement error by Oε(X^(7/3+ε)). -/ theorem majorArcSquareReplacement (f g : ArcSignal) (hLeft : f.HasArcBounds) (hRight : g.HasArcBounds)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ x : Scale, X₀ ≤ x.X →
      squareIntegral (arcSquareError x f g) x.majorArcs ≤ C * x.X ^ (7 / 3 + ε) := by
  let η := ε / 4
  have hη : 0 < η := by dsimp [η]; positivity
  obtain ⟨A, XA, hA, _, hArcF⟩ := hLeft η hη
  obtain ⟨B, XB, hB, _, hArcT⟩ := hRight η hη
  obtain ⟨XL, _, hLog⟩ := Scale.eventually_log_pow_le_rpow 1 η hη
  let K := 4 * (A + B) * (A ^ 2 + B ^ 2)
  let C₄ := 32 * (A ^ 2 + B ^ 2)
  have hK : 0 < K := by dsimp [K]; positivity
  have hC₄ : 0 < C₄ := by dsimp [C₄]; positivity
  refine ⟨4 * C₄ + 16 * K, max 16 (max XA (max XB XL)), by positivity,
    (by norm_num : (2 : ℝ) ≤ 16).trans (le_max_left _ _), ?_⟩
  intro x hx
  simp only [max_le_iff] at hx
  obtain ⟨hx₁₆, hxA, hxB, hxL⟩ := hx
  have hX : 0 < x.X := by linarith [x.two_le]
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  let F := f.value x
  let T := g.value x
  let M := f.reference x
  let V := g.reference x
  have hF := hArcF x hxA
  have hT := hArcT x hxB
  have hf : Measurable F := (f.continuous_value x).measurable
  have ht : Measurable T := (g.continuous_value x).measurable
  have hm (q : ℕ) : Measurable (M q) := f.measurable_reference x q
  have hv (q : ℕ) : Measurable (V q) := g.measurable_reference x q
  obtain ⟨hIMix, hMix⟩ := mixedError_moment x f g hη.le (by simpa using hLog x hxL) hA hB hF hT
  let G (θ : Circle) := ‖arcSquareError x f g θ‖ ^ 2
  let I (q : ℕ) := Set.Icc (-x.dirichletRadius q) (x.dirichletRadius q)
  let J (q a : ℕ) := {β : ℝ | |β| ≤ x.majorRadius q ∧ arcPoint q a β ∈ x.majorArcs}
  let eF (q a : ℕ) (β : ℝ) := ‖arcError F M q a β‖ ^ 4
  let eT (q a : ℕ) (β : ℝ) := ‖arcError T V q a β‖ ^ 4
  let G₄ (q a : ℕ) (β : ℝ) := eF q a β + eT q a β
  have hLp := arcSquareError_memLp_of_arcBounds x f g hx₁₆ hA hB hF hT 2
  have hGI : Integrable G circleMeasure := (memLp_two_iff_integrable_sq_norm hLp.aestronglyMeasurable).mp hLp
  have hCover : squareIntegral (arcSquareError x f g) x.majorArcs ≤
      ∑ q ∈ Icc 1 x.Q0, ∑ a ∈ reducedNumerators q, ∫ β in J q a, G (arcPoint q a β) :=
    setIntegral_rationalArcCover_le x.Q0 x.majorRadius
      (fun q hq => x.majorRadius_lt_half hx₁₆ (Finset.mem_Icc.mp hq).1)
      x.measurableSet_majorArcs hGI (fun _ => sq_nonneg _) (fun _ hθ => hθ)
  have hsubset : Icc 1 x.Q0 ⊆ Icc 1 x.D := Finset.Icc_subset_Icc le_rfl x.Q0_le_D
  have hInt₄ (q : ℕ) (hq : q ∈ Icc 1 x.Q0) (a : ℕ) (ha : a ∈ reducedNumerators q) :
      IntegrableOn (eF q a) (I q) ∧ IntegrableOn (eT q a) (I q) := by
    obtain ⟨hq₁, hqD⟩ := Finset.mem_Icc.mp (hsubset hq)
    have hSupF := (arcError_dirichletBounds x F M η A hA hf hm hF q hq₁ hqD).1 a ha
    have hSupT := (arcError_dirichletBounds x T V η B hB ht hv hT q hq₁ hqD).1 a ha
    exact ⟨integrableOn_arcError_fourth hf (hm q) (fun β hβ => hSupF β (abs_le.mpr hβ)),
      integrableOn_arcError_fourth ht (hv q) (fun β hβ => hSupT β (abs_le.mpr hβ))⟩
  have harc (q : ℕ) (hq : q ∈ Icc 1 x.Q0) (a : ℕ) (ha : a ∈ reducedNumerators q) :
      (∫ β in J q a, G (arcPoint q a β)) ≤
        4 * (∫ β in I q, G₄ q a β) + 16 * (∫ β in I q, mixedErrorIntegrand x f g q a β) := by
    let E := mixedErrorIntegrand x f g q a
    have h₁ : IntegrableOn (G₄ q a) (I q) := ((hInt₄ q hq a ha).1).add ((hInt₄ q hq a ha).2)
    have h₂ : IntegrableOn E (I q) := hIMix q (hsubset hq) a ha
    have hI : IntegrableOn (fun β => 4 * G₄ q a β + 16 * E β) (I q) := (h₁.const_mul 4).add (h₂.const_mul 16)
    have hsub : J q a ⊆ I q := fun β hβ =>
      abs_le.mp (hβ.1.trans (x.majorRadius_le_dirichletRadius (Finset.mem_Icc.mp hq).1))
    have hmJ : MeasurableSet (J q a) := (measurableSet_le continuous_abs.measurable measurable_const).inter
      ((continuous_arcPoint q a).measurable x.measurableSet_majorArcs)
    have hpoint (β : ℝ) (hβ : β ∈ J q a) : G (arcPoint q a β) ≤ 4 * G₄ q a β + 16 * E β := by
      dsimp only [G]
      unfold arcSquareError arcMajorSquare
      rw [piecewiseReference_eq_of_arcPoint x hx₁₆ _ hq ha hβ.1,
        piecewiseReference_eq_of_arcPoint x hx₁₆ _ hq ha hβ.1]
      exact norm_squareReplacement_le (F (arcPoint q a β)) (T (arcPoint q a β)) (M q β) (V q β)
    calc
      _ ≤ ∫ β in J q a, 4 * G₄ q a β + 16 * E β := integral_mono_of_nonneg
        (Filter.Eventually.of_forall (fun _ => sq_nonneg _)) (hI.mono_set hsub) ((ae_restrict_mem hmJ).mono hpoint)
      _ ≤ ∫ β in I q, 4 * G₄ q a β + 16 * E β := setIntegral_mono_set hI
        (Filter.Eventually.of_forall (fun β => by dsimp [G₄, eF, eT, E, mixedErrorIntegrand]; positivity))
        (Filter.Eventually.of_forall (fun _ hb => hsub hb))
      _ = _ := by
        rw [integral_add (h₁.const_mul 4) (h₂.const_mul 16)]
        simp_rw [integral_const_mul]
        rfl
  have h4per (q : ℕ) (hq : q ∈ Icc 1 x.Q0) : (∑ a ∈ reducedNumerators q, ∫ β in I q, G₄ q a β) ≤
      C₄ * x.X ^ (2 + 2 * η) := by
    obtain ⟨hq₁, hqD⟩ := Finset.mem_Icc.mp (hsubset hq)
    have hF₄ := arcError_fourthMoment x F M η A hA hf hm hF q hq₁ hqD
    have hT₄ := arcError_fourthMoment x T V η B hB ht hv hT q hq₁ hqD
    calc
      _ = (∑ a ∈ reducedNumerators q, ∫ β in I q, eF q a β) +
          (∑ a ∈ reducedNumerators q, ∫ β in I q, eT q a β) := by
        rw [← Finset.sum_add_distrib]
        exact Finset.sum_congr rfl (fun a ha => integral_add (hInt₄ q hq a ha).1 (hInt₄ q hq a ha).2)
      _ ≤ 32 * A ^ 2 * x.X ^ (2 + 2 * η) + 32 * B ^ 2 * x.X ^ (2 + 2 * η) := add_le_add hF₄ hT₄
      _ = _ := by dsimp [C₄]; ring
  have h4 : (∑ q ∈ Icc 1 x.Q0, ∑ a ∈ reducedNumerators q, ∫ β in I q, G₄ q a β) ≤
      C₄ * x.X ^ (7 / 3 + ε) := by
    have hcard : (Icc 1 x.Q0).card = x.Q0 := by rw [Nat.card_Icc]; omega
    calc
      _ ≤ ∑ _ ∈ Icc 1 x.Q0, C₄ * x.X ^ (2 + 2 * η) := Finset.sum_le_sum h4per
      _ = (x.Q0 : ℝ) * (C₄ * x.X ^ (2 + 2 * η)) := by simp [nsmul_eq_mul, hcard]
      _ ≤ x.X ^ (1 / 3 : ℝ) * (C₄ * x.X ^ (2 + 2 * η)) :=
        mul_le_mul_of_nonneg_right (Nat.floor_le (Real.rpow_nonneg hX.le _)) (by positivity)
      _ = C₄ * x.X ^ (7 / 3 + 2 * η) := by
        rw [show 7 / 3 + 2 * η = 1 / 3 + (2 + 2 * η) by ring, Real.rpow_add hX (1 / 3) (2 + 2 * η)]
        ring
      _ ≤ _ := mul_le_mul_of_nonneg_left
        (Real.rpow_le_rpow_of_exponent_le hX₁ (by dsimp [η]; linarith)) hC₄.le
  have hMixMajor : (∑ q ∈ Icc 1 x.Q0, ∑ a ∈ reducedNumerators q,
      ∫ β in I q, mixedErrorIntegrand x f g q a β) ≤ K * x.X ^ (7 / 3 + ε) := calc
    _ ≤ ∑ q ∈ Icc 1 x.D, ∑ a ∈ reducedNumerators q, ∫ β in I q, mixedErrorIntegrand x f g q a β :=
      Finset.sum_le_sum_of_subset_of_nonneg hsubset (fun q _ _ => Finset.sum_nonneg (fun a _ =>
        integral_nonneg (fun β => by unfold mixedErrorIntegrand; positivity)))
    _ ≤ K * x.X ^ (2 + 4 * η) := hMix
    _ ≤ _ := mul_le_mul_of_nonneg_left
      (Real.rpow_le_rpow_of_exponent_le hX₁ (by dsimp [η]; linarith)) hK.le
  refine hCover.trans ((Finset.sum_le_sum (fun q hq => Finset.sum_le_sum (harc q hq))).trans ?_)
  simp only [Finset.sum_add_distrib, ← Finset.mul_sum]
  calc
    _ ≤ 4 * (C₄ * x.X ^ (7 / 3 + ε)) + 16 * (K * x.X ^ (7 / 3 + ε)) :=
      add_le_add (mul_le_mul_of_nonneg_left h4 (by norm_num)) (mul_le_mul_of_nonneg_left hMixMajor (by norm_num))
    _ = _ := by ring
/-- Combine the height budget and arc estimates into an L² whole-circle bound saving δ in the exponent. -/
theorem wholeCircleSquareError_of_heightBudget (s : SamplingParameters) (f g : ArcSignal)
    (hLeft : f.HasArcBounds) (hRight : g.HasArcBounds) (hBudget : HasHeightBudget s f g) (ε : ℝ) (hε : 0 < ε) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ x : Scale, X₀ ≤ x.X →
      MemLp (arcSquareError x f g) 2 circleMeasure ∧
      squareIntegral (arcSquareError x f g) Set.univ ≤ C * x.X ^ (5 / 2 - s.delta + ε) := by
  obtain ⟨C₁, X₁, hC₁, _, hMajor⟩ := majorArcSquareReplacement f g hLeft hRight ε hε
  obtain ⟨C₂, X₂, hC₂, _, hMinor⟩ := minorArcSquareError s f g hLeft hRight hBudget ε hε
  obtain ⟨A, X₃, hA, _, hF⟩ := hLeft ε hε
  obtain ⟨B, X₄, hB, _, hT⟩ := hRight ε hε
  refine ⟨C₁ + C₂, max (max X₁ X₂) (max 16 (max X₃ X₄)), by positivity,
    (by norm_num : (2 : ℝ) ≤ 16).trans ((le_max_left _ _).trans (le_max_right _ _)), ?_⟩
  intro x hx
  have hX₁ := (le_max_left X₁ X₂).trans ((le_max_left _ _).trans hx)
  have hX₂ := (le_max_right X₁ X₂).trans ((le_max_left _ _).trans hx)
  have hX₁₆ := (le_max_left (16 : ℝ) (max X₃ X₄)).trans ((le_max_right _ _).trans hx)
  have hX₃ := (le_max_left X₃ X₄).trans ((le_max_right _ _).trans ((le_max_right _ _).trans hx))
  have hX₄ := (le_max_right X₃ X₄).trans ((le_max_right _ _).trans ((le_max_right _ _).trans hx))
  have hLp := arcSquareError_memLp_of_arcBounds x f g hX₁₆ hA hB (hF x hX₃) (hT x hX₄) 2
  refine ⟨hLp, ?_⟩
  have hInt := (memLp_two_iff_integrable_sq_norm hLp.aestronglyMeasurable).mp hLp
  have hsplit : squareIntegral (arcSquareError x f g) Set.univ =
      squareIntegral (arcSquareError x f g) x.majorArcs + squareIntegral (arcSquareError x f g) x.minorArcs := by
    unfold squareIntegral Scale.minorArcs
    rw [Measure.restrict_univ]
    exact (integral_add_compl x.measurableSet_majorArcs hInt).symm
  have hminor : squareIntegral (arcSquareError x f g) x.minorArcs = squareIntegral (arcSquareDifference x f g) x.minorArcs := by
    unfold squareIntegral
    apply integral_congr_ae
    exact (ae_restrict_mem x.measurableSet_majorArcs.compl).mono (fun θ hθ => by
      change ‖arcSquareError x f g θ‖ ^ 2 = ‖arcSquareDifference x f g θ‖ ^ 2
      unfold arcSquareError arcMajorSquare
      rw [piecewiseReference_eq_zero_of_mem_minorArcs x _ hθ,
        piecewiseReference_eq_zero_of_mem_minorArcs x _ hθ, sub_self, sub_zero])
  rw [hsplit, hminor, add_mul]
  refine add_le_add ((hMajor x hX₁).trans ?_) (hMinor x hX₂)
  exact mul_le_mul_of_nonneg_left
    (Real.rpow_le_rpow_of_exponent_le (by linarith [x.two_le]) (by linarith [s.delta_lt])) hC₁.le

/- Archived historical estimate. theorem wholeCircleSquareError (hGRH : DirichletLZerosOnLine) (s : Savings) (ε : ℝ) (hε : 0 < ε) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ x : Scale, X₀ ≤ x.X →
      MemLp (circleError x s) 2 circleMeasure ∧
      squareIntegral (circleError x s) Set.univ ≤ C * x.X ^ (5 / 2 - s.delta + ε) :=
  wholeCircleSquareError_of_heightBudget s mangoldtSignal (quarticSignal s)
    (mangoldt_arcBounds hGRH) (quartic_arcBounds hGRH s)
    (largeDifferenceDenominators_heightIntervalBudget s mangoldtSignal (quarticSignal s)
      (folded_largeValues hGRH s) (quarticPrimeApproximation s)) ε hε -/

end LeanGoldbach
