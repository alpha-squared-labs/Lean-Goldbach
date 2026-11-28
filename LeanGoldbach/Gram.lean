/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.Sampling
import LeanGoldbach.LatticeCounting

/-! The double sum and the lattice estimates in the height-dependent bound (DLV-E9). -/

noncomputable section

open Finset MeasureTheory
open scoped ArithmeticFunction.Moebius BigOperators ComplexConjugate ContDiff

namespace LeanGoldbach
/-- Dyadic short and long factor scales, both at least one. -/
structure BilinearBox where
  M : ℝ
  P : ℝ
  one_le_M : 1 ≤ M
  one_le_P : 1 ≤ P

namespace BilinearBox
/-- Natural indices in the short dyadic interval [M,2M). -/
def shortIndices (b : BilinearBox) : Finset ℕ := Ico ⌈b.M⌉₊ ⌈2 * b.M⌉₊
/-- Natural indices in the long dyadic interval [P,2P). -/
def longIndices (b : BilinearBox) : Finset ℕ := Ico ⌈b.P⌉₊ ⌈2 * b.P⌉₊
/-- Product MP setting the size of the bilinear box. -/
def productScale (b : BilinearBox) : ℝ := b.M * b.P
/-- Nonnegative logarithmic deficit of the product scale relative to X. -/
def deficit (b : BilinearBox) (x : Scale) : ℝ :=
  max 0 (Real.log (x.X / b.productScale) / Real.log x.X)
