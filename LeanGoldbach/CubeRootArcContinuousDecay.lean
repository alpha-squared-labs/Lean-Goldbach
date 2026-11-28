/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootArcReplacement

/-! Real-axis decay for the full continuous comparison references. -/

noncomputable section

open Finset MeasureTheory Set Filter
open scoped ContDiff SchwartzMap

namespace LeanGoldbach
/-- A single continuous dyadic box decays as the reciprocal of one plus the scaled frequency, with a cubic logarithmic loss. -/
private theorem norm_cubeRootContinuousBoxReference_le {k : ℕ} (i₀ : Fin k)
    (G : 𝓢(EuclideanSpace ℝ (Fin k), ℂ)) :
    ∃ C : ℝ, 0 < C ∧ ∀ (x : Scale), 16 ≤ x.X →
      ∀ (cutoff : Fin k → ℝ) (w : (Fin k → ℝ) → ℝ) (r : Fin k → ℕ),
        (∀ i, 8 ≤ cutoff i) → CubeRootBoxWeight x G w →
        (k = 1 → ∀ t, (∀ i, 1 ≤ t i) → w t ≠ 0 → (∏ i, t i) ≤ Real.sqrt x.X) →
        ∀ β : ℝ, ‖cubeRootContinuousTupleReference x cutoff (fun t => w t * cubeRootDyadicWeight r t) β‖ ≤
          C * x.X * x.log ^ 3 / (1 + x.X * |β|) := by
  obtain ⟨bounds, hw⟩ := smoothDyadicBox_has_bounds
  obtain ⟨D, hD, hDecay⟩ := norm_cubeRootLayerContinuousMellin_le bounds 3
  obtain ⟨B, hB, hMellin⟩ := norm_cubeRootBoxMellinTransform_le_of_decay i₀ G
  let C := B * D ^ k * (2 : ℝ) ^ k
  refine ⟨C, by dsimp only [C]; positivity, ?_⟩
  intro x hx cutoff w r hCut hW hSingle β
  let j (_ : Fin k) : ℕ := 1
  let g (_ : Fin k) : ℕ := 1
  let P := cubeRootBoxScale r
  let Y (i : Fin k) : ℝ := (2 : ℝ) ^ r i
  have hCut' (i : Fin k) : 1 < cutoff i := (by norm_num : (1 : ℝ) < 8).trans_le (hCut i)
  have hCut₀ (i : Fin k) : 0 < cutoff i := zero_lt_one.trans (hCut' i)
  have hMix :
      cubeRootWeightedBoxMixedTerm x 1 cutoff w j r g Finset.univ β =
        cubeRootContinuousTupleReference x cutoff (fun t => w t * cubeRootDyadicWeight r t) β := by
    have h := integral_cubeRootFullCoordinate_eq_continuous x cutoff j (fun t => w t * cubeRootDyadicWeight r t) β
    rw [ite_eq_left (show ∀ i, j i = 1 from fun _ => rfl)] at h
    exact h
  rw [← hMix]
  have hX : 0 < x.X := by linarith only [x.two_le]
  have hP : 0 ≤ P := Finset.prod_nonneg (fun _ _ => by positivity)
  have hLog := zero_le_one.trans (one_le_arcScaleLog x)
  by_cases hr : cubeRootBoxScalesValid x r
  · have hg : g ∈ roughGcdLayers 1 k := by
      refine Finset.mem_filter.mpr ⟨Fintype.mem_piFinset.mpr (fun i => ?_), ?_⟩
      · exact Nat.mem_divisors.mpr ⟨by simp [g], by decide⟩
      · simp [g]
    let _ : NeZero (1 / (∏ i, g i)) := ⟨by simp [g]⟩
    let F (i : Fin k) := cubeRootLayerContinuousMellin x 1 1 (Y i) (cutoff i) smoothDyadicBox
    have hT : (cubeRootBoxMixedMellin x 1 cutoff j r g 1 Finset.univ) = F := by
      funext i
      simp [cubeRootBoxMixedMellin, cubeRootBoxContinuousMellin, j, g, Y, F]
    rw [cubeRootWeightedBoxMixedTerm_eq_mellin x 1 cutoff hCut' w j r g hg Finset.univ i₀ G hW, hT]
    let M (i : Fin k) := D * Y i
    have hM (i : Fin k) : 0 ≤ M i := by dsimp only [M, Y]; positivity
    have hF (i : Fin k) : Measurable (F i) :=
      measurable_cubeRootLayerContinuousMellin x _ _ _ (hCut' i) hw.1.continuous.measurable
    have hDec (i : Fin k) (t : ℝ) : ‖F i t‖ ≤ M i / (1 + |t|) ^ (3 : ℕ) := by
      have h := hDecay x 1 1 (Y i) (cutoff i) t smoothDyadicBox Nat.one_pos (hr.1 i).1 (hr.1 i).2 (hCut₀ i) hw
      simpa only [M, Nat.cast_one, one_mul] using h
    have hMass (i : Fin k) (t : ℝ) : ‖F i t‖ ≤ M i :=
      (hDec i t).trans (div_le_self (hM i) (one_le_pow₀ (le_add_of_nonneg_right (abs_nonneg _))))
    have hProd : (∏ i, M i) = D ^ k * P := by
      simp only [M, Y, P, cubeRootBoxScale, Finset.prod_mul_distrib, Finset.prod_const,
        Finset.card_univ, Fintype.card_fin]
    calc
      _ ≤ B * (∏ i, M i) * x.log / (1 + P * |β|) := hMellin x r F M hr hF hM hMass i₀ (hDec i₀) β
      _ = B * D ^ k * x.log * (P / (1 + P * |β|)) := by rw [hProd]; ring
      _ ≤ B * D ^ k * x.log * ((2 : ℝ) ^ k * (x.X * x.log ^ 2) / (1 + x.X * |β|)) :=
        mul_le_mul_of_nonneg_left (cubeRootBoxScale_div_decay_le x r hr β) (by positivity)
      _ = _ := by dsimp only [C]; ring
  · have hZero :
        cubeRootWeightedBoxMixedTerm x 1 cutoff w j r g Finset.univ β = 0 := by
      apply cubeRootWeightedBoxMixedTerm_zero_of_support x 1 cutoff w j r g Finset.univ β hCut₀
        (fun _ => Nat.one_pos)
      intro t ht
      by_contra h
      obtain ⟨hw₀, hd₀⟩ := mul_ne_zero_iff.mp h
      have hP' : (∏ i, t i) ≤ x.X * x.log ^ 2 := le_of_not_gt (fun h => hw₀ (hW.zero_of_product_lt _ h))
      have hEight (i : Fin k) : 8 < t i := (hCut i).trans_lt (ht i)
      have hOne (i : Fin k) : 1 ≤ t i := by linarith only [hEight i]
      exact hr (cubeRootBoxScalesValid_of_nonzero x (Nat.zero_lt_of_lt i₀.prop) hx hEight hd₀ hP'
        (fun hk => hSingle hk t hOne hw₀))
    rw [hZero, norm_zero]
    positivity
/-- Summing the dyadic boxes yields frequency decay for the arity-k tuple with logarithmic loss of order k+3. -/
private theorem norm_cubeRootContinuousTupleReference_logBound {k : ℕ} (i₀ : Fin k)
    (G : 𝓢(EuclideanSpace ℝ (Fin k), ℂ)) :
    ∃ C : ℝ, 0 < C ∧ ∀ (x : Scale), 16 ≤ x.X →
      ∀ (cutoff : Fin k → ℝ) (w : (Fin k → ℝ) → ℝ),
        (∀ i, 8 ≤ cutoff i) → CubeRootBoxWeight x G w → Measurable w →
        (k = 1 → ∀ t, (∀ i, 1 ≤ t i) → w t ≠ 0 → (∏ i, t i) ≤ Real.sqrt x.X) →
        ∀ β : ℝ, ‖cubeRootContinuousTupleReference x cutoff w β‖ ≤
          C * x.X * x.log ^ (k + 3) / (1 + x.X * |β|) := by
  obtain ⟨C, hC, hBox⟩ := norm_cubeRootContinuousBoxReference_le i₀ G
  let A := 3 / Real.log 2 + 2
  have hA : 0 < A := by dsimp only [A]; positivity
  refine ⟨A ^ k * C, by positivity, ?_⟩
  intro x hx cutoff w hCut hW hMeas hSingle β
  let ν (i : Fin k) := groupedContinuousCoordinate x (cutoff i)
  let _ (i : Fin k) := finite_groupedContinuousCoordinate x (cutoff i) ((by norm_num : (1 : ℝ) < 8).trans_le (hCut i))
  have hPi : ∀ᵐ t : Fin k → ℝ ∂Measure.pi ν, ∀ i, 1 ≤ t i :=
    Filter.eventually_all.mpr fun i => Measure.tendsto_eval_ae_ae.eventually
      ((ae_cutoff_lt_groupedContinuousCoordinate x ((by norm_num : (0 : ℝ) < 8).trans_le (hCut i))).mono
        (fun t ht => (by norm_num : (1 : ℝ) ≤ 8).trans ((hCut i).trans ht.le)))
  have hFull : cubeRootContinuousTupleReference x cutoff w β =
      ∑ r ∈ cubeRootDyadicBoxes x k, cubeRootContinuousTupleReference x cutoff (fun t => w t * cubeRootDyadicWeight r t) β :=
    integral_cubeRootTuple_eq_sum_dyadic x (Measure.pi ν) w β hPi hMeas hW.continuousOn hW.zero_of_product_lt
  rw [hFull]
  let W := C * x.X * x.log ^ 3 / (1 + x.X * |β|)
  have hX : 0 < x.X := by linarith only [x.two_le]
  have hLog := zero_le_one.trans (one_le_arcScaleLog x)
  have hW₀ : 0 ≤ W := by dsimp only [W]; positivity
  calc
    _ ≤ ∑ _ ∈ cubeRootDyadicBoxes x k, W := (norm_sum_le _ _).trans (Finset.sum_le_sum fun r _ =>
      hBox x hx cutoff w r hCut hW hSingle β)
    _ ≤ (A * x.log) ^ k * W := by
      rw [Finset.sum_const, nsmul_eq_mul]
      exact mul_le_mul_of_nonneg_right (card_cubeRootDyadicBoxes_le x k) hW₀
    _ = _ := by rw [mul_pow, pow_add]; dsimp only [W]; ring

attribute [local irreducible] groupedMaxAtoms
/-- A uniform reference bound with numerator X to the power s and denominator one plus the absolute scaled frequency. -/
def CubeRootReferenceBound (s : ℝ) (F : Scale → ℝ → ℂ) : Prop :=
  ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ (x : Scale), X₀ ≤ x.X → ∀ β : ℝ,
    ‖F x β‖ ≤ C * x.X ^ s / (1 + x.X * |β|)

/-- All these references share the same additive decay and allow any positive power loss. -/
def CubeRootContinuousReferenceDecay (F : Scale → ℝ → ℂ) : Prop :=
  ∀ η : ℝ, 0 < η → CubeRootReferenceBound (1 + η) F
/-- The finite collection of admissible smooth continuous tuple references satisfies the common decay estimate. -/
private theorem norm_cubeRootContinuousFamily_le {τ : ℕ → Type*} (S : ∀ k, Finset (τ k))
    (G : ∀ k : ℕ, τ k → 𝓢(EuclideanSpace ℝ (Fin k), ℂ))
    (cutoff : ∀ k : ℕ, τ k → Scale → Fin k → ℝ)
    (w : ∀ k : ℕ, τ k → Scale → (Fin k → ℝ) → ℝ)
    {ζ : ℝ} (hζ : 0 < ζ)
    (hRough : ∀ x k a i, x.X ^ ζ ≤ cutoff k a x i)
    (hWeight : ∀ x k a, CubeRootBoxWeight x (G k a) (w k a x))
    (hMeas : ∀ x k a, Measurable (w k a x))
    (hSingle : ∀ x k a, a ∈ S k → k = 1 →
      ∀ t, (∀ i, 1 ≤ t i) → w k a x t ≠ 0 → (∏ i, t i) ≤ Real.sqrt x.X) :
    CubeRootContinuousReferenceDecay (fun x β => ∑ k ∈ Finset.Icc 1 groupedMaxAtoms, ∑ a ∈ S k,
      cubeRootContinuousTupleReference x (cutoff k a x) (w k a x) β) := by
  classical
  intro η hη
  let T := (Finset.Icc 1 groupedMaxAtoms).sigma S
  have hData (s : T) := norm_cubeRootContinuousTupleReference_logBound
    (⟨0, (Finset.mem_Icc.mp (Finset.mem_sigma.mp s.property).1).1⟩ : Fin s.val.1) (G s.val.1 s.val.2)
  choose C hC hBox using hData
  obtain ⟨L₀, _, hLog⟩ := Scale.eventually_log_pow_le_rpow (groupedMaxAtoms + 3) η hη
  let Z := (8 : ℝ) ^ ζ⁻¹
  let X₀ := max 16 (max Z L₀)
  let A := 1 + ∑ s ∈ T.attach, C s
  have hA : 0 < A := zero_lt_one.trans_le (le_add_of_nonneg_right (Finset.sum_nonneg fun s _ => (hC s).le))
  refine ⟨A, X₀, hA, (by norm_num : (2 : ℝ) ≤ 16).trans (le_max_left _ _), ?_⟩
  intro x hx β
  have h16 : 16 ≤ x.X := (le_max_left _ _).trans hx
  have hZ : Z ≤ x.X := ((le_max_left _ _).trans (le_max_right 16 (max Z L₀))).trans hx
  have hL : L₀ ≤ x.X := ((le_max_right _ _).trans (le_max_right 16 (max Z L₀))).trans hx
  have hX : 0 < x.X := by linarith only [x.two_le]
  have hEight : 8 ≤ x.X ^ ζ := by
    rw [← Real.rpow_inv_rpow (by norm_num : (0 : ℝ) ≤ 8) hζ.ne']
    exact Real.rpow_le_rpow (by positivity) hZ hζ.le
  let F (s : Σ k, τ k) := cubeRootContinuousTupleReference x (cutoff s.1 s.2 x) (w s.1 s.2 x) β
  have hBound (s : T) : ‖F s.val‖ ≤ C s * x.X ^ (1 + η) / (1 + x.X * |β|) := by
    have hs := Finset.mem_sigma.mp s.property
    refine (hBox s x h16 (cutoff s.val.1 s.val.2 x) (w s.val.1 s.val.2 x)
      (fun i => hEight.trans (hRough x s.val.1 s.val.2 i))
      (hWeight x s.val.1 s.val.2) (hMeas x s.val.1 s.val.2) (hSingle x s.val.1 s.val.2 hs.2) β).trans ?_
    have hpow : x.log ^ (s.val.1 + 3) ≤ x.X ^ η :=
      (pow_le_pow_right₀ (one_le_arcScaleLog x) (by gcongr; exact (Finset.mem_Icc.mp hs.1).2)).trans (hLog x hL)
    rw [Real.rpow_add hX, Real.rpow_one]
    exact div_le_div_of_nonneg_right
      ((mul_le_mul_of_nonneg_left hpow (mul_nonneg (hC s).le hX.le)).trans_eq (by ring)) (by positivity)
  change ‖∑ k ∈ Finset.Icc 1 groupedMaxAtoms, ∑ a ∈ S k, F ⟨k, a⟩‖ ≤ _
  rw [Finset.sum_sigma', ← Finset.sum_attach T]
  calc
    _ ≤ ∑ s ∈ T.attach, C s * x.X ^ (1 + η) / (1 + x.X * |β|) :=
      (norm_sum_le _ _).trans (Finset.sum_le_sum fun s _ => hBound s)
    _ = (∑ s ∈ T.attach, C s) * x.X ^ (1 + η) / (1 + x.X * |β|) := by
      simp only [div_eq_mul_inv, Finset.sum_mul]
    _ ≤ _ := by
      gcongr
      exact le_add_of_nonneg_left (by norm_num)
/-- Choose a common constant and threshold for a finite family with the same reference exponent. -/
theorem CubeRootReferenceBound.uniform {ι : Type*} {s : ℝ} (I : Finset ι) (F : ι → Scale → ℝ → ℂ)
    (hF : ∀ i ∈ I, CubeRootReferenceBound s (F i)) :
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧ ∀ (x : Scale), X₀ ≤ x.X → ∀ β : ℝ, ∀ i ∈ I,
      ‖F i x β‖ ≤ C * x.X ^ s / (1 + x.X * |β|) := by
  classical
  have h (i : I) := hF i.val i.property
  choose C X₀ hC hX₀ hB using h
  let A := 1 + ∑ i : I, C i
  let Z := 2 + ∑ i : I, X₀ i
  have hA : 0 < A := zero_lt_one.trans_le (le_add_of_nonneg_right (Finset.sum_nonneg fun i _ => (hC i).le))
  have hZ : 2 ≤ Z := le_add_of_nonneg_right (Finset.sum_nonneg fun i _ => zero_le_two.trans (hX₀ i))
  refine ⟨A, Z, hA, hZ, fun x hx β i hi => ?_⟩
  let ii : I := ⟨i, hi⟩
  have hX₀' : X₀ ii ≤ Z :=
    (Finset.single_le_sum (fun l _ => zero_le_two.trans (hX₀ l)) (Finset.mem_univ ii)).trans
      (le_add_of_nonneg_left zero_le_two)
  have hC' : C ii ≤ A :=
    (Finset.single_le_sum (fun l _ => (hC l).le) (Finset.mem_univ ii)).trans (le_add_of_nonneg_left zero_le_one)
  have hX : 0 < x.X := by linarith only [x.two_le]
  exact (hB ii x (hX₀'.trans hx) β).trans (div_le_div_of_nonneg_right
    (mul_le_mul_of_nonneg_right hC' (by positivity)) (by positivity))
/-- A finite sum preserves the uniform bound at a fixed reference exponent. -/
theorem CubeRootReferenceBound.finsetSum {ι : Type*} {s : ℝ} (I : Finset ι) (F : ι → Scale → ℝ → ℂ)
    (hF : ∀ i ∈ I, CubeRootReferenceBound s (F i)) :
    CubeRootReferenceBound s (fun x β => ∑ i ∈ I, F i x β) := by
  obtain ⟨C, X₀, hC, hX₀, h⟩ := CubeRootReferenceBound.uniform I F hF
  refine ⟨((I.card : ℝ) + 1) * C, X₀, by positivity, hX₀, fun x hx β => ?_⟩
  have hX : 0 < x.X := by linarith only [x.two_le]
  calc
    _ ≤ ∑ _ ∈ I, C * x.X ^ s / (1 + x.X * |β|) :=
      (norm_sum_le _ _).trans (Finset.sum_le_sum (h x hx β))
    _ = ((I.card : ℝ) * C) * x.X ^ s / (1 + x.X * |β|) := by rw [Finset.sum_const, nsmul_eq_mul]; ring
    _ ≤ _ := by gcongr; exact le_add_of_nonneg_right zero_le_one
/-- Continuous-reference decay is preserved by finite sums. -/
theorem CubeRootContinuousReferenceDecay.finsetSum {ι : Type*} (I : Finset ι) (F : ι → Scale → ℝ → ℂ)
    (hF : ∀ i ∈ I, CubeRootContinuousReferenceDecay (F i)) :
    CubeRootContinuousReferenceDecay (fun x β => ∑ i ∈ I, F i x β) := by
  intro η hη
  exact CubeRootReferenceBound.finsetSum I F (fun i hi => hF i hi η hη)

variable {c : CubeRootCase}
/-- The continuous logarithmic reference has decay in scaled frequency at every admissible loss exponent. -/
theorem cubeRootLogContinuousReference_decay (p : CubeRootParameters c) :
    CubeRootContinuousReferenceDecay (fun x => cubeRootLogContinuousReference x p) := by
  let G (k : ℕ) (_a : Unit) := logWindowSchwartz (cubeRootLogWindow p (k := k)) (contDiff_cubeRootLogWindow p k)
  let cutoff (k : ℕ) (_a : Unit) (x : Scale) (_i : Fin k) := x.X ^ p.roughExponent
  let w (k : ℕ) (_a : Unit) (x : Scale) := cubeRootLogTupleWeight x p (k := k)
  have hWeight (x : Scale) (k : ℕ) (a : Unit) : CubeRootBoxWeight x (G k a) (w k a x) :=
    ⟨fun t ht => cubeRootLogTupleWeight_eq_zero_of_product_ge x p t ht.le,
      cubeRootLogTupleWeight_eq_logWindowSchwartz x p⟩
  have hSingle (x : Scale) (k : ℕ) (a : Unit) (hk : k = 1) :
      ∀ t, (∀ i, 1 ≤ t i) → w k a x t ≠ 0 → (∏ i, t i) ≤ Real.sqrt x.X := by
    subst k
    exact cubeRootLogTupleWeight_fin_one_support x p
  have h := norm_cubeRootContinuousFamily_le (fun _ => (Finset.univ : Finset Unit)) G cutoff w
    p.roughExponent_pos (fun _ _ _ _ => le_rfl) hWeight (fun x k _ => measurable_cubeRootLogTupleWeight x p k)
    (fun x k a _ => hSingle x k a)
  change CubeRootContinuousReferenceDecay (fun x β => cubeRootLogContinuousReference x p β)
  simpa [cutoff, w, cubeRootLogContinuousReference, cubeRootContinuousTupleReference] using h
/-- The windowed continuous tuple reference satisfies the same decay for smooth windows. -/
theorem cubeRootWindowContinuousReference_decay (p : CubeRootParameters c) (part : RoughLogPart)
    (window : ∀ k : ℕ, (Fin k → ℕ) → (Fin k → ℝ) → ℝ)
    (hWindow : ∀ k, ContDiff ℝ ∞ (window k (fun _ => 1))) :
    CubeRootContinuousReferenceDecay (fun x => cubeRootWindowContinuousReference x p part window) := by
  let G (k : ℕ) (_a : Unit) :=
    logWindowSchwartz (cubeRootPartLogWindow p part (window k (fun _ => 1)))
      (contDiff_cubeRootPartLogWindow p part (window k (fun _ => 1)) (hWindow k))
  let cutoff (k : ℕ) (_a : Unit) (x : Scale) (_i : Fin k) := x.X ^ p.roughExponent
  let w (_k : ℕ) (_a : Unit) (x : Scale) := cubeRootWindowTupleWeight x p part window (fun _ : Fin _k => 1)
  have hWeight (x : Scale) (k : ℕ) (a : Unit) : CubeRootBoxWeight x (G k a) (w k a x) := by
    refine ⟨?_, cubeRootPartTupleWeight_mul_eq_logWindowSchwartz x p part (window k (fun _ => 1)) (hWindow k)⟩
    intro t ht
    simp [w, cubeRootWindowTupleWeight, cubeRootPartTupleWeight, roughProductWindow_zero_of_ge x ht.le]
  have hSingle (x : Scale) (k : ℕ) (a : Unit) (hk : k = 1) :
      ∀ t, (∀ i, 1 ≤ t i) → w k a x t ≠ 0 → (∏ i, t i) ≤ Real.sqrt x.X := by
    subst k
    exact cubeRootWindowTupleWeight_fin_one_support x p part window (fun _ => 1)
  have h := norm_cubeRootContinuousFamily_le (fun _ => (Finset.univ : Finset Unit)) G cutoff w
    p.roughExponent_pos (fun _ _ _ _ => le_rfl) hWeight
    (fun x k _ => measurable_cubeRootWindowTupleWeight x p part (fun _ => 1) (hWindow k).continuous.measurable)
    (fun x k a _ => hSingle x k a)
  change CubeRootContinuousReferenceDecay (fun x β => cubeRootWindowContinuousReference x p part window β)
  simpa [cutoff, w, cubeRootWindowContinuousReference] using h
/-- The continuous reference for smooth compensation marks satisfies decay in scaled frequency. -/
theorem cubeRootMarkedContinuousReference_decay (p : CubeRootParameters c)
    (z : ℝ) (hz : p.roughExponent ≤ z) (mark : ∀ k : ℕ, Finset (Fin k) → (Fin k → ℝ) → ℝ)
    (hMark : ∀ k I, ContDiff ℝ ∞ (mark k I)) :
    CubeRootContinuousReferenceDecay (fun x => cubeRootMarkedContinuousReference x p z mark) := by
  let G (k : ℕ) (I : Finset (Fin k)) :=
    logWindowSchwartz (fun θ => cubeRootDeletionProduct p θ * cubeRootMarkedMultiplier p mark I (fun _ => 1) θ /
      (k.factorial : ℝ)) (((contDiff_cubeRootDeletionProduct p k).mul
        (contDiff_cubeRootMarkedMultiplier p mark I (fun _ => 1) (hMark k I))).div_const _)
  let cutoff (k : ℕ) (I : Finset (Fin k)) (x : Scale) := cubeRootMarkedCutoff x p z I
  let w (k : ℕ) (I : Finset (Fin k)) (x : Scale) := cubeRootMarkedTupleWeight x p mark I (fun _ => 1)
  have hRough (x : Scale) (k : ℕ) (I : Finset (Fin k)) (i : Fin k) : x.X ^ p.roughExponent ≤ cutoff k I x i := by
    apply Real.rpow_le_rpow_of_exponent_le (by linarith only [x.two_le])
    split_ifs
    · exact le_rfl
    · exact hz
  have hWeight (x : Scale) (k : ℕ) (I : Finset (Fin k)) : CubeRootBoxWeight x (G k I) (w k I x) := by
    refine ⟨?_, cubeRootMarkedTupleWeight_eq_logWindowSchwartz x p mark I (fun _ => 1) (hMark k I)⟩
    intro t ht
    simp [w, cubeRootMarkedTupleWeight, cubeRootTupleBaseWeight, roughProductWindow_zero_of_ge x ht.le]
  have hSingle (x : Scale) (k : ℕ) (I : Finset (Fin k))
      (hI : I ∈ groupedMarkSets k .compensation) (hk : k = 1) :
      ∀ t, (∀ i, 1 ≤ t i) → w k I x t ≠ 0 → (∏ i, t i) ≤ Real.sqrt x.X := by
    have h := groupedMarkSets_compensation_two_le hI
    omega
  exact norm_cubeRootContinuousFamily_le (fun k => groupedMarkSets k .compensation) G cutoff w
    p.roughExponent_pos hRough hWeight
    (fun x k I => measurable_cubeRootMarkedTupleWeight x p I (fun _ => 1) (hMark k I).continuous.measurable) hSingle

end LeanGoldbach
