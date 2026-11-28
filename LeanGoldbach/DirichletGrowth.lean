/-
Copyright (c) 2026 Alpha Squared Labs. All rights reserved.
Released under Apache 2.0 license as described in LICENSE.
Authors: Alpha Squared Labs, Codex
-/
import LeanGoldbach.Basic

/-! A uniform growth bound from Euler summation for the Hurwitz zeta functions. -/

noncomputable section

open Complex Filter Finset Set
open scoped Real Topology

namespace LeanGoldbach

/-- The boundary term in Euler summation through the second Bernoulli polynomial. -/
private def hurwitzBoundary (a : ℝ) (s : ℂ) : ℂ :=
  let w := 1 - s
  (a : ℂ) ^ w - w * (a : ℂ) ^ (w - 1) / 2 +
    w * (w - 1) * (a : ℂ) ^ (w - 2) / 12
/-- Error in one unit step of the Hurwitz boundary approximation after subtracting the power term. -/
private def hurwitzRemainder (a : ℝ) (s : ℂ) : ℂ :=
  hurwitzBoundary (a + 1) s - hurwitzBoundary a s - (1 - s) * (a : ℂ) ^ (-s)
/-- Differentiate a complex power with a positive shifted real base. -/
private theorem hasDerivAt_shiftedCpow {a t : ℝ} (h : 0 < a + t) (w : ℂ) :
    HasDerivAt (fun z : ℂ => ((a : ℂ) + z) ^ w)
      (w * ((a : ℂ) + t) ^ (w - 1)) (t : ℂ) := by
  simpa using (((hasDerivAt_id (t : ℂ)).const_add (a : ℂ)).cpow_const
    (c := w) (Or.inl (by simpa using h)))
