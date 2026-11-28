/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.ArcEstimates
import LeanGoldbach.RationalArcs
import LeanGoldbach.SmoothFourierSum
import LeanGoldbach.Vendored.DivisorBounds

/-! All-numerator mean squares, sampling by large-value height (DLV-E8), and quadratic sampling. -/

noncomputable section

open Finset MeasureTheory
open scoped ArithmeticFunction.vonMangoldt BigOperators ContDiff InnerProductSpace

namespace LeanGoldbach

/-- Reduction of every numerator modulo a common denominator, including the nonunits. -/
theorem allNumerators_meanSquare (ε C : ℝ) (hε : 0 < ε) (hC : 0 < C) :
    ∃ A : ℝ, 0 < A ∧ ∀ (x : Scale) (f : Circle → ℂ) (ref : ℕ → ℝ → ℂ),
      Measurable f → (∀ q : ℕ, Measurable (ref q)) → ArcBounds x f ref (ε / 2) C →
      ∀ (Q : ℕ) (Δ : ℝ),
      1 ≤ Q → (Q : ℝ) ≤ 2 * x.X → 0 < Δ → Δ ≤ 1 →
      (∑ a ∈ range Q,
        ∫ β in Set.Icc (-Δ) Δ, ‖arcError f ref (Q / Q.gcd a) (a / Q.gcd a) β‖ ^ 2) ≤
        A * x.X ^ ε * Q * (1 + x.X * Δ) := by
  classical
  have hε' : 0 < ε / 2 := by linarith
  obtain ⟨B, hB, hdivisor⟩ := TauCeti.exists_pos_card_divisors_le_rpow hε'
  refine ⟨2 * C * B * (2 : ℝ) ^ (ε / 2), by positivity, ?_⟩
  intro x f ref hf href h Q Δ hQ hQX hΔ hΔ₁
  let S := Q.divisors.sigma reducedNumerators
  let d (a : ℕ) := Q.gcd a
  let reduce (a : ℕ) : Σ _ : ℕ, ℕ := ⟨Q / d a, a / d a⟩
  let F (p : Σ _ : ℕ, ℕ) := ∫ β in Set.Icc (-Δ) Δ, ‖arcError f ref p.1 p.2 β‖ ^ 2
  have hX : 0 < x.X := by linarith [x.two_le]
  have hnn (p : Σ _ : ℕ, ℕ) : 0 ≤ F p := integral_nonneg (fun _ => sq_nonneg _)
  have hden (a : ℕ) : Q / d a ∣ Q := Nat.div_dvd_of_dvd (Nat.gcd_dvd_left Q a)
  have hQdiv (a : ℕ) : (Q / d a) * d a = Q := Nat.div_mul_cancel (Nat.gcd_dvd_left Q a)
  have hadiv (a : ℕ) : (a / d a) * d a = a := Nat.div_mul_cancel (Nat.gcd_dvd_right Q a)
  have hpos (a : ℕ) : 0 < Q / d a :=
    Nat.div_pos (Nat.le_of_dvd hQ (Nat.gcd_dvd_left Q a)) (Nat.gcd_pos_of_pos_left _ hQ)
  have hmaps : Set.MapsTo reduce ↑(range Q) ↑S := by
    intro a ha
    have haQ := Finset.mem_range.mp ha
    apply Finset.mem_sigma.mpr
    refine ⟨Nat.mem_divisors.mpr ⟨hden a, Nat.ne_of_gt hQ⟩, Finset.mem_filter.mpr ⟨?_, ?_⟩⟩
    · apply Finset.mem_range.mpr
      exact Nat.lt_of_mul_lt_mul_right (by rwa [hadiv, hQdiv])
    · exact (Nat.coprime_div_gcd_div_gcd (Nat.gcd_pos_of_pos_left _ hQ)).symm
  have hinj : Set.InjOn reduce ↑(range Q) := by
    intro a _ b _ he
    have hr : Q / d a = Q / d b := congrArg Sigma.fst he
    have ha : a / d a = b / d b := congrArg (fun p : Σ _ : ℕ, ℕ => p.2) he
    have hd : d a = d b := Nat.mul_left_cancel (hpos a) (by
      nth_rw 2 [hr]
      rw [hQdiv, hQdiv])
    calc
      a = (a / d a) * d a := (hadiv a).symm
      _ = (b / d b) * d b := congrArg₂ (· * ·) ha hd
      _ = b := hadiv b
  calc
    _ ≤ ∑ p ∈ S, F p := Finset.sum_le_sum_of_injOn reduce hinj
      (fun _ hp => let ⟨a, ha, he⟩ := Finset.mem_image.mp hp; he ▸ hmaps ha)
      (fun _ _ => le_rfl) (fun p _ _ => hnn p)
    _ = ∑ q ∈ Q.divisors, ∑ a ∈ reducedNumerators q, ∫ β in Set.Icc (-Δ) Δ, ‖arcError f ref q a β‖ ^ 2 :=
      Finset.sum_sigma _ _ _
    _ ≤ ∑ _ ∈ Q.divisors, 2 * C * x.X ^ (ε / 2) * (Q : ℝ) * (1 + x.X * Δ) := by
      apply Finset.sum_le_sum
      intro q hq
      have hdq := (Nat.mem_divisors.mp hq).1
      have hqpos : 1 ≤ q := Nat.pos_of_dvd_of_pos hdq hQ
      have hqle : (q : ℝ) ≤ Q := by exact_mod_cast Nat.le_of_dvd hQ hdq
      refine (arcError_squareIntegral x f ref (ε / 2) C hC hf href h q hqpos (hqle.trans hQX) Δ hΔ.le hΔ₁).trans ?_
      gcongr
    _ = (Q.divisors.card : ℝ) * (2 * C * x.X ^ (ε / 2) * (Q : ℝ) * (1 + x.X * Δ)) := by
      simp [nsmul_eq_mul, mul_add]
    _ ≤ (B * (2 * x.X) ^ (ε / 2)) * (2 * C * x.X ^ (ε / 2) * (Q : ℝ) * (1 + x.X * Δ)) := by
      apply mul_le_mul_of_nonneg_right _ (by positivity)
      refine (hdivisor Q).trans (mul_le_mul_of_nonneg_left ?_ hB.le)
      exact Real.rpow_le_rpow (Nat.cast_nonneg _) hQX hε'.le
    _ = _ := by
      rw [Real.mul_rpow (by norm_num : 0 ≤ (2 : ℝ)) hX.le]
      have he : x.X ^ ε = x.X ^ (ε / 2) * x.X ^ (ε / 2) := by
        rw [← Real.rpow_add hX, show ε / 2 + ε / 2 = ε by ring]
      rw [he]
      ring

/-- The short intervals used in (DLV-E8) have half-width at least (X^{-1}). -/
theorem allNumerators_shortMeanSquare (ε C : ℝ) (hε : 0 < ε) (hC : 0 < C) :
    ∃ A : ℝ, 0 < A ∧ ∀ (x : Scale) (f : Circle → ℂ) (ref : ℕ → ℝ → ℂ),
      Measurable f → (∀ q : ℕ, Measurable (ref q)) → ArcBounds x f ref (ε / 2) C →
      ∀ (Q : ℕ) (Δ : ℝ), 1 ≤ Q → (Q : ℝ) ≤ x.X → 1 / x.X ≤ Δ → Δ ≤ 1 →
      (∑ a ∈ range Q,
        ∫ β in Set.Icc (-Δ) Δ, ‖arcError f ref (Q / Q.gcd a) (a / Q.gcd a) β‖ ^ 2) ≤
        A * x.X ^ (1 + ε) * Q * Δ := by
  obtain ⟨A, hA, hMean⟩ := allNumerators_meanSquare ε C hε hC
  refine ⟨2 * A, by positivity, ?_⟩
  intro x f ref hf href h Q Δ hQ hQX hΔ hΔ₁
  have hX : 0 < x.X := by linarith [x.two_le]
  have hΔ₀ : 0 < Δ := (one_div_pos.mpr hX).trans_le hΔ
  have hΔX : 1 ≤ x.X * Δ := by simpa only [mul_comm] using (div_le_iff₀ hX).mp hΔ
  calc
    _ ≤ A * x.X ^ ε * Q * (1 + x.X * Δ) :=
      hMean x f ref hf href h Q Δ hQ (by linarith) hΔ₀ hΔ₁
    _ ≤ A * x.X ^ ε * Q * (2 * (x.X * Δ)) :=
      mul_le_mul_of_nonneg_left (by linarith) (by positivity)
    _ = _ := by rw [Real.rpow_add hX, Real.rpow_one]; ring

