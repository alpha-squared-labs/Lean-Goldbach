/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootArcWeights
import LeanGoldbach.CubeRootSeparatedSampling
import Mathlib.MeasureTheory.SpecificCodomains.Pi

/-! Finite separated weights obtained from Fourier inversion. -/

noncomputable section

open Finset Filter MeasureTheory
open scoped FourierTransform SchwartzMap Topology

namespace LeanGoldbach

set_option maxHeartbeats 700000 in
/-- On any two finite sets, an integral of separated weights admits an exact
finite separation. Approximate the joint integrand and its absolute amplitude
together, then separate the small residual entry by entry. -/
theorem FiniteBilinearWeight.exists_integral {α β T : Type} [MeasurableSpace T] {μ : Measure T}
    (L : Finset α) (R : Finset β) (amp : T → ℂ) (left : T → α → ℂ) (right : T → β → ℂ)
    (hAmp : Integrable amp μ) (hMeas : Measurable amp)
    (hLeft : ∀ a, Measurable (left · a)) (hRight : ∀ b, Measurable (right · b))
    (hL : ∀ t a, ‖left t a‖ ≤ 1) (hR : ∀ t b, ‖right t b‖ ≤ 1) :
    ∃ S : FiniteBilinearWeight L R (fun a b => ∫ t, amp t * (left t a * right t b) ∂μ),
      S.amplitudeSum ≤ (∫ t, ‖amp t‖ ∂μ) + 2 := by
  classical
  let P := ↥L × ↥R
  let V (t : T) : ℝ × (P → ℂ) := (‖amp t‖, fun p => amp t * (left t p.1 * right t p.2))
  let M (p : P) := ∫ t, amp t * (left t p.1 * right t p.2) ∂μ
  let A := ∫ t, ‖amp t‖ ∂μ
  have hMeasEntry (p : P) : Measurable (fun t => (V t).2 p) :=
    hMeas.mul ((hLeft p.1).mul (hRight p.2))
  have hMeasV : Measurable V := hMeas.norm.prodMk (Measurable.of_eval hMeasEntry)
  have hIntEntry (p : P) : Integrable (fun t => (V t).2 p) μ := by
    refine hAmp.norm.mono' (hMeasEntry p).aestronglyMeasurable (Eventually.of_forall fun t => ?_)
    simp only [V, norm_mul]
    exact mul_le_of_le_one_right (norm_nonneg _)
      ((mul_le_of_le_one_right (norm_nonneg _) (hR t p.2)).trans (hL t p.1))
  have hIntV : Integrable V μ := hAmp.norm.prodMk (Integrable.of_eval hIntEntry)
  have hIntegral : (∫ t, V t ∂μ) = (A, M) := by
    apply Prod.ext
    · exact fst_integral hIntV
    · funext p
      rw [snd_integral hIntV, eval_integral hIntEntry p]
  let U : Set (ℝ × (P → ℂ)) := Set.range V ∪ {0}
  have hZero : 0 ∈ U := Set.mem_union_right _ (Set.mem_singleton _)
  let B := SimpleFunc.approxOn V hMeasV U 0 hZero
  have hLim : Tendsto (fun n => (B n).integral μ) atTop (𝓝 (A, M)) := by
    rw [← hIntegral]
    exact tendsto_integral_approxOn_of_measurable_of_range_subset hMeasV hIntV U (by rfl)
  let ε : ℝ := 1 / (Fintype.card P + 1)
  have hε : 0 < ε := by dsimp only [ε]; positivity
  have hε₁ : ε ≤ 1 := (div_le_one (by positivity)).mpr (le_add_of_nonneg_left (Nat.cast_nonneg _))
  obtain ⟨n, hn⟩ := (Metric.tendsto_nhds.mp hLim ε hε).exists
  let C := B n
  let Q (q : ↥C.range) := μ.real (C ⁻¹' {q.val})
  have hC : C.integral μ = ∑ q : ↥C.range, Q q • q.val := by
    rw [Finset.sum_coe_sort C.range (fun q => μ.real (C ⁻¹' {q}) • q)]
    exact SimpleFunc.integral_eq_sum_of_subset (filter_subset _ _)
  have hParts (q : ↥C.range) : ∃ (a : ℂ) (l : α → ℂ) (r : β → ℂ),
      ‖a‖ = q.val.1 ∧ (∀ i, ‖l i‖ ≤ 1) ∧ (∀ j, ‖r j‖ ≤ 1) ∧
        ∀ p : P, q.val.2 p = a * (l p.1 * r p.2) := by
    obtain ⟨t, ht⟩ := SimpleFunc.mem_range.mp q.property
    have hq : q.val ∈ U := ht ▸ SimpleFunc.approxOn_mem hMeasV hZero n t
    rcases hq with ⟨t, ht⟩ | hq
    · rw [← ht]
      exact ⟨amp t, left t, right t, rfl, hL t, hR t, fun _ => rfl⟩
    · have hq' : q.val = 0 := Set.mem_singleton_iff.mp hq
      exact ⟨0, fun _ => 0, fun _ => 0, by simp [hq'], by simp, by simp, by simp [hq']⟩
  choose a l r ha hl hr hValue using hParts
  let D (p : P) := M p - (C.integral μ).2 p
  have hDist : ‖C.integral μ - (A, M)‖ < ε := by
    rw [← dist_eq_norm]
    exact hn
  have hFirst : (C.integral μ).1 ≤ A + 1 := by
    have hBound : ‖(C.integral μ).1 - A‖ < ε := (norm_fst_le (C.integral μ - (A, M))).trans_lt hDist
    rw [Real.norm_eq_abs, abs_lt] at hBound
    linarith only [hBound.2, hε₁]
  have hD (p : P) : ‖D p‖ ≤ ε := by
    change ‖M p - (C.integral μ).2 p‖ ≤ ε
    rw [norm_sub_rev]
    exact ((norm_le_pi_norm (C.integral μ - (A, M)).2 p).trans (norm_snd_le _)).trans hDist.le
  have hSumD : (∑ p : P, ‖D p‖) ≤ 1 := calc
    _ ≤ ∑ _p : P, ε := Finset.sum_le_sum fun p _ => hD p
    _ = (Fintype.card P : ℝ) * ε := by simp
    _ ≤ 1 := by dsimp only [ε]; rw [mul_one_div, div_le_one (by positivity)]; exact le_add_of_nonneg_right zero_le_one
  have hPartSum (p : P) : (C.integral μ).2 p = ∑ q : ↥C.range,
      ((Q q : ℂ) * a q) * (l q p.1 * r q p.2) := by
    simp only [hC, Prod.snd_sum, Prod.smul_snd, Finset.sum_apply, Pi.smul_apply, Complex.real_smul, hValue, mul_assoc]
  let dl (p : P) (i : α) : ℂ := if i = (p.1 : α) then 1 else 0
  let dr (p : P) (j : β) : ℂ := if j = (p.2 : β) then 1 else 0
  have hResidual (i : α) (hi : i ∈ L) (j : β) (hj : j ∈ R) :
      (∑ p : P, D p * (dl p i * dr p j)) = D (⟨i, hi⟩, ⟨j, hj⟩) := by
    rw [Finset.sum_eq_single (⟨i, hi⟩, ⟨j, hj⟩)]
    · simp [dl, dr]
    · intro p _ hp
      by_cases he : i = (p.1 : α)
      · have hne : j ≠ (p.2 : β) := fun h => hp (Prod.ext (Subtype.ext he.symm) (Subtype.ext h.symm))
        simp [dr, hne]
      · simp [dl, he]
    · simp
  let S : FiniteBilinearWeight L R (fun i j => ∫ t, amp t * (left t i * right t j) ∂μ) := {
    Index := ↥C.range ⊕ P
    terms := univ.disjSum univ
    amplitude := Sum.elim (fun q => (Q q : ℂ) * a q) D
    left := Sum.elim l dl
    right := Sum.elim r dr
    norm_left q _ i _ := by cases q with
      | inl q => exact hl q i
      | inr q => by_cases he : i = (q.1 : α) <;> simp [dl, he]
    norm_right q _ j _ := by cases q with
      | inl q => exact hr q j
      | inr q => by_cases he : j = (q.2 : β) <;> simp [dr, he]
    weight_eq i hi j hj := by
      rw [Finset.sum_disjSum]
      simp only [Sum.elim_inl, Sum.elim_inr, hResidual i hi j hj]
      change M (⟨i, hi⟩, ⟨j, hj⟩) = _
      rw [← hPartSum (⟨i, hi⟩, ⟨j, hj⟩)]
      dsimp only [D]
      abel }
  refine ⟨S, ?_⟩
  have hAmpSum : (∑ q : ↥C.range, ‖(Q q : ℂ) * a q‖) = (C.integral μ).1 := by
    simp only [hC, Prod.fst_sum, Prod.smul_fst, smul_eq_mul, norm_mul, Complex.norm_real, ha]
    exact Finset.sum_congr rfl fun q _ => by
      rw [Real.norm_of_nonneg (show 0 ≤ Q q from ENNReal.toReal_nonneg)]
  change (∑ q ∈ univ.disjSum univ, ‖(Sum.elim (fun q => (Q q : ℂ) * a q) D) q‖) ≤ _
  rw [Finset.sum_disjSum]
  simp only [Sum.elim_inl, Sum.elim_inr, hAmpSum]
  linarith only [hFirst, hSumD]

/-- On finite positive product coordinates, Fourier inversion gives a separation
budget independent of the scale and of the sizes of the two finite sets. -/
theorem exists_finiteBilinearWeight_logWindowSchwartz {α β : Type} {k : ℕ}
    (x : Scale) (g : 𝓢(EuclideanSpace ℝ (Fin k), ℂ)) (L : Finset α) (R : Finset β)
    (u : α → Fin k → ℝ) (v : β → Fin k → ℝ)
    (hu : ∀ a ∈ L, ∀ i, 0 < u a i) (hv : ∀ b ∈ R, ∀ i, 0 < v b i) :
    ∃ S : FiniteBilinearWeight L R
      (fun a b => g (WithLp.toLp 2 (fun i => roughAtomScale x (u a i * v b i)))),
      S.amplitudeSum ≤ (∫ s : EuclideanSpace ℝ (Fin k), ‖(𝓕 g) s‖) + 2 := by
  let Phase (s : EuclideanSpace ℝ (Fin k)) (y : Fin k → ℝ) : ℂ :=
    ∏ i, mellinBoxPhase (logWindowMellinHeight x s i) (y i)
  have hMeas (y : Fin k → ℝ) : Measurable (fun s => Phase s y) := by
    refine Finset.measurable_fun_prod _ (fun i _ => ?_)
    have hHeight : Continuous (fun s : EuclideanSpace ℝ (Fin k) => logWindowMellinHeight x s i) :=
      Continuous.const_mul ((EuclideanSpace.proj i).continuous.div_const _) _
    exact Complex.continuous_exp.measurable.comp
      ((Complex.measurable_ofReal.comp (hHeight.measurable.mul_const (Real.log (y i)))).mul_const _)
  have hNorm (s : EuclideanSpace ℝ (Fin k)) (y : Fin k → ℝ) : ‖Phase s y‖ ≤ 1 := by
    dsimp only [Phase]
    rw [norm_prod]
    apply le_of_eq
    refine Finset.prod_eq_one fun i _ => ?_
    rw [mellinBoxPhase, Complex.norm_exp]
    simp [Complex.mul_re]
  let Fg : 𝓢(EuclideanSpace ℝ (Fin k), ℂ) := 𝓕 g
  obtain ⟨S, hS⟩ := FiniteBilinearWeight.exists_integral (μ := volume) L R Fg
    (fun s a => Phase s (u a)) (fun s b => Phase s (v b)) Fg.integrable Fg.continuous.measurable
    (fun a => hMeas (u a)) (fun b => hMeas (v b)) (fun s a => hNorm s (u a)) (fun s b => hNorm s (v b))
  refine ⟨S.congr (fun a ha b hb => ?_), hS⟩
  symm
  have hFourier := logWindow_fourier_separation g x (fun _ => 1) (fun i => u a i * v b i)
    (fun _ => zero_lt_one) (fun i => mul_pos (hu a ha i) (hv b hb i))
  simp only [one_mul] at hFourier
  rw [hFourier]
  refine integral_congr_ae (Eventually.of_forall fun s => ?_)
  have hAmp : logWindowFourierAmplitude g x (fun _ => 1) s = (𝓕 g) s := by
    simp [logWindowFourierAmplitude, roughAtomScale, e]
  dsimp only [Phase]
  rw [hAmp, ← Finset.prod_mul_distrib]
  congr 1
  refine Finset.prod_congr rfl fun i _ => ?_
  unfold mellinBoxPhase
  rw [Real.log_mul (hu a ha i).ne' (hv b hb i).ne', mul_add, Complex.ofReal_add, add_mul, Complex.exp_add]

end LeanGoldbach