/-- Bound the Hurwitz step error by a cubic factor in the spectral parameter times a decaying power of the shift. -/
private theorem norm_hurwitzRemainder {σ a : ℝ} (hσ : -2 ≤ σ) (ha : 1 ≤ a)
    {s : ℂ} (hs : σ ≤ s.re) :
    ‖hurwitzRemainder a s‖ ≤ (‖s‖ + 2) ^ 3 * a ^ (-σ - 2) := by
  let w : ℂ := 1 - s
  let G (z : ℂ) := ((a : ℂ) + z) ^ w -
    (z - 1 / 2) * (w * ((a : ℂ) + z) ^ (w - 1)) +
    ((z ^ 2 - z + 1 / 6) / 2) * (w * (w - 1) * ((a : ℂ) + z) ^ (w - 2))
  let D (t : ℝ) := (((t : ℂ) ^ 2 - t + 1 / 6) / 2) *
    (w * (w - 1) * (w - 2) * ((a : ℂ) + t) ^ (w - 3))
  have hderiv (t : ℝ) (ht : 0 ≤ t) : HasDerivAt (fun y : ℝ => G y) (D t) t := by
    have hpos : 0 < a + t := by linarith
    have p₁ := (hasDerivAt_id (t : ℂ)).sub_const (1 / 2)
    have p₂ : HasDerivAt (fun z : ℂ => (z ^ 2 - z + 1 / 6) / 2) ((t : ℂ) - 1 / 2) t := by
      have h := ((((hasDerivAt_id (t : ℂ)).pow 2).sub (hasDerivAt_id _)).add_const
        (1 / 6)).div_const 2
      exact h.congr_deriv (by simp; ring)
    have h := (((hasDerivAt_shiftedCpow hpos w).sub
      (p₁.mul ((hasDerivAt_shiftedCpow hpos (w - 1)).const_mul w))).add
      (p₂.mul ((hasDerivAt_shiftedCpow hpos (w - 2)).const_mul (w * (w - 1)))))
    have hG : HasDerivAt G (D t) (t : ℂ) := by
      apply h.congr_deriv
      dsimp only [D]
      rw [show w - 1 - 1 = w - 2 by ring, show w - 2 - 1 = w - 3 by ring]
      simp only [id_eq]
      ring
    exact hG.comp_ofReal
  have hbound (t : ℝ) (ht : t ∈ Ico (0 : ℝ) 1) :
      ‖D t‖ ≤ (‖s‖ + 2) ^ 3 * a ^ (-σ - 2) := by
    have hpoly : ‖((t : ℂ) ^ 2 - t + 1 / 6) / 2‖ ≤ 1 := by
      rw [show ((t : ℂ) ^ 2 - t + 1 / 6) / 2 =
        (((t ^ 2 - t + 1 / 6) / 2 : ℝ) : ℂ) by push_cast; ring,
        norm_real, Real.norm_eq_abs, abs_le]
      have ht₂ : t ^ 2 ≤ 1 := pow_le_one₀ ht.1 ht.2.le
      constructor <;> linarith [ht.1, ht.2, sq_nonneg t]
    have hlin (k : ℝ) (hk : |k| ≤ 1) : ‖(k : ℂ) - s‖ ≤ ‖s‖ + 2 := by
      have h := norm_sub_le (k : ℂ) s
      rw [norm_real, Real.norm_eq_abs] at h
      linarith
    have hw : ‖w‖ ≤ ‖s‖ + 2 := by simpa [w] using hlin 1 (by norm_num)
    have hw₁ : ‖w - 1‖ ≤ ‖s‖ + 2 := by
      rw [show w - 1 = -s by dsimp [w]; ring, norm_neg]
      linarith
    have hw₂ : ‖w - 2‖ ≤ ‖s‖ + 2 := by
      simpa only [show w - 2 = ((-1 : ℝ) : ℂ) - s by push_cast; dsimp [w]; ring]
        using hlin (-1) (by norm_num)
    have hpow : ‖((a : ℂ) + t) ^ (w - 3)‖ ≤ a ^ (-σ - 2) := by
      rw [← Complex.ofReal_add, norm_cpow_eq_rpow_re_of_pos (by linarith [ht.1])]
      have he : (w - 3).re ≤ -σ - 2 := by simp [w]; linarith
      calc
        _ ≤ (a + t) ^ (-σ - 2) :=
          Real.rpow_le_rpow_of_exponent_le (by linarith [ht.1]) he
        _ ≤ _ := Real.rpow_le_rpow_of_nonpos (by linarith) (by linarith [ht.1]) (by linarith)
    simp only [D, norm_mul]
    calc
      _ ≤ 1 * ((‖s‖ + 2) * (‖s‖ + 2) * (‖s‖ + 2) * a ^ (-σ - 2)) :=
        mul_le_mul hpoly (mul_le_mul (mul_le_mul (mul_le_mul hw hw₁ (norm_nonneg _)
          (by positivity)) hw₂ (norm_nonneg _) (by positivity)) hpow (norm_nonneg _)
          (by positivity)) (by positivity) zero_le_one
      _ = _ := by ring
  have h := norm_image_sub_le_of_norm_deriv_le_segment_01' (f := fun t : ℝ => G t) (f' := D)
    (fun t ht => (hderiv t ht.1).hasDerivWithinAt) hbound
  have he : G 1 - G 0 = hurwitzRemainder a s := by
    simp only [G, hurwitzRemainder, hurwitzBoundary, add_zero, one_pow,
      zero_pow (by decide : (2 : ℕ) ≠ 0)]
    push_cast
    dsimp [w]
    rw [show (1 - s - 1 : ℂ) = -s by ring]
    ring
  change ‖G 1 - G 0‖ ≤ _ at h
  exact he ▸ h
/-- The shifted power majorant for the Hurwitz remainders is summable when σ > −1. -/
private theorem summable_hurwitzMajorant {σ : ℝ} (hσ : -1 < σ) :
    Summable (fun n : ℕ => ((n : ℝ) + 1) ^ (-σ - 2)) := by
  simpa [Nat.cast_succ] using (summable_nat_add_iff 1).2
    (Real.summable_nat_rpow.2 (by linarith : -σ - 2 < -1))
/-- Majorize every shifted Hurwitz remainder by the same summable sequence. -/
private theorem hurwitzRemainder_bound {σ a : ℝ} (hσ : -1 < σ) (ha : 1 ≤ a)
    {s : ℂ} (hs : σ ≤ s.re) (n : ℕ) :
    ‖hurwitzRemainder ((n : ℝ) + a) s‖ ≤
      (‖s‖ + 2) ^ 3 * ((n : ℝ) + 1) ^ (-σ - 2) :=
  (norm_hurwitzRemainder (by linarith) (by linarith [Nat.cast_nonneg (α := ℝ) n]) hs).trans
    (mul_le_mul_of_nonneg_left
      (Real.rpow_le_rpow_of_nonpos (by positivity) (by linarith) (by linarith)) (by positivity))
