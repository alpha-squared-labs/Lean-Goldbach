/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootSampling
import LeanGoldbach.CubeRootArcs
import LeanGoldbach.ArcMoments

/-! From two-height separated sample exclusions to the minor-arc product square. -/

noncomputable section

open Finset MeasureTheory

namespace LeanGoldbach
/-- A whole-circle second moment of size at most X to the power 1 plus any positive loss. -/
def ArcSignal.HasSquareMean (f : ArcSignal) : Prop :=
  ∀ η : ℝ, 0 < η → ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧
    ∀ x : Scale, X₀ ≤ x.X → squareIntegral (f.value x) Set.univ ≤ C * x.X ^ (1 + η)

/-- For some positive η and every positive count constant, sufficiently large denominator blocks
satisfying both geometric sample bounds contain fewer simultaneous large samples than the layer cutoff. -/
def HasDualHeightExclusion (p : DualHeightParameters) (f g : ArcSignal) : Prop :=
  ∃ η : ℝ, 0 < η ∧ ∀ C : ℝ, 0 < C →
    ∃ X₀ : ℝ, 2 ≤ X₀ ∧
      ∀ (x : Scale) {ι : Type} (S : DualHeightSamples x p ι) (γ : ℝ),
        X₀ ≤ x.X → S.inDenominatorBlock γ → S.largeAtSamples (f.value x) (g.value x) →
        DualHeightSampleBound S η C → (S.indices.card : ℝ) < S.layer.sampleCutoff x
/-- Arc bounds imply a uniform minor-arc signal bound at exponent three quarters plus any positive loss. -/
theorem ArcSignal.HasArcBounds.minorArc_norm_le {f : ArcSignal} (hf : f.HasArcBounds)
    (η : ℝ) (hη : 0 < η) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ (x : Scale), X₀ ≤ x.X →
      ∀ θ ∈ x.minorArcs, ‖f.value x θ‖ ≤ C * x.X ^ (3 / 4 + η) := by
  obtain ⟨C, X₀, hC, h₀, hBounds⟩ := hf η hη
  refine ⟨5 * C + 1, X₀, by positivity, h₀, ?_⟩
  intro x hx θ hθ
  obtain ⟨q, hq, a, ha, β, hβ, rfl⟩ := dirichletArcs_cover x θ
  obtain ⟨hq₁, hqD⟩ := Finset.mem_Icc.mp hq
  have hArc := hBounds x hx
  have hRef := reference_le_on_minorArc hC hArc hq₁ hqD ha ⟨hβ, hθ⟩
  have hE := (arcError_dirichletBounds x _ _ η C hC (f.continuous_value x).measurable
    (f.measurable_reference x) hArc q hq₁ hqD).1 a ha β hβ
  have hX : 0 < x.X := by linarith [x.two_le]
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hPower : (x.X ^ (3 / 4 + η)) ^ (2 : ℕ) = x.X ^ (3 / 2 + 2 * η) := by
    rw [pow_two, ← Real.rpow_add hX]
    congr 1
    ring
  have hErr : ‖arcError (f.value x) (f.reference x) q a β‖ ≤
      (3 * C + 1) * x.X ^ (3 / 4 + η) := by
    apply (sq_le_sq₀ (norm_nonneg _) (by positivity)).mp
    refine hE.trans ?_
    rw [mul_pow, hPower]
    exact mul_le_mul
      (by nlinarith only [hC, sq_nonneg (3 * C)])
      (Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith))
      (Real.rpow_nonneg hX.le _) (by positivity)
  calc
    _ ≤ ‖arcError (f.value x) (f.reference x) q a β‖ + ‖f.reference x q β‖ := by
      unfold arcError
      conv_lhs => rw [← sub_add_cancel (f.value x (arcPoint q a β)) (f.reference x q β)]
      exact norm_add_le _ _
    _ ≤ _ := by linarith only [hErr, hRef]
/-- A pointwise left-factor bound controls the local product moment by the global right-factor moment. -/
private theorem squareIntegral_mul_le_of_left_le {f g : Circle → ℂ} {E : Set Circle}
    (hE : MeasurableSet E) (hg : Continuous g) {B : ℝ} (hB : ∀ θ ∈ E, ‖f θ‖ ≤ B) :
    squareIntegral (fun θ => f θ * g θ) E ≤ B ^ 2 * squareIntegral g Set.univ := by
  have hgI : Integrable (fun θ => ‖g θ‖ ^ 2) circleMeasure :=
    (hg.norm.pow 2).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hPoint (θ : Circle) (hθ : θ ∈ E) : ‖f θ * g θ‖ ^ 2 ≤ B ^ 2 * ‖g θ‖ ^ 2 := by
    rw [norm_mul, mul_pow]
    exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (norm_nonneg _) (hB θ hθ) _) (sq_nonneg _)
  calc
    _ ≤ ∫ θ in E, B ^ 2 * ‖g θ‖ ^ 2 ∂circleMeasure :=
      integral_mono_of_nonneg (Filter.Eventually.of_forall fun _ => sq_nonneg _)
        (hgI.const_mul _).integrableOn ((ae_restrict_mem hE).mono hPoint)
    _ = B ^ 2 * ∫ θ in E, ‖g θ‖ ^ 2 ∂circleMeasure := integral_const_mul _ _
    _ ≤ _ := by
      unfold squareIntegral
      rw [Measure.restrict_univ]
      exact mul_le_mul_of_nonneg_left
        (setIntegral_le_integral hgI (Filter.Eventually.of_forall fun _ => sq_nonneg _)) (sq_nonneg _)

/-- All Dirichlet arcs in one dyadic block. Minor-arc applications restrict
this set by the original major-arc complement. -/
def Scale.dirichletArcsInBlock (x : Scale) (Q : ℝ) : Set Circle := by
  classical
  let denominators : Finset ℕ := (Icc 1 x.D).filter (fun q : ℕ => Q ≤ (q : ℝ) ∧ (q : ℝ) < 2 * Q)
  exact ⋃ q ∈ denominators, ⋃ a ∈ reducedNumerators q,
    centeredArc (rationalPoint q a) (x.dirichletRadius q)
/-- Describes a dyadic denominator block as the union of arcs at reduced numerators in that block. -/
theorem Scale.mem_dirichletArcsInBlock (x : Scale) (Q : ℝ) (θ : Circle) :
    θ ∈ x.dirichletArcsInBlock Q ↔
      ∃ q ∈ Icc 1 x.D, Q ≤ (q : ℝ) ∧ (q : ℝ) < 2 * Q ∧
        ∃ a ∈ reducedNumerators q, ∃ β : ℝ, |β| ≤ x.dirichletRadius q ∧ θ = arcPoint q a β := by
  simp only [dirichletArcsInBlock, Set.mem_iUnion, Finset.mem_filter, centeredArc, Set.mem_ofPred_eq,
    arcPoint, exists_prop]
  constructor
  · rintro ⟨q, ⟨hq, hLo, hHi⟩, a, ha, β, hβ, heq⟩
    exact ⟨q, hq, hLo, hHi, a, ha, β, hβ, heq⟩
  · rintro ⟨q, hq, hLo, hHi, a, ha, β, hβ, heq⟩
    exact ⟨q, ⟨hq, hLo, hHi⟩, a, ha, β, hβ, heq⟩
/-- The union of Dirichlet arcs in a denominator block is measurable. -/
theorem Scale.measurableSet_dirichletArcsInBlock (x : Scale) (Q : ℝ) :
    MeasurableSet (x.dirichletArcsInBlock Q) := by
  unfold dirichletArcsInBlock
  refine Finset.measurableSet_biUnion _ (fun q _ => Finset.measurableSet_biUnion _ (fun a _ => ?_))
  rw [centeredArc_eq_closedBall]
  exact Metric.isClosed_closedBall.measurableSet