/-- Uniform pointwise and integrated error bounds on a complete Dirichlet arc. -/
theorem arcError_dirichletBounds (x : Scale) (f : Circle → ℂ) (ref : ℕ → ℝ → ℂ) (ε C : ℝ)
    (hC : 0 < C) (hf : Measurable f) (href : ∀ q, Measurable (ref q))
    (h : ArcBounds x f ref ε C) (q : ℕ) (hq : 1 ≤ q) (hqD : q ≤ x.D) :
    (∀ a ∈ reducedNumerators q, ∀ β : ℝ, |β| ≤ x.dirichletRadius q →
      ‖arcError f ref q a β‖ ^ 2 ≤ 3 * C * x.X ^ (3 / 2 + ε)) ∧
    (∑ a ∈ reducedNumerators q, ∫ β in Set.Icc (-x.dirichletRadius q) (x.dirichletRadius q),
      ‖arcError f ref q a β‖ ^ 2) ≤ 6 * C * x.X ^ (1 / 2 + ε) := by
  let Δ := x.dirichletRadius q
  have hX : 0 < x.X := by linarith [x.two_le]
  have hDR : (1 : ℝ) ≤ x.D := by exact_mod_cast x.D_pos
  have hD₀ : 0 < (x.D : ℝ) := zero_lt_one.trans_le hDR
  have hqSqrt : (q : ℝ) ≤ Real.sqrt x.X := (Nat.cast_le.mpr hqD).trans x.D_le_sqrt
  have hqX : (q : ℝ) ≤ 2 * x.X := hqSqrt.trans
    (x.sqrt_le_X.trans (by linarith))
  have hXD : x.X / (x.D : ℝ) ≤ 2 * Real.sqrt x.X := by
    apply (div_le_iff₀ hD₀).2
    have hm := mul_le_mul_of_nonneg_left x.sqrt_le_two_mul_D (Real.sqrt_nonneg x.X)
    nlinarith [Real.sq_sqrt hX.le]
  have hΔ₀ : 0 ≤ Δ := by dsimp [Δ, Scale.dirichletRadius]; positivity
  have hΔ₁ : Δ ≤ 1 := x.dirichletRadius_le_one hq
  have hqWidth (t : ℝ) (ht : t ≤ Δ) : (q : ℝ) * (1 + x.X * t) ≤ 3 * Real.sqrt x.X := by
    calc
      _ ≤ (q : ℝ) * (1 + x.X * Δ) := by gcongr
      _ = (q : ℝ) + x.X / x.D := by
        dsimp [Δ, Scale.dirichletRadius]
        field_simp
      _ ≤ _ := by linarith
  have hexp : x.X ^ (1 + ε) * Real.sqrt x.X = x.X ^ (3 / 2 + ε) := by
    rw [Real.sqrt_eq_rpow, ← Real.rpow_add hX]
    congr 1
    ring
  have hexp' : x.X ^ ε * Real.sqrt x.X = x.X ^ (1 / 2 + ε) := by
    rw [Real.sqrt_eq_rpow, ← Real.rpow_add hX]
    congr 1
    ring
  constructor
  · intro a ha β hβ
    let H := 1 + x.X * |β|
    have hH : 1 ≤ H := by dsimp [H]; linarith [mul_nonneg hX.le (abs_nonneg β)]
    have hβ' : β ∈ arcBand x H := ⟨hβ.trans hΔ₁, le_rfl, by linarith⟩
    calc
      _ ≤ C * x.X ^ (1 + ε) * q * H := (h q H hq hqX hH).2.1 a ha β hβ'
      _ = C * x.X ^ (1 + ε) * ((q : ℝ) * H) := by ring
      _ ≤ C * x.X ^ (1 + ε) * (3 * Real.sqrt x.X) :=
        mul_le_mul_of_nonneg_left (hqWidth _ hβ) (by positivity)
      _ = _ := by
        rw [← hexp]
        ring
  · calc
      _ ≤ 2 * C * x.X ^ ε * q * (1 + x.X * Δ) :=
        arcError_squareIntegral x f ref ε C hC hf href h q hq hqX Δ hΔ₀ hΔ₁
      _ = 2 * C * x.X ^ ε * ((q : ℝ) * (1 + x.X * Δ)) := by ring
      _ ≤ 2 * C * x.X ^ ε * (3 * Real.sqrt x.X) :=
        mul_le_mul_of_nonneg_left (hqWidth _ le_rfl) (by positivity)
      _ = _ := by
        rw [← hexp']
        ring
/-- Bound the fourth moment of the reference error summed over all Dirichlet arcs. -/
theorem arcError_fourthMoment (x : Scale) (f : Circle → ℂ) (ref : ℕ → ℝ → ℂ) (ε C : ℝ)
    (hC : 0 < C) (hf : Measurable f) (href : ∀ q, Measurable (ref q))
    (h : ArcBounds x f ref ε C) (q : ℕ) (hq : 1 ≤ q) (hqD : q ≤ x.D) :
    (∑ a ∈ reducedNumerators q,
      ∫ β in Set.Icc (-x.dirichletRadius q) (x.dirichletRadius q), ‖arcError f ref q a β‖ ^ 4) ≤
        32 * C ^ 2 * x.X ^ (2 + 2 * ε) := by
  obtain ⟨hSup, hMean⟩ := arcError_dirichletBounds x f ref ε C hC hf href h q hq hqD
  let M := 3 * C * x.X ^ (3 / 2 + ε)
  let I := Set.Icc (-x.dirichletRadius q) (x.dirichletRadius q)
  have hX : 0 < x.X := by linarith [x.two_le]
  have hM : 0 ≤ M := by dsimp [M]; positivity
  have hterm (a : ℕ) (ha : a ∈ reducedNumerators q) :
      (∫ β in I, ‖arcError f ref q a β‖ ^ 4) ≤ M * ∫ β in I, ‖arcError f ref q a β‖ ^ 2 := by
    let E (β : ℝ) := ‖arcError f ref q a β‖ ^ 2
    have hPoint : Measurable (arcPoint q a) := (continuous_arcPoint q a).measurable
    have hE : Measurable E := ((hf.comp hPoint).sub (href q)).norm.pow_const 2
    have hae : ∀ᵐ β ∂volume.restrict I, E β ≤ M := (ae_restrict_mem measurableSet_Icc).mono
      (fun β hβ => hSup a ha β (abs_le.mpr hβ))
    have hi : IntegrableOn E I := by
      apply (integrableOn_const (C := M) (by simp [I, Real.volume_Icc])).mono' hE.aestronglyMeasurable
      exact hae.mono (fun β hβ => (Real.norm_of_nonneg (sq_nonneg ‖arcError f ref q a β‖)).symm ▸ hβ)
    rw [← integral_const_mul]
    apply integral_mono_of_nonneg (Filter.Eventually.of_forall (fun _ => pow_nonneg (norm_nonneg _) 4))
      (hi.const_mul M)
    exact hae.mono (fun β hβ => by
      change ‖arcError f ref q a β‖ ^ 4 ≤ M * E β
      rw [show ‖arcError f ref q a β‖ ^ 4 = E β * E β by dsimp [E]; ring]
      exact mul_le_mul_of_nonneg_right hβ (sq_nonneg _))
  calc
    _ ≤ ∑ a ∈ reducedNumerators q, M * ∫ β in I, ‖arcError f ref q a β‖ ^ 2 :=
      Finset.sum_le_sum hterm
    _ ≤ M * (6 * C * x.X ^ (1 / 2 + ε)) := by
      rw [← Finset.mul_sum]
      exact mul_le_mul_of_nonneg_left hMean hM
    _ = 18 * C ^ 2 * x.X ^ (2 + 2 * ε) := by
      rw [show 2 + 2 * ε = (3 / 2 + ε) + (1 / 2 + ε) by ring, Real.rpow_add hX (3 / 2 + ε) (1 / 2 + ε)]
      dsimp [M]
      ring
    _ ≤ _ := by
      gcongr
      norm_num
/-- The trigonometric polynomial with prescribed coefficients and frequencies in [−H,H]. -/
def trigPolynomial (H : ℕ) (c : ℤ → ℂ) (θ : Circle) : ℂ :=
  ∑ n ∈ Icc (-(H : ℤ)) (H : ℤ), c n * frequency n θ
/-- Smooth Fourier kernel reproducing polynomials with frequencies at most H. -/
def reproducingKernel (H : ℕ) (θ : Circle) : ℂ :=
  ∑ n ∈ Icc (-(2 * H : ℤ)) (2 * H : ℤ),
    (Real.smoothTransition (2 - |(n : ℝ) / H|) : ℂ) * frequency n θ
/-- The reproducing kernel decays to arbitrary order away from zero on the scale 1/H. -/
theorem reproducingKernel_decay (A : ℕ) :
    ∃ C : ℝ, 0 < C ∧ ∀ (H : ℕ) (θ : Circle), 1 ≤ H →
      ‖reproducingKernel H θ‖ ≤ C * H / (1 + (H : ℝ) * ‖θ‖) ^ A := by
  let w (t : ℝ) := Real.smoothTransition (2 - t) * Real.smoothTransition (2 + t)
  have hw : ContDiff ℝ ∞ w :=
    (Real.smoothTransition.contDiff.comp (contDiff_const.sub contDiff_id)).mul
      (Real.smoothTransition.contDiff.comp (contDiff_const.add contDiff_id))
  have hweight (t : ℝ) : w t = Real.smoothTransition (2 - |t|) := by
    unfold w
    rcases le_total 0 t with ht | ht
    · rw [abs_of_nonneg ht, Real.smoothTransition.one_of_one_le (x := 2 + t) (by linarith), mul_one]
    · rw [abs_of_nonpos ht, Real.smoothTransition.one_of_one_le (x := 2 - t) (by linarith), one_mul]
      congr 1
      ring
  have hzero (t : ℝ) (ht : 2 < |t|) : w t = 0 :=
    (hweight t).trans (Real.smoothTransition.zero_of_nonpos (by linarith))
  have hsupp : HasCompactSupport w := HasCompactSupport.intro
    (isCompact_Icc (a := (-2 : ℝ)) (b := 2))
    (fun t ht => hzero t (lt_of_not_ge (fun h => ht (abs_le.mp h))))
  obtain ⟨M, hM, hb⟩ := exists_bound_iteratedDeriv hw hsupp A
  refine ⟨(2 * 2 + (A : ℝ) + 1) * M * (2 : ℝ) ^ A, by positivity, ?_⟩
  intro H θ hH
  have hH' : (1 : ℝ) ≤ H := by exact_mod_cast hH
  have hH₀ : 0 < (H : ℝ) := by linarith
  have heq : (∑' n : ℤ, (w ((n : ℝ) / H) : ℂ) * frequency n θ) = reproducingKernel H θ := by
    rw [tsum_eq_sum (s := Icc (-(2 * H : ℤ)) (2 * H : ℤ))]
    · simp only [reproducingKernel, hweight]
    · intro n hn
      have h : 2 < |(n : ℝ) / H| := by
        by_contra! h
        rw [abs_div, abs_of_pos hH₀, div_le_iff₀ hH₀, abs_le] at h
        apply hn
        exact mem_Icc.mpr ⟨by exact_mod_cast h.1, by exact_mod_cast h.2⟩
      simp [hzero _ h]
  rw [← heq]
  exact smoothFourierSum_decay A (by norm_num) hH' hw hzero
    (fun t => by simpa using hb 0 (Nat.zero_le A) t) (hb A le_rfl) θ
/-- Convolution with the smooth kernel recovers the trigonometric polynomial exactly. -/
theorem reproducingKernel_reproduces (H : ℕ) (hH : 1 ≤ H) (c : ℤ → ℂ) (θ : Circle) :
    (∫ v, trigPolynomial H c (θ - v) * reproducingKernel H v ∂circleMeasure) =
      trigPolynomial H c θ := by
  let S := Icc (-(H : ℤ)) (H : ℤ)
  let T := Icc (-(2 * H : ℤ)) (2 * H : ℤ)
  let w (m : ℤ) : ℂ := (Real.smoothTransition (2 - |(m : ℝ) / H|) : ℂ)
  let term (n m : ℤ) (v : Circle) := c n * frequency n θ * w m * (frequency (-n) v * frequency m v)
  have hintegrand (v : Circle) : trigPolynomial H c (θ - v) * reproducingKernel H v =
      ∑ n ∈ S, ∑ m ∈ T, term n m v := by
    unfold trigPolynomial reproducingKernel
    refine (Finset.sum_mul ..).trans (Finset.sum_congr rfl (fun n _ => ?_))
    refine (Finset.mul_sum ..).trans (Finset.sum_congr rfl (fun m _ => ?_))
    rw [frequency_sub]
    unfold term w
    ring
  have hcont (n m : ℤ) : Continuous (term n m) :=
    continuous_const.mul ((fourier (-n)).continuous.mul (fourier m).continuous)
  have hw (n : ℤ) (hn : n ∈ S) : n ∈ T ∧ w n = 1 := by
    have hn' := Finset.mem_Icc.mp hn
    have hH' : 0 < (H : ℝ) := by exact_mod_cast hH
    have h₁ : -(H : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn'.1
    have h₂ : (n : ℝ) ≤ (H : ℝ) := by exact_mod_cast hn'.2
    have habs : |(n : ℝ) / H| ≤ 1 := by
      rw [abs_div, abs_of_pos hH', div_le_iff₀ hH', one_mul]
      exact abs_le.mpr ⟨h₁, h₂⟩
    refine ⟨Finset.mem_Icc.mpr ⟨by omega, by omega⟩, ?_⟩
    simp [w, Real.smoothTransition.one_of_one_le (show 1 ≤ 2 - |(n : ℝ) / H| by linarith)]
  simp_rw [hintegrand]
  have hint {f : Circle → ℂ} (hf : Continuous f) : Integrable f circleMeasure :=
    hf.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace f)
  rw [integral_finsetSum _ (fun n _ => hint (continuous_finsetSum _ (fun m _ => hcont n m)))]
  apply Finset.sum_congr rfl
  intro n hn
  rw [integral_finsetSum _ (fun m _ => hint (hcont n m))]
  simp_rw [term, integral_const_mul, integral_frequency_mul]
  rw [Finset.sum_eq_single_of_mem n (hw n hn).1]
  · simp [(hw n hn).2]
  · intro m _ hmn
    simp [hmn.symm]
/-- Truncating both smoothed comparison sums at H₀ costs less than any fixed inverse power of X. -/
theorem smoothedSums_truncation (s : Savings) (A : ℕ) :
    ∃ C : ℝ, 0 < C ∧ ∀ (x : Scale) (θ : Circle),
      ‖smoothedMangoldt x θ - truncatedMangoldt x θ‖ +
        ‖quarticPrimeSum x s θ -
          (-(1 / 4 : ℂ) * ∑ p ∈ (primeTuples x s).filter (fun p => tupleProduct p ≤ x.H0),
            let n := tupleProduct p
            ((Real.log n * x.damping n * ∏ i, primeWeight x s (p i) : ℝ) : ℂ) *
              frequency n θ)‖ ≤ C * x.X ^ (-(A : ℝ)) := by
  classical
  let b (n : ℕ) := 1 / (n : ℝ) ^ 2
  let M := ∑' n : ℕ, b n
  let P := (A : ℝ) + 5
  have hM : 0 ≤ M := tsum_nonneg (fun _ => by positivity)
  have hbs : Summable b := Real.summable_one_div_nat_pow.mpr (by decide)
  refine ⟨(48 * M + 32) * Real.exp (P ^ 2 / 2), mul_pos (by linarith) (Real.exp_pos _), ?_⟩
  intro x θ
  let E := Real.exp (-(x.log ^ 2) / 2)
  let z (n : ℕ) := (n : ℝ) / (2 * x.X)
  have hX : 1 < x.X := by linarith [x.two_le]
  have hX₀ : 0 < x.X := zero_lt_one.trans hX
  have hE : 0 < E := Real.exp_pos _
  have htail (n : ℕ) (hn : x.H0 < n) : x.damping n ≤ E * Real.exp (-z n) := by
    have hcut : x.X * x.log ^ 2 < (n : ℝ) := by
      exact (Nat.lt_floor_add_one _).trans_le (by exact_mod_cast (Nat.succ_le_of_lt hn))
    have hz : x.log ^ 2 / 2 ≤ z n := by
      apply (le_div_iff₀ (by positivity)).2
      convert hcut.le using 1
      ring
    have heq : x.damping n = Real.exp (-z n) * Real.exp (-z n) := by
      rw [← Real.exp_add, Scale.damping]
      congr 1
      unfold z
      ring
    rw [heq]
    have hE' : Real.exp (-z n) ≤ E := by
      unfold E
      apply Real.exp_le_exp.mpr
      linarith
    exact mul_le_mul_of_nonneg_right hE' (Real.exp_nonneg _)
  have hfactor (n : ℕ) (hn : 0 < n) : (n : ℝ) * Real.exp (-z n) ≤ 48 * x.X ^ 3 * b n := by
    have hnR : 0 < (n : ℝ) := by exact_mod_cast hn
    have hz : 0 < z n := div_pos hnR (by positivity)
    have hp := Real.pow_div_factorial_le_exp (z n) hz.le 3
    norm_num [Nat.factorial] at hp
    calc
      _ ≤ (n : ℝ) * ((z n) ^ 3 / 6)⁻¹ := by
        rw [Real.exp_neg]
        exact mul_le_mul_of_nonneg_left (inv_anti₀ (by positivity) hp) hnR.le
      _ = _ := by unfold z b; field_simp; ring
  have hfactor' (n : ℕ) : (n : ℝ) * Real.exp (-z n) ≤ 2 * x.X := by
    have hp : z n ≤ Real.exp (z n) := by linarith [Real.add_one_le_exp (z n)]
    have heq : (n : ℝ) = (2 * x.X) * z n := by unfold z; field_simp
    conv_lhs => rw [heq]
    rw [mul_assoc, Real.exp_neg]
    calc
      _ ≤ (2 * x.X) * (Real.exp (z n) * (Real.exp (z n))⁻¹) := by gcongr
      _ = _ := by rw [mul_inv_cancel₀ (Real.exp_ne_zero _), mul_one]
  let S := Icc 1 x.H0
  let T := (S : Set ℕ)ᶜ
  let F (n : ℕ) := ((Λ n * x.damping n : ℝ) : ℂ) * frequency n θ
  have hFn (n : ℕ) : ‖F n‖ = Λ n * x.damping n := by
    unfold F
    rw [norm_mul, norm_frequency, mul_one]
    exact Complex.norm_of_nonneg (mul_nonneg ArithmeticFunction.vonMangoldt_nonneg (Real.exp_nonneg _))
  have hFs : Summable fun n => ‖F n‖ := by simpa only [hFn] using summable_mangoldtDamped x
  have hF : ‖smoothedMangoldt x θ - truncatedMangoldt x θ‖ ≤ (48 * M) * (x.X ^ 5 * E) := by
    change ‖(∑' n, F n) - ∑ n ∈ S, F n‖ ≤ _
    rw [← hFs.of_norm.sum_add_tsum_subtype_compl S, add_sub_cancel_left]
    calc
      _ ≤ ∑' n : T, ‖F n‖ := norm_tsum_le_tsum_norm (hFs.subtype _)
      _ ≤ ∑' n : T, (48 * x.X ^ 3 * E) * b n := by
        apply (hFs.subtype _).tsum_le_tsum _ ((hbs.mul_left _).subtype _)
        intro n
        simp only [Function.comp_apply]
        rw [hFn]
        by_cases h₀ : (n : ℕ) = 0
        · simp [h₀, b]
        · have hn : x.H0 < (n : ℕ) := by
            by_contra! hn'
            exact n.2 (Finset.mem_Icc.mpr ⟨Nat.pos_of_ne_zero h₀, hn'⟩)
          have hΛ : Λ (n : ℕ) ≤ ((n : ℕ) : ℝ) :=
            ArithmeticFunction.vonMangoldt_le_log.trans (Real.log_le_self (Nat.cast_nonneg _))
          calc
            _ ≤ ((n : ℕ) : ℝ) * (E * Real.exp (-z n)) :=
              mul_le_mul hΛ (htail n hn) (Real.exp_nonneg _) (Nat.cast_nonneg _)
            _ = E * (((n : ℕ) : ℝ) * Real.exp (-z n)) := by ring
            _ ≤ _ := (mul_le_mul_of_nonneg_left (hfactor n (Nat.pos_of_ne_zero h₀)) hE.le).trans_eq (by ring)
      _ ≤ ∑' n : ℕ, (48 * x.X ^ 3 * E) * b n :=
        (hbs.mul_left _).tsum_subtype_le _ _ (fun _ => by positivity)
      _ = 48 * M * (x.X ^ 3 * E) := by rw [tsum_mul_left]; unfold M; ring
      _ ≤ _ := by
        have hxpow : x.X ^ (3 : ℕ) ≤ x.X ^ (5 : ℕ) := pow_le_pow_right₀ hX.le (by decide)
        gcongr
  let U := primeTuples x s
  let U₀ := U.filter (fun p => tupleProduct p ≤ x.H0)
  let W (p : FourTuple) : ℂ :=
    ((Real.log (tupleProduct p) * x.damping (tupleProduct p) * ∏ i, primeWeight x s (p i) : ℝ) : ℂ) *
      frequency (tupleProduct p) θ
  have hprod (p : FourTuple) : 0 ≤ (∏ i, primeWeight x s (p i)) ∧ (∏ i, primeWeight x s (p i)) ≤ 1 := by
    refine ⟨Finset.prod_nonneg (fun i _ => primeWeight_nonneg x s (p i)), ?_⟩
    have hle (i : Fin 4) : primeWeight x s (p i) ≤ 1 := by
      unfold primeWeight
      exact (mul_le_mul_of_nonneg_right (Real.smoothTransition.le_one _) (Real.smoothTransition.nonneg _)).trans
        (by rw [one_mul]; exact Real.smoothTransition.le_one _)
    simpa only [Finset.prod_const_one] using Finset.prod_le_prod₀
      (s := (Finset.univ : Finset (Fin 4))) (fun i _ => primeWeight_nonneg x s (p i)) (fun i _ => hle i)
  have hW (p : FourTuple) (hp : p ∈ U \ U₀) : ‖W p‖ ≤ 2 * x.X * E := by
    have hn : x.H0 < tupleProduct p := by
      by_contra! hle
      obtain ⟨hp₁, hp₀⟩ := Finset.mem_sdiff.mp hp
      exact hp₀ (Finset.mem_filter.mpr ⟨hp₁, hle⟩)
    obtain ⟨hw₀, hw₁⟩ := hprod p
    unfold W
    rw [norm_mul, norm_frequency, mul_one]
    have hw' : 0 ≤ Real.log (tupleProduct p) * x.damping (tupleProduct p) * ∏ i, primeWeight x s (p i) :=
      mul_nonneg (mul_nonneg (Real.log_natCast_nonneg _) (Real.exp_nonneg _)) hw₀
    rw [Complex.norm_of_nonneg hw']
    calc
      _ ≤ (tupleProduct p : ℝ) * x.damping (tupleProduct p) := by
        have hh : Real.log (tupleProduct p) * x.damping (tupleProduct p) ≤
            (tupleProduct p : ℝ) * x.damping (tupleProduct p) :=
          mul_le_mul_of_nonneg_right (Real.log_le_self (Nat.cast_nonneg _)) (Real.exp_nonneg _)
        simpa only [mul_one] using mul_le_mul hh hw₁ hw₀ (mul_nonneg (Nat.cast_nonneg _) (Real.exp_nonneg _))
      _ ≤ (tupleProduct p : ℝ) * (E * Real.exp (-z (tupleProduct p))) :=
        mul_le_mul_of_nonneg_left (htail _ hn) (Nat.cast_nonneg _)
      _ = ((tupleProduct p : ℝ) * Real.exp (-z (tupleProduct p))) * E := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_right (hfactor' _) hE.le
  have hU : (U.card : ℝ) ≤ (2 * x.X) ^ 4 := by
    let V := (Icc 2 ⌊x.L1 s⌋₊).filter Nat.Prime
    have hsubset : V ⊆ range (⌊x.L1 s⌋₊ + 1) := fun p hp =>
      Finset.mem_range.mpr (Nat.lt_succ_of_le (Finset.mem_Icc.mp (Finset.mem_filter.mp hp).1).2)
    have hV : (V.card : ℝ) ≤ (⌊x.L1 s⌋₊ : ℕ) + 1 := by
      exact_mod_cast (Finset.card_le_card hsubset).trans_eq (Finset.card_range _)
    have hExp : s.upperPrimeExponent ≤ 1 := by
      unfold Savings.upperPrimeExponent
      linarith [s.delta_lt, s.sigma_gap]
    have hL : x.L1 s ≤ x.X := by
      simpa only [Scale.L1, Real.rpow_one] using Real.rpow_le_rpow_of_exponent_le hX.le hExp
    have hL₀ : 0 ≤ x.L1 s := Real.rpow_nonneg hX₀.le _
    have hV' : (V.card : ℝ) ≤ 2 * x.X := by linarith [hV, (Nat.floor_le hL₀).trans hL]
    change ((Fintype.piFinset (fun _ : Fin 4 => V)).card : ℝ) ≤ _
    rw [Fintype.card_piFinset_const, Nat.cast_pow]
    exact pow_le_pow_left₀ (Nat.cast_nonneg _) hV' _
  have hT : ‖(-(1 / 4 : ℂ)) * (∑ p ∈ U, W p) - (-(1 / 4 : ℂ)) * (∑ p ∈ U₀, W p)‖ ≤
      32 * (x.X ^ 5 * E) := by
    have hsub : U₀ ⊆ U := Finset.filter_subset _ _
    rw [← mul_sub, ← Finset.sum_sdiff (f := W) hsub, add_sub_cancel_right, norm_mul]
    have hnormQ : ‖(-(1 / 4 : ℂ))‖ ≤ 1 := by norm_num [norm_div]
    calc
      _ ≤ 1 * (∑ p ∈ U \ U₀, ‖W p‖) := mul_le_mul hnormQ (norm_sum_le _ _) (norm_nonneg _) zero_le_one
      _ ≤ ((U \ U₀).card : ℝ) * (2 * x.X * E) := by
        rw [one_mul, ← nsmul_eq_mul, ← Finset.sum_const]
        exact Finset.sum_le_sum hW
      _ ≤ (2 * x.X) ^ 4 * (2 * x.X * E) := by
        apply mul_le_mul_of_nonneg_right _ (by positivity)
        exact (by exact_mod_cast Finset.card_le_card (Finset.sdiff_subset (s := U) (t := U₀)) :
          ((U \ U₀).card : ℝ) ≤ (U.card : ℝ)).trans hU
      _ = _ := by ring
  have hpow : x.X ^ (5 : ℕ) * E ≤ Real.exp (P ^ 2 / 2) * x.X ^ (-(A : ℝ)) := by
    rw [← Real.rpow_natCast, Real.rpow_def_of_pos hX₀, Real.rpow_def_of_pos hX₀]
    unfold E
    rw [← Real.exp_add, ← Real.exp_add]
    apply Real.exp_le_exp.mpr
    have hlog : Real.log x.X ≤ x.log := Real.log_le_log hX₀ (by linarith)
    have hh := mul_le_mul_of_nonneg_left hlog (show 0 ≤ P by dsimp [P]; positivity)
    nlinarith [sq_nonneg (x.log - P), show P = (A : ℝ) + 5 by rfl]
  change ‖smoothedMangoldt x θ - truncatedMangoldt x θ‖ +
    ‖(-(1 / 4 : ℂ)) * (∑ p ∈ U, W p) - (-(1 / 4 : ℂ)) * (∑ p ∈ U₀, W p)‖ ≤ _
  calc
    _ ≤ (48 * M) * (x.X ^ 5 * E) + 32 * (x.X ^ 5 * E) := add_le_add hF hT
    _ = (48 * M + 32) * (x.X ^ 5 * E) := by ring
    _ ≤ (48 * M + 32) * (Real.exp (P ^ 2 / 2) * x.X ^ (-(A : ℝ))) :=
      mul_le_mul_of_nonneg_left hpow (by linarith)
    _ = _ := by ring
/-- Reduced rational samples and their offsets in a single denominator block and height layer. -/
structure FareySamples (x : Scale) (s : SamplingParameters) where
  layer : HeightLayer s
  denominators : Finset ℕ
  blockScale : ℝ
  scale_ge : x.sampleDenominatorCutoff layer ≤ blockScale
  scale_le : blockScale ≤ x.D
  numerator : ℕ → ℕ
  offset : ℕ → ℝ
  bounds : ∀ q ∈ denominators,
    x.sampleDenominatorCutoff layer < (q : ℝ) ∧ q ≤ x.D ∧
      blockScale ≤ (q : ℝ) ∧ (q : ℝ) < 2 * blockScale ∧
        numerator q ∈ reducedNumerators q ∧ |offset q| ≤ x.dirichletRadius q

namespace FareySamples

variable {x : Scale} {s : SamplingParameters}
/-- Circle point represented by a sample's chosen numerator, denominator and offset. -/
def point (samples : FareySamples x s) (q : ℕ) : Circle :=
  arcPoint q (samples.numerator q) (samples.offset q)
/-- Sample denominators divisible by the prescribed factor. -/
def divisible (samples : FareySamples x s) (d : ℕ) : Finset ℕ :=
  samples.denominators.filter (fun q => d ∣ q)
/-- Number of denominators in the sample. -/
def card (samples : FareySamples x s) : ℕ := samples.denominators.card
/-- Total absolute discrepancy between the two signals at the sampled points. -/
def errorSum (samples : FareySamples x s) (f g : Circle → ℂ) : ℝ :=
  ∑ q ∈ samples.denominators, ‖f (samples.point q) - g (samples.point q)‖
/-- At each sample at least one of the two signals reaches half the layer height. -/
def largeAtSamples (samples : FareySamples x s) (f g : Circle → ℂ) : Prop :=
  ∀ q ∈ samples.denominators,
    x.sampleHeight samples.layer / 2 ≤ max ‖f (samples.point q)‖ ‖g (samples.point q)‖
/-- Count sampled points whose multiple by d falls close to zero on the circle. -/
def foldedCount (samples : FareySamples x s) (d : ℕ) (radius : ℝ) : ℕ := by
  classical
  exact (samples.denominators.filter (fun q => ‖d • samples.point q‖ ≤ radius)).card

end FareySamples

/-- The centered folded count in (DLV-E8), uniformly over the height parameter (a). -/
def FoldedSampleBound {x : Scale} {s : SamplingParameters} (samples : FareySamples x s) (ε C : ℝ) : Prop :=
  ∀ (d : ℕ) (radius : ℝ), 1 ≤ d → (d : ℝ) ≤ x.X → 0 ≤ radius → radius ≤ 1 / 2 →
    (samples.foldedCount d radius : ℝ) ≤
      C * x.X ^ (1 / 2 + samples.layer.a + ε) * (radius + d / x.X)
/-- Folded large-value counts obey the required bound on every sufficiently large admissible sample. -/
def HasFoldedLargeValues (s : SamplingParameters) (f g : ArcSignal) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧
    ∀ (x : Scale) (samples : FareySamples x s), X₀ ≤ x.X →
      samples.largeAtSamples (f.value x) (g.value x) → FoldedSampleBound samples ε C
/-- On large-value samples satisfying the folded count, the total comparison error saves a power relative to the sample heights. -/
def HasSampleApproximation (s : SamplingParameters) (f g : ArcSignal) : Prop :=
  ∃ η ρ : ℝ, 0 < η ∧ 0 < ρ ∧ ∀ C₁ : ℝ, 0 < C₁ →
    ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧
      ∀ (x : Scale) (samples : FareySamples x s), X₀ ≤ x.X →
        x.sampleDenominatorCutoff samples.layer ≤ (samples.card : ℝ) → FoldedSampleBound samples η C₁ →
        samples.errorSum (f.value x) (g.value x) ≤ C * samples.card * x.sampleHeight samples.layer * x.X ^ (-ρ)
/-- Number of indexed arcs of the given radius covering a circle point. -/
def arcMultiplicity {ι : Type*} (indices : Finset ι) (θ : ι → Circle) (b : ℝ) (α : Circle) : ℕ := by
  classical
  exact (indices.filter (fun i => α ∈ centeredArc (θ i) b)).card
/-- A finite trigonometric polynomial is continuous on the circle. -/
private theorem continuous_trigPolynomial (H : ℕ) (c : ℤ → ℂ) : Continuous (trigPolynomial H c) :=
  continuous_finsetSum _ (fun n _ => continuous_const.mul (fourier n).continuous)
/-- Parseval identifies the full-circle square integral with the sum of squares of Fourier coefficients. -/
private theorem hasSum_sq_fourierCoeff_of_continuous [Fact (0 < (1 : ℝ))] {f : Circle → ℂ}
    (hf : Continuous f) :
    HasSum (fun n : ℤ => ‖fourierCoeff f n‖ ^ 2) (squareIntegral f Set.univ) := by
  have hm : MemLp f 2 circleMeasure := hf.memLp_of_hasCompactSupport (HasCompactSupport.of_compactSpace f)
  let g := hm.toLp f
  have hcoe : (g : Circle → ℂ) =ᵐ[circleMeasure] f := hm.coeFn_toLp
  have hInt : squareIntegral f Set.univ = ∫ t, ‖g t‖ ^ 2 ∂circleMeasure := by
    rw [squareIntegral, Measure.restrict_univ]
    apply integral_congr_ae
    filter_upwards [hcoe] with t ht
    rw [ht]
  rw [← fourierCoeff_congr_ae hcoe, hInt]
  exact hasSum_sq_fourierCoeff (T := 1) g
/-- Evaluate the full-circle square integral of a trigonometric polynomial from its coefficients. -/
theorem squareIntegral_trigPolynomial (H : ℕ) (c : ℤ → ℂ) :
    squareIntegral (trigPolynomial H c) Set.univ = ∑ n ∈ Icc (-(H : ℤ)) (H : ℤ), ‖c n‖ ^ 2 := by
  classical
  let : Fact (0 < (1 : ℝ)) := ⟨by norm_num⟩
  let S := Icc (-(H : ℤ)) (H : ℤ)
  have hc (n : ℤ) : fourierCoeff (trigPolynomial H c) n = if n ∈ S then c n else 0 := by
    change fourierCoeff (fun θ => ∑ i ∈ S, c i * frequency i θ) n = _
    rw [fourierCoeff_finset_frequency S c (fun i => i) n]
    simp
  rw [← (hasSum_sq_fourierCoeff_of_continuous (continuous_trigPolynomial H c)).tsum_eq]
  simp_rw [hc]
  rw [tsum_eq_sum (s := S)]
  · exact sum_congr rfl fun n hn => by
      change n ∈ S at hn
      simp [hn]
  · intro n hn
    simp [hn]
/-- The damping weights are summable, with total at most 2X. -/
private theorem damping_sum_bound (x : Scale) :
    (Summable fun n : ℕ => x.damping n) ∧ (∑' n : ℕ, x.damping n) ≤ 2 * x.X := by
  let r := Real.exp (-x.X⁻¹)
  have hX : 0 < x.X := by linarith [x.two_le]
  have hr : r < 1 := Real.exp_lt_one_iff.mpr (neg_lt_zero.mpr (inv_pos.mpr hX))
  have hd (n : ℕ) : x.damping n = r ^ n := by
    rw [show r = Real.exp (-x.X⁻¹) from rfl, ← Real.exp_nat_mul, Scale.damping]
    congr 1
    rw [div_eq_mul_inv]
    ring
  have h : HasSum (fun n : ℕ => r ^ n) (1 - r)⁻¹ :=
    hasSum_geometric_of_lt_one (Real.exp_nonneg _) hr
  simp_rw [hd]
  refine ⟨h.summable, ?_⟩
  rw [h.tsum_eq]
  have hupper : r ≤ x.X / (x.X + 1) := by
    calc
      _ ≤ (x.X⁻¹ + 1)⁻¹ := by
        dsimp [r]
        rw [Real.exp_neg]
        exact (inv_le_inv₀ (Real.exp_pos _) (by positivity : 0 < x.X⁻¹ + 1)).mpr (Real.add_one_le_exp _)
      _ = _ := by field_simp; ring
  have hden : (x.X + 1)⁻¹ ≤ 1 - r := by
    rw [← one_div, div_le_iff₀ (by positivity)]
    have hmul := (le_div_iff₀ (by positivity : 0 < x.X + 1)).mp hupper
    linarith
  calc
    _ ≤ ((x.X + 1)⁻¹)⁻¹ :=
      (inv_le_inv₀ (sub_pos.mpr hr) (by positivity : 0 < (x.X + 1)⁻¹)).mpr hden
    _ ≤ _ := by rw [inv_inv]; linarith [x.two_le]
/-- Absorb one logarithmic square into a small power of X and one remaining damping factor. -/
private theorem log_damping_sq_le (x : Scale) {ε : ℝ} (hε : 0 < ε) (n : ℕ) :
    (Real.log n * x.damping n) ^ 2 ≤
      (2 * (ε / 2)⁻¹ ^ (2 : ℕ) + 4) * x.X ^ ε * x.damping n := by
  have hX : 0 < x.X := by linarith [x.two_le]
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  let z : ℝ := (n : ℝ) / x.X
  have hz : 0 ≤ z := by dsimp [z]; positivity
  have hd : x.damping n = Real.exp (-z) := by simp only [z, Scale.damping, neg_div]
  have hd₁ : x.damping n ≤ 1 := by rw [hd]; exact Real.exp_le_one_iff.mpr (neg_nonpos.mpr hz)
  have hd₀ : 0 ≤ x.damping n := Real.exp_nonneg _
  have hlog : Real.log n ≤ Real.log x.X + z := by
    rcases eq_or_ne n 0 with rfl | hn
    · simp [z, Real.log_nonneg hX₁]
    · have hzlog : Real.log z = Real.log n - Real.log x.X :=
        Real.log_div (by exact_mod_cast hn) hX.ne'
      linarith [Real.log_le_self hz]
  have hscale : (Real.log x.X) ^ 2 ≤ (ε / 2)⁻¹ ^ (2 : ℕ) * x.X ^ ε := by
    have h := pow_le_pow_left₀ (Real.log_nonneg hX₁)
      (Real.log_le_rpow_div hX.le (by positivity : 0 < ε / 2)) 2
    have hp : (x.X ^ (ε / 2)) ^ (2 : ℕ) = x.X ^ ε := by
      rw [pow_two, ← Real.rpow_add hX, show ε / 2 + ε / 2 = ε by ring]
    rwa [div_pow, hp, div_eq_mul_inv, ← inv_pow, mul_comm (x.X ^ ε)] at h
  have hlocal : z ^ 2 * x.damping n ≤ 2 := by
    have h := Real.pow_div_factorial_le_exp z hz 2
    norm_num at h
    rw [hd, Real.exp_neg, ← div_eq_mul_inv]
    exact (div_le_iff₀ (Real.exp_pos _)).mpr (by linarith)
  have hrpow : 1 ≤ x.X ^ ε := Real.one_le_rpow hX₁ hε.le
  calc
    _ ≤ (Real.log x.X + z) ^ 2 * x.damping n ^ 2 := by
      rw [mul_pow]
      gcongr
    _ ≤ (2 * (Real.log x.X) ^ 2 + 2 * z ^ 2) * x.damping n ^ 2 := by
      apply mul_le_mul_of_nonneg_right _ (sq_nonneg _)
      nlinarith [sq_nonneg (Real.log x.X - z)]
    _ = (2 * (Real.log x.X) ^ 2 * x.damping n + 2 * (z ^ 2 * x.damping n)) * x.damping n := by ring
    _ ≤ (2 * (Real.log x.X) ^ 2 + 4) * x.damping n := by
      apply mul_le_mul_of_nonneg_right _ hd₀
      have h := mul_le_of_le_one_right (by positivity : 0 ≤ 2 * (Real.log x.X) ^ 2) hd₁
      linarith
    _ ≤ _ := by
      apply mul_le_mul_of_nonneg_right _ hd₀
      nlinarith [hscale]
/-- At most 4⁴ ordered prime quadruples yield any prescribed product. -/
private theorem primeTuples_product_card_le (x : Scale) (s : Savings) (n : ℕ) :
    ((primeTuples x s).filter (fun p => n = tupleProduct p)).card ≤ 4 ^ 4 := by
  classical
  let S := (primeTuples x s).filter (fun p => n = tupleProduct p)
  have hprime (p : FourTuple) (hp : p ∈ S) (i : Fin 4) : (p i).Prime :=
    (Finset.mem_filter.mp (Fintype.mem_piFinset.mp (Finset.mem_filter.mp hp).1 i)).2
  rcases S.eq_empty_or_nonempty with hS | ⟨p, hp⟩
  · simp [show (primeTuples x s).filter (fun p => n = tupleProduct p) = ∅ from hS]
  · let T := Finset.univ.image p
    have hsub : S ⊆ Fintype.piFinset (fun _ : Fin 4 => T) := by
      intro q hq
      apply Fintype.mem_piFinset.mpr
      intro i
      have heq : tupleProduct p = tupleProduct q :=
        (Finset.mem_filter.mp hp).2.symm.trans (Finset.mem_filter.mp hq).2
      have hdvd : q i ∣ tupleProduct p := by
        rw [heq]
        exact Finset.dvd_prod_of_mem q (Finset.mem_univ i)
      obtain ⟨j, hj, hd⟩ := ((hprime q hq i).prime.dvd_finsetProd_iff p).mp hdvd
      exact mem_image.mpr ⟨j, hj, (Nat.prime_dvd_prime_iff_eq (hprime q hq i) (hprime p hp j)).mp hd |>.symm⟩
    calc
      _ ≤ (Fintype.piFinset (fun _ : Fin 4 => T)).card := card_le_card hsub
      _ = T.card ^ 4 := by rw [Fintype.card_piFinset_const]
      _ ≤ _ := Nat.pow_le_pow_left (Finset.card_image_le.trans_eq (by simp)) _
/-- Bound the Fourier coefficient of the quartic prime sum by the damped logarithm at nonnegative frequencies. -/
private theorem quarticPrimeSum_fourierCoeff_bound [Fact (0 < (1 : ℝ))]
    (x : Scale) (s : Savings) (m : ℤ) :
    ‖fourierCoeff (quarticPrimeSum x s) m‖ ≤
      if 0 ≤ m then (256 : ℝ) * (Real.log m.toNat * x.damping m.toNat) else 0 := by
  let S := primeTuples x s
  let a (p : FourTuple) : ℂ := -(1 / 4 : ℂ) *
    ((Real.log (tupleProduct p) * x.damping (tupleProduct p) *
      ∏ i, primeWeight x s (p i) : ℝ) : ℂ)
  have hpol : quarticPrimeSum x s = (fun θ => ∑ p ∈ S, a p * frequency (tupleProduct p) θ) := by
    funext θ
    unfold quarticPrimeSum
    rw [mul_sum]
    exact sum_congr rfl fun p _ => by unfold a; ring
  rw [hpol, fourierCoeff_finset_frequency S a (fun p => (tupleProduct p : ℤ)) m]
  by_cases hm : 0 ≤ m
  · rw [ite_eq_left hm]
    have hcast (p : FourTuple) : m = (tupleProduct p : ℤ) ↔ m.toNat = tupleProduct p := by
      constructor
      · intro h
        simp [h]
      · intro h
        rw [← h, Int.toNat_of_nonneg hm]
    simp_rw [hcast]
    rw [← Finset.sum_filter]
    calc
      _ ≤ ∑ p ∈ S.filter (fun p => m.toNat = tupleProduct p), ‖a p‖ := norm_sum_le _ _
      _ ≤ ∑ _ ∈ S.filter (fun p => m.toNat = tupleProduct p), Real.log m.toNat * x.damping m.toNat := by
        apply sum_le_sum
        intro p hp
        have hprod₀ : 0 ≤ ∏ i, primeWeight x s (p i) :=
          prod_nonneg (fun _ _ => primeWeight_nonneg _ _ _)
        have hprod₁ : ∏ i, primeWeight x s (p i) ≤ 1 := by
          simpa only [prod_const_one] using Finset.prod_le_prod₀
            (s := (Finset.univ : Finset (Fin 4))) (fun i _ => primeWeight_nonneg x s (p i))
            (fun i _ => primeWeight_le_one x s (p i))
        have hn := (Finset.mem_filter.mp hp).2
        have hbase : 0 ≤ Real.log m.toNat * x.damping m.toNat :=
          mul_nonneg (Real.log_natCast_nonneg _) (Real.exp_nonneg _)
        unfold a
        rw [← hn, norm_mul, Complex.norm_of_nonneg (mul_nonneg hbase hprod₀)]
        calc
          _ ≤ 1 * (Real.log m.toNat * x.damping m.toNat * ∏ i, primeWeight x s (p i)) := by
            gcongr
            norm_num [norm_div]
          _ ≤ _ := by rw [one_mul]; exact mul_le_of_le_one_right hbase hprod₁
      _ = ((S.filter (fun p => m.toNat = tupleProduct p)).card : ℝ) *
          (Real.log m.toNat * x.damping m.toNat) := by simp
      _ ≤ _ := by
        apply mul_le_mul_of_nonneg_right _ (mul_nonneg (Real.log_natCast_nonneg _) (Real.exp_nonneg _))
        exact_mod_cast primeTuples_product_card_le x s m.toNat
  · have hne (p : FourTuple) : m ≠ (tupleProduct p : ℤ) := by omega
    simp [hm, hne]
/-- The full-circle second moments of the Mangoldt and quartic prime signals together are Oε(X^(1+ε)). -/
theorem smoothedSums_squareIntegral (s : Savings) (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧ ∀ x : Scale,
      squareIntegral (smoothedMangoldt x) Set.univ +
        squareIntegral (quarticPrimeSum x s) Set.univ ≤ C * x.X ^ (1 + ε) := by
  let : Fact (0 < (1 : ℝ)) := ⟨by norm_num⟩
  let K : ℝ := 2 * (ε / 2)⁻¹ ^ (2 : ℕ) + 4
  refine ⟨2 * K * (1 + 256 ^ 2), by dsimp [K]; positivity, ?_⟩
  intro x
  have hX : 0 < x.X := by linarith [x.two_le]
  obtain ⟨hs, hsum⟩ := damping_sum_bound x
  have henergy {f : Circle → ℂ} (hf : Continuous f) {B : ℝ}
      (hb : ∀ m : ℤ, ‖fourierCoeff f m‖ ≤
        if 0 ≤ m then B * (Real.log m.toNat * x.damping m.toNat) else 0) :
      squareIntegral f Set.univ ≤ 2 * K * B ^ 2 * x.X ^ (1 + ε) := by
    have hneg (n : ℕ) : ‖fourierCoeff f (-(↑n + 1))‖ = 0 := by
      apply le_antisymm _ (norm_nonneg _)
      exact (hb _).trans_eq (ite_eq_right (by omega))
    have h := (hasSum_sq_fourierCoeff_of_continuous hf).nat_add_neg_add_one
    simp only [hneg, zero_pow (by decide : (2 : ℕ) ≠ 0), add_zero] at h
    rw [← h.tsum_eq]
    have hK : 0 ≤ B ^ 2 * K * x.X ^ ε := by dsimp [K]; positivity
    calc
      _ ≤ ∑' n : ℕ, (B ^ 2 * K * x.X ^ ε) * x.damping n := by
        apply h.summable.tsum_le_tsum _ (hs.mul_left _)
        intro n
        have hh : ‖fourierCoeff f (n : ℤ)‖ ≤ B * (Real.log n * x.damping n) := by
          simpa using hb (n : ℤ)
        rw [mul_assoc (B ^ 2) K, mul_assoc (B ^ 2)]
        exact (pow_le_pow_left₀ (norm_nonneg _) hh 2).trans (by
          rw [mul_pow]
          exact mul_le_mul_of_nonneg_left (log_damping_sq_le x hε n) (sq_nonneg B))
      _ = (B ^ 2 * K * x.X ^ ε) * ∑' n : ℕ, x.damping n := tsum_mul_left
      _ ≤ (B ^ 2 * K * x.X ^ ε) * (2 * x.X) := mul_le_mul_of_nonneg_left hsum hK
      _ = _ := by rw [Real.rpow_add hX, Real.rpow_one]; ring
  have hm : squareIntegral (smoothedMangoldt x) Set.univ ≤ 2 * K * 1 ^ 2 * x.X ^ (1 + ε) := by
    apply henergy (continuous_smoothedMangoldt x)
    intro m
    let a (n : ℕ) : ℂ := ((Λ n * x.damping n : ℝ) : ℂ)
    have ha₀ (n : ℕ) : 0 ≤ Λ n * x.damping n :=
      mul_nonneg ArithmeticFunction.vonMangoldt_nonneg (Real.exp_nonneg _)
    have ha : Summable (fun n => ‖a n‖) := by
      simpa only [a, Complex.norm_of_nonneg (ha₀ _)] using summable_mangoldtDamped x
    change ‖fourierCoeff (fun θ : Circle => ∑' n : ℕ, a n * frequency n θ) m‖ ≤ _
    rw [fourierCoeff_tsum_nat_frequency a ha m]
    split_ifs
    · dsimp only [a]
      rw [Complex.norm_of_nonneg (ha₀ _), one_mul]
      exact mul_le_mul_of_nonneg_right ArithmeticFunction.vonMangoldt_le_log (Real.exp_nonneg _)
    · exact norm_zero.le
  have ht := henergy (continuous_quarticPrimeSum x s) (quarticPrimeSum_fourierCoeff_bound x s)
  calc
    _ ≤ 2 * K * 1 ^ 2 * x.X ^ (1 + ε) + 2 * K * 256 ^ 2 * x.X ^ (1 + ε) := add_le_add hm ht
    _ = _ := by ring
/-- Differentiation multiplier 2πin for Fourier frequency n. -/
private def frequencyDerivativeFactor (n : ℤ) : ℂ := 2 * (Real.pi : ℂ) * Complex.I * n
/-- Differentiate a translated trigonometric polynomial by multiplying each Fourier coefficient by 2πin. -/
private theorem hasDerivAt_trigPolynomial (H : ℕ) (c : ℤ → ℂ) (θ : Circle) (t : ℝ) :
    HasDerivAt (fun v : ℝ => trigPolynomial H c (θ + (v : Circle)))
      (trigPolynomial H (fun n => frequencyDerivativeFactor n * c n) (θ + (t : Circle))) t := by
  let k := frequencyDerivativeFactor
  have hfreq (n : ℤ) (v : ℝ) :
      frequency n (θ + (v : Circle)) = frequency n θ * Complex.exp (k n * (v : ℂ)) := by
    have hadd : frequency n (θ + (v : Circle)) = frequency n θ * frequency n (v : Circle) := by
      simp only [frequency, fourier_apply, smul_add, AddCircle.toCircle_add, _root_.Circle.coe_mul]
    rw [hadd]
    simp only [frequency, fourier_coe_apply, Complex.ofReal_one, div_one]
    rfl
  unfold trigPolynomial
  apply HasDerivAt.fun_sum
  intro n _
  have h := (((hasDerivAt_id t).ofReal_comp.const_mul (k n)).cexp.const_mul (c n * frequency n θ))
  convert h using 1
  · ext v
    rw [hfreq]
    simp only [id_eq]
    ring
  · rw [hfreq]
    simp
    ring
/-- Bound the derivative's squared L² norm by (2πH)² times the original square integral. -/
private theorem squareIntegral_trigPolynomial_derivative_le (H : ℕ) (c : ℤ → ℂ) :
    squareIntegral (trigPolynomial H (fun n => frequencyDerivativeFactor n * c n)) Set.univ ≤
      (2 * Real.pi * H) ^ 2 * squareIntegral (trigPolynomial H c) Set.univ := by
  rw [squareIntegral_trigPolynomial, squareIntegral_trigPolynomial, mul_sum]
  apply sum_le_sum
  intro n hn
  have hn' := mem_Icc.mp hn
  have hnH : |(n : ℝ)| ≤ H := abs_le.mpr ⟨by exact_mod_cast hn'.1, by exact_mod_cast hn'.2⟩
  have hnorm : ‖frequencyDerivativeFactor n‖ ≤ 2 * Real.pi * H := by
    calc
      _ = 2 * Real.pi * |(n : ℝ)| := by
        rw [frequencyDerivativeFactor, show (n : ℂ) = ((n : ℝ) : ℂ) by norm_cast]
        simp [Real.norm_eq_abs, abs_of_pos Real.pi_pos]
      _ ≤ _ := mul_le_mul_of_nonneg_left hnH (by positivity)
  rw [norm_mul, mul_pow]
  gcongr

/-- A center value is bounded by a local average and the integral of the derivative of its square. -/
private theorem norm_sq_center_le {f f' : ℝ → ℂ} (hf : Continuous f) (hf' : Continuous f')
    (hderiv : ∀ t, HasDerivAt f (f' t) t) {b k : ℝ} (hb : 0 < b) (hk : 0 < k) :
    ‖f 0‖ ^ 2 ≤ ∫ t in Set.Icc (-b) b, (b⁻¹ + k) * ‖f t‖ ^ 2 + k⁻¹ * ‖f' t‖ ^ 2 := by
  let F (t : ℝ) := ‖f t‖ ^ 2
  let B (t : ℝ) := k * F t + k⁻¹ * ‖f' t‖ ^ 2
  let I := Set.Icc (-b) b
  let J := ∫ t in I, B t
  have hF : Continuous F := hf.norm.pow 2
  have hB : Continuous B := (continuous_const.mul hF).add (continuous_const.mul (hf'.norm.pow 2))
  have hB₀ (t : ℝ) : 0 ≤ B t := by dsimp [B, F]; positivity
  have hbound (t : ℝ) : ‖deriv F t‖ ≤ B t := by
    rw [(hderiv t).norm_sq.deriv, norm_mul, Real.norm_of_nonneg (by norm_num : 0 ≤ (2 : ℝ))]
    calc
      _ ≤ 2 * (‖f t‖ * ‖f' t‖) := mul_le_mul_of_nonneg_left (norm_inner_le_norm _ _) (by norm_num)
      _ ≤ B t := by
        have h := sq_nonneg (k * ‖f t‖ - ‖f' t‖)
        have he : k * (2 * (‖f t‖ * ‖f' t‖)) ≤ k * B t := by
          dsimp [B, F]
          rw [mul_add, ← mul_assoc k k⁻¹, mul_inv_cancel₀ hk.ne', one_mul]
          nlinarith
        exact le_of_mul_le_mul_left he hk
  have hle (t : ℝ) (ht : t ∈ Set.Icc 0 b) : F 0 ≤ F t + J := by
    have h := norm_sub_le_integral_of_norm_deriv_le_of_le ht.1 hF.continuousOn
      (fun v _ => (hderiv v).norm_sq.differentiableAt.differentiableWithinAt)
      (Filter.Eventually.of_forall (fun v _ => hbound v)) (hB.intervalIntegrable 0 t)
    have hi : (∫ v in 0..t, B v) ≤ J := by
      rw [intervalIntegral.integral_of_le ht.1]
      apply setIntegral_mono_set (hB.continuousOn.integrableOn_compact isCompact_Icc)
        (Filter.Eventually.of_forall hB₀)
      exact Filter.Eventually.of_forall (fun v hv => ⟨by linarith [hv.1], hv.2.trans ht.2⟩)
    have habs : |F t - F 0| ≤ J := (Real.norm_eq_abs _ ▸ h).trans hi
    linarith [(abs_le.mp habs).1]
  have hmean : b * F 0 ≤ (∫ t in 0..b, F t) + b * J := by
    have hFi : IntervalIntegrable F volume 0 b := hF.intervalIntegrable 0 b
    have hJi : IntervalIntegrable (fun _ : ℝ => J) volume 0 b := continuous_const.intervalIntegrable 0 b
    have h := intervalIntegral.integral_mono_on (f := fun _ => F 0) (g := fun t => F t + J)
      hb.le (continuous_const.intervalIntegrable 0 b) (hFi.add hJi) hle
    rwa [intervalIntegral.integral_add hFi hJi, intervalIntegral.integral_const,
      intervalIntegral.integral_const, sub_zero, smul_eq_mul] at h
  have hmono : (∫ t in 0..b, F t) ≤ ∫ t in I, F t := by
    rw [intervalIntegral.integral_of_le hb.le]
    apply setIntegral_mono_set (hF.continuousOn.integrableOn_compact isCompact_Icc)
      (Filter.Eventually.of_forall (fun t => sq_nonneg ‖f t‖))
    exact Filter.Eventually.of_forall (fun t ht => ⟨by linarith [ht.1], ht.2⟩)
  calc
    ‖f 0‖ ^ 2 ≤ b⁻¹ * (∫ t in I, F t) + J := by
      apply le_of_mul_le_mul_left _ hb
      rw [mul_add, ← mul_assoc b, mul_inv_cancel₀ hb.ne', one_mul]
      exact hmean.trans (add_le_add_left hmono _)
    _ = _ := by
      have hI : IsCompact I := isCompact_Icc
      rw [show b⁻¹ * (∫ t in I, F t) + J =
        ∫ t in I, b⁻¹ * F t + B t by
          rw [← integral_const_mul]
          exact (integral_add ((hF.continuousOn.integrableOn_compact hI).const_mul _)
            (hB.continuousOn.integrableOn_compact hI)).symm]
      apply integral_congr_ae
      exact Filter.Eventually.of_forall (fun t => by dsimp [F, B]; ring)
/-- Bound sampled squared values of a trigonometric polynomial by its square integral and local sample multiplicity. -/
theorem squareSampling :
    ∃ C : ℝ, 0 < C ∧
      ∀ {ι : Type} (indices : Finset ι) (θ : ι → Circle) (b : ℝ) (U H : ℕ) (c : ℤ → ℂ),
        0 < b → b < 1 / 2 → (∀ α, arcMultiplicity indices θ b α ≤ U) →
        (∑ i ∈ indices, ‖trigPolynomial H c (θ i)‖ ^ 2) ≤
          C * U * (b⁻¹ + H) * squareIntegral (trigPolynomial H c) Set.univ := by
  classical
  let R : ℝ := (2 * Real.pi) ^ 2
  refine ⟨2 + R, by dsimp [R]; positivity, ?_⟩
  intro ι indices θ b U H c hb hb' hU
  let F := trigPolynomial H c
  let D := trigPolynomial H (fun n => frequencyDerivativeFactor n * c n)
  let k : ℝ := (H : ℝ) + 1
  let g (α : Circle) := (b⁻¹ + k) * ‖F α‖ ^ 2 + k⁻¹ * ‖D α‖ ^ 2
  let E := squareIntegral F Set.univ
  have hk : 0 < k := by dsimp [k]; positivity
  have hF : Continuous F := continuous_trigPolynomial H c
  have hD : Continuous D := continuous_trigPolynomial _ _
  have hlift (v : Circle) : Continuous (fun t : ℝ => v + (t : Circle)) :=
    continuous_const.add (AddCircle.continuous_mk' 1)
  have hlocal (i : ι) : ‖F (θ i)‖ ^ 2 ≤ ∫ α in centeredArc (θ i) b, g α ∂circleMeasure := by
    have h := norm_sq_center_le (hF.comp (hlift (θ i))) (hD.comp (hlift (θ i)))
      (hasDerivAt_trigPolynomial H c (θ i)) hb hk
    have hoffset := setIntegral_centeredArc_inter (θ i) b hb' MeasurableSet.univ g
    rw [Set.inter_univ] at hoffset
    rw [hoffset]
    simpa only [g, Set.mem_univ, and_true, abs_le, Function.comp_apply, AddCircle.coe_zero, add_zero, Set.Icc]
      using h
  have hG : Integrable g circleMeasure :=
    ((continuous_const.mul (hF.norm.pow 2)).add (continuous_const.mul (hD.norm.pow 2)) :
      Continuous g).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hE : 0 ≤ E := integral_nonneg (fun _ => sq_nonneg _)
  have hE' : 0 ≤ ∫ α, ‖D α‖ ^ 2 ∂circleMeasure := integral_nonneg (fun _ => sq_nonneg _)
  have hDint : (∫ α, ‖D α‖ ^ 2 ∂circleMeasure) ≤ (R * (H : ℝ) ^ 2) * E := by
    simpa only [E, squareIntegral, Measure.restrict_univ, R, ← mul_pow] using
      squareIntegral_trigPolynomial_derivative_le H c
  have hHk : (H : ℝ) ^ 2 / k ≤ H := by
    apply (div_le_iff₀ hk).2
    dsimp [k]
    nlinarith [Nat.cast_nonneg (α := ℝ) H]
  have hb₁ : 1 ≤ b⁻¹ := by
    rw [← one_div, le_div_iff₀ hb, one_mul]
    linarith
  have hint : ∫ α, g α ∂circleMeasure ≤ (2 + R) * (b⁻¹ + H) * E := by
    have hintegrable {u : Circle → ℝ} (hu : Continuous u) : Integrable u circleMeasure :=
      hu.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
    have hIF : Integrable (fun α => (b⁻¹ + k) * ‖F α‖ ^ 2) circleMeasure :=
      (hintegrable (hF.norm.pow 2)).const_mul _
    have hID : Integrable (fun α => k⁻¹ * ‖D α‖ ^ 2) circleMeasure :=
      (hintegrable (hD.norm.pow 2)).const_mul _
    unfold g
    rw [integral_add hIF hID, integral_const_mul, integral_const_mul]
    have he : E = ∫ α, ‖F α‖ ^ 2 ∂circleMeasure := by
      simp only [E, squareIntegral, Measure.restrict_univ]
    rw [← he]
    calc
      _ ≤ (b⁻¹ + k) * E + k⁻¹ * ((R * (H : ℝ) ^ 2) * E) := by gcongr
      _ = (b⁻¹ + k + R * ((H : ℝ) ^ 2 / k)) * E := by rw [div_eq_mul_inv]; ring
      _ ≤ (b⁻¹ + k + R * H) * E := by gcongr
      _ ≤ _ := by
        apply mul_le_mul_of_nonneg_right _ hE
        dsimp [k]
        nlinarith [mul_nonneg (show 0 ≤ R by dsimp [R]; positivity) (inv_nonneg.mpr hb.le),
          Nat.cast_nonneg (α := ℝ) H]
  calc
    _ ≤ ∑ i ∈ indices, ∫ α in centeredArc (θ i) b, g α ∂circleMeasure :=
      sum_le_sum (fun i _ => hlocal i)
    _ ≤ (U : ℝ) * ∫ α, g α ∂circleMeasure := by
      apply sum_setIntegral_le_of_multiplicity indices (fun i => centeredArc (θ i) b) U
      · intro i _
        rw [centeredArc_eq_closedBall]
        exact Metric.isClosed_closedBall.measurableSet
      · exact hG
      · intro α
        dsimp [g]
        positivity
      · exact hU
    _ ≤ (U : ℝ) * ((2 + R) * (b⁻¹ + H) * E) :=
      mul_le_mul_of_nonneg_left hint (Nat.cast_nonneg _)
    _ = _ := by ring
/-- After folding samples at denominators divisible by r, the indicated short arcs have bounded overlap. -/
theorem divisibleSampleMultiplicity :
    ∃ c : ℝ, 0 < c ∧ ∃ U : ℕ,
      ∀ (x : Scale) (s : SamplingParameters) (samples : FareySamples x s) (r : ℕ),
        1 ≤ r → r ≤ x.D →
        ∀ θ : Circle,
          arcMultiplicity (samples.divisible r) (fun q => r • samples.point q)
            (c * (r : ℝ) ^ 2 / x.X) θ ≤ U := by
  classical
  refine ⟨1, zero_lt_one, 17, ?_⟩
  intro x s samples r hr hrD θ
  let Q := samples.blockScale
  let I := (samples.divisible r).filter (fun q =>
    r • samples.point q ∈ centeredArc θ ((r : ℝ) ^ 2 / x.X))
  let a (q : ℕ) := samples.numerator q % (q / r)
  let R := Q / (r : ℝ)
  let B := (r : ℝ) ^ 2 / Q ^ 2
  have hX : 0 < x.X := by linarith [x.two_le]
  have hY : 0 < x.sampleDenominatorCutoff samples.layer := Real.rpow_pos_of_pos hX _
  have hQ : 0 < Q := hY.trans_le samples.scale_ge
  have hrR : (1 : ℝ) ≤ r := by exact_mod_cast hr
  have hr₀ : 0 < (r : ℝ) := zero_lt_one.trans_le hrR
  have hR : 0 < R := div_pos hQ hr₀
  have hQX : Q ^ 2 ≤ x.X := by
    have hQ' := samples.scale_le.trans x.D_le_sqrt
    exact (pow_le_pow_left₀ hQ.le hQ' 2).trans_eq (Real.sq_sqrt hX.le)
  have hden (q : ℕ) (hq : q ∈ I) : 0 < q / r ∧ a q ∈ reducedNumerators (q / r) ∧
      ((q / r : ℕ) : ℝ) < 2 * R ∧
      r • samples.point q = rationalPoint (q / r) (a q) + (((r : ℝ) * samples.offset q : ℝ) : Circle) := by
    obtain ⟨hqdiv, _⟩ := Finset.mem_filter.mp hq
    obtain ⟨hqS, hdiv⟩ := Finset.mem_filter.mp hqdiv
    obtain ⟨hqY, _, _, hqQ, hnum, _⟩ := samples.bounds q hqS
    have hq₀ : 0 < q := by exact_mod_cast hY.trans hqY
    have hqr : 0 < q / r := Nat.div_pos (Nat.le_of_dvd hq₀ hdiv) hr
    have hprod : ((q / r : ℕ) : ℝ) * (r : ℝ) = (q : ℝ) := by exact_mod_cast Nat.div_mul_cancel hdiv
    obtain ⟨ha, heq⟩ := reducedPoint_nsmul hq₀ hr hdiv hnum
    refine ⟨hqr, ha, ?_, ?_⟩
    · rw [show 2 * R = 2 * Q / (r : ℝ) by unfold R; ring, lt_div_iff₀ hr₀, hprod]
      exact hqQ
    · unfold FareySamples.point arcPoint
      rw [nsmul_add, heq, ← AddCircle.coe_nsmul, nsmul_eq_mul]
  have hoff (q : ↑I) : ∃ β : ℝ, |β| ≤ 2 * B ∧ θ = rationalPoint (q.1 / r) (a q.1) + (β : Circle) := by
    obtain ⟨hqdiv, γ, hγ, hθ⟩ := Finset.mem_filter.mp q.2
    have hq := (Finset.mem_filter.mp hqdiv).1
    obtain ⟨_, _, hlo, _, _, hβ⟩ := samples.bounds q.1 hq
    have hdiv : x.dirichletRadius q.1 ≤ 1 / Q ^ 2 := by
      apply one_div_le_one_div_of_le (by positivity)
      exact (sq Q).le.trans (mul_le_mul hlo samples.scale_le hQ.le (Nat.cast_nonneg _))
    have hγB : |γ| ≤ B := hγ.trans (div_le_div_of_nonneg_left (sq_nonneg _) (by positivity) hQX)
    have hβB : |(r : ℝ) * samples.offset q.1| ≤ B := by
      rw [abs_mul, abs_of_pos hr₀]
      calc
        _ ≤ (r : ℝ) * (1 / Q ^ 2) := mul_le_mul_of_nonneg_left (hβ.trans hdiv) hr₀.le
        _ = (r : ℝ) / Q ^ 2 := by ring
        _ ≤ B := by
          apply div_le_div_of_nonneg_right _ (sq_nonneg _)
          simpa only [pow_two, one_mul] using mul_le_mul_of_nonneg_right hrR hr₀.le
    refine ⟨(r : ℝ) * samples.offset q.1 - γ, ?_, ?_⟩
    · have htri := abs_add_le ((r : ℝ) * samples.offset q.1) (-γ)
      rw [← sub_eq_add_neg, abs_neg] at htri
      exact htri.trans ((add_le_add hβB hγB).trans_eq (two_mul B).symm)
    · rw [AddCircle.coe_sub]
      calc
        θ = (θ + (γ : Circle)) - (γ : Circle) := (add_sub_cancel_right _ _).symm
        _ = rationalPoint (q.1 / r) (a q.1) + (((r : ℝ) * samples.offset q.1 : ℝ) : Circle) - (γ : Circle) := by
          rw [← hθ, (hden q.1 q.2).2.2.2]
        _ = _ := by abel
  choose β hβ heq using hoff
  have hcard : I.attach.card ≤ 2 * 8 + 1 := by
    apply card_le_of_separated_real _ (fun q => 4 * R ^ 2 * β q)
    · intro q _
      rw [abs_mul, abs_of_pos (show 0 < 4 * R ^ 2 by positivity)]
      exact (mul_le_mul_of_nonneg_left (hβ q) (by positivity)).trans_eq (by
        unfold R B
        field_simp
        ring)
    · intro q _ q' _ hne
      have hqne : q.1 / r ≠ q'.1 / r := by
        intro he
        apply hne
        apply Subtype.ext
        have hd := (Finset.mem_filter.mp (Finset.mem_filter.mp q.2).1).2
        have hd' := (Finset.mem_filter.mp (Finset.mem_filter.mp q'.2).1).2
        exact (Nat.div_mul_cancel hd).symm.trans ((congrArg (· * r) he).trans (Nat.div_mul_cancel hd'))
      obtain ⟨hp, ha, hq, _⟩ := hden q.1 q.2
      obtain ⟨hp', ha', hq', _⟩ := hden q'.1 q'.2
      have hgap := reducedCenters_gap hp' hp ha' ha (Or.inl hqne.symm)
      have hprod : ((q'.1 / r : ℕ) : ℝ) * ((q.1 / r : ℕ) : ℝ) ≤ 4 * R ^ 2 := by
        calc
          _ ≤ (2 * R) * (2 * R) := mul_le_mul hq'.le hq.le (Nat.cast_nonneg _) (by positivity)
          _ = _ := by ring
      have hs : 1 / (4 * R ^ 2) ≤ |β q - β q'| :=
        (one_div_le_one_div_of_le (by positivity) hprod).trans
          (hgap.trans (norm_sub_le_abs_sub_of_add_eq ((heq q').symm.trans (heq q))))
      rw [← mul_sub, abs_mul, abs_of_pos (show 0 < 4 * R ^ 2 by positivity), mul_comm]
      exact (div_le_iff₀ (by positivity : 0 < 4 * R ^ 2)).mp hs
  have hI : ((samples.divisible r).filter (fun q =>
      θ ∈ centeredArc (r • samples.point q) ((r : ℝ) ^ 2 / x.X))) = I := by
    ext q
    simp only [I, Finset.mem_filter]
    exact and_congr_right (fun _ => mem_centeredArc_comm)
  unfold arcMultiplicity
  simpa only [one_mul, hI, Finset.card_attach] using hcard

/-- Count the multipliers of one folded phase in a centered arc by grouping them into
blocks of length (Q/2+1), where (Q=q/d). -/
theorem FareySamples.foldedMultipliers_card_le {x : Scale} {s : SamplingParameters}
    (samples : FareySamples x s) {d q : ℕ} (hd : 0 < d) (hq : q ∈ samples.divisible d)
    {K radius : ℝ} (hK : 0 ≤ K) (hRadius : 0 ≤ radius) :
    let Q := q / d
    (((Icc 1 ⌊K⌋₊).filter (fun k : ℕ => ‖(d * k) • samples.point q‖ ≤ radius)).card : ℝ) ≤
      8 * (1 + K / (Q : ℝ)) * (1 + (Q : ℝ) * radius) := by
  classical
  dsimp only
  let Q := q / d
  let a := samples.numerator q
  let β := samples.offset q
  let α : ℝ := (a : ℝ) / Q + (d : ℝ) * β
  let L := Q / 2 + 1
  let I := (Icc 1 ⌊K⌋₊).filter (fun k : ℕ => ‖(d * k) • samples.point q‖ ≤ radius)
  let J := range (⌊2 * K / (Q : ℝ)⌋₊ + 1)
  let W := ⌈2 * (Q : ℝ) * radius⌉₊
  have hX : 0 < x.X := by linarith [x.two_le]
  obtain ⟨hqS, hdq⟩ := Finset.mem_filter.mp hq
  obtain ⟨hqlo, hqhi, _, _, ha, hβ⟩ := samples.bounds q hqS
  have hq₀ := Nat.cast_pos.mp ((Real.rpow_pos_of_pos hX _).trans hqlo)
  have hQ := Nat.div_pos (Nat.le_of_dvd hq₀ hdq) hd
  have hQR : (0 : ℝ) < Q := Nat.cast_pos.mpr hQ
  have hdR : (0 : ℝ) < d := Nat.cast_pos.mpr hd
  have hDR : (0 : ℝ) < x.D := Nat.cast_pos.mpr x.D_pos
  have hqeq : (Q : ℝ) * (d : ℝ) = q := by exact_mod_cast Nat.div_mul_cancel hdq
  have hQD : Q ≤ x.D := (Nat.div_le_self _ _).trans hqhi
  have hCoprime : Int.gcd (a : ℤ) (Q : ℤ) = 1 := by
    rw [Int.gcd_natCast_natCast]
    exact ((Finset.mem_filter.mp ha).2.of_dvd_right (Nat.div_dvd_of_dvd hdq)).gcd_eq_one
  have hα : |α - (a : ℤ) / (Q : ℝ)| ≤ 1 / (Q : ℝ) ^ 2 := by
    change |(a : ℝ) / Q + d * β - (a : ℤ) / (Q : ℝ)| ≤ _
    rw [Int.cast_natCast, add_sub_cancel_left, abs_mul, abs_of_pos hdR]
    calc
      _ ≤ (d : ℝ) * x.dirichletRadius q := mul_le_mul_of_nonneg_left hβ hdR.le
      _ = 1 / ((Q : ℝ) * x.D) := by
        rw [Scale.dirichletRadius, ← hqeq]
        field_simp [hQR.ne', hdR.ne', hDR.ne']
      _ ≤ _ := by
        apply one_div_le_one_div_of_le (sq_pos_of_pos hQR)
        rw [pow_two]
        exact mul_le_mul_of_nonneg_left (Nat.cast_le.mpr hQD) hQR.le
  have hPhase (k : ℕ) : (d * k) • samples.point q = (((k : ℝ) * α : ℝ) : Circle) := by
    rw [FareySamples.point, arcPoint, rationalPoint, ← AddCircle.coe_add, ← AddCircle.coe_nsmul,
      nsmul_eq_mul, Nat.cast_mul]
    congr 1
    change (d : ℝ) * k * ((a : ℝ) / q + β) = k * ((a : ℝ) / Q + d * β)
    rw [← hqeq]
    field_simp [hQR.ne', hdR.ne']
  have hMap (k : ℕ) (hk : k ∈ I) : k / L ∈ J := by
    have hkK : (k : ℝ) ≤ K :=
      (Nat.le_floor_iff hK).mp (Finset.mem_Icc.mp (Finset.mem_filter.mp hk).1).2
    have hL : (Q : ℝ) ≤ 2 * (L : ℝ) := by
      have h : Q ≤ 2 * L := by dsimp [L]; omega
      exact_mod_cast h
    have hL₀ : (0 : ℝ) < L := Nat.cast_pos.mpr (Nat.succ_pos _)
    have hKL : ((k / L : ℕ) : ℝ) * L ≤ K :=
      (show ((k / L : ℕ) : ℝ) * L ≤ k by exact_mod_cast Nat.div_mul_le_self k L).trans hkK
    have hKQ : ((k / L : ℕ) : ℝ) ≤ 2 * K / (Q : ℝ) := by
      apply (le_div_iff₀ hQR).mpr
      calc
        _ ≤ ((k / L : ℕ) : ℝ) * (2 * L) :=
          mul_le_mul_of_nonneg_left hL (Nat.cast_nonneg _)
        _ ≤ _ := by linarith only [hKL]
    exact Finset.mem_range.mpr (Nat.lt_succ_of_le (Nat.le_floor hKQ))
  have hBlock (j : ℕ) : ((I.filter (fun k => k / L = j)).card : ℝ) ≤ 4 * (1 + (Q : ℝ) * radius) := by
    let B := I.filter (fun k => k / L = j)
    let r (k : ℕ) := circleRepresentative ((d * k) • samples.point q)
    have hcard : B.card ≤ 2 * W + 1 := by
      apply card_le_of_separated_real B (fun k => 2 * (Q : ℝ) * r k) W
      · intro k hk
        have hr : |r k| ≤ radius := (abs_circleRepresentative _).trans_le
          (Finset.mem_filter.mp (Finset.mem_filter.mp hk).1).2
        rw [abs_mul, abs_of_nonneg (by positivity : 0 ≤ 2 * (Q : ℝ))]
        exact (mul_le_mul_of_nonneg_left hr (by positivity)).trans (Nat.le_ceil _)
      · intro k hk k' hk' hne
        have hdiv : k / L = k' / L := ((Finset.mem_filter.mp hk).2).trans
          (Finset.mem_filter.mp hk').2.symm
        have hsep := TauCeti.one_div_two_mul_le_distInt_sub_of_div_eq hCoprime hα hdiv hne
        rw [TauCeti.distInt_eq_norm, AddCircle.coe_sub, ← hPhase, ← hPhase] at hsep
        have hnorm : ‖(d * k) • samples.point q - (d * k') • samples.point q‖ ≤ |r k - r k'| := by
          have h := circle_norm_coe_le_abs (r k - r k')
          rwa [AddCircle.coe_sub, show (r k : Circle) = (d * k) • samples.point q from
            coe_circleRepresentative _, show (r k' : Circle) = (d * k') • samples.point q from
            coe_circleRepresentative _] at h
        rw [← mul_sub, abs_mul, abs_of_pos (by positivity : 0 < 2 * (Q : ℝ)), mul_comm]
        exact (div_le_iff₀ (by positivity : 0 < 2 * (Q : ℝ))).mp (hsep.trans hnorm)
    have hceil : (W : ℝ) < 2 * (Q : ℝ) * radius + 1 :=
      Nat.ceil_lt_add_one (by positivity)
    have hcardR : (B.card : ℝ) ≤ 2 * (W : ℝ) + 1 := by exact_mod_cast hcard
    change (B.card : ℝ) ≤ _
    linarith only [hcardR, hceil]
  have hparts : (I.card : ℝ) = ∑ j ∈ J, ((I.filter (fun k => k / L = j)).card : ℝ) := by
    simpa only [Finset.sum_const, nsmul_eq_mul, mul_one] using
      (Finset.sum_fiberwise_of_maps_to hMap (fun _ => (1 : ℝ))).symm
  have hJ : (J.card : ℝ) ≤ 1 + 2 * K / (Q : ℝ) := by
    have h := Nat.floor_le (show 0 ≤ 2 * K / (Q : ℝ) by positivity)
    simpa only [J, Finset.card_range, Nat.cast_add, Nat.cast_one, add_comm] using add_le_add_right h 1
  change (I.card : ℝ) ≤ _
  calc
    _ ≤ ∑ j ∈ J, (4 * (1 + (Q : ℝ) * radius)) := hparts.le.trans (Finset.sum_le_sum (fun j _ => hBlock j))
    _ = (J.card : ℝ) * (4 * (1 + (Q : ℝ) * radius)) := by rw [Finset.sum_const, nsmul_eq_mul]
    _ ≤ (1 + 2 * K / (Q : ℝ)) * (4 * (1 + (Q : ℝ) * radius)) :=
      mul_le_mul_of_nonneg_right hJ (by positivity)
    _ ≤ (2 * (1 + K / (Q : ℝ))) * (4 * (1 + (Q : ℝ) * radius)) := by
      apply mul_le_mul_of_nonneg_right _ (by positivity)
      rw [mul_div_assoc, mul_add]
      linarith
    _ = _ := by ring

/-- A common multiplier witnesses each partner of a fixed sampled denominator. -/
theorem FareySamples.foldedPartnerCount_le {x : Scale} {s : SamplingParameters}
    (samples : FareySamples x s) {q d : ℕ} (hd : 0 < d) (hq : q ∈ samples.divisible d)
    {η C K radius : ℝ} (hC : 0 ≤ C) (hFold : FoldedSampleBound samples η C)
    (hK : 0 ≤ K) (hlimit : (d : ℝ) * K ≤ x.X) (hRadius : 0 ≤ radius) (hHalf : radius ≤ 1 / 2)
    (partners : Finset ℕ) (hSubset : partners ⊆ samples.denominators)
    (hPartner : ∀ r ∈ partners, ∃ k : ℕ, 0 < k ∧ (k : ℝ) ≤ K ∧
      max ‖(d * k) • samples.point q‖ ‖(d * k) • samples.point r‖ ≤ radius) :
    let Q := q / d
    (partners.card : ℝ) ≤
      (8 * (1 + K / (Q : ℝ)) * (1 + (Q : ℝ) * radius)) *
        (C * x.X ^ (1 / 2 + samples.layer.a + η) * (radius + d * K / x.X)) := by
  classical
  dsimp only
  let Q := q / d
  let I := (Icc 1 ⌊K⌋₊).filter (fun k : ℕ => ‖(d * k) • samples.point q‖ ≤ radius)
  let F (k : ℕ) := samples.denominators.filter (fun r => ‖(d * k) • samples.point r‖ ≤ radius)
  let B := C * x.X ^ (1 / 2 + samples.layer.a + η) * (radius + d * K / x.X)
  have hX : 0 < x.X := by linarith [x.two_le]
  have hsub : partners ⊆ I.biUnion F := by
    intro r hr
    obtain ⟨k, hk, hkK, hR⟩ := hPartner r hr
    obtain ⟨hqR, hrR⟩ := max_le_iff.mp hR
    exact Finset.mem_biUnion.mpr
      ⟨k, Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨hk, Nat.le_floor hkK⟩, hqR⟩,
        Finset.mem_filter.mpr ⟨hSubset hr, hrR⟩⟩
  have hF (k : ℕ) (hk : k ∈ I) : ((F k).card : ℝ) ≤ B := by
    obtain ⟨hk₀, hkK⟩ := Finset.mem_Icc.mp (Finset.mem_filter.mp hk).1
    have hrK : (k : ℝ) ≤ K := (Nat.le_floor_iff hK).mp hkK
    have hdk : ((d * k : ℕ) : ℝ) ≤ (d : ℝ) * K := by
      rw [Nat.cast_mul]
      exact mul_le_mul_of_nonneg_left hrK (Nat.cast_nonneg _)
    have h := hFold (d * k) radius (Nat.mul_pos hd hk₀) (hdk.trans hlimit) hRadius hHalf
    exact h.trans (mul_le_mul_of_nonneg_left
      (add_le_add_right (div_le_div_of_nonneg_right hdk hX.le) _) (by positivity))
  calc
    _ ≤ ∑ k ∈ I, ((F k).card : ℝ) := by
      have h := (Finset.card_le_card hsub).trans (Finset.card_biUnion_le (s := I) (t := F))
      exact_mod_cast h
    _ ≤ ∑ _ ∈ I, B := Finset.sum_le_sum hF
    _ = (I.card : ℝ) * B := by rw [Finset.sum_const, nsmul_eq_mul]
    _ ≤ _ := mul_le_mul_of_nonneg_right (samples.foldedMultipliers_card_le hd hq hK hRadius) (by positivity)

end LeanGoldbach