/-- The Hurwitz boundary term at a positive shift is entire in the spectral variable. -/
private theorem differentiable_hurwitzBoundary {a : ℝ} (ha : 0 < a) :
    Differentiable ℂ (hurwitzBoundary a) := by
  have : NeZero (a : ℂ) := ⟨by exact_mod_cast ha.ne'⟩
  unfold hurwitzBoundary
  dsimp
  fun_prop
/-- The Hurwitz step remainder at a positive shift is entire in the spectral variable. -/
private theorem differentiable_hurwitzRemainder {a : ℝ} (ha : 0 < a) :
    Differentiable ℂ (hurwitzRemainder a) := by
  have : NeZero (a : ℂ) := ⟨by exact_mod_cast ha.ne'⟩
  have h₁ := differentiable_hurwitzBoundary ha
  have h₂ := differentiable_hurwitzBoundary (a := a + 1) (by linarith)
  unfold hurwitzRemainder
  fun_prop
/-- Continued Hurwitz tail obtained from its boundary term and the sum of its step errors. -/
private def hurwitzTail (a : ℝ) (s : ℂ) : ℂ :=
  hurwitzBoundary a s + ∑' n : ℕ, hurwitzRemainder ((n : ℝ) + a) s
/-- The continued Hurwitz tail is holomorphic on Re s > −1 for shifts at least one. -/
private theorem differentiableOn_hurwitzTail {a : ℝ} (ha : 1 ≤ a) :
    DifferentiableOn ℂ (hurwitzTail a) {s : ℂ | -1 < s.re} := by
  refine (differentiable_hurwitzBoundary (by linarith)).differentiableOn.add ?_
  intro s hs
  change -1 < s.re at hs
  let σ : ℝ := (s.re - 1) / 2
  have hσ : -1 < σ := by dsimp [σ]; linarith
  have hσs : σ < s.re := by dsimp [σ]; linarith
  have hu : IsOpen ({z : ℂ | σ < z.re} ∩ Metric.ball 0 (‖s‖ + 1)) :=
    (isOpen_lt continuous_const continuous_re).inter Metric.isOpen_ball
  have hd := differentiableOn_tsum_of_summable_norm
    (F := fun (n : ℕ) (z : ℂ) => hurwitzRemainder ((n : ℝ) + a) z)
    ((summable_hurwitzMajorant hσ).mul_left ((‖s‖ + 3) ^ 3))
    (fun n => (differentiable_hurwitzRemainder (by linarith [Nat.cast_nonneg (α := ℝ) n])).differentiableOn)
    hu (fun n z hz => by
      have hz' : ‖z‖ < ‖s‖ + 1 := by simpa using hz.2
      exact (hurwitzRemainder_bound hσ ha (le_of_lt hz.1) n).trans
        (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) (by linarith) 3)
          (by positivity)))
  exact (hd.differentiableAt (hu.mem_nhds ⟨hσs, by simp⟩)).differentiableWithinAt
/-- Powers with negative real exponent tend to zero along positive integer translates. -/
private theorem tendsto_shiftedCpow_zero {a : ℝ} (ha : 1 ≤ a) {w : ℂ} (hw : w.re < 0) :
    Tendsto (fun n : ℕ => ((((n : ℝ) + a) : ℝ) : ℂ) ^ w) atTop (𝓝 0) := by
  rw [tendsto_zero_iff_norm_tendsto_zero]
  have ht : Tendsto (fun n : ℕ => (n : ℝ) + a) atTop atTop :=
    tendsto_atTop_add_const_right _ _ tendsto_natCast_atTop_atTop
  refine ((tendsto_rpow_neg_atTop (y := -w.re) (neg_pos.mpr hw)).comp ht).congr (fun n => ?_)
  rw [norm_cpow_eq_rpow_re_of_pos (by linarith [Nat.cast_nonneg (α := ℝ) n])]
  simp
