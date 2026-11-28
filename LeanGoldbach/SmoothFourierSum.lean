/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.Basic
import LeanGoldbach.Vendored.TypeI

/-! Decay of Fourier sums with smooth compactly supported coefficients. -/

noncomputable section

open Finset
open scoped ContDiff Topology

namespace LeanGoldbach
/-- Uniformly bound all derivatives up to a prescribed order for a compactly supported smooth function. -/
theorem exists_bound_iteratedDeriv {w : ℝ → ℝ} (hw : ContDiff ℝ ∞ w)
    (hsupp : HasCompactSupport w) (A : ℕ) :
    ∃ M : ℝ, 0 < M ∧ ∀ k ≤ A, ∀ t, ‖iteratedDeriv k w t‖ ≤ M := by
  obtain ⟨M, hM, h⟩ := hsupp.exists_bound_iteratedFDeriv hw A
  refine ⟨M + 1, by positivity, fun k hk t => ?_⟩
  rw [← norm_iteratedFDeriv_eq_norm_iteratedDeriv]
  exact (h k hk t).trans (by linarith)
/-- Bound an iterated forward difference by the derivative bound times the corresponding power of the step size. -/
private theorem norm_fwdDiff_iter_le (A : ℕ) {w : ℝ → ℝ} {h M : ℝ}
    (hh : 0 ≤ h) (hw : ContDiff ℝ ∞ w) (hM : ∀ t, ‖iteratedDeriv A w t‖ ≤ M) (t : ℝ) :
    ‖((fwdDiff h)^[A] w) t‖ ≤ M * h ^ A := by
  induction A generalizing w M with
  | zero => simpa using hM t
  | succ A ih =>
    have hdiff : ContDiff ℝ ∞ (fwdDiff h w) := by
      unfold fwdDiff
      exact (hw.comp (contDiff_id.add contDiff_const)).sub hw
    have hiter (y : ℝ) : ‖iteratedDeriv A (fwdDiff h w) y‖ ≤ M * h := by
      change ‖iteratedDeriv A ((fun z => w (z + h)) - w) y‖ ≤ M * h
      have hw' : ContDiff ℝ A w := hw.of_le (by simp)
      have hshift : ContDiff ℝ A (fun z => w (z + h)) :=
        hw'.comp (contDiff_id.add contDiff_const)
      rw [iteratedDeriv_sub hshift.contDiffAt hw'.contDiffAt, iteratedDeriv_comp_add_const]
      have hmv := Convex.norm_image_sub_le_of_norm_deriv_le
        (s := Set.univ) (f := iteratedDeriv A w)
        (fun z _ => hw.differentiable_iteratedDeriv A (WithTop.coe_lt_coe.mpr (ENat.natCast_lt_top _)) z)
        (fun z _ => by simpa only [iteratedDeriv_succ] using hM z)
        (convex_univ : Convex ℝ (Set.univ : Set ℝ)) (Set.mem_univ y) (Set.mem_univ (y + h))
      simpa [Real.norm_eq_abs, abs_of_nonneg hh] using hmv
    rw [Function.iterate_succ_apply, pow_succ, ← mul_assoc, mul_right_comm M]
    exact ih hdiff hiter
/-- The distance to zero on the circle is bounded by the chord length of the first character. -/
private theorem norm_le_frequency_neg_one_sub_one (θ : Circle) :
    ‖θ‖ ≤ ‖frequency (-1) θ - 1‖ := by
  induction θ using QuotientAddGroup.induction_on with
  | _ t =>
    have he : frequency (-1) (t : Circle) = Complex.exp (Complex.I * ((-2 * Real.pi * t : ℝ) : ℂ)) := by
      rw [frequency, fourier_coe_apply]
      congr 1
      push_cast
      norm_num
      ring
    have hs := TauCeti.two_mul_distInt_le_abs_sin t
    rw [TauCeti.distInt_eq_norm] at hs
    rw [he, Complex.norm_exp_I_mul_ofReal_sub_one, Real.norm_eq_abs,
      show -2 * Real.pi * t / 2 = -(Real.pi * t) by ring,
      Real.sin_neg, abs_mul, abs_neg, abs_of_nonneg (by norm_num : 0 ≤ (2 : ℝ))]
    linarith [norm_nonneg (t : Circle)]

set_option maxHeartbeats 650000 in
/-- Each forward difference contributes a factor of the frequency minus one.
Only an interval of length at most `2 * L * P + A + 1` contributes after `A` differences. -/
theorem smoothFourierSum_decay {w : ℝ → ℝ} (A : ℕ) {L P M : ℝ} (hL : 0 ≤ L) (hP : 1 ≤ P)
    (hw : ContDiff ℝ ∞ w) (hsupp : ∀ t, L < |t| → w t = 0)
    (hweight : ∀ t, ‖w t‖ ≤ M) (hderiv : ∀ t, ‖iteratedDeriv A w t‖ ≤ M) (θ : Circle) :
    ‖∑' n : ℤ, (w ((n : ℝ) / P) : ℂ) * frequency n θ‖ ≤
      ((2 * L + A + 1) * M * (2 : ℝ) ^ A) * P / (1 + P * ‖θ‖) ^ A := by
  let N : ℤ := ⌊L * P⌋
  let indices (k : ℕ) := Icc (-N - k) N
  let f (k : ℕ) (n : ℤ) :=
    (((fwdDiff P⁻¹)^[k] w) ((n : ℝ) / P) : ℂ) * frequency n θ
  let F (k : ℕ) := ∑' n : ℤ, f k n
  let z := frequency (-1) θ - 1
  let B : ℝ := 2 * L + A + 1
  have hP₀ : 0 < P := by linarith
  have hN₀ : 0 ≤ N := Int.floor_nonneg.mpr (mul_nonneg hL hP₀.le)
  have hM : 0 ≤ M := (norm_nonneg _).trans (hweight 0)
  have hB : 0 ≤ B := by dsimp [B]; positivity
  have hfreq (n : ℤ) : frequency (n + 1) θ * frequency (-1) θ = frequency n θ := by
    simp only [frequency, ← fourier_add, add_assoc, add_neg_cancel, add_zero]
  have hdiff (k : ℕ) (n : ℤ) : f (k + 1) n = f k (n + 1) * frequency (-1) θ - f k n := by
    simp only [f, Function.iterate_succ_apply', fwdDiff, Complex.ofReal_sub]
    rw [Int.cast_add, Int.cast_one, add_div, one_div, mul_assoc, hfreq, sub_mul]
  have hzero : ∀ k n, n ∉ indices k → f k n = 0 := by
    intro k
    induction k with
    | zero =>
      intro n hn
      have hn' : ¬ (-N ≤ n ∧ n ≤ N) := by simpa [indices] using hn
      have ht : L < |(n : ℝ) / P| := by
        contrapose! hn'
        rw [abs_div, abs_of_pos hP₀, div_le_iff₀ hP₀, abs_le] at hn'
        exact ⟨neg_le.mp (Int.le_floor.mpr (by push_cast; linarith [hn'.1])),
          Int.le_floor.mpr hn'.2⟩
      simp [f, hsupp _ ht]
    | succ k ih =>
      intro n hn
      rw [hdiff, ih (n + 1) (by simp only [indices, mem_Icc, Nat.cast_succ] at *; omega),
        ih n (by simp only [indices, mem_Icc, Nat.cast_succ] at *; omega), zero_mul, sub_zero]
  have hsum (k : ℕ) : Summable (f k) :=
    summable_of_hasFiniteSupport ((indices k).finite_toSet.subset fun n hn => by
      by_contra h
      exact hn (hzero k n h))
  have hF (k : ℕ) : F k = z ^ k * F 0 := by
    induction k with
    | zero => simp
    | succ k ih =>
      have hshift : Summable (fun n : ℤ => f k (n + 1)) :=
        (Equiv.addRight (1 : ℤ)).summable_iff.mpr (hsum k)
      calc
        F (k + 1) = (∑' n : ℤ, (f k (n + 1) * frequency (-1) θ - f k n)) := tsum_congr (hdiff k)
        _ = (∑' n : ℤ, f k (n + 1)) * frequency (-1) θ - F k := by
          rw [(hshift.mul_right _).tsum_sub (hsum k), tsum_mul_right]
        _ = z ^ (k + 1) * F 0 := by
          rw [show (∑' n : ℤ, f k (n + 1)) = F k from (Equiv.addRight (1 : ℤ)).tsum_eq (f k),
            ih, pow_succ]
          unfold z
          ring
  have hcard (k : ℕ) (hk : k ≤ A) : ((indices k).card : ℝ) ≤ B * P := by
    have hcardEq : (((N + 1 - (-N - k)).toNat : ℕ) : ℝ) =
        ((N + 1 - (-N - k) : ℤ) : ℝ) := by
      exact_mod_cast Int.toNat_of_nonneg (show 0 ≤ N + 1 - (-N - k) by omega)
    change ((Icc (-N - k) N).card : ℝ) ≤ B * P
    rw [Int.card_Icc, hcardEq]
    push_cast
    have hNP := Int.floor_le (L * P)
    have hk' : (k : ℝ) ≤ A := by exact_mod_cast hk
    calc
      _ ≤ 2 * (L * P) + ((A : ℝ) + 1) := by linarith
      _ ≤ 2 * (L * P) + ((A : ℝ) + 1) * P := by
        have h := le_mul_of_one_le_right (by positivity : 0 ≤ (A : ℝ) + 1) hP
        linarith
      _ = B * P := by dsimp [B]; ring
  have hnorm (k : ℕ) (hk : k ≤ A) {D : ℝ} (hD : 0 ≤ D) (hb : ∀ n, ‖f k n‖ ≤ D) :
      ‖F k‖ ≤ B * P * D := by
    change ‖∑' n : ℤ, f k n‖ ≤ _
    rw [tsum_eq_sum (hzero k)]
    calc
      _ ≤ ∑ n ∈ indices k, ‖f k n‖ := norm_sum_le _ _
      _ ≤ ∑ _ ∈ indices k, D := sum_le_sum (fun n _ => hb n)
      _ ≤ _ := by simpa only [sum_const, nsmul_eq_mul] using mul_le_mul_of_nonneg_right (hcard k hk) hD
  have hF₀ : ‖F 0‖ ≤ B * P * M :=
    hnorm 0 (Nat.zero_le _) hM (fun n => by
      simpa [f, norm_mul] using hweight ((n : ℝ) / P))
  have hFA : ‖F A‖ ≤ B * P * (M * P⁻¹ ^ A) :=
    hnorm A le_rfl (by positivity) (fun n => by
      simpa [f, norm_mul] using norm_fwdDiff_iter_le A (inv_nonneg.mpr hP₀.le) hw hderiv ((n : ℝ) / P))
  have hz : ‖θ‖ ≤ ‖z‖ := norm_le_frequency_neg_one_sub_one θ
  have hphase : ‖F 0‖ * (P * ‖θ‖) ^ A ≤ B * P * M := by
    calc
      _ ≤ ‖F 0‖ * (P * ‖z‖) ^ A := by gcongr
      _ = ‖F A‖ * P ^ A := by rw [hF A, norm_mul, norm_pow, mul_pow]; ring
      _ ≤ (B * P * (M * P⁻¹ ^ A)) * P ^ A := by gcongr
      _ = B * P * M := by rw [inv_pow]; field_simp
  change ‖F 0‖ ≤ (B * M * (2 : ℝ) ^ A) * P / (1 + P * ‖θ‖) ^ A
  apply (le_div_iff₀ (by positivity)).mpr
  by_cases h : P * ‖θ‖ ≤ 1
  · calc
      _ ≤ (B * P * M) * (2 : ℝ) ^ A := by gcongr; linarith
      _ = _ := by ring
  · calc
      _ ≤ ‖F 0‖ * (2 * (P * ‖θ‖)) ^ A := by gcongr; linarith
      _ = (‖F 0‖ * (P * ‖θ‖) ^ A) * (2 : ℝ) ^ A := by rw [mul_pow]; ring
      _ ≤ (B * P * M) * (2 : ℝ) ^ A := by gcongr
      _ = _ := by ring

end LeanGoldbach