/-- A single dual-height block contributes at most a constant times X to the power 5/2 minus the saving. -/
private theorem dualHeight_squareIntegral_scaled (p : DualHeightParameters) (l : DualHeightLayer p)
    (x : Scale) {E : Set Circle} (hE : MeasurableSet E) (f g : Circle → ℂ)
    {B : ℝ} (hB : 0 < B)
    (hf : ∀ θ ∈ E, ‖f θ‖ ≤ 2 * B * x.dualHeight l.a)
    (hg : ∀ θ ∈ E, ‖g θ‖ ≤ 2 * B * x.dualHeight l.b)
    (hcard : ∀ I : Finset Circle, (↑I : Set Circle) ⊆ E →
      (∀ i ∈ I, ∀ j ∈ I, i ≠ j → 1 / x.X ≤ ‖i - j‖) →
        (I.card : ℝ) ≤ l.sampleCutoff x) :
    squareIntegral (fun θ => f θ * g θ) E ≤ 32 * B ^ 4 * x.X ^ (5 / 2 - p.delta) := by
  let F (θ : Circle) := f θ / (B : ℂ)
  let G (θ : Circle) := g θ / (B : ℂ)
  have hNorm (z : ℂ) : ‖z / (B : ℂ)‖ = ‖z‖ / B := by
    rw [norm_div, Complex.norm_real, Real.norm_of_nonneg hB.le]
  have hF (θ : Circle) (hθ : θ ∈ E) : ‖F θ‖ ≤ 2 * x.dualHeight l.a := by
    dsimp [F]
    rw [hNorm, div_le_iff₀ hB]
    exact (hf θ hθ).trans_eq (by ring)
  have hG (θ : Circle) (hθ : θ ∈ E) : ‖G θ‖ ≤ 2 * x.dualHeight l.b := by
    dsimp [G]
    rw [hNorm, div_le_iff₀ hB]
    exact (hg θ hθ).trans_eq (by ring)
  have hI := l.squareIntegral_le_of_separatedCard x hE F G hF hG
    (C := 1) (fun I hI hS => by simpa only [one_mul] using hcard I hI hS)
  have hPoint (θ : Circle) : ‖f θ * g θ‖ ^ 2 = B ^ 4 * ‖F θ * G θ‖ ^ 2 := by
    dsimp [F, G]
    rw [norm_mul, norm_mul, hNorm, hNorm]
    field_simp
  calc
    _ = B ^ 4 * squareIntegral (fun θ => F θ * G θ) E := by
      unfold squareIntegral
      simp only [hPoint, integral_const_mul]
    _ ≤ _ := (mul_le_mul_of_nonneg_left hI (by positivity)).trans_eq (by ring)

/-- Bound one height pair in a single Dirichlet denominator block. -/
theorem DualHeightLayer.squareIntegral_le_of_exclusion {p : DualHeightParameters} (l : DualHeightLayer p)
    (x : Scale) (f g : Circle → ℂ) {E : Set Circle} (hE : MeasurableSet E) {γ B : ℝ} (hB : 0 < B)
    (hMinor : E ⊆ x.minorArcs) (hBlock : E ⊆ x.dirichletArcsInBlock (x.X ^ (1 / 2 - γ)))
    (hf : ∀ θ ∈ E, x.dualHeight l.a / 2 ≤ ‖f θ‖ ∧ ‖f θ‖ ≤ 2 * B * x.dualHeight l.a)
    (hg : ∀ θ ∈ E, x.dualHeight l.b / 2 ≤ ‖g θ‖ ∧ ‖g θ‖ ≤ 2 * B * x.dualHeight l.b)
    (hExclude : ∀ {ι : Type} (S : DualHeightSamples x p ι), S.layer = l →
      S.inDenominatorBlock γ → S.largeAtSamples f g → (S.indices.card : ℝ) < l.sampleCutoff x) :
    squareIntegral (fun θ => f θ * g θ) E ≤ 32 * B ^ 4 * x.X ^ (5 / 2 - p.delta) := by
  refine dualHeight_squareIntegral_scaled p l x hE f g hB
    (fun θ hθ => (hf θ hθ).2) (fun θ hθ => (hg θ hθ).2) ?_
  intro I hI hSep
  have hData (i : ↑I) : ∃ q ∈ Icc 1 x.D, x.X ^ (1 / 2 - γ) ≤ (q : ℝ) ∧
      (q : ℝ) < 2 * x.X ^ (1 / 2 - γ) ∧
      ∃ a ∈ reducedNumerators q, ∃ β : ℝ, |β| ≤ x.dirichletRadius q ∧ (i : Circle) = arcPoint q a β :=
    (x.mem_dirichletArcsInBlock _ _).mp (hBlock (hI i.2))
  choose q hq hlo hhi a ha β hβ hα using hData
  let S : DualHeightSamples x p (↑I) :=
    { layer := l
      indices := I.attach
      point := Subtype.val
      denominator := q
      numerator := a
      offset := β
      minor := fun i _ => hMinor (hI i.2)
      separated := fun i _ j _ hij => hSep i i.2 j j.2 (fun h => hij (Subtype.ext h))
      dirichlet := fun i _ => ⟨hq i, ha i, hβ i, hα i⟩ }
  have hB' : S.inDenominatorBlock γ := fun i _ => ⟨hlo i, hhi i⟩
  have hLarge : S.largeAtSamples f g := fun i _ => ⟨(hf i (hI i.2)).1, (hg i (hI i.2)).1⟩
  have h := hExclude S rfl hB' hLarge
  simpa only [S, Finset.card_attach] using h.le
/-- Constant bounding the number of dyadic intervals in terms of log X. -/
private def dyadicCoverConstant : ℝ := 1 / Real.log 2 + 2
/-- Covers the scale range from one to T by logarithmically many dyadic blocks. -/
private theorem dyadicCover_count (x : Scale) (hlog : 1 ≤ x.log) {T : ℝ}
    (hT : 1 ≤ T) (hTX : T ≤ x.X) :
    ∃ n : ℕ, (2 : ℝ) ^ n ≤ T ∧ (n : ℝ) + 2 ≤ dyadicCoverConstant * x.log ∧
      ∀ t ∈ Set.Icc (1 : ℝ) T, ∃ j ∈ range (n + 1), (2 : ℝ) ^ j ≤ t ∧ t < 2 * (2 : ℝ) ^ j := by
  obtain ⟨n, hn, hCover⟩ := dyadic_cover T hT
  refine ⟨n, hn, ?_, hCover⟩
  have hX : 0 < x.X := by linarith [x.two_le]
  have hLogTwo : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hLogX : Real.log x.X ≤ x.log := Real.log_le_log hX (by linarith)
  have hTwo := Real.log_le_log (show 0 < (2 : ℝ) ^ n by positivity) (hn.trans hTX)
  rw [Real.log_pow] at hTwo
  have hScale : (n : ℝ) ≤ x.log / Real.log 2 := (le_div_iff₀ hLogTwo).mpr (hTwo.trans hLogX)
  unfold dyadicCoverConstant
  have hTwoLog : 2 ≤ 2 * x.log := by linarith only [hlog]
  calc
    _ ≤ x.log / Real.log 2 + 2 * x.log := add_le_add hScale hTwoLog
    _ = _ := by ring
/-- Exponent loss corresponding to a prescribed signal height. -/
private def exponentOfHeight (x : Scale) (H : ℝ) : ℝ :=
  3 / 2 - 2 * (Real.log H / Real.log x.X)