/-- On Re s > 1 the continued tail agrees with the ordinary Hurwitz series multiplied by s − 1. -/
private theorem hurwitzTail_eq_tsum {a : ℝ} (ha : 1 ≤ a) {s : ℂ} (hs : 1 < s.re) :
    hurwitzTail a s = (s - 1) * ∑' n : ℕ, (((n : ℝ) + a : ℝ) : ℂ) ^ (-s) := by
  have hsum : Summable (fun n : ℕ => hurwitzRemainder ((n : ℝ) + a) s) :=
    Summable.of_norm_bounded ((summable_hurwitzMajorant (σ := s.re) (by linarith)).mul_left _)
      (hurwitzRemainder_bound (by linarith) ha le_rfl)
  have hpow : Summable (fun n : ℕ => (((n : ℝ) + a : ℝ) : ℂ) ^ (-s)) := by
    apply Summable.of_norm_bounded (g := fun n : ℕ => ((n : ℝ) + 1) ^ (-s.re))
    · simpa [Nat.cast_succ] using (summable_nat_add_iff 1).2
        (Real.summable_nat_rpow.2 (by linarith : -s.re < -1))
    · intro n
      rw [norm_cpow_eq_rpow_re_of_pos (by linarith [Nat.cast_nonneg (α := ℝ) n]), neg_re]
      exact Real.rpow_le_rpow_of_nonpos (by positivity) (by linarith) (by linarith)
  have hT : Tendsto (fun n : ℕ => hurwitzBoundary ((n : ℝ) + a) s) atTop (𝓝 0) := by
    have h₀ := tendsto_shiftedCpow_zero ha (w := 1 - s) (by simp; linarith)
    have h₁ := tendsto_shiftedCpow_zero ha (w := 1 - s - 1) (by simp; linarith)
    have h₂ := tendsto_shiftedCpow_zero ha (w := 1 - s - 2) (by simp; linarith)
    simpa [hurwitzBoundary] using
      ((h₀.sub ((h₁.const_mul (1 - s)).div_const 2)).add
        ((h₂.const_mul ((1 - s) * (1 - s - 1))).div_const 12))
  have hpart (N : ℕ) : ∑ n ∈ range N, hurwitzRemainder ((n : ℝ) + a) s =
      hurwitzBoundary ((N : ℝ) + a) s - hurwitzBoundary a s +
        (s - 1) * ∑ n ∈ range N, (((n : ℝ) + a : ℝ) : ℂ) ^ (-s) := by
    induction N with
    | zero => simp
    | succ N ih =>
      rw [sum_range_succ, sum_range_succ, ih, hurwitzRemainder, Nat.cast_succ,
        show (N : ℝ) + 1 + a = (N : ℝ) + a + 1 by ring]
      ring
  have h₁ := (hT.sub_const (hurwitzBoundary a s)).add (hpow.hasSum.tendsto_sum_nat.const_mul (s - 1))
  have h₂ := hsum.hasSum.tendsto_sum_nat
  simp only [hpart] at h₂
  rw [hurwitzTail, tendsto_nhds_unique h₂ h₁]
  ring
/-- The pole-normalized Hurwitz function, with the first term separated from the shifted tail. -/
private def normalizedHurwitz (a : ℝ) (s : ℂ) : ℂ :=
  (if a = 0 then 0 else (s - 1) * (a : ℂ) ^ (-s)) + hurwitzTail (1 + a) s
/-- The normalized Hurwitz function is holomorphic on Re s > −1. -/
private theorem differentiableOn_normalizedHurwitz {a : ℝ} (ha : 0 ≤ a) :
    DifferentiableOn ℂ (normalizedHurwitz a) {s : ℂ | -1 < s.re} := by
  have ht := differentiableOn_hurwitzTail (a := 1 + a) (by linarith)
  by_cases h : a = 0
  · change DifferentiableOn ℂ (fun s : ℂ =>
      (if a = 0 then 0 else (s - 1) * (a : ℂ) ^ (-s)) + hurwitzTail (1 + a) s) _
    simpa only [ite_eq_left h, zero_add] using ht
  · have : NeZero (a : ℂ) := ⟨by exact_mod_cast h⟩
    have hh : Differentiable ℂ (fun s : ℂ => (s - 1) * (a : ℂ) ^ (-s)) := by fun_prop
    unfold normalizedHurwitz
    simp only [ite_eq_right h]
    exact hh.differentiableOn.add ht
