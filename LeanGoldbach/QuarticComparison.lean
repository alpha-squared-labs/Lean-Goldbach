/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.Gram
import LeanGoldbach.Vendored.TypeI

/-! Heath–Brown, factor classification, and the signed four-prime comparison (DLV-E10). -/

noncomputable section

open Finset MeasureTheory
open scoped ArithmeticFunction.vonMangoldt ArithmeticFunction.zeta BigOperators

namespace LeanGoldbach
/-- Type I geometric-sum majorant at multiple m of a real frequency, including exact resonance. -/
def typeIKernelTerm (X α : ℝ) (m : ℕ) : ℝ := by
  classical
  let d := ‖((m : ℝ) * α : Circle)‖
  exact if d = 0 then X / m else min (X / m) d⁻¹

/-- (W57). The unweighted kernel feeds the weighted Type I estimate by Abel summation. -/
theorem typeI_kernelSum_bound (X α : ℝ) (a : ℤ) (q M : ℕ)
    (hX : 0 ≤ X) (hq : 0 < q) (ha : Int.gcd a q = 1)
    (hα : |α - (a : ℝ) / q| ≤ 1 / (q : ℝ) ^ 2) :
    (∑ m ∈ Icc 1 M, typeIKernelTerm X α m) ≤
      16 * (X / q + M + q) * Real.log (2 * M * q) := by
  simpa only [typeIKernelTerm, TauCeti.distInt_eq_norm] using
    TauCeti.sum_min_inv_distInt_le hq ha hα M hX
/-- Damped inner exponential sum over the long interval at fixed short index m. -/
def typeIInnerSum (x : Scale) (α : ℝ) (m lo hi : ℕ) (w : ℕ → ℂ) : ℂ :=
  ∑ j ∈ Ioc lo hi, w j * (x.damping (m * j : ℕ) : ℂ) * e (α * (m * j : ℕ))
/-- Rewrite the damped additive phase at m·j as a geometric power in j. -/
private theorem damping_mul_e_eq_pow (x : Scale) (α : ℝ) (m j : ℕ) :
    (x.damping (m * j : ℕ) : ℂ) * e (α * (m * j : ℕ)) =
      ((x.damping m : ℂ) * e ((m : ℝ) * α)) ^ j := by
  unfold Scale.damping e
  rw [mul_pow, ← Complex.ofReal_pow, ← Real.exp_nat_mul, ← Complex.exp_nat_mul]
  have hDamping : -(↑(m * j) : ℝ) / x.X = (j : ℝ) * (-(m : ℝ) / x.X) := by
    push_cast
    ring
  rw [hDamping]
  congr 1
  congr 1
  push_cast
  ring