/-- Heights in the permitted range have losses between zero and the saving and recover their original heights. -/
private theorem exponentOfHeight_bounds (p : DualHeightParameters) (x : Scale) {H : ℝ}
    (hlo : x.dualHeight p.delta ≤ H) (hhi : H ≤ x.dualHeight 0) :
    0 ≤ exponentOfHeight x H ∧ exponentOfHeight x H ≤ p.delta ∧
      x.dualHeight (exponentOfHeight x H) = H := by
  have hX : 1 < x.X := by linarith [x.two_le]
  have hX₀ : 0 < x.X := zero_lt_one.trans hX
  have hlog := Real.log_pos hX
  have hH := (x.dualHeight_pos p.delta).trans_le hlo
  have hlogLo := Real.log_le_log (x.dualHeight_pos p.delta) hlo
  have hlogHi := Real.log_le_log hH hhi
  simp only [Scale.dualHeight, Real.log_rpow hX₀, zero_div, sub_zero] at hlogLo hlogHi
  have hLo : 3 / 4 - p.delta / 2 ≤ Real.log H / Real.log x.X :=
    (le_div_iff₀ hlog).2 (by linarith only [hlogLo])
  have hHi : Real.log H / Real.log x.X ≤ 3 / 4 :=
    (div_le_iff₀ hlog).2 (by linarith only [hlogHi])
  refine ⟨by unfold exponentOfHeight; linarith only [hHi],
    by unfold exponentOfHeight; linarith only [hLo], ?_⟩
  unfold Scale.dualHeight exponentOfHeight
  rw [show 3 / 4 - (3 / 2 - 2 * (Real.log H / Real.log x.X)) / 2 =
    Real.log H / Real.log x.X by ring, Real.rpow_def_of_pos hX₀, ← mul_div_assoc,
    mul_div_cancel_left₀ _ hlog.ne', Real.exp_log hH]
/-- Covers the full height range by logarithmically many layers with admissible losses. -/
private theorem dyadicHeightBoxes (p : DualHeightParameters) (x : Scale) (hlog : 1 ≤ x.log) :
    ∃ (n : ℕ) (a : ℕ → ℝ), (n : ℝ) + 2 ≤ dyadicCoverConstant * x.log ∧
      (∀ i ∈ range (n + 2), 0 ≤ a i ∧ a i ≤ p.delta) ∧
      ∀ (B t : ℝ), 1 ≤ B → x.dualHeight p.delta ≤ t → t ≤ B * x.dualHeight 0 →
        ∃ i ∈ range (n + 2), x.dualHeight (a i) ≤ t ∧ t ≤ 2 * B * x.dualHeight (a i) := by
  let L := x.dualHeight p.delta
  let U := x.dualHeight 0
  have hX : 0 < x.X := by linarith [x.two_le]
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hL : 0 < L := x.dualHeight_pos _
  have hU : 0 < U := x.dualHeight_pos _
  have hδ : 0 ≤ p.delta := by linarith only [p.delta_ge]
  have hScale : U / L = x.X ^ (p.delta / 2) := by
    dsimp [U, L, Scale.dualHeight]
    rw [← Real.rpow_sub hX]
    congr 1
    ring
  have hRatio : 1 ≤ U / L := by
    rw [hScale]
    exact Real.one_le_rpow hX₁ (by positivity)
  have hRatioX : U / L ≤ x.X := by
    calc
      _ = x.X ^ (p.delta / 2) := hScale
      _ ≤ x.X ^ (1 : ℝ) :=
        Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith only [p.delta_lt])
      _ = _ := Real.rpow_one _
  obtain ⟨n, hn, hN, hCover⟩ := dyadicCover_count x hlog hRatio hRatioX
  let H (i : ℕ) := L * (2 : ℝ) ^ i
  let a (i : ℕ) := if i ≤ n then exponentOfHeight x (H i) else 0
  have hCore (i : ℕ) (hi : i ≤ n) : 0 ≤ a i ∧ a i ≤ p.delta ∧ x.dualHeight (a i) = H i := by
    rw [show a i = exponentOfHeight x (H i) from ite_eq_left hi]
    apply exponentOfHeight_bounds p x
    · exact le_mul_of_one_le_right hL.le (one_le_pow₀ (by norm_num))
    · have hp := (pow_le_pow_right₀ (by norm_num : (1 : ℝ) ≤ 2) hi).trans hn
      simpa only [H, mul_comm L] using (le_div_iff₀ hL).mp hp
  refine ⟨n, a, hN, fun i _ => ?_, ?_⟩
  · by_cases hi : i ≤ n
    · exact ⟨(hCore i hi).1, (hCore i hi).2.1⟩
    · simpa only [a, ite_eq_right hi] using ⟨le_rfl, hδ⟩
  intro B t hB htLo htHi
  by_cases hTop : U ≤ t
  · refine ⟨n + 1, Finset.mem_range.mpr (by omega), ?_⟩
    rw [show a (n + 1) = 0 from ite_eq_right (by omega)]
    exact ⟨hTop, htHi.trans (mul_le_mul_of_nonneg_right (by linarith only [hB]) hU.le)⟩
  · have htRange : t / L ∈ Set.Icc (1 : ℝ) (U / L) :=
      ⟨(le_div_iff₀ hL).mpr (by simpa using htLo),
        div_le_div_of_nonneg_right (le_of_not_ge hTop) hL.le⟩
    obtain ⟨i, hi, hLo, hHi⟩ := hCover (t / L) htRange
    have hae := (hCore i (by have := Finset.mem_range.mp hi; omega)).2.2
    refine ⟨i, Finset.mem_range.mpr ((Finset.mem_range.mp hi).trans (by omega)), ?_⟩
    rw [hae]
    refine ⟨by simpa only [H, mul_comm L] using (le_div_iff₀ hL).mp hLo, ?_⟩
    calc
      _ ≤ (2 * (2 : ℝ) ^ i) * L := ((div_lt_iff₀ hL).mp hHi).le
      _ = 2 * H i := by dsimp [H]; ring
      _ ≤ _ := by
        have hH : 0 < H i := by dsimp [H]; positivity
        gcongr
        linarith