/-- Identify the normalized Hurwitz function with (s − 1) times Hurwitz zeta on its half-plane of convergence. -/
private theorem normalizedHurwitz_eq {a : ℝ} (ha : a ∈ Icc (0 : ℝ) 1)
    {s : ℂ} (hs : 1 < s.re) :
    normalizedHurwitz a s = (s - 1) * HurwitzZeta.hurwitzZeta (a : UnitAddCircle) s := by
  have hh := HurwitzZeta.hasSum_hurwitzZeta_of_one_lt_re ha hs
  rw [normalizedHurwitz, ← hh.tsum_eq, hh.summable.tsum_eq_zero_add, mul_add,
    hurwitzTail_eq_tsum (by linarith [ha.1]) hs]
  congr 1
  · by_cases h : a = 0
    · have hne : s ≠ 0 := by rintro rfl; norm_num at hs
      simp [h, zero_cpow hne]
    · simp [h, cpow_neg, one_div]
  · congr 1
    apply tsum_congr
    intro n
    rw [cpow_neg, one_div, Nat.cast_succ]
    congr 2
    push_cast
    ring
/-- Bound the continued Hurwitz tail uniformly in shifts from one to two by a cubic polynomial in ‖s‖. -/
private theorem norm_hurwitzTail :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (a : ℝ) (s : ℂ), 1 ≤ a → a ≤ 2 → -(3 / 4 : ℝ) ≤ s.re →
      ‖hurwitzTail a s‖ ≤ C * (‖s‖ + 2) ^ 3 := by
  let Z := ∑' n : ℕ, ((n : ℝ) + 1) ^ (- (-(3 / 4 : ℝ)) - 2)
  have hZ : 0 ≤ Z := tsum_nonneg fun _ => by positivity
  refine ⟨8 + Z, by linarith, ?_⟩
  intro a s ha ha₂ hs
  let R := ‖s‖ + 2
  have hR : 1 ≤ R := by dsimp [R]; linarith [norm_nonneg s]
  have hsum : ‖∑' n : ℕ, hurwitzRemainder ((n : ℝ) + a) s‖ ≤ R ^ 3 * Z :=
    tsum_of_norm_bounded ((summable_hurwitzMajorant (σ := -(3 / 4)) (by norm_num)).hasSum.mul_left _)
      (hurwitzRemainder_bound (by norm_num) ha hs)
  have hpow (v : ℂ) (hv : v.re ≤ 2) : ‖(a : ℂ) ^ v‖ ≤ 4 := by
    rw [norm_cpow_eq_rpow_re_of_pos (by linarith)]
    refine (Real.rpow_le_rpow_of_exponent_le ha hv).trans ?_
    norm_num [Real.rpow_two] at *
    nlinarith
  let w : ℂ := 1 - s
  have hw : ‖w‖ ≤ R := by
    have h := norm_sub_le (1 : ℂ) s
    rw [norm_one] at h
    dsimp [w, R]
    linarith
  have hw₁ : ‖w - 1‖ ≤ R := by
    rw [show w - 1 = -s by dsimp [w]; ring, norm_neg]
    dsimp [R]
    linarith
  have h₀ := hpow w (by dsimp [w]; simp; linarith)
  have h₁ := hpow (w - 1) (by dsimp [w]; simp; linarith)
  have h₂ := hpow (w - 2) (by dsimp [w]; simp; linarith)
  have hb₁ : ‖w * (a : ℂ) ^ (w - 1) / 2‖ ≤ 2 * R := by
    rw [norm_div, norm_mul, Complex.norm_ofNat]
    have h := mul_le_mul hw h₁ (norm_nonneg _) (by positivity : 0 ≤ R)
    linarith
  have hb₂ : ‖w * (w - 1) * (a : ℂ) ^ (w - 2) / 12‖ ≤ R ^ 2 := by
    simp only [norm_div, norm_mul, Complex.norm_ofNat]
    have h := mul_le_mul (mul_le_mul hw hw₁ (norm_nonneg _) (by positivity)) h₂
      (norm_nonneg _) (by positivity : 0 ≤ R * R)
    nlinarith [sq_nonneg R]
  have hB : ‖hurwitzBoundary a s‖ ≤ 4 + 2 * R + R ^ 2 := by
    change ‖(a : ℂ) ^ w - w * (a : ℂ) ^ (w - 1) / 2 +
      w * (w - 1) * (a : ℂ) ^ (w - 2) / 12‖ ≤ _
    exact (norm_add_le _ _).trans (add_le_add ((norm_sub_le _ _).trans (add_le_add h₀ hb₁)) hb₂)
  have hR₃ : 1 ≤ R ^ 3 := one_le_pow₀ hR
  have hR₂₃ : R ^ 2 ≤ R ^ 3 := pow_le_pow_right₀ hR (by decide)
  have hR₁₃ : R ≤ R ^ 3 := by simpa using pow_le_pow_right₀ hR (show 1 ≤ 3 by decide)
  exact (norm_add_le _ _).trans ((add_le_add hB hsum).trans (by linarith))