/-- The Type I kernel bounds the interval sum of the damped geometric progression. -/
private theorem norm_damped_powers_Ioc_le (x : Scale) (α : ℝ) {m : ℕ} (hm : 1 ≤ m) (lo hi : ℕ) :
    ‖∑ j ∈ Ioc lo hi, ((x.damping m : ℂ) * e ((m : ℝ) * α)) ^ j‖ ≤ typeIKernelTerm x.X α m := by
  let t := (m : ℝ) / x.X
  let r := x.damping m
  let u := e ((m : ℝ) * α)
  let z := (r : ℂ) * u
  let d := ‖((m : ℝ) * α : Circle)‖
  change ‖∑ j ∈ Ioc lo hi, z ^ j‖ ≤ _
  have hX : 0 < x.X := by linarith [x.two_le]
  have ht : 0 < t := div_pos (Nat.cast_pos.mpr hm) hX
  have hr : r = Real.exp (-t) := by simp only [r, t, Scale.damping, neg_div]
  have hr₀ : 0 < r := hr ▸ Real.exp_pos _
  have hr₁ : r < 1 := hr ▸ Real.exp_lt_one_iff.mpr (neg_neg_of_pos ht)
  have huExp : u = Complex.exp (Complex.I * ↑(2 * Real.pi * ((m : ℝ) * α))) := by
    unfold u e
    congr 1
    push_cast
    ring
  have hu : ‖u‖ = 1 := huExp ▸ Complex.norm_exp_I_mul_ofReal _
  have hz : ‖z‖ = r := by
    simp only [z, norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hr₀, hu, mul_one]
  have hExp : t ≤ Real.exp t - 1 := by linarith only [Real.add_one_le_exp t]
  have hExp₀ : 0 < Real.exp t - 1 := ht.trans_le hExp
  have hSize : ‖∑ j ∈ Ioc lo hi, z ^ j‖ ≤ x.X / (m : ℝ) := calc
    _ ≤ ∑ j ∈ Ioc lo hi, ‖z ^ j‖ := norm_sum_le _ _
    _ = ∑ j ∈ Ico (lo + 1) (hi + 1), r ^ j := by
      rw [Finset.Ico_add_one_add_one_eq_Ioc]
      simp only [norm_pow, hz]
    _ ≤ r ^ (lo + 1) / (1 - r) := geom_sum_Ico_le_of_lt_one hr₀.le hr₁
    _ ≤ r / (1 - r) := by
      apply div_le_div_of_nonneg_right _ (sub_nonneg.mpr hr₁.le)
      rw [pow_succ]
      exact mul_le_of_le_one_left hr₀.le (pow_le_one₀ hr₀.le hr₁.le)
    _ = 1 / (Real.exp t - 1) := by
      apply (div_eq_div_iff (sub_pos.mpr hr₁).ne' hExp₀.ne').mpr
      rw [hr, Real.exp_neg]
      field_simp [Real.exp_ne_zero t]
    _ ≤ _ := by
      simpa only [t, one_div_div] using one_div_le_one_div_of_le ht hExp
  change ‖∑ j ∈ Ioc lo hi, z ^ j‖ ≤ if d = 0 then x.X / m else min (x.X / m) d⁻¹
  split_ifs with hd
  · exact hSize
  refine le_min hSize ?_
  have hd₀ : 0 < d := lt_of_le_of_ne (norm_nonneg _) (Ne.symm hd)
  by_cases hInterval : lo ≤ hi
  · have hz₁ : z ≠ 1 := fun h => hr₁.ne (by simpa [h] using hz.symm)
    have hGap : 1 - r ≤ ‖(1 : ℂ) - z‖ := by
      simpa only [norm_one, hz] using norm_sub_norm_le (1 : ℂ) z
    have hDiff : ‖z - u‖ = 1 - r := by
      rw [show z - u = ((r : ℂ) - 1) * u by dsimp only [z]; ring, norm_mul, hu, mul_one,
        ← Complex.ofReal_one, ← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs,
        abs_of_nonpos (sub_nonpos.mpr hr₁.le), neg_sub]
    have hAngle : 4 * d ≤ ‖(1 : ℂ) - u‖ := calc
      _ ≤ 2 * |Real.sin (Real.pi * ((m : ℝ) * α))| := by
        have h := TauCeti.two_mul_distInt_le_abs_sin ((m : ℝ) * α)
        rw [TauCeti.distInt_eq_norm] at h
        linarith only [h]
      _ = _ := by
        rw [norm_sub_rev (1 : ℂ) u, huExp, Complex.norm_exp_I_mul_ofReal_sub_one, Real.norm_eq_abs,
          abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)]
        congr 3
        ring
    have hTriangle : ‖(1 : ℂ) - u‖ ≤ ‖(1 : ℂ) - z‖ + (1 - r) := by
      simpa only [sub_add_sub_cancel, hDiff] using norm_add_le ((1 : ℂ) - z) (z - u)
    have hDen : 2 * d ≤ ‖(1 : ℂ) - z‖ := by linarith only [hAngle, hTriangle, hGap]
    have hNum : ‖z ^ (lo + 1) - z ^ (hi + 1)‖ ≤ 2 :=
      (norm_sub_le _ _).trans (by
        rw [norm_pow, norm_pow, hz]
        exact (add_le_add (pow_le_one₀ hr₀.le hr₁.le) (pow_le_one₀ hr₀.le hr₁.le)).trans_eq (by norm_num))
    rw [← Finset.Ico_add_one_add_one_eq_Ioc, geom_sum_Ico' hz₁ (show lo + 1 ≤ hi + 1 by omega), norm_div]
    calc
      _ ≤ 2 / (2 * d) := div_le_div₀ (by norm_num) hNum (by positivity) hDen
      _ = d⁻¹ := by field_simp
  · rw [Finset.Ioc_eq_empty_of_le (le_of_not_ge hInterval), Finset.sum_empty, norm_zero]
    exact inv_nonneg.mpr hd₀.le
/-- Bound a weighted power sum by the uniform partial-sum bound times the endpoint weight and total variation. -/
private theorem norm_weighted_powers_Ioc_le {z : ℂ} {K : ℝ} (hK : 0 ≤ K) (lo hi : ℕ)
    (w : ℕ → ℂ) (hPartial : ∀ n : ℕ, ‖∑ j ∈ Ioc lo n, z ^ j‖ ≤ K) :
    ‖∑ j ∈ Ioc lo hi, w j * z ^ j‖ ≤
      (‖w hi‖ + ∑ j ∈ Ico 1 hi, ‖w (j + 1) - w j‖) * K := by
  by_cases hInterval : lo < hi
  · let g (j : ℕ) : ℂ := if lo < j then z ^ j else 0
    let S (n : ℕ) := ∑ j ∈ Ioc lo n, z ^ j
    have hPrefix (n : ℕ) : (∑ j ∈ range (n + 1), g j) = S n := by
      dsimp only [g, S]
      rw [← Finset.sum_filter]
      congr 1
      ext j
      simp only [Finset.mem_filter, Finset.mem_range, Finset.mem_Ioc]
      omega
    have hAbel := Finset.sum_Ioc_by_parts w g hInterval
    simp only [smul_eq_mul, hPrefix, S, Finset.Ioc_eq_empty_of_le (le_refl lo), Finset.sum_empty,
      mul_zero, sub_zero] at hAbel
    have hg : (∑ j ∈ Ioc lo hi, w j * z ^ j) = ∑ j ∈ Ioc lo hi, w j * g j := by
      exact Finset.sum_congr rfl fun j hj => by simp [g, (Finset.mem_Ioc.mp hj).1]
    rw [hg, hAbel]
    have hSubset : Ioc lo (hi - 1) ⊆ Ico 1 hi := by
      intro j hj
      have := Finset.mem_Ioc.mp hj
      exact Finset.mem_Ico.mpr ⟨by omega, by omega⟩
    calc
      _ ≤ ‖w hi‖ * K + ∑ j ∈ Ioc lo (hi - 1), ‖w (j + 1) - w j‖ * K := by
        refine (norm_sub_le _ _).trans (add_le_add ?_ ((norm_sum_le _ _).trans ?_))
        · rw [norm_mul]
          exact mul_le_mul_of_nonneg_left (hPartial hi) (norm_nonneg _)
        · exact Finset.sum_le_sum fun j _ => by
            rw [norm_mul]
            exact mul_le_mul_of_nonneg_left (hPartial j) (norm_nonneg _)
      _ = (‖w hi‖ + ∑ j ∈ Ioc lo (hi - 1), ‖w (j + 1) - w j‖) * K := by
        rw [← Finset.sum_mul, ← add_mul]
      _ ≤ _ := mul_le_mul_of_nonneg_right (add_le_add le_rfl
        (Finset.sum_le_sum_of_subset_of_nonneg hSubset (fun j _ _ => norm_nonneg (w (j + 1) - w j)))) hK
  · rw [Finset.Ioc_eq_empty_of_le (le_of_not_gt hInterval), Finset.sum_empty, norm_zero]
    exact mul_nonneg (add_nonneg (norm_nonneg _) (Finset.sum_nonneg fun _ _ => norm_nonneg _)) hK
/-- Bound the smoothed Type I sum at a rationally approximated frequency by Oε(X^ε(X/q+M+q)). -/
theorem smoothedTypeI_bound (B : ℕ) (ε : ℝ) (hε : 0 < ε) :
    ∃ η C : ℝ, 0 < η ∧ 0 < C ∧
      ∀ (x : Scale) (α : ℝ) (a : ℤ) (q M : ℕ)
        (c : ℕ → ℂ) (lo hi : ℕ → ℕ) (w : ℕ → ℕ → ℂ),
        1 ≤ q → q ≤ x.D → M ≤ x.H0 → Int.gcd a q = 1 →
        |α - (a : ℝ) / q| ≤ 1 / (q : ℝ) ^ 2 →
        (∀ m ∈ Icc 1 M, ‖c m‖ ≤ x.X ^ η ∧
          ‖w m (hi m)‖ + (∑ j ∈ Ico 1 (hi m), ‖w m (j + 1) - w m j‖) ≤ x.log ^ B) →
        ‖∑ m ∈ Icc 1 M, c m * typeIInnerSum x α m (lo m) (hi m) (w m)‖ ≤
          C * x.X ^ ε * (x.X / q + M + q) := by
  let n := B + 1
  let η := ε / 2
  let δ := η / (n : ℝ)
  let D := (2 : ℝ) ^ η / δ ^ n
  have hη : 0 < η := half_pos hε
  have hn : (0 : ℝ) < n := Nat.cast_pos.mpr (Nat.succ_pos B)
  have hδ : 0 < δ := div_pos hη hn
  have hD : 0 < D := by dsimp only [D]; positivity
  refine ⟨η, 64 * D, hη, by positivity, ?_⟩
  intro x α a q M c lo hi w hq hqD hMH ha hα hw
  have hX : 0 < x.X := by linarith [x.two_le]
  have hLog : 0 ≤ x.log := Real.log_nonneg (by linarith [x.two_le])
  have hLogPower : x.log ^ n ≤ D * x.X ^ η := calc
    _ ≤ ((2 * x.X) ^ δ / δ) ^ n :=
      pow_le_pow_left₀ hLog (Real.log_le_rpow_div (by positivity) hδ) _
    _ = _ := by
      rw [div_pow, ← Real.rpow_mul_natCast (by positivity : 0 ≤ 2 * x.X),
        show δ * (n : ℝ) = η from div_mul_cancel₀ _ hn.ne', Real.mul_rpow (by norm_num) hX.le]
      dsimp only [D]
      ring
  have hLogMQ : Real.log (2 * (M : ℝ) * q) ≤ 4 * x.log := by
    rcases Nat.eq_zero_or_pos M with rfl | hM
    · simp only [Nat.cast_zero, mul_zero, zero_mul, Real.log_zero]
      positivity
    have hqX : (q : ℝ) ≤ x.X := (Nat.cast_le.mpr hqD).trans (x.D_le_sqrt.trans x.sqrt_le_X)
    have hMBound : (M : ℝ) ≤ x.X * x.log ^ 2 :=
      (Nat.cast_le.mpr hMH).trans (Nat.floor_le (by positivity))
    have hLogX : x.log ≤ 2 * x.X := by
      unfold Scale.log
      linarith only [Real.log_le_sub_one_of_pos (show 0 < 2 * x.X by positivity)]
    have hM' : (M : ℝ) ≤ x.X * (2 * x.X) ^ 2 := hMBound.trans
      (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hLog hLogX 2) hX.le)
    calc
      _ ≤ Real.log ((2 * x.X) ^ 4) := by
        have hq₀ : (0 : ℝ) < q := Nat.cast_pos.mpr hq
        have hM₀ : (0 : ℝ) < M := Nat.cast_pos.mpr hM
        apply Real.log_le_log (by positivity)
        calc
          _ ≤ 2 * (x.X * (2 * x.X) ^ 2) * x.X := by gcongr
          _ ≤ _ := by nlinarith only [pow_nonneg hX.le 4]
      _ = _ := by rw [Real.log_pow]; rfl
  have hKernel (m : ℕ) : 0 ≤ typeIKernelTerm x.X α m := by
    unfold typeIKernelTerm
    dsimp only
    split_ifs <;> positivity
  have hInner (m : ℕ) (hm : m ∈ Icc 1 M) :
      ‖typeIInnerSum x α m (lo m) (hi m) (w m)‖ ≤ x.log ^ B * typeIKernelTerm x.X α m := by
    unfold typeIInnerSum
    simp_rw [mul_assoc, damping_mul_e_eq_pow]
    refine (norm_weighted_powers_Ioc_le (hKernel m) (lo m) (hi m) (w m)
      (norm_damped_powers_Ioc_le x α (Finset.mem_Icc.mp hm).1 (lo m))).trans ?_
    exact mul_le_mul_of_nonneg_right (hw m hm).2 (hKernel m)
  let budget := x.X / q + M + q
  have hBudget : 0 ≤ budget := by dsimp only [budget]; positivity
  calc
    _ ≤ ∑ m ∈ Icc 1 M, (x.X ^ η * x.log ^ B) * typeIKernelTerm x.X α m := by
      refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun m hm => ?_)
      rw [norm_mul, mul_assoc]
      exact mul_le_mul (hw m hm).1 (hInner m hm) (norm_nonneg _) (by positivity)
    _ = (x.X ^ η * x.log ^ B) * ∑ m ∈ Icc 1 M, typeIKernelTerm x.X α m := (Finset.mul_sum _ _ _).symm
    _ ≤ (x.X ^ η * x.log ^ B) * (16 * budget * Real.log (2 * (M : ℝ) * q)) :=
      mul_le_mul_of_nonneg_left (typeI_kernelSum_bound x.X α a q M hX.le hq ha hα) (by positivity)
    _ ≤ (x.X ^ η * x.log ^ B) * (16 * budget * (4 * x.log)) := by
      exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hLogMQ (by positivity)) (by positivity)
    _ = 64 * x.X ^ η * x.log ^ n * budget := by
      dsimp only [n]
      rw [pow_succ]
      ring
    _ ≤ 64 * x.X ^ η * (D * x.X ^ η) * budget :=
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hLogPower (by positivity)) hBudget
    _ = _ := by
      rw [show ε = η + η from (add_halves ε).symm, Real.rpow_add hX]
      ring

/- Archived historical estimate. /-- (W78). On the finite sampling set, an interval cut is represented exactly. -/
theorem finiteLogRatioCutoff (B : ℝ) (hB : 0 < B) :
    ∃ C : ℝ, 0 < C ∧ ∀ (x : Scale) (U V : Finset ℕ) (J : Set ℝ),
      (∀ n ∈ U ∪ V, 1 ≤ n ∧ (n : ℝ) ≤ x.X ^ B) → J.OrdConnected →
      ∃ k : ℝ → ℂ, Integrable k ∧ (∫ t, ‖k t‖) ≤ C * x.log ∧
        ∀ m ∈ U, ∀ n ∈ V,
          J.indicator (fun _ => (1 : ℂ)) (Real.log ((m : ℝ) / n)) =
            ∫ t, k t * e (t * Real.log m) * e (-(t * Real.log n)) := by
  sorry -/
/-- The Möbius arithmetic function truncated at the integer cutoff z. -/
def truncatedMoebius (z : ℕ) : ArithmeticFunction ℝ :=
  ⟨fun n => if n ≤ z then moebiusReal n else 0, by simp⟩