set_option maxHeartbeats 600000 in
/-- Summing the high-value blocks costs three logarithmic factors in the product moment. -/ private theorem dualHeight_high_squareIntegral_le (p : DualHeightParameters) (x : Scale)
    (f g : Circle → ℂ) (hfc : Continuous f) (hgc : Continuous g) {E : Set Circle} (hE : MeasurableSet E)
    (hMinor : E ⊆ x.minorArcs) (hlog : 1 ≤ x.log) {B : ℝ} (hB : 1 ≤ B)
    (hf : ∀ θ ∈ E, x.dualHeight p.delta ≤ ‖f θ‖ ∧ ‖f θ‖ ≤ B * x.dualHeight 0)
    (hg : ∀ θ ∈ E, x.dualHeight p.delta ≤ ‖g θ‖ ∧ ‖g θ‖ ≤ B * x.dualHeight 0)
    (hExclude : ∀ {ι : Type} (S : DualHeightSamples x p ι) (γ : ℝ),
      S.inDenominatorBlock γ → S.largeAtSamples f g →
        (S.indices.card : ℝ) < S.layer.sampleCutoff x) :
    squareIntegral (fun θ => f θ * g θ) E ≤
      (dyadicCoverConstant * x.log) ^ 3 * (32 * B ^ 4 * x.X ^ (5 / 2 - p.delta)) := by
  have hX : 1 < x.X := by linarith [x.two_le]
  have hX₀ : 0 < x.X := zero_lt_one.trans hX
  have hB₀ : 0 < B := zero_lt_one.trans_le hB
  obtain ⟨n, a, hN, hA, hHeightCover⟩ := dyadicHeightBoxes p x hlog
  have hD : (1 : ℝ) ≤ x.D := by exact_mod_cast x.D_pos
  have hDX : (x.D : ℝ) ≤ x.X := x.D_le_sqrt.trans x.sqrt_le_X
  obtain ⟨m, _, hM, hDenCover⟩ := dyadicCover_count x hlog hD hDX
  let I := range (n + 2)
  let J := (I ×ˢ I) ×ˢ range (m + 1)
  let Q (j : ℕ) := (2 : ℝ) ^ j
  let γ (j : ℕ) := 1 / 2 - Real.log (Q j) / Real.log x.X
  have hQ (j : ℕ) : x.X ^ (1 / 2 - γ j) = Q j := by
    have hq : 0 < Q j := by dsimp [Q]; positivity
    rw [show 1 / 2 - γ j = Real.log (Q j) / Real.log x.X by dsimp [γ]; ring,
      Real.rpow_def_of_pos hX₀, ← mul_div_assoc, mul_div_cancel_left₀ _ (Real.log_pos hX).ne',
      Real.exp_log hq]
  let W (i : ℕ) (F : Circle → ℂ) := (fun θ => ‖F θ‖) ⁻¹'
    Set.Icc (x.dualHeight (a i) / 2) (2 * B * x.dualHeight (a i))
  let D (j : (ℕ × ℕ) × ℕ) := (x.minorArcs ∩ x.dirichletArcsInBlock (Q j.2)) ∩
    (W j.1.1 f ∩ W j.1.2 g)
  have hDmeas (j : (ℕ × ℕ) × ℕ) : MeasurableSet (D j) :=
    (x.measurableSet_majorArcs.compl.inter (x.measurableSet_dirichletArcsInBlock _)).inter
      ((hfc.norm.measurable measurableSet_Icc).inter (hgc.norm.measurable measurableSet_Icc))
  have hCover (θ : Circle) (hθ : θ ∈ E) : ∃ j ∈ J, θ ∈ D j := by
    obtain ⟨i, hi, hlo, hhi⟩ := hHeightCover B ‖f θ‖ hB (hf θ hθ).1 (hf θ hθ).2
    obtain ⟨j, hj, hLo, hHi⟩ := hHeightCover B ‖g θ‖ hB (hg θ hθ).1 (hg θ hθ).2
    obtain ⟨q, hq, b, hb, β, hβ, hθ'⟩ := dirichletArcs_cover x θ
    have hq' : (q : ℝ) ∈ Set.Icc 1 (x.D : ℝ) := by
      obtain ⟨hql, hqh⟩ := Finset.mem_Icc.mp hq
      exact ⟨by exact_mod_cast hql, by exact_mod_cast hqh⟩
    obtain ⟨r, hr, hrLo, hrHi⟩ := hDenCover q hq'
    have hArc := (x.mem_dirichletArcsInBlock (Q r) θ).mpr ⟨q, hq, hrLo, hrHi, b, hb, β, hβ, hθ'⟩
    refine ⟨((i, j), r), Finset.mem_product.mpr ⟨Finset.mem_product.mpr ⟨hi, hj⟩, hr⟩,
      ⟨⟨hMinor hθ, hArc⟩, ⟨⟨?_, hhi⟩, ⟨?_, hHi⟩⟩⟩⟩
    · linarith only [hlo, x.dualHeight_pos (a i)]
    · linarith only [hLo, x.dualHeight_pos (a j)]
  have hBox (j : (ℕ × ℕ) × ℕ) (hj : j ∈ J) :
      squareIntegral (fun θ => f θ * g θ) (D j) ≤ 32 * B ^ 4 * x.X ^ (5 / 2 - p.delta) := by
    obtain ⟨hi, hj'⟩ := Finset.mem_product.mp (Finset.mem_product.mp hj).1
    let l : DualHeightLayer p :=
      ⟨a j.1.1, a j.1.2, (hA _ hi).1, (hA _ hj').1, (hA _ hi).2, (hA _ hj').2⟩
    refine l.squareIntegral_le_of_exclusion x f g (hDmeas j) (γ := γ j.2) hB₀
      (fun θ hθ => hθ.1.1) ?_ (fun θ hθ => hθ.2.1) (fun θ hθ => hθ.2.2) ?_
    · rw [hQ]
      exact fun θ hθ => hθ.1.2
    · intro ι S hS hBlock hLarge
      rw [← hS]
      exact hExclude S (γ j.2) hBlock hLarge
  have hJ : (J.card : ℝ) ≤ (dyadicCoverConstant * x.log) ^ 3 := by
    have hM' : (m : ℝ) + 1 ≤ dyadicCoverConstant * x.log := by linarith only [hM]
    have hK : 0 ≤ dyadicCoverConstant * x.log := (by positivity : 0 ≤ (n : ℝ) + 2).trans hN
    simp only [J, I, Finset.card_product, Finset.card_range, Nat.cast_mul, Nat.cast_add,
      Nat.cast_one, Nat.cast_ofNat]
    rw [pow_succ, pow_two]
    gcongr
  have hInt : Integrable (fun θ => ‖f θ * g θ‖ ^ 2) circleMeasure :=
    ((hfc.mul hgc).norm.pow 2).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  calc
    _ ≤ ∑ j ∈ J, squareIntegral (fun θ => f θ * g θ) (D j) :=
      setIntegral_finsetCover_le hE J D (fun j _ => hDmeas j) (fun _ _ => hInt.integrableOn)
        (fun _ => sq_nonneg _) hCover
    _ ≤ ∑ j ∈ J, (32 * B ^ 4 * x.X ^ (5 / 2 - p.delta)) := Finset.sum_le_sum hBox
    _ = (J.card : ℝ) * (32 * B ^ 4 * x.X ^ (5 / 2 - p.delta)) := by rw [Finset.sum_const, nsmul_eq_mul]
    _ ≤ _ := mul_le_mul_of_nonneg_right hJ (by positivity)