/-- The entire function obtained by removing the principal pole, with its residue at one. -/
def entireDirichletL {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) : ℂ → ℂ :=
  if χ = 1 then DirichletCharacter.LFunctionTrivChar₁ q else χ.LFunction
/-- Removing the principal character's pole gives an entire Dirichlet L-function. -/
theorem differentiable_entireDirichletL {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) :
    Differentiable ℂ (entireDirichletL χ) := by
  by_cases hχ : χ = 1
  · simpa only [entireDirichletL, ite_eq_left hχ] using DirichletCharacter.differentiable_LFunctionTrivChar₁ q
  · simpa only [entireDirichletL, ite_eq_right hχ] using DirichletCharacter.differentiable_LFunction hχ
/-- Away from one the entire normalization multiplies by z − 1 only for the principal character. -/
theorem entireDirichletL_apply_of_ne_one {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q)
    {z : ℂ} (hz : z ≠ 1) :
    entireDirichletL χ z = (if χ = 1 then z - 1 else 1) * χ.LFunction z := by
  by_cases hχ : χ = 1
  · subst χ
    simp [entireDirichletL, Function.update_of_ne hz]
  · simp [entireDirichletL, hχ]
/-- Normalize the L-function for the residue-class expansion with its pole removed. -/
private def normalizedL {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q) (s : ℂ) : ℂ :=
  if χ = 1 then entireDirichletL χ s else (s - 1) * χ.LFunction s
/-- Expand the normalized L-function into a finite character sum of normalized Hurwitz functions. -/
private theorem normalizedL_eq {q : ℕ} [NeZero q] (χ : DirichletCharacter ℂ q)
    {s : ℂ} (hs : -1 < s.re) :
    normalizedL χ s = (q : ℂ) ^ (-s) * ∑ j : ZMod q,
      χ j * normalizedHurwitz ((j.val : ℝ) / q) s := by
  let U : Set ℂ := {z : ℂ | -1 < z.re}
  have hU : IsOpen U := isOpen_lt continuous_const continuous_re
  have h₀ : (2 : ℂ) ∈ U := by norm_num [U]
  have hF : Differentiable ℂ (normalizedL χ) := by
    by_cases hχ : χ = 1
    · unfold normalizedL
      simp only [ite_eq_left hχ]
      exact differentiable_entireDirichletL χ
    · unfold normalizedL
      simp only [ite_eq_right hχ]
      exact (differentiable_id.sub_const (1 : ℂ)).mul (DirichletCharacter.differentiable_LFunction hχ)
  have hG : DifferentiableOn ℂ (fun z : ℂ => (q : ℂ) ^ (-z) * ∑ j : ZMod q,
      χ j * normalizedHurwitz ((j.val : ℝ) / q) z) U := by
    refine DifferentiableOn.mul (by fun_prop) (.fun_sum fun j _ => ?_)
    exact (differentiableOn_normalizedHurwitz (by positivity)).const_mul _
  refine (hF.differentiableOn.analyticOnNhd hU).eqOn_of_preconnected_of_eventuallyEq
    (hG.analyticOnNhd hU) (convex_halfSpace_re_gt _).isPreconnected h₀ ?_ hs
  filter_upwards [(isOpen_lt continuous_const continuous_re).mem_nhds
    (by norm_num : (2 : ℂ) ∈ {z : ℂ | 1 < z.re})] with z hz
  have hz' : 1 < z.re := hz
  have hzne : z ≠ 1 := by rintro rfl; norm_num at hz'
  have hnorm : normalizedL χ z = (z - 1) * χ.LFunction z := by
    by_cases hχ : χ = 1
    · simp [normalizedL, hχ, entireDirichletL_apply_of_ne_one, hzne]
    · simp [normalizedL, hχ]
  have hqR : 0 < (q : ℝ) := Nat.cast_pos.mpr (NeZero.pos q)
  have hterm (j : ZMod q) := normalizedHurwitz_eq (a := (j.val : ℝ) / q)
    (mem_Icc.mpr ⟨by positivity, (div_le_one hqR).mpr (Nat.cast_le.mpr (ZMod.val_lt j).le)⟩) hz'
  rw [hnorm, DirichletCharacter.LFunction, ZMod.LFunction]
  simp_rw [ZMod.toAddCircle_apply, hterm]
  rw [mul_left_comm (z - 1), Finset.mul_sum]
  congr 1
  exact Finset.sum_congr rfl fun _ _ => by ring