/-- Recover an upper bound for MP from its deficit, allowing the truncation logarithms. -/
theorem productScale_le_rpow (b : BilinearBox) (x : Scale) (hlog : 1 ≤ x.log)
    (hW : b.productScale ≤ x.X * x.log ^ 2) :
    b.productScale ≤ x.X ^ (1 - b.deficit x) * x.log ^ 2 := by
  have hX : 1 < x.X := by linarith [x.two_le]
  have hX₀ := zero_lt_one.trans hX
  have hW₀ : 0 < b.productScale := mul_pos (by linarith [b.one_le_M]) (by linarith [b.one_le_P])
  have hlogX := Real.log_pos hX
  by_cases hle : b.productScale ≤ x.X
  · have hratio : 1 ≤ x.X / b.productScale := (le_div_iff₀ hW₀).2 (by simpa)
    have hs : b.deficit x = Real.log (x.X / b.productScale) / Real.log x.X :=
      max_eq_right (div_nonneg (Real.log_nonneg hratio) hlogX.le)
    have heq : x.X ^ (1 - b.deficit x) = b.productScale := by
      apply (Real.log_injOn_pos (Real.rpow_pos_of_pos hX₀ _) hW₀)
      rw [Real.log_rpow hX₀, hs, Real.log_div hX₀.ne' hW₀.ne']
      field_simp [hlogX.ne']
      ring
    rw [heq]
    exact le_mul_of_one_le_right hW₀.le (one_le_pow₀ hlog)
  · have hratio : x.X / b.productScale ≤ 1 := (div_le_iff₀ hW₀).2 (by linarith)
    have hs : b.deficit x = 0 := max_eq_left (div_nonpos_of_nonpos_of_nonneg
      (Real.log_nonpos (div_pos hX₀ hW₀).le hratio) hlogX.le)
    simpa [hs] using hW
/-- A common uniform bound for both coefficient families on their respective index intervals. -/
def CoefficientsBounded (b : BilinearBox) (c w : ℕ → ℂ) (B : ℝ) : Prop :=
  (∀ m ∈ b.shortIndices, ‖c m‖ ≤ B) ∧ (∀ j ∈ b.longIndices, ‖w j‖ ≤ B)
/-- The short factor scale belongs to the bilinear window at this box's deficit. -/
def middleScale (b : BilinearBox) (x : Scale) (s : SamplingParameters) : Prop :=
  x.X ^ (s.lowerBoxExponent (b.deficit x)) ≤ b.M ∧ b.M ≤ x.X ^ s.upperBoxExponent
/-- Bilinear exponential sum restricted to a chosen set of short indices. -/
def sumOnShort (b : BilinearBox) (x : Scale) (short : Finset ℕ) (c w : ℕ → ℂ)
    (θ : Circle) : ℂ :=
  ∑ m ∈ short, ∑ j ∈ b.longIndices,
    c m * w j * (x.damping (m * j : ℕ) : ℂ) * frequency (m * j : ℕ) θ
/-- The full damped bilinear exponential sum of the box. -/
def exponentialSum (b : BilinearBox) (x : Scale) (c w : ℕ → ℂ) (θ : Circle) : ℂ :=
  b.sumOnShort x b.shortIndices c w θ

end BilinearBox
/-- Scale cutoff used to separate the short-variable gcd layers. -/
def gcdLayerCutoff (x : Scale) (s : SamplingParameters) : ℝ := x.X ^ (s.delta + s.sigma / 4)

set_option maxHeartbeats 560000 in
/-- Large-sieve estimate for a short variable restricted to multiples of one divisor. -/
theorem divisibleBilinear_squareSum_on_points {η z : ℝ} (hη : 0 < η) (hη₁ : η ≤ 1)
    (hz : 0 < z) (hz₁ : z ≤ 1 / 4) :
    ∃ C : ℝ, 0 < C ∧
      ∀ (x : Scale) {ι : Type} (I : Finset ι) (point : ι → Circle) (U : ℕ)
        (b : BilinearBox) (c w : ℕ → ℂ) (r : ℕ),
        0 < r → r ≤ x.D → x.log ^ 2 ≤ x.X ^ η → b.productScale ≤ x.X * x.log ^ 2 →
        b.CoefficientsBounded c w (x.X ^ η) →
        (∀ θ, arcMultiplicity I (fun i => r • point i) (z * (r : ℝ) ^ 2 / x.X) θ ≤ U) →
        (∑ i ∈ I, ‖b.sumOnShort x (b.shortIndices.filter (r ∣ ·)) c w (point i)‖ ^ 2) ≤
          C * (U : ℝ) * x.X ^ (2 + 10 * η) / (r : ℝ) ^ 2 := by
  classical
  obtain ⟨C, hC, hsampling⟩ := squareSampling
  obtain ⟨Cτ, hCτ, hτ⟩ := TauCeti.exists_pos_card_divisors_le_rpow hη
  let K := (4 * Cτ) ^ 2
  refine ⟨C * (z⁻¹ + 4) * (4 * K), by positivity, ?_⟩
  intro x ι I point U b c w r hr hrD hlog hW hcw hMult
  let W := b.productScale
  let H := ⌊4 * W / (r : ℝ)⌋₊
  let S := (b.shortIndices.filter (r ∣ ·)) ×ˢ b.longIndices
  let k (i : ℕ × ℕ) : ℤ := ((i.1 / r) * i.2 : ℕ)
  let a (i : ℕ × ℕ) : ℂ := c i.1 * w i.2 * (x.damping (i.1 * i.2 : ℕ) : ℂ)
  let f (n : ℤ) := ∑ i ∈ S.filter (fun i => k i = n), a i
  let J := Icc (-(H : ℤ)) (H : ℤ)
  let Jpos := Icc (1 : ℤ) (H : ℤ)
  let B := z * (r : ℝ) ^ 2 / x.X
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hX : 0 < x.X := zero_lt_one.trans_le hX₁
  have hr₀ : 0 < (r : ℝ) := Nat.cast_pos.mpr hr
  have hr₁ : (1 : ℝ) ≤ r := by exact_mod_cast hr
  have hr₂ : (r : ℝ) ^ 2 ≤ x.X :=
    (pow_le_pow_left₀ hr₀.le ((Nat.cast_le.mpr hrD).trans x.D_le_sqrt) 2).trans_eq (Real.sq_sqrt hX.le)
  have hW₀ : 0 < W := mul_pos (zero_lt_one.trans_le b.one_le_M) (zero_lt_one.trans_le b.one_le_P)
  have hH : (H : ℝ) ≤ 4 * W / (r : ℝ) := Nat.floor_le (by positivity)
  have hW' : W ≤ x.X ^ (1 + η) := by
    rw [Real.rpow_add hX, Real.rpow_one]
    exact hW.trans (mul_le_mul_of_nonneg_left hlog hX.le)
  have hS (i : ℕ × ℕ) (hi : i ∈ S) :
      i.1 ∈ b.shortIndices ∧ i.2 ∈ b.longIndices ∧ r ∣ i.1 ∧ 0 < i.1 / r ∧ 0 < i.2 ∧ k i ∈ Jpos := by
    obtain ⟨hi₁, hi₂⟩ := Finset.mem_product.mp hi
    obtain ⟨hi₁, hdvd⟩ := Finset.mem_filter.mp hi₁
    have hm := Finset.mem_Ico.mp hi₁
    have hj := Finset.mem_Ico.mp hi₂
    have hm₀ : 0 < i.1 := (Nat.ceil_pos.mpr (zero_lt_one.trans_le b.one_le_M)).trans_le hm.1
    have hj₀ : 0 < i.2 := (Nat.ceil_pos.mpr (zero_lt_one.trans_le b.one_le_P)).trans_le hj.1
    have hu : 0 < i.1 / r := Nat.div_pos (Nat.le_of_dvd hm₀ hdvd) hr
    have hcast : ((i.1 / r : ℕ) : ℝ) * (r : ℝ) = i.1 := by
      exact_mod_cast Nat.div_mul_cancel hdvd
    have hprod : ((i.1 / r : ℕ) : ℝ) * i.2 ≤ 4 * W / (r : ℝ) := by
      apply (le_div_iff₀ hr₀).mpr
      rw [mul_right_comm, hcast]
      calc
        _ ≤ (2 * b.M) * (2 * b.P) := mul_le_mul (Nat.lt_ceil.mp hm.2).le
          (Nat.lt_ceil.mp hj.2).le (Nat.cast_nonneg _)
          (mul_nonneg (by norm_num) (zero_le_one.trans b.one_le_M))
        _ = _ := by dsimp [W, BilinearBox.productScale]; ring
    have hH' : (i.1 / r) * i.2 ≤ H := Nat.le_floor (by simpa only [Nat.cast_mul] using hprod)
    have hprod₀ : 1 ≤ (i.1 / r) * i.2 := Nat.mul_pos hu hj₀
    exact ⟨hi₁, hi₂, hdvd, hu, hj₀, Finset.mem_Icc.mpr
      ⟨by change (1 : ℤ) ≤ (((i.1 / r) * i.2 : ℕ) : ℤ); exact_mod_cast hprod₀,
        by change (((i.1 / r) * i.2 : ℕ) : ℤ) ≤ (H : ℤ); exact_mod_cast hH'⟩⟩
  have hsub : Jpos ⊆ J := by
    intro n hn
    exact Finset.mem_Icc.mpr ⟨by linarith [(Finset.mem_Icc.mp hn).1], (Finset.mem_Icc.mp hn).2⟩
  have hpoly (θ : Circle) : (∑ i ∈ S, a i * frequency (k i) (r • θ)) =
      trigPolynomial H f (r • θ) := by
    have hfib := Finset.sum_fiberwise_of_maps_to
      (s := S) (t := J) (g := k) (fun i hi => hsub (hS i hi).2.2.2.2.2)
      (fun i => a i * frequency (k i) (r • θ))
    change _ = ∑ n ∈ J, f n * frequency n (r • θ)
    rw [← hfib]
    apply Finset.sum_congr rfl
    intro n _
    change _ = (∑ i ∈ S.filter (fun i => k i = n), a i) * frequency n (r • θ)
    rw [Finset.sum_mul]
    exact Finset.sum_congr rfl fun i hi => by rw [(Finset.mem_filter.mp hi).2]
  have hF (θ : Circle) :
      (∑ i ∈ S, a i * frequency (k i) (r • θ)) =
        b.sumOnShort x (b.shortIndices.filter (r ∣ ·)) c w θ := by
    unfold BilinearBox.sumOnShort
    simp only [S, Finset.sum_product]
    apply Finset.sum_congr rfl
    intro m hm
    apply Finset.sum_congr rfl
    intro j _
    have hdvd := (Finset.mem_filter.mp hm).2
    have heq : k (m, j) * (r : ℤ) = (m * j : ℕ) := by
      simp only [k, Nat.cast_mul]
      rw [mul_right_comm]
      exact_mod_cast congrArg (· * j) (Nat.div_mul_cancel hdvd)
    rw [frequency, fourier_apply, ← natCast_zsmul, ← mul_smul, heq]
    rfl
  have hnorm (n : ℤ) (hn : n ∈ Jpos) : ‖f n‖ ≤ 4 * Cτ * x.X ^ (4 * η) := by
    let F := S.filter (fun i => k i = n)
    have hn₀ : 0 < n := (Finset.mem_Icc.mp hn).1
    have hnN : 0 < n.toNat := by omega
    have hkn (i : ℕ × ℕ) (hi : i ∈ F) : (i.1 / r) * i.2 = n.toNat := by
      have h : (((i.1 / r) * i.2 : ℕ) : ℤ) = n := (Finset.mem_filter.mp hi).2
      simpa only [Int.toNat_natCast] using congrArg Int.toNat h
    have hcard : F.card ≤ n.toNat.divisors.card := by
      apply Finset.card_le_card_of_injOn (fun i => i.1 / r)
      · intro i hi
        exact Nat.mem_divisors.mpr ⟨⟨i.2, (hkn i hi).symm⟩, hnN.ne'⟩
      · intro i hi j hj heq
        change i.1 / r = j.1 / r at heq
        obtain ⟨_, _, hdi, hpi, _, _⟩ := hS i (Finset.mem_filter.mp hi).1
        obtain ⟨_, _, hdj, _, _, _⟩ := hS j (Finset.mem_filter.mp hj).1
        apply Prod.ext
        · exact (Nat.div_mul_cancel hdi).symm.trans ((congrArg (· * r) heq).trans (Nat.div_mul_cancel hdj))
        · exact Nat.mul_left_cancel hpi ((hkn i hi).trans (by rw [heq]; exact (hkn j hj).symm))
    have hnHi : (n.toNat : ℝ) ≤ H := by
      exact_mod_cast (by simpa only [Int.toNat_natCast] using Int.toNat_le_toNat ((Finset.mem_Icc.mp hn).2))
    have hnX : (n.toNat : ℝ) ≤ 4 * x.X ^ (2 : ℝ) := by
      calc
        _ ≤ 4 * W / (r : ℝ) := hnHi.trans hH
        _ ≤ 4 * W := div_le_self (by positivity) hr₁
        _ ≤ _ := by
          gcongr
          exact hW'.trans (Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith))
    have hcard' : (F.card : ℝ) ≤ 4 * Cτ * x.X ^ (2 * η) := by
      calc
        _ ≤ (n.toNat.divisors.card : ℝ) := Nat.cast_le.mpr hcard
        _ ≤ Cτ * (n.toNat : ℝ) ^ η := hτ _
        _ ≤ Cτ * (4 * x.X ^ (2 : ℝ)) ^ η := by gcongr
        _ = Cτ * (4 : ℝ) ^ η * x.X ^ (2 * η) := by rw [Real.mul_rpow (by norm_num) (by positivity),
          ← Real.rpow_mul hX.le, mul_assoc]
        _ ≤ _ := by
          have hfour : (4 : ℝ) ^ η ≤ 4 := by
            simpa only [Real.rpow_one] using Real.rpow_le_rpow_of_exponent_le (by norm_num : (1 : ℝ) ≤ 4) hη₁
          rw [mul_comm (4 : ℝ) Cτ]
          exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hfour hCτ.le) (Real.rpow_nonneg hX.le _)
    change ‖∑ i ∈ F, a i‖ ≤ _
    calc
      _ ≤ ∑ i ∈ F, ‖a i‖ := norm_sum_le _ _
      _ ≤ (F.card : ℝ) * (x.X ^ η * x.X ^ η) := by
        rw [← nsmul_eq_mul, ← Finset.sum_const]
        apply Finset.sum_le_sum
        intro i hi
        obtain ⟨hi₁, hi₂, _⟩ := hS i (Finset.mem_filter.mp hi).1
        have hDamp : x.damping (i.1 * i.2 : ℕ) ≤ 1 :=
          Real.exp_le_one_iff.mpr (div_nonpos_of_nonpos_of_nonneg
            (neg_nonpos.mpr (Nat.cast_nonneg _)) hX.le)
        change ‖c i.1 * w i.2 * (x.damping (i.1 * i.2 : ℕ) : ℂ)‖ ≤ _
        have hDamp₀ : 0 ≤ x.damping (i.1 * i.2 : ℕ) := Real.exp_nonneg _
        rw [norm_mul, norm_mul, Complex.norm_of_nonneg hDamp₀]
        exact (mul_le_of_le_one_right (by positivity) hDamp).trans
          (mul_le_mul (hcw.1 _ hi₁) (hcw.2 _ hi₂) (norm_nonneg _) (by positivity))
      _ ≤ (4 * Cτ * x.X ^ (2 * η)) * (x.X ^ η * x.X ^ η) := by gcongr
      _ = _ := by
        rw [mul_assoc (4 * Cτ), ← Real.rpow_add hX, ← Real.rpow_add hX]
        congr 2
        ring
  have henergy : squareIntegral (trigPolynomial H f) Set.univ ≤ (4 * K) * (x.X ^ (1 + 9 * η) / r) := by
    rw [squareIntegral_trigPolynomial]
    have hzero (n : ℤ) (hn : n ∈ J \ Jpos) : ‖f n‖ ^ 2 = 0 := by
      have hnot := (Finset.mem_sdiff.mp hn).2
      have hempty : S.filter (fun i => k i = n) = ∅ := Finset.eq_empty_iff_forall_notMem.mpr fun i hi =>
        hnot ((Finset.mem_filter.mp hi).2 ▸ (hS i (Finset.mem_filter.mp hi).1).2.2.2.2.2)
      simp [f, hempty]
    change (∑ n ∈ J, ‖f n‖ ^ 2) ≤ _
    rw [← Finset.sum_sdiff (f := fun n => ‖f n‖ ^ 2) hsub, Finset.sum_eq_zero hzero, zero_add]
    have hcard : Jpos.card = H := by simp [Jpos, Int.card_Icc]
    calc
      _ ≤ (H : ℝ) * (K * x.X ^ (8 * η)) := by
        rw [← hcard, ← nsmul_eq_mul, ← Finset.sum_const]
        apply Finset.sum_le_sum
        intro n hn
        have h := pow_le_pow_left₀ (norm_nonneg _) (hnorm n hn) 2
        rw [mul_pow, ← Real.rpow_mul_natCast hX.le] at h
        convert h using 1
        dsimp [K]
        congr 2
        ring
      _ ≤ (4 * x.X ^ (1 + η) / (r : ℝ)) * (K * x.X ^ (8 * η)) := by
        gcongr
        exact hH.trans (by gcongr)
      _ = _ := by
        rw [show 1 + 9 * η = (1 + η) + 8 * η by ring, Real.rpow_add hX (1 + η) (8 * η)]
        ring
  have hB : 0 < B := by positivity
  have hB' : B < 1 / 2 := by
    have hle : B ≤ z := (div_le_iff₀ hX).mpr (by gcongr)
    exact (hle.trans hz₁).trans_lt (by norm_num)
  have hband : B⁻¹ + H ≤ (z⁻¹ + 4) * (x.X ^ (1 + η) / r) := by
    have hB_inv : B⁻¹ = z⁻¹ * (x.X / (r : ℝ) ^ 2) := by
      dsimp [B]
      field_simp [hz.ne', hr₀.ne']
    have hXη : x.X ≤ x.X ^ (1 + η) := by
      simpa only [Real.rpow_one] using Real.rpow_le_rpow_of_exponent_le hX₁ (by linarith : 1 ≤ 1 + η)
    rw [hB_inv, add_mul]
    apply add_le_add
    · apply mul_le_mul_of_nonneg_left _ (inv_nonneg.mpr hz.le)
      have hden : (r : ℝ) ≤ (r : ℝ) ^ 2 := by
        simpa only [one_mul, pow_two] using mul_le_mul_of_nonneg_right hr₁ hr₀.le
      exact div_le_div₀ (Real.rpow_nonneg hX.le _) hXη hr₀ hden
    · rw [← mul_div_assoc]
      exact hH.trans (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hW' (by norm_num)) hr₀.le)
  have hpoint (q : ι) :
      b.sumOnShort x (b.shortIndices.filter (r ∣ ·)) c w (point q) =
        trigPolynomial H f (r • point q) :=
    (hF _).symm.trans (hpoly _)
  simp_rw [hpoint]
  calc
    _ ≤ C * U * (B⁻¹ + H) * squareIntegral (trigPolynomial H f) Set.univ :=
      hsampling I (fun q => r • point q) B U H f hB hB' hMult
    _ ≤ C * U * ((z⁻¹ + 4) * (x.X ^ (1 + η) / r)) *
        ((4 * K) * (x.X ^ (1 + 9 * η) / r)) := by
      gcongr
      · exact integral_nonneg (fun _ => sq_nonneg _)
    _ = _ := by
      rw [show 2 + 10 * η = (1 + η) + (1 + 9 * η) by ring, Real.rpow_add hX (1 + η) (1 + 9 * η)]
      ring
/-- Bound the inverse-square tail above G by 2/G. -/
private theorem inverseSquare_tail_le (G : ℝ) (hG : 1 ≤ G) (D : ℕ) :
    (∑ r ∈ (Icc 1 D).filter (fun r : ℕ => G < (r : ℝ)), (r : ℝ)⁻¹ ^ 2) ≤ 2 / G := by
  let n := ⌊G⌋₊
  have hn : 1 ≤ n := Nat.le_floor (by simpa using hG)
  have hset : (Icc 1 D).filter (fun r : ℕ => G < (r : ℝ)) = Ico (n + 1) (D + 1) := by
    ext r
    rw [Finset.mem_filter, Finset.mem_Icc, Finset.mem_Ico, ← Nat.floor_lt (by linarith : 0 ≤ G)]
    change (1 ≤ r ∧ r ≤ D) ∧ n < r ↔ n + 1 ≤ r ∧ r < D + 1
    omega
  rw [hset]
  by_cases hD : n ≤ D
  · let f (r : ℕ) : ℝ := ((r : ℝ) - 1)⁻¹
    have htel : (∑ r ∈ Ico (n + 1) (D + 1), (f r - f (r + 1))) = f (n + 1) - f (D + 1) := by
      rw [Finset.sum_Ico_eq_sub _ (Nat.succ_le_succ hD), Finset.sum_range_sub', Finset.sum_range_sub']
      ring
    calc
      _ ≤ ∑ r ∈ Ico (n + 1) (D + 1), (f r - f (r + 1)) := by
        apply Finset.sum_le_sum
        intro r hr
        have hu : (1 : ℝ) < r := by
          exact_mod_cast (show 1 < r by have := (Finset.mem_Ico.mp hr).1; omega)
        have hv : 0 < (r : ℝ) - 1 := sub_pos.mpr hu
        have hr₀ : 0 < (r : ℝ) := zero_lt_one.trans hu
        simp only [f, Nat.cast_add, Nat.cast_one, add_sub_cancel_right]
        field_simp [hv.ne', hr₀.ne']
        linarith
      _ ≤ (n : ℝ)⁻¹ := by
        rw [htel]
        simp only [f, Nat.cast_add, Nat.cast_one, add_sub_cancel_right]
        exact sub_le_self _ (inv_nonneg.mpr (Nat.cast_nonneg _))
      _ ≤ _ := by
        have hnR : (1 : ℝ) ≤ n := by exact_mod_cast hn
        have hG' : G ≤ 2 * (n : ℝ) := by
          linarith [Nat.lt_floor_add_one G]
        apply (le_div_iff₀ (by linarith : 0 < G)).mpr
        rw [inv_mul_eq_div]
        exact (div_le_iff₀ (zero_lt_one.trans_le hnR)).mpr hG'
  · rw [Finset.Ico_eq_empty (by omega), Finset.sum_empty]
    positivity
/-- Möbius transform of the indicator of divisors above the gcd cutoff. -/
private def gcdTailWeight (G : ℝ) (r : ℕ) : ℂ :=
  ∑ i ∈ r.divisorsAntidiagonal, (μ i.1 : ℂ) * (if G < (i.2 : ℝ) then 1 else 0)
/-- The divisor count bounds the norm of the transformed gcd-tail weight. -/
private theorem gcdTailWeight_norm_le (G : ℝ) (r : ℕ) :
    ‖gcdTailWeight G r‖ ≤ (r.divisors.card : ℝ) := by
  have hcard : r.divisorsAntidiagonal.card ≤ r.divisors.card := by
    apply Finset.card_le_card_of_injOn Prod.fst
    · exact fun _ hi => Nat.fst_mem_divisors_of_mem_antidiagonal hi
    · intro i hi j hj h
      change i.1 = j.1 at h
      have heq := (Nat.mem_divisorsAntidiagonal.mp hi).1.trans (Nat.mem_divisorsAntidiagonal.mp hj).1.symm
      rw [← h] at heq
      exact Prod.ext h (Nat.mul_left_cancel (Nat.pos_of_ne_zero (Nat.left_ne_zero_of_mem_divisorsAntidiagonal hi)) heq)
  unfold gcdTailWeight
  calc
    _ ≤ ∑ i ∈ r.divisorsAntidiagonal, ‖(μ i.1 : ℂ) * (if G < (i.2 : ℝ) then 1 else 0)‖ :=
      norm_sum_le _ _
    _ ≤ ∑ _ ∈ r.divisorsAntidiagonal, (1 : ℝ) := by
      apply Finset.sum_le_sum
      intro i _
      split_ifs
      · simpa only [mul_one, Complex.norm_intCast, Int.norm_eq_abs] using
          (by exact_mod_cast (ArithmeticFunction.abs_moebius_le_one (n := i.1)) : |(μ i.1 : ℝ)| ≤ 1)
      · simp
    _ ≤ _ := by simpa using (Nat.cast_le.mpr hcard : (r.divisorsAntidiagonal.card : ℝ) ≤ r.divisors.card)
/-- The transformed gcd-tail weight vanishes at integers up to the cutoff. -/
private theorem gcdTailWeight_eq_zero {G : ℝ} {r : ℕ} (hr : (r : ℝ) ≤ G) :
    gcdTailWeight G r = 0 := by
  apply Finset.sum_eq_zero
  intro i hi
  have h := Nat.snd_mem_divisors_of_mem_antidiagonal hi
  have hiR : (i.2 : ℝ) ≤ r := Nat.cast_le.mpr
    (Nat.le_of_dvd (Nat.pos_of_ne_zero (Nat.ne_zero_of_mem_divisors h)) (Nat.dvd_of_mem_divisors h))
  simp [not_lt_of_ge (hiR.trans hr)]

set_option maxHeartbeats 600000 in
/-- Möbius inversion pays the short coordinates whose gcd exceeds the cutoff. -/
theorem shortGcdTail_squareSum_on_points {η z : ℝ} (hη : 0 < η) (hη₁ : η ≤ 1)
    (hz : 0 < z) (hz₁ : z ≤ 1 / 4) :
    ∃ C : ℝ, 0 < C ∧
      ∀ (x : Scale) {ι : Type} (S : Finset ι) (point : ι → Circle) (denominator : ι → ℕ)
        (U : ℕ) (b : BilinearBox) (c w : ℕ → ℂ) (G : ℝ),
        1 ≤ G → (∀ i ∈ S, denominator i ∈ Icc 1 x.D) →
        x.log ^ 2 ≤ x.X ^ η → b.productScale ≤ x.X * x.log ^ 2 →
        b.CoefficientsBounded c w (x.X ^ η) →
        (∀ r ∈ Icc 1 x.D, G < (r : ℝ) → ∀ θ,
          arcMultiplicity (S.filter (fun i => r ∣ denominator i)) (fun i => r • point i)
            (z * (r : ℝ) ^ 2 / x.X) θ ≤ U) →
        (∑ i ∈ S,
          ‖b.sumOnShort x (b.shortIndices.filter (fun m => G < (m.gcd (denominator i) : ℝ)))
            c w (point i)‖ ^ 2) ≤ C * (U : ℝ) * x.X ^ (2 + 13 * η) / G := by
  classical
  obtain ⟨C, hC, hsample⟩ := divisibleBilinear_squareSum_on_points hη hη₁ hz hz₁
  obtain ⟨Cτ, hCτ, hτ⟩ := TauCeti.exists_pos_card_divisors_le_rpow hη
  refine ⟨2 * Cτ ^ 3 * C, by positivity, ?_⟩
  intro x ι S point denominator U b c w G hG hDen hLog hW hcw hMult
  let T (i : ι) := (denominator i).divisors.filter (fun r : ℕ => G < (r : ℝ))
  let I := (Icc 1 x.D).filter (fun r : ℕ => G < (r : ℝ))
  let F (r : ℕ) (i : ι) := b.sumOnShort x (b.shortIndices.filter (r ∣ ·)) c w (point i)
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hX : 0 < x.X := zero_lt_one.trans_le hX₁
  have hq (i : ι) (hi : i ∈ S) : 0 < denominator i ∧ denominator i ≤ x.D ∧ (denominator i : ℝ) ≤ x.X := by
    obtain ⟨hPos, hD⟩ := Finset.mem_Icc.mp (hDen i hi)
    exact ⟨hPos, hD, (Nat.cast_le.mpr hD).trans (x.D_le_sqrt.trans (Real.sqrt_le_self_iff.mpr (Or.inr hX₁)))⟩
  have hDiv (n : ℕ) (h : (n : ℝ) ≤ x.X) : (n.divisors.card : ℝ) ≤ Cτ * x.X ^ η :=
    (hτ n).trans (mul_le_mul_of_nonneg_left
      (Real.rpow_le_rpow (Nat.cast_nonneg _) h hη.le) hCτ.le)
  have hinv (n : ℕ) (hn : 0 < n) : (∑ r ∈ n.divisors, gcdTailWeight G r) =
      (if G < (n : ℝ) then (1 : ℂ) else 0) :=
    (ArithmeticFunction.sum_eq_iff_sum_mul_moebius_eq (f := gcdTailWeight G)
      (g := fun k => if G < (k : ℝ) then (1 : ℂ) else 0)).mpr (fun _ _ => rfl) n hn
  have hexpand (q : ι) (hqS : q ∈ S) :
      b.sumOnShort x (b.shortIndices.filter (fun m => G < (m.gcd (denominator q) : ℝ))) c w (point q) =
        ∑ r ∈ T q, gcdTailWeight G r * F r q := by
    let A (m : ℕ) := ∑ j ∈ b.longIndices,
      c m * w j * (x.damping (m * j : ℕ) : ℂ) * frequency (m * j : ℕ) (point q)
    have hq₀ := (hq q hqS).1
    have hsum (m : ℕ) :
        (∑ r ∈ (denominator q).divisors, if r ∣ m then gcdTailWeight G r else 0) =
          (if G < (m.gcd (denominator q) : ℝ) then (1 : ℂ) else 0) := by
      rw [← Finset.sum_filter]
      have heq : (denominator q).divisors.filter (fun r => r ∣ m) = (m.gcd (denominator q)).divisors := by
        ext r
        have hg := (Nat.gcd_pos_of_pos_right m hq₀).ne'
        simp only [Finset.mem_filter, Nat.mem_divisors]
        exact ⟨fun hr => ⟨Nat.dvd_gcd hr.2 hr.1.1, hg⟩, fun hr =>
          ⟨⟨hr.1.trans (Nat.gcd_dvd_right _ _), hq₀.ne'⟩, hr.1.trans (Nat.gcd_dvd_left _ _)⟩⟩
      rw [heq]
      exact hinv _ (Nat.gcd_pos_of_pos_right m hq₀)
    change (∑ m ∈ b.shortIndices.filter (fun m => G < (m.gcd (denominator q) : ℝ)), A m) = _
    calc
      _ = ∑ m ∈ b.shortIndices, (∑ r ∈ (denominator q).divisors, if r ∣ m then gcdTailWeight G r else 0) * A m := by
        rw [Finset.sum_filter]
        apply Finset.sum_congr rfl
        intro m _
        rw [hsum]
        split_ifs <;> simp
      _ = ∑ r ∈ (denominator q).divisors, gcdTailWeight G r * F r q := by
        simp only [Finset.sum_mul]
        rw [Finset.sum_comm]
        apply Finset.sum_congr rfl
        intro r _
        change _ = gcdTailWeight G r * ∑ m ∈ b.shortIndices.filter (r ∣ ·), A m
        rw [Finset.mul_sum, Finset.sum_filter]
        apply Finset.sum_congr rfl
        intro m _
        split_ifs <;> simp
      _ = _ := (Finset.sum_subset (Finset.filter_subset _ _) (fun r _ hr => by
        have hr' : (r : ℝ) ≤ G := le_of_not_gt (fun h => hr (Finset.mem_filter.mpr ⟨‹_›, h⟩))
        rw [gcdTailWeight_eq_zero hr', zero_mul])).symm
  have hpoint (q : ι) (hqS : q ∈ S) :
      ‖b.sumOnShort x (b.shortIndices.filter (fun m => G < (m.gcd (denominator q) : ℝ))) c w (point q)‖ ^ 2 ≤
        (Cτ * x.X ^ η) ^ 3 * ∑ r ∈ T q, ‖F r q‖ ^ 2 := by
    rw [hexpand q hqS]
    have hcard : ((T q).card : ℝ) ≤ Cτ * x.X ^ η :=
      (Nat.cast_le.mpr (Finset.card_filter_le _ _)).trans (hDiv (denominator q) (hq q hqS).2.2)
    have hw (r : ℕ) (hr : r ∈ T q) : ‖gcdTailWeight G r‖ ≤ Cτ * x.X ^ η := by
      have hrq := Nat.le_of_dvd (hq q hqS).1 (Nat.dvd_of_mem_divisors (Finset.mem_filter.mp hr).1)
      exact (gcdTailWeight_norm_le G r).trans
        (hDiv r ((Nat.cast_le.mpr hrq).trans (hq q hqS).2.2))
    calc
      _ ≤ (∑ r ∈ T q, ‖gcdTailWeight G r * F r q‖) ^ 2 := by
        gcongr
        exact norm_sum_le _ _
      _ ≤ ((T q).card : ℝ) * ∑ r ∈ T q, ‖gcdTailWeight G r * F r q‖ ^ 2 :=
        sq_sum_le_card_mul_sum_sq
      _ ≤ (Cτ * x.X ^ η) * ∑ r ∈ T q, (Cτ * x.X ^ η) ^ 2 * ‖F r q‖ ^ 2 := by
        gcongr with r hr
        rw [norm_mul, mul_pow]
        gcongr
        exact hw r hr
      _ = _ := by rw [← Finset.mul_sum, ← mul_assoc]; ring
  have hT (q : ι) (hqS : q ∈ S) :
      T q = I.filter (· ∣ denominator q) := by
    ext r
    constructor
    · intro hr
      obtain ⟨hrdiv, hrG⟩ := Finset.mem_filter.mp hr
      refine Finset.mem_filter.mpr ⟨Finset.mem_filter.mpr ⟨Finset.mem_Icc.mpr ⟨?_, ?_⟩, hrG⟩,
        Nat.dvd_of_mem_divisors hrdiv⟩
      · exact Nat.pos_of_mem_divisors hrdiv
      · exact (Nat.le_of_dvd (hq q hqS).1 (Nat.dvd_of_mem_divisors hrdiv)).trans (hq q hqS).2.1
    · intro hr
      obtain ⟨hrI, hdiv⟩ := Finset.mem_filter.mp hr
      exact Finset.mem_filter.mpr ⟨Nat.mem_divisors.mpr ⟨hdiv, (hq q hqS).1.ne'⟩,
        (Finset.mem_filter.mp hrI).2⟩
  have hswitch : (∑ q ∈ S, ∑ r ∈ T q, ‖F r q‖ ^ 2) =
      ∑ r ∈ I, ∑ q ∈ (S.filter (fun q => r ∣ denominator q)), ‖F r q‖ ^ 2 := by
    calc
      _ = ∑ q ∈ S, ∑ r ∈ I, if r ∣ denominator q then ‖F r q‖ ^ 2 else 0 := by
        apply Finset.sum_congr rfl
        intro q hqS
        rw [hT q hqS, Finset.sum_filter]
      _ = _ := by rw [Finset.sum_comm]; simp only [Finset.sum_filter]
  calc
    _ ≤ ∑ i ∈ S, (Cτ * x.X ^ η) ^ 3 * ∑ r ∈ T i, ‖F r i‖ ^ 2 :=
      Finset.sum_le_sum hpoint
    _ = (Cτ * x.X ^ η) ^ 3 * ∑ r ∈ I, ∑ i ∈ S.filter (fun i => r ∣ denominator i), ‖F r i‖ ^ 2 := by
      rw [← Finset.mul_sum, hswitch]
    _ ≤ (Cτ * x.X ^ η) ^ 3 * ∑ r ∈ I, C * (U : ℝ) * x.X ^ (2 + 10 * η) / (r : ℝ) ^ 2 := by
      gcongr with r hr
      obtain ⟨hrRange, hrG⟩ := Finset.mem_filter.mp hr
      obtain ⟨lo, hi⟩ := Finset.mem_Icc.mp hrRange
      exact hsample x (S.filter (fun i => r ∣ denominator i)) point U b c w r lo hi hLog hW hcw
        (hMult r hrRange hrG)
    _ = (Cτ * x.X ^ η) ^ 3 * (C * (U : ℝ) * x.X ^ (2 + 10 * η) * ∑ r ∈ I, (r : ℝ)⁻¹ ^ 2) := by
      congr 1
      rw [Finset.mul_sum]
      simp only [div_eq_mul_inv, inv_pow]
    _ ≤ (Cτ * x.X ^ η) ^ 3 * (C * (U : ℝ) * x.X ^ (2 + 10 * η) * (2 / G)) := by
      gcongr
      exact inverseSquare_tail_le G hG x.D
    _ = _ := by
      rw [mul_pow, ← Real.rpow_mul_natCast hX.le,
        show η * ((3 : ℕ) : ℝ) = 3 * η by push_cast; ring]
      rw [show 2 + 13 * η = 3 * η + (2 + 10 * η) by ring, Real.rpow_add hX (3 * η) (2 + 10 * η)]
      ring
/-- Bound the sampled square sum from short indices whose gcd with the denominator exceeds the cutoff. -/
theorem shortGcdTail_squareSum (s : SamplingParameters) (ε : ℝ) (hε : 0 < ε) :
    ∃ η C X₀ : ℝ, 0 < η ∧ 0 < C ∧ 2 ≤ X₀ ∧
      ∀ (x : Scale) (samples : FareySamples x s) (b : BilinearBox) (c w : ℕ → ℂ),
        X₀ ≤ x.X → b.productScale ≤ x.X * x.log ^ 2 →
        b.CoefficientsBounded c w (x.X ^ η) →
        (∑ q ∈ samples.denominators,
          ‖b.sumOnShort x (b.shortIndices.filter (fun m => gcdLayerCutoff x s < (m.gcd q : ℝ)))
            c w (samples.point q)‖ ^ 2) ≤
          C * x.X ^ (2 - s.delta - s.sigma / 4 + ε) := by
  classical
  let η := min 1 (ε / 20)
  have hη : 0 < η := lt_min zero_lt_one (by positivity)
  have hη₁ : η ≤ 1 := min_le_left _ _
  have hηε : 13 * η ≤ ε := by
    have h := min_le_right (1 : ℝ) (ε / 20)
    dsimp [η]
    linarith
  obtain ⟨X₀, hX₀, hlog⟩ := Scale.eventually_log_pow_le_rpow 2 η hη
  obtain ⟨z₀, hz₀, U, hMult⟩ := divisibleSampleMultiplicity
  let z := min z₀ (1 / 4 : ℝ)
  obtain ⟨C, hC, hTail⟩ := shortGcdTail_squareSum_on_points hη hη₁
    (lt_min hz₀ (by norm_num) : 0 < z) (min_le_right _ _)
  refine ⟨η, C * (U + 1), X₀, hη, by positivity, hX₀, ?_⟩
  intro x samples b c w hx hW hcw
  let G := gcdLayerCutoff x s
  have hX : 0 < x.X := by linarith [x.two_le]
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hG : 1 ≤ G := Real.one_le_rpow hX₁ (by linarith [s.delta_pos, s.sigma_pos])
  have hDen (q : ℕ) (hq : q ∈ samples.denominators) : q ∈ Icc 1 x.D := by
    obtain ⟨hr, hD, _⟩ := samples.bounds q hq
    exact mem_Icc.mpr ⟨Nat.cast_pos.mp ((Real.rpow_pos_of_pos hX _).trans hr), hD⟩
  have hm (r : ℕ) (hr : r ∈ Icc 1 x.D) (_ : G < (r : ℝ)) (θ : Circle) :
      arcMultiplicity (samples.divisible r) (fun q => r • samples.point q)
        (z * (r : ℝ) ^ 2 / x.X) θ ≤ U := by
    apply (Finset.card_le_card ?_).trans (hMult x s samples r (mem_Icc.mp hr).1 (mem_Icc.mp hr).2 θ)
    intro q hq
    obtain ⟨hq₁, β, hβ, heq⟩ := Finset.mem_filter.mp hq
    exact Finset.mem_filter.mpr ⟨hq₁, β, hβ.trans (by
      apply div_le_div_of_nonneg_right _ hX.le
      exact mul_le_mul_of_nonneg_right (min_le_left _ _) (sq_nonneg _)), heq⟩
  apply (hTail x samples.denominators samples.point id U b c w G hG hDen (hlog x hx) hW hcw hm).trans
  change C * (U : ℝ) * x.X ^ (2 + 13 * η) / x.X ^ (s.delta + s.sigma / 4) ≤ _
  rw [mul_div_assoc, ← Real.rpow_sub hX]
  gcongr
  · norm_num
  · linarith only [hηε]
/-- Smooth cutoff for the long coordinate in the Gram kernel. -/
def longBoxWeight (t : ℝ) : ℝ :=
  Real.smoothTransition (2 * t - 1) * Real.smoothTransition (3 - t)
/-- The dyadic long-variable cutoff is smooth to all orders. -/
private theorem longBoxWeight_contDiff : ContDiff ℝ ∞ longBoxWeight :=
  (Real.smoothTransition.contDiff.comp ((contDiff_const.mul contDiff_id).sub contDiff_const)).mul
    (Real.smoothTransition.contDiff.comp (contDiff_const.sub contDiff_id))
/-- The long-variable weight vanishes outside [1/2,3]. -/
private theorem longBoxWeight_eq_zero {t : ℝ} (ht : t ∉ Set.Icc (1 / 2 : ℝ) 3) :
    longBoxWeight t = 0 := by
  simp only [Set.mem_Icc, not_and_or, not_le] at ht
  rcases ht with ht | ht
  · rw [longBoxWeight, Real.smoothTransition.zero_of_nonpos (by linarith : 2 * t - 1 ≤ 0), zero_mul]
  · rw [longBoxWeight, Real.smoothTransition.zero_of_nonpos (by linarith : 3 - t ≤ 0), mul_zero]
/-- Bound the derivatives of the squared long weight with additional exponential damping uniformly in the damping parameter. -/
private theorem dampedLongBoxWeight_derivBound (A : ℕ) :
    ∃ M : ℝ, 0 < M ∧ ∀ u : ℝ, 0 ≤ u → ∀ k ≤ A, ∀ t,
      ‖iteratedDeriv k (fun v => longBoxWeight v ^ 2 * Real.exp (-u * v)) t‖ ≤ M := by
  let w (v : ℝ) := longBoxWeight v ^ 2
  let I := Set.Icc (1 / 2 : ℝ) 3
  have hw : ContDiff ℝ ∞ w := longBoxWeight_contDiff.pow 2
  have hzero (v : ℝ) (hv : v ∉ I) : w v = 0 := by simp [w, longBoxWeight_eq_zero hv]
  obtain ⟨B, hB, hb⟩ := exists_bound_iteratedDeriv hw (HasCompactSupport.intro isCompact_Icc hzero) A
  let bound (k : ℕ) := ∑ i ∈ range (k + 1),
    (k.choose i : ℝ) * B * ((2 : ℝ) ^ (k - i) * ((k - i).factorial : ℝ))
  refine ⟨1 + (∑ k ∈ range (A + 1), bound k), ?_, ?_⟩
  · dsimp [bound]; positivity
  intro u hu k hk t
  by_cases ht : t ∈ I
  · have hExp (j : ℕ) :
        ‖iteratedDeriv j (fun v => Real.exp (-u * v)) t‖ ≤ (2 : ℝ) ^ j * (j.factorial : ℝ) := by
      rw [iteratedDeriv_exp_const_mul]
      simp only [norm_mul, norm_pow, norm_neg, Real.norm_of_nonneg hu, Real.norm_eq_abs,
        abs_of_pos (Real.exp_pos _)]
      have ht' : 1 / 2 ≤ t := ht.1
      calc
        u ^ j * Real.exp (-u * t) ≤ u ^ j * Real.exp (-(u / 2)) := by
          gcongr
          nlinarith [mul_nonneg hu (sub_nonneg.mpr ht')]
        _ ≤ (2 : ℝ) ^ j * (j.factorial : ℝ) := by
          rw [Real.exp_neg, ← div_eq_mul_inv]
          apply (div_le_iff₀ (Real.exp_pos _)).2
          have h := Real.pow_div_factorial_le_exp (u / 2) (by positivity) j
          rw [div_pow] at h
          have hf : 0 < (j.factorial : ℝ) := Nat.cast_pos.mpr (Nat.factorial_pos j)
          have h' := (div_le_iff₀ (by positivity : 0 < (2 : ℝ) ^ j)).mp ((div_le_iff₀ hf).mp h)
          simpa only [mul_comm, mul_left_comm, mul_assoc] using h'
    have hw' : ContDiff ℝ k w := hw.of_le (by simp)
    have hexp' : ContDiff ℝ k (fun v => Real.exp (-u * v)) := by fun_prop
    change ‖iteratedDeriv k (w * (fun v => Real.exp (-u * v))) t‖ ≤ _
    rw [iteratedDeriv_mul hw'.contDiffAt hexp'.contDiffAt]
    calc
      _ ≤ ∑ i ∈ range (k + 1), ‖(k.choose i : ℝ) * iteratedDeriv i w t *
          iteratedDeriv (k - i) (fun v => Real.exp (-u * v)) t‖ := norm_sum_le _ _
      _ ≤ bound k := by
        apply sum_le_sum
        intro i hi
        rw [norm_mul, norm_mul, Real.norm_of_nonneg (Nat.cast_nonneg _)]
        gcongr
        · exact hb i ((Nat.lt_succ_iff.mp (mem_range.mp hi)).trans hk) t
        · exact hExp (k - i)
      _ ≤ ∑ j ∈ range (A + 1), bound j :=
        single_le_sum (fun j _ => by dsimp [bound]; positivity) (mem_range.mpr (Nat.lt_succ_of_le hk))
      _ ≤ _ := by linarith
  · have hz : Set.EqOn (fun v => w v * Real.exp (-u * v)) (fun _ => (0 : ℝ)) Iᶜ :=
      fun v hv => by simp [hzero v hv]
    rw [hz.iteratedDeriv_of_isOpen isClosed_Icc.isOpen_compl k ht]
    have h : iteratedDeriv k (fun _ : ℝ => (0 : ℝ)) t = 0 := by simp
    rw [h, norm_zero]
    dsimp [bound]
    positivity
/-- Gram kernel obtained by summing the paired short-coordinate damping weights along the long variable. -/
def gramKernel (x : Scale) (P : ℝ) (m m' : ℕ) (θ : Circle) : ℂ :=
  ∑ j ∈ Icc 1 ⌊3 * P⌋₊,
    ((longBoxWeight (j / P) ^ 2 * x.damping ((m + m') * j : ℕ) : ℝ) : ℂ) * frequency j θ
/-- The Gram kernel decays to arbitrary order away from zero on the scale 1/P. -/
theorem gramKernel_decay (A : ℕ) :
    ∃ C : ℝ, 0 < C ∧ ∀ (x : Scale) (P : ℝ) (m m' : ℕ) (θ : Circle), 1 ≤ P →
      ‖gramKernel x P m m' θ‖ ≤ C * P / (1 + P * ‖θ‖) ^ A := by
  obtain ⟨M, hM, hb⟩ := dampedLongBoxWeight_derivBound A
  refine ⟨(2 * 3 + (A : ℝ) + 1) * M * (2 : ℝ) ^ A, by positivity, ?_⟩
  intro x P m m' θ hP
  let u : ℝ := P * ((m : ℝ) + (m' : ℝ)) / x.X
  let w (v : ℝ) := longBoxWeight v ^ 2 * Real.exp (-u * v)
  let ofNat : ℕ ↪ ℤ := ⟨Int.ofNat, Int.ofNat_injective⟩
  have hP₀ : 0 < P := by linarith
  have hX : 0 < x.X := by linarith [x.two_le]
  have hu : 0 ≤ u := by dsimp [u]; positivity
  have hw : ContDiff ℝ ∞ w :=
    (longBoxWeight_contDiff.pow 2).mul (by fun_prop)
  have hzero (v : ℝ) (hv : v ∉ Set.Icc (1 / 2 : ℝ) 3) : w v = 0 := by
    simp [w, longBoxWeight_eq_zero hv]
  have hsupp (v : ℝ) (hv : 3 < |v|) : w v = 0 := by
    apply hzero
    intro h
    exact hv.not_ge (abs_le.mpr ⟨by linarith [h.1], h.2⟩)
  have heq : (∑' n : ℤ, (w ((n : ℝ) / P) : ℂ) * frequency n θ) = gramKernel x P m m' θ := by
    rw [tsum_eq_sum (s := (Icc 1 ⌊3 * P⌋₊).map ofNat)]
    · rw [sum_map]
      apply sum_congr rfl
      intro n _
      have h : -u * (n / P) = -(((m + m') * n : ℕ) : ℝ) / x.X := by
        dsimp [u]
        push_cast
        field_simp
      change (w ((n : ℝ) / P) : ℂ) * frequency (n : ℤ) θ = _
      simp only [w, h, Scale.damping]
    · intro n hn
      have h : (n : ℝ) / P ∉ Set.Icc (1 / 2 : ℝ) 3 := by
        intro hn'
        have hn₀ : 0 < (n : ℝ) := (div_pos_iff_of_pos_right hP₀).mp (by linarith [hn'.1])
        have hnPos : 0 < n := by exact_mod_cast hn₀
        have hnat : (n.toNat : ℤ) = n := Int.toNat_of_nonneg hnPos.le
        have hle : (n.toNat : ℝ) ≤ 3 * P := by
          have hnR : (n.toNat : ℝ) = n := by exact_mod_cast hnat
          exact hnR.trans_le ((div_le_iff₀ hP₀).mp hn'.2)
        apply hn
        exact mem_map.mpr ⟨n.toNat, mem_Icc.mpr ⟨by omega, Nat.le_floor hle⟩,
          hnat⟩
      simp [hzero _ h]
  rw [← heq]
  exact smoothFourierSum_decay A (by norm_num) hP hw hsupp
    (fun t => by simpa only [iteratedDeriv_zero] using hb u hu 0 (Nat.zero_le _) t) (hb u hu A le_rfl) θ
/-- Integral triple encoding a row of the Gram congruence. -/
abbrev GramRow := Fin 3 → ℤ

/-- The coordinates of a row are \(u,u',h\), in that order. -/
def gramCongruence (Q Q' a a' : ℕ) (v : GramRow) : Prop :=
  Int.ModEq ((Q : ℤ) * (Q' : ℤ)) (v 2)
    ((a : ℤ) * (Q' : ℤ) * v 0 - (a' : ℤ) * (Q : ℤ) * v 1)

/-- The congruence rows with nonzero residue, the two row gcd cuts, and the sheared width. -/
def gramRows (Q Q' a a' : ℕ) (A residueBound G t t' width : ℝ) : Finset GramRow := by
  classical
  exact (Fintype.piFinset (fun i : Fin 3 =>
    if i = 2 then Icc (-⌊residueBound⌋) ⌊residueBound⌋ else Ico ⌈A⌉ ⌈2 * A⌉)).filter (fun v =>
    v 2 ≠ 0 ∧ (v 0).natAbs.Coprime Q ∧ (v 1).natAbs.Coprime Q' ∧
      ((v 0).natAbs.gcd (v 2).natAbs : ℝ) < G ∧
      ((v 1).natAbs.gcd (v 2).natAbs : ℝ) < G ∧ gramCongruence Q Q' a a' v ∧
      |(v 2 : ℝ) + t * (v 0 : ℝ) - t' * (v 1 : ℝ)| ≤ width)
/-- Rational dimension of the span of the specified Gram rows. -/
def rowRank (rows : Finset GramRow) : ℕ :=
  Module.finrank ℚ (Submodule.span ℚ
    ((fun v : GramRow => fun i : Fin 3 => (v i : ℚ)) '' (rows : Set GramRow)))
/-- The gcd of the absolute first and third entries of a Gram row. -/
def gramRowGcd (v : GramRow) : ℕ := (v 0).natAbs.gcd (v 2).natAbs
/-- For proportional first and third coordinates with positive first entries, equal gcds force equal first entries. -/
private theorem gramRow_first_eq_of_equalGcd {v w : GramRow} (hv : 0 < v 0) (hw : 0 < w 0)
    (hcross : w 0 * v 2 = v 0 * w 2) (hd : gramRowGcd v = gramRowGcd w) : v 0 = w 0 := by
  have hp : 0 < gramRowGcd w :=
    Nat.gcd_pos_of_pos_left _ (Int.natAbs_pos.mpr hw.ne')
  have hcross' : (w 0).natAbs * (v 2).natAbs = (v 0).natAbs * (w 2).natAbs := by
    simpa only [Int.natAbs_mul] using congrArg Int.natAbs hcross
  have hg : (w 0).natAbs * gramRowGcd v = (v 0).natAbs * gramRowGcd w := by
    unfold gramRowGcd
    rw [← Nat.gcd_mul_left, ← Nat.gcd_mul_left, hcross', mul_comm (w 0).natAbs (v 0).natAbs]
  rw [hd] at hg
  have habs := Nat.mul_right_cancel hp hg
  rw [← Int.natAbs_of_nonneg hv.le, ← Int.natAbs_of_nonneg hw.le, habs]
/-- The row gcd distinguishes all rows in a rank-one set with positive first entries. -/
theorem gramRowGcd_injective_of_rankOne (rows : Finset GramRow)
    (hpos : ∀ v ∈ rows, 0 < v 0) (hrank : rowRank rows = 1) :
    Set.InjOn gramRowGcd ↑rows := by
  let castRow (v : GramRow) : Fin 3 → ℚ := fun i => (v i : ℚ)
  let S := Submodule.span ℚ (castRow '' (rows : Set GramRow))
  intro v hv w hw hd
  have hvS : castRow v ∈ S := Submodule.subset_span ⟨v, hv, rfl⟩
  have hwS : castRow w ∈ S := Submodule.subset_span ⟨w, hw, rfl⟩
  have hnonzero : castRow v ≠ 0 := by
    intro he
    have h : (v 0 : ℚ) = 0 := congrFun he 0
    exact (hpos v hv).ne' (by exact_mod_cast h)
  have hrank' : Module.finrank ℚ S = 1 := hrank
  have hspan := eq_span_singleton_of_mem_of_finrank_eq_one hrank' hvS hnonzero
  rw [hspan] at hwS
  obtain ⟨k, hk⟩ := Submodule.mem_span_singleton.mp hwS
  have hprop (i : Fin 3) : k * (v i : ℚ) = (w i : ℚ) := congrFun hk i
  have hcross (i : Fin 3) : w 0 * v i = v 0 * w i := by
    exact_mod_cast (show (w 0 : ℚ) * (v i : ℚ) = (v 0 : ℚ) * (w i : ℚ) by
      rw [← hprop 0, ← hprop i]
      ring)
  have hzero : w 0 = v 0 := by
    exact (gramRow_first_eq_of_equalGcd (hpos v hv) (hpos w hw) (hcross 2) hd).symm
  funext i
  have hi := hcross i
  rw [hzero] at hi
  exact mul_left_cancel₀ (hpos v hv).ne' hi
/-- Bound the cardinality of a rank-one set of rows by its maximum allowed gcd. -/
theorem gramRows_rankOne_card_le_of_gcd_le (rows : Finset GramRow) (B : ℝ)
    (hB : 0 ≤ B) (hrank : rowRank rows = 1) (hpos : ∀ v ∈ rows, 0 < v 0)
    (hgcd : ∀ v ∈ rows, (gramRowGcd v : ℝ) ≤ B) : (rows.card : ℝ) ≤ B := by
  have hmaps : Set.MapsTo gramRowGcd ↑rows ↑(Icc 1 ⌊B⌋₊ : Finset ℕ) := by
    intro v hv
    exact Finset.mem_Icc.mpr ⟨Nat.gcd_pos_of_pos_left _ (Int.natAbs_pos.mpr (hpos v hv).ne'),
      Nat.le_floor (hgcd v hv)⟩
  have hcard := Finset.card_le_card_of_injOn gramRowGcd hmaps (gramRowGcd_injective_of_rankOne rows hpos hrank)
  have hcard' : rows.card ≤ ⌊B⌋₊ := by simpa [Nat.card_Icc] using hcard
  exact (Nat.cast_le.mpr hcard').trans (Nat.floor_le hB)
/-- The number of rank-one Gram rows is at most a constant times the gcd cutoff G. -/
theorem gramRows_rankOneBound :
    ∃ C : ℝ, 0 < C ∧ ∀ (Q Q' a a' : ℕ) (A residueBound G t t' width : ℝ),
      0 < A → 0 < G → rowRank (gramRows Q Q' a a' A residueBound G t t' width) = 1 →
      ((gramRows Q Q' a a' A residueBound G t t' width).card : ℝ) ≤ C * G := by
  classical
  refine ⟨1, zero_lt_one, ?_⟩
  intro Q Q' a a' A residueBound G t t' width hA hG hrank
  let rows := gramRows Q Q' a a' A residueBound G t t' width
  let d := gramRowGcd
  have hdata (v : GramRow) (hv : v ∈ rows) : 0 < v 0 ∧ (d v : ℝ) < G := by
    change v ∈ gramRows Q Q' a a' A residueBound G t t' width at hv
    unfold gramRows at hv
    obtain ⟨hbox, _, _, _, hgcd, _, _, _⟩ := Finset.mem_filter.mp hv
    have h0 := Fintype.mem_piFinset.mp hbox 0
    have hlo : ⌈A⌉ ≤ v 0 := (Finset.mem_Ico.mp (by simpa using h0)).1
    exact ⟨(Int.ceil_pos.mpr hA).trans_le hlo, hgcd⟩
  rw [one_mul]
  exact gramRows_rankOne_card_le_of_gcd_le rows G hG.le hrank
    (fun v hv => (hdata v hv).1) (fun v hv => (hdata v hv).2.le)
/-- All prime divisors of the short index exceed the specified threshold. -/
def primeDivisorsAbove (G : ℝ) (m : ℕ) : Prop :=
  ∀ p : ℕ, p.Prime → p ∣ m → G < (p : ℝ)

/-- In the second case one designated prime lies in the interval from P₀ to 2P₀. -/
def shortFactorPrimeSupport (G : ℝ) (P₀ : Option ℝ) (m : ℕ) : Prop :=
  match P₀ with
  | none => primeDivisorsAbove G m
  | some P => ∃ p v : ℕ, p.Prime ∧ P ≤ (p : ℝ) ∧ (p : ℝ) < 2 * P ∧
      m = p * v ∧ primeDivisorsAbove G v
/-- A positive divisor smaller than the roughness threshold must be one. -/
private theorem smallDivisor_eq_one {G : ℝ} {m j : ℕ} (hm : primeDivisorsAbove G m)
    (hj : 0 < j) (hdvd : j ∣ m) (hsmall : (j : ℝ) < G) : j = 1 := by
  by_contra h
  obtain ⟨p, hp, hpj⟩ := Nat.exists_prime_and_dvd h
  have hle : (p : ℝ) ≤ j := Nat.cast_le.mpr (Nat.le_of_dvd hj hpj)
  exact (not_lt_of_ge (hle.trans hsmall.le)) (hm p hp (hpj.trans hdvd))
/-- After adjoining a prime to a rough factor, a small positive divisor is either one or that prime. -/
theorem smallDivisor_eq_one_or_prime {G : ℝ} {p v j : ℕ} (hp : p.Prime)
    (hv : primeDivisorsAbove G v) (hj : 0 < j) (hdvd : j ∣ p * v) (hsmall : (j : ℝ) < G) :
    j = 1 ∨ j = p := by
  have hg₀ : 0 < j.gcd v := Nat.gcd_pos_of_pos_left _ hj
  have hg : (j.gcd v : ℝ) < G :=
    (Nat.cast_le.mpr (Nat.le_of_dvd hj (Nat.gcd_dvd_left _ _))).trans_lt hsmall
  have hcoprime : j.Coprime v := smallDivisor_eq_one hv hg₀ (Nat.gcd_dvd_right _ _) hg
  exact (Nat.dvd_prime hp).mp (hcoprime.dvd_of_dvd_mul_right hdvd)

/-- The rank-one cost with either of the prime support conditions in equation (3). -/
theorem gramRows_rankOne_primeSupport_bound (rows : Finset GramRow) (g : ℕ) (G : ℝ) (P₀ : Option ℝ)
    (hP : 0 ≤ P₀.getD 0) (hrank : rowRank rows = 1)
    (hpos : ∀ v ∈ rows, 0 < v 0) (hsmall : ∀ v ∈ rows, (gramRowGcd v : ℝ) < G)
    (hsupport : ∀ v ∈ rows, shortFactorPrimeSupport G P₀ (g * (v 0).natAbs)) :
    (rows.card : ℝ) ≤ 1 + 2 * P₀.getD 0 := by
  let B := 1 + 2 * P₀.getD 0
  have hB : 0 ≤ B := by dsimp [B]; positivity
  have hmaps : Set.MapsTo gramRowGcd ↑rows ↑(Icc 1 ⌊B⌋₊ : Finset ℕ) := by
    intro row hrow
    let j := gramRowGcd row
    have hj : 0 < j := Nat.gcd_pos_of_pos_left _ (Int.natAbs_pos.mpr (hpos row hrow).ne')
    have hdvd : j ∣ g * (row 0).natAbs := dvd_mul_of_dvd_right (Nat.gcd_dvd_left _ _) _
    have hs := hsupport row hrow
    have hJ : (j : ℝ) ≤ B := by
      cases P₀ with
      | none =>
        have h := smallDivisor_eq_one hs hj hdvd (hsmall row hrow)
        simp [B, h]
      | some P =>
        obtain ⟨p, v, hp, _, hupper, heq, hv⟩ := hs
        rw [heq] at hdvd
        rcases smallDivisor_eq_one_or_prime hp hv hj hdvd (hsmall row hrow) with h | h
        · simp only [h, Nat.cast_one, B, Option.getD_some]
          exact le_add_of_nonneg_right (mul_nonneg (by norm_num : (0 : ℝ) ≤ 2) hP)
        · simp only [h, B, Option.getD_some]
          linarith
    exact Finset.mem_Icc.mpr ⟨hj, Nat.le_floor hJ⟩
  have hcard := Finset.card_le_card_of_injOn gramRowGcd hmaps (gramRowGcd_injective_of_rankOne rows hpos hrank)
  have hcard' : rows.card ≤ ⌊B⌋₊ := by simpa [Nat.card_Icc] using hcard
  exact (Nat.cast_le.mpr hcard').trans (Nat.floor_le hB)
/-- Encode the third coordinate of a congruence row by dividing out its modulus. -/
private def gramEncodedRow (p l r : ℤ) (v : GramRow) : GramRow :=
  ![v 0, v 1, (v 2 - (l * v 0 - r * v 1)) / p]
/-- The linear map that reconstructs the original third coordinate from its quotient. -/
private def gramDecodedRow {R : Type*} [CommRing R] (p l r : R) :
    (Fin 3 → R) →ₗ[R] (Fin 3 → R) where
  toFun v := ![v 0, v 1, p * v 2 + (l * v 0 - r * v 1)]
  map_add' v w := by
    ext i
    fin_cases i <;> simp [Pi.add_apply]
    ring
  map_smul' c v := by
    ext i
    fin_cases i <;> simp [Pi.smul_apply, smul_eq_mul]
    ring
/-- Decoding Gram rows is injective over a field when the modulus is nonzero. -/
private theorem gramDecodedRow_injective {K : Type*} [Field K] {p l r : K} (hp : p ≠ 0) :
    Function.Injective (gramDecodedRow p l r) := by
  intro v w h
  have h₀ : v 0 = w 0 := congrFun h 0
  have h₁ : v 1 = w 1 := congrFun h 1
  have h₂ : p * v 2 + (l * v 0 - r * v 1) = p * w 2 + (l * w 0 - r * w 1) := congrFun h 2
  rw [h₀, h₁] at h₂
  have h₃ := mul_left_cancel₀ hp (add_right_cancel h₂)
  funext i
  fin_cases i <;> assumption
/-- Cast the coordinates of an integral Gram row to an arbitrary ring. -/
private def gramRowCast {R : Type*} [Ring R] (v : GramRow) : Fin 3 → R :=
  fun i => (v i : R)
/-- Encoding then decoding a row satisfying the congruence recovers its coordinates. -/
private theorem gramDecodedRow_cast_encodedRow {R : Type*} [CommRing R] (p l r : ℤ) (v : GramRow)
    (hv : Int.ModEq p (v 2) (l * v 0 - r * v 1)) :
    gramDecodedRow (p : R) (l : R) (r : R) (gramRowCast (gramEncodedRow p l r v)) = gramRowCast v := by
  have h := Int.ediv_mul_cancel hv.symm.dvd
  have hz : p * ((v 2 - (l * v 0 - r * v 1)) / p) + (l * v 0 - r * v 1) = v 2 := by
    rw [mul_comm p, h, sub_add_cancel]
  funext i
  fin_cases i
  · rfl
  · rfl
  · have hh := congrArg (fun a : ℤ => (a : R)) hz
    change (p : R) * (((v 2 - (l * v 0 - r * v 1)) / p : ℤ) : R) +
      ((l : R) * (v 0 : R) - (r : R) * (v 1 : R)) = (v 2 : R)
    simpa only [Int.cast_add, Int.cast_sub, Int.cast_mul] using hh
/-- Every selected Gram row satisfies its defining congruence. -/
private theorem gramRows_congruence {Q Q' a a' : ℕ} {A B G t t' w : ℝ} {v : GramRow}
    (hv : v ∈ gramRows Q Q' a a' A B G t t' w) : gramCongruence Q Q' a a' v := by
  classical
  unfold gramRows at hv
  exact (Finset.mem_filter.mp hv).2.2.2.2.2.2.1
/-- Bound the first two coordinates of a Gram row and its sheared third coordinate. -/
private theorem gramRows_coordinateBounds {Q Q' a a' : ℕ} {A B G t t' w : ℝ}
    (hA : 0 < A) {v : GramRow} (hv : v ∈ gramRows Q Q' a a' A B G t t' w) :
    |(v 0 : ℝ)| ≤ 2 * A ∧ |(v 1 : ℝ)| ≤ 2 * A ∧ |(v 2 : ℝ) + t * (v 0 : ℝ) - t' * (v 1 : ℝ)| ≤ w := by
  classical
  unfold gramRows at hv
  obtain ⟨hbox, _, _, _, _, _, _, hw⟩ := Finset.mem_filter.mp hv
  have hb (i : Fin 3) (hi : i ≠ 2) : |(v i : ℝ)| ≤ 2 * A := by
    have hb := Fintype.mem_piFinset.mp hbox i
    obtain ⟨lo, hi⟩ : ⌈A⌉ ≤ v i ∧ v i < ⌈2 * A⌉ := Finset.mem_Ico.mp (by simpa [hi] using hb)
    have hlo : 0 ≤ v i := ((Int.ceil_pos.mpr hA).trans_le lo).le
    rw [abs_of_nonneg (show (0 : ℝ) ≤ v i by exact_mod_cast hlo)]
    exact (Int.lt_ceil.mp hi).le
  exact ⟨hb 0 (by decide), hb 1 (by decide), hw⟩
/-- Encoding the selected Gram rows preserves the dimension of their rational span. -/
private theorem gramEncodedRows_finrank {Q Q' a a' : ℕ} {A B G t t' w : ℝ} (hQ : 0 < Q) (hQ' : 0 < Q') :
    let rows := gramRows Q Q' a a' A B G t t' w
    let p : ℤ := (Q : ℤ) * Q'
    let l : ℤ := (a : ℤ) * Q'
    let r : ℤ := (a' : ℤ) * Q
    let S := rows.image (gramEncodedRow p l r)
    Module.finrank ℚ (Submodule.span ℚ (gramRowCast (R := ℚ) '' (S : Set GramRow))) = rowRank rows := by
  classical
  dsimp only
  let rows := gramRows Q Q' a a' A B G t t' w
  let p : ℤ := (Q : ℤ) * Q'
  let l : ℤ := (a : ℤ) * Q'
  let r : ℤ := (a' : ℤ) * Q
  let D := gramDecodedRow (p : ℚ) (l : ℚ) (r : ℚ)
  let S := rows.image (gramEncodedRow p l r)
  have hpZ : p ≠ 0 := mul_ne_zero (by omega) (by omega)
  have hp : (p : ℚ) ≠ 0 := by exact_mod_cast hpZ
  have hinj := gramDecodedRow_injective (l := (l : ℚ)) (r := (r : ℚ)) hp
  have hS : D '' (gramRowCast '' (S : Set GramRow)) = gramRowCast '' (rows : Set GramRow) := by
    ext u
    constructor
    · rintro ⟨v, ⟨v', hv', rfl⟩, rfl⟩
      obtain ⟨z, hz, rfl⟩ := Finset.mem_image.mp hv'
      exact ⟨z, hz, gramDecodedRow_cast_encodedRow p l r z (gramRows_congruence hz) |>.symm⟩
    · rintro ⟨z, hz, rfl⟩
      exact ⟨gramRowCast (gramEncodedRow p l r z),
        ⟨gramEncodedRow p l r z, Finset.mem_image_of_mem _ hz, rfl⟩,
        gramDecodedRow_cast_encodedRow p l r z (gramRows_congruence hz)⟩
  change Module.finrank ℚ (Submodule.span ℚ (gramRowCast '' (S : Set GramRow))) = rowRank rows
  rw [rowRank]
  rw [(Submodule.equivMapOfInjective D hinj (Submodule.span ℚ (gramRowCast '' (S : Set GramRow)))).finrank_eq,
    Submodule.map_span, hS]
  rfl
/-- Encoding the selected Gram rows preserves their cardinality. -/
private theorem gramEncodedRows_card {Q Q' a a' : ℕ} {A B G t t' w : ℝ} :
    let rows := gramRows Q Q' a a' A B G t t' w
    let p : ℤ := (Q : ℤ) * Q'
    let l : ℤ := (a : ℤ) * Q'
    let r : ℤ := (a' : ℤ) * Q
    (rows.image (gramEncodedRow p l r)).card = rows.card := by
  classical
  dsimp only
  apply Finset.card_image_of_injOn
  intro v hv w hw heq
  have hv' := gramDecodedRow_cast_encodedRow ((Q : ℤ) * Q') ((a : ℤ) * Q') ((a' : ℤ) * Q)
    (R := ℤ) v (gramRows_congruence hv)
  have hw' := gramDecodedRow_cast_encodedRow ((Q : ℤ) * Q') ((a : ℤ) * Q') ((a' : ℤ) * Q)
    (R := ℤ) w (gramRows_congruence hw)
  rw [heq] at hv'
  funext i
  simpa only [gramRowCast, Int.cast_id] using congrFun (hv'.symm.trans hw') i
/-- Bound the absolute determinant of a three-column matrix by six times the product of its column bounds. -/
private theorem abs_det_fin_three_le_columns (B : Matrix (Fin 3) (Fin 3) ℝ) {a b c : ℝ}
    (ha : 0 ≤ a) (hb : 0 ≤ b)
    (h₀ : ∀ i, |B i 0| ≤ a) (h₁ : ∀ i, |B i 1| ≤ b) (h₂ : ∀ i, |B i 2| ≤ c) :
    |B.det| ≤ 6 * (a * b * c) := by
  have h (i j k : Fin 3) : |B i 0 * B j 1 * B k 2| ≤ a * b * c := by
    simp only [abs_mul]
    gcongr <;> first | exact h₀ _ | exact h₁ _ | exact h₂ _
  have hdet : B.det = B 0 0 * B 1 1 * B 2 2 - B 0 0 * B 2 1 * B 1 2 -
      B 1 0 * B 0 1 * B 2 2 + B 2 0 * B 0 1 * B 1 2 +
      B 1 0 * B 2 1 * B 0 2 - B 2 0 * B 1 1 * B 0 2 := by
    rw [Matrix.det_fin_three]
    ring
  rw [hdet]
  -- The six monomials have precisely one factor from each column.
  have ht₁ := abs_sub (B 0 0 * B 1 1 * B 2 2) (B 0 0 * B 2 1 * B 1 2)
  have ht₂ := abs_sub (B 0 0 * B 1 1 * B 2 2 - B 0 0 * B 2 1 * B 1 2) (B 1 0 * B 0 1 * B 2 2)
  have ht₃ := abs_add_le (B 0 0 * B 1 1 * B 2 2 - B 0 0 * B 2 1 * B 1 2 - B 1 0 * B 0 1 * B 2 2)
    (B 2 0 * B 0 1 * B 1 2)
  have ht₄ := abs_add_le
    (B 0 0 * B 1 1 * B 2 2 - B 0 0 * B 2 1 * B 1 2 - B 1 0 * B 0 1 * B 2 2 + B 2 0 * B 0 1 * B 1 2)
    (B 1 0 * B 2 1 * B 0 2)
  have ht₅ := abs_sub
    (B 0 0 * B 1 1 * B 2 2 - B 0 0 * B 2 1 * B 1 2 - B 1 0 * B 0 1 * B 2 2 + B 2 0 * B 0 1 * B 1 2 +
      B 1 0 * B 2 1 * B 0 2) (B 2 0 * B 1 1 * B 0 2)
  linarith only [ht₁, ht₂, ht₃, ht₄, ht₅, h 0 1 2, h 0 2 1, h 1 0 2, h 2 0 1, h 1 2 0, h 2 1 0]

set_option maxHeartbeats 480000 in
/-- The number of full-rank Gram rows is controlled by the sheared box volume divided by the product of moduli. -/ theorem gramRows_rankThreeBound :
    ∃ C : ℝ, 0 < C ∧ ∀ (Q Q' a a' : ℕ) (A residueBound G t t' width : ℝ),
      0 < Q → 0 < Q' → 0 < A → 0 < width →
      rowRank (gramRows Q Q' a a' A residueBound G t t' width) = 3 →
      ((gramRows Q Q' a a' A residueBound G t t' width).card : ℝ) ≤
        C * A ^ 2 * width / ((Q : ℝ) * Q') := by
  classical
  refine ⟨648, by norm_num, ?_⟩
  intro Q Q' a a' A residueBound G t t' width hQ hQ' hA hw hrank
  let rows := gramRows Q Q' a a' A residueBound G t t' width
  let p : ℤ := (Q : ℤ) * Q'
  let l : ℤ := (a : ℤ) * Q'
  let r : ℤ := (a' : ℤ) * Q
  let S := rows.image (gramEncodedRow p l r)
  let Srat := S.image (gramRowCast (R := ℚ))
  have hp : (0 : ℝ) < p := by
    have : 0 < p := mul_pos (by exact_mod_cast hQ) (by exact_mod_cast hQ')
    exact_mod_cast this
  have hspan : Submodule.span ℚ (Srat : Set (Fin 3 → ℚ)) = ⊤ := by
    apply Submodule.eq_top_of_finrank_eq
    have hrank' := gramEncodedRows_finrank (a := a) (a' := a') (A := A) (B := residueBound)
      (G := G) (t := t) (t' := t') (w := width) hQ hQ'
    change Module.finrank ℚ (Submodule.span ℚ (gramRowCast (R := ℚ) '' (S : Set GramRow))) = rowRank rows at hrank'
    change Module.finrank ℚ (Submodule.span ℚ ((S.image (gramRowCast (R := ℚ))) : Set (Fin 3 → ℚ))) = _
    rw [Finset.coe_image, hrank', hrank, Module.finrank_fintype_fun_eq_card]
    simp
  let bQ := Pi.basisFun ℚ (Fin 3)
  let bZ := Pi.basisFun ℤ (Fin 3)
  obtain ⟨v, hv, hdet⟩ := exists_det_ne_zero_of_span_eq_top bQ Srat hspan
  have hLift (j : Fin 3) : ∃ z ∈ S, gramRowCast z = v j := Finset.mem_image.mp (hv j)
  choose z hz hzv using hLift
  have hzdet : bZ.det z ≠ 0 := by
    have heq : bQ.det v = (bZ.det z : ℚ) := by
      have hv' : v = fun i => gramRowCast (R := ℚ) (z i) := funext (fun i => (hzv i).symm)
      rw [hv', Pi.basisFun_det_apply, Pi.basisFun_det_apply,
        show ((Matrix.of z).det : ℚ) = (Int.castRingHom ℚ) (Matrix.of z).det by rfl, RingHom.map_det]
      rfl
    exact fun h => hdet (by simp [heq, h])
  obtain ⟨u, hu, _, hcount⟩ := card_le_det_of_spanning_rows bZ S ⟨z, hz, hzdet⟩
  have huLift (j : Fin 3) : ∃ v ∈ rows, gramEncodedRow p l r v = u j := Finset.mem_image.mp (hu j)
  choose v hv hvu using huLift
  have hdecode (j : Fin 3) : gramDecodedRow (p : ℝ) (l : ℝ) (r : ℝ) (gramRowCast (u j)) =
      gramRowCast (v j) := by
    rw [← hvu]
    exact gramDecodedRow_cast_encodedRow p l r (v j) (gramRows_congruence (hv j))
  have h₀ (j : Fin 3) : (u j 0 : ℝ) = (v j 0 : ℝ) := congrFun (hdecode j) 0
  have h₁ (j : Fin 3) : (u j 1 : ℝ) = (v j 1 : ℝ) := congrFun (hdecode j) 1
  have h₂ (j : Fin 3) : (v j 2 : ℝ) = p * (u j 2 : ℝ) + ((l : ℝ) * (u j 0 : ℝ) - (r : ℝ) * (u j 1 : ℝ)) :=
    (congrFun (hdecode j) 2).symm
  let B : Matrix (Fin 3) (Fin 3) ℝ := Matrix.of (fun j => ![(v j 0 : ℝ), (v j 1 : ℝ),
    (v j 2 : ℝ) + t * (v j 0 : ℝ) - t' * (v j 1 : ℝ)])
  have hB₀ (j : Fin 3) : B j 0 = (v j 0 : ℝ) := rfl
  have hB₁ (j : Fin 3) : B j 1 = (v j 1 : ℝ) := rfl
  have hB₂ (j : Fin 3) : B j 2 = (v j 2 : ℝ) + t * (v j 0 : ℝ) - t' * (v j 1 : ℝ) := rfl
  have hdetB : B.det = (p : ℝ) * (bZ.det u : ℝ) := by
    rw [Pi.basisFun_det_apply, Matrix.det_fin_three, Matrix.det_fin_three]
    simp only [hB₀, hB₁, hB₂, Matrix.of_apply,
      ← h₀, ← h₁, h₂, Int.cast_add, Int.cast_sub, Int.cast_mul]
    ring
  have hBound : |B.det| ≤ 24 * A ^ 2 * width := by
    have h := fun i : Fin 3 => gramRows_coordinateBounds hA (hv i)
    refine (abs_det_fin_three_le_columns B (show 0 ≤ 2 * A by positivity)
      (show 0 ≤ 2 * A by positivity) (fun i => (h i).1) (fun i => (h i).2.1)
      (fun i => (h i).2.2)).trans_eq ?_
    ring
  have hdetBound : (p : ℝ) * ((bZ.det u).natAbs : ℝ) ≤ 24 * A ^ 2 * width := by
    rw [Nat.cast_natAbs, Int.cast_abs, ← abs_of_pos hp, ← abs_mul, ← hdetB]
    exact hBound
  have hcard : S.card = rows.card := gramEncodedRows_card
  have hCountR : (rows.card : ℝ) ≤ 27 * ((bZ.det u).natAbs : ℝ) := by
    rw [← hcard]
    have h : S.card ≤ 27 * (bZ.det u).natAbs := by simpa using hcount
    exact_mod_cast h
  have hp' : (p : ℝ) = (Q : ℝ) * Q' := by simp [p]
  rw [← hp']
  apply (le_div_iff₀ hp).mpr
  have h := mul_le_mul_of_nonneg_right hCountR hp.le
  change (rows.card : ℝ) * p ≤ 648 * A ^ 2 * width
  nlinarith only [h, hdetBound]
/-- Decoding a Gram row commutes with extension of its integral coordinates to another ring. -/
private theorem cast_gramDecodedRow {R : Type*} [CommRing R] (p l r : ℤ) (v : GramRow) :
    gramRowCast (R := R) (gramDecodedRow p l r v) =
      gramDecodedRow (p : R) (l : R) (r : R) (gramRowCast v) := by
  funext i
  fin_cases i
  · rfl
  · rfl
  · change ((p * v 2 + (l * v 0 - r * v 1) : ℤ) : R) =
      (p : R) * (v 2 : R) + ((l : R) * (v 0 : R) - (r : R) * (v 1 : R))
    push_cast
    rfl
/-- Taking the cross product of Gram rows commutes with casting their integral coordinates. -/
private theorem cast_gramCrossProduct {R : Type*} [CommRing R] (u v : GramRow) :
    gramRowCast (R := R) (crossProduct u v) = crossProduct (gramRowCast u) (gramRowCast v) := by
  funext i
  fin_cases i <;> simp [gramRowCast, cross_apply, Matrix.cons_val]
/-- Shear the third coordinate by a real linear combination of the first two. -/
private def gramShearedRow (t t' : ℝ) (v : GramRow) : Fin 3 → ℝ :=
  ![(v 0 : ℝ), (v 1 : ℝ), (v 2 : ℝ) + t * (v 0 : ℝ) - t' * (v 1 : ℝ)]
/-- The Gram shear preserves linear combinations of integral rows after passage to real coordinates. -/
private theorem gramShearedRow_of_combination (t t' : ℝ) {v w w' : GramRow} (a b : ℤ)
    (h : ∀ i, v i = a * w i + b * w' i) :
    gramShearedRow t t' v = (a : ℝ) • gramShearedRow t t' w + (b : ℝ) • gramShearedRow t t' w' := by
  funext i
  fin_cases i
  · change (v 0 : ℝ) = (a : ℝ) * (w 0 : ℝ) + (b : ℝ) * (w' 0 : ℝ)
    exact_mod_cast h 0
  · change (v 1 : ℝ) = (a : ℝ) * (w 1 : ℝ) + (b : ℝ) * (w' 1 : ℝ)
    exact_mod_cast h 1
  · simp [gramShearedRow, Matrix.cons_val, Pi.add_apply, h]
    ring
/-- Bound a two-by-two minor using bounds on entries of its two columns. -/
private theorem abs_crossEntry_le {a b c d U V : ℝ}
    (ha : |a| ≤ U) (hb : |b| ≤ V) (hc : |c| ≤ V) (hd : |d| ≤ U) :
    |a * b - c * d| ≤ 2 * (U * V) := by
  calc
    _ ≤ |a * b| + |c * d| := abs_sub _ _
    _ = |a| * |b| + |d| * |c| := by rw [abs_mul, abs_mul, mul_comm |c|]
    _ ≤ U * V + U * V := add_le_add
      (mul_le_mul ha hb (abs_nonneg _) ((abs_nonneg _).trans ha))
      (mul_le_mul hd hc (abs_nonneg _) ((abs_nonneg _).trans hd))
    _ = _ := by ring

set_option maxHeartbeats 520000 in
/-- Project the congruence rows onto the short coordinate and its residue, retaining the
determinant of their two-dimensional congruence lattice. -/
theorem gramRows_projectionBound :
    ∃ C : ℝ, 0 < C ∧ ∀ (Q Q' a a' : ℕ) (A residueBound G t t' width : ℝ),
      0 < Q → 0 < Q' → a.Coprime Q → a'.Coprime Q' →
      0 < A → 0 ≤ residueBound → 0 < G → A < (Q' : ℝ) / (Q.gcd Q' : ℝ) →
      ((gramRows Q Q' a a' A residueBound G t t' width).card : ℝ) ≤
        C * (G + A * residueBound / Q) := by
  classical
  refine ⟨36, by norm_num, ?_⟩
  intro Q Q' a a' A residueBound G t t' width hQ hQ' _ ha' hA hB hG hsmall
  let rows := gramRows Q Q' a a' A residueBound G t t' width
  let L : ℤ := (a : ℤ) * Q'
  let enc (v : GramRow) : Fin 2 → ℤ := ![v 0, (v 2 - L * v 0) / (Q : ℤ)]
  let S := rows.image enc
  let b := Pi.basisFun ℤ (Fin 2)
  have hQZ : (Q : ℤ) ≠ 0 := by exact_mod_cast hQ.ne'
  have hQR : (0 : ℝ) < Q := Nat.cast_pos.mpr hQ
  have hgcd : (1 : ℝ) ≤ Q.gcd Q' := by
    exact_mod_cast Nat.gcd_pos_of_pos_left Q' hQ
  have hA' : A < (Q' : ℝ) :=
    hsmall.trans_le (div_le_self (Nat.cast_nonneg _) hgcd)
  have hData (v : GramRow) (hv : v ∈ rows) :
      0 < v 0 ∧ (A ≤ (v 1 : ℝ) ∧ (v 1 : ℝ) < 2 * A) ∧ |(v 0 : ℝ)| ≤ 2 * A ∧
        |(v 2 : ℝ)| ≤ residueBound ∧ (gramRowGcd v : ℝ) < G := by
    have hb₀ := (gramRows_coordinateBounds hA hv).1
    change v ∈ gramRows Q Q' a a' A residueBound G t t' width at hv
    unfold gramRows at hv
    obtain ⟨hbox, _, _, _, hg, _, _, _⟩ := Finset.mem_filter.mp hv
    have h₀ := Finset.mem_Ico.mp (by simpa using Fintype.mem_piFinset.mp hbox 0 :
      v 0 ∈ Ico ⌈A⌉ ⌈2 * A⌉)
    have h₁ := Finset.mem_Ico.mp (by simpa using Fintype.mem_piFinset.mp hbox 1 :
      v 1 ∈ Ico ⌈A⌉ ⌈2 * A⌉)
    have h₂ := Finset.mem_Icc.mp (by simpa using Fintype.mem_piFinset.mp hbox 2 :
      v 2 ∈ Icc (-⌊residueBound⌋) ⌊residueBound⌋)
    have hlo : -(⌊residueBound⌋ : ℝ) ≤ (v 2 : ℝ) := by exact_mod_cast h₂.1
    have hhi : (v 2 : ℝ) ≤ (⌊residueBound⌋ : ℝ) := by exact_mod_cast h₂.2
    exact ⟨(Int.ceil_pos.mpr hA).trans_le h₀.1, ⟨Int.ceil_le.mp h₁.1, Int.lt_ceil.mp h₁.2⟩,
      hb₀, abs_le.mpr ⟨by linarith only [hlo, Int.floor_le residueBound],
        hhi.trans (Int.floor_le _)⟩, hg⟩
  have hRecover (v : GramRow) (hv : v ∈ rows) : (Q : ℤ) * enc v 1 + L * v 0 = v 2 := by
    have hmod := gramRows_congruence hv
    obtain ⟨k, hk⟩ := hmod.symm.dvd
    have hdiv : (Q : ℤ) ∣ v 2 - L * v 0 := by
      refine ⟨(Q' : ℤ) * k - (a' : ℤ) * v 1, ?_⟩
      change v 2 - (L * v 0 - (a' : ℤ) * Q * v 1) = (Q : ℤ) * Q' * k at hk
      linear_combination hk
    change (Q : ℤ) * ((v 2 - L * v 0) / (Q : ℤ)) + L * v 0 = v 2
    rw [mul_comm (Q : ℤ), Int.ediv_mul_cancel hdiv, sub_add_cancel]
  have hInject (v w : GramRow) (hv : v ∈ rows) (hw : w ∈ rows)
      (h₀ : v 0 = w 0) (h₂ : v 2 = w 2) : v = w := by
    have hmod := (gramRows_congruence hv).sub (gramRows_congruence hw)
    obtain ⟨k, hk⟩ := hmod.dvd
    change (L * v 0 - (a' : ℤ) * Q * v 1) - (L * w 0 - (a' : ℤ) * Q * w 1) -
      (v 2 - w 2) = (Q : ℤ) * Q' * k at hk
    rw [h₀, h₂, sub_self] at hk
    have hdiv : (Q' : ℤ) ∣ (a' : ℤ) * (v 1 - w 1) := by
      refine ⟨-k, ?_⟩
      apply mul_left_cancel₀ hQZ
      linear_combination -hk
    have hcop : Int.gcd (Q' : ℤ) (a' : ℤ) = 1 := by
      rw [Int.gcd_natCast_natCast, Nat.gcd_comm]
      exact ha'.gcd_eq_one
    have hD := Int.dvd_of_dvd_mul_right_of_gcd_one hdiv hcop
    have h₁ : v 1 = w 1 := by
      by_contra hne
      have hle : (Q' : ℝ) ≤ |(v 1 : ℝ) - (w 1 : ℝ)| := by
        exact_mod_cast Int.le_abs_of_dvd (sub_ne_zero.mpr hne) hD
      have hV := (hData v hv).2.1
      have hW := (hData w hw).2.1
      have hlt : |(v 1 : ℝ) - (w 1 : ℝ)| < A :=
        abs_lt.mpr ⟨by linarith only [hV.1, hW.2], by linarith only [hW.1, hV.2]⟩
      exact hA'.not_ge (hle.trans hlt.le)
    funext i
    fin_cases i <;> assumption
  have hS : S.card = rows.card := by
    apply Finset.card_image_of_injOn
    intro v hv w hw heq
    have h₀ : v 0 = w 0 := congrFun heq 0
    apply hInject v w hv hw h₀
    rw [← hRecover v hv, ← hRecover w hw, heq, h₀]
  have hDet (v w : GramRow) (hv : v ∈ rows) (hw : w ∈ rows) :
      (Q : ℤ) * b.det ![enc v, enc w] = v 0 * w 2 - v 2 * w 0 := by
    change (Q : ℤ) * (Pi.basisFun ℤ (Fin 2)).det ![enc v, enc w] = _
    rw [Pi.basisFun_det_apply, Matrix.det_fin_two]
    change (Q : ℤ) * (v 0 * enc w 1 - enc v 1 * w 0) = _
    linear_combination v 0 * (hRecover w hw) - w 0 * (hRecover v hv)
  by_cases h : ∃ v : Fin 2 → (Fin 2 → ℤ), (∀ i, v i ∈ S) ∧ b.det v ≠ 0
  · obtain ⟨u, hu, _, hcard⟩ := card_le_det_of_spanning_rows b S h
    have hlift (i : Fin 2) : ∃ v ∈ rows, enc v = u i := Finset.mem_image.mp (hu i)
    choose v hv hvu using hlift
    have heq : (![enc (v 0), enc (v 1)] : Fin 2 → (Fin 2 → ℤ)) = u := by
      funext i
      fin_cases i
      · exact hvu 0
      · exact hvu 1
    have hdet := hDet (v 0) (v 1) (hv 0) (hv 1)
    rw [heq] at hdet
    have hVolume : (Q : ℝ) * |(b.det u : ℝ)| ≤ 4 * A * residueBound := by
      have hR : (Q : ℝ) * (b.det u : ℝ) =
          (v 0 0 : ℝ) * (v 1 2 : ℝ) - (v 0 2 : ℝ) * (v 1 0 : ℝ) := by exact_mod_cast hdet
      rw [← abs_of_pos hQR, ← abs_mul, hR]
      have hV₀ := hData (v 0) (hv 0)
      have hV₁ := hData (v 1) (hv 1)
      exact (abs_crossEntry_le hV₀.2.2.1 hV₁.2.2.2.1
        hV₀.2.2.2.1 hV₁.2.2.1).trans_eq (by ring)
    have hRows : (rows.card : ℝ) ≤ 9 * |(b.det u : ℝ)| := by
      rw [← hS, ← Int.cast_abs, ← Nat.cast_natAbs]
      have h' : S.card ≤ 9 * (b.det u).natAbs := by simpa using hcard
      exact_mod_cast h'
    have hDiv : (rows.card : ℝ) ≤ 36 * A * residueBound / Q := by
      apply (le_div_iff₀ hQR).mpr
      have h := mul_le_mul_of_nonneg_right hRows hQR.le
      nlinarith only [h, hVolume]
    change (rows.card : ℝ) ≤ _
    linarith only [hDiv, hG, show 36 * A * residueBound / (Q : ℝ) = 36 * (A * residueBound / Q) by ring]
  · have hMaps : Set.MapsTo gramRowGcd (rows : Set GramRow) (Icc 1 ⌊G⌋₊ : Finset ℕ) := by
      intro v hv
      have hpos := Int.natAbs_pos.mpr (hData v hv).1.ne'
      exact Finset.mem_Icc.mpr ⟨Nat.gcd_pos_of_pos_left _ hpos,
        Nat.le_floor (hData v hv).2.2.2.2.le⟩
    have hInj : Set.InjOn gramRowGcd (rows : Set GramRow) := by
      intro v hv w hw he
      have hzero : b.det ![enc v, enc w] = 0 := by
        by_contra hne
        refine h ⟨![enc v, enc w], ?_, hne⟩
        intro i
        fin_cases i
        · exact Finset.mem_image_of_mem _ hv
        · exact Finset.mem_image_of_mem _ hw
      have hcross := hDet v w hv hw
      rw [hzero, mul_zero, eq_comm, sub_eq_zero] at hcross
      have hcross' : w 0 * v 2 = v 0 * w 2 := by rw [mul_comm, hcross]
      have h₀ := gramRow_first_eq_of_equalGcd (hData v hv).1 (hData w hw).1 hcross' he
      have h₂ : v 2 = w 2 :=
        mul_left_cancel₀ (hData w hw).1.ne' (by simpa only [h₀] using hcross')
      exact hInject v w hv hw h₀ h₂
    have hcount : rows.card ≤ ⌊G⌋₊ := by
      simpa [Nat.card_Icc] using Finset.card_le_card_of_injOn gramRowGcd hMaps hInj
    have hRows : (rows.card : ℝ) ≤ G := (Nat.cast_le.mpr hcount).trans (Nat.floor_le hG.le)
    change (rows.card : ℝ) ≤ _
    linarith only [hRows, hG, show 0 ≤ A * residueBound / (Q : ℝ) by positivity]

set_option maxHeartbeats 700000 in
/-- The rank-two normal in (DLV-E9), with its first two components measured after the shear. -/
theorem gramRows_rankTwoNormal :
    ∃ C : ℝ, 0 < C ∧ ∀ (Q Q' a a' : ℕ) (A residueBound G t t' width : ℝ),
      0 < Q → 0 < Q' → 0 < A → 0 < width →
      let rows := gramRows Q Q' a a' A residueBound G t t' width
      rowRank rows = 2 →
      ∃ D₁ D₂ k : ℤ, (D₁ ≠ 0 ∨ D₂ ≠ 0 ∨ k ≠ 0) ∧ 0 ≤ k ∧
        (∀ v ∈ rows, D₁ * v 0 - D₂ * v 1 + k * v 2 = 0) ∧
        |(D₁ : ℝ) - t * k| ≤ C * A * width / rows.card ∧
        |(D₂ : ℝ) - t' * k| ≤ C * A * width / rows.card ∧
        (k : ℝ) ≤ C * A ^ 2 / rows.card ∧
        Int.ModEq ((Q : ℤ) * (Q' : ℤ)) D₁ (-k * (a : ℤ) * Q') ∧
        Int.ModEq ((Q : ℤ) * (Q' : ℤ)) D₂ (-k * (a' : ℤ) * Q) := by
  classical
  refine ⟨72, by norm_num, ?_⟩
  intro Q Q' a a' A residueBound G t t' width hQ hQ' hA _
  dsimp only
  intro hrank
  let rows := gramRows Q Q' a a' A residueBound G t t' width
  let p : ℤ := (Q : ℤ) * Q'
  let l : ℤ := (a : ℤ) * Q'
  let r : ℤ := (a' : ℤ) * Q
  let S := rows.image (gramEncodedRow p l r)
  let R := S.image (gramRowCast (R := ℚ))
  let N := Submodule.span ℤ (R : Set (Fin 3 → ℚ))
  let : Module.Finite ℤ N := Module.Finite.iff_fg.mpr (Submodule.fg_span R.finite_toSet)
  have hRankN : Module.finrank ℤ N = 2 := by
    rw [← Submodule.finrank_span_eq_finrank_span ℤ (A := ℚ) (R : Set (Fin 3 → ℚ))]
    change Module.finrank ℚ (Submodule.span ℚ ((S.image (gramRowCast (R := ℚ))) : Set (Fin 3 → ℚ))) = 2
    rw [Finset.coe_image, gramEncodedRows_finrank hQ hQ']
    exact hrank
  let b : Module.Basis (Fin 2) ℤ N := Module.finBasisOfFinrankEq ℤ N hRankN
  let lift : R ↪ N :=
    ⟨fun v => ⟨v.1, Submodule.subset_span v.2⟩,
      fun _ _ h => Subtype.ext (congrArg (fun z : N => (z : Fin 3 → ℚ)) h)⟩
  let T := R.attach.map lift
  have hT : (Subtype.val '' (T : Set N)) = (R : Set (Fin 3 → ℚ)) := by
    ext u
    constructor
    · rintro ⟨v, hv, rfl⟩
      obtain ⟨z, _, rfl⟩ := Finset.mem_map.mp hv
      exact z.2
    · intro hu
      exact ⟨lift ⟨u, hu⟩, Finset.mem_map.mpr ⟨_, Finset.mem_attach _ _, rfl⟩, rfl⟩
  have hSpan : Submodule.span ℤ (T : Set N) = ⊤ :=
    (Submodule.span_val_image_eq_iff _ _).mp (by rw [hT])
  obtain ⟨f, hf, hdet, hcard⟩ := card_le_det_of_spanning_rows b T
    (exists_int_det_ne_zero_of_span_eq_top b T hSpan)
  let det : ℤ := b.det f
  have hCard : T.card = rows.card := by
    change (R.attach.map lift).card = _
    rw [Finset.card_map, Finset.card_attach]
    change (S.image (gramRowCast (R := ℚ))).card = _
    rw [Finset.card_image_of_injOn]
    · exact gramEncodedRows_card
    · intro u _ v _ h
      funext i
      have hi : (u i : ℚ) = (v i : ℚ) := congrFun h i
      exact_mod_cast hi
  have hCount : (rows.card : ℝ) ≤ 9 * |(det : ℝ)| := by
    rw [← hCard, ← Int.cast_abs, ← Nat.cast_natAbs]
    have h : T.card ≤ 9 * det.natAbs := by simpa only [Fintype.card_fin, Nat.reducePow] using hcard
    exact_mod_cast h
  have hCount₀ : 0 < (rows.card : ℝ) := by
    rw [← hCard]
    exact Nat.cast_pos.mpr (Finset.card_pos.mpr ⟨f 0, hf 0⟩)
  let castAdd : GramRow →+ (Fin 3 → ℚ) :=
    { toFun := gramRowCast
      map_zero' := by funext i; simp [gramRowCast]
      map_add' := by intro x y; funext i; simp [gramRowCast] }
  have hInt (y : N) : ∃ z : GramRow, gramRowCast (R := ℚ) z = (y : Fin 3 → ℚ) := by
    have hSub : N ≤ LinearMap.range castAdd.toIntLinearMap := by
      apply Submodule.span_le.mpr
      intro u hu
      obtain ⟨z, _, hz⟩ := Finset.mem_image.mp hu
      exact ⟨z, hz⟩
    exact hSub y.2
  choose z hz using fun i : Fin 2 => hInt (b i)
  let w (i : Fin 2) := gramDecodedRow p l r (z i)
  let D := gramDecodedRow (p : ℚ) (l : ℚ) (r : ℚ)
  let Ψ : N →ₗ[ℤ] (Fin 3 → ℚ) := (D.restrictScalars ℤ).comp N.subtype
  have hw (i : Fin 2) : Ψ (b i) = gramRowCast (R := ℚ) (w i) := by
    change D ((b i : N) : Fin 3 → ℚ) = _
    rw [← hz i, cast_gramDecodedRow]
  have hRep (u : N) : Ψ u = (b.repr u 0) • Ψ (b 0) + (b.repr u 1) • Ψ (b 1) := by
    have h := congrArg Ψ (b.sum_repr u)
    simpa only [map_sum, Fin.sum_univ_two, map_add, map_smul] using h.symm
  have hRow (v : GramRow) (hv : v ∈ rows) (u : N)
      (heq : gramRowCast (R := ℚ) (gramEncodedRow p l r v) = (u : Fin 3 → ℚ)) (j : Fin 3) :
      v j = b.repr u 0 * w 0 j + b.repr u 1 * w 1 j := by
    have hd := gramDecodedRow_cast_encodedRow (R := ℚ) p l r v (gramRows_congruence hv)
    rw [heq] at hd
    have hd' : Ψ u = gramRowCast (R := ℚ) v := hd
    have h := hRep u
    rw [hd', hw 0, hw 1] at h
    have hh := congrFun h j
    simp only [← Int.cast_smul_eq_zsmul ℚ, Pi.add_apply, Pi.smul_apply, gramRowCast, smul_eq_mul] at hh
    exact_mod_cast hh
  let n : GramRow := crossProduct (w 0) (w 1)
  have hn : n ≠ 0 := by
    have hpZ : p ≠ 0 := mul_ne_zero (by omega) (by omega)
    have hp : (p : ℚ) ≠ 0 := by exact_mod_cast hpZ
    have hliZ : LinearIndependent ℤ (N.subtype ∘ b) :=
      b.linearIndependent.map' N.subtype (LinearMap.ker_eq_bot.mpr N.injective_subtype)
    have hliQ := (LinearIndependent.iff_fractionRing ℤ ℚ).mp hliZ
    have hliD := hliQ.map' D (LinearMap.ker_eq_bot.mpr (gramDecodedRow_injective hp))
    have hTwo : ![gramRowCast (R := ℚ) (w 0), gramRowCast (w 1)] = D ∘ N.subtype ∘ b := by
      funext i
      fin_cases i
      · exact (hw 0).symm
      · exact (hw 1).symm
    have hCross := crossProduct_ne_zero_iff_linearIndependent.mpr (hTwo.symm ▸ hliD)
    intro hz
    apply hCross
    have hh := congrArg (gramRowCast (R := ℚ)) hz
    have hzero : gramRowCast (R := ℚ) (0 : GramRow) = 0 := by
      funext i
      simp [gramRowCast]
    simpa only [n, cast_gramCrossProduct, hzero] using hh
  let sign : ℤ := if 0 ≤ n 2 then 1 else -1
  let D₁ := sign * n 0
  let D₂ := -(sign * n 1)
  let k := sign * n 2
  have hsign : sign ≠ 0 := by dsimp [sign]; split_ifs <;> norm_num
  have hsignR : |(sign : ℝ)| = 1 := by dsimp [sign]; split_ifs <;> norm_num
  have hk : 0 ≤ k := by
    dsimp [k, sign]
    split_ifs with hh
    · simpa using hh
    · simpa using (neg_nonneg.mpr (le_of_lt (not_le.mp hh)))
  have hNon : D₁ ≠ 0 ∨ D₂ ≠ 0 ∨ k ≠ 0 := by
    by_contra! h
    apply hn
    funext i
    fin_cases i
    · exact (mul_eq_zero.mp h.1).resolve_left hsign
    · exact (mul_eq_zero.mp (neg_eq_zero.mp h.2.1)).resolve_left hsign
    · exact (mul_eq_zero.mp h.2.2).resolve_left hsign
  have hOrth : ∀ v ∈ rows, D₁ * v 0 - D₂ * v 1 + k * v 2 = 0 := by
    intro v hv
    let u : N := ⟨gramRowCast (R := ℚ) (gramEncodedRow p l r v),
      Submodule.subset_span (Finset.mem_image_of_mem _ (Finset.mem_image_of_mem _ hv))⟩
    have h := hRow v hv u rfl
    have h₀ : w 0 0 * n 0 + w 0 1 * n 1 + w 0 2 * n 2 = 0 := by
      simpa only [dotProduct, Fin.sum_univ_three] using dot_self_cross (w 0) (w 1)
    have h₁ : w 1 0 * n 0 + w 1 1 * n 1 + w 1 2 * n 2 = 0 := by
      simpa only [dotProduct, Fin.sum_univ_three] using dot_cross_self (w 0) (w 1)
    rw [h 0, h 1, h 2]
    dsimp [D₁, D₂, k]
    linear_combination sign * (b.repr u 0) * h₀ + sign * (b.repr u 1) * h₁
  have hChosen (i : Fin 2) : ∃ v ∈ rows,
      gramRowCast (R := ℚ) (gramEncodedRow p l r v) = ((f i : N) : Fin 3 → ℚ) := by
    have hfi : ((f i : N) : Fin 3 → ℚ) ∈ R := by
      change ((f i : N) : Fin 3 → ℚ) ∈ (R : Set (Fin 3 → ℚ))
      rw [← hT]
      exact ⟨f i, hf i, rfl⟩
    obtain ⟨u, hu, hr⟩ := Finset.mem_image.mp hfi
    obtain ⟨v, hv, he⟩ := Finset.mem_image.mp hu
    exact ⟨v, hv, (congrArg (gramRowCast (R := ℚ)) he).trans hr⟩
  choose v hv hvf using hChosen
  let V (i : Fin 2) := gramShearedRow t t' (v i)
  let W (i : Fin 2) := gramShearedRow t t' (w i)
  let nR : Fin 3 → ℝ := crossProduct (W 0) (W 1)
  have hV (i : Fin 2) : V i = (b.repr (f i) 0 : ℝ) • W 0 + (b.repr (f i) 1 : ℝ) • W 1 :=
    gramShearedRow_of_combination t t' _ _ (hRow (v i) (hv i) (f i) (hvf i))
  have hDet : det = b.repr (f 0) 0 * b.repr (f 1) 1 - b.repr (f 1) 0 * b.repr (f 0) 1 := by
    change b.det f = _
    rw [Module.Basis.det_apply, Matrix.det_fin_two]
    rfl
  have hArea : crossProduct (V 0) (V 1) = (det : ℝ) • nR := by
    rw [hV 0, hV 1, hDet]
    funext i
    fin_cases i <;> simp [cross_apply, nR, Matrix.cons_val, Pi.add_apply, Pi.smul_apply, smul_eq_mul] <;> ring
  have hCoords (i : Fin 2) : |V i 0| ≤ 2 * A ∧ |V i 1| ≤ 2 * A ∧ |V i 2| ≤ width :=
    gramRows_coordinateBounds hA (hv i)
  have hArea₀ : |(det : ℝ)| * |nR 0| ≤ 4 * A * width := by
    rw [← abs_mul]
    have h := congrFun hArea 0
    change _ = (det : ℝ) * nR 0 at h
    rw [← h]
    exact (abs_crossEntry_le (hCoords 0).2.1 (hCoords 1).2.2
      (hCoords 0).2.2 (hCoords 1).2.1).trans_eq (by ring)
  have hArea₁ : |(det : ℝ)| * |nR 1| ≤ 4 * A * width := by
    rw [← abs_mul]
    have h := congrFun hArea 1
    change _ = (det : ℝ) * nR 1 at h
    rw [← h, cross_apply]
    change |V 0 2 * V 1 0 - V 0 0 * V 1 2| ≤ _
    rw [mul_comm (V 0 2), mul_comm (V 0 0)]
    exact (abs_crossEntry_le (hCoords 1).1 (hCoords 0).2.2
      (hCoords 1).2.2 (hCoords 0).1).trans_eq (by ring)
  have hArea₂ : |(det : ℝ)| * |nR 2| ≤ 8 * A ^ 2 := by
    rw [← abs_mul]
    have h := congrFun hArea 2
    change _ = (det : ℝ) * nR 2 at h
    rw [← h]
    exact (abs_crossEntry_le (hCoords 0).1 (hCoords 1).2.1
      (hCoords 0).2.1 (hCoords 1).1).trans_eq (by ring)
  have hScale (i : Fin 3) (B : ℝ) (h : |(det : ℝ)| * |nR i| ≤ B) :
      |nR i| ≤ 9 * B / (rows.card : ℝ) := by
    apply (le_div_iff₀ hCount₀).mpr
    have hh := mul_le_mul_of_nonneg_left hCount (abs_nonneg (nR i))
    nlinarith only [h, hh]
  have hForm₀ : nR 0 = (n 0 : ℝ) - t * (n 2 : ℝ) := by
    simp [nR, W, n, gramShearedRow, cross_apply, Matrix.cons_val]
    ring
  have hForm₁ : nR 1 = (n 1 : ℝ) + t' * (n 2 : ℝ) := by
    simp [nR, W, n, gramShearedRow, cross_apply, Matrix.cons_val]
    ring
  have hForm₂ : nR 2 = (n 2 : ℝ) := by
    simp [nR, W, n, gramShearedRow, cross_apply, Matrix.cons_val]
  refine ⟨D₁, D₂, k, hNon, hk, hOrth, ?_, ?_, ?_, ?_, ?_⟩
  · have hEq : (D₁ : ℝ) - t * (k : ℝ) = (sign : ℝ) * nR 0 := by
      rw [hForm₀]
      simp only [D₁, k, Int.cast_mul]
      ring
    rw [hEq, abs_mul, hsignR, one_mul]
    apply (hScale 0 _ hArea₀).trans
    apply div_le_div_of_nonneg_right _ hCount₀.le
    nlinarith only [show 0 ≤ A * width by positivity]
  · have hEq : (D₂ : ℝ) - t' * (k : ℝ) = -((sign : ℝ) * nR 1) := by
      rw [hForm₁]
      simp only [D₂, k, Int.cast_neg, Int.cast_mul]
      ring
    rw [hEq, abs_neg, abs_mul, hsignR, one_mul]
    apply (hScale 1 _ hArea₁).trans
    apply div_le_div_of_nonneg_right _ hCount₀.le
    nlinarith only [show 0 ≤ A * width by positivity]
  · have hEq : (k : ℝ) = |nR 2| := by
      rw [← abs_of_nonneg (show (0 : ℝ) ≤ k by exact_mod_cast hk), hForm₂]
      simp only [k, Int.cast_mul, abs_mul, hsignR, one_mul]
    rw [hEq]
    exact (hScale 2 _ hArea₂).trans_eq (by ring)
  · apply Int.modEq_iff_dvd.mpr
    refine ⟨-sign * (z 0 1 * z 1 2 - z 0 2 * z 1 1), ?_⟩
    rw [mul_assoc (-k) (a : ℤ)]
    change -k * l - D₁ = _
    simp [D₁, k, n, w, gramDecodedRow, cross_apply, Matrix.cons_val]
    ring
  · apply Int.modEq_iff_dvd.mpr
    refine ⟨sign * (z 0 2 * z 1 0 - z 0 0 * z 1 2), ?_⟩
    rw [mul_assoc (-k) (a' : ℤ)]
    change -k * r - D₂ = _
    simp [D₂, k, n, w, gramDecodedRow, cross_apply, Matrix.cons_val]
    ring
/-- Logarithmic deficit of the sample denominator block relative to the square-root scale. -/
def denominatorDeficit {x : Scale} {s : SamplingParameters} (samples : FareySamples x s) : ℝ :=
  1 / 2 - Real.log samples.blockScale / Real.log x.X
/-- The denominator deficit lies between zero and the saving permitted by the current height layer. -/
theorem denominatorDeficit_bounds {x : Scale} {s : SamplingParameters} (samples : FareySamples x s) :
    0 ≤ denominatorDeficit samples ∧ denominatorDeficit samples ≤ samples.layer.denominatorSaving := by
  have hX : 1 < x.X := by linarith [x.two_le]
  have hX₀ := zero_lt_one.trans hX
  have hlog := Real.log_pos hX
  have hR : 0 < x.sampleDenominatorCutoff samples.layer := Real.rpow_pos_of_pos hX₀ _
  have hQ := hR.trans_le samples.scale_ge
  have hlo := Real.log_le_log hR samples.scale_ge
  have hhi := Real.log_le_log hQ (samples.scale_le.trans x.D_le_sqrt)
  rw [Scale.sampleDenominatorCutoff, Real.log_rpow hX₀] at hlo
  rw [Real.sqrt_eq_rpow, Real.log_rpow hX₀] at hhi
  have hlo' : 1 / 2 - samples.layer.denominatorSaving ≤
      Real.log samples.blockScale / Real.log x.X := (le_div_iff₀ hlog).2 (by linarith)
  have hhi' : Real.log samples.blockScale / Real.log x.X ≤ 1 / 2 :=
    (div_le_iff₀ hlog).2 (by linarith)
  unfold denominatorDeficit
  exact ⟨by linarith, by linarith⟩
/-- Residual exponent combining the bilinear box deficit with the sample denominator deficit. -/
def residualExponent {x : Scale} {s : SamplingParameters} (samples : FareySamples x s) (b : BilinearBox) :
    ℝ :=
  max (-denominatorDeficit samples) (b.deficit x - 2 * denominatorDeficit samples)
/-- The short indices with prescribed gcd d with q. -/
def shortGcdLayer (b : BilinearBox) (d q : ℕ) : Finset ℕ :=
  b.shortIndices.filter (fun m => m.gcd q = d)
/-- The two short-variable multiples of the sampled circle frequencies are close at resolution X^ε/P. -/
def nearFrequencies {x : Scale} {s : SamplingParameters} (samples : FareySamples x s)
    (b : BilinearBox) (ε : ℝ) (q q' m m' : ℕ) : Prop :=
  ‖m • samples.point q - m' • samples.point q'‖ ≤ x.X ^ ε / b.P
/-- Count near pairs over a restricted set of short indices in a common gcd layer. -/
def nearPairCountOn {x : Scale} {s : SamplingParameters} (samples : FareySamples x s)
    (b : BilinearBox) (short : Finset ℕ) (d : ℕ) (ε : ℝ) : ℕ := by
  classical
  exact ∑ q ∈ samples.divisible d, ∑ q' ∈ samples.divisible d,
    ∑ m ∈ short.filter (fun m => m.gcd q = d),
      ((short.filter (fun m' => m'.gcd q' = d)).filter (nearFrequencies samples b ε q q' m)).card
/-- The near-pair count for all short indices of the box. -/
def nearPairCount {x : Scale} {s : SamplingParameters} (samples : FareySamples x s)
    (b : BilinearBox) (d : ℕ) (ε : ℝ) : ℕ :=
  nearPairCountOn samples b b.shortIndices d ε
/-- Shear produced by the first sample offset after clearing the two reduced denominators and gcd layer. -/
def gramShear {x : Scale} {s : SamplingParameters} (samples : FareySamples x s) (d q q' : ℕ) : ℝ :=
  ((q / d : ℕ) : ℝ) * (q' / d : ℕ) * d * samples.offset q
/-- Width of the sheared Gram row constraint after clearing the reduced denominators. -/
def gramShearedWidth (x : Scale) (b : BilinearBox) (ε : ℝ) (d q q' : ℕ) : ℝ :=
  ((q / d : ℕ) : ℝ) * (q' / d : ℕ) * x.X ^ ε / b.P

/-- Divide the complete congruence by (QQ') and remove its integer part on the circle. -/
private theorem norm_foldedPhase_le {x : Scale} {s : SamplingParameters} (samples : FareySamples x s)
    (d q q' k : ℕ) (n : ℤ) (hd : 0 < d) (hq : 0 < q) (hq' : 0 < q')
    (hdq : d ∣ q) (hdq' : d ∣ q')
    (hn : Int.ModEq (((q / d : ℕ) : ℤ) * ((q' / d : ℕ) : ℤ)) n
      (-(k : ℤ) * (samples.numerator q : ℤ) * ((q' / d : ℕ) : ℤ))) :
    ‖(d * k) • samples.point q‖ ≤
      |(n : ℝ) - gramShear samples d q q' * k| / (((q / d : ℕ) : ℝ) * (q' / d : ℕ)) := by
  let Q : ℝ := (q / d : ℕ)
  let Q' : ℝ := (q' / d : ℕ)
  have hQ : 0 < Q := Nat.cast_pos.mpr (Nat.div_pos (Nat.le_of_dvd hq hdq) hd)
  have hQ' : 0 < Q' := Nat.cast_pos.mpr (Nat.div_pos (Nat.le_of_dvd hq' hdq') hd)
  have hqR : (q : ℝ) = Q * d := by
    dsimp [Q]
    exact_mod_cast (Nat.div_mul_cancel hdq).symm
  have hdR : (0 : ℝ) < d := Nat.cast_pos.mpr hd
  obtain ⟨m, hm⟩ := hn.dvd
  have hmR : -(k : ℝ) * samples.numerator q * Q' - n = Q * Q' * m := by
    simpa only [Int.cast_sub, Int.cast_mul, Int.cast_neg, Int.cast_natCast, Q, Q'] using
      congrArg (fun z : ℤ => (z : ℝ)) hm
  let t := gramShear samples d q q'
  have ht : t = Q * Q' * d * samples.offset q := rfl
  have heq : (d : ℝ) * k * ((samples.numerator q : ℝ) / q + samples.offset q) =
      (t * k - n) / (Q * Q') - m := by
    rw [ht, hqR]
    field_simp [hQ.ne', hQ'.ne', hdR.ne']
    linear_combination -hmR
  have hm₀ : ((m : ℝ) : Circle) = 0 := (AddCircle.coe_eq_zero_iff (1 : ℝ)).2
    ⟨m, by simp [zsmul_eq_mul]⟩
  have hphase : (d * k) • samples.point q = (((t * k - n) / (Q * Q') : ℝ) : Circle) := by
    rw [FareySamples.point, arcPoint, rationalPoint, ← AddCircle.coe_add,
      ← AddCircle.coe_nsmul, nsmul_eq_mul, Nat.cast_mul, heq, AddCircle.coe_sub, hm₀, sub_zero]
  rw [hphase]
  exact (circle_norm_coe_le_abs _).trans_eq (by rw [abs_div, abs_of_pos (mul_pos hQ hQ'), abs_sub_comm])

/-- The smooth extension of the long-coordinate square has the kernel of the Gram matrix. -/
private theorem smoothLong_energy_le {ι : Type*} (x : Scale) (P : ℝ) (S : Finset ι)
    (m : ι → ℕ) (φ : ι → Circle) (a : ι → ℂ) :
    (∑ j ∈ Icc 1 ⌊3 * P⌋₊, ‖(longBoxWeight (j / P) : ℂ) *
        (∑ i ∈ S, a i * (x.damping (m i * j : ℕ) : ℂ) * frequency j (φ i))‖ ^ 2) ≤
      ∑ i ∈ S, ∑ l ∈ S, ‖a i‖ * ‖a l‖ * ‖gramKernel x P (m i) (m l) (φ i - φ l)‖ := by
  let J := Icc 1 ⌊3 * P⌋₊
  let w (j : ℕ) := longBoxWeight (j / P)
  let f (j : ℕ) (i : ι) : ℂ :=
    (w j : ℂ) * (a i * (x.damping (m i * j : ℕ) : ℂ) * frequency j (φ i))
  let U (j : ℕ) := ∑ i ∈ S, f j i
  let g (j : ℕ) (i l : ι) : ℂ :=
    ((w j ^ 2 * x.damping ((m i + m l) * j : ℕ) : ℝ) : ℂ) * frequency j (φ i - φ l)
  have hU (j : ℕ) : (w j : ℂ) * (∑ i ∈ S, a i * (x.damping (m i * j : ℕ) : ℂ) * frequency j (φ i)) =
      U j := by simp only [U, f, Finset.mul_sum]
  have hd (i l : ι) (j : ℕ) :
      x.damping (m i * j : ℕ) * x.damping (m l * j : ℕ) = x.damping ((m i + m l) * j : ℕ) := by
    rw [← x.damping_add, ← Nat.cast_add, ← Nat.add_mul]
  have hf (j : ℕ) (i l : ι) :
      f j i * conj (f j l) = a i * conj (a l) * g j i l := by
    simp only [f, g, map_mul, Complex.conj_ofReal, show conj (frequency (j : ℤ) (φ l)) =
      frequency (-(j : ℤ)) (φ l) from fourier_neg.symm, frequency_sub,
      Complex.ofReal_mul, Complex.ofReal_pow, ← hd i l j]
    ring
  change (∑ j ∈ J, ‖(w j : ℂ) * _‖ ^ 2) ≤ _
  simp_rw [hU]
  have hExp (j : ℕ) :
      U j * conj (U j) = ∑ i ∈ S, ∑ l ∈ S, a i * conj (a l) * g j i l := by
    simp only [U, map_sum, Finset.sum_mul, Finset.mul_sum, hf]
    exact Finset.sum_comm
  calc
    _ = (∑ j ∈ J, U j * conj (U j)).re := by
      rw [Complex.re_sum]
      simp only [Complex.mul_conj', ← Complex.ofReal_pow, Complex.ofReal_re]
    _ = (∑ i ∈ S, ∑ l ∈ S, a i * conj (a l) * gramKernel x P (m i) (m l) (φ i - φ l)).re := by
      simp only [hExp]
      rw [Finset.sum_comm]
      congr 1
      apply Finset.sum_congr rfl
      intro i _
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro l _
      change _ = a i * conj (a l) * (∑ j ∈ J, g j i l)
      exact (Finset.mul_sum _ _ _).symm
    _ ≤ _ := by
      simp only [Complex.re_sum]
      apply Finset.sum_le_sum
      intro i _
      apply Finset.sum_le_sum
      intro l _
      simpa only [norm_mul, Complex.norm_conj] using Complex.re_le_norm
        (a i * conj (a l) * gramKernel x P (m i) (m l) (φ i - φ l))
/-- At most 2M natural indices lie in the dyadic interval of scale M ≥ 1. -/
private theorem boxIndices_card_le (M : ℝ) (hM : 1 ≤ M) :
    ((Ico ⌈M⌉₊ ⌈2 * M⌉₊).card : ℝ) ≤ 2 * M := by
  have hsub : Ico ⌈M⌉₊ ⌈2 * M⌉₊ ⊆ Icc 1 ⌊2 * M⌋₊ := by
    intro j hj
    obtain ⟨hlo, hhi⟩ := Finset.mem_Ico.mp hj
    exact Finset.mem_Icc.mpr ⟨(Nat.ceil_pos.mpr (zero_lt_one.trans_le hM)).trans_le hlo,
      Nat.le_floor (Nat.lt_ceil.mp hhi).le⟩
  have hcard : (Ico ⌈M⌉₊ ⌈2 * M⌉₊).card ≤ ⌊2 * M⌋₊ := by
    simpa [Nat.card_Icc] using Finset.card_le_card hsub
  exact (Nat.cast_le.mpr hcard).trans (Nat.floor_le (by linarith))

/-- The number of near pairs of short frequencies, retaining the sample indices. -/
def gramNearPairCount {ι : Type*} (x : Scale) (S : Finset ι) (point : ι → Circle)
    (short : ι → Finset ℕ) (b : BilinearBox) (ε : ℝ) : ℕ := by
  classical
  exact ∑ i ∈ S.sigma short, ∑ j ∈ S.sigma short,
    if ‖i.2 • point i.1 - j.2 • point j.1‖ ≤ x.X ^ ε / b.P then 1 else 0

set_option maxHeartbeats 720000 in
/-- The dual Gram estimate for short supports on indexed sample points. -/
theorem gram_dualBound_on_points (ε : ℝ) (hε : 0 < ε) (A : ℕ) :
    ∃ η C : ℝ, 0 < η ∧ 0 < C ∧
      ∀ (x : Scale) {ι : Type*} (S : Finset ι) (point : ι → Circle)
        (short : ι → Finset ℕ) (b : BilinearBox) (c w : ℕ → ℂ),
        (∀ i ∈ S, short i ⊆ b.shortIndices) → (S.card : ℝ) ≤ 3 * x.X →
        b.productScale ≤ x.X * x.log ^ 2 → b.CoefficientsBounded c w (x.X ^ η) →
        (∑ i ∈ S, ‖b.sumOnShort x (short i) c w (point i)‖) ≤
          C * b.P * x.X ^ ε * Real.sqrt (gramNearPairCount x S point short b ε) + C * x.X ^ (-(A : ℝ)) := by
  classical
  let K := ⌈2 * ((A : ℝ) + 9) / ε⌉₊
  let η := min 1 (ε / 2)
  have hη : 0 < η := lt_min zero_lt_one (by positivity)
  obtain ⟨C₀, hC₀, hkernel⟩ := gramKernel_decay K
  let C := Real.sqrt (2 * C₀)
  have hC : 0 < C := Real.sqrt_pos.mpr (by positivity)
  refine ⟨η, 96 * C, hη, by positivity, ?_⟩
  intro x ι S point L b c w hShort hcardS hW hcw
  let I := S.sigma L
  let J := b.longIndices
  let J' := Icc 1 ⌊3 * b.P⌋₊
  let B := x.X ^ η
  let v (q : ι) := b.sumOnShort x (L q) c w (point q)
  let u (q : ι) : ℂ := if v q = 0 then 0 else conj (v q) / (‖v q‖ : ℂ)
  let φ (i : Σ _ : ι, ℕ) := i.2 • point i.1
  let a (i : Σ _ : ι, ℕ) := u i.1 * c i.2
  let F (j : ℕ) := ∑ i ∈ I, a i * (x.damping (i.2 * j : ℕ) : ℂ) * frequency j (φ i)
  let E := ∑ j ∈ J', ‖(longBoxWeight (j / b.P) : ℂ) * F j‖ ^ 2
  let T := ∑ q ∈ S, ‖v q‖
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hX : 0 < x.X := zero_lt_one.trans_le hX₁
  have hP : 0 < b.P := zero_lt_one.trans_le b.one_le_P
  have hB : 0 < B := Real.rpow_pos_of_pos hX _
  have hu (q : ι) : u q * v q = (‖v q‖ : ℂ) ∧ ‖u q‖ ≤ 1 := by
    by_cases hq : v q = 0
    · simp [u, hq]
    have hq₀ : ‖v q‖ ≠ 0 := (norm_ne_zero_iff.mpr hq)
    have hqC : (‖v q‖ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hq₀
    simp only [u, ite_eq_right hq]
    constructor
    · rw [div_mul_eq_mul_div, Complex.conj_mul', pow_two,
        mul_div_cancel_right₀ _ hqC]
    · simp [hq₀]
  have ha (i : Σ _ : ι, ℕ) (hi : i ∈ I) : ‖a i‖ ≤ B := by
    have hmi := hShort i.1 (Finset.mem_sigma.mp hi).1 (Finset.mem_sigma.mp hi).2
    change ‖u i.1 * c i.2‖ ≤ B
    rw [norm_mul]
    exact (mul_le_mul_of_nonneg_right (hu i.1).2 (norm_nonneg _)).trans (by simpa using hcw.1 _ hmi)
  have hlin : (T : ℂ) = ∑ j ∈ J, w j * F j := by
    have hf (q : ι) (m j : ℕ) : frequency (j : ℤ) (m • point q) =
        frequency (m * j : ℕ) (point q) := by
      rw [frequency, fourier_apply, ← natCast_zsmul, ← mul_smul, Nat.cast_mul, mul_comm (j : ℤ)]
      rfl
    change (↑(∑ q ∈ S, ‖v q‖) : ℂ) = _
    push_cast
    simp_rw [← (hu _).1]
    simp only [v, BilinearBox.sumOnShort, Finset.mul_sum]
    change (∑ q ∈ S, ∑ m ∈ L q, ∑ j ∈ J,
      u q * (c m * w j * (x.damping (m * j : ℕ) : ℂ) * frequency (m * j : ℕ) (point q))) = _
    simp_rw [F, Finset.mul_sum, I, Finset.sum_sigma, a, φ, hf]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro q _
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro m _
    apply Finset.sum_congr rfl
    intro j _
    ring
  have hJ (j : ℕ) (hj : j ∈ J) : j ∈ J' ∧ longBoxWeight (j / b.P) = 1 := by
    obtain ⟨hlo, hhi⟩ := Finset.mem_Ico.mp hj
    have hloR := Nat.ceil_le.mp hlo
    have hhiR := Nat.lt_ceil.mp hhi
    refine ⟨Finset.mem_Icc.mpr ⟨(Nat.ceil_pos.mpr hP).trans_le hlo,
      Nat.le_floor (hhiR.le.trans (by linarith))⟩, ?_⟩
    have hdiv₁ : 1 ≤ (j : ℝ) / b.P := (le_div_iff₀ hP).mpr (by simpa using hloR)
    have hdiv₂ : (j : ℝ) / b.P ≤ 2 := (div_le_iff₀ hP).mpr hhiR.le
    rw [longBoxWeight, Real.smoothTransition.one_of_one_le (by linarith : 1 ≤ 2 * ((j : ℝ) / b.P) - 1),
      Real.smoothTransition.one_of_one_le (by linarith : 1 ≤ 3 - (j : ℝ) / b.P), one_mul]
  have hE₀ : 0 ≤ E := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hT₀ : 0 ≤ T := Finset.sum_nonneg fun _ _ => norm_nonneg _
  have hT : T ^ 2 ≤ 2 * b.P * B ^ 2 * E := by
    have ht : T ≤ ∑ j ∈ J, ‖w j‖ * ‖F j‖ := by
      rw [← Complex.norm_of_nonneg hT₀, hlin]
      simpa only [norm_mul] using (norm_sum_le J (fun j => w j * F j))
    have hWsum : (∑ j ∈ J, ‖w j‖ ^ 2) ≤ 2 * b.P * B ^ 2 := by
      calc
        _ ≤ ∑ _ ∈ J, B ^ 2 := Finset.sum_le_sum (fun j hj =>
          pow_le_pow_left₀ (norm_nonneg _) (hcw.2 j hj) 2)
        _ ≤ _ := by
          rw [Finset.sum_const, nsmul_eq_mul]
          exact mul_le_mul_of_nonneg_right (boxIndices_card_le b.P b.one_le_P) (sq_nonneg _)
    have hFsum : (∑ j ∈ J, ‖F j‖ ^ 2) ≤ E := by
      calc
        _ = ∑ j ∈ J, ‖(longBoxWeight (j / b.P) : ℂ) * F j‖ ^ 2 :=
          Finset.sum_congr rfl fun j hj => by simp [(hJ j hj).2]
        _ ≤ _ := Finset.sum_le_sum_of_subset_of_nonneg
          (fun j hj => (hJ j hj).1) (fun j _ _ => sq_nonneg _)
    exact ((pow_le_pow_left₀ hT₀ ht 2).trans (Finset.sum_mul_sq_le_sq_mul_sq J _ _)).trans
      (mul_le_mul hWsum hFsum (Finset.sum_nonneg fun _ _ => sq_nonneg _) (by positivity))
  let n : ℝ := gramNearPairCount x S point L b ε
  let D := x.X ^ (ε * (K : ℝ) / 2)
  have hD : 0 < D := Real.rpow_pos_of_pos hX _
  have hDsq : D ^ 2 = (x.X ^ ε) ^ K := by
    simp only [D]
    rw [← Real.rpow_mul_natCast hX.le, ← Real.rpow_mul_natCast hX.le]
    congr 1
    push_cast
    ring
  let near (i l : Σ _ : ι, ℕ) := ‖φ i - φ l‖ ≤ x.X ^ ε / b.P
  have hn : (∑ i ∈ I, ∑ l ∈ I, if near i l then (1 : ℝ) else 0) = n := by
    push_cast [n, gramNearPairCount]
    rfl
  have hE : E ≤ C₀ * b.P * B ^ 2 * (n + (I.card : ℝ) ^ 2 / D ^ 2) := by
    have hpair (i l : Σ _ : ι, ℕ) :
        ‖gramKernel x b.P i.2 l.2 (φ i - φ l)‖ ≤
          C₀ * b.P * ((if near i l then 1 else 0) + (D ^ 2)⁻¹) := by
      refine (hkernel x b.P i.2 l.2 _ b.one_le_P).trans ?_
      rw [div_eq_mul_inv]
      apply mul_le_mul_of_nonneg_left _ (by positivity)
      by_cases h : near i l
      · rw [ite_eq_left h]
        have hbase : (1 : ℝ) ≤ 1 + b.P * ‖φ i - φ l‖ :=
          le_add_of_nonneg_right (mul_nonneg hP.le (norm_nonneg _))
        have hinv : ((1 + b.P * ‖φ i - φ l‖) ^ K)⁻¹ ≤ 1 :=
          inv_le_one_of_one_le₀ (one_le_pow₀ hbase)
        exact hinv.trans (le_add_of_nonneg_right (inv_nonneg.mpr (sq_nonneg _)))
      · rw [ite_eq_right h, zero_add, hDsq]
        have hbase : x.X ^ ε ≤ 1 + b.P * ‖φ i - φ l‖ := by
          have ht : x.X ^ ε / b.P < ‖φ i - φ l‖ := lt_of_not_ge h
          rw [div_lt_iff₀ hP] at ht
          linarith only [ht]
        exact (inv_le_inv₀ (by positivity) (by positivity)).mpr
          (pow_le_pow_left₀ (Real.rpow_nonneg hX.le _) hbase _)
    calc
      _ ≤ ∑ i ∈ I, ∑ l ∈ I, ‖a i‖ * ‖a l‖ * ‖gramKernel x b.P i.2 l.2 (φ i - φ l)‖ :=
        smoothLong_energy_le x b.P I (fun i => i.2) φ a
      _ ≤ ∑ i ∈ I, ∑ l ∈ I, C₀ * b.P * B ^ 2 * ((if near i l then 1 else 0) + (D ^ 2)⁻¹) := by
        apply Finset.sum_le_sum
        intro i hi
        apply Finset.sum_le_sum
        intro l hl
        calc
          _ ≤ B * B * (C₀ * b.P * ((if near i l then 1 else 0) + (D ^ 2)⁻¹)) :=
            mul_le_mul (mul_le_mul (ha i hi) (ha l hl) (norm_nonneg _) hB.le) (hpair i l)
              (norm_nonneg _) (by positivity)
          _ = _ := by ring
      _ = _ := by
        simp_rw [← Finset.mul_sum, Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul]
        rw [hn]
        ring
  have hNear : B ^ 2 ≤ x.X ^ ε := by
    rw [← Real.rpow_mul_natCast hX.le]
    apply Real.rpow_le_rpow_of_exponent_le hX₁
    norm_num only [Nat.cast_ofNat]
    linarith only [show η ≤ ε / 2 from min_le_right _ _]
  have hW₃ : b.productScale ≤ 4 * x.X ^ (3 : ℝ) := by
    have hlog : 0 ≤ x.log := Real.log_nonneg (by linarith [x.two_le])
    have hlog' : x.log ≤ 2 * x.X := Real.log_le_self (by positivity)
    calc
      _ ≤ x.X * x.log ^ 2 := hW
      _ ≤ x.X * (2 * x.X) ^ 2 := by gcongr
      _ = _ := by rw [Real.rpow_ofNat]; ring
  have hP₃ : b.P ≤ 4 * x.X ^ (3 : ℝ) :=
    (le_mul_of_one_le_left hP.le b.one_le_M).trans hW₃
  have hM₃ : b.M ≤ 4 * x.X ^ (3 : ℝ) :=
    (le_mul_of_one_le_right (zero_le_one.trans b.one_le_M) b.one_le_P).trans hW₃
  have hcardI : (I.card : ℝ) ≤ 24 * x.X ^ (4 : ℝ) := by
    have hcard : I.card ≤ S.card * b.shortIndices.card := by
      change (S.sigma L).card ≤ _
      rw [Finset.card_sigma]
      calc
        _ ≤ ∑ _ ∈ S, b.shortIndices.card := Finset.sum_le_sum (fun i hi => Finset.card_le_card (hShort i hi))
        _ = _ := by simp
    calc
      _ ≤ (S.card : ℝ) * b.shortIndices.card := by exact_mod_cast hcard
      _ ≤ (3 * x.X) * (2 * b.M) := mul_le_mul hcardS (boxIndices_card_le b.M b.one_le_M) (Nat.cast_nonneg _) (by positivity)
      _ ≤ (3 * x.X) * (2 * (4 * x.X ^ (3 : ℝ))) := by gcongr
      _ = _ := by rw [Real.rpow_ofNat, Real.rpow_ofNat]; ring
  have hB₂ : B ^ 2 ≤ x.X ^ (2 : ℝ) := by
    rw [← Real.rpow_mul_natCast hX.le]
    exact Real.rpow_le_rpow_of_exponent_le hX₁ (by
      norm_num only [Nat.cast_ofNat]; linarith only [show η ≤ 1 from min_le_left _ _])
  have hFar : b.P * B ^ 2 * (I.card : ℝ) / D ≤ 96 * x.X ^ (-(A : ℝ)) := by
    have hK : 2 * ((A : ℝ) + 9) / ε ≤ K := Nat.le_ceil _
    have hExp : (A : ℝ) + 9 ≤ ε * (K : ℝ) / 2 := by
      have := (div_le_iff₀ hε).mp hK
      linarith only [this]
    calc
      _ ≤ (4 * x.X ^ (3 : ℝ)) * x.X ^ (2 : ℝ) * (24 * x.X ^ (4 : ℝ)) / D := by gcongr
      _ = (96 * x.X ^ (9 : ℝ)) / D := by
        simp only [Real.rpow_ofNat]
        ring
      _ ≤ (96 * x.X ^ (9 : ℝ)) / x.X ^ ((A : ℝ) + 9) :=
        div_le_div_of_nonneg_left (by positivity) (by positivity) (Real.rpow_le_rpow_of_exponent_le hX₁ hExp)
      _ = _ := by
        rw [mul_div_assoc, ← Real.rpow_sub hX]
        congr 2
        ring
  have hcost : T ≤ C * b.P * B ^ 2 * (Real.sqrt n + (I.card : ℝ) / D) := by
    have hn₀ : 0 ≤ n := Nat.cast_nonneg _
    have hsq : (Real.sqrt n + (I.card : ℝ) / D) ^ 2 ≥ n + (I.card : ℝ) ^ 2 / D ^ 2 := by
      rw [add_sq, Real.sq_sqrt hn₀, div_pow]
      linarith only [mul_nonneg (mul_nonneg (by norm_num : (0 : ℝ) ≤ 2) (Real.sqrt_nonneg n))
        (div_nonneg (Nat.cast_nonneg I.card) hD.le)]
    apply (sq_le_sq₀ hT₀ (by positivity)).mp
    calc
      T ^ 2 ≤ (2 * b.P * B ^ 2) * (C₀ * b.P * B ^ 2 * (n + (I.card : ℝ) ^ 2 / D ^ 2)) :=
        hT.trans (mul_le_mul_of_nonneg_left hE (by positivity))
      _ ≤ (2 * b.P * B ^ 2) * (C₀ * b.P * B ^ 2 * (Real.sqrt n + (I.card : ℝ) / D) ^ 2) := by
        gcongr
      _ = _ := by
        rw [mul_pow, mul_pow, mul_pow, show C ^ 2 = 2 * C₀ from Real.sq_sqrt (by positivity)]
        ring
  change T ≤ _
  calc
    _ ≤ C * b.P * B ^ 2 * Real.sqrt n + C * (b.P * B ^ 2 * (I.card : ℝ) / D) :=
      hcost.trans_eq (by ring)
    _ ≤ C * b.P * x.X ^ ε * Real.sqrt n + C * (96 * x.X ^ (-(A : ℝ))) := by gcongr
    _ ≤ _ := by
      have hC' : C ≤ 96 * C := by linarith only [hC]
      rw [show C * (96 * x.X ^ (-(A : ℝ))) = 96 * C * x.X ^ (-(A : ℝ)) by ring]
      gcongr

/-- The near-pair count uses only the selected support of the short coefficients. -/
theorem gramLayer_dualBound_on (s : SamplingParameters) (ε : ℝ) (hε : 0 < ε) (A : ℕ) :
    ∃ η C : ℝ, 0 < η ∧ 0 < C ∧
      ∀ (x : Scale) (samples : FareySamples x s) (b : BilinearBox) (c w : ℕ → ℂ)
        (d : ℕ) (short : Finset ℕ),
        short ⊆ b.shortIndices →
        1 ≤ d → b.productScale ≤ x.X * x.log ^ 2 → b.CoefficientsBounded c w (x.X ^ η) →
        (∑ q ∈ samples.divisible d,
          ‖b.sumOnShort x (short.filter (fun m => m.gcd q = d)) c w (samples.point q)‖) ≤
          C * b.P * x.X ^ ε * Real.sqrt (nearPairCountOn samples b short d ε) + C * x.X ^ (-(A : ℝ)) := by
  classical
  obtain ⟨η, C, hη, hC, hGram⟩ := gram_dualBound_on_points ε hε A
  refine ⟨η, C, hη, hC, ?_⟩
  intro x samples b c w d short hShort _ hW hcw
  let S := samples.divisible d
  let L (q : ℕ) := short.filter (fun m => m.gcd q = d)
  have hX : 0 < x.X := by linarith [x.two_le]
  have hX₁ : 1 ≤ x.X := by linarith [x.two_le]
  have hcardS : (S.card : ℝ) ≤ x.X := by
    have hsub : S ⊆ Icc 1 x.D := by
      intro q hq
      obtain ⟨hlo, hhi, _⟩ := samples.bounds q (Finset.mem_filter.mp hq).1
      exact Finset.mem_Icc.mpr ⟨Nat.cast_pos.mp ((Real.rpow_pos_of_pos hX _).trans hlo), hhi⟩
    have hcard : S.card ≤ x.D := by simpa [Nat.card_Icc] using Finset.card_le_card hsub
    exact (Nat.cast_le.mpr hcard).trans (x.D_le_sqrt.trans (Real.sqrt_le_self_iff.mpr (Or.inr hX₁)))
  have hCount : gramNearPairCount x S samples.point L b ε = nearPairCountOn samples b short d ε := by
    simp_rw [gramNearPairCount, Finset.sum_sigma, nearPairCountOn]
    apply Finset.sum_congr rfl
    intro q _
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl (fun q' _ => Finset.sum_congr rfl fun m _ => ?_)
    change (∑ m' ∈ L q', if nearFrequencies samples b ε q q' m m' then (1 : ℕ) else 0) =
      ((L q').filter (nearFrequencies samples b ε q q' m)).card
    simp only [Finset.sum_boole, Nat.cast_id]
  rw [← hCount]
  exact hGram x S samples.point L b c w (fun i _ => (Finset.filter_subset _ _).trans hShort)
    (hcardS.trans (by linarith)) hW hcw
/-- Bound the sampled contribution of a gcd layer by the square root of its near-pair count and a rapidly decaying error. -/
theorem gramLayer_dualBound (s : SamplingParameters) (ε : ℝ) (hε : 0 < ε) (A : ℕ) :
    ∃ η C : ℝ, 0 < η ∧ 0 < C ∧
      ∀ (x : Scale) (samples : FareySamples x s) (b : BilinearBox) (c w : ℕ → ℂ) (d : ℕ),
        1 ≤ d → b.productScale ≤ x.X * x.log ^ 2 → b.CoefficientsBounded c w (x.X ^ η) →
        (∑ q ∈ samples.divisible d,
          ‖b.sumOnShort x (shortGcdLayer b d q) c w (samples.point q)‖) ≤
          C * b.P * x.X ^ ε * Real.sqrt (nearPairCount samples b d ε) + C * x.X ^ (-(A : ℝ)) := by
  obtain ⟨η, C, hη, hC, h⟩ := gramLayer_dualBound_on s ε hε A
  exact ⟨η, C, hη, hC, fun x samples b c w d =>
    h x samples b c w d b.shortIndices (Finset.Subset.refl _)⟩

set_option maxHeartbeats 480000 in
/-- Turn a near-frequency pair into an integer residue satisfying the Gram congruence and size conditions. -/ theorem nearFrequencies_residue (s : SamplingParameters) (ε : ℝ) (hε : 0 < ε) :
    ∃ C : ℝ, 0 < C ∧
      ∀ (x : Scale) (samples : FareySamples x s) (b : BilinearBox) (d q q' m m' : ℕ),
        1 ≤ d → q ∈ samples.divisible d → q' ∈ samples.divisible d →
        m ∈ shortGcdLayer b d q → m' ∈ shortGcdLayer b d q' →
        nearFrequencies samples b ε q q' m m' →
        ∃ h : ℤ, |(h : ℝ)| ≤ C * (b.M / (d : ℝ) ^ 2) *
            x.X ^ (residualExponent samples b + ε) ∧
          |(h : ℝ) + gramShear samples d q q' * (m / d : ℕ) -
            gramShear samples d q' q * (m' / d : ℕ)| ≤ gramShearedWidth x b ε d q q' ∧
          Int.ModEq (((q / d : ℕ) : ℤ) * ((q' / d : ℕ) : ℤ)) h
            (((m / d : ℕ) : ℤ) * (samples.numerator q : ℤ) * ((q' / d : ℕ) : ℤ) -
              ((m' / d : ℕ) : ℤ) * (samples.numerator q' : ℤ) * ((q / d : ℕ) : ℤ)) := by
  refine ⟨20, by norm_num, ?_⟩
  intro x samples b d q q' m m' hd hq hq' hm hm' hnear
  let Q : ℕ := q / d
  let Q' : ℕ := q' / d
  let u : ℕ := m / d
  let u' : ℕ := m' / d
  let a := samples.numerator q
  let a' := samples.numerator q'
  let p : ℝ := (Q : ℝ) * Q'
  let L : ℤ := (u : ℤ) * (a : ℤ) * (Q' : ℤ) - (u' : ℤ) * (a' : ℤ) * (Q : ℤ)
  let t := gramShear samples d q q'
  let t' := gramShear samples d q' q
  have hX : 0 < x.X := by linarith [x.two_le]
  have hX₁ : 1 < x.X := by linarith [x.two_le]
  have hd₀ : (0 : ℝ) < d := Nat.cast_pos.mpr hd
  have hP : 0 < b.P := zero_lt_one.trans_le b.one_le_P
  have hM : 0 < b.M := zero_lt_one.trans_le b.one_le_M
  have hD : (0 : ℝ) < x.D := Nat.cast_pos.mpr x.D_pos
  obtain ⟨hq, hdq⟩ := Finset.mem_filter.mp hq
  obtain ⟨hq', hdq'⟩ := Finset.mem_filter.mp hq'
  obtain ⟨hm, hdm⟩ := Finset.mem_filter.mp hm
  obtain ⟨hm', hdm'⟩ := Finset.mem_filter.mp hm'
  have hdqR : (Q : ℝ) * d = q := by exact_mod_cast Nat.div_mul_cancel hdq
  have hdq'R : (Q' : ℝ) * d = q' := by exact_mod_cast Nat.div_mul_cancel hdq'
  have hdmR : (u : ℝ) * d = m := by exact_mod_cast Nat.div_mul_cancel (hdm ▸ Nat.gcd_dvd_left m q)
  have hdm'R : (u' : ℝ) * d = m' := by exact_mod_cast Nat.div_mul_cancel (hdm' ▸ Nat.gcd_dvd_left m' q')
  have hR : 0 < samples.blockScale :=
    (Real.rpow_pos_of_pos hX _).trans_le samples.scale_ge
  obtain ⟨_, _, hqlo, hqhi, _, hβ⟩ := samples.bounds q hq
  obtain ⟨_, _, hq'lo, hq'hi, _, hβ'⟩ := samples.bounds q' hq'
  have hQ : (0 : ℝ) < Q := (mul_pos_iff_of_pos_right hd₀).mp (hdqR ▸ hR.trans_le hqlo)
  have hQ' : (0 : ℝ) < Q' := (mul_pos_iff_of_pos_right hd₀).mp (hdq'R ▸ hR.trans_le hq'lo)
  have hp : 0 < p := mul_pos hQ hQ'
  let θ := m • samples.point q - m' • samples.point q'
  let r := circleRepresentative θ
  let z : ℝ := (m : ℝ) * ((a : ℝ) / q + samples.offset q) -
    (m' : ℝ) * ((a' : ℝ) / q' + samples.offset q')
  have hz : (z : Circle) = θ := by
    simp only [z, θ, AddCircle.coe_sub, ← nsmul_eq_mul, AddCircle.coe_nsmul, AddCircle.coe_add,
      FareySamples.point, arcPoint, rationalPoint, a, a']
  have hz₀ : ((z - r : ℝ) : Circle) = 0 := by
    rw [AddCircle.coe_sub, hz]
    simp only [r, coe_circleRepresentative, sub_self]
  obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff (1 : ℝ)).mp hz₀
  have hnR : (n : ℝ) = z - r := by simpa [zsmul_eq_mul] using hn
  let h : ℤ := L - ((Q : ℤ) * (Q' : ℤ)) * n
  have hzP : z * p = (L : ℝ) + t * (u : ℝ) - t' * (u' : ℝ) := by
    simp only [z, p, L, Int.cast_sub, Int.cast_mul, Int.cast_natCast]
    change _ = _ + (Q : ℝ) * Q' * d * samples.offset q * u -
      (Q' : ℝ) * Q * d * samples.offset q' * u'
    rw [← hdqR, ← hdq'R, ← hdmR, ← hdm'R]
    field_simp [hQ.ne', hQ'.ne', hd₀.ne']
    ring
  have hwidth : |(h : ℝ) + t * (u : ℝ) - t' * (u' : ℝ)| ≤ gramShearedWidth x b ε d q q' := by
    have heq : (h : ℝ) + t * (u : ℝ) - t' * (u' : ℝ) = r * p := by
      simp only [h, Int.cast_sub, Int.cast_mul, Int.cast_natCast]
      change (L : ℝ) - p * (n : ℝ) + t * (u : ℝ) - t' * (u' : ℝ) = r * p
      rw [hnR]
      linear_combination -hzP
    rw [heq, abs_mul, abs_of_pos hp]
    simp only [r, abs_circleRepresentative]
    exact (mul_le_mul_of_nonneg_right hnear hp.le).trans_eq (by
      change (x.X ^ ε / b.P) * p = p * x.X ^ ε / b.P
      ring)
  refine ⟨h, ?_, hwidth, Int.modEq_iff_dvd.mpr ⟨n, ?_⟩⟩
  swap
  · change L - h = ((Q : ℤ) * (Q' : ℤ)) * n
    simp [h]
  let γ := denominatorDeficit samples
  let v := b.deficit x
  let e := residualExponent samples b
  have hblock : samples.blockScale = x.X ^ (1 / 2 - γ) := by
    rw [Real.rpow_def_of_pos hX, show 1 / 2 - γ = Real.log samples.blockScale / Real.log x.X by
      simp [γ, denominatorDeficit], mul_div_cancel₀ _ (Real.log_pos hX₁).ne', Real.exp_log hR]
  have hprod : x.X ^ (1 - v) ≤ b.productScale := by
    have hv : Real.log (x.X / b.productScale) / Real.log x.X ≤ v := le_max_right _ _
    apply (Real.log_le_log_iff (Real.rpow_pos_of_pos hX _) (mul_pos hM hP)).mp
    change (x.X ^ (1 - v)).log ≤ b.productScale.log
    rw [Real.log_rpow hX]
    have hW : 0 < b.productScale := mul_pos hM hP
    rw [Real.log_div hX.ne' hW.ne'] at hv
    nlinarith only [(div_le_iff₀ (Real.log_pos hX₁)).mp hv]
  have he : e = max (-γ) (v - 2 * γ) := rfl
  have hbase₁ : x.X ^ (-γ) ≤ x.X ^ (e + ε) :=
    Real.rpow_le_rpow_of_exponent_le hX₁.le
      ((he.symm ▸ le_max_left (-γ) (v - 2 * γ)).trans (le_add_of_nonneg_right hε.le))
  have hbase₂ : x.X ^ (v - 2 * γ + ε) ≤ x.X ^ (e + ε) :=
    Real.rpow_le_rpow_of_exponent_le hX₁.le
      (add_le_add_left (he.symm ▸ le_max_right (-γ) (v - 2 * γ)) _)
  have hmle : (m : ℝ) ≤ 2 * b.M := (Nat.lt_ceil.mp (Finset.mem_Ico.mp hm).2).le
  have hm'le : (m' : ℝ) ≤ 2 * b.M := (Nat.lt_ceil.mp (Finset.mem_Ico.mp hm').2).le
  have hpp : p * (d : ℝ) ^ 2 = q * q' := by
    rw [← hdqR, ← hdq'R]
    unfold p
    ring
  have hwidth' : gramShearedWidth x b ε d q q' ≤ 4 * (b.M / (d : ℝ) ^ 2) * x.X ^ (e + ε) := by
    change p * x.X ^ ε / b.P ≤ _
    have hqprod : (q : ℝ) * q' ≤ 4 * x.X ^ (1 - 2 * γ) := by
      calc
        _ ≤ (2 * samples.blockScale) * (2 * samples.blockScale) :=
          mul_le_mul hqhi.le hq'hi.le (Nat.cast_nonneg _) (by positivity)
        _ = 4 * (samples.blockScale * samples.blockScale) := by ring
        _ = _ := by
          rw [hblock, ← Real.rpow_add hX, show (1 / 2 - γ) + (1 / 2 - γ) = 1 - 2 * γ by ring]
    calc
      _ = ((q : ℝ) * q' * x.X ^ ε) / ((d : ℝ) ^ 2 * b.P) := by
        field_simp [hd₀.ne', hP.ne']
        rw [← hpp]
      _ ≤ (4 * x.X ^ (1 - 2 * γ) * x.X ^ ε) / ((d : ℝ) ^ 2 * b.P) := by gcongr
      _ = 4 * (b.M / (d : ℝ) ^ 2) *
          (x.X ^ (1 - v) / b.productScale) * x.X ^ (v - 2 * γ + ε) := by
        rw [show 1 - 2 * γ = (1 - v) + (v - 2 * γ) by ring, Real.rpow_add hX,
          show v - 2 * γ + ε = (v - 2 * γ) + ε by ring, Real.rpow_add hX]
        unfold BilinearBox.productScale
        field_simp [hd₀.ne', hP.ne', hM.ne']
      _ ≤ 4 * (b.M / (d : ℝ) ^ 2) * 1 * x.X ^ (e + ε) := by
        gcongr
        exact (div_le_one (mul_pos hM hP)).mpr hprod
      _ = _ := by ring
  have hblockD : samples.blockScale / x.D ≤ 2 * x.X ^ (-γ) := by
    have hsqrt := x.sqrt_le_two_mul_D
    rw [Real.sqrt_eq_rpow] at hsqrt
    apply (div_le_iff₀ hD).mpr
    rw [hblock, show 1 / 2 - γ = (1 / 2 : ℝ) + -γ by ring, Real.rpow_add hX]
    simpa only [mul_assoc, mul_comm (x.X ^ (-γ)) (x.D : ℝ)] using
      mul_le_mul_of_nonneg_right hsqrt (Real.rpow_nonneg hX.le (-γ))
  have hterm (q₁ q₂ m₁ : ℕ) (heq : (q₁ : ℝ) * q₂ = p * (d : ℝ) ^ 2)
      (hq₁ : 0 < (q₁ : ℝ)) (hq₂ : (q₂ : ℝ) ≤ 2 * samples.blockScale)
      (hm₁ : (m₁ : ℝ) ≤ 2 * b.M) (hβ₁ : |samples.offset q₁| ≤ x.dirichletRadius q₁) :
      |p * (m₁ : ℝ) * samples.offset q₁| ≤ 8 * (b.M / (d : ℝ) ^ 2) * x.X ^ (e + ε) := by
    rw [abs_mul, abs_of_nonneg (mul_nonneg hp.le (Nat.cast_nonneg _))]
    calc
      _ ≤ p * (m₁ : ℝ) * x.dirichletRadius q₁ := mul_le_mul_of_nonneg_left hβ₁ (by positivity)
      _ = ((q₂ : ℝ) * m₁ / (d : ℝ) ^ 2) / x.D := by
        rw [Scale.dirichletRadius]
        field_simp [hq₁.ne', hD.ne', hd₀.ne']
        linear_combination -(m₁ : ℝ) * heq
      _ ≤ ((2 * samples.blockScale) * (2 * b.M) / (d : ℝ) ^ 2) / x.D := by gcongr
      _ = 4 * (b.M / (d : ℝ) ^ 2) * (samples.blockScale / x.D) := by ring
      _ ≤ 4 * (b.M / (d : ℝ) ^ 2) * (2 * x.X ^ (e + ε)) := by gcongr; exact hblockD.trans (by gcongr)
      _ = _ := by ring
  have ht : t * (u : ℝ) = p * (m : ℝ) * samples.offset q := by
    change (Q : ℝ) * Q' * d * samples.offset q * u = (Q : ℝ) * Q' * m * samples.offset q
    rw [← hdmR]
    ring
  have ht' : t' * (u' : ℝ) = p * (m' : ℝ) * samples.offset q' := by
    change (Q' : ℝ) * Q * d * samples.offset q' * u' = (Q : ℝ) * Q' * m' * samples.offset q'
    rw [← hdm'R]
    ring
  calc
    |(h : ℝ)| ≤ |(h : ℝ) + t * (u : ℝ) - t' * (u' : ℝ)| + |t * (u : ℝ)| + |t' * (u' : ℝ)| := by
      have ht₁ := abs_add_le ((h : ℝ) + t * (u : ℝ) - t' * (u' : ℝ)) (t' * (u' : ℝ))
      have ht₂ := abs_sub ((h : ℝ) + t * (u : ℝ)) (t * (u : ℝ))
      rw [sub_add_cancel] at ht₁
      rw [add_sub_cancel_right] at ht₂
      linarith only [ht₁, ht₂]
    _ ≤ _ := by
      have hw := hwidth.trans hwidth'
      rw [ht, ht'] at hw
      rw [ht, ht']
      change _ ≤ 20 * (b.M / (d : ℝ) ^ 2) * x.X ^ (e + ε)
      linarith only [hw, hterm q q' m hpp.symm (hR.trans_le hqlo) hq'hi.le hmle hβ,
        hterm q' q m' ((mul_comm _ _).trans hpp.symm) (hR.trans_le hq'lo) hqhi.le hm'le hβ']
/-- Row gcd cutoff allowing for the box deficit and the residual denominator exponent. -/
def rowGcdCutoff {x : Scale} {s : SamplingParameters} (samples : FareySamples x s) (b : BilinearBox) :
    ℝ :=
  x.X ^ (max 0 (s.delta + residualExponent samples b - 2 * b.deficit x) + s.sigma / 4)
/-- Required row count measured in units of the squared sample height divided by P². -/
def gramBudget (x : Scale) {s : SamplingParameters} (layer : HeightLayer s) (b : BilinearBox) : ℝ :=
  (x.sampleHeight layer / b.P) ^ 2
/-- Count admissible rows for a pair of sample denominators in a rank-two configuration. -/
def rankTwoRowCount {x : Scale} {s : SamplingParameters} (samples : FareySamples x s) (b : BilinearBox)
    (d : ℕ) (residueBound ε : ℝ) (q q' : ℕ) : ℕ := by
  classical
  let rows := gramRows (q / d) (q' / d) (samples.numerator q) (samples.numerator q')
    (b.M / d) residueBound (rowGcdCutoff samples b)
    (gramShear samples d q q') (gramShear samples d q' q) (gramShearedWidth x b ε d q q')
  exact if rowRank rows = 2 ∧ gramBudget x samples.layer b * x.X ^ (-s.sigma / 4) ≤ (rows.card : ℝ)
    then rows.card else 0
/-- Sum the rank-two row counts over pairs of denominators in the gcd layer. -/
def rankTwoRowsInLayer {x : Scale} {s : SamplingParameters} (samples : FareySamples x s)
    (b : BilinearBox) (d : ℕ) (residueBound ε : ℝ) : ℕ :=
  ∑ q ∈ samples.divisible d, ∑ q' ∈ samples.divisible d,
    rankTwoRowCount samples b d residueBound ε q q'

set_option maxHeartbeats 520000 in
/-- Convert the sheared rank-two normal into simultaneous bounds at the two actual sample phases. -/
theorem rankTwoActualPhases_atCutoff (s : SamplingParameters) (ε : ℝ) (hε : 0 < ε) :
    ∃ η₀ C X₀ : ℝ, 0 < η₀ ∧ 0 < C ∧ 2 ≤ X₀ ∧
      ∀ (η : ℝ), 0 < η → η ≤ η₀ → ∀ (x : Scale) (samples : FareySamples x s) (b : BilinearBox)
        (d q q' : ℕ) (residueBound relativeCount : ℝ),
        X₀ ≤ x.X → 1 ≤ d → (d : ℝ) ≤ gcdLayerCutoff x s →
        q ∈ samples.divisible d → q' ∈ samples.divisible d →
        b.productScale ≤ x.X * x.log ^ 2 → 0 < relativeCount →
        let J := rankTwoRowCount samples b d residueBound η q q'
        0 < J → relativeCount * gramBudget x samples.layer b ≤ (J : ℝ) →
        ∃ k : ℕ, 0 < k ∧
          (k : ℝ) ≤ C * x.X ^ (1 / 2 + samples.layer.a - 2 * b.deficit x + ε) /
            ((d : ℝ) ^ 2 * relativeCount) ∧
          max ‖(d * k) • samples.point q‖ ‖(d * k) • samples.point q'‖ ≤
            C * x.X ^ (-1 / 2 + samples.layer.a - b.deficit x + ε) / ((d : ℝ) * relativeCount) := by
  obtain ⟨C, hC, hNormal⟩ := gramRows_rankTwoNormal
  let η₀ := min (ε / 3) (s.sigma / 4)
  let ζ := min (ε / 3) (1 / 8 : ℝ)
  have hη₀ : 0 < η₀ := lt_min (by positivity) (by linarith [s.sigma_pos])
  have hζ : 0 < ζ := lt_min (by positivity) (by norm_num)
  have hζsmall : ζ ≤ 1 / 8 := min_le_right _ _
  have hζε : 2 * ζ ≤ ε := by linarith [min_le_left (ε / 3) (1 / 8 : ℝ)]
  obtain ⟨X₁, hX₁, hlogPower⟩ := Scale.eventually_log_pow_le_rpow 2 ζ hζ
  have hsmall : ∀ᶠ X : ℝ in Filter.atTop, C * X ^ (-(1 / 4 : ℝ)) < 1 :=
    (((tendsto_rpow_neg_atTop (by norm_num : (0 : ℝ) < 1 / 4)).const_mul C).eventually_lt_const
      (by simp : C * 0 < 1))
  obtain ⟨X₂, hX₂⟩ := Filter.eventually_atTop.mp hsmall
  refine ⟨η₀, C, max X₁ (max X₂ (Real.exp 1)), hη₀, hC, hX₁.trans (le_max_left _ _), ?_⟩
  intro η _ hηle x samples b d q q' residueBound relativeCount hx hd _ hq hq' hW hRelativePos
  have hησ : η ≤ s.sigma / 4 := hηle.trans (min_le_right _ _)
  have hηε : η ≤ ε / 3 := hηle.trans (min_le_left _ _)
  have hηζε : η + ζ ≤ ε := by linarith [min_le_left (ε / 3) (1 / 8 : ℝ)]
  dsimp only
  let Q := q / d
  let Q' := q' / d
  let p := (Q : ℝ) * (Q' : ℝ)
  let width := gramShearedWidth x b η d q q'
  let rows := gramRows Q Q' (samples.numerator q) (samples.numerator q')
    (b.M / d) residueBound (rowGcdCutoff samples b)
    (gramShear samples d q q') (gramShear samples d q' q) width
  have hCount : rankTwoRowCount samples b d residueBound η q q' =
      if rowRank rows = 2 ∧ gramBudget x samples.layer b * x.X ^ (-s.sigma / 4) ≤ (rows.card : ℝ)
        then rows.card else 0 := rfl
  rw [hCount]
  split_ifs with hRank
  swap
  · exact fun h => (Nat.lt_irrefl _ h).elim
  intro hJ hRelative
  let J : ℝ := rows.card
  let H₂ := x.sampleHeight samples.layer ^ 2
  let v := b.deficit x
  let a := samples.layer.a
  have hd₀ : 0 < d := hd
  have hdR : (0 : ℝ) < d := Nat.cast_pos.mpr hd₀
  obtain ⟨hqS, hdq⟩ := Finset.mem_filter.mp hq
  obtain ⟨hq'S, hdq'⟩ := Finset.mem_filter.mp hq'
  have hX : 0 < x.X := by linarith [x.two_le]
  have hXge : 1 ≤ x.X := by linarith [x.two_le]
  have hR : 0 < x.sampleDenominatorCutoff samples.layer := Real.rpow_pos_of_pos hX _
  have hq₀ : 0 < q := Nat.cast_pos.mp (hR.trans (samples.bounds _ hqS).1)
  have hq'₀ : 0 < q' := Nat.cast_pos.mp (hR.trans (samples.bounds _ hq'S).1)
  have hQ : 0 < Q := Nat.div_pos (Nat.le_of_dvd hq₀ hdq) hd₀
  have hQ' : 0 < Q' := Nat.div_pos (Nat.le_of_dvd hq'₀ hdq') hd₀
  have hp : 0 < p := mul_pos (Nat.cast_pos.mpr hQ) (Nat.cast_pos.mpr hQ')
  have hM : 0 < b.M := by linarith [b.one_le_M]
  have hP : 0 < b.P := by linarith [b.one_le_P]
  have hJ₀ : 0 < J := Nat.cast_pos.mpr hJ
  have hw : 0 < width := div_pos (mul_pos hp (Real.rpow_pos_of_pos hX _)) hP
  have hwEq : width = p * x.X ^ η / b.P := rfl
  have hH₂ : H₂ = x.X ^ (3 / 2 - a) := x.sampleHeight_sq _
  have hH₂₀ : 0 < H₂ := hH₂.symm ▸ Real.rpow_pos_of_pos hX _
  obtain ⟨D₁, D₂, k, hNormal₀, hk₀, _, hD₁, hD₂, hk, hMod₁, hMod₂⟩ :=
    hNormal Q Q' (samples.numerator q) (samples.numerator q') (b.M / d) residueBound
      (rowGcdCutoff samples b) (gramShear samples d q q') (gramShear samples d q' q) width
      hQ hQ' (div_pos hM hdR) hw hRank.1
  have hlog : 1 ≤ x.log := by
    have h := (le_max_right X₂ (Real.exp 1)).trans ((le_max_right X₁ _).trans hx)
    unfold Scale.log
    simpa only [Real.log_exp] using Real.log_le_log (Real.exp_pos 1) (by linarith : Real.exp 1 ≤ 2 * x.X)
  have hWPower : b.productScale ≤ x.X ^ (1 - v + ζ) := by
    rw [Real.rpow_add hX]
    exact (b.productScale_le_rpow x hlog hW).trans (mul_le_mul_of_nonneg_left
      (hlogPower x ((le_max_left X₁ _).trans hx)) (Real.rpow_nonneg hX.le _))
  have hPay (w : ℝ) (h : w * gramBudget x samples.layer b ≤ J) : w * H₂ ≤ J * b.P ^ 2 := by
    have hBudget : gramBudget x samples.layer b = H₂ / b.P ^ 2 := div_pow _ _ _
    rw [hBudget, ← mul_div_assoc] at h
    exact (div_le_iff₀ (sq_pos_of_pos hP)).mp h
  have hNormDiv (D t : ℝ) (h : |D - t * (k : ℝ)| ≤ C * (b.M / d) * width / J) :
      |D - t * (k : ℝ)| / p ≤ C * ((b.M / d) * x.X ^ η / (b.P * J)) := by
    calc
      _ ≤ (C * (b.M / d) * width / J) / p := div_le_div_of_nonneg_right h hp.le
      _ = _ := by rw [hwEq]; field_simp [hdR.ne', hP.ne', hJ₀.ne', hp.ne']
  have hPhaseBound (w : ℝ) (hw₀ : 0 < w) (h : w * gramBudget x samples.layer b ≤ J) :
      C * ((b.M / d) * x.X ^ η / (b.P * J)) ≤
        C * x.X ^ (-1 / 2 + a - v + η + ζ) / ((d : ℝ) * w) := by
    have hDen : 0 < (d : ℝ) * (w * H₂) := mul_pos hdR (mul_pos hw₀ hH₂₀)
    have hDen' := mul_le_mul_of_nonneg_left (hPay w h) hdR.le
    calc
      _ = C * (b.productScale * x.X ^ η / ((d : ℝ) * (J * b.P ^ 2))) := by
        unfold BilinearBox.productScale
        field_simp [hdR.ne', hP.ne', hJ₀.ne']
      _ ≤ C * (x.X ^ (1 - v + ζ) * x.X ^ η / ((d : ℝ) * (w * H₂))) := by
        apply mul_le_mul_of_nonneg_left _ hC.le
        exact div_le_div₀ (by positivity) (mul_le_mul_of_nonneg_right hWPower (by positivity)) hDen hDen'
      _ = _ := by
        rw [hH₂, show -1 / 2 + a - v + η + ζ = (1 - v + ζ) + η - (3 / 2 - a) by ring,
          Real.rpow_sub hX ((1 - v + ζ) + η) (3 / 2 - a), Real.rpow_add hX (1 - v + ζ) η]
        simp only [div_eq_mul_inv, mul_inv_rev]
        ring
  have hPhaseSmall : C * ((b.M / d) * x.X ^ η / (b.P * J)) < 1 := by
    have hpay₀ : x.X ^ (-s.sigma / 4) * gramBudget x samples.layer b ≤ J :=
      by simpa only [mul_comm] using hRank.2
    have h := hPhaseBound _ (Real.rpow_pos_of_pos hX _) hpay₀
    have hv : 0 ≤ v := le_max_left _ _
    have ha : a ≤ s.delta := samples.layer.a_le_delta
    have hExp : -1 / 2 + a - v + η + ζ - (-s.sigma / 4) ≤ -(1 / 4 : ℝ) := by
      linarith [s.sigma_gap, s.sigma_pos]
    apply h.trans_lt
    calc
      _ = C * x.X ^ (-1 / 2 + a - v + η + ζ - (-s.sigma / 4)) / (d : ℝ) := by
        rw [Real.rpow_sub hX]
        field_simp
      _ ≤ C * x.X ^ (-(1 / 4 : ℝ)) := by
        have hd₁ : (1 : ℝ) ≤ d := by exact_mod_cast hd
        exact (div_le_self (by positivity) hd₁).trans (mul_le_mul_of_nonneg_left
          (Real.rpow_le_rpow_of_exponent_le hXge hExp) hC.le)
      _ < 1 := hX₂ _ ((le_max_left X₂ _).trans ((le_max_right X₁ _).trans hx))
  have hkPos : 0 < k := by
    by_contra! hle
    have hkZero : k = 0 := le_antisymm hle hk₀
    have hZero (D : ℤ) (hdiv : ((Q : ℤ) * (Q' : ℤ)) ∣ D) (hAbs : |(D : ℝ)| / p < 1) : D = 0 := by
      by_contra hne
      have hNat := Int.natAbs_le_of_dvd_ne_zero hdiv hne
      have hAbs' : p ≤ |(D : ℝ)| := by
        have hCast : (((Int.natAbs ((Q : ℤ) * (Q' : ℤ))) : ℕ) : ℝ) ≤ (D.natAbs : ℝ) :=
          Nat.cast_le.mpr hNat
        simpa [Int.natAbs_mul, Nat.cast_natAbs, Int.cast_abs, p] using hCast
      exact (not_le_of_gt ((div_lt_iff₀ hp).mp hAbs)) (by simpa using hAbs')
    have h₁ := (hNormDiv D₁ (gramShear samples d q q') hD₁).trans_lt hPhaseSmall
    have h₂ := (hNormDiv D₂ (gramShear samples d q' q) hD₂).trans_lt hPhaseSmall
    have hD₁' := hZero D₁ (Int.modEq_zero_iff_dvd.mp (by simpa [hkZero] using hMod₁))
      (by simpa [hkZero] using h₁)
    have hD₂' := hZero D₂ (Int.modEq_zero_iff_dvd.mp (by simpa [hkZero, mul_comm] using hMod₂))
      (by simpa [hkZero] using h₂)
    exact hNormal₀.elim (fun h => h hD₁') (fun h => h.elim (fun h => h hD₂') (fun h => h hkZero))
  let kNat := k.toNat
  have hkCast : (kNat : ℤ) = k := Int.toNat_of_nonneg hk₀
  have hkReal : (kNat : ℝ) = (k : ℝ) := by exact_mod_cast hkCast
  refine ⟨kNat, by exact_mod_cast (show 0 < (kNat : ℤ) from hkCast.symm ▸ hkPos), ?_, ?_⟩
  · have hDen : 0 < (d : ℝ) ^ 2 * (relativeCount * H₂) :=
      mul_pos (sq_pos_of_pos hdR) (mul_pos hRelativePos hH₂₀)
    have hDen' := mul_le_mul_of_nonneg_left (hPay relativeCount hRelative) (sq_nonneg (d : ℝ))
    calc
      _ = (k : ℝ) := hkReal
      _ ≤ C * (b.M / d) ^ 2 / J := hk
      _ = C * (b.productScale ^ 2 / ((d : ℝ) ^ 2 * (J * b.P ^ 2))) := by
        unfold BilinearBox.productScale
        field_simp [hdR.ne', hP.ne', hJ₀.ne']
      _ ≤ C * ((x.X ^ (1 - v + ζ)) ^ 2 / ((d : ℝ) ^ 2 * (relativeCount * H₂))) := by
        apply mul_le_mul_of_nonneg_left _ hC.le
        apply div_le_div₀ (by positivity) (pow_le_pow_left₀ (by unfold BilinearBox.productScale; positivity) hWPower 2) hDen hDen'
      _ = C * x.X ^ (1 / 2 + a - 2 * v + 2 * ζ) / ((d : ℝ) ^ 2 * relativeCount) := by
        rw [hH₂, ← Real.rpow_mul_natCast hX.le,
          show 1 / 2 + a - 2 * v + 2 * ζ = (1 - v + ζ) * (2 : ℕ) - (3 / 2 - a) by push_cast; ring,
          Real.rpow_sub hX ((1 - v + ζ) * (2 : ℕ)) (3 / 2 - a)]
        simp only [div_eq_mul_inv, mul_inv_rev]
        ring
      _ ≤ _ := by
        apply div_le_div_of_nonneg_right _ (by positivity)
        exact mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hXge (by linarith)) hC.le
  · have h₁ := norm_foldedPhase_le samples d q q' kNat D₁ hd₀ hq₀ hq'₀ hdq hdq' (by simpa only [hkCast] using hMod₁)
    have h₂ := norm_foldedPhase_le samples d q' q kNat D₂ hd₀ hq'₀ hq₀ hdq' hdq
      (by rw [hkCast, mul_comm (((q' / d : ℕ) : ℤ))]; exact hMod₂)
    apply le_trans (max_le ?_ ?_) ((hPhaseBound relativeCount hRelativePos hRelative).trans ?_)
    · exact h₁.trans (by simpa only [hkReal] using hNormDiv D₁ (gramShear samples d q q') hD₁)
    · refine h₂.trans ?_
      rw [hkReal, mul_comm (((q' / d : ℕ) : ℝ))]
      exact hNormDiv D₂ (gramShear samples d q' q) hD₂
    · apply div_le_div_of_nonneg_right _ (by positivity)
      exact mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hXge (by linarith)) hC.le
/-- A sufficiently populated rank-two configuration gives a short common multiple with both sampled phases close to zero. -/
theorem rankTwoActualPhases (s : SamplingParameters) (ε : ℝ) (hε : 0 < ε) :
    ∃ η C X₀ : ℝ, 0 < η ∧ 0 < C ∧ 2 ≤ X₀ ∧
      ∀ (x : Scale) (samples : FareySamples x s) (b : BilinearBox)
        (d q q' : ℕ) (residueBound relativeCount : ℝ),
        X₀ ≤ x.X → 1 ≤ d → (d : ℝ) ≤ gcdLayerCutoff x s →
        q ∈ samples.divisible d → q' ∈ samples.divisible d →
        b.productScale ≤ x.X * x.log ^ 2 → b.deficit x ≤ s.delta + s.sigma →
        b.middleScale x s → 0 < relativeCount →
        let J := rankTwoRowCount samples b d residueBound η q q'
        0 < J → relativeCount * gramBudget x samples.layer b ≤ (J : ℝ) →
        ∃ k : ℕ, 0 < k ∧
          (k : ℝ) ≤ C * x.X ^ (1 / 2 + samples.layer.a - 2 * b.deficit x + ε) /
            ((d : ℝ) ^ 2 * relativeCount) ∧
          max ‖(d * k) • samples.point q‖ ‖(d * k) • samples.point q'‖ ≤
            C * x.X ^ (-1 / 2 + samples.layer.a - b.deficit x + ε) / ((d : ℝ) * relativeCount) := by
  obtain ⟨η, C, X₀, hη, hC, hX₀, h⟩ := rankTwoActualPhases_atCutoff s ε hε
  refine ⟨η, C, X₀, hη, hC, hX₀, ?_⟩
  intro x samples b d q q' B level hx hd hd' hq hq' hW _ _ hLevel
  exact h η hη le_rfl x samples b d q q' B level hx hd hd' hq hq' hW hLevel

/-- Recover the denominator block scale from its logarithmic deficit. -/
theorem denominatorDeficit_scale {x : Scale} {s : SamplingParameters} (samples : FareySamples x s) :
    samples.blockScale = x.X ^ (1 / 2 - denominatorDeficit samples) := by
  have hX : 1 < x.X := by linarith [x.two_le]
  have hp := zero_lt_one.trans hX
  have hR : 0 < samples.blockScale := (Real.rpow_pos_of_pos hp _).trans_le samples.scale_ge
  rw [Real.rpow_def_of_pos hp, show 1 / 2 - denominatorDeficit samples =
    Real.log samples.blockScale / Real.log x.X by simp [denominatorDeficit],
    mul_div_cancel₀ _ (Real.log_pos hX).ne', Real.exp_log hR]

set_option maxHeartbeats 800000 in
/-- A level of rank-two row counts, with a common relative size between level and 2λ. -/
theorem rankTwo_rowSumAtLevel (s : SamplingParameters) (ε : ℝ) (hε : 0 < ε) :
    ∃ η₀ : ℝ, 0 < η₀ ∧ ∀ C₁ : ℝ, 0 < C₁ →
      ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧
        ∀ (η : ℝ) (x : Scale) (samples : FareySamples x s) (b : BilinearBox)
          (d q : ℕ) (residueBound level : ℝ) (partners : Finset ℕ),
          0 < η → η ≤ η₀ → X₀ ≤ x.X → 1 ≤ d → (d : ℝ) ≤ gcdLayerCutoff x s →
          q ∈ samples.divisible d → partners ⊆ samples.divisible d →
          b.productScale ≤ x.X * x.log ^ 2 → FoldedSampleBound samples η C₁ →
          x.X ^ (-s.sigma / 4) ≤ level →
          (∀ q' ∈ partners, let J := rankTwoRowCount samples b d residueBound η q q'
            0 < J ∧ level * gramBudget x samples.layer b ≤ (J : ℝ) ∧
              (J : ℝ) ≤ 2 * level * gramBudget x samples.layer b) →
          (∑ q' ∈ partners, (rankTwoRowCount samples b d residueBound η q q' : ℝ)) ≤
            C * gramBudget x samples.layer b * x.X ^ (3 * s.delta + samples.layer.a + s.sigma / 2 + ε) / (d : ℝ) := by
  let τ := min (ε / 8) (1 / 20 : ℝ)
  have hτ : 0 < τ := lt_min (by positivity) (by norm_num)
  have hτsmall : τ ≤ 1 / 20 := min_le_right _ _
  have hτε : 4 * τ ≤ ε := by
    have h := min_le_left (ε / 8) (1 / 20 : ℝ)
    dsimp [τ]
    linarith
  obtain ⟨η₁, D, X₁, hη₁, hD, hX₁, hPhases⟩ := rankTwoActualPhases_atCutoff s τ hτ
  have hsmall : ∀ᶠ X : ℝ in Filter.atTop, D * X ^ (-(1 / 4 : ℝ)) < 1 / 2 :=
    (((tendsto_rpow_neg_atTop (by norm_num : (0 : ℝ) < 1 / 4)).const_mul D).eventually_lt_const
      (by simp : D * 0 < 1 / 2))
  obtain ⟨X₂, hX₂⟩ := Filter.eventually_atTop.mp hsmall
  let η₀ := min η₁ τ
  let C₀ := (1 + D) * (1 + 2 * D)
  refine ⟨η₀, lt_min hη₁ hτ, fun C₁ hC₁ => ?_⟩
  refine ⟨32 * (C₁ * D * C₀), max X₁ X₂, by positivity, hX₁.trans (le_max_left _ _), ?_⟩
  intro η x samples b d q residueBound level partners hη hη₀ hx hd hd' hq hPartners hW hFold hLevel hrows
  let a := samples.layer.a
  let γ := denominatorDeficit samples
  let v := b.deficit x
  let Q := q / d
  let R := samples.blockScale
  let baseLevel := x.X ^ (-s.sigma / 4)
  let K := D * x.X ^ (1 / 2 + a - 2 * v + τ) / ((d : ℝ) ^ 2 * level)
  let ρ := D * x.X ^ (-1 / 2 + a - v + τ) / ((d : ℝ) * level)
  let E := gramBudget x samples.layer b
  have hv : 0 ≤ v := le_max_left _ _
  have ha : a ≤ s.delta := samples.layer.a_le_delta
  have hγ := denominatorDeficit_bounds samples
  have hγ' : γ ≤ s.delta - a := hγ.2
  have hX : 0 < x.X := by linarith [x.two_le]
  have hXge : 1 ≤ x.X := by linarith [x.two_le]
  have hR : 0 < R := (Real.rpow_pos_of_pos hX _).trans_le samples.scale_ge
  have hR_eq : R = x.X ^ (1 / 2 - γ) := denominatorDeficit_scale samples
  have hdR : (1 : ℝ) ≤ d := by exact_mod_cast hd
  have hd₀ : (0 : ℝ) < d := Nat.cast_pos.mpr hd
  have hLevel₀ : 0 < baseLevel := Real.rpow_pos_of_pos hX _
  have hLevelp : 0 < level := hLevel₀.trans_le hLevel
  have hK : 0 ≤ K := by positivity
  have hρ : 0 ≤ ρ := by positivity
  have hE : 0 ≤ E := sq_nonneg _
  obtain ⟨hqS, hdq⟩ := Finset.mem_filter.mp hq
  obtain ⟨_, _, hqR, hqR', _, _⟩ := samples.bounds q hqS
  have hqd : (Q : ℝ) * (d : ℝ) = q := by exact_mod_cast Nat.div_mul_cancel hdq
  have hQ : (0 : ℝ) < Q := (mul_pos_iff_of_pos_right hd₀).mp (hqd ▸ hR.trans_le hqR)
  have hQhi : (Q : ℝ) ≤ 2 * R := by
    have hQq : (Q : ℝ) ≤ q := Nat.cast_le.mpr (Nat.div_le_self _ _)
    exact hQq.trans hqR'.le
  have hcut : (d : ℝ) * K / x.X ≤ ρ := by
    calc
      _ = D * (x.X ^ (1 / 2 + a - 2 * v + τ) / x.X) / ((d : ℝ) * level) := by
        dsimp [K]
        field_simp [hd₀.ne', hLevelp.ne', hX.ne']
      _ = D * x.X ^ (-1 / 2 + a - 2 * v + τ) / ((d : ℝ) * level) := by
        congr 2
        rw [← Real.rpow_sub_one hX.ne']
        congr 1
        ring
      _ ≤ _ := by
        apply div_le_div_of_nonneg_right _ (by positivity)
        exact mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hXge (by linarith only [hv])) hD.le
  have hHalf : ρ ≤ 1 / 2 := by
    have hi : -1 / 2 + a - v + τ + s.sigma / 4 ≤ -(1 / 4 : ℝ) := by
      linarith only [ha, hv, hτsmall, s.delta_lt, s.sigma_small]
    have hden : baseLevel ≤ (d : ℝ) * level :=
      hLevel.trans (le_mul_of_one_le_left hLevelp.le hdR)
    calc
      _ ≤ (D * x.X ^ (-1 / 2 + a - v + τ)) / baseLevel :=
        div_le_div_of_nonneg_left (by positivity) hLevel₀ hden
      _ = D * x.X ^ (-1 / 2 + a - v + τ + s.sigma / 4) := by
        rw [mul_div_assoc, ← Real.rpow_sub hX]
        congr 2
        ring
      _ ≤ D * x.X ^ (-(1 / 4 : ℝ)) := mul_le_mul_of_nonneg_left
        (Real.rpow_le_rpow_of_exponent_le hXge hi) hD.le
      _ ≤ 1 / 2 := (hX₂ x.X ((le_max_right _ _).trans hx)).le
  have hlim : (d : ℝ) * K ≤ x.X := by
    have h := (div_le_iff₀ hX).mp (hcut.trans (hHalf.trans (by norm_num : (1 / 2 : ℝ) ≤ 1)))
    simpa only [one_mul] using h
  have hpart : (partners.card : ℝ) ≤
      (8 * (1 + K / (Q : ℝ)) * (1 + (Q : ℝ) * ρ)) *
        (C₁ * x.X ^ (1 / 2 + a + η) * (ρ + d * K / x.X)) := by
    apply samples.foldedPartnerCount_le hd hq hC₁.le hFold hK hlim hρ hHalf partners
      (fun q' hq' => (Finset.mem_filter.mp (hPartners hq')).1)
    intro q' hq'
    obtain ⟨hp, hlo, _⟩ := hrows q' hq'
    exact hPhases η hη (hη₀.trans (min_le_left _ _)) x samples b d q q' residueBound level
      ((le_max_left _ _).trans hx) hd hd' hq (hPartners hq') hW hLevelp hp hlo
  let p₁ := a + γ + s.sigma / 4 + τ
  let p₂ := a - γ + s.sigma / 4 + τ
  have hKQ : K / (Q : ℝ) ≤ D * x.X ^ p₁ := by
    have hden : baseLevel * R ≤ (d : ℝ) * level * ((Q : ℝ) * d) := by
      rw [hqd]
      exact mul_le_mul (hLevel.trans (le_mul_of_one_le_left hLevelp.le hdR)) hqR hR.le (by positivity)
    calc
      _ = D * x.X ^ (1 / 2 + a - 2 * v + τ) / ((d : ℝ) * level * ((Q : ℝ) * d)) := by
        dsimp [K]
        field_simp [hd₀.ne', hLevelp.ne', hQ.ne']
      _ ≤ D * x.X ^ (1 / 2 + a - 2 * v + τ) / (baseLevel * R) :=
        div_le_div_of_nonneg_left (by positivity) (mul_pos hLevel₀ hR) hden
      _ = D * x.X ^ (p₁ - 2 * v) := by
        rw [hR_eq, mul_div_assoc]
        change D * (x.X ^ (1 / 2 + a - 2 * v + τ) /
          (x.X ^ (-s.sigma / 4) * x.X ^ (1 / 2 - γ))) = _
        rw [← Real.rpow_add hX, ← Real.rpow_sub hX]
        congr 2
        simp [p₁]
        ring
      _ ≤ _ := mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hXge (by linarith only [hv])) hD.le
  have hQρ : (Q : ℝ) * ρ ≤ (2 * D) * x.X ^ p₂ := by
    have hden : baseLevel ≤ (d : ℝ) * level := hLevel.trans (le_mul_of_one_le_left hLevelp.le hdR)
    calc
      _ ≤ (2 * R) * (D * x.X ^ (-1 / 2 + a - v + τ) / baseLevel) := mul_le_mul hQhi
        (div_le_div_of_nonneg_left (by positivity) hLevel₀ hden) hρ (by positivity)
      _ = (2 * D) * x.X ^ (p₂ - v) := by
        rw [hR_eq]
        change 2 * x.X ^ (1 / 2 - γ) * (D * x.X ^ (-1 / 2 + a - v + τ) / x.X ^ (-s.sigma / 4)) = _
        rw [mul_div_assoc, ← Real.rpow_sub hX]
        have hh : (1 / 2 - γ) + (-1 / 2 + a - v + τ - (-s.sigma / 4)) = p₂ - v := by
          dsimp [p₂]
          ring
        rw [← hh, Real.rpow_add hX (1 / 2 - γ)]
        ring
      _ ≤ _ := mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hXge (by linarith only [hv])) (by positivity)
  let exp₀ := 3 * s.delta - a + s.sigma / 2 + 2 * τ
  have hBrackets : (1 + K / (Q : ℝ)) * (1 + (Q : ℝ) * ρ) ≤ C₀ * x.X ^ exp₀ := by
    have hle₁ : p₁ ≤ exp₀ := by dsimp [p₁, exp₀]; linarith only [hγ', ha, s.delta_pos, s.sigma_pos, hτ]
    have hle₂ : p₂ ≤ exp₀ := by dsimp [p₂, exp₀]; linarith only [hγ.1, ha, s.delta_pos, s.sigma_pos, hτ]
    have hle₃ : p₁ + p₂ ≤ exp₀ := by dsimp [p₁, p₂, exp₀]; linarith only [ha]
    have hle₀ : 0 ≤ exp₀ := by dsimp [exp₀]; linarith only [ha, s.delta_pos, s.sigma_pos, hτ]
    calc
      _ ≤ (1 + D * x.X ^ p₁) * (1 + 2 * D * x.X ^ p₂) := by gcongr
      _ = 1 + D * x.X ^ p₁ + (2 * D) * x.X ^ p₂ + (D * (2 * D)) * x.X ^ (p₁ + p₂) := by
        rw [Real.rpow_add hX p₁ p₂]
        ring
      _ ≤ x.X ^ exp₀ + D * x.X ^ exp₀ + (2 * D) * x.X ^ exp₀ + (D * (2 * D)) * x.X ^ exp₀ := by
        exact add_le_add (add_le_add (add_le_add (Real.one_le_rpow hXge hle₀)
          (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hXge hle₁) hD.le))
          (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hXge hle₂) (by positivity)))
          (mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hXge hle₃) (by positivity))
      _ = _ := by dsimp [C₀]; ring
  have hLevelρ : level * (ρ + (d : ℝ) * K / x.X) ≤ (2 * D) * x.X ^ (-1 / 2 + a - v + τ) / (d : ℝ) := by
    calc
      _ ≤ level * (ρ + ρ) := mul_le_mul_of_nonneg_left (by linarith only [hcut]) hLevelp.le
      _ = _ := by dsimp [ρ]; field_simp [hLevelp.ne', hd₀.ne']; ring
  have hExponent : exp₀ + (1 / 2 + a + η) + (-1 / 2 + a - v + τ) ≤
      3 * s.delta + a + s.sigma / 2 + ε := by
    dsimp [exp₀]
    linarith only [hη₀.trans (min_le_right η₁ τ), hτε, hv]
  calc
    _ ≤ ∑ _ ∈ partners, (2 * level * E) := Finset.sum_le_sum (fun q' hq' => (hrows q' hq').2.2)
    _ = (partners.card : ℝ) * (2 * level * E) := by rw [Finset.sum_const, nsmul_eq_mul]
    _ ≤ ((8 * (1 + K / (Q : ℝ)) * (1 + (Q : ℝ) * ρ)) *
        (C₁ * x.X ^ (1 / 2 + a + η) * (ρ + d * K / x.X))) * (2 * level * E) :=
      mul_le_mul_of_nonneg_right hpart (by positivity)
    _ = (16 * (C₁ * E)) * ((1 + K / (Q : ℝ)) * (1 + (Q : ℝ) * ρ)) *
        (x.X ^ (1 / 2 + a + η) * (level * (ρ + d * K / x.X))) := by ring
    _ ≤ (16 * (C₁ * E)) * (C₀ * x.X ^ exp₀) *
        (x.X ^ (1 / 2 + a + η) * ((2 * D) * x.X ^ (-1 / 2 + a - v + τ) / (d : ℝ))) := by gcongr
    _ = (32 * (C₁ * D * C₀)) * E *
        x.X ^ (exp₀ + (1 / 2 + a + η) + (-1 / 2 + a - v + τ)) / (d : ℝ) := by
      rw [Real.rpow_add hX (exp₀ + (1 / 2 + a + η)) (-1 / 2 + a - v + τ),
        Real.rpow_add hX exp₀ (1 / 2 + a + η)]
      ring
    _ ≤ _ := by
      apply div_le_div_of_nonneg_right _ hd₀.le
      exact mul_le_mul_of_nonneg_left (Real.rpow_le_rpow_of_exponent_le hXge hExponent) (by positivity)

/- Archived historical estimate. /-- The rank-two contribution in (DLV-E9), normalized by \(R^2 H^2/P^2\). -/
theorem rankTwoGramBound (s : SamplingParameters) (ε : ℝ) (hε : 0 < ε) :
    ∃ η : ℝ, 0 < η ∧ ∀ C₁ C₂ : ℝ, 0 < C₁ → 0 < C₂ →
      ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧
        ∀ (x : Scale) (samples : FareySamples x s) (b : BilinearBox) (residueBound : ℕ → ℝ),
          X₀ ≤ x.X → x.sampleDenominatorCutoff samples.layer ≤ (samples.card : ℝ) →
          b.productScale ≤ x.X * x.log ^ 2 → b.deficit x ≤ s.delta + s.sigma →
          b.middleScale x s → FoldedSampleBound samples η C₁ →
          (∀ d ∈ Icc 1 ⌊gcdLayerCutoff x s⌋₊, 0 ≤ residueBound d ∧
            residueBound d ≤ C₂ * (b.M / (d : ℝ) ^ 2) * x.X ^ (residualExponent samples b + η)) →
          (∑ d ∈ Icc 1 ⌊gcdLayerCutoff x s⌋₊,
            Real.sqrt (rankTwoRowsInLayer samples b d (residueBound d) η)) ^ 2 ≤
            C * (samples.card : ℝ) ^ 2 * gramBudget x samples.layer b *
              x.X ^ (-1 / 2 + 4 * s.delta + s.sigma / 2 + ε) := by
  sorry -/

/- Archived historical estimate. /-- (DLV-E9). The same box and coefficients are used at every sample. -/
theorem bilinearBox_largeValueAverage (s : SamplingParameters) :
    ∃ η : ℝ, 0 < η ∧ ∀ C₁ : ℝ, 0 < C₁ →
      ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧
        ∀ (x : Scale) (samples : FareySamples x s) (b : BilinearBox) (c w : ℕ → ℂ),
          X₀ ≤ x.X → x.sampleDenominatorCutoff samples.layer ≤ (samples.card : ℝ) →
          FoldedSampleBound samples η C₁ → b.productScale ≤ x.X * x.log ^ 2 →
          b.CoefficientsBounded c w (x.X ^ η) →
          (s.delta + s.sigma < b.deficit x ∨ b.middleScale x s) →
          (∑ q ∈ samples.denominators, ‖b.exponentialSum x c w (samples.point q)‖) ≤
            C * samples.card * x.sampleHeight samples.layer * x.X ^ (-s.sigma / 20) := by
  sorry -/
/-- Logarithmic exponent of the optional distinguished prime scale, with zero for an absent scale. -/
def smallPrimeScaleExponent (x : Scale) (P₀ : Option ℝ) : ℝ :=
  match P₀ with
  | none => 0
  | some P => Real.log P / Real.log x.X

/-- The short-scale condition in (DLV-E40) pays a rank-one row bound of \(X^e\). -/
theorem gramBudget_lower_of_scaleExponent (x : Scale) {s : SamplingParameters} (layer : HeightLayer s)
    (b : BilinearBox) (e : ℝ) (hlog : 1 ≤ x.log) (hW : b.productScale ≤ x.X * x.log ^ 2)
    (hLower : 1 / 4 + s.delta / 2 + 2 * s.sigma ≤ Real.log b.M / Real.log x.X - e / 2) :
    x.X ^ (e + 4 * s.sigma) / x.log ^ 4 ≤ gramBudget x layer b := by
  let r := 1 / 4 + s.delta / 2 + 2 * s.sigma + e / 2
  let v := b.deficit x
  have hX : 1 < x.X := by linarith [x.two_le]
  have hX₀ : 0 < x.X := zero_lt_one.trans hX
  have hlogX := Real.log_pos hX
  have hM : 0 < b.M := zero_lt_one.trans_le b.one_le_M
  have hP : 0 < b.P := zero_lt_one.trans_le b.one_le_P
  have hlog₀ : 0 < x.log := zero_lt_one.trans_le hlog
  have hScale : x.X ^ (Real.log b.M / Real.log x.X) = b.M := by
    rw [Real.rpow_def_of_pos hX₀,
      show Real.log x.X * (Real.log b.M / Real.log x.X) = Real.log b.M by field_simp [hlogX.ne'],
      Real.exp_log hM]
  have hMr : x.X ^ r ≤ b.M :=
    (Real.rpow_le_rpow_of_exponent_le hX.le (by dsimp [r]; linarith)).trans_eq hScale
  have hP' : b.P ≤ x.X ^ (1 - v - r) * x.log ^ 2 := by
    apply le_of_mul_le_mul_left _ (Real.rpow_pos_of_pos hX₀ r)
    calc
      _ ≤ b.productScale := mul_le_mul_of_nonneg_right hMr hP.le
      _ ≤ x.X ^ (1 - v) * x.log ^ 2 := b.productScale_le_rpow x hlog hW
      _ = _ := by rw [← mul_assoc, ← Real.rpow_add hX₀]; congr 2; ring
  have hv : 0 ≤ v := le_max_left _ _
  rw [gramBudget, div_pow, x.sampleHeight_sq layer]
  apply (div_le_div_iff₀ (by positivity : 0 < x.log ^ 4) (sq_pos_of_pos hP)).2
  change x.X ^ (e + 4 * s.sigma) * b.P ^ 2 ≤ _
  calc
    _ ≤ x.X ^ (e + 4 * s.sigma) * (x.X ^ (1 - v - r) * x.log ^ 2) ^ 2 := by gcongr
    _ = x.X ^ (3 / 2 - s.delta - 2 * v) * x.log ^ 4 := by
      rw [mul_pow, ← Real.rpow_mul_natCast hX₀.le, ← mul_assoc, ← Real.rpow_add hX₀, ← pow_mul]
      norm_num only [Nat.reduceMul, Nat.cast_ofNat]
      congr 2
      dsimp [r]
      ring
    _ ≤ _ := mul_le_mul_of_nonneg_right (Real.rpow_le_rpow_of_exponent_le hX.le
      (by linarith [layer.a_le_delta])) (by positivity)

/-- The normalization H²/P² has enough room for the rank-one cost in equation (3). -/
theorem gramBudget_primeSupport_lower (x : Scale) {s : SamplingParameters} (layer : HeightLayer s)
    (b : BilinearBox) (P₀ : Option ℝ) (hlog : 1 ≤ x.log) (hW : b.productScale ≤ x.X * x.log ^ 2)
    (hLower : 1 / 4 + s.delta / 2 + 2 * s.sigma ≤
      Real.log b.M / Real.log x.X - smallPrimeScaleExponent x P₀ / 2) :
    x.X ^ (smallPrimeScaleExponent x P₀ + 4 * s.sigma) / x.log ^ 4 ≤ gramBudget x layer b :=
  gramBudget_lower_of_scaleExponent x layer b _ hlog hW hLower

/- Archived historical estimate. /-- The stronger sampled bilinear estimate for prime-supported short factors, equation (3). -/
theorem bilinearBox_largeValueAverage_primeSupport (s : SamplingParameters) :
    ∃ η : ℝ, 0 < η ∧ ∀ C₁ : ℝ, 0 < C₁ →
      ∃ C X₀ : ℝ, 0 < C ∧ 2 ≤ X₀ ∧
        ∀ (x : Scale) (samples : FareySamples x s) (b : BilinearBox) (c w : ℕ → ℂ)
          (P₀ : Option ℝ),
          X₀ ≤ x.X → x.sampleDenominatorCutoff samples.layer ≤ (samples.card : ℝ) →
          FoldedSampleBound samples η C₁ → b.productScale ≤ x.X * x.log ^ 2 →
          b.CoefficientsBounded c w (x.X ^ η) →
          (∀ m ∈ b.shortIndices, c m ≠ 0 → shortFactorPrimeSupport (x.X ^ (s.delta + s.sigma)) P₀ m) →
          1 / 4 + s.delta / 2 + 2 * s.sigma ≤ Real.log b.M / Real.log x.X - smallPrimeScaleExponent x P₀ / 2 →
          Real.log b.M / Real.log x.X ≤ 1 / 2 - s.delta - 2 * s.sigma →
          (∑ q ∈ samples.denominators, ‖b.exponentialSum x c w (samples.point q)‖) ≤
            C * samples.card * x.sampleHeight samples.layer * x.X ^ (-s.sigma / 20) := by
  sorry -/

end LeanGoldbach