set_option maxHeartbeats 700000 in
/-- The two low-height sets use the square means. The remaining minor arcs
are covered by the simultaneous height boxes inside actual denominator blocks. -/
theorem minorArc_productSquare_of_dualHeight (p : DualHeightParameters) (f g : ArcSignal)
    (hfArc : f.HasArcBounds) (hgArc : g.HasArcBounds)
    (hBounds : HasDualHeightSampleBounds p f g) (hExclude : HasDualHeightExclusion p f g)
    (hfMean : f.HasSquareMean) (hgMean : g.HasSquareMean) (ε : ℝ) (hε : 0 < ε) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ x : Scale, X₀ ≤ x.X →
      squareIntegral (fun θ => f.value x θ * g.value x θ) x.minorArcs ≤
        C * x.X ^ (5 / 2 - p.delta + ε) := by
  let η := ε / 8
  have hη : 0 < η := by dsimp [η]; positivity
  have hηε : η ≤ ε := by dsimp [η]; linarith
  obtain ⟨η₁, hη₁, hExclude⟩ := hExclude
  obtain ⟨C₁, X₁, hC₁, hX₁, hSample⟩ := hBounds η₁ hη₁
  obtain ⟨X₂, _, hCut⟩ := hExclude C₁ hC₁
  obtain ⟨Cf, Xf, hCf, _, hF⟩ := hfMean η hη
  obtain ⟨Cg, Xg, hCg, _, hG⟩ := hgMean η hη
  obtain ⟨Df, Yf, hDf, _, hTopF⟩ := hfArc.minorArc_norm_le η hη
  obtain ⟨Dg, Yg, hDg, _, hTopG⟩ := hgArc.minorArc_norm_le η hη
  obtain ⟨Xlog, _, hLog⟩ := Scale.eventually_log_pow_le_rpow 3 (ε / 2) (by positivity)
  let X₀ := max (max X₁ X₂) (max (max Xf Xg) (max (max Yf Yg) (max Xlog (Real.exp 1))))
  let D := max 1 (max Df Dg)
  let A := 32 * D ^ 4 * dyadicCoverConstant ^ 3
  have hD : 1 ≤ D := le_max_left _ _
  have hA : 0 ≤ A := by
    dsimp [A, dyadicCoverConstant]
    have h : 0 < Real.log 2 := Real.log_pos (by norm_num)
    positivity
  refine ⟨Cf + Cg + A, X₀, by linarith only [hCf, hCg, hA],
    hX₁.trans ((le_max_left _ _).trans (le_max_left _ _)), ?_⟩
  intro x hx
  have hxSE : max X₁ X₂ ≤ x.X := (le_max_left _ _).trans hx
  have hxFG : max (max Xf Xg) (max (max Yf Yg) (max Xlog (Real.exp 1))) ≤ x.X :=
    (le_max_right _ _).trans hx
  have hxMean : max Xf Xg ≤ x.X := (le_max_left _ _).trans hxFG
  have hxTopLog : max (max Yf Yg) (max Xlog (Real.exp 1)) ≤ x.X := (le_max_right _ _).trans hxFG
  have hxTop : max Yf Yg ≤ x.X := (le_max_left _ _).trans hxTopLog
  have hxLog : max Xlog (Real.exp 1) ≤ x.X := (le_max_right _ _).trans hxTopLog
  have hlog : 1 ≤ x.log := by
    unfold Scale.log
    have he : Real.exp 1 ≤ 2 * x.X :=
      ((le_max_right _ _).trans hxLog).trans (by linarith [x.two_le])
    simpa only [Real.log_exp] using Real.log_le_log (Real.exp_pos 1) he
  have hX : 0 < x.X := by linarith [x.two_le]
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  let F := f.value x
  let G := g.value x
  let L := x.dualHeight p.delta
  let B := D * x.X ^ η
  have hB : 1 ≤ B := (Real.one_le_rpow hX₁ hη.le).trans
    (le_mul_of_one_le_left (Real.rpow_nonneg hX.le _) hD)
  have hTop {K : ℝ} (hK : K ≤ D) {z : ℂ} (hz : ‖z‖ ≤ K * x.X ^ (3 / 4 + η)) :
      ‖z‖ ≤ B * x.dualHeight 0 := by
    refine hz.trans ((mul_le_mul_of_nonneg_right hK (Real.rpow_nonneg hX.le _)).trans_eq ?_)
    simp only [B, Scale.dualHeight, zero_div, sub_zero, Real.rpow_add hX (3 / 4 : ℝ) η]
    ring
  let E₀ := x.minorArcs ∩ {θ | ‖F θ‖ ≤ L}
  let E₁ := x.minorArcs ∩ {θ | ‖G θ‖ ≤ L}
  let E₂ := x.minorArcs ∩ {θ | L ≤ ‖F θ‖ ∧ L ≤ ‖G θ‖}
  have hE₀ : MeasurableSet E₀ := x.measurableSet_majorArcs.compl.inter
    (measurableSet_le (f.continuous_value x).norm.measurable measurable_const)
  have hE₁ : MeasurableSet E₁ := x.measurableSet_majorArcs.compl.inter
    (measurableSet_le (g.continuous_value x).norm.measurable measurable_const)
  have hE₂ : MeasurableSet E₂ := x.measurableSet_majorArcs.compl.inter
    ((measurableSet_le measurable_const (f.continuous_value x).norm.measurable).inter
      (measurableSet_le measurable_const (g.continuous_value x).norm.measurable))
  have hLoBudget {K : ℝ} (hK : 0 ≤ K) :
      L ^ 2 * (K * x.X ^ (1 + η)) ≤ K * x.X ^ (5 / 2 - p.delta + ε) := by
    calc
      _ = K * x.X ^ (5 / 2 - p.delta + η) := by
        dsimp [L]
        rw [x.dualHeight_sq, show 5 / 2 - p.delta + η = (3 / 2 - p.delta) + (1 + η) by ring,
          Real.rpow_add hX (3 / 2 - p.delta) (1 + η)]
        ring
      _ ≤ _ := mul_le_mul_of_nonneg_left
        (Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith only [hηε])) hK
  have hLoL : squareIntegral (fun θ => F θ * G θ) E₀ ≤ Cg * x.X ^ (5 / 2 - p.delta + ε) :=
    (squareIntegral_mul_le_of_left_le hE₀ (g.continuous_value x) (fun θ hθ => hθ.2)).trans
      ((mul_le_mul_of_nonneg_left (hG x ((le_max_right _ _).trans hxMean)) (sq_nonneg L)).trans
        (hLoBudget hCg.le))
  have hLoR : squareIntegral (fun θ => F θ * G θ) E₁ ≤ Cf * x.X ^ (5 / 2 - p.delta + ε) := by
    simp_rw [mul_comm (F _) (G _)]
    exact (squareIntegral_mul_le_of_left_le hE₁ (f.continuous_value x) (fun θ hθ => hθ.2)).trans
      ((mul_le_mul_of_nonneg_left (hF x ((le_max_left _ _).trans hxMean)) (sq_nonneg L)).trans
        (hLoBudget hCf.le))
  have hHigh : squareIntegral (fun θ => F θ * G θ) E₂ ≤
      (dyadicCoverConstant * x.log) ^ 3 * (32 * B ^ 4 * x.X ^ (5 / 2 - p.delta)) := by
    refine dualHeight_high_squareIntegral_le p x F G (f.continuous_value x) (g.continuous_value x)
      hE₂ (fun _ hθ => hθ.1) hlog hB ?_ ?_ ?_
    · intro θ hθ
      exact ⟨hθ.2.1, hTop ((le_max_left _ _).trans (le_max_right _ _))
        (hTopF x ((le_max_left _ _).trans hxTop) θ hθ.1)⟩
    · intro θ hθ
      exact ⟨hθ.2.2, hTop ((le_max_right _ _).trans (le_max_right _ _))
        (hTopG x ((le_max_right _ _).trans hxTop) θ hθ.1)⟩
    · intro ι S γ hBlock hLarge
      exact hCut x S γ ((le_max_right _ _).trans hxSE) hBlock hLarge
        (hSample x S ((le_max_left _ _).trans hxSE) hLarge)
  have hHighBudget : (dyadicCoverConstant * x.log) ^ 3 *
      (32 * B ^ 4 * x.X ^ (5 / 2 - p.delta)) ≤ A * x.X ^ (5 / 2 - p.delta + ε) := by
    have hB₄ : B ^ 4 = D ^ 4 * x.X ^ (4 * η) := by
      dsimp [B]
      rw [mul_pow, ← Real.rpow_mul_natCast hX.le]
      congr 2
      push_cast
      ring
    calc
      _ = A * (x.log ^ 3 * x.X ^ (5 / 2 - p.delta + 4 * η)) := by
        unfold A
        rw [hB₄, mul_pow, Real.rpow_add hX (5 / 2 - p.delta) (4 * η)]
        ring
      _ ≤ A * (x.X ^ (ε / 2) * x.X ^ (5 / 2 - p.delta + 4 * η)) :=
        mul_le_mul_of_nonneg_left
          (mul_le_mul_of_nonneg_right (hLog x ((le_max_left _ _).trans hxLog)) (Real.rpow_nonneg hX.le _)) hA
      _ = _ := by
        rw [← Real.rpow_add hX]
        congr 2
        dsimp [η]
        ring
  let E (k : Fin 3) := ![E₀, E₁, E₂] k
  have hCovMeas (k : Fin 3) : MeasurableSet (E k) := by
    fin_cases k
    · exact hE₀
    · exact hE₁
    · exact hE₂
  have hCov (θ : Circle) (hθ : θ ∈ x.minorArcs) : ∃ k ∈ (univ : Finset (Fin 3)), θ ∈ E k := by
    by_cases hL : ‖F θ‖ ≤ L
    · exact ⟨0, mem_univ _, hθ, hL⟩
    by_cases hR : ‖G θ‖ ≤ L
    · exact ⟨1, mem_univ _, hθ, hR⟩
    · exact ⟨2, mem_univ _, hθ, (lt_of_not_ge hL).le, (lt_of_not_ge hR).le⟩
  have hInt : Integrable (fun θ => ‖F θ * G θ‖ ^ 2) circleMeasure :=
    (((f.continuous_value x).mul (g.continuous_value x)).norm.pow 2).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  have hSplit : squareIntegral (fun θ => F θ * G θ) x.minorArcs ≤
      squareIntegral (fun θ => F θ * G θ) E₀ + squareIntegral (fun θ => F θ * G θ) E₁ +
        squareIntegral (fun θ => F θ * G θ) E₂ := by
    have h := setIntegral_finsetCover_le x.measurableSet_majorArcs.compl univ E (fun k _ => hCovMeas k)
      (fun _ _ => hInt.integrableOn) (fun _ => sq_nonneg _) hCov
    simpa [E, Fin.sum_univ_succ, add_assoc, squareIntegral, Scale.minorArcs] using h
  exact hSplit.trans ((add_le_add (add_le_add hLoL hLoR) (hHigh.trans hHighBudget)).trans_eq (by ring))