/-- Bound the normalized L-function uniformly on the strip −3/4 ≤ Re z ≤ 5 in terms of the modulus and height. -/
private theorem norm_normalizedL :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (z : ℂ),
      -(3 / 4 : ℝ) ≤ z.re → z.re ≤ 5 →
      ‖normalizedL χ z‖ ≤ C * (q : ℝ) ^ 7 * (‖z‖ + 2) ^ 3 := by
  obtain ⟨C, hC, htail⟩ := norm_hurwitzTail
  refine ⟨1 + C, by linarith, ?_⟩
  intro q _ χ z hz₁ hz₂
  let R := ‖z‖ + 2
  have hR : 1 ≤ R := by dsimp [R]; linarith [norm_nonneg z]
  have hq : (1 : ℝ) ≤ q := by exact_mod_cast NeZero.pos q
  have hq₀ : 0 < (q : ℝ) := zero_lt_one.trans_le hq
  have hpow : ‖(q : ℂ) ^ (-z)‖ ≤ (q : ℝ) := by
    rw [← ofReal_natCast, norm_cpow_eq_rpow_re_of_pos hq₀, neg_re]
    simpa only [Real.rpow_one] using Real.rpow_le_rpow_of_exponent_le hq
      (by linarith : -z.re ≤ 1)
  have hshift : ‖z - 1‖ ≤ R := by
    have h := norm_sub_le z (1 : ℂ)
    rw [norm_one] at h
    dsimp [R]
    linarith
  have hq₅ : (1 : ℝ) ≤ (q : ℝ) ^ 5 := one_le_pow₀ hq
  have hR₃ : R ≤ R ^ 3 := by simpa using pow_le_pow_right₀ hR (show 1 ≤ 3 by decide)
  have hterm (j : ZMod q) : ‖χ j * normalizedHurwitz ((j.val : ℝ) / q) z‖ ≤
      (1 + C) * (q : ℝ) ^ 5 * R ^ 3 := by
    let a := (j.val : ℝ) / q
    have ha : 0 ≤ a := by dsimp [a]; positivity
    have ha₁ : a ≤ 1 := (div_le_one hq₀).mpr (Nat.cast_le.mpr (ZMod.val_lt j).le)
    have hhead : ‖if a = 0 then 0 else (z - 1) * (a : ℂ) ^ (-z)‖ ≤ (q : ℝ) ^ 5 * R ^ 3 := by
      split_ifs with haz
      · simp only [norm_zero]
        positivity
      have ha₀ : 0 < a := lt_of_le_of_ne ha (fun h => haz h.symm)
      have hval : (1 : ℝ) ≤ j.val := by
        have hn : j.val ≠ 0 := fun h => haz (by simp [a, h])
        exact_mod_cast Nat.pos_of_ne_zero hn
      have hqa : 1 / (q : ℝ) ≤ a := div_le_div_of_nonneg_right hval hq₀.le
      have hza : ‖(a : ℂ) ^ (-z)‖ ≤ (q : ℝ) ^ 5 := by
        rw [norm_cpow_eq_rpow_re_of_pos ha₀, neg_re]
        calc
          _ ≤ a ^ (-(5 : ℝ)) := Real.rpow_le_rpow_of_exponent_ge ha₀ ha₁ (by linarith)
          _ ≤ (1 / (q : ℝ)) ^ (-(5 : ℝ)) :=
            Real.rpow_le_rpow_of_nonpos (by positivity) hqa (by norm_num)
          _ = _ := by
            rw [Real.rpow_neg (by positivity), show (5 : ℝ) = (5 : ℕ) by norm_num,
              Real.rpow_natCast, one_div, inv_pow, inv_inv]
      rw [norm_mul]
      exact (mul_le_mul (hshift.trans hR₃) hza (norm_nonneg _) (by positivity)).trans_eq (mul_comm _ _)
    have hT := htail (1 + a) z (by linarith) (by linarith) hz₁
    rw [norm_mul]
    calc
      _ ≤ 1 * ‖normalizedHurwitz a z‖ :=
        mul_le_mul_of_nonneg_right (χ.norm_le_one j) (norm_nonneg _)
      _ ≤ (q : ℝ) ^ 5 * R ^ 3 + C * R ^ 3 := by
        rw [one_mul, normalizedHurwitz]
        exact (norm_add_le _ _).trans (add_le_add hhead hT)
      _ ≤ _ := by
        have h := mul_le_mul_of_nonneg_right (le_mul_of_one_le_right hC hq₅)
          (show 0 ≤ R ^ 3 by positivity)
        linarith [h]
  rw [normalizedL_eq χ (by linarith), norm_mul]
  have hsum := (norm_sum_le (Finset.univ : Finset (ZMod q)) _).trans
    (Finset.sum_le_sum (fun j _ => hterm j))
  simp only [Finset.sum_const, Finset.card_univ, ZMod.card, nsmul_eq_mul] at hsum
  exact (mul_le_mul hpow hsum (norm_nonneg _) hq₀.le).trans_eq (by ring)