/-- The rounded eighth-root cutoff for Heath-Brown's identity on the truncated range. -/
def heathBrownCutoff (x : Scale) : ℕ := ⌈(x.H0 : ℝ) ^ (1 / 8 : ℝ)⌉₊
/-- Convolution of two functions vanishing below respective cutoffs vanishes through the product of the cutoffs. -/
private theorem convolution_zero_of_le_mul {f g : ArithmeticFunction ℝ} {a b n : ℕ}
    (hf : ∀ m ≤ a, f m = 0) (hg : ∀ m ≤ b, g m = 0) (hn : n ≤ a * b) :
    (f * g) n = 0 := by
  rw [ArithmeticFunction.mul_apply]
  apply Finset.sum_eq_zero
  intro p hp
  by_cases h : p.1 ≤ a
  · rw [hf _ h, zero_mul]
  · have hb : p.2 ≤ b := by
      by_contra! hb
      have hprod : a * b < n := calc
        a * b ≤ a * p.2 := Nat.mul_le_mul_left _ hb.le
        _ < p.1 * p.2 := Nat.mul_lt_mul_of_pos_right (lt_of_not_ge h) (by omega)
        _ = n := (Nat.mem_divisorsAntidiagonal.mp hp).1
      exact (not_lt_of_ge hn) hprod
    rw [hg _ hb, mul_zero]
/-- Below the cutoff the truncated Möbius function still inverts zeta under Dirichlet convolution. -/
private theorem truncatedMoebius_zeta_apply {z m : ℕ} (hm : m ≤ z) :
    (truncatedMoebius z * (ζ : ArithmeticFunction ℝ)) m = (1 : ArithmeticFunction ℝ) m := by
  rw [← (ArithmeticFunction.coe_moebius_mul_coe_zeta (R := ℝ))]
  change (truncatedMoebius z * (ζ : ArithmeticFunction ℝ)) m =
    (moebiusReal * (ζ : ArithmeticFunction ℝ)) m
  simp only [ArithmeticFunction.mul_apply]
  apply Finset.sum_congr rfl
  intro p hp
  have hpDvd : p.1 ∣ m := ⟨p.2, (Nat.mem_divisorsAntidiagonal.mp hp).1.symm⟩
  have hmPos : 0 < m := Nat.pos_of_ne_zero (Nat.mem_divisorsAntidiagonal.mp hp).2
  have h : p.1 ≤ z := (Nat.le_of_dvd hmPos hpDvd).trans hm
  simp [truncatedMoebius, h]