/-- The inverse-square radial profile is continuous for a nonnegative scale parameter. -/
private theorem continuous_affine_abs_inv_sq (X : ℝ) (hX : 0 ≤ X) :
    Continuous (fun t : ℝ => ((1 + X * |t|) ^ 2)⁻¹) :=
  ((continuous_const.add (continuous_const.mul continuous_abs)).pow 2).inv₀
    (fun t => pow_ne_zero _ (add_pos_of_pos_of_nonneg one_pos (mul_nonneg hX (abs_nonneg t))).ne')
/-- For a positive scale X, the integral of the radial profile over the basic period is at most 2/X. -/
private theorem integral_affine_abs_inv_sq_le (X : ℝ) (hX : 0 < X) :
    (∫ t in Set.Icc (-(1 / 2 : ℝ)) (1 / 2), ((1 + X * |t|) ^ 2)⁻¹) ≤ 2 / X := by
  let K (t : ℝ) := ((1 + X * |t|) ^ 2)⁻¹
  let u := (1 / 2 : ℝ)
  have hu : 0 ≤ u := by dsimp [u]; norm_num
  have hK := continuous_affine_abs_inv_sq X hX.le
  have hOn : (∫ t in (0 : ℝ)..u, K t) = ∫ t in (0 : ℝ)..u, (1 + X * t) ^ (-2 : ℝ) := by
    apply intervalIntegral.integral_congr
    intro t ht
    rw [Set.uIcc_of_le hu] at ht
    dsimp [K]
    have hv : 0 ≤ 1 + X * t := add_nonneg zero_le_one (mul_nonneg hX.le ht.1)
    rw [abs_of_nonneg ht.1, Real.rpow_neg hv (2 : ℝ), Real.rpow_ofNat]
  have hReflect : (∫ t in -u..(0 : ℝ), K t) = ∫ t in (0 : ℝ)..u, K t := by
    calc
      _ = ∫ t in (0 : ℝ)..u, K (-t) := by
        simpa only [neg_zero] using (intervalIntegral.integral_comp_neg (a := 0) (b := u) K).symm
      _ = _ := by simp only [K, abs_neg]
  have hTail : (∫ t in (1 : ℝ)..1 + X * u, t ^ (-2 : ℝ)) ≤ 1 := by
    rw [intervalIntegral.integral_of_le (le_add_of_nonneg_right (mul_nonneg hX.le hu))]
    refine (setIntegral_mono_set (integrableOn_Ioi_rpow_of_lt (by norm_num) (by norm_num))
      (ae_restrict_of_forall_mem measurableSet_Ioi (fun t ht => Real.rpow_nonneg (zero_le_one.trans ht.le) _))
      Set.Ioc_subset_Ioi_self.eventuallySubset).trans_eq ?_
    rw [integral_Ioi_rpow_of_lt (by norm_num) (by norm_num)]
    norm_num
  calc
    _ = ∫ t in -u..u, K t := by
      rw [intervalIntegral.integral_of_le (by linarith), setIntegral_congr_set Ioc_ae_eq_Icc]
    _ = (∫ t in -u..(0 : ℝ), K t) + ∫ t in (0 : ℝ)..u, K t :=
      (intervalIntegral.integral_add_adjacent_intervals (hK.intervalIntegrable (-u) 0)
        (hK.intervalIntegrable 0 u)).symm
    _ = 2 * (∫ t in (0 : ℝ)..u, (1 + X * t) ^ (-2 : ℝ)) := by rw [hReflect, hOn]; ring
    _ = 2 * (X⁻¹ * (∫ t in (1 : ℝ)..1 + X * u, t ^ (-2 : ℝ))) := by
      have h := intervalIntegral.integral_comp_add_mul (a := 0) (b := u)
        (fun t : ℝ => t ^ (-2 : ℝ)) hX.ne' 1
      rw [show (∫ t in (0 : ℝ)..u, (1 + X * t) ^ (-2 : ℝ)) = _ from by
        simpa only [mul_zero, add_zero, smul_eq_mul] using h]
    _ ≤ _ := by
      rw [div_eq_mul_inv]
      exact mul_le_mul_of_nonneg_left
        ((mul_le_mul_of_nonneg_left hTail (inv_nonneg.mpr hX.le)).trans_eq (mul_one _)) (by norm_num)

set_option maxHeartbeats 650000 in
/-- The conductor-one arc bounds already give the full-circle square mean. -/
theorem ArcSignal.HasArcBounds.hasSquareMean {f : ArcSignal} (hf : f.HasArcBounds) :
    f.HasSquareMean := by
  intro η hη
  obtain ⟨C, X₀, hC, hX₀, hArc⟩ := hf (η / 2) (by positivity)
  refine ⟨4 * (C + C ^ 2), X₀, by positivity, hX₀, ?_⟩
  intro x hx
  have h := hArc x hx
  have hX : 0 < x.X := by linarith [x.two_le]
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hq : (1 : ℝ) ≤ 2 * x.X := by linarith [x.two_le]
  let S := Set.Icc (-(1 / 2 : ℝ)) (1 / 2)
  let E (t : ℝ) := ‖arcError (f.value x) (f.reference x) 1 0 t‖ ^ 2
  let K (t : ℝ) := ((1 + x.X * |t|) ^ 2)⁻¹
  let B := C ^ 2 * x.X ^ (2 + η)
  have hVol : (volume : Measure Circle) = circleMeasure := by
    rw [AddCircle.volume_eq_smul_haarAddCircle]
    simp [circleMeasure]
  have hLift : squareIntegral (f.value x) Set.univ = ∫ t in S, ‖f.value x (t : Circle)‖ ^ 2 := by
    have hLift := UnitAddCircle.integral_preimage (-(1 / 2)) (fun θ => ‖f.value x θ‖ ^ 2)
    rw [show -(1 / 2 : ℝ) + 1 = 1 / 2 by norm_num, hVol,
      setIntegral_congr_set Ioc_ae_eq_Icc] at hLift
    simpa only [squareIntegral, Measure.restrict_univ] using hLift.symm
  have hOne : reducedNumerators 1 = {0} := by simp [reducedNumerators]
  have hEm : Measurable E :=
    (((f.continuous_value x).measurable.comp (continuous_arcPoint 1 0).measurable).sub
      (f.measurable_reference x 1)).norm.pow_const 2
  have hEI : IntegrableOn E S := by
    have hS : volume S ≠ ⊤ := by simp [S, Real.volume_Icc]
    refine (integrableOn_const (C := C * x.X ^ (1 + η / 2) * (1 + x.X / 2)) hS).mono'
      hEm.aestronglyMeasurable ?_
    refine (ae_restrict_mem measurableSet_Icc).mono fun t ht => ?_
    rw [Real.norm_of_nonneg (show 0 ≤ E t from sq_nonneg _)]
    let H := 1 + x.X * |t|
    have ht' : |t| ≤ 1 / 2 := abs_le.mpr ht
    have hH₁ : 1 ≤ H := le_add_of_nonneg_right (mul_nonneg hX.le (abs_nonneg t))
    have hH₂ : 1 + x.X * |t| < 2 * H := by linarith only [hH₁, show 1 + x.X * |t| = H from rfl]
    have hp := (h 1 H le_rfl (by simpa only [Nat.cast_one] using hq) hH₁).2.1
      0 (by simp only [hOne, Finset.mem_singleton]) t ⟨ht'.trans (by norm_num), le_rfl, hH₂⟩
    have hHt : H ≤ 1 + x.X / 2 := by
      dsimp [H]
      have hh := mul_le_mul_of_nonneg_left ht' hX.le
      linarith only [hh]
    simp only [Nat.cast_one, mul_one] at hp
    exact hp.trans (mul_le_mul_of_nonneg_left hHt (by positivity))
  have hKI : IntegrableOn K S :=
    (continuous_affine_abs_inv_sq x.X hX.le).continuousOn.integrableOn_compact isCompact_Icc
  have hPoint (t : ℝ) (ht : t ∈ S) : ‖f.value x (t : Circle)‖ ^ 2 ≤ 2 * (E t + B * K t) := by
    have ht' : |t| ≤ 1 := (abs_le.mpr ht).trans (by norm_num)
    have hRef := h.reference_le (q := 1) le_rfl (by simpa only [Nat.cast_one] using hq) ht'
    have hRefSq : ‖f.reference x 1 t‖ ^ 2 ≤ B * K t := by
      refine (pow_le_pow_left₀ (norm_nonneg _) hRef 2).trans_eq ?_
      dsimp [B, K]
      simp only [Nat.cast_one, one_mul, div_pow]
      rw [mul_pow, pow_two (x.X ^ (1 + η / 2)), ← Real.rpow_add hX,
        show (1 + η / 2) + (1 + η / 2) = 2 + η by ring, div_eq_mul_inv]
    let v := arcError (f.value x) (f.reference x) 1 0 t
    let w := f.reference x 1 t
    have hEq : f.value x (t : Circle) = v + w := by simp [v, w, arcError, arcPoint, rationalPoint]
    calc
      _ ≤ (‖v‖ + ‖w‖) ^ 2 := by rw [hEq]; exact pow_le_pow_left₀ (norm_nonneg _) (norm_add_le _ _) _
      _ ≤ 2 * (‖v‖ ^ 2 + ‖w‖ ^ 2) := by nlinarith only [sq_nonneg (‖v‖ - ‖w‖)]
      _ ≤ _ := mul_le_mul_of_nonneg_left (add_le_add le_rfl hRefSq) (by norm_num)
  have hEmean : (∫ t in S, E t) ≤ 2 * C * x.X ^ (1 + η) := by
    have he := arcError_squareIntegral x _ _ (η / 2) C hC (f.continuous_value x).measurable
      (f.measurable_reference x) h 1 le_rfl (by simpa only [Nat.cast_one] using hq) (1 / 2)
        (by norm_num) (by norm_num)
    have he' : (∫ t in S, E t) ≤ 2 * C * x.X ^ (η / 2) * (1 + x.X / 2) := by
      simpa only [hOne, Finset.sum_singleton, Nat.cast_one, mul_one, S, E, mul_one_div] using he
    calc
      _ ≤ 2 * C * x.X ^ (η / 2) * (1 + x.X / 2) := he'
      _ ≤ 2 * C * x.X ^ (η / 2) * x.X := mul_le_mul_of_nonneg_left (by linarith [x.two_le]) (by positivity)
      _ = 2 * C * x.X ^ (1 + η / 2) := by rw [Real.rpow_add hX 1 (η / 2), Real.rpow_one]; ring
      _ ≤ _ := mul_le_mul_of_nonneg_left
        (Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith)) (by positivity)
  have hKmean : B * (∫ t in S, K t) ≤ 2 * C ^ 2 * x.X ^ (1 + η) := by
    calc
      _ ≤ B * (2 / x.X) := mul_le_mul_of_nonneg_left (integral_affine_abs_inv_sq_le _ hX)
        (by dsimp [B]; positivity)
      _ = _ := by
        dsimp [B]
        rw [show 2 + η = (1 + η) + 1 by ring, Real.rpow_add_one hX.ne']
        field_simp
  rw [hLift]
  calc
    _ ≤ ∫ t in S, 2 * (E t + B * K t) :=
      integral_mono_of_nonneg (Filter.Eventually.of_forall fun _ => sq_nonneg _)
        ((hEI.add (hKI.const_mul B)).const_mul 2) ((ae_restrict_mem measurableSet_Icc).mono hPoint)
    _ = 2 * ((∫ t in S, E t) + B * (∫ t in S, K t)) := by
      rw [integral_const_mul, integral_add hEI (hKI.const_mul B), integral_const_mul]
    _ ≤ _ := (mul_le_mul_of_nonneg_left (add_le_add hEmean hKmean) (by norm_num)).trans_eq (by ring)
/-- Multiplying a signal by a scalar multiplies its square integral by the squared norm. -/
private theorem squareIntegral_const_mul_eq (c : ℂ) (f : Circle → ℂ) (E : Set Circle) :
    squareIntegral (fun θ => c * f θ) E = ‖c‖ ^ 2 * squareIntegral f E := by
  unfold squareIntegral
  simp only [norm_mul, mul_pow, integral_const_mul]
/-- The square integral of a sum is at most twice the sum of the two square integrals. -/
private theorem squareIntegral_add_le {f g : Circle → ℂ}
    (hf : MemLp f 2 circleMeasure) (hg : MemLp g 2 circleMeasure) :
    squareIntegral (fun θ => f θ + g θ) Set.univ ≤
      2 * (squareIntegral f Set.univ + squareIntegral g Set.univ) := by
  have hfI := (memLp_two_iff_integrable_sq_norm hf.aestronglyMeasurable).mp hf
  have hgI := (memLp_two_iff_integrable_sq_norm hg.aestronglyMeasurable).mp hg
  have hPoint (θ : Circle) : ‖f θ + g θ‖ ^ 2 ≤ 2 * (‖f θ‖ ^ 2 + ‖g θ‖ ^ 2) :=
    (pow_le_pow_left₀ (norm_nonneg _) (norm_add_le _ _) _).trans
      (by nlinarith only [sq_nonneg (‖f θ‖ - ‖g θ‖)])
  unfold squareIntegral
  simp only [Measure.restrict_univ]
  rw [← integral_add hfI hgI, ← integral_const_mul]
  exact integral_mono_of_nonneg (Filter.Eventually.of_forall fun _ => sq_nonneg _)
    ((hfI.add hgI).const_mul 2) (Filter.Eventually.of_forall hPoint)

set_option maxHeartbeats 650000 in
/-- Join the major-arc square replacement to the minor-arc product of the
actual factors of the difference of squares. -/
theorem wholeCircle_squareError_of_minorFactorization (p : DualHeightParameters)
    (f g A B : ArcSignal) (hf : f.HasArcBounds) (hg : g.HasArcBounds)
    (hA : A.HasArcBounds) (hB : B.HasArcBounds) (hSamples : HasDualHeightSampleBounds p A B)
    (hExclude : HasDualHeightExclusion p A B) (c : ℂ)
    (hFactor : ∀ (x : Scale) (θ : Circle), arcSquareDifference x f g θ =
      c * (A.value x θ * B.value x θ)) (ε : ℝ) (hε : 0 < ε) :
    ∃ C X₀ : ℝ, 0 < C ∧ 16 ≤ X₀ ∧ ∀ x : Scale, X₀ ≤ x.X →
      MemLp (arcSquareError x f g) 2 circleMeasure ∧
        squareIntegral (arcSquareError x f g) Set.univ ≤ C * x.X ^ (5 / 2 - p.delta + ε) := by
  obtain ⟨C₁, X₁, hC₁, _, hMaj⟩ := majorArcSquareReplacement f g hf hg ε hε
  obtain ⟨C₂, X₂, hC₂, _, hMin⟩ :=
    minorArc_productSquare_of_dualHeight p A B hA hB hSamples hExclude
      hA.hasSquareMean hB.hasSquareMean ε hε
  obtain ⟨D, XD, hD, _, hF⟩ := hf 1 (by norm_num)
  obtain ⟨G, XG, hG, _, hGArc⟩ := hg 1 (by norm_num)
  let X₀ := max 16 (max (max X₁ X₂) (max XD XG))
  refine ⟨C₁ + ‖c‖ ^ 2 * C₂, X₀, by positivity, le_max_left _ _, ?_⟩
  intro x hx
  have hx' : max (max X₁ X₂) (max XD XG) ≤ x.X := (le_max_right _ _).trans hx
  have hx₁₂ : max X₁ X₂ ≤ x.X := (le_max_left _ _).trans hx'
  have hxDG : max XD XG ≤ x.X := (le_max_right _ _).trans hx'
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hLp := arcSquareError_memLp_of_arcBounds x f g ((le_max_left _ _).trans hx)
    hD hG (hF x ((le_max_left _ _).trans hxDG)) (hGArc x ((le_max_right _ _).trans hxDG)) 2
  refine ⟨hLp, ?_⟩
  have hCircle : squareIntegral (arcSquareError x f g) Set.univ =
      squareIntegral (arcSquareError x f g) x.majorArcs +
        squareIntegral (arcSquareError x f g) x.minorArcs := by
    unfold squareIntegral Scale.minorArcs
    rw [Measure.restrict_univ]
    exact (integral_add_compl x.measurableSet_majorArcs
      ((memLp_two_iff_integrable_sq_norm hLp.aestronglyMeasurable).mp hLp)).symm
  have hMaj' : squareIntegral (arcSquareError x f g) x.majorArcs ≤ C₁ * x.X ^ (5 / 2 - p.delta + ε) :=
    (hMaj x ((le_max_left _ _).trans hx₁₂)).trans
      (mul_le_mul_of_nonneg_left
        (Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith only [p.delta_lt])) hC₁.le)
  have hMinEq : squareIntegral (arcSquareError x f g) x.minorArcs =
      squareIntegral (fun θ => c * (A.value x θ * B.value x θ)) x.minorArcs := by
    unfold squareIntegral
    refine integral_congr_ae ((ae_restrict_mem x.measurableSet_majorArcs.compl).mono fun θ hθ => ?_)
    simp only [arcSquareError, arcMajorSquare, piecewiseReference_eq_zero_of_mem_minorArcs x _ hθ,
      sub_self, sub_zero, hFactor]
  rw [hCircle, hMinEq, squareIntegral_const_mul_eq]
  exact (add_le_add hMaj' (mul_le_mul_of_nonneg_left (hMin x ((le_max_right _ _).trans hx₁₂)) (sq_nonneg _))).trans_eq
    (by ring)
/-- Uniform whole-circle second moments with a common exponent give the same exponent for a finite sum. -/
private theorem wholeCircle_squareIntegral_finsetSum {ι : Type*} (I : Finset ι)
    (F : ι → Scale → Circle → ℂ) (r : ℝ)
    (hF : ∀ i ∈ I, ∃ C X₀ : ℝ, 0 < C ∧ 16 ≤ X₀ ∧ ∀ x : Scale, X₀ ≤ x.X →
      MemLp (F i x) 2 circleMeasure ∧ squareIntegral (F i x) Set.univ ≤ C * x.X ^ r) :
    ∃ C X₀ : ℝ, 0 < C ∧ 16 ≤ X₀ ∧ ∀ x : Scale, X₀ ≤ x.X →
      MemLp (fun θ => ∑ i ∈ I, F i x θ) 2 circleMeasure ∧
        squareIntegral (fun θ => ∑ i ∈ I, F i x θ) Set.univ ≤ C * x.X ^ r := by
  classical
  induction I using Finset.induction_on with
  | empty =>
      refine ⟨1, 16, by norm_num, le_rfl, fun x _ => ?_⟩
      constructor
      · simp
      · have hX : 0 ≤ x.X := by linarith [x.two_le]
        simpa [squareIntegral] using Real.rpow_nonneg hX r
  | insert i I hi ih =>
      obtain ⟨Ci, Xi, hCi, hXi, hSingle⟩ := hF i (Finset.mem_insert_self _ _)
      obtain ⟨C, X₀, hC, _, hSum⟩ := ih (fun j hj => hF j (Finset.mem_insert_of_mem hj))
      refine ⟨2 * (Ci + C), max Xi X₀, by positivity, hXi.trans (le_max_left _ _), ?_⟩
      intro x hx
      obtain ⟨hLp₁, hBound₁⟩ := hSingle x ((le_max_left _ _).trans hx)
      obtain ⟨hLp₂, hBound₂⟩ := hSum x ((le_max_right _ _).trans hx)
      have hEq : (fun θ => ∑ j ∈ insert i I, F j x θ) =
          fun θ => F i x θ + ∑ j ∈ I, F j x θ := by
        funext θ
        rw [Finset.sum_insert hi]
      rw [hEq]
      exact ⟨hLp₁.add hLp₂, (squareIntegral_add_le hLp₁ hLp₂).trans
        ((mul_le_mul_of_nonneg_left (add_le_add hBound₁ hBound₂) (by norm_num)).trans_eq (by ring))⟩

set_option maxHeartbeats 650000 in
/-- Combine the main square and the finitely many selected cross products
for the same comparison and the same local references. -/
theorem CubeRootComparison.wholeCircleSquare_of_dualHeight {ι κ : Type*}
    (p : DualHeightParameters) (m : CubeRootComparison ι κ)
    (hF : mangoldtSignal.HasArcBounds) (hT : m.comparisonSignal.HasArcBounds)
    (hCrossArc : ∀ k ∈ m.crossIndices, (m.crossFactors k).1.HasArcBounds ∧ (m.crossFactors k).2.HasArcBounds)
    (hMainSamples : HasDualHeightSampleBounds p (mangoldtSignal.sub m.comparisonSignal)
      (mangoldtSignal.add m.comparisonSignal))
    (hMainExclude : HasDualHeightExclusion p (mangoldtSignal.sub m.comparisonSignal)
      (mangoldtSignal.add m.comparisonSignal))
    (hCrossSamples : ∀ k ∈ m.crossIndices, HasDualHeightSampleBounds p (m.crossFactors k).1 (m.crossFactors k).2)
    (hCrossExclude : ∀ k ∈ m.crossIndices, HasDualHeightExclusion p (m.crossFactors k).1 (m.crossFactors k).2)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ x : Scale, X₀ ≤ x.X →
      MemLp (m.squareError x) 2 circleMeasure ∧
        squareIntegral (m.squareError x) Set.univ ≤ C * x.X ^ (5 / 2 - p.delta + ε) := by
  let D (x : Scale) := arcSquareError x mangoldtSignal m.comparisonSignal
  let T (k : (ι × κ) ⊕ Bool) (x : Scale) := arcSquareError x (m.crossPlus k) (m.crossMinus k)
  let r := 5 / 2 - p.delta + ε
  obtain ⟨C₁, X₁, hC₁, hX₁, hMain⟩ :=
    wholeCircle_squareError_of_minorFactorization p mangoldtSignal m.comparisonSignal
      (mangoldtSignal.sub m.comparisonSignal) (mangoldtSignal.add m.comparisonSignal)
      hF hT (hF.sub hT) (hF.add hT) hMainSamples hMainExclude 1 (by
        intro x θ
        simp only [arcSquareDifference, ArcSignal.sub, ArcSignal.add_value, one_mul]
        ring) ε hε
  have hCross (k : (ι × κ) ⊕ Bool) (hk : k ∈ m.crossIndices) :
      ∃ C X₀ : ℝ, 0 < C ∧ 16 ≤ X₀ ∧ ∀ x : Scale, X₀ ≤ x.X →
        MemLp (T k x) 2 circleMeasure ∧ squareIntegral (T k x) Set.univ ≤ C * x.X ^ r := by
    obtain ⟨hA, hB⟩ := hCrossArc k hk
    refine wholeCircle_squareError_of_minorFactorization p (m.crossPlus k) (m.crossMinus k)
      (m.crossFactors k).1 (m.crossFactors k).2 (hA.add hB) (hB.sub hA) hA hB
      (hCrossSamples k hk) (hCrossExclude k hk) 4 ?_ ε hε
    intro x θ
    simp only [arcSquareDifference, CubeRootComparison.crossPlus, CubeRootComparison.crossMinus,
      ArcSignal.add_value, ArcSignal.sub]
    ring
  obtain ⟨C₂, X₂, hC₂, _, hCrossSum⟩ := wholeCircle_squareIntegral_finsetSum m.crossIndices T r hCross
  refine ⟨2 * (C₁ + C₂), max X₁ X₂, by positivity,
    (by norm_num : (2 : ℝ) ≤ 16).trans (hX₁.trans (le_max_left _ _)), ?_⟩
  intro x hx
  obtain ⟨hL₁, hBound₁⟩ := hMain x ((le_max_left _ _).trans hx)
  obtain ⟨hL₂, hBound₂⟩ := hCrossSum x ((le_max_right _ _).trans hx)
  let S (θ : Circle) := ∑ k ∈ m.crossIndices, T k x θ
  let W (θ : Circle) := (-(1 / 2) : ℂ) * S θ
  have hW : MemLp W 2 circleMeasure := hL₂.const_mul _
  have hWBound : squareIntegral W Set.univ ≤ C₂ * x.X ^ r := by
    calc
      _ = ‖(-(1 / 2) : ℂ)‖ ^ 2 * squareIntegral S Set.univ := squareIntegral_const_mul_eq _ _ _
      _ ≤ 1 * (C₂ * x.X ^ r) := mul_le_mul (by norm_num [norm_div]) hBound₂
        (integral_nonneg (fun _ => sq_nonneg _)) (by norm_num)
      _ = _ := one_mul _
  have hEq : m.squareError x = fun θ => D x θ + W θ := by
    funext θ
    rw [m.squareError_eq_arcSquareErrors x (hX₁.trans ((le_max_left _ _).trans hx))]
    dsimp [D, W, S, T]
    ring
  rw [hEq]
  exact ⟨hL₁.add hW, (squareIntegral_add_le hL₁ hW).trans
    ((mul_le_mul_of_nonneg_left (add_le_add hBound₁ hWBound) (by norm_num)).trans_eq (by ring))⟩

end LeanGoldbach