/-- A polynomial bound in the modulus and the height on a strip containing the critical strip. -/
theorem norm_entireDirichletL :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ (q : ℕ) [NeZero q] (χ : DirichletCharacter ℂ q) (z : ℂ),
      -(3 / 4 : ℝ) ≤ z.re → z.re ≤ 5 →
      ‖entireDirichletL χ z‖ ≤ C * (q : ℝ) ^ 7 * (‖z‖ + 2) ^ 3 := by
  obtain ⟨C, hC, hnorm⟩ := norm_normalizedL
  refine ⟨128 * C, by linarith, ?_⟩
  intro q _ χ z hz₁ hz₂
  have hC₀ : 0 ≤ C := by linarith
  by_cases hχ : χ = 1
  · have h := hnorm q χ z hz₁ hz₂
    simp only [normalizedL, ite_eq_left hχ] at h
    exact h.trans (by gcongr; linarith)
  have hout (s : ℂ) (hs₁ : -(3 / 4 : ℝ) ≤ s.re) (hs₂ : s.re ≤ 5)
      (hd : 1 / 2 ≤ ‖s - 1‖) : ‖χ.LFunction s‖ ≤ 2 * C * (q : ℝ) ^ 7 * (‖s‖ + 2) ^ 3 := by
    have h := hnorm q χ s hs₁ hs₂
    simp only [normalizedL, ite_eq_right hχ, norm_mul] at h
    have h' := mul_le_mul_of_nonneg_right hd (norm_nonneg (χ.LFunction s))
    linarith
  rw [entireDirichletL, ite_eq_right hχ]
  by_cases hd : 1 / 2 ≤ ‖z - 1‖
  · exact (hout z hz₁ hz₂ hd).trans (by gcongr; linarith)
  have hb : z ∈ Metric.ball (1 : ℂ) (1 / 2) := by
    rw [Metric.mem_ball, dist_eq_norm]
    exact lt_of_not_ge hd
  have hbound : ‖χ.LFunction z‖ ≤ 128 * C * (q : ℝ) ^ 7 := by
    refine Complex.norm_le_of_forall_mem_frontier_norm_le Metric.isBounded_ball
      (DirichletCharacter.differentiable_LFunction hχ).diffContOnCl (fun w hw => ?_) (subset_closure hb)
    have hw' := Metric.frontier_ball_subset_sphere hw
    rw [Metric.mem_sphere, dist_eq_norm] at hw'
    have hr := abs_re_le_norm (w - 1)
    rw [Complex.sub_re, Complex.one_re, hw'] at hr
    have hn : ‖w‖ ≤ 3 / 2 := by
      have h := norm_add_le (w - 1) (1 : ℂ)
      rw [sub_add_cancel, norm_one, hw'] at h
      linarith
    refine (hout w (by linarith [(abs_le.mp hr).1]) (by linarith [(abs_le.mp hr).2]) hw'.ge).trans ?_
    calc
      _ ≤ 2 * C * (q : ℝ) ^ 7 * (4 : ℝ) ^ 3 :=
        mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by positivity) (by linarith) 3) (by positivity)
      _ = _ := by ring
  exact hbound.trans (le_mul_of_one_le_right (by positivity) (one_le_pow₀ (by linarith [norm_nonneg z])))

end LeanGoldbach