/-- Expand the von Mangoldt function using the eightfold truncated Heath-Brown identity. -/
theorem heathBrown_eight (z n : ℕ) (hn : n ≤ z ^ 8) :
    Λ n = ∑ i ∈ Icc 1 8,
      (-1 : ℝ) ^ (i - 1) * (Nat.choose 8 i : ℝ) *
        (((truncatedMoebius z) ^ i * (ζ : ArithmeticFunction ℝ) ^ (i - 1) *
          ArithmeticFunction.log) n) := by
  let m := truncatedMoebius z
  let Z : ArithmeticFunction ℝ := ζ
  let v := 1 - m * Z
  have hv (k : ℕ) (hk : k ≤ z) : v k = 0 := by
    change (1 : ArithmeticFunction ℝ) k - (m * Z) k = 0
    rw [show (m * Z) k = (1 : ArithmeticFunction ℝ) k from truncatedMoebius_zeta_apply hk, sub_self]
  have hpow (j : ℕ) : ∀ k ≤ z ^ (j + 1), (v ^ (j + 1)) k = 0 := by
    induction j with
    | zero => simpa using hv
    | succ j ih =>
      intro k hk
      rw [pow_succ]
      exact convolution_zero_of_le_mul ih hv (by simpa [pow_succ] using hk)
  have hzero : (v ^ 8 * Λ) n = 0 := by
    apply convolution_zero_of_le_mul (a := z ^ 8) (b := 1) (hpow 7)
    · intro k hk
      interval_cases k <;> simp
    · simpa using hn
  have hexpansion (A : ArithmeticFunction ℝ) :
      (1 - A) ^ 8 =
        1 - ∑ i ∈ Icc 1 8,
          ((-1 : ℝ) ^ (i - 1) * (Nat.choose 8 i : ℝ)) • A ^ i := by
    rw [show Icc 1 8 = ({1, 2, 3, 4, 5, 6, 7, 8} : Finset ℕ) by decide]
    norm_num [Finset.sum_insert, Nat.choose, Algebra.smul_def]
    ring
  have hterm (i : ℕ) (hi : i ∈ Icc 1 8) :
      (m * Z) ^ i * Λ = m ^ i * Z ^ (i - 1) * ArithmeticFunction.log := by
    have hi' : i = i - 1 + 1 := by have := (Finset.mem_Icc.mp hi).1; omega
    have hZ : Z * Λ = ArithmeticFunction.log := ArithmeticFunction.zeta_mul_vonMangoldt
    calc
      (m * Z) ^ i * Λ = m ^ i * (Z ^ i * Λ) := by rw [mul_pow, mul_assoc]
      _ = m ^ i * (Z ^ (i - 1) * (Z * Λ)) := by
        rw [← mul_assoc (Z ^ (i - 1)) Z Λ, ← pow_succ, ← hi']
      _ = _ := by rw [hZ, ← mul_assoc]
  have hconv :
      v ^ 8 * Λ = Λ - ∑ i ∈ Icc 1 8,
        ((-1 : ℝ) ^ (i - 1) * (Nat.choose 8 i : ℝ)) • (m ^ i * Z ^ (i - 1) * ArithmeticFunction.log) := by
    dsimp only [v]
    rw [hexpansion, sub_mul, one_mul, Finset.sum_mul]
    congr 1
    refine Finset.sum_congr rfl fun i hi => ?_
    rw [smul_mul_assoc, hterm i hi]
  let eval : ArithmeticFunction ℝ →+ ℝ :=
    { toFun := fun f => f n
      map_zero' := rfl
      map_add' := fun _ _ => rfl }
  have heval (f : ArithmeticFunction ℝ) : eval f = f n := rfl
  have hresult := congrArg eval hconv
  rw [map_sub, map_sum] at hresult
  exact sub_eq_zero.mp (by
    simpa only [heval, ArithmeticFunction.smul_map,
      smul_eq_mul, hzero, m, Z] using hresult.symm)
/-- Combinatorial coefficient of the quartic contribution in the ith Heath-Brown term. -/
def heathBrownQuarticWeight (i : ℕ) : ℝ :=
  (-1 : ℝ) ^ (i - 1) * (Nat.choose 8 i : ℝ) * (Nat.choose i 4 : ℝ) / i
/-- The quartic coefficients have total −1/4 and first shifted moment one. -/
theorem heathBrownQuarticWeights :
    (∑ i ∈ Icc 4 8, heathBrownQuarticWeight i) = -(1 / 4 : ℝ) ∧
      (∑ i ∈ Icc 4 8, heathBrownQuarticWeight i * ((i : ℝ) - 4)) = 1 := by
  have h : Icc 4 8 = ({4, 5, 6, 7, 8} : Finset ℕ) := by decide
  rw [h]
  norm_num [heathBrownQuarticWeight, Finset.sum_insert, Nat.choose]
/-- Multiplication of an arithmetic function by log n, as a derivation for Dirichlet convolution. -/
private def multiplyByLog : Derivation ℝ (ArithmeticFunction ℝ) (ArithmeticFunction ℝ) :=
  Derivation.mk'
    { toFun := fun f => ⟨fun n => f n * Real.log n, by simp⟩
      map_add' := fun f g => by
        ext n
        change (f n + g n) * Real.log n = f n * Real.log n + g n * Real.log n
        exact add_mul _ _ _
      map_smul' := fun r f => by
        ext n
        change (r * f n) * Real.log n = r * (f n * Real.log n)
        exact mul_assoc _ _ _ } <| by
    intro f g
    ext n
    let d (f : ArithmeticFunction ℝ) : ArithmeticFunction ℝ := ⟨fun n => f n * Real.log n, by simp⟩
    change (f * g) n * Real.log n = (f * d g) n + (g * d f) n
    rw [mul_comm g, ArithmeticFunction.mul_apply, Finset.sum_mul]
    simp only [ArithmeticFunction.mul_apply, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro p hp
    have hprod := (Nat.mem_divisorsAntidiagonal.mp hp).1
    have hlog : Real.log n = Real.log p.1 + Real.log p.2 := by
      rw [← hprod, Nat.cast_mul, Real.log_mul
        (by exact_mod_cast Nat.left_ne_zero_of_mem_divisorsAntidiagonal hp)
        (by exact_mod_cast Nat.right_ne_zero_of_mem_divisorsAntidiagonal hp)]
    change f p.1 * g p.2 * Real.log n =
      f p.1 * (g p.2 * Real.log p.2) + f p.1 * Real.log p.1 * g p.2
    rw [hlog]
    ring
/-- Convolving the fourth Möbius power with von Mangoldt multiplies it pointwise by −log b/4. -/
theorem moebiusFourth_mul_vonMangoldt (b : ℕ) :
    ((moebiusReal ^ 4) * Λ) b = -((moebiusReal ^ 4) b) * Real.log b / 4 := by
  let m := moebiusReal
  let Z : ArithmeticFunction ℝ := ζ
  have hZ : multiplyByLog Z = ArithmeticFunction.log := by
    ext n
    change Z n * Real.log n = Real.log n
    by_cases hn : n = 0 <;> simp [Z, ArithmeticFunction.zeta_apply, hn]
  have hm : multiplyByLog m = -(m * Λ) := by
    have hmZ : m * Z = 1 := ArithmeticFunction.coe_moebius_mul_coe_zeta
    have he := multiplyByLog.leibniz_of_mul_eq_one hmZ
    rw [hZ] at he
    change multiplyByLog m = -(m ^ 2) * ArithmeticFunction.log at he
    rw [he, ← (show m * ArithmeticFunction.log = Λ from ArithmeticFunction.moebius_mul_log_eq_vonMangoldt)]
    ring
  have he := multiplyByLog.leibniz_pow m 4
  rw [hm] at he
  have hpower : m ^ (4 - 1) * -(m * Λ) = -(m ^ 4 * Λ) := by ring
  change multiplyByLog (m ^ 4) = 4 • (m ^ (4 - 1) * -(m * Λ)) at he
  rw [hpower] at he
  have hb := congrArg (fun f : ArithmeticFunction ℝ => f b) he
  change (m ^ 4) b * Real.log b =
    (4 • (-(m ^ 4 * Λ) : ArithmeticFunction ℝ)) b at hb
  rw [← Nat.cast_smul_eq_nsmul ℝ] at hb
  norm_num [ArithmeticFunction.smul_map, ArithmeticFunction.neg_apply, smul_eq_mul] at hb
  change (m ^ 4 * Λ) b = -(m ^ 4) b * Real.log b / 4
  simp only [ArithmeticFunction.mul_apply]
  linear_combination hb / 4
/-- The fourth Möbius and zeta powers cancel away from the unit cofactor. -/
theorem shortCofactor_cancellation (c : ℕ) :
    (moebiusReal ^ 4 * (ζ : ArithmeticFunction ℝ) ^ 4) c = if c = 1 then 1 else 0 := by
  rw [← mul_pow, show moebiusReal * (ζ : ArithmeticFunction ℝ) = 1 from
    ArithmeticFunction.coe_moebius_mul_coe_zeta, one_pow, ArithmeticFunction.one_apply]
/-- Some subset of factor exponents has sum in the admissible middle bilinear window. -/
def HasMiddleSubproduct {ι : Type*} (s : Savings) (deficit : ℝ) (θ : ι → ℝ) : Prop :=
  ∃ J : Finset ι, s.lowerBoxExponent deficit ≤ ∑ i ∈ J, θ i ∧
    (∑ i ∈ J, θ i) ≤ s.upperBoxExponent
/-- Extend a subthreshold subset by small disjoint coordinates when no subset can hit the middle interval. -/
private theorem sum_union_lt_of_small {ι : Type*} [DecidableEq ι] (θ : ι → ℝ) {A B : ℝ}
    (hgap : ∀ J : Finset ι, (∑ i ∈ J, θ i) < A ∨ B < ∑ i ∈ J, θ i)
    (J T : Finset ι) (hJ : (∑ i ∈ J, θ i) < A) (hT : ∀ i ∈ T, θ i ≤ B - A)
    (hd : Disjoint J T) : (∑ i ∈ J ∪ T, θ i) < A := by
  induction T using Finset.induction_on with
  | empty => simpa using hJ
  | @insert a T ha ih =>
    have haJ : a ∉ J := fun h => Finset.disjoint_left.mp hd h (Finset.mem_insert_self _ _)
    have hd' : Disjoint J T := hd.mono_right (Finset.subset_insert _ _)
    have hp := ih (fun i hi => hT i (Finset.mem_insert_of_mem hi)) hd'
    have h := hT a (Finset.mem_insert_self _ _)
    refine (hgap (J ∪ insert a T)).resolve_right ?_
    rw [Finset.union_insert, Finset.sum_insert (by simp [haJ, ha])]
    linarith

/-- Use two disjoint large subsums and the largest coordinate, which dominates their averages. -/
private theorem sum_gt_of_large_subsums {ι : Type*} [DecidableEq ι] (θ : ι → ℝ) (P : Finset ι)
    (B : ℝ) (k : ℕ) (hk : 0 < k) (hcard : 2 * k + 1 ≤ P.card)
    (hnn : ∀ i ∈ P, 0 ≤ θ i)
    (hlarge : ∀ T ⊆ P, T.card = k → B < ∑ i ∈ T, θ i) :
    2 * B + B / k < ∑ i ∈ P, θ i := by
  have hP : P.Nonempty := Finset.card_pos.mp (by omega)
  obtain ⟨a, ha, hmax⟩ := Finset.exists_max_image P θ hP
  have hcard' : 2 * k ≤ (P.erase a).card := by rw [Finset.card_erase_of_mem ha]; omega
  obtain ⟨T, hT, hkT⟩ := Finset.exists_subset_card_eq (show k ≤ (P.erase a).card by omega)
  obtain ⟨U, hU, hkU⟩ := Finset.exists_subset_card_eq (show k ≤ (P.erase a \ T).card by
    rw [Finset.card_sdiff_of_subset hT, hkT]; omega)
  have hTP := hT.trans (Finset.erase_subset a P)
  have hUP := hU.trans (Finset.sdiff_subset.trans (Finset.erase_subset a P))
  have hsumT := hlarge T hTP hkT
  have hsumU := hlarge U hUP hkU
  have hmaxSum : (∑ i ∈ T, θ i) ≤ (k : ℝ) * θ a := by
    simpa only [Finset.sum_const, hkT, nsmul_eq_mul] using
      (Finset.sum_le_sum (fun i hi => hmax i (hTP hi)) :
        (∑ i ∈ T, θ i) ≤ ∑ _ ∈ T, θ a)
  have hquot : B / k < θ a :=
    (div_lt_iff₀ (Nat.cast_pos.mpr hk)).mpr ((hsumT.trans_le hmaxSum).trans_eq (mul_comm _ _))
  have hd : Disjoint T U := ((Finset.disjoint_sdiff : Disjoint T (P.erase a \ T))).mono_right hU
  have haTU : a ∉ T ∪ U := by
    intro h
    rcases Finset.mem_union.mp h with h | h
    · exact (Finset.mem_erase.mp (hT h)).1 rfl
    · exact (Finset.mem_erase.mp (Finset.mem_sdiff.mp (hU h)).1).1 rfl
  have hsub : insert a (T ∪ U) ⊆ P :=
    Finset.insert_subset_iff.mpr ⟨ha, Finset.union_subset hTP hUP⟩
  have htotal := Finset.sum_le_sum_of_subset_of_nonneg hsub (fun i hi _ => hnn i hi)
  rw [Finset.sum_insert haTU, Finset.sum_union hd] at htotal
  linarith
/-- Bound the total mass of the grouped coordinates and attached small factors from the no-middle-subset condition. -/
private theorem sum_add_lt_mul_of_pair_groups {ι : Type*} [DecidableEq ι] (θ : ι → ℝ)
    {A smallSum : ℝ} (P : Finset ι) (groups : ℕ) (hgroups : 0 < groups)
    (hcard : P.card ≤ 2 * groups)
    (hsmall : ∀ T ⊆ P, T.card ≤ 2 → (∑ i ∈ T, θ i) < A)
    (hattach : ∀ T ⊆ P, (∑ i ∈ T, θ i) < A → (∑ i ∈ T, θ i) + smallSum < A) :
    (∑ i ∈ P, θ i) + smallSum < (groups : ℝ) * A := by
  induction groups generalizing P with
  | zero => omega
  | succ r ih =>
    by_cases hr : r = 0
    · subst r
      simpa using hattach P (Finset.Subset.refl _) (hsmall P (Finset.Subset.refl _) (by omega))
    obtain ⟨T, hT, hTcard⟩ := Finset.exists_subset_card_eq (Nat.min_le_right 2 P.card)
    let R := P \ T
    have hRP : R ⊆ P := Finset.sdiff_subset
    have hRcard : R.card = P.card - T.card := Finset.card_sdiff_of_subset hT
    have hRle : R.card ≤ 2 * r := by omega
    have hR := ih R (Nat.pos_of_ne_zero hr) hRle
      (fun U hU => hsmall U (hU.trans hRP)) (fun U hU => hattach U (hU.trans hRP))
    have hTsum := hsmall T hT (hTcard.le.trans (Nat.min_le_left _ _))
    have hsplit : (∑ i ∈ R, θ i) + (∑ i ∈ T, θ i) = ∑ i ∈ P, θ i := Finset.sum_sdiff hT
    rw [Nat.cast_succ]
    linarith

/-- Exponent classification in (DLV-E4), with room for the dyadic endpoint errors. -/
theorem fourFreeFactorClassification (s : Savings) :
    ∃ η : ℝ, 0 < η ∧ ∀ (n : ℕ) (θ : Fin n → ℝ) (free : Finset (Fin n)) (deficit : ℝ),
      n ≤ 16 → free.card ≤ 8 → 0 ≤ deficit → deficit ≤ s.delta + s.sigma →
      |(∑ i, θ i) - (1 - deficit)| ≤ η →
      (∀ i, 0 ≤ θ i ∧ θ i ≤ s.largeFreeExponent + η) →
      (∀ i ∉ free, θ i ≤ 1 / 8 + η) → ¬ HasMiddleSubproduct s deficit θ →
      ∃ J : Finset (Fin n), J ⊆ free ∧ J.card = 4 ∧
        (∀ i ∈ J, s.lowerPrimeExponent < θ i ∧ θ i ≤ s.upperPrimeExponent) ∧
        (∀ i ∉ J, θ i ≤ s.lowerPrimeExponent) ∧
        (∑ i ∈ Finset.univ \ J, θ i) < s.cofactorExponent := by
  classical
  let η := s.sigma / 16
  refine ⟨η, div_pos s.sigma_pos (by norm_num), ?_⟩
  intro n θ free d _ _ hd hd' hsum hθ hshort hno
  let A := s.lowerBoxExponent d
  let B := s.upperBoxExponent
  let D := B - A
  let K := s.largeFreeExponent + η
  have hδ := s.delta_pos
  have hδ' := s.delta_lt
  have hσ := s.sigma_pos
  have hσ' := s.sigma_small
  have hbudget := s.sigma_gap
  have hK₀ : 0 ≤ K := by dsimp [K, η, Savings.largeFreeExponent]; linarith
  have hA₀ : 0 < A := by dsimp [A, Savings.lowerBoxExponent]; linarith
  have hA₂K : A + 2 * K < 1 - d - η := by
    dsimp [A, K, η, Savings.lowerBoxExponent, Savings.largeFreeExponent]
    linarith
  have h3A : 3 * A < 1 - d - η := by dsimp [A, η, Savings.lowerBoxExponent]; linarith
  have hKB : K < B := by
    dsimp [K, B, η, Savings.largeFreeExponent, Savings.upperBoxExponent]
    linarith
  have h3D : A < 3 * D := by dsimp [D, A, B, Savings.lowerBoxExponent, Savings.upperBoxExponent]; linarith
  have h2D : 2 * (A - D) < B := by
    dsimp [D, A, B, Savings.lowerBoxExponent, Savings.upperBoxExponent]
    linarith
  have h5B : 1 + η < 2 * B + B / 2 := by dsimp [B, η, Savings.upperBoxExponent]; linarith
  have h7B : 1 + η < 2 * B + B / 3 := by dsimp [B, η, Savings.upperBoxExponent]; linarith
  have hAB : A < B := by linarith [show D = B - A from rfl]
  have h5B4K : 1 + η < 5 * B - 4 * K := by
    dsimp [B, K, η, Savings.upperBoxExponent, Savings.largeFreeExponent]
    linarith
  have h3BK : 1 + η < 3 * B - K := by
    dsimp [B, K, η, Savings.upperBoxExponent, Savings.largeFreeExponent]
    linarith
  have hgap (J : Finset (Fin n)) : (∑ i ∈ J, θ i) < A ∨ B < ∑ i ∈ J, θ i := by
    by_contra! h
    exact hno ⟨J, h⟩
  have hsingle (i : Fin n) : θ i < A := by
    have h := hgap {i}
    rw [Finset.sum_singleton] at h
    exact h.resolve_right (by linarith [(hθ i).2])
  have hlo : 1 - d - η ≤ ∑ i, θ i := by linarith [(abs_le.mp hsum).1]
  have hhi : (∑ i, θ i) ≤ 1 + η := by linarith [(abs_le.mp hsum).2]
  let S := Finset.univ.filter (fun i => θ i ≤ D)
  let P := Finset.univ \ S
  have hS (i : Fin n) (hi : i ∈ S) : θ i ≤ B - A := (Finset.mem_filter.mp hi).2
  have hP (i : Fin n) (hi : i ∈ P) : D < θ i := by
    exact lt_of_not_ge (fun h => (Finset.mem_sdiff.mp hi).2 (Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩))
  have hpS : Disjoint S P := Finset.disjoint_sdiff
  have hpartition : (∑ i ∈ P, θ i) + (∑ i ∈ S, θ i) = ∑ i, θ i :=
    Finset.sum_sdiff (Finset.subset_univ S)
  have hSsmall : (∑ i ∈ S, θ i) < A := by
    simpa using sum_union_lt_of_small θ hgap ∅ S (by simpa using hA₀) hS (by simp)
  have hext (T : Finset (Fin n)) (hT : T ⊆ P) (ht : (∑ i ∈ T, θ i) < A) :
      (∑ i ∈ T, θ i) + (∑ i ∈ S, θ i) < A := by
    have hdS : Disjoint T S := hpS.symm.mono_left hT
    simpa only [Finset.sum_union hdS] using sum_union_lt_of_small θ hgap T S ht hS hdS
  have hpTotal : (∑ i ∈ P, θ i) ≤ 1 + η :=
    (Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ P) (fun i _ _ => (hθ i).1)).trans hhi
  have hPne : P.Nonempty := by
    by_contra h
    rw [Finset.not_nonempty_iff_eq_empty.mp h, Finset.sum_empty, zero_add] at hpartition
    linarith
  have hpairs (i : Fin n) (hi : i ∈ P) (j : Fin n) (hj : j ∈ P) (hij : i ≠ j) :
      B < θ i + θ j := by
    have hp := hgap {i, j}
    rw [Finset.sum_pair hij] at hp
    refine hp.resolve_left fun hlow => ?_
    obtain ⟨a, ha, hmin⟩ := Finset.exists_min_image P θ hPne
    have hHalf : θ a < A / 2 := by linarith [hmin i hi, hmin j hj]
    let L := P.filter (fun k => θ a + θ k < A)
    let H := P \ L
    have hLP : L ⊆ P := Finset.filter_subset _ _
    have hHP : H ⊆ P := Finset.sdiff_subset
    have haL : a ∈ L := Finset.mem_filter.mpr ⟨ha, by linarith⟩
    have hL₂ : 2 ≤ L.card := Finset.one_lt_card_iff.mpr
      ⟨i, j, Finset.mem_filter.mpr ⟨hi, by linarith [hmin j hj]⟩,
        Finset.mem_filter.mpr ⟨hj, by linarith [hmin i hi]⟩, hij⟩
    have hnear (k : Fin n) (hk : k ∈ L) : θ k < A - D := by
      linarith [(Finset.mem_filter.mp hk).2, hP a ha]
    have hfar (k : Fin n) (hk : k ∈ H) : B - θ a < θ k := by
      obtain ⟨hkP, hkL⟩ := Finset.mem_sdiff.mp hk
      have hak : a ≠ k := fun h => hkL (h ▸ haL)
      have hh := hgap {a, k}
      rw [Finset.sum_pair hak] at hh
      have high := hh.resolve_left (fun h => hkL (Finset.mem_filter.mpr ⟨hkP, h⟩))
      linarith
    have hpairLow (u : Fin n) (hu : u ∈ L) (v : Fin n) (hv : v ∈ L) (huv : u ≠ v) :
        θ u + θ v < A := by
      have h := hgap {u, v}
      rw [Finset.sum_pair huv] at h
      exact h.resolve_right (by linarith [hnear u hu, hnear v hv])
    have htriple (T : Finset (Fin n)) (hT : T ⊆ L) (hcard : T.card = 3) :
        B < ∑ i ∈ T, θ i := by
      have ht : 3 * D ≤ ∑ i ∈ T, θ i := by
        simpa only [Finset.sum_const, hcard, nsmul_eq_mul, Nat.cast_ofNat] using
          (Finset.sum_le_sum (fun k hk => (hP k (hLP (hT hk))).le) :
            (∑ _ ∈ T, D) ≤ ∑ k ∈ T, θ k)
      exact (hgap T).resolve_left (by linarith)
    have hL₆ : L.card ≤ 6 := by
      by_contra! h
      have ht := sum_gt_of_large_subsums θ L B 3 (by decide) (by omega)
        (fun k _ => (hθ k).1) htriple
      have hsum := Finset.sum_le_sum_of_subset_of_nonneg hLP (fun k _ _ => (hθ k).1)
      norm_num at ht
      linarith
    have hsmallT (T : Finset (Fin n)) (hT : T ⊆ L) (ht : T.card ≤ 2) :
        (∑ i ∈ T, θ i) < A := by
      rcases lt_trichotomy T.card 1 with h | h | h
      · have he : T.card = 0 := by omega
        rw [Finset.card_eq_zero.mp he, Finset.sum_empty]
        exact hA₀
      · obtain ⟨u, rfl⟩ := Finset.card_eq_one.mp h
        simpa using hsingle u
      · obtain ⟨u, v, huv, rfl⟩ := Finset.card_eq_two.mp (by omega : T.card = 2)
        rw [Finset.sum_pair huv]
        exact hpairLow u (hT (by simp)) v (hT (by simp)) huv
    have hselected (high low : ℕ) (hhigh : high ≤ H.card) (hlow' : low ≤ L.card) :
        (high : ℝ) * (B - θ a) + (low : ℝ) * θ a ≤ ∑ k ∈ P, θ k := by
      obtain ⟨U, hU, hUcard⟩ := Finset.exists_subset_card_eq hhigh
      obtain ⟨V, hV, hVcard⟩ := Finset.exists_subset_card_eq hlow'
      have hdUV : Disjoint U V :=
        (show Disjoint L (P \ L) from Finset.disjoint_sdiff).symm.mono hU hV
      have htop : (high : ℝ) * (B - θ a) ≤ ∑ k ∈ U, θ k := by
        simpa only [Finset.sum_const, hUcard, nsmul_eq_mul] using
          (Finset.sum_le_sum (fun k hk => (hfar k (hU hk)).le) :
            (∑ _ ∈ U, (B - θ a)) ≤ ∑ k ∈ U, θ k)
      have hbottom : (low : ℝ) * θ a ≤ ∑ k ∈ V, θ k := by
        simpa only [Finset.sum_const, hVcard, nsmul_eq_mul] using
          (Finset.sum_le_sum (fun k hk => hmin k (hLP (hV hk))) :
            (∑ _ ∈ V, θ a) ≤ ∑ k ∈ V, θ k)
      have hsub := Finset.union_subset (hU.trans hHP) (hV.trans hLP)
      have htotal := Finset.sum_le_sum_of_subset_of_nonneg hsub (fun k _ _ => (hθ k).1)
      rw [Finset.sum_union hdUV] at htotal
      linarith
    by_cases hmany : 3 ≤ H.card
    · have hbnd := hselected 3 2 hmany hL₂
      norm_num at hbnd
      linarith
    have hH₂ : H.card ≤ 2 := by omega
    by_cases hgroups : L.card ≤ 2 * (3 - H.card)
    · have hLsum := sum_add_lt_mul_of_pair_groups θ L (3 - H.card) (by omega) hgroups hsmallT
        (fun T hT ht => hext T (hT.trans hLP) ht)
      have hHsum : (∑ k ∈ H, θ k) ≤ (H.card : ℝ) * A := by
        simpa only [Finset.sum_const, nsmul_eq_mul] using
          (Finset.sum_le_sum (fun k _ => (hsingle k).le) :
            (∑ k ∈ H, θ k) ≤ ∑ _ ∈ H, A)
      have hsplit : (∑ k ∈ H, θ k) + (∑ k ∈ L, θ k) = ∑ k ∈ P, θ k := Finset.sum_sdiff hLP
      rw [Nat.cast_sub (by omega : H.card ≤ 3), Nat.cast_ofNat] at hLsum
      linarith
    have haLarge : B - K < θ a := by
      have hnonempty : H.Nonempty := Finset.card_pos.mp (by omega)
      obtain ⟨k, hk⟩ := hnonempty
      linarith [hfar k hk, (hθ k).2]
    by_cases hHone : H.card = 1
    · have hbnd := hselected 1 5 (by omega) (by omega)
      norm_num at hbnd
      linarith
    · have hbnd := hselected 2 3 (by omega) (by omega)
      norm_num at hbnd
      linarith
  have hpair (T : Finset (Fin n)) (hT : T ⊆ P) (hcard : T.card = 2) :
      B < ∑ i ∈ T, θ i := by
    obtain ⟨i, j, hij, rfl⟩ := Finset.card_eq_two.mp hcard
    rw [Finset.sum_pair hij]
    exact hpairs i (hT (by simp)) j (hT (by simp)) hij
  have hp₄ : P.card ≤ 4 := by
    by_contra! h
    have ht := sum_gt_of_large_subsums θ P B 2 (by decide) (by omega)
      (fun i _ => (hθ i).1) hpair
    norm_num at ht
    linarith
  have hp₄' : 4 ≤ P.card := by
    by_contra! h
    obtain ⟨a, ha⟩ := hPne
    have hcard := Finset.card_erase_of_mem ha
    have ht : (∑ i ∈ P.erase a, θ i) ≤ 2 * K := by
      calc
        _ ≤ ∑ _ ∈ P.erase a, K := Finset.sum_le_sum (fun i _ => (hθ i).2)
        _ ≤ _ := by
          rw [Finset.sum_const, nsmul_eq_mul]
          exact mul_le_mul_of_nonneg_right (by exact_mod_cast (show (P.erase a).card ≤ 2 by omega)) hK₀
    have hsplit := Finset.sum_erase_add (s := P) (f := θ) ha
    have hh := hext {a} (Finset.singleton_subset_iff.mpr ha) (by simpa using hsingle a)
    simp only [Finset.sum_singleton] at hh
    linarith
  have hc : P.card = 4 := le_antisymm hp₄ hp₄'
  have hPlo (i : Fin n) (hi : i ∈ P) : s.lowerPrimeExponent < θ i := by
    obtain ⟨j, hj⟩ := Finset.card_pos.mp (by rw [Finset.card_erase_of_mem hi, hc]; decide)
    have hj' := Finset.mem_erase.mp hj
    have h := hpairs i hi j hj'.2 (Ne.symm hj'.1)
    dsimp [B, K, η, Savings.upperBoxExponent, Savings.largeFreeExponent] at h ⊢
    unfold Savings.lowerPrimeExponent
    have hKj := (hθ j).2
    dsimp [K, η, Savings.largeFreeExponent] at hKj
    linarith
  have hPfree : P ⊆ free := by
    intro i hi
    by_contra h
    have hlow := hPlo i hi
    have hhigh := hshort i h
    unfold Savings.lowerPrimeExponent at hlow
    dsimp [η] at hhigh
    linarith
  have hPS (i : Fin n) (hi : i ∈ P) : θ i + (∑ j ∈ S, θ j) < A := by
    simpa only [Finset.sum_singleton] using
      hext {i} (Finset.singleton_subset_iff.mpr hi) (by simpa using hsingle i)
  have hsumP : (∑ i ∈ P, θ i) ≤ 4 * (A - ∑ j ∈ S, θ j) := by
    simpa only [Finset.sum_const, hc, nsmul_eq_mul, Nat.cast_ofNat] using
      (Finset.sum_le_sum (fun i hi => le_of_lt (lt_sub_iff_add_lt.mpr (hPS i hi))) :
        (∑ i ∈ P, θ i) ≤ ∑ _ ∈ P, (A - ∑ j ∈ S, θ j))
  have hSsum : (∑ j ∈ S, θ j) < s.cofactorExponent := by
    unfold Savings.cofactorExponent
    dsimp [A, η, Savings.lowerBoxExponent] at hsumP hlo
    linarith
  have hcomp : Finset.univ \ P = S := by
    dsimp only [P]
    exact Finset.sdiff_sdiff_eq_self (Finset.subset_univ S)
  refine ⟨P, hPfree, hc, ?_, ?_, by rwa [hcomp]⟩
  · intro i hi
    refine ⟨hPlo i hi, (hθ i).2.trans ?_⟩
    dsimp [K, η, Savings.largeFreeExponent, Savings.upperPrimeExponent]
    linarith
  · intro i hi
    have hi' : i ∈ S := by rw [← hcomp]; exact Finset.mem_sdiff.mpr ⟨Finset.mem_univ _, hi⟩
    have h := Finset.single_le_sum (f := θ) (fun j _ => (hθ j).1) hi'
    unfold Savings.cofactorExponent at hSsum
    unfold Savings.lowerPrimeExponent
    linarith
/-- The integer n has a divisor between the cutoff z and its square root. -/
def middleDivisor (n : ℕ) (z : ℝ) : Prop :=
  ∃ d : ℕ, d ∣ n ∧ z ≤ (d : ℝ) ∧ d ^ 2 ≤ n

/-- The first prime-factor prefix to cross the threshold, retaining repeated factors. -/
def CrossesPrimePrefix (n : ℕ) (z : ℝ) (b p v : ℕ) : Prop :=
  1 ≤ b ∧ 1 ≤ v ∧ p.Prime ∧ b * p * v = n ∧ (b : ℝ) ≤ z ∧ z < (b * p : ℕ) ∧
    (∀ l : ℕ, l.Prime → l ∣ b → l ≤ p) ∧ (∀ l : ℕ, l.Prime → l ∣ v → p ≤ l)
/-- The ordered prime factorization has a unique first prefix crossing the cutoff. -/
theorem firstPrimePrefix_existsUnique (n : ℕ) (z : ℝ) (hz : 1 ≤ z) (hn : z < (n : ℝ)) :
    ∃! bpv : ℕ × ℕ × ℕ, CrossesPrimePrefix n z bpv.1 bpv.2.1 bpv.2.2 := by
  classical
  let ps := n.primeFactorsList
  let P (j : ℕ) := (ps.take j).prod
  have hn₀ : n ≠ 0 := by intro heq; simp [heq] at hn; linarith
  have hprime (p : ℕ) (hp : p ∈ ps) : p.Prime := Nat.prime_of_mem_primeFactorsList hp
  have hP : Monotone P := by
    apply monotone_nat_of_le_succ
    intro j
    by_cases hj : j < ps.length
    · have hp := hprime ps[j] (List.getElem_mem hj)
      unfold P
      rw [List.prod_take_succ _ _ hj]
      exact Nat.le_mul_of_pos_right _ hp.pos
    · simp only [P, List.take_of_length_le (by omega : ps.length ≤ j),
        List.take_of_length_le (by omega : ps.length ≤ j + 1), le_refl]
  have hlast : z < (P ps.length : ℝ) := by
    simpa [P, ps, Nat.prod_primeFactorsList hn₀] using hn
  let hex : ∃ j : ℕ, z < (P j : ℝ) := ⟨ps.length, hlast⟩
  let k := Nat.find hex
  have hkpos : 0 < k := by
    by_contra! hk
    have hk' : k = 0 := by omega
    have h := Nat.find_spec hex
    change z < (P k : ℝ) at h
    simp [hk', P] at h
    linarith
  have hklen : k ≤ ps.length := Nat.find_min' hex hlast
  let i := k - 1
  have hi : i < ps.length := by dsimp [i]; omega
  have hik : i + 1 = k := by dsimp [i]; omega
  let bs := ps.take i
  let p := ps[i]
  let vs := ps.drop (i + 1)
  have hsplit : bs ++ p :: vs = ps := by
    unfold bs p vs
    rw [← List.drop_eq_getElem_cons hi, List.take_append_drop]
  have hs : (bs ++ p :: vs).Pairwise (· ≤ ·) := hsplit ▸ (Nat.primeFactorsList_sorted n).pairwise
  have hp : p.Prime := hprime _ (List.getElem_mem hi)
  have hprod : bs.prod * p * vs.prod = n := by
    rw [mul_assoc, ← List.prod_cons, ← List.prod_append, hsplit]
    exact Nat.prod_primeFactorsList hn₀
  have hb : 1 ≤ bs.prod := by
    change 0 < bs.prod
    apply List.prod_pos
    exact fun l hl => (hprime l (List.mem_of_mem_take hl)).pos
  have hv : 1 ≤ vs.prod := by
    change 0 < vs.prod
    apply List.prod_pos
    exact fun l hl => (hprime l (List.mem_of_mem_drop hl)).pos
  have hbefore : (bs.prod : ℝ) ≤ z := le_of_not_gt (Nat.find_min hex (by dsimp [i]; omega : i < k))
  have hafter : z < (bs.prod * p : ℕ) := by
    have h := Nat.find_spec hex
    change z < (P k : ℝ) at h
    rw [← hik] at h
    unfold P at h
    rw [List.prod_take_succ _ _ hi] at h
    exact h
  refine ⟨(bs.prod, p, vs.prod), ⟨hb, hv, hp, hprod, hbefore, hafter, ?_, ?_⟩, ?_⟩
  · intro l hl hld
    have hlbs : l ∈ bs := by
      apply (Nat.mem_primeFactorsList_iff_dvd (by omega : bs.prod ≠ 0) hl).2 at hld
      exact (Nat.primeFactorsList_unique rfl (fun l h => hprime l (List.mem_of_mem_take h))).mem_iff.mpr hld
    exact (List.pairwise_append.mp hs).2.2 _ hlbs _ (by simp)
  · intro l hl hld
    have hlvs : l ∈ vs := by
      apply (Nat.mem_primeFactorsList_iff_dvd (by omega : vs.prod ≠ 0) hl).2 at hld
      exact (Nat.primeFactorsList_unique rfl (fun l h => hprime l (List.mem_of_mem_drop h))).mem_iff.mpr hld
    exact (List.pairwise_cons.mp (List.pairwise_append.mp hs).2.1).1 _ hlvs
  · rintro ⟨b', p', v'⟩ ⟨hb', hv', hp', hprod', hbefore', hafter', hleft, hright⟩
    dsimp only at hb' hv' hp' hprod' hbefore' hafter' hleft hright
    let bs' := b'.primeFactorsList
    let vs' := v'.primeFactorsList
    have hbprod : bs'.prod = b' := Nat.prod_primeFactorsList (by omega)
    have hvprod : vs'.prod = v' := Nat.prod_primeFactorsList (by omega)
    have hleft' (l : ℕ) (hl : l ∈ bs') : l ≤ p' :=
      hleft l (Nat.prime_of_mem_primeFactorsList hl) (Nat.dvd_of_mem_primeFactorsList hl)
    have hright' (l : ℕ) (hl : l ∈ vs') : p' ≤ l :=
      hright l (Nat.prime_of_mem_primeFactorsList hl) (Nat.dvd_of_mem_primeFactorsList hl)
    have hs' : (bs' ++ p' :: vs').Pairwise (· ≤ ·) := by
      apply List.pairwise_append.mpr
      refine ⟨(Nat.primeFactorsList_sorted b').pairwise, ?_, ?_⟩
      · exact List.pairwise_cons.mpr ⟨hright', (Nat.primeFactorsList_sorted v').pairwise⟩
      · intro l hl r hr
        rcases List.mem_cons.mp hr with rfl | hr'
        · exact hleft' l hl
        · exact (hleft' l hl).trans (hright' r hr')
    have hsplit' : bs' ++ p' :: vs' = ps := by
      apply List.Perm.eq_of_sortedLE hs'.sortedLE (Nat.primeFactorsList_sorted n)
      apply Nat.primeFactorsList_unique
      · simpa only [List.prod_append, List.prod_cons, hbprod, hvprod, ← mul_assoc] using hprod'
      · intro l hl
        rcases List.mem_append.mp hl with hl | hl
        · exact Nat.prime_of_mem_primeFactorsList hl
        · rcases List.mem_cons.mp hl with rfl | hl'
          · exact hp'
          · exact Nat.prime_of_mem_primeFactorsList hl'
    have hPbefore : P bs'.length = b' := by
      unfold P
      rw [← hsplit', List.take_left, hbprod]
    have hPafter : P (bs'.length + 1) = b' * p' := by
      unfold P
      rw [← hsplit', show bs' ++ p' :: vs' = (bs' ++ [p']) ++ vs' by simp]
      rw [← show (bs' ++ [p']).length = bs'.length + 1 by simp, List.take_left,
        List.prod_append, List.prod_singleton, hbprod]
    have hk' : k = bs'.length + 1 := by
      apply le_antisymm
      · exact Nat.find_min' hex (by rwa [hPafter])
      · by_contra! hlt
        have hmon : P k ≤ P bs'.length := hP (by omega)
        have h : z < (P k : ℝ) := Nat.find_spec hex
        have hle : (P k : ℝ) ≤ b' := by exact_mod_cast (hPbefore ▸ hmon)
        linarith
    have hbs : bs = bs' := by
      have hlen : i = bs'.length := by omega
      unfold bs
      rw [hlen, ← hsplit', List.take_left]
    have hpv : p :: vs = p' :: vs' := by
      rw [hbs] at hsplit
      exact List.append_cancel_left (hsplit.trans hsplit'.symm)
    -- The two lists after the same prefix give the crossing factor and the suffix.
    obtain ⟨hpp, hvv⟩ := List.cons.inj hpv
    simp [hpp, hbs, hvv, hbprod, hvprod]
/-- Without a middle divisor, n above z³ has a unique prime factor above √n with cofactor below z. -/
theorem noMiddleDivisor_largePrime (n : ℕ) (z : ℝ) (hz : 1 ≤ z) (hn : z ^ 3 < (n : ℝ))
    (h : ¬ middleDivisor n z) :
    ∃! p : ℕ, p.Prime ∧ p ∣ n ∧ n < p ^ 2 ∧ ((n / p : ℕ) : ℝ) < z := by
  have hz₀ : 0 ≤ z := by linarith
  have hz₃ : z ≤ z ^ 3 := by
    have hnneg : 0 ≤ (z - 1) * (z * (z + 1)) := mul_nonneg (sub_nonneg.mpr hz) (by positivity)
    nlinarith only [hnneg]
  have hn₀ : 0 < n := by
    have hn' : 0 < (n : ℝ) := (by positivity : 0 ≤ z ^ 3).trans_lt hn
    exact_mod_cast hn'
  obtain ⟨⟨b, p, v⟩, ⟨hb, hv, hp, hprod, hbZ, hbpZ, _, _⟩, _⟩ :=
    firstPrimePrefix_existsUnique n z hz (hz₃.trans_lt hn)
  dsimp only at hb hv hp hprod hbZ hbpZ
  have hbelow {d : ℕ} (hd : d ∣ n) (hsize : d ^ 2 ≤ n) : (d : ℝ) < z :=
    lt_of_not_ge (fun hz' => h ⟨d, hd, hz', hsize⟩)
  have hcross : n < (b * p) ^ 2 := by
    by_contra! hle
    exact (not_lt_of_ge hbpZ.le) (hbelow ⟨v, hprod.symm⟩ hle)
  have hvs : v ≤ b * p := by
    by_contra! hlt
    have hp' : 0 < b * p := Nat.mul_pos hb hp.pos
    have hle := Nat.mul_le_mul_left (b * p) hlt.le
    rw [← pow_two, hprod] at hle
    exact (not_lt_of_ge hle) hcross
  have hvZ : (v : ℝ) < z := by
    apply hbelow (hprod ▸ dvd_mul_left v (b * p))
    rw [pow_two, ← hprod]
    exact Nat.mul_le_mul_right v hvs
  have hpZ : z < (p : ℝ) := by
    by_contra! hle
    have hnle : (n : ℝ) ≤ z ^ 3 := by
      have hh : (b : ℝ) * p * v = n := by exact_mod_cast hprod
      rw [← hh, pow_succ, pow_two]
      exact mul_le_mul (mul_le_mul hbZ hle (Nat.cast_nonneg _) hz₀) hvZ.le (Nat.cast_nonneg _)
        (mul_nonneg hz₀ hz₀)
    exact (not_lt_of_ge hnle) hn
  have hpd : p ∣ n := by
    refine ⟨b * v, ?_⟩
    rw [← hprod]
    ac_rfl
  have hps : n < p ^ 2 := by
    by_contra! hle
    exact (not_lt_of_ge hpZ.le) (hbelow hpd hle)
  have hcp : ((n / p : ℕ) : ℝ) < z := by
    apply hbelow (Nat.div_dvd_of_dvd hpd)
    have hd := Nat.div_mul_cancel hpd
    have hc : n / p ≤ p := by
      by_contra! hlt
      have hle := Nat.mul_le_mul_right p hlt.le
      rw [← pow_two, hd] at hle
      exact (not_lt_of_ge hle) hps
    calc
      (n / p) ^ 2 ≤ (n / p) * p := by rw [pow_two]; exact Nat.mul_le_mul_left _ hc
      _ = n := hd
  refine ⟨p, ⟨hp, hpd, hps, hcp⟩, ?_⟩
  intro p' hp'
  by_contra hne
  have hd : p' * p ∣ n := (Nat.coprime_primes hp'.1 hp).2 hne |>.mul_dvd_of_dvd_of_dvd hp'.2.1 hpd
  have hle := Nat.le_of_dvd hn₀ hd
  rcases le_total p' p with hlt | hlt
  · exact (not_lt_of_ge ((Nat.mul_le_mul_left p' hlt).trans hle)) (by simpa [pow_two] using hp'.2.2.1)
  · rw [mul_comm] at hle
    exact (not_lt_of_ge ((Nat.mul_le_mul_left p hlt).trans hle)) (by simpa [pow_two] using hps)
/-- Exponent threshold for splitting one coordinate to expose a middle-scale subproduct. -/
def splitThresholdExponent (s : Savings) (θ : ℝ) : ℝ :=
  s.delta + (θ - 1 / 4) / 3 + 2 * s.sigma
/-- Replace one exponent by two summands and include the cofactor exponent. -/
def splitExponents (θ : Fin 4 → ℝ) (i : Fin 4) (u c : ℝ) : Fin 4 ⊕ Bool → ℝ
  | .inl j => if j = i then θ j - u else θ j
  | .inr false => c
  | .inr true => u
/-- A split satisfying the threshold conditions yields a subset in the middle bilinear scale. -/
theorem splitFactor_hitsMiddleScale (s : Savings) (deficit c u : ℝ)
    (θ : Fin 4 → ℝ) (i : Fin 4)
    (hDeficit : 0 ≤ deficit ∧ deficit ≤ s.delta + s.sigma)
    (hCofactor : 0 ≤ c ∧ c ≤ s.cofactorExponent)
    (hScales : ∀ j, s.lowerPrimeExponent ≤ θ j ∧ θ j ≤ s.upperPrimeExponent)
    (hTotal : c + (∑ j, θ j) = 1 - deficit)
    (hPairs : ∀ j k : Fin 4, j ≠ k → s.upperBoxExponent < θ j + θ k)
    (hSplit : splitThresholdExponent s (θ i) ≤ u ∧ u ≤ θ i / 2) :
    HasMiddleSubproduct s deficit (splitExponents θ i u c) := by
  classical
  by_contra hm
  let A := s.lowerBoxExponent deficit
  let B := s.upperBoxExponent
  let R := (Finset.univ : Finset (Fin 4)).erase i
  let H := R.filter (fun j => B < θ j + u)
  have hR : R.card = 3 := by simp [R]
  have htotal : c + θ i + ∑ j ∈ R, θ j = 1 - deficit := by
    have h := Finset.sum_erase_add (Finset.univ : Finset (Fin 4)) θ (Finset.mem_univ i)
    change (∑ j ∈ R, θ j) + θ i = ∑ j, θ j at h
    linarith
  have hjump (S : Finset (Fin 4 ⊕ Bool)) :
      (∑ j ∈ S, splitExponents θ i u c j) < A ∨ B < (∑ j ∈ S, splitExponents θ i u c j) := by
    by_contra! h
    exact hm ⟨S, h.1, h.2⟩
  have htwo (j : Fin 4) (hj : j ∈ R) : θ j + u < A ∨ B < θ j + u := by
    have hji := (Finset.mem_erase.mp hj).1
    simpa [splitExponents, hji] using hjump ({Sum.inl j, Sum.inr true} : Finset (Fin 4 ⊕ Bool))
  have hthree (j : Fin 4) (hj : j ∈ R) : θ j + u + c < A ∨ B < θ j + u + c := by
    have hji := (Finset.mem_erase.mp hj).1
    convert hjump ({Sum.inl j, Sum.inr true, Sum.inr false} : Finset (Fin 4 ⊕ Bool)) using 1 <;>
      simp [splitExponents, hji, add_assoc]
  have hσ := s.sigma_pos
  have hδ := s.delta_pos
  have hδ' := s.delta_lt
  have hbudget := s.sigma_gap
  have hsep : c ≤ B - A := by
    have hc := hCofactor.2
    unfold Savings.cofactorExponent at hc
    dsimp [A, B, Savings.lowerBoxExponent, Savings.upperBoxExponent]
    linarith [hDeficit.1]
  have hhi : 1 < 2 * B + s.lowerPrimeExponent := by
    dsimp [B, Savings.upperBoxExponent, Savings.lowerPrimeExponent]
    linarith
  have hlo : 2 * (A - B + s.upperPrimeExponent) < B := by
    dsimp [A, B, Savings.lowerBoxExponent, Savings.upperBoxExponent, Savings.upperPrimeExponent]
    linarith [hDeficit.1]
  by_cases hmany : 1 < H.card
  · obtain ⟨j, k, hj, hk, hjk⟩ := Finset.one_lt_card_iff.mp hmany
    obtain ⟨hjR, hjhi⟩ := Finset.mem_filter.mp hj
    obtain ⟨hkR, hkhi⟩ := Finset.mem_filter.mp hk
    have hkerase : k ∈ R.erase j := Finset.mem_erase.mpr ⟨hjk.symm, hkR⟩
    let L := (R.erase j).erase k
    have hL : L.card = 1 := by simp [L, Finset.card_erase_of_mem hkerase, Finset.card_erase_of_mem hjR, hR]
    have hsum : (∑ l ∈ L, θ l) + θ j + θ k = ∑ l ∈ R, θ l := by
      have hj' := Finset.sum_erase_add R θ hjR
      have hk' := Finset.sum_erase_add (R.erase j) θ hkerase
      change (∑ l ∈ L, θ l) + θ k = ∑ l ∈ R.erase j, θ l at hk'
      linarith
    have hrest : s.lowerPrimeExponent ≤ ∑ l ∈ L, θ l := by
      have h := Finset.sum_le_sum (s := L) (fun l _ => (hScales l).1)
      simpa [hL, nsmul_eq_mul] using h
    linarith [hSplit.2, hCofactor.1, hDeficit.1]
  · by_cases hsome : H.Nonempty
    · obtain ⟨j, hj⟩ := hsome
      obtain ⟨hjR, hjhi⟩ := Finset.mem_filter.mp hj
      have hL : (R.erase j).card = 2 := by simp [Finset.card_erase_of_mem hjR, hR]
      obtain ⟨k, l, hk, hl, hkl⟩ := Finset.one_lt_card_iff.mp (show 1 < (R.erase j).card by omega)
      have hlow (a : Fin 4) (ha : a ∈ R.erase j) : θ a + u < A := by
        obtain ⟨haj, haR⟩ := Finset.mem_erase.mp ha
        refine (htwo a haR).resolve_right (fun hh => hmany ?_)
        exact Finset.one_lt_card_iff.mpr ⟨a, j, Finset.mem_filter.mpr ⟨haR, hh⟩, hj, haj⟩
      linarith [hPairs k l hkl, (hScales j).2, hlow k hk, hlow l hl]
    · have hlow (j : Fin 4) (hj : j ∈ R) : θ j ≤ A - u - c := by
        have hjlow := (htwo j hj).resolve_right (fun hh => hsome ⟨j, Finset.mem_filter.mpr ⟨hj, hh⟩⟩)
        have h := (hthree j hj).resolve_right (by linarith)
        linarith
      have hsum : (∑ j ∈ R, θ j) ≤ 3 * (A - u - c) := by
        simpa only [Finset.sum_const, hR, nsmul_eq_mul, Nat.cast_ofNat] using Finset.sum_le_sum (s := R) hlow
      have hs := hSplit.1
      unfold splitThresholdExponent at hs
      dsimp [A, Savings.lowerBoxExponent] at hsum
      linarith [hDeficit.1, hCofactor.1]

/- Archived historical estimate. /-- The error form accompanying the explicit comparison polynomial (DLV-E10). -/
theorem quarticIntegerApproximation (s : Savings) :
    ∃ η ρ : ℝ, 0 < η ∧ 0 < ρ ∧ ∀ C₁ : ℝ, 0 < C₁ →
      ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧
        ∀ (x : Scale) (samples : FareySamples x s), X₀ ≤ x.X →
          x.sampleDenominatorCutoff samples.layer ≤ (samples.card : ℝ) → FoldedSampleBound samples η C₁ →
          samples.errorSum (smoothedMangoldt x) (quarticIntegerSum x s) ≤
            C * samples.card * x.sampleHeight samples.layer * x.X ^ (-ρ) := by
  sorry -/

/- Archived historical estimate. theorem quarticPrimeReplacement (s : Savings) :
    ∃ η ρ : ℝ, 0 < η ∧ 0 < ρ ∧ ∀ C₁ : ℝ, 0 < C₁ →
      ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧
        ∀ (x : Scale) (samples : FareySamples x s), X₀ ≤ x.X →
          x.sampleDenominatorCutoff samples.layer ≤ (samples.card : ℝ) → FoldedSampleBound samples η C₁ →
          samples.errorSum (quarticIntegerSum x s) (quarticPrimeSum x s) ≤
            C * samples.card * x.sampleHeight samples.layer * x.X ^ (-ρ) := by
  sorry -/

/- Archived historical estimate. /-- (DLV-E10). The reference uses four ordered prime coordinates with the same smooth weight. -/
theorem quarticPrimeApproximation (s : Savings) :
    ∃ η ρ : ℝ, 0 < η ∧ 0 < ρ ∧ ∀ C₁ : ℝ, 0 < C₁ →
      ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧
        ∀ (x : Scale) (samples : FareySamples x s), X₀ ≤ x.X →
          x.sampleDenominatorCutoff samples.layer ≤ (samples.card : ℝ) → FoldedSampleBound samples η C₁ →
          samples.errorSum (smoothedMangoldt x) (quarticPrimeSum x s) ≤
            C * samples.card * x.sampleHeight samples.layer * x.X ^ (-ρ) := by
  obtain ⟨η₁, ρ₁, hη₁, hρ₁, hinteger⟩ := quarticIntegerApproximation s
  obtain ⟨η₂, ρ₂, hη₂, hρ₂, hprime⟩ := quarticPrimeReplacement s
  refine ⟨min η₁ η₂, min ρ₁ ρ₂, lt_min hη₁ hη₂, lt_min hρ₁ hρ₂, ?_⟩
  intro C₁ hC₁
  obtain ⟨A, X₁, hA, hX₁, hI⟩ := hinteger C₁ hC₁
  obtain ⟨B, X₂, hB, hX₂, hP⟩ := hprime C₁ hC₁
  refine ⟨A + B, max X₁ X₂, by positivity, hX₁.trans (le_max_left _ _), ?_⟩
  intro x samples hX hcard hfold
  have hx : 1 ≤ x.X := by linarith [x.two_le]
  have hfold_mono {η : ℝ} (hη : min η₁ η₂ ≤ η) : FoldedSampleBound samples η C₁ := by
    intro d radius hd hdx hradius hradius'
    refine (hfold d radius hd hdx hradius hradius').trans ?_
    gcongr
  have hrpow {ρ : ℝ} (hρ : min ρ₁ ρ₂ ≤ ρ) : x.X ^ (-ρ) ≤ x.X ^ (-min ρ₁ ρ₂) :=
    Real.rpow_le_rpow_of_exponent_le hx (neg_le_neg hρ)
  calc
    samples.errorSum (smoothedMangoldt x) (quarticPrimeSum x s) ≤
        samples.errorSum (smoothedMangoldt x) (quarticIntegerSum x s) +
          samples.errorSum (quarticIntegerSum x s) (quarticPrimeSum x s) := by
      unfold FareySamples.errorSum
      rw [← Finset.sum_add_distrib]
      refine Finset.sum_le_sum (fun q _ => ?_)
      simpa only [dist_eq_norm] using dist_triangle (smoothedMangoldt x (samples.point q))
        (quarticIntegerSum x s (samples.point q)) (quarticPrimeSum x s (samples.point q))
    _ ≤ A * samples.card * x.sampleHeight samples.layer * x.X ^ (-ρ₁) +
          B * samples.card * x.sampleHeight samples.layer * x.X ^ (-ρ₂) :=
      add_le_add (hI _ _ ((le_max_left _ _).trans hX) hcard (hfold_mono (min_le_left _ _)))
        (hP _ _ ((le_max_right _ _).trans hX) hcard (hfold_mono (min_le_right _ _)))
    _ ≤ A * samples.card * x.sampleHeight samples.layer * x.X ^ (-min ρ₁ ρ₂) +
          B * samples.card * x.sampleHeight samples.layer * x.X ^ (-min ρ₁ ρ₂) := by
      apply add_le_add <;> apply mul_le_mul_of_nonneg_left
      · exact hrpow (min_le_left _ _)
      · unfold Scale.sampleHeight; positivity
      · exact hrpow (min_le_right _ _)
      · unfold Scale.sampleHeight; positivity
    _ = _ := by ring -/

end LeanGoldbach
