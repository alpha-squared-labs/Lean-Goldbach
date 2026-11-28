/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.CubeRootExpansion
import LeanGoldbach.CubeRootSampleExpansion

/-! Replacing the Mangoldt sum by the smoothly cut rough Euler logarithm. -/

noncomputable section

open Finset
open scoped ArithmeticFunction.vonMangoldt

namespace LeanGoldbach
/-- Expresses the logarithmically weighted Euler atom through the von Mangoldt weight and the small-prime correction. -/
private theorem log_mul_cubeRootEulerAtom (y : ℝ) (n : ℕ) :
    Real.log n * cubeRootEulerAtom y n =
      Λ n * (1 - cubeRootSmallPrimeWeight y n.minFac ^ n.factorization n.minFac) := by
  by_cases hn : IsPrimePow n
  · obtain ⟨q, j, hq, hj, rfl⟩ := (isPrimePow_nat_iff n).mp hn
    have hFactor : (q ^ j).factorization q = j := by simp [Nat.factorization_pow, hq.factorization]
    rw [cubeRootEulerAtom_prime_pow y hq hj, Nat.cast_pow, Real.log_pow,
      ArithmeticFunction.vonMangoldt_apply_pow hj.ne', ArithmeticFunction.vonMangoldt_apply_prime hq,
      hq.pow_minFac hj.ne', hFactor, cubeRootEulerPrimePowerWeight]
    field_simp [(Nat.cast_pos.mpr hj : (0 : ℝ) < j).ne']
  · have hZero := ArithmeticFunction.vonMangoldt_eq_zero_iff.mpr hn
    simp [cubeRootEulerAtom, hn, hZero]
/-- Damped von Mangoldt Fourier sum with a smooth product window and the coefficient cutoff. -/
private def cubeRootWindowedMangoldt (x : Scale) (α : Circle) : ℂ :=
  ∑ n ∈ Icc 1 x.H0, ((Λ n * x.damping n * roughProductWindow x n : ℝ) : ℂ) * frequency n α
/-- Bound the change from removing the Euler-atom cutoff by 9e times √X, the rough-prime cutoff and the scale logarithm. -/
private theorem cubeRootWindowedMangoldt_sub_uncut_le {c : CubeRootCase}
    (p : CubeRootParameters c) (x : Scale) (α : Circle) :
    ‖cubeRootWindowedMangoldt x α - cubeRootUncutLogSum x p α‖ ≤
      9 * Real.exp 1 * Real.sqrt x.X * x.X ^ p.roughExponent * x.log := by
  classical
  let y := x.X ^ p.roughExponent
  let P := (Finset.range (⌊2 * y⌋₊ + 1)).filter Nat.Prime
  let q := ∏ a ∈ P, a
  have hX : 1 < x.X := by linarith [x.two_le]
  have hy₁ : 1 ≤ y := Real.one_le_rpow hX.le p.roughExponent_pos.le
  have hy : 0 < y := zero_lt_one.trans_le hy₁
  have hyX : y ≤ x.X := by
    rw [← Real.rpow_one x.X]
    exact Real.rpow_le_rpow_of_exponent_le hX.le ((min_le_left _ _).trans (by norm_num))
  have hPPrime (a : ℕ) (ha : a ∈ P) : a.Prime := (mem_filter.mp ha).2
  have hq : 0 < q := Finset.prod_pos (fun a ha => (hPPrime a ha).pos)
  let _ : NeZero q := ⟨hq.ne'⟩
  let u (n : ℕ) := if n.Coprime q then 0 else Λ n * x.damping n
  have hΛ₀ (n : ℕ) : 0 ≤ Λ n * x.damping n :=
    mul_nonneg ArithmeticFunction.vonMangoldt_nonneg (Real.exp_nonneg _)
  have hu₀ (n : ℕ) : 0 ≤ u n := by dsimp only [u]; split_ifs <;> first | exact le_rfl | exact hΛ₀ n
  have hu : Summable u := (summable_mangoldtDamped x).of_nonneg_of_le hu₀ (fun n => by
    dsimp only [u]
    split_ifs <;> first | exact le_rfl | exact hΛ₀ n)
  have hTerm (n : ℕ) :
      ‖((Λ n * x.damping n * roughProductWindow x n : ℝ) : ℂ) * frequency n α -
        (cubeRootUncutLogCoefficient x p n : ℂ) * frequency n α‖ ≤ u n := by
    let b := cubeRootSmallPrimeWeight y n.minFac ^ n.factorization n.minFac
    have hb : 0 ≤ b ∧ b ≤ 1 :=
      ⟨pow_nonneg (cubeRootSmallPrimeWeight_nonneg _ _) _, pow_le_one₀
        (cubeRootSmallPrimeWeight_nonneg _ _) (cubeRootSmallPrimeWeight_le_one _ _)⟩
    have hW₀ : 0 ≤ roughProductWindow x n := Real.smoothTransition.nonneg _
    have hW₁ : roughProductWindow x n ≤ 1 := Real.smoothTransition.le_one _
    have hSub : Λ n * x.damping n * roughProductWindow x n - cubeRootUncutLogCoefficient x p n =
        Λ n * x.damping n * roughProductWindow x n * b := by
      unfold cubeRootUncutLogCoefficient
      rw [show Real.log n * x.damping n * roughProductWindow x n * cubeRootEulerAtom y n =
        (Real.log n * cubeRootEulerAtom y n) * x.damping n * roughProductWindow x n by ring,
        log_mul_cubeRootEulerAtom]
      dsimp only [b]
      ring
    rw [← sub_mul, ← Complex.ofReal_sub, hSub, norm_mul, norm_frequency, mul_one,
      Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (mul_nonneg (hΛ₀ n) hW₀) hb.1)]
    by_cases hc : n.Coprime q
    · rw [show u n = 0 by simp [u, hc]]
      by_cases hΛ : Λ n = 0
      · simp [hΛ]
      · have hn := ArithmeticFunction.vonMangoldt_ne_zero_iff.mp hΛ
        obtain ⟨a, j, ha, hj, rfl⟩ := (isPrimePow_nat_iff n).mp hn
        have hap : 2 * y ≤ (a : ℝ) := by
          by_contra! h
          have haP : a ∈ P :=
            mem_filter.mpr ⟨mem_range.mpr (Nat.lt_succ_of_le (Nat.le_floor h.le)), ha⟩
          have hDvd : a ∣ q := dvd_prod_of_mem _ haP
          exact (ha.coprime_iff_not_dvd.mp (hc.coprime_dvd_left (dvd_pow_self a hj.ne'))) hDvd
        have hb0 : b = 0 := by
          have hFactor : (a ^ j).factorization a = j := by simp [Nat.factorization_pow, ha.factorization]
          dsimp only [b]
          rw [ha.pow_minFac hj.ne', hFactor, cubeRootSmallPrimeWeight_eq_zero_of_two_mul_le hy hap, zero_pow hj.ne']
        simp [hb0]
    · rw [show u n = Λ n * x.damping n by simp [u, hc]]
      exact (mul_le_of_le_one_right (mul_nonneg (hΛ₀ n) hW₀) hb.2).trans
        (mul_le_of_le_one_right (hΛ₀ n) hW₁)
  have hLogP : Real.log q ≤ 3 * y * x.log := by
    have hCard : (P.card : ℝ) ≤ 2 * y + 1 := by
      have h := Finset.card_filter_le (s := Finset.range (⌊2 * y⌋₊ + 1)) (p := Nat.Prime)
      rw [Finset.card_range] at h
      exact (Nat.cast_le.mpr h).trans (by
        rw [Nat.cast_add, Nat.cast_one]
        exact add_le_add (Nat.floor_le (by positivity)) le_rfl)
    rw [show Real.log q = ∑ a ∈ P, Real.log (a : ℝ) by
      dsimp only [q]; rw [Nat.cast_prod, Real.log_prod (fun a ha => (Nat.cast_pos.mpr (hPPrime a ha).pos).ne')]]
    have hLog₀ : 0 ≤ x.log := Real.log_nonneg (by linarith [x.two_le])
    calc
      _ ≤ ∑ _ ∈ P, x.log := by
        apply Finset.sum_le_sum
        intro a ha
        have haF := Nat.le_of_lt_succ (mem_range.mp (mem_filter.mp ha).1)
        have haY := (Nat.cast_le.mpr haF).trans (Nat.floor_le (by positivity : 0 ≤ 2 * y))
        exact Real.log_le_log (Nat.cast_pos.mpr (hPPrime a ha).pos) (haY.trans (by linarith only [hyX]))
      _ = (P.card : ℝ) * x.log := by rw [Finset.sum_const, nsmul_eq_mul]
      _ ≤ (3 * y) * x.log := mul_le_mul_of_nonneg_right (hCard.trans (by linarith only [hy₁])) hLog₀
  unfold cubeRootWindowedMangoldt cubeRootUncutLogSum
  rw [← Finset.sum_sub_distrib]
  calc
    _ ≤ ∑ n ∈ Icc 1 x.H0, u n := (norm_sum_le _ _).trans (Finset.sum_le_sum fun n _ => hTerm n)
    _ ≤ mangoldtNonunitMass x q := hu.sum_le_tsum _ (fun n _ => hu₀ n)
    _ ≤ 3 * Real.exp 1 * Real.sqrt x.X * Real.log q := mangoldtNonunitMass_le x q
    _ ≤ (3 * Real.exp 1 * Real.sqrt x.X) * (3 * y * x.log) := by gcongr
    _ = _ := by dsimp only [y]; ring
/-- The product window changes the truncated Mangoldt sum by a uniformly small large-scale error. -/
private theorem eventually_truncatedMangoldt_sub_cubeRootWindowed_le :
    ∃ Y : ℝ, 2 ≤ Y ∧ ∀ x : Scale, Y ≤ x.X → ∀ α : Circle,
      ‖truncatedMangoldt x α - cubeRootWindowedMangoldt x α‖ ≤ 1 := by
  obtain ⟨Y, hY, hLogPow⟩ := Scale.eventually_log_pow_le_rpow 2 1 zero_lt_one
  refine ⟨max Y (Real.exp 8), hY.trans (le_max_left _ _), fun x hx α => ?_⟩
  have hX : 0 < x.X := by linarith [x.two_le]
  have hH : (x.H0 : ℝ) ≤ x.X ^ 2 := by
    calc
      _ ≤ x.X * x.log ^ 2 := Nat.floor_le (by positivity)
      _ ≤ x.X * x.X := mul_le_mul_of_nonneg_left
        (by simpa only [Real.rpow_one] using hLogPow x ((le_max_left _ _).trans hx)) hX.le
      _ = _ := (pow_two _).symm
  have hLogX : Real.log x.X ≤ x.log := Real.log_le_log hX (by linarith)
  have h8' : 8 ≤ Real.log x.X := by
    simpa only [Real.log_exp] using Real.log_le_log (Real.exp_pos 8) ((le_max_right Y _).trans hx)
  have h8 : 8 ≤ x.log := h8'.trans hLogX
  have hExp : Real.exp (-(x.log ^ 2) / 2) ≤ x.X ^ (-(4 : ℝ)) := by
    rw [Real.rpow_def_of_pos hX]
    exact Real.exp_le_exp.mpr (by
      nlinarith only [hLogX, mul_nonneg (show 0 ≤ x.log by linarith only [h8]) (sub_nonneg.mpr h8)])
  let B := x.X ^ 2 * x.X ^ (-(4 : ℝ))
  have hTerm (n : ℕ) (hn : n ∈ Icc 1 x.H0) :
      ‖((Λ n * x.damping n : ℝ) : ℂ) * frequency n α -
        ((Λ n * x.damping n * roughProductWindow x n : ℝ) : ℂ) * frequency n α‖ ≤ B := by
    have hΛ : Λ n ≤ x.X ^ 2 := ArithmeticFunction.vonMangoldt_le_log.trans
      ((Real.log_le_self (Nat.cast_nonneg _)).trans ((Nat.cast_le.mpr (mem_Icc.mp hn).2).trans hH))
    have hW₀ : 0 ≤ roughProductWindow x n := Real.smoothTransition.nonneg _
    have hW₁ : roughProductWindow x n ≤ 1 := Real.smoothTransition.le_one _
    have hAmp : 0 ≤ Λ n * x.damping n * (1 - roughProductWindow x n) :=
      mul_nonneg (mul_nonneg ArithmeticFunction.vonMangoldt_nonneg (Real.exp_nonneg _)) (sub_nonneg.mpr hW₁)
    rw [← sub_mul, ← Complex.ofReal_sub, norm_mul, norm_frequency, mul_one,
      Complex.norm_real, Real.norm_eq_abs, ← mul_one_sub, abs_of_nonneg hAmp]
    by_cases hLo : 2 * (n : ℝ) ≤ x.X * x.log ^ 2
    · have hWin : roughProductWindow x n = 1 := by
        unfold roughProductWindow
        exact Real.smoothTransition.one_of_one_le (by
          have h := (div_le_one (mul_pos hX (sq_pos_of_pos (by linarith only [h8])))).mpr hLo
          linarith)
      rw [hWin, sub_self, mul_zero]
      dsimp only [B]
      positivity
    · have hD : x.damping n ≤ Real.exp (-(x.log ^ 2) / 2) := by
        apply Real.exp_le_exp.mpr
        rw [div_le_iff₀ hX]
        linarith only [le_of_not_ge hLo]
      exact (mul_le_of_le_one_right
        (mul_nonneg ArithmeticFunction.vonMangoldt_nonneg (Real.exp_nonneg _)) (by linarith only [hW₀])).trans
        (mul_le_mul hΛ (hD.trans hExp) (Real.exp_nonneg _) (sq_nonneg _))
  unfold truncatedMangoldt cubeRootWindowedMangoldt
  rw [← Finset.sum_sub_distrib]
  calc
    _ ≤ ∑ _ ∈ Icc 1 x.H0, B := (norm_sum_le _ _).trans (Finset.sum_le_sum hTerm)
    _ = (x.H0 : ℝ) * B := by rw [Finset.sum_const, Nat.card_Icc]; simp
    _ ≤ x.X ^ 2 * B := mul_le_mul_of_nonneg_right hH (by dsimp only [B]; positivity)
    _ = 1 := by
      dsimp only [B]
      rw [← mul_assoc, ← pow_add, ← Real.rpow_natCast, ← Real.rpow_add hX]
      norm_num

/-- Both cutoffs together cost less than the minimum height in a dual-height block. -/
theorem eventually_smoothedMangoldt_sub_cubeRootUncutLog_le {c : CubeRootCase} (p : CubeRootParameters c) :
    ∃ C Y : ℝ, 0 < C ∧ 2 ≤ Y ∧ ∀ x : Scale, Y ≤ x.X → ∀ α : Circle,
      ‖smoothedMangoldt x α - cubeRootUncutLogSum x p α‖ ≤ C * x.X ^ (3 / 5 : ℝ) := by
  let s : Savings := ⟨1 / 15, 1 / 10000000, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩
  obtain ⟨A, hA, hTrunc⟩ := smoothedSums_truncation s 1
  obtain ⟨Y, hY, hCut⟩ := eventually_truncatedMangoldt_sub_cubeRootWindowed_le
  obtain ⟨Z, _, hLog⟩ := Scale.eventually_log_pow_le_rpow 1 (1 / 20) (by norm_num)
  refine ⟨A + 1 + 9 * Real.exp 1, max Y Z, by positivity, hY.trans (le_max_left _ _), fun x hx α => ?_⟩
  have hX : 1 ≤ x.X := by linarith [x.two_le]
  have hX₀ := zero_lt_one.trans_le hX
  have hA' := (le_add_of_nonneg_right (norm_nonneg _)).trans (hTrunc x α)
  have hCut' := hCut x ((le_max_left _ _).trans hx) α
  have hLog' : x.log ≤ x.X ^ (1 / 20 : ℝ) := by simpa only [pow_one] using hLog x ((le_max_right _ _).trans hx)
  have hSmall : Real.sqrt x.X * x.X ^ p.roughExponent * x.log ≤ x.X ^ (3 / 5 : ℝ) := calc
    _ ≤ x.X ^ (1 / 2 : ℝ) * x.X ^ (1 / 40 : ℝ) * x.X ^ (1 / 20 : ℝ) := by
      rw [Real.sqrt_eq_rpow]
      exact mul_le_mul (mul_le_mul_of_nonneg_left
        (Real.rpow_le_rpow_of_exponent_le hX (min_le_left _ _)) (Real.rpow_nonneg hX₀.le _))
        hLog' (Real.log_nonneg (by linarith [x.two_le] : 1 ≤ 2 * x.X)) (by positivity)
    _ ≤ _ := by
      rw [← Real.rpow_add hX₀, ← Real.rpow_add hX₀]
      exact Real.rpow_le_rpow_of_exponent_le hX (by norm_num)
  calc
    _ ≤ ‖smoothedMangoldt x α - truncatedMangoldt x α‖ +
        (‖truncatedMangoldt x α - cubeRootWindowedMangoldt x α‖ +
          ‖cubeRootWindowedMangoldt x α - cubeRootUncutLogSum x p α‖) :=
      (norm_sub_le_norm_sub_add_norm_sub _ _ _).trans
        (add_le_add le_rfl (norm_sub_le_norm_sub_add_norm_sub _ _ _))
    _ ≤ A * x.X ^ (-(1 : ℝ)) + (1 + 9 * Real.exp 1 * x.X ^ (3 / 5 : ℝ)) := by
      refine add_le_add (by simpa using hA') (add_le_add hCut' ?_)
      exact (cubeRootWindowedMangoldt_sub_uncut_le p x α).trans
        ((show _ = (9 * Real.exp 1) * (Real.sqrt x.X * x.X ^ p.roughExponent * x.log) by ring).trans_le
          (mul_le_mul_of_nonneg_left hSmall (by positivity)))
    _ ≤ _ := by
      rw [add_mul, add_mul, one_mul, add_assoc]
      exact add_le_add (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hX (by norm_num)) hA.le)
        (add_le_add (Real.one_le_rpow hX (by norm_num)) le_rfl)
/-- The difference between the smoothed Mangoldt signal and the uncut logarithmic signal has dual-height mean saving. -/
theorem hasDualHeightMeanSaving_mangoldt_sub_cubeRootUncutLog {c : CubeRootCase}
    (p : CubeRootParameters c) (s : DualHeightParameters) :
    HasDualHeightMeanSaving s (fun x α => smoothedMangoldt x α - cubeRootUncutLogSum x p α) := by
  refine HasDualHeightMeanSaving.of_uniform_bound s _ (r := 3 / 5)
    (by linarith only [s.delta_lt]) ?_
  obtain ⟨C, Y, _, hY, hError⟩ := eventually_smoothedMangoldt_sub_cubeRootUncutLog_le p
  exact ⟨C, Y, hY, hError⟩

end LeanGoldbach
